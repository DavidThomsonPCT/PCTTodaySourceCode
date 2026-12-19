unit ufrmDepartmentBaselineVarianceReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxSkinscxPCPainter, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar, cxCalc, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxPC, dxPSCore, dxPScxCommon,
   cxGridCustomPopupMenu, cxGridPopupMenu, cxContainer, cxLabel,
  ToolWin, cxGridExportLink, DateUtils, cxDateUtils, PCTExpandAll,
  PCTCollapseAll, cxVariants, PCTPageSetup, PCTPrintPreview, PCTPrint,
  JvCreateProcess, cxDBLookupComboBox, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, Data.Win.ADODB, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGridBandedTableView,
  cxGridDBBandedTableView, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmDepartmentBaselineVarianceReport = class(TPCTSecureForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    SaveDialog1: TSaveDialog;
    JvCreateProcess: TJvCreateProcess;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnResetFilters: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    ToolButton3: TToolButton;
    lblDateRange: TcxLabel;
    dsReport: TDataSource;
    qryReport: TFDQuery;
    grdReport: TcxGrid;
    lvReport: TcxGridLevel;
    btvReport: TcxGridDBBandedTableView;
    btvReportJobID: TcxGridDBBandedColumn;
    btvReportJobNum: TcxGridDBBandedColumn;
    btvReportPart: TcxGridDBBandedColumn;
    btvReportMfgStart: TcxGridDBBandedColumn;
    btvReportDBBandedColumn01EngineeringActual: TcxGridDBBandedColumn;
    btvReportDBBandedColumn01EngineeringEstimate: TcxGridDBBandedColumn;
    btvReportDBBandedColumn02MillingActual: TcxGridDBBandedColumn;
    btvReportDBBandedColumn02MillingEstimate: TcxGridDBBandedColumn;
    btvReportDBBandedColumn03FaceFrameActual: TcxGridDBBandedColumn;
    btvReportDBBandedColumn03FaceFrameEstimate: TcxGridDBBandedColumn;
    btvReportDBBandedColumn04NailingActual: TcxGridDBBandedColumn;
    btvReportDBBandedColumn04NailingEstimate: TcxGridDBBandedColumn;
    btvReportDBBandedColumn041SandingActual: TcxGridDBBandedColumn;
    btvReportDBBandedColumn041SandingEstimate: TcxGridDBBandedColumn;
    btvReportDBBandedColumn05DoorActual: TcxGridDBBandedColumn;
    btvReportDBBandedColumn05DoorEstimate: TcxGridDBBandedColumn;
    btvReportDBBandedColumn06CustomActual: TcxGridDBBandedColumn;
    btvReportDBBandedColumn06CustomEstimate: TcxGridDBBandedColumn;
    btvReportDBBandedColumn07FinishingActual: TcxGridDBBandedColumn;
    btvReportDBBandedColumn07FinishingEstimate: TcxGridDBBandedColumn;
    btvReportDBBandedColumn08FinalAssemblyActual: TcxGridDBBandedColumn;
    btvReportDBBandedColumn08FinalAssemblyEstimate: TcxGridDBBandedColumn;
    btvReportDBBandedColumn09MoldingActual: TcxGridDBBandedColumn;
    btvReportDBBandedColumn09MoldingEstimate: TcxGridDBBandedColumn;
    btvReportDBBandedColumn10StorageActual: TcxGridDBBandedColumn;
    btvReportDBBandedColumn10StorageEstimate: TcxGridDBBandedColumn;
    btvReportEngineeringVariance: TcxGridDBBandedColumn;
    btvReportMillingVariance: TcxGridDBBandedColumn;
    btvReportFaceFrameVariance: TcxGridDBBandedColumn;
    btvReportNailingVariance: TcxGridDBBandedColumn;
    btvReportSandingVariance: TcxGridDBBandedColumn;
    btvReportDoorVariance: TcxGridDBBandedColumn;
    btvReportCustomVariance: TcxGridDBBandedColumn;
    btvReportFinishingVariance: TcxGridDBBandedColumn;
    btvReportFinalVariance: TcxGridDBBandedColumn;
    btvReportMoldingVariance: TcxGridDBBandedColumn;
    btvReportStorageVariance: TcxGridDBBandedColumn;
    btvReportTotalActual: TcxGridDBBandedColumn;
    btvReportTotalEstimate: TcxGridDBBandedColumn;
    btvReportTotalVariance: TcxGridDBBandedColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvReportCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvOverviewDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure btvReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btvReportDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure btvReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btvReportCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure btvReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
  end;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmDepartmentBaselineVarianceReport: TfrmDepartmentBaselineVarianceReport;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses
  udmDepartmentBaselineVarianceReport, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout,
  uAssocExec, pctUserClass, uGasBinder, ufrmProgress, udmGasBinder;

{$R *.dfm}

// implement a date range
procedure TfrmDepartmentBaselineVarianceReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    frmDateRange.Top:= btnDateRange.Top + 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);
    end;
  finally
    FreeAndNil(frmDateRange);
  end;
