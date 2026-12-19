unit ufrmSearchForEmployee;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxCalendar, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, Data.Win.ADODB, Vcl.StdCtrls, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls;

type
  TfrmSearchForEmployee = class(TForm)
    Panel1: TPanel;
    tvSearch: TcxGridDBTableView;
    lvSearch: TcxGridLevel;
    grdSearch: TcxGrid;
    Label1: TLabel;
    edtSearch: TEdit;
    qrySearch: TADODataSet;
    dsSearch: TDataSource;
    tvSearchID: TcxGridDBColumn;
    tvSearchLegalFirstName: TcxGridDBColumn;
    tvSearchLegalLastName: TcxGridDBColumn;
    tvSearchFullName: TcxGridDBColumn;
    tvSearchTermDate: TcxGridDBColumn;
    tvSearchSubDept: TcxGridDBColumn;
    tvSearchContactName: TcxGridDBColumn;
    procedure edtSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure SearchForEmployee(const aSearch: String);
  public
    { Public declarations }
  end;

var
  frmSearchForEmployee: TfrmSearchForEmployee;

implementation

{$R *.dfm}

uses udmTimeCards;

procedure TfrmSearchForEmployee.edtSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_RETURN) and (Length(edtSearch.Text) > 0) then
    SearchForEmployee(edtSearch.Text);
end;

procedure TfrmSearchForEmployee.SearchForEmployee(const aSearch: String);
begin
  qrySearch.Close;
  qrySearch.Parameters.ParamByName('Search').Value := edtSearch.Text;
  qrySearch.Open;
end;

end.
