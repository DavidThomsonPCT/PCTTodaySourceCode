unit ufrmMfgLateTaskReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, ToolWin, cxTextEdit,
  cxCurrencyEdit, cxCalendar, cxMemo, dxSkinscxPCPainter, cxPC,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, JvCreateProcess, cxGridCustomPopupMenu,
  cxGridPopupMenu, dxPSCore, dxPScxCommon,  cxContainer,
  cxLabel, cxVariants, cxDateUtils, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmMfgLateTaskReport = class(TPCTSecureForm)
    gvMfgLateTaskReport: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvMfgLateTaskReportJobNum: TcxGridDBColumn;
    gvMfgLateTaskReportPart: TcxGridDBColumn;
    gvMfgLateTaskReportContractor: TcxGridDBColumn;
    gvMfgLateTaskReportJob_Name: TcxGridDBColumn;
    gvMfgLateTaskReportJobSchedule: TcxGridDBColumn;
    gvMfgLateTaskReportOrders: TcxGridDBColumn;
    gvMfgLateTaskReportMfg_Start: TcxGridDBColumn;
    gvMfgLateTaskReportManufLateTasksID: TcxGridDBColumn;
    gvMfgLateTaskReportManufID: TcxGridDBColumn;
    gvMfgLateTaskReportManuf_Finish_ID: TcxGridDBColumn;
    gvMfgLateTaskReportJobID: TcxGridDBColumn;
    gvMfgLateTaskReportTask_ID: TcxGridDBColumn;
    gvMfgLateTaskReportManuf_Part: TcxGridDBColumn;
    gvMfgLateTaskReportWood_Type: TcxGridDBColumn;
    gvMfgLateTaskReportFinish_Type: TcxGridDBColumn;
    gvMfgLateTaskReportFinish_Color: TcxGridDBColumn;
    gvMfgLateTaskReportTotalQty: TcxGridDBColumn;
    gvMfgLateTaskReportCompletedQty: TcxGridDBColumn;
    gvMfgLateTaskReportRemainingQty: TcxGridDBColumn;
    gvMfgLateTaskReportPercentComplete: TcxGridDBColumn;
    gvMfgLateTaskReportNailing: TcxGridDBColumn;
    gvMfgLateTaskReportGroup_Comments: TcxGridDBColumn;
    gvMfgLateTaskReportSchedule: TcxGridDBColumn;
    gvMfgLateTaskReportWorkHours: TcxGridDBColumn;
    gvMfgLateTaskReportAdj_Task: TcxGridDBColumn;
    gvMfgLateTaskReportCumulativeTask: TcxGridDBColumn;
    gvMfgLateTaskReportDeptCumulativeTask: TcxGridDBColumn;
    gvMfgLateTaskReportCumulativeTaskExclEng: TcxGridDBColumn;
    gvMfgLateTaskReportPartID: TcxGridDBColumn;
    gvMfgLateTaskReportPartsQtyID: TcxGridDBColumn;
    gvMfgLateTaskReportTodayWas: TcxGridDBColumn;
    gvMfgLateTaskReportLateDays: TcxGridDBColumn;
    cxTabControl1: TcxTabControl;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    JvCreateProcess: TJvCreateProcess;
    gvMfgLateTaskReportRunDate: TcxGridDBColumn;
    gvMfgLateTaskReportWorkGroup: TcxGridDBColumn;
    gvMfgLateTaskReportWorkCell: TcxGridDBColumn;
    gvMfgLateTaskReportTask_Type: TcxGridDBColumn;
    gvMfgLateTaskReportSort_Dept: TcxGridDBColumn;
    gvMfgLateTaskReportTask_Group: TcxGridDBColumn;
    gvMfgLateTaskReportBaseline_Remaining: TcxGridDBColumn;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnExport: TToolButton;
    btndaterange: TToolButton;
    lblDateRange: TcxLabel;
    gvMfgLateTaskReportLateReason: TcxGridDBColumn;
    qryReport: TFDQuery;
    dsReport: TDataSource;
    gvMfgLateTaskReportWONum: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvMfgLateTaskReportCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure gvMfgLateTaskReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
    procedure GetLatestAppVersion(sSentAppName: String);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function ShortDateFormat(aDate: String): String;
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvMfgLateTaskReportMfg_StartGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnExportClick(Sender: TObject);
    procedure btndaterangeClick(Sender: TObject);
    procedure gvMfgLateTaskReportPercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMfgLateTaskReportTodayWasGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMfgLateTaskReportCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    iWeekNumber, iYear: Integer;
    dtDate : TDateTime;
    YearBeginning,
    YearEnding: TDateTime;
  end;

