unit ufrmManufMasterScheduleChangeLogReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, dxPSCore, dxPScxCommon, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  ToolWin, cxDBLookupComboBox, cxDropDownEdit, cxPC, cxCurrencyEdit,
  cxCalendar, DateUtils, cxGridExportLink, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxContainer, cxLabel, cxVariants, cxDateUtils, cxMemo,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers;

type
  TfrmManufMasterScheduleChangeLogReport = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grd: TcxGrid;
    lv: TcxGridLevel;
    tv: TcxGridDBTableView;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    cxTabControl1: TcxTabControl;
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
    tvID: TcxGridDBColumn;
    tvMaster_Schedule_ID: TcxGridDBColumn;
    tvColumn: TcxGridDBColumn;
    tvCaption: TcxGridDBColumn;
    tvStartRange: TcxGridDBColumn;
    tvRunning_Late_Adj: TcxGridDBColumn;
    tvComments: TcxGridDBColumn;
    tvLast_Changed_By: TcxGridDBColumn;
    tvLast_Changed_Date: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvManufLaborRatesReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
//    sLaborID,sSortDept,sSortTask,sWorkCell,sDepartment,sTaskGroup,sTaskType,sTTUnit,sTTHour,sBLHour,sStartRange,sEndRange,sLateRange,sJobQty,sFinishQty,sTaskCaption, sTaskCode,
//    sTaskSplit,sConstType,sQtyID,sFinishComplete,sUnitType,sCompletedType : String;
  end;

var
  frmManufMasterScheduleChangeLogReport: TfrmManufMasterScheduleChangeLogReport;
const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation
uses udmMfgQuantities, ufrmLaborRates, uGasBinder, uGridOperations;

{$R *.dfm}

procedure TfrmManufMasterScheduleChangeLogReport.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmMfgQuantities.qryManufLaborLog.Cancel;
end;

procedure TfrmManufMasterScheduleChangeLogReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;

end;

procedure TfrmManufMasterScheduleChangeLogReport.FormShow(Sender: TObject);
var sToday : String;
begin
  inherited;

//  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearBeginning := StartOfTheYear(Now);
//  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  YearEnding := EndOfTheyear(Now);

//  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  lblDateRange.Caption:=
    'Start Date: '+FormatDateTime('mm/dd/yyyy',YearBeginning)+#10#13+'End Date: ' + FormatDateTime('mm/dd/yyyy',YearEnding);

  sToday := DateToStr(Now);
  cxTabControl1Change(self);

end;

procedure TfrmManufMasterScheduleChangeLogReport.tvCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmManufMasterScheduleChangeLogReport.tvColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmManufMasterScheduleChangeLogReport.tvCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lv.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(lv.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lv.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(lv.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lv.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(lv.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lv.GridView).Items[I].Tag = cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(lv.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lv.GridView).Items[I].Tag = cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;
  end;    // for
end;


// return the quarter a date is in
function TfrmManufMasterScheduleChangeLogReport.GetDateQuarterValue(ADate: TDateTime): String;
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
function TfrmManufMasterScheduleChangeLogReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
function TfrmManufMasterScheduleChangeLogReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),StartMonthOfQuarter(Adate), 1);
end;



// return a dates ending quarter date
function TfrmManufMasterScheduleChangeLogReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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


