unit ufrmAssignJobNumber;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, System.ImageList, Vcl.ImgList, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, Vcl.StdCtrls, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Data.DB, Data.Win.ADODB, System.UITypes,
  cxDBEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses, System.StrUtils;

type
  TfrmAssignJobNumber = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    imgLstButtonGlyphs: TImageList;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    Panel1: TPanel;
    Label1: TLabel;
    Label28: TLabel;
    cbSalesReps: TcxDBLookupComboBox;
    dsJobInfo: TDataSource;
    dsCustomTeamLog: TDataSource;
    dsSalesReps: TDataSource;
    edtJobNum: TcxDBTextEdit;
    datJobInfo: TFDQuery;
    datCustomTeamLog: TFDQuery;
    qrySalesReps: TFDQuery;
    qryNextJobNumber: TFDQuery;
    qryPriceScheduleID: TFDQuery;
    datSalesRep: TFDQuery;
    updFollowUp: TFDCommand;
    qryJobInfo: TFDQuery;
    qryRecipients: TFDQuery;
    qryContactInfo: TFDQuery;
    qryContractorInfo: TFDQuery;
    spSendSQLEmail: TFDStoredProc;
    procedure cbSalesRepsPropertiesChange(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datJobInfoAfterOpen(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    { Private declarations }
    procedure GetJobInfo(const aJobID: integer);
    procedure GetCustomTeamLogData(const aJobID: integer);
    procedure GetLookupData;
    procedure SetJobID(const Value: integer);
    procedure SetUserID(const Value: String);
    function GetNextJobNumber(const aSalesRep: String;
      const aDontCare: boolean): integer;
    function GetPriceScheduleID(): integer;
    procedure SaveData;
    procedure EmailSalesRep;
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmAssignJobNumber: TfrmAssignJobNumber;

implementation

{$R *.dfm}

uses udmFrontDesk, udmGASBinder, ufrmShowEmailInfo;

procedure TfrmAssignJobNumber.acCancelExecute(Sender: TObject);
begin
  datCustomTeamLog.Cancel;
  datJobInfo.Cancel;
end;

procedure TfrmAssignJobNumber.acSaveExecute(Sender: TObject);
begin
  if (MessageBox(0, PChar('Assign New Job #?'), PChar(''), MB_YESNO) = idYes) then
  begin
    SaveData;
    EmailSalesRep;
  end;
end;

procedure TfrmAssignJobNumber.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert])) or
    (datCustomTeamLog.Active and (datCustomTeamLog.State in [dsEdit, dsInsert])));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAssignJobNumber.cbSalesRepsPropertiesChange(Sender: TObject);
begin
  if datJobInfo.State in [dsEdit] then
  begin
    datJobInfo.FieldByName('JobNum').AsInteger := GetNextJobNumber(cbSalesReps.Text, True);
  end;
end;

procedure TfrmAssignJobNumber.datJobInfoAfterOpen(DataSet: TDataSet);
begin
  DataSet.Edit;
  DataSet.FieldByName('JobNum').AsInteger := GetNextJobNumber(DataSet.FieldByName('Sales_Initial').AsString, True);
end;

procedure TfrmAssignJobNumber.datJobInfoBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('PriceScheduleID').AsInteger := GetPriceScheduleID();
end;

