unit ufrmSalesAvailableContacts;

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
  TfrmSalesAvailableContacts = class(TPCTSecureForm)
    gvavailablecontacts: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    ToolBar1: TToolBar;
    gvavailablecontactsID: TcxGridDBColumn;
    gvavailablecontactsCompany_Name: TcxGridDBColumn;
    gvavailablecontactsTitle: TcxGridDBColumn;
    gvavailablecontactsPhone: TcxGridDBColumn;
    gvavailablecontactsPhone_ext: TcxGridDBColumn;
    gvavailablecontactsCell: TcxGridDBColumn;
    gvavailablecontactsFax: TcxGridDBColumn;
    gvavailablecontactsEmail: TcxGridDBColumn;
    gvavailablecontactsContact_Type: TcxGridDBColumn;
    btnChoose: TToolButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    btnAddContact: TToolButton;
    ToolButton3: TToolButton;
    gvavailablecontactsFirst_Name: TcxGridDBColumn;
    gvavailablecontactsLast_Name: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnChooseClick(Sender: TObject);
    procedure btnAddContactClick(Sender: TObject);
    procedure gvavailablecontactsDblClick(Sender: TObject);
  private
    FJobID: integer;
    { Private declarations }
  public
    { Public declarations }
    sAction, sContactID, sJobID, sContractor, sCaller, sContactType : String;
  end;

var
  frmSalesAvailableContacts: TfrmSalesAvailableContacts;

implementation

uses
  udmContacts, ufrmSalesForm, ufrmJobContactDEF;

{$R *.dfm}

procedure TfrmSalesAvailableContacts.btnAddContactClick(Sender: TObject);
var
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;

  if sCaller = 'CONTRACTOR' then
  begin
    MessageDlg('Please add new Contractor Contacts from the Contractor Grid.', mtError, [mbOK], 0);
    exit;
  end
  else
  begin
    try
      frmJobContactDEF := TfrmJobContactDEF.Create(Self);
      frmJobContactDEF.ContactID := 0;
      frmJobContactDEF.JobID := StrToInt(sJobID);
      frmJobContactDEF.ShowModal;
    finally
      frmJobContactDEF.Release
    end;
  end;

  dmcontacts.qryavailable.Requery;
end;

procedure TfrmSalesAvailableContacts.btnChooseClick(Sender: TObject);
begin
  inherited;

  sContactID  := TcxGridDBTableView(cxGrid1Level1.GridView).DataController.dataset.FieldValues['ID'];

  if sCaller = 'BUYER' then begin
    with dmContacts.qryGrid do begin
      Edit;
      FieldValues['Role_Buyer']  := sContactID;
      Post;
      Close;
      Open;
    end;
  end;

  if sCaller = 'OWNER' then begin
    with dmContacts.qryGrid do begin
      Edit;
      FieldValues['Role_Owner']  := sContactID;
      Post;
      Close;
      Open;
    end;
  end;

  if sCaller = 'JOBSUPER' then begin
    with dmContacts.qryGrid do begin
      Edit;
      FieldValues['Role_JobSuper']  := sContactID;
      Post;
      Close;
      Open;
    end;
  end;

  if sCaller = 'DESIGNER' then begin
    with dmContacts.qryGrid do begin
      Edit;
      FieldValues['Role_Designer']  := sContactID;
      Post;
      Close;
      Open;
    end;
  end;

  if sCaller = 'CONTRACTOR' then begin
    with dmContacts.qryGrid do begin
      Edit;
      FieldValues['Role_Contractor']  := sContactID;
      Post;
      Close;
      Open;
    end;
  end;

  if sCaller = 'OTHER' then begin
    with dmContacts.qryGrid do begin
      Edit;
      FieldValues['Role_Other']  := sContactID;
      Post;
      Close;
      Open;
    end;
  end;

  Self.Close;
end;

procedure TfrmSalesAvailableContacts.FormCreate(Sender: TObject);
begin
  FormRev := '0.0d';
  inherited;

end;

procedure TfrmSalesAvailableContacts.FormShow(Sender: TObject);
begin
  inherited;

  if self.sAction = 'CHANGE' then
  begin
    with dmContacts.qryavailable do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE Job_Number = ' + IntToStr(FJobID) + ' OR ((Company_Name = ''' + sContractor + ''') AND (Contact_Type = ''Contractor''))  OR Name = ''NA'' ' );
      Open;
    end;
  end;

end;

procedure TfrmSalesAvailableContacts.gvavailablecontactsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;

  if gvAvailableContacts.DataController.DataSource.DataSet.FieldValues['ID'] = '6250' then begin
    MessageDlg('You cannot edit the ''NA'' filler contact record.', mtError, [mbOK], 0);
    exit;
  end
  else
  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    frmJobContactDEF.ContactID := gvAvailableContacts.DataController.DataSet.FieldByName('ID').AsInteger;
    frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    dmcontacts.qryavailable.Refresh;
  end;  // try/finally
end;

end.
