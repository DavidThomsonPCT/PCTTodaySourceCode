unit ufrmFindEmployee;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Data.Win.ADODB, Vcl.StdCtrls, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxTextEdit, cxCalendar;

type
  TfrmFindEmployee = class(TForm)
    pnlEmployees: TJvCaptionPanel;
    qryEmployees: TADODataSet;
    dsEmployees: TDataSource;
    tvFind: TcxGridDBTableView;
    lvFind: TcxGridLevel;
    grdFind: TcxGrid;
    pnlSearch: TPanel;
    Label1: TLabel;
    edtSearch: TEdit;
    tvFindEmployeeID: TcxGridDBColumn;
    tvFindLegalFirstName: TcxGridDBColumn;
    tvFindContactName: TcxGridDBColumn;
    tvFindLegalLastName: TcxGridDBColumn;
    tvFindMainDept: TcxGridDBColumn;
    tvFindSubDept: TcxGridDBColumn;
    tvFindTermDate: TcxGridDBColumn;
    tvFindFullName: TcxGridDBColumn;
    tvFindJobTitle: TcxGridDBColumn;
    procedure edtSearchChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFindEmployee: TfrmFindEmployee;

implementation

{$R *.dfm}

uses udmTimeCards;

procedure TfrmFindEmployee.edtSearchChange(Sender: TObject);
begin
  if Length(edtSearch.Text) > 3 then
  begin
    qryEmployees.Close;
    qryEmployees.Parameters.ParamByName('Find').Value := edtSearch.Text;
    qryEmployees.Open;
  end;
end;

procedure TfrmFindEmployee.FormShow(Sender: TObject);
begin
  edtSearch.SetFocus;
end;

end.
