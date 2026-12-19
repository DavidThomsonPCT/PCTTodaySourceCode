unit ufrmMfgScorecard;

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
  cxCurrencyEdit, cxGridBandedTableView, cxGridDBBandedTableView,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmMfgScorecard = class(TPCTSecureForm)
    cxTabControl1: TcxTabControl;
    dxComponentPrinter1: TdxComponentPrinter;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxGrid1: TcxGrid;
    gvMfgWOScorecard: TcxGridDBTableView;
    gvMfgWOScorecardID: TcxGridDBColumn;
    gvMfgWOScorecardJobID: TcxGridDBColumn;
    gvMfgWOScorecardJobNum: TcxGridDBColumn;
    gvMfgWOScorecardPart: TcxGridDBColumn;
    gvMfgWOScorecardType: TcxGridDBColumn;
    gvMfgWOScorecardwonum: TcxGridDBColumn;
    gvMfgWOScorecardwoReceived: TcxGridDBColumn;
    gvMfgWOScorecardwoEngineered: TcxGridDBColumn;
    gvMfgWOScorecardwoManufactured: TcxGridDBColumn;
    gvMfgWOScorecardwoFinished: TcxGridDBColumn;
    gvMfgWOScorecardCompleteDate: TcxGridDBColumn;
    gvMfgWOScorecardClass: TcxGridDBColumn;
    gvMfgWOScorecardJob_Name: TcxGridDBColumn;
    gvMfgWOScorecardWood_Type_Final: TcxGridDBColumn;
    gvMfgWOScorecardFinish_Type: TcxGridDBColumn;
    gvMfgWOScorecardConstruction_Type: TcxGridDBColumn;
    gvMfgWOScorecardCommitted_CabInstall: TcxGridDBColumn;
    gvMfgWOScorecardInstallScorecardDate: TcxGridDBColumn;
    gvMfgWOScorecardwobinnum: TcxGridDBColumn;
    gvMfgWOScorecardCabInstall_Complete: TcxGridDBColumn;
    gvMfgWOScorecardMissingReasons: TcxGridDBColumn;
    gvMfgWOScorecardCommitDate: TcxGridDBColumn;
    gvMfgWOScorecardComplete: TcxGridDBColumn;
    gvMfgWOScorecardwoPartsComment: TcxGridDBColumn;
    gvMfgWOScorecardLoggedInBy: TcxGridDBColumn;
    gvMfgWOScorecardLoggedInDate: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    gvMfgWOScorecardMfgPercent: TcxGridDBColumn;
    gvMfgWOScorecardMissing_Dept: TcxGridDBColumn;
    gvMfgWOScorecardMissing_Process: TcxGridDBColumn;
    gvMfgWOScorecardMissingItems: TcxGridDBColumn;
    gvMfgWOScorecardMissingComments: TcxGridDBColumn;
    gvMfgWOScorecardMfg_Missing_Count: TcxGridDBColumn;
    gvMfgWOScorecardMfg_Missing: TcxGridDBColumn;
    gvMfgWOScorecardMfg_Reason: TcxGridDBColumn;
    gvMfgWOScorecardDaysBetween_Mfg: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGrid1Level2: TcxGridLevel;
    gvScorecardDetails: TcxGridDBTableView;
    gvScorecardDetailsID: TcxGridDBColumn;
    gvScorecardDetailsJobID: TcxGridDBColumn;
    gvScorecardDetailsQuantity: TcxGridDBColumn;
    gvScorecardDetailsParts: TcxGridDBColumn;
    gvScorecardDetailsWood_Type: TcxGridDBColumn;
    gvScorecardDetailsFinish_Type: TcxGridDBColumn;
    gvScorecardDetailsFinish_Color: TcxGridDBColumn;
    gvScorecardDetailsMfgDate: TcxGridDBColumn;
    gvScorecardDetailsFinishDate: TcxGridDBColumn;
    gvScorecardDetailsQADate: TcxGridDBColumn;
    gvScorecardDetailsLoggedInDate_Mfg: TcxGridDBColumn;
    gvScorecardDetailsLoggedInBy_Mfg: TcxGridDBColumn;
    gvScorecardDetailsLastUpdateDate_Mfg: TcxGridDBColumn;
    gvScorecardDetailsLastUpdateBy_Mfg: TcxGridDBColumn;
    gvScorecardDetailsLoggedInDate_Fin: TcxGridDBColumn;
    gvScorecardDetailsLoggedInBy_Fin: TcxGridDBColumn;
    gvScorecardDetailsLastUpdateDate_Fin: TcxGridDBColumn;
    gvScorecardDetailsLastUpdateBy_Fin: TcxGridDBColumn;
    gvScorecardDetailsMfgNotes: TcxGridDBColumn;
    gvScorecardDetailsFinishNotes: TcxGridDBColumn;
    gvScorecardDetailswonum: TcxGridDBColumn;
    pnlToolBar: TPanel;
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
    ToolButton5: TToolButton;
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
    procedure gvMfgWOScorecardwoReceivedGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMfgWOScorecardMfgPercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMfgWOScorecardCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems1GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure gvMfgWOScorecardCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    sAccess : string;
  end;

