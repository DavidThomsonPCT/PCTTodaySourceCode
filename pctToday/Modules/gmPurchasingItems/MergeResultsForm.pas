unit MergeResultsForm;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.DBGrids,
  Vcl.StdCtrls,
  Data.DB,
  FireDAC.Comp.Client,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.Stan.Error,
  FireDAC.DatS,
  FireDAC.Phys.Intf,
  FireDAC.DApt.Intf,
  FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, Vcl.Grids;

type
  TfrmMergeResults = class(TForm)
    grdSummary: TDBGrid;
    grdInserted: TDBGrid;
    grdUpdated: TDBGrid;
    btnRefresh: TButton;

    dsSummary: TDataSource;
    dsInserted: TDataSource;
    dsUpdated: TDataSource;

    qrySummary: TFDQuery;
    qryInserted: TFDQuery;
    qryUpdated: TFDQuery;

    procedure FormCreate(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
  private
    procedure LoadData;
  public
    FDConnection: TFDConnection;
  end;

var
  frmMergeResults: TfrmMergeResults;

implementation

{$R *.dfm}

procedure TfrmMergeResults.FormCreate(Sender: TObject);
begin
  qrySummary.Connection := FDConnection;
  qryInserted.Connection := FDConnection;
  qryUpdated.Connection := FDConnection;

  dsSummary.DataSet := qrySummary;
  dsInserted.DataSet := qryInserted;
  dsUpdated.DataSet := qryUpdated;

  LoadData;
end;

procedure TfrmMergeResults.LoadData;
begin
  qrySummary.Close;
  qryInserted.Close;
  qryUpdated.Close;

  qrySummary.SQL.Text :=
    'SELECT ' +
    '  SUM(CASE WHEN MergeAction = ''INSERT'' THEN 1 ELSE 0 END) AS InsertCount, ' +
    '  SUM(CASE WHEN MergeAction = ''UPDATE'' THEN 1 ELSE 0 END) AS UpdateCount ' +
    'FROM dbo.MergeResults';

  qryInserted.SQL.Text :=
    'SELECT * ' +
    'FROM dbo.MergeResults ' +
    'WHERE MergeAction = ''INSERT'' ' +
    'ORDER BY PartNumber';

  qryUpdated.SQL.Text :=
    'SELECT * ' +
    'FROM dbo.MergeResults ' +
    'WHERE MergeAction = ''UPDATE'' ' +
    'ORDER BY PartNumber';

  qrySummary.Open;
  qryInserted.Open;
  qryUpdated.Open;
end;

procedure TfrmMergeResults.btnRefreshClick(Sender: TObject);
begin
  LoadData;
end;

end.
