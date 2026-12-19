unit ufrmNewJobProjectDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.ToolWin, System.ImageList, Vcl.ImgList, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxDBEdit, Vcl.StdCtrls, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit, Vcl.Grids, Vcl.DBGrids,
  cxCalendar, cxLabel, cxDBLabel, System.StrUtils, System.UITypes,
  cxHyperLinkEdit, dxUIAClasses;

type
  TfrmNewJobProjectDEF = class(TForm)
    pnlToolBar: TPanel;
    pnlJobData: TJvCaptionPanel;
    ActionList1: TActionList;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    datCustomTeamLog: TADODataSet;
    dsCustomTeamLog: TDataSource;
    qryCities: TADODataSet;
    dsCities: TDataSource;
    qryContractors: TADODataSet;
    dsContractors: TDataSource;
    qryContact: TADODataSet;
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
    qryProjectType: TADODataSet;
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
    qryAccountManagers: TADODataSet;
    dsAccountManager: TDataSource;
    qryContactName: TADODataSet;
    qryAccountManager: TADODataSet;
    updExpected: TADOCommand;
    updFollowUp: TADOCommand;
    spSendSQLEmail: TADOStoredProc;
    qryRecipients: TADODataSet;
    qrySalesReps: TADODataSet;
    dsSalesReps: TDataSource;
    qryContractorData: TADODataSet;
    gbContractor: TGroupBox;
    Label22: TLabel;
    edtContAcctManager: TcxTextEdit;
    Label3: TLabel;
    edtContSalesRep: TcxTextEdit;
    gbJob: TGroupBox;
    Label23: TLabel;
    cbJobAcctManager: TcxDBLookupComboBox;
    Label2: TLabel;
    cbSalesReps2: TcxDBLookupComboBox;
    qryLeadTypes: TADODataSet;
    qryLeadCategories: TADODataSet;
    qryLeadSources: TADODataSet;
    dsLeadTypes: TDataSource;
    dsLeadCategories: TDataSource;
    dsLeadSources: TDataSource;
    Label5: TLabel;
    edJobFolderLink: TcxDBHyperLinkEdit;
    Label28: TLabel;
    cbSalesReps1: TcxDBLookupComboBox;
    qryNextJobNumber: TADODataSet;
    datSalesRep: TADODataSet;
    qryJobInfo: TADODataSet;
    qryContactInfo: TADODataSet;
    qryContractorInfo: TADODataSet;
    ToolButton3: TToolButton;
    btnAdmin: TToolButton;
    updSetNoBid: TADOCommand;
    Label8: TLabel;
    dsProjects: TDataSource;
    cbProjectID: TcxDBLookupComboBox;
    qryProjects: TADODataSet;
    Label24: TLabel;
    cbPCProjectTypeID: TcxDBLookupComboBox;
    dsPCProjectType: TDataSource;
    qryPCProjectType: TADODataSet;
    cmdNewProject: TADOCommand;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datJobInfoAfterPost(DataSet: TDataSet);
    procedure datCustomTeamLogBeforePost(DataSet: TDataSet);
    procedure datJobInfoNewRecord(DataSet: TDataSet);
    procedure datCustomTeamLogNewRecord(DataSet: TDataSet);
    procedure cbLeadCategoryExit(Sender: TObject);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure cbLeadTypePropertiesChange(Sender: TObject);
    procedure cbLeadCategoryPropertiesChange(Sender: TObject);
    procedure cbLeadTypeEnter(Sender: TObject);
    procedure edtJobNamePropertiesChange(Sender: TObject);
    procedure cbBidTypePropertiesChange(Sender: TObject);
    procedure edtLeadProviderPropertiesChange(Sender: TObject);
    procedure cbSalesReps1PropertiesChange(Sender: TObject);
    procedure cbContractorPropertiesCloseUp(Sender: TObject);
    procedure cbProjectIDPropertiesCloseUp(Sender: TObject);
    procedure cbPCProjectTypeIDPropertiesChange(Sender: TObject);
  private
    { Private declarations }
    FJobID: integer;
    FUserID: String;
    FStreetNumber: String;
    FStreetName: String;
    FCity: String;
    FCabSalesRep: String;
    FIsAdmin: boolean;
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
    function GetNextJobNumber(const aSalesRep: String;
      const aDontCare: boolean): integer;
    procedure EmailNewJob;
    function SaveData(): boolean;
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
    property StreetNumber: String read FStreetNumber write SetStreetNumber;
    property StreetName: String read FStreetName write SetStreetName;
    property City: String read FCity write SetCity;
    property CabSalesRep: String read FCabSalesRep write FCabSalesRep;
    property IsAdmin: boolean read FIsAdmin write FIsAdmin;
  end;

