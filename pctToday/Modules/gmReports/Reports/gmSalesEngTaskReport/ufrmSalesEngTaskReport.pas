unit ufrmSalesEngTaskReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, upctsecureform, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  JvExControls, JvGradient, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore, dxPScxCommon,
  cxMemo, cxCurrencyEdit, cxContainer, cxLabel, cxPC, cxDateUtils, DateUtils, cxVariants,
  cxCalendar, cxCheckBox, cxGridExportLink, cxMaskEdit, cxDropDownEdit,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, dxUIAClasses, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmSalesEngTaskReport = class(TPCTSecureForm)
    cxGrid: TcxGrid;
    gvSalesEngTaskReport: TcxGridDBTableView;
    Level1: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxStyle1: TcxStyle;
    cxTabControl1: TcxTabControl;
    gvSalesEngTaskReportScheduleID: TcxGridDBColumn;
    gvSalesEngTaskReportJobID: TcxGridDBColumn;
    gvSalesEngTaskReportJobNum: TcxGridDBColumn;
    gvSalesEngTaskReportPart: TcxGridDBColumn;
    gvSalesEngTaskReportTaskPriority: TcxGridDBColumn;
    gvSalesEngTaskReportRequest_Date: TcxGridDBColumn;
    gvSalesEngTaskReportRequest_By: TcxGridDBColumn;
    gvSalesEngTaskReportNeeded_Date: TcxGridDBColumn;
    gvSalesEngTaskReportRequest_Comments: TcxGridDBColumn;
    gvSalesEngTaskReportAssigned_Eng: TcxGridDBColumn;
    gvSalesEngTaskReportActual_Start_Date: TcxGridDBColumn;
    gvSalesEngTaskReportActual_Complete_Date: TcxGridDBColumn;
    gvSalesEngTaskReportTotalTimeOnTask: TcxGridDBColumn;
    gvSalesEngTaskReportContractor: TcxGridDBColumn;
    gvSalesEngTaskReportJob_Name: TcxGridDBColumn;
    gvSalesEngTaskReportSales_Initial: TcxGridDBColumn;
    gvSalesEngTaskReportLF_Size_Final: TcxGridDBColumn;
    gvSalesEngTaskReportJob_Location: TcxGridDBColumn;
    gvSalesEngTaskReportSchedulePriority: TcxGridDBColumn;
    gvSalesEngTaskReportTask_Cancelled_Date: TcxGridDBColumn;
    gvSalesEngTaskReportEng_Comments: TcxGridDBColumn;
    gvSalesEngTaskReportDelete_Task_Date: TcxGridDBColumn;
    gvSalesEngTaskReportEst_Complete_Date: TcxGridDBColumn;
    gvSalesEngTaskReportEst_Start_Date: TcxGridDBColumn;
    gvSalesEngTaskReportTask_Complete_Date: TcxGridDBColumn;
    gvSalesEngTaskReportCancelReason: TcxGridDBColumn;
    gvSalesEngTaskReportTaskID: TcxGridDBColumn;
    gvSalesEngTaskReportCloseReason: TcxGridDBColumn;
    gvSalesEngTaskReportRework_Hours: TcxGridDBColumn;
    gvSalesEngTaskReportRework_Comments: TcxGridDBColumn;
    gvSalesEngTaskReportDepartment: TcxGridDBColumn;
    gvSalesEngTaskReportTaskName: TcxGridDBColumn;
    gvSalesEngTaskReportGroupName: TcxGridDBColumn;
    gvSalesEngTaskReportEst_TimeOnTask: TcxGridDBColumn;
    gvSalesEngTaskReportJobStage: TcxGridDBColumn;
    gvSalesEngTaskReportFinalized_Sales_Amount: TcxGridDBColumn;
    gvSalesEngTaskReportLFPerHour: TcxGridDBColumn;
    gvSalesEngTaskReportAmountPerHour: TcxGridDBColumn;
    SaveDialog1: TSaveDialog;
    gvSalesEngTaskReportConstruction_Type: TcxGridDBColumn;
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
    ToolButton6: TToolButton;
    lblDateRange: TcxLabel;
    cxTask: TcxComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvTaskReportCompletePercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvSalesEngTaskReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnDateRangeClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvSalesEngTaskReportCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure gvDeliveryScorecardDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function VarNullToString(varValue: Variant):String;
    procedure btnExportClick(Sender: TObject);
    procedure gvSalesEngTaskReportDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure cxTaskPropertiesCloseUp(Sender: TObject);
    procedure cxTaskPropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
  public
      YearBeginning, YearEnding: TDateTime;
      sCaller : String;
    { Public declarations }
  end;