procedure TfrmManufMasterScheduleChangeLogReport.gvManufLaborRatesReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
//  T,V: TDateTime;
begin
  inherited;

    //group by week
  if (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lv.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
//    DecodeDate(V1, AYear, AMonth1, ADay);
//    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lv.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lv.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare := VarCompare(StartDateOfQuarter(V1{, True}), StartDateOfQuarter(V2{, True}));

  end
  //group by year
  else if (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lv.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

procedure TfrmManufMasterScheduleChangeLogReport.tvEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmManufMasterScheduleChangeLogReport.tvEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmManufMasterScheduleChangeLogReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSql: String;
begin
  inherited;
  try
    btnDateRange.Enabled:= False;
    tvLast_Changed_Date.GroupIndex := 0;
    screen.Cursor:= crSQLWait;

     //GROUPS--------------------------------------------------------------
      // group by week
      if cxTabControl1.TabIndex = 0 then begin
        tvLast_Changed_Date.Tag := 0;
        tvLast_Changed_Date.DateTimeGrouping := dtgbyDate;
      end;
      // group by week
      if cxTabControl1.TabIndex = 1 then begin
        tvLast_Changed_Date.Tag := 0;
        tvLast_Changed_Date.DateTimeGrouping := dtgbyDate;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        btnDateRange.Enabled:= True;
        tvLast_Changed_Date.Tag := cGroupByWeek;
        tvLast_Changed_Date.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by month
      if cxTabControl1.TabIndex = 3 then begin
        btnDateRange.Enabled:= True;
        tvLast_Changed_Date.Tag := cGroupByMonth;
        tvLast_Changed_Date.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by quarter
      if cxTabControl1.TabIndex = 4 then begin
        btnDateRange.Enabled:= True;
        tvLast_Changed_Date.Tag := cGroupByQuarter;
        tvLast_Changed_Date.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by quarteryear
      if cxTabControl1.TabIndex = 5 then begin
        btnDateRange.Enabled:= True;
        tvLast_Changed_Date.Tag := cGroupByYear;
        tvLast_Changed_Date.DateTimeGrouping := dtgByDateAndTime;
      end;

   //QUERIES------------------------------------------------------------------------
    with dmMfgQuantities.qryManufMasterLog do begin
        Close;
        SQL.Clear;
        sSQL := 'SELECT * FROM ChangeLog_Manuf_Master_Schedule_Columns ';// WHERE woclass = ''DP'' ';
        // current week
        if (cxtabControl1.TabIndex = 0) then
        begin
          WeekBeginning := StartOfTheWeek(Now);
          WeekEnding    := EndOfTheWeek(Now);

          sSql := sSql + 'WHERE (Last_Changed_Date > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Last_Changed_Date <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          SaveGridToRegistry(tv);
          PCTExpandAll1.Click;
        end
        //  last week
        else if  (cxtabControl1.TabIndex = 1) then begin
          WeekBeginning := StartOfTheWeek(Now - 7);
          WeekEnding    := EndOfTheWeek(Now - 7);
          sSql := sSql + 'WHERE (Last_Changed_Date > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Last_Changed_Date <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          SaveGridToRegistry(tv);
          PCTExpandAll1.Click;
        end
        //other views
        else begin
          sSql := sSql + 'WHERE (Last_Changed_Date > ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Last_Changed_Date <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          SaveGridToRegistry(tv);
          PCTCollapseAll1.Click;
        end;    // with
        sSql := sSql + 'ORDER BY Last_Changed_Date';
        Sql.Add(sSql);
        Open;
      end;
  finally
  	// free resources
    screen.Cursor:= crArrow;
  end;

end;

procedure TfrmManufMasterScheduleChangeLogReport.Format2DigitYear(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
var
  DateVal: TDateTime;
  sDate: String;
begin
  inherited;
  if Pos(':',AText) > 0 then begin
    AText := Copy(AText, Pos(':',AText)+1, Length(AText));
    Trim(AText);
  end;

  if AText <> '' then begin
    DateVal := StrToDateTime(AText);
    sDate   := IntToStr(YearOf(DateVal));
    if Length(sDate) = 4 then begin
      sDate[1] := #0;//sDate[3];
      sDate[2] := #0;//sDate[4];
     // sDate[3] := #0;
//      sDate[4] := #0;
      sDate := Trim(sDate);
    end;
    AText:= IntToStr(MonthOf(DateVal)) + '/' + IntToStr(DayOf(DateVal)) + '/' + sDate;
  end;
end;

end.
