unit ufrmMfgRevenue;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxPC, cxContainer, cxLabel, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxTextEdit,
  cxCalendar, cxCurrencyEdit, uGridOperations, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses, Data.Win.ADODB;

type
  TfrmMfgRevenue = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton9: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    ToolButton3: TToolButton;
    lblDateRange: TcxLabel;
    cxTabControl1: TcxTabControl;
    grdRevenue: TcxGrid;
    tvRevenue: TcxGridDBTableView;
    lvRevenue: TcxGridLevel;
    SaveDialog1: TSaveDialog;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvRevenueID: TcxGridDBColumn;
    tvRevenueJobnum: TcxGridDBColumn;
    tvRevenuePart: TcxGridDBColumn;
    tvRevenueLoggedInDate: TcxGridDBColumn;
    tvRevenueLoggedInBy: TcxGridDBColumn;
    tvRevenuePercentDate: TcxGridDBColumn;
    tvRevenueCurrentPercent: TcxGridDBColumn;
    tvRevenueCurrentAmount: TcxGridDBColumn;
    tvRevenueAddedPercent: TcxGridDBColumn;
    tvRevenueAddedAmount: TcxGridDBColumn;
    tvRevenueFinalized_Sales: TcxGridDBColumn;
    tvRevenueFinalized_Sales_Amount: TcxGridDBColumn;
    tvRevenueShipped: TcxGridDBColumn;
    tvRevenueContractor: TcxGridDBColumn;
    tvRevenueJob_Name: TcxGridDBColumn;
    tvRevenueLF_Size_Final: TcxGridDBColumn;
    tvRevenueCurrentLF: TcxGridDBColumn;
    tvRevenueAddedLF: TcxGridDBColumn;
    tvRevenueWIP_LF: TcxGridDBColumn;
    tvRevenueMfg_Start: TcxGridDBColumn;
    tvRevenueSalesInitial: TcxGridDBColumn;
    qryRevenue: TADODataSet;
    dsRevenue: TDataSource;
    tvRevenueProductivityBaseline: TcxGridDBColumn;
    tvRevenueRevenuePerMFG: TcxGridDBColumn;
    tvRevenueAverageRevMFG: TcxGridDBColumn;
    tvRevenueDifference1: TcxGridDBColumn;
    tvRevenueMFGRev: TcxGridDBColumn;
    tvRevenueDifference2: TcxGridDBColumn;
    tvRevenueBaselineChange: TcxGridDBColumn;
    tvRevenueCustomProduction: TcxGridDBColumn;
    procedure btnExportClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvRevenueDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvRevenueCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvRevenueCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure cxTabControl1Change(Sender: TObject);
    procedure tvRevenueAddedPercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvRevenueDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
  private
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
  public
    YearBeginning, YearEnding: TDateTime;
  end;

var
  frmMfgRevenue: TfrmMfgRevenue;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation

uses
  udmWIP, cxGridExportLink, ufrmDateRange, cxVariants, cxDateUtils, DateUtils;

{$R *.dfm}

procedure TfrmMfgRevenue.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  frmDateRange := TfrmDateRange.Create(Self);
  try
    frmDateRange.Top:= btnDateRange.Top + 20; //page header height = 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);
    end;
  finally
    frmDateRange.Release;
  end;
end;

procedure TfrmMfgRevenue.btnExportClick(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdRevenue, False, True, True, 'xls');
  end;
end;

