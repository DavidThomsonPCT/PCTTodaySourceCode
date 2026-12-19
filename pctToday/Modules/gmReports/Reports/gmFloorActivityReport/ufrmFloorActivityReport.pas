unit ufrmFloorActivityReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxPC, cxLabel, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  Data.Win.ADODB, cxTextEdit, cxCalendar, cxCurrencyEdit, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxGridExportLink, System.DateUtils, cxDBLookupComboBox, cxMemo, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxBarBuiltInMenu, Vcl.AppEvnts;

type
  TfrmFloorActivityReport = class(TPCTSecureForm)
    qryActiveFinalized: TADODataSet;
    dsActiveFinalized: TDataSource;
    pnlMain: TPanel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvActiveFinalized: TcxGridDBTableView;
    lvActiveFinalized: TcxGridLevel;
    grdSalesActive: TcxGrid;
    tvActiveFinalizedJobID: TcxGridDBColumn;
    tvActiveFinalizedJobNum: TcxGridDBColumn;
    tvActiveFinalizedPart: TcxGridDBColumn;
    tvActiveFinalizedTotalTimeOnJob: TcxGridDBColumn;
    tvActiveFinalizedTotalTimeOnJobEng: TcxGridDBColumn;
    tvActiveFinalizedSales_Class: TcxGridDBColumn;
    tvActiveFinalizedContractor: TcxGridDBColumn;
    tvActiveFinalizedArchitect: TcxGridDBColumn;
    tvActiveFinalizedDesigner: TcxGridDBColumn;
    tvActiveFinalizedBuyer: TcxGridDBColumn;
    tvActiveFinalizedOwner: TcxGridDBColumn;
    tvActiveFinalizedJob_Name: TcxGridDBColumn;
    tvActiveFinalizedJob_Location: TcxGridDBColumn;
    tvActiveFinalizedSales_Initial: TcxGridDBColumn;
    tvActiveFinalizedDepartment: TcxGridDBColumn;
    tvActiveFinalizedJobStage: TcxGridDBColumn;
    tvActiveFinalizedBidDate: TcxGridDBColumn;
    tvActiveFinalizedBidAmount: TcxGridDBColumn;
    tvActiveFinalizedbidtype: TcxGridDBColumn;
    tvActiveFinalizedSaleDate: TcxGridDBColumn;
    tvActiveFinalizedSaleAmount: TcxGridDBColumn;
    tvActiveFinalizedFinalizedDate: TcxGridDBColumn;
    tvActiveFinalizedFinalizedAmount: TcxGridDBColumn;
    tvActiveFinalizedLostBidDate: TcxGridDBColumn;
    tvActiveFinalizedLostBidReason: TcxGridDBColumn;
    tvActiveFinalizedawardedto: TcxGridDBColumn;
    tvActiveFinalizedLostSaleDate: TcxGridDBColumn;
    tvActiveBidsJobID: TcxGridDBColumn;
    tvActiveBidsJobNum: TcxGridDBColumn;
    tvActiveBidsPart: TcxGridDBColumn;
    tvActiveBidsTotalTimeOnJob: TcxGridDBColumn;
    tvActiveBidsTotalTimeOnJobEng: TcxGridDBColumn;
    tvActiveBidsSales_Class: TcxGridDBColumn;
    tvActiveBidsContractor: TcxGridDBColumn;
    tvActiveBidsArchitect: TcxGridDBColumn;
    tvActiveBidsDesigner: TcxGridDBColumn;
    tvActiveBidsBuyer: TcxGridDBColumn;
    tvActiveBidsOwner: TcxGridDBColumn;
    tvActiveBidsJob_Name: TcxGridDBColumn;
    tvActiveBidsJob_Location: TcxGridDBColumn;
    tvActiveBidsSales_Initial: TcxGridDBColumn;
    tvActiveBidsDepartment: TcxGridDBColumn;
    tvActiveBidsJobStage: TcxGridDBColumn;
    tvActiveBidsBidDate: TcxGridDBColumn;
    tvActiveBidsBidAmount: TcxGridDBColumn;
    tvActiveBidsbidtype: TcxGridDBColumn;
    tvActiveBidsSaleDate: TcxGridDBColumn;
    tvActiveBidsSaleAmount: TcxGridDBColumn;
    tvActiveBidsFinalizedDate: TcxGridDBColumn;
    tvActiveBidsFinalizedAmount: TcxGridDBColumn;
    tvActiveBidsLostBidDate: TcxGridDBColumn;
    tvActiveBidsLostBidReason: TcxGridDBColumn;
    tvActiveBidsawardedto: TcxGridDBColumn;
    tvActiveBidsLostSaleDate: TcxGridDBColumn;
    tvActiveSalesJobID: TcxGridDBColumn;
    tvActiveSalesJobNum: TcxGridDBColumn;
    tvActiveSalesPart: TcxGridDBColumn;
    tvActiveSalesTotalTimeOnJob: TcxGridDBColumn;
    tvActiveSalesTotalTimeOnJobEng: TcxGridDBColumn;
    tvActiveSalesSales_Class: TcxGridDBColumn;
    tvActiveSalesContractor: TcxGridDBColumn;
    tvActiveSalesArchitect: TcxGridDBColumn;
    tvActiveSalesDesigner: TcxGridDBColumn;
    tvActiveSalesBuyer: TcxGridDBColumn;
    tvActiveSalesOwner: TcxGridDBColumn;
    tvActiveSalesJob_Name: TcxGridDBColumn;
    tvActiveSalesJob_Location: TcxGridDBColumn;
    tvActiveSalesSales_Initial: TcxGridDBColumn;
    tvActiveSalesDepartment: TcxGridDBColumn;
    tvActiveSalesJobStage: TcxGridDBColumn;
    tvActiveSalesBidDate: TcxGridDBColumn;
    tvActiveSalesBidAmount: TcxGridDBColumn;
    tvActiveSalesbidtype: TcxGridDBColumn;
    tvActiveSalesSaleDate: TcxGridDBColumn;
    tvActiveSalesSaleAmount: TcxGridDBColumn;
    tvActiveSalesFinalizedDate: TcxGridDBColumn;
    tvActiveSalesFinalizedAmount: TcxGridDBColumn;
    tvActiveSalesLostBidDate: TcxGridDBColumn;
    tvActiveSalesLostBidReason: TcxGridDBColumn;
    tvActiveSalesawardedto: TcxGridDBColumn;
    tvActiveSalesLostSaleDate: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    qryBusiness: TADODataSet;
    dsBusiness: TDataSource;
    lvActiveBids: TcxGridLevel;
    lvActiveSales: TcxGridLevel;
    tvActiveBids: TcxGridDBTableView;
    tvActiveSales: TcxGridDBTableView;
    qryActiveSales: TADODataSet;
    dsActiveSales: TDataSource;
    qryActiveBids: TADODataSet;
    dsActiveBids: TDataSource;
    tvActiveFinalizedShippedDate: TcxGridDBColumn;
    qryActiveStage: TADODataSet;
    dsActiveStage: TDataSource;
    lvActiveStage: TcxGridLevel;
    tvActiveStage: TcxGridDBTableView;
    tvActiveStageJobID: TcxGridDBColumn;
    tvActiveStageJobNum: TcxGridDBColumn;
    tvActiveStagePart: TcxGridDBColumn;
    tvActiveStageSales_Class: TcxGridDBColumn;
    tvActiveStageContractor: TcxGridDBColumn;
    tvActiveStageArchitect: TcxGridDBColumn;
    tvActiveStageDesigner: TcxGridDBColumn;
    tvActiveStageBuyer: TcxGridDBColumn;
    tvActiveStageOwner: TcxGridDBColumn;
    tvActiveStageJob_Name: TcxGridDBColumn;
    tvActiveStageJob_Location: TcxGridDBColumn;
    tvActiveStageSales_Initial: TcxGridDBColumn;
    tvActiveStageDepartment: TcxGridDBColumn;
    tvActiveStageJobStage: TcxGridDBColumn;
    tvActiveStageLostBidDate: TcxGridDBColumn;
    tvActiveStageLostBidReason: TcxGridDBColumn;
    tvActiveStageawardedto: TcxGridDBColumn;
    tvActiveStageLostSaleDate: TcxGridDBColumn;
    tvActiveStageReportStage: TcxGridDBColumn;
    tvActiveStageStageDate: TcxGridDBColumn;
    tvActiveStageStageAmount: TcxGridDBColumn;
    tvActiveStageLead_Provider: TcxGridDBColumn;
    tvActiveStageLead_Type: TcxGridDBColumn;
    tvActiveStageLead_Category: TcxGridDBColumn;
    tvActiveStageLead_Source: TcxGridDBColumn;
    tvActiveStageMfg_Start: TcxGridDBColumn;
    tvActiveStageShippedDate: TcxGridDBColumn;
    tvActiveStageInstallDate: TcxGridDBColumn;
    tvActiveStageBidSentDate: TcxGridDBColumn;
    tvActiveStageBidSentAmount: TcxGridDBColumn;
    tvActiveStageSoldDate: TcxGridDBColumn;
    tvActiveStageSoldAmount: TcxGridDBColumn;
    tvActiveStageFinalizedDate: TcxGridDBColumn;
    tvActiveStageFinalizeAmount: TcxGridDBColumn;
    tvActiveStageDescription: TcxGridDBColumn;
    tvActiveStageSSSalesRep: TcxGridDBColumn;
    Panel1: TPanel;
    tvActiveStageProducLine: TcxGridDBColumn;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styAccountManager: TcxStyle;
    styAdmin: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styTile: TcxStyle;
    tvActiveBidsKeyID: TcxGridDBColumn;
    tvActiveBidsProductLine: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure grdSalesActiveActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvActiveBidsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvActiveStageEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvActiveStageProducLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);

  private
    { Private declarations }
    procedure LoadActiveBids;
    procedure LoadActiveSales;
    procedure LoadActiveFinalized;
    procedure LoadActiveStage;
  public
    { Public declarations }
    iWeekNumber, iYear: Integer;
    dtDate : TDateTime;
  end;

