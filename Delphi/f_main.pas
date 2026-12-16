unit f_main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.Generics.Collections, System.Math, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.Menus, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Grids, Vcl.CheckLst,
  IsmsDomain, AppContext, AppPaths, FireDAC.UI.Intf, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Intf, FireDAC.Comp.UI, Vcl.ToolWin, SearchEditHelper, GridHelper,
  HttpTeamService, ApiClient;

type
  TMainForm = class(TForm)
    ToolBar: TToolBar;
    btnToolNewProject: TToolButton;
    btnToolOpenProject: TToolButton;
    btnToolRefresh: TToolButton;
    btnToolAddTarget: TToolButton;
    btnToolImportCatalog: TToolButton;
    StatusBar: TStatusBar;
    pnlLeft: TPanel;
    grpTargets: TGroupBox;
    lblProjectProgress: TLabel;
    pbProjectProgress: TProgressBar;
    tvTargets: TTreeView;
    grpBausteine: TGroupBox;
    edtBausteinSearch: TEdit;
    lblStatusFilter: TLabel;
    chkFilterRequired: TCheckBox;
    chkFilterPossible: TCheckBox;
    chkFilterNotApplicable: TCheckBox;
    chkFilterUndefined: TCheckBox;
    chkHighlightRecommendations: TCheckBox;
    tvBausteine: TTreeView;
    mnuBaustein: TPopupMenu;
    mnuTargets: TPopupMenu;
    mniTargetAdd: TMenuItem;
    mniTargetEdit: TMenuItem;
    mniTargetMove: TMenuItem;
    mniTargetDelete: TMenuItem;
    mniTargetLock: TMenuItem;
    mniTargetSep: TMenuItem;
    mniTargetRecommendations: TMenuItem;
    mniBausteinView: TMenuItem;
    mniBausteinSep1: TMenuItem;
    mniBausteinRequired: TMenuItem;
    mniBausteinPossible: TMenuItem;
    mniBausteinNotApplicable: TMenuItem;
    mniBausteinSep2: TMenuItem;
    mniBausteinReset: TMenuItem;
    splMain: TSplitter;
    pnlCenter: TPanel;
    grpRequirements: TGroupBox;
    lblTargetProgress: TLabel;
    pbTargetProgress: TProgressBar;
    lblBaustein: TLabel;
    cboAssignedBausteine: TComboBox;
    lblReqStatusFilter: TLabel;
    chkReqFilterOpen: TCheckBox;
    chkReqFilterPartial: TCheckBox;
    chkReqFilterFulfilled: TCheckBox;
    chkReqFilterNotApplicable: TCheckBox;
    sgRequirements: TStringGrid;
    splCenter: TSplitter;
    pnlDetail: TPanel;
    lblRequirementText: TLabel;
    reRequirementText: TRichEdit;
    lblStatus: TLabel;
    cboAssessmentStatus: TComboBox;
    lblResponsible: TLabel;
    edtResponsible: TEdit;
    chkHasDueDate: TCheckBox;
    dtpDueDate: TDateTimePicker;
    lblAssessmentNote: TLabel;
    memAssessmentNote: TMemo;
    btnExpandNote: TButton;
    grpMeasures: TGroupBox;
    sgMeasures: TStringGrid;
    btnAddMeasure: TButton;
    btnEditMeasure: TButton;
    btnDeleteMeasure: TButton;
    MainMenu: TMainMenu;
    mnuFile: TMenuItem;
    mnuImportCatalog: TMenuItem;
    mnuNewProject: TMenuItem;
    mnuOpenProject: TMenuItem;
    mnuCloseProject: TMenuItem;
    mnuSep1: TMenuItem;
    mnuExit: TMenuItem;
    mnuProject: TMenuItem;
    mnuRefreshProject: TMenuItem;
    mnuSepRefresh: TMenuItem;
    mnuEditProject: TMenuItem;
    mnuDeleteProject: TMenuItem;
    mnuManageMembers: TMenuItem;
    mnuSwitchUser: TMenuItem;
    mnuRelogin: TMenuItem;
    mnuSepSession: TMenuItem;
    mnuAddTarget: TMenuItem;
    mnuEditTarget: TMenuItem;
    mnuMoveTarget: TMenuItem;
    mnuDeleteTarget: TMenuItem;
    mnuLockTarget: TMenuItem;
    mnuSep3: TMenuItem;
    mnuApplyRecommendations: TMenuItem;
    mnuReports: TMenuItem;
    mnuSollIst: TMenuItem;
    mnuCockpit: TMenuItem;
    mnuCatalog: TMenuItem;
    mnuViewBaustein: TMenuItem;
    mnuCatalogSearch: TMenuItem;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DoImportCatalog(Sender: TObject);
    procedure DoCreateProject(Sender: TObject);
    procedure DoOpenProject(Sender: TObject);
    procedure DoCloseProject(Sender: TObject);
    procedure DoEditProject(Sender: TObject);
    procedure DoManageMembers(Sender: TObject);
    procedure DoDeleteProject(Sender: TObject);
    procedure DoAddTarget(Sender: TObject);
    procedure DoEditTarget(Sender: TObject);
    procedure DoMoveTarget(Sender: TObject);
    procedure DoRefreshProject(Sender: TObject);
    procedure DoDeleteTarget(Sender: TObject);
    procedure DoToggleModelLock(Sender: TObject);
    procedure DoShowSollIstReport(Sender: TObject);
    procedure DoShowCockpit(Sender: TObject);
    procedure tvTargetsClick(Sender: TObject);
    procedure tvTargetsChange(Sender: TObject; Node: TTreeNode);
    procedure tvBausteineChange(Sender: TObject; Node: TTreeNode);
    procedure tvBausteineClick(Sender: TObject);
    procedure tvBausteineDblClick(Sender: TObject);
    procedure tvBausteineCustomDrawItem(Sender: TCustomTreeView; Node: TTreeNode; State: TCustomDrawState;
      var DefaultDraw: Boolean);
    procedure tvBausteineContextPopup(Sender: TObject; MousePos: TPoint; var Handled: Boolean);
    procedure sgRequirementsSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure sgRequirementsDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
    procedure cboAssessmentStatusChange(Sender: TObject);
    procedure edtResponsibleExit(Sender: TObject);
    procedure memAssessmentNoteExit(Sender: TObject);
    procedure memAssessmentNoteChange(Sender: TObject);
    procedure btnExpandNoteClick(Sender: TObject);
    procedure chkHasDueDateClick(Sender: TObject);
    procedure dtpDueDateChange(Sender: TObject);
    procedure edtBausteinSearchChange(Sender: TObject);
    procedure chkFilterStatusClick(Sender: TObject);
    procedure chkReqFilterStatusClick(Sender: TObject);
    procedure DoAddMeasure(Sender: TObject);
    procedure DoEditMeasure(Sender: TObject);
    procedure DoDeleteMeasure(Sender: TObject);
    procedure sgMeasuresDblClick(Sender: TObject);
    procedure endProgramm(Sender: TObject);
    procedure DoViewBaustein(Sender: TObject);
    procedure DoCatalogSearch(Sender: TObject);
    procedure DoApplyRecommendations(Sender: TObject);
    procedure DoRelogin(Sender: TObject);
    procedure DoSwitchUser(Sender: TObject);
    procedure CheckRemoteSession(Sender: TObject);
    procedure tvTargetsContextPopup(Sender: TObject; MousePos: TPoint; var Handled: Boolean);
    procedure tvTargetsStartDrag(Sender: TObject; var DragObject: TDragObject);
    procedure tvTargetsDragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState;
      var Accept: Boolean);
    procedure tvTargetsDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure cboAssignedBausteineChange(Sender: TObject);
    procedure chkHighlightRecommendationsClick(Sender: TObject);
    procedure BausteinViewMenuClick(Sender: TObject);
    procedure ApplicabilityRequiredClick(Sender: TObject);
    procedure ApplicabilityPossibleClick(Sender: TObject);
    procedure ApplicabilityNotApplicableClick(Sender: TObject);
    procedure ApplicabilityResetClick(Sender: TObject);
  private
    FContext: TAppContext;
    FActiveProject: TProject;
    FActiveTarget: TTargetObject;
    FActiveBausteinId: Integer;
    FActiveRequirementId: Integer;
    FCatalogBausteine: TArray<TBaustein>;
    FCatalogRequirements: TArray<TRequirement>;
    FCurrentRequirements: TArray<TRequirement>;
    FCurrentMeasures: TArray<TMeasure>;
    FApplicabilityMap: TDictionary<Integer, TApplicabilityStatus>;
    FInheritedBausteine: TDictionary<Integer, TInheritedBaustein>;
    FReviews: TDictionary<Integer, TBausteinReview>;
    FReviewPanel: TPanel;
    lblReview: TLabel;
    lblReviewNote: TLabel;
    btnReviewSubmit: TButton;
    btnReviewReturn: TButton;
    btnReviewAccept: TButton;
    cboReviewer: TComboBox;
    btnReviewHistory: TButton;
    mnuNotifications: TMenuItem;
    FProjectMembers: TArray<TProjectMember>;
    FSuppressReviewerChange: Boolean;
    FMeasureCounts: TDictionary<Integer, Integer>;
    FSummariesByTarget: TDictionary<Integer, TReportSummary>;
    FRecommendedIds: TDictionary<Integer, Byte>;
    FRecommendationTiers: TDictionary<Integer, TBausteinRecommendationTier>;
    FLastBausteinByTarget: TDictionary<Integer, Integer>;
    FLastRequirementByTarget: TDictionary<Integer, Integer>;
    FSuppressAssessmentSave: Boolean;
    FLoadingRequirements: Boolean;
    FSuppressAssignedBausteinChange: Boolean;
    FCurrentAssessmentVersion: Integer;
    FSessionTimer: TTimer;
    FStatusTimer: TTimer;
    FStatusPreviousMessage: string;
    FLastConflictNotifiedRequirementId: Integer;
    FContextMenuBausteinId: Integer;
    FBlockTargetSelection: Boolean;
    FSuppressStatusFilterChange: Boolean;
    FDragSourceId: Integer;
    FDragObjects: TArray<TTargetObject>;
    FClearBausteinSearch: TSearchClearButton;

    procedure SetAppContext(const AContext: TAppContext);
    procedure ActivateWithContext;
    procedure InitializeUi;
    procedure ClearProjectSession;
    procedure UpdateProjectUi;
    procedure UpdateContextLabel;
    procedure UpdateSessionInfoLabel;
    procedure ShowTemporaryStatusMessage(const AMessage: string; ATimeoutMs: Integer = 5000);
    procedure StatusTimerElapsed(Sender: TObject);
    function CanEditActiveProject: Boolean;
    function CanOwnActiveProject: Boolean;
    function CanEditActiveModel: Boolean;
    function ActiveProjectRole: string;
    function CanDeleteActiveProject: Boolean;
    function CanManageProjectMembers: Boolean;
    procedure ReloadCatalog;
    procedure ReloadTargetObjects(APreferredTargetId: Integer = 0);
    procedure ReloadBausteinTree;
    procedure ReloadRecommendationMarkers;
    procedure ReloadApplicabilityFromServer;
    procedure PopulateAssignedBausteinBox;
    procedure ReloadProgress;
    procedure UpdateTargetProgress;
    procedure PersistSessionSelection;
    function FindBausteinById(ABausteinId: Integer): TBaustein;
    function BuildTargetTreeCaption(const Obj: TTargetObject): string;
    function TargetHasAssignedBausteine(ATargetId: Integer): Boolean;
    function FindAlternateTargetWithAssignments(const Objects: TArray<TTargetObject>;
      const ACurrent: TTargetObject): Integer;
    function FindAnyTargetWithAssignments(const Objects: TArray<TTargetObject>;
      AExcludeId: Integer): Integer;
    function FindDescendantTargetWithAssignments(const Objects: TArray<TTargetObject>;
      AParentId: Integer): Integer;
    function FindTargetById(const Objects: TArray<TTargetObject>; AId: Integer): TTargetObject;
    function FindRootScope(const Objects: TArray<TTargetObject>): TTargetObject;
    function ResolveParentForNewTarget(const Objects: TArray<TTargetObject>): TTargetObject;
    function CanDeleteActiveTarget: Boolean;
    function ApplyTargetObjectMove(AObjectId, ANewParentId: Integer;
      AShowErrors: Boolean): Boolean;
    function ParentIdForDropNode(Node: TTreeNode; const Objects: TArray<TTargetObject>;
      const AMoving: TTargetObject; out AParentId: Integer; out AError: string): Boolean;
    function IsLayerGroupNode(Node: TTreeNode; out AType: TTargetObjectType): Boolean;
    function BuildBausteinCaption(const B: TBaustein): string;
    function MatchingBausteinIdsForSearch(const ANeedle: string): TDictionary<Integer, Byte>;
    function StatusFilterActive: Boolean;
    function BausteinPassesStatusFilter(AStatus: TApplicabilityStatus): Boolean;
    function AnyBausteinMatchesStatusFilter: Boolean;
    procedure ClearStatusFilter;
    function AssessmentStatusFilterActive: Boolean;
    function RequirementPassesStatusFilter(AStatus: TAssessmentStatus): Boolean;
    procedure EnsureApplicableFilterFeasible;
    procedure ShowBausteinNotApplicableMessage(ABausteinDbId: Integer; AStatus: TApplicabilityStatus);
    procedure OpenBausteinView(const B: TBaustein; const AInitialSearch: string);
    procedure SelectBausteinInTree(ABausteinId: Integer);
    procedure SelectTargetInTree(ATargetId: Integer);
    procedure ApplyTargetSelection(ATargetId: Integer; AAutoSwitchIfEmpty: Boolean = False);
    procedure ApplyBausteinSelection(ABausteinId: Integer);
    procedure SelectRequirementRow(ARequirementId: Integer);
    procedure JumpToCockpitItem(const AItem: TCockpitItem);
    procedure EnsureRequirementFilterAllows(AStatus: TAssessmentStatus);
    procedure LoadRequirementsForBaustein(ABausteinDbId: Integer);
    procedure LoadRequirementDetails(ARow: Integer);
    procedure LoadMeasuresForCurrentRequirement;
    procedure ClearRequirementView;
    function SaveCurrentAssessment(ANotifyDialog: Boolean = False): Boolean;
    procedure SaveAssessmentFields;
    procedure SyncAssessmentUi(const AAssessment: TRequirementAssessment);
    procedure ApplyAssessmentConflict(const AAssessment: TRequirementAssessment;
      ARequirementDbId: Integer; AShowDialog: Boolean);
    function HasActiveProject: Boolean;
    function SelectedBausteinId: Integer;
    function IsBausteinApplicable(ABausteinDbId: Integer): Boolean;
    function IsInheritedBaustein(ABausteinDbId: Integer): Boolean;
    function AssessmentTargetId(ABausteinDbId: Integer): Integer;
    procedure ApplyInheritedUiState;
    function SaveDeviationNote: Boolean;
    function WorkflowActive: Boolean;
    function BausteinReviewLocked(ABausteinId: Integer): Boolean;
    function ActiveBausteinLocked: Boolean;
    function ActiveRequirementLocked: Boolean;
    function CurrentReview: TBausteinReview;
    procedure ReloadReviews;
    procedure ReloadProjectMembers;
    procedure UpdateReviewUi;
    procedure AssignReviewerChange(Sender: TObject);
    function ApplyReviewAction(const AAction, ANote: string;
      const ARequirementIds: TArray<Integer>): Boolean;
    function PromptReviewReturn(out ANote: string; out ARequirementIds: TArray<Integer>): Boolean;
    procedure ReviewSubmitClick(Sender: TObject);
    procedure ReviewReturnClick(Sender: TObject);
    procedure ReviewAcceptClick(Sender: TObject);
    procedure ReviewHistoryClick(Sender: TObject);
    procedure ShowReviewHistory;
    procedure DoShowNotifications(Sender: TObject);
    procedure ShowNotifications;
    function IsAssessmentDueDateOverdue(const AAssessment: TRequirementAssessment): Boolean;
    procedure SetBausteinApplicability(AStatus: TApplicabilityStatus; ABausteinId: Integer = 0);
  public
    property AppContext: TAppContext read FContext write SetAppContext;
  end;

var
  MainForm: TMainForm;

implementation

uses
  f_project, f_projectopen, f_targetobject, f_movetarget, f_measure, f_report, f_cockpit,
  ReportService, RequirementTextFormatter, BausteinRecommendationService, AppSession,
  f_bausteinview, f_catalogsearch, f_bausteinrecommendation, f_projectmembers,
  InheritanceService, f_texteditor, HttpNotificationService;

{$R *.dfm}

procedure TMainForm.FormCreate(Sender: TObject);
begin
  FillChar(FActiveProject, SizeOf(FActiveProject), 0);
  FillChar(FActiveTarget, SizeOf(FActiveTarget), 0);
  FActiveBausteinId := 0;
  FActiveRequirementId := 0;
  FApplicabilityMap := TDictionary<Integer, TApplicabilityStatus>.Create;
  FInheritedBausteine := TDictionary<Integer, TInheritedBaustein>.Create;
  FReviews := TDictionary<Integer, TBausteinReview>.Create;
  FMeasureCounts := TDictionary<Integer, Integer>.Create;
  FSummariesByTarget := TDictionary<Integer, TReportSummary>.Create;
  FRecommendedIds := TDictionary<Integer, Byte>.Create;
  FRecommendationTiers := TDictionary<Integer, TBausteinRecommendationTier>.Create;
  FLastBausteinByTarget := TDictionary<Integer, Integer>.Create;
  FLastRequirementByTarget := TDictionary<Integer, Integer>.Create;
  FLastConflictNotifiedRequirementId := 0;
  FStatusTimer := TTimer.Create(Self);
  FStatusTimer.Enabled := False;
  FStatusTimer.Interval := 5000;
  FStatusTimer.OnTimer := StatusTimerElapsed;
  InitializeUi;
  UpdateContextLabel;
  StatusBar.Panels[2].Text := 'Lokaler Modus';
end;

procedure TMainForm.SetAppContext(const AContext: TAppContext);
begin
  FContext := AContext;
  if (FContext <> nil) and not (csDestroying in ComponentState) then
    ActivateWithContext;
end;

procedure TMainForm.ActivateWithContext;
begin
  if FContext.IsRemote then
  begin
    FContext.SetReloginHandler(
      function: Boolean
      begin
        Result := FContext.PromptRelogin;
        if Result then
          ActivateWithContext;
      end);
    if FSessionTimer = nil then
    begin
      FSessionTimer := TTimer.Create(Self);
      FSessionTimer.Interval := 60000;
      FSessionTimer.OnTimer := CheckRemoteSession;
    end;
    FSessionTimer.Enabled := True;
  end
  else if FSessionTimer <> nil then
    FSessionTimer.Enabled := False;
  UpdateSessionInfoLabel;
  ReloadCatalog;
  UpdateProjectUi;
end;

procedure TMainForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  SaveCurrentAssessment;
  PersistSessionSelection;
  FApplicabilityMap.Free;
  FInheritedBausteine.Free;
  FReviews.Free;
  FMeasureCounts.Free;
  FSummariesByTarget.Free;
  FRecommendedIds.Free;
  FRecommendationTiers.Free;
  FLastBausteinByTarget.Free;
  FLastRequirementByTarget.Free;
  CanClose := True;
end;

