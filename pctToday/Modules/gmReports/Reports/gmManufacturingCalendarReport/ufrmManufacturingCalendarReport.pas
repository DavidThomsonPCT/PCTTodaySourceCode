unit ufrmManufacturingCalendarReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, cxMemo, cxPC, cxContainer, cxLabel,
  System.UiTypes, Vcl.Grids, Vcl.DBGrids, cxButtons, Winapi.ShellAPI,
  udmManufacturingCalendarReport;

type
  TfrmManufacturingCalendarReport = class(TPCTSecureForm)
    tvReport: TcxGridDBTableView;
    lvReport: TcxGridLevel;
    grdReport: TcxGrid;
    dsReport: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryReport: TFDQuery;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    MenuItem1: TMenuItem;
    Clear1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    lblDateRange: TcxLabel;
    ToolButton4: TToolButton;
    btnDateRange: TToolButton;
    tvReportID: TcxGridDBColumn;
    tvReportCalendarDays: TcxGridDBColumn;
    tvReportWeekDays: TcxGridDBColumn;
    tvReportOfficeWorkdays: TcxGridDBColumn;
    tvReportMfgWorkHours: TcxGridDBColumn;
    tvReportOrderDoors: TcxGridDBColumn;
    tvReportWorkorderDays: TcxGridDBColumn;
    tvReportStartRange: TcxGridDBColumn;
    tvReportEndRange: TcxGridDBColumn;
    tvReportAdjRange: TcxGridDBColumn;
    tvReportAdj_By: TcxGridDBColumn;
    tvReportAdj_Date: TcxGridDBColumn;
    tvReportEmpTaskHours: TcxGridDBColumn;
    tvReportMfgLF: TcxGridDBColumn;
    tvReportWorkdayValue: TcxGridDBColumn;
    tvReportCumulutiveValue: TcxGridDBColumn;
    tvReportDoorsDue: TcxGridDBColumn;
    tvReportDrawersDue: TcxGridDBColumn;
    tvReportCalendarWeek: TcxGridDBColumn;
    tvReportDailyWorkLoadInclEng: TcxGridDBColumn;
    tvReportCriticalHours: TcxGridDBColumn;
    tvReportTotalTeamMembers: TcxGridDBColumn;
    tvReportDailyWorkLoadExclCritical: TcxGridDBColumn;
    tvReportEngineeringHours: TcxGridDBColumn;
    tvReportHoursBehind: TcxGridDBColumn;
    tvReportDaysOut: TcxGridDBColumn;
    tvReportMfgShopHours: TcxGridDBColumn;
    tvReportCalcOrderDoors: TcxGridDBColumn;
    tvReportCalculatedMFGShopHours: TcxGridDBColumn;
    tvReportTotalBodiesAvailable: TcxGridDBColumn;
    tvReportCalculatedShopOutput: TcxGridDBColumn;
    tvReportOutputHours: TcxGridDBColumn;
    tvReportCumulativeHoursBehind: TcxGridDBColumn;
    cxLabel1: TcxLabel;
    edtAverageDays: TcxCurrencyEdit;
    cxLabel2: TcxLabel;
    edtProductivtyAdjustment: TcxCurrencyEdit;
    mReport: TFDMemTable;
    edtAverageHeadCount: TcxCurrencyEdit;
    tvReportOutputLoad: TcxGridDBColumn;
    qryReportID: TFMTBCDField;
    qryReportCalendarDays: TSQLTimeStampField;
    qryReportWeekDays: TWideStringField;
    qryReportOfficeWorkdays: TWideStringField;
    qryReportWorkorderDays: TWideStringField;
    qryReportPDSWorkDays: TWideStringField;
    qryReportMfgWorkHours: TFloatField;
    qryReportEmpTaskHours: TFloatField;
    qryReportMfgEndRange: TFloatField;
    qryReportMfgLF: TFloatField;
    qryReportWorkdayValue: TFloatField;
    qryReportCumulutiveValue: TFloatField;
    qryReportMfg_Cap: TCurrencyField;
    qryReportDel_Cap: TCurrencyField;
    qryReportInst_Cap: TCurrencyField;
    qryReportCumulative: TCurrencyField;
    qryReportOrderDoors: TSQLTimeStampField;
    qryReportCalcOrderDoors: TSQLTimeStampField;
    qryReportDoorsDue: TSQLTimeStampField;
    qryReportDrawersDue: TSQLTimeStampField;
    qryReportTech1Pickup: TSQLTimeStampField;
    qryReportTech2Pickup: TSQLTimeStampField;
    qryReportTech3Pickup: TSQLTimeStampField;
    qryReportTech4Pickup: TSQLTimeStampField;
    qryReportCalendarWeek: TSQLTimeStampField;
    qryReportStartRange: TFloatField;
    qryReportEndRange: TFloatField;
    qryReportAdjRange: TFloatField;
    qryReportAdj_By: TWideStringField;
    qryReportAdj_Date: TSQLTimeStampField;
    qryReportDailyWorkLoadInclEng: TFloatField;
    qryReportCriticalHours: TFloatField;
    qryReportTotalTeamMembers: TIntegerField;
    qryReportDailyWorkLoadExclCritical: TFloatField;
    qryReportHoursBehind: TFloatField;
    qryReportPCTOfficeSchedule: TWideStringField;
    qryReportRemainingBaselineHours: TFloatField;
    qryReportMfg_Start: TSQLTimeStampField;
    qryReportMfgShopHours: TFloatField;
    qryReportCompletedShopHours: TFloatField;
    qryReportCompletedHours: TFloatField;
    qryReportCalcMfgShopHours: TFloatField;
    qryReportCalendarDate: TDateField;
    qryReportEngineeringHours: TFloatField;
    qryReportCurrentScheduledStaff: TIntegerField;
    qryReportCalculatedShopOutput: TFloatField;
    qryReportCumulativeHoursBehind: TFloatField;
    qryReportCalculatedShopOutputOriginal: TFloatField;
    tvReportWeeksOut: TcxGridDBColumn;
    tvReportShopHoursBehind: TcxGridDBColumn;
    qryReportShopHoursBehind: TFloatField;
    qryReportDaysout: TIntegerField;
    tvReportShopOutputCalculated: TcxGridDBColumn;
    qryReportShopOutputCalculated: TFloatField;
    qryReportProductivityAdjustment: TFloatField;
    tvReportProductivityAdjustment: TcxGridDBColumn;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtHeadCount: TcxCurrencyEdit;
    edtOutput: TcxCurrencyEdit;
    DataSource1: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvReportCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure tvReportStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure edtAverageDaysKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    dmManufacturingCalendarReport : TdmManufacturingCalendarReport;
    YearBeginning,YearEnding: TDateTime;
    TotalMfgWorkHours : integer;
    TotalMfgShopHours : integer;
    TotalShopOutput : real;
    AverageHeadCount : integer;
    iProductivityAdjustment: Integer;
    procedure CopyDataSet;
    procedure ProductivityAdjustment(const aDays: integer);
    procedure UpdateFuture;
    { Private declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
  end;

var
  frmManufacturingCalendarReport: TfrmManufacturingCalendarReport;

implementation

uses uGasBinder, uGridOperations, ufrmDateRange;

{$R *.dfm}

procedure TfrmManufacturingCalendarReport.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  frmDateRange:= TfrmDateRange.Create(Self);
  try
    with frmDateRange do
    begin
      Top:= btnDateRange.Top + 20;
      Left:= btnDateRange.Left + btnDateRange.Width;
    end;

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
    end;
  finally
    frmDateRange.Release;
    var StartTime := Now;
    Self.ShowStatusMsg('Loading View...');
    qryReport.Close;
    qryReport.ParamByName('StartDate').Value := YearBeginning;
    qryReport.ParamByName('EndDate').Value := YearEnding;
    qryReport.Open;
    var TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
    UpdateFuture;
    Screen.Cursor:= crDefault;
  end;
end;

procedure TfrmManufacturingCalendarReport.btnExcelClick(Sender: TObject);
var
  FileName: string;
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    FileName := SaveDialog1.FileName;

    if ExtractFileExt(FileName) = '' then
      FileName := FileName + '.xlsx';

    ExportGridToXLSX(FileName, grdReport, False, True, True, 'xlsx');

    ShellExecute(0,'open',PChar(FileName),nil,nil,SW_SHOWNORMAL);
  end;
end;

procedure TfrmManufacturingCalendarReport.CopyDataSet;
begin
  qryReport.Filter := 'WeekDays <> ''Saturday'' AND WeekDays <> ''Sunday''';
  qryReport.Filtered := True;

  mReport.CopyDataSet(
    qryReport,
    [coStructure, coRestart, coAppend]
  );
end;

constructor TfrmManufacturingCalendarReport.Create(AOwner: TComponent);
begin
  inherited;
  dmManufacturingCalendarReport := TdmManufacturingCalendarReport.Create(Self);
end;

procedure TfrmManufacturingCalendarReport.edtAverageDaysKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if key = VK_RETURN then ProductivityAdjustment(Round(edtAverageDays.Value));
end;

procedure TfrmManufacturingCalendarReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.01b';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmManufacturingCalendarReport.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvReport);

  Screen.Cursor := crSQLWait;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(now)));

  var StartTime := Now;
  Self.ShowStatusMsg('Loading View...');

  qryReport.Close;
  qryReport.ParamByName('StartDate').Value := YearBeginning;
  qryReport.ParamByName('EndDate').Value := YearEnding;
  qryReport.Open;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  var TotalTime:= SecondsBetween(StartTime, Now);
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');

  tvReport.DataController.Filter.BeginUpdate;
  try
    tvReport.DataController.Filter.Root.Clear;
    tvReport.DataController.Filter.Root.AddItem(tvReportWeekDays, foNotEqual, 'Saturday','Saturday');
    tvReport.DataController.Filter.Root.AddItem(tvReportWeekDays, foNotEqual, 'Sunday','Sunday');
  finally
    tvReport.DataController.Filter.Active := True;
    tvReport.DataController.Filter.EndUpdate;
  end;
  CopyDataSet;

  if tvReport.DataController.Search.Locate(tvReportCalendarDays.Index, DateToStr(Date)) then
  begin
    tvReport.Controller.TopRowIndex := tvReport.Controller.FocusedRowIndex;
    tvReport.Controller.ClearSelection;
  end;
  ProductivityAdjustment(Round(edtAverageDays.Value));
  Screen.Cursor:= crDefault;
