unit ufrmCabinetsOverviewReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, uGridOperations,
  dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCalendar,
  cxCurrencyEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore, dxPScxCommon,
  cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, cxPC,
  cxContainer, cxLabel, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ToolWin, DateUtils,
  cxDateUtils, cxVariants, cxGridExportLink, cxMRUEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmCabinetsOverviewReport = class(TPCTSecureForm)
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1: TdxComponentPrinter;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlTop: TPanel;
    TToolbar: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnResetGrid: TToolButton;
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
    ToolButton5: TToolButton;
    pnlMain: TPanel;
    cxTabControl1: TcxTabControl;
    grdSalesOverview: TcxGrid;
    grdYearToDate: TcxGridDBTableView;
    grdYearToDatectjobid: TcxGridDBColumn;
    grdYearToDateJobNum: TcxGridDBColumn;
    grdYearToDatePart: TcxGridDBColumn;
    grdYearToDateSales_Class: TcxGridDBColumn;
    grdYearToDateBidtype: TcxGridDBColumn;
    grdYearToDateContractor: TcxGridDBColumn;
    grdYearToDateBuyer: TcxGridDBColumn;
    grdYearToDateOwner: TcxGridDBColumn;
    grdYearToDateJob_Name: TcxGridDBColumn;
    grdYearToDatestreet_num: TcxGridDBColumn;
    grdYearToDatestreet_name: TcxGridDBColumn;
    grdYearToDateJob_Location: TcxGridDBColumn;
    grdYearToDateSales_Initial: TcxGridDBColumn;
    grdYearToDateDepartment: TcxGridDBColumn;
    grdYearToDateteam: TcxGridDBColumn;
    grdYearToDateDesign_Deposit_Received: TcxGridDBColumn;
    grdYearToDatebidsubmitted: TcxGridDBColumn;
    grdYearToDateShipped: TcxGridDBColumn;
    grdYearToDatebidamount: TcxGridDBColumn;
    grdYearToDateLFbid: TcxGridDBColumn;
    grdYearToDateNumber_Of_Units: TcxGridDBColumn;
    grdYearToDateStage: TcxGridDBColumn;
    grdYearToDateFactor: TcxGridDBColumn;
    grdYearToDateBidResultDate: TcxGridDBColumn;
    grdYearToDatebidresult: TcxGridDBColumn;
    grdLevel1: TcxGridLevel;
    lblDateRange: TcxLabel;
    grdYearToDateComputerCost: TcxGridDBColumn;
    grdYearToDateCabinetCost: TcxGridDBColumn;
    grdYearToDateLead_Category: TcxGridDBColumn;
    grdYearToDateLead_Source: TcxGridDBColumn;
    grdYearToDateLead_Provider: TcxGridDBColumn;
    grdYearToDateLead_Type: TcxGridDBColumn;
    grdYearToDatecCabinetCost: TcxGridDBColumn;
    grdYearToDatecComputerCost: TcxGridDBColumn;
    Panel1: TPanel;
    grdYearToDateJobMargin: TcxGridDBColumn;
    qryReport: TFDQuery;
    dsReport: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure grdYearToDateCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure btnDateRangeClick(Sender: TObject);
    procedure grdYearToDateCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure cxTabControl1Change(Sender: TObject);
    procedure grdYearToDateDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
    procedure btnExportClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnResetGridClick(Sender: TObject);
    procedure grdYearToDateDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
  private
    { Private declarations }

  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
    sKeyField : integer;
  end;

var
  frmCabinetsOverviewReport: TfrmCabinetsOverviewReport;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;
  cRangeByMarket  = 5;

implementation

uses
  udmCabinetsOverviewReport, ufrmDateRange, ufrmAbout, uAssocExec, pctUserClass,
  uGasBinder, udmGasBinder, ufrmProgress;

{$R *.dfm}

procedure TfrmCabinetsOverviewReport.FormCreate(Sender: TObject);
begin
  Formrev := '2.0e';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
end;

procedure TfrmCabinetsOverviewReport.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(grdYearToDate);

  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

function TfrmCabinetsOverviewReport.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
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


function TfrmCabinetsOverviewReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var iMonth: Integer;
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


procedure TfrmCabinetsOverviewReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmCabinetsOverviewReport.btnResetGridClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(grdLevel1.GridView));
  btnRefresh.Click;
end;

function TfrmCabinetsOverviewReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result :=
    EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

procedure TfrmCabinetsOverviewReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdSalesOverview, False, True, True, 'xls');
  end;
end;

