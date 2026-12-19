unit ufrmImportHistory;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCalendar, cxTextEdit, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxGridChartView,
  cxGridDBChartView;

type
  TfrmImportHistory = class(TForm)
    tvHistory: TcxGridDBTableView;
    lvHistory: TcxGridLevel;
    grdHistory: TcxGrid;
    qryHistory: TADODataSet;
    dsHistory: TDataSource;
    tvHistoryLoginDate: TcxGridDBColumn;
    tvHistoryLoginBy: TcxGridDBColumn;
    tvHistoryOriginalFileName: TcxGridDBColumn;
    tvHistoryReportDate: TcxGridDBColumn;
    tvHistoryImportedRecordCount: TcxGridDBColumn;
    tvHistoryFileRecordCount: TcxGridDBColumn;
    lvChart: TcxGridLevel;
    tvChart: TcxGridDBChartView;
    tvChartDataGroup1: TcxGridDBChartDataGroup;
    tvChartSeries2: TcxGridDBChartSeries;
    procedure tvHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmImportHistory: TfrmImportHistory;

implementation

{$R *.dfm}

uses udmImportCleanPermits;

procedure TfrmImportHistory.FormShow(Sender: TObject);
begin
  qryHistory.Close;
  qryHistory.Open;
end;

procedure TfrmImportHistory.tvHistoryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
