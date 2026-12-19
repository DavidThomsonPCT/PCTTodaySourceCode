unit ufrmInstallScheduleDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, PCTPageSetup, PCTPrintPreview, PCTPrint, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.StdCtrls, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, cxMemo, cxMaskEdit, cxDropDownEdit, cxCalendar, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxStyles, cxClasses, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.Menus,
  cxHyperLinkEdit, cxCheckBox, cxCurrencyEdit, System.UITypes, System.StrUtils;

type
  TfrmInstallScheduleDEF = class(TForm)
    pnlToolBar: TPanel;
    pnlJobInfoProductLine: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    Panel1: TPanel;
    JvCaptionPanel4: TJvCaptionPanel;
    JvCaptionPanel5: TJvCaptionPanel;
    JvCaptionPanel6: TJvCaptionPanel;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnErrors: TToolButton;
    ToolButton4: TToolButton;
    btnEmail: TToolButton;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    btnGoldenKey: TToolButton;
    ToolButton6: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label14: TLabel;
    Label17: TLabel;
    Label19: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label15: TLabel;
    Label20: TLabel;
    Label22: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label13: TLabel;
    Label16: TLabel;
    Label18: TLabel;
    Label6: TLabel;
    Label21: TLabel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtSalesRep: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtSiteReady: TcxDBDateEdit;
    edtDriver: TcxDBTextEdit;
    edtRegion: TcxDBTextEdit;
    mComments: TcxDBMemo;
    edtMfgStart: TcxDBDateEdit;
    edtCommittedDelivery: TcxDBDateEdit;
    edtShipped: TcxDBDateEdit;
    edLFSizeFinal: TcxDBTextEdit;
    mDelivery: TcxDBMemo;
    edtPlannedInstallDate: TcxDBDateEdit;
    edtInstallStartDate: TcxDBDateEdit;
    edtCommCabInst: TcxDBDateEdit;
    edtInstallScorecardDate: TcxDBDateEdit;
    mInstallComments: TcxDBMemo;
    cbInstallCrew: TcxDBLookupComboBox;
    cbsvcCompletedBy: TcxDBLookupComboBox;
    qryInstallCrews: TADODataSet;
    dsInstallCrews: TDataSource;
    qryAssignedTo: TADODataSet;
    dsAssignedTo: TDataSource;
    spViewProductLines: TADOStoredProc;
    dsProductLineSummary: TDataSource;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styTile: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    grdPLSummary: TcxGrid;
    tvPLSummary: TcxGridDBTableView;
    tvPLSummaryJobID: TcxGridDBColumn;
    tvPLSummaryProductLine: TcxGridDBColumn;
    tvPLSummaryJobNum: TcxGridDBColumn;
    tvPLSummarySortOrder: TcxGridDBColumn;
    tvPLSummaryStageDate: TcxGridDBColumn;
    tvPLSummaryStage: TcxGridDBColumn;
    tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn;
    tvPLSummaryPlannedInstallDate: TcxGridDBColumn;
    lvPLSummary: TcxGridLevel;
    Label23: TLabel;
    edtSiteInspectDate: TcxDBDateEdit;
    Label24: TLabel;
    cbSiteInspectBy: TcxDBLookupComboBox;
    Label25: TLabel;
    mSiteInspectNotes: TcxDBMemo;
    qrySiteInspectBy: TADODataSet;
    dsSiteInspectBy: TDataSource;
    dsJobContacts: TDataSource;
    qryJobContacts: TADODataSet;
    updJobRole: TADOCommand;
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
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
    cbInstallFinishedFloor: TcxDBCheckBox;
    cbTrashPickup: TcxDBCheckBox;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBCheckBox2: TcxDBCheckBox;
    cxDBCheckBox3: TcxDBCheckBox;
    cxDBCheckBox4: TcxDBCheckBox;
    cxDBCheckBox5: TcxDBCheckBox;
    cxDBCheckBox6: TcxDBCheckBox;
    dsInstallServices: TDataSource;
    qryInstallServices: TADODataSet;
    qryAllowScore: TADODataSet;
    datChangeLog: TADODataSet;
    dsChangeLog: TDataSource;
    cbSiteReadyCalc: TcxCheckBox;
    grdChangeLog: TcxGrid;
    tvChangeLog: TcxGridDBTableView;
    lvChangeLog: TcxGridLevel;
    tvChangeLogID: TcxGridDBColumn;
    tvChangeLogJobID: TcxGridDBColumn;
    tvChangeLogLogInDate: TcxGridDBColumn;
    tvChangeLogLoggedInBy: TcxGridDBColumn;
    tvChangeLogContact: TcxGridDBColumn;
    tvChangeLogComment: TcxGridDBColumn;
    tvChangeLogSiteReady: TcxGridDBColumn;
    tvChangeLogMfgStart: TcxGridDBColumn;
    tvChangeLogCommittedDelivery: TcxGridDBColumn;
    tvChangeLogPlannedInstall: TcxGridDBColumn;
    tvChangeLogNextFollowUp: TcxGridDBColumn;
    tvChangeLogDeliveryStatus: TcxGridDBColumn;
    tvChangeLogServices: TcxGridDBColumn;
    qryHighlightDates: TADODataSet;
    cmdUpdDaysStartCommit: TADOCommand;
    qryLastChangeLog: TADODataSet;
    qryDates: TADODataSet;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnGoldenKeyClick(Sender: TObject);
    procedure datJobInfoAfterOpen(DataSet: TDataSet);
    procedure tvPLSummaryProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeLogSiteReadyPropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvChangeLogSiteReadyPropertiesGetDayState(Sender: TObject;
      ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
      var ABackgroundColor: TColor);
    procedure tvChangeLogMfgStartPropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
    procedure btnErrorsClick(Sender: TObject);
    procedure datChangeLogBeforePost(DataSet: TDataSet);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FJobID: integer;
    FUserID: String;
    procedure GetJobContacts(const aJobID: integer);
    procedure UpdateJobRole(const aRole: String; const aJobID: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmInstallScheduleDEF: TfrmInstallScheduleDEF;

implementation

{$R *.dfm}

uses udmInstallSchedule, ufrmJobContactList, ufrmJobErrorsList;

procedure TfrmInstallScheduleDEF.acCancelExecute(Sender: TObject);
begin
  datJobInfo.Cancel;
  datChangeLog.Cancel;
end;

procedure TfrmInstallScheduleDEF.acSaveExecute(Sender: TObject);
begin
  if datJobInfo.State in [dsInsert, dsEdit] then datJobInfo.Post;
  if datChangeLog.State in [dsInsert, dsEdit] then datChangeLog.Post;
end;

procedure TfrmInstallScheduleDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datJobInfo.Active and (datJobInfo.State in [dsInsert, dsEdit])) or
    (datChangeLog.Active and (datChangeLog.State in [dsInsert, dsEdit]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmInstallScheduleDEF.btnErrorsClick(Sender: TObject);
var
  frmJobErrorsList : TfrmJobErrorsList;
begin
  frmJobErrorsList := TfrmJobErrorsList.Create(Self);
  try
    frmJobErrorsList.JobID := FJobID;
    frmJobErrorsList.WONum := 0;
    frmJobErrorsList.ErrorID := 0;
    frmJobErrorsList.Caller := 'Job';
    frmJobErrorsList.ShowModal;
  finally
    frmJobErrorsList.Release;
  end;
end;

procedure TfrmInstallScheduleDEF.btnGoldenKeyClick(Sender: TObject);
begin
  edtCommCabInst.Enabled := btnGoldenKey.Down;
  edtInstallStartDate.Enabled := btnGoldenKey.Down;
end;

procedure TfrmInstallScheduleDEF.datChangeLogAfterPost(DataSet: TDataSet);
begin
  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datJobInfo.Open;

  datJobInfo.Edit;
  datJobInfo.FieldByName('Committed_Delivery_Date').AsDateTime := DataSet.FieldByName('CommittedDelivery').AsDateTime;
  datJobInfo.FieldByName('Site_Ready_Date').AsDateTime := DataSet.FieldByName('SiteReady').AsDateTime;
  datJobInfo.FieldByName('Mfg_Start').AsDateTime := DataSet.FieldByName('MfgStart').AsDateTime;
  datJobInfo.FieldByName('Planned_Install_Date').AsDateTime := DataSet.FieldByName('PlannedInstall').AsDateTime;
  datJobInfo.FieldByName('Services').AsString := DataSet.FieldByName('Services').AsString;
  datJobInfo.FieldByName('Committed_Delivery_Qualifier').Value := DataSet.FieldByName('DeliveryStatus').AsString;
  datJobInfo.Post;

  cmdUpdDaysStartCommit.Parameters.ParamByName('JobID').Value := FJobID;
  cmdUpdDaysStartCommit.Parameters.ParamByName('MfgStart').Value := datJobInfo.FieldByName('Mfg_Start').AsString;
  cmdUpdDaysStartCommit.Parameters.ParamByName('CommittedDeliveryDate').Value := datJobInfo.FieldByName('Committed_Delivery_Date').AsString;
  cmdUpdDaysStartCommit.Execute;
end;

procedure TfrmInstallScheduleDEF.datChangeLogBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Comment').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Comments'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Contact').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Contact'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('DeliveryStatus').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Delivery Status'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if DataSet.FieldByName('SiteReady').IsNull then
  begin
    MessageDlg('Please fill in the ''Site Ready'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if DataSet.FieldByName('MfgStart').IsNull then
  begin
    MessageDlg('Please fill in the ''Mfg Start'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if DataSet.FieldByName('CommittedDelivery').IsNull then
  begin
    MessageDlg('Please fill in the ''Committed Delivery'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if DataSet.FieldByName('PlannedInstall').IsNull then
  begin
    MessageDlg('Please fill in the ''Planned Install'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;
end;

procedure TfrmInstallScheduleDEF.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LogInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  qryLastChangeLog.Close;
  qryLastChangeLog.Parameters.ParamByName('JobID').Value := FJobID;
  qryLastChangeLog.Open;
  if qryLastChangeLog.RecordCount = 1 then
  begin
    DataSet.FieldByName('Services').AsString := qryLastChangeLog.FieldByName('Services').AsString;
    if not(qryLastChangeLog.FieldByName('SiteReady').IsNull) then
      DataSet.FieldByName('SiteReady').AsDateTime := qryLastChangeLog.FieldByName('SiteReady').AsDateTime;
    if not(qryLastChangeLog.FieldByName('MfgStart').IsNull) then
      DataSet.FieldByName('MfgStart').AsDateTime := qryLastChangeLog.FieldByName('MfgStart').AsDateTime;
    if not(qryLastChangeLog.FieldByName('CommittedDelivery').IsNull) then
      DataSet.FieldByName('CommittedDelivery').AsDateTime := qryLastChangeLog.FieldByName('CommittedDelivery').AsDateTime;
    if not(qryLastChangeLog.FieldByName('PlannedInstall').IsNull) then
      DataSet.FieldByName('PlannedInstall').AsDateTime := qryLastChangeLog.FieldByName('PlannedInstall').AsDateTime;
  end;
  qryLastChangeLog.Close;
end;

procedure TfrmInstallScheduleDEF.datJobInfoAfterOpen(DataSet: TDataSet);
begin
  edtShipped.Enabled := DataSet.FieldByName('Shipped').IsNull;
  edtCommCabinst.Enabled := DataSet.FieldByName('Committed_CabInstall').IsNull;
  edtInstallStartDate.Enabled := DataSet.FieldByName('InstallStartDate').IsNull;
end;

procedure TfrmInstallScheduleDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datJobInfo.State in [dsEdit, dsinsert]) or (datChangeLog.State in [dsEdit, dsinsert]) then
  begin
    if (datJobInfo.State in [dsEdit, dsinsert]) then
    begin
      if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
        datJobInfo.Post
      else
        datJobInfo.Cancel;
    end;

    if (datChangeLog.State in [dsEdit, dsinsert]) then
    begin
      if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
        datChangeLog.Post
      else
        datChangeLog.Cancel;
    end;
  end;
end;

procedure TfrmInstallScheduleDEF.FormShow(Sender: TObject);
begin
  qryInstallCrews.Close;
  qryInstallCrews.Open;

  qryAssignedTo.Close;
  qryAssignedTo.Open;

  qrySiteInspectBy.Close;
  qrySiteInspectBy.Open;

  qryHighlightDates.Close;
  qryHighlightDates.Open;

  spViewProductLines.Close;
  spViewProductLines.Parameters.ParamByName('@JobID').Value := FJobID;
  spViewProductLines.Parameters.ParamByName('@HideBlank').Value := 1;
  spViewProductLines.Open;

  GetJobContacts(FJobID);

  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datJobInfo.open;

  qryInstallServices.Close;
  qryInstallServices.Parameters.ParamByName('JobID').Value := FJobID;
  qryInstallServices.Open;

  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('JobID').Value := FJobID;
  datChangeLog.Open;

  qryAllowScore.Close;
  qryAllowScore.Parameters.ParamByName('UserID').Value := FUSerID;
  qryAllowScore.Open;
  btnGoldenKey.Enabled :=
    (qryAllowScore.RecordCount = 1) and (qryAllowScore.FieldByName('AllowScore').AsBoolean);
  qryAllowScore.Close;
end;

procedure TfrmInstallScheduleDEF.GetJobContacts(const aJobID: integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmInstallScheduleDEF.tvChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmInstallScheduleDEF.tvChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmInstallScheduleDEF.tvChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChangeLog.Controller.FocusedRowIndex = -1) and
      ((AItem <> tvChangeLogLogInDate) and
        (AItem <> tvChangeLogLoggedInBy))) then
    AAllow := True;
end;

procedure TfrmInstallScheduleDEF.tvChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmInstallScheduleDEF.tvChangeLogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmInstallScheduleDEF.tvChangeLogMfgStartPropertiesValidate(
  Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption;
  var Error: Boolean);
var
  SevenDaysAgo, sNewMfgStart: TDateTime;
  sNewStart, sCalcCommit, sCalcInst: String;
begin
  sNewStart := DisplayValue;

  if DisplayValue <> '' then
  begin
    SevenDaysAgo := Date - 7;
    sNewMfgStart := StrToDate(DisplayValue);
    if (sNewMfgStart <= SevenDaysAgo) then
    begin
      MessageDlg('Mfg Start Date cannot be over 6 days old.', mtError, [mbOK], 0);
      Exit;
    end;
  end;
end;

procedure TfrmInstallScheduleDEF.tvChangeLogSiteReadyPropertiesGetDayState(
  Sender: TObject; ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
  var ABackgroundColor: TColor);
begin
  qryHighlightDates.DisableControls;
  if qryHighlightDates.Locate('CalendarDays',ADate,[]) then
  begin
    if qryHighlightDates.FieldByName('ColorThis').AsString = 'Red' then ABackgroundColor := clRed;
    if qryHighlightDates.FieldByName('ColorThis').AsString = 'Yellow' then ABackgroundColor := clYellow;
    if qryHighlightDates.FieldByName('ColorThis').AsString = 'Purple' then ABackgroundColor := clLime;
  end;
  qryHighlightDates.EnableControls;
end;

procedure TfrmInstallScheduleDEF.tvChangeLogSiteReadyPropertiesValidate(
  Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption;
  var Error: Boolean);
var
  sSiteReady, sCommitted, sPlanned, sMfgStart:String;
begin
  sSiteReady := DisplayValue;

  //CALCULATE DATES?
  if cbSiteReadyCalc.Checked then
  begin

    // Get Committed = Ready
    with qryDates do
    begin
      Close;
      CommandText :=
        'SELECT TOP(1) CalendarDays '+
        'FROM Calendar '+
        'WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays >= '''+sSiteReady+''')) ';
      Open;
      sCommitted := FieldValues['CalendarDays'];
    end;

    //GET PLANNED INSTALL DATE (SITE + 1)
    with qryDates do
    begin
      Close;
      CommandText :=
        'SELECT TOP(1) CalendarDays '+
        'FROM Calendar '+
        'WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays > '''+sCommitted+''')) ';
      Open;
      sPlanned := FieldValues['CalendarDays'];
    end;

    //GET MFG START (SITE - 7)
    with qryDates do
    begin
      Close;
      CommandText :=
        'SELECT TOP(7) CalendarDays '+
        'FROM Calendar '+
        'WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays < '''+sSiteReady+''')) '+
        'ORDER BY CalendarDays DESC ';
      Open;
      Last;
      sMfgStart := FieldValues['CalendarDays'];
    end;

    tvChangeLog.DataController.DataSet.FieldValues['SiteReady'] := DisplayValue;  //SITE
    tvChangeLog.DataController.DataSet.FieldValues['CommittedDelivery'] := sCommitted; //DELIVERY
    tvChangeLog.DataController.DataSet.FieldValues['PlannedInstall'] := sPlanned; //INSTALL
    tvChangeLog.DataController.DataSet.FieldValues['MfgStart'] := sMfgStart; //MFG
  end;

end;

procedure TfrmInstallScheduleDEF.tvJobContactsDblClick(Sender: TObject);
var
  iRecordID: integer;
  sRole, sContactID: String;
  frmJobContactList : TfrmJobContactList;
  SelectedContactID: integer;
begin
  Screen.Cursor := crHourGlass;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  sContactID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsID.Index));

  frmJobContactList := TfrmJobContactList.Create(self);
  try
    frmJobContactList.JobID := FJobID;
    frmJobContactList.Role := sRole;
    frmJobContactList.UserID := FUserID;
    frmJobContactList.SelectedContactID := StrToIntDef(sContactID,0);
    frmJobContactList.ShowModal;
  finally
    frmJobContactList.Release;
    Screen.Cursor := crDefault;
    if SelectedContactID <> -1 then
    begin
      GetJobContacts(FJobID);
    end;
  end;
end;

procedure TfrmInstallScheduleDEF.tvJobContactsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvJobContactsEmail then  AAllow := True;
end;

procedure TfrmInstallScheduleDEF.tvPLSummaryProductLineStylesGetContentStyle(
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

procedure TfrmInstallScheduleDEF.UpdateJobRole(const aRole: String;
  const aJobID: integer);
var
  SQL : String;
begin
  SQL :=
    'UPDATE PCJobData SET Role_'+StringReplace(aRole,' ','_',[rfReplaceAll])+' = NULL WHERE ID = '+IntToStr(aJobID);
  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

end.