var
  frmNewJobProjectDEF: TfrmNewJobProjectDEF;

implementation

{$R *.dfm}

uses udmLeads, ufrmProductLines, udmGasBinder, ufrmShowEmailInfo, ufrmProjectSetup;

procedure TfrmNewJobProjectDEF.acCancelExecute(Sender: TObject);
begin
  datJobInfo.Cancel;
  datCustomTeamLog.Cancel;
  Close;
end;

procedure TfrmNewJobProjectDEF.acSaveExecute(Sender: TObject);
var
  frmProductLines : TfrmProductLines;
begin
  if Length(cbSalesReps1.Text) = 0 then
  begin
    MessageDlg('Please select a Sales Rep.', mtError, [mbOK], 0);
    Exit;
  end;

  if SaveData then
  begin
    if (datJobInfo.FieldByName('PCProjectTypeID').AsInteger <> 1) then EmailNewJob;

    Screen.Cursor := crSQLWait;
    frmProductLines := TfrmProductLines.Create(Self);
    try
      frmProductLines.JobID := datJobInfo.FieldByName('ID').AsInteger;
      frmProductLines.UserID := FUserID;
      frmProductLines.ShowCabinets := True;
      frmProductLines.ShowAppliance := False;
      frmProductLines.ShowCounterTop := False;
      frmProductLines.ShowFloor := False;
      frmProductLines.ShowDesign := False;
      frmProductLines.ShowWindow := False;
      frmProductLines.AccountManager := False;
      frmProductLines.ShowModal;
    finally
      frmProductLines.Release;
    end;
    Screen.Cursor := crDefault;
    Close;
  end;
end;

