unit ufrmNoTimeCardSubmissions;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, ToolWin, cxGridChartView,
  cxGridDBChartView, dxSkinscxPCPainter, cxContainer, cxLabel, cxPC,
  cxTextEdit, cxCalendar, JvCreateProcess, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxDateUtils, uGridOperations, cxGridExportLink,
  DateUtils, uGASBinder, cxVariants, StrUtils, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon, cxCurrencyEdit,
  cxMemo, StdCtrls, cxMaskEdit, cxDropDownEdit, JvSystemPopup, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Data.Win.ADODB,
  dxBarBuiltInMenu, dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxUIAClasses;

type
  TfrmNoTimeCardSubmissions = class(TForm)
    cxTabControl1: TcxTabControl;
    lv: TcxGridLevel;
    grd: TcxGrid;
    cxGridPopupMenu1: TcxGridPopupMenu;
    JvCreateProcess: TJvCreateProcess;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tv: TcxGridDBTableView;
    qryNoJobHours: TADODataSet;
    dsNoJobHours: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvStartDate: TcxGridDBColumn;
    tvCrewName: TcxGridDBColumn;
    tvInstallerName: TcxGridDBColumn;
    tvPhoneNumber: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnReset: TToolButton;
    ToolButton3: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton4: TToolButton;
    btnCollapse: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    ToolButton5: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    ToolButton6: TToolButton;
    lblDateRange: TcxLabel;
    tvDay: TcxGridDBColumn;
    tvLeaveStatus: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnResetClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure btnDateRangeClick(Sender: TObject);
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvMfgTaskHoursDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure dxComponentPrinter1GetPrintTitle(Sender: TObject;
      AReportLink: TBasedxReportLink; var ATitle: string);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    sSubDept : String;
  end;

var
  frmNoTimeCardSubmissions: TfrmNoTimeCardSubmissions;

  LOCAL_APP_FOLDER:   ShortString;
  SHARED_APP_FOLDER:  ShortString;
  SHARED_ROOT_FOLDER: ShortString;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;
  cRangeByMarket  = 5;  

implementation
uses udmTimeCards, ufrmDateRange, ufrmAbout, uAssocExec, pctUserClass,
     udmGasBinder, ufrmProgress ;

{$R *.dfm}

procedure TfrmNoTimeCardSubmissions.btnDateRangeClick(Sender: TObject);
begin
//  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    with frmDateRange do begin
      Top:= btnDateRange.Top + 20;
      Left:= btnDateRange.Left + btnDateRange.Width;
    end;   
    
    if frmDateRange.ShowModal = mrOK then begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);     
      btnRefresh.Click;
    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
  end;  // try/finally
end;

procedure TfrmNoTimeCardSubmissions.btnExportClick(Sender: TObject);
begin
//  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grd, False, True, True, 'xls');
  end;
end;

procedure TfrmNoTimeCardSubmissions.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
begin
//  inherited;
  try
    Screen.Cursor := crSQLWait;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 5) then
    begin
        lv.GridView := tv;
        tvStartDate.GroupIndex := 0;
