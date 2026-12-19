unit ufrmJobSelect;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxGraphics, StdCtrls, DB, ADODB, cxMaskEdit,
  cxDropDownEdit, cxDBEdit, cxTextEdit, cxControls, cxContainer, cxEdit,
  cxLabel, ExtCtrls, JvExExtCtrls, JvExtComponent, JvPanel, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, ComCtrls, JvExControls, JvGradient,
  cxCalendar, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLookAndFeels,
  cxLookAndFeelPainters, dxUIAClasses, System.UITypes;

type
  TfrmJobSelect = class(TForm)
    JvPanel1: TJvPanel;
    lblText: TcxLabel;
    Label1: TLabel;
    lblPart: TLabel;
    qryJobSearch: TADOQuery;
    dsJobSearch: TDataSource;
    btnCreate: TButton;
    edJobNum: TcxTextEdit;
    Label2: TLabel;
    dbApprovedSales: TcxDBDateEdit;
    lcPart: TcxLookupComboBox;
    procedure FormCreate(Sender: TObject);
    procedure edJobNumPropertiesEditValueChanged(Sender: TObject);
    procedure btnCreateClick(Sender: TObject);
    procedure edJobNumEnter(Sender: TObject);
    procedure lcPartPropertiesEditValueChanged(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmJobSelect: TfrmJobSelect;

implementation

{$R *.dfm}
uses udmCustomFinishes, ufrmCustomFinishesDEF  ;

procedure TfrmJobSelect.btnCreateClick(Sender: TObject);
begin
  //inherited;
  frmJobSelect.Close;
  if (dbApprovedSales.Text = '') and (qryJobSearch.FieldByName('Sales_Initial').AsString <> 'PD') then
  begin
    MessageDlg('Custom jobs must be sold before creating Custom Finish', mtError, [mbOK], 0);
    Abort;
  end;


  Screen.Cursor := crSQLWait;
  try
    if frmCustomFinishesDEF = nil then
      Application.CreateForm(TfrmCustomFinishesDEF, frmCustomFinishesDEF);

      with frmCustomFinishesDEF do
      begin
        frmJobSelect.Close;
        sJobID :=  qryJobSearch.FieldByName('ID').AsString;
        frmCustomFinishesDEF.ShowModal;
      end;
  finally
      FreeAndNil(frmCustomFinishesDEF)
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmJobSelect.edJobNumEnter(Sender: TObject);
begin
  //inherited;
  edJobNum.Text := '';
  lcPart.Clear;
  qryJobSearch.Close;
end;

procedure TfrmJobSelect.edJobNumPropertiesEditValueChanged(
  Sender: TObject);
begin
  //inherited;
  if edJobnum.Text <> '' then
  with qryJobSearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT ID, Part, Approved_Sales, Sales_initial ');
    Sql.Add('FROM PCJobData WHERE Jobnum = '+edJobnum.Text+' ');
    Open;
    First;

    lcPart.Text :=  fieldbyname('Part').asString;
//    lcPart.EditText :=  fieldbyname('Part').asString;

  end;

end;

procedure TfrmJobSelect.FormCreate(Sender: TObject);
begin
//  FormRev := '0.0a';
  //inherited;

end;

procedure TfrmJobSelect.FormShow(Sender: TObject);
begin
//inherited;
end;

procedure TfrmJobSelect.lcPartPropertiesEditValueChanged(Sender: TObject);
begin
  //inherited;
  if qryJobSearch.active then qryJobSearch.Locate('Part', lcPart.Text, []);
end;

end.