var
  frmFloorActivityReport: TfrmFloorActivityReport;

implementation

uses uGasBinder, udmFloorActivityReport, uGridOperations, ufrmDayPicker;

{$R *.dfm}

procedure TfrmFloorActivityReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDayPicker = nil then
      Application.CreateForm(TfrmDayPicker, frmDayPicker);

    with frmDayPicker do
    begin
      frmDayPicker.StartDate := dtDate;
      Top:= btnDateRange.Top + 20;
      Left:= btnDateRange.Left + btnDateRange.Width;
    end;

    if frmDayPicker.ShowModal = mrOK then
    begin
      dtDate := frmDayPicker.StartDate;
      lblDateRange.Caption:= 'Date: ' + DateToStr(dtDate) ;
    end;
  finally
    FreeAndNil(frmDayPicker);

    lblDateRange.Caption:= 'Date Ending: ' + DateToStr(dtDate);
    dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Sales Active Report for Date: ' + DateToStr(dtDate);

    if grdSalesActive.ActiveLevel = lvActiveBids then LoadActiveBids;
    if grdSalesActive.ActiveLevel = lvActiveSales then LoadActiveSales;
    if grdSalesActive.ActiveLevel = lvActiveFinalized then LoadActiveFinalized;
    if grdSalesActive.ActiveLevel = lvActiveStage then LoadActiveStage;
  end;
