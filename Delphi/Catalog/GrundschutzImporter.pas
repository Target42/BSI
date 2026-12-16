unit GrundschutzImporter;

interface

uses
  System.SysUtils, System.Classes, System.RegularExpressions, Xml.XMLIntf, Xml.XMLDoc,
  IsmsDomain;

type
  TGrundschutzImporter = class
  private
    class function ElementTitle(const ANode: IXMLNode): string;
    class function SectionTitle(const ANode: IXMLNode): string;
    class function CollectText(const ANode: IXMLNode): string;
    class function CollectParagraphs(const ANode: IXMLNode): TArray<string>;
    class function StripMarkup(const AText: string): string;
    class procedure WalkNode(const ANode: IXMLNode; const AGroupName: string;
      ACurrentBausteinIndex: Integer; ACurrentLevel: TRequirementLevel;
      var ABausteine: TArray<TBaustein>; var ARequirements: TArray<TRequirement>);
    class function TryParseBaustein(const ATitle, AGroupName: string; out ABaustein: TBaustein): Boolean;
    class function TryParseRequirement(const ATitle: string; const ABaustein: TBaustein;
      ALevel: TRequirementLevel; const ASectionNode: IXMLNode; out ARequirement: TRequirement): Boolean;
  public
    class function ImportFromFile(const AFilePath: string): TGrundschutzImportResult;
  end;

implementation

uses
  System.JSON, System.IOUtils, System.Generics.Collections;

const
  BausteinTitlePattern = '^(?<id>[A-Z]{2,4}(?:\.\d+)+)\s+(?<title>.+)$';
  RequirementTitlePattern = '^(?<id>[A-Z]{2,4}(?:\.\d+)+\.A\d+)\s+(?<title>.+)$';
  LevelMarkerPattern = '\(([BSH])\)';
  RolePattern = '\[(?<role>[^\]]+)\]';

class function TGrundschutzImporter.ElementTitle(const ANode: IXMLNode): string;
var
  I: Integer;
  Child: IXMLNode;
begin
  Result := '';
  if ANode = nil then
    Exit;
  if (ANode.NodeName <> 'section') and (ANode.NodeName <> 'chapter') then
    Exit;
  for I := 0 to ANode.ChildNodes.Count - 1 do
  begin
    Child := ANode.ChildNodes[I];
    if Child.NodeName = 'title' then
      Exit(Trim(Child.Text));
  end;
end;

class function TGrundschutzImporter.SectionTitle(const ANode: IXMLNode): string;
begin
  Result := ElementTitle(ANode);
end;

class function TGrundschutzImporter.CollectText(const ANode: IXMLNode): string;
var
  I: Integer;
  Child: IXMLNode;
  Part: string;