procedure TfrmCabinetsOverviewReport.cxTabControl1Change(Sender: TObject);
var
  StartDate, EndDate: TDateTime;
  i: Integer;
  j: Integer;
  sSQL, sStage: String;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;
    qryReport.Close;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
    begin
      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        grdYearToDatebidsubmitted.Tag := 0;
        grdYearToDateStage.GroupIndex := 0;
        grdYearToDatebidsubmitted.GroupIndex := 1;
        grdYearToDateSales_Initial.GroupIndex := 2;
        grdYearToDatebidsubmitted.DateTimeGrouping := dtgbyDate;
      end
      else
      // last week
      if cxTabControl1.TabIndex = 1 then
      begin
        grdYearToDatebidsubmitted.Tag := 0;
        grdYearToDateStage.GroupIndex := 0;
        grdYearToDatebidsubmitted.GroupIndex := 1;
        grdYearToDateSales_Initial.GroupIndex := 2;
        grdYearToDatebidsubmitted.DateTimeGrouping := dtgbyDate;
      end
      else
      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        grdYearToDatebidsubmitted.Tag := cRangebyWeek;
        grdYearToDatebidsubmitted.GroupIndex := 0;
        grdYearToDateStage.GroupIndex := 1;
        grdYearToDateSales_Initial.GroupIndex := 2;
        grdYearToDatebidsubmitted.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        grdYearToDatebidsubmitted.Tag := cRangeByMonth;
        grdYearToDatebidsubmitted.GroupIndex := 0;
        grdYearToDateStage.GroupIndex := 1;
        grdYearToDateSales_Initial.GroupIndex := 2 ;
        grdYearToDatebidsubmitted.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        grdYearToDatebidsubmitted.Tag := cRangeByQuarter;
        grdYearToDatebidsubmitted.GroupIndex := 0;
        grdYearToDateStage.GroupIndex := 1;
        grdYearToDateSales_Initial.GroupIndex := 2;
        grdYearToDatebidsubmitted.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        grdYearToDatebidsubmitted.Tag := cRangeByYear;
        grdYearToDatebidsubmitted.GroupIndex := 0;
        grdYearToDateStage.GroupIndex := 1;
        grdYearToDateSales_Initial.GroupIndex := 2;
        grdYearToDatebidsubmitted.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end;

      if (cxtabControl1.TabIndex = 0) then
      begin
        StartDate := StartOfTheWeek(DateOf(Now));
        EndDate := EndOfTheWeek(DateOf(Now));
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(StartDate) + #10#13 + 'End Date: ' + DateToStr(EndDate);
      end
      else
      if (cxtabControl1.TabIndex = 1) then
      begin
        StartDate := StartOfTheWeek(DateOf(Now) - 7);
        EndDate := EndOfTheWeek(DateOf(Now) - 7);
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(StartDate) + #10#13 + 'End Date: ' + DateToStr(EndDate);
      end
      else
      if (cxtabControl1.TabIndex > 1) then
      begin
        StartDate := YearBeginning;
        EndDate := YearEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;

      qryReport.ParamByName('StartDate').AsDateTime := StartDate;
      qryReport.ParamByName('EndDate').AsDateTime := EndDate;
      qryReport.Open;
     end;
  finally
    PCTCollapseAll1.Click;
    Screen.Cursor:= crDefault;
    Self.ShowStatusMsg(' ');
  end;
end;

function TfrmCabinetsOverviewReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmCabinetsOverviewReport.grdYearToDateCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCabinetsOverviewReport.grdYearToDateCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
  sTaskNum : string;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(grdLevel1.GridView).ItemCount - 1 do
  begin
    // by week tag=1
    if (Pos(TcxGridDBTableView(grdLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(grdLevel1.GridView).Items[I].Tag = cRangeByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(grdLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(grdLevel1.GridView).Items[I].Tag = cRangeByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(grdLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(grdLevel1.GridView).Items[I].Tag = cRangeByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(grdLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(grdLevel1.GridView).Items[I].Tag = cRangeByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
      end;
  end;
end;

procedure TfrmCabinetsOverviewReport.grdYearToDateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

  //group records with the same week
  if (TcxGridDBTableView(grdLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdLevel1.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(grdLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
  end
  //group records with the same month
  else
  if (TcxGridDBTableView(grdLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdLevel1.GridView).Items[AItemIndex].Tag = cRangeByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(grdLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdLevel1.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(grdLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
  end
  //group records with the same year
  else
  if (TcxGridDBTableView(grdLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdLevel1.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(grdLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmCabinetsOverviewReport.grdYearToDateDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  procedure CalcFooterSummary;
  var
    V1, V2, V3, AResult: Variant;
    ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if grdLevel1.GridView = grdYearToDate then
    begin
      ColCabCost  := grdYearToDatecCabinetCost;
      ColCompCost := grdYearToDatecComputerCost;
      ColFactor   := grdYearToDateFactor;
    end;

    ASummary := grdLevel1.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCompCost)];
    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFactor)];

    //Cabinet Markup

    if (not VarIsNull(V3)) and (not VarIsNull(V1)) and (not VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := Round((V1 / V2) * 100)/100;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if grdLevel1.GridView = grdYearToDate then Result := grdYearToDate.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    begin
      // year to date view
      if grdLevel1.GridView = grdYearToDate then
      begin
        ColCabCost  := grdYearToDatecCabinetCost;
        ColCompCost := grdYearToDatecComputerCost;
        ColFactor   := grdYearToDateFactor;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colCabCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colCompCost)];
      V3 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colFactor)];
      AResult := 0;

//      if (V3 > 0) and (V2 > 0) then AResult := (Round((V1 / V2) * 100))/100;
      if (V2 > 0) then AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;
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
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmCabinetsOverviewReport.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  frmDateRange := TfrmDateRange.Create(Self);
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
    frmDateRange.Release;
  end;
  qryReport.Close;
  qryReport.ParamByName('StartDate').AsDateTime := YearBeginning;
  qryReport.ParamByName('EndDate').AsDateTime := YearEnding;
  qryReport.Open();
end;

end.