end;

procedure TfrmFloorActivityReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdSalesActive, False, True, True, 'xls');
  end;
end;

procedure TfrmFloorActivityReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0f';
  inherited;
  TdxVisualRefinements.Reset;
  dtDate := Today;
end;

procedure TfrmFloorActivityReport.FormShow(Sender: TObject);
begin
  inherited;
  qryBusiness.Close;
  qryBusiness.Open;

  lblDateRange.Caption:= 'Date Ending: ' + DateToStr(dtDate);
  dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Sales Active Report for Date: ' + DateToStr(dtDate);

  grdSalesActiveActiveTabChanged(grdSalesActive,lvActiveStage);
end;

procedure TfrmFloorActivityReport.grdSalesActiveActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
var
  dOneYear: TDateTime;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  dOneYear := dtDate - 365;

  if ALevel = lvActiveBids then
  begin
    if not(qryActiveBids.Active) then
    begin
      LoadActiveBids;
      tvActiveBids.DataController.Filter.BeginUpdate;
      try
        tvActiveBids.DataController.Filter.Root.Clear;
        tvActiveBids.DataController.Filter.Root.AddItem
              (tvActiveBidsBidDate, foGreaterEqual, DateToStr(dOneYear), DateToStr(dOneYear));
      finally
        tvActiveBids.DataController.Filter.Active := True;
        tvActiveBids.DataController.Filter.EndUpdate;
        SaveGridToRegistry(tvActiveBids);
      end;
    end
    else
      LoadActiveBids;
  end
  else

  if ALevel = lvActiveSales then
  begin
    if not(qryActiveSales.Active) then
    begin
      LoadActiveSales;
      tvActiveSales.DataController.Filter.BeginUpdate;
      try
        tvActiveSales.DataController.Filter.Root.Clear;
        tvActiveSales.DataController.Filter.Root.AddItem
              (tvActiveSalesSaleDate, foGreaterEqual, DateToStr(dOneYear), DateToStr(dOneYear));
      finally
        tvActiveSales.DataController.Filter.Active := True;
        tvActiveSales.DataController.Filter.EndUpdate;
        SaveGridToRegistry(tvActiveSales);
      end;
    end
    else
      LoadActiveSales;
  end
  else
  if ALevel = lvActiveFinalized then
  begin
    if not(qryActiveFinalized.Active) then
    begin
      LoadActiveFinalized;
      SaveGridToRegistry(tvActiveFinalized);
    end
    else
      LoadActiveFinalized;
  end
  else

  if ALevel = lvActiveStage then
  begin
    if not(qryActiveStage.Active) then
    begin
      LoadActiveStage;
      SaveGridToRegistry(tvActiveStage);
    end;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmFloorActivityReport.LoadActiveBids;
