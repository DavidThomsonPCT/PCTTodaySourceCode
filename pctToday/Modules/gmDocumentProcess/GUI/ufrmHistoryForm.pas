unit ufrmHistoryForm;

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
  Vcl.Grids, FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys,
  FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxCalendar, cxClasses,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxGridCustomView, cxGrid;

type
  TfrmHistoryForm = class(TForm)
    btnClose: TButton;
    dsHistory: TDataSource;
    qryHistory: TFDQuery;
    FDConnection1: TFDConnection;
    tvHistory: TcxGridDBTableView;
    lvHistory: TcxGridLevel;
    grdHistory: TcxGrid;
    tvHistoryID: TcxGridDBColumn;
    tvHistoryProcessID: TcxGridDBColumn;
    tvHistoryDateMoved: TcxGridDBColumn;
    tvHistoryFilePath: TcxGridDBColumn;
    tvHistoryPageCount: TcxGridDBColumn;
    tvHistoryFileSize: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;

    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure tvHistoryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  end;

var
  frmHistoryForm: TfrmHistoryForm;

implementation

uses
  udmDocumentProcess;

{$R *.dfm}

procedure TfrmHistoryForm.FormShow(Sender: TObject);
begin

  qryHistory.Close;

  qryHistory.Connection :=
    dmDocumentProcess.conMPCS;

  qryHistory.SQL.Text :=
    'SELECT '+
    '    ID, '+
    '    ProcessID, '+
    '    DateMoved, '+
    '    FilePath, '+
    '    PageCount, '+
    '    FileSize '+
    'FROM DocManagement.dbo.ServiceLog '+
    'ORDER BY DateMoved DESC ';

  qryHistory.Open;
end;

procedure TfrmHistoryForm.tvHistoryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
//  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmHistoryForm.tvHistoryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;

end;

procedure TfrmHistoryForm.btnCloseClick(Sender: TObject);
begin
  Close;
end;

end.