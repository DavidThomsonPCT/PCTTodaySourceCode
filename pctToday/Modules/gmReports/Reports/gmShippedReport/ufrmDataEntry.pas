unit ufrmDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxMemo, cxDBEdit, cxLabel, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  ToolWin, ADODB, DB, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, StdCtrls, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxCheckBox, cxLookAndFeels, cxLookAndFeelPainters,
  dxUIAClasses, Vcl.AppEvnts;

type
  TfrmDataEntry = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    Panel1: TPanel;
    ToolButton1: TToolButton;
    JvCaptionPanel3: TJvCaptionPanel;
    cxLabel2: TcxLabel;
    edCabInstComplete: TcxDBComboBox;
    cxLabel7: TcxLabel;
    edMissingItemsCabInst: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    edMissingCommentsCabInst: TcxDBMemo;
    cxLabel3: TcxLabel;
    edMissingReasonCabInst: TcxDBMemo;
    pnlJobInfo: TJvCaptionPanel;
    Label5: TLabel;
    edContractor: TcxDBTextEdit;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblSalesRep: TcxLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    lblLFSizeFinal: TcxLabel;
    edLFSizeFinal: TcxDBTextEdit;
    edCommittedDelivery: TcxDBDateEdit;
    lblPlannedShipDate: TcxLabel;
    edPlannedShipDate: TcxDBDateEdit;
    lblPlannedInstallDate: TcxLabel;
    edPlannedInstallDate: TcxDBDateEdit;
    cxLabel9: TcxLabel;
    edCommCabInst: TcxDBDateEdit;
    lblRegion: TcxLabel;
    edRegion: TcxDBTextEdit;
    lblInstallCrew: TcxLabel;
    lblInstallComments: TcxLabel;
    memoInstallComments: TcxDBMemo;
    edInstallCrew: TcxDBComboBox;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    Label1: TLabel;
    Label2: TLabel;
    edInstallScorecardDate: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    edLoggedInByCabInst: TcxDBTextEdit;
    edLoggedInDateCabInst: TcxDBDateEdit;
    cbSales: TcxDBCheckBox;
    cbMfg: TcxDBCheckBox;
    cbOS: TcxDBCheckBox;
    cbSubSales: TcxDBComboBox;
    cbSubMfg: TcxDBComboBox;
    cbSubOS: TcxDBComboBox;
    cbPunchMainDept: TcxDBComboBox;
    ToolButton2: TToolButton;
    cxLabel4: TcxLabel;
    qryInstall: TADOQuery;
    dsInstall: TDataSource;
    cxLabel5: TcxLabel;
    cbsvc_CompletedBy: TcxDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure edPlannedShipDatePropertiesEditValueChanged(Sender: TObject);
    procedure edPlannedShipDateEditing(Sender: TObject; var CanEdit: Boolean);
    procedure gvMasterChangeLogCommittedDeliveryGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogCommittedDeliveryPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMasterChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvMasterChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure edClosedByCabInstPropertiesEditValueChanged(Sender: TObject);
    procedure edCabInstCompletePropertiesCloseUp(Sender: TObject);
    procedure edInstallCrewEnter(Sender: TObject);
    procedure edSubDeptEnter(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure cbSubSalesEnter(Sender: TObject);
    procedure cbSubMfgEnter(Sender: TObject);
    procedure cbSubOSEnter(Sender: TObject);
    procedure cbsvc_CompletedByEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobnum, sPart, sJobID, sClass, sDelivery, sInstall, sNewDelivery, sNewInstall: String;
    bSales, bMfg, bOS : Boolean;
  end;

var
  frmDataEntry: TfrmDataEntry;

implementation

uses
  udmShippedReport, ufrmShippedReport, udmGasBinder,  ufrmJobErrorsList, uGasBinder;

{$R *.dfm}

procedure TfrmDataEntry.FormCreate(Sender: TObject);
begin
  FormRev := '1.6b';
  inherited;
end;

procedure TfrmDataEntry.FormShow(Sender: TObject);
var
  sCaption: String;
begin
  inherited;
  Toolbar1.SetFocus;

  with qryInstall do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM PCJobData WHERE ID = ''' + sJobID + '''');
    Open;
  end;

  if edCabInstComplete.Text = 'No' then
  begin
    edMissingItemsCabInst.Enabled   := True;
    edMissingCommentsCabInst.Enabled:= True;
    edInstallScorecardDate.Enabled  := True;
    edMissingReasonCabInst.Enabled  := True;
//    edMissingItemsCabInst.SetFocus;
  end;

  Self.ShowStatusMsg('Editing Record...');
  if sPart <> '' then
    Self.Caption := 'Install Schedule for Job #' + sJobnum + '-' + sPart
  else
    Self.Caption := 'Install Schedule for Job #' + sJobnum;

  cbSales.Enabled := False;
  cbMfg.Enabled := False;
  cbOS.Enabled := False;
  if cbSubSales.Text <> ''  then cbSubSales.Enabled := False;
  if cbSubMfg.Text <> ''    then cbSubMfg.Enabled := False;
  if cbSubOS.Text <> ''     then cbSubOS.Enabled := False;
end;

procedure TfrmDataEntry.gvMasterChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmDataEntry.gvMasterChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmDataEntry.gvMasterChangeLogCommittedDeliveryGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sDelivery <> '')) then AText := sDelivery;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewDelivery <> '')) then AText := sNewDelivery;
end;

