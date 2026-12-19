unit ufrmErrorGoalReport;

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
  System.Types, dxUIAClasses, cxContainer, cxMaskEdit, cxDropDownEdit, cxLabel,
  cxMemo, cxGridDBDataDefinitions, JvCreateProcess;

type
  TfrmErrorGoalReport = class(TPCTSecureForm)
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
    qryReportOld: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    ToolButton4: TToolButton;
    btnDateRange: TToolButton;
    tvReportYearMonth: TcxGridDBColumn;
    tvReportMainDept: TcxGridDBColumn;
    tvReportMainDepartment: TcxGridDBColumn;
    tvReportSubDept: TcxGridDBColumn;
    tvReportSubDepartment: TcxGridDBColumn;
    tvReportErrorsCount: TcxGridDBColumn;
    tvReportErrorCost: TcxGridDBColumn;
    tvReportRevenue: TcxGridDBColumn;
    tvReportShippedCount: TcxGridDBColumn;
    tvReportAverageErrorCost: TcxGridDBColumn;
    Label1: TLabel;
    cbDates: TcxComboBox;
    tvReportRework: TcxGridDBColumn;
    lblDateRange: TcxLabel;
    tvReportGoal: TcxGridDBColumn;
    tvReportVariance: TcxGridDBColumn;
    tvReportPercVariance: TcxGridDBColumn;
    tvReportDateFormatted: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    SubDepartmentErrorGoals1: TMenuItem;
    JvCreateProcess1: TJvCreateProcess;
    tvReportGoalValue: TcxGridDBColumn;
    DepartmentErrorGoals1: TMenuItem;
    tvReportErrorGoalType: TcxGridDBColumn;
    qryReport: TFDQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvReportDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure cbDatesPropertiesChange(Sender: TObject);
    procedure tvReportCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure SubDepartmentErrorGoals1Click(Sender: TObject);
    procedure tvReportDataControllerGroupingChanged(Sender: TObject);
    procedure DepartmentErrorGoals1Click(Sender: TObject);
    procedure tvReportStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
  private
    YearBeginning,YearEnding: TDateTime;
    procedure GetData;
    function GetDateQuarterValue(ADate: TDateTime): String;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmErrorGoalReport: TfrmErrorGoalReport;

implementation

uses uGasBinder, uGridOperations, udmErrorGoalReport, ufrmDateRange,
  ufrmProgress, ufrmSubDepartmentErrorGoals, ufrmDepartmentErrorGoals;

{$R *.dfm}

procedure TfrmErrorGoalReport.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  frmDateRange := TfrmDateRange.Create(Self);

  try
    frmDateRange.Top:= btnDateRange.Top + 20; //page header height = 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      GetData;
    end;
  finally
    frmDateRange.Free;
  end;
end;

procedure TfrmErrorGoalReport.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmErrorGoalReport.cbDatesPropertiesChange(Sender: TObject);
begin
  inherited;
  GetData;
end;

procedure TfrmErrorGoalReport.DepartmentErrorGoals1Click(Sender: TObject);
var
  frmDepartmentErrorGoals: TfrmDepartmentErrorGoals;
begin
  inherited;
  frmDepartmentErrorGoals := TfrmDepartmentErrorGoals.Create(Self);
  try
    frmDepartmentErrorGoals.ShowModal;
  finally
    frmDepartmentErrorGoals.Release;
  end;
  GetData;
end;

procedure TfrmErrorGoalReport.FormCreate(Sender: TObject);
begin
  FormRev := '0.0e';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmErrorGoalReport.FormShow(Sender: TObject);
begin
  inherited;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  SaveGridToRegistry(tvReport);
  GetData;
  btnExpandAll.Click;
end;

procedure TfrmErrorGoalReport.GetData;
begin
  qryReport.Close;
  qryReport.ParamByName('StartDate').AsDateTime := YearBeginning;
  qryReport.ParamByName('EndDate').AsDateTime := YearEnding;
  qryReport.ParamByName('GroupBy').AsString := cbDates.Text;
  qryReport.Open;
end;

function TfrmErrorGoalReport.GetDateQuarterValue(
  ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  sQtr := '';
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

procedure TfrmErrorGoalReport.SubDepartmentErrorGoals1Click(
  Sender: TObject);
var
  frmSubDepartmentErrorGoals: TfrmSubDepartmentErrorGoals;
begin
  inherited;
  frmSubDepartmentErrorGoals := TfrmSubDepartmentErrorGoals.Create(Self);
  try
    frmSubDepartmentErrorGoals.ShowModal;
  finally
    frmSubDepartmentErrorGoals.Release;
  end;
  GetData;
end;

procedure TfrmErrorGoalReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmErrorGoalReport.tvReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    if (cbDates.Text = 'Month') then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else
    if (cbDates.Text = 'Quarter') then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (cbDates.Text = 'Year') then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmErrorGoalReport.tvReportDataControllerGroupingChanged(
  Sender: TObject);
begin
  inherited;
  tvReportDateFormatted.GroupIndex := 0;
end;

procedure TfrmErrorGoalReport.tvReportDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
var
  totalRevenue, totalShippedCount: Variant;

  procedure CalcFooterSummary;
  var
    V1, V2, AResult: Variant;
    colCost, colCount, colAverage, colShippedCount : TcxGridColumn;
    colRevenue, colRework : TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if lvReport.GridView = tvReport then
    begin
      colCost  := tvReportErrorCost;
      colCount := tvReportErrorsCount;
      colAverage := tvReportAverageErrorCost;
      colRevenue := tvReportRevenue;
      colRework := tvReportRework;
      colShippedCount := tvReportShippedCount;
    end;

    ASummary := lvReport.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colCount)];

    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colAverage)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colAverage)] := strToFloat('0.0');

    if (not VarIsNull(totalRevenue)) then
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colRevenue)] := strToFloat(totalRevenue);

    if (not VarIsNull(totalShippedCount)) then
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colShippedCount)] := strToFloat(totalShippedCount);

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colCost)];
    V2  := totalRevenue;

    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2) * 100;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colRework)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colRework)] := strToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvReport.GridView = tvReport then Result := tvReport.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colCost, colCount, colAverage, colShippedCount : TcxGridColumn;
      colRevenue, colRework : TcxGridColumn;
    begin
      // year to date view
      if lvReport.GridView = tvReport then
      begin
        colCost  := tvReportErrorCost;
        colCount := tvReportErrorsCount;
        colAverage := tvReportAverageErrorCost;
        colRevenue := tvReportRevenue;
        colRework := tvReportRework;
        colShippedCount := tvReportShippedCount;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colRevenue)];
      V3 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colShippedCount)];

      if (Groups.Level[ADataGroupIndex] = 0) and not(VarIsNull(V2)) then totalRevenue := totalRevenue+V2;
      if (Groups.Level[ADataGroupIndex] = 0) and not(VarIsNull(V3)) then totalShippedCount := totalShippedCount+V3;

      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2) * 100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colRework)] := AResult;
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

begin
  totalRevenue := '0';
  totalShippedCount := '0';
  CalcGropSummaries;
  CalcFooterSummary;
end;

procedure TfrmErrorGoalReport.tvReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmErrorGoalReport.tvReportStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  GoalType: TcxCustomGridTableItem;
begin
  GoalType := (Sender as TcxGridDBTableView).GetColumnByFieldName('ErrorGoalType');

  if (GoalType <> nil) and
     ContainsText(VarToStr(ARecord.Values[GoalType.Index]),'Main') then
    aStyle := dmErrorGoalReport.styBold;
end;

end.