end;

procedure TfrmDepartmentBaselineVarianceReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmDepartmentBaselineVarianceReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmDepartmentBaselineVarianceReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvReport.GridView));
  btnRefresh.Click;
end;

procedure TfrmDepartmentBaselineVarianceReport.btvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDepartmentBaselineVarianceReport.btvReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvReport.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByWeek}) and
         (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) > 0 {=cRangeByMonth}) and
        (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByQuarter}) and
        (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByYear}) and
        (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;    // for
end;

procedure TfrmDepartmentBaselineVarianceReport.btvReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group records with the same week
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
  end
  //group records with the same month
  else
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
  end
  //group records with the same year
  else
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmDepartmentBaselineVarianceReport.btvReportDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  // calc footer summaries
  procedure CalcFooterSummary;
  var
    V1, V2,AResult, BResult: Variant;
    colEngAct, colEngEst, colEngVar, colMillAct, colMillEst, colMillVar,
    colFaceAct, colFaceEst, colFaceVar, colNailAct, colNailEst, colNailVar,
    colSandAct, colSandEst, colSandVar, colDoorAct, colDoorEst, colDoorVar,
    colCustomAct, colCustomEst, colCustomVar, colFinishAct, colFinishEst, colFinishVar,
    colFinalAct, colFinalEst, colFinalVar, colMoldAct, colMoldEst, colMoldVar,
    colStorAct, colStorEst, colStorVar,colTotalAct, colTotalEst, colTotalVar: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if lvReport.GridView = btvReport then
    begin
      colEngAct := btvReportDBBandedColumn01EngineeringActual;
      colEngEst := btvReportDBBandedColumn01EngineeringEstimate;
      colEngVar := btvReportEngineeringVariance;
      colMillAct := btvReportDBBandedColumn02MillingActual;
      colMillEst := btvReportDBBandedColumn02MillingEstimate;
      colMillVar := btvReportMillingVariance;
      colFaceAct := btvReportDBBandedColumn03FaceFrameActual;
      colFaceEst := btvReportDBBandedColumn03FaceFrameEstimate;
      colFaceVar := btvReportFaceFrameVariance;
      colNailAct := btvReportDBBandedColumn04NailingActual;
      colNailEst := btvReportDBBandedColumn04NailingEstimate;
      colNailVar := btvReportNailingVariance;
      colSandAct := btvReportDBBandedColumn041SandingActual;
      colSandEst := btvReportDBBandedColumn041SandingEstimate;
      colSandVar := btvReportSandingVariance;
      colDoorAct := btvReportDBBandedColumn05DoorActual;
      colDoorEst := btvReportDBBandedColumn05DoorEstimate;
      colDoorVar := btvReportDoorVariance;
      colCustomAct := btvReportDBBandedColumn06CustomActual;
      colCustomEst := btvReportDBBandedColumn06CustomEstimate;
      colCustomVar := btvReportCustomVariance;
      colFinishAct := btvReportDBBandedColumn07FinishingActual;
      colFinishEst := btvReportDBBandedColumn07FinishingEstimate;
      colFinishVar := btvReportFinishingVariance;
      colFinalAct := btvReportDBBandedColumn08FinalAssemblyActual;
      colFinalEst := btvReportDBBandedColumn08FinalAssemblyEstimate;
      colFinalVar := btvReportFinalVariance;
      colMoldAct := btvReportDBBandedColumn09MoldingActual;
      colMoldEst := btvReportDBBandedColumn09MoldingEstimate;
      colMoldVar := btvReportMoldingVariance;
      colStorAct := btvReportDBBandedColumn10StorageActual;
      colStorEst := btvReportDBBandedColumn10StorageEstimate;
      colStorVar := btvReportFaceFrameVariance;
      colTotalAct := btvReportTotalActual;
      colTotalEst := btvReportTotalEstimate;
      colTotalVar := btvReportFaceFrameVariance;
    end;

    ASummary := lvReport.GridView.DataController.Summary;

    // Engineering
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colEngEst)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colEngAct)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colEngVar)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colEngVar)] := strToFloat('0.0');

    // Milling
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colMillEst)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colMillAct)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colMillVar)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colMillVar)] := strToFloat('0.0');

    // Face Frame
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFaceEst)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFaceAct)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFaceVar)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFaceVar)] := strToFloat('0.0');

    // Nailing
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colNailEst)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colNailAct)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colNailVar)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colNailVar)] := strToFloat('0.0');

    // Sanding
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSandEst)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSandAct)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSandVar)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSandVar)] := strToFloat('0.0');

    // Door
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colDoorEst)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colDoorAct)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colDoorVar)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colDoorVar)] := strToFloat('0.0');

    // Custom
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colCustomEst)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colCustomAct)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colCustomVar)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colCustomVar)] := strToFloat('0.0');

    // Finishing
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinishEst)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinishAct)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinishVar)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinishVar)] := strToFloat('0.0');

    // Final Assembly
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalEst)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalAct)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalVar)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalVar)] := strToFloat('0.0');

    // Molding
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colMoldEst)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colMoldAct)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colMoldVar)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colMoldVar)] := strToFloat('0.0');

    // Storage
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colStorEst)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colStorAct)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colStorVar)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colStorVar)] := strToFloat('0.0');

    // Total
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colTotalEst)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colTotalAct)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colTotalVar)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(coltotalVar)] := strToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvReport.GridView = btvReport then Result := btvReport.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colEngAct, colEngEst, colEngVar, colMillAct, colMillEst, colMillVar,
      colFaceAct, colFaceEst, colFaceVar, colNailAct, colNailEst, colNailVar,
      colSandAct, colSandEst, colSandVar, colDoorAct, colDoorEst, colDoorVar,
      colCustomAct, colCustomEst, colCustomVar, colFinishAct, colFinishEst, colFinishVar,
      colFinalAct, colFinalEst, colFinalVar, colMoldAct, colMoldEst, colMoldVar,
      colStorAct, colStorEst, colStorVar, colTotalAct, colTotalEst, colTotalVar: TcxGridColumn;
    begin
      // year to date view
      if lvReport.GridView = btvReport then
      begin
        colEngAct := btvReportDBBandedColumn01EngineeringActual;
        colEngEst := btvReportDBBandedColumn01EngineeringEstimate;
        colEngVar := btvReportEngineeringVariance;
        colMillAct := btvReportDBBandedColumn02MillingActual;
        colMillEst := btvReportDBBandedColumn02MillingEstimate;
        colMillVar := btvReportMillingVariance;
        colFaceAct := btvReportDBBandedColumn03FaceFrameActual;
        colFaceEst := btvReportDBBandedColumn03FaceFrameEstimate;
        colFaceVar := btvReportFaceFrameVariance;
        colNailAct := btvReportDBBandedColumn04NailingActual;
        colNailEst := btvReportDBBandedColumn04NailingEstimate;
        colNailVar := btvReportNailingVariance;
        colSandAct := btvReportDBBandedColumn041SandingActual;
        colSandEst := btvReportDBBandedColumn041SandingEstimate;
        colSandVar := btvReportSandingVariance;
        colDoorAct := btvReportDBBandedColumn05DoorActual;
        colDoorEst := btvReportDBBandedColumn05DoorEstimate;
        colDoorVar := btvReportDoorVariance;
        colCustomAct := btvReportDBBandedColumn06CustomActual;
        colCustomEst := btvReportDBBandedColumn06CustomEstimate;
        colCustomVar := btvReportCustomVariance;
        colFinishAct := btvReportDBBandedColumn07FinishingActual;
        colFinishEst := btvReportDBBandedColumn07FinishingEstimate;
        colFinishVar := btvReportFinishingVariance;
        colFinalAct := btvReportDBBandedColumn08FinalAssemblyActual;
        colFinalEst := btvReportDBBandedColumn08FinalAssemblyEstimate;
        colFinalVar := btvReportFinalVariance;
        colMoldAct := btvReportDBBandedColumn09MoldingActual;
        colMoldEst := btvReportDBBandedColumn09MoldingEstimate;
        colMoldVar := btvReportMoldingVariance;
        colStorAct := btvReportDBBandedColumn10StorageActual;
        colStorEst := btvReportDBBandedColumn10StorageEstimate;
        colStorVar := btvReportFaceFrameVariance;
        colTotalAct := btvReportTotalActual;
        colTotalEst := btvReportTotalEstimate;
        colTotalVar := btvReportFaceFrameVariance;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      // Engineering
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colEngEst)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colEngAct)];
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colEngVar)] := AResult;

      // Milling
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colMillEst)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colMillAct)];
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colMillVar)] := AResult;

      // Face Frame
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colFaceEst)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colFaceAct)];
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colFaceVar)] := AResult;

      // Nailing
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colNailEst)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colNailAct)];
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colNailVar)] := AResult;

      // Sanding
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colSandEst)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colSandAct)];
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colSandVar)] := AResult;

      // Door
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colDoorEst)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colDoorAct)];
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colDoorVar)] := AResult;

      // Custom
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colCustomEst)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colCustomAct)];
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colCustomVar)] := AResult;

      // Finishing
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colFinishEst)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colFinishAct)];
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colFinishVar)] := AResult;

      // Molding
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colMoldEst)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colMoldAct)];
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colMoldVar)] := AResult;

      // Storage
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colStorEst)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colStorAct)];
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colStorVar)] := AResult;

      // Total
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colTotalEst)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colTotalAct)];
      AResult := 0;
      if (V2 > 0) then
        AResult := Round(((V1 / V2)-1)*100);  // V1 / V2;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colTotalVar)] := AResult;

    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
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

