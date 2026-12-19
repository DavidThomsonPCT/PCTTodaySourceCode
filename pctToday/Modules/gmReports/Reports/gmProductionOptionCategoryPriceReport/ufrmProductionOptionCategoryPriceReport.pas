unit ufrmProductionOptionCategoryPriceReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxMemo,
  cxCurrencyEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore, dxPScxCommon,
  cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, cxPC,
  cxContainer, cxLabel, ToolWin, DateUtils, cxDateUtils, cxVariants,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, cxGridExportLink, System.StrUtils,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, cxDBLookupComboBox, dxScrollbarAnnotations,
  dxBarBuiltInMenu, dxUIAClasses, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  System.ImageList, Vcl.ImgList, cxImageList, System.Types,
  System.RegularExpressions;

type
  TfrmProductionOptionCategoryPriceReport = class(TPCTSecureForm)
    cxTabControl1: TcxTabControl;
    grdSelections: TcxGrid;
    tvSelections: TcxGridDBTableView;
    lvSelections: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton3: TToolButton;
    btnDateRange: TToolButton;
    ToolButton5: TToolButton;
    lblDateRange: TcxLabel;
    qryProductionSelections: TFDQuery;
    dsProductionSelections: TDataSource;
    pmPeriod: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    N3: TMenuItem;
    Clear1: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    btnExportToExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryMainCategory: TFDQuery;
    tvSelectionsTrueJobMargin: TcxGridDBColumn;
    tvSelectionsCabinetCost: TcxGridDBColumn;
    tvSelectionsComputerCost: TcxGridDBColumn;
    tvSelectionsFactor: TcxGridDBColumn;
    tvSelectionsTotalCost: TcxGridDBColumn;
    tvSelectionsFinalized_Sales_Amount_Gross: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvLastWeekCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure gvLastWeekDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvSelectionsPriceGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvSelectionsMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure btnExportToExcelClick(Sender: TObject);
    procedure tvSelectionsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvSelectionsCalcTotalOptionsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSelectionsFinalizedSalesAmountGrossStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSelectionsDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
  private
    YearBeginning,
    YearEnding: TDateTime;
    HitColumn, GroupColumn: Integer;
    procedure CreateGridColumns;
    function GetCategory(const aID: String): String;
    function ExtractNumber(const aID: String): string;
    procedure SetGroupFootersCount(const aID: integer);
    procedure SetGroupFootersSumCurr(const aID: integer);
    procedure SetGroupFootersSumCurr2Decimal(const aID: integer);
    procedure SetGroupFootersSumPerc(const aID: integer);
    procedure SetGroupFootersSum(const aID: integer);
    procedure SetGroupFootersSum2Decimal(const aID: integer);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProductionOptionCategoryPriceReport: TfrmProductionOptionCategoryPriceReport;

const
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 3;
  cGroupByYear    = 4;

implementation

uses udmProductionOptionCategoryPriceReport, uGridOperations, ufrmDateRange, ufrmAbout;

{$R *.dfm}

procedure TfrmProductionOptionCategoryPriceReport.btnExportToExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdSelections, False, True, True, 'xls');
  end;
end;

procedure TfrmProductionOptionCategoryPriceReport.CreateGridColumns;
var
  I : integer;
