unit ufrmCustomAppsReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxSkinscxPCPainter, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxTextEdit, cxCalendar, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, cxPC, cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore, dxPScxCommon,
  cxContainer, cxLabel, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  DateUtils, cxDateUtils, cxVariants, ToolWin, cxCurrencyEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers;

type
  TfrmCustomAppsReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton3: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxTabControl1: TcxTabControl;
    cxGrid: TcxGrid;
    gvLastWeek: TcxGridDBTableView;
    gvCurrentWeek: TcxGridDBTableView;
    gvYearToDate: TcxGridDBTableView;
    Level1: TcxGridLevel;
    gvCurrentWeekCAID: TcxGridDBColumn;
    gvCurrentWeekJobNum: TcxGridDBColumn;
    gvCurrentWeekPart: TcxGridDBColumn;
    gvCurrentWeekDescription: TcxGridDBColumn;
    gvCurrentWeekPrice: TcxGridDBColumn;
    gvCurrentWeekPriceNotes: TcxGridDBColumn;
    gvCurrentWeekComments: TcxGridDBColumn;
    gvCurrentWeekLoggedInBy: TcxGridDBColumn;
    gvCurrentWeekLoggedInDate: TcxGridDBColumn;
    gvCurrentWeekpcJobID: TcxGridDBColumn;
    gvCurrentWeekContractor: TcxGridDBColumn;
    gvCurrentWeekJob_Name: TcxGridDBColumn;
    gvCurrentWeekJob_Location: TcxGridDBColumn;
    gvCurrentWeekApproved_Sales: TcxGridDBColumn;
    gvCurrentWeekSales_Amount: TcxGridDBColumn;
    gvCurrentWeekLF_SIZE: TcxGridDBColumn;
    gvCurrentWeekFinalized_Sales: TcxGridDBColumn;
    gvCurrentWeekFinalized_Sales_Amount: TcxGridDBColumn;
    gvCurrentWeekLF_Size_Final: TcxGridDBColumn;
    gvCurrentWeekLFbid: TcxGridDBColumn;
    gvCurrentWeekbidsubmitted: TcxGridDBColumn;
    gvCurrentWeekbidamount: TcxGridDBColumn;
    gvCurrentWeekSales_Initial: TcxGridDBColumn;
    gvCurrentWeekMainCatName: TcxGridDBColumn;
    gvCurrentWeekSubCatName: TcxGridDBColumn;
    gvCurrentWeekPlanned_Shipped_Date: TcxGridDBColumn;
    gvCurrentWeekPlanned_Install_Date: TcxGridDBColumn;
    gvLastWeekCAID: TcxGridDBColumn;
    gvLastWeekJobNum: TcxGridDBColumn;
    gvLastWeekPart: TcxGridDBColumn;
    gvLastWeekDescription: TcxGridDBColumn;
    gvLastWeekPrice: TcxGridDBColumn;
    gvLastWeekPriceNotes: TcxGridDBColumn;
    gvLastWeekComments: TcxGridDBColumn;
    gvLastWeekLoggedInBy: TcxGridDBColumn;
    gvLastWeekLoggedInDate: TcxGridDBColumn;
    gvLastWeekpcJobID: TcxGridDBColumn;
    gvLastWeekContractor: TcxGridDBColumn;
    gvLastWeekJob_Name: TcxGridDBColumn;
    gvLastWeekJob_Location: TcxGridDBColumn;
    gvLastWeekApproved_Sales: TcxGridDBColumn;
    gvLastWeekSales_Amount: TcxGridDBColumn;
    gvLastWeekLF_SIZE: TcxGridDBColumn;
    gvLastWeekFinalized_Sales: TcxGridDBColumn;
    gvLastWeekFinalized_Sales_Amount: TcxGridDBColumn;
    gvLastWeekLF_Size_Final: TcxGridDBColumn;
    gvLastWeekLFbid: TcxGridDBColumn;
    gvLastWeekbidsubmitted: TcxGridDBColumn;
    gvLastWeekbidamount: TcxGridDBColumn;
    gvLastWeekSales_Initial: TcxGridDBColumn;
    gvLastWeekMainCatName: TcxGridDBColumn;
    gvLastWeekSubCatName: TcxGridDBColumn;
    gvLastWeekPlanned_Shipped_Date: TcxGridDBColumn;
    gvLastWeekPlanned_Install_Date: TcxGridDBColumn;
    gvYearToDateCAID: TcxGridDBColumn;
    gvYearToDateJobNum: TcxGridDBColumn;
    gvYearToDatePart: TcxGridDBColumn;
    gvYearToDateDescription: TcxGridDBColumn;
    gvYearToDatePrice: TcxGridDBColumn;
    gvYearToDatePriceNotes: TcxGridDBColumn;
    gvYearToDateComments: TcxGridDBColumn;
    gvYearToDateLoggedInBy: TcxGridDBColumn;
    gvYearToDateLoggedInDate: TcxGridDBColumn;
    gvYearToDatepcJobID: TcxGridDBColumn;
    gvYearToDateContractor: TcxGridDBColumn;
    gvYearToDateJob_Name: TcxGridDBColumn;
    gvYearToDateJob_Location: TcxGridDBColumn;
    gvYearToDateApproved_Sales: TcxGridDBColumn;
    gvYearToDateSales_Amount: TcxGridDBColumn;
    gvYearToDateLF_SIZE: TcxGridDBColumn;
    gvYearToDateFinalized_Sales: TcxGridDBColumn;
    gvYearToDateFinalized_Sales_Amount: TcxGridDBColumn;
    gvYearToDateLF_Size_Final: TcxGridDBColumn;
    gvYearToDateLFbid: TcxGridDBColumn;
    gvYearToDatebidsubmitted: TcxGridDBColumn;
    gvYearToDatebidamount: TcxGridDBColumn;
    gvYearToDateSales_Initial: TcxGridDBColumn;
    gvYearToDateMainCatName: TcxGridDBColumn;
    gvYearToDateSubCatName: TcxGridDBColumn;
    gvYearToDatePlanned_Shipped_Date: TcxGridDBColumn;
    gvYearToDatePlanned_Install_Date: TcxGridDBColumn;
    gvCurrentWeekbidresultdate: TcxGridDBColumn;
    gvCurrentWeekLost_Sales_Date: TcxGridDBColumn;
    gvLastWeekbidresultdate: TcxGridDBColumn;
    gvLastWeekLost_Sales_Date: TcxGridDBColumn;
    gvYearToDatebidresultdate: TcxGridDBColumn;
    gvYearToDateLost_Sales_Date: TcxGridDBColumn;
    gvYearToDatePricedDate: TcxGridDBColumn;
    gvLastWeekPricedDate: TcxGridDBColumn;
    gvCurrentWeekPricedDate: TcxGridDBColumn;
    gvCurrentWeekStatusDate: TcxGridDBColumn;
    gvCurrentWeekStatusReason: TcxGridDBColumn;
    gvLastWeekStatusDate: TcxGridDBColumn;
    gvLastWeekStatusReason: TcxGridDBColumn;
    gvYearToDateStatusDate: TcxGridDBColumn;
    gvYearToDateStatusReason: TcxGridDBColumn;
    gvYearToDateEst_Bid_Hours: TcxGridDBColumn;
    gvYearToDateEst_Final_Hours: TcxGridDBColumn;
    gvYearToDateEst_Eng_Hours: TcxGridDBColumn;
    gvYearToDateEst_Shop_Hours: TcxGridDBColumn;
    gvYearToDatePricedBy: TcxGridDBColumn;
    gvCurrentWeekPricedBy: TcxGridDBColumn;
    gvLastWeekPricedBy: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure grdCustomAppsReportYearToDateDataControllerCompare(
    ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
    AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure gvYearToDateCustomDrawGroupCell(
    Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
    AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure gvYearToDateCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);

  private
    { Private declarations }
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
  end;

var
  frmCustomAppsReport: TfrmCustomAppsReport;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation

uses
  udmCustomApps, ufrmCustomAppsMain, uVersioning, StrUtils, ufrmDateRange, uGridOperations;

{$R *.dfm}

procedure TfrmCustomAppsReport.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
//  Action := caFree;
//  dmDesEngSched.dbMPCS.Connected := False;
//  FreeAndNil(frmDesEngReport);
end;

 procedure TfrmCustomAppsReport.FormCreate(Sender: TObject);
begin
  FormRev := '0.1e';
  inherited;
  WindowState      := wsMaximized;
  dmCustomApps.dbMPCS.Connected := True;
end;

procedure TfrmCustomAppsReport.FormShow(Sender: TObject);
var I: Integer;
begin
  inherited;

  for I := 0 to ComponentCount - 1 do
    if Components[I] is TcxGridDBTableView then
      SaveGridToRegistry(TcxGridDBTableView(Components[I]));

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;


procedure TfrmCustomAppsReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(Level1.GridView));
  PCTRefreshButton1.Click;
