unit ufrmScorecard;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxContainer, cxLabel, ComCtrls, ToolWin, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, ExtCtrls, Menus, JvMenus, JvComponentBase, JvSystemPopup, cxDateUtils,
  JvExControls, JvGradient, cxTextEdit, cxCalendar, cxVariants, DateUtils, cxPC,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, dxPSCore, dxPSContainerLnk, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxRichEdit, cxHyperLinkEdit, cxMemo,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxBarBuiltInMenu,
  dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmScorecard = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnDateRange: TToolButton;
    ToolButton3: TToolButton;
    lblDateRange: TcxLabel;
    cxTabControl1: TcxTabControl;
    dxComponentPrinter1: TdxComponentPrinter;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxGrid: TcxGrid;
    gvScorecard: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    gvScorecardID: TcxGridDBColumn;
    gvScorecardLogInDate: TcxGridDBColumn;
    gvScorecardLoggedInBy: TcxGridDBColumn;
    gvScorecardwonum: TcxGridDBColumn;
    gvScorecardjobnum: TcxGridDBColumn;
    gvScorecardpart: TcxGridDBColumn;
    gvScorecardwodescription: TcxGridDBColumn;
    gvScorecardwocomments: TcxGridDBColumn;
    gvScorecardwoby: TcxGridDBColumn;
    gvScorecardLength_Appt: TcxGridDBColumn;
    gvScorecardwoapptdatecommit: TcxGridDBColumn;
    gvScorecardArrival_Time: TcxGridDBColumn;
    gvScorecardwoapptstatus: TcxGridDBColumn;
    gvScorecardwoappt_complete: TcxGridDBColumn;
    gvScorecardwoappt_percent: TcxGridDBColumn;
    gvScorecardwoapptontime: TcxGridDBColumn;
    gvScorecardwoappt_ontimepercent: TcxGridDBColumn;
    gvScorecardwoappt_completedate: TcxGridDBColumn;
    gvScorecardwoappt_missing: TcxGridDBColumn;
    gvScorecardwoappt_reason: TcxGridDBColumn;
    gvScorecardwoappt_loggedindate: TcxGridDBColumn;
    gvScorecardwoappt_loggedinby: TcxGridDBColumn;
    gvScorecardDaysBetween_Appt: TcxGridDBColumn;
    gvScorecardwoclass: TcxGridDBColumn;
    gvScorecardMissing_MainDept: TcxGridDBColumn;
    gvScorecardMissing_SubDept: TcxGridDBColumn;
    gvScorecardMissing_Category: TcxGridDBColumn;
    gvScorecardMissing_RootCause: TcxGridDBColumn;
    gvScorecardMissing_Counter: TcxGridDBColumn;
    gvScorecardwoCancel: TcxGridDBColumn;
    gvScorecardwoRegion: TcxGridDBColumn;
    gvScorecardOwner: TcxGridDBColumn;
    gvScorecardSales_Initial: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure DataControllerCompare(ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure gvYearToDateCustomDrawGroupCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
              AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure gvCurrentWeekCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnDateRangeClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure gvScorecardDblClick(Sender: TObject);
    procedure gvScorecardwoRegionGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
  end;

var
  frmScorecard: TfrmScorecard;
const
  // grouping constants
  cGroupByWeek    = 2;   
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation
uses udmWorkOrder, ufrmDateRange, uGridOperations, ufrmWorkorder, ufrmScoreForm;

{$R *.dfm}

procedure TfrmScorecard.FormCreate(Sender: TObject);
begin
  FormRev := '1.2g';
  inherited;

end;

procedure TfrmScorecard.FormShow(Sender: TObject);
var sToday, sSql1 : String;
begin
  inherited;


  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  sToday := DateTimeToStr(Now);
  //Calculate days between Delivery Start and Delivery Complete  NEGATIVE
  sSql1 := ' UPDATE Workorder SET DaysBetween_Appt = (SELECT (COUNT(ID) - 1) AS DaysBetween_Appt From Calendar WHERE ((OfficeWorkdays = ''Workday'') OR (OfficeWorkdays = ''Closure''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN Workorder.woappt_commitdate AND Workorder.woappt_completedate ))';
  sSql1 := sSql1 + ' WHERE woapptdate >= ''4/1/2014'' AND woappt_completedate > woappt_commitdate ' ;
  dmWorkorder.ADOCommand1.CommandText:= sSql1;
  dmWorkorder.ADOCommand1.Execute;
  //Calculate days between Delivery Start and Delivery Complete
  sSql1 := ' UPDATE Workorder SET DaysBetween_Appt = -(SELECT (COUNT(ID) - 1) AS DaysBetween_Appt From Calendar WHERE ((OfficeWorkdays = ''Workday'') OR (OfficeWorkdays = ''Closure''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN Workorder.woappt_completedate AND Workorder.woappt_commitdate ))';
  sSql1 := sSql1 + ' WHERE woapptdate >= ''4/1/2014'' AND woappt_completedate < woappt_commitdate ' ;
  dmWorkorder.ADOCommand1.CommandText:= sSql1;
  dmWorkorder.ADOCommand1.Execute;
  //CALCULATE SAME DAY DELIVERY
  sSql1 := ' UPDATE Workorder SET DaysBetween_Appt = 0';
  sSql1 := sSql1 + ' WHERE woapptdate >= ''4/1/2014'' AND woappt_commitdate = woappt_completedate ' ;
  dmWorkorder.ADOCommand1.CommandText:= sSql1;
  dmWorkorder.ADOCommand1.Execute;
  //NULL
  sSql1 := ' UPDATE Workorder SET DaysBetween_Appt = NULL';
  sSql1 := sSql1 + ' WHERE woapptdate >= ''1/1/2011'' AND DaysBetween_Appt IS NOT NULL AND woappt_completedate IS NULL ' ;
  dmWorkorder.ADOCommand1.CommandText:= sSql1;
  dmWorkorder.ADOCommand1.Execute;

  cxTabControl1Change(self);
end;

procedure TfrmScorecard.btnDateRangeClick(Sender: TObject);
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

procedure TfrmScorecard.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSql: String;
begin
  inherited;
  try
    btnDateRange.Enabled:= False;
    gvScorecardwoapptdatecommit.GroupIndex := 0;
    screen.Cursor:= crSQLWait;
    with dmWorkorder.qryScorecard do begin
        Close;
        SQL.Clear;
        sSQL := 'SELECT * FROM Workorder_View ';// WHERE woclass = ''DP'' ';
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
          sSql := sSql + 'WHERE (woappt_commitdate > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (woappt_commitdate <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          SaveGridToRegistry(gvScorecard);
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
          sSql := sSql + 'WHERE (woappt_commitdate > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (woappt_commitdate <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          SaveGridToRegistry(gvScorecard);
          PCTExpandAll1.Click;
        end
        //other views
        else begin
          sSql := sSql + 'WHERE (woappt_commitdate > ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (woappt_commitdate <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          SaveGridToRegistry(gvScorecard);
          PCTCollapseAll1.Click;
        end;    // with
        sSql := sSql + 'ORDER BY woappt_commitdate';
        Sql.Add(sSql);
        Open;
      end;

      // group by week
      if cxTabControl1.TabIndex = 0 then begin
        gvScorecardwoapptdatecommit.Tag := 0;
        gvScorecardwoapptdatecommit.DateTimeGrouping := dtgbyDate;
      end;
      // group by week
      if cxTabControl1.TabIndex = 1 then begin
        gvScorecardwoapptdatecommit.Tag := 0;
        gvScorecardwoapptdatecommit.DateTimeGrouping := dtgbyDate;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        btnDateRange.Enabled:= True;
        gvScorecardwoapptdatecommit.Tag := cGroupByWeek;
        gvScorecardwoapptdatecommit.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by month
      if cxTabControl1.TabIndex = 3 then begin
        btnDateRange.Enabled:= True;
        gvScorecardwoapptdatecommit.Tag := cGroupByMonth;
        gvScorecardwoapptdatecommit.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by quarter
      if cxTabControl1.TabIndex = 4 then begin
        btnDateRange.Enabled:= True;
        gvScorecardwoapptdatecommit.Tag := cGroupByQuarter;
        gvScorecardwoapptdatecommit.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by quarteryear
      if cxTabControl1.TabIndex = 5 then begin
        btnDateRange.Enabled:= True;
        gvScorecardwoapptdatecommit.Tag := cGroupByYear;
        gvScorecardwoapptdatecommit.DateTimeGrouping := dtgByDateAndTime;
      end;

      //FILTER
      with gvScorecard.DataController.Filter do begin
          Clear;
          Root.AddItem(gvScorecardwoappt_complete, foNotLike, '', 'Blank');
          Root.AddItem(gvScorecardwoCancel, foLike, '', 'Blank');
          //          Root.AddItem(gvScorecardwoclass, foEqual, 'DP', 'DP');
          Active := True;
        end;

/////////////////TEST.............................
//    // Current Week gridview
//    if cxTabControl1.TabIndex = 0 then begin  //Bid - Current Week
//      gvScorecardwoapptdate.GroupIndex := -1;
//      gvScorecardwoby.GroupIndex:= 0;
//
//      WeekBeginning:= (DateOf(Now));
//      WeekEnding:= (DateOf(Now));
//      i:= 0;
//      j:= 0;
//      while DayOfTheWeek(WeekEnding + i ) <> 7 do //move forward to sunday
//        inc(i);
//      while DayOfTheWeek(WeekBeginning - j) <> 7 do //move backward to sunday.
//        Inc(j);
//
//      with dmWorkorder.qryScorecard do begin
//        Close;
//        SQL.Clear;
//        SQL.Add('SELECT * FROM ChangeLog_Workorder_View WHERE (woapptdate > ''' + DateTimeToStr(WeekBeginning) + ''') AND (woapptdate <= ''' +  DateTimeToStr(WeekEnding) + ''' ');
//        Open;
//      end;    // with
//      PCTCollapseAll1.Click;
//    end
//
//    // Last week gridview
//    else if cxTabControl1.TabIndex = 1 then begin
//      gvScorecardwoapptdate.GroupIndex := -1;
//      gvScorecardwoby.GroupIndex:= 0;
//
//      WeekBeginning:= (DateOf(Now - 7));   //somewhere in last week.
//      WeekEnding:= (DateOf(Now - 7));
//      i:= 0;
//      j:= 0;
//      while DayOfTheWeek(WeekEnding + i ) <> 7 do //move forward to sunday
//        inc(i);
//      while DayOfTheWeek(WeekBeginning - j) <> 7 do //move backward to sunday.
//        Inc(j);
//
//      // last week query
//      with dmWorkorder.qryScorecard do begin
//        Close;
//        SQL.Clear;
//        SQL.Add('SELECT * FROM ChangeLog_Workorder_View WHERE (woapptdate > ''' + DateTimeToStr(WeekBeginning) + ''') AND (woapptdate <= ''' +  DateTimeToStr(WeekEnding) + ''' ');
//        Open;
//      end;    // with
//      PCTCollapseAll1.Click;
//    end
//
//    // Date Range
//    else if (cxTabControl1.TabIndex >= 2) then begin  //Finalized by Year
//      gvScorecardwoapptdate.GroupIndex := 0;
//      gvScorecardwoby.GroupIndex:= 1;
//
//      btnDateRange.Enabled:= True;
//      // group by week
//      if cxTabControl1.TabIndex = 2 then
//        gvScorecardwoapptdate.Tag := cGroupByWeek
//      // group by month
//      else if cxTabControl1.TabIndex = 3 then
//        gvScorecardwoapptdate.Tag := cGroupByMonth
//      // group by quarter
//      else if cxTabControl1.TabIndex = 4 then
//        gvScorecardwoapptdate.Tag := cGroupByQuarter
//      // group by quarteryear
//      else if cxTabControl1.TabIndex = 5 then
//        gvScorecardwoapptdate.Tag := cGroupByYear;
//
//      with dmWorkorder.qryScorecard do begin
//        Close;
//        SQL.Clear;
//        SQL.Add('SELECT * FROM ChangeLog_Workorder_View WHERE (woapptdate > ''' + DateTimeToStr(YearBeginning) + ''') AND (woapptdate <= ''' +  DateTimeToStr(YearEnding) + ''' ORDER BY woapptdate');
//        Open;
//      end;
//      PCTCollapseAll1.Click;
//    end;
  finally
  	// free resources
    screen.Cursor:= crArrow;
  end;  // try/finally
end;

procedure TfrmScorecard.DataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
//  T,V: TDateTime;
begin
  inherited;

    //group by week
  if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
//    DecodeDate(V1, AYear, AMonth1, ADay);
//    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare := VarCompare(StartDateOfQuarter(V1{, True}), StartDateOfQuarter(V2{, True}));

  end
  //group by year
  else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

// return the quarter a date is in
function TfrmScorecard.GetDateQuarterValue(ADate: TDateTime): String;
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


// return starting month of quarter
function TfrmScorecard.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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


// return a dates starting quarter date
function TfrmScorecard.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

// return a dates ending quarter date
function TfrmScorecard.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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


// show custom group text
procedure TfrmScorecard.gvCurrentWeekCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;


procedure TfrmScorecard.gvScorecardDblClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;
    try
    Screen.Cursor:= crSQLWait;

      if frmScoreForm = nil then
      Application.CreateForm(TfrmScoreForm, frmScoreForm);

      with frmScoreForm do begin
        iRecordID    := gvScorecard.Controller.SelectedRecords[0].RecordIndex;
        sWoNum       := gvScorecard.DataController.GetValue(iRecordID, gvScorecardwonum.Index);
        ShowModal;
      end;
    finally
  	  // free resources
      FreeAndNil(frmScoreForm);
      PCTRefreshButton1.Click;
      Screen.Cursor:= crArrow;
    end  // try/finally

end;

procedure TfrmScorecard.gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmScorecard.gvScorecardwoRegionGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  sRegion, sOwner : String;
begin
  inherited;
  sRegion := VarToStr(ARecord.Values[gvScorecardSales_Initial.Index]);
  sOwner := VarToStr(ARecord.Values[gvScorecardOwner.Index]);
  if (sRegion = 'RS') then AText := '1';
  if (sRegion = 'SG') then AText := '1';
  if (sRegion = 'TD') then AText := '3';
  if (sRegion = 'NS') then AText := '3';
  if (sRegion = 'SY') then AText := '3';
  if (sRegion = 'TS') then AText := '4';
  if (sRegion = 'EB') then AText := '4';
  if (sRegion = 'AS') then AText := '4';
  if (sRegion = 'PD') AND (sOwner = 'Schaefer Ranch') then AText := '1';
  if (sRegion = 'PD') AND (sOwner = 'The Ridge') then AText := '1';
  if (sRegion = 'PD') AND (sOwner = 'Roubion') then AText := '3';
  if (sRegion = 'PD') AND (sOwner = 'Norris Canyon') then AText := '3';
  if (sRegion = 'PD') AND (sOwner = 'Almonte') then AText := '3';
  if (sRegion = 'PD') AND (sOwner = 'Sycamore') then AText := '3';
  if (sRegion = 'PD') AND (sOwner = 'Wilder Ranch') then AText := '4';
  if (sRegion = 'PD') AND (sOwner = 'The Gallery') then AText := '4';
  if (sRegion = 'PD') AND (sOwner = 'The Highlands') then AText := '4';
  if (sRegion = 'PD') AND (sOwner = 'The Reserve') then AText := '4';
  if (sRegion = 'PD') AND (sOwner = 'Trilogy') then AText := '5';
  if (sRegion = 'PD') AND (sOwner = 'Jordan Ranch') then AText := '5';
end;

procedure TfrmScorecard.gvYearToDateCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(cxGrid1Level1.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end      
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;          
  end;    // for
end;


end.
