unit ufrmJobAddOn;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, StdCtrls, StrUtils,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxLookAndFeelPainters, cxButtons,
  cxGraphics, cxLookAndFeels, Vcl.AppEvnts, Data.DB, Data.Win.ADODB,
  cxCurrencyEdit, System.UITypes, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxDBEdit, Datasnap.DBClient, Datasnap.Provider, dxUIAClasses;

type
  TfrmJobAddOn = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    edPartSearch: TcxTextEdit;
    Label3: TLabel;
    btnAddon: TcxButton;
    btnSearch: TcxButton;
    edJobNumSearch: TcxCurrencyEdit;
    datNewAddOn: TADODataSet;
    qryRecipients: TADODataSet;
    qryContactInfo: TADODataSet;
    qryContractorInfo: TADODataSet;
    qryJobInfo: TADODataSet;
    spSendSQLEmail: TADOStoredProc;
    qryFindJob: TADODataSet;
    JvCaptionPanel1: TJvCaptionPanel;
    gbJobInfo: TGroupBox;
    lbljobnum: TLabel;
    lblpart: TLabel;
    lblJobOwner: TLabel;
    lblBuyer: TLabel;
    lblSalesRep: TLabel;
    lbljobname: TLabel;
    edtOwner: TcxDBTextEdit;
    edtBuyer: TcxDBTextEdit;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    gbJobSiteInfo: TGroupBox;
    lblcity: TLabel;
    lblstate: TLabel;
    lblzip: TLabel;
    lblsuitepobox: TLabel;
    lblstreetname: TLabel;
    lblstreetnum: TLabel;
    edtStreetNum: TcxDBTextEdit;
    edtCity: TcxDBTextEdit;
    edtState: TcxDBTextEdit;
    edtZip: TcxDBTextEdit;
    edtSuitePOBox: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    gbProjectInfo: TGroupBox;
    lblMarket: TLabel;
    Label20: TLabel;
    Label4: TLabel;
    lblcontractor: TLabel;
    Label7: TLabel;
    cbMarkets: TcxDBComboBox;
    cbArchitect: TcxDBLookupComboBox;
    cbDesigner: TcxDBLookupComboBox;
    cbContractor: TcxDBLookupComboBox;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    qryContractors: TADODataSet;
    dsContractors: TDataSource;
    qrySalesReps: TADODataSet;
    dsSalesReps: TDataSource;
    cbSales_Initial: TcxDBLookupComboBox;
    cbContrJobStatus: TcxDBComboBox;
    dspJobInfo: TDataSetProvider;
    cdsJobInfo: TClientDataSet;
    qryJobParts: TADODataSet;
    Label5: TLabel;
    cbPCProjectTypeID: TcxDBLookupComboBox;
    qryPCProjectType: TADODataSet;
    dsPCProjectType: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure btnAddonClick(Sender: TObject);
    procedure cbSales_InitialPropertiesChange(Sender: TObject);
  private
    { Private declarations }
    FJobID: integer;
    FNewJobID: integer;
    FJobNum: integer;
    FPart, FAddOnPart, FSplitPart, FCCPart, FRPart: String;
    FUserID: String;
    procedure EmailStaff;
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
  public
    { Public declarations }
    property NewJobID: integer read FNewJobID write FNewJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmJobAddOn: TfrmJobAddOn;

implementation

uses udmLeads, ufrmShowEmailInfo, udmGASBinder;

{$R *.dfm}

procedure TfrmJobAddOn.btnSearchClick(Sender: TObject);
var
  sNextPart : String;
