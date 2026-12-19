unit ufrmJobInfoNew;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxMaskEdit, cxDropDownEdit, cxDBEdit,
  cxContainer, cxLabel, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  ToolWin, cxMemo, PCTPrint, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPScxCommon, cxHyperLinkEdit, System.UITypes,
  cxLookAndFeelPainters, cxGroupBox, cxRadioGroup, cxCheckBox, ADODB,
  cxLookAndFeels, cxNavigator, dxDateRanges, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  cxCurrencyEdit, dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, System.Actions, Vcl.ActnList, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmJobInfoNew = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    grdChangeLog: TcxGrid;
    tvChangeLog: TcxGridDBTableView;
    lvChangeLog: TcxGridLevel;
    tvChangeLogJobID: TcxGridDBColumn;
    tvChangeLogLogInDate: TcxGridDBColumn;
    tvChangeLogLoggedInBy: TcxGridDBColumn;
    tvChangeLogContact: TcxGridDBColumn;
    tvChangeLogComment: TcxGridDBColumn;
    tvChangeLogCommittedDelivery: TcxGridDBColumn;
    tvChangeLogSiteReady: TcxGridDBColumn;
    tvChangeLogMfgStart: TcxGridDBColumn;
    tvChangeLogPlannedInstall: TcxGridDBColumn;
    tvChangeLogID: TcxGridDBColumn;
    tvChangeLogCommit7: TcxGridDBColumn;
    tvChangeLogSite7: TcxGridDBColumn;
    PCTPrint1: TPCTPrint;
    ToolButton2: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    Label2: TLabel;
    edOrder: TcxDBTextEdit;
    Label15: TLabel;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    memDeliveryComments: TcxDBMemo;
    Label9: TLabel;
    cxLabel3: TcxLabel;
    edEngStart: TcxDBDateEdit;
    ADOCommand1: TADOCommand;
    cxDBDateEdit1: TcxDBDateEdit;
    lblOriginalCommit: TcxLabel;
    tvChangeLogNextFollowUp: TcxGridDBColumn;
    tvChangeLogDeliveryStatus: TcxGridDBColumn;
    pnlMiddleBit: TPanel;
    pnlScheduling: TJvCaptionPanel;
    lblPlannedInstallDate: TcxLabel;
    edPlannedInstallDate: TcxDBDateEdit;
    lblSiteReadyDate: TcxLabel;
    lblCommittedDeliveryDate: TcxLabel;
    lblComments: TcxLabel;
    memoComments: TcxDBMemo;
    memoDelivery: TcxDBMemo;
    lblDeliveryComments: TcxLabel;
    lblDriver: TcxLabel;
    edDriver: TcxDBTextEdit;
    lblShipped: TcxLabel;
    edShipped: TcxDBDateEdit;
    edSiteReady: TcxDBDateEdit;
    edCommittedDelivery: TcxDBDateEdit;
    grdRoles: TcxGrid;
    tvRoles: TcxGridDBTableView;
    cxGridDBFirst_Name: TcxGridDBColumn;
    cxGridDBLast_Name: TcxGridDBColumn;
    cxGridDBTitle: TcxGridDBColumn;
    cxGridDBPhone: TcxGridDBColumn;
    cxGridDBCell: TcxGridDBColumn;
    cxGridDBEmail: TcxGridDBColumn;
    lvRoles: TcxGridLevel;
    cxLabel1: TcxLabel;
    edCommittedINstall: TcxDBDateEdit;
    rgPreSched: TcxDBRadioGroup;
    pnlServices: TJvCaptionPanel;
    cbInstallFinishedFloor: TcxDBCheckBox;
    cbTrashPickup: TcxDBCheckBox;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBCheckBox2: TcxDBCheckBox;
    cxDBCheckBox3: TcxDBCheckBox;
    cxDBCheckBox4: TcxDBCheckBox;
    cxDBCheckBox5: TcxDBCheckBox;
    cxDBCheckBox6: TcxDBCheckBox;
    edtShopHours: TcxDBCurrencyEdit;
    Panel1: TPanel;
    gbCommentType: TcxRadioGroup;
    GroupBox1: TGroupBox;
    cbSiteReadyCalc: TcxCheckBox;
    ActionList1: TActionList;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    acSave: TAction;
    acCancel: TAction;
    datJobServices: TADODataSet;
    dsJobServices: TDataSource;
    qryRoles: TADODataSet;
    dsRoles: TDataSource;
    tvRolesRole: TcxGridDBColumn;
    datChangeLog: TADODataSet;
    dsChangeLog: TDataSource;
    cmdUpdDaysStartCommit: TADOCommand;
    qryLastChangeLog: TADODataSet;
    qryDates: TADODataSet;
    tvChangeLogServices: TcxGridDBColumn;
    memPreSched: TcxDBMemo;
    cxLabel2: TcxLabel;
    procedure FormShow(Sender: TObject);
    procedure tvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvMasterChangeLogSiteReadyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogMfgStartPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogCommittedDeliveryPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMasterChangeLogPlannedInstallPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure tvRolesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
    procedure datChangeLogBeforePost(DataSet: TDataSet);
    procedure datChangeLogNewRecord(DataSet: TDataSet);

  private
    FJobID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmJobInfoNew: TfrmJobInfoNew;

