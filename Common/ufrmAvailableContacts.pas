unit ufrmAvailableContacts;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, ToolWin, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGrid, cxTextEdit, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmAvailableContacts = class(TPCTSecureForm)
    tvAvailContacts: TcxGridDBTableView;
    lvAvailContacts: TcxGridLevel;
    grdAvailContacts: TcxGrid;
    ToolBar1: TToolBar;
    tvAvailContactsID: TcxGridDBColumn;
    tvAvailContactsCompany_Name: TcxGridDBColumn;
    tvAvailContactsTitle: TcxGridDBColumn;
    tvAvailContactsPhone: TcxGridDBColumn;
    tvAvailContactsPhone_ext: TcxGridDBColumn;
    tvAvailContactsCell: TcxGridDBColumn;
    tvAvailContactsFax: TcxGridDBColumn;
    tvAvailContactsEmail: TcxGridDBColumn;
    tvAvailContactsStreet_Number: TcxGridDBColumn;
    tvAvailContactsStreet_Name: TcxGridDBColumn;
    tvAvailContactsCity: TcxGridDBColumn;
    tvAvailContactsZip: TcxGridDBColumn;
    tvAvailContactsAddress2: TcxGridDBColumn;
    tvAvailContactsState: TcxGridDBColumn;
    tvAvailContactsContact_Type: TcxGridDBColumn;
    btnChoose: TToolButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    btnAddContact: TToolButton;
    ToolButton3: TToolButton;
    tvAvailContactsFirst_Name: TcxGridDBColumn;
    tvAvailContactsLast_Name: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnChooseClick(Sender: TObject);
    procedure btnAddContactClick(Sender: TObject);
    procedure tvAvailContactsDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sAction, sJobID, sContactID, sContractor, sCaller : String;
  end;

var
  frmAvailableContacts: TfrmAvailableContacts;

implementation
uses udmContacts, ufrmJobContactsForm, ufrmJobContactDEF;
{$R *.dfm}

procedure TfrmAvailableContacts.btnAddContactClick(Sender: TObject);
var
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;
  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    frmJobContactDEF.ContactID  := 0;
    frmJobContactDEF.JobID := StrToint(self.sJobID);
    frmJobContactDEF.ContractorName := self.sContractor;
    frmJobContactDEF.Caller := self.sCaller;
    frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    dmcontacts.qryavailable.Requery;
  end;
end;

procedure TfrmAvailableContacts.btnChooseClick(Sender: TObject);
begin
  inherited;

  sContactID  := TcxGridDBTableView(lvAvailContacts.GridView).DataController.dataset.FieldValues['ID'];
  if sCaller = 'BUYER' then
  begin
    dmContacts.ADOCommand1.CommandText:=
      ' UPDATE PCJobData SET Role_Buyer = ''' + sContactID + ''' WHERE ID = ''' + sJobID + ''' ';
    dmContacts.ADOCommand1.Execute;
  end
  else
  if sCaller = 'OWNER' then
  begin
    dmContacts.ADOCommand1.CommandText:=
      ' UPDATE PCJobData SET Role_Owner = ''' + sContactID + ''' WHERE ID = ''' + sJobID + ''' ';
    dmContacts.ADOCommand1.Execute;
  end
  else
  if sCaller = 'JOBSUPER' then
  begin
    dmContacts.ADOCommand1.CommandText:=
      ' UPDATE PCJobData SET Role_JobSuper = ''' + sContactID + ''' WHERE ID = ''' + sJobID + ''' ';
    dmContacts.ADOCommand1.Execute;
  end
  else
  if sCaller = 'DESIGNER' then
  begin
    dmContacts.ADOCommand1.CommandText:=
      ' UPDATE PCJobData SET Role_Designer = ''' + sContactID + ''' WHERE ID = ''' + sJobID + ''' ';
    dmContacts.ADOCommand1.Execute;
  end
  else
  if sCaller = 'CONTRACTOR' then
  begin
    dmContacts.ADOCommand1.CommandText:=
      ' UPDATE PCJobData SET Role_Contractor = ''' + sContactID + ''' WHERE ID = ''' + sJobID + ''' ';
    dmContacts.ADOCommand1.Execute;
  end
  else
  if sCaller = 'CUSTOMERSERVICE' then
  begin
    dmContacts.ADOCommand1.CommandText:=
      ' UPDATE PCJobData SET Role_CustomerService = ''' + sContactID + ''' WHERE ID = ''' + sJobID + ''' ';
    dmContacts.ADOCommand1.Execute;
  end
  else
  if sCaller = 'OTHER' then
  begin
    dmContacts.ADOCommand1.CommandText:=
      ' UPDATE PCJobData SET Role_Other = ''' + sContactID + ''' WHERE ID = ''' + sJobID + ''' ';
    dmContacts.ADOCommand1.Execute;
  end;

  Self.Close;
end;

procedure TfrmAvailableContacts.FormCreate(Sender: TObject);
begin
  FormRev := '0.0d';
  inherited;

end;

procedure TfrmAvailableContacts.FormShow(Sender: TObject);
begin
  inherited;
  with dmContacts.qryavailable do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM Leads_Contacts WHERE (Job_Number = ''' + sJobID + ''') OR (Company_Name = '''  + sContractor + ''') ' );
    Open;
  end;
end;

procedure TfrmAvailableContacts.tvAvailContactsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;
  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    frmJobContactDEF.ContactID := tvAvailContacts.DataController.DataSet.FieldByName('ID').AsInteger;
    frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    dmcontacts.qryavailable.Refresh;
  end;
end;

end.

