unit ufrmJobContactDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxGraphics,
  cxLookAndFeelPainters, cxMemo, cxDBEdit, cxGroupBox, cxRadioGroup,
  cxDropDownEdit, cxCalendar, cxHyperLinkEdit, cxCheckBox, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit, cxControls, cxContainer,
  cxEdit, cxTextEdit, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  PCTPageSetup, PCTPrintPreview, PCTPrint, ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPSContainerLnk, DB, cxLookAndFeels,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, cxClasses, dxPScxExtDBEditorLnks, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts, System.Actions, Vcl.ActnList, Data.Win.ADODB;

type
  TfrmJobContactDEF = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    tbSeparator1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    pnlContactData: TJvCaptionPanel;
    gbCompanyData: TGroupBox;
    gbContactMailingAddress: TGroupBox;
    lblContactStreetNum: TLabel;
    lblContactStreetName: TLabel;
    lblSuitePOBox: TLabel;
    lblContactCity: TLabel;
    lblContactState: TLabel;
    lblContactZip: TLabel;
    edContactStreet_Number: TcxDBTextEdit;
    edContactStreet_Name: TcxDBTextEdit;
    edContactAddress2: TcxDBTextEdit;
    cbContactState: TcxDBComboBox;
    edContactZip: TcxDBTextEdit;
    cbContactCity: TcxDBLookupComboBox;
    cbContactPrimary: TcxDBCheckBox;
    GroupBox3: TGroupBox;
    lblEmail: TLabel;
    lblEmail2: TLabel;
    lblLinkedIn: TLabel;
    lblUnsubscribePrimaryEmail: TLabel;
    lblUnsubscribeAlternateEmail: TLabel;
    edEmail: TcxDBHyperLinkEdit;
    edEmail2: TcxDBHyperLinkEdit;
    edLinkedIn: TcxDBHyperLinkEdit;
    cbUnsubscribePrimaryEmail: TcxDBDateEdit;
    cbUnsubscribeAlternateEmail: TcxDBDateEdit;
    gbPhoneInformation: TGroupBox;
    lblOfficePhoneExt: TLabel;
    lblType: TLabel;
    Label1: TLabel;
    rgPrimaryContact: TcxDBRadioGroup;
    edFaxPhone: TcxDBMaskEdit;
    edOfficePhone: TcxDBMaskEdit;
    edCellPhone: TcxDBMaskEdit;
    edPhoneExt: TcxDBMaskEdit;
    edHomePhone: TcxDBMaskEdit;
    edOtherPhone: TcxDBMaskEdit;
    cbBestContactTime: TcxDBComboBox;
    cbOtherType: TcxDBComboBox;
    gbContactInformation: TGroupBox;
    lblContactSalutation: TLabel;
    lblContactFirstName: TLabel;
    lblContactLastName: TLabel;
    lblContactTitle: TLabel;
    lblGeneralComments: TLabel;
    edContactFirstName: TcxDBTextEdit;
    edContactLastName: TcxDBTextEdit;
    memoComments: TcxDBMemo;
    cbSalutation: TcxDBComboBox;
    cbContactTitle: TcxDBComboBox;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    datContact: TADODataSet;
    qryCities: TADODataSet;
    dsContact: TDataSource;
    dsCities: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    updJob: TADOCommand;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datContactNewRecord(DataSet: TDataSet);
    procedure datContactBeforePost(DataSet: TDataSet);
    procedure datContactAfterInsert(DataSet: TDataSet);
  private
    FContractorID: integer;
    FContactID: integer;
    FLeadID: integer;
    FContactType: String;
    FCaller: String;
    FContractorName: String;
    FJobID: integer;
    FAction: String;
    procedure SetContractorID(const Value: integer);
    procedure SetContactID(const Value: integer);
    procedure SetLeadID(const Value: integer);
    procedure SetContactType(const Value: String);
    procedure SetCaller(const Value: String);
    procedure SetContractorName(const Value: String);
    procedure SetJobID(const Value: integer);
    procedure SetAction(const Value: String);
    { Private declarations }
    procedure UpdateJob;
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
    property ContactID: integer read FContactID write SetContactID;
    property LeadID: integer read FLeadID write SetLeadID;
    property ContactType: String read FContactType write SetContactType;
    property Caller: String read FCaller write SetCaller;
    property ContractorName: String read FContractorName write SetContractorName;
    property JobID: integer read FJobID write SetJobID;
    property Action: String read FAction write SetAction;
  end;

