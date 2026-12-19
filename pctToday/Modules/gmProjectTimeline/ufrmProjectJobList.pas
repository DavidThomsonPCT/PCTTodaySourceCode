unit ufrmProjectJobList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, Vcl.ComCtrls,
  PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, dxUIAClasses;

type
  TfrmProjectJobList = class(TForm)
    qryJobList: TFDQuery;
    dsJobList: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    ToolButton2: TToolButton;
    btnExpandAll: TPCTExpandAll;
    tvJobList: TcxGridDBTableView;
    lvJobList: TcxGridLevel;
    grdJobList: TcxGrid;
    tvJobListProjectID: TcxGridDBColumn;
    tvJobListJobNum: TcxGridDBColumn;
    tvJobListPart: TcxGridDBColumn;
    tvJobListSSSoldAmount: TcxGridDBColumn;
    tvJobListTLSoldAmount: TcxGridDBColumn;
    tvJobListWDSoldAmount: TcxGridDBColumn;
    tvJobListCPSoldAmount: TcxGridDBColumn;
    tvJobListAPPSoldAmount: TcxGridDBColumn;
    tvJobListID: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvJobListWCSoldAmount: TcxGridDBColumn;
    tvJobListJob_Name: TcxGridDBColumn;
    tvJobListJob_Location: TcxGridDBColumn;
    procedure tvJobListCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvJobListEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FProjectID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmProjectJobList: TfrmProjectJobList;

implementation

{$R *.dfm}

uses udmProjectTimeline;

procedure TfrmProjectJobList.FormShow(Sender: TObject);
begin
  qryJobList.Close;
  qryJobList.ParamByName('ProjectID').AsInteger := FProjectID;
  qryJobList.Open;
end;

procedure TfrmProjectJobList.tvJobListCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProjectJobList.tvJobListEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