begin
  tvSelections.BeginUpdate;
  tvSelections.ClearItems;
  tvSelections.DataController.CreateAllItems;
  for i := 0 to tvSelections.ColumnCount - 1 do
  begin
    if tvSelections.Columns[i].Caption = 'Builder' then
    begin
      tvSelections.Columns[i].Caption := 'Builder';
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].Width := 95;
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skCount);
      SetGroupFootersCount(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'ProjectName') then
    begin
      tvSelections.Columns[i].Caption := 'Project Name';
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].Width := 95;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'ManagedSelfManaged') then
    begin
      tvSelections.Columns[i].Caption := 'Managed / Self Managed';
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].Width := 95;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'JobNum') then
    begin
      tvSelections.Columns[i].Caption := 'Job #';
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
      tvSelections.Columns[i].Width := 65;
      SetGroupFootersCount(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'Part') then
    begin
      tvSelections.Columns[i].Caption := 'Part';
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].Width := 55;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'Lot_Num') then
    begin
      tvSelections.Columns[i].Caption := 'Lot #';
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].Width := 65;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'Elevation') then
    begin
      tvSelections.Columns[i].Caption := 'Elevation';
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].Width := 65;
      tvSelections.Columns[i].Visible := False;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'GarageLocation') then
    begin
      tvSelections.Columns[i].Caption := 'Garage Loc.';
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].Width := 65;
      tvSelections.Columns[i].Visible := False;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'BuildingNumber') then
    begin
      tvSelections.Columns[i].Caption := 'Building #';
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].Width := 65;
      tvSelections.Columns[i].Visible := False;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'pd_Release') then
    begin
      tvSelections.Columns[i].Caption := 'Release';
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].Width := 65;
      tvSelections.Columns[i].Visible := False;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'pd_BuildSequence') then
    begin
      tvSelections.Columns[i].Caption := 'Build Sequence';
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].Width := 65;
      tvSelections.Columns[i].Visible := False;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'Plan') then
    begin
      tvSelections.Columns[i].Caption := 'Plan';
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].Width := 65;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'LotStatus') then
    begin
      tvSelections.Columns[i].Caption := 'Lot Status';
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].Width := 65;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'BaseHouseAmount') then
    begin
      tvSelections.Columns[i].Caption := 'Base Contract Amount';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := '$,0;($,0)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
      tvSelections.Columns[i].Width := 75;

      SetGroupFootersSumCurr(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'OCIPAmount') then
    begin
      tvSelections.Columns[i].Caption := 'OCIP Amount';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := '$,0;($,0)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 75;
      tvSelections.Columns[i].Visible := False;
      SetGroupFootersSumCurr(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'BuilderCost') then
    begin
      tvSelections.Columns[i].Caption := 'Upgrade Amount';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := '$,0;($,0)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 75;
      SetGroupFootersSumCurr(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'Adjustment') then
    begin
      tvSelections.Columns[i].Caption := 'Adjustment';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 2;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := '$,0.00;($,0.00)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 75;
      tvSelections.Columns[i].Visible := False;
      SetGroupFootersSumCurr2Decimal(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'BuilderContractAmount') then
    begin
      tvSelections.Columns[i].Caption := 'Total Contract Amount';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := '$,0;($,0)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 75;
      SetGroupFootersSumCurr(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'Finalized_Sales_Amount_Gross') then
    begin
      tvSelections.Columns[i].Caption := 'Gross Finalized Amount';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := '$,0;($,0)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 75;
      tvSelections.Columns[i].Visible := False;
      SetGroupFootersSumCurr(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'Finalized_Sales_Amount') then
    begin
      tvSelections.Columns[i].Caption := 'Finalized Amount';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := '$,0;($,0)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 75;
      tvSelections.Columns[i].Visible := False;
      SetGroupFootersSumCurr(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'Finalized_Sales') then
    begin
      tvSelections.Columns[i].Caption := 'Finalized Date';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxDateEditProperties;
      TcxDateEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxDateEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := 'mm/dd/yy';
      tvSelections.Columns[i].Visible := False;
      tvSelections.Columns[i].Width := 72;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'LF_Size_Final') then
    begin
      tvSelections.Columns[i].Caption := 'Final LF';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := ',0;(,0)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 65;
      tvSelections.Columns[i].Visible := False;
      SetGroupFootersSum(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'Factor') then
    begin
      tvSelections.Columns[i].Caption := 'Cabinet Markup';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 2;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := ',0.00;(,0.00)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 65;
      SetGroupFootersSum2Decimal(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'TrueJobMargin') then
    begin
      tvSelections.Columns[i].Caption := 'Job Margin';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 2;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := ',0 %;(,0) %';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 65;
      tvSelections.Columns[i].Visible := False;
      SetGroupFootersSumPerc(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'CabinetCost') then
    begin
      tvSelections.Columns[i].Caption := 'Resulting Cabinet Price';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 2;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := '$,0;($,0)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 75;
      tvSelections.Columns[i].Visible := False;
      SetGroupFootersSumCurr(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'ComputerCost') then
    begin
      tvSelections.Columns[i].Caption := 'Computer Cost';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 2;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := '$,0;($,0)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 75;
      tvSelections.Columns[i].Visible := False;
      SetGroupFootersSumCurr(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'JobMargin') then
    begin
      tvSelections.Columns[i].Caption := 'Job Margin';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 2;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := '$,0;($,0)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 75;
      tvSelections.Columns[i].Visible := False;
      SetGroupFootersSumPerc(i);
    end

    else
    if ContainsText(tvSelections.Columns[i].Caption, 'TotalCost') then
    begin
      tvSelections.Columns[i].Caption := 'Total Cost';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 2;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := '$,0;($,0)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 75;
      tvSelections.Columns[i].Visible := False;
      SetGroupFootersSumCurr(i);
    end
    else

    if ContainsText(tvSelections.Columns[i].Caption, 'PriceLF') then
    begin
      tvSelections.Columns[i].Caption := 'Gross Price per LF';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 2;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := '$,0;($,0)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
      //tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 75;
      tvSelections.Columns[i].Visible := False;
      SetGroupFootersSumCurr(i);
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'SelectionsComplete') then
    begin
      tvSelections.Columns[i].Caption := 'Selections Complete Date';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxDateEditProperties;
      TcxDateEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxDateEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := 'mm/dd/yy';
      tvSelections.Columns[i].Visible := False;
      tvSelections.Columns[i].Width := 72;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'FinalVersionDate') then
    begin
      tvSelections.Columns[i].Caption := 'Final Rev Date';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxDateEditProperties;
      TcxDateEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxDateEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := 'mm/dd/yy';
      tvSelections.Columns[i].Visible := False;
      tvSelections.Columns[i].Width := 72;
      GroupColumn := i;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'FinalVersionBy') then
    begin
      tvSelections.Columns[i].Caption := 'Final Rev By';
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].Visible := False;
      tvSelections.Columns[i].Width := 65;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'VersionNumber') then
    begin
      tvSelections.Columns[i].Caption := 'Version #';
      tvSelections.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      tvSelections.Columns[i].Visible := False;
      tvSelections.Columns[i].Width := 55;
    end
    else
    if ContainsText(tvSelections.Columns[i].Caption, 'ID-') then
    begin
      tvSelections.Columns[i].Caption := GetCategory(tvSelections.Columns[i].Caption);
      tvSelections.Columns[i].HeaderAlignmentHorz := taCenter;
      tvSelections.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvSelections.Columns[i].Properties).DisplayFormat := '$,0;($,0)';
      tvSelections.Columns[i].FooterAlignmentHorz := taCenter;
