unit ufrmStatusChangeLog;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxCurrencyEdit, cxTextEdit, cxCalendar, cxMemo,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton;

type
  TfrmStatusChangeLog = class(TForm)
    pnlToolBar: TPanel;
    datChangeLog: TFDQuery;
    dsChangeLog: TDataSource;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    tvChangeLog: TcxGridDBTableView;
    lvChangeLog: TcxGridLevel;
    grdChangeLog: TcxGrid;
    tvChangeLogID: TcxGridDBColumn;
    tvChangeLogJobID: TcxGridDBColumn;
    tvChangeLogVersionID: TcxGridDBColumn;
    tvChangeLogStatusID: TcxGridDBColumn;
    tvChangeLogLoggedBy: TcxGridDBColumn;
    tvChangeLogLoggedDate: TcxGridDBColumn;
    tvChangeLogComments: TcxGridDBColumn;
    tvChangeLogDescription: TcxGridDBColumn;
    tvChangeLogJobNum: TcxGridDBColumn;
    tvChangeLogPart: TcxGridDBColumn;
    tvChangeLogLot_Num: TcxGridDBColumn;
    tvChangeLogVersionNumber: TcxGridDBColumn;
    procedure tvChangeLogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmStatusChangeLog: TfrmStatusChangeLog;

implementation

{$R *.dfm}

uses udmOptionsSelector;

procedure TfrmStatusChangeLog.FormShow(Sender: TObject);
begin
  datChangeLog.Close;
  datChangeLog.Open();
end;

procedure TfrmStatusChangeLog.tvChangeLogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmStatusChangeLog.tvChangeLogEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
