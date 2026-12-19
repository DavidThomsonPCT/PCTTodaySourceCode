unit ufrmInstallSchedDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxMemo, cxDBEdit, cxLabel, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  ToolWin, ADODB, DB, cxStyles, System.StrUtils, System.UITypes,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, StdCtrls, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxLookAndFeelPainters, cxGroupBox, cxCheckGroup,
  cxDBCheckGroup, cxCheckBox, cxHyperLinkEdit, uHandleQuotes, ADOInt,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPScxCommon, PCTPageSetup, PCTPrintPreview, PCTPrint,
  dxPSContainerLnk, cxLookAndFeels, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses, JvLabel, JvDBControls;

type
  TfrmInstallSchedDataEntry = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    btnPost: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    pnlContactServices: TPanel;
    ToolButton1: TToolButton;
    btnErrors: TToolButton;
    ToolButton4: TToolButton;
    btnEmail: TToolButton;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    btnGoldenKey: TToolButton;
    ToolButton7: TToolButton;
    pnlServices: TJvCaptionPanel;
    cbInstallFinishedFloor: TcxDBCheckBox;
    cbTrashPickup: TcxDBCheckBox;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBCheckBox2: TcxDBCheckBox;
    cxDBCheckBox3: TcxDBCheckBox;
    cxDBCheckBox4: TcxDBCheckBox;
    cxDBCheckBox5: TcxDBCheckBox;
    cxDBCheckBox6: TcxDBCheckBox;
    qryInstallServices: TADOQuery;
    dsInstallServices: TDataSource;
    pnlContacts: TJvCaptionPanel;
    grdJobContacts: TcxGrid;
    tvJobContacts: TcxGridDBTableView;
    tvJobContactsJobID: TcxGridDBColumn;
    tvJobContactsID: TcxGridDBColumn;
    tvJobContactsRoleType: TcxGridDBColumn;
    tvJobContactsFirst_Name: TcxGridDBColumn;
    tvJobContactsLast_Name: TcxGridDBColumn;
    tvJobContactsPhone: TcxGridDBColumn;
    tvJobContactsCell: TcxGridDBColumn;
    tvJobContactsEmail: TcxGridDBColumn;
    tvJobContactsName: TcxGridDBColumn;
    tvJobContactsTitle: TcxGridDBColumn;
    tvJobContactsSort: TcxGridDBColumn;
    lvJobContacts: TcxGridLevel;
    qryJobContacts: TADODataSet;
    dsJobContacts: TDataSource;
    updJobRole: TADOCommand;
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
    pnlDates: TJvCaptionPanel;
    pnlSiteReady: TPanel;
    cbCalc: TcxCheckBox;
    cxGrid1: TcxGrid;
    gvMasterChangeLog: TcxGridDBTableView;
    gvMasterChangeLogID: TcxGridDBColumn;
    gvMasterChangeLogJobID: TcxGridDBColumn;
    gvMasterChangeLogLogInDate: TcxGridDBColumn;
    gvMasterChangeLogLoggedInBy: TcxGridDBColumn;
    gvMasterChangeLogDeliveryStatus: TcxGridDBColumn;
    gvMasterChangeLogContact: TcxGridDBColumn;
    gvMasterChangeLogServices: TcxGridDBColumn;
    gvMasterChangeLogSiteReady: TcxGridDBColumn;
    gvMasterChangeLogMfgStart: TcxGridDBColumn;
    gvMasterChangeLogCommittedDelivery: TcxGridDBColumn;
    gvMasterChangeLogPlannedInstall: TcxGridDBColumn;
    gvMasterChangeLogComment: TcxGridDBColumn;
    gvMasterChangeLogNextFollowUp: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    pnlTop: TPanel;
    pnlScheduling: TJvCaptionPanel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    edPlannedInstallDate: TcxDBDateEdit;
    memoComments: TcxDBMemo;
    memoDelivery: TcxDBMemo;
    memoInstallComments: TcxDBMemo;
    edDriver: TcxDBTextEdit;
    edShipped: TcxDBDateEdit;
    edSiteReady: TcxDBDateEdit;
    edCommittedDelivery: TcxDBDateEdit;
    edCommCabInst: TcxDBDateEdit;
    edInstallCrew: TcxDBComboBox;
    edRegion: TcxDBTextEdit;
    edMfgStart: TcxDBDateEdit;
    edJobName: TcxDBTextEdit;
    edJobLocation: TcxDBTextEdit;
    edLFSizeFinal: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edJobnum: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styTile: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    spViewProductLines: TADOStoredProc;
    dsProductLineSummary: TDataSource;
    pnlProductLineSummary: TJvCaptionPanel;
    grdPLSummary: TcxGrid;
    tvPLSummary: TcxGridDBTableView;
    tvPLSummaryJobID: TcxGridDBColumn;
    tvPLSummaryJobNum: TcxGridDBColumn;
    tvPLSummaryProductLine: TcxGridDBColumn;
    tvPLSummarySortOrder: TcxGridDBColumn;
    tvPLSummaryStageDate: TcxGridDBColumn;
    tvPLSummaryStage: TcxGridDBColumn;
    tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn;
    lvPLSummary: TcxGridLevel;
    pnlSiteInspect: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edSiteInspectDate: TcxDBDateEdit;
    cbSiteInspectBy: TcxDBLookupComboBox;
    mSiteInspectNotes: TcxDBMemo;
    tvPLSummaryPlannedInstallDate: TcxGridDBColumn;
    edtInstallStartDate: TcxDBDateEdit;
    Label4: TLabel;
    Label5: TLabel;
    edtInstallScorecardDate: TcxDBDateEdit;
    Label6: TLabel;
    edAssignedTo: TcxDBComboBox;
    dsAssignedTo: TDataSource;
    qryAssignedTo: TADOQuery;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure edPlannedShipDatePropertiesEditValueChanged(Sender: TObject);
    procedure edPlannedShipDateEditing(Sender: TObject; var CanEdit: Boolean);
    procedure gvMasterChangeLogCommittedDeliveryGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogPlannedInstallGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogCommittedDeliveryPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMasterChangeLogPlannedInstallPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvMasterChangeLogMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure gvMasterChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvMasterChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvMasterChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvMasterChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure edClosedByCabInstPropertiesEditValueChanged(Sender: TObject);
    procedure edCabInstCompletePropertiesCloseUp(Sender: TObject);
    procedure edInstallCrewEnter(Sender: TObject);
    procedure btnErrorsClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure edShippedPropertiesEditValueChanged(Sender: TObject);
    procedure edInstallCrewPropertiesEditValueChanged(Sender: TObject);
    procedure cxDBTextEdit1PropertiesEditValueChanged(Sender: TObject);
    procedure edPlannedInstallDatePropertiesEditValueChanged(
      Sender: TObject);
    procedure edPlannedInstallDateEditing(Sender: TObject;
      var CanEdit: Boolean);
    procedure memoInstallCommentsPropertiesEditValueChanged(
      Sender: TObject);
    procedure memoDeliveryPropertiesEditValueChanged(Sender: TObject);
    procedure memoCommentsPropertiesEditValueChanged(Sender: TObject);
    procedure edRegionPropertiesEditValueChanged(Sender: TObject);
    procedure edCommCabInstPropertiesEditValueChanged(Sender: TObject);
    procedure edDriverPropertiesEditValueChanged(Sender: TObject);
    procedure edMfgCompletePropertiesEditValueChanged(Sender: TObject);
    procedure edMfgCompFullPropertiesEditValueChanged(Sender: TObject);
    procedure edMfgLoggedInDTPropertiesEditValueChanged(Sender: TObject);
    procedure edMfgLoggedInByPropertiesEditValueChanged(Sender: TObject);
    procedure edDeliveryCompletePropertiesEditValueChanged(
      Sender: TObject);
    procedure edClosedByDeliveryPropertiesEditValueChanged(
      Sender: TObject);
    procedure edClosedByDeliveryEnter(Sender: TObject);
    procedure gvJobSuperEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edMeasureCompDTPropertiesEditValueChanged(Sender: TObject);
    procedure edInspectionCompDTPropertiesEditValueChanged(
      Sender: TObject);
    procedure edReinspectionDTPropertiesEditValueChanged(Sender: TObject);
    procedure memoSiteInspectNotesPropertiesEditValueChanged(
      Sender: TObject);
    procedure gvMasterChangeLogSiteReadyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMasterChangeLogSiteReadyGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
      var AText: string);
    procedure gvMasterChangeLogMfgStartGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
      var AText: string);
    procedure gvMasterChangeLogMfgStartPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure btnGoldenKeyClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure tvPLSummaryProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edAssignedToEnter(Sender: TObject);
  private
    { Private declarations }
    sServices, sDeliveryStatus : string;
    procedure GetJobContacts(const aJobID: integer);
    procedure UpdateJobRole(const aRole: String; const aJobID: integer);
  public
    { Public declarations }
    sJobnum, sPart, sJobID, sJobNumFull, sCaller, sClass, sDelivery, sInstall, sNewDelivery, sNewInstall, sContractor, sNewSiteReady, sSiteReady,
    sNewMfgStart, sMfgStart, sCalcSite, sCalcMfg, sCalcInst, sMfgPunchList, sDelPunchList, sInstPunchList, sUnionID, sWoID : String;
    bSales, bMfg, bOS : Boolean;
  end;