procedure TfrmAssignJobNumber.EmailSalesRep;
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject : String;
begin
  Screen.Cursor := crSQLWait;
  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;

  // Find email address of Sales Team
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryRecipients.Close;
  qryRecipients.ParamByName('SalesRep').Value := cbSalesReps.Text;
  qryRecipients.Open;
  while not qryRecipients.eof do
  begin
    sRecipients := sRecipients + qryRecipients.FieldByName('email').AsString+';';
    qryRecipients.Next;
  end;
  qryRecipients.Close;

  // Get Contractor Info
  qryContractorInfo.Close;
  qryContractorInfo.ParamByName('ContractorID').AsInteger := qryJobInfo.FieldByName('ContractorID').AsInteger;
  qryContractorInfo.Open;

  // Get Contact Info
  qryContactInfo.Close;
  qryContactInfo.ParamByName('ContactID').AsInteger := StrToIntDef(qryJobInfo.FieldByName('Role_Contractor').AsString,-1);
  qryContactInfo.Open;

  sSubject := 'New Bid -Job # ' + qryJobInfo.FieldByName('JobNum').AsString;
  // body
  with slBody do
  begin
    Add('Job Site Information:');
    Add('<br><table>');
    Add('<tr><td>Job # </td>' + '<td>'+qryJobInfo.FieldByName('JobNum').AsString+'</td></tr>');
    Add('<tr><td>Sales Rep: </td>' + '<td>'+qryJobInfo.FieldByName('Sales_initial').AsString+'</td></tr>');
    Add('<tr><td>Job Name: </td>' + '<td>'+qryJobInfo.FieldByName('Job_Name').AsString+'</td></tr>');
    Add('<tr><td>Street # </td>' + '<td>'+qryJobInfo.FieldByName('Street_Num').AsString+'</td></tr>');
    Add('<tr><td>Apt/Lot/PO Box# </td>' + '<td>'+qryJobInfo.FieldByName('SuitePOBox').AsString+'</td></tr>');
    Add('<tr><td>Street Name: </td>' + '<td>'+qryJobInfo.FieldByName('Street_Name').AsString+'</td></tr>');
    Add('<tr><td>City: </td>' + '<td>'+qryJobInfo.FieldByName('Job_Location').AsString+'</td></tr>');
    Add('<tr><td>State: </td>' + '<td>'+qryJobInfo.FieldByName('State').AsString+'</td></tr>');
    Add('<tr><td>Zip: </td>' + '<td>'+qryJobInfo.FieldByName('Zip').AsString+'</td></tr>');
    Add('<tr><td><b>Bid Due Date: </td>' + '<td>'+ FormatDateTime('mm/dd/yy', qryJobInfo.FieldByName('BidDueDate').AsDateTime)+'</b></td></tr>');
    Add('<tr><td></td><td></td></tr>');
    Add('<tr><td>Owner: </td>' + '<td>'+qryContactInfo.FieldByName('Name').AsString+'</td></tr>');
    Add('<tr><td>Office: </td>' + '<td>'+qryContactInfo.FieldByName('Phone').AsString+'</td></tr>');
    Add('<tr><td>Cell: </td>' + '<td>'+qryContactInfo.FieldByName('Cell').AsString+'</td></tr>');
    Add('<tr><td>Home: </td>' + '<td>'+qryContactInfo.FieldByName('HomePhone').AsString+'</td></tr>');
    Add('<tr><td>Fax: </td>' + '<td>'+qryContactInfo.FieldByName('Fax').AsString+'</td></tr>');
    Add('<tr><td>Email: </td>' + '<td>'+qryContactInfo.FieldByName('Email').AsString+'</td></tr>');
    Add('</table>');
    Add('**************************************************************<br>');
    Add('<tr><td></td><td></td>');
    Add('Contractor Information:');
    Add('<br><table>');
    Add('<tr><td>Contractor: </td>' + '<td>'+qryContractorInfo.FieldByName('Name').AsString+'</td></tr>');
    Add('<tr><td>Owner: </td>' + '<td>'+qryContractorInfo.FieldByName('Owner').AsString+'</td></tr>');
    Add('<tr><td>Main Phone: </td>' + '<td>'+qryContractorInfo.FieldByName('Phone').AsString+'</td></tr>');
    Add('<tr><td>Street # </td>' + '<td>'+qryContractorInfo.FieldByName('Street_Number').AsString+'</td></tr>');
    Add('<tr><td>Street Name: </td>' + '<td>'+qryContractorInfo.FieldByName('Street_Name').AsString+'</td></tr>');
    Add('<tr><td>Suite/PO Box# </td>' + '<td>'+qryContractorInfo.FieldByName('Address2').AsString+'</td></tr>');
    Add('<tr><td>City: </td>' + '<td>'+qryContractorInfo.FieldByName('City').AsString+'</td></tr>');
    Add('<tr><td>State: </td>' + '<td>'+qryContractorInfo.FieldByName('State').AsString+'</td></tr>');
    Add('<tr><td>Zip: </td>' + '<td>'+qryContractorInfo.FieldByName('Zip').AsString+'</td></tr>');
    Add('<tr><td></td><td></td></tr>');
//    Add('<tr><td>Contact: </td>' + '<td>'+cbContContact.Text+'</td></tr>');
    Add('<tr><td>Phone: </td>' + '<td>'+qryContactInfo.FieldByName('Email').AsString+'</td></tr>');
    Add('<tr><td>Cell: </td>' + '<td>'+qryContactInfo.FieldByName('Cell').AsString+'</td></tr>');
    Add('<tr><td>Fax: </td>' + '<td>'+qryContactInfo.FieldByName('Fax').AsString+'</td></tr>');
    Add('<tr><td>Email: </td>' + '<td>'+qryContactInfo.FieldByName('Email').AsString+'</td></tr>');
    Add('</table>');
  end;  // with Body

  qryContractorInfo.Close;

  //attachments  NONE

  if ContainsText(dmGasBinder.sServer,'SQLPROD') then
  begin
    SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);
  end
  else
  begin
    frmShowEmailInfo := TfrmShowEmailInfo.Create(self);
    try
      frmShowEmailInfo.Recipients := sRecipients;
      frmShowEmailInfo.Subject := sSubject;
      frmShowEmailInfo.Body := slBody;
      frmShowEmailInfo.Attachments := slAttachments;
      frmShowEmailInfo.ShowModal;
    finally
      frmShowEmailInfo.Release;
    end;
  end;

  Screen.cursor := crDefault;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);

