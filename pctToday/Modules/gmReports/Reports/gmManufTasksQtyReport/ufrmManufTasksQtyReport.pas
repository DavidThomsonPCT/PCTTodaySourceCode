unit ufrmManufTasksQtyReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics, System.UITypes,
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
  cxMemo, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxUIAClasses, dxBarBuiltInMenu,
  dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmManufTasksQtyReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnReset: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    cxTabControl1: TcxTabControl;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    ToolButton6: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    ToolButton9: TToolButton;
    lblDateRange: TcxLabel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    JvCreateProcess: TJvCreateProcess;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvID: TcxGridDBColumn;
    tvManuf_Finish_ID: TcxGridDBColumn;
    tvTask_ID: TcxGridDBColumn;
    tvWood_Type: TcxGridDBColumn;
    tvFinish_Type: TcxGridDBColumn;
    tvDescription: TcxGridDBColumn;
    tvTotalQty: TcxGridDBColumn;
    tvCompletedQty: TcxGridDBColumn;
    tvRemainingQty: TcxGridDBColumn;
    tvPercentComplete: TcxGridDBColumn;
    tvOldValue: TcxGridDBColumn;
    tvJobNum: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvJobID: TcxGridDBColumn;
    tvSales_Initial: TcxGridDBColumn;
    tvCommitted_Delivery_Date: TcxGridDBColumn;
    tvConstruction_Type: TcxGridDBColumn;
    tvMfg_Start: TcxGridDBColumn;
    tvSort_Dept: TcxGridDBColumn;
    tvSort_Task: TcxGridDBColumn;
    tvDepartment: TcxGridDBColumn;
    tvWorkCell: TcxGridDBColumn;
    tvTask_Group: TcxGridDBColumn;
    tvTask_Type: TcxGridDBColumn;
    tvBaseline_UnitsPerHour: TcxGridDBColumn;
    tvStartRange: TcxGridDBColumn;
    tvEndRange: TcxGridDBColumn;
    tvLateRange: TcxGridDBColumn;
    tvBaseline: TcxGridDBColumn;
    tvJobSchedule_Adj: TcxGridDBColumn;
    tvSchedule: TcxGridDBColumn;
    tvJobSchedule: TcxGridDBColumn;
    tvPercent_Complete_of_Job: TcxGridDBColumn;
    tvPartID: TcxGridDBColumn;
    tvPartName: TcxGridDBColumn;
    tvWoodType: TcxGridDBColumn;
    tvFinishType: TcxGridDBColumn;
    tvFinishColor: TcxGridDBColumn;
    tvGroup_Comments: TcxGridDBColumn;
    tvComments: TcxGridDBColumn;
    tvTaskCompleteDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnResetClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure tvCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure btnDateRangeClick(Sender: TObject);
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvEditing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure tvEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure tvKeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure tvCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure tvColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure tvBaselineGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
  private
    FEstimateActual: String;
    procedure SetEstimateActual(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
    property EstimateActual: String read FEstimateActual write SetEstimateActual;
  end;

var
  frmManufTasksQtyReport: TfrmManufTasksQtyReport;

  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;
  cRangeByMarket  = 5;  

implementation

uses
  ufrmDateRange, ufrmAbout, uAssocExec, pctUserClass, udmGasBinder,
  ufrmProgress, udmManufTasksQtyReport;

{$R *.dfm}

procedure TfrmManufTasksQtyReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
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

procedure TfrmManufTasksQtyReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grd, False, True, True, 'xls');
  end;
end;

procedure TfrmManufTasksQtyReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL: String;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;
 //   grdBidReportYearToDatebidsubmitted.GroupIndex:= 0;
//    grdBidReportYearToDateSales_Initial.GroupIndex:= 1;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then begin
      // current week
      if cxTabControl1.TabIndex = 0 then begin
        tvMfg_Start.Tag := 0;
        tvMfg_Start.DateTimeGrouping := dtgbyDate;

      end;
      // last week
      if cxTabControl1.TabIndex = 1 then begin
        tvMfg_Start.Tag := 0;
        tvMfg_Start.DateTimeGrouping := dtgbyDate;

      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        tvMfg_Start.Tag := cRangebyWeek;
        tvMfg_Start.GroupIndex := 0;
        tvMfg_Start.DateTimeGrouping := dtgbyDateAndTime;
