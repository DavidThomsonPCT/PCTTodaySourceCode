unit ufrmProjectForecast;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, dxUIAClasses,
  cxCalendar, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, PCTRefreshButton, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, cxGridExportLink,
  Vcl.StdCtrls;

type
  TfrmProjectForecast = class(TForm)
    qryForecast: TFDQuery;
    dsForecast: TDataSource;
    grdForecast: TcxGrid;
    tvForecast: TcxGridDBTableView;
    lvForecast: TcxGridLevel;
    tvForecastID: TcxGridDBColumn;
    tvForecastBuilderID: TcxGridDBColumn;
    tvForecastBuilderName: TcxGridDBColumn;
    tvForecastProjectName: TcxGridDBColumn;
    tvForecastJobsNotShippedCount: TcxGridDBColumn;
    tvForecastJobsShippedCount: TcxGridDBColumn;
    tvForecastStartMonth: TcxGridDBColumn;
    tvForecastForecastFinalizedAmount: TcxGridDBColumn;
    tvForecastForecastUnitsPerMonth: TcxGridDBColumn;
    tvForecastProjectType: TcxGridDBColumn;
    tvForecastStatus: TcxGridDBColumn;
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
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    btnUpdateForecast: TButton;
    spRecalculateForecastShipDates: TFDStoredProc;
    procedure FormShow(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure tvForecastDblClick(Sender: TObject);
    procedure tvForecastCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvForecastEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure btnUpdateForecastClick(Sender: TObject);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProjectForecast: TfrmProjectForecast;

implementation

{$R *.dfm}

uses udmProductionLotsForecast, uGridOperations, ufrmProductionLotsForecastDEF;

procedure TfrmProjectForecast.btnExcelClick(Sender: TObject);
begin
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdForecast, False, True, True, 'xls');
  end;
end;

procedure TfrmProjectForecast.btnUpdateForecastClick(Sender: TObject);
begin
  spRecalculateForecastShipDates.ExecProc;
  qryForecast.Close;
  qryForecast.Open();
end;

procedure TfrmProjectForecast.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmProjectForecast.FormShow(Sender: TObject);
begin

  tvForecast.DataController.Filter.BeginUpdate;
  try
    tvForecast.DataController.Filter.Root.Clear;
    tvForecast.DataController.Filter.Root.AddItem(tvForecastStatus, foEqual, 'Active', 'Active');
    tvForecast.DataController.Filter.Root.AddItem(tvForecastProjectType, foEqual, 'Prod.', 'Prod.');
  finally
    tvForecast.DataController.Filter.Active := True;
    tvForecast.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvForecast);

  qryForecast.Close;
  qryForecast.Open();
end;

procedure TfrmProjectForecast.tvForecastCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProjectForecast.tvForecastDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sProjectID: String;
  frmProductionLotsForecastDEF : TfrmProductionLotsForecastDEF;
begin
  inherited;
  if tvForecast.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvForecast.Controller.SelectedRecords[0].RecordIndex;
  sProjectID := tvForecast.DataController.GetValue(iRecordID, tvForecastID.Index);

  Screen.Cursor := crHourGlass;
  frmProductionLotsForecastDEF := TfrmProductionLotsForecastDEF.Create(self);
  try
    frmProductionLotsForecastDEF.ProjectID := StrToIntDef(sProjectID,0);
    frmProductionLotsForecastDEF.UserID := FUserID;
    frmProductionLotsForecastDEF.ShowModal;
  finally
    frmProductionLotsForecastDEF.Release;
    qryForecast.Close;
    qryForecast.Open();
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProjectForecast.tvForecastEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.