begin
  Result := '';
  if ANode = nil then
    Exit;
  if ANode.NodeType = ntText then
    Exit(Trim(ANode.Text));
  if ANode.NodeName = 'linebreak' then
    Exit(#10);
  for I := 0 to ANode.ChildNodes.Count - 1 do
  begin
    Child := ANode.ChildNodes[I];
    Part := CollectText(Child);
    if Part = '' then
      Continue;
    if (Result <> '') and (not Part.StartsWith(#10)) and (not Result.EndsWith(#10)) then
      Result := Result + ' ';
    Result := Result + Part;
  end;
  Result := Trim(Result);
end;

class function TGrundschutzImporter.CollectParagraphs(const ANode: IXMLNode): TArray<string>;
var
  I: Integer;
  Child: IXMLNode;
  Text: string;
  Parts: TArray<string>;
  SubParts: TArray<string>;
begin
  SetLength(Parts, 0);
  if ANode = nil then
    Exit(Parts);
  if ANode.NodeName = 'para' then
  begin
    Text := CollectText(ANode);
    if Text <> '' then
    begin
      SetLength(Parts, 1);
      Parts[0] := Text;
    end;
    Exit(Parts);
  end;
  for I := 0 to ANode.ChildNodes.Count - 1 do
  begin
    Child := ANode.ChildNodes[I];
    SubParts := CollectParagraphs(Child);
    Parts := Parts + SubParts;
  end;
  Result := Parts;
end;

class function TGrundschutzImporter.StripMarkup(const AText: string): string;
begin
  Result := Trim(TRegEx.Replace(AText, '<[^>]+>', '', [roMultiLine]));
end;

class function TGrundschutzImporter.TryParseBaustein(const ATitle, AGroupName: string;
  out ABaustein: TBaustein): Boolean;
var
  Match: TMatch;
begin
  Result := False;
  FillChar(ABaustein, SizeOf(ABaustein), 0);
  if TRegEx.IsMatch(ATitle, RequirementTitlePattern) then
    Exit;
  Match := TRegEx.Match(ATitle, BausteinTitlePattern);
  if not Match.Success then
    Exit;
  ABaustein.Standard := stITGrundschutz;
  ABaustein.ExternalId := Match.Groups['id'].Value;
  ABaustein.Title := Trim(Match.Groups['title'].Value);
  ABaustein.GroupName := AGroupName;
  ABaustein.CatalogVersion := '2023';
  Result := True;
end;

class function TGrundschutzImporter.TryParseRequirement(const ATitle: string;
  const ABaustein: TBaustein; ALevel: TRequirementLevel; const ASectionNode: IXMLNode;
  out ARequirement: TRequirement): Boolean;
var
  Match, LevelMatch, RoleMatch: TMatch;
  Paragraphs: TArray<string>;
  Body: string;
begin
  Result := False;
  FillChar(ARequirement, SizeOf(ARequirement), 0);
  Match := TRegEx.Match(ATitle, RequirementTitlePattern);
  if not Match.Success then
    Exit;
  ARequirement.Standard := stITGrundschutz;
  ARequirement.ExternalId := Match.Groups['id'].Value;
  ARequirement.BausteinExternalId := ABaustein.ExternalId;
  ARequirement.Title := Trim(Match.Groups['title'].Value);
  Paragraphs := CollectParagraphs(ASectionNode);
  Body := StripMarkup(string.Join(sLineBreak + sLineBreak, Paragraphs));
  ARequirement.Text := Body;
  ARequirement.Withdrawn := ARequirement.Title.ToUpper.StartsWith('ENTFALLEN');
  LevelMatch := TRegEx.Match(ATitle, LevelMarkerPattern);
  if LevelMatch.Success then
    ARequirement.Level := RequirementLevelFromMarker(LevelMatch.Groups[1].Value[1])
  else
    ARequirement.Level := ALevel;
  RoleMatch := TRegEx.Match(ATitle, RolePattern);
  if RoleMatch.Success then
    ARequirement.ResponsibleRole := Trim(RoleMatch.Groups['role'].Value);
  Result := True;
end;

class procedure TGrundschutzImporter.WalkNode(const ANode: IXMLNode; const AGroupName: string;
  ACurrentBausteinIndex: Integer; ACurrentLevel: TRequirementLevel;
  var ABausteine: TArray<TBaustein>; var ARequirements: TArray<TRequirement>);
var
  I: Integer;
  Child: IXMLNode;
  ActiveGroup: string;
  ActiveBausteinIndex: Integer;
  ActiveLevel: TRequirementLevel;
  Title: string;
  ParsedBaustein: TBaustein;
  ParsedRequirement: TRequirement;
  SectionLevel: TRequirementLevel;
begin
  if ANode = nil then
    Exit;
  ActiveGroup := AGroupName;
  ActiveBausteinIndex := ACurrentBausteinIndex;
  ActiveLevel := ACurrentLevel;
  if ANode.NodeName = 'chapter' then
  begin
    Title := ElementTitle(ANode);
    if Title <> '' then
      ActiveGroup := Title;
  end;
  if ANode.NodeName = 'section' then
  begin
    Title := SectionTitle(ANode);
    if TryParseBaustein(Title, ActiveGroup, ParsedBaustein) then
    begin
      SetLength(ABausteine, Length(ABausteine) + 1);
      ABausteine[High(ABausteine)] := ParsedBaustein;
      ActiveBausteinIndex := High(ABausteine);
      ActiveLevel := rlUnknown;
    end
    else if Title = 'Anforderungen' then
      ActiveLevel := rlUnknown
    else
    begin
      SectionLevel := RequirementLevelFromSectionTitle(Title);
      if SectionLevel <> rlUnknown then
        ActiveLevel := SectionLevel;
      if (ActiveBausteinIndex >= 0) and
         TryParseRequirement(Title, ABausteine[ActiveBausteinIndex], ActiveLevel, ANode, ParsedRequirement) then
      begin
        SetLength(ARequirements, Length(ARequirements) + 1);
        ARequirements[High(ARequirements)] := ParsedRequirement;
      end;
    end;
  end;
  for I := 0 to ANode.ChildNodes.Count - 1 do
  begin
    Child := ANode.ChildNodes[I];
    WalkNode(Child, ActiveGroup, ActiveBausteinIndex, ActiveLevel, ABausteine, ARequirements);
  end;
end;

function JsonText(AObj: TJSONObject; const AName: string): string;
var
  Value: TJSONValue;
begin
  Result := '';
  if AObj = nil then
    Exit;
  Value := AObj.GetValue(AName);
  if Value <> nil then
    Result := Value.Value;
end;

function CatalogVersionFromMetadata(AMeta: TJSONObject): string;
  function Dated(const AValue: string): string;
  begin
    if TRegEx.IsMatch(AValue, '^\d{4}-\d{2}-\d{2}') then
      Result := Copy(AValue, 1, 10)
    else
      Result := '';
  end;
begin
  Result := Dated(JsonText(AMeta, 'last-modified'));
  if Result = '' then
    Result := Dated(JsonText(AMeta, 'version'));
  if Result = '' then
    Result := 'Grundschutz++';
end;

function LevelFromOscalProps(AProps: TJSONArray): TRequirementLevel;
var
  I: Integer;
  Prop: TJSONObject;
  Level: string;
begin
  Result := rlUnknown;
  if AProps = nil then
    Exit;
  for I := 0 to AProps.Count - 1 do
  begin
    if not (AProps.Items[I] is TJSONObject) then
      Continue;
    Prop := TJSONObject(AProps.Items[I]);
    if JsonText(Prop, 'name') <> 'sec_level' then
      Continue;
    Level := Trim(JsonText(Prop, 'value'));
    if (Level = 'erhöht') or (Level = 'Erhöht') then
      Exit(rlErhoeht);
    if Level = '' then
      Exit(rlUnknown);
    Exit(RequirementLevelFromString(Level));
  end;
end;

function MergeOscalParams(AInherited: TDictionary<string, string>; AParams: TJSONArray): TDictionary<string, string>;
var
  Pair: TPair<string, string>;
  I, J: Integer;
  Param: TJSONObject;
  Values: TJSONArray;
  Parts: TArray<string>;
  Id, Text: string;
begin
  Result := TDictionary<string, string>.Create;
  if AInherited <> nil then
    for Pair in AInherited do
      Result.AddOrSetValue(Pair.Key, Pair.Value);
  if AParams = nil then
    Exit;
  for I := 0 to AParams.Count - 1 do
  begin
    if not (AParams.Items[I] is TJSONObject) then
      Continue;
    Param := TJSONObject(AParams.Items[I]);
    Id := Trim(JsonText(Param, 'id'));
    if Id = '' then
      Continue;
    SetLength(Parts, 0);
    if Param.GetValue('values') is TJSONArray then
    begin
      Values := TJSONArray(Param.GetValue('values'));
      for J := 0 to Values.Count - 1 do
      begin
        Text := Trim(Values.Items[J].Value);
        if Text <> '' then
        begin
          SetLength(Parts, Length(Parts) + 1);
          Parts[High(Parts)] := Text;
        end;
      end;
    end;
    if Length(Parts) > 0 then
      Result.AddOrSetValue(Id, string.Join(', ', Parts))
    else
    begin
      Text := Trim(JsonText(Param, 'label'));
      if Text <> '' then
        Result.AddOrSetValue(Id, Text);
    end;
  end;
end;

function SubstituteOscalParams(const AProse: string; AParams: TDictionary<string, string>): string;
var
  Regex: TRegEx;
  Match: TMatch;
  Value: string;
  Offset: Integer;
begin
  Result := AProse;
  if (AParams = nil) or (AParams.Count = 0) or (AProse = '') then
    Exit;
  Regex := TRegEx.Create('\{\{\s*insert:\s*param,\s*([^}]+?)\s*\}\}');
  Result := '';
  Offset := 1;
  Match := Regex.Match(AProse);
  while Match.Success do
  begin
    Result := Result + Copy(AProse, Offset, Match.Index - Offset);
    if AParams.TryGetValue(Trim(Match.Groups[1].Value), Value) and (Value <> '') then
      Result := Result + Value
    else
      Result := Result + Match.Value;
    Offset := Match.Index + Match.Length;
    Match := Match.NextMatch;
  end;
  Result := Result + Copy(AProse, Offset, MaxInt);
end;

function OscalControlText(AControl: TJSONObject; AParams: TDictionary<string, string>): string;
var
  Parts: TJSONArray;
  I: Integer;
  Part: TJSONObject;
  Prose, StatementText, GuidanceText: string;
begin
  Result := '';
  if (AControl = nil) or not (AControl.GetValue('parts') is TJSONArray) then
    Exit;
  Parts := TJSONArray(AControl.GetValue('parts'));
  StatementText := '';
  GuidanceText := '';
  for I := 0 to Parts.Count - 1 do
  begin
    if not (Parts.Items[I] is TJSONObject) then
      Continue;
    Part := TJSONObject(Parts.Items[I]);
    Prose := Trim(SubstituteOscalParams(JsonText(Part, 'prose'), AParams));
    if Prose = '' then
      Continue;
    if JsonText(Part, 'name') = 'guidance' then
    begin
      if GuidanceText <> '' then
        GuidanceText := GuidanceText + sLineBreak + sLineBreak;
      GuidanceText := GuidanceText + Prose;
    end
    else
    begin
      if StatementText <> '' then
        StatementText := StatementText + sLineBreak + sLineBreak;
      StatementText := StatementText + Prose;
    end;
  end;
  Result := StatementText;
  if GuidanceText <> '' then
  begin
    if Result <> '' then
      Result := Result + sLineBreak + sLineBreak;
    Result := Result + 'Umsetzungshinweis:' + sLineBreak + GuidanceText;
  end;
end;

procedure AppendRequirement(var ARequirements: TArray<TRequirement>; const ARequirement: TRequirement);
begin
  SetLength(ARequirements, Length(ARequirements) + 1);
  ARequirements[High(ARequirements)] := ARequirement;
end;

procedure WalkOscalControls(AControls: TJSONArray; const ABaustein: TBaustein;
  AInherited: TDictionary<string, string>; var ARequirements: TArray<TRequirement>; var AError: string);
forward;

procedure WalkOscalGroups(AGroups: TJSONArray; const APracticeTitle: string;
  const ACatalogVersion: string; var ABausteine: TArray<TBaustein>;
  var ARequirements: TArray<TRequirement>; var AError: string);
var
  I: Integer;
  Group: TJSONObject;
  GroupName, NextPractice, ExternalId: string;
  Controls: TJSONArray;
  Baustein: TBaustein;
begin
  if (AGroups = nil) or (AError <> '') then
    Exit;
  for I := 0 to AGroups.Count - 1 do
  begin
    if AError <> '' then
      Exit;
    if not (AGroups.Items[I] is TJSONObject) then
      Continue;
    Group := TJSONObject(AGroups.Items[I]);
    GroupName := APracticeTitle;
    if GroupName = '' then
      GroupName := Trim(JsonText(Group, 'title'));
    Controls := nil;
    if Group.GetValue('controls') is TJSONArray then
      Controls := TJSONArray(Group.GetValue('controls'));
    if (Controls <> nil) and (Controls.Count > 0) then
    begin
      ExternalId := Trim(JsonText(Group, 'id'));
      if ExternalId = '' then
      begin
        AError := 'Eine OSCAL-Gruppe mit Anforderungen hat keine Kennung.';
        Exit;
      end;
      FillChar(Baustein, SizeOf(Baustein), 0);
      Baustein.Standard := stGrundschutzPP;
      Baustein.ExternalId := ExternalId;
      Baustein.Title := Trim(JsonText(Group, 'title'));
      Baustein.GroupName := GroupName;
      Baustein.CatalogVersion := ACatalogVersion;
      SetLength(ABausteine, Length(ABausteine) + 1);
      ABausteine[High(ABausteine)] := Baustein;
      WalkOscalControls(Controls, Baustein, nil, ARequirements, AError);
    end;
    NextPractice := APracticeTitle;
    if NextPractice = '' then
      NextPractice := Trim(JsonText(Group, 'title'));
    if Group.GetValue('groups') is TJSONArray then
      WalkOscalGroups(TJSONArray(Group.GetValue('groups')), NextPractice, ACatalogVersion,
        ABausteine, ARequirements, AError);
  end;
end;

procedure WalkOscalControls(AControls: TJSONArray; const ABaustein: TBaustein;
  AInherited: TDictionary<string, string>; var ARequirements: TArray<TRequirement>; var AError: string);
var
  I: Integer;
  Control: TJSONObject;
  ExternalId, Title: string;
  Params: TDictionary<string, string>;
  Requirement: TRequirement;
  Props, Children: TJSONArray;
begin
  if (AControls = nil) or (AError <> '') then
    Exit;
  for I := 0 to AControls.Count - 1 do
  begin
    if AError <> '' then
      Exit;
    if not (AControls.Items[I] is TJSONObject) then
      Continue;
    Control := TJSONObject(AControls.Items[I]);
    ExternalId := Trim(JsonText(Control, 'id'));
    if ExternalId = '' then
    begin
      AError := 'Eine Anforderung in ' + ABaustein.ExternalId + ' hat keine Kennung.';
      Exit;
    end;
    Params := nil;
    if Control.GetValue('params') is TJSONArray then
      Params := MergeOscalParams(AInherited, TJSONArray(Control.GetValue('params')))
    else
      Params := MergeOscalParams(AInherited, nil);
    try
      Title := Trim(JsonText(Control, 'title'));
      FillChar(Requirement, SizeOf(Requirement), 0);
      Requirement.Standard := stGrundschutzPP;
      Requirement.ExternalId := ExternalId;
      Requirement.BausteinExternalId := ABaustein.ExternalId;
      Requirement.Title := Title;
      Requirement.Text := OscalControlText(Control, Params);
      Props := nil;
      if Control.GetValue('props') is TJSONArray then
        Props := TJSONArray(Control.GetValue('props'));
      Requirement.Level := LevelFromOscalProps(Props);
      Requirement.Withdrawn := Title.ToUpper.StartsWith('ENTFALLEN');
      AppendRequirement(ARequirements, Requirement);
      Children := nil;
      if Control.GetValue('controls') is TJSONArray then
        Children := TJSONArray(Control.GetValue('controls'));
      WalkOscalControls(Children, ABaustein, Params, ARequirements, AError);
    finally
      Params.Free;
    end;
  end;
end;

function ImportOscalText(const AText: string): TGrundschutzImportResult;
var
  Root: TJSONValue;
  Obj, Catalog, Meta: TJSONObject;
  Bausteine: TArray<TBaustein>;
  Requirements: TArray<TRequirement>;
  ErrorText: string;
begin
  FillChar(Result, SizeOf(Result), 0);
  Root := TJSONObject.ParseJSONValue(AText);
  if Root = nil then
  begin
    Result.ErrorMessage := 'OSCAL-JSON konnte nicht gelesen werden.';
    Exit;
  end;
  try
    if not (Root is TJSONObject) then
    begin
      Result.ErrorMessage := 'OSCAL-JSON konnte nicht gelesen werden.';
      Exit;
    end;
    Obj := TJSONObject(Root);
    if Obj.GetValue('catalog') = nil then
    begin
      if Obj.GetValue('profile') <> nil then
        Result.ErrorMessage :=
          'Das ist ein OSCAL-Profil. Bitte den aufgelösten Katalog importieren (Grundschutz++-resolved_catalog.json).'
      else
        Result.ErrorMessage := 'Kein OSCAL-Katalog in der Datei.';
      Exit;
    end;
    if not (Obj.GetValue('catalog') is TJSONObject) then
    begin
      Result.ErrorMessage := 'OSCAL-Katalog konnte nicht gelesen werden.';
      Exit;
    end;
    Catalog := TJSONObject(Obj.GetValue('catalog'));
    Meta := nil;
    if Catalog.GetValue('metadata') is TJSONObject then
      Meta := TJSONObject(Catalog.GetValue('metadata'));
    Result.CatalogVersion := CatalogVersionFromMetadata(Meta);
    SetLength(Bausteine, 0);
    SetLength(Requirements, 0);
    ErrorText := '';
    if Catalog.GetValue('groups') is TJSONArray then
      WalkOscalGroups(TJSONArray(Catalog.GetValue('groups')), '', Result.CatalogVersion,
        Bausteine, Requirements, ErrorText);
    if ErrorText <> '' then
    begin
      Result.ErrorMessage := ErrorText;
      Exit;
    end;
    if Length(Requirements) = 0 then
    begin
      Result.ErrorMessage := 'Der OSCAL-Katalog enthält keine Anforderungen.';
      Exit;
    end;
    Result.Bausteine := Bausteine;
    Result.Requirements := Requirements;
    Result.Success := True;
  finally
    Root.Free;
  end;
end;

class function TGrundschutzImporter.ImportFromFile(const AFilePath: string): TGrundschutzImportResult;
var
  Doc: IXMLDocument;
  Bausteine: TArray<TBaustein>;
  Requirements: TArray<TRequirement>;
  Text, Trimmed: string;
begin
  FillChar(Result, SizeOf(Result), 0);
  Result.CatalogVersion := '2023';
  if not FileExists(AFilePath) then
  begin
    Result.ErrorMessage := 'Datei konnte nicht geöffnet werden: ' + AFilePath;
    Exit;
  end;
  Text := TFile.ReadAllText(AFilePath, TEncoding.UTF8);
  Trimmed := Trim(Text);
  if (Trimmed <> '') and (Trimmed[1] = '{') then
    Exit(ImportOscalText(Text));
  Doc := TXMLDocument.Create(nil);
  try
    Doc.Active := True;
    Doc.LoadFromFile(AFilePath);
    if Doc.DocumentElement.NodeName <> 'book' then
    begin
      Result.ErrorMessage := 'Unerwartete Wurzel: ' + Doc.DocumentElement.NodeName;
      Exit;
    end;
    SetLength(Bausteine, 0);
    SetLength(Requirements, 0);
    WalkNode(Doc.DocumentElement, '', -1, rlUnknown, Bausteine, Requirements);
    Result.Bausteine := Bausteine;
    Result.Requirements := Requirements;
    Result.Success := True;
  except
    on E: Exception do
      Result.ErrorMessage := E.Message;
  end;
end;

end.
