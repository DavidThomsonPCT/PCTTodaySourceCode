unit ufrmEmployeePerformance2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxContainer, cxLabel, ComCtrls, ToolWin, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, ExtCtrls, Menus, JvMenus, JvComponentBase, JvSystemPopup, cxDateUtils,
  JvExControls, JvGradient, cxTextEdit, cxCalendar, cxVariants, DateUtils, cxPC,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, dxPSCore, dxPSContainerLnk, dxPScxCommon, dxPScxGrid6Lnk,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxRichEdit, cxHyperLinkEdit, cxMemo;

type
  TfrmEmployeePerformance2 = class(TPCTSecureForm)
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
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxGrid: TcxGrid;
    gvEmployeePerformance: TcxGridDBTableView;
    gvEmployeePerformanceID: TcxGridDBColumn;
    gvEmployeePerformanceEmployeeID: TcxGridDBColumn;
    gvEmployeePerformanceLegalLastName: TcxGridDBColumn;
    gvEmployeePerformanceContactName: TcxGridDBColumn;
    gvEmployeePerformanceSubDept: TcxGridDBColumn;
    gvEmployeePerformancePosition: TcxGridDBColumn;
    gvEmployeePerformanceLogInDate: TcxGridDBColumn;
    gvEmployeePerformanceLoggedInBy: TcxGridDBColumn;
    gvEmployeePerformancePerformanceDate: TcxGridDBColumn;
    gvEmployeePerformanceMainCategory: TcxGridDBColumn;
    gvEmployeePerformanceSubCategory: TcxGridDBColumn;
    gvEmployeePerformanceComments: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    dxComponentPrinter1Link1: TdxGridReportLink;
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
    procedure gvRFAreportDblClick(Sender: TObject);
    procedure gvEmployeePerformanceEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
  end;

var
  frmEmployeePerformance2: TfrmEmployeePerformance2;
const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation
uses udmTrainingMain, ufrmDateRange, uGridOperations, ufrmTrainingMain;

{$R *.dfm}

procedure TfrmEmployeePerformance2.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;

end;

procedure TfrmEmployeePerformance2.FormShow(Sender: TObject);
var sToday, sSql1 : String;
begin
  inherited;


  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  cxTabControl1Change(self);
end;

procedure TfrmEmployeePerformance2.btnDateRangeClick(Sender: TObject);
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

procedure TfrmEmployeePerformance2.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSql: String;
begin
  inherited;
  try
    btnDateRange.Enabled:= False;
    gvEmployeePerformancePerformanceDate.GroupIndex := 0;
    screen.Cursor:= crSQLWait;
    with dmTrainingMain.qryPerfReport do begin
        Close;
        SQL.Clear;
        sSQL := 'SELECT * FROM Employee_Performance_View ';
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
          sSql := sSql + 'WHERE (PerformanceDate > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (PerformanceDate <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          SaveGridToRegistry(gvEmployeePerformance);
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
          sSql := sSql + 'WHERE (PerformanceDate > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (PerformanceDate <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          SaveGridToRegistry(gvEmployeePerformance);
          PCTExpandAll1.Click;
        end
        //other views
        else begin
          btnDateRange.Enabled:= True;
          sSql := sSql + 'WHERE (PerformanceDate > ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (PerformanceDate <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          SaveGridToRegistry(gvEmployeePerformance);
          PCTCollapseAll1.Click;
        end;    // with
        sSql := sSql + 'ORDER BY PerformanceDate';
        Sql.Add(sSql);
        Open;
      end;

      // group by week
      if cxTabControl1.TabIndex = 0 then begin
        gvEmployeePerformancePerformanceDate.Tag := 0;
        gvEmployeePerformancePerformanceDate.DateTimeGrouping := dtgbyDate;
      end;
      // group by week
      if cxTabControl1.TabIndex = 1 then begin
        gvEmployeePerformancePerformanceDate.Tag := 0;
        gvEmployeePerformancePerformanceDate.DateTimeGrouping := dtgbyDate;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        gvEmployeePerformancePerformanceDate.Tag := cGroupByWeek;
        gvEmployeePerformancePerformanceDate.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by month
      if cxTabControl1.TabIndex = 3 then begin
        gvEmployeePerformancePerformanceDate.Tag := cGroupByMonth;
        gvEmployeePerformancePerformanceDate.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by quarter
      if cxTabControl1.TabIndex = 4 then begin
        gvEmployeePerformancePerformanceDate.Tag := cGroupByQuarter;
        gvEmployeePerformancePerformanceDate.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by quarteryear
      if cxTabControl1.TabIndex = 5 then begin
        gvEmployeePerformancePerformanceDate.Tag := cGroupByYear;
        gvEmployeePerformancePerformanceDate.DateTimeGrouping := dtgByDateAndTime;
      end;

      //FILTER
      with gvEmployeePerformance.DataController.Filter do begin
          Clear;
//          Root.AddItem(gvRFAreportwoCancel, foLike, '', 'Blank');
          Active := True;
        end;

  finally
  	// free resources
    screen.Cursor:= crArrow;
  end;  // try/finally
end;

procedure TfrmEmployeePerformance2.DataControllerCompare(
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
function TfrmEmployeePerformance2.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
    i, iQtr: integer;
begin
//   i := GetDateElement(Adate, deMonth) div 4 + 1;
  i := GetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else if (i >= 4) and (i <= 6) then
    iQtr := 2
  else if (i >= 7) and (i <= 9) then
    iQtr := 3
  else if (i >= 10) and (i <= 12) then
    iQtr := 4;

   sQtr := IntToStr(iQtr);
   i := GetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;


// return starting month of quarter
function TfrmEmployeePerformance2.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var iMonth: Integer;
begin
  iMonth := GetDateElement(ADate, demonth);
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
function TfrmEmployeePerformance2.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(GetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;



// return a dates ending quarter date
function TfrmEmployeePerformance2.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := GetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;


// show custom group text
procedure TfrmEmployeePerformance2.gvCurrentWeekCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;


procedure TfrmEmployeePerformance2.gvEmployeePerformanceEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = gvEmployeePerformancePerformanceDate then AAllow := True else AAllow := False;
end;

procedure TfrmEmployeePerformance2.gvRFAreportDblClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;
//    try
//    Screen.Cursor:= crSQLWait;
//
//      if frmScoreForm = nil then
//      Application.CreateForm(TfrmScoreForm, frmScoreForm);
//
//      with frmScoreForm do begin
//        iRecordID    := gvScorecard.Controller.SelectedRecords[0].RecordIndex;
//        sWoNum       := gvScorecard.DataController.GetValue(iRecordID, gvScorecardwonum.Index);
//        ShowModal;
//      end;
//    finally
//  	  // free resources
//      FreeAndNil(frmScoreForm);
//      PCTRefreshButton1.Click;
//      Screen.Cursor:= crArrow;
//    end  // try/finally

end;

procedure TfrmEmployeePerformance2.gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmEmployeePerformance2.gvYearToDateCustomDrawGroupCell(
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
