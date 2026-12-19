unit frmHistory;

interface

uses
  Winapi.Windows,
  System.Classes,

  Vcl.Forms,
  Vcl.DBGrids,
  Vcl.Controls,
  Vcl.StdCtrls,

  Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  Vcl.Grids;

type
  TfrmHistory = class(TForm)
    grdHistory: TDBGrid;
    btnClose: TButton;
    dsHistory: TDataSource;
    qryHistory: TFDQuery;

    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
  end;

var
  HistoryForm: TfrmHistory;

implementation

uses
  dmDocumentProcess;

{$R *.dfm}

procedure TfrmHistory.FormShow(Sender: TObject);
begin

  qryHistory.Close;

  qryHistory.Connection :=
    DocumentProcessDM.ConnDocManagement;

  qryHistory.SQL.Text :=
    'SELECT '+
    '    ID, '+
    '    ProcessID, '+
    '    DateMoved, '+
    '    FilePath, '+
    '    PageCount, '+
    '    FileSize '+
    'FROM ServiceLog '+
    'ORDER BY DateMoved DESC ';

  qryHistory.Open;
end;

procedure TfrmHistory.btnCloseClick(Sender: TObject);
begin
  Close;
end;

end.