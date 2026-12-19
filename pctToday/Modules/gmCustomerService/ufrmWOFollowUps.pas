unit ufrmWOFollowUps;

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
  cxGridCustomPopupMenu, cxGridPopupMenu, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmWOFollowups = class(TPCTSecureForm)
    cxGrid: TcxGrid;
    gvLastWeek: TcxGridDBTableView;
    gvCurrentWeek: TcxGridDBTableView;
    gvYearToDate: TcxGridDBTableView;
    Level1: TcxGridLevel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnDateRange: TToolButton;
    ToolButton3: TToolButton;
    lblDateRange: TcxLabel;
    gvCurrentWeekID: TcxGridDBColumn;
    gvCurrentWeekLogInDate: TcxGridDBColumn;
    gvCurrentWeekLoggedInBy: TcxGridDBColumn;
    gvCurrentWeekContact: TcxGridDBColumn;
    gvCurrentWeekComment: TcxGridDBColumn;
    gvCurrentWeekNewWorkOrderDate: TcxGridDBColumn;
    gvCurrentWeekwonum: TcxGridDBColumn;
    gvLastWeekID: TcxGridDBColumn;
    gvLastWeekLogInDate: TcxGridDBColumn;
    gvLastWeekLoggedInBy: TcxGridDBColumn;
    gvLastWeekContact: TcxGridDBColumn;
    gvLastWeekComment: TcxGridDBColumn;
    gvLastWeekNewWorkOrderDate: TcxGridDBColumn;
    gvLastWeekwonum: TcxGridDBColumn;
    gvYearToDateID: TcxGridDBColumn;
    gvYearToDateLogInDate: TcxGridDBColumn;
    gvYearToDateLoggedInBy: TcxGridDBColumn;
    gvYearToDateContact: TcxGridDBColumn;
    gvYearToDateComment: TcxGridDBColumn;
    gvYearToDateNewWorkOrderDate: TcxGridDBColumn;
    gvYearToDatewonum: TcxGridDBColumn;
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
    gvCurrentWeekwoRegion: TcxGridDBColumn;
    gvLastWeekwoRegion: TcxGridDBColumn;
    gvYearToDatewoRegion: TcxGridDBColumn;
    gvInitialContact: TcxGridDBTableView;
    gvInitialContactwoJobID: TcxGridDBColumn;
    gvInitialContactjobnum: TcxGridDBColumn;
    gvInitialContactpart: TcxGridDBColumn;
    gvInitialContactwonum: TcxGridDBColumn;
    gvInitialContactRequest_Turned_In: TcxGridDBColumn;
    gvInitialContactLogInDate: TcxGridDBColumn;
    gvInitialContactLoggedInBy: TcxGridDBColumn;
    gvInitialContactActionTaken: TcxGridDBColumn;
    gvInitialContactContact: TcxGridDBColumn;
    gvInitialContactComment: TcxGridDBColumn;
    gvInitialContactStage: TcxGridDBColumn;
    gvInitialContactInitialContactDays: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    gvCurrentWeekActionTaken: TcxGridDBColumn;
    gvCurrentWeekJobNum: TcxGridDBColumn;
    gvCurrentWeekPart: TcxGridDBColumn;
    gvCurrentWeekSales_Initial: TcxGridDBColumn;
    gvLastWeekActionTaken: TcxGridDBColumn;
    gvLastWeekJobNum: TcxGridDBColumn;
    gvLastWeekPart: TcxGridDBColumn;
    gvLastWeekSales_Initial: TcxGridDBColumn;
    gvYearToDateActionTaken: TcxGridDBColumn;
    gvYearToDateJobNum: TcxGridDBColumn;
    gvYearToDatePart: TcxGridDBColumn;
    gvYearToDateSales_Initial: TcxGridDBColumn;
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
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
  end;

var
  frmWOFollowups: TfrmWOFollowups;
const
  // grouping constants
  cGroupByWeek    = 2;   
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation
uses udmWorkOrder, ufrmDateRange, uGridOperations;

{$R *.dfm}

procedure TfrmWOFollowups.FormCreate(Sender: TObject);
begin
  FormRev := '1.0e';
  inherited;

end;

procedure TfrmWOFollowups.FormShow(Sender: TObject);
var sToday, sSql1 : String;
begin
  inherited;
  SaveGridToRegistry(gvYearToDate);
  SaveGridToRegistry(gvLastWeek);
  SaveGridToRegistry(gvCurrentWeek);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