begin
  FNewJobID := -1;
  qryFindJob.Close;
  qryFindJob.CommandText :=
    'SELECT ID, JobNum FROM PCJobData WHERE JobNum = ' +IntToStr(ROUND(edJobNumSearch.Value));
  qryFindJob.Open;
  if qryFindJob.RecordCount = 0 then
  begin
    MessageDlg('Unable to find Job# '+edJobNumSearch.Text+'.'+#13+#10+
               'Please check the Job# and try again.'+#13+#10+#13+#10+
               'For further assistance, '+#13+#10+'you can speak to our Sales Support Team.', mtInformation, [mbOK], 0);
  end
  else
  begin
    FJobID := qryFindJob.FieldByName('ID').AsInteger;
    qryFindJob.Close;
    qryFindJob.CommandText :=
      'SELECT TOP(1) ID, Part '+
      'FROM PCJobData '+
      'WHERE JobNum = '+IntToStr(ROUND(edJobNumSearch.Value))+
      ' AND (Sales_Class = ''Add'') '+
      ' AND (Sales_Class <> ''CC'') '+
      'ORDER BY ID DESC';
    qryFindJob.Open;

    qryContractors.Close;
    qryContractors.Open;
    qrySalesReps.Close;
    qrySalesReps.Open;

    cdsJobInfo.Close;
    datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
    cdsJobInfo.Open;

    qryJobParts.Close;
    qryJobParts.Parameters.ParamByName('JobID').Value := FJobID;
    qryJobParts.Open;
    if qryJobParts.RecordCount = 1 then
    begin
      FPart := qryJobParts.FieldByName('CalcPart').AsString;
      FAddOnPart := qryJobParts.FieldByName('AddOnPart').AsString;
      FSplitPart := qryJobParts.FieldByName('SplitPart').AsString;
      FCCPart := qryJobParts.FieldByName('CCPart').AsString;
      FRPart := qryJobParts.FieldByName('RPart').AsString;
    end;
    qryJobParts.Close;

    sNextPart := FPart;
    edPartSearch.Text := sNextPart;

    qryFindJob.Close;
    FJobNum := Round(edJobNumSearch.Value);
    FPart := sNextPart
  end;
end;

procedure TfrmJobAddOn.cbSales_InitialPropertiesChange(Sender: TObject);
begin
  if ((cbSales_Initial.Text <> 'PD')
      and ((cbPCProjectTypeID.Text = 'Production Job') or (cbPCProjectTypeID.Text = 'Project'))) then
    btnAddon.Enabled := False
  else
    btnAddon.Enabled := True;
end;

procedure TfrmJobAddOn.EmailStaff;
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
  qryJobInfo.Parameters.ParamByName('JobID').Value := FNewJobID;
  qryJobInfo.Open;
  if qryJobInfo.RecordCount = 0 then
  begin
    if ContainsText(dmGasBinder.sServer,'SQLPROD') then
    begin
      spSendSQLEmail.Parameters.ParamByName('@USER').Value := FUserID;
      spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := 'Missing NewJobID';
      spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := 'SQLDEV03@PrecisionCabinets.com';
      spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := 'From frmJobAddOn';
      spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := '';
      spSendSQLEmail.ExecProc;
    end;
    exit;
  end;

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

  sSubject := 'New Job # '+qryJobInfo.FieldByName('JobNum').AsString+'-'+qryJobInfo.FieldByName('Part').AsString+' Requested';
  // body
  with slBody do
  begin
    Add('Job Site Information:');
    Add('<br><table>');
    Add('<tr><td>Job # </td>' + '<td>'+qryJobInfo.FieldByName('JobNum').AsString+'-'+qryJobInfo.FieldByName('Part').AsString+'</td></tr>');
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

procedure TfrmJobAddOn.btnAddonClick(Sender: TObject);
begin
  if cdsJobInfo.State in [dsEdit, dsinsert] then cdsJobInfo.Post;

  datNewAddOn.Close;
  datNewAddOn.Parameters.ParamByName('JobID').Value := FJobID;
  datNewAddOn.Parameters.ParamByName('JobNum').Value := FJobNum;
  datNewAddOn.Parameters.ParamByName('Part').Value := FPart;
//  datNewAddOn.Parameters.ParamByName('AddOnPart').Value := FAddOnPart;
//  datNewAddOn.Parameters.ParamByName('SplitPart').Value := FSplitPart;
//  datNewAddOn.Parameters.ParamByName('CCPart').Value := FCCPart;
//  datNewAddOn.Parameters.ParamByName('RPart').Value := FRPart;
  datNewAddOn.Parameters.ParamByName('UserID').Value := FUserID;

  datNewAddOn.Parameters.ParamByName('SalesRep').Value := cdsJobInfo.FieldByName('Sales_Initial').AsString;
  datNewAddOn.Parameters.ParamByName('ContractorID').Value := cdsJobInfo.FieldByName('ContractorID').AsInteger;
  datNewAddOn.Parameters.ParamByName('ArchitectID').Value := cdsJobInfo.FieldByName('ArchitectID').AsInteger;
  datNewAddOn.Parameters.ParamByName('DesignerID').Value := cdsJobInfo.FieldByName('DesignerID').AsInteger;
  datNewAddOn.Parameters.ParamByName('JobStatus').Value := cdsJobInfo.FieldByName('CustomerJobStatus').AsString;
  datNewAddOn.Parameters.ParamByName('JobName').Value := cdsJobInfo.FieldByName('Job_Name').AsString;
  datNewAddOn.Parameters.ParamByName('ProjectID').Value := cdsJobInfo.FieldByName('ProjectID').AsInteger;
  datNewAddOn.Parameters.ParamByName('PCProjectTypeID').Value := cdsJobInfo.FieldByName('PCProjectTypeID').AsInteger;

  datNewAddOn.Open;
  if datNewAddOn.RecordCount = 1 then
    FNewJobID := datNewAddOn.FieldByName('NewJobID').AsInteger;
  datNewAddOn.Close;

  EmailStaff;

//  cmdNewAddOn.Parameters.ParamByName('JobID').Value := FJobID;
//  cmdNewAddOn.Parameters.ParamByName('JobNum').Value := FJobNum;
//  cmdNewAddOn.Parameters.ParamByName('Part').Value := FPart;
//  cmdNewAddOn.Parameters.ParamByName('UserID').Value := FUserID;
//  cmdNewAddOn.Execute;
//  FNewJobID := cmdNewAddOn.Parameters.ParamByName('NewJobID').Value

  cdsJobInfo.Close;
  Close;
end;

procedure TfrmJobAddOn.FormShow(Sender: TObject);
begin
  FNewJobID := -1;
  edJobNumSearch.SetFocus;

  qryPCProjectType.Close;
  qryPCProjectType.Open;
end;

procedure TfrmJobAddOn.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := FUserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

end.