var
  dOneYear: TDateTime;
begin
  Screen.Cursor := crSQLWait;
  dOneYear := dtDate - 365;
  qryActiveBids.Close;
  qryActiveBids.Parameters.ParamByName('Date').Value := dtDate;
  qryActiveBids.Open;
  tvActiveBids.DataController.Filter.BeginUpdate;
  try
    tvActiveBids.DataController.Filter.Root.Clear;
    tvActiveBids.DataController.Filter.Root.AddItem
          (tvActiveBidsBidDate, foGreaterEqual, DateToStr(dOneYear), DateToStr(dOneYear));
  finally
    tvActiveBids.DataController.Filter.Active := True;
    tvActiveBids.DataController.Filter.EndUpdate;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmFloorActivityReport.LoadActiveFinalized;
begin
  qryActiveFinalized.Close;
  qryActiveFinalized.Parameters.ParamByName('Date').Value := dtDate;
  qryActiveFinalized.Open;
end;

procedure TfrmFloorActivityReport.LoadActiveSales;
var
  dOneYear: TDateTime;
begin
  Screen.Cursor := crSQLWait;
  dOneYear := dtDate - 365;
  qryActiveSales.Close;
  qryActiveSales.Parameters.ParamByName('Date').Value := dtDate;
  qryActiveSales.Open;
  tvActiveSales.DataController.Filter.BeginUpdate;
  try
    tvActiveSales.DataController.Filter.Root.Clear;
    tvActiveSales.DataController.Filter.Root.AddItem
          (tvActiveSalesSaleDate, foGreaterEqual, DateToStr(dOneYear), DateToStr(dOneYear));
  finally
    tvActiveSales.DataController.Filter.Active := True;
    tvActiveSales.DataController.Filter.EndUpdate;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmFloorActivityReport.LoadActiveStage;
var
  dOneYear: TDateTime;
begin
  Screen.Cursor := crSQLWait;
  dOneYear := dtDate - 365;
  qryActiveStage.Close;
  qryActiveStage.Parameters.ParamByName('Date').Value := dtDate;
  qryActiveStage.Open;

  Screen.Cursor := crDefault;
end;

procedure TfrmFloorActivityReport.tvActiveBidsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmFloorActivityReport.tvActiveStageEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmFloorActivityReport.tvActiveStageProducLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := styFloor;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := styWindow;
end;

end.