//  sToday := DateTimeToStr(Now);
//  //Calculate days between initial request to initial customer contact
//  sSql1 := ' UPDATE Workorder_ActionTaken SET InitialContactDays = (SELECT (COUNT(ID) - 1) AS InitialContactDays From Calendar WHERE (OfficeWorkdays = ''Workday'')';
//  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN Workorder_ActionTaken.Request_Turned_In AND Workorder_ActionTaken.LogInDate ))';
//  dmWorkorder.ADOCommand1.CommandText:= sSql1;
//  dmWorkorder.ADOCommand1.Execute;
//  //Calculate days between initial request to initial customer contact - NEGATIVE
//  sSql1 := ' UPDATE Workorder_ActionTaken SET InitialContactDays = -(SELECT (COUNT(ID) - 1) AS InitialContactDays From Calendar WHERE (OfficeWorkdays = ''Workday'')';
//  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN Workorder_ActionTaken.Request_Turned_In AND Workorder_ActionTaken.LogInDate AND InitialContactDays < 0 ))';
//  dmWorkorder.ADOCommand1.CommandText:= sSql1;
//  dmWorkorder.ADOCommand1.Execute;




  cxTabControl1Change(self);
end;

procedure TfrmWOFollowups.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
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
  Screen.Cursor := crArrow;
end;

procedure TfrmWOFollowups.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  s: String;
begin
  inherited;
  try
    btnDateRange.Enabled:= False;
    screen.Cursor:= crSQLWait;

    // Current Week gridview
    if cxTabControl1.TabIndex = 0 then begin  //Bid - Current Week
      WeekBeginning:= (DateOf(Now));
      WeekEnding:= (DateOf(Now));
      i:= 0;
      j:= 0;
      while DayOfTheWeek(WeekEnding + i ) <> 7 do //move forward to sunday
        inc(i);
      while DayOfTheWeek(WeekBeginning - j) <> 7 do //move backward to sunday.
        Inc(j);

      Level1.GridView:= gvCurrentWeek;
      with dmWorkorder.qryWOFollowUps do begin
        Close;
        SQL.Clear;
        s := 'SELECT ChangeLog_WorkOrder.LogInDate, ChangeLog_WorkOrder.LoggedInBy, ChangeLog_WorkOrder.Contact, ';
        s := s + ' ChangeLog_WorkOrder.Comment, ChangeLog_WorkOrder.NewWorkOrderDate, ChangeLog_WorkOrder.wonum, ChangeLog_WorkOrder.ActionTaken, ';
        s := s + ' workorder_view.woRegion, ChangeLog_WorkOrder.JobID, ChangeLog_WorkOrder.ID, workorder_view.jobnum, workorder_view.part, workorder_view.Sales_Initial  ';
        s := s + ' FROM ChangeLog_WorkOrder INNER JOIN  workorder_view ON ChangeLog_WorkOrder.wonum = workorder_view.wonum ';