var
  frmInstallSchedDataEntry: TfrmInstallSchedDataEntry;

implementation

uses
  ufrmInstallSchedule, udmGasBinder, udmContacts,  uGasBinder,
  ufrmJobErrorsList, udmErrors, ufrmJobContactDEF,
  udmInstallSchedule, ufrmJobContactList;

{$R *.dfm}

procedure TfrmInstallSchedDataEntry.FormCreate(Sender: TObject);
begin
  FormRev := '1.7d';
  inherited;
end;

procedure TfrmInstallSchedDataEntry.FormShow(Sender: TObject);
var
  sCaption : String;
  sAllow : String;
begin
  inherited;
  Toolbar1.SetFocus;
  Screen.Cursor := crArrow;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
  btnEmail.Enabled  := False;
  btnErrors.Enabled := True;

  if sCaller = 'Services Timeline' then
  begin

    // Job Information & Install Complete fields
    with frmInstallSchedule.qryInstall do
    begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * ');
      Sql.Add('FROM DelInstView ');
      Sql.Add('WHERE JobID = ''' + sJobID + ''' ');
      Open;
      sServices := FieldByName('Services').AsString;
      sDeliveryStatus := FieldByName('Committed_Delivery_Qualifier').AsString;
      edtInstallStartDate.Enabled := FieldByName('InstallStartDate').IsNull;

    end;

    // Date Change Informations (Master Change Log)
    with frmInstallSchedule.qryMasterHistory do
    begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * ');
      Sql.Add('FROM ChangeLog_Master ');
      Sql.Add('WHERE JobID = '''+sJobID+''' ');
      Sql.Add('ORDER By LogInDate DESC ');
      Open;
    end;

    Self.ShowStatusMsg('Editing Record...');
    if sPart <> '' then
      Self.Caption := 'Install Schedule for Job #' + sJobnum + '-' + sPart
    else
      Self.Caption := 'Install Schedule for Job #' + sJobnum;

    frmInstallSchedule.qrySMI.Open;
  end
  else
  begin
    if sCaller = 'SMI' then
    begin
      with frmInstallSchedule.qryInstall do
      begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * ');
        Sql.Add('FROM DelInstView ');
        Sql.Add('WHERE JobID = ''' + sJobID + ''' ');
        Open;
        edtInstallStartDate.Enabled := FieldByName('InstallStartDate').IsNull;

      end;
      // Site Measures And Inspections
      with frmInstallSchedule.qrySMI do
      begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * ');
        Sql.Add('FROM InstView ');
        Sql.Add('WHERE JobID = ''' +sJobID+ ''' ');
        Open;
      end;
      // Date Change Information (Master Change Log)
      with frmInstallSchedule.qryMasterHistory do
      begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * ');
        Sql.Add('FROM ChangeLog_Master ');
        Sql.Add('WHERE JobID = '''+sJobID+''' ');
        Sql.Add('ORDER By LogInDate DESC ');
        Open;
      end;

    Self.ShowStatusMsg('Editing Record...');
    if sPart <> '' then
      Self.Caption := 'Install Schedule for Job #' + sJobnum + '-' + sPart
    else
      Self.Caption := 'Install Schedule for Job #' + sJobnum;
    end;
  end;

  //ADMIN
  with frmInstallSchedule.qrySearchGB do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Users ');
    Sql.Add('WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllow := VarNullToString(FieldValues['AllowScore']);
  end;
  if sAllow = 'True' then btnGoldenKey.Enabled := True else btnGoldenKey.Enabled := False;

  //lock down fields if not NULL
  if edShipped.Text <> ''         then edShipped.Enabled := False;
  if edCommCabInst.Text <> ''     then edCommCabInst.Enabled := False;

  qryInstallServices.Close;
  qryInstallServices.Parameters.ParamByName('JobID').Value := sJobID;
  qryInstallServices.Open;

  // FIND Role ID For Job Contractor Contact
  with dmContacts.qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Role_Contractor ');
    Sql.Add('FROM DataEntryView WHERE ctJobID = ''' + sJobID + '''' );
    Open;
    sContractor := VarNullToString(FieldValues['Role_Contractor']);
  end;

  spViewProductLines.Close;
  spViewProductLines.Parameters.ParamByName('@JobID').Value := sJobID;
  spViewProductLines.Parameters.ParamByName('@HideBlank').Value := 1;
  spViewProductLines.Open;

  GetJobContacts(StrToIntDef(sJobID,0));

  if not(frmInstallSchedule.qryAddEmp.Active) then frmInstallSchedule.qryAddEmp.Open;
end;

procedure TfrmInstallSchedDataEntry.GetJobContacts(const aJobID: integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmInstallSchedDataEntry.gvJobSuperEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.gvMasterChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmInstallSchedDataEntry.gvMasterChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmInstallSchedDataEntry.gvMasterChangeLogCommittedDeliveryGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sDelivery <> '')) then AText := sDelivery;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewDelivery <> '')) then AText := sNewDelivery;
end;

procedure TfrmInstallSchedDataEntry.gvMasterChangeLogCommittedDeliveryPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewDelivery := DisplayValue;
end;

procedure TfrmInstallSchedDataEntry.gvMasterChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((gvMasterChangeLog.Controller.FocusedRowIndex = -1) AND ((AItem <> gvMasterChangeLogLogInDate) AND (AItem <> gvMasterChangeLogLoggedInBy)))
    then AAllow := True else AAllow := False;
end;

procedure TfrmInstallSchedDataEntry.gvMasterChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmInstallSchedDataEntry.gvMasterChangeLogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvMasterChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmInstallSchedDataEntry.gvMasterChangeLogMfgStartGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
  var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sMfgStart <> '')) then AText := sMfgStart;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewMfgStart <> '')) then AText := sNewMfgStart;
end;

procedure TfrmInstallSchedDataEntry.gvMasterChangeLogMfgStartPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
    sNewMfgStart := DisplayValue;
end;

procedure TfrmInstallSchedDataEntry.gvMasterChangeLogMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if gvMasterChangeLog.Controller.FocusedRowIndex = -1 then begin

  frmInstallSchedDataEntry.btnPost.Enabled := True;
  frmInstallSchedDataEntry.btnCancel.Enabled := True;

  with frmInstallSchedule.qryMasterHistory do begin
    Edit;
    FieldValues['LogInDate'] := Now;
    FieldValues['LoggedInBy']:= gasBinder.UserID;


    if (sServices <> '') and (FieldByName('Services').AsString = '') then FieldByName('Services').Value := sServices;
    if (sDeliveryStatus <> '') and (FieldByName('DeliveryStatus').AsString = '') then FieldByName('DeliveryStatus').Value := sDeliveryStatus;

    if ((sNewDelivery = '') AND (sDelivery <> '')) then FieldValues['CommittedDelivery'] := sDelivery;
    if (sNewDelivery <> '') then FieldValues['CommittedDelivery'] := sNewDelivery;

    if ((sNewInstall = '') AND (sInstall <> '')) then FieldValues['PlannedInstall'] := sInstall;
    if (sNewInstall <> '') then FieldValues['PlannedInstall'] := sNewInstall;

    if ((sNewSiteReady = '') AND (sSiteReady <> '')) then FieldValues['SiteReady'] := sSiteReady;
    if (sNewSiteReady <> '') then FieldValues['SiteReady'] := sNewSiteReady;

    if ((sNewMfgStart = '') AND (sMfgStart <> '')) then FieldValues['MfgStart'] := sMfgStart;
    if (sNewMfgStart <> '') then FieldValues['MfgStart'] := sNewMfgStart;

    end;
  end;
end;

procedure TfrmInstallSchedDataEntry.gvMasterChangeLogPlannedInstallGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sInstall <> '')) then AText := sInstall;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewInstall <> '')) then AText := sNewInstall;
end;

procedure TfrmInstallSchedDataEntry.gvMasterChangeLogPlannedInstallPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewInstall := DisplayValue;
end;

procedure TfrmInstallSchedDataEntry.gvMasterChangeLogSiteReadyGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
  var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sSiteReady <> '')) then AText := sSiteReady;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewSiteReady <> '')) then AText := sNewSiteReady;
end;

procedure TfrmInstallSchedDataEntry.gvMasterChangeLogSiteReadyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewSiteReady := DisplayValue;

    //CALCULATE DATES?
  if cbCalc.Checked then
  begin
    //SITE AND DELIVERY = MATCHES
    sCalcSite := DisplayValue;
    //GET PLANNED INSTALL DATE (SITE + 1)
    with frmInstallSchedule.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(1) CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays > '''+sCalcSite+''')) ');
      Open;
      sCalcInst := FieldValues['CalendarDays'];
      end;
    //GET MFG START (SITE - 7)
    with frmInstallSchedule.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(7) CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays < '''+sCalcSite+''')) ORDER BY CalendarDays DESC ');
      Open;
      Last;
      sCalcMfg := FieldValues['CalendarDays'];
    end;

    gvMasterChangeLog.DataController.DataSet.FieldValues['SiteReady'] := DisplayValue;  //SITE
    gvMasterChangeLog.DataController.DataSet.FieldValues['CommittedDelivery'] := DisplayValue; //DELIVERY
    gvMasterChangeLog.DataController.DataSet.FieldValues['PlannedInstall'] := sCalcInst; //INSTALL
    gvMasterChangeLog.DataController.DataSet.FieldValues['MfgStart'] := sCalcMfg; //MFG

    sNewSiteReady   := DisplayValue;
    sNewMfgStart   := sCalcMfg;
    sNewDelivery := DisplayValue;
    sNewInstall := sCalcInst;
  end;

end;

procedure TfrmInstallSchedDataEntry.memoCommentsPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.memoDeliveryPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.memoInstallCommentsPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.memoSiteInspectNotesPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.tvJobContactsDblClick(Sender: TObject);
var
  iRecordID: integer;
  sRole, sContactID: String;
  frmJobContactList : TfrmJobContactList;
  SelectedContactID: integer;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  sContactID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsID.Index));

  frmJobContactList := TfrmJobContactList.Create(self);
  try
    frmJobContactList.JobID := StrToIntDef(sJobID,0);
    frmJobContactList.Role := sRole;
    frmJobContactList.UserID := gasBinder.UserID;
    frmJobContactList.SelectedContactID := StrToIntDef(sContactID,0);
    frmJobContactList.ShowModal;
  finally
    frmJobContactList.Release;
    Screen.Cursor := crDefault;
    if SelectedContactID <> -1 then
    begin
      GetJobContacts(StrToIntDef(sJobID,0));
    end;
  end;
end;

procedure TfrmInstallSchedDataEntry.tvJobContactsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvJobContactsEmail then  AAllow := True;
end;

procedure TfrmInstallSchedDataEntry.tvPLSummaryProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := (ARecord.Values[Aitem.Index]);
  if (ContainsText(ProductLine, 'Design Service')) then aStyle := styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := stySolidSurface;
  if (ContainsText(ProductLine, 'Tile')) then aStyle := styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then aStyle := styWindow;
end;

procedure TfrmInstallSchedDataEntry.UpdateJobRole(const aRole: String;
  const aJobID: integer);
var
  SQL : String;
begin
  SQL :=
    'UPDATE PCJobData SET Role_'+StringReplace(aRole,' ','_',[rfReplaceAll])+' = NULL WHERE ID = '+IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

procedure TfrmInstallSchedDataEntry.btnGoldenKeyClick(Sender: TObject);
begin
  inherited;
  if sCaller = 'Services Timeline' then
  begin
    edCommCabInst.Enabled     := True;
  end;
  if sCaller = 'SMI' then
  begin
    edCommCabInst.Enabled     := True;
  end;

  edtInstallStartDate.Enabled := True;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.FormResize(Sender: TObject);
begin
  inherited;
  abort;
end;

procedure TfrmInstallSchedDataEntry.btnCancelClick(Sender: TObject);
begin
  inherited;
  frmInstallSchedule.qryGrid.Cancel;
  frmInstallSchedule.qryReinstate.Cancel;
  frmInstallSchedule.qryInstall.Cancel;
  frmInstallSchedule.qryMasterHistory.Cancel;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  btnEmail.Enabled  := False;
  Self.Close;
end;

procedure TfrmInstallSchedDataEntry.btnErrorsClick(Sender: TObject);
var
  frmJobErrorsList : TfrmJobErrorsList;
begin
  frmJobErrorsList := TfrmJobErrorsList.Create(Self);
  try
    frmJobErrorsList.JobID := StrToIntDEf(sJobID,0);
    frmJobErrorsList.WONum := 0;
    frmJobErrorsList.ErrorID := 0;
    frmJobErrorsList.Caller := 'Job';
    frmJobErrorsList.ShowModal;
  finally
    frmJobErrorsList.Release;
  end;
end;

procedure TfrmInstallSchedDataEntry.btnPostClick(Sender: TObject);
var sSql, sSql1, sMfgPunchList, sDelPunchList, sInstPunchList, sQty, sParts, sParts2, sPartsList, sQty2, sParts3, sParts4, sPartsList2, sMfgMissing, sDelCh, sLID : String;
    lstParts, SecParts : TStringList;
    I, sRecID : Integer;
begin
  inherited;
  Toolbar1.SetFocus;


  //CHECK REQUIRED FIELDS
  with frmInstallSchedule.qryMasterHistory do begin
    if (State = dsInsert) or (State = dsEdit) then begin
    with gvMasterChangeLog.DataController do begin
      if VarToStr(GetValue(-1, gvMasterChangeLogComment.Index)) = '' then begin
        MessageDlg('Please fill in the ''Comments'' field before posting a date change record.', mtError, [mbOK],0);
        exit;
      end else if VarToStr(GetValue(-1, gvMasterChangeLogContact.Index)) = '' then begin
        MessageDlg('Please fill in the ''Contact'' field before posting a date change record.', mtError, [mbOK],0);
        exit;
      end;
    end;

  with frmInstallSchedule.qryMasterHistory do begin
    Edit;
    FieldValues['LogInDate']      := Now;
    FieldValues['LoggedInBy']     := gasBinder.UserID;
    FieldValues['JobID']          := sJobID;
    FieldValues['Contact']        := gvMasterChangeLogContact.DataBinding.Field.Value;
    FieldValues['Comment']        := gvMasterChangeLogComment.DataBinding.Field.Value;

    sServices := gvMasterChangeLogServices.DataBinding.Field.Value;
    sDeliveryStatus := gvMasterChangeLogDeliveryStatus.DataBinding.Field.Value;


    if ((sNewDelivery = '') AND (sDelivery <> '')) then begin
      FieldValues['CommittedDelivery'] := sDelivery;
      sNewDelivery := sDelivery;
    end else
      if (sNewDelivery <> '') then begin
      FieldValues['CommittedDelivery'] := sNewDelivery;
      sDelivery := sNewDelivery;
      end;

    if ((sNewInstall = '') {AND (sInstall <> '')}) then begin
      FieldByName('PlannedInstall').Value := sInstall;
      sNewInstall := sInstall;
    end else
      if (sNewInstall <> '') then begin
      FieldValues['PlannedInstall'] := sNewInstall;
      sInstall := sNewInstall;
      end;

    if ((sNewSiteReady = '') AND (sSiteReady <> '')) then begin
      FieldValues['SiteReady'] := sSiteReady;
      sNewSiteReady := sSiteReady;
    end else
      if (sNewSiteReady <> '') then begin
      FieldValues['SiteReady'] := sNewSiteReady;
      sSiteReady := sNewSiteReady;
      end;
    if ((sNewMfgStart = '') AND (sMfgStart <> '')) then begin
      FieldValues['MfgStart'] := sMfgStart;
      sNewMfgStart := sMfgStart;
    end else
      if (sNewMfgStart <> '') then begin
        sSQL := 'UPDATE PCJobData SET Eng_Start = '''+sNewMfgStart+''' WHERE ID = '''+sJobID+''' AND Eng_Start IS NULL ';
        frmInstallSchedule.ADOCommand1.CommandText := sSQL;
        frmInstallSchedule.ADOCommand1.Execute;
        sSQL := 'UPDATE PCJobData SET Eng_Start = '''+sNewMfgStart+''' WHERE ID = '''+sJobID+''' AND Eng_Start = Mfg_Start ';
        frmInstallSchedule.ADOCommand1.CommandText := sSQL;
        frmInstallSchedule.ADOCommand1.Execute;
        FieldValues['MfgStart'] := sNewMfgStart;
        sMfgStart := sNewMfgStart;
      end;
      Post;
    end;

    end;
  end;

  with frmInstallSchedule.qrySMI do begin
    Edit;
    Post;
  end;

    //UPDATE PUNCH LIST COMMITTED DATES BASED ON COMMITTED INSTALL COMPLETE DATE
  if edCommCabInst.Text <> '' then begin
    with frmInstallSChedule.qrySearch do begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP 7 CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') OR (OfficeWorkdays like ''Closure'')) AND CalendarDays >= '''+edCommCabInst.Text+''' ');
      Open;
      First;
      Next;
      Next;
      Next;
      sMfgPunchList := FieldValues['CalendarDays'];
      Next;
      sDelPunchList := FieldValues['CalendarDays'];
      Next;
      sInstPunchList:= FieldValues['CalendarDays'];
    end;
      frmInstallSchedule.ADOCommand1.CommandText := 'UPDATE PCJobData SET Punch_Mfg_CommitDate = '''+sMfgPunchList+''', Punch_Del_CommitDate = '''+sDelPunchList+''', ' +
      'Punch_Inst_CommitDate = '''+sInstPunchList+''' WHERE ID = '''+sJobID+''' ';
      frmInstallSchedule.ADOCommand1.Execute;
  end;

  with frmInstallSchedule.qryInstall do
  begin
    Edit;
    FieldValues['Region']               := edRegion.DataBinding.Field.Value;
    FieldValues['InstallCrew']          := edInstallCrew.DataBinding.Field.Value;
    FieldValues['svc_CompletedBy']      := edAssignedTo.DataBinding.Field.Value;
    FieldValues['InstallComments']      := memoInstallComments.DataBinding.Field.Value;
    FieldValues['Committed_CabInstall'] := edCommCabInst.DataBinding.Field.Value;
    FieldByName('Services').Value := sServices;
    FieldByName('Committed_Delivery_Qualifier').Value := sDeliveryStatus;
    if Length(edtInstallStartDate.Text) > 0 then
      FieldByName('InstallStartDate').AsDateTime := edtInstallStartDate.Date;
    if ((sNewDelivery = '') AND (sDelivery <> '')) then begin
      FieldValues['Committed_Delivery_Date'] := sDelivery;
      sNewDelivery := sDelivery;
      end else
      if (sNewDelivery <> '') then begin
      FieldValues['Committed_Delivery_Date'] := sNewDelivery;
      sDelivery := sNewDelivery;
      end;
    if ((sNewInstall = '') AND (sInstall <> '')) then begin
      FieldValues['Planned_Install_Date'] := sInstall;
      sNewInstall := sInstall;
      end else
      if (sNewInstall <> '') then begin
      FieldValues['Planned_Install_Date'] := sNewInstall;
      sInstall := sNewInstall;
      end;
    if ((sNewSiteReady = '') AND (sSiteReady <> '')) then begin
      FieldValues['Site_Ready_Date'] := sSiteReady;
      sNewSiteReady := sSiteReady;
    end else
    if (sNewSiteReady <> '') then begin
      FieldValues['Site_Ready_Date'] := sNewSiteReady;
      sSiteReady := sNewSiteReady;
    end;
    if ((sNewMfgStart = '') AND (sMfgStart <> '')) then begin
      FieldValues['Mfg_Start'] := sMfgStart;
      sNewMfgStart := sMfgStart;
    end else
      if (sNewMfgStart <> '') then begin
      FieldValues['Mfg_Start'] := sNewMfgStart;
      sMfgStart := sNewMfgStart;
      end;
    Post;
  end;

          //post Job Super Contact info
    with dmContacts.qryJobSuper do begin
      if (State = dsInsert) or (State = dsEdit) then Post;
    end;

    with dmContacts.qryBuyer do begin
      if (State = dsInsert) or (State = dsEdit) then Post;
    end;

    with dmContacts.qryOwner do begin
      if (State = dsInsert) or (State = dsEdit) then Post;
    end;

    with dmContacts.qryContractor do begin
      if (State = dsInsert) or (State = dsEdit) then Post;
    end;

    with dmContacts.qryDesigner do begin
      if (State = dsInsert) or (State = dsEdit) then Post;
    end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  btnEmail.Enabled  := False;
//  Self.Close;
end;


procedure TfrmInstallSchedDataEntry.Clear1Click(Sender: TObject);
var
  iRecordID: integer;
  sContactID, sRole: String;
begin
  inherited;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, StrToIntDef(sJobID,0));
  GetJobContacts(StrToIntDef(sJobID,0));
end;

procedure TfrmInstallSchedDataEntry.edMfgCompFullPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edMfgCompletePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edMfgLoggedInByPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edMfgLoggedInDTPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.cxDBTextEdit1PropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edAssignedToEnter(Sender: TObject);
begin
  inherited;
  edAssignedTo.Properties.Items.Clear;
  qryAssignedTo.Close;
  qryAssignedTo.Open;
  qryAssignedTo.First;
  while not qryAssignedTo.eof do
  begin
    edAssignedTo.Properties.Items.Add(qryAssignedTo.Fields[0].AsString);
    qryAssignedTo.Next;
  end;
  qryAssignedTo.Close;
end;

procedure TfrmInstallSchedDataEntry.edCabInstCompletePropertiesCloseUp(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edClosedByCabInstPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edClosedByDeliveryEnter(
  Sender: TObject);
begin
  inherited;
  if edShipped.Text = '' then begin
    MessageDlg('Please enter the Delivery Date.', mtWarning, [mbOK], 0);
    edShipped.SetFocus;
  end;
end;

procedure TfrmInstallSchedDataEntry.edClosedByDeliveryPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edCommCabInstPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edDeliveryCompletePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edDriverPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edInspectionCompDTPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edInstallCrewEnter(Sender: TObject);
begin
  inherited;
  edInstallCrew.Properties.Items.Clear;
  with frmInstallSchedule.qryCrews do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT FullName AS EmployeeName '+
      'FROM _dmJobHoursInstallers I '+
      '  INNER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = I.BadgeNumber '+
      'WHERE ISNULL(I.TeamLeader,0) = 1 '+
      'ORDER BY FullName ');
    Open;
    First;
    while not eof do
    begin
      edInstallCrew.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;
    Close;
  end;
end;

procedure TfrmInstallSchedDataEntry.edInstallCrewPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edMeasureCompDTPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edPlannedInstallDateEditing(
  Sender: TObject; var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

procedure TfrmInstallSchedDataEntry.edPlannedInstallDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edPlannedShipDateEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

procedure TfrmInstallSchedDataEntry.edPlannedShipDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edRegionPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edReinspectionDTPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedDataEntry.edShippedPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

function TfrmInstallSchedDataEntry.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
