unit ufrmADPTimecardsReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxSkinscxPCPainter, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar, cxCalc, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxPC, dxPSCore, dxPScxCommon,
   cxGridCustomPopupMenu, cxGridPopupMenu, cxContainer, cxLabel,
  ToolWin, cxGridExportLink, DateUtils, cxDateUtils, PCTExpandAll,
  PCTCollapseAll, cxVariants, PCTPageSetup, PCTPrintPreview, PCTPrint,
  JvCreateProcess, cxDBLookupComboBox, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, FireDAC.Comp.BatchMove.Text,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, cxMemo, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts, cxImageComboBox, cxHyperLinkEdit,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses, System.ImageList, Vcl.ImgList, cxImageList, Vcl.StdCtrls,
  FireDAC.Comp.BatchMove, FireDAC.Comp.BatchMove.DataSet, System.UITypes;

type
  TfrmADPTimecardsReport = class(TPCTSecureForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    JvCreateProcess: TJvCreateProcess;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnResetFilters: TToolButton;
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
    ToolButton7: TToolButton;
    dsOverview: TDataSource;
    lblDateRange: TcxLabel;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    N1: TMenuItem;
    Clear1: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    btnImport: TButton;
    cxPageControl1: TcxPageControl;
    tsReport: TcxTabSheet;
    tsImport: TcxTabSheet;
    cxTabControl1: TcxTabControl;
    btnLoadTimecards: TButton;
    btnUploadTimecards: TButton;
    OpenDialogPunches: TOpenDialog;
    BatchMovePunches: TFDBatchMove;
    datTempPunches: TFDQuery;
    dsTempPunches: TDataSource;
    cmdUploadPunches: TFDCommand;
    grdTemp: TcxGrid;
    tvTemp: TcxGridDBTableView;
    tvTempCompanyCode: TcxGridDBColumn;
    tvTempLastName: TcxGridDBColumn;
    tvTempFirstName: TcxGridDBColumn;
    tvTempPositionID: TcxGridDBColumn;
    tvTempWorkedDepartment: TcxGridDBColumn;
    tvTempState: TcxGridDBColumn;
    tvTempIntime: TcxGridDBColumn;
    tvTempOuttime: TcxGridDBColumn;
    tvTempOutPunchType: TcxGridDBColumn;
    tvTempHours: TcxGridDBColumn;
    tvTempPayCode: TcxGridDBColumn;
    tvTempNotes: TcxGridDBColumn;
    tvTempTimecardLevelNote: TcxGridDBColumn;
    lvTemp: TcxGridLevel;
    grdTimes: TcxGrid;
    tvTimes: TcxGridDBTableView;
    lvTimes: TcxGridLevel;
    datOverview: TFDQuery;
    tvTimesID: TcxGridDBColumn;
    tvTimesCompanyCode: TcxGridDBColumn;
    tvTimesLastName: TcxGridDBColumn;
    tvTimesFirstName: TcxGridDBColumn;
    tvTimesPositionID: TcxGridDBColumn;
    tvTimesWorkedDepartment: TcxGridDBColumn;
    tvTimesState: TcxGridDBColumn;
    tvTimesInTime: TcxGridDBColumn;
    tvTimesOutTime: TcxGridDBColumn;
    tvTimesOutPunchType: TcxGridDBColumn;
    tvTimesHours: TcxGridDBColumn;
    tvTimesPayCode: TcxGridDBColumn;
    tvTimesNotes: TcxGridDBColumn;
    tvTimesTimecardLevelNote: TcxGridDBColumn;
    tvTimesLunchWaiverLink: TcxGridDBColumn;
    tvTimesLunchAdjustment: TcxGridDBColumn;
    tvTimesAdjustmentNotes: TcxGridDBColumn;
    tvTimesImportedFileName: TcxGridDBColumn;
    tvTimesCalcMinutes: TcxGridDBColumn;
    tvTimesCalcHours: TcxGridDBColumn;
    tvTimesCalcLunchTaken: TcxGridDBColumn;
    tvTimesCalcTotalHours: TcxGridDBColumn;
    tvTimesBadgeNumber: TcxGridDBColumn;
    tvTimesHourDiff: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure btnDateRangeClick(Sender: TObject);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure btnImportClick(Sender: TObject);
    procedure btnLoadTimecardsClick(Sender: TObject);
    procedure btnUploadTimecardsClick(Sender: TObject);
    procedure tvTimesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTimesCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvTimesCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvTimesDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvTimesPositionIDGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure datTempPunchesAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    HitColumn: Integer;
    FShowReport: boolean;
    FFileName: String;
    procedure LoadTimecardsCSV(const aFileName: String);
  public
    { Public declarations }
    YearBeginning,YearEnding: TDateTime;
  end;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmADPTimecardsReport: TfrmADPTimecardsReport;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses
  udmADPTimecardsReport, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout,
  uAssocExec, pctUserClass, uGasBinder, ufrmProgress, udmGasBinder;

{$R *.dfm}

// implement a date range
procedure TfrmADPTimecardsReport.btnDateRangeClick(Sender: TObject);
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

procedure TfrmADPTimecardsReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdTimes, False, True, True, 'xls');
  end;