//      tvSelections.DataController.Summary.FooterSummaryItems.Add(tvSelections.Columns[i],spFooter, skSum);
      tvSelections.Columns[i].Width := 75;
      SetGroupFootersSumCurr(i);
    end;
  end;
  tvSelections.EndUpdate;
end;

procedure TfrmProductionOptionCategoryPriceReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  Self.ShowStatusMsg('Loading finalized view...');
  dxComponentPrinter1Link1.ReportTitle.Text := 'Finalized Sales';

  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);

  if (cxTabControl1.TabIndex < 2) then
    tvSelections.Columns[GroupColumn].DateTimeGrouping := dtgbyDate
  else
    tvSelections.Columns[GroupColumn].DateTimeGrouping := dtgbyDateAndTime;

  if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 5) then
  begin
    tvSelections.Columns[GroupColumn].GroupIndex := 0;
    tvSelections.DateTimeHandling.Grouping := dtgByDateAndTime;
  end;

  tvSelections.Columns[GroupColumn].Tag := 0;
  if cxTabControl1.TabIndex = 2 then tvSelections.Columns[GroupColumn].Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 3 then tvSelections.Columns[GroupColumn].Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 4 then tvSelections.Columns[GroupColumn].Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 5 then tvSelections.Columns[GroupColumn].Tag := cGroupByYear;
  if cxTabControl1.TabIndex = 6 then tvSelections.Columns[GroupColumn].GroupIndex := 0;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  qryProductionSelections.Close;
  if (cxtabControl1.TabIndex = 0) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now));
    WeekEnding    := EndOfTheWeek(DateOf(Now));
    qryProductionSelections.ParamByName('StartDate').Value := WeekBeginning;
    qryProductionSelections.ParamByName('EndDate').Value := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  else
  if  (cxtabControl1.TabIndex = 1) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
    WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
    qryProductionSelections.ParamByName('StartDate').Value := WeekBeginning;
    qryProductionSelections.ParamByName('EndDate').Value := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  else
  begin
    qryProductionSelections.ParamByName('StartDate').Value := YearBeginning;
    qryProductionSelections.ParamByName('EndDate').Value := YearEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  end;

  qryProductionSelections.Open;
  PCTCollapseAll1.Click;
  Screen.Cursor:= crDefault;
  Self.ShowStatusMsg(' ');