procedure TfrmMfgRevenue.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
begin

  btnDateRange.Enabled:= False;
  Screen.Cursor:= crSQLWait;

  btnDateRange.Enabled:= True;
  tvRevenuePercentDate.GroupIndex := 0;
  if cxTabControl1.TabIndex = 0 then tvRevenuePercentDate.Tag := 0
  else
  if cxTabControl1.TabIndex = 1 then tvRevenuePercentDate.Tag := 0
  else
  if cxTabControl1.TabIndex = 2 then tvRevenuePercentDate.Tag := cGroupByWeek
  else
  if cxTabControl1.TabIndex = 3 then tvRevenuePercentDate.Tag := cGroupByMonth
  else
  if cxTabControl1.TabIndex = 4 then tvRevenuePercentDate.Tag := cGroupByQuarter
  else
  if cxTabControl1.TabIndex = 5 then tvRevenuePercentDate.Tag := cGroupByYear;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  qryRevenue.Close;
  if (cxtabControl1.TabIndex = 0) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now));
    WeekEnding    := EndOfTheWeek(DateOf(Now));
    qryRevenue.Parameters.ParamByName('StartDate').Value := WeekBeginning;
    qryRevenue.Parameters.ParamByName('EndDate').Value := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  else
  if  (cxtabControl1.TabIndex = 1) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
    WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
    qryRevenue.Parameters.ParamByName('StartDate').Value := WeekBeginning;
    qryRevenue.Parameters.ParamByName('EndDate').Value := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  else
  begin
    qryRevenue.Parameters.ParamByName('StartDate').Value := YearBeginning;
    qryRevenue.Parameters.ParamByName('EndDate').Value := YearEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  end;

  qryRevenue.Open;

  Screen.Cursor:= crDefault;
end;

procedure TfrmMfgRevenue.tvRevenueAddedPercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if (AText <> NULL) OR (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmMfgRevenue.tvRevenueCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMfgRevenue.tvRevenueCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  for I := 0 to TcxGridDBTableView(lvRevenue.GridView).ItemCount - 1 do
  begin   // Iterate
    if (Pos(TcxGridDBTableView(lvRevenue.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvRevenue.GridView).Items[I].Tag = cGroupByWeek) then
       begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    else
    if (Pos(TcxGridDBTableView(lvRevenue.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvRevenue.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    else
    if (Pos(TcxGridDBTableView(lvRevenue.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvRevenue.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    else
    if (Pos(TcxGridDBTableView(lvRevenue.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvRevenue.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end      
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;          
  end;    // for
end;

procedure TfrmMfgRevenue.tvRevenueDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  //group by week
  if (TcxGridDBTableView(lvRevenue.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvRevenue.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
        (VarType(V1) = VarType(V2)) and
         (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvRevenue.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
   end
  //group by month
  else
  if (TcxGridDBTableView(lvRevenue.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvRevenue.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and
        (VarType(V1) = varDate) and
         (TcxGridDBTableView(lvRevenue.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(lvRevenue.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvRevenue.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and
        (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvRevenue.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(StartDateOfQuarter(V1), StartDateOfQuarter(V2));
  end
  //group by year
  else
  if (TcxGridDBTableView(lvRevenue.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvRevenue.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and
        (VarType(V1) = varDate) and
         (TcxGridDBTableView(lvRevenue.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(AYear, AYear2); //AYear - AYear2;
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

procedure TfrmMfgRevenue.tvRevenueDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvRevenue.GridView = tvRevenue then
        Result := tvRevenue.DataController.Groups
      end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      V3, V4, BResult: Variant;
      ColRevenuePerMFG, ColAverageRevMFG, ColDifference1: TcxGridColumn;
      ColProductivityBaseline, ColDifference2: TcxGridColumn;
      ASummaryItems: TcxDataSummaryItems;
    begin
      // year to date view
      if lvRevenue.GridView = tvRevenue then
      begin
        ColRevenuePerMFG  := tvRevenueRevenuePerMFG;
        ColAverageRevMFG := tvRevenueAverageRevMFG;
        ColDifference1 := tvRevenueDifference1;
        ColProductivityBaseline := tvRevenueProductivityBaseline;
        ColDifference2 := tvRevenueDifference2
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColAverageRevMFG)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColRevenuePerMFG)];
      AResult := 0;
      AResult := V2 - V1;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColDifference1)] := AResult;

      V3 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColProductivityBaseline)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColDifference1)];
      BResult := 0;
      BResult := V3 * V4;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColDifference2)] := BResult;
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

begin
  CalcGropSummaries;
end;

function TfrmMfgRevenue.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmMfgRevenue.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var iMonth: Integer;
begin
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
  if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
  if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
  if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

function TfrmMfgRevenue.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

function TfrmMfgRevenue.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmMfgRevenue.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmMfgRevenue.FormShow(Sender: TObject);
var
  I: Integer;
begin
  SaveGridToRegistry(tvRevenue);
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  cxTabControl1Change(self);
end;

end.