end;

procedure TfrmManufacturingCalendarReport.ProductivityAdjustment(const aDays: integer);
var
  i, j: integer;
  iTotalHeadCount: integer;
  LocateDate: TDateTime;
begin
  TotalMfgWorkHours := 0;
  TotalShopOutput := 0;
  TotalMfgShopHours := 0;
  AverageHeadCount := 0;
  iTotalHeadCount := 0;
  iProductivityAdjustment := 0;

  mReport.First;
  mReport.Filtered := False;
  mReport.Filter := 'OfficeWorkDays = ''Workday'' ';
  mReport.Filtered := True;

  j := -1;
  repeat
    j := j + 1;           // subtract 1 day
  until mReport.Locate('CalendarDays', Date - j, []);
  LocateDate := Date - j;

  if mReport.Locate('CalendarDays', LocateDate, []) then
  begin
    for I := 1 to aDays do
    begin
      if mReport.Bof then
        Break;

      mReport.Prior;

      if not mReport.Bof then
      begin
        TotalMfgWorkHours := TotalMfgWorkHours + mReport.FieldByName('MfgWorkHours').AsInteger;
        TotalShopOutput := TotalShopOutput + mReport.FieldByName('CalculatedShopOutput').AsFloat;
        TotalMfgShopHours := TotalMfgShopHours + mReport.FieldByName('CalcMfgShopHours').ASinteger;
        iTotalHeadCount := iTotalHeadCount + mReport.FieldByName('TotalTeamMembers').AsInteger;
        iProductivityAdjustment := iProductivityAdjustment + mReport.FieldByName('ProductivityAdjustment').AsInteger;
      end;
    end;
  end;

  if TotalMfgWorkHours > 0 then
    edtProductivtyAdjustment.Value := Round((TotalShopOutput / TotalMfgShopHours)) * 100
  else
    edtProductivtyAdjustment.Value := 0;

  edtProductivtyAdjustment.Value := (iProductivityAdjustment / aDays);
  AverageHeadCount := Round(iTotalHeadCount / aDays);
  edtAverageHeadCount.Value := AverageHeadCount;
  UpdateFuture;
