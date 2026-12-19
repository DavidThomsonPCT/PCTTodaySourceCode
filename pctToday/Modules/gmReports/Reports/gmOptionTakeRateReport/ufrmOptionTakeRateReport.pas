unit ufrmOptionTakeRateReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, cxMemo, cxPC, cxContainer, cxLabel,
  System.UiTypes;

type
  TfrmOptionTakeRateReport = class(TPCTSecureForm)
    tvReport: TcxGridDBTableView;
    lvReport: TcxGridLevel;
    grdReport: TcxGrid;
    dsReport: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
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
    SaveDialog1: TSaveDialog;
    qryReport: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    ToolButton4: TToolButton;
    tvReportBuilder: TcxGridDBColumn;
    tvReportProgramName: TcxGridDBColumn;
    tvReportProjectName: TcxGridDBColumn;
    tvReportCompanyOptionCode: TcxGridDBColumn;
    tvReportBuilderOptionCode: TcxGridDBColumn;
    tvReportProgramOptionCode: TcxGridDBColumn;
    tvReportMainCategory: TcxGridDBColumn;
    tvReportSubCategory: TcxGridDBColumn;
    tvReportDescription: TcxGridDBColumn;
    tvReportProjectOptionsID: TcxGridDBColumn;
    tvReportProjectID: TcxGridDBColumn;
    tvReportNumberOfUnits: TcxGridDBColumn;
    tvReportSelectedCount: TcxGridDBColumn;
    tvReportBuilderPrice: TcxGridDBColumn;
    tvReportID: TcxGridDBColumn;
    tvReportTakeRate: TcxGridDBColumn;
    tvReportCompanyOptionDescription: TcxGridDBColumn;
    tvReportTotalNoOfUnits: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure tvReportDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmOptionTakeRateReport: TfrmOptionTakeRateReport;

implementation

uses uGasBinder, uGridOperations, udmOptionTakeRateReport, ufrmDateRange;

{$R *.dfm}

procedure TfrmOptionTakeRateReport.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmOptionTakeRateReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0e';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmOptionTakeRateReport.FormShow(Sender: TObject);
begin
  inherited;

  qryReport.Close;
  qryReport.Open();

  tvReport.DataController.Groups.FullExpand;
  tvReport.Controller.FocusedRowIndex := 0;
end;

procedure TfrmOptionTakeRateReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmOptionTakeRateReport.tvReportDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  {$region 'Calc Footer Summaries'}
  procedure CalcFooterSummary;
  var
    V1, V2, AResult: Variant;
    colTakeRate, colSelectedCount, colNumberOfLots : TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if lvReport.GridView = tvReport then
    begin
      colTakeRate  := tvReportTakeRate;
      colSelectedCount := tvReportSelectedCount;
      colNumberOfLots := tvReportNumberOfUnits;
    end;

    ASummary := lvReport.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSelectedCount)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colNumberOfLots)];

    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2) * 100;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colTakeRate)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colTakeRate)] := strToFloat('0.0');
  end;
  {$endregion}

  {$region'Calc Group Summaries}
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvReport.GridView = tvReport then Result := tvReport.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colTakeRate, colSelectedCount, colNumberOfLots : TcxGridColumn;
    begin
      // year to date view
      if lvReport.GridView = tvReport then
      begin
        colTakeRate  := tvReportTakeRate;
        colSelectedCount := tvReportSelectedCount;
        colNumberOfLots := tvReportNumberOfUnits;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSelectedCount)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colNumberOfLots)];
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2) * 100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colTakeRate)] := AResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;
  {$endregion}

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmOptionTakeRateReport.tvReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.

