package catalog

import (
	"encoding/json"
	"fmt"
	"regexp"
	"strings"

	"github.com/Target42/BSI/isms-server/internal/domain"
)

var (
	paramInsertPattern = regexp.MustCompile(`\{\{\s*insert:\s*param,\s*([^}]+?)\s*\}\}`)
	catalogDatePattern = regexp.MustCompile(`^\d{4}-\d{2}-\d{2}`)
)

type oscalEnvelope struct {
	Catalog json.RawMessage `json:"catalog"`
	Profile json.RawMessage `json:"profile"`
}

type oscalCatalog struct {
	Metadata oscalMetadata `json:"metadata"`
	Groups   []oscalGroup  `json:"groups"`
}

type oscalMetadata struct {
	Title        string `json:"title"`
	LastModified string `json:"last-modified"`
	Version      string `json:"version"`
}

type oscalGroup struct {
	ID       string         `json:"id"`
	Title    string         `json:"title"`
	Controls []oscalControl `json:"controls"`
	Groups   []oscalGroup   `json:"groups"`
}

type oscalControl struct {
	ID       string         `json:"id"`
	Title    string         `json:"title"`
	Props    []oscalProp    `json:"props"`
	Parts    []oscalPart    `json:"parts"`
	Params   []oscalParam   `json:"params"`
	Controls []oscalControl `json:"controls"`
}

type oscalProp struct {
	Name  string `json:"name"`
	Value string `json:"value"`
}

type oscalPart struct {
	Name  string `json:"name"`
	Prose string `json:"prose"`
}

type oscalParam struct {
	ID     string   `json:"id"`
	Label  string   `json:"label"`
	Values []string `json:"values"`
}

func importOSCAL(raw []byte) ImportResult {
	result := ImportResult{Standard: StandardGrundschutzPP}

	var envelope oscalEnvelope
	if err := json.Unmarshal(raw, &envelope); err != nil {
		result.ErrorMessage = fmt.Sprintf("OSCAL-JSON konnte nicht gelesen werden: %v", err)
		return result
	}
	if len(envelope.Catalog) == 0 {
		if len(envelope.Profile) > 0 {
			result.ErrorMessage = "Das ist ein OSCAL-Profil. Bitte den aufgelösten Katalog importieren (Grundschutz++-resolved_catalog.json)."
			return result
		}
		result.ErrorMessage = "Kein OSCAL-Katalog in der Datei."
		return result
	}

	var cat oscalCatalog
	if err := json.Unmarshal(envelope.Catalog, &cat); err != nil {
		result.ErrorMessage = fmt.Sprintf("OSCAL-Katalog konnte nicht gelesen werden: %v", err)
		return result
	}

	result.CatalogVersion = catalogVersionFromMetadata(cat.Metadata)
	walkOSCALGroups(cat.Groups, "", &result)
	if result.ErrorMessage != "" {
		return result
	}
	if len(result.Requirements) == 0 {
		result.ErrorMessage = "Der OSCAL-Katalog enthält keine Anforderungen."
		return result
	}
	result.Success = true
	return result
}

func catalogVersionFromMetadata(meta oscalMetadata) string {
	for _, raw := range []string{meta.LastModified, meta.Version} {
		raw = strings.TrimSpace(raw)
		if catalogDatePattern.MatchString(raw) {
			return raw[:10]
		}
	}
	return StandardGrundschutzPP
}

