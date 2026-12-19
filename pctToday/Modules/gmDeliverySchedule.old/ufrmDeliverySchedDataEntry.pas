unit ufrmDeliverySchedDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxMemo, cxDBEdit, cxLabel, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, ToolWin, ADODB, DB, cxCurrencyEdit,
  StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxDBData, cxDBLookupComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxLookupEdit, cxDBLookupEdit, cxHyperLinkEdit, cxSpinEdit, cxTimeEdit,
  cxCheckBox, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, System.StrUtils, cxButtons, System.UITypes,
  Vcl.AppEvnts, dxUIAClasses;

type
  TfrmDeliverySchedDataEntry = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    pnlScheduling: TJvCaptionPanel;
    lblPlannedInstallDate: TcxLabel;
    lblSiteReadyDate: TcxLabel;
    lblCommittedDeliveryDate: TcxLabel;
    lblComments: TcxLabel;
    lblDeliveryComments: TcxLabel;
    lblInstallComments: TcxLabel;
    lblShipped: TcxLabel;
    btnNotify: TToolButton;
    ToolButton4: TToolButton;
    JvCaptionPanel2: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvMasterChangeLog: TcxGridDBTableView;
    gvMasterChangeLogID: TcxGridDBColumn;
    gvMasterChangeLogJobID: TcxGridDBColumn;
    gvMasterChangeLogLogInDate: TcxGridDBColumn;
    gvMasterChangeLogLoggedInBy: TcxGridDBColumn;
    gvMasterChangeLogContact: TcxGridDBColumn;
    gvMasterChangeLogSiteReady: TcxGridDBColumn;
    gvMasterChangeLogMfgStart: TcxGridDBColumn;
    gvMasterChangeLogCommittedDelivery: TcxGridDBColumn;
    gvMasterChangeLogPlannedInstall: TcxGridDBColumn;
    gvMasterChangeLogComment: TcxGridDBColumn;
    gvMasterChangeLogCommit7: TcxGridDBColumn;
    gvMasterChangeLogSite7: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxLabel1: TcxLabel;
    lblInstallCrew: TcxLabel;
    lblRegion: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel11: TcxLabel;
    pnlTruckSched: TJvCaptionPanel;
    Label5: TLabel;
    edShift: TcxDBComboBox;
    edRoute: TcxDBComboBox;
    lblRoute: TLabel;
    edVehicle: TcxDBComboBox;
    lblVehicle: TLabel;
    edDrivers: TcxDBComboBox;
    lblDrivers: TLabel;
    edHelper1: TcxDBComboBox;
    lblHelper1: TLabel;
    edHelper2: TcxDBComboBox;
    lblHelper2: TLabel;
    edStop: TcxDBComboBox;
    lblStop: TLabel;
    edDepartTime: TcxDBTimeEdit;
    lblDepartTime: TLabel;
    lblOnsiteTime: TLabel;
    edOnsiteTime: TcxDBTimeEdit;
    edCOD: TcxDBCurrencyEdit;
    lblCOD: TLabel;
    btnContractor: TToolButton;
    ToolButton3: TToolButton;
    cxLabel12: TcxLabel;
    edClosedDelivery: TcxDBDateEdit;
    spUpdateWODeliveryStages: TADOStoredProc;
    spUpdateDaysBetweenStart: TADOStoredProc;
    spSendSQLEmail: TADOStoredProc;
    gvMasterChangeLogDeliveryStatus: TcxGridDBColumn;
    gvMasterChangeLogServices: TcxGridDBColumn;
    gvMasterChangeLogNextFollowUp: TcxGridDBColumn;
    qryInstallServices: TADOQuery;
    dsInstallServices: TDataSource;
    pnlContactsServices: TPanel;
    pnlServices: TJvCaptionPanel;
    cbInstallFinishedFloor: TcxDBCheckBox;
    cbTrashPickup: TcxDBCheckBox;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBCheckBox2: TcxDBCheckBox;
    cxDBCheckBox3: TcxDBCheckBox;
    cxDBCheckBox4: TcxDBCheckBox;
    cxDBCheckBox5: TcxDBCheckBox;
    cxDBCheckBox6: TcxDBCheckBox;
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
    gbProductLines: TGroupBox;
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
    dsJobContacts: TDataSource;
    qryJobContacts: TADODataSet;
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
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
    updJobRole: TADOCommand;
    dsScorecards: TDataSource;
    qryCalendar: TADOQuery;
    cmdUpdateWorkorder: TADOCommand;
    qryWorkorders: TADOQuery;
    datInsertWorkorder: TADODataSet;
    datScorecards: TADODataSet;
    cmdCompanyErrors: TADOCommand;
    btnErrors: TToolButton;
    gbJobInfo: TGroupBox;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    lblFinalDate: TLabel;
    edFinalizedDate: TcxDBDateEdit;
    lblFinalAmount: TLabel;
    edFinalizedAmount: TcxDBCurrencyEdit;
    GroupBox2: TGroupBox;
    Label4: TLabel;
    edDelScore: TcxDBComboBox;
    Label6: TLabel;
    edDelComplete: TcxDBDateEdit;
    Label7: TLabel;
    edDelMissingComments: TcxDBMemo;
    Label1: TLabel;
    edDelReason: TcxDBMemo;
    Label2: TLabel;
    edDelLoggedIn: TcxDBDateEdit;
    Label3: TLabel;
    edDelLoggedBy: TcxDBTextEdit;
    btnAddDelivery: TcxButton;
    styOdd: TcxStyle;
    Label35: TLabel;
    edtLunchTime: TcxDBTimeEdit;
    Label36: TLabel;
    edtLeaveJobTime: TcxDBTimeEdit;
    qryAssignedTo: TADODataSet;
    dsAssignedTo: TDataSource;
    Label8: TLabel;
    edSiteReady: TcxDBDateEdit;
    edCommittedDelivery: TcxDBDateEdit;
    edRegion: TcxDBTextEdit;
    edThreeWeekCall: TcxDBDateEdit;
    edTwoWeekCall: TcxDBDateEdit;
    edOneWeekCall: TcxDBDateEdit;
    edTwoDayCall: TcxDBDateEdit;
    edShipped: TcxDBDateEdit;
    edPlannedInstallDate: TcxDBDateEdit;
    edCommittedInstall: TcxDBDateEdit;
    edInstallCrew: TcxDBComboBox;
    cbsvcCompletedBy: TcxDBLookupComboBox;
    memoComments: TcxDBMemo;
    memoDelivery: TcxDBMemo;
    memoInstall: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure edPlannedShipDatePropertiesEditValueChanged(Sender: TObject);
    procedure gvSiteReadyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edShippedPropertiesEditValueChanged(Sender: TObject);
    procedure gvJobSuperEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnNotifyClick(Sender: TObject);
    procedure edPlannedInstallDateEditing(Sender: TObject;
      var CanEdit: Boolean);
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
    procedure gvMasterChangeLogSiteReadyGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogSiteReadyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogMfgStartGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogMfgStartPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogCommittedDeliveryGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogCommittedDeliveryPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMasterChangeLogPlannedInstallGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogPlannedInstallPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure UpdateDates;
    procedure edClosedByDeliveryPropertiesEditValueChanged(Sender: TObject);
    procedure edClosedByDeliveryEnter(Sender: TObject);
    procedure edInstallCrewPropertiesEditValueChanged(Sender: TObject);
    procedure edRegionPropertiesEditValueChanged(Sender: TObject);
    procedure edInstallCrewEnter(Sender: TObject);
    procedure edThreeWeekCallPropertiesEditValueChanged(Sender: TObject);
    procedure edDriversEnter(Sender: TObject);
    procedure edHelper1Enter(Sender: TObject);
    procedure edDriversPropertiesEditValueChanged(Sender: TObject);
    procedure edHelper1PropertiesEditValueChanged(Sender: TObject);
    procedure edShiftPropertiesEditValueChanged(Sender: TObject);
    procedure edRoutePropertiesEditValueChanged(Sender: TObject);
    procedure edStopPropertiesEditValueChanged(Sender: TObject);
    procedure edVehiclePropertiesEditValueChanged(Sender: TObject);
    procedure edHelper2PropertiesEditValueChanged(Sender: TObject);
    procedure edHelper2Enter(Sender: TObject);
    procedure btnContractorClick(Sender: TObject);
    procedure edShippedPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMasterChangeLogDeliveryStatusPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogServicesPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure Clear1Click(Sender: TObject);
    procedure tvPLSummaryProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure edDelScorePropertiesCloseUp(Sender: TObject);
    procedure edDelScorePropertiesEditValueChanged(Sender: TObject);
    procedure edDelReasonPropertiesEditValueChanged(Sender: TObject);
    procedure datScorecardsNewRecord(DataSet: TDataSet);
    procedure btnErrorsClick(Sender: TObject);
    procedure btnAddDeliveryClick(Sender: TObject);
    procedure edClosedDeliveryPropertiesEditValueChanged(Sender: TObject);
  private
    FBarCodePrinter: String;
    FWorkOrderPrinter: String;
    { Private declarations }
    procedure GetJobContacts(const aJobID: integer);
    procedure UpdateJobRole(const aRole: String; const aJobID: integer);
    procedure SetBarCodePrinter(const Value: String);
    procedure SetWorkOrderPrinter(const Value: String);
  public
    { Public declarations }
    sJobID, sJobnum, sPart, sClass, sWoID, sOldSiteReady, sReady, sStart, sDelivery, sInstall, sJobNumFull, sNewDelivery, sNewInstall, sNewStart, sNewReady, sSelNeeded, sDeliveryStatus : String;
    sSelComp, sPOComp, sSignedDraw, sSentFM, sFinalFM, sNewSelComp, sNewPOComp, sNewSignedDraw, sNewSentFM, sNewFinalFM, sFollowup, sProject, sContractor, sContra, sCallType, sServices : String;
    bShipped : Boolean;
    procedure SendSQLEmail(sRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    property WorkOrderPrinter: String read FWorkOrderPrinter write SetWorkOrderPrinter;
    property BarCodePrinter: String read FBarCodePrinter write SetBarCodePrinter;
  end;

var
  frmDeliverySchedDataEntry: TfrmDeliverySchedDataEntry;

implementation

uses
  udmDeliverySchedule, ufrmDeliverySchedule, udmGasBinder, uGasBinder,
  ufrmReinstateDataEntry, pctuserClass, ufrmContractor, ufrmJobContactList,
  uHandleQuotes, ufrmDelScoreForm, ufrmScorecardWorkorderList;

{$R *.dfm}

procedure TfrmDeliverySchedDataEntry.FormCreate(Sender: TObject);
begin
  FormRev := '1.7m';
  inherited;
  bShipped := False;
end;

procedure TfrmDeliverySchedDataEntry.FormShow(Sender: TObject);
begin
  inherited;
  gbProductLines.Top := gbJobInfo.Top;
  if sClass = 'RE' then
  begin
    sCallType := 'Reinstate';
  end
  else begin
    sCallType := 'Original';
  end;

  Toolbar1.SetFocus;

  with frmDeliverySchedule.qryMasterHistory do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM ChangeLog_Master WHERE JobID = '''+sJobID+''' ORDER By LogInDate DESC ');
    Open;
  end;

  if sCallType = 'Reinstate' then
  begin
    with frmDeliverySchedule.qryDelivery do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * ');
      sql.add('FROM Reinstates WHERE JobID = ''' + sJobID + '''');
      Open;
    end;
  end
  else
  begin
    with frmDeliverySchedule.qryDelivery do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT *  ');
      sql.add('FROM PCJobData WHERE ID = ''' + sJobID + '''');
      Open;
    end;
  end;

  with frmDeliverySchedule.qryJobInfo do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT *');
    sql.add('FROM PCJobData WHERE ID = ''' + sJobID + '''');
    Open;
  end;

  if sPart = '' then
    sJobnumFull := sJobNum
  else
    sJobnumFull := sJobnum + '-' + sPart;

  with frmDeliverySchedule do
  begin
    qrySubReason.Open;
    qryMainReason.Open;
  end;

  if edShipped.Text <> '' then
    edShipped.Enabled := False
  else
    edShipped.Enabled := True;

  bShipped := False;

  GetJobContacts(StrToIntDef(sJobID,0));

  spViewProductLines.Close;
  spViewProductLines.Parameters.ParamByName('@JobID').Value := sJobID;
  spViewProductLines.Parameters.ParamByName('@HideBlank').Value := 0;
  spViewProductLines.Open;


  sOldSiteReady := edSiteReady.Text;

  qryInstallServices.Close;
  qryInstallServices.Parameters.ParamByName('JobID').Value := sJobID;
  qryInstallServices.Open;

  qryAssignedTo.Close;
  qryAssignedTo.Open;

  datScorecards.Close;
  datScorecards.Parameters.ParamByName('JobID').Value := sJobID;
  datscorecards.Open;

  btnPost.Enabled     := False;
  btnCancel.Enabled   := False;

  Screen.Cursor := crDefault;
end;

procedure TfrmDeliverySchedDataEntry.GetJobContacts(const aJobID: integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmDeliverySchedDataEntry.gvJobSuperEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogCommittedDeliveryGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sDelivery <> '')) then AText := sDelivery;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewDelivery <> '')) then AText := sNewDelivery;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogCommittedDeliveryPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewDelivery := DisplayValue;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogDeliveryStatusPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDeliveryStatus := DisplayValue;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((gvMasterChangeLog.Controller.FocusedRowIndex = -1) AND ((AItem <> gvMasterChangeLogLogInDate) AND (AItem <> gvMasterChangeLogLoggedInBy)))
    then AAllow := True else AAllow := False;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvMasterChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogMfgStartGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sStart <> '')) then AText := sStart;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewStart <> '')) then AText := sNewStart;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogMfgStartPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewStart := DisplayValue;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;

  if gvMasterChangeLog.Controller.FocusedRowIndex = -1 then begin

  frmDeliverySchedDataEntry.btnPost.Enabled := True;
  frmDeliverySchedDataEntry.btnCancel.Enabled := True;

  with frmDeliverySchedule.qryMasterHistory do begin
    Edit;
    FieldValues['LogInDate'] := Now;
    FieldValues['LoggedInBy']:= gasBinder.UserID;

    if ((sNewReady = '') AND (sReady <> '')) then FieldValues['SiteReady'] := sReady;
    if (sNewReady <> '') then FieldValues['SiteReady'] := sNewReady;

    if ((sNewStart = '') AND (sStart <> '')) then FieldValues['MfgStart'] := sStart;
    if (sNewStart <> '') then FieldValues['MfgStart'] := sNewStart;

    if ((sNewDelivery = '') AND (sDelivery <> '')) then FieldValues['CommittedDelivery'] := sDelivery;
    if (sNewDelivery <> '') then FieldValues['CommittedDelivery'] := sNewDelivery;

    if ((sNewInstall = '') AND (sInstall <> '')) then FieldValues['PlannedInstall'] := sInstall;
    if (sNewInstall <> '') then FieldValues['PlannedInstall'] := sNewInstall;

    if sDeliveryStatus <> '' then FieldValues['DeliveryStatus'] := sDeliveryStatus;

    if sServices <> '' then FieldValues['Services'] := sServices;


    end;
  end;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogPlannedInstallGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sInstall <> '')) then AText := sInstall;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewInstall <> '')) then AText := sNewInstall;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogPlannedInstallPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewInstall := DisplayValue;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogServicesPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sServices := DisplayValue;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogSiteReadyGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sReady <> '')) then AText := sReady;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewReady <> '')) then AText := sNewReady;
end;

procedure TfrmDeliverySchedDataEntry.gvMasterChangeLogSiteReadyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewReady := DisplayValue;
end;

procedure TfrmDeliverySchedDataEntry.gvSiteReadyEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
    if Sender.Controller.SelectedRecordCount <> 0 then
    AAllow := false;

    if frmDeliverySchedule.qrySiteReady.State = dsInsert then
      if not ((pctuser.UserID = 'Chad') or (pctuser.UserID = 'Thomas')or (pctuser.SecLvl = 111)) then AAllow := false;
end;

procedure TfrmDeliverySchedDataEntry.mitmAboutClick(Sender: TObject);
begin
  inherited;
  frmDeliverySchedule.mitmAboutClick(Self);
end;

procedure TfrmDeliverySchedDataEntry.SendSQLEmail(sRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmDeliverySchedDataEntry.SetBarCodePrinter(const Value: String);
begin
  FBarCodePrinter := Value;
end;

procedure TfrmDeliverySchedDataEntry.SetWorkOrderPrinter(const Value: String);
begin
  FWorkOrderPrinter := Value;
end;

procedure TfrmDeliverySchedDataEntry.tvJobContactsDblClick(Sender: TObject);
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

procedure TfrmDeliverySchedDataEntry.tvJobContactsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvJobContactsEmail then  AAllow := True;
end;

procedure TfrmDeliverySchedDataEntry.tvPLSummaryProductLineStylesGetContentStyle(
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

procedure TfrmDeliverySchedDataEntry.FormResize(Sender: TObject);
begin
  inherited;
  abort;
end;

// cancel all edits
procedure TfrmDeliverySchedDataEntry.btnAddDeliveryClick(Sender: TObject);
var
  frmScoreCardWorkOrderList : TfrmScoreCardWorkOrderList;
begin
  inherited;
  if btnPost.Enabled = True then
  begin
    MessageDlg('Please save your record before creating a workorder.', mtWarning, [mbOK], 0);
    exit;
  end;

  try
    Screen.Cursor := crSQLWait;
    frmScoreCardWorkOrderList := TfrmScoreCardWorkOrderList.Create(Self);
    frmScoreCardWorkOrderList.sJobID    := sJobID;
    frmScoreCardWorkOrderList.sJobNum   := SJobNum;
    frmScoreCardWorkOrderList.sPart     := sPart;
    frmScoreCardWorkOrderList.sCaller   := 'Delivery';
    frmScoreCardWorkOrderList.ShowModal;
  finally
    frmScoreCardWorkOrderList.Release;
    datScorecards.Close;
    datScorecards.Parameters.ParamByName('JobID').Value := sJobID;
    datscorecards.Open;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmDeliverySchedDataEntry.btnCancelClick(Sender: TObject);
begin
  inherited;
  frmDeliverySchedule.qryDelivery.Cancel;
  frmDeliverySchedule.qryGrid.Cancel;
  frmDeliverySchedule.qryReinstate.Cancel;
  frmDeliverySchedule.qryMasterHistory.Cancel;
  datScorecards.Cancel;
  Self.Close;
end;

procedure TfrmDeliverySchedDataEntry.UpdateDates;
var
  sToday : String;
begin
  sToday := DateToStr(Now);

  //UPDATE DELIVERY STAGES
  //spUpdateWODeliveryStages.ExecProc;  //updated 11/14/18 - MT
end;

procedure TfrmDeliverySchedDataEntry.UpdateJobRole(const aRole: String;
  const aJobID: integer);
var
  SQL : String;
begin
  SQL :=
    'UPDATE PCJobData SET Role_'+StringReplace(aRole,' ','_',[rfReplaceAll])+' = NULL WHERE ID = '+IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

//  post changes
procedure TfrmDeliverySchedDataEntry.btnContractorClick(Sender: TObject);
begin
  inherited;
  if frmContractor = nil then
    frmContractor := TfrmContractor.Create(Self);

  with frmContractor do
  begin
    frmContractor.sContra := edContractor.Text;
    ShowModal;
  end;
  FreeandNil(frmContractor);
end;

procedure TfrmDeliverySchedDataEntry.btnErrorsClick(Sender: TObject);
var
  sSql : String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  sSql :=
    'INSERT INTO CompanyErrors (pcJobDataID, JobNum, Part, LoginBy, LoginDate, PunchList ) ' +
    ' VALUES('''+
      sJobID+''', '''+
      edJobNum.Text+''', '''+
      edPart.Text+''', '''+
      gasbinder.UserID+''', '''+
      DateTimeToStr(Now)+''', ''1'' )';

  cmdCompanyErrors.CommandText := sSql;
  cmdCompanyErrors.Execute;

  MessageDlg('An error record for this job has been created.', mtWarning, [mbOK], 0);

  Screen.Cursor := crDefault;
  Toolbar1.SetFocus;
end;

procedure TfrmDeliverySchedDataEntry.btnNotifyClick(Sender: TObject);
var
  sRecipients: String;
  slBody, slAttachments:TStringList;
  sSubject, sSalesRep, sNewSiteReady: String;
begin
  if edSiteReady.Text = '' then
  begin
    MessageDlg('You must have a Site Ready Date '+#13+#10+
               'before notifying the users.', mtInformation, [mbOK], 0);
    Exit;
  end;

  Screen.Cursor := crSqlWait;

  if edPart.Text <> '' then
    sJobNumFull := edJobNum.Text + '-' + edPart.Text
  else
    sJobNumFull:= edJobNum.Text;

  sNewSiteReady := edSiteReady.Text;
  slAttachments := TSTringList.Create;
  slBody        := TSTringList.Create;
  sSubject      := 'Site Ready Date Change Notification for Job # ' + sJobNumFull;

  // Find email address of Sales Rep
  with dmgasBinder.qrySearch1 do
  begin
    sql.Clear;
    sql.Add('Select * from Users where ((UserInitials = '''+edSalesRep.Text+''') OR (UserID = ''AMcNeil'')) ');
    Open;
    sSalesRep := FieldValues['FullName'];
    while not EOF do
    begin
      sRecipients := sRecipients + dmgasBinder.qrySearch1.FieldByName('email').AsString +';';
      Next;
    end;
  end;

  // body
  with slBody do begin
    Add('<br>');
    Add('Site Ready Date Change Notification:');
    Add('<br>');
    Add('         Job # ' + sJobNumFull+'<br>');
    Add('     Job Name: ' + edJobName.Text+'<br>');
    Add(' Job Location: ' + edJobLocation.Text+'<br>');
    Add('<br> ');
    Add('=====================================================================================');
    Add('<br> ');
    Add('The Site Ready Date for this job has changed!');
    Add('<br> ');
    Add('<b>OLD</b> Site Ready Date: ' + sOldSiteReady+'<br>');
    Add('<br> ');
    Add('<b>NEW</b> Site Ready Date: ' + sNewSiteReady+'<br>');
    Add('=====================================================================================');
    Add('<br> ');

  end;  // with Body

  //attachments  NONE

//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject);  // send email
  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email

  MessageDlg(sSalesRep + ' has been notified.', mtError, [mbOK], 0);

  Screen.Cursor := crDefault;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);

end;

procedure TfrmDeliverySchedDataEntry.btnPostClick(Sender: TObject);
var
  sSql1, sWonum, sShipDate, sSQL : String;
  dTwoWeeks : TDateTime;
begin
  inherited;

  Toolbar1.SetFocus;

  if datScorecards.State in [dsInsert, dsEdit] then datScorecards.Post;

//CHECK REQUIRED FIELDS
//Did job ship?
  if ((bShipped) AND (edPlannedInstallDate.Text <> '1/1/1900')) then
  begin
    if edCommittedInstall.Text = '' then
    begin
      MessageDlg('Please enter the Committed Install Complete date.', mtWarning, [mbOK], 0);
      edCommittedInstall.SetFocus;
      exit;
    end;
  end;

  //POST MAIN GRID INFO
  with frmDeliverySchedule.qryDelivery do
  begin
    Edit;
    Post;
  end;

  with frmDeliverySchedule.qryMasterHistory do
  begin
    if (State = dsInsert) or (State = dsEdit) then
    begin
      with gvMasterChangeLog.DataController do
      begin
        if VarToStr(GetValue(-1, gvMasterChangeLogComment.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Comments'' field before posting a date change record.', mtError, [mbOK],0);
          exit;
        end
        else
        if VarToStr(GetValue(-1, gvMasterChangeLogContact.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Contact'' field before posting a date change record.', mtError, [mbOK],0);
          exit;
        end
        else
        if VarToStr(GetValue(-1, gvMasterChangeLogDeliveryStatus.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Delivery Status'' field before posting a record.', mtError, [mbOK],0);
          exit;
        end;
      end;

      with frmDeliverySchedule.qryMasterHistory do
      begin
        Edit;
        FieldValues['LogInDate']      := Now;
        FieldValues['LoggedInBy']     := gasBinder.UserID;
        FieldValues['JobID']          := sJobID;
        FieldValues['Contact']        := gvMasterChangeLogContact.DataBinding.Field.Value;
        FieldValues['Comment']        := gvMasterChangeLogComment.DataBinding.Field.Value;
        if ((sNewDelivery = '') AND (sDelivery <> '')) then
        begin
          FieldValues['CommittedDelivery'] := sDelivery;
          sNewDelivery := sDelivery;
        end
        else
        if (sNewDelivery <> '') then
        begin
          FieldValues['CommittedDelivery'] := sNewDelivery;
          sDelivery := sNewDelivery;
        end;
        if ((sNewReady = '') AND (sReady <> '')) then
        begin
          FieldValues['SiteReady'] := sReady;
          sNewReady := sReady;
        end
        else
        if (sNewReady <> '') then
        begin
          FieldValues['SiteReady'] := sNewReady;
          sReady := sNewReady;
        end;
        if ((sNewStart = '') AND (sStart <> '')) then
        begin
          FieldValues['MfgStart'] := sStart;
          sNewStart := sStart;
        end
        else
        if (sNewStart <> '') then
        begin
          FieldValues['MfgStart'] := sNewStart;
          sStart := sNewStart;
        end;
        if ((sNewInstall = '') AND (sInstall <> '')) then
        begin
          FieldValues['PlannedInstall'] := sInstall;
          sNewInstall := sInstall;
        end
        else
        if (sNewInstall <> '') then
        begin
          FieldValues['PlannedInstall'] := sNewInstall;
          sInstall := sNewInstall;
        end;
        Post;
      end;

      //POST MAIN GRID INFO
      with frmDeliverySchedule.qryDelivery do
      begin
        Edit;
        if ((sNewDelivery = '') AND (sDelivery <> '')) then
        begin
          FieldValues['Committed_Delivery_Date'] := sDelivery;
          sNewDelivery := sDelivery;
        end
        else
        if (sNewDelivery <> '') then
        begin
          FieldValues['Committed_Delivery_Date'] := sNewDelivery;
          sDelivery := sNewDelivery;
        end;
        if ((sNewReady = '') AND (sReady <> '')) then
        begin
          FieldValues['Site_Ready_Date'] := sReady;
          sNewReady := sReady;
        end
        else
        if (sNewReady <> '') then
        begin
          FieldValues['Site_Ready_Date'] := sNewReady;
          sReady := sNewReady;
        end;
        if ((sNewStart = '') AND (sStart <> '')) then
        begin
          FieldValues['Mfg_Start'] := sStart;
          sNewStart := sStart;
        end
        else
        if (sNewStart <> '') then
        begin
          sSQL := 'UPDATE PCJobData SET Eng_Start = '''+sNewStart+''' WHERE ID = '''+sJobID+''' AND Eng_Start IS NULL ';
          frmDeliverySchedule.ADOCommand1.CommandText := sSQL;
          frmDeliverySchedule.ADOCommand1.Execute;
          sSQL := 'UPDATE PCJobData SET Eng_Start = '''+sNewStart+''' WHERE ID = '''+sJobID+''' AND Eng_Start = Mfg_Start ';
          frmDeliverySchedule.ADOCommand1.CommandText := sSQL;
          frmDeliverySchedule.ADOCommand1.Execute;
          FieldValues['Mfg_Start'] := sNewStart;
          sStart := sNewStart;
        end;
        if ((sNewInstall = '') AND (sInstall <> '')) then
        begin
          FieldValues['Planned_Install_Date'] := sInstall;
          sNewInstall := sInstall;
        end
        else
        if (sNewInstall <> '') then
        begin
          FieldValues['Planned_Install_Date'] := sNewInstall;
          sInstall := sNewInstall;
        end;

        if sDeliveryStatus <> '' then FieldValues['Committed_Delivery_Qualifier'] := sDeliveryStatus;
        if sServices <> '' then FieldValues['Services'] := sServices;
        Post;
      end;

      //START AND COMMIT
      spUpdateDaysBetweenStart.ExecProc;  //updated 11/14/18 - MT
      UpdateDates;

      with frmDeliverySchedule.qryMasterHistory do
      begin
        Close;
        Open;
      end;
    end;

    if bShipped then
    begin
      sShipDate := edShipped.DataBinding.Field.Value;
      dTwoWeeks := StrToDate(sShipDate) + 14;
      //find wo#
      with frmDeliverySchedule.qrySearch1 do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT wonum FROM workorder WHERE woJobID = '''+sJobID+''' AND (woappt_completedate is null) AND (woCancel IS NULL) AND ((woClass = ''DP'') OR (woClass = ''PrepDP'') OR (woClass = ''RT'')) ');
        Open;
        while not frmDeliverySchedule.qrySearch1.eof do
        begin
          sWonum := FieldValues['wonum'];
          //insert followup note into Workorder ChangeLog
          sSql1 := ' INSERT into ChangeLog_WorkOrder (jobID, LogInDate, LoggedInBy, Contact, Comment, NewWorkOrderDate, wonum) ';
          sSql1 := sSql1 + ' VALUES ('''+sJobNumFull+''', '''+DateToStr(Now)+''', ''Services'', ''Services'',''Job Shipped. Followup as needed.'','''+DateToSTr(dTwoWeeks)+''','''+sWonum+''') ';
          frmDeliverySchedule.ADOCommand1.CommandText := sSql1;
          frmDeliverySchedule.ADOCommand1.Execute;
          Next;
        end;
      end;

      //update workorders with woclass DP, APM, API not in Stage 7 with followup date of 2 weeks out
      sSql1 := ' UPDATE workorder SET woNextFollowUpdate =  '''+DateToStr(dTwoWeeks)+''' ';
      sSql1 := sSql1 + ' WHERE (woJobID = '''+sJobID+''') AND (Stage not like ''7%'') AND ((woClass = ''DP'') OR (woClass = ''APM'') OR (woClass = ''API'') OR (woClass = ''RT'') ) ';
      frmDeliverySchedule.ADOCommand1.CommandText := sSql1;
      frmDeliverySchedule.ADOCommand1.Execute;

      //update OPEN CC records as Shipped
      sSql1 := ' UPDATE PCJobData SET Shipped =  '''+(edShipped.Text)+''' ';
      sSql1 := sSql1 + ' WHERE (jobnum = '''+sJobNum+''') AND (Sales_Class = ''CC'') AND (Shipped IS NULL) ';
      frmDeliverySchedule.ADOCommand1.CommandText := sSql1;
      frmDeliverySchedule.ADOCommand1.Execute;
      bShipped := False;
    end;
  end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  Toolbar1.SetFocus;
end;

procedure TfrmDeliverySchedDataEntry.Clear1Click(Sender: TObject);
var
  iRecordID: integer;
  sRole: String;
begin
  inherited;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, StrToIntDef(sJobID,0));
  GetJobContacts(StrToIntDef(sJobID,0));
end;

procedure TfrmDeliverySchedDataEntry.datScorecardsNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('KeyID').AsString := sJobID;
  DataSet.FieldByName('Type').AsString := 'Delivery';
end;

procedure TfrmDeliverySchedDataEntry.edClosedByDeliveryEnter(Sender: TObject);
begin
  inherited;
  if edShipped.Text = '' then begin
    MessageDlg('Please enter the Delivery Date.', mtWarning, [mbOK], 0);
    edShipped.SetFocus;
  end;
end;

procedure TfrmDeliverySchedDataEntry.edClosedByDeliveryPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.edClosedDeliveryPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  Toolbar1.SetFocus;
end;

procedure TfrmDeliverySchedDataEntry.edDelReasonPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.edDelScorePropertiesCloseUp(
  Sender: TObject);
begin
  inherited;
  if edDelLoggedIn.Text = '' then edDelLoggedIn.Text  := DateTimeToStr(Now);
  if edDelLoggedBy.Text = '' then edDelLoggedBy.Text    := gasBinder.UserID;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.edDelScorePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if edDelScore.Text = 'No' then
  begin
    edDelComplete.Enabled   := True;
    edDelReason.Enabled     := True;
  end;

  if edDelScore.Text = 'Yes' then
  begin
    edDelComplete.Enabled  := True;
    Toolbar1.SetFocus;
  end;
end;

procedure TfrmDeliverySchedDataEntry.edDriversEnter(Sender: TObject);
begin
  inherited;
    edDrivers.Properties.Items.Clear;
  with frmDeliverySchedule.qryDriver do begin
    Close;
    sql.Clear;
    sql.Add('SELECT EmployeeName FROM Install_Employees WHERE Title LIKE ''Driver'' Order BY EmployeeName');
    Open;
    First;
    while not eof do begin
      edDrivers.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
    Close;
  end;
end;

procedure TfrmDeliverySchedDataEntry.edDriversPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.edHelper1Enter(Sender: TObject);
begin
  inherited;
    edHelper1.Properties.Items.Clear;
  with frmDeliverySchedule.qryHelper do begin
    Close;
    sql.Clear;
    sql.Add('SELECT EmployeeName From Install_Employees WHERE Title LIKE ''Helper'' ORDER BY EmployeeName');
    Open;
    First;
    while not eof do begin
      edHelper1.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;
    Close;
  end;
end;

procedure TfrmDeliverySchedDataEntry.edHelper1PropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.edHelper2Enter(Sender: TObject);
begin
  inherited;
    edHelper2.Properties.Items.Clear;
  with frmDeliverySchedule.qryAide do begin
    Close;
    sql.Clear;
    sql.Add('SELECT EmployeeName From Install_Employees WHERE Title LIKE ''Helper'' ORDER BY EmployeeName');
    Open;
    First;
    while not eof do begin
      edHelper2.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;
    Close;
  end;
end;

procedure TfrmDeliverySchedDataEntry.edHelper2PropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.edInstallCrewEnter(Sender: TObject);
 begin
  inherited;
  edInstallCrew.Properties.Items.Clear;
  with frmDeliverySchedule.qryInstCrew do begin
    Close;
    sql.Clear;
    sql.Add('SELECT EmployeeName FROM Install_Employees Order BY EmployeeName');
    Open;
    First;
    while not eof do begin
      edInstallCrew.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
    Close;
  end;
end;

procedure TfrmDeliverySchedDataEntry.edInstallCrewPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.edPlannedInstallDateEditing(
  Sender: TObject; var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

procedure TfrmDeliverySchedDataEntry.edPlannedShipDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
//  if FLoadingData = False then begin

  btnPost.Enabled := True;
  btnCancel.Enabled := True;
//  end;
end;

procedure TfrmDeliverySchedDataEntry.edRegionPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.edRoutePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.edShiftPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.edShippedPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;

  btnPost.Enabled := True;
  btnCancel.Enabled := True;
  bShipped := True;

  Toolbar1.SetFocus;
end;

procedure TfrmDeliverySchedDataEntry.edShippedPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;

  if sCallType = 'Original' then
  begin
    MessageDlg('Please make sure the Committed Install Complete'+
    #13+#10+'             date is correct before posting!', mtWarning, [mbOK], 0);
  end;

  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.edStopPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.edThreeWeekCallPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.edVehiclePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDeliverySchedDataEntry.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
//     if btnPost.Enabled then begin
//     if MessageDlg('You have new data that has not been posted to the database.'
//                 + #10 + #13 + 'Do you want to post this data now?',
//                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//       btnPost.Click
//     else
//       btnCancel.Click;
//  end;

  // if dataset is in edit mode, then cancel.
//  if frmDeliverySchedule.qryDelivery.State = dsEdit then
//    frmDeliverySchedule.qryDelivery.Cancel;

 if (frmDeliverySchedule.qryDelivery.State = dsInsert) or
      (frmDeliverySchedule.qryDelivery.State = dsEdit) then
   edShipped.DataBinding.Field.Value := NULL;
  Self.Close;
//  Action := caHide;
end;

end.
