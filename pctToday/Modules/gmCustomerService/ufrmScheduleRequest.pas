unit ufrmScheduleRequest;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ToolWin, dxSkinsCore, cxCheckBox, cxDBEdit,
  cxCurrencyEdit, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, StdCtrls, cxMemo, cxLabel, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, dxCore, cxDateUtils, Data.DB,
  Data.Win.ADODB, System.Actions, Vcl.ActnList, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, System.UITypes, dxUIAClasses;

type
  TfrmScheduleRequest = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlRequestInfo: TJvCaptionPanel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    lblSalesRep: TcxLabel;
    lblPart: TcxLabel;
    lblREOfficePhone: TLabel;
    lblRECellPhone: TLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    lblJobLocation: TcxLabel;
    Label10: TLabel;
    edWorkOrder: TcxTextEdit;
    edJobNum: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edJobName: TcxDBTextEdit;
    edJobLocation: TcxDBTextEdit;
    edStreetNum: TcxDBTextEdit;
    edStreetName: TcxDBTextEdit;
    edCity: TcxDBTextEdit;
    Label1: TLabel;
    Label3: TLabel;
    spSendSQLEmail: TADOStoredProc;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    datReinstate: TADODataSet;
    dsReinstate: TDataSource;
    qryRegions: TADODataSet;
    dsRegions: TDataSource;
    edtProjectSuper: TcxDBTextEdit;
    edtOfficePhone: TcxDBTextEdit;
    edtCellPhone: TcxDBTextEdit;
    edtBalanceDue: TcxDBTextEdit;
    edtRegion: TcxDBLookupComboBox;
    edtServiceDelivery: TcxDBCheckBox;
    edtServiceInstallation: TcxDBCheckBox;
    cxDBCheckBox1: TcxDBCheckBox;
    edtDeliverEnRoute: TcxDBCheckBox;
    cxDBCheckBox2: TcxDBCheckBox;
    edtDeliverReinstate: TcxDBCheckBox;
    edtRequestedDate: TcxDBDateEdit;
    edtRequestedTime: TcxDBTextEdit;
    memOtherWorkOrders: TcxDBMemo;
    edtDeliveredByDelivery: TcxDBCheckBox;
    edtDeliveredBySupervisor: TcxDBCheckBox;
    edtInstallCrew: TcxDBTextEdit;
    memDeliveryComments: TcxDBMemo;
    memInstallComments: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure SendEmail;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datReinstateNewRecord(DataSet: TDataSet);
    procedure datReinstateAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    FJobID: integer;
    FWONum: integer;
    FUserID: String;
    procedure SetJobID(const Value: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetReinstate();
    procedure SetWONum(const Value: integer);
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    sJobID, sJobNum, sPart : String;
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    property JobID: integer read FJobID write SetJobID;
    property WONum: integer read FWONum write SetWONum;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmScheduleRequest: TfrmScheduleRequest;

implementation

uses
  udmWorkOrder, ugasBinder, udmGasBinder;

{$R *.dfm}

procedure TfrmScheduleRequest.acCancelExecute(Sender: TObject);
begin
  datReinstate.Cancel;
end;

procedure TfrmScheduleRequest.acSaveExecute(Sender: TObject);
begin
  if datReinstate.State in [dsEdit, dsinsert] then datReinstate.Post;
end;

procedure TfrmScheduleRequest.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datReinstate.Active and (datReinstate.State in [dsEdit, dsinsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmScheduleRequest.datReinstateAfterPost(DataSet: TDataSet);
begin
  SendEmail;
  MessageDlg('Thank you for your Request to Schedule.' +#13+#10
                + 'Once approved, your delivery/install request will be scheduled.',
                mtInformation, [mbOK],0);
end;

procedure TfrmScheduleRequest.datReinstateNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('MainWorkOrder').AsString := IntToStr(FWONum);
  DataSet.FieldByName('Jobnum').AsInteger := qryJobInfo.FieldByName('JobNum').AsInteger;
  DataSet.FieldByName('Part').AsString := qryJobInfo.FieldByName('Part').AsString;
  DataSet.FieldByName('Job_Location').AsString := qryJobInfo.FieldByName('Job_Location').AsString;
  DataSet.FieldByName('Job_Name').AsString := qryJobInfo.FieldByName('Job_Name').AsString;
  DataSet.FieldByName('Contractor').AsString := qryJobInfo.FieldByName('Contractor').AsString;
  DataSet.FieldByName('Street_Num').AsString := qryJobInfo.FieldByName('Street_Num').AsString;
  DataSet.FieldByName('Street_Name').AsString := qryJobInfo.FieldByName('Street_Name').AsString;
  DataSet.FieldByName('ScheduleRequestBy').AsString := FUserID;
  DataSet.FieldByName('ScheduleRequestDate').AsDateTime  := Now;
  DataSet.FieldByName('Sales_Class').AsString := 'RE';
  DataSet.FieldByName('Sales_Initial').AsString := 'CS';
end;

procedure TfrmScheduleRequest.SendEmail;
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject: String;
begin
  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'New Request to Scheduler for WO # '''+edWorkOrder.Text+''' ';

  with dmgasBinder.qrySearch do
  begin
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Users ');
    Sql.Add('WHERE ((FullName = ''gilberto andrade'') or (FullName = ''Juan Osorio'') or (FullName = ''Michele Jensen'')) ');
    Open;

    while not EOF do
    begin
      sRecipients := sRecipients +dmgasBinder.qrySearch.FieldByName('email').AsString+';';
      Next;
    end;
  end;

  // body
  with slBody do
  begin
    Add('Request to Scheduler Information:'+'<br>');
    Add('<br>');
    Add('    Job # ' + edJobNum.Text+'<br>');
    Add('<br>');
    Add('    Requested Date: ' + DateToStr(datReinstate.FieldByName('Requested_Date').AsDateTime)+'<br>');
    Add('<br>');
    Add('====================================================================');
  end;  // with Body

  // attachments  NONE

  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmScheduleRequest.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc
end;

procedure TfrmScheduleRequest.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmScheduleRequest.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmScheduleRequest.SetWONum(const Value: integer);
begin
  FWONum := Value;
end;

procedure TfrmScheduleRequest.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datReinstate.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datReinstate.Post
    else
      datReinstate.Cancel;
  end;
end;

procedure TfrmScheduleRequest.FormShow(Sender: TObject);
begin
  ToolBar1.SetFocus;
  edWorkOrder.Text := IntToStr(FWONum);

  qryRegions.Close;
  qryRegions.Open;

  GetJobInfo(FJobID);
  GetReinstate();
end;

procedure TfrmScheduleRequest.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
end;

procedure TfrmScheduleRequest.GetReinstate;
begin
  datReinstate.Close;
  datReinstate.Parameters.ParamByName('ID').Value := 0;
  datReinstate.Open;
end;

end.

