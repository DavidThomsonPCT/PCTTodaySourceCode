unit ufrmNewJobLeadDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, System.Actions,
  Vcl.ActnList, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.ToolWin, System.ImageList, Vcl.ImgList, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxDBEdit, Vcl.StdCtrls, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit, Vcl.Grids, Vcl.DBGrids,
  cxCalendar, cxLabel, cxDBLabel, System.StrUtils, System.UITypes,
  cxHyperLinkEdit, cxMemo, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  FireDAC.Comp.DataSet, dxUIAClasses;

type
  TfrmNewJobLeadDEF = class(TForm)
    pnlToolBar: TPanel;
    pnlJobData: TJvCaptionPanel;
    ActionList1: TActionList;
    dsJobInfo: TDataSource;
    dsCustomTeamLog: TDataSource;
    dsCities: TDataSource;
    dsContractors: TDataSource;
    dsContact: TDataSource;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    acSave: TAction;
    acCancel: TAction;
    Label1: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    edtJobNum: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    dsProjectType: TDataSource;
    cbContractor: TcxDBLookupComboBox;
    Label9: TLabel;
    Label10: TLabel;
    edtStreetNumber: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    edtZip: TcxDBTextEdit;
    edtSuitePOBox: TcxDBTextEdit;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    cbJobLocation: TcxDBLookupComboBox;
    cbBidType: TcxDBLookupComboBox;
    cbState: TcxDBComboBox;
    Label15: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    cbLeadType: TcxDBLookupComboBox;
    cbLeadCategory: TcxDBLookupComboBox;
    cbLeadSource: TcxDBLookupComboBox;
    edtLeadProvider: TcxDBTextEdit;
    Label20: TLabel;
    edtLeadLoginDate: TcxDBDateEdit;
    Label21: TLabel;
    edtLeadLoginBy: TcxDBTextEdit;
    imgLstButtonGlyphs: TImageList;
    dsAccountManager: TDataSource;
    dsSalesReps: TDataSource;
    gbContractor: TGroupBox;
    Label22: TLabel;
    edtContAcctManager: TcxTextEdit;
    Label3: TLabel;
    edtContSalesRep: TcxTextEdit;
    gbJob: TGroupBox;
    Label23: TLabel;
    cbJobAcctManager: TcxDBLookupComboBox;
    Label2: TLabel;
    cbSalesReps: TcxDBLookupComboBox;
    dsLeadTypes: TDataSource;
    dsLeadCategories: TDataSource;
    dsLeadSources: TDataSource;
    Label5: TLabel;
    edJobFolderLink: TcxDBHyperLinkEdit;
    Label8: TLabel;
    mLead_Comments: TcxDBMemo;
    updFollowUp: TFDCommand;
    updExpected: TFDCommand;
    updSetNoBid: TFDCommand;
    qryContactName: TFDQuery;
    qryAccountManager: TFDQuery;
    qryContractorData: TFDQuery;
    qryLeadTypes: TFDQuery;
    qryLeadCategories: TFDQuery;
    qryLeadSources: TFDQuery;
    qryRecipients: TFDQuery;
    datJobInfo: TFDQuery;
    datCustomTeamLog: TFDQuery;
    qryContractors: TFDQuery;
    qryContact: TFDQuery;
    qryCities: TFDQuery;
    qryProjectType: TFDQuery;
    qryAccountManagers: TFDQuery;
    qrySalesReps: TFDQuery;
    spSendSQLEmail: TFDStoredProc;
    dsPCProjectType: TDataSource;
    qryPCProjectType: TFDQuery;
    cbPCProjectTypeID: TcxDBLookupComboBox;
    Label24: TLabel;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datJobInfoAfterPost(DataSet: TDataSet);
    procedure datCustomTeamLogBeforePost(DataSet: TDataSet);
    procedure datJobInfoNewRecord(DataSet: TDataSet);
    procedure datCustomTeamLogNewRecord(DataSet: TDataSet);
    procedure cbContractorPropertiesChange(Sender: TObject);
    procedure cbLeadCategoryExit(Sender: TObject);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure datCustomTeamLogAfterPost(DataSet: TDataSet);
    procedure cbLeadTypePropertiesChange(Sender: TObject);
    procedure cbLeadCategoryPropertiesChange(Sender: TObject);
    procedure cbLeadTypeEnter(Sender: TObject);
    procedure edtStreetNumberPropertiesChange(Sender: TObject);
    procedure edtStreetNamePropertiesChange(Sender: TObject);
    procedure edtJobNamePropertiesChange(Sender: TObject);
    procedure cbBidTypePropertiesChange(Sender: TObject);
    procedure edtLeadProviderPropertiesChange(Sender: TObject);
    procedure cbPCProjectTypeIDPropertiesChange(Sender: TObject);
  private
    { Private declarations }
    FJobID: integer;
    FUserID: String;
    FStreetNumber: String;
    FStreetName: String;
    FCity: String;
    procedure SetJobID(const Value: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetCustomTeamLogData(const aJobID: integer);
    procedure GetLookupData;
    procedure SetUserID(const Value: String);
    function GetContactName(const aContactID: integer): String;
    procedure EmailLead;
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    procedure SetStreetNumber(const Value: String);
    procedure SetCity(const Value: String);
    procedure SetStreetName(const Value: String);
    procedure GetContractorData(const aContractorName: String;
      var aAcctManagerID: integer;
      var aAcctManager, aSalesRep: String);
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
    property StreetNumber: String read FStreetNumber write SetStreetNumber;
    property StreetName: String read FStreetName write SetStreetName;
    property City: String read FCity write SetCity;
  end;

var
  frmNewJobLeadDEF: TfrmNewJobLeadDEF;

implementation

{$R *.dfm}

uses udmAccountManager, ufrmProductLines, udmGasBinder, ufrmShowEmailInfo;

procedure TfrmNewJobLeadDEF.acCancelExecute(Sender: TObject);
begin
  datJobInfo.Cancel;
  datCustomTeamLog.Cancel;
end;

procedure TfrmNewJobLeadDEF.acSaveExecute(Sender: TObject);
var
  frmProductLines : TfrmProductLines;
begin
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  if datCustomTeamLog.State in [dsEdit, dsInsert] then datCustomTeamLog.Post;

  updSetNoBid.ParamByName('ContractorID').Value := datJobInfo.FieldByName('ContractorID').AsInteger;
  updSetNoBid.ParamByName('JobID').Value := FJobID;
  updSetNoBid.Execute;

  EmailLead;

  Screen.Cursor := crSQLWait;
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := datJobInfo.FieldByName('ID').AsInteger;
    frmProductLines.UserID := FUserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.AccountManager := True;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;

  Screen.Cursor := crDefault;
  Close;
end;

procedure TfrmNewJobLeadDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert])) or
    (datCustomTeamLog.Active and (datCustomTeamLog.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmNewJobLeadDEF.cbBidTypePropertiesChange(
  Sender: TObject);
begin
  if Length((Sender AS TcxDBLookupComboBox).Text) = 0 then
    (Sender AS TcxDBLookupComboBox).Style.Color := $00B3B3FF
  else
    (Sender AS TcxDBLookupComboBox).Style.Color := clWindow;
end;

procedure TfrmNewJobLeadDEF.cbContractorPropertiesChange(
  Sender: TObject);
var
  FAcctManagerID: integer;
  FAcctManager, FSalesRep : String;
begin
  if Length(cbContractor.Text) = 0 then
    cbContractor.Style.Color := $00B3B3FF
  else
    cbContractor.Style.Color := clWindow;

  if not(datJobInfo.State in [dsEdit, dsinsert]) then datJobInfo.Edit;

  datJobInfo.FieldByName('Sales_Initial').AsString :=
    qryContractors.FieldByName('Sales_Person').AsString;

  datJobInfo.FieldByName('AccountManagerID').AsInteger :=
    qryContractors.FieldByName('AccountManagerID').AsInteger;

  GetContractorData(cbContractor.Text, FAcctManagerID, FAcctManager, FSalesRep);
  edtContAcctManager.Text := FAcctManager;
  edtContSalesRep.Text := FSalesRep;

  if not(datJobInfo.State in [dsEdit, dsInsert]) then datJobInfo.Edit;
  datJobInfo.FieldByName('AccountManagerID').AsInteger := FAcctManagerID;
  datJobInfo.FieldByName('Sales_Initial').AsString := FSalesRep;
end;

procedure TfrmNewJobLeadDEF.cbLeadCategoryExit(Sender: TObject);
begin
  if (cbLeadCategory.Text = 'Friend/Family') or (cbLeadCategory.Text = 'Other') then
    cbLeadSource.Properties.DropDownListStyle := lsEditList
  else
    cbLeadSource.Properties.DropDownListStyle := lsEditFixedList;
end;

procedure TfrmNewJobLeadDEF.cbLeadCategoryPropertiesChange(
  Sender: TObject);
begin
  if Length(cbLeadCategory.Text) = 0 then
    cbLeadCategory.Style.Color := $00B3B3FF
  else
    cbLeadCategory.Style.Color := clWindow;

  cbLeadSource.Text := '';
  qryLeadSources.Close;
  qryLeadSources.ParamByName('Category').Value := cbLeadCategory.Text;
  qryLeadSources.Open;
end;

procedure TfrmNewJobLeadDEF.cbLeadTypeEnter(Sender: TObject);
begin
  qryLeadCategories.Filter := 'Type = '+QuotedStr(cbLeadType.Text);
end;

procedure TfrmNewJobLeadDEF.cbLeadTypePropertiesChange(
  Sender: TObject);
begin
  if Length(cbLeadType.Text) = 0 then
    cbLeadType.Style.Color := $00B3B3FF
  else
    cbLeadType.Style.Color := clWindow;

  cbLeadSource.Text := '';
  qryLeadCategories.Close;
  qryLeadCategories.ParamByName('TypeName').Value := cbLeadType.Text;
  qryLeadCategories.Open;
end;

procedure TfrmNewJobLeadDEF.cbPCProjectTypeIDPropertiesChange(Sender: TObject);
begin
  if Length(cbPCProjectTypeID.Text) = 0 then
    edtJobName.Style.Color := $00B3B3FF
  else
    edtJobName.Style.Color := clWindow;
end;

procedure TfrmNewJobLeadDEF.datCustomTeamLogAfterPost(
  DataSet: TDataSet);
begin
  updFollowUp.ParamByName('JobID').Value := FJobID;
  updFollowUp.ParamByName('UserID').Value := FUserID;
  updFollowUp.Execute;
end;

procedure TfrmNewJobLeadDEF.datCustomTeamLogBeforePost(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('jobnum').AsInteger := FJobID;

  if (Length(DataSet.FieldByName('Street_Num').AsString) = 0) or
      (Length(DataSet.FieldByName('Street_Name').AsString) = 0) or
       (Length(DataSet.FieldByName('bidtype').AsString) = 0) or
        (Length(DataSet.FieldByName('Lead_Provider').AsString) = 0) or
         (Length(DataSet.FieldByName('Lead_Type').AsString) = 0) or
          (Length(DataSet.FieldByName('Lead_Category').AsString) = 0) or
           (Length(DataSet.FieldByName('Lead_Source').AsString) = 0) then
  begin
    MessageDlg('Please Fill out Required Fields.', mtWarning, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmNewJobLeadDEF.datCustomTeamLogNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('LeadLoginDate').AsDateTime := Now;
  DataSet.FieldByName('LeadLoginBy').AsString := FUserID;
  DataSet.FieldByName('jobnum').AsInteger := FJobID;
end;

procedure TfrmNewJobLeadDEF.datJobInfoAfterPost(DataSet: TDataSet);
begin
  FJobID := DataSet.FieldByName('ID').AsInteger;
  if not(DataSet.FieldByName('Customer_Expected_Delivery').IsNull) then
  begin
    updExpected.ParamByName('JobID').Value := FJobID;
    updExpected.ParamByName('Expected').Value := DataSet.FieldByName('Customer_Expected_Delivery').AsDateTime;
    updExpected.ParamByName('UserID').Value := FUserID;
    updExpected.Execute;
  end;
end;

procedure TfrmNewJobLeadDEF.datJobInfoBeforePost(DataSet: TDataSet);
begin
  if (Length(DataSet.FieldByName('Job_Name').AsString) = 0) or
      (Length(DataSet.FieldByName('Job_Location').AsString) = 0) or
       (DataSet.FieldByName('ContractorID').IsNull) or
        (DataSet.FieldByName('PCProjectTypeID').IsNull) then
  begin
    MessageDlg('Please Fill out Required Fields.', mtWarning, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmNewJobLeadDEF.datJobInfoNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobNum').AsInteger := 4;
  DataSet.FieldByName('Part').AsString := '';
  DataSet.FieldByName('Sales_Class').AsString := 'Cont';
end;

procedure TfrmNewJobLeadDEF.edtJobNamePropertiesChange(
  Sender: TObject);
begin
  if Length(edtJobName.Text) = 0 then
    edtJobName.Style.Color := $00B3B3FF
  else
    edtJobName.Style.Color := clWindow;
end;

procedure TfrmNewJobLeadDEF.edtLeadProviderPropertiesChange(
  Sender: TObject);
begin
  if Length(edtLeadProvider.Text) = 0 then
    edtLeadProvider.Style.Color := $00B3B3FF
  else
    edtLeadProvider.Style.Color := clWindow;
end;

procedure TfrmNewJobLeadDEF.edtStreetNamePropertiesChange(
  Sender: TObject);
begin
  if Length(edtStreetName.Text) = 0 then
    edtStreetName.Style.Color := $00B3B3FF
  else
    edtStreetName.Style.Color := clWindow;
end;

procedure TfrmNewJobLeadDEF.edtStreetNumberPropertiesChange(
  Sender: TObject);
begin
  if Length(edtStreetNumber.Text) = 0 then
    edtStreetNumber.Style.Color := $00B3B3FF
  else
    edtStreetNumber.Style.Color := clWindow;
end;

procedure TfrmNewJobLeadDEF.EmailLead;
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject : String;
  frmShowEmailInfo: TfrmShowEmailInfo;
begin
  Screen.Cursor := crSQLWait;

  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'New Lead Job # '+datJobInfo.FieldByName('JobNum').AsString;

  // Find email address of Sales Team
  qryRecipients.Open;
  while not qryRecipients.eof do
  begin
    sRecipients := sRecipients+qryRecipients.FieldByName('email').AsString+';';
    qryRecipients.Next;
  end;

  // body
  with slBody do
  begin
    Add('Lead Linked to Job Information:'+'<br>');
    Add('<br>');
    Add('         Job # ' + datJobInfo.FieldByName('JobNum').AsString+'<br>');
    Add('     Job Name: ' + datJobInfo.FieldByName('Job_Name').AsString+'<br>');
    Add(' Job Location: ' + datJobInfo.FieldByName('Job_Location').AsString+'<br>');
    Add('Sales Initial: ' + datJobInfo.FieldByName('Sales_Initial').AsString+'<br>');
    Add('<br>');
    Add('============================================================================');
//    Add('<br>');
//    Add('Lead # ' + sLeadID + ' has been closed out and linked to Job # ' + sJobNum + ' . '+'<br>');
    Add('<br>');
    Add('============================================================================');
  end;  // with Body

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

  Screen.Cursor := crDefault;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmNewJobLeadDEF.FormShow(Sender: TObject);
begin
  GetLookupData;
  GetJobInfo(FJobID);
  GetCustomTeamLogData(FJobID);

  if not(datJobInfo.State in [dsEdit, dsInsert]) then datJobInfo.Edit;
  if Length(FCity) > 0 then datJobInfo.FieldByName('Job_Location').AsString := FCity;

  if not(datCustomTeamlog.State in [dsEdit, dsInsert]) then datCustomTeamLog.Edit;
  if Length(FStreetNumber) > 0 then datCustomTeamLog.FieldByName('Street_Num').AsString := FStreetNumber;
  if Length(FStreetName) > 0 then datCustomTeamLog.FieldByName('Street_Name').AsString := FStreetName;
end;

function TfrmNewJobLeadDEF.GetContactName(
  const aContactID: integer): String;
begin
  Result := '';
  qryContactName.Close;
  qryContactName.ParamByName('ContactID').Value := aContactID;
  qryContactName.Open;
  if (qryContactName.RecordCount = 1) and (Length(qryContactName.FieldByName('Name').AsString) > 0) then
    Result :=  qryContactName.FieldByName('Name').AsString;
  qryContactName.Close;
end;

procedure TfrmNewJobLeadDEF.GetContractorData(const aContractorName: String;
  var aAcctManagerID: integer;
  var aAcctManager, aSalesRep: String);
begin
  aAcctManager := '';
  aSalesRep := '';

  qryContractorData.Close;
  qryContractorData.ParamByName('ContractorName').Value := aContractorName;
  qryContractorData.Open;
  if qryContractorData.RecordCount = 1 then
  begin
    aAcctManagerID := qryContractorData.FieldByName('AccountManagerID').Asinteger;
    aAcctManager := qryContractorData.FieldByName('UserID').AsString;
    aSalesRep := qryContractorData.FieldByName('Sales_Person').AsString;
  end;
  qryContractorData.Close;
end;

procedure TfrmNewJobLeadDEF.GetCustomTeamLogData(
  const aJobID: integer);
begin
  datCustomTeamLog.Close;
  datCustomTeamLog.ParamByName('JobID').Value := aJobID;
  datCustomTeamLog.Open;
end;

procedure TfrmNewJobLeadDEF.GetJobInfo(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').Value := aJobID;
  datJobInfo.Open;
end;

procedure TfrmNewJobLeadDEF.GetLookupData;
begin
  qryContractors.Close;
  qryContact.Close;
  qryCities.Close;
  qryLeadTypes.Close;
  qryLeadCategories.Close;
  qryLeadSources.Close;
  qryProjectType.Close;
  qryAccountManagers.Close;
  qrySalesReps.Close;
  qryPCProjectType.CLose;

  qryContractors.Open();
  qryContact.Open();
  qryCities.Open();
  qryLeadTypes.Open();
  qryLeadCategories.Open();
  qryLeadSources.Open();
  qryProjectType.Open();
  qryAccountManagers.Open();
  qrySalesReps.Open();
  qryPCProjectType.Open();
end;

procedure TfrmNewJobLeadDEF.SendSQLEmail(lstRecipients: String;
  slBody, slAttachments: TStringList; sSubject: String);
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

procedure TfrmNewJobLeadDEF.SetCity(const Value: String);
begin
  FCity := Value;
end;

procedure TfrmNewJobLeadDEF.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmNewJobLeadDEF.SetStreetName(const Value: String);
begin
  FStreetName := Value;
end;

procedure TfrmNewJobLeadDEF.SetStreetNumber(const Value: String);
begin
  FStreetNumber := Value;
end;

procedure TfrmNewJobLeadDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
