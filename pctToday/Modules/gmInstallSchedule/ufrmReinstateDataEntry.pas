unit ufrmReinstateDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxMemo,
  cxDBEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxLabel, cxControls,
  cxContainer, cxEdit, cxTextEdit, StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, ToolWin, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters;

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
    edREStreetName: TcxDBTextEdit;
    edREJobLocation: TcxDBTextEdit;
    edRELFSizeFinal: TcxDBTextEdit;
    edRERegion: TcxDBTextEdit;
    edREProjectSuper: TcxDBTextEdit;
    edREOfficePhone: TcxDBTextEdit;
    edRECellPhone: TcxDBTextEdit;
    edREPlannedShip: TcxDBDateEdit;
    edREPlannedInstall: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edREJobNum: TcxTextEdit;
    edREPart: TcxTextEdit;
    lblShipped: TLabel;
    edREShipped: TcxDBDateEdit;
    lblREComments_Del: TLabel;
    lblREComments_Inst: TLabel;
    edREComments_Del: TcxDBMemo;
    edREComments_Inst: TcxDBMemo;
    Label1: TLabel;
    edREStreetNum: TcxDBTextEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    Label2: TLabel;
    Label3: TLabel;
    edCommittedDelivery: TcxDBDateEdit;
    edREInstallCrew: TcxDBComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPostClick(Sender: TObject);
    procedure edREPartPropertiesEditValueChanged(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure edREInstallCrewEnter(Sender: TObject);
  private
    { Private declarations }
    function ValidateGridData: Boolean;
  public
    { Public declarations }
    sJobNum, sPart, sJobID, sClass, sStreetNum, sStreetName, sCity, sID : String;
    iRecordID: Integer;
  end;

var
  frmReinstateDataEntry: TfrmReinstateDataEntry;

implementation
uses uGasBinder, ufrmInstallSchedule, ufrmInstallSchedDataEntry,
  udmInstallSchedule;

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
  if sClass <> 'RT' then if not ValidateGridData then Exit;

  //post Reinstate Job Information data
  with frmInstallSchedule.qryReinstate do begin
    Edit;
    FieldValues['Jobnum']               := sJobNum;
    FieldValues['Part']                 := sPart;
    if sClass <> 'RT' then FieldValues['Sales_Class'] := 'RE';
    FieldValues['Sales_Initial']        := 'CS';
    FieldValues['Street_Num']           := edREStreetNum.DataBinding.Field.Value;
    FieldValues['Street_Name']          := edREStreetName.DataBinding.Field.Value;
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
    FieldValues['JobID']                := sJobID;
    Post;
  end;
  btnPost.Enabled   := False;
  Self.Close;
end;

procedure TfrmReinstateDataEntry.edREInstallCrewEnter(Sender: TObject);
begin
  inherited;
  edREInstallCrew.Properties.Items.Clear;
  with frmInstallSchedule.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT EmployeeName FROM Install_Employees Order BY EmployeeName');
    Open;
    First;
    while not eof do begin
      edREInstallCrew.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
    Close;
  end;
end;

procedure TfrmReinstateDataEntry.edREPartPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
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
    strErr: ShortString;
begin
  // validate data entry
  lstErrors := TStringList.Create;
  bError := False;
  strErr := '';
  Result := True;    //validate success

  if edREStreetName.EditValue = NULL then begin
    bError := True;
    Result := False;
    lstErrors.Add('Street Name');
  end;

  if edREStreetNum.EditValue = NULL then begin
    bError := True;
    Result := False;
    lstErrors.Add('Street Num');
  end;

  if edREJobLocation.EditValue = NULL then begin
    bError := True;
    Result := False;
    lstErrors.Add('Job Location');
  end;

    if edRELFSizeFinal.EditValue = NULL then begin
    bError := True;
    Result := False;
    lstErrors.Add('LF Size Final');
  end;

  if edREPlannedShip.EditValue = NULL then begin
    bError := True;
    Result := False;
    lstErrors.Add('Planned Ship');
  end;

    if edREPlannedInstall.EditValue = NULL then begin
    bError := True;
    Result := False;
    lstErrors.Add('Planned Install');
  end;

  if edREInstallCrew.EditValue = NULL then begin
    bError := True;
    Result := False;
    lstErrors.Add('Install Crew');
  end;

    if edRERegion.EditValue = NULL then begin
    bError := True;
    Result := False;
    lstErrors.Add('Region');
  end;

  if bError then begin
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
  FormRev := '1.1h ';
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
  
  with frmInstallSchedule.qryInstall do begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM InstView WHERE JobID = ''' + sJobID + '''');
//    sql.add('FROM DelInstView WHERE Jobnum = ''' + sJobNum + ''' AND Part = ''' + sPart + '''');
    Open;
    end;

  with frmInstallSchedule.qryReinstate do begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM Reinstates WHERE ID = ''' + sID + '''');
//    sql.add('FROM Reinstates WHERE Jobnum = ''' + sJobNum + ''' AND Part = ''' + sPart + '''');
    Open;
    end;

  if sClass = 'RT' then begin
    edREStreetNum.Text    := sStreetNum;
    edREStreetName.Text   := sStreetName;
    edREJobLocation.Text  := sCity;
  end;


end;

end.