procedure TfrmDepartmentBaselineVarianceReport.btvReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmDepartmentBaselineVarianceReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0q';
  inherited;
  WindowState := wsMaximized;

  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmDepartmentBaselineVarianceReport.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(btvReport);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

 procedure TfrmDepartmentBaselineVarianceReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  Self.ShowStatusMsg('Loading Product Lines Overview Data...');
  dxComponentPrinter1Link1.ReportTitle.Text := 'Product Lines Overview';
  lvReport.GridView:= btvReport;

  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);
  btvReportMfgStart.GroupIndex := 0;
  btvReportMfgStart.Tag := 0;

  if (cxTabControl1.TabIndex < 2) then
    btvReportMfgStart.DateTimeGrouping := dtgbyDate
  else
    btvReportMfgStart.DateTimeGrouping := dtgbyDateAndTime;

  if cxTabControl1.TabIndex = 2 then btvReportMfgStart.Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 3 then btvReportMfgStart.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 4 then btvReportMfgStart.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 5 then btvReportMfgStart.Tag := cGroupByYear;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  qryReport.Close;

  if (cxtabControl1.TabIndex = 0) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now));
    WeekEnding    := EndOfTheWeek(DateOf(Now));
    qryReport.ParamByName('StartDate').AsDateTime := WeekBeginning;
    qryReport.ParamByName('EndDate').AsDateTime := WeekEnding;

    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  //  last week
  else
  if  (cxtabControl1.TabIndex = 1) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
    WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
    qryReport.ParamByName('StartDate').AsDateTime := WeekBeginning;
    qryReport.ParamByName('EndDate').AsDateTime := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  //other views
  else
  begin
    qryReport.ParamByName('StartDate').AsDateTime := YearBeginning;
    qryReport.ParamByName('EndDate').AsDateTime := YearEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  end;
  qryReport.Open();
	// free resources
  PCTCollapseAll1.Click;
  Screen.Cursor:= crDefault;
  Self.ShowStatusMsg(' ');
end;

// return the quarter a date is in
function TfrmDepartmentBaselineVarianceReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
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

// return starting month of quarter
function TfrmDepartmentBaselineVarianceReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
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

procedure TfrmDepartmentBaselineVarianceReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDepartmentBaselineVarianceReport.tvReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvReport.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByWeek}) and
         (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) > 0 {=cRangeByMonth}) and
        (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByQuarter}) and
        (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByYear}) and
        (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;    // for
end;

procedure TfrmDepartmentBaselineVarianceReport.tvOverviewDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else
    if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else
    if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else
    if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByYear) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
      end else
      if VarType(V2) = varNull then
        Compare := -1
      else
        Compare := VarCompare(V1, V2);
end;

function TfrmDepartmentBaselineVarianceReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

function TfrmDepartmentBaselineVarianceReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

end.