func walkOSCALGroups(groups []oscalGroup, practiceTitle string, result *ImportResult) {
	for _, group := range groups {
		if result.ErrorMessage != "" {
			return
		}
		groupName := practiceTitle
		if groupName == "" {
			groupName = strings.TrimSpace(group.Title)
		}
		if len(group.Controls) > 0 {
			externalID := strings.TrimSpace(group.ID)
			if externalID == "" {
				result.ErrorMessage = "Eine OSCAL-Gruppe mit Anforderungen hat keine Kennung."
				return
			}
			baustein := domain.Baustein{
				Standard:       StandardGrundschutzPP,
				ExternalID:     externalID,
				Title:          strings.TrimSpace(group.Title),
				GroupName:      groupName,
				CatalogVersion: result.CatalogVersion,
			}
			result.Bausteine = append(result.Bausteine, baustein)
			walkOSCALControls(group.Controls, baustein, nil, result)
		}
		nextPractice := practiceTitle
		if nextPractice == "" {
			nextPractice = strings.TrimSpace(group.Title)
		}
		walkOSCALGroups(group.Groups, nextPractice, result)
	}
}

func walkOSCALControls(controls []oscalControl, baustein domain.Baustein, inherited map[string]string, result *ImportResult) {
	for _, control := range controls {
		if result.ErrorMessage != "" {
			return
		}
		externalID := strings.TrimSpace(control.ID)
		if externalID == "" {
			result.ErrorMessage = fmt.Sprintf("Eine Anforderung in %s hat keine Kennung.", baustein.ExternalID)
			return
		}
		params := mergeParams(inherited, control.Params)
		title := strings.TrimSpace(control.Title)
		result.Requirements = append(result.Requirements, domain.Requirement{
			Standard:           StandardGrundschutzPP,
			ExternalID:         externalID,
			BausteinExternalID: baustein.ExternalID,
			Title:              title,
			Text:               controlText(control, params),
			Level:              levelFromProps(control.Props),
			Withdrawn:          strings.HasPrefix(strings.ToUpper(title), "ENTFALLEN"),
		})
		walkOSCALControls(control.Controls, baustein, params, result)
	}
}

func mergeParams(inherited map[string]string, params []oscalParam) map[string]string {
	out := make(map[string]string, len(inherited)+len(params))
	for id, value := range inherited {
		out[id] = value
	}
	for _, param := range params {
		id := strings.TrimSpace(param.ID)
		if id == "" {
			continue
		}
		parts := make([]string, 0, len(param.Values))
		for _, value := range param.Values {
			value = strings.TrimSpace(value)
			if value != "" {
				parts = append(parts, value)
			}
		}
		if len(parts) > 0 {
			out[id] = strings.Join(parts, ", ")
			continue
		}
		// Grundschutz++ trägt den einzusetzenden Text im label.
		// values überschreibt das, wenn ein Profil einen konkreten Wert setzt.
		if label := strings.TrimSpace(param.Label); label != "" {
			out[id] = label
		}
	}
	return out
}

func controlText(control oscalControl, params map[string]string) string {
	var statements, guidance []string
	for _, part := range control.Parts {
		prose := strings.TrimSpace(substituteParams(part.Prose, params))
		if prose == "" {
			continue
		}
		switch part.Name {
		case "guidance":
			guidance = append(guidance, prose)
		default:
			statements = append(statements, prose)
		}
	}
	text := strings.Join(statements, "\n\n")
	if len(guidance) > 0 {
		hint := "Umsetzungshinweis:\n" + strings.Join(guidance, "\n\n")
		if text == "" {
			return hint
		}
		return text + "\n\n" + hint
	}
	return text
}

func substituteParams(prose string, params map[string]string) string {
	if prose == "" || len(params) == 0 {
		return prose
	}
	return paramInsertPattern.ReplaceAllStringFunc(prose, func(match string) string {
		sub := paramInsertPattern.FindStringSubmatch(match)
		if len(sub) < 2 {
			return match
		}
		if value := params[strings.TrimSpace(sub[1])]; value != "" {
			return value
		}
		return match
	})
}

func levelFromProps(props []oscalProp) string {
	for _, prop := range props {
		if prop.Name != "sec_level" {
			continue
		}
		switch strings.TrimSpace(prop.Value) {
		case "", "Unbekannt":
			return "Unbekannt"
		case "erhöht", "Erhöht":
			return "Erhöht"
		default:
			return strings.TrimSpace(prop.Value)
		}
	}
	return "Unbekannt"
}