procedure TfrmDataEntry.gvMasterChangeLogCommittedDeliveryPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sNewDelivery := DisplayValue;
end;

procedure TfrmDataEntry.ToolButton3Click(Sender: TObject);
var
  frmJobErrorsList : TfrmJobErrorsList;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmJobErrorsList := TfrmJobErrorsList.Create(Self);
  try
    frmJobErrorsList.JobID := StrToIntDef(self.sJobID,0);
    frmJobErrorsList.Caller := 'Job';
    frmJobErrorsList.ShowModal;
  finally
    frmJobErrorsList.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmDataEntry.btnCancelClick(Sender: TObject);
begin
  inherited;
  qryInstall.Cancel;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  Self.Close;
end;

procedure TfrmDataEntry.btnPostClick(Sender: TObject);
var sSql, sMfgPunchList, sDelPunchList, sInstPunchList, sSql2 : String;
begin
  inherited;

  Toolbar1.SetFocus;

  if ((edCabInstComplete.Text = 'Yes') AND (edInstallScorecardDate.Text = '')) then
  begin
    MessageDlg('Please enter the Install Complete Date.', mtWarning, [mbOK], 0);
    exit;
  end;


  with qryInstall do
  begin
    Edit;
    FieldValues['Region']               := edRegion.DataBinding.Field.Value;
    FieldValues['InstallCrew']          := edInstallCrew.DataBinding.Field.Value;
    FieldValues['InstallComments']      := memoInstallComments.DataBinding.Field.Value;
    FieldValues['Committed_CabInstall'] := edCommCabInst.DataBinding.Field.Value;
    Post;
  end;

  //UPDATE Install 100% Complete FIELD IF YES/NO
  if edCabInstComplete.Text = 'Yes' then
  begin
    sSql2 := 'UPDATE PCJobData SET Percent_Complete_CabInstall = 1, Punch_Inst_Percent = 1, Punch_Inst_Complete = ''Yes'', CabInstall_Missing_Items = NULL, CabInstall_Missing_Comments = NULL ';
    sSql2 := sSql2 + 'WHERE ID = '''+sJobID+''' ';
    dmShippedReport.ADOCommand1.CommandText := sSql2;
    dmShippedReport.ADOCommand1.Execute;
  end;

  if edCabInstComplete.Text = 'No' then
  begin
    dmShippedReport.ADOCommand1.CommandText := 'UPDATE PCJobData SET Percent_Complete_CabInstall = 0 WHERE ID = '''+sJobID+''' ';
    dmShippedReport.ADOCommand1.Execute;
  end;

  if edCabInstComplete.Text = '' then
  begin
    dmShippedReport.ADOCommand1.CommandText := 'UPDATE PCJobData SET Percent_Complete_CabInstall = NULL WHERE ID = '''+sJobID+''' ';
    dmShippedReport.ADOCommand1.Execute;
  end;

  //UPDATE PUNCH LIST COMMITTED DATES BASED ON COMMITTED INSTALL COMPLETE DATE
  if edCommCabInst.Text <> '' then
  begin
    with dmShippedReport.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP 6 CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') OR (OfficeWorkdays like ''Closure'')) AND CalendarDays >= '''+edCommCabInst.Text+''' ');
      Open;
      First;
      Next;
      Next;
      sMfgPunchList := FieldValues['CalendarDays'];
      Next;
      sDelPunchList := FieldValues['CalendarDays'];
      Next;
      sInstPunchList:= FieldValues['CalendarDays'];
    end;

    dmShippedReport.ADOCommand1.CommandText := 'UPDATE PCJobData SET Punch_Mfg_CommitDate = '''+sMfgPunchList+''', Punch_Del_CommitDate = '''+sDelPunchList+''', ' +
    'Punch_Inst_CommitDate = '''+sInstPunchList+''' WHERE ID = '''+sJobID+''' ';
    dmShippedReport.ADOCommand1.Execute;
  end;

    //POST DEPT AT FAULT
  if cbSales.Checked then
  begin
    dmShippedReport.ADOCommand1.CommandText := 'UPDATE PCJobData SET PunchMfg_SalesPer = 0, PunchMfg_SalesCom = ''No'' WHERE ID = '''+sJobID+''' ';
    dmShippedReport.ADOCommand1.Execute;
  end
  else
  begin
    dmShippedReport.ADOCommand1.CommandText := 'UPDATE PCJobData SET PunchMfg_SalesPer = 1, PunchMfg_SalesCom = ''Yes'' WHERE ID = '''+sJobID+''' ';
    dmShippedReport.ADOCommand1.Execute;
  end;

  if cbMfg.Checked then
  begin
    dmShippedReport.ADOCommand1.CommandText := 'UPDATE PCJobData SET PunchMfg_MfgPer = 0, PunchMfg_MfgCom = ''No'' WHERE ID = '''+sJobID+''' ';
    dmShippedReport.ADOCommand1.Execute;
  end
  else
  begin
    dmShippedReport.ADOCommand1.CommandText := 'UPDATE PCJobData SET PunchMfg_MfgPer = 1, PunchMfg_MfgCom = ''Yes'' WHERE ID = '''+sJobID+''' ';
    dmShippedReport.ADOCommand1.Execute;
  end;
  if cbOS.Checked then
  begin
    dmShippedReport.ADOCommand1.CommandText := 'UPDATE PCJobData SET PunchMfg_OSPer = 0, PunchMfg_OSCom = ''No'' WHERE ID = '''+sJobID+''' ';
    dmShippedReport.ADOCommand1.Execute;
  end
  else
  begin
    dmShippedReport.ADOCommand1.CommandText := 'UPDATE PCJobData SET PunchMfg_OSPer = 1, PunchMfg_OSCom = ''Yes'' WHERE ID = '''+sJobID+''' ';
    dmShippedReport.ADOCommand1.Execute;
  end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  Self.Close;
end;


procedure TfrmDataEntry.cbSubMfgEnter(Sender: TObject);
begin
  inherited;
  cbSubMfg.Properties.Items.Clear;
  with dmShippedReport.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT Description FROM ErrorSubDepartments WHERE DeptID = 2 Order BY Description');
    Open;
    First;
    while not eof do
    begin
      cbSubMfg.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
    Close;
  end;
end;

procedure TfrmDataEntry.cbSubOSEnter(Sender: TObject);
begin
  inherited;
  cbSubOS.Properties.Items.Clear;
  with dmShippedReport.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT Description FROM ErrorSubDepartments WHERE DeptID = 3 Order BY Description');
    Open;
    First;
    while not eof do
    begin
      cbSubOS.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
    Close;
  end;
end;

procedure TfrmDataEntry.cbSubSalesEnter(Sender: TObject);
begin
  inherited;
  cbSubSales.Properties.Items.Clear;
  with dmShippedReport.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT Description FROM ErrorSubDepartments WHERE DeptID = 1 Order BY Description');
    Open;
    First;
    while not eof do
    begin
      cbSubSales.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
    Close;
  end;
end;

procedure TfrmDataEntry.cbsvc_CompletedByEnter(Sender: TObject);
begin
  inherited;
  cbsvc_CompletedBy.Properties.Items.Clear;
  with dmShippedReport.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT EmployeeName FROM Install_Employees Order BY EmployeeName');
    Open;
    First;
    while not eof do
    begin
      cbsvc_CompletedBy.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
    Close;
  end;
end;

procedure TfrmDataEntry.edCabInstCompletePropertiesCloseUp(
  Sender: TObject);
begin
  inherited;
  if edCabInstComplete.Text = 'No' then
  begin
    edMissingItemsCabInst.Enabled   := True;
    edMissingCommentsCabInst.Enabled:= True;
    edInstallScorecardDate.Enabled  := False;
    edMissingReasonCabInst.Enabled  := True;
    cbPunchMainDept.Enabled         := True;
    edMissingItemsCabInst.SetFocus;
  end;

  if edCabInstComplete.Text = 'Yes' then
  begin
    edInstallScorecardDate.Enabled     := True;
    Toolbar1.SetFocus;
  end;

  if edLoggedInDateCabInst.Text = '' then edLoggedInDateCabInst.Text  := DateTimeToStr(Now);
  if edLoggedInByCabInst.Text = '' then edLoggedInByCabInst.Text    := gasBinder.UserID;

  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDataEntry.edClosedByCabInstPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDataEntry.edInstallCrewEnter(Sender: TObject);
begin
  inherited;
  edInstallCrew.Properties.Items.Clear;
  with dmShippedReport.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT EmployeeName FROM Install_Employees Order BY EmployeeName');
    Open;
    First;
    while not eof do
    begin
      edInstallCrew.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
    Close;
  end;
end;

procedure TfrmDataEntry.edPlannedShipDateEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

procedure TfrmDataEntry.edPlannedShipDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDataEntry.edSubDeptEnter(Sender: TObject);
var sDeptID : String;
begin
  inherited;
end;

end.