end;

procedure TfrmProductionOptionCategoryPriceReport.FormCreate(Sender: TObject);
begin
  FormRev := '2.0r';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
end;

procedure TfrmProductionOptionCategoryPriceReport.FormShow(Sender: TObject);
begin
  inherited;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  qryMainCategory.Close;
  qryMainCategory.Open();

  qryProductionSelections.Close;
  qryProductionSelections.Open();

  CreateGridColumns;
  cxTabControl1Change(Self);
  tvSelections.DataController.Groups.FullExpand;
  tvSelections.Controller.FocusedRowIndex := 0;

  tvSelections.DataController.Filter.BeginUpdate;
  try
    tvSelections.DataController.Filter.Root.Clear;
    tvSelections.DataController.Filter.Root.AddItem
          (tvSelectionsFactor, foNotEqual, NULL ,'');
  finally
    tvSelections.DataController.Filter.Active := True;
    tvSelections.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvSelections);
end;

procedure TfrmProductionOptionCategoryPriceReport.gvLastWeekCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvSelections.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvSelections.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cGroupByWeek}) and
       (TcxGridDBTableView(lvSelections.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else if (Pos(TcxGridDBTableView(lvSelections.GridView).Items[I].Caption, AViewInfo.Text) > 0 {=cGroupByMonth}) and
      (TcxGridDBTableView(lvSelections.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else if (Pos(TcxGridDBTableView(lvSelections.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cGroupByQuarter}) and
      (TcxGridDBTableView(lvSelections.GridView).Items[I].Tag = cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else if (Pos(TcxGridDBTableView(lvSelections.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cGroupByYear}) and
      (TcxGridDBTableView(lvSelections.GridView).Items[I].Tag = cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;    // for
end;

procedure TfrmProductionOptionCategoryPriceReport.gvLastWeekDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvSelections.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvSelections.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvSelections.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else
    if (TcxGridDBTableView(lvSelections.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvSelections.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvSelections.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else
    if (TcxGridDBTableView(lvSelections.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvSelections.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvSelections.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else
    if (TcxGridDBTableView(lvSelections.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvSelections.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvSelections.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := AYear - AYear2;
    end
    // default compare
    else
    if VarType(V1) = varNull then
    begin
      if VarType(V2) = varNull then
        Compare := 0
      else
        Compare := 1
      end
      else
      if VarType(V2) = varNull then
        Compare := -1
      else
        Compare := VarCompare(V1, V2);
end;

function TfrmProductionOptionCategoryPriceReport.GetCategory(
  const aID: String): String;
var
  iID: integer;
begin
  iID := StrTointDef(ExtractNumber(aID),0);
  Result := 'No Category Found';
  if qryMainCategory.Locate('ID',iID,[]) then
    Result := qryMainCategory.FieldByName('Description').AsString;
end;

function TfrmProductionOptionCategoryPriceReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := -1;
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else if (i >= 4) and (i <= 6) then
    iQtr := 2
  else if (i >= 7) and (i <= 9) then
    iQtr := 3
  else if (i >= 10) and (i <= 12) then
    iQtr := 4;
    
   sQtr := IntToStr(iQtr);
   i := dxGetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;

procedure TfrmProductionOptionCategoryPriceReport.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdSelections.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmProductionOptionCategoryPriceReport.GroupThisColumnByDay1Click(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdSelections.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp)
end;

procedure TfrmProductionOptionCategoryPriceReport.GroupThisColumnByMonth1Click(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdSelections.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmProductionOptionCategoryPriceReport.GroupThisColumnByWeek1Click(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdSelections.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmProductionOptionCategoryPriceReport.GroupThisColumnByYear1Click(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdSelections.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

function TfrmProductionOptionCategoryPriceReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
end;

procedure TfrmProductionOptionCategoryPriceReport.tvSelectionsCalcTotalOptionsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UpgradeColumn: TcxCustomGridTableItem;
  sCellValue: String;
  fUpgradeValue, fCellValue: Currency;
begin
  inherited;
  UpgradeColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('UpgradeAmount');
  fUpgradeValue := 0;
  fCellValue := 0;

  sCellValue := VarToStr(ARecord.Values[Aitem.Index]);
  fCellValue := StrToFloatDef(sCellValue,0);

  if (UpgradeColumn <> nil) then
  begin
    fUpgradeValue := StrToFloatDef(VarToStr(ARecord.Values[UpgradeColumn.Index]),0);
  end;
  if fCellValue <> fUpgradeValue then aStyle := dmProductionOptionCategoryPriceReport.styRed;
end;

procedure TfrmProductionOptionCategoryPriceReport.tvSelectionsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductionOptionCategoryPriceReport.tvSelectionsDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  procedure CalcFooterSummary;
  var
    V1, V2, V3, V4, AResult, BResult: Variant;
    ColCabCost, ColCompCost, ColFactor, ColTrueJobMargin, ColFinalGross, ColTotalCost: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if lvSelections.GridView = tvSelections then
    begin
      ColCabCost  := tvSelectionsCabinetCost;
      ColCompCost := tvSelectionsComputerCost;
      ColFactor   := tvSelectionsFactor;
      ColTrueJobMargin  := tvSelectionsTrueJobMargin;
      ColFinalGross  := tvSelectionsFinalized_Sales_Amount_Gross;
      ColTotalCost  := tvSelectionsTotalCost;
    end;

    ASummary := lvSelections.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCompCost)];
    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalGross)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTotalCost)];

    //Cabinet Markup
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');

    //Job Margin
    if (NOT VarIsNull(V3)) AND (NOT VarIsNull(V4)) then
    begin
      BResult := 0;
      if (V3 > 0) then BResult :=   (((V3 - V4)/ V3) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColTrueJobMargin)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColTrueJobMargin)] := strToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvSelections.GridView = tvSelections then
        Result := tvSelections.DataController.Groups
      end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, V4, AResult, BResult: Variant;
      ColCabCost, ColCompCost, ColFactor, ColTrueJobMargin, ColFinalGross, ColTotalCost: TcxGridColumn;
      ASummaryItems: TcxDataSummaryItems;
    begin
      // year to date view
      if lvSelections.GridView = tvSelections then
      begin
        ColCabCost  := tvSelectionsCabinetCost;
        ColCompCost := tvSelectionsComputerCost;
        ColFactor   := tvSelectionsFactor;
        ColTrueJobMargin  := tvSelectionsTrueJobMargin;
        ColFinalGross  := tvSelectionsFinalized_Sales_Amount_Gross;
        ColTotalCost  := tvSelectionsTotalCost;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colCabCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colCompCost)];
      AResult := 0;
      if (V2 > 0) then AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;

      //True Job Margin
      V3 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinalGross)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTotalCost)];
      BResult := 0;
      if (V3 > 0) then BResult :=   (((V3 - V4) / V3) * 100);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTrueJobMargin)] := BResult;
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

// perform the summary calculations.

begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmProductionOptionCategoryPriceReport.tvSelectionsFinalizedSalesAmountGrossStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  TotalColumn: TcxCustomGridTableItem;
  sCellValue: String;
  fTotalValue, fCellValue: Currency;
begin
  inherited;
  TotalColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Finalized_Sales_Amount_Gross');
  fTotalValue := 0;
  fCellValue := 0;

  sCellValue := VarToStr(ARecord.Values[Aitem.Index]);
  fCellValue := StrToFloatDef(sCellValue,0);

  if (TotalColumn <> nil) then
  begin
    fTotalValue := StrToFloatDef(VarToStr(ARecord.Values[TotalColumn.Index]),0);
  end;
  if fCellValue <> fTotalValue then aStyle := dmProductionOptionCategoryPriceReport.styRed;
end;

procedure TfrmProductionOptionCategoryPriceReport.tvSelectionsMouseDown(
  Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight)  then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end
    end;
  end;
end;

procedure TfrmProductionOptionCategoryPriceReport.tvSelectionsPriceGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  fPrice: Double;
begin
  inherited;
  if TryStrToFloat(AText, fPrice) then AText := FormatCurr('$,0',fPrice);
end;

procedure TfrmProductionOptionCategoryPriceReport.SetGroupFootersCount(
  const aID: integer);
var
  aSummaryItem, aTotalItem: TcxDataSummaryItem;
  x, t: TcxGridDBTableSummaryItem;
begin
  aSummaryItem := tvSelections.DataController.Summary.DefaultGroupSummaryItems.Add;
  x := TcxGridDBTableSummaryItem(ASummaryItem);
  x.Column := tvSelections.Columns[aID];
  x.Format := ',0;(,0)';
  x.Kind := skCount;
  x.Position := spFooter;

  aTotalItem := tvSelections.DataController.Summary.FooterSummaryItems.Add;
  t := TcxGridDBTableSummaryItem(aTotalItem);
  t.Format := ',0;(,0)';
  t.Column := tvSelections.Columns[aID];
  t.Kind := skCount;
  t.Position := spFooter;
end;

procedure TfrmProductionOptionCategoryPriceReport.SetGroupFootersSum(
  const aID: integer);
var
  aSummaryItem: TcxDataSummaryItem;
  x: TcxGridDBTableSummaryItem;
begin
  aSummaryItem := tvSelections.DataController.Summary.DefaultGroupSummaryItems.Add;
  x := TcxGridDBTableSummaryItem(ASummaryItem);
  x.Column := tvSelections.Columns[aID];
  x.Format := ',0;(,0)';
  x.Kind := skSum;
  x.Position := spFooter;
end;

procedure TfrmProductionOptionCategoryPriceReport.SetGroupFootersSum2Decimal(
  const aID: integer);
var
  aSummaryItem, aTotalItem: TcxDataSummaryItem;
  x, t: TcxGridDBTableSummaryItem;
begin
  aSummaryItem := tvSelections.DataController.Summary.DefaultGroupSummaryItems.Add;
  x := TcxGridDBTableSummaryItem(aSummaryItem);
  x.Format := ',0.00;(,0.00)';
  x.Column := tvSelections.Columns[aID];
  x.Kind := skSum;
  x.Position := spFooter;

  aTotalItem := tvSelections.DataController.Summary.FooterSummaryItems.Add;
  t := TcxGridDBTableSummaryItem(aTotalItem);
  t.Format := ',0.00;(,0.00)';
  t.Column := tvSelections.Columns[aID];
  t.Kind := skSum;
  t.Position := spFooter;
end;

procedure TfrmProductionOptionCategoryPriceReport.SetGroupFootersSumCurr(
  const aID: integer);
var
  aSummaryItem, aTotalItem: TcxDataSummaryItem;
  x, t: TcxGridDBTableSummaryItem;
begin
  aSummaryItem := tvSelections.DataController.Summary.DefaultGroupSummaryItems.Add;
  x := TcxGridDBTableSummaryItem(aSummaryItem);
  x.Format := '$,0;($,0)';
  x.Column := tvSelections.Columns[aID];
  x.Kind := skSum;
  x.Position := spFooter;

  aTotalItem := tvSelections.DataController.Summary.FooterSummaryItems.Add;
  t := TcxGridDBTableSummaryItem(aTotalItem);
  t.Format := '$,0;($,0)';
  t.Column := tvSelections.Columns[aID];
  t.Kind := skSum;
  t.Position := spFooter;
end;

procedure TfrmProductionOptionCategoryPriceReport.SetGroupFootersSumCurr2Decimal(
  const aID: integer);
var
  aSummaryItem, aTotalItem: TcxDataSummaryItem;
  x, t: TcxGridDBTableSummaryItem;
begin
  aSummaryItem := tvSelections.DataController.Summary.DefaultGroupSummaryItems.Add;
  x := TcxGridDBTableSummaryItem(aSummaryItem);
  x.Format := '$,0.00;($,0.00)';
  x.Column := tvSelections.Columns[aID];
  x.Kind := skSum;
  x.Position := spFooter;

  aTotalItem := tvSelections.DataController.Summary.FooterSummaryItems.Add;
  t := TcxGridDBTableSummaryItem(aTotalItem);
  t.Format := '$,0.00;($,0.00)';
  t.Column := tvSelections.Columns[aID];
  t.Kind := skSum;
  t.Position := spFooter;
end;

procedure TfrmProductionOptionCategoryPriceReport.SetGroupFootersSumPerc(
  const aID: integer);
var
  aSummaryItem, aTotalItem: TcxDataSummaryItem;
  x, t: TcxGridDBTableSummaryItem;
begin
  aSummaryItem := tvSelections.DataController.Summary.DefaultGroupSummaryItems.Add;
  x := TcxGridDBTableSummaryItem(aSummaryItem);
  x.Format := ',0 %;(,0) %';
  x.Column := tvSelections.Columns[aID];
  x.Kind := skSum;
  x.Position := spFooter;

  aTotalItem := tvSelections.DataController.Summary.FooterSummaryItems.Add;
  t := TcxGridDBTableSummaryItem(aTotalItem);
  t.Format := ',0 %;($,0) %';
  t.Column := tvSelections.Columns[aID];
  t.Kind := skSum;
  t.Position := spFooter;
end;

function TfrmProductionOptionCategoryPriceReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),StartMonthOfQuarter(Adate), 1);
end; 

function TfrmProductionOptionCategoryPriceReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

function TfrmProductionOptionCategoryPriceReport.ExtractNumber(
  const aID: String): String;
begin
  Result := TRegEx.Match(aID, '\d+').Value;
end;

procedure TfrmProductionOptionCategoryPriceReport.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  frmDateRange:= TfrmDateRange.Create(Self);
  try
    with frmDateRange do
    begin
      Top:= btnDateRange.Top + 20;
      Left:= btnDateRange.Left + btnDateRange.Width;
    end;   
    
    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
    cxTabControl1Change(Self);
  end;  // try/finally
end;

end.