//        s := 'Select * FROM ChangeLog_Workorder ' +
        s := s + ' WHERE (ChangeLog_WorkOrder.LogInDate >= ''' + DateTimeToStr(WeekBeginning -j) + ''') AND (ChangeLog_WorkOrder.LogInDate <= ''' +  DateTimeToStr(WeekEnding + i ) + ''')';
        SQL.Add(s);
        Open;
      end;    // with
      PCTCollapseAll1.Click;
    end

    // Last week gridview
    else if cxTabControl1.TabIndex = 1 then begin
      WeekBeginning:= (DateOf(Now - 7));   //somewhere in last week.
      WeekEnding:= (DateOf(Now - 7));
      i:= 0;
      j:= 0;  
      while DayOfTheWeek(WeekEnding + i ) <> 7 do //move forward to sunday
        inc(i);
      while DayOfTheWeek(WeekBeginning - j) <> 7 do //move backward to sunday.
        Inc(j);

      Level1.GridView:= gvLastWeek;
      // last week query
      with dmWorkorder.qryWOFollowUps do begin
        Close;
        SQL.Clear;
        s := 'SELECT ChangeLog_WorkOrder.LogInDate, ChangeLog_WorkOrder.LoggedInBy, ChangeLog_WorkOrder.Contact, ';
        s := s + ' ChangeLog_WorkOrder.Comment, ChangeLog_WorkOrder.NewWorkOrderDate, ChangeLog_WorkOrder.wonum, ChangeLog_WorkOrder.ActionTaken, ';
        s := s + ' workorder_view.woRegion, ChangeLog_WorkOrder.JobID, ChangeLog_WorkOrder.ID, workorder_view.jobnum, workorder_view.part, workorder_view.Sales_Initial  ';
        s := s + ' FROM ChangeLog_WorkOrder INNER JOIN  workorder_view ON ChangeLog_WorkOrder.wonum = workorder_view.wonum ';
//        s := 'Select * FROM ChangeLog_Workorder ' +
        s := s + ' WHERE (ChangeLog_WorkOrder.LogInDate >= ''' + DateTimeToStr(WeekBeginning -j) + ''') AND (ChangeLog_WorkOrder.LogInDate <= ''' +  DateTimeToStr(WeekEnding + i ) + ''')';
        SQL.Add(s);
        Open;
      end;    // with
      PCTCollapseAll1.Click;
    end

    // Date Range
    else if (cxTabControl1.TabIndex >= 2) AND (cxTabControl1.TabIndex <= 5) then begin  //Finalized by Year
      AppLog.Msg := ' ENTER setup YTDGridView';
      btnDateRange.Enabled:= True;

      // group by week
      if cxTabControl1.TabIndex = 2 then
        gvYearToDateLogInDate.Tag := cGroupByWeek
      // group by month
      else if cxTabControl1.TabIndex = 3 then
        gvYearToDateLogInDate.Tag := cGroupByMonth
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then
        gvYearToDateLogInDate.Tag := cGroupByQuarter
      // group by quarteryear
      else if cxTabControl1.TabIndex = 5 then
        gvYearToDateLogInDate.Tag := cGroupByYear;

      Level1.GridView := gvYearToDate;
      with dmWorkorder.qryWOFollowUps do begin
        Close;
        SQL.Clear;
        s := 'SELECT ChangeLog_WorkOrder.LogInDate, ChangeLog_WorkOrder.LoggedInBy, ChangeLog_WorkOrder.Contact, ';
        s := s + ' ChangeLog_WorkOrder.Comment, ChangeLog_WorkOrder.NewWorkOrderDate, ChangeLog_WorkOrder.wonum, ChangeLog_WorkOrder.ActionTaken, ';
        s := s + ' workorder_view.woRegion, ChangeLog_WorkOrder.JobID, ChangeLog_WorkOrder.ID, workorder_view.jobnum, workorder_view.part, workorder_view.Sales_Initial  ';
        s := s + ' FROM ChangeLog_WorkOrder INNER JOIN  workorder_view ON ChangeLog_WorkOrder.wonum = workorder_view.wonum ';
//        s := 'Select * FROM ChangeLog_Workorder ' +
        s := s + ' WHERE (ChangeLog_WorkOrder.LogInDate >= ''' + DateTimeToStr(YearBeginning) + ''') AND (ChangeLog_WorkOrder.LogInDate <= ''' +  DateTimeToStr(YearEnding) + ''')';
        s := s + ' ORDER BY LogInDate';
        SQL.Add(s);
        Open;
      end;
      PCTCollapseAll1.Click;
    end
    else if cxTabControl1.TabIndex = 6 then begin
      Level1.GridView := gvInitialContact;
      with dmWorkorder.qryInitialContact do begin
        Close;
        SQL.Clear;
        s := 'SELECT woJobID, jobnum, part, wonum, Request_Turned_In, LogInDate, LoggedInBy, ActionTaken, Contact, Comment, Stage, InitialContactDays ';
        s := s + 'FROM Workorder_ActionTaken AS Workorder_ActionTaken_1 WHERE (LogInDate IN (SELECT MIN(LogInDate) AS Expr1 FROM Workorder_ActionTaken WHERE (wonum = Workorder_ActionTaken_1.wonum))) ';
        SQL.Add(s);
        Open;
      end;
      PCTCollapseAll1.Click;
    end;
  finally
  	// free resources
    screen.Cursor:= crArrow;
  end;  // try/finally
end;

procedure TfrmWOFollowups.DataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
//  T,V: TDateTime;
begin
  inherited;

    //group by week
  if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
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
    Compare := VarCompare(StartDateOfQuarter(V1{, True}), StartDateOfQuarter(V2{, True}));

  end
  //group by year
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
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
function TfrmWOFollowups.GetDateQuarterValue(ADate: TDateTime): String;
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
function TfrmWOFollowups.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
function TfrmWOFollowups.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result :=
    EncodeDate(dxGetDateElement(ADate, deYear),StartMonthOfQuarter(Adate), 1);
end;



// return a dates ending quarter date
function TfrmWOFollowups.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
procedure TfrmWOFollowups.gvCurrentWeekCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;


procedure TfrmWOFollowups.gvYearToDateCustomDrawGroupCell(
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


end.
