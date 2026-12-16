package catalog

import (
	"os"
	"path/filepath"
	"testing"
)

func TestImportOSCALCatalog(t *testing.T) {
	result := ImportFromFile(filepath.Join("testdata", "minimal-oscal.json"))
	if !result.Success {
		t.Fatalf("import failed: %s", result.ErrorMessage)
	}
	if result.Standard != StandardGrundschutzPP {
		t.Fatalf("standard: %q", result.Standard)
	}
	if result.CatalogVersion != "2026-12-04" {
		t.Fatalf("version: %q", result.CatalogVersion)
	}
	if len(result.Bausteine) != 1 || result.Bausteine[0].ExternalID != "GC.1" {
		t.Fatalf("bausteine: %+v", result.Bausteine)
	}
	if result.Bausteine[0].GroupName != "Governance und Compliance" || result.Bausteine[0].Title != "Grundlagen" {
		t.Fatalf("baustein labels: %+v", result.Bausteine[0])
	}
	if len(result.Requirements) != 2 {
		t.Fatalf("requirements: %+v", result.Requirements)
	}
	parent := result.Requirements[0]
	if parent.ExternalID != "GC.1.1" || parent.Level != "normal-SdT" || parent.BausteinExternalID != "GC.1" {
		t.Fatalf("parent: %+v", parent)
	}
	if parent.Text != "Governance und Compliance MUSS ein ISMS nach BSI Grundschutz++ verankern.\n\nUmsetzungshinweis:\nDiese Anforderung ist der Ausgangspunkt." {
		t.Fatalf("text: %q", parent.Text)
	}
	child := result.Requirements[1]
	if child.ExternalID != "GC.1.1.1" || child.Level != "Erhöht" || child.BausteinExternalID != "GC.1" {
		t.Fatalf("child: %+v", child)
	}
	if child.Text != "Die Leitlinie ist der Leitung freigegeben." {
		t.Fatalf("label param: %q", child.Text)
	}
}

func TestImportOSCALProfileIsRejected(t *testing.T) {
	dir := t.TempDir()
	path := filepath.Join(dir, "profile.json")
	if err := os.WriteFile(path, []byte(`{"profile":{"uuid":"x"}}`), 0o644); err != nil {
		t.Fatal(err)
	}
	result := ImportFromFile(path)
	if result.Success || result.ErrorMessage == "" {
		t.Fatalf("profile should fail: %+v", result)
	}
}
