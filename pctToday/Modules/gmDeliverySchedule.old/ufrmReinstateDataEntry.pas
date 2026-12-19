unit ufrmReinstateDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxMemo, cxDBEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxLabel, cxControls, cxContainer,
  cxEdit, cxTextEdit, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  ToolWin, cxCheckBox, cxGraphics, cxCurrencyEdit, cxSpinEdit, cxTimeEdit,
  DB, ADODB, cxLookAndFeels, cxLookAndFeelPainters, Vcl.AppEvnts, System.UITypes,
  dxUIAClasses;

type
  TfrmReinstateDataEntry = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblPlannedInstall: TLabel;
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
    edPlannedInstall: TcxDBDateEdit;
    lblLFSizeFinal: TcxLabel;
    edLFSizeFinal: TcxDBTextEdit;
    JvCaptionPanel1: TJvCaptionPanel;
    lblREStreetAddress: TLabel;
    lblREJobLocation: TLabel;
    lblRELFSizeFinal: TLabel;
    lblREPlannedShip: TLabel;
    lblREPlannedInstall: TLabel;
    lblREInstallCrew: TLabel;
    lblRERegion: TLabel;
    lblREProjectSuper: TLabel;
    lblREOfficePhone: TLabel;
    lblRECellPhone: TLabel;
    lblREComments_Del: TLabel;
    edREStreetName: TcxDBTextEdit;
    edREJobLocation: TcxDBTextEdit;
    edRELFSizeFinal: TcxDBTextEdit;
    edREInstallCrew: TcxDBTextEdit;
    edRERegion: TcxDBTextEdit;
    edREProjectSuper: TcxDBTextEdit;
    edREOfficePhone: TcxDBTextEdit;
    edRECellPhone: TcxDBTextEdit;
    edREComments_Del: TcxDBMemo;
    edREPlannedShip: TcxDBDateEdit;
    edREPlannedInstall: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edREJobNum: TcxTextEdit;
    edREPart: TcxTextEdit;
    lblShipped: TLabel;
    edREShipped: TcxDBDateEdit;
    lblREComments_Inst: TLabel;
    edREComments_Inst: TcxDBMemo;
    Label1: TLabel;
    edREStreetNum: TcxDBTextEdit;
    Label6: TLabel;
    edBalanceDue: TcxDBTextEdit;
    Label9: TLabel;
    Label7: TLabel;
    Label4: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label10: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    cxDBCheckBox3: TcxDBCheckBox;
    cxDBCheckBox4: TcxDBCheckBox;
    cxDBCheckBox5: TcxDBCheckBox;
    cxDBCheckBox6: TcxDBCheckBox;
    cxDBCheckBox7: TcxDBCheckBox;
    cxDBCheckBox8: TcxDBCheckBox;
    cbRequestedDate: TcxDBDateEdit;
    edRequestedTime: TcxDBTextEdit;
    edWorkOrder: TcxDBTextEdit;
    memOtherWorkOrders: TcxDBMemo;
    memSpecialInstructions: TcxDBMemo;
    Label2: TLabel;
    cbRequestApproved: TcxDBDateEdit;
    Label3: TLabel;
    edREDriver: TcxDBTextEdit;
    Label5: TLabel;
    edCommittedDelivery: TcxDBDateEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    lblShift: TLabel;
    edShift: TcxDBComboBox;
    lblRoute: TLabel;
    edRoute: TcxDBComboBox;
    lblStop: TLabel;
    edStop: TcxDBComboBox;
    edVehicle: TcxDBComboBox;
    lblVehicle: TLabel;
    lblDriver: TLabel;
    edDriver: TcxDBComboBox;
    lblHelper1: TLabel;
    edHelper1: TcxDBComboBox;
    lblHelper2: TLabel;
    edHelper2: TcxDBComboBox;
    edDepartTime: TcxDBTimeEdit;
    lblDepartTime: TLabel;
    lblOnsiteTime: TLabel;
    edOnsiteTime: TcxDBTimeEdit;
    Label11: TLabel;
    edCOD: TcxDBCurrencyEdit;
    cbServices: TcxDBComboBox;
    spUpdateDaysBetweenStart: TADOStoredProc;
    spUpdateWODeliveryStages: TADOStoredProc;
    Label8: TLabel;
    edLunchTime: TcxDBTimeEdit;
    Label15: TLabel;
    edLeaveJobTime: TcxDBTimeEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPostClick(Sender: TObject);
    procedure edREPartPropertiesEditValueChanged(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure edREPlannedShipPropertiesEditValueChanged(Sender: TObject);
    procedure edDriverEnter(Sender: TObject);
    procedure edHelper1Enter(Sender: TObject);
    procedure edHelper1PropertiesEditValueChanged(Sender: TObject);
    procedure edHelper2Enter(Sender: TObject);
    procedure edHelper2PropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
    function ValidateGridData: Boolean;
  public
    { Public declarations }
    sJobNum, sPart, sJobID, sStreetNum, sStreetName, sLocation, sReinstateID, sClass : String;
    iRecordID: Integer;
  end;

var
  frmReinstateDataEntry: TfrmReinstateDataEntry;

implementation
uses uGasBinder, udmDeliverySchedule, ufrmDeliverySchedule, ufrmDeliverySchedDataEntry;

{$R *.dfm}

procedure TfrmReinstateDataEntry.btnCancelClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmReinstateDataEntry.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  //if Reinstate Job Information data is not valid, get out
  if not ValidateGridData then Exit;

  //post Reinstate Job Information data
  with frmDeliverySchedule.qryReinstate do
  begin
    FieldValues['Jobnum']               := sJobNum;
    FieldValues['Part']                 := sPart;
    if sClass <> 'RT' then FieldValues['Sales_Class'] := 'RE';
    FieldValues['Sales_Initial']        := 'CS';
    FieldValues['Street_Num']           := edREStreetNum.DataBinding.Field.Value;            // 9/24/2015
    FieldValues['Street_Name']          := edREStreetName.DataBinding.Field.Value;           // 9/24/2015
    FieldValues['Job_Location']         := edREJobLocation.DataBinding.Field.Value;
    FieldValues['Delivery_Comments']    := edREComments_Del.DataBinding.Field.Value;
    FieldValues['InstallComments']      := edREComments_Inst.DataBinding.Field.Value;
    FieldValues['LF_Size_Final']        := edRELFSizeFinal.DataBinding.Field.Value;
    FieldValues['Committed_Delivery_Date'] := edREPlannedShip.DataBinding.Field.Value;
    FieldValues['Planned_Install_Date'] := edREPlannedInstall.DataBinding.Field.Value;
    FieldValues['InstallCrew']          := edREInstallCrew.DataBinding.Field.Value;
    FieldValues['Region']               := edRERegion.DataBinding.Field.Value;
    FieldValues['ProjectSuper']         := edREProjectSuper.DataBinding.Field.Value;
    FieldValues['OfficePhone']          := edREOfficePhone.DataBinding.Field.Value;
    FieldValues['CellPhone']            := edRECellPhone.DataBinding.Field.Value;
    FieldValues['Contractor']           := edContractor.DataBinding.Field.Value;
    FieldValues['Job_Name']             := edJobName.DataBinding.Field.Value;
    FieldValues['Shipped']              := edREShipped.DataBinding.Field.Value;
    FieldValues['Driver']               := edREDriver.DataBinding.Field.Value;
    FieldValues['JobID']                := sJobID;                                           // 9/24/2015
    Post;
  end;
  spUpdateDaysBetweenStart.ExecProc;
 // spUpdateWODeliveryStages.ExecProc;
  btnPost.Enabled   := False;
  Self.Close;
end;

procedure TfrmReinstateDataEntry.edDriverEnter(Sender: TObject);
begin
  inherited;
  edDriver.Properties.Items.Clear;
  with frmDeliverySchedule.qryDriver do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT EmployeeName FROM Install_Employees WHERE Title LIKE ''Driver'' Order BY EmployeeName');
    Open;
    First;
    while not eof do
    begin
      edDriver.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
    Close;
  end;
end;

procedure TfrmReinstateDataEntry.edHelper1Enter(Sender: TObject);
begin
  inherited;
  edHelper1.Properties.Items.Clear;
  with frmDeliverySchedule.qryHelper do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT EmployeeName From Install_Employees WHERE Title LIKE ''Helper'' ORDER BY EmployeeName');
    Open;
    First;
    while not eof do
    begin
      edHelper1.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;
    Close;
  end;
end;

procedure TfrmReinstateDataEntry.edHelper1PropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmReinstateDataEntry.edHelper2Enter(Sender: TObject);
begin
  inherited;
  edHelper2.Properties.Items.Clear;
  with frmDeliverySchedule.qryAide do
  begin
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

procedure TfrmReinstateDataEntry.edHelper2PropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmReinstateDataEntry.edREPartPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmReinstateDataEntry.edREPlannedShipPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  cbRequestApproved.Text := edREPlannedShip.Text;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmReinstateDataEntry.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
     if btnPost.Enabled then begin
     if MessageDlg('You have new data that has not been posted to the database.'
                 + #10 + #13 + 'Do you want to post this data now?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
       btnPost.Click
     else
       btnCancel.Click;
  end;
end;

//validate required Reinstate Job Information
function TfrmReinstateDataEntry.ValidateGridData: Boolean;
var I: Integer;
    bError: Boolean;
    lstErrors: TStringList;
    strErr: String;
begin
  // validate data entry
  lstErrors := TStringList.Create;
  bError := False;
  strErr := '';
  Result := True;    //validate success

  if edREStreetNum.EditValue = NULL then
  begin
    bError := True;
    Result := False;
    lstErrors.Add('Street Number');
  end;

  if edREStreetName.EditValue = NULL then
  begin
    bError := True;
    Result := False;
    lstErrors.Add('Street Name');
  end;

  if edREJobLocation.EditValue = NULL then
  begin
    bError := True;
    Result := False;
    lstErrors.Add('Job Location');
  end;

  if edRELFSizeFinal.EditValue = NULL then
  begin
    bError := True;
    Result := False;
    lstErrors.Add('LF Size Final');
  end;

  if edREPlannedShip.EditValue = NULL then
  begin
    bError := True;
    Result := False;
    lstErrors.Add('Committed Delivery');
  end;

  if (edREPlannedInstall.EditValue = NULL) and
      (cbServices.Text = 'Delivery/Install') then
  begin
    bError := True;
    Result := False;
    lstErrors.Add('Planned Install');
  end;

  if edREInstallCrew.EditValue = NULL then
  begin
    bError := True;
    Result := False;
    lstErrors.Add('Install Crew');
  end;

  if edRERegion.EditValue = NULL then
  begin
    bError := True;
    Result := False;
    lstErrors.Add('Region');
  end;

  if cbServices.EditValue = NULL then
  begin
    bError := True;
    Result := False;
    lstErrors.Add('Services');
  end;

  if bError then
  begin
    for I := 0 to lstErrors.Count - 1 do
      if i = 0 then
        strErr := lstErrors[i]
      else
        strErr := strErr + ', ' + lstErrors[i];
    MessageDlg('You must fill in the below required fields:'+#13+#10 + strErr, mtError, [mbOK], 0);
  end;

end;


procedure TfrmReinstateDataEntry.FormCreate(Sender: TObject);
begin
  FormRev := '1.1n';
  inherited;
end;

procedure TfrmReinstateDataEntry.FormResize(Sender: TObject);
begin
  inherited;
  abort;
end;

procedure TfrmReinstateDataEntry.FormShow(Sender: TObject);
begin
  btnPost.Enabled     := False;
  btnCancel.Enabled   := False;
  edREJobNum.Text     := sJobNum;
  edREPart.Text       := sPart;
  Toolbar1.SetFocus;

  with frmDeliverySchedule.qryDelivery do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM DelInstView WHERE JobID = ''' + sJobID + '''');
    Open;
    end;

  with frmDeliverySchedule.qryReinstate do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM Reinstates WHERE ID = ''' + sReinstateID + '''');
    Open;
  end;

  //copy address info to form but editable in case reinstating to different address
  with frmDeliverySchedule.qryReinstate do
  begin
    Edit;
    sStreetNum := FieldValues['Street_Num'];
    sStreetName := FieldValues['Street_Name'];
    sLocation := FieldValues['job_location'];
  end;

  Screen.Cursor := crArrow;
end;

end.