end;

procedure TfrmAssignJobNumber.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datJobInfo.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Assign Job #?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveData;
    end;
  end;
end;

procedure TfrmAssignJobNumber.FormShow(Sender: TObject);
begin
  GetJobInfo(FJobID);
  GetCustomTeamLogData(FJobID);
  GetLookupData;

  datJobInfo.Edit;
  if datJobInfo.State in [dsEdit] then
  begin
    datJobInfo.FieldByName('JobNum').AsInteger := GetNextJobNumber(cbSalesReps.Text, True);
  end;

end;

procedure TfrmAssignJobNumber.GetCustomTeamLogData(const aJobID: integer);
begin
  datCustomTeamLog.Close;
  datCustomTeamLog.ParamByName('JobID').AsInteger := aJobID;
  datCustomTeamLog.Open;
end;

procedure TfrmAssignJobNumber.GetJobInfo(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').AsInteger := aJobID;
  datJobInfo.Open;
end;

procedure TfrmAssignJobNumber.GetLookupData;
begin
  qrySalesReps.Close;
  qrySalesReps.Open;
end;

function TfrmAssignJobNumber.GetNextJobNumber(const aSalesRep: String;
  const aDontCare: boolean): integer;
begin
  Result := 0;
  qryNextJobNumber.Close;
  qryNextJobNumber.ParamByName('SalesRep').AsString := aSalesRep;
  qryNextJobNumber.ParamByName('DontCare').AsBoolean := aDontCare;
  qryNextJobNumber.Open;
  if (qryNextJobNumber.RecordCount = 1) then
    Result := qryNextJobNumber.FieldByName('NextJobNum').AsInteger;
  qryNextJobNumber.Close;
end;

function TfrmAssignJobNumber.GetPriceScheduleID: integer;
begin
  Result := 0;
  qryPriceScheduleID.Close;
  qryPriceScheduleID.Open;
  if qryPriceScheduleID.RecordCount = 1 then
    Result := qryPriceScheduleID.FieldByName('PriceScheduleID').AsInteger;
  qryPriceScheduleID.Close;
end;

procedure TfrmAssignJobNumber.SaveData;
var
  iNextJobNumber: integer;
begin
  if datCustomTeamLog.FieldByName('LeadCompleteDate').IsNull then
  begin
    MessageDlg('This lead has not been completed.', mtInformation, [mbOK], 0);
  end
  else
  begin
    iNextJobNumber := GetNextJobNumber(cbSalesReps.Text, False);
    if iNextJobNumber = -1 then
    begin
      MessageDlg('Job # already Assigned. Contact IT.', mtWarning, [mbOK], 0);
    end
    else
    if iNextJobNumber = -2 then
    begin
      MessageDlg('Job # beyond Sales Rep''s Job # range. Contact IT.', mtWarning, [mbOK], 0);
    end
    else
    begin
      if not(datJobInfo.State in [dsEdit, dsInsert]) then datJobInfo.Edit;
      datJobInfo.FieldByName('JobNum').AsInteger := iNextJobNumber;

      if not(datCustomTeamLog.State in [dsEdit, dsInsert]) then datCustomTeamLog.Edit;
      datCustomTeamLog.FieldByName('loggedin').AsDateTime := Now;
      datCustomTeamLog.FieldByName('LoggedInBy').AsString := FUserID;

      if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
      if datCustomTeamLog.State in [dsEdit, dsInsert] then datCustomTeamLog.Post;

      datSalesRep.Close;
      datSalesRep.ParamByName('SalesRep').AsString := datJobInfo.FieldByName('Sales_Initial').AsString;
      datSalesRep.Open;
      if not(datSalesRep.State in [dsEdit]) then datSalesRep.Edit;
      datSalesRep.FieldByName('LastJob').AsInteger := iNextJobNumber;
      if datSalesRep.State in [dsEdit, dsInsert] then datSalesRep.Post;

      updFollowUp.ParamByName('JobID').AsInteger := FJobID;
      updFollowUp.ParamByName('UserID').AsString := FUserID;
      updFollowUp.ParamByName('UserID').AsString := FUserID;
      updFollowUp.ParamByName('SalesRep').AsString := datJobInfo.FieldByName('Sales_Initial').AsString;
      updFollowUp.Execute();
      Close;
    end;
  end;
end;

procedure TfrmAssignJobNumber.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.UnPrepare;
  spSendSQLEmail.ParamByName('@USER').Value := FUserID;
  spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.Prepare;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmAssignJobNumber.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmAssignJobNumber.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