var
  frmMfgScorecard: TfrmMfgScorecard;
const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation
uses udmMfgQuantities, ufrmDateRange, uGridOperations, ufrmMfgQuantities, ufrmScoreForm;

{$R *.dfm}

procedure TfrmMfgScorecard.FormCreate(Sender: TObject);
begin
  FormRev := '1.4h';
  inherited;

end;

procedure TfrmMfgScorecard.FormShow(Sender: TObject);
var sToday, sSql1 : String;
begin
  inherited;

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  sToday := DateToStr(Now);
  //WORKORDER
  //Calculate days between Mfg Commit and Mfg Complete  NEGATIVE
  sSql1 := ' UPDATE Workorder SET DaysBetween_Mfg = (SELECT (COUNT(ID) - 1) AS DaysBetween_Mfg From Calendar WHERE ((OfficeWorkdays = ''Workday'') OR (OfficeWorkdays = ''Closure''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN Workorder.mfg_commitdate AND Workorder.mfg_completedate ))';
  sSql1 := sSql1 + ' WHERE mfg_commitdate >= ''4/1/2014'' AND mfg_commitdate > mfg_completedate ' ;
  dmMfgQuantities.ADOCommand1.CommandText:= sSql1;
  dmMfgQuantities.ADOCommand1.Execute;
  //Calculate days between Mfg Commit and Mfg Complete Complete
  sSql1 := ' UPDATE Workorder SET DaysBetween_Mfg = -(SELECT (COUNT(ID) - 1) AS DaysBetween_Mfg From Calendar WHERE ((OfficeWorkdays = ''Workday'') OR (OfficeWorkdays = ''Closure''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN Workorder.woappt_completedate AND Workorder.woappt_commitdate ))';
  sSql1 := sSql1 + ' WHERE mfg_commitdate >= ''4/1/2014'' AND mfg_completedate < mfg_commitdate ' ;
  dmMfgQuantities.ADOCommand1.CommandText:= sSql1;
  dmMfgQuantities.ADOCommand1.Execute;
  //CALCULATE SAME DAY DELIVERY  Mfg Commit and Mfg Complete
  sSql1 := ' UPDATE Workorder SET DaysBetween_Mfg = 0';
  sSql1 := sSql1 + ' WHERE mfg_commitdate >= ''4/1/2014'' AND mfg_completedate = mfg_commitdate ' ;
  dmMfgQuantities.ADOCommand1.CommandText:= sSql1;
  dmMfgQuantities.ADOCommand1.Execute;
  //NULL  Mfg Commit and Mfg Complete 
  sSql1 := ' UPDATE Workorder SET DaysBetween_Mfg = NULL';
  sSql1 := sSql1 + ' WHERE mfg_commitdate >= ''1/1/2011'' AND DaysBetween_Mfg IS NOT NULL AND mfg_completedate IS NULL ' ;
  dmMfgQuantities.ADOCommand1.CommandText:= sSql1;
  dmMfgQuantities.ADOCommand1.Execute;

  //PCJOBDATA
  //Calculate days between Mfg Commit and Mfg Complete  NEGATIVE
  sSql1 := ' UPDATE PCJobData SET DaysBetween_Mfg = (SELECT (COUNT(ID) - 1) AS DaysBetween_Mfg From Calendar WHERE ((OfficeWorkdays = ''Workday'') OR (OfficeWorkdays = ''Closure''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Punch_Mfg_CommitDate AND PCJobData.Punch_Mfg_CompleteDate ))';
  sSql1 := sSql1 + ' WHERE Punch_Mfg_CommitDate >= ''4/1/2014'' AND Punch_Mfg_CommitDate > Punch_Mfg_CompleteDate ' ;
  dmMfgQuantities.ADOCommand1.CommandText:= sSql1;
  dmMfgQuantities.ADOCommand1.Execute;
  //Calculate days between Mfg Commit and Mfg Complete Complete
  sSql1 := ' UPDATE PCJobData SET DaysBetween_Mfg = -(SELECT (COUNT(ID) - 1) AS DaysBetween_Mfg From Calendar WHERE ((OfficeWorkdays = ''Workday'') OR (OfficeWorkdays = ''Closure''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Punch_Mfg_CompleteDate AND PCJobData.Punch_Mfg_CommitDate ))';
  sSql1 := sSql1 + ' WHERE Punch_Mfg_CommitDate >= ''4/1/2014'' AND Punch_Mfg_CompleteDate < Punch_Mfg_CommitDate ' ;
  dmMfgQuantities.ADOCommand1.CommandText:= sSql1;
  dmMfgQuantities.ADOCommand1.Execute;
  //CALCULATE SAME DAY DELIVERY  Mfg Commit and Mfg Complete
  sSql1 := ' UPDATE PCJobData SET DaysBetween_Mfg = 0';
  sSql1 := sSql1 + ' WHERE Punch_Mfg_CommitDate >= ''4/1/2014'' AND Punch_Mfg_CompleteDate = Punch_Mfg_CommitDate ' ;
  dmMfgQuantities.ADOCommand1.CommandText:= sSql1;
  dmMfgQuantities.ADOCommand1.Execute;
  //NULL  Mfg Commit and Mfg Complete 
  sSql1 := ' UPDATE PCJobData SET DaysBetween_Mfg = NULL';
  sSql1 := sSql1 + ' WHERE Punch_Mfg_CommitDate >= ''1/1/2011'' AND DaysBetween_Mfg IS NOT NULL AND Punch_Mfg_CompleteDate IS NULL ' ;
  dmMfgQuantities.ADOCommand1.CommandText:= sSql1;
  dmMfgQuantities.ADOCommand1.Execute;

  cxTabControl1Change(self);
