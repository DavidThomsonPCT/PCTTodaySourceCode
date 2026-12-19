unit ufrmTimelineReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, dxSkinscxPCPainter, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxTextEdit, cxCalendar, cxGridLevel, cxGridCustomTableView, cxVariants,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxDateUtils,
  cxGridCustomView, cxGrid, cxPC, cxContainer, cxLabel, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DateUtils,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPScxCommon, dxPSContainerLnk, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, cxGridExportLink,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk, dxBarBuiltInMenu,
  dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmTimelineReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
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
    ToolButton6: TToolButton;
    cxTabControl1: TcxTabControl;
    cxGrid1: TcxGrid;
    gvServicesTimeline: TcxGridDBTableView;
    gvServicesTimelineID: TcxGridDBColumn;
    gvServicesTimelineJobID: TcxGridDBColumn;
    gvServicesTimelineJobNum: TcxGridDBColumn;
    gvServicesTimelinePart: TcxGridDBColumn;
    gvServicesTimelineSales_Class: TcxGridDBColumn;
    gvServicesTimelineContractor: TcxGridDBColumn;
    gvServicesTimelineJob_Name: TcxGridDBColumn;
    gvServicesTimelineStreet_Num: TcxGridDBColumn;
    gvServicesTimelineStreet_Name: TcxGridDBColumn;
    gvServicesTimelineJob_Location: TcxGridDBColumn;
    gvServicesTimelineSales_Initial: TcxGridDBColumn;
    gvServicesTimelineLF_Size_Final: TcxGridDBColumn;
    gvServicesTimelineConstruction_Type: TcxGridDBColumn;
    gvServicesTimelineCommitted_Delivery_Date: TcxGridDBColumn;
    gvServicesTimelinePlanned_Install_Date: TcxGridDBColumn;
    gvServicesTimelineByWeek: TcxGridDBColumn;
    gvServicesTimelineProjectSuper: TcxGridDBColumn;
    gvServicesTimelineOfficePhone: TcxGridDBColumn;
    gvServicesTimelineCellPhone: TcxGridDBColumn;
    gvServicesTimelineEmail: TcxGridDBColumn;
    gvServicesTimelineInstallCrew: TcxGridDBColumn;
    gvServicesTimelinesvc_PlanWalkThru: TcxGridDBColumn;
    gvServicesTimelinesvc_PlanWalkThruComp: TcxGridDBColumn;
    gvServicesTimelineCommitted_CabInstall: TcxGridDBColumn;
    gvServicesTimelineCabInstall_Complete: TcxGridDBColumn;
    gvServicesTimelineInstallScorecardDate: TcxGridDBColumn;
    gvServicesTimelinePunchList: TcxGridDBColumn;
    gvServicesTimelinePunchCompleteDate: TcxGridDBColumn;
    gvServicesTimelinesvc_KnobsPulls: TcxGridDBColumn;
