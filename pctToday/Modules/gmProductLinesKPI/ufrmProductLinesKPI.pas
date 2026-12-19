unit ufrmProductLinesKPI;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxImageComboBox, cxGridBandedTableView, cxGridDBBandedTableView,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmProductLinesKPI = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    lvKPI: TcxGridLevel;
    grdKPI: TcxGrid;
    dsSalesKPI: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton3: TToolButton;
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    qrySalesKPI: TFDQuery;
    btvKPI: TcxGridDBBandedTableView;
    btvKPIUniqueKey: TcxGridDBBandedColumn;
    btvKPIProductLine: TcxGridDBBandedColumn;
    btvKPIName: TcxGridDBBandedColumn;
    btvKPIYear: TcxGridDBBandedColumn;
    btvKPIM1Bid: TcxGridDBBandedColumn;
    btvKPIM1Sold: TcxGridDBBandedColumn;
    btvKPIM1Finalized: TcxGridDBBandedColumn;
    btvKPIM1Shipped: TcxGridDBBandedColumn;
    btvKPIM2Bid: TcxGridDBBandedColumn;
    btvKPIM2Sold: TcxGridDBBandedColumn;
    btvKPIM2Finalized: TcxGridDBBandedColumn;
    btvKPIM2Shipped: TcxGridDBBandedColumn;
    btvKPIM3Bid: TcxGridDBBandedColumn;
    btvKPIM3Sold: TcxGridDBBandedColumn;
    btvKPIM3Finalized: TcxGridDBBandedColumn;
    btvKPIM3Shipped: TcxGridDBBandedColumn;
    btvKPIM4Bid: TcxGridDBBandedColumn;
    btvKPIM4Sold: TcxGridDBBandedColumn;
    btvKPIM4Finalized: TcxGridDBBandedColumn;
    btvKPIM4Shipped: TcxGridDBBandedColumn;
    btvKPIM5Bid: TcxGridDBBandedColumn;
    btvKPIM5Sold: TcxGridDBBandedColumn;
    btvKPIM5Finalized: TcxGridDBBandedColumn;
    btvKPIM5Shipped: TcxGridDBBandedColumn;
    btvKPIM6Bid: TcxGridDBBandedColumn;
    btvKPIM6Sold: TcxGridDBBandedColumn;
    btvKPIM6Finalized: TcxGridDBBandedColumn;
    btvKPIM6Shipped: TcxGridDBBandedColumn;
    btvKPIM7Bid: TcxGridDBBandedColumn;
    btvKPIM7Sold: TcxGridDBBandedColumn;
    btvKPIM7Finalized: TcxGridDBBandedColumn;
    btvKPIM7Shipped: TcxGridDBBandedColumn;
    btvKPIM8Bid: TcxGridDBBandedColumn;
    btvKPIM8Sold: TcxGridDBBandedColumn;
    btvKPIM8Finalized: TcxGridDBBandedColumn;
    btvKPIM8Shipped: TcxGridDBBandedColumn;
    btvKPIM9Bid: TcxGridDBBandedColumn;
    btvKPIM9Sold: TcxGridDBBandedColumn;
    btvKPIM9Finalized: TcxGridDBBandedColumn;
    btvKPIM9Shipped: TcxGridDBBandedColumn;
    btvKPIM10Bid: TcxGridDBBandedColumn;
    btvKPIM10Sold: TcxGridDBBandedColumn;
    btvKPIM10Finalized: TcxGridDBBandedColumn;
    btvKPIM10Shipped: TcxGridDBBandedColumn;
    btvKPIM11Bid: TcxGridDBBandedColumn;
    btvKPIM11Sold: TcxGridDBBandedColumn;
    btvKPIM11Finalized: TcxGridDBBandedColumn;
    btvKPIM11Shipped: TcxGridDBBandedColumn;
    btvKPIM12Bid: TcxGridDBBandedColumn;
    btvKPIM12Sold: TcxGridDBBandedColumn;
    btvKPIM12Finalized: TcxGridDBBandedColumn;
    btvKPIM12Shipped: TcxGridDBBandedColumn;
    btvKPIActive: TcxGridDBBandedColumn;
    btvKPIYearBid: TcxGridDBBandedColumn;
    btvKPIYearSold: TcxGridDBBandedColumn;
    btvKPIYearFinalized: TcxGridDBBandedColumn;
    btvKPIYearShipped: TcxGridDBBandedColumn;
    btvKPIProductLineID: TcxGridDBBandedColumn;
    btvKPIDesignEngineeringRework: TcxGridDBBandedColumn;
    btvKPISalesRework: TcxGridDBBandedColumn;
    btvKPISalesEngineeringRework: TcxGridDBBandedColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure btvKPICustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btvKPIDblClick(Sender: TObject);
    procedure btvKPIEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);

  private
    { Private declarations }
    procedure GetKPIData;
  public
    { Public declarations }
  end;

var
  frmProductLinesKPI: TfrmProductLinesKPI;

implementation

uses uGasBinder, udmProductLinesKPI, ufrmProductLinesKPIDEF,
    uGridOperations;

{$R *.dfm}

procedure TfrmProductLinesKPI.btnNewClick(Sender: TObject);
var
  frmProductLinesKPIDEF : TfrmProductLinesKPIDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmProductLinesKPIDEF := TfrmProductLinesKPIDEF.Create(self);
  try
    frmProductLinesKPIDEF.Year := 0;
    frmProductLinesKPIDEF.ProductLineID := 0;
    frmProductLinesKPIDEF.UserID := gasBinder.UserID;
    frmProductLinesKPIDEF.ShowModal;
  finally
    frmProductLinesKPIDEF.Release;
    GetKPIData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLinesKPI.btvKPICustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductLinesKPI.btvKPIDblClick(Sender: TObject);
var
  iRecordID : integer;
  sYear, sProductLineID: String;
  frmProductLinesKPIDEF : TfrmProductLinesKPIDEF;
begin
  inherited;
  if btvKPI.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := btvKPI.Controller.SelectedRecords[0].RecordIndex;
  sYear := VarToStr(btvKPI.DataController.GetValue(iRecordID, btvKPIYear.Index));
  sProductLineID := VarToStr(btvKPI.DataController.GetValue(iRecordID, btvKPIProductLineID.Index));

  frmProductLinesKPIDEF := TfrmProductLinesKPIDEF.Create(self);
  try
    frmProductLinesKPIDEF.Year := StrToIntDef(sYear,0);
    frmProductLinesKPIDEF.ProductLineID := StrToIntDef(sProductLineID,0);
    frmProductLinesKPIDEF.UserID := gasBinder.UserID;
    frmProductLinesKPIDEF.ShowModal;
  finally
    frmProductLinesKPIDEF.Release;
    GetKPIData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLinesKPI.btvKPIEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmProductLinesKPI.FormCreate(Sender: TObject);
begin
  FormRev := '1.0i';
  inherited;
end;

procedure TfrmProductLinesKPI.FormShow(Sender: TObject);
begin
  inherited;

  btvKPI.DataController.Filter.BeginUpdate;
  try
    btvKPI.DataController.Filter.Root.Clear;
    btvKPI.DataController.Filter.Root.AddItem(btvKPIActive, foEqual, True, 'True');
  finally
    btvKPI.DataController.Filter.Active := True;
    btvKPI.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(btvKPI);
  GetKPIData;
end;

procedure TfrmProductLinesKPI.GetKPIData;
begin
  qrySalesKPI.Close;
  qrySalesKPI.Open;
end;

end.