procedure TfrmNewJobProjectDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert])) or
    (datCustomTeamLog.Active and (datCustomTeamLog.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmNewJobProjectDEF.cbBidTypePropertiesChange(
  Sender: TObject);
begin
  if Length((Sender AS TcxDBLookupComboBox).Text) = 0 then
    (Sender AS TcxDBLookupComboBox).Style.Color := $00B3B3FF
  else
    (Sender AS TcxDBLookupComboBox).Style.Color := clWindow;
end;

procedure TfrmNewJobProjectDEF.cbContractorPropertiesCloseUp(Sender: TObject);
var
  FAcctManagerID: integer;
  FAcctManager, FSalesRep : String;
begin
  if Length(cbContractor.Text) = 0 then
    cbContractor.Style.Color := $00B3B3FF
  else
    cbContractor.Style.Color := clWindow;

  if not(datJobInfo.State in [dsEdit, dsinsert]) then datJobInfo.Edit;

  datJobInfo.FieldByName('AccountManagerID').AsInteger :=
    qryContractors.FieldByName('AccountManagerID').AsInteger;

  GetContractorData(cbContractor.Text, FAcctManagerID, FAcctManager, FSalesRep);
  edtContAcctManager.Text := FAcctManager;
  edtContSalesRep.Text := FSalesRep;

  if not(datJobInfo.State in [dsEdit, dsInsert]) then datJobInfo.Edit;
  datJobInfo.FieldByName('AccountManagerID').AsInteger := FAcctManagerID;

  qryProjects.Close;
  qryProjects.Parameters.ParamByName('Contractor').Value := cbContractor.Text;
  qryProjects.Open;
end;

procedure TfrmNewJobProjectDEF.cbLeadCategoryExit(Sender: TObject);
begin
  if (cbLeadCategory.Text = 'Friend/Family') or (cbLeadCategory.Text = 'Other') then
    cbLeadSource.Properties.DropDownListStyle := lsEditList
  else
    cbLeadSource.Properties.DropDownListStyle := lsEditFixedList;
end;

procedure TfrmNewJobProjectDEF.cbLeadCategoryPropertiesChange(
  Sender: TObject);
begin
  if Length(cbLeadCategory.Text) = 0 then
    cbLeadCategory.Style.Color := $00B3B3FF
  else
    cbLeadCategory.Style.Color := clWindow;

  cbLeadSource.Text := '';
  qryLeadSources.Close;
  qryLeadSources.Parameters.ParamByName('Category').Value := cbLeadCategory.Text;
  qryLeadSources.Open;
end;

procedure TfrmNewJobProjectDEF.cbLeadTypeEnter(Sender: TObject);
begin
  qryLeadCategories.Filter := 'Type = '+QuotedStr(cbLeadType.Text);
end;

procedure TfrmNewJobProjectDEF.cbLeadTypePropertiesChange(
  Sender: TObject);
begin
  if Length(cbLeadType.Text) = 0 then
    cbLeadType.Style.Color := $00B3B3FF
  else
    cbLeadType.Style.Color := clWindow;

  cbLeadSource.Text := '';
  qryLeadCategories.Close;
  qryLeadCategories.Parameters.ParamByName('TypeName').Value := cbLeadType.Text;
  qryLeadCategories.Open;
end;

procedure TfrmNewJobProjectDEF.cbPCProjectTypeIDPropertiesChange(Sender: TObject);
begin
  if Length(cbPCProjectTypeID.Text) = 0 then
    edtJobName.Style.Color := $00B3B3FF
  else
    edtJobName.Style.Color := clWindow;
end;

procedure TfrmNewJobProjectDEF.cbProjectIDPropertiesCloseUp(Sender: TObject);
var
  frmProjectSetup: TfrmProjectSetup;
begin
  if ContainsText(cbProjectID.Text, 'Add New Project') then
  begin
    Screen.Cursor := crHourGlass;
    frmProjectSetup := TfrmProjectSetup.Create(Self);
    try
      frmProjectSetup.UserID := FUserID;
      frmProjectSetup.ShowModal;
    finally
      frmProjectSetup.Release;
      Screen.Cursor := crDefault;
    end;
    qryProjects.Close;
    qryProjects.Open;
  end;
end;

procedure TfrmNewJobProjectDEF.cbSalesReps1PropertiesChange(Sender: TObject);
begin
  if Length(cbSalesReps1.Text) = 0 then exit;

  if not(datJobInfo.State in [dsEdit]) then datJobInfo.Edit;
  begin
    datJobInfo.FieldByName('JobNum').AsInteger := GetNextJobNumber(cbSalesReps1.Text, True);
  end;
end;

procedure TfrmNewJobProjectDEF.datCustomTeamLogBeforePost(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('jobnum').AsInteger := FJobID;

//  if (Length(DataSet.FieldByName('Street_Num').AsString) = 0) or
//      (Length(DataSet.FieldByName('Street_Name').AsString) = 0) or
    if (Length(DataSet.FieldByName('bidtype').AsString) = 0) or
        (Length(DataSet.FieldByName('Lead_Provider').AsString) = 0) or
         (Length(DataSet.FieldByName('Lead_Type').AsString) = 0) or
          (Length(DataSet.FieldByName('Lead_Category').AsString) = 0) or
           (Length(DataSet.FieldByName('Lead_Source').AsString) = 0) then
  begin
    MessageDlg('Please Fill out Required Fields.', mtWarning, [mbOK], 0);
    Abort;
  end;
  DataSet.FieldByName('LoggedIn').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
end;

procedure TfrmNewJobProjectDEF.datCustomTeamLogNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedIn').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('jobnum').AsInteger := FJobID;
end;

procedure TfrmNewJobProjectDEF.datJobInfoAfterPost(DataSet: TDataSet);
begin
  FJobID := DataSet.FieldByName('ID').AsInteger;
  if not(DataSet.FieldByName('Customer_Expected_Delivery').IsNull) then
  begin
    updExpected.Parameters.ParamByName('JobID').Value := FJobID;
    updExpected.Parameters.ParamByName('Expected').Value := DataSet.FieldByName('Customer_Expected_Delivery').AsDateTime;
    updExpected.Parameters.ParamByName('UserID').Value := FUserID;
    updExpected.Execute;
  end;
end;

procedure TfrmNewJobProjectDEF.datJobInfoBeforePost(DataSet: TDataSet);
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

procedure TfrmNewJobProjectDEF.datJobInfoNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Part').AsString := '';
  DataSet.FieldByName('Sales_Class').AsString := 'Cont';
end;

procedure TfrmNewJobProjectDEF.edtJobNamePropertiesChange(
  Sender: TObject);
begin
  if Length(edtJobName.Text) = 0 then
    edtJobName.Style.Color := $00B3B3FF
  else
    edtJobName.Style.Color := clWindow;
end;

procedure TfrmNewJobProjectDEF.edtLeadProviderPropertiesChange(
  Sender: TObject);
begin
  if Length(edtLeadProvider.Text) = 0 then
    edtLeadProvider.Style.Color := $00B3B3FF
  else
    edtLeadProvider.Style.Color := clWindow;
end;

procedure TfrmNewJobProjectDEF.EmailLead;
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

procedure TfrmNewJobProjectDEF.EmailNewJob;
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
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryRecipients.Close;
  qryRecipients.Parameters.ParamByName('UserID').Value := FUserID;
  qryRecipients.Open;
  while not qryRecipients.eof do
  begin
    sRecipients := sRecipients + qryRecipients.FieldByName('email').AsString+';';
    qryRecipients.Next;
  end;
  qryRecipients.Close;

  // Get Contractor Info
  qryContractorInfo.Close;
  qryContractorInfo.Parameters.ParamByName('ContractorID').Value := qryJobInfo.FieldByName('ContractorID').AsInteger;
  qryContractorInfo.Open;

  // Get Contact Info
  qryContactInfo.Close;
  qryContactInfo.parameters.ParamByName('ContactID').Value := StrToIntDef(qryJobInfo.FieldByName('Role_Contractor').AsString,-1);
  qryContactInfo.Open;

  sSubject := 'New Job # ' + qryJobInfo.FieldByName('JobNum').AsString + ' Requested'  ;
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

    Add('============================================================================<br>');
    Add('Sales Support staff has been notified of your new Job # Request and will be following up with you shortly. '+'<br>');
    Add('<br>');
    Add('Thank you for your patience. '+'<br>');
//    if cbNoManila.Checked = True then Add('No Manila Folder Needed.'+'<br>');
    Add('============================================================================');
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

procedure TfrmNewJobProjectDEF.FormShow(Sender: TObject);
begin
  GetLookupData;
  GetJobInfo(FJobID);
  GetCustomTeamLogData(FJobID);

  if not(datJobInfo.State in [dsEdit, dsInsert]) then datJobInfo.Edit;
  if Length(FCity) > 0 then datJobInfo.FieldByName('Job_Location').AsString := FCity;

  if not(datCustomTeamlog.State in [dsEdit, dsInsert]) then datCustomTeamLog.Edit;
  if Length(FStreetNumber) > 0 then datCustomTeamLog.FieldByName('Street_Num').AsString := FStreetNumber;
  if Length(FStreetName) > 0 then datCustomTeamLog.FieldByName('Street_Name').AsString := FStreetName;

  if not(datJobInfo.State in [dsEdit, dsInsert]) then datJobInfo.Edit;
  datJobInfo.FieldByName('Sales_Initial').AsString := FCabSalesRep;
  datJobInfo.FieldByName('PCProjectTypeID').AsInteger := 1;
  datCustomTeamLog.FieldByName('bidtype').AsString := 'Production';
end;

function TfrmNewJobProjectDEF.GetContactName(
  const aContactID: integer): String;
begin
  Result := '';
  qryContactName.Close;
  qryContactName.Parameters.ParamByName('ContactID').Value := aContactID;
  qryContactName.Open;
  if (qryContactName.RecordCount = 1) and (Length(qryContactName.FieldByName('Name').AsString) > 0) then
    Result :=  qryContactName.FieldByName('Name').AsString;
  qryContactName.Close;
end;

procedure TfrmNewJobProjectDEF.GetContractorData(const aContractorName: String;
  var aAcctManagerID: integer;
  var aAcctManager, aSalesRep: String);
begin
  aAcctManager := '';
  aSalesRep := '';

  qryContractorData.Close;
  qryContractorData.Parameters.ParamByName('ContractorName').Value := aContractorName;
  qryContractorData.Open;
  if qryContractorData.RecordCount = 1 then
  begin
    aAcctManagerID := qryContractorData.FieldByName('AccountManagerID').Asinteger;
    aAcctManager := qryContractorData.FieldByName('UserID').AsString;
    aSalesRep := qryContractorData.FieldByName('Sales_Person').AsString;
  end;
  qryContractorData.Close;
end;

procedure TfrmNewJobProjectDEF.GetCustomTeamLogData(
  const aJobID: integer);
begin
  datCustomTeamLog.Close;
  datCustomTeamLog.Parameters.ParamByName('JobID').Value := aJobID;
  datCustomTeamLog.Open;
end;

procedure TfrmNewJobProjectDEF.GetJobInfo(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  datJobInfo.Open;
end;

procedure TfrmNewJobProjectDEF.GetLookupData;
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
  qryPCProjectType.Close;

  qryContractors.Open;
  qryContact.Open;
  qryCities.Open;
  qryLeadTypes.Open;
  qryLeadCategories.Open;
  qryLeadSources.Open;
  qryProjectType.Open;
  qryAccountManagers.Open;
  qrySalesReps.Open;
  qryPCProjectType.Open;
end;

function TfrmNewJobProjectDEF.GetNextJobNumber(const aSalesRep: String;
  const aDontCare: boolean): integer;
begin
  Result := 0;
  qryNextJobNumber.Close;
  qryNextJobNumber.Parameters.ParamByName('SalesRep').Value := aSalesRep;
  qryNextJobNumber.Parameters.ParamByName('DontCare').Value := aDontCare;
  qryNextJobNumber.Open;
  if (qryNextJobNumber.RecordCount = 1) then
    Result := qryNextJobNumber.FieldByName('NextJobNum').AsInteger;
  qryNextJobNumber.Close;
end;

function TfrmNewJobProjectDEF.SaveData(): Boolean;
var
  iNextJobNumber: integer;
begin
  Result := True;
  iNextJobNumber := GetNextJobNumber(cbSalesReps1.Text, False);
  if iNextJobNumber = -1 then
  begin
    MessageDlg('Job # already Assigned. Contact IT.', mtWarning, [mbOK], 0);
    Result := False;
  end
  else
  if iNextJobNumber = -2 then
  begin
    MessageDlg('Job # beyond Sales Rep''s Job # range. Contact IT.', mtWarning, [mbOK], 0);
    Result := False;
  end
//  else
//  if (cbSalesReps1.Text = 'PD') and
//      (Length(cbProjectID.Text) = 0) and
//       not(ContainsText(cbProjectID.Text, 'Add New Project')) then
//  begin
//    MessageDlg('Please select a Project Name.', mtWarning, [mbOK], 0);
//    Result := False;
//  end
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
    datSalesRep.Parameters.ParamByName('SalesRep').Value := datJobInfo.FieldByName('Sales_Initial').AsString;
    datSalesRep.Open;
    if not(datSalesRep.State in [dsEdit]) then datSalesRep.Edit;
    datSalesRep.FieldByName('LastJob').AsInteger := iNextJobNumber;
    if datSalesRep.State in [dsEdit, dsInsert] then datSalesRep.Post;

    updFollowUp.Parameters.ParamByName('JobID').Value := FJobID;
    updFollowUp.Parameters.ParamByName('UserID').Value := FUserID;
    updFollowUp.Execute;

    updSetNoBid.Parameters.ParamByName('ContractorID').Value := datJobInfo.FieldByName('ContractorID').AsInteger;
    updSetNoBid.Parameters.ParamByName('JobID').Value := FJobID;
    updSetNoBid.Execute;

    cmdNewProject.Parameters.ParamByName('JobID').Value := FJobID;
    cmdNewProject.Execute;
    Close;
  end;
end;

procedure TfrmNewJobProjectDEF.SendSQLEmail(lstRecipients: String;
  slBody, slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := FUserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmNewJobProjectDEF.SetCity(const Value: String);
begin
  FCity := Value;
end;

procedure TfrmNewJobProjectDEF.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmNewJobProjectDEF.SetStreetName(const Value: String);
begin
  FStreetName := Value;
end;

procedure TfrmNewJobProjectDEF.SetStreetNumber(const Value: String);
begin
  FStreetNumber := Value;
end;

procedure TfrmNewJobProjectDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.