implementation
uses  uGasBinder, ufrmDeliveryForecast, udmDeliveryForecast;

{$R *.dfm}

procedure TfrmJobInfoNew.acCancelExecute(Sender: TObject);
begin
  datJobInfo.Cancel;
  datJobServices.Cancel;
  datChangeLog.Cancel;
end;

procedure TfrmJobInfoNew.acSaveExecute(Sender: TObject);
begin
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  if datJobServices.State in [dsEdit, dsInsert] then datJobServices.Post;
  if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
end;

procedure TfrmJobInfoNew.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert])) or
     (datJobServices.Active and (datJobServices.State in [dsEdit, dsInsert])) or
      (datChangeLog.Active and (datChangeLog.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmJobInfoNew.datChangeLogAfterPost(DataSet: TDataSet);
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

procedure TfrmJobInfoNew.datChangeLogBeforePost(DataSet: TDataSet);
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
    MessageDlg('Please fill in the ''Planned INstall'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;
end;

procedure TfrmJobInfoNew.datChangeLogNewRecord(DataSet: TDataSet);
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

procedure TfrmJobInfoNew.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  qryRoles.Close;
  qryRoles.Parameters.ParamByName('JobID').Value := FJobID;
  qryRoles.Open;

  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datJobInfo.Open;

  datJobServices.Close;
  datJobServices.Parameters.ParamByName('JobID').Value := FJobID;
  datJobServices.Open;

  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('JobID').Value := FJobID;
  datChangeLog.Open;
end;

procedure TfrmJobInfoNew.tvChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmJobInfoNew.tvChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmJobInfoNew.gvMasterChangeLogCommittedDeliveryPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  ChosenItem : Variant;
begin
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      tvChangeLog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      tvChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1:
      begin
      tvChangeLog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      tvChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      tvChangeLog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      tvChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      tvChangeLog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      tvChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
end;

procedure TfrmJobInfoNew.tvChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  tvChangeLog.OptionsView.DataRowHeight := 0;
  if (tvChangeLog.Controller.SelectedRecordCount <> 0) then AAllow:= False;
  if (tvChangeLog.Controller.SelectedRecordCount = 0) and (AItem = tvChangeLogComment) then
    tvChangeLog.OptionsView.DataRowHeight := 75;
end;

procedure TfrmJobInfoNew.tvChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmJobInfoNew.gvMasterChangeLogPlannedInstallPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  ChosenItem : Variant;
begin
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      tvChangeLog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      tvChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1:
      begin
      tvChangeLog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      tvChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      tvChangeLog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      tvChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      tvChangeLog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      tvChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
end;

procedure TfrmJobInfoNew.tvChangeLogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvChangeLog.Controller.FocusedRowIndex = -1 then
  begin
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
  end;
end;

procedure TfrmJobInfoNew.gvMasterChangeLogSiteReadyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  sNewReady, sCalcSite, sCalcInst, sCalcMfg: String;
begin
  sNewReady := DisplayValue;

  //CALCULATE DATES?
  if cbSiteReadyCalc.Checked then
  begin
    //SITE AND DELIVERY = MATCHES
    sCalcSite := DisplayValue;
    //GET PLANNED INSTALL DATE (SITE + 1)
    qryDates.Close;
    qryDates.CommandText :=
      'SELECT TOP(1) CalendarDays '+
      'FROM Calendar '+
      'WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays > '''+sCalcSite+''')) ';
    qryDates.Open;
    sCalcInst := qryDates.FieldValues['CalendarDays'];

    //GET MFG START (SITE - 7)
    with qryDates do
    begin
      qryDates.Close;
      qryDates.CommandText :=
        'SELECT TOP(7) CalendarDays '+
        'FROM Calendar '+
        'WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays < '''+sCalcSite+''')) '+
        'ORDER BY CalendarDays DESC ';
      qryDates.Open;
      qryDates.Last;
      sCalcMfg := qryDates.FieldValues['CalendarDays'];
    end;
    qryDates.Close;

    tvChangeLog.DataController.DataSet.FieldValues['SiteReady'] := DisplayValue;  //SITE
    tvChangeLog.DataController.DataSet.FieldValues['CommittedDelivery'] := DisplayValue; //DELIVERY
    tvChangeLog.DataController.DataSet.FieldValues['PlannedInstall'] := sCalcInst; //INSTALL
    tvChangeLog.DataController.DataSet.FieldValues['MfgStart'] := sCalcMfg; //MFG
  end;
end;

procedure TfrmJobInfoNew.tvRolesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmJobInfoNew.gvMasterChangeLogMfgStartPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  SevenDaysAgo, sNewMfgStart: TDateTime;
  sNewStart: String;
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

end.
