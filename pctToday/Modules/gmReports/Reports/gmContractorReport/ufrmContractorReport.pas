unit ufrmContractorReport;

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
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxHyperLinkEdit,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, dxUIAClasses;

type
  TfrmContractorReport = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvContractorReport: TcxGridDBTableView;
    lvContractorReport: TcxGridLevel;
    grdContractorReport: TcxGrid;
    qry: TADODataSet;
    ds: TDataSource;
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
    tvContractorReportID: TcxGridDBColumn;
    tvContractorReportBusinessType: TcxGridDBColumn;
    tvContractorReportName: TcxGridDBColumn;
    tvContractorReportSales_Person: TcxGridDBColumn;
    tvContractorReportSchDaysBetweenFollowUp: TcxGridDBColumn;
    tvContractorReportLeadTimeRank: TcxGridDBColumn;
    tvContractorReport2021_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2020_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2019_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2018_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2017_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2016_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2015_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2014_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2013_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2012_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2011_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2010_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2009_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2008_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2007_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2006_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2005_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2004_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2003_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2002_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2001_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2000_Finalized_Sales: TcxGridDBColumn;
    tvContractorReportActiveBidAmount: TcxGridDBColumn;
    tvContractorReportActiveSalesAmount: TcxGridDBColumn;
    tvContractorReportPast3YrsFinalized: TcxGridDBColumn;
    tvContractorReportPast3YrsMargin: TcxGridDBColumn;
    tvContractorReportPast3YrsSalesRatio: TcxGridDBColumn;
    tvContractorReportPast3YrsSalesRework: TcxGridDBColumn;
    tvContractorReportPast3YrsRevPerDEhours: TcxGridDBColumn;
    tvContractorReportDocsAvailable: TcxGridDBColumn;
    tvContractorReportBusinessFolderLink: TcxGridDBColumn;
    tvContractorReportCurrent_Years_Volume: TcxGridDBColumn;
    tvContractorReportLast_Years_Volume: TcxGridDBColumn;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    tvContractorReportTotalReworkAmount3Yrs: TcxGridDBColumn;
    tvContractorReportTotalShippedAmount3Yrs: TcxGridDBColumn;
    tvContractorReportTotalLostBidAmount3Yrs: TcxGridDBColumn;
    tvContractorReportPast3YrsComputer: TcxGridDBColumn;
    tvContractorReportPast3YrsCabinet: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvContractorReportPast3YrsJobDEHours: TcxGridDBColumn;
    tvContractorReport2022_Finalized_Sales: TcxGridDBColumn;
    tvContractorReport2023_Finalized_Sales: TcxGridDBColumn;
    tvContractorReportColumn1: TcxGridDBColumn;
    tvContractorReport2024_Finalized_Sales: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvContractorReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvContractorReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvContractorReportDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);

  private
    { Private declarations }
    procedure GetBusinessTypeData;
  public
    { Public declarations }
  end;

var
  frmContractorReport: TfrmContractorReport;

implementation

uses uGasBinder, udmContractorReport, uGridOperations;

{$R *.dfm}

procedure TfrmContractorReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0j';
  inherited;
end;

procedure TfrmContractorReport.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvContractorReport);
  GetBusinessTypeData;
end;

procedure TfrmContractorReport.GetBusinessTypeData;
begin
  qry.Close;
  qry.Open;
end;