end;


function TfrmCustomAppsReport.GetDateQuarterValue(ADate: TDateTime): String;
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
function TfrmCustomAppsReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
function TfrmCustomAppsReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;


// return a dates ending quarter date
function TfrmCustomAppsReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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


procedure TfrmCustomAppsReport.grdCustomAppsReportYearToDateDataControllerCompare(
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



procedure TfrmCustomAppsReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQLString: String;

begin
  inherited;

  try
    btnDateRange.Enabled:= False;
    screen.Cursor:= crSQLWait;

    // Current Week gridview
    if cxTabControl1.TabIndex = 0 then begin  //Current Week
      WeekBeginning:= (DateOf(Now));
      WeekEnding:= (DateOf(Now));
      i:= 0;
      j:= 0;
      while DayOfTheWeek(WeekEnding + i ) <> 7 do //move forward to sunday
        inc(i);
      while DayOfTheWeek(WeekBeginning - j) <> 7 do //move backward to sunday.
        Inc(j);

      Level1.GridView:= gvCurrentWeek;
      with dmCustomApps.qryReport do begin
        Close;
        SQL.Clear;
        sSqlString := //sFieldList +
                'SELECT * ' +
                ' FROM CustomAppsView ' +
                ' WHERE (LoggedInDate >= ''' + DateTimeToStr(WeekBeginning -j) + ''')' +
                ' AND (LoggedInDate <= ''' +  DateTimeToStr(WeekEnding + i ) + ''')' +
                ' ORDER BY LoggedInDate ';
        SQL.Add(sSQLString);
        Open;
      end;    // with
      PCTExpandAll1.Click;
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
      with dmCustomApps.qryReport do begin
        Close;
        SQL.Clear;
        sSQLString :=
                'SELECT * ' +
                ' FROM CustomAppsView ' +
                ' WHERE (LoggedInDate >= ''' + DateTimeToStr(WeekBeginning -j) + ''') ' +
                ' AND (LoggedInDate <= ''' +  DateTimeToStr(WeekEnding + i ) + ''') '   +
                ' ORDER BY LoggedInDate ';
        SQL.Add(sSQLString);
        Open;
      end;    // with
      PCTExpandAll1.Click;
    end

    // Date Range views
    else if (cxTabControl1.TabIndex >= 2) or (cxTabControl1.TabIndex <= 5) then begin  // Date Range
      btnDateRange.Enabled:= True;
      gvYearToDateLoggedInDate.GroupIndex := 0;
//      gvYearToDateMainCatName.GroupIndex  := 1;
//      gvYearToDateSubCatName.GroupIndex   := 2;
//      gvYearToDateLoggedInBy.GroupIndex := 1;
//      gvYearToDateshipped.GroupIndex := 0;
      // group by week
      if cxTabControl1.TabIndex = 2 then
        gvYearToDateLoggedInDate.Tag := cGroupByWeek
      // group by month
      else if cxTabControl1.TabIndex = 3 then
        gvYearToDateLoggedInDate.Tag := cGroupByMonth
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then
        gvYearToDateLoggedInDate.Tag := cGroupByQuarter
      // group by year
      else if cxTabControl1.TabIndex = 5 then begin
        gvYearToDateLoggedInDate.Tag := cGroupByYear
      end;

      Level1.GridView := gvYearToDate;
      with dmCustomApps.qryReport do begin
        Close;
        SQL.Clear;
        sSQLString :=
                'SELECT * ' +
                ' FROM CustomAppsView ' +
                'WHERE     (LoggedInDate >= ''' + DateTimeToStr(YearBeginning) + ''') AND (LoggedInDate <= ''' + DateTimeToStr(YearEnding) + ''') ' +
                ' ORDER BY LoggedInDate ';
        SQL.Add(sSQLString);
        Open;
      end;    // with
      PCTCollapseAll1.Click;
    end;

  finally
  	// free resources
    screen.Cursor:= crArrow;
  end;  // try/finally
end;

procedure TfrmCustomAppsReport.gvYearToDateCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomAppsReport.gvYearToDateCustomDrawGroupCell(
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


// implement a date range
procedure TfrmCustomAppsReport.btnDateRangeClick(Sender: TObject);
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


end.