var
  frmMfgLateTaskReport: TfrmMfgLateTaskReport;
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
  udmMfgLateTaskReport, DateUtils, uGridOperations, cxGridExportLink,
  pctUserClass, uAssocExec, ufrmProgress, udmGasBinder, uGasBinder, StrUtils,
  ufrmDateRange;

{$R *.dfm}

procedure TfrmMfgLateTaskReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.2i';
  inherited;
  TdxVisualRefinements.Reset;
  dtDate:= Today;
  WindowState := wsMaximized;

  // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmMfgLateTaskReport.FormShow(Sender: TObject);
var
  fci : TcxFilterCriteriaItemList;
begin
  inherited;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  with gvMfgLateTaskReport.DataController.Filter do
  begin
    Clear;
    fci := Root.AddItemList(fboAND);
    fci.AddItem(gvMfgLateTaskReportPart, foNotLike, '%R%', 'Rework');
    fci.AddItem(gvMfgLateTaskReportJobNum, foNotLike, '999', 'Samples');
    fci.AddItem(gvMfgLateTaskReportSort_Dept, foNotLike, '%Engineering%', 'Engineering');
    Active := True;
  end;


  cxTabControl1Change(self);
  SaveGridToRegistry(gvMfgLateTaskReport);
end;

procedure TfrmMfgLateTaskReport.gvMfgLateTaskReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMfgLateTaskReport.gvMfgLateTaskReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(cxGrid1Level1.GridView).ItemCount - 1 do begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;    // for
end;

procedure TfrmMfgLateTaskReport.gvMfgLateTaskReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
  var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin

      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);      
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin

      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin

      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));

    end
    //group records with the same year  
    else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin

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

procedure TfrmMfgLateTaskReport.gvMfgLateTaskReportMfg_StartGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText:= ShortDateFormat(AText);
end;

procedure TfrmMfgLateTaskReport.gvMfgLateTaskReportPercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmMfgLateTaskReport.gvMfgLateTaskReportTodayWasGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
//  if AText <> '' then AText:= ShortDateFormat(AText);
end;

function TfrmMfgLateTaskReport.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmMfgLateTaskReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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


procedure TfrmMfgLateTaskReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxgrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmMfgLateTaskReport.btndaterangeClick(Sender: TObject);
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
      cxtabcontrol1change(self);
    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
  end;  // try/finally
end;

function TfrmMfgLateTaskReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

procedure TfrmMfgLateTaskReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL: String;
begin
  inherited;

  qryReport.Close;

  if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
  begin
    // current week
    if cxTabControl1.TabIndex = 0 then
    begin
      gvMfgLateTaskReportTodayWas.Tag := 0;
      gvMfgLateTaskReportTodayWas.DateTimeGrouping := dtgbyDate;
    end;

    // last week
    if cxTabControl1.TabIndex = 1 then
    begin
      gvMfgLateTaskReportTodayWas.Tag := 0;
      gvMfgLateTaskReportTodayWas.DateTimeGrouping := dtgbyDate;
    end;
    if cxTabControl1.TabIndex = 2 then
    begin
      gvMfgLateTaskReportTodayWas.Tag := 0;
      gvMfgLateTaskReportTodayWas.DateTimeGrouping := dtgbyDate;
    end;

    // group by week
    if cxTabControl1.TabIndex = 3 then
    begin
      gvMfgLateTaskReportTodayWas.Tag := cRangebyWeek;
      gvMfgLateTaskReportTodayWas.GroupIndex := 0;
      gvMfgLateTaskReportTodayWas.DateTimeGrouping := dtgbyDateAndTime;
      btnDateRange.Enabled := True;
    end

    // group by month
    else if cxTabControl1.TabIndex = 4 then
    begin
      gvMfgLateTaskReportTodayWas.Tag := cRangeByMonth;
      gvMfgLateTaskReportTodayWas.GroupIndex := 0;
      gvMfgLateTaskReportTodayWas.DateTimeGrouping := dtgbyDateAndTime;
      btnDateRange.Enabled := True;
    end
    // group by quarter
    else if cxTabControl1.TabIndex = 5 then
    begin
      gvMfgLateTaskReportTodayWas.Tag := cRangeByQuarter;
      gvMfgLateTaskReportTodayWas.GroupIndex := 0;
      gvMfgLateTaskReportTodayWas.DateTimeGrouping := dtgbyDateAndTime;
      btnDateRange.Enabled := True;
    end
    // group by year
    else if cxTabControl1.TabIndex = 6 then
    begin
      gvMfgLateTaskReportTodayWas.Tag := cRangeByYear;
      gvMfgLateTaskReportTodayWas.GroupIndex := 0;
      gvMfgLateTaskReportTodayWas.DateTimeGrouping := dtgbyDateAndTime;
      btnDateRange.Enabled := True;
    end;

    cxGrid1Level1.GridView:= gvMfgLateTaskReport;
    if (cxtabControl1.TabIndex = 0) then
    begin
      btndaterange.Enabled := False;
        //Set Week variable equal to beginning and ending dates of week
      WeekBeginning := StartOfTheWeek(DateOf(Now));
      WeekEnding    := EndOfTheWeek(DateOf(Now));
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      qryReport.ParamByName('StartDate').AsDateTime := WeekBeginning;
      qryReport.ParamByName('EndDate').AsDateTime := WeekEnding;
    end
     //  last week
    else if  (cxtabControl1.TabIndex = 1) then
    begin
      btndaterange.Enabled := False;
      WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
      WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      qryReport.ParamByName('StartDate').AsDateTime := WeekBeginning;
      qryReport.ParamByName('EndDate').AsDateTime := WeekEnding;
    end
        //other views
    else
    begin
      btndaterange.Enabled := True;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      qryReport.ParamByName('StartDate').AsDateTime := YearBeginning;
      qryReport.ParamByName('EndDate').AsDateTime := YearEnding;
    end;
    qryReport.Open();
  end;
  PCTCollapseAll1.Click;
end;

function TfrmMfgLateTaskReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

//GET LASTEST APP VERSION
procedure TfrmMfgLateTaskReport.GetLatestAppVersion(sSentAppName: String);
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


function TfrmMfgLateTaskReport.ShortDateFormat(aDate: String): String;
var
  ValidDateTest: TDateTime;
  TempDate: String;
  StartIndex: integer;
begin
  Result := '';
  StartIndex := Pos(':',aDate);
  if StartIndex = 0 then
  begin
    try
     ValidDateTest := StrToDate(aDate);
     Result := FormatDateTime('mm/dd/yy', ValidDateTest);
    except on E: Exception do
      Result := '';
    end;
  end
  else
  begin
    TempDate := Trim(Copy(aDate,StartIndex+1,Length(aDate)));
    try
      ValidDateTest := StrToDate(TempDate);
      Result := FormatDateTime('mm/dd/yy', ValidDateTest);
    except on E: Exception do
      Result := '';
    end;
  end;
end;


end.
