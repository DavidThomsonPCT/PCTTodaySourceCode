unit ufrmContractorInfo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxGraphics, dxSkinsCore,
  cxHyperLinkEdit, cxDBEdit, cxCheckBox, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxLabel, cxMemo, StdCtrls, Mask, DBCtrls,
  cxCurrencyEdit, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxCalendar,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmContractorInfo = class(TPCTSecureForm)
    gbContractorData: TGroupBox;
    lblCompanyName: TLabel;
    lblStreet_Name: TLabel;
    lblAddress2: TLabel;
    lblCity: TLabel;
    lblZip: TLabel;
    lblStatus: TLabel;
    lblAssignedSalesPerson: TLabel;
    lblBillingTerms: TLabel;
    lblPcntRemodel: TLabel;
    lblPcntNewConst: TLabel;
    lblLYearVolume: TLabel;
    lblCYearVolume: TLabel;
    lblRanking: TLabel;
    lblStreetNumber: TLabel;
    lblLoggedInBy: TLabel;
    lblLogInDate: TLabel;
    lblLicenseNumber: TLabel;
    lblStatusDetail: TLabel;
    lblLead_Source: TLabel;
    lblLead_Category: TLabel;
    lblLead_Provider: TLabel;
    lblWebSite: TLabel;
    lblState: TLabel;
    lblLeadType: TLabel;
    Label1: TLabel;
    cbAssignedSalesPerson: TcxDBComboBox;
    cbBillingTerms: TcxDBComboBox;
    edtLYearVolume: TcxDBCurrencyEdit;
    edtCYearVolume: TcxDBCurrencyEdit;
    edLogInDate: TDBEdit;
    edLoggedInBy: TDBEdit;
    edtStreetNumber: TcxDBMaskEdit;
    memoNotesToAdmin: TcxDBMemo;
    lblNotesToAdmin: TcxLabel;
    edLicenseNumber: TcxDBMaskEdit;
    edLead_Provider: TcxDBTextEdit;
    cbLead_Category: TcxDBComboBox;
    cbLead_Source: TcxDBComboBox;
    cbCustomerType: TcxDBComboBox;
    edtStreet_Name: TcxDBTextEdit;
    edtAddress2: TcxDBTextEdit;
    edtZip: TcxDBMaskEdit;
    cbState: TcxDBComboBox;
    edtRanking: TcxDBTextEdit;
    edtPcntNewConst: TcxDBTextEdit;
    edtPcntRemodel: TcxDBTextEdit;
    cbStatus: TcxDBLookupComboBox;
    cbStatusDetail: TcxDBLookupComboBox;
    cbLead_Type: TcxDBComboBox;
    edWebSite: TcxDBHyperLinkEdit;
    gbGeneralComments: TGroupBox;
    memoComments: TcxDBMemo;
    edContractorName: TcxDBTextEdit;
    edCity: TcxDBTextEdit;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    gvContacts: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid2: TcxGrid;
    gvFollowup: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    gvContactsName: TcxGridDBColumn;
    gvContactsTitle: TcxGridDBColumn;
    gvContactsPhone: TcxGridDBColumn;
    gvContactsCell: TcxGridDBColumn;
    gvContactsFax: TcxGridDBColumn;
    gvContactsEmail: TcxGridDBColumn;
    gvFollowupEntryDate: TcxGridDBColumn;
    gvFollowupUserName: TcxGridDBColumn;
    gvFollowupContact: TcxGridDBColumn;
    gvFollowupComments: TcxGridDBColumn;
    gvFollowupNextFollowUp: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    gvFollowupFollowUpSource: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sContractorID: String;
    sContractorName: String;
  end;

var
  frmContractorInfo: TfrmContractorInfo;

implementation
uses ufrmLeadsMgt, udmJobLeads;
{$R *.dfm}

procedure TfrmContractorInfo.FormCreate(Sender: TObject);
begin
  FormRev := '1.2';
  inherited;
  Self.Caption := 'Contractor Information for ' + sContractorName;
  WindowState := wsMaximized;
end;

procedure TfrmContractorInfo.FormShow(Sender: TObject);
begin
  inherited;

  // position to contractor
  with dmJobLeads.qryContractors do
  begin
    sql.Clear;
    sql.Add('Select * from contractor where ID = ''' + sContractorID + '''');
    Open;
  end;

  // retrieve contacts
  with dmJobLeads.qryContractorContacts do
  begin
    sql.Clear;
    sql.Add('Select * from Leads_Contacts where ContractorID = ''' + sContractorID + '''');
    Open;
  end;

  // retrieve followup info
  with dmJobLeads.qryContractorFollowup do
  begin
    sql.Clear;
    sql.Add('Select * from Leads_Followup where ContractorID = ''' + sContractorID + '''');
    sql.Add('Order by EntryDate DESC');
    Open;
  end;

  edContractorName.SetFocus;
end;


procedure TfrmContractorInfo.mitmAboutClick(Sender: TObject);
begin
  inherited;
  frmLeadsMgt.mitmAboutClick(Self);
end;

end.