var
  frmJobContactDEF: TfrmJobContactDEF;

implementation
uses udmContacts, uGasBinder, pctuserclass;

{$R *.dfm}

procedure TfrmJobContactDEF.acCancelExecute(Sender: TObject);
begin
  inherited;
  datContact.Cancel;
end;

procedure TfrmJobContactDEF.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datContact.State in [dsInsert, dsEdit] then datContact.Post;
end;

procedure TfrmJobContactDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datContact.Active and (datContact.State in [dsInsert,dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmJobContactDEF.datContactAfterInsert(DataSet: TDataSet);
begin
  inherited;
  FContactID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmJobContactDEF.datContactBeforePost(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('Last_Update_On').AsDateTime := Now;
  DataSet.FieldByName('Last_Update_By').AsString := gasBinder.UserID;
end;

procedure TfrmJobContactDEF.datContactNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('LogIn_Date').AsDateTime := Now;
  DataSet.FieldByName('LogIn_By').AsString := gasBinder.UserID;
  DataSet.FieldByName('Contact_Primary_Address').AsBoolean := True;


  if FContactType = 'New Lead' then
  begin
    DataSet.FieldByName('Lead_Number').AsInteger := FLeadID;
    DataSet.FieldByName('Contact_Type').AsString := 'New Lead';
  end
  else
  if FCaller = 'CONTRACTOR'  then
  begin
    DataSet.FieldByName('Company_Name').AsString := FContractorName;
    DataSet.FieldByName('Contact_Type').AsString := 'Contractor';
  end
  else
  begin
    DataSet.FieldByName('Job_Number').AsInteger := FJobID;
    DataSet.FieldByName('Contact_Type').AsString := 'Job';
  end;
end;

procedure TfrmJobContactDEF.FormCreate(Sender: TObject);
begin
  FormRev := '0.0d';
  inherited;
end;

procedure TfrmJobContactDEF.FormShow(Sender: TObject);
begin
  inherited;

  datContact.Close;
  datContact.Parameters.ParamByName('ContactID').Value := FContactID;
  datContact.Open;

  qryCities.Close;
  qryCities.Open;

  if ((pctUser.GroupID = 1) or (pctUser.SecLvl = 111)) then
  begin
    cbUnsubscribePrimaryEmail.Enabled   := True;
    cbUnsubscribeAlternateEmail.Enabled := True;
  end
  else
  begin
    cbUnsubscribePrimaryEmail.Enabled   := False;
    cbUnsubscribeAlternateEmail.Enabled := False;
  end;
end;

procedure TfrmJobContactDEF.SetAction(const Value: String);
begin
  FAction := Value;
end;

procedure TfrmJobContactDEF.SetCaller(const Value: String);
begin
  FCaller := Value;
end;

procedure TfrmJobContactDEF.SetContactID(const Value: integer);
begin
  FContactID := Value;
end;

procedure TfrmJobContactDEF.SetContactType(const Value: String);
begin
  FContactType := Value;
end;

procedure TfrmJobContactDEF.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmJobContactDEF.SetContractorName(const Value: String);
begin
  FContractorName := Value;
end;

procedure TfrmJobContactDEF.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmJobContactDEF.SetLeadID(const Value: integer);
begin
  FLeadID := Value;
end;

procedure TfrmJobContactDEF.UpdateJob;
var
  sRole: String;
begin
  if FAction = 'ADDNEW' then
    sRole := 'Role_CustomerService'
  else
  if FAction = 'ADDCONTRACTOR' then
    sRole := 'Role_Contractor'
  else
  if FAction = 'ADDBUYER' then
    sRole := 'Role_Buyer'
  else
  if FAction = 'ADDOWNER' then
    sRole := 'Role_Owner'
  else
  if FAction = 'ADDDESIGNER' then
    sRole := 'Role_Designer'
  else
  if FAction = 'ADDJOBSUPER' then
    sRole := 'Role_JobSuper';

  if Length(sRole) > 0 then
  begin
    updJob.CommandText :=
        'UPDATE PCJobData SET '+sRole+' = ' + QuotedStr(IntToStr(FContactID)) + ' WHERE ID = '+ IntToStr(FJobID) +' ';
    updJob.Execute;
  end;
end;

end.