//    gvServicesTimelinesvc_KnobsPullsComp: TcxGridDBColumn;
    gvServicesTimelinesvc_ReturnTrip: TcxGridDBColumn;
    gvServicesTimelinesvc_ReturnTripComp: TcxGridDBColumn;
    gvServicesTimelinesvc_TouchUp: TcxGridDBColumn;
    gvServicesTimelinesvc_TouchUpComp: TcxGridDBColumn;
    gvServicesTimelinesvc_PostTouchUp: TcxGridDBColumn;
    gvServicesTimelinesvc_PostTouchUpComp: TcxGridDBColumn;
    gvServicesTimelinesvc_Stage: TcxGridDBColumn;
    gvServicesTimelineShipped: TcxGridDBColumn;
    gvServicesTimelinePercent_Complete_CabInstall: TcxGridDBColumn;
    Level1: TcxGridLevel;
    gvTimelineRep: TcxGridDBTableView;
    gvTimelineRepJobID: TcxGridDBColumn;
    gvTimelineRepJobNum: TcxGridDBColumn;
    gvTimelineRepPart: TcxGridDBColumn;
    gvTimelineRepSales_Class: TcxGridDBColumn;
    gvTimelineRepContractor: TcxGridDBColumn;
    gvTimelineRepJob_Name: TcxGridDBColumn;
    gvTimelineRepJob_Location: TcxGridDBColumn;
    gvTimelineRepInstallCrew: TcxGridDBColumn;
    gvTimelineRepCommitted_Delivery_Date: TcxGridDBColumn;
    gvTimelineRepPlanned_Install_Date: TcxGridDBColumn;
    gvTimelineRepLF_Size_Final: TcxGridDBColumn;
    gvTimelineRepStreet_Num: TcxGridDBColumn;
    gvTimelineRepStreet_Name: TcxGridDBColumn;
    gvTimelineRepsvc_PlanWalkThru: TcxGridDBColumn;
    gvTimelineRepsvc_KnobsPulls: TcxGridDBColumn;
    gvTimelineRepsvc_ReturnTrip: TcxGridDBColumn;
    gvTimelineRepsvc_TouchUp: TcxGridDBColumn;
    gvTimelineRepsvc_PostTouchUp: TcxGridDBColumn;
    gvTimelineRepsvc_PlanWalkThruComp: TcxGridDBColumn;
    gvTimelineRepsvc_KnobsPullsComp: TcxGridDBColumn;
    gvTimelineRepsvc_ReturnTripComp: TcxGridDBColumn;
    gvTimelineRepsvc_TouchUpComp: TcxGridDBColumn;
    gvTimelineRepsvc_PostTouchUpComp: TcxGridDBColumn;
    gvTimelineRepSales_Initial: TcxGridDBColumn;
    gvTimelineRepShipped: TcxGridDBColumn;
    gvTimelineRepID: TcxGridDBColumn;
    gvTimelineRepProjectSuper: TcxGridDBColumn;
    gvTimelineRepOfficePhone: TcxGridDBColumn;
    gvTimelineRepCellPhone: TcxGridDBColumn;
    gvTimelineRepCommitted_CabInstall: TcxGridDBColumn;
    gvTimelineRepInstallScorecardDate: TcxGridDBColumn;
    gvTimelineRepCabInstall_Complete: TcxGridDBColumn;
    gvTimelineRepConstruction_Type: TcxGridDBColumn;
    gvTimelineRepPercent_Complete_CabInstall: TcxGridDBColumn;
    gvTimelineRepEmail: TcxGridDBColumn;
    gvTimelineRepsvc_Stage: TcxGridDBColumn;
    gvTimelineRepPunch_Inst_CommitDate: TcxGridDBColumn;
    gvTimelineRepPunch_Inst_CompleteDate: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    procedure gvTimelineRepCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvTimelineRepCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure gvTimelineRepDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
    procedure btnDateRangeClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
  end;

var
  frmTimelineReport: TfrmTimelineReport;
const
  // grouping constants
  cGroupByWeek    = 2;   
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation

uses
  ufrmDateRange, ufrmInstallSchedule, ugridoperations;

{$R *.dfm}

procedure TfrmTimelineReport.gvTimelineRepCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTimelineReport.gvTimelineRepCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Level1.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end      
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;          
  end;    // for
end;

procedure TfrmTimelineReport.gvTimelineRepDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
  var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

  //group by week
  if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
  (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare := VarCompare(StartDateOfQuarter(V1), StartDateOfQuarter(V2));

  end
  //group by year
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(AYear, AYear2); //AYear - AYear2;
  end
  // default compare
  else if VarType(V1) = varNull then begin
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

// return starting month of quarter
function TfrmTimelineReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
//  Result := GetDateElement(ADate, deMonth) div 4 * 3 + 1;
end;

// return a dates starting quarter date
function TfrmTimelineReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

// return the quarter a date is in
function TfrmTimelineReport.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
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

// return a dates ending quarter date
procedure TfrmTimelineReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    frmDateRange.Top:= btnDateRange.Top + 20; //page header height = 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then begin //will set yearbeginning and yearending variables.
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);
    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
  end;  // try/finally