//        gvNewJobLeadsLogin_Date.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by month
      else if cxTabControl1.TabIndex = 3 then begin
        tvMfg_Start.Tag := cRangeByMonth;
        tvMfg_Start.GroupIndex := 0;
        tvMfg_Start.DateTimeGrouping := dtgbyDateAndTime;
//        gvNewJobLeadsLogin_Date.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then begin
        tvMfg_Start.Tag := cRangeByQuarter;
        tvMfg_Start.GroupIndex := 0;
        tvMfg_Start.DateTimeGrouping := dtgbyDateAndTime;
//        gvNewJobLeadsLogin_Date.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by year
      else if cxTabControl1.TabIndex = 5 then begin
        tvMfg_Start.Tag := cRangeByYear;
        tvMfg_Start.GroupIndex := 0;
        tvMfg_Start.DateTimeGrouping := dtgbyDateAndTime;
//        gvNewJobLeadsLogin_Date.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;
      lv.GridView:= tv;

    if Pos('Estimate',FEstimateActual) > 0 then
    begin
      {$region 'Estimate'}
      tv.DataController.DataSource := dmManufTasksQtyReport.dsReportEstimate;
      with dmManufTasksQtyReport.qryReportEstimate do
      begin
        Close;
        SQL.Clear;

        sSQL :='SELECT * FROM _vMfgTasksReportView_Estimate ' ;

        // current week
        if (cxtabControl1.TabIndex = 0) then
        begin
          //Set Week variable equal to beginning and ending dates of week
          WeekBeginning := StartOfTheWeek(DateOf(Now));
          WeekEnding    := EndOfTheWeek(DateOf(Now));
          sSql := sSql + 'WHERE (Mfg_Start >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //  last week
        else if  (cxtabControl1.TabIndex = 1) then
        begin
          //Set Week variable equal to beginning and ending dates of week
          WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
          WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
          sSql := sSql + 'WHERE (Mfg_Start >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //other views
        else
        begin
          sSql := sSql + 'WHERE (Mfg_Start >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        end;
        sSql := sSql + 'ORDER BY Mfg_Start';
        Sql.Add(sSql);
        Open;
      end;    // with
      {$endregion}
    end
    else
    begin
      {$region 'Actual'}
      tv.DataController.DataSource := dmManufTasksQtyReport.dsReportActual;
      with dmManufTasksQtyReport.qryReportActual do
      begin
        Close;
        SQL.Clear;

        sSQL :='SELECT * FROM _vMfgTasksReportView ' ;

        // current week
        if (cxtabControl1.TabIndex = 0) then
        begin
          //Set Week variable equal to beginning and ending dates of week
          WeekBeginning := StartOfTheWeek(DateOf(Now));
          WeekEnding    := EndOfTheWeek(DateOf(Now));
          sSql := sSql + 'WHERE (Mfg_Start >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //  last week
        else if  (cxtabControl1.TabIndex = 1) then
        begin
          //Set Week variable equal to beginning and ending dates of week
          WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
          WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
          sSql := sSql + 'WHERE (Mfg_Start >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //other views
        else
        begin
          sSql := sSql + 'WHERE (Mfg_Start >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        end;
        sSql := sSql + 'ORDER BY Mfg_Start';
        Sql.Add(sSql);
        Open;
      end;    // with
    {$endregion}
    end;
    end;
  finally
  	// free resources
    PCTCollapseAll1.Click;
    Screen.Cursor:= crArrow;
    Self.ShowStatusMsg(' ');
  end;  // try/finally

end;

procedure TfrmManufTasksQtyReport.FormCreate(Sender: TObject);
var
  i: integer;
begin
  FormRev := '1.1j';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;

    // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';

  for I := 1 to System.ParamCount do
  begin
    if LowerCase(ParamStr(i)) = 'estimate' then
      FEstimateActual := ParamStr(I);

    if LowerCase(ParamStr(i)) = 'actual' then
      FEstimateActual := ParamStr(I);
  end;
end;

procedure TfrmManufTasksQtyReport.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tv);
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  if Pos('Estimate',FEstimateActual) > 0 then
    Self.Caption := 'Manufacturing Task Qty Report - Estimate'
  else
    Self.Caption := 'Manufacturing Task Qty Report - Actual';

  cxTabControl1Change(self);
end;

procedure TfrmManufTasksQtyReport.tvCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) then AAllow:= False;
end;

procedure TfrmManufTasksQtyReport.tvColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmManufTasksQtyReport.tvBaselineGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';
end;

procedure TfrmManufTasksQtyReport.tvCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmManufTasksQtyReport.tvCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word; 
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lv.GridView).ItemCount - 1 do begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lv.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lv.GridView).Items[I].Tag = cRangeByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then 
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag=2
    else if (Pos(TcxGridDBTableView(lv.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lv.GridView).Items[I].Tag = cRangeByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(lv.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lv.GridView).Items[I].Tag = cRangeByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end 
    // by year Tag=4
    else if (Pos(TcxGridDBTableView(lv.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lv.GridView).Items[I].Tag = cRangeByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;    // for
end;

procedure TfrmManufTasksQtyReport.tvDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
  var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lv.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);      
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else if (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Tag = cRangeByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lv.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else if (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lv.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year  
    else if (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lv.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lv.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
      end else
      if VarType(V2) = varNull then
        Compare := -1
      else
        Compare := VarCompare(V1, V2);
end;

procedure TfrmManufTasksQtyReport.tvEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow:= False;
end;

procedure TfrmManufTasksQtyReport.tvEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmManufTasksQtyReport.tvKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmManufTasksQtyReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(Self);
end;

procedure TfrmManufTasksQtyReport.btnResetClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lv.GridView));
  btnRefresh.Click;
end;

function TfrmManufTasksQtyReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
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

function TfrmManufTasksQtyReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

//procedure TfrmBidReport.ToolButton6Click(Sender: TObject);
//begin
//  inherited;
//  TcxGridDBTableView(grdBidReportLevel1.GridView).ViewData.Collapse(True);
//end;

procedure TfrmManufTasksQtyReport.SetEstimateActual(const Value: String);
begin
  FEstimateActual := Value;
end;

function TfrmManufTasksQtyReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;


function TfrmManufTasksQtyReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end; 


//-----------------------------------------------------------------------------
// execute an application... note sAppName must have full path if sPath is empty or null
// if sPath is empty, then application comes from the MyApps location.
// if sPath contains a value, then the application is a pctToday module.
//-----------------------------------------------------------------------------
procedure TfrmManufTasksQtyReport.ExecuteApp(sAppName, sPath: String);
var sPswrd, sColSec, sCommandLine, sAppName1, sDir: String;
    AssExc: TAssocExec;
    sAppType,sCurrDir: String;
begin
  try

    with frmProgress do begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';// + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
//      frmProgress.Show;
//      frmProgress.Update;
//      AppLog.Msg := 'Executing: ' + sAppName;
    end;    // with
    Application.ProcessMessages;

    // remove the application parameters
    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
//    sCurrDir := RemoveLastPart(sCurrDir);
    ShowStatusMsg(sCurrDir);
//    sAppName1 := ExtractFileName(sAppName);
    if (not FileExists(sAppName1)) then begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName); //calls gasGUM, which will execute the app.
//      AppLog.Msg := '  Update required for ' + ExtractFileName(sAppName1);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with JvCreateProcess do begin
      // execute the app
      frmProgress.Update;
      Application.ProcessMessages;
//      AppLog.Msg := '  Executing: ['+ sCommandLine + ']';
      CommandLine  := sCommandLine;
      CurrentDirectory := sPath;
      WaitForTerminate := False;
      Run;
      Application.ProcessMessages;
      frmProgress.Update;
    end; // with createprocess

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
//    AppLog.Msg := '  EXIT ExecuteApp';
  end;  // try/except

end;

//GET LASTEST APP VERSION
procedure TfrmManufTasksQtyReport.GetLatestAppVersion(sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
  AppLog.Msg := '    Enter GetLatestAppVersion: [' + sSentAppName + ']';

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';  //get parameter for app being called
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);  //strip off parameters
  sWorkingDirectory:=  GetCurrentDir; //ExtractFileDir(sAppName);
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch3 do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end else begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;    // with

  sCommandLine := SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;
  AppLog.Msg := 'CommandLine = ' + sCommandLine;
  Applog.Msg := 'Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

  with JvCreateProcess do begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;  //save last wait state
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';

end;

procedure TfrmManufTasksQtyReport.Format2DigitYear(Sender: TcxCustomGridTableItem;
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