var
  frmSalesEngTaskReport: TfrmSalesEngTaskReport;

const
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation
uses udmSalesEngTaskReport,  uGasBinder, ufrmDateRange, uGridOperations;

{$R *.dfm}

procedure TfrmSalesEngTaskReport.btnDateRangeClick(Sender: TObject);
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

procedure TfrmSalesEngTaskReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid, False, True, True, 'xls');
  end;
end;

procedure TfrmSalesEngTaskReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL, sField : String;
  fci : TcxFilterCriteriaItemList;
begin
  inherited;

  //DATE RANGE VIEWS
  if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 5) then
  begin
    btnDateRange.Enabled:= True;
    with gvSalesEngTaskReport.DataController.Filter do
    begin
      Clear;
      Active := True;
    end;

    gvSalesEngTaskReportActual_Complete_Date.GroupIndex := 0;
    // current week
    if cxTabControl1.TabIndex = 0 then
      gvSalesEngTaskReportActual_Complete_Date.Tag := 0;
    // last week
    if cxTabControl1.TabIndex = 1 then
      gvSalesEngTaskReportActual_Complete_Date.Tag := 0;
    // group by week
    if cxTabControl1.TabIndex = 2 then
      gvSalesEngTaskReportActual_Complete_Date.Tag := cGroupByWeek
    // group by month
    else if cxTabControl1.TabIndex = 3 then
      gvSalesEngTaskReportActual_Complete_Date.Tag := cGroupByMonth
    // group by quarter
    else if cxTabControl1.TabIndex = 4 then
      gvSalesEngTaskReportActual_Complete_Date.Tag := cGroupByQuarter
    // group by year
    else if cxTabControl1.TabIndex = 5 then
      gvSalesEngTaskReportActual_Complete_Date.Tag := cGroupByYear
  end;

  //QUERY
  with dmSalesEngTaskReport.qryReport do
  begin
    Close;
    SQL.Clear;
    sSQL :=
      'SELECT * '+
      'FROM DesEngSchedView '+
      'WHERE Department = ''Sales Engineering'' '+
      '  AND TaskName like '''+cxTask.Text+''' ';
    // current week
    if (cxtabControl1.TabIndex = 0) then
    begin
      WeekBeginning := DateOf(Now);
      WeekEnding    := (DateOf(Now));
      j := 0;
      i := 0;
      while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
      WeekEnding := WeekEnding + i;
      while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
      WeekBeginning := WeekBeginning - j;
      sSql := sSql + 'AND (Actual_Complete_Date > ''' + DateToStr(WeekBeginning) + ''') ';
      sSql := sSql + '   AND (Actual_Complete_Date <= ''' + DateToStr(WeekEnding)    + ''') ';
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      btnDateRange.Enabled:= False;
      PCTCollapseAll1.Click;
    end
    //  last week
    else
    if  (cxtabControl1.TabIndex = 1) then
    begin
      WeekBeginning := DateOf(Now - 7);
      WeekEnding    := DateOf(Now - 7);
      j := 0;
      i := 0;
      while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
      WeekEnding := WeekEnding + i;
      while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
      WeekBeginning := WeekBeginning - j;
      sSql := sSql + 'AND (Actual_Complete_Date > ''' + DateToStr(WeekBeginning) + ''') ';
      sSql := sSql + '   AND (Actual_Complete_Date <= ''' + DateToStr(WeekEnding)    + ''') ';
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      btnDateRange.Enabled:= False;
      PCTCollapseAll1.Click;
    end
    //other views
    else
    begin
      sSql := sSql + 'AND (Actual_Complete_Date >= ''' + DateToStr(YearBeginning) + ''') ';
      sSql := sSql + '   AND (Actual_Complete_Date <= ''' + DateToStr(YearEnding)    + ''') ';
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      btnDateRange.Enabled:= True;
      PCTCollapseAll1.Click;
    end;    // with
    sSql := sSql + 'ORDER BY Actual_Complete_Date';
    Sql.Add(sSql);
    Open;
  end;
end;

procedure TfrmSalesEngTaskReport.cxTaskPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  cxGrid.SetFocus;
end;

procedure TfrmSalesEngTaskReport.cxTaskPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;

  cxTabControl1Change(self);
end;

procedure TfrmSalesEngTaskReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.4i';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmSalesEngTaskReport.FormShow(Sender: TObject);
begin
  inherited;

  cxTask.Properties.Items.Clear;
  with dmSalesEngTaskReport.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add(
    'SELECT DISTINCT(TaskName) '+
    'FROM DesEngSchedView '+
    'WHERE Department = ''Sales Engineering'' '+
    ' AND Request_Date >= ''1/1/2017'' '+
    'ORDER BY TaskName');

    Open;
    cxTask.Properties.Items.BeginUpdate;
    while not Eof do
    begin
      cxTask.Properties.Items.Add(FieldByName('TaskName').AsString);
      Next;
    end;
    Close;
    cxTask.Properties.Items.EndUpdate;
  end;

  SaveGridToRegistry(gvSalesEngTaskReport);
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  cxTabControl1Change(self);
end;

procedure TfrmSalesEngTaskReport.gvTaskReportCompletePercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

function TfrmSalesEngTaskReport.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmSalesEngTaskReport.gvSalesEngTaskReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSalesEngTaskReport.gvSalesEngTaskReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Level1.GridView).ItemCount - 1 do
  begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag = 3
    else
    if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else
    if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByYear) then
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

procedure TfrmSalesEngTaskReport.gvSalesEngTaskReportDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  // calc footer summaries
  procedure CalcFooterSummary;
  var V1, V2, V3, V4, V5, V6, V7, V8, V9, AResult, BResult, CResult, DResult: Variant;
    ColAmount, ColLF, ColHrs, ColAmountHrs, ColLFHrs : TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if Level1.GridView = gvSalesEngTaskReport then
    begin
      ColAmount     := gvSalesEngTaskReportFinalized_Sales_Amount;
      ColLF         := gvSalesEngTaskReportLF_Size_Final;
      ColHrs        := gvSalesEngTaskReportTotalTimeOnTask;
      ColAmountHrs  := gvSalesEngTaskReportAmountPerHour;
      ColLFHrs      := gvSalesEngTaskReportLFPerHour;
    end;

    ASummary := Level1.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColAmount)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColLF)];
    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColHrs)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColAmountHrs)];
    V5  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColLFHrs)];

    //Amount per Hour
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V3)) then
    begin
      AResult := 0;
      if (V3 > 0) then
        AResult :=   Round((V1 / V3) * 100)/100;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColAmountHrs)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColAmountHrs)] := strToFloat('0.0');

    //LF per Hour
    if (NOT VarIsNull(V2)) AND (NOT VarIsNull(V3)) then
    begin
      BResult := 0;
      if (V3 > 0) then
        BResult :=   Round((V2 / V3) * 100)/100;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColLFHrs)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColLFHrs)] := strToFloat('0.0');

  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if Level1.GridView = gvSalesEngTaskReport then
        Result := gvSalesEngTaskReport.DataController.Groups
        end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, V4, V5, V6, AResult, BResult, CResult, DResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColAmount, ColLF, ColHrs, ColAmountHrs, ColLFHrs : TcxGridColumn;
    begin
      // year to date view
      if Level1.GridView = gvSalesEngTaskReport then
      begin
        ColAmount     := gvSalesEngTaskReportFinalized_Sales_Amount;
        ColLF         := gvSalesEngTaskReportLF_Size_Final;
        ColHrs        := gvSalesEngTaskReportTotalTimeOnTask;
        ColAmountHrs  := gvSalesEngTaskReportAmountPerHour;
        ColLFHrs      := gvSalesEngTaskReportLFPerHour;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Amount Per Hour
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColAmount)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColHrs)];
      AResult := 0;
      if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
      begin
        if (V2 > 0) then AResult := (Round((V1 / V2) * 100))/100;
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColAmountHrs)] := AResult;
      end;

      //LF Per Hour
      V3 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColLF)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColHrs)];
      BResult := 0;
      if (NOT VarIsNull(V3)) AND (NOT VarIsNull(V4)) then
      begin
        if (V4 > 0) then BResult := (Round((V3 / V4) * 100))/100;
        ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColLFHrs)] := BResult;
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

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

function TfrmSalesEngTaskReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
//   i := GetDateElement(Adate, deMonth) div 4 + 1;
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
function TfrmSalesEngTaskReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
//  Result := GetDateElement(ADate, deMonth) div 4 * 3 + 1;
end;

// return a dates starting quarter date
function TfrmSalesEngTaskReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result :=
    EncodeDate(dxGetDateElement(ADate, deYear),StartMonthOfQuarter(Adate), 1);
end;

// return a dates ending quarter date
function TfrmSalesEngTaskReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmSalesEngTaskReport.gvDeliveryScorecardDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

  //group by week
  if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(StartDateOfQuarter(V1), StartDateOfQuarter(V2));
  end
  //group by year
  else
  if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

end.