procedure TMainForm.InitializeUi;
begin
  pbProjectProgress.Min := 0;
  pbProjectProgress.Max := 100;
  pbTargetProgress.Min := 0;
  pbTargetProgress.Max := 100;

  sgRequirements.FixedRows := 1;
  sgRequirements.ColCount := 8;
  sgRequirements.DefaultDrawing := False;
  sgRequirements.Cells[0, 0] := 'ID';
  sgRequirements.Cells[1, 0] := 'Stufe';
  sgRequirements.Cells[2, 0] := 'Rolle';
  sgRequirements.Cells[3, 0] := 'Status';
  sgRequirements.Cells[4, 0] := 'Umsetzung durch';
  sgRequirements.Cells[5, 0] := 'Frist';
  sgRequirements.Cells[6, 0] := 'Ma'#223'nahmen';
  sgRequirements.Cells[7, 0] := 'Anforderung';
  sgRequirements.ColWidths[0] := 90;
  sgRequirements.ColWidths[1] := 60;
  sgRequirements.ColWidths[2] := 90;
  sgRequirements.ColWidths[3] := 80;
  sgRequirements.ColWidths[4] := 120;
  sgRequirements.ColWidths[5] := 80;
  sgRequirements.ColWidths[6] := 70;
  sgRequirements.ColWidths[7] := 200;

  sgMeasures.FixedRows := 1;
  sgMeasures.Cells[0, 0] := 'Titel';
  sgMeasures.Cells[1, 0] := 'Verantwortlicher';
  sgMeasures.Cells[2, 0] := 'Frist';
  sgMeasures.Cells[3, 0] := 'Status';
  sgMeasures.ColWidths[0] := 250;
  sgMeasures.ColWidths[1] := 150;
  sgMeasures.ColWidths[2] := 90;
  sgMeasures.ColWidths[3] := 100;
  EnableGridColumnSizing(sgRequirements);
  EnableGridColumnSizing(sgMeasures);

  cboAssessmentStatus.Items.Add(AssessmentStatusToString(asOpen));
  cboAssessmentStatus.Items.Add(AssessmentStatusToString(asPartial));
  cboAssessmentStatus.Items.Add(AssessmentStatusToString(asFulfilled));
  cboAssessmentStatus.Items.Add(AssessmentStatusToString(asNotApplicable));

  ShowHint := True;
  chkFilterRequired.ShowHint := True;
  chkFilterPossible.ShowHint := True;
  chkFilterNotApplicable.ShowHint := True;
  chkFilterUndefined.ShowHint := True;
  chkFilterRequired.Hint :=
    'Begrenzt die Bausteinliste auf die gew'#228'hlten Stati. Ohne Haken werden alle ' +
    'Bausteine angezeigt. Mehrere Stati k'#246'nnen kombiniert werden.';
  chkFilterPossible.Hint := chkFilterRequired.Hint;
  chkFilterNotApplicable.Hint := chkFilterRequired.Hint;
  chkFilterUndefined.Hint := chkFilterRequired.Hint;
  lblStatusFilter.ShowHint := True;
  lblStatusFilter.Hint := chkFilterRequired.Hint;
  chkReqFilterOpen.ShowHint := True;
  chkReqFilterPartial.ShowHint := True;
  chkReqFilterFulfilled.ShowHint := True;
  chkReqFilterNotApplicable.ShowHint := True;
  chkReqFilterOpen.Hint :=
    'Begrenzt die Anforderungstabelle auf die gew'#228'hlten Stati. Ohne Haken werden alle ' +
    'Anforderungen angezeigt. Mehrere Stati k'#246'nnen kombiniert werden.';
  chkReqFilterPartial.Hint := chkReqFilterOpen.Hint;
  chkReqFilterFulfilled.Hint := chkReqFilterOpen.Hint;
  chkReqFilterNotApplicable.Hint := chkReqFilterOpen.Hint;
  lblReqStatusFilter.ShowHint := True;
  lblReqStatusFilter.Hint := chkReqFilterOpen.Hint;
  chkHighlightRecommendations.ShowHint := True;
  chkHighlightRecommendations.Hint := #9733' Kern-Empfehlung, '#9675' erg'#228'nzende Empfehlung';
  edtBausteinSearch.ShowHint := True;
  edtBausteinSearch.Hint :=
    'Filtert die Bausteinliste.' + sLineBreak +
    'F'#252'r eine Volltextsuche '#252'ber alle Anforderungen: Katalog '#8594' Volltextsuche'#8230' (Strg+Umschalt+F)';

  FClearBausteinSearch := TSearchClearButton.Create(Self, edtBausteinSearch);
  FClearBausteinSearch.OnSearchChange := edtBausteinSearchChange;

  grpRequirements.Height := grpRequirements.Height + 32;
  sgRequirements.Top := sgRequirements.Top + 32;
  FReviewPanel := TPanel.Create(Self);
  FReviewPanel.Parent := grpRequirements;
  FReviewPanel.BevelOuter := bvNone;
  FReviewPanel.Left := 8;
  FReviewPanel.Top := 104;
  FReviewPanel.Height := 28;
  FReviewPanel.Width := grpRequirements.ClientWidth - 16;
  FReviewPanel.Anchors := [akLeft, akTop, akRight];
  FReviewPanel.Visible := False;
  lblReview := TLabel.Create(Self);
  lblReview.Parent := FReviewPanel;
  lblReview.Left := 0;
  lblReview.Top := 6;
  lblReview.Caption := 'Laufzettel: In Bearbeitung';
  lblReview.AutoSize := True;
  btnReviewAccept := TButton.Create(Self);
  btnReviewAccept.Parent := FReviewPanel;
  btnReviewAccept.Caption := 'Abnehmen';
  btnReviewAccept.Width := 90;
  btnReviewAccept.Height := 25;
  btnReviewAccept.Top := 1;
  btnReviewAccept.Anchors := [akTop, akRight];
  btnReviewAccept.OnClick := ReviewAcceptClick;
  btnReviewReturn := TButton.Create(Self);
  btnReviewReturn.Parent := FReviewPanel;
  btnReviewReturn.Caption := 'Zur'#$00FC'ckgeben';
  btnReviewReturn.Width := 100;
  btnReviewReturn.Height := 25;
  btnReviewReturn.Top := 1;
  btnReviewReturn.Anchors := [akTop, akRight];
  btnReviewReturn.OnClick := ReviewReturnClick;
  btnReviewSubmit := TButton.Create(Self);
  btnReviewSubmit.Parent := FReviewPanel;
  btnReviewSubmit.Caption := 'Einreichen';
  btnReviewSubmit.Width := 90;
  btnReviewSubmit.Height := 25;
  btnReviewSubmit.Top := 1;
  btnReviewSubmit.Anchors := [akTop, akRight];
  btnReviewSubmit.OnClick := ReviewSubmitClick;
  btnReviewSubmit.Hint :=
    'Reicht den Baustein zur Pr'#$00FC'fung ein. Danach sind Bewertungen und Ma'#$00DF'nahmen gesperrt.';
  btnReviewSubmit.ShowHint := True;
  btnReviewReturn.Hint := 'Gibt den Baustein mit Begr'#$00FC'ndung zur Nacharbeit zur'#$00FC'ck.';
  btnReviewReturn.ShowHint := True;
  btnReviewAccept.Hint :=
    'Nimmt den Baustein mit den hinterlegten Bewertungen und Ma'#$00DF'nahmen ab.';
  btnReviewAccept.ShowHint := True;
  cboReviewer := TComboBox.Create(Self);
  cboReviewer.Parent := FReviewPanel;
  cboReviewer.Left := 220;
  cboReviewer.Top := 2;
  cboReviewer.Width := 180;
  cboReviewer.Style := csDropDownList;
  cboReviewer.Hint :=
    'Weist den Baustein einem Pr'#$00FC'fer oder Besitzer zu. Ohne Zuweisung darf jeder Pr'#$00FC'fer abnehmen.';
  cboReviewer.ShowHint := True;
  cboReviewer.OnChange := AssignReviewerChange;
  btnReviewHistory := TButton.Create(Self);
  btnReviewHistory.Parent := FReviewPanel;
  btnReviewHistory.Caption := 'Historie';
  btnReviewHistory.Width := 80;
  btnReviewHistory.Height := 25;
  btnReviewHistory.Top := 1;
  btnReviewHistory.Anchors := [akTop, akRight];
  btnReviewHistory.OnClick := ReviewHistoryClick;
  btnReviewHistory.Hint :=
    'Zeigt, wer den Baustein wann eingereicht, zur'#$00FC'ckgegeben oder abgenommen hat.';
  btnReviewHistory.ShowHint := True;
  btnReviewAccept.Left := FReviewPanel.ClientWidth - btnReviewAccept.Width;
  btnReviewReturn.Left := btnReviewAccept.Left - btnReviewReturn.Width - 8;
  btnReviewSubmit.Left := btnReviewReturn.Left - btnReviewSubmit.Width - 8;
  btnReviewHistory.Left := btnReviewSubmit.Left - btnReviewHistory.Width - 8;
  lblReviewNote := TLabel.Create(Self);
  lblReviewNote.Parent := grpRequirements;
  lblReviewNote.Left := 8;
  lblReviewNote.Top := 104;
  lblReviewNote.Width := grpRequirements.ClientWidth - 16;
  lblReviewNote.Anchors := [akLeft, akTop, akRight];
  lblReviewNote.Font.Color := clMaroon;
  lblReviewNote.Visible := False;

  mnuNotifications := TMenuItem.Create(Self);
  mnuNotifications.Caption := 'Mitteilungen'#$2026;
  mnuNotifications.OnClick := DoShowNotifications;
  mnuProject.Insert(mnuManageMembers.MenuIndex + 1, mnuNotifications);
end;

procedure TMainForm.ClearProjectSession;
begin
  SaveCurrentAssessment;
  PersistSessionSelection;
  FillChar(FActiveProject, SizeOf(FActiveProject), 0);
  FillChar(FActiveTarget, SizeOf(FActiveTarget), 0);
  FActiveBausteinId := 0;
  FActiveRequirementId := 0;
  tvTargets.Items.Clear;
  ClearRequirementView;
  UpdateProjectUi;
end;

function TMainForm.HasActiveProject: Boolean;
begin
  Result := FActiveProject.Id > 0;
end;

function TMainForm.CanEditActiveProject: Boolean;
begin
  if not FContext.IsRemote or (FActiveProject.Id = 0) then
    Exit(True);
  Result := (FActiveProject.Role = 'owner') or (FActiveProject.Role = 'editor');
end;

function TMainForm.ActiveProjectRole: string;
begin
  if not FContext.IsRemote then
    Exit('owner');
  Result := FActiveProject.Role;
end;

function TMainForm.CanOwnActiveProject: Boolean;
begin
  Result := CanToggleModelLock(ActiveProjectRole, FContext.IsRemote) and HasActiveProject;
end;

function TMainForm.CanEditActiveModel: Boolean;
begin
  Result := CanEditActiveProject and
    ModelAllowsEdit(FActiveTarget.ModelLocked, ActiveProjectRole, FContext.IsRemote);
end;

function TMainForm.CanDeleteActiveProject: Boolean;
begin
  if FActiveProject.Id = 0 then
    Exit(False);
  if not FContext.IsRemote then
    Exit(True);
  Result := FActiveProject.Role = 'owner';
end;

function TMainForm.CanManageProjectMembers: Boolean;
begin
  Result := FContext.IsRemote and (FActiveProject.Id > 0) and (FActiveProject.Role = 'owner');
end;

procedure TMainForm.UpdateSessionInfoLabel;
var
  Server: string;
begin
  if not FContext.IsRemote then
    StatusBar.Panels[2].Text := 'Lokaler Modus'
  else
  begin
    Server := FContext.Settings.ServerUrl;
    if Trim(FContext.RemoteUser.Email) <> '' then
      StatusBar.Panels[2].Text := Trim(FContext.RemoteUser.Email) + ' · ' + Server
    else
      StatusBar.Panels[2].Text := 'Server: ' + Server;
  end;
end;

procedure TMainForm.UpdateContextLabel;
var
  ContextText: string;
begin
  if not HasActiveProject then
    ContextText := 'Kein Projekt geöffnet'
  else if FActiveTarget.Id = 0 then
  begin
    ContextText := Format('Projekt "%s" – bitte Zielobjekt wählen', [FActiveProject.Name]);
    if FContext.IsRemote and SameText(FActiveProject.Role, 'viewer') then
      ContextText := ContextText + ' (Nur Lesen)';
  end
  else
  begin
    ContextText := Format('Projekt "%s" – Zielobjekt: %s – %s  (%s)',
      [FActiveProject.Name,
       TargetObjectTypeToString(FActiveTarget.ObjType),
       FActiveTarget.Name,
       ProtectionNeedSummary(FActiveTarget)]);
    if FContext.IsRemote and SameText(FActiveProject.Role, 'viewer') then
      ContextText := ContextText + ' — Nur Lesen';
  end;
  StatusBar.Panels[0].Text := ContextText;
end;

procedure TMainForm.ShowTemporaryStatusMessage(const AMessage: string; ATimeoutMs: Integer);
begin
  if AMessage = '' then
    Exit;
  FStatusPreviousMessage := StatusBar.Panels[1].Text;
  StatusBar.Panels[1].Text := AMessage;
  FStatusTimer.Interval := ATimeoutMs;
  FStatusTimer.Enabled := False;
  FStatusTimer.Enabled := True;
end;

procedure TMainForm.StatusTimerElapsed(Sender: TObject);
begin
  FStatusTimer.Enabled := False;
  StatusBar.Panels[1].Text := FStatusPreviousMessage;
end;

procedure TMainForm.CheckRemoteSession(Sender: TObject);
begin
  if not FContext.IsRemote or (FContext.ApiClient = nil) then
    Exit;
  if not FContext.ApiClient.IsTokenExpired then
    Exit;
  if FContext.PromptRelogin then
  begin
    ActivateWithContext;
    ShowTemporaryStatusMessage('Sitzung erneuert', 5000);
    Exit;
  end;
  MessageDlg('Die Server-Sitzung ist abgelaufen. Bitte melden Sie sich erneut an, ' +
    'bevor Sie weiterarbeiten.', mtWarning, [mbOK], 0);
end;

procedure TMainForm.DoRelogin(Sender: TObject);
begin
  if FContext.PromptRelogin then
    ActivateWithContext;
end;

procedure TMainForm.DoSwitchUser(Sender: TObject);
var
  CatalogHint: string;