end;

procedure TfrmADPTimecardsReport.btnImportClick(Sender: TObject);
begin
  inherited;
  if FShowReport then
  begin
    cxPageControl1.ActivePage := tsImport;
    btnUploadTimecards.Visible := True;
    btnLoadTimecards.Visible := True;
    btnImport.Caption := 'Show Report';
    FShowReport := False;
  end
  else
  begin
    cxPageControl1.ActivePage := tsReport;
    btnUploadTimecards.Visible := False;
    btnLoadTimecards.Visible := False;
    btnImport.Caption := 'Import Timecard';
    FShowReport := True;
  end;
end;

procedure TfrmADPTimecardsReport.btnLoadTimecardsClick(Sender: TObject);
begin
  inherited;
  datTempPunches.Close;
  if OpenDialogPunches.Execute() then
  begin
    LoadTimecardsCSV(OpenDialogPunches.FileName);
    FFileName := ExtractFileName(OpenDialogPunches.FileName);
    datTempPunches.Open;
  end;
end;

procedure TfrmADPTimecardsReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmADPTimecardsReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvTimes.GridView));
  btnRefresh.Click;
end;

procedure TfrmADPTimecardsReport.btnUploadTimecardsClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdUploadPunches.ParamByName('FileName').AsString := FFileName;
    cmdUploadPunches.Execute;
    MessageDlg('Timecards Uploaded.', mtInformation, [mbOK], 0);
    datTempPunches.Close;
    btnUploadTimecards.Enabled := False;
  end;
  cxPageControl1.ActivePageIndex := 0;
  btnUploadTimecards.Visible := False;
  btnLoadTimecards.Visible := False;
end;

procedure TfrmADPTimecardsReport.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTimes.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmADPTimecardsReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0g';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;

  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmADPTimecardsReport.FormShow(Sender: TObject);
