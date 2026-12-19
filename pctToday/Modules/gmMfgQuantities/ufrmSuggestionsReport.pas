unit ufrmSuggestionsReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine, DateUtils,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxStyles, cxCustomData, cxVariants,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxPC, DB, cxDBData,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxDateUtils,
  cxGridDBTableView, cxClasses, cxGridLevel, cxGrid, cxContainer,
  cxLabel, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, PCTRefreshButton, ComCtrls, ToolWin, ExtCtrls,
  Menus, JvMenus, JvComponentBase, JvSystemPopup, JvExControls, JvGradient,
  cxTextEdit, cxMemo, cxCalendar, uGridOperations,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPScxCommon, dxPScxGrid6Lnk, cxGridCustomPopupMenu, cxGridPopupMenu;

type
  TfrmSuggestionsReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    cxTabControl1: TcxTabControl;
    cxGrid: TcxGrid;
    cxGrid1Level1: TcxGridLevel;
    gvSuggestRep: TcxGridDBTableView;
    gvSuggestRepID: TcxGridDBColumn;
    gvSuggestRepFullName: TcxGridDBColumn;
    gvSuggestRepSubDept: TcxGridDBColumn;
    gvSuggestRepPosition: TcxGridDBColumn;
    gvSuggestRepMainCategory: TcxGridDBColumn;
    gvSuggestRepSubCategory: TcxGridDBColumn;
    gvSuggestRepComments: TcxGridDBColumn;
    gvSuggestRepLoggedInDate: TcxGridDBColumn;
    gvSuggestRepLoggedInBy: TcxGridDBColumn;
    gvSuggestRepAssignedDate: TcxGridDBColumn;
    gvSuggestRepAssignedTo: TcxGridDBColumn;
    gvSuggestRepImplementDate: TcxGridDBColumn;
    gvSuggestRepImplementBy: TcxGridDBColumn;
    gvSuggestRepCompleteDate: TcxGridDBColumn;
    gvSuggestRepCompleteBy: TcxGridDBColumn;
    gvSuggestRepCancelDate: TcxGridDBColumn;
    gvSuggestRepCancelBy: TcxGridDBColumn;
    gvSuggestRepStage: TcxGridDBColumn;
    gvSuggestRepImplementNotes: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure gvSuggestRepDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
    procedure btnDateRangeClick(Sender: TObject);
    procedure gvSuggestRepCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvSuggestRepCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
  end;

var
  frmSuggestionsReport: TfrmSuggestionsReport;
const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation
uses udmTrainingMain, ufrmDateRange;
{$R *.dfm}

procedure TfrmSuggestionsReport.btnDateRangeClick(Sender: TObject);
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

procedure TfrmSuggestionsReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSql: String;
begin
  inherited;
  try
    btnDateRange.Enabled:= False;
    gvSuggestRepLoggedInDate.GroupIndex := 0;
    screen.Cursor:= crSQLWait;
    with dmTrainingMain.qrySugReport do begin
        Close;
        SQL.Clear;
        sSQL := 'SELECT * FROM Employee_Performance_View  ';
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
          sSql := sSql + 'WHERE (LoggedInDate > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (LoggedInDate <= ''' + DateToStr(WeekEnding)    + ''') ';
          sSql := sSql + '   AND (SubCategory LIKE ''Suggestion'') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          SaveGridToRegistry(gvSuggestRep);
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
          sSql := sSql + 'WHERE (LoggedInDate > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (LoggedInDate <= ''' + DateToStr(WeekEnding)    + ''') ';
          sSql := sSql + '   AND (SubCategory LIKE ''Suggestion'') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          SaveGridToRegistry(gvSuggestRep);
          PCTExpandAll1.Click;
        end
        //other views
        else begin
          btnDateRange.Enabled:= True;
          sSql := sSql + 'WHERE (LoggedInDate > ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (LoggedInDate <= ''' + DateToStr(YearEnding)    + ''') ';
          sSql := sSql + '   AND (SubCategory LIKE ''Suggestion'') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          SaveGridToRegistry(gvSuggestRep);
          PCTCollapseAll1.Click;
        end;    // with
        sSql := sSql + 'ORDER BY LoggedInDate';
        Sql.Add(sSql);
        Open;
      end;

      // group by week
      if cxTabControl1.TabIndex = 0 then begin
        gvSuggestRepLoggedInDate.Tag := 0;
        gvSuggestRepLoggedInDate.DateTimeGrouping := dtgbyDate;
      end;
      // group by week
      if cxTabControl1.TabIndex = 1 then begin
        gvSuggestRepLoggedInDate.Tag := 0;
        gvSuggestRepLoggedInDate.DateTimeGrouping := dtgbyDate;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        gvSuggestRepLoggedInDate.Tag := cGroupByWeek;
        gvSuggestRepLoggedInDate.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by month
      if cxTabControl1.TabIndex = 3 then begin
        gvSuggestRepLoggedInDate.Tag := cGroupByMonth;
        gvSuggestRepLoggedInDate.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by quarter
      if cxTabControl1.TabIndex = 4 then begin
        gvSuggestRepLoggedInDate.Tag := cGroupByQuarter;
        gvSuggestRepLoggedInDate.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by quarteryear
      if cxTabControl1.TabIndex = 5 then begin
        gvSuggestRepLoggedInDate.Tag := cGroupByYear;
        gvSuggestRepLoggedInDate.DateTimeGrouping := dtgByDateAndTime;
      end;

      //FILTER
      with gvSuggestRep.DataController.Filter do begin
          Clear;
//          Root.AddItem(gvRFAreportwoCancel, foLike, '', 'Blank');
          Active := True;
        end;

  finally
  	// free resources
    screen.Cursor:= crArrow;
  end;  // try/finally
end;

procedure TfrmSuggestionsReport.FormCreate(Sender: TObject);
begin
  FormRev := '0.0d';
  inherited;
end;

procedure TfrmSuggestionsReport.FormShow(Sender: TObject);
var sToday, sSql1 : String;
begin
  inherited;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  cxTabControl1Change(self);
end;

procedure TfrmSuggestionsReport.gvSuggestRepCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSuggestionsReport.gvSuggestRepCustomDrawGroupCell(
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

procedure TfrmSuggestionsReport.gvSuggestRepDataControllerCompare(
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
function TfrmSuggestionsReport.GetDateQuarterValue(ADate: TDateTime): String;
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
function TfrmSuggestionsReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
function TfrmSuggestionsReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(GetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

end.