end;

procedure TfrmTimelineReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmTimelineReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL, sField : String;
begin
  inherited;
  try
    btnDateRange.Enabled:= False;
    screen.Cursor:= crSQLWait;
    Level1.GridView := gvTimelineRep;

    with frmInstallSchedule.qryTimelineRep do begin
        Close;
        SQL.Clear;
        sSQL := 'SELECT * FROM InstView  ';
        // current week
        if (cxtabControl1.TabIndex = 0) then begin
          WeekBeginning := DateOf(Now);
          WeekEnding    := (DateOf(Now));
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSql := sSql + 'WHERE (Committed_Delivery_Date > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Committed_Delivery_Date <= ''' + DateToStr(WeekEnding)    + ''') ';
          sSql := sSql + '   AND (Planned_Install_Date    >  ''12/31/2014'') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          btnDateRange.Enabled:= False;
          PCTExpandAll1.Click;
        end
        //  last week
        else if  (cxtabControl1.TabIndex = 1) then begin
          WeekBeginning := DateOf(Now - 7);
          WeekEnding    := DateOf(Now - 7);
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSql := sSql + 'WHERE (Committed_Delivery_Date > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Committed_Delivery_Date <= ''' + DateToStr(WeekEnding)    + ''') ';
          sSql := sSql + '   AND (Planned_Install_Date    > ''12/31/2014'') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          btnDateRange.Enabled:= False;
          PCTExpandAll1.Click;
        end
        //other views
        else begin

          sSql := sSql + 'WHERE (Committed_Delivery_Date >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Committed_Delivery_Date <= ''' + DateToStr(YearEnding)    + ''') ';
          sSql := sSql + '   AND (Planned_Install_Date    > ''12/31/2014'') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          btnDateRange.Enabled:= True;
          PCTCollapseAll1.Click;
        end;    // with
        sSql := sSql + 'ORDER BY Committed_Delivery_Date';
        Sql.Add(sSql);
        Open;
      end;

    // Date Range / Market views
    if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 5) then begin  //Finalized by Year
      btnDateRange.Enabled:= True;
      gvTimelineRepshipped.GroupIndex := -1;
      gvTimelineRepCommitted_CabInstall.GroupIndex := -1;
      gvTimelineRepCommitted_Delivery_Date.GroupIndex:= 0;
      // current week
      if cxTabControl1.TabIndex = 0 then
        gvTimelineRepCommitted_Delivery_Date.Tag := 0;
      // last week
      if cxTabControl1.TabIndex = 1 then
        gvTimelineRepCommitted_Delivery_Date.Tag := 0;
      // group by week
      if cxTabControl1.TabIndex = 2 then
        gvTimelineRepCommitted_Delivery_Date.Tag := cGroupByWeek
      // group by month
      else if cxTabControl1.TabIndex = 3 then
        gvTimelineRepCommitted_Delivery_Date.Tag := cGroupByMonth
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then
        gvTimelineRepCommitted_Delivery_Date.Tag := cGroupByQuarter
      // group by year
      else if cxTabControl1.TabIndex = 5 then
        gvTimelineRepCommitted_Delivery_Date.Tag := cGroupByYear
      end;

  finally
  	// free resources
    screen.Cursor:= crArrow;
    PCTRefreshButton1.Click;
    SaveGridToRegistry(gvTimelineRep);
  end;
end;

function TfrmTimelineReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmTimelineReport.FormCreate(Sender: TObject);
begin
  FormRev := '0.0e' ;
  inherited;
end;

procedure TfrmTimelineReport.FormShow(Sender: TObject);
var sToday, sSql1 : String;
begin
  inherited;

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  cxTabControl1Change(self);
end;

end.