begin
  inherited;
  FShowReport := True;
  cxPageControl1.HideTabs := True;
  cxPageControl1.ActivePage := tsReport;

  datOverview.Close;
  datOverview.Open;

  SaveGridToRegistry(tvTimes);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

 procedure TfrmADPTimecardsReport.tvTimesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmADPTimecardsReport.tvTimesCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvTimes.GridView).ItemCount - 1 do
  begin
    if (Pos(TcxGridDBTableView(lvTimes.GridView).Items[I].Caption, AViewInfo.Text) > 0) and
         (TcxGridDBTableView(lvTimes.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    else
    if (Pos(TcxGridDBTableView(lvTimes.GridView).Items[I].Caption, AViewInfo.Text) > 0) and
        (TcxGridDBTableView(lvTimes.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    else
    if (Pos(TcxGridDBTableView(lvTimes.GridView).Items[I].Caption, AViewInfo.Text) > 0) and
        (TcxGridDBTableView(lvTimes.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    else
    if (Pos(TcxGridDBTableView(lvTimes.GridView).Items[I].Caption, AViewInfo.Text) > 0) and
        (TcxGridDBTableView(lvTimes.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;

end;

procedure TfrmADPTimecardsReport.tvTimesDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    if (TcxGridDBTableView(lvTimes.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvTimes.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvTimes.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    else
    if (TcxGridDBTableView(lvTimes.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvTimes.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvTimes.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    else
    if (TcxGridDBTableView(lvTimes.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvTimes.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvTimes.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    else
    if (TcxGridDBTableView(lvTimes.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvTimes.GridView).Items[AItemIndex].Tag = cGroupByYear) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvTimes.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := AYear - AYear2;
    end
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

procedure TfrmADPTimecardsReport.tvTimesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvTimesLunchAdjustment) or (AItem = tvTimesAdjustmentNotes) then
    AAllow := True;
end;

procedure TfrmADPTimecardsReport.tvTimesPositionIDGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := StringReplace(AText,'YTY','',[rfReplaceAll]);
end;

procedure TfrmADPTimecardsReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  dxComponentPrinter1Link1.ReportTitle.Text := 'Install Tasks Changelog Report';
  lvTimes.GridView:= tvTimes;

  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);

  if (cxTabControl1.TabIndex < 2) then
    tvTimesInTime.DateTimeGrouping := dtgbyDate
  else
    tvTimesInTime.DateTimeGrouping := dtgbyDateAndTime;

  if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 5) then
  begin
    tvTimesInTime.GroupIndex := 0;
    tvTimes.DateTimeHandling.Grouping := dtgByDateAndTime;
  end;

  tvTimesInTime.Tag := 0;
  if cxTabControl1.TabIndex = 2 then tvTimesInTime.Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 3 then tvTimesInTime.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 4 then tvTimesInTime.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 5 then tvTimesInTime.Tag := cGroupByYear;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  datOverview.Close;
  if (cxtabControl1.TabIndex = 0) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now));
    WeekEnding    := EndOfTheWeek(DateOf(Now));
    datOverview.ParamByName('StartDate').Value := WeekBeginning;
    datOverview.ParamByName('EndDate').Value := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  else
  if  (cxtabControl1.TabIndex = 1) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
    WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
    datOverview.ParamByName('StartDate').Value := WeekBeginning;
    datOverview.ParamByName('EndDate').Value := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  else
  begin
    datOverview.ParamByName('StartDate').Value := YearBeginning;
    datOverview.ParamByName('EndDate').Value := YearEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  end;

  datOverview.Open;

  PCTCollapseAll1.Click;
  Screen.Cursor:= crDefault;
  Self.ShowStatusMsg(' ');
end;

procedure TfrmADPTimecardsReport.datTempPunchesAfterOpen(DataSet: TDataSet);
begin
  inherited;
  btnUploadTimecards.Enabled := datTempPunches.RecordCount > 0;
end;

// return the quarter a date is in
function TfrmADPTimecardsReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := 0;
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else
  if (i >= 4) and (i <= 6) then
    iQtr := 2
  else
  if (i >= 7) and (i <= 9) then
    iQtr := 3
  else
  if (i >= 10) and (i <= 12) then
    iQtr := 4;

   sQtr := IntToStr(iQtr);
   i := dxGetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;

procedure TfrmADPTimecardsReport.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTimes.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmADPTimecardsReport.GroupByMonthMeetClick(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTimes.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmADPTimecardsReport.GroupByQuarterMeetClick(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTimes.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmADPTimecardsReport.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTimes.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmADPTimecardsReport.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTimes.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmADPTimecardsReport.LoadTimecardsCSV(const aFileName: String);
var
  TextReader: TFDBatchMoveTextReader;
  DataSetWriter: TFDBatchMoveDataSetWriter;
begin
  TextReader := TFDBatchMoveTextReader.Create(BatchMovePunches);
  DataSetWriter := TFDBatchMoveDataSetWriter.Create(BatchMovePunches);

  try
    TextReader.FileName := aFileName;
    TextReader.DataDef.Delimiter := ','; // Set the delimiter used in your CSV file
    TextReader.DataDef.WithFieldNames := True;
    BatchMovePunches.Reader := TextReader;

    DataSetWriter.DataSet := datTempPunches; // Assign your dataset here
    BatchMovePunches.Writer := DataSetWriter;
    BatchMovePunches.GuessFormat;
    BatchMovePunches.Execute;
  finally
    TextReader.Free;
    DataSetWriter.Free;
  end;
end;

// return starting month of quarter
function TfrmADPTimecardsReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := 0;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else
  if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else
  if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else
  if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
end;

function TfrmADPTimecardsReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

function TfrmADPTimecardsReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

end.