begin
  if HasActiveProject then
    MessageDlg('Das aktuell ge'#246'ffnete Projekt wird geschlossen.', mtInformation, [mbOK], 0);

  ClearProjectSession;

  if not FContext.PromptSwitchUser then
  begin
    if FContext.LastError <> '' then
      MessageDlg('Verbindung konnte nicht hergestellt werden:' + sLineBreak + FContext.LastError,
        mtError, [mbOK], 0);
    ReloadCatalog;
    ActivateWithContext;
    Exit;
  end;

  if not FContext.EnsureGrundschutzCatalog(DefaultGrundschutzXml) then
  begin
    if FContext.IsRemote then
      CatalogHint := 'Bitte den Katalog als Admin '#252'ber "Datei '#8594' Katalog importieren" ' +
        'auf den Server laden.'
    else
      CatalogHint := 'Sie k'#246'nnen den Katalog sp'#228'ter '#252'ber "Datei '#8594' Katalog importieren" laden.';
    MessageDlg(FContext.LastError + sLineBreak + sLineBreak + CatalogHint, mtWarning, [mbOK], 0);
  end;

  ReloadCatalog;
  ActivateWithContext;
  if FContext.IsRemote then
    ShowTemporaryStatusMessage('Server-Verbindung aktiv', 4000)
  else
    ShowTemporaryStatusMessage('Lokal-Modus aktiv', 4000);
end;

procedure TMainForm.UpdateProjectUi;
var
  HasProject: Boolean;
  CanEdit, CanDelete, CanModel: Boolean;
begin
  HasProject := HasActiveProject;
  CanEdit := CanEditActiveProject;
  CanDelete := CanDeleteActiveProject;
  CanModel := CanEditActiveModel;
  mnuCloseProject.Enabled := HasProject;
  mnuEditProject.Enabled := HasProject and CanEdit;
  mnuManageMembers.Enabled := CanManageProjectMembers;
	if mnuNotifications <> nil then
  begin
    mnuNotifications.Visible := (FContext <> nil) and FContext.IsRemote;
    mnuNotifications.Enabled := (FContext <> nil) and FContext.IsRemote;
  end;
  mnuDeleteProject.Enabled := HasProject and CanDelete;
  mnuAddTarget.Enabled := HasProject and CanModel;
  mnuEditTarget.Enabled := HasProject and CanModel and (FActiveTarget.Id > 0);
  mnuMoveTarget.Enabled := CanDeleteActiveTarget and CanModel;
  mnuDeleteTarget.Enabled := CanDeleteActiveTarget and CanModel;
  mnuLockTarget.Enabled := HasProject and CanOwnActiveProject and (FActiveTarget.Id > 0);
  if (FActiveTarget.Id > 0) and FActiveTarget.ModelLocked then
    mnuLockTarget.Caption := 'Modell l'#$00F6'sen'
  else
    mnuLockTarget.Caption := 'Modell festziehen';
  mnuRefreshProject.Enabled := HasProject;
  btnToolRefresh.Enabled := HasProject;
  mnuSollIst.Enabled := HasProject;
  mnuCockpit.Enabled := HasProject;
  mnuApplyRecommendations.Enabled := HasProject and CanModel and (FActiveTarget.Id > 0);
  mnuRelogin.Enabled := FContext.IsRemote;
  mnuSwitchUser.Enabled := True;
  mnuViewBaustein.Enabled := True;
  mnuCatalogSearch.Enabled := True;
  chkFilterRequired.Enabled := HasProject and (FActiveTarget.Id > 0);
  chkFilterPossible.Enabled := HasProject and (FActiveTarget.Id > 0);
  chkFilterNotApplicable.Enabled := HasProject and (FActiveTarget.Id > 0);
  chkFilterUndefined.Enabled := HasProject and (FActiveTarget.Id > 0);
  chkHighlightRecommendations.Enabled := HasProject and (FActiveTarget.Id > 0);
  chkReqFilterOpen.Enabled := HasProject and (FActiveTarget.Id > 0);
  chkReqFilterPartial.Enabled := HasProject and (FActiveTarget.Id > 0);
  chkReqFilterFulfilled.Enabled := HasProject and (FActiveTarget.Id > 0);
  chkReqFilterNotApplicable.Enabled := HasProject and (FActiveTarget.Id > 0);
  cboAssignedBausteine.Enabled := HasProject and CanModel and (FActiveTarget.Id > 0) and
    (cboAssignedBausteine.ItemIndex >= 0) and
    (Integer(cboAssignedBausteine.Items.Objects[cboAssignedBausteine.ItemIndex]) > 0);
  ApplyInheritedUiState;
  btnToolNewProject.Enabled := True;
  btnToolOpenProject.Enabled := True;
  btnToolAddTarget.Enabled := HasProject and CanModel;
  btnToolImportCatalog.Enabled := True;
  if HasActiveProject then
  begin
    if FContext.IsRemote then
      Caption := Format('ISMS Werkzeug – IT-Grundschutz %s – Projekt: %s (#%d, %d Anforderungen im Katalog)',
        [FContext.CatalogVersion, FActiveProject.Name, FActiveProject.Id, Length(FCatalogRequirements)])
    else
      Caption := Format('ISMS Werkzeug – IT-Grundschutz %s – Projekt: %s (%d Anforderungen im Katalog)',
        [FContext.CatalogVersion, FActiveProject.Name, Length(FCatalogRequirements)]);
  end
  else
  begin
    Caption := Format('ISMS Werkzeug – IT-Grundschutz %s (%d Anforderungen im Katalog)',
      [FContext.CatalogVersion, Length(FCatalogRequirements)]);
    lblProjectProgress.Caption := 'Kein Projekt geöffnet';
    pbProjectProgress.Visible := False;
  end;
  UpdateTargetProgress;
  UpdateContextLabel;
end;

procedure TMainForm.ReloadProgress;
var
  Service: TReportService;
  Rows: TArray<TReportRow>;
  ProjectSummary: TReportSummary;
  NewSummaries: TDictionary<Integer, TReportSummary>;
begin
  if not HasActiveProject then
  begin
    pbProjectProgress.Visible := False;
    lblProjectProgress.Caption := 'Kein Projekt geöffnet';
    FSummariesByTarget.Clear;
    UpdateTargetProgress;
    Exit;
  end;
  Service := TReportService.Create(
    FContext.CatalogRepository,
    FContext.ProjectRepository,
    FContext.TargetObjectRepository,
    FContext.MeasureRepository);
  try
    Rows := Service.BuildSollIstReport(FActiveProject.Id, 0, FContext.CatalogVersion);
    ProjectSummary := Service.Summarize(Rows);
    NewSummaries := Service.SummarizeByTargetObject(Rows);
    FSummariesByTarget.Free;
    FSummariesByTarget := NewSummaries;
    lblProjectProgress.Caption := 'Projekt: ' + TReportService.FormatSummaryText(ProjectSummary);
    pbProjectProgress.Position := TReportService.ProgressPercent(ProjectSummary);
    pbProjectProgress.Visible := ProjectSummary.TotalRequirements > 0;
    UpdateTargetProgress;
  finally
    Service.Free;
  end;
end;

procedure TMainForm.UpdateTargetProgress;
var
  Summary: TReportSummary;
begin
  if not HasActiveProject then
  begin
    lblTargetProgress.Caption := '';
    pbTargetProgress.Visible := False;
    Exit;
  end;
  if FActiveTarget.Id = 0 then
  begin
    lblTargetProgress.Caption := 'Bitte Zielobjekt wählen';
    pbTargetProgress.Position := 0;
    pbTargetProgress.Visible := False;
    Exit;
  end;
  if FSummariesByTarget.TryGetValue(FActiveTarget.Id, Summary) then
  begin
    lblTargetProgress.Caption := Format('Zielobjekt "%s – %s": %s',
      [TargetObjectTypeToString(FActiveTarget.ObjType),
       FActiveTarget.Name,
       TReportService.FormatSummaryText(Summary)]);
    pbTargetProgress.Position := TReportService.ProgressPercent(Summary);
    pbTargetProgress.Visible := Summary.TotalRequirements > 0;
  end
  else
  begin
    lblTargetProgress.Caption := Format('Zielobjekt "%s – %s": Keine anwendbaren Anforderungen',
      [TargetObjectTypeToString(FActiveTarget.ObjType), FActiveTarget.Name]);
    pbTargetProgress.Position := 0;
    pbTargetProgress.Visible := False;
  end;
end;

function TMainForm.IsAssessmentDueDateOverdue(const AAssessment: TRequirementAssessment): Boolean;
begin
  Result := IsValidDate(AAssessment.DueDate) and
    (Trunc(AAssessment.DueDate) < Trunc(Date)) and
    (AAssessment.Status <> asFulfilled) and
    (AAssessment.Status <> asNotApplicable);
end;

procedure TMainForm.sgRequirementsDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
var
  Text: string;
  DrawRect: TRect;
begin
  Text := sgRequirements.Cells[ACol, ARow];
  if ARow = 0 then
  begin
    sgRequirements.Canvas.Brush.Color := clBtnFace;
    sgRequirements.Canvas.FillRect(Rect);
    sgRequirements.Canvas.Font.Color := clWindowText;
    sgRequirements.Canvas.Font.Style := [fsBold];
  end
  else
  begin
    sgRequirements.Canvas.Brush.Color := clWindow;
    if gdSelected in State then
    begin
      sgRequirements.Canvas.Brush.Color := clHighlight;
      sgRequirements.Canvas.Font.Color := clHighlightText;
    end
    else if (ACol = 5) and (sgRequirements.Objects[2, ARow] <> nil) then
      sgRequirements.Canvas.Font.Color := clRed
    else
      sgRequirements.Canvas.Font.Color := clWindowText;
    sgRequirements.Canvas.FillRect(Rect);
  end;
  DrawRect := Rect;
  Inc(DrawRect.Left, 2);
  sgRequirements.Canvas.TextRect(DrawRect, DrawRect.Left, DrawRect.Top + 2, Text);
  if ARow = 0 then
    sgRequirements.Canvas.Font.Style := [];
end;

procedure TMainForm.ReloadCatalog;
begin
  FCatalogBausteine := FContext.CatalogRepository.LoadBausteine(stITGrundschutz, FContext.CatalogVersion);
  FCatalogRequirements := FContext.CatalogRepository.LoadAllRequirements(stITGrundschutz, FContext.CatalogVersion);
  ReloadRecommendationMarkers;
  ReloadBausteinTree;
  UpdateProjectUi;
end;

procedure TMainForm.ReloadRecommendationMarkers;
var
  Recs: TArray<TBausteinRecommendation>;
  Rec: TBausteinRecommendation;
begin
  FRecommendedIds.Clear;
  FRecommendationTiers.Clear;
  if not HasActiveProject or (FActiveTarget.Id = 0) then
    Exit;
  Recs := TBausteinRecommendationService.BuildRecommendations(FCatalogBausteine, FActiveTarget);
  for Rec in Recs do
  begin
    FRecommendedIds.AddOrSetValue(Rec.BausteinDbId, 1);
    FRecommendationTiers.AddOrSetValue(Rec.BausteinDbId, Rec.Tier);
  end;
end;

function TMainForm.FindBausteinById(ABausteinId: Integer): TBaustein;
var
  B: TBaustein;
begin
  FillChar(Result, SizeOf(Result), 0);
  for B in FCatalogBausteine do
    if B.Id = ABausteinId then
      Exit(B);
end;

function TMainForm.BuildTargetTreeCaption(const Obj: TTargetObject): string;
var
  Summary: TReportSummary;
begin
  Result := TargetObjectCaption(Obj);
  if Obj.EditorName <> '' then
    Result := Result + ' · ' + Obj.EditorName;
  if FSummariesByTarget.TryGetValue(Obj.Id, Summary) then
    Result := Result + TReportService.FormatTreeProgressSuffix(Summary);
end;

function TMainForm.TargetHasAssignedBausteine(ATargetId: Integer): Boolean;
var
  Map: TDictionary<Integer, TApplicabilityStatus>;
  Pair: TPair<Integer, TApplicabilityStatus>;
begin
  Result := False;
  if not HasActiveProject or (ATargetId <= 0) then
    Exit;
  Map := FContext.TargetObjectRepository.LoadApplicabilityMap(FActiveProject.Id, ATargetId);
  try
    for Pair in Map do
      if (Pair.Value = apRequired) or (Pair.Value = apPossible) then
        Exit(True);
  finally
    Map.Free;
  end;
end;

function TMainForm.FindAnyTargetWithAssignments(const Objects: TArray<TTargetObject>;
  AExcludeId: Integer): Integer;
var
  O: TTargetObject;
  Fallback: Integer;
begin
  Fallback := 0;
  for O in Objects do
  begin
    if (AExcludeId > 0) and (O.Id = AExcludeId) then
      Continue;
    if not TargetHasAssignedBausteine(O.Id) then
      Continue;
    if O.ObjType = totProcess then
      Exit(O.Id);
    if Fallback = 0 then
      Fallback := O.Id;
  end;
  Exit(Fallback);
end;

function TMainForm.FindDescendantTargetWithAssignments(const Objects: TArray<TTargetObject>;
  AParentId: Integer): Integer;
var
  O: TTargetObject;
begin
  Result := 0;
  for O in Objects do
  begin
    if O.ParentId <> AParentId then
      Continue;
    if TargetHasAssignedBausteine(O.Id) then
      Exit(O.Id);
    Result := FindDescendantTargetWithAssignments(Objects, O.Id);
    if Result > 0 then
      Exit;
  end;
end;

function TMainForm.FindAlternateTargetWithAssignments(const Objects: TArray<TTargetObject>;
  const ACurrent: TTargetObject): Integer;
var
  O: TTargetObject;
begin
  Result := 0;
  if ACurrent.Id <= 0 then
    Exit;
  for O in Objects do
  begin
    if (O.Id = ACurrent.Id) or not SameText(O.Name, ACurrent.Name) then
      Continue;
    if TargetHasAssignedBausteine(O.Id) then
      Exit(O.Id);
  end;
  Result := FindDescendantTargetWithAssignments(Objects, ACurrent.Id);
  if Result = 0 then
    Result := FindAnyTargetWithAssignments(Objects, ACurrent.Id);
end;

function TMainForm.FindTargetById(const Objects: TArray<TTargetObject>; AId: Integer): TTargetObject;
var
  O: TTargetObject;
begin
  FillChar(Result, SizeOf(Result), 0);
  if AId <= 0 then
    Exit;
  for O in Objects do
    if O.Id = AId then
      Exit(O);
end;

function TMainForm.FindRootScope(const Objects: TArray<TTargetObject>): TTargetObject;
var
  O: TTargetObject;
begin
  FillChar(Result, SizeOf(Result), 0);
  for O in Objects do
    if IsRootScopeTarget(O) then
      Exit(O);
  for O in Objects do
    if O.ParentId = 0 then
      Exit(O);
end;

function TMainForm.ResolveParentForNewTarget(const Objects: TArray<TTargetObject>): TTargetObject;
begin
  FillChar(Result, SizeOf(Result), 0);
  if FActiveTarget.Id > 0 then
  begin
    if CanHaveChildTargetObjects(FActiveTarget.ObjType) then
      Exit(FActiveTarget);
    Result := FindTargetById(Objects, FActiveTarget.ParentId);
    if Result.Id > 0 then
      Exit;
  end;
  Result := FindRootScope(Objects);
end;

function TMainForm.CanDeleteActiveTarget: Boolean;
begin
  Result := CanEditActiveProject and (FActiveTarget.Id > 0) and
    not IsRootScopeTarget(FActiveTarget);
end;

function TMainForm.IsLayerGroupNode(Node: TTreeNode; out AType: TTargetObjectType): Boolean;
const
  LayerGroupDataBase = -1000;
var
  Value: Integer;
begin
  Result := False;
  AType := totScope;
  if Node = nil then
    Exit;
  Value := Integer(Node.Data);
  if (Value <= LayerGroupDataBase) and
     (Value >= LayerGroupDataBase - Ord(High(TTargetObjectType))) then
  begin
    AType := TTargetObjectType(LayerGroupDataBase - Value);
    Exit(True);
  end;
end;

function TMainForm.BuildBausteinCaption(const B: TBaustein): string;
var
  Status: TApplicabilityStatus;
  Tier: TBausteinRecommendationTier;
  InheritedItem: TInheritedBaustein;
begin
  Result := B.ExternalId + ' ' + B.Title;
  if HasActiveProject and (FActiveTarget.Id > 0) then
  begin
    if not FApplicabilityMap.TryGetValue(B.Id, Status) then
      Status := apUndefined;
    if Status = apRequired then
      Result := #$2713' ' + Result
    else if Status = apPossible then
      Result := #$25D0' ' + Result;
    if FInheritedBausteine.TryGetValue(B.Id, InheritedItem) then
      Result := #$2193' ' + Result + ' (von ' + InheritedItem.SourceCaption + ')';
  end;
  if chkHighlightRecommendations.Checked and HasActiveProject and (FActiveTarget.Id > 0) then
  begin
    if not FApplicabilityMap.TryGetValue(B.Id, Status) then
      Status := apUndefined;
    if FRecommendedIds.ContainsKey(B.Id) and (Status = apUndefined) then
    begin
      if FRecommendationTiers.TryGetValue(B.Id, Tier) and (Tier = brtCore) then
        Result := '★ ' + Result
      else
        Result := '○ ' + Result;
    end;
  end;
end;

procedure TMainForm.ReloadTargetObjects(APreferredTargetId: Integer);
const
  LayerGroupDataBase = -1000;
var
  Objects: TArray<TTargetObject>;
  O: TTargetObject;
  NodeMap: TDictionary<Integer, TTreeNode>;
  GroupMap: TDictionary<Integer, TTreeNode>;
  Changed: Boolean;
  Pass: Integer;
  TargetId: Integer;
  Found: Boolean;
  AlternateId: Integer;
  ScopeId: Integer;

  function LayerGroupNodeData(AType: TTargetObjectType): Pointer;
  begin
    Result := Pointer(LayerGroupDataBase - Ord(AType));
  end;

  procedure EnsureScopeGroups(ScopeNode: TTreeNode);
  var
    GroupNode: TTreeNode;
    GroupLayer: TTargetObjectType;
  begin
    for GroupLayer in ScopeLayerTypes do
    begin
      GroupNode := tvTargets.Items.AddChild(ScopeNode, TargetObjectLayerGroupTitle(GroupLayer));
      GroupNode.Data := LayerGroupNodeData(GroupLayer);
      GroupMap.AddOrSetValue(Ord(GroupLayer), GroupNode);
    end;
  end;

  function AddOrphanObject(const Obj: TTargetObject): TTreeNode;
  var
    RootNode: TTreeNode;
    Caption: string;
  begin
    Caption := BuildTargetTreeCaption(Obj);
    RootNode := tvTargets.Items.GetFirstNode;
    if RootNode <> nil then
      Result := tvTargets.Items.AddChild(RootNode, Caption)
    else
      Result := tvTargets.Items.AddChild(nil, Caption);
    Result.Data := Pointer(Obj.Id);
    NodeMap.Add(Obj.Id, Result);
  end;

  function AddObject(const Obj: TTargetObject): TTreeNode;
  var
    ParentNode: TTreeNode;
    Caption: string;
  begin
    Caption := BuildTargetTreeCaption(Obj);
    ParentNode := nil;
    if (ScopeId > 0) and (Obj.ParentId = ScopeId) and GroupMap.ContainsKey(Ord(Obj.ObjType)) then
      ParentNode := GroupMap[Ord(Obj.ObjType)]
    else if Obj.ParentId > 0 then
    begin
      if not NodeMap.TryGetValue(Obj.ParentId, ParentNode) then
        ParentNode := nil;
    end;
    Result := tvTargets.Items.AddChild(ParentNode, Caption);
    Result.Data := Pointer(Obj.Id);
    NodeMap.Add(Obj.Id, Result);
    if IsRootScopeTarget(Obj) then
    begin
      ScopeId := Obj.Id;
      EnsureScopeGroups(Result);
    end;
  end;

begin
  tvTargets.Items.BeginUpdate;
  try
    tvTargets.Items.Clear;
    if not HasActiveProject then
      Exit;
    ReloadProgress;
    ScopeId := 0;
    NodeMap := TDictionary<Integer, TTreeNode>.Create;
    GroupMap := TDictionary<Integer, TTreeNode>.Create;
    try
      Objects := FContext.TargetObjectRepository.LoadTargetObjects(FActiveProject.Id);
      Changed := True;
      Pass := 0;
      while Changed and (Pass < Length(Objects) + 1) do
      begin
        Changed := False;
        Inc(Pass);
        for O in Objects do
        begin
          if NodeMap.ContainsKey(O.Id) then
            Continue;
          if (O.ParentId = 0) or NodeMap.ContainsKey(O.ParentId) then
          begin
            AddObject(O);
            Changed := True;
          end;
        end;
      end;
      for O in Objects do
        if not NodeMap.ContainsKey(O.Id) then
          AddOrphanObject(O);
      if tvTargets.Items.Count > 0 then
      begin
        TargetId := APreferredTargetId;
        if TargetId > 0 then
        begin
          Found := False;
          for O in Objects do
            if O.Id = TargetId then
            begin
              Found := True;
              Break;
            end;
          if not Found then
            TargetId := 0;
        end;
        if (TargetId <= 0) or not TargetHasAssignedBausteine(TargetId) then
        begin
          AlternateId := FindAnyTargetWithAssignments(Objects, 0);
          if AlternateId > 0 then
            TargetId := AlternateId;
        end;
        if TargetId <= 0 then
          for O in Objects do
            if O.ParentId = 0 then
            begin
              TargetId := O.Id;
              Break;
            end;
        if TargetId <= 0 then
          TargetId := Integer(tvTargets.Items[0].Data);
        if TargetId <= 0 then
          TargetId := ScopeId;
        tvTargets.FullExpand;
        ApplyTargetSelection(TargetId, True);
      end;
    finally
      GroupMap.Free;
      NodeMap.Free;
    end;
  finally
    tvTargets.Items.EndUpdate;
  end;
end;

function TMainForm.IsBausteinApplicable(ABausteinDbId: Integer): Boolean;
var
  Status: TApplicabilityStatus;
begin
  if not FApplicabilityMap.TryGetValue(ABausteinDbId, Status) then
    Exit(False);
  Result := (Status = apRequired) or (Status = apPossible);
end;

function TMainForm.IsInheritedBaustein(ABausteinDbId: Integer): Boolean;
begin
  Result := (ABausteinDbId > 0) and FInheritedBausteine.ContainsKey(ABausteinDbId);
end;

function TMainForm.AssessmentTargetId(ABausteinDbId: Integer): Integer;
var
  Item: TInheritedBaustein;
begin
  if FInheritedBausteine.TryGetValue(ABausteinDbId, Item) then
    Result := Item.SourceTargetId
  else
    Result := FActiveTarget.Id;
end;

procedure TMainForm.ApplyInheritedUiState;
var
  FromParent: Boolean;
  CanEdit: Boolean;
  HasTarget: Boolean;
  Locked: Boolean;
  CanEditContent: Boolean;
begin
  HasTarget := HasActiveProject and (FActiveTarget.Id > 0);
  CanEdit := HasTarget and CanEditActiveProject;
  FromParent := IsInheritedBaustein(FActiveBausteinId);
  Locked := ActiveRequirementLocked;
  CanEditContent := CanEdit and not FromParent and not Locked;
  if FromParent then
    lblAssessmentNote.Caption := 'Abweichungstext'
  else
    lblAssessmentNote.Caption := 'Umsetzung';
  cboAssessmentStatus.Enabled := CanEditContent;
  edtResponsible.Enabled := CanEditContent;
  chkHasDueDate.Enabled := CanEditContent;
  dtpDueDate.Enabled := CanEditContent and chkHasDueDate.Checked;
  memAssessmentNote.ReadOnly := not CanEdit or Locked;
  btnExpandNote.Enabled := FActiveRequirementId > 0;
  btnAddMeasure.Enabled := CanEditContent and (FActiveRequirementId > 0);
  btnDeleteMeasure.Enabled := CanEditContent and (FActiveRequirementId > 0);
  btnEditMeasure.Enabled := HasTarget and (FActiveRequirementId > 0);
  if CanEditContent then
    btnEditMeasure.Caption := 'Bearbeiten'
  else
    btnEditMeasure.Caption := 'Anzeigen';
  UpdateReviewUi;
end;

function TMainForm.SaveDeviationNote: Boolean;
begin
  Result := True;
  if not HasActiveProject or (FActiveTarget.Id = 0) or (FActiveBausteinId = 0) then
    Exit;
  if not CanEditActiveProject or ActiveBausteinLocked then
    Exit;
  if not CanEditActiveModel then
    Exit;
  Result := FContext.TargetObjectRepository.SaveDeviation(
    FActiveProject.Id, FActiveTarget.Id, FActiveBausteinId, memAssessmentNote.Text);
  if not Result then
    StatusBar.Panels[1].Text := FContext.TargetObjectRepository.LastError;
end;

function TMainForm.WorkflowActive: Boolean;
begin
  Result := FContext.IsRemote and FActiveProject.WorkflowEnabled;
end;

function TMainForm.BausteinReviewLocked(ABausteinId: Integer): Boolean;
var
  Review: TBausteinReview;
begin
  if not WorkflowActive or (ABausteinId <= 0) then
    Exit(False);
  if not FReviews.TryGetValue(ABausteinId, Review) then
    Review := DefaultBausteinReview(FActiveProject.Id, FActiveTarget.Id, ABausteinId);
  Result := not ReviewAllowsBausteinEdit(True, Review.State, Review.ReturnedRequirementIds);
end;

function TMainForm.ActiveBausteinLocked: Boolean;
begin
  Result := BausteinReviewLocked(FActiveBausteinId);
end;

function TMainForm.ActiveRequirementLocked: Boolean;
var
  Review: TBausteinReview;
begin
  if not WorkflowActive then
    Exit(False);
  Review := CurrentReview;
  Result := not ReviewAllowsRequirementEdit(True, Review.State, Review.ReturnedRequirementIds,
    FActiveRequirementId);
end;

function TMainForm.CurrentReview: TBausteinReview;
begin
  if not FReviews.TryGetValue(FActiveBausteinId, Result) then
    Result := DefaultBausteinReview(FActiveProject.Id, FActiveTarget.Id, FActiveBausteinId);
end;

procedure TMainForm.ReloadReviews;
var
  Map: TDictionary<Integer, TBausteinReview>;
begin
  if not WorkflowActive or (FActiveTarget.Id = 0) then
  begin
    FReviews.Clear;
    Exit;
  end;
  Map := FContext.TargetObjectRepository.LoadReviews(FActiveProject.Id, FActiveTarget.Id);
  FReviews.Free;
  FReviews := Map;
  ReloadProjectMembers;
end;

procedure TMainForm.ReloadProjectMembers;
var
  Service: THttpTeamService;
begin
  SetLength(FProjectMembers, 0);
  if (not FContext.IsRemote) or (FActiveProject.Id = 0) then
    Exit;
  Service := THttpTeamService.Create(FContext.ApiClient);
  try
    FProjectMembers := Service.ListMembers(FActiveProject.Id);
  finally
    Service.Free;
  end;
end;

procedure TMainForm.UpdateReviewUi;
var
  Review: TBausteinReview;
  InheritedBs: Boolean;
  Role: string;
  UserId: Integer;
  Caption: string;
  Member: TProjectMember;
  I, Idx: Integer;
  Name: string;
begin
  if FReviewPanel = nil then
    Exit;
  FReviewPanel.Visible := WorkflowActive and HasActiveProject and (FActiveTarget.Id > 0) and
    (FActiveBausteinId > 0);
  if lblReviewNote <> nil then
    lblReviewNote.Visible := False;
  if not FReviewPanel.Visible then
    Exit;
  Review := CurrentReview;
  InheritedBs := IsInheritedBaustein(FActiveBausteinId);
  Role := FActiveProject.Role;
  UserId := 0;
  if FContext.IsRemote then
    UserId := FContext.RemoteUser.Id;
  Caption := 'Laufzettel: ' + ReviewStateLabel(Review.State);
  if Review.AssignedReviewerName <> '' then
    Caption := Caption + ' · Pr'#$00FC'fer: ' + Review.AssignedReviewerName;
  lblReview.Caption := Caption;
  lblReview.ShowHint := Review.ReviewNote <> '';
  if Review.ReviewNote <> '' then
    lblReview.Hint := 'R'#$00FC'ckgabe: ' + Review.ReviewNote
  else
    lblReview.Hint := '';
  btnReviewSubmit.Visible := CanSubmitReview(True, InheritedBs, Review.State, Role);
  btnReviewReturn.Visible := CanReturnReview(True, InheritedBs, Review.State, Role,
    Review.AssignedReviewerId, UserId);
  btnReviewAccept.Visible := CanAcceptReview(True, InheritedBs, Review.State, Role,
    Review.AssignedReviewerId, UserId);
  if cboReviewer <> nil then
  begin
    cboReviewer.Visible := CanAssignReviewer(Role) and not InheritedBs;
    cboReviewer.Enabled := cboReviewer.Visible;
    if cboReviewer.Visible then
    begin
      FSuppressReviewerChange := True;
      cboReviewer.Items.BeginUpdate;
      try
        cboReviewer.Items.Clear;
        cboReviewer.Items.AddObject('Kein Pr'#$00FC'fer', TObject(0));
        for Member in FProjectMembers do
        begin
          if not CanBeAssignedReviewer(Member.Role) then
            Continue;
          Name := Member.DisplayName;
          if Name = '' then
            Name := Member.Email;
          cboReviewer.Items.AddObject(Name, TObject(Member.UserId));
        end;
        Idx := 0;
        for I := 0 to cboReviewer.Items.Count - 1 do
          if Integer(cboReviewer.Items.Objects[I]) = Review.AssignedReviewerId then
          begin
            Idx := I;
            Break;
          end;
        cboReviewer.ItemIndex := Idx;
      finally
        cboReviewer.Items.EndUpdate;
        FSuppressReviewerChange := False;
      end;
    end;
    if btnReviewHistory <> nil then
    begin
      btnReviewHistory.Visible := FContext.IsRemote and not InheritedBs;
      btnReviewHistory.Enabled := btnReviewHistory.Visible;
    end;
  end;
  btnReviewAccept.Left := FReviewPanel.ClientWidth - btnReviewAccept.Width;
  btnReviewReturn.Left := btnReviewAccept.Left - btnReviewReturn.Width - 8;
  btnReviewSubmit.Left := btnReviewReturn.Left - btnReviewSubmit.Width - 8;
  if btnReviewHistory <> nil then
    btnReviewHistory.Left := btnReviewSubmit.Left - btnReviewHistory.Width - 8;
end;

procedure TMainForm.AssignReviewerChange(Sender: TObject);
var
  SaveResult: TReviewSaveResult;
  ReviewerId: Integer;
begin
  if FSuppressReviewerChange or (cboReviewer = nil) or (cboReviewer.ItemIndex < 0) then
    Exit;
  if not WorkflowActive or (FActiveTarget.Id = 0) or (FActiveBausteinId <= 0) then
    Exit;
  ReviewerId := Integer(cboReviewer.Items.Objects[cboReviewer.ItemIndex]);
  SaveResult := FContext.TargetObjectRepository.AssignReviewer(
    FActiveProject.Id, FActiveTarget.Id, FActiveBausteinId, ReviewerId);
  if SaveResult.Status <> rssOk then
  begin
    MessageDlg(FContext.TargetObjectRepository.LastError, mtWarning, [mbOK], 0);
    UpdateReviewUi;
    Exit;
  end;
  FReviews.AddOrSetValue(FActiveBausteinId, SaveResult.Review);
  UpdateReviewUi;
  ShowTemporaryStatusMessage('Pr'#$00FC'fer zugewiesen');
end;

function TMainForm.ApplyReviewAction(const AAction, ANote: string;
  const ARequirementIds: TArray<Integer>): Boolean;
var
  SaveResult: TReviewSaveResult;
begin
  Result := False;
  if not WorkflowActive or (FActiveTarget.Id = 0) or (FActiveBausteinId <= 0) then
    Exit;
  SaveResult := FContext.TargetObjectRepository.ApplyReview(
    FActiveProject.Id, FActiveTarget.Id, FActiveBausteinId, AAction, ANote, ARequirementIds);
  if SaveResult.Status <> rssOk then
  begin
    MessageDlg(FContext.TargetObjectRepository.LastError, mtWarning, [mbOK], 0);
    Exit;
  end;
  FReviews.AddOrSetValue(FActiveBausteinId, SaveResult.Review);
  ApplyInheritedUiState;
  ShowTemporaryStatusMessage(ReviewActionMessage(AAction));
  Result := True;
end;

procedure TMainForm.ReviewSubmitClick(Sender: TObject);
begin
  ApplyReviewAction(ReviewActionSubmit, '', nil);
end;

procedure TMainForm.ReviewReturnClick(Sender: TObject);
var
  Note: string;
  Ids: TArray<Integer>;
begin
  if not PromptReviewReturn(Note, Ids) then
    Exit;
  ApplyReviewAction(ReviewActionReturn, Note, Ids);
end;

procedure TMainForm.ReviewAcceptClick(Sender: TObject);
begin
  ApplyReviewAction(ReviewActionAccept, '', nil);
end;

procedure TMainForm.ReviewHistoryClick(Sender: TObject);
begin
  ShowReviewHistory;
end;

procedure TMainForm.ShowReviewHistory;
var
  Dlg: TForm;
  Grid: TStringGrid;
  BtnClose: TButton;
  Events: TArray<TBausteinReviewEvent>;
  Event: TBausteinReviewEvent;
  I, J, K, Row: Integer;
  Details, ReqLabel, When: string;
begin
  if not WorkflowActive or (FActiveTarget.Id = 0) or (FActiveBausteinId <= 0) then
    Exit;
  if IsInheritedBaustein(FActiveBausteinId) or (not FContext.IsRemote) then
    Exit;
  Events := FContext.TargetObjectRepository.LoadReviewHistory(
    FActiveProject.Id, FActiveTarget.Id, FActiveBausteinId);
  if (Length(Events) = 0) and (FContext.TargetObjectRepository.LastError <> '') then
  begin
    MessageDlg(FContext.TargetObjectRepository.LastError, mtWarning, [mbOK], 0);
    Exit;
  end;
  Dlg := TForm.Create(Self);
  try
    Dlg.Caption := 'Pr'#$00FC'fhistorie';
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poOwnerFormCenter;
    Dlg.ClientWidth := 720;
    Dlg.ClientHeight := 360;
    Dlg.Font.Name := 'Segoe UI';
    Dlg.Font.Height := -12;
    Grid := TStringGrid.Create(Dlg);
    Grid.Parent := Dlg;
    Grid.Left := 12;
    Grid.Top := 12;
    Grid.Width := Dlg.ClientWidth - 24;
    Grid.Height := 300;
    Grid.Anchors := [akLeft, akTop, akRight, akBottom];
    Grid.ColCount := 4;
    Grid.RowCount := 2;
    Grid.FixedRows := 1;
    Grid.Options := Grid.Options + [goRowSelect, goColSizing] - [goRangeSelect];
    Grid.Cells[0, 0] := 'Zeit';
    Grid.Cells[1, 0] := 'Aktion';
    Grid.Cells[2, 0] := 'Von';
    Grid.Cells[3, 0] := 'Begr'#$00FC'ndung';
    Grid.ColWidths[0] := 120;
    Grid.ColWidths[1] := 110;
    Grid.ColWidths[2] := 140;
    Grid.ColWidths[3] := 300;
    if Length(Events) = 0 then
    begin
      Grid.Cells[0, 1] := 'Noch keine Eintr'#$00E4'ge.';
      Grid.Cells[1, 1] := '';
      Grid.Cells[2, 1] := '';
      Grid.Cells[3, 1] := '';
    end
    else
    begin
      Grid.RowCount := Length(Events) + 1;
      for I := 0 to High(Events) do
      begin
        Event := Events[I];
        Row := I + 1;
        if Event.CreatedAt > 0 then
          When := FormatDateTime('dd.mm.yyyy hh:nn', Event.CreatedAt)
        else
          When := '';
        Details := Event.Note;
        for J := 0 to High(Event.ReturnedRequirementIds) do
        begin
          ReqLabel := '';
          for K := 0 to High(FCurrentRequirements) do
            if FCurrentRequirements[K].Id = Event.ReturnedRequirementIds[J] then
            begin
              ReqLabel := FCurrentRequirements[K].ExternalId;
              Break;
            end;
          if ReqLabel = '' then
            ReqLabel := IntToStr(Event.ReturnedRequirementIds[J]);
          if Details = '' then
            Details := 'Teilr'#$00FC'ckgabe: ' + ReqLabel
          else if Pos('Teilr'#$00FC'ckgabe:', Details) = 0 then
            Details := Details + sLineBreak + 'Teilr'#$00FC'ckgabe: ' + ReqLabel
          else
            Details := Details + ', ' + ReqLabel;
        end;
        Grid.Cells[0, Row] := When;
        Grid.Cells[1, Row] := ReviewActionLabel(Event.Action);
        Grid.Cells[2, Row] := Event.ActorName;
        Grid.Cells[3, Row] := Details;
      end;
    end;
    EnableGridColumnSizing(Grid);
    BtnClose := TButton.Create(Dlg);
    BtnClose.Parent := Dlg;
    BtnClose.Caption := 'Schlie'#$00DF'en';
    BtnClose.ModalResult := mrOk;
    BtnClose.Default := True;
    BtnClose.Cancel := True;
    BtnClose.Width := 90;
    BtnClose.Height := 25;
    BtnClose.Left := Dlg.ClientWidth - BtnClose.Width - 12;
    BtnClose.Top := Dlg.ClientHeight - BtnClose.Height - 12;
    BtnClose.Anchors := [akRight, akBottom];
    Dlg.ShowModal;
  finally
    Dlg.Free;
  end;
end;

procedure TMainForm.DoShowNotifications(Sender: TObject);
begin
  ShowNotifications;
end;

procedure TMainForm.ShowNotifications;
var
  Dlg: TForm;
  Grid: TStringGrid;
  BtnOpen, BtnAll, BtnClose: TButton;
  Svc: THttpNotificationService;
  Items: TArray<TNotification>;
  Item: TNotification;
  I, Row: Integer;
  When: string;
  Cockpit: TCockpitItem;
begin
  if (FContext = nil) or (not FContext.IsRemote) or (FContext.ApiClient = nil) then
    Exit;
  Svc := THttpNotificationService.Create(FContext.ApiClient);
  try
    Items := Svc.List;
    if (Length(Items) = 0) and (Svc.LastError <> '') then
    begin
      MessageDlg(Svc.LastError, mtWarning, [mbOK], 0);
      Exit;
    end;
    Dlg := TForm.Create(Self);
    try
      Dlg.Caption := 'Mitteilungen';
      Dlg.BorderStyle := bsDialog;
      Dlg.Position := poOwnerFormCenter;
      Dlg.ClientWidth := 780;
      Dlg.ClientHeight := 380;
      Dlg.Font.Name := 'Segoe UI';
      Dlg.Font.Height := -12;
      Grid := TStringGrid.Create(Dlg);
      Grid.Parent := Dlg;
      Grid.Left := 12;
      Grid.Top := 12;
      Grid.Width := Dlg.ClientWidth - 24;
      Grid.Height := 310;
      Grid.Anchors := [akLeft, akTop, akRight, akBottom];
      Grid.ColCount := 4;
      Grid.RowCount := 2;
      Grid.FixedRows := 1;
      Grid.Options := Grid.Options + [goRowSelect, goColSizing] - [goRangeSelect];
      Grid.Cells[0, 0] := 'Zeit';
      Grid.Cells[1, 0] := 'Art';
      Grid.Cells[2, 0] := 'Projekt';
      Grid.Cells[3, 0] := 'Text';
      Grid.ColWidths[0] := 120;
      Grid.ColWidths[1] := 120;
      Grid.ColWidths[2] := 160;
      Grid.ColWidths[3] := 330;
      if Length(Items) = 0 then
      begin
        Grid.Cells[0, 1] := 'Keine Mitteilungen.';
        Grid.Cells[1, 1] := '';
        Grid.Cells[2, 1] := '';
        Grid.Cells[3, 1] := '';
      end
      else
      begin
        Grid.RowCount := Length(Items) + 1;
        for I := 0 to High(Items) do
        begin
          Item := Items[I];
          Row := I + 1;
          if Item.CreatedAt > 0 then
            When := FormatDateTime('dd.mm.yyyy hh:nn', Item.CreatedAt)
          else
            When := '';
          Grid.Cells[0, Row] := When;
          Grid.Cells[1, Row] := NotificationKindLabel(Item.Kind);
          Grid.Cells[2, Row] := Item.ProjectName;
          Grid.Cells[3, Row] := Item.Body;
        end;
      end;
      EnableGridColumnSizing(Grid);
      BtnOpen := TButton.Create(Dlg);
      BtnOpen.Parent := Dlg;
      BtnOpen.Caption := #$00D6'ffnen';
      BtnOpen.ModalResult := mrYes;
      BtnOpen.Width := 90;
      BtnOpen.Height := 25;
      BtnOpen.Left := 12;
      BtnOpen.Top := Dlg.ClientHeight - BtnOpen.Height - 12;
      BtnOpen.Anchors := [akLeft, akBottom];
      BtnOpen.Enabled := Length(Items) > 0;
      BtnAll := TButton.Create(Dlg);
      BtnAll.Parent := Dlg;
      BtnAll.Caption := 'Alle gelesen';
      BtnAll.ModalResult := mrAll;
      BtnAll.Width := 110;
      BtnAll.Height := 25;
      BtnAll.Left := BtnOpen.Left + BtnOpen.Width + 8;
      BtnAll.Top := BtnOpen.Top;
      BtnAll.Anchors := [akLeft, akBottom];
      BtnAll.Enabled := Length(Items) > 0;
      BtnClose := TButton.Create(Dlg);
      BtnClose.Parent := Dlg;
      BtnClose.Caption := 'Schlie'#$00DF'en';
      BtnClose.ModalResult := mrOk;
      BtnClose.Default := True;
      BtnClose.Cancel := True;
      BtnClose.Width := 90;
      BtnClose.Height := 25;
      BtnClose.Left := Dlg.ClientWidth - BtnClose.Width - 12;
      BtnClose.Top := BtnOpen.Top;
      BtnClose.Anchors := [akRight, akBottom];
      case Dlg.ShowModal of
        mrYes:
          if (Grid.Row > 0) and (Grid.Row <= Length(Items)) then
          begin
            Item := Items[Grid.Row - 1];
            Svc.MarkRead(Item.Id);
            if Item.ProjectId <> FActiveProject.Id then
              MessageDlg('Bitte zuerst das Projekt "' + Item.ProjectName + '" ' +
                #$00F6'ffnen.', mtInformation, [mbOK], 0)
            else
            begin
              FillChar(Cockpit, SizeOf(Cockpit), 0);
              Cockpit.TargetObjectId := Item.TargetObjectId;
              Cockpit.BausteinDbId := Item.BausteinId;
              Cockpit.Title := Item.Title;
              JumpToCockpitItem(Cockpit);
            end;
          end;
        mrAll:
          if not Svc.MarkAllRead then
            MessageDlg(Svc.LastError, mtWarning, [mbOK], 0);
      end;
    finally
      Dlg.Free;
    end;
  finally
    Svc.Free;
  end;
end;

function TMainForm.PromptReviewReturn(out ANote: string; out ARequirementIds: TArray<Integer>): Boolean;
var
  Dlg: TForm;
  List: TCheckListBox;
  Memo: TMemo;
  Lbl: TLabel;
  BtnOk, BtnCancel: TButton;
  I: Integer;
  Review: TBausteinReview;
  Count: Integer;
begin
  Result := False;
  SetLength(ARequirementIds, 0);
  ANote := '';
  Dlg := TForm.Create(Self);
  try
    Dlg.Caption := 'Zur'#$00FC'ckgeben';
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poOwnerFormCenter;
    Dlg.ClientWidth := 480;
    Dlg.ClientHeight := 420;
    Dlg.Font.Name := 'Segoe UI';
    Dlg.Font.Height := -12;
    Lbl := TLabel.Create(Dlg);
    Lbl.Parent := Dlg;
    Lbl.Left := 12;
    Lbl.Top := 12;
    Lbl.Width := 456;
    Lbl.WordWrap := True;
    Lbl.Caption := 'Keine Auswahl gibt den ganzen Baustein zur'#$00FC'ck. Mit Auswahl bleiben die anderen Anforderungen gesperrt.';
    List := TCheckListBox.Create(Dlg);
    List.Parent := Dlg;
    List.Left := 12;
    List.Top := 52;
    List.Width := 456;
    List.Height := 200;
    Review := CurrentReview;
    for I := 0 to High(FCurrentRequirements) do
    begin
      List.Items.Add(FCurrentRequirements[I].ExternalId + ' ' + FCurrentRequirements[I].Title);
      List.Checked[List.Items.Count - 1] :=
        ContainsReturnedRequirementId(Review.ReturnedRequirementIds, FCurrentRequirements[I].Id);
    end;
    Lbl := TLabel.Create(Dlg);
    Lbl.Parent := Dlg;
    Lbl.Left := 12;
    Lbl.Top := 260;
    Lbl.Caption := 'Begr'#$00FC'ndung der R'#$00FC'ckgabe:';
    Memo := TMemo.Create(Dlg);
    Memo.Parent := Dlg;
    Memo.Left := 12;
    Memo.Top := 280;
    Memo.Width := 456;
    Memo.Height := 80;
    BtnOk := TButton.Create(Dlg);
    BtnOk.Parent := Dlg;
    BtnOk.Caption := 'OK';
    BtnOk.Default := True;
    BtnOk.ModalResult := mrOk;
    BtnOk.Left := 292;
    BtnOk.Top := 372;
    BtnOk.Width := 85;
    BtnCancel := TButton.Create(Dlg);
    BtnCancel.Parent := Dlg;
    BtnCancel.Caption := 'Abbrechen';
    BtnCancel.Cancel := True;
    BtnCancel.ModalResult := mrCancel;
    BtnCancel.Left := 383;
    BtnCancel.Top := 372;
    BtnCancel.Width := 85;
    if Dlg.ShowModal <> mrOk then
      Exit;
    if Trim(Memo.Text) = '' then
    begin
      MessageDlg('Bitte eine Begr'#$00FC'ndung f'#$00FC'r die R'#$00FC'ckgabe eintragen.',
        mtWarning, [mbOK], 0);
      Exit;
    end;
    ANote := Trim(Memo.Text);
    Count := 0;
    for I := 0 to List.Count - 1 do
      if List.Checked[I] then
        Inc(Count);
    SetLength(ARequirementIds, Count);
    Count := 0;
    for I := 0 to List.Count - 1 do
      if List.Checked[I] and (I <= High(FCurrentRequirements)) then
      begin
        ARequirementIds[Count] := FCurrentRequirements[I].Id;
        Inc(Count);
      end;
    Result := True;
  finally
    Dlg.Free;
  end;
end;

procedure TMainForm.ReloadBausteinTree;
var
  B: TBaustein;
  GroupNode, BausteinNode: TTreeNode;
  GroupMap: TDictionary<string, TTreeNode>;
  SearchText: string;
  Caption: string;
  MatchingIds: TDictionary<Integer, Byte>;
  HasSearch: Boolean;
  Status: TApplicabilityStatus;
begin
  tvBausteine.Items.BeginUpdate;
  try
    tvBausteine.Items.Clear;
    GroupMap := TDictionary<string, TTreeNode>.Create;
    try
      SearchText := Trim(edtBausteinSearch.Text);
      HasSearch := SearchText <> '';
      if HasSearch then
        MatchingIds := MatchingBausteinIdsForSearch(SearchText)
      else
        MatchingIds := nil;
      try
        for B in FCatalogBausteine do
        begin
          if StatusFilterActive then
          begin
            if not FApplicabilityMap.TryGetValue(B.Id, Status) then
              Status := apUndefined;
            if not BausteinPassesStatusFilter(Status) then
              Continue;
          end;
          if HasSearch then
          begin
            if (MatchingIds = nil) or not MatchingIds.ContainsKey(B.Id) then
              Continue;
          end;
          if not GroupMap.TryGetValue(B.GroupName, GroupNode) then
          begin
            GroupNode := tvBausteine.Items.AddChild(nil, B.GroupName);
            GroupNode.Data := nil;
            GroupMap.Add(B.GroupName, GroupNode);
          end;
          Caption := BuildBausteinCaption(B);
          BausteinNode := tvBausteine.Items.AddChild(GroupNode, Caption);
          BausteinNode.Data := Pointer(B.Id);
        end;
        tvBausteine.FullExpand;
        if FActiveBausteinId > 0 then
          SelectBausteinInTree(FActiveBausteinId);
      finally
        MatchingIds.Free;
      end;
    finally
      GroupMap.Free;
    end;
  finally
    tvBausteine.Items.EndUpdate;
  end;
end;

function TMainForm.MatchingBausteinIdsForSearch(const ANeedle: string): TDictionary<Integer, Byte>;
var
  NeedleLower: string;
  B: TBaustein;
  R: TRequirement;
begin
  Result := TDictionary<Integer, Byte>.Create;
  NeedleLower := LowerCase(Trim(ANeedle));
  if NeedleLower = '' then
    Exit;
  for B in FCatalogBausteine do
  begin
    if (Pos(NeedleLower, LowerCase(B.ExternalId)) > 0) or
       (Pos(NeedleLower, LowerCase(B.Title)) > 0) or
       (Pos(NeedleLower, LowerCase(B.GroupName)) > 0) then
      Result.AddOrSetValue(B.Id, 1);
  end;
  for R in FCatalogRequirements do
  begin
    if (Pos(NeedleLower, LowerCase(R.ExternalId)) > 0) or
       (Pos(NeedleLower, LowerCase(R.Title)) > 0) or
       (Pos(NeedleLower, LowerCase(R.Text)) > 0) or
       (Pos(NeedleLower, LowerCase(R.ResponsibleRole)) > 0) then
      Result.AddOrSetValue(R.BausteinDbId, 1);
  end;
end;

procedure TMainForm.EnsureApplicableFilterFeasible;
begin
  if not StatusFilterActive or not HasActiveProject or (FActiveTarget.Id = 0) then
    Exit;
  if AnyBausteinMatchesStatusFilter then
    Exit;
  FSuppressStatusFilterChange := True;
  try
    ClearStatusFilter;
  finally
    FSuppressStatusFilterChange := False;
  end;
  ReloadBausteinTree;
  ShowTemporaryStatusMessage(
    Format('Statusfilter deaktiviert: F'#252'r "%s '#$2013' %s" gibt es keine Bausteine mit den ' +
      'gew'#228'hlten Stati. Ohne Haken werden alle Bausteine angezeigt.',
      [TargetObjectTypeToString(FActiveTarget.ObjType), FActiveTarget.Name]), 8000);
end;

procedure TMainForm.ShowBausteinNotApplicableMessage(ABausteinDbId: Integer;
  AStatus: TApplicabilityStatus);
begin
  ClearRequirementView;
  if AStatus = apNotApplicable then
    reRequirementText.Text :=
      Format('Dieser Baustein ist für das Zielobjekt "%s – %s" als "Nicht relevant" markiert.',
        [TargetObjectTypeToString(FActiveTarget.ObjType), FActiveTarget.Name])
  else
    reRequirementText.Text :=
      Format('Der Baustein ist für "%s – %s" noch nicht als anwendbar markiert.' + sLineBreak +
        sLineBreak +
        'Bitte zuerst per Rechtsklick auf den Baustein "Benötigt" oder "Möglicherweise" wählen. ' +
        'Erst dann können Anforderungen und Maßnahmen für dieses Zielobjekt bearbeitet werden.',
        [TargetObjectTypeToString(FActiveTarget.ObjType), FActiveTarget.Name]);
end;

procedure TMainForm.tvBausteineCustomDrawItem(Sender: TCustomTreeView; Node: TTreeNode;
  State: TCustomDrawState; var DefaultDraw: Boolean);
var
  BausteinId: Integer;
  Status: TApplicabilityStatus;
  Tier: TBausteinRecommendationTier;
begin
  DefaultDraw := True;
  if Node.Data = nil then
    Exit;
  BausteinId := Integer(Node.Data);
  if not FApplicabilityMap.TryGetValue(BausteinId, Status) then
    Status := apUndefined;
  if chkHighlightRecommendations.Checked and HasActiveProject and (FActiveTarget.Id > 0) and
     FRecommendedIds.ContainsKey(BausteinId) and (Status = apUndefined) then
  begin
    if FRecommendationTiers.TryGetValue(BausteinId, Tier) and (Tier = brtCore) then
      tvBausteine.Canvas.Font.Color := RGB(0, 102, 153)
    else
      tvBausteine.Canvas.Font.Color := RGB(0, 128, 96);
  end
  else
    case Status of
      apRequired: tvBausteine.Canvas.Font.Color := clMaroon;
      apPossible: tvBausteine.Canvas.Font.Color := RGB(0, 128, 0);
      apNotApplicable: tvBausteine.Canvas.Font.Color := clGrayText;
    else
      tvBausteine.Canvas.Font.Color := clWindowText;
    end;
end;

procedure TMainForm.tvBausteineDblClick(Sender: TObject);
begin
  DoViewBaustein(Sender);
end;

procedure TMainForm.sgMeasuresDblClick(Sender: TObject);
begin
  DoEditMeasure(Sender);
end;

function TMainForm.SelectedBausteinId: Integer;
begin
  Result := 0;
  if (tvBausteine.Selected <> nil) and (tvBausteine.Selected.Data <> nil) then
    Result := Integer(tvBausteine.Selected.Data);
end;

procedure TMainForm.ClearRequirementView;
begin
  FActiveRequirementId := 0;
  SetLength(FCurrentRequirements, 0);
  sgRequirements.RowCount := 2;
  sgRequirements.Rows[1].Clear;
  reRequirementText.Clear;
  FSuppressAssessmentSave := True;
  cboAssessmentStatus.ItemIndex := 0;
  edtResponsible.Text := '';
  chkHasDueDate.Checked := False;
  dtpDueDate.Enabled := False;
  memAssessmentNote.Clear;
  btnExpandNote.Enabled := False;
  FSuppressAssessmentSave := False;
  sgMeasures.RowCount := 2;
  sgMeasures.Rows[1].Clear;
end;

procedure TMainForm.LoadRequirementsForBaustein(ABausteinDbId: Integer);
var
  R: TRequirement;
  Assessment: TRequirementAssessment;
  Row: Integer;
  MeasureCnt: Integer;
  PreferredId: Integer;
  Found: Boolean;
  PreviousSuppress: Boolean;
  AssessId: Integer;
begin
  if FLoadingRequirements then
    Exit;
  if not HasActiveProject or (FActiveTarget.Id = 0) or (ABausteinDbId = 0) then
  begin
    ClearRequirementView;
    Exit;
  end;
  FLoadingRequirements := True;
  PreviousSuppress := FSuppressAssessmentSave;
  FSuppressAssessmentSave := True;
  try
  PreferredId := FActiveRequirementId;
  AssessId := AssessmentTargetId(ABausteinDbId);
  FMeasureCounts.Free;
  FMeasureCounts := FContext.MeasureRepository.MeasureCounts(FActiveProject.Id, AssessId);
  FCurrentRequirements := FContext.CatalogRepository.LoadRequirements(ABausteinDbId);
  sgRequirements.RowCount := 1;
  Row := 1;
  for R in FCurrentRequirements do
  begin
    if R.Withdrawn then
      Continue;
    if not RequirementLevelApplies(R.Level, FActiveTarget.ProtectionNeed) then
      Continue;
    Assessment := FContext.ProjectRepository.LoadAssessment(
      FActiveProject.Id, AssessId, R.Id);
    if AssessmentStatusFilterActive and not RequirementPassesStatusFilter(Assessment.Status) then
      Continue;
    Inc(Row);
    sgRequirements.RowCount := Row + 1;
    if FMeasureCounts.TryGetValue(R.Id, MeasureCnt) then
    else
      MeasureCnt := 0;
    sgRequirements.Cells[0, Row] := R.ExternalId;
    sgRequirements.Cells[1, Row] := RequirementLevelToString(R.Level);
    sgRequirements.Cells[2, Row] := R.ResponsibleRole;
    sgRequirements.Cells[3, Row] := AssessmentStatusToString(Assessment.Status);
    sgRequirements.Cells[4, Row] := Assessment.Responsible;
    if IsValidDate(Assessment.DueDate) then
      sgRequirements.Cells[5, Row] := FormatDateTime('dd.mm.yyyy', Assessment.DueDate)
    else
      sgRequirements.Cells[5, Row] := '';
    if MeasureCnt > 0 then
      sgRequirements.Cells[6, Row] := IntToStr(MeasureCnt)
    else
      sgRequirements.Cells[6, Row] := '';
    sgRequirements.Cells[7, Row] := R.Title;
    sgRequirements.Objects[0, Row] := TObject(R.Id);
    if IsAssessmentDueDateOverdue(Assessment) then
      sgRequirements.Objects[2, Row] := TObject(1)
    else
      sgRequirements.Objects[2, Row] := nil;
  end;
  if sgRequirements.RowCount > 1 then
  begin
    Found := False;
    if PreferredId > 0 then
    begin
      for Row := 1 to sgRequirements.RowCount - 1 do
        if Integer(sgRequirements.Objects[0, Row]) = PreferredId then
        begin
          sgRequirements.Row := Row;
          LoadRequirementDetails(Row);
          Found := True;
          Break;
        end;
    end;
    if not Found then
    begin
      sgRequirements.Row := 1;
      LoadRequirementDetails(1);
    end;
  end
  else
    ClearRequirementView;
  finally
    FSuppressAssessmentSave := PreviousSuppress;
    FLoadingRequirements := False;
    ApplyInheritedUiState;
  end;
end;

procedure TMainForm.LoadRequirementDetails(ARow: Integer);
var
  ReqId: Integer;
  R: TRequirement;
  Assessment: TRequirementAssessment;
  I: Integer;
begin
  if ARow < 1 then
    Exit;
  ReqId := Integer(sgRequirements.Objects[0, ARow]);
  if ReqId = 0 then
    Exit;
  FActiveRequirementId := ReqId;
  if HasActiveProject and (FActiveTarget.Id > 0) then
    FLastRequirementByTarget.AddOrSetValue(FActiveTarget.Id, ReqId);
  FillChar(R, SizeOf(R), 0);
  for I := 0 to High(FCurrentRequirements) do
    if FCurrentRequirements[I].Id = ReqId then
    begin
      R := FCurrentRequirements[I];
      Break;
    end;
  if R.Id = 0 then
    Exit;
  TRequirementTextFormatter.ApplyToRichEdit(reRequirementText, R.Text);
  Assessment := FContext.ProjectRepository.LoadAssessment(
    FActiveProject.Id, AssessmentTargetId(FActiveBausteinId), ReqId);
  SyncAssessmentUi(Assessment);
  if IsInheritedBaustein(FActiveBausteinId) then
  begin
    FSuppressAssessmentSave := True;
    memAssessmentNote.Text := FContext.TargetObjectRepository.LoadDeviation(
      FActiveProject.Id, FActiveTarget.Id, FActiveBausteinId);
    FSuppressAssessmentSave := False;
  end;
  LoadMeasuresForCurrentRequirement;
  ApplyInheritedUiState;
end;

procedure TMainForm.LoadMeasuresForCurrentRequirement;
var
  M: TMeasure;
  Row: Integer;
begin
  sgMeasures.RowCount := 1;
  if not HasActiveProject or (FActiveTarget.Id = 0) or (FActiveRequirementId = 0) then
    Exit;
  FCurrentMeasures := FContext.MeasureRepository.LoadMeasures(
    FActiveProject.Id, AssessmentTargetId(FActiveBausteinId), FActiveRequirementId);
  Row := 1;
  for M in FCurrentMeasures do
  begin
    Inc(Row);
    sgMeasures.RowCount := Row + 1;
    sgMeasures.Cells[0, Row] := M.Title;
    sgMeasures.Cells[1, Row] := M.Responsible;
    if IsValidDate(M.DueDate) then
      sgMeasures.Cells[2, Row] := DateToIso(M.DueDate)
    else
      sgMeasures.Cells[2, Row] := '';
    sgMeasures.Cells[3, Row] := MeasureStatusToString(M.Status);
    sgMeasures.Objects[0, Row] := TObject(M.Id);
  end;
end;

procedure TMainForm.SyncAssessmentUi(const AAssessment: TRequirementAssessment);
begin
  FSuppressAssessmentSave := True;
  cboAssessmentStatus.ItemIndex := Ord(AAssessment.Status);
  edtResponsible.Text := AAssessment.Responsible;
  chkHasDueDate.Checked := IsValidDate(AAssessment.DueDate);
  dtpDueDate.Enabled := chkHasDueDate.Checked and CanEditActiveProject
    and not IsInheritedBaustein(FActiveBausteinId) and not ActiveRequirementLocked;
  if chkHasDueDate.Checked then
    dtpDueDate.Date := AAssessment.DueDate;
  memAssessmentNote.Text := AAssessment.Note;
  FCurrentAssessmentVersion := AAssessment.Version;
  FSuppressAssessmentSave := False;
end;

procedure TMainForm.ApplyAssessmentConflict(const AAssessment: TRequirementAssessment;
  ARequirementDbId: Integer; AShowDialog: Boolean);
var
  Refreshed: TRequirementAssessment;
begin
  Refreshed := AAssessment;
  if FMeasureCounts.TryGetValue(ARequirementDbId, Refreshed.MeasureCount) then
  else
    Refreshed.MeasureCount := 0;
  FSuppressAssessmentSave := True;
  if (FActiveTarget.Id = Refreshed.TargetObjectId) and
     (FActiveRequirementId = ARequirementDbId) then
    SyncAssessmentUi(Refreshed);
  FSuppressAssessmentSave := False;
  if FActiveBausteinId > 0 then
    LoadRequirementsForBaustein(FActiveBausteinId);
  if AShowDialog then
  begin
    MessageDlg('Ein anderer Benutzer hat diese Bewertung zwischenzeitlich geändert. ' +
      'Die aktuelle Server-Version wurde geladen.', mtWarning, [mbOK], 0);
    FLastConflictNotifiedRequirementId := 0;
  end
  else if FLastConflictNotifiedRequirementId <> ARequirementDbId then
  begin
    ShowTemporaryStatusMessage(
      'Konflikt: Bewertung wurde von einem anderen Benutzer geändert und neu geladen.', 10000);
    FLastConflictNotifiedRequirementId := ARequirementDbId;
  end;
end;

function TMainForm.SaveCurrentAssessment(ANotifyDialog: Boolean): Boolean;
var
  Assessment: TRequirementAssessment;
  SaveResult: TAssessmentSaveResult;
begin
  if FSuppressAssessmentSave or not HasActiveProject or
     (FActiveTarget.Id = 0) or not CanEditActiveProject or ActiveRequirementLocked then
    Exit(True);
  if IsInheritedBaustein(FActiveBausteinId) then
    Exit(SaveDeviationNote);
  if FActiveRequirementId = 0 then
    Exit(True);
  FillChar(Assessment, SizeOf(Assessment), 0);
  Assessment.ProjectId := FActiveProject.Id;
  Assessment.TargetObjectId := FActiveTarget.Id;
  Assessment.RequirementDbId := FActiveRequirementId;
  Assessment.Version := FCurrentAssessmentVersion;
  if cboAssessmentStatus.ItemIndex >= 0 then
    Assessment.Status := TAssessmentStatus(cboAssessmentStatus.ItemIndex);
  Assessment.Responsible := edtResponsible.Text;
  if chkHasDueDate.Checked then
    Assessment.DueDate := dtpDueDate.Date;
  Assessment.Note := memAssessmentNote.Text;
  SaveResult := FContext.ProjectRepository.SaveAssessment(Assessment);
  if SaveResult.Status = assOk then
  begin
    FCurrentAssessmentVersion := SaveResult.Assessment.Version;
    if FLastConflictNotifiedRequirementId = FActiveRequirementId then
      FLastConflictNotifiedRequirementId := 0;
    ReloadProgress;
    if FActiveBausteinId > 0 then
      LoadRequirementsForBaustein(FActiveBausteinId);
    Exit(True);
  end;
  if SaveResult.Status = assVersionConflict then
  begin
    ApplyAssessmentConflict(SaveResult.Assessment, FActiveRequirementId, ANotifyDialog);
    Exit(False);
  end;
  if SaveResult.Status = assReviewLocked then
  begin
    ApplyInheritedUiState;
    if ANotifyDialog then
      MessageDlg(FContext.ProjectRepository.LastError, mtWarning, [mbOK], 0)
    else
      ShowTemporaryStatusMessage(FContext.ProjectRepository.LastError, 8000);
    Exit(False);
  end;
  if ANotifyDialog then
    MessageDlg('Speichern fehlgeschlagen: ' + FContext.ProjectRepository.LastError,
      mtError, [mbOK], 0);
  Result := False;
end;

procedure TMainForm.SaveAssessmentFields;
begin
  if FSuppressAssessmentSave or not CanEditActiveProject or ActiveRequirementLocked then
    Exit;
  if not SaveCurrentAssessment(False) then
    ShowTemporaryStatusMessage('Speichern fehlgeschlagen: ' +
      FContext.ProjectRepository.LastError, 5000);
end;

procedure TMainForm.memAssessmentNoteChange(Sender: TObject);
begin
  SaveAssessmentFields;
end;

procedure TMainForm.btnExpandNoteClick(Sender: TObject);
var
  Txt: string;
begin
  Txt := memAssessmentNote.Text;
  if TTextEditorForm.Execute(lblAssessmentNote.Caption, Txt, memAssessmentNote.ReadOnly) then
  begin
    memAssessmentNote.Text := Txt;
    SaveAssessmentFields;
  end;
end;

procedure TMainForm.DoShowSollIstReport(Sender: TObject);
var
  Report: TReportForm;
begin
  if not HasActiveProject then
    Exit;
  Report := TReportForm.Create(Self, FContext, FActiveProject, FActiveTarget);
  try
    Report.ShowModal;
  finally
    Report.Free;
  end;
end;

procedure TMainForm.DoShowCockpit(Sender: TObject);
var
  Item: TCockpitItem;
  UserName, UserEmail: string;
begin
  if not HasActiveProject then
    Exit;
  UserName := '';
  UserEmail := '';
  if FContext.IsRemote then
  begin
    UserName := FContext.RemoteUser.DisplayName;
    UserEmail := FContext.RemoteUser.Email;
  end;
  if TCockpitForm.Execute(Self, FContext, FActiveProject, UserName, UserEmail,
    FContext.RemoteUser.Id, Item) then
    JumpToCockpitItem(Item);
end;

procedure TMainForm.EnsureRequirementFilterAllows(AStatus: TAssessmentStatus);
begin
  if not AssessmentStatusFilterActive then
    Exit;
  if RequirementPassesStatusFilter(AStatus) then
    Exit;
  case AStatus of
    asOpen: chkReqFilterOpen.Checked := True;
    asPartial: chkReqFilterPartial.Checked := True;
    asFulfilled: chkReqFilterFulfilled.Checked := True;
  else
    chkReqFilterNotApplicable.Checked := True;
  end;
end;

procedure TMainForm.JumpToCockpitItem(const AItem: TCockpitItem);
begin
  if AItem.TargetObjectId <= 0 then
    Exit;
  SaveCurrentAssessment;
  if Trim(edtBausteinSearch.Text) <> '' then
    edtBausteinSearch.Text := '';
  FLastBausteinByTarget.AddOrSetValue(AItem.TargetObjectId, AItem.BausteinDbId);
  FLastRequirementByTarget.AddOrSetValue(AItem.TargetObjectId, AItem.RequirementDbId);
  FActiveRequirementId := AItem.RequirementDbId;
  ApplyTargetSelection(AItem.TargetObjectId, False);
  EnsureRequirementFilterAllows(AItem.AssessmentStatus);
  if AItem.BausteinDbId > 0 then
  begin
    if FActiveBausteinId <> AItem.BausteinDbId then
      ApplyBausteinSelection(AItem.BausteinDbId)
    else
      LoadRequirementsForBaustein(AItem.BausteinDbId);
  end;
  SelectRequirementRow(AItem.RequirementDbId);
  ShowTemporaryStatusMessage('Cockpit: ' + AItem.RequirementExternalId + ' ' + AItem.Title, 4000);
end;

procedure TMainForm.DoImportCatalog(Sender: TObject);
var
  Dlg: TOpenDialog;
begin
  Dlg := TOpenDialog.Create(Self);
  try
    Dlg.Filter := 'Katalogdateien (*.xml;*.json)|*.xml;*.json|XML-Dateien (*.xml)|*.xml|JSON-Dateien (*.json)|*.json';
    Dlg.FileName := DefaultGrundschutzXml;
    if not Dlg.Execute then
      Exit;
    Screen.Cursor := crHourGlass;
    try
      if FContext.ImportCatalogFile(Dlg.FileName) then
      begin
        ReloadCatalog;
        MessageDlg('Katalog erfolgreich importiert.', mtInformation, [mbOK], 0);
      end
      else
        MessageDlg('Import fehlgeschlagen: ' + FContext.LastError, mtError, [mbOK], 0);
    finally
      Screen.Cursor := crDefault;
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TMainForm.DoCreateProject(Sender: TObject);
var
  P: TProject;
  Scope: TTargetObject;
begin
  if not TProjectForm.ExecuteCreate(P, FContext.IsRemote) then
    Exit;
  P := FContext.ProjectRepository.CreateProject(P.Name, P.Description, FContext.CatalogVersion,
    P.Visibility);
  if P.Id = 0 then
  begin
    MessageDlg('Projekt konnte nicht erstellt werden: ' + FContext.ProjectRepository.LastError,
      mtError, [mbOK], 0);
    Exit;
  end;
  Scope := FContext.TargetObjectRepository.CreateDefaultScope(P.Id, P.Name);
  if Scope.Id = 0 then
  begin
    MessageDlg('Standard-Zielobjekt konnte nicht erstellt werden.',
      mtError, [mbOK], 0);
    Exit;
  end;
  FActiveProject := P;
  FillChar(FActiveTarget, SizeOf(FActiveTarget), 0);
  FActiveBausteinId := 0;
  FLastBausteinByTarget.Clear;
  FLastRequirementByTarget.Clear;
  ReloadTargetObjects;
  ApplyTargetSelection(Scope.Id);
  UpdateProjectUi;
end;

procedure TMainForm.DoOpenProject(Sender: TObject);
var
  Projects: TArray<TProject>;
  Selected: TProject;
  Session: TSessionSelection;
begin
  Projects := FContext.ProjectRepository.LoadProjects;
  if Length(Projects) = 0 then
  begin
    MessageDlg('Keine Projekte vorhanden.', mtInformation, [mbOK], 0);
    Exit;
  end;
  if not TProjectOpenForm.Execute(Projects, Selected, FContext.IsRemote) then
    Exit;
  FActiveProject := Selected;
  FillChar(FActiveTarget, SizeOf(FActiveTarget), 0);
  FLastBausteinByTarget.Clear;
  FLastRequirementByTarget.Clear;
  TAppSessionStore.LoadTargetSelections(FActiveProject.Id, FLastBausteinByTarget,
    FLastRequirementByTarget);
  Session := TAppSessionStore.LoadSession(FActiveProject.Id);
  if (FLastBausteinByTarget.Count = 0) and (Session.TargetObjectId > 0) then
  begin
    if Session.BausteinId > 0 then
      FLastBausteinByTarget.AddOrSetValue(Session.TargetObjectId, Session.BausteinId);
    if Session.RequirementId > 0 then
      FLastRequirementByTarget.AddOrSetValue(Session.TargetObjectId, Session.RequirementId);
  end;
  ReloadTargetObjects(Session.TargetObjectId);
  UpdateProjectUi;
end;

procedure TMainForm.DoCloseProject(Sender: TObject);
begin
  PersistSessionSelection;
  SaveCurrentAssessment;
  FillChar(FActiveProject, SizeOf(FActiveProject), 0);
  FillChar(FActiveTarget, SizeOf(FActiveTarget), 0);
  FActiveBausteinId := 0;
  tvTargets.Items.Clear;
  ClearRequirementView;
  ReloadBausteinTree;
  ReloadProgress;
  UpdateProjectUi;
end;

procedure TMainForm.DoEditProject(Sender: TObject);
var
  P: TProject;
begin
  if not HasActiveProject then
    Exit;
  P := FActiveProject;
  if not TProjectForm.ExecuteEdit(P, FContext.IsRemote,
    FContext.IsRemote and (FActiveProject.Role = 'owner')) then
    Exit;
  if not FContext.ProjectRepository.UpdateProject(P) then
  begin
    MessageDlg('Speichern fehlgeschlagen: ' + FContext.ProjectRepository.LastError,
      mtError, [mbOK], 0);
    Exit;
  end;
  FActiveProject := P;
  UpdateProjectUi;
  ReloadReviews;
  ApplyInheritedUiState;
end;

procedure TMainForm.DoManageMembers(Sender: TObject);
begin
  if not FContext.IsRemote or (FActiveProject.Id = 0) then
    Exit;
  TProjectMembersForm.Execute(Self, FContext.ApiClient, FActiveProject.Id, FActiveProject.Name,
    FActiveProject.Role = 'owner', FContext.IsRemoteAdmin);
end;

procedure TMainForm.DoDeleteProject(Sender: TObject);
begin
  if not HasActiveProject then
    Exit;
  if MessageDlg('Projekt "' + FActiveProject.Name + '" wirklich löschen?',
    mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;
  if not FContext.ProjectRepository.DeleteProject(FActiveProject.Id) then
  begin
    MessageDlg('Löschen fehlgeschlagen: ' + FContext.ProjectRepository.LastError,
      mtError, [mbOK], 0);
    Exit;
  end;
  DoCloseProject(Sender);
end;

procedure TMainForm.DoAddTarget(Sender: TObject);
var
  O, Parent: TTargetObject;
  Objects: TArray<TTargetObject>;
  Layer: TTargetObjectType;
  FromLayer: Boolean;
begin
  if not HasActiveProject then
  begin
    MessageDlg('Bitte zuerst ein Projekt öffnen.', mtInformation, [mbOK], 0);
    Exit;
  end;
  if not CanEditActiveProject then
  begin
    MessageDlg('Keine Berechtigung zum Bearbeiten dieses Projekts.', mtWarning, [mbOK], 0);
    Exit;
  end;
  Objects := FContext.TargetObjectRepository.LoadTargetObjects(FActiveProject.Id);
  FromLayer := IsLayerGroupNode(tvTargets.Selected, Layer);
  if FromLayer then
    Parent := FindRootScope(Objects)
  else
    Parent := ResolveParentForNewTarget(Objects);
  if Parent.Id = 0 then
  begin
    MessageDlg('Kein Informationsverbund vorhanden. Bitte das Projekt neu anlegen.',
      mtWarning, [mbOK], 0);
    Exit;
  end;
  if not ModelAllowsEdit(Parent.ModelLocked, ActiveProjectRole, FContext.IsRemote) then
  begin
    MessageDlg(ModelLockMessage, mtInformation, [mbOK], 0);
    Exit;
  end;
  if not CanHaveChildTargetObjects(Parent.ObjType) then
  begin
    MessageDlg('Unter diesem Zielobjekt können keine Unterobjekte angelegt werden.',
      mtInformation, [mbOK], 0);
    Exit;
  end;
  FillChar(O, SizeOf(O), 0);
  O.ProjectId := FActiveProject.Id;
  O.ParentId := Parent.Id;
  O.ProtectionNeed := pnNormal;
  if FromLayer then
    O.ObjType := Layer
  else
    O.ObjType := DefaultChildTargetType(Parent.ObjType);
  O.InheritProtectionNeed := True;
  CopyProtectionNeedFromParent(O, Parent);
  ReloadProjectMembers;
  if not TTargetObjectForm.ExecuteCreate(O, Parent, FProjectMembers) then
    Exit;
  O := FContext.TargetObjectRepository.CreateTargetObject(O);
  if O.Id = 0 then
  begin
    MessageDlg('Zielobjekt konnte nicht erstellt werden: ' +
      FContext.TargetObjectRepository.LastError, mtError, [mbOK], 0);
    Exit;
  end;
  ReloadTargetObjects(O.Id);
end;

procedure TMainForm.DoEditTarget(Sender: TObject);
var
  O, Parent: TTargetObject;
  Objects: TArray<TTargetObject>;
begin
  if not HasActiveProject then
    Exit;
  if not CanEditActiveModel then
  begin
    if FActiveTarget.ModelLocked then
      MessageDlg(ModelLockMessage, mtInformation, [mbOK], 0)
    else
      MessageDlg('Keine Berechtigung zum Bearbeiten dieses Projekts.', mtWarning, [mbOK], 0);
    Exit;
  end;
  if FActiveTarget.Id = 0 then
  begin
    MessageDlg('Bitte zuerst ein Zielobjekt auswählen.', mtInformation, [mbOK], 0);
    Exit;
  end;
  Objects := FContext.TargetObjectRepository.LoadTargetObjects(FActiveProject.Id);
  O := FActiveTarget;
  Parent := FindTargetById(Objects, O.ParentId);
  ReloadProjectMembers;
  if not TTargetObjectForm.ExecuteEdit(O, Parent, FProjectMembers) then
    Exit;
  if not FContext.TargetObjectRepository.UpdateTargetObject(O) then
  begin
    MessageDlg('Speichern fehlgeschlagen: ' + FContext.TargetObjectRepository.LastError,
      mtError, [mbOK], 0);
    Exit;
  end;
  ReloadTargetObjects(O.Id);
end;

procedure TMainForm.DoToggleModelLock(Sender: TObject);
var
  Target: TTargetObject;
begin
  if not HasActiveProject or (FActiveTarget.Id = 0) then
    Exit;
  if not CanOwnActiveProject then
  begin
    MessageDlg('Nur der Besitzer kann das Modell festziehen.', mtWarning, [mbOK], 0);
    Exit;
  end;
  Target := FActiveTarget;
  Target.ModelLocked := not Target.ModelLocked;
  if not FContext.TargetObjectRepository.UpdateTargetObject(Target) then
  begin
    MessageDlg('Speichern fehlgeschlagen: ' + FContext.TargetObjectRepository.LastError,
      mtError, [mbOK], 0);
    Exit;
  end;
  ReloadTargetObjects(Target.Id);
  if Target.ModelLocked then
    ShowTemporaryStatusMessage('Modell festgezogen')
  else
    ShowTemporaryStatusMessage('Modell wieder ge'#$00F6'ffnet');
end;

procedure TMainForm.DoRefreshProject(Sender: TObject);
begin
  if not HasActiveProject then
    Exit;
  SaveCurrentAssessment;
  PersistSessionSelection;
  ReloadTargetObjects(FActiveTarget.Id);
  if FActiveBausteinId > 0 then
    LoadRequirementsForBaustein(FActiveBausteinId);
  ShowTemporaryStatusMessage('Projektstand aktualisiert');
end;

function TMainForm.ApplyTargetObjectMove(AObjectId, ANewParentId: Integer;
  AShowErrors: Boolean): Boolean;
var
  Objects: TArray<TTargetObject>;
  O, Parent: TTargetObject;
  Error: string;
begin
  Result := False;
  if not CanEditActiveProject or (AObjectId <= 0) or (ANewParentId <= 0) then
    Exit;
  Objects := FContext.TargetObjectRepository.LoadTargetObjects(FActiveProject.Id);
  O := FindTargetById(Objects, AObjectId);
  Parent := FindTargetById(Objects, ANewParentId);
  if not ModelAllowsEdit(O.ModelLocked, ActiveProjectRole, FContext.IsRemote) or
     not ModelAllowsEdit(Parent.ModelLocked, ActiveProjectRole, FContext.IsRemote) then
  begin
    if AShowErrors then
      MessageDlg(ModelLockMessage, mtInformation, [mbOK], 0);
    Exit;
  end;
  Error := TargetMoveRejectedReason(Objects, O, ANewParentId);
  if Error <> '' then
  begin
    if AShowErrors then
      MessageDlg(Error, mtInformation, [mbOK], 0);
    Exit;
  end;
  if O.ParentId = ANewParentId then
    Exit(True);
  O.ParentId := ANewParentId;
  Parent := FindTargetById(Objects, ANewParentId);
  FinalizeTargetObjectProtectionNeed(O, Parent);
  if not FContext.TargetObjectRepository.UpdateTargetObject(O) then
  begin
    if AShowErrors then
      MessageDlg('Verschieben fehlgeschlagen: ' + FContext.TargetObjectRepository.LastError,
        mtError, [mbOK], 0);
    Exit;
  end;
  if FActiveTarget.Id = O.Id then
    FActiveTarget := O;
  Result := True;
end;

function TMainForm.ParentIdForDropNode(Node: TTreeNode; const Objects: TArray<TTargetObject>;
  const AMoving: TTargetObject; out AParentId: Integer; out AError: string): Boolean;
var
  Layer: TTargetObjectType;
  Dest: TTargetObject;
  Scope: TTargetObject;
begin
  Result := False;
  AParentId := 0;
  AError := '';
  if Node = nil then
  begin
    AError := 'Bitte ein Ziel w'#$00E4'hlen.';
    Exit;
  end;
  Scope := FindRootScope(Objects);
  if IsLayerGroupNode(Node, Layer) then
  begin
    if Layer <> AMoving.ObjType then
    begin
      AError := Format('Dieses Zielobjekt geh'#$00F6'rt in die Schicht ' + #$201E + '%s' + #$201C + '.',
        [TargetObjectLayerGroupTitle(AMoving.ObjType)]);
      Exit;
    end;
    AParentId := Scope.Id;
  end
  else
  begin
    Dest := FindTargetById(Objects, Integer(Node.Data));
    AParentId := Dest.Id;
  end;
  AError := TargetMoveRejectedReason(Objects, AMoving, AParentId);
  Result := AError = '';
end;

procedure TMainForm.DoMoveTarget(Sender: TObject);
var
  Objects: TArray<TTargetObject>;
  ParentId: Integer;
begin
  if not CanEditActiveProject then
    Exit;
  if (FActiveTarget.Id = 0) or IsRootScopeTarget(FActiveTarget) then
    Exit;
  Objects := FContext.TargetObjectRepository.LoadTargetObjects(FActiveProject.Id);
  if not TMoveTargetForm.Execute(Objects, FActiveTarget, ParentId) then
    Exit;
  if not ApplyTargetObjectMove(FActiveTarget.Id, ParentId, True) then
    Exit;
  ReloadTargetObjects(FActiveTarget.Id);
  ShowTemporaryStatusMessage('Zielobjekt verschoben');
end;

procedure TMainForm.DoDeleteTarget(Sender: TObject);
begin
  if not HasActiveProject then
    Exit;
  if not CanEditActiveModel then
  begin
    if FActiveTarget.ModelLocked then
      MessageDlg(ModelLockMessage, mtInformation, [mbOK], 0)
    else
      MessageDlg('Keine Berechtigung zum Bearbeiten dieses Projekts.', mtWarning, [mbOK], 0);
    Exit;
  end;
  if FActiveTarget.Id = 0 then
  begin
    MessageDlg('Bitte zuerst ein Zielobjekt auswählen.', mtInformation, [mbOK], 0);
    Exit;
  end;
  if IsRootScopeTarget(FActiveTarget) then
  begin
    MessageDlg('Der Informationsverbund ist die Wurzel der Modellierung und kann nicht gelöscht werden.',
      mtInformation, [mbOK], 0);
    Exit;
  end;
  if MessageDlg(Format('Das Zielobjekt "%s" und alle untergeordneten Objekte wirklich löschen?',
    [FActiveTarget.Name]), mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;
  if not FContext.TargetObjectRepository.DeleteTargetObject(FActiveTarget.Id) then
  begin
    MessageDlg('Löschen fehlgeschlagen: ' + FContext.TargetObjectRepository.LastError,
      mtError, [mbOK], 0);
    Exit;
  end;
  FillChar(FActiveTarget, SizeOf(FActiveTarget), 0);
  ReloadTargetObjects;
  ClearRequirementView;
  UpdateProjectUi;
end;

procedure TMainForm.SelectTargetInTree(ATargetId: Integer);
var
  Node: TTreeNode;
begin
  Node := tvTargets.Items.GetFirstNode;
  while Node <> nil do
  begin
    if (Node.Data <> nil) and (Integer(Node.Data) = ATargetId) then
    begin
      FBlockTargetSelection := True;
      try
        Node.Selected := True;
        tvTargets.SetFocus;
      finally
        FBlockTargetSelection := False;
      end;
      Exit;
    end;
    Node := Node.GetNext;
  end;
end;

procedure TMainForm.ApplyTargetSelection(ATargetId: Integer; AAutoSwitchIfEmpty: Boolean);
var
  Objects: TArray<TTargetObject>;
  O: TTargetObject;
  BausteinId, RequirementId, AssignedCount, AlternateId: Integer;
  Pair: TPair<Integer, TApplicabilityStatus>;
  ErrMsg: string;
begin
  if not HasActiveProject or (ATargetId <= 0) then
  begin
    FillChar(FActiveTarget, SizeOf(FActiveTarget), 0);
    FActiveBausteinId := 0;
    ReloadBausteinTree;
    ClearRequirementView;
    UpdateProjectUi;
    Exit;
  end;

  FillChar(FActiveTarget, SizeOf(FActiveTarget), 0);
  Objects := FContext.TargetObjectRepository.LoadTargetObjects(FActiveProject.Id);
  for O in Objects do
    if O.Id = ATargetId then
    begin
      FActiveTarget := O;
      Break;
    end;
  if FActiveTarget.Id = 0 then
    Exit;

  SelectTargetInTree(ATargetId);

  ReloadApplicabilityFromServer;
  FMeasureCounts.Free;
  FMeasureCounts := FContext.MeasureRepository.MeasureCounts(
    FActiveProject.Id, FActiveTarget.Id);
  ReloadRecommendationMarkers;

  AssignedCount := 0;
  for Pair in FApplicabilityMap do
    if (Pair.Value = apRequired) or (Pair.Value = apPossible) then
      Inc(AssignedCount);

  if AAutoSwitchIfEmpty and (AssignedCount = 0) then
  begin
    AlternateId := FindAlternateTargetWithAssignments(Objects, FActiveTarget);
    if AlternateId > 0 then
    begin
      for O in Objects do
        if O.Id = AlternateId then
        begin
          StatusBar.Panels[1].Text := Format(
            'Wechsle zu „%s – %s [%s]" (dort liegen die Zuweisungen).',
            [TargetObjectTypeToString(O.ObjType), O.Name, ProtectionNeedToString(O.ProtectionNeed)]);
          Break;
        end;
      ApplyTargetSelection(AlternateId, False);
      Exit;
    end;
  end;

  FActiveBausteinId := 0;
  FActiveRequirementId := 0;
  if FLastBausteinByTarget.TryGetValue(FActiveTarget.Id, BausteinId) and
     IsBausteinApplicable(BausteinId) then
    FActiveBausteinId := BausteinId;

  ReloadBausteinTree;
  PopulateAssignedBausteinBox;
  EnsureApplicableFilterFeasible;
  if FActiveBausteinId > 0 then
  begin
    LoadRequirementsForBaustein(FActiveBausteinId);
    if FLastRequirementByTarget.TryGetValue(FActiveTarget.Id, RequirementId) then
      SelectRequirementRow(RequirementId);
  end
  else
    ClearRequirementView;
  UpdateProjectUi;
  PersistSessionSelection;

  if AssignedCount = 0 then
  begin
    ErrMsg := Trim(FContext.TargetObjectRepository.LastError);
    if ErrMsg <> '' then
      StatusBar.Panels[1].Text := Format('%s – %s: Zuweisungen nicht geladen – %s',
        [TargetObjectTypeToString(FActiveTarget.ObjType), FActiveTarget.Name, ErrMsg])
    else
      StatusBar.Panels[1].Text := Format('Projekt #%d – %s – %s: keine Bausteine zugewiesen',
        [FActiveProject.Id, TargetObjectTypeToString(FActiveTarget.ObjType), FActiveTarget.Name]);
  end
  else
    StatusBar.Panels[1].Text := Format('%s – %s: %d Baustein(e) zugewiesen',
      [TargetObjectTypeToString(FActiveTarget.ObjType), FActiveTarget.Name, AssignedCount]);
end;

procedure TMainForm.ApplyBausteinSelection(ABausteinId: Integer);
var
  ApplicabilityStatus: TApplicabilityStatus;
begin
  if ABausteinId <= 0 then
  begin
    if FActiveBausteinId <> 0 then
    begin
      FActiveBausteinId := 0;
      ClearRequirementView;
      PopulateAssignedBausteinBox;
      UpdateProjectUi;
    end;
    Exit;
  end;

  if not HasActiveProject or (FActiveTarget.Id = 0) then
    Exit;

  if not IsBausteinApplicable(ABausteinId) then
  begin
    if not FApplicabilityMap.TryGetValue(ABausteinId, ApplicabilityStatus) then
      ApplicabilityStatus := apUndefined;
    ShowBausteinNotApplicableMessage(ABausteinId, ApplicabilityStatus);
    if FActiveBausteinId > 0 then
      SelectBausteinInTree(FActiveBausteinId);
    Exit;
  end;

  if ABausteinId = FActiveBausteinId then
  begin
    LoadRequirementsForBaustein(ABausteinId);
    PopulateAssignedBausteinBox;
    Exit;
  end;

  SaveCurrentAssessment;
  FActiveBausteinId := ABausteinId;
  FActiveRequirementId := 0;
  if FActiveTarget.Id > 0 then
    FLastBausteinByTarget.AddOrSetValue(FActiveTarget.Id, ABausteinId);
  LoadRequirementsForBaustein(ABausteinId);
  PopulateAssignedBausteinBox;
  UpdateProjectUi;
end;

procedure TMainForm.SelectRequirementRow(ARequirementId: Integer);
var
  Row: Integer;
begin
  if ARequirementId <= 0 then
    Exit;
  for Row := sgRequirements.FixedRows to sgRequirements.RowCount - 1 do
    if Integer(sgRequirements.Objects[0, Row]) = ARequirementId then
    begin
      sgRequirements.Row := Row;
      LoadRequirementDetails(Row);
      Exit;
    end;
end;

procedure TMainForm.tvTargetsClick(Sender: TObject);
var
  Node: TTreeNode;
  P: TPoint;
  TargetId: Integer;
  Layer: TTargetObjectType;
begin
  P := tvTargets.ScreenToClient(Mouse.CursorPos);
  Node := tvTargets.GetNodeAt(P.X, P.Y);
  if Node = nil then
    Exit;
  if IsLayerGroupNode(Node, Layer) then
  begin
    if Node <> tvTargets.Selected then
      Node.Selected := True;
    Exit;
  end;
  if Node.Data = nil then
    Exit;
  TargetId := Integer(Node.Data);
  if TargetId <= 0 then
    Exit;
  if Node <> tvTargets.Selected then
    Node.Selected := True
  else
  begin
    if FActiveTarget.Id > 0 then
    begin
      FLastBausteinByTarget.AddOrSetValue(FActiveTarget.Id, FActiveBausteinId);
      FLastRequirementByTarget.AddOrSetValue(FActiveTarget.Id, FActiveRequirementId);
    end;
    SaveCurrentAssessment;
    ApplyTargetSelection(TargetId);
  end;
end;

procedure TMainForm.tvTargetsChange(Sender: TObject; Node: TTreeNode);
var
  TargetId: Integer;
  Layer: TTargetObjectType;
begin
  if FBlockTargetSelection then
    Exit;
  if Node = nil then
    Exit;
  if IsLayerGroupNode(Node, Layer) then
    Exit;
  if Node.Data = nil then
    Exit;
  TargetId := Integer(Node.Data);
  if TargetId <= 0 then
    Exit;
  if FActiveTarget.Id > 0 then
  begin
    FLastBausteinByTarget.AddOrSetValue(FActiveTarget.Id, FActiveBausteinId);
    FLastRequirementByTarget.AddOrSetValue(FActiveTarget.Id, FActiveRequirementId);
  end;
  SaveCurrentAssessment;
  ApplyTargetSelection(TargetId);
end;

procedure TMainForm.tvBausteineChange(Sender: TObject; Node: TTreeNode);
begin
  if Node = nil then
    Exit;
  if Node.Data = nil then
  begin
    ApplyBausteinSelection(0);
    Exit;
  end;
  ApplyBausteinSelection(Integer(Node.Data));
end;

procedure TMainForm.tvBausteineClick(Sender: TObject);
var
  Node: TTreeNode;
begin
  Node := tvBausteine.Selected;
  if (Node <> nil) and (Node.Data <> nil) then
    ApplyBausteinSelection(Integer(Node.Data));
end;

procedure TMainForm.SetBausteinApplicability(AStatus: TApplicabilityStatus; ABausteinId: Integer);
var
  App: TBausteinApplicability;
  BausteinId: Integer;
  B: TBaustein;
begin
  if ABausteinId > 0 then
    BausteinId := ABausteinId
  else
    BausteinId := SelectedBausteinId;

  if not HasActiveProject then
  begin
    MessageDlg('Bitte zuerst ein Projekt öffnen.', mtInformation, [mbOK], 0);
    Exit;
  end;
  if FActiveTarget.Id = 0 then
  begin
    MessageDlg('Bitte zuerst ein Zielobjekt wählen.', mtInformation, [mbOK], 0);
    Exit;
  end;
  if BausteinId = 0 then
  begin
    MessageDlg('Bitte zuerst einen Baustein wählen.', mtInformation, [mbOK], 0);
    Exit;
  end;
  if not CanEditActiveProject then
  begin
    MessageDlg('Keine Berechtigung zum Bearbeiten dieses Projekts.', mtWarning, [mbOK], 0);
    Exit;
  end;
  if not CanEditActiveModel then
  begin
    MessageDlg(ModelLockMessage, mtInformation, [mbOK], 0);
    Exit;
  end;
  if BausteinReviewLocked(BausteinId) then
  begin
    MessageDlg(ReviewLockMessage, mtInformation, [mbOK], 0);
    Exit;
  end;
  if IsInheritedBaustein(BausteinId) then
  begin
    MessageDlg('Die Zuweisung ist vom '#252'bergeordneten Zielobjekt geerbt und kann hier nicht entfernt werden.',
      mtInformation, [mbOK], 0);
    Exit;
  end;

  if AStatus = apUndefined then
  begin
    B := FindBausteinById(BausteinId);
    if MessageDlg(Format('Die Zuweisung von "%s %s" zum Zielobjekt "%s – %s" wirklich entfernen?',
      [B.ExternalId, B.Title, TargetObjectTypeToString(FActiveTarget.ObjType), FActiveTarget.Name]),
      mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
      Exit;
  end;
  FillChar(App, SizeOf(App), 0);
  App.ProjectId := FActiveProject.Id;
  App.TargetObjectId := FActiveTarget.Id;
  App.BausteinDbId := BausteinId;
  App.Status := AStatus;
  if not FContext.TargetObjectRepository.SaveApplicability(App) then
  begin
    MessageDlg('Speichern fehlgeschlagen: ' + FContext.TargetObjectRepository.LastError,
      mtError, [mbOK], 0);
    StatusBar.Panels[1].Text := FContext.TargetObjectRepository.LastError;
    Exit;
  end;
  B := FindBausteinById(BausteinId);
  if FContext.IsRemote then
    StatusBar.Panels[1].Text := Format('%s %s als %s für %s gespeichert (Server)',
      [B.ExternalId, B.Title, ApplicabilityStatusToString(AStatus), FActiveTarget.Name])
  else
    StatusBar.Panels[1].Text := Format('%s %s als %s für %s gespeichert (lokal)',
      [B.ExternalId, B.Title, ApplicabilityStatusToString(AStatus), FActiveTarget.Name]);
  ReloadApplicabilityFromServer;
  if (AStatus = apRequired) or (AStatus = apPossible) then
  begin
    FActiveBausteinId := BausteinId;
    if FActiveTarget.Id > 0 then
      FLastBausteinByTarget.AddOrSetValue(FActiveTarget.Id, BausteinId);
  end;
  ReloadRecommendationMarkers;
  ReloadBausteinTree;
  PopulateAssignedBausteinBox;
  if BausteinId = FActiveBausteinId then
    LoadRequirementsForBaustein(FActiveBausteinId);
end;

procedure TMainForm.tvBausteineContextPopup(Sender: TObject; MousePos: TPoint; var Handled: Boolean);
var
  Node: TTreeNode;
begin
  FContextMenuBausteinId := 0;
  if not HasActiveProject or (FActiveTarget.Id = 0) then
  begin
    Handled := True;
    Exit;
  end;

  Node := tvBausteine.GetNodeAt(MousePos.X, MousePos.Y);
  if (Node = nil) or (Node.Data = nil) then
  begin
    Handled := True;
    Exit;
  end;

  Node.Selected := True;
  tvBausteine.SetFocus;
  FContextMenuBausteinId := NativeInt(Node.Data);

  mniBausteinRequired.Visible := CanEditActiveModel;
  mniBausteinPossible.Visible := CanEditActiveModel;
  mniBausteinNotApplicable.Visible := CanEditActiveModel;
  mniBausteinReset.Visible := CanEditActiveModel and not IsInheritedBaustein(FContextMenuBausteinId);
  mniBausteinSep1.Visible := CanEditActiveModel;
  mniBausteinSep2.Visible := CanEditActiveModel and not IsInheritedBaustein(FContextMenuBausteinId);
end;

procedure TMainForm.sgRequirementsSelectCell(Sender: TObject; ACol, ARow: Integer;
  var CanSelect: Boolean);
begin
  if ARow >= 1 then
    LoadRequirementDetails(ARow);
  CanSelect := True;
end;

procedure TMainForm.cboAssessmentStatusChange(Sender: TObject);
begin
  if not SaveCurrentAssessment(True) then
    ShowTemporaryStatusMessage('Speichern fehlgeschlagen: ' +
      FContext.ProjectRepository.LastError, 5000);
end;

procedure TMainForm.edtResponsibleExit(Sender: TObject);
begin
  SaveCurrentAssessment(False);
end;

procedure TMainForm.endProgramm(Sender: TObject);
begin
  Close;
end;

procedure TMainForm.ApplicabilityRequiredClick(Sender: TObject);
begin
  SetBausteinApplicability(apRequired, FContextMenuBausteinId);
end;

procedure TMainForm.ApplicabilityPossibleClick(Sender: TObject);
begin
  SetBausteinApplicability(apPossible, FContextMenuBausteinId);
end;

procedure TMainForm.ApplicabilityNotApplicableClick(Sender: TObject);
begin
  SetBausteinApplicability(apNotApplicable, FContextMenuBausteinId);
end;

procedure TMainForm.memAssessmentNoteExit(Sender: TObject);
begin
  SaveCurrentAssessment(False);
end;

procedure TMainForm.chkHasDueDateClick(Sender: TObject);
begin
  dtpDueDate.Enabled := chkHasDueDate.Checked and CanEditActiveProject
    and not IsInheritedBaustein(FActiveBausteinId) and not ActiveRequirementLocked;
  SaveCurrentAssessment(True);
end;

procedure TMainForm.dtpDueDateChange(Sender: TObject);
begin
  SaveCurrentAssessment(False);
end;

function TMainForm.StatusFilterActive: Boolean;
begin
  Result := chkFilterRequired.Checked or chkFilterPossible.Checked or
    chkFilterNotApplicable.Checked or chkFilterUndefined.Checked;
end;

function TMainForm.BausteinPassesStatusFilter(AStatus: TApplicabilityStatus): Boolean;
begin
  if not StatusFilterActive then
    Exit(True);
  case AStatus of
    apRequired: Result := chkFilterRequired.Checked;
    apPossible: Result := chkFilterPossible.Checked;
    apNotApplicable: Result := chkFilterNotApplicable.Checked;
  else
    Result := chkFilterUndefined.Checked;
  end;
end;

function TMainForm.AnyBausteinMatchesStatusFilter: Boolean;
var
  B: TBaustein;
  Status: TApplicabilityStatus;
begin
  Result := False;
  if not StatusFilterActive then
    Exit(True);
  for B in FCatalogBausteine do
  begin
    if not FApplicabilityMap.TryGetValue(B.Id, Status) then
      Status := apUndefined;
    if BausteinPassesStatusFilter(Status) then
      Exit(True);
  end;
end;

procedure TMainForm.ClearStatusFilter;
begin
  chkFilterRequired.Checked := False;
  chkFilterPossible.Checked := False;
  chkFilterNotApplicable.Checked := False;
  chkFilterUndefined.Checked := False;
end;

function TMainForm.AssessmentStatusFilterActive: Boolean;
begin
  Result := chkReqFilterOpen.Checked or chkReqFilterPartial.Checked or
    chkReqFilterFulfilled.Checked or chkReqFilterNotApplicable.Checked;
end;

function TMainForm.RequirementPassesStatusFilter(AStatus: TAssessmentStatus): Boolean;
begin
  if not AssessmentStatusFilterActive then
    Exit(True);
  case AStatus of
    asOpen: Result := chkReqFilterOpen.Checked;
    asPartial: Result := chkReqFilterPartial.Checked;
    asFulfilled: Result := chkReqFilterFulfilled.Checked;
  else
    Result := chkReqFilterNotApplicable.Checked;
  end;
end;

procedure TMainForm.edtBausteinSearchChange(Sender: TObject);
begin
  ReloadBausteinTree;
end;

procedure TMainForm.chkFilterStatusClick(Sender: TObject);
begin
  if FSuppressStatusFilterChange then
    Exit;
  ReloadBausteinTree;
end;

procedure TMainForm.chkReqFilterStatusClick(Sender: TObject);
begin
  if FActiveBausteinId > 0 then
    LoadRequirementsForBaustein(FActiveBausteinId);
end;

procedure TMainForm.chkHighlightRecommendationsClick(Sender: TObject);
begin
  ReloadBausteinTree;
end;

procedure TMainForm.ReloadApplicabilityFromServer;
var
  Map: TDictionary<Integer, TApplicabilityStatus>;
  Objects: TArray<TTargetObject>;
  ParentMaps: TObjectDictionary<Integer, TDictionary<Integer, TApplicabilityStatus>>;
  Ancestors: TArray<TTargetObject>;
  Parent: TTargetObject;
  Pair: TPair<Integer, TInheritedBaustein>;
begin
  FInheritedBausteine.Clear;
  if not HasActiveProject or (FActiveTarget.Id = 0) then
    Exit;
  Map := FContext.TargetObjectRepository.LoadApplicabilityMap(
    FActiveProject.Id, FActiveTarget.Id);
  FApplicabilityMap.Free;
  FApplicabilityMap := Map;
  Objects := FContext.TargetObjectRepository.LoadTargetObjects(FActiveProject.Id);
  ParentMaps := TObjectDictionary<Integer, TDictionary<Integer, TApplicabilityStatus>>.Create([doOwnsValues]);
  try
    Ancestors := TInheritanceService.AncestorChain(Objects, FActiveTarget);
    for Parent in Ancestors do
      ParentMaps.Add(Parent.Id,
        FContext.TargetObjectRepository.LoadApplicabilityMap(FActiveProject.Id, Parent.Id));
    TInheritanceService.CollectInherited(Objects, FActiveTarget, FApplicabilityMap,
      ParentMaps, FInheritedBausteine);
  finally
    ParentMaps.Free;
  end;
  for Pair in FInheritedBausteine do
    if not FApplicabilityMap.ContainsKey(Pair.Key) then
      FApplicabilityMap.Add(Pair.Key, Pair.Value.Status);
  ReloadReviews;
end;

procedure TMainForm.PopulateAssignedBausteinBox;
var
  Pair: TPair<Integer, TApplicabilityStatus>;
  AssignedIds: TList<Integer>;
  BausteinId: Integer;
  B: TBaustein;
  LabelText: string;
  I: Integer;
  ErrMsg: string;
begin
  FSuppressAssignedBausteinChange := True;
  try
    cboAssignedBausteine.Items.Clear;
    if not HasActiveProject or (FActiveTarget.Id = 0) then
    begin
      cboAssignedBausteine.Items.AddObject('— Kein Zielobjekt gewählt —', TObject(0));
      cboAssignedBausteine.ItemIndex := 0;
      Exit;
    end;

    AssignedIds := TList<Integer>.Create;
    try
      for Pair in FApplicabilityMap do
        if (Pair.Value = apRequired) or (Pair.Value = apPossible) then
          AssignedIds.Add(Pair.Key);
      AssignedIds.Sort;

      if AssignedIds.Count = 0 then
      begin
        ErrMsg := Trim(FContext.TargetObjectRepository.LastError);
        if ErrMsg <> '' then
        begin
          cboAssignedBausteine.Items.AddObject('— Zuweisungen nicht geladen —', TObject(0));
          cboAssignedBausteine.ItemIndex := 0;
          Exit;
        end;
        cboAssignedBausteine.Items.AddObject('— Keine Bausteine zugewiesen —', TObject(0));
        cboAssignedBausteine.ItemIndex := 0;
        Exit;
      end;

      for BausteinId in AssignedIds do
      begin
        B := FindBausteinById(BausteinId);
        LabelText := Format('%s %s (%s)', [B.ExternalId, B.Title,
          ApplicabilityStatusToString(FApplicabilityMap[BausteinId])]);
        if FInheritedBausteine.ContainsKey(BausteinId) then
          LabelText := #$2193' ' + LabelText;
        cboAssignedBausteine.Items.AddObject(LabelText, TObject(BausteinId));
      end;

      if FActiveBausteinId > 0 then
      begin
        for I := 0 to cboAssignedBausteine.Items.Count - 1 do
          if Integer(cboAssignedBausteine.Items.Objects[I]) = FActiveBausteinId then
          begin
            cboAssignedBausteine.ItemIndex := I;
            Break;
          end;
      end
      else
        cboAssignedBausteine.ItemIndex := 0;
    finally
      AssignedIds.Free;
    end;
  finally
    FSuppressAssignedBausteinChange := False;
  end;
end;

procedure TMainForm.cboAssignedBausteineChange(Sender: TObject);
var
  BausteinId: Integer;
begin
  if FSuppressAssignedBausteinChange or (cboAssignedBausteine.ItemIndex < 0) then
    Exit;
  BausteinId := Integer(cboAssignedBausteine.Items.Objects[cboAssignedBausteine.ItemIndex]);
  if BausteinId <= 0 then
    Exit;
  SaveCurrentAssessment;
  FActiveBausteinId := BausteinId;
  SelectBausteinInTree(BausteinId);
  LoadRequirementsForBaustein(BausteinId);
end;

procedure TMainForm.SelectBausteinInTree(ABausteinId: Integer);
var
  Node: TTreeNode;
begin
  Node := tvBausteine.Items.GetFirstNode;
  while Node <> nil do
  begin
    if (Node.Data <> nil) and (Integer(Node.Data) = ABausteinId) then
    begin
      Node.Selected := True;
      Exit;
    end;
    Node := Node.GetNext;
  end;
end;

procedure TMainForm.PersistSessionSelection;
var
  Session: TSessionSelection;
begin
  if not HasActiveProject then
    Exit;
  if FActiveTarget.Id > 0 then
  begin
    FLastBausteinByTarget.AddOrSetValue(FActiveTarget.Id, FActiveBausteinId);
    FLastRequirementByTarget.AddOrSetValue(FActiveTarget.Id, FActiveRequirementId);
    TAppSessionStore.SaveTargetSelection(FActiveProject.Id, FActiveTarget.Id,
      FActiveBausteinId, FActiveRequirementId);
  end;
  Session.TargetObjectId := FActiveTarget.Id;
  Session.BausteinId := FActiveBausteinId;
  Session.RequirementId := FActiveRequirementId;
  TAppSessionStore.SaveSession(FActiveProject.Id, Session);
end;

procedure TMainForm.OpenBausteinView(const B: TBaustein; const AInitialSearch: string);
var
  Requirements: TArray<TRequirement>;
begin
  if B.Id = 0 then
    Exit;
  Requirements := FContext.CatalogRepository.LoadRequirements(B.Id);
  TBausteinViewForm.Execute(Self, B, Requirements, AInitialSearch);
end;

procedure TMainForm.DoViewBaustein(Sender: TObject);
var
  B: TBaustein;
begin
  B := FindBausteinById(SelectedBausteinId);
  if B.Id = 0 then
  begin
    MessageDlg('Bitte zuerst einen Baustein in der Bausteinliste auswählen.',
      mtInformation, [mbOK], 0);
    Exit;
  end;
  OpenBausteinView(B, Trim(edtBausteinSearch.Text));
end;

procedure TMainForm.DoCatalogSearch(Sender: TObject);
begin
  TCatalogSearchForm.Execute(Self, FContext, FCatalogBausteine, FCatalogRequirements,
    Trim(edtBausteinSearch.Text));
end;

procedure TMainForm.DoApplyRecommendations(Sender: TObject);
var
  Recs: TArray<TBausteinRecommendation>;
  Selections: TArray<TBausteinRecommendationSelection>;
  Sel: TBausteinRecommendationSelection;
  App: TBausteinApplicability;
  AppliedCount: Integer;
begin
  if not HasActiveProject then
  begin
    MessageDlg('Bitte zuerst ein Projekt öffnen.', mtInformation, [mbOK], 0);
    Exit;
  end;
  if not CanEditActiveProject then
  begin
    MessageDlg('Keine Berechtigung zum Bearbeiten dieses Projekts.', mtWarning, [mbOK], 0);
    Exit;
  end;
  if not CanEditActiveModel then
  begin
    MessageDlg(ModelLockMessage, mtInformation, [mbOK], 0);
    Exit;
  end;
  if FActiveTarget.Id = 0 then
  begin
    MessageDlg('Bitte zuerst ein Zielobjekt wählen.', mtInformation, [mbOK], 0);
    Exit;
  end;

  Recs := TBausteinRecommendationService.BuildRecommendations(FCatalogBausteine, FActiveTarget);
  if Length(Recs) = 0 then
  begin
    MessageDlg(Format('Für Zielobjekt "%s" (%s, %s) sind keine Baustein-Empfehlungen hinterlegt.',
      [FActiveTarget.Name, TargetObjectTypeToString(FActiveTarget.ObjType),
       ProtectionNeedToString(FActiveTarget.ProtectionNeed)]), mtInformation, [mbOK], 0);
    Exit;
  end;

  if not TBausteinRecommendationForm.Execute(Recs, FApplicabilityMap, FActiveTarget, Selections) then
    Exit;
  if Length(Selections) = 0 then
  begin
    ShowTemporaryStatusMessage('Keine Baustein-Empfehlungen übernommen', 5000);
    Exit;
  end;

  AppliedCount := 0;
  for Sel in Selections do
  begin
    FillChar(App, SizeOf(App), 0);
    App.ProjectId := FActiveProject.Id;
    App.TargetObjectId := FActiveTarget.Id;
    App.BausteinDbId := Sel.BausteinDbId;
    App.Status := Sel.Status;
    if FContext.TargetObjectRepository.SaveApplicability(App) then
    begin
      FApplicabilityMap.AddOrSetValue(Sel.BausteinDbId, Sel.Status);
      Inc(AppliedCount);
    end;
  end;

  ReloadRecommendationMarkers;
  ReloadBausteinTree;
  PopulateAssignedBausteinBox;
  ReloadProgress;
  if FActiveBausteinId > 0 then
    LoadRequirementsForBaustein(FActiveBausteinId);
  StatusBar.Panels[1].Text := Format('%d Baustein-Empfehlungen übernommen', [AppliedCount]);
end;

procedure TMainForm.tvTargetsContextPopup(Sender: TObject; MousePos: TPoint; var Handled: Boolean);
var
  Node: TTreeNode;
  HasTarget: Boolean;
  Layer: TTargetObjectType;
  OnLayer: Boolean;
begin
  if not HasActiveProject or not CanEditActiveProject then
  begin
    Handled := True;
    Exit;
  end;

  Node := tvTargets.GetNodeAt(MousePos.X, MousePos.Y);
  if Node <> nil then
  begin
    Node.Selected := True;
    tvTargets.SetFocus;
  end;

  OnLayer := IsLayerGroupNode(tvTargets.Selected, Layer);
  HasTarget := FActiveTarget.Id > 0;
  mniTargetAdd.Visible := True;
  mniTargetAdd.Enabled := CanEditActiveModel or OnLayer;
  if OnLayer then
    mniTargetAdd.Caption := TargetObjectTypeToString(Layer) + ' hinzuf'#$00FC'gen'#$2026
  else if HasTarget and CanHaveChildTargetObjects(FActiveTarget.ObjType) then
    mniTargetAdd.Caption := 'Unterobjekt hinzuf'#$00FC'gen'#$2026
  else
    mniTargetAdd.Caption := 'Zielobjekt hinzuf'#$00FC'gen'#$2026;
  mniTargetEdit.Visible := HasTarget and not OnLayer;
  mniTargetEdit.Enabled := HasTarget and not OnLayer and CanEditActiveModel;
  mniTargetMove.Visible := CanDeleteActiveTarget and not OnLayer;
  mniTargetMove.Enabled := CanDeleteActiveTarget and not OnLayer and CanEditActiveModel;
  mniTargetDelete.Visible := HasTarget and not OnLayer;
  mniTargetDelete.Enabled := CanDeleteActiveTarget and not OnLayer and CanEditActiveModel;
  mniTargetLock.Visible := HasTarget and not OnLayer and CanOwnActiveProject;
  mniTargetLock.Enabled := HasTarget and not OnLayer and CanOwnActiveProject;
  if HasTarget and FActiveTarget.ModelLocked then
    mniTargetLock.Caption := 'Modell l'#$00F6'sen'
  else
    mniTargetLock.Caption := 'Modell festziehen';
  mniTargetSep.Visible := HasTarget and not OnLayer;
  mniTargetRecommendations.Visible := HasTarget and not OnLayer;
  mniTargetRecommendations.Enabled := HasTarget and not OnLayer and CanEditActiveModel;
end;

procedure TMainForm.tvTargetsStartDrag(Sender: TObject; var DragObject: TDragObject);
var
  Layer: TTargetObjectType;
begin
  FDragSourceId := 0;
  SetLength(FDragObjects, 0);
  if not CanEditActiveProject then
    Exit;
  if (tvTargets.Selected = nil) or IsLayerGroupNode(tvTargets.Selected, Layer) then
    Exit;
  FDragSourceId := Integer(tvTargets.Selected.Data);
  if FDragSourceId <= 0 then
    Exit;
  if not CanEditActiveModel then
    Exit;
  FDragObjects := FContext.TargetObjectRepository.LoadTargetObjects(FActiveProject.Id);
end;

procedure TMainForm.tvTargetsDragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState;
  var Accept: Boolean);
var
  Moving: TTargetObject;
  Node: TTreeNode;
  ParentId: Integer;
  Error: string;
begin
  Accept := False;
  if (Source <> tvTargets) or (FDragSourceId <= 0) then
    Exit;
  Moving := FindTargetById(FDragObjects, FDragSourceId);
  Node := tvTargets.GetNodeAt(X, Y);
  if not ParentIdForDropNode(Node, FDragObjects, Moving, ParentId, Error) then
    Exit;
  Accept := ParentId <> Moving.ParentId;
end;

procedure TMainForm.tvTargetsDragDrop(Sender, Source: TObject; X, Y: Integer);
var
  Moving: TTargetObject;
  Node: TTreeNode;
  ParentId: Integer;
  Error: string;
begin
  if (Source <> tvTargets) or (FDragSourceId <= 0) then
    Exit;
  Moving := FindTargetById(FDragObjects, FDragSourceId);
  Node := tvTargets.GetNodeAt(X, Y);
  if not ParentIdForDropNode(Node, FDragObjects, Moving, ParentId, Error) then
  begin
    if Error <> '' then
      MessageDlg(Error, mtInformation, [mbOK], 0);
    Exit;
  end;
  if not ApplyTargetObjectMove(Moving.Id, ParentId, True) then
    Exit;
  ReloadTargetObjects(Moving.Id);
  ShowTemporaryStatusMessage('Zielobjekt verschoben');
end;

procedure TMainForm.BausteinViewMenuClick(Sender: TObject);
begin
  DoViewBaustein(Sender);
end;

procedure TMainForm.ApplicabilityResetClick(Sender: TObject);
begin
  SetBausteinApplicability(apUndefined, FContextMenuBausteinId);
end;

procedure TMainForm.DoAddMeasure(Sender: TObject);
var
  M: TMeasure;
begin
  if FActiveRequirementId = 0 then
    Exit;
  if IsInheritedBaustein(FActiveBausteinId) or ActiveRequirementLocked then
    Exit;
  FillChar(M, SizeOf(M), 0);
  M.ProjectId := FActiveProject.Id;
  M.TargetObjectId := FActiveTarget.Id;
  M.RequirementDbId := FActiveRequirementId;
  M.Status := msOpen;
  if not TMeasureForm.ExecuteCreate(M) then
    Exit;
  M := FContext.MeasureRepository.CreateMeasure(M);
  if M.Id = 0 then
  begin
    MessageDlg('Maßnahme konnte nicht erstellt werden: ' + FContext.MeasureRepository.LastError,
      mtError, [mbOK], 0);
    Exit;
  end;
  if FMeasureCounts.ContainsKey(FActiveRequirementId) then
    FMeasureCounts[FActiveRequirementId] := FMeasureCounts[FActiveRequirementId] + 1
  else
    FMeasureCounts.Add(FActiveRequirementId, 1);
  LoadMeasuresForCurrentRequirement;
  LoadRequirementsForBaustein(FActiveBausteinId);
  ReloadProgress;
end;

procedure TMainForm.DoEditMeasure(Sender: TObject);
var
  Row, I: Integer;
  MeasureId: Integer;
  M: TMeasure;
  SaveResult: TMeasureSaveResult;
begin
  Row := sgMeasures.Row;
  if Row < 1 then
    Exit;
  MeasureId := Integer(sgMeasures.Objects[0, Row]);
  FillChar(M, SizeOf(M), 0);
  for I := 0 to High(FCurrentMeasures) do
    if FCurrentMeasures[I].Id = MeasureId then
    begin
      M := FCurrentMeasures[I];
      Break;
    end;
  if M.Id = 0 then
    Exit;
  if IsInheritedBaustein(FActiveBausteinId) or not CanEditActiveProject or ActiveRequirementLocked then
  begin
    TMeasureForm.ExecuteView(M);
    Exit;
  end;
  if CanEditActiveProject then
  begin
    if not TMeasureForm.ExecuteEdit(M) then
      Exit;
    SaveResult := FContext.MeasureRepository.UpdateMeasure(M);
    if SaveResult.Status = mssOk then
    begin
      LoadMeasuresForCurrentRequirement;
      ReloadProgress;
      Exit;
    end;
    if SaveResult.Status = mssVersionConflict then
    begin
      MessageDlg('Ein anderer Benutzer hat diese Ma'#223'nahme zwischenzeitlich ge'#$00E4'ndert. ' +
        'Die Liste wurde neu geladen.', mtWarning, [mbOK], 0);
      LoadMeasuresForCurrentRequirement;
      ReloadProgress;
      Exit;
    end;
    if SaveResult.Status = mssReviewLocked then
    begin
      ApplyInheritedUiState;
      MessageDlg(FContext.MeasureRepository.LastError, mtWarning, [mbOK], 0);
      Exit;
    end;
    MessageDlg('Speichern fehlgeschlagen: ' + FContext.MeasureRepository.LastError,
      mtError, [mbOK], 0);
  end
  else
    TMeasureForm.ExecuteView(M);
end;

procedure TMainForm.DoDeleteMeasure(Sender: TObject);
var
  Row: Integer;
  MeasureId: Integer;
begin
  Row := sgMeasures.Row;
  if (Row < 1) or IsInheritedBaustein(FActiveBausteinId) or ActiveRequirementLocked then
    Exit;
  MeasureId := Integer(sgMeasures.Objects[0, Row]);
  if MessageDlg('Maßnahme wirklich löschen?', mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;
  if not FContext.MeasureRepository.DeleteMeasure(MeasureId) then
  begin
    MessageDlg('Löschen fehlgeschlagen: ' + FContext.MeasureRepository.LastError,
      mtError, [mbOK], 0);
    Exit;
  end;
  if FMeasureCounts.ContainsKey(FActiveRequirementId) then
    FMeasureCounts[FActiveRequirementId] := Max(0, FMeasureCounts[FActiveRequirementId] - 1);
  LoadMeasuresForCurrentRequirement;
  LoadRequirementsForBaustein(FActiveBausteinId);
  ReloadProgress;
end;

end.