//        tvCrewName.GroupIndex := 1;
      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        tvStartDate.Tag := 0;
        tvStartDate.DateTimeGrouping := dtgbyDate;
        btnDateRange.Enabled := False;
      end;
      // last week
      if cxTabControl1.TabIndex = 1 then
      begin
        tvStartDate.Tag := 0;
        tvStartDate.DateTimeGrouping := dtgbyDate;
        btnDateRange.Enabled := False;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        tvStartDate.Tag := cRangebyWeek;
        tvStartDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        btnCollapse.Click;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        tvStartDate.Tag := cRangebyMonth;
        tvStartDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        btnCollapse.Click;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        tvStartDate.Tag := cRangebyQuarter;
        tvStartDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        btnCollapse.Click;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        tvStartDate.Tag := cRangebyYear;
        tvStartDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        btnCollapse.Click;
      end;

      with qryNoJobHours do
      begin
        Close;
        // current week
        if (cxtabControl1.TabIndex = 0) then
        begin
        //Set Week variable equal to beginning and ending dates of week
          WeekBeginning := StartOfTheWeek(DateOf(Now));
          WeekEnding    := EndOfTheWeek(DateOf(Now));
          qryNoJobHours.Parameters.ParamByName('StartDate').Value := DateToStr(WeekBeginning);
          qryNoJobHours.Parameters.ParamByName('EndDate').Value   := DateToStr(WeekEnding);
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //  last week
        else
        if (cxtabControl1.TabIndex = 1) then
        begin
          //Set Week variable equal to beginning and ending dates of week
          WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
          WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
          qryNoJobHours.Parameters.ParamByName('StartDate').Value := DateToStr(WeekBeginning);
          qryNoJobHours.Parameters.ParamByName('EndDate').Value   := DateToStr(WeekEnding);
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        // other views
        else
        begin
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          qryNoJobHours.Parameters.ParamByName('StartDate').Value := DateToStr(YearBeginning);
          qryNoJobHours.Parameters.ParamByName('EndDate').Value   := DateToStr(YearEnding);
        end;
        Open;
      end;    // with
    end;
  finally
    // free resources
    Screen.Cursor:= crDefault;
  end;  // try/finally
  grd.SetFocus;
end;

procedure TfrmNoTimeCardSubmissions.dxComponentPrinter1GetPrintTitle(Sender: TObject;
  AReportLink: TBasedxReportLink; var ATitle: string);
begin
//  inherited;
  dxComponentPrinter1Link1.ReportTitle.Text := 'Missing Job Hour Submissions';
end;

procedure TfrmNoTimeCardSubmissions.FormShow(Sender: TObject);
begin
//  inherited;
  SaveGridToRegistry(tv);

  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= Now;
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  tv.DataController.Filter.BeginUpdate;
  try
    tv.DataController.Filter.Root.Clear;
    tv.DataController.Filter.Root.AddItem
          (tvLeaveStatus, foNotEqual, 'On Leave','On Leave');
  finally
    tv.DataController.Filter.Active := True;
    tv.DataController.Filter.EndUpdate;
  end;

  cxTabControl1Change(self);
end;

procedure TfrmNoTimeCardSubmissions.tvCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
//  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmNoTimeCardSubmissions.tvCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word; 
begin
//  inherited;
  for I := 0 to TcxGridDBTableView(lv.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lv.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lv.GridView).Items[I].Tag = cRangeByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lv.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lv.GridView).Items[I].Tag = cRangeByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(lv.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lv.GridView).Items[I].Tag = cRangeByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lv.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lv.GridView).Items[I].Tag = cRangeByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;    // for
end;

procedure TfrmNoTimeCardSubmissions.gvMfgTaskHoursDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
//  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lv.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);      
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else
    if (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Tag = cRangeByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lv.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else
    if (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lv.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else
    if (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lv.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
      end else
      if VarType(V2) = varNull then
        Compare := -1
      else
        Compare := VarCompare(V1, V2);
end;

procedure TfrmNoTimeCardSubmissions.tvEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
//  inherited;
  AAllow:= False;
end;

procedure TfrmNoTimeCardSubmissions.tvEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
//  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmNoTimeCardSubmissions.btnRefreshClick(Sender: TObject);
begin
//  inherited;
  cxTabControl1Change(Self);
end;

procedure TfrmNoTimeCardSubmissions.btnResetClick(Sender: TObject);
begin
//  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lv.GridView));
  btnRefresh.Click;
end;

procedure TfrmNoTimeCardSubmissions.mitmAboutClick(Sender: TObject);
begin
//  inherited;
  with frmAbout do begin
    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('');  //Description
    ShowModal;
  end;
end;

function TfrmNoTimeCardSubmissions.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmNoTimeCardSubmissions.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

function TfrmNoTimeCardSubmissions.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

function TfrmNoTimeCardSubmissions.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmNoTimeCardSubmissions.Format2DigitYear(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
var DateVal: TDateTime;
    sDate: String;
begin
//  inherited;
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


procedure TfrmNoTimeCardSubmissions.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

end.