procedure TfrmContractorReport.tvContractorReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContractorReport.tvContractorReportDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  procedure CalcFooterSummary;
  var
    VLostBid, VShipped, VReWork, VDEhours, VComputerCost, VCabinetCost, VFinalSales, AResult: Variant;
    ColMargin, ColSalesRatio, ColSalesRework, ColRevPerDEhours, ColLast3YrsFinalSales: TcxGridColumn;
    ColLostBidAmount3Yrs, ColShippedAmount3Yrs, ColReworkAmount3Yrs, ColJobDEHours, ColComputerCost, ColCabinetCost: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    // year to date view
    if lvContractorReport.GridView = tvContractorReport then
    begin
      ColMargin := tvContractorReportPast3YrsMargin;
      ColSalesRatio := tvContractorReportPast3YrsSalesRatio;
      ColSalesRework := tvContractorReportPast3YrsSalesRework;
      ColRevPerDEhours := tvContractorReportPast3YrsRevPerDEhours;
      ColLast3YrsFinalSales := tvContractorReportPast3YrsFinalized;

      ColLostBidAmount3Yrs := tvContractorReportTotalLostBidAmount3Yrs;
      ColShippedAmount3Yrs := tvContractorReportTotalShippedAmount3Yrs;
      ColReworkAmount3Yrs := tvContractorReportTotalReworkAmount3Yrs;
      ColJobDEHours := tvContractorReportPast3YrsJobDEHours;
      ColCabinetCost := tvContractorReportPast3YrsCabinet;
      ColComputerCost := tvContractorReportPast3YrsComputer;
    end;

    ASummary := lvContractorReport.GridView.DataController.Summary;

    VLostBid := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColLostBidAmount3Yrs)];
    VShipped := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColShippedAmount3Yrs)];
    VReWork  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColReworkAmount3Yrs)];
    VDEhours := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColJobDEHours)];
    VCabinetCost := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabinetCost)];
    VComputerCost := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColComputerCost)];
    VFinalSales := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColLast3YrsFinalSales)];

    //margin
    if not(VarIsNull(VCabinetCost))and not(VarIsNull(VComputerCost)) then
    begin
      AResult := 0;
      if (VComputerCost > 0) then AResult := (VCabinetCost / VComputerCost);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColMargin)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColMargin)] := strToFloat('0.00');

    //Sales Ratio
    if not(VarIsNull(VFinalSales)) and not(VarIsNull(VLostBid)) then
    begin
      AResult := 0;
      if ((VFinalSales + VLostBid) > 0) then AResult := ((VFinalSales / (VFinalSales + VLostBid)) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSalesRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSalesRatio)] := strToFloat('0.00');

    //Rework Ratio
    if not(VarIsNull(VShipped)) and not(VarIsnull(VReWork))then
    begin
      AResult := 0;
      if (VShipped > 0) then AResult := (VReWork / VShipped) * 100.00;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSalesRework)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSalesRework)] := strToFloat('0.00');

    //Rev Per DE Hrs
    if not(VarIsNull(VFinalSales)) and not(VarIsNull(VDEhours)) then
    begin
      AResult := 0;
      if (VDEhours > 0) then AResult := (VFinalSales / VDEhours);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColRevPerDEhours)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColRevPerDEhours)] := strToFloat('0.00');

  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvContractorReport.GridView = tvContractorReport then Result := tvContractorReport.DataController.Groups;
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      VLostBid, VShipped, VReWork, VDEhours, VComputerCost, VCabinetCost, VFinalSales, AResult: Variant;
      ColMargin, ColSalesRatio, ColSalesRework, ColRevPerDEhours, ColLast3YrsFinalSales: TcxGridColumn;
      ColLostBidAmount3Yrs, ColShippedAmount3Yrs, ColReworkAmount3Yrs, ColJobDEHours, ColComputerCost, ColCabinetCost: TcxGridColumn;
      ASummaryItems: TcxDataSummaryItems;
    begin
      // year to date view
      if lvContractorReport.GridView = tvContractorReport then
      begin
        ColMargin := tvContractorReportPast3YrsMargin;
        ColSalesRatio := tvContractorReportPast3YrsSalesRatio;
        ColSalesRework := tvContractorReportPast3YrsSalesRework;
        ColRevPerDEhours := tvContractorReportPast3YrsRevPerDEhours;
        ColLast3YrsFinalSales := tvContractorReportPast3YrsFinalized;

        ColLostBidAmount3Yrs := tvContractorReportTotalLostBidAmount3Yrs;
        ColShippedAmount3Yrs := tvContractorReportTotalShippedAmount3Yrs;
        ColReworkAmount3Yrs := tvContractorReportTotalReworkAmount3Yrs;
        ColJobDEHours := tvContractorReportPast3YrsJobDEHours;
        ColCabinetCost := tvContractorReportPast3YrsCabinet;
        ColComputerCost := tvContractorReportPast3YrsComputer;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      VLostBid := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColLostBidAmount3Yrs)];
      VShipped := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColShippedAmount3Yrs)];
      VReWork  := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColReworkAmount3Yrs)];
      VDEhours := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColJobDEHours)];
      VCabinetCost := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColCabinetCost)];
      VComputerCost := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColComputerCost)];
      VFinalSales := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColLast3YrsFinalSales)];
      AResult := 0;

      //margin
      if not(VarIsNull(VCabinetCost)) and not(VarIsNull(VComputerCost))then
      begin
        AResult := 0;
        if (VComputerCost > 0) then AResult := (VCabinetCost / VComputerCost);
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColMargin)] := AResult;
      end;

      //Sales Ratio
      if not(VarIsNull(VShipped)) and not(VarIsNull(VLostBid)) and not(VarIsNull(VFinalSales)) then
      begin
        AResult := 0;
        if ((VFinalSales + VLostBid) > 0) then AResult := ((VFinalSales / (VFinalSales + VLostBid)) * 100);
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColSalesRatio)] := AResult;
      end;

      //Rework Ratio
      if not(VarIsNull(VShipped)) and not(VarIsNull(VReWork)) then
      begin
        AResult := 0;
        if (VShipped > 0) then AResult := (VReWork / VShipped) * 100.00;
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColSalesRework)] := AResult;
      end;

      //Rev Per DE Hrs
      if not(VarIsNull(VDEhours)) and not(VarIsNull(VFinalSales)) then
      begin
        AResult := 0;
        if (VDEhours > 0) then AResult := (VFinalSales / VDEhours);
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColRevPerDEhours)] := AResult;
      end;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmContractorReport.tvContractorReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvContractorReportBusinessFolderLink then AAllow := True;
end;

end.




