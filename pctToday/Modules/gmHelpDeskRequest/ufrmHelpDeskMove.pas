unit ufrmHelpDeskMove;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxGraphics, cxCheckBox, cxMemo, cxDBEdit,
  cxDropDownEdit, cxMaskEdit, cxCalendar, cxTextEdit, cxControls,
  cxContainer, cxEdit, cxLabel, StdCtrls, ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, PCTPageSetup, PCTPrintPreview, PCTPrint,
  ComCtrls, ToolWin, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  JvExControls, JvGradient, uGASBinder, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPSContainerLnk, cxLookAndFeels,
  cxLookAndFeelPainters, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxClasses, Data.DB,
  Data.Win.ADODB, dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPSLbxLnk,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, System.Actions, Vcl.ActnList,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, System.UITypes, Vcl.Grids,
  Vcl.DBGrids, dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmHelpDeskMove = class(TForm)
    pnlEmployee: TJvCaptionPanel;
    edtSupervisor: TcxDBTextEdit;
    edtTargetDate: TcxDBDateEdit;
    edtFirstName: TcxDBTextEdit;
    edtLastName: TcxDBTextEdit;
    edtDepartment: TcxDBTextEdit;
    edtTitle: TcxDBTextEdit;
    pnlWorkStation: TJvCaptionPanel;
    edLocation: TcxDBTextEdit;
    cbDeskPhone: TcxDBCheckBox;
    cbMobilePhone: TcxDBCheckBox;
    cbiPad: TcxDBCheckBox;
    cbCompReqStandard: TcxDBCheckBox;
    cbCompReqEng: TcxDBCheckBox;
    cbCompAppStandard: TcxDBCheckBox;
    cbCompAppAdobe: TcxDBCheckBox;
    cbCompAppCabware: TcxDBCheckBox;
    cbCompAppAcc: TcxDBCheckBox;
    memSoftware: TcxDBMemo;
    memNotes: TcxDBMemo;
    pnlITUse: TJvCaptionPanel;
    edPCTUID: TcxDBTextEdit;
    dePCTUID_DT: TcxDBDateEdit;
    edAccount: TcxDBTextEdit;
    edUID: TcxDBTextEdit;
    edUID_Pas: TcxDBTextEdit;
    deUID_DT: TcxDBDateEdit;
    edTeleNum: TcxDBTextEdit;
    deTeleNum_DT: TcxDBDateEdit;
    edEmail: TcxDBTextEdit;
    deEmail_DT: TcxDBDateEdit;
    edMobileNum: TcxDBTextEdit;
    deMobileNum_DT: TcxDBDateEdit;
    edFaxNum: TcxDBTextEdit;
    deFaxNum_DT: TcxDBDateEdit;
    edSysIDTag: TcxDBTextEdit;
    edSysMonitorNum: TcxDBTextEdit;
    deSys_DT: TcxDBDateEdit;
    deCompleteDT: TcxDBDateEdit;
    edEXT: TcxDBTextEdit;
    edAccountDT: TcxDBDateEdit;
    cbEmailNotifyAssigned: TcxCheckBox;
    lblTitle: TLabel;
    lblTargetDT: TLabel;
    lblSupervisor: TLabel;
    lblRequestedBy: TLabel;
    lblDepartment: TLabel;
    lblFirstName: TLabel;
    lblLastName: TLabel;
    lblNote: TLabel;
    lblLocation: TLabel;
    lblCheck1: TLabel;
    lblCheck2: TLabel;
    lblCheck3: TLabel;
    lblTelco: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    lblSoftware: TLabel;
    lblNotes: TLabel;
    lblAssignedTo: TLabel;
    lblTech: TLabel;
    lblDate: TLabel;
    lblADUID: TLabel;
    lblPCTID: TLabel;
    lblAccount: TLabel;
    lblTelNum: TLabel;
    lblEmail: TLabel;
    lblMobileNum: TLabel;
    lblFaxNum: TLabel;
    lblSysID: TLabel;
    lblMonitor: TLabel;
    Label18: TLabel;
    lblADPass: TLabel;
    lblCompDT: TLabel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link2: TdxCustomContainerReportLink;
    Label2: TLabel;
    dsMove: TDataSource;
    ActionList1: TActionList;
    cbEmployee: TcxLookupComboBox;
    dsEmployees: TDataSource;
    Label3: TLabel;
    dsRequestBy: TDataSource;
    cbRequestedBy: TcxDBLookupComboBox;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton3: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    Label1: TLabel;
    dsTech: TDataSource;
    cbUIDTech: TcxDBLookupComboBox;
    cbPCTUIDTech: TcxDBLookupComboBox;
    cbAccountTech: TcxDBLookupComboBox;
    cbTeleNumTech: TcxDBLookupComboBox;
    cbEmailTech: TcxDBLookupComboBox;
    cbMobileNumTech: TcxDBLookupComboBox;
    cbFaxNumTech: TcxDBLookupComboBox;
    cbSysTech: TcxDBLookupComboBox;
    cbCompletedBy: TcxDBLookupComboBox;
    cbAssign: TcxDBLookupComboBox;
    qryEmployees: TFDQuery;
    qryRequestBy: TFDQuery;
    datMove: TFDQuery;
    qryAllowHelpdesk: TFDQuery;
    qryTech: TFDQuery;
    spSendSQLEmail: TFDStoredProc;
    qryRecipients: TFDQuery;
    btnSeatingChart: TButton;
    Label38: TLabel;
    cbSeatingChartUpdatedBy: TcxDBLookupComboBox;
    edtSeatingChartUpdatedDate: TcxDBDateEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure SendEmail;
    procedure SendEmailAssigned;
    procedure SendEmailRequestor;
    procedure datMoveNewRecord(DataSet: TDataSet);
    procedure cbEmployeePropertiesCloseUp(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datMoveBeforePost(DataSet: TDataSet);
    procedure cbUIDTechPropertiesChange(Sender: TObject);
    procedure cbPCTUIDTechPropertiesChange(Sender: TObject);
    procedure cbAccountTechPropertiesChange(Sender: TObject);
    procedure cbTeleNumTechPropertiesChange(Sender: TObject);
    procedure cbEmailTechPropertiesChange(Sender: TObject);
    procedure cbMobileNumTechPropertiesChange(Sender: TObject);
    procedure cbFaxNumTechPropertiesChange(Sender: TObject);
    procedure cbSysTechPropertiesChange(Sender: TObject);
    procedure cbCompletedByPropertiesChange(Sender: TObject);
    procedure btnSeatingChartClick(Sender: TObject);
    procedure cbSeatingChartUpdatedByPropertiesChange(Sender: TObject);
  private
    FUserID: String;
    FMoveID: integer;
    { Private declarations }
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    function AllowHelpdesk(const sUserID: String): Boolean;
    procedure SetUserID(const Value: String);
    procedure SetMoveID(const Value: integer);
  public
    { Public declarations }
    property MoveID: integer read FMoveID write SetMoveID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmHelpDeskMove: TfrmHelpDeskMove;

implementation

uses udmHelpDeskRequest, udmGasBinder, ufrmSeatingChart;

{$R *.dfm}

procedure TfrmHelpDeskMove.acCancelExecute(Sender: TObject);
begin
  datMove.Cancel;
end;

procedure TfrmHelpDeskMove.acSaveExecute(Sender: TObject);
var
  sSQL: String;
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    datMove.Post;
    if cbEmailNotifyAssigned.Checked = TRUE then SendEmailAssigned;
    if deCompleteDT.Text <> '' then SendEmailRequestor;
    SendEmail;
  end;
end;

procedure TfrmHelpDeskMove.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datMove.Active and (datMove.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmHelpDeskMove.AllowHelpdesk(const sUserID: String): Boolean;
begin
  Result := False;
end;

procedure TfrmHelpDeskMove.btnSeatingChartClick(Sender: TObject);
var
  frmSeatingChart: TfrmSeatingChart;
begin
  frmSeatingChart := TfrmSeatingChart.Create(Self);
  try
    frmSeatingChart.ShowModal;
  finally
    frmSeatingChart.Release;
  end;
end;

procedure TfrmHelpDeskMove.cbAccountTechPropertiesChange(Sender: TObject);
begin
  if datMove.FieldByName('Account_DT').IsNull then
  begin
    if not(datMove.State in [dsEdit, dsInsert]) then datMove.Edit;
    datMove.FieldByName('Account_DT').AsDateTime := Now;
  end;
end;

procedure TfrmHelpDeskMove.cbCompletedByPropertiesChange(Sender: TObject);
begin
  if datMove.FieldByName('Complete_DT').IsNull then
  begin
    if not(datMove.State in [dsEdit, dsInsert]) then datMove.Edit;
    datMove.FieldByName('Complete_DT').AsDateTime := Now;
  end;
end;

procedure TfrmHelpDeskMove.cbEmailTechPropertiesChange(Sender: TObject);
begin
  if datMove.FieldByName('Email_DT').IsNull then
  begin
    if not(datMove.State in [dsEdit, dsInsert]) then datMove.Edit;
    datMove.FieldByName('Email_DT').AsDateTime := Now;
  end;
end;

procedure TfrmHelpDeskMove.cbEmployeePropertiesCloseUp(Sender: TObject);
begin
  if not(datMove.State in [dsEdit, dsinsert]) then datMove.Edit;
  datMove.FieldByName('FirstName').AsString := qryEmployees.FieldByName('FirstName').AsString;
  datMove.FieldByName('LastName').AsString := qryEmployees.FieldByName('LastName').AsString;
  datMove.FieldByName('Supervisor').AsString := qryEmployees.FieldByName('Manager').AsString;
  datMove.FieldByName('Department').AsString := qryEmployees.FieldByName('Department').AsString;
  datMove.FieldByName('Title').AsString := qryEmployees.FieldByName('Title').AsString;
end;

procedure TfrmHelpDeskMove.cbFaxNumTechPropertiesChange(Sender: TObject);
begin
  if datMove.FieldByName('FaxNum_DT').IsNull then
  begin
    if not(datMove.State in [dsEdit, dsInsert]) then datMove.Edit;
    datMove.FieldByName('FaxNum_DT').AsDateTime := Now;
  end;
end;

procedure TfrmHelpDeskMove.cbMobileNumTechPropertiesChange(Sender: TObject);
begin
  if datMove.FieldByName('MobileNum_DT').IsNull then
  begin
    if not(datMove.State in [dsEdit, dsInsert]) then datMove.Edit;
    datMove.FieldByName('MobileNum_DT').AsDateTime := Now;
  end;
end;

procedure TfrmHelpDeskMove.cbPCTUIDTechPropertiesChange(Sender: TObject);
begin
  if datMove.FieldByName('PCTUID_DT').IsNull then
  begin
    if not(datMove.State in [dsEdit, dsInsert]) then datMove.Edit;
    datMove.FieldByName('PCTUID_DT').AsDateTime := Now;
  end;
end;

procedure TfrmHelpDeskMove.cbSeatingChartUpdatedByPropertiesChange(
  Sender: TObject);
begin
  if datMove.FieldByName('SeatingChartUpdatedDate').IsNull then
  begin
    if not(datMove.State in [dsEdit, dsInsert]) then datMove.Edit;
    datMove.FieldByName('SeatingChartUpdatedDate').AsDateTime := Now;
  end;
end;

procedure TfrmHelpDeskMove.cbSysTechPropertiesChange(Sender: TObject);
begin
  if datMove.FieldByName('Sys_DT').IsNull then
  begin
    if not(datMove.State in [dsEdit, dsInsert]) then datMove.Edit;
    datMove.FieldByName('Sys_DT').AsDateTime := Now;
  end;
end;

procedure TfrmHelpDeskMove.cbTeleNumTechPropertiesChange(Sender: TObject);
begin
  if datMove.FieldByName('TeleNum_DT').IsNull then
  begin
    if not(datMove.State in [dsEdit, dsInsert]) then datMove.Edit;
    datMove.FieldByName('TeleNum_DT').AsDateTime := Now;
  end;
end;

procedure TfrmHelpDeskMove.cbUIDTechPropertiesChange(Sender: TObject);
begin
  if datMove.FieldByName('UID_DT').IsNull then
  begin
    if not(datMove.State in [dsEdit, dsInsert]) then datMove.Edit;
    datMove.FieldByName('UID_DT').AsDateTime := Now;
  end;
end;

procedure TfrmHelpDeskMove.datMoveBeforePost(DataSet: TDataSet);
begin
  if (Length(DataSet.FieldByName('Department').AsString) = 0) then
  begin
    MessageDlg('Please enter the employee''s Department.', mtError, [mbOK],0);
    edtDepartment.SetFocus;
    Abort;
  end;

  if (Length(DataSet.FieldByName('FirstName').AsString) = 0) then
  begin
    MessageDlg('Please enter the employee''s First Name.', mtError, [mbOK],0);
    edtFirstName.SetFocus;
    Abort;
  end;

  if (Length(DataSet.FieldByName('LastName').AsString) = 0) then
  begin
    MessageDlg('Please enter the employee''s Last Name.', mtError, [mbOK],0);
    edtLastName.SetFocus;
    Abort;
  end;

  if (Length(DataSet.FieldByName('Supervisor').AsString) = 0) then
  begin
    MessageDlg('Please enter the employee''s Supervisor.', mtError, [mbOK],0);
    edtSupervisor.SetFocus;
    Abort;
  end;

  if (Length(DataSet.FieldByName('Title').AsString) = 0) then
  begin
    MessageDlg('Please enter the employee''s Job Title.', mtError, [mbOK],0);
    edtTitle.SetFocus;
    Abort;
  end;

  if DataSet.FieldByName('Target_DT').IsNull then
  begin
    MessageDlg('Please the Target Date of the move.', mtError, [mbOK],0);
    edtTargetDate.SetFocus;
    Abort;
  end;
end;

procedure TfrmHelpDeskMove.datMoveNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('RequestedDT').AsDateTime := Now;
  DataSet.FieldByName('RequestType').AsString := 'New Move';
end;

procedure TfrmHelpDeskMove.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datMove.Post;
    end;
  end;
end;

procedure TfrmHelpDeskMove.FormShow(Sender: TObject);
begin
  qryEmployees.Close;
  qryEmployees.Open;

  qryRequestBy.Close;
  qryRequestBy.Open;

  qryTech.Close;
  qryTech.Open;

  datMove.Close;
  datMove.ParamByName('ID').AsInteger := FMoveID;
  datMove.Open;

  cbEmployee.SetFocus;
  dxComponentPrinter1Link2.ReportTitle.Text := 'New Hire/Move Form';

  if AllowHelpdesk(FUserID) then
  begin
     pnlITUse.Visible := False;
     frmHelpDeskMove.Height := frmHelpDeskMove.Height -349;
  end
  else
    pnlITUse.Visible := True;
end;

procedure TfrmHelpDeskMove.SendEmail;
var
  slBody, slAttachments: TStringList;
  sRecipients, sSubject: String;
begin
  sRecipients   := '';
  slBody        := TSTringList.Create;
  slAttachments := TSTringList.Create;
  sSubject      := 'New Hire/Move Request from:' + Copy(cbRequestedBy.Text, 1, 30);

  // send to Help Desk email directly
  with dmgasBinder.qrySearch1 do
  begin
    sql.Clear;
    sql.Add('Select * from gasBinder.dbo.Users where FullName = ''Help Desk'' ');
    Open;
    if RecordCount > 0 then
      sRecipients := sRecipients+dmgasBinder.qrySearch1.FieldByName('email').AsString+';'
    else
    begin
      FreeAndNil(slBody);
      FreeAndNil(slAttachments);
      exit;  // no email address for recepient
    end
  end;

  // body
  with slBody do begin
    Add('A New Help Desk Ticket has been submitted for: ' + cbRequestedBy.Text+'<br>');
    Add('<br>');
    Add('Ticket Information:'+'<br>');
    Add('    Request Type # Move<br>');
    Add('Target Date: ' + edtTargetDate.Text+'<br>');
    Add('<br>');
    Add('====================================================================<br>');
  end;  // with Body

  // attachments  NONE

  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmHelpDeskMove.SendEmailAssigned;
var
  slBody, slAttachments: TStringList;
  sRecipients, sSubject: String;
begin
  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'New Hire/Move Request from:' + Copy (cbRequestedBy.Text, 1, 30);

  // recipients
  qryRecipients.Close;
  qryRecipients.ParamByName('FullName').AsString := cbAssign.Text;
  qryRecipients.Open();
  if qryRecipients.RecordCount > 0 then
    sRecipients := sRecipients+qryRecipients.FieldByName('email').AsString+';'
  else
  begin
    FreeAndNil(slBody);
    FreeAndNil(slAttachments);
    exit;  // no email address for recepient
  end;

  // body
  with slBody do
  begin
    Add('<br>');
    Add('A New Hire/Move Ticket has been submitted for: ' + cbRequestedBy.Text+'<br>');
    Add('<br>');
    Add('Ticket Information:'+'<br>');
    Add('<br>');
    Add('    Request Type: Move<br>');
    Add('<br>');
    Add('    Target Date: ' + edtTargetDate.Text+'<br>');
    Add('<br>');
    Add('====================================================================<br>');
  end;  // with Body

//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject);  // send email
  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmHelpDeskMove.SendEmailRequestor;
var
  slBody, slAttachments: TStringList;
  sRecipients, sSubject: String;
begin
  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'New Hire/Move Request Resolution Update';

  // recipients
  with dmgasBinder.qrySearch1 do
  begin
    sql.Clear;
    sql.Add('Select * from gasBinder.dbo.Users where FullName = ''' + cbRequestedBy.Text + ''' ');
    Open;
    if RecordCount > 0 then
      sRecipients := sRecipients+dmgasBinder.qrySearch1.FieldByName('email').AsString+';'
    else
    begin
      FreeAndNil(slBody);
      FreeAndNil(slAttachments);
      exit;  // no email address for recepient
    end
  end;

  // body
  with slBody do begin
//    Add(cbAssignedTo.Text + ',');
    Add('Your Help Desk New Hire/Move Request has been closed:'+'<br>');
    Add('<br>');
    Add('Ticket Information:'+'<br>');
    Add('    Ticket # ' + IntToStr(MoveID)+'<br>');
    Add('<br>');
    Add('Description: Move<br>');
    Add('<br>');
    Add('Closed By  : ' + cbCompletedBy.Text+'<br>');
    Add('<br>');
    Add('Closed Date: ' + deCompleteDT.Text+'<br>');
    Add('<br>');
    Add('====================================================================<br>');
//    Add('This is an automated email message, DO NOT RESPOND!');
  end;  // with Body

  // attachments  NONE

//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject);  // send email
  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmHelpDeskMove.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmHelpDeskMove.SetMoveID(const Value: integer);
begin
  FMoveID := Value;
end;

procedure TfrmHelpDeskMove.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