end;

procedure TfrmMfgScorecard.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then Application.CreateForm(TfrmDateRange, frmDateRange);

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
    FreeAndNil(frmDateRange);
  end;
end;

procedure TfrmMfgScorecard.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSql: String;
begin
  inherited;
  try
    btnDateRange.Enabled:= False;
    gvMfgWOScorecardCommitDate.GroupIndex := 0;
    screen.Cursor:= crSQLWait;

    // group by week
    if cxTabControl1.TabIndex = 0 then
    begin
      gvMfgWOScorecardCommitDate.Tag := 0;
      gvMfgWOScorecardCommitDate.DateTimeGrouping := dtgbyDate;
    end;

    // group by week
    if cxTabControl1.TabIndex = 1 then
    begin
      gvMfgWOScorecardCommitDate.Tag := 0;
      gvMfgWOScorecardCommitDate.DateTimeGrouping := dtgbyDate;
    end;

    // group by week
    if cxTabControl1.TabIndex = 2 then
    begin
      btnDateRange.Enabled:= True;
      gvMfgWOScorecardCommitDate.Tag := cGroupByWeek;
      gvMfgWOScorecardCommitDate.DateTimeGrouping := dtgByDateAndTime;
    end;

    // group by month
    if cxTabControl1.TabIndex = 3 then
    begin
      btnDateRange.Enabled:= True;
      gvMfgWOScorecardCommitDate.Tag := cGroupByMonth;
      gvMfgWOScorecardCommitDate.DateTimeGrouping := dtgByDateAndTime;
    end;

    // group by quarter
    if cxTabControl1.TabIndex = 4 then
    begin
      btnDateRange.Enabled:= True;
      gvMfgWOScorecardCommitDate.Tag := cGroupByQuarter;
      gvMfgWOScorecardCommitDate.DateTimeGrouping := dtgByDateAndTime;
    end;

    // group by quarteryear
    if cxTabControl1.TabIndex = 5 then
    begin
      btnDateRange.Enabled:= True;
      gvMfgWOScorecardCommitDate.Tag := cGroupByYear;
      gvMfgWOScorecardCommitDate.DateTimeGrouping := dtgByDateAndTime;
    end;

   //QUERIES------------------------------------------------------------------------
    with dmMfgQuantities.qryWOScorecard do
    begin
      Close;
      SQL.Clear;
      sSQL := 'SELECT * FROM PunchList_View ';// WHERE woclass = ''DP'' ';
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
        sSql := sSql + 'WHERE (LoggedInDate > ''' + DateToStr(WeekBeginning) + ''') ';
        sSql := sSql + '   AND (LoggedInDate <= ''' + DateToStr(WeekEnding)    + ''') ';
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        SaveGridToRegistry(gvMfgWOScorecard);
        PCTExpandAll1.Click;
      end
      //  last week
      else
      if (cxtabControl1.TabIndex = 1) then
      begin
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
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        SaveGridToRegistry(gvMfgWOScorecard);
        PCTExpandAll1.Click;
      end
      //other views
      else
      begin
        sSql := sSql + 'WHERE (LoggedInDate > ''' + DateToStr(YearBeginning) + ''') ';
        sSql := sSql + '   AND (LoggedInDate <= ''' + DateToStr(YearEnding)    + ''') ';
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        SaveGridToRegistry(gvMfgWOScorecard);
        PCTCollapseAll1.Click;
      end;    // with
//      sSql := sSql + 'ORDER BY LoggedInDate';
      Sql.Add(sSql);
      Open;
    end;

    with dmMfgQuantities.qryWoParts do
    begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * ');
      Sql.Add('FROM Mfg_Parts_View');
      Open;
    end;
  finally
    PCTCollapseAll1.Click;
    Screen.Cursor:= crDefault;
  end;  // try/finally
end;

procedure TfrmMfgScorecard.DataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
  //group by week
  if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end

  //group by month
  else
  if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(StartDateOfQuarter(V1{, True}), StartDateOfQuarter(V2{, True}));
  end
  //group by year
  else
  if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

// return the quarter a date is in
function TfrmMfgScorecard.GetDateQuarterValue(ADate: TDateTime): String;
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
function TfrmMfgScorecard.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
end;

// return a dates starting quarter date
function TfrmMfgScorecard.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),StartMonthOfQuarter(Adate), 1);
end;

// return a dates ending quarter date
function TfrmMfgScorecard.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
procedure TfrmMfgScorecard.gvCurrentWeekCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;


procedure TfrmMfgScorecard.gvMfgWOScorecardCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMfgScorecard.gvMfgWOScorecardCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(cxGrid1Level1.GridView).ItemCount - 1 do
  begin
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByWeek) then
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
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByMonth) then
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
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByYear) then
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

procedure TfrmMfgScorecard.gvScorecardDblClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  inherited;
  try
    Screen.Cursor:= crSQLWait;

    if frmScoreForm = nil then Application.CreateForm(TfrmScoreForm, frmScoreForm);

    with frmScoreForm do
    begin
      iRecordID    := gvMfgWOScorecard.Controller.SelectedRecords[0].RecordIndex;
      sWoNum       := gvMfgWOScorecard.DataController.GetValue(iRecordID, gvMfgWOScorecardwonum.Index);
      ShowModal;
    end;
  finally
    // free resources
    FreeAndNil(frmScoreForm);
    PCTRefreshButton1.Click;
    Screen.Cursor:= crDefault;
  end  // try/finally
end;

procedure TfrmMfgScorecard.gvMfgWOScorecardMfgPercentGetDisplayText(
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

procedure TfrmMfgScorecard.gvScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmMfgScorecard.gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmMfgScorecard.gvMfgWOScorecardwoReceivedGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  DateVal: TDateTime;
  sDate: String;
begin
  inherited;
  if Pos(':',AText) > 0 then
  begin
    AText := Copy(AText, Pos(':',AText)+1, Length(AText));
    Trim(AText);
  end;

  if AText = '1/1/1900' then AText := 'NA' else

  if AText <> '' then
  begin
    DateVal := StrToDateTime(AText);
    sDate   := IntToStr(YearOf(DateVal));
    if Length(sDate) = 4 then begin
      sDate[1] := #0;//sDate[3];
      sDate[2] := #0;//sDate[4];
      sDate := Trim(sDate);
    end;
    AText:= IntToStr(MonthOf(DateVal)) + '/' + IntToStr(DayOf(DateVal)) + '/' + sDate;
  end;
end;

procedure TfrmMfgScorecard.gvYearToDateCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(cxGrid1Level1.GridView).ItemCount - 1 do
  begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByWeek) then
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
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByMonth) then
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
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByYear) then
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

end.