end;

procedure TfrmManufacturingCalendarReport.tvReportCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if VarToStr(((AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('OfficeWorkDays').Index]))) = 'Holiday' then
    ACanvas.Brush.Color := $00777DFF;

  if VarToStr(((AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('OfficeWorkDays').Index]))) = 'Closure' then
    ACanvas.Brush.Color := $00777DFF;

  if VarToStr(((AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('OfficeWorkDays').Index]))) = 'Weekend' then
    ACanvas.Brush.Color := clbtnFace;
end;

procedure TfrmManufacturingCalendarReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmManufacturingCalendarReport.tvReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmManufacturingCalendarReport.tvReportStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  calDate: TcxCustomGridTableItem;
  today: string;
begin
  inherited;
  calDate := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalendarDays');
  today := FormatDateTime('m/d/yyyy',Now);

  if (calDate <> nil) and
      (VarToStr(ARecord.Values[calDate.Index]) = today) then
    aStyle := dmManufacturingCalendarReport.styBold;
end;

procedure TfrmManufacturingCalendarReport.UpdateFuture;
var
  fShopHoursBehind : real;
  fNextDay: Boolean;
begin
  fNextDay := False;
  qryReport.DisableControls;
  if qryReport.Locate('CalendarDays', Date, []) then
  begin
    fShopHoursBehind := qryReport.FieldByName('ShopHoursBehind').AsFloat;

    qryReport.Edit;
    qryReport.FieldByName('CalculatedShopOutput').AsFloat :=
      qryReport.FieldByName('ShopOutputCalculated').AsFloat * (edtProductivtyAdjustment.Value / 100);
    qryReport.Post;

    qryReport.Next;

    while not qryReport.eof do
    begin
      if ContainsText(qryReport.FieldByName('OfficeWorkDays').AsString,'Workday') then
      begin
        qryReport.Edit;
        qryReport.FieldByName('TotalTeamMembers').AsInteger := AverageHeadCount;
        qryReport.FieldByName('ShopOutputCalculated').AsFloat :=
          AverageHeadCount * (qryReport.FieldByName('MfgWorkHours').AsFloat - 0.5);
        qryReport.FieldByName('CalculatedShopOutput').AsFloat :=
          qryReport.FieldByName('ShopOutputCalculated').AsFloat * (edtProductivtyAdjustment.Value / 100);

        qryReport.FieldByName('ShopHoursBehind').AsFloat :=
          (qryReport.FieldByName('CalculatedShopOutput').AsFloat - qryReport.FieldByName('CalcMfgShopHours').AsFloat) + fShopHoursBehind;
        qryReport.Post;
        fShopHoursBehind := qryReport.FieldByName('ShopHoursBehind').AsFloat;

        if not(fNextDay) then
        begin
          edtOutput.Value := qryReport.FieldByName('CalculatedShopOutput').AsFloat;
          edtHeadCount.Value := qryReport.FieldByName('TotalTeamMembers').AsFloat;
          fNextDay := True;
        end;
      end;
      qryReport.Next;
    end;
  end;
  qryReport.EnableControls;

  if tvReport.DataController.Search.Locate(tvReportCalendarDays.Index, DateToStr(Date)) then
  begin
    tvReport.Controller.TopRowIndex := tvReport.Controller.FocusedRowIndex;
    tvReport.Controller.ClearSelection;
  end;
end;

end.

