unit ufrmBalanceLoadJobs;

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
  System.Types, dxUIAClasses, cxCheckBox, cxContainer, cxLabel, cxMaskEdit,
  cxDropDownEdit, Vcl.Grids, Vcl.DBGrids, System.Actions, Vcl.ActnList, cxMemo;

type
  TfrmBalanceLoadJobs = class(TPCTSecureForm)
    tvLoadJobs: TcxGridDBTableView;
    lvLoadJobs: TcxGridLevel;
    grdLoadJobs: TcxGrid;
    dsLoadJobs: TDataSource;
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
    qryLoadJobs: TFDQuery;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    MenuItem1: TMenuItem;
    Clear1: TMenuItem;
    imgSortGlyphs: TcxImageList;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvLoadJobsJobID: TcxGridDBColumn;
    tvLoadJobsMfg_Start: TcxGridDBColumn;
    tvLoadJobsJobNum: TcxGridDBColumn;
    tvLoadJobsPart: TcxGridDBColumn;
    tvLoadJobsOrders: TcxGridDBColumn;
    tvLoadJobsContractor: TcxGridDBColumn;
    tvLoadJobsJob_Name: TcxGridDBColumn;
    tvLoadJobsProductionOrCustom: TcxGridDBColumn;
    tvLoadJobsSales_Initial: TcxGridDBColumn;
    tvLoadJobsSite_Ready_Date: TcxGridDBColumn;
    tvLoadJobsFinalized_Sales_Amount: TcxGridDBColumn;
    tvLoadJobsLF_Size_Final: TcxGridDBColumn;
    tvLoadJobsCommitted_Delivery_Date: TcxGridDBColumn;
    tvLoadJobsStorageToCommit: TcxGridDBColumn;
    tvLoadJobsEarliestMfgStart: TcxGridDBColumn;
    tvLoadJobsMfgShopHours: TcxGridDBColumn;
    tvLoadJobsCalcMFGShopHours: TcxGridDBColumn;
    tvLoadJobsDaysBetween_CommitSite: TcxGridDBColumn;
    tvLoadJobsWeekDay: TcxGridDBColumn;
    tvLoadJobsNewMfgStart: TcxGridDBColumn;
    tvLoadJobsMoved: TcxGridDBColumn;
    tvLoadJobsProjectName: TcxGridDBColumn;
    tvLoadJobsSpecHome: TcxGridDBColumn;
    tvLoadJobsMFGMoved: TcxGridDBColumn;
    tvLoadJobsCalcSelectionStatus: TcxGridDBColumn;
    tvLoadJobsMovedAmount: TcxGridDBColumn;
    tvLoadJobsMovedHours: TcxGridDBColumn;
    tvLoadJobsCalcAndMfgShopHours: TcxGridDBColumn;
    ToolButton4: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    btnUpdate: TToolButton;
    ToolButton6: TToolButton;
    cxLabel1: TcxLabel;
    cbMfgStart: TcxComboBox;
    tvLoadJobsNewWeekDay: TcxGridDBColumn;
    tvLoadJobsMfgStartUpdated: TcxGridDBColumn;
    updChangeLog: TFDCommand;
    qryLoadJobsMoved: TBooleanField;
    qryLoadJobsMFGMoved: TFloatField;
    qryLoadJobsMovedAmount: TCurrencyField;
    qryLoadJobsMovedHours: TFloatField;
    qryLoadJobsNewWeekDay: TStringField;
    qryLoadJobsJobID: TFMTBCDField;
    qryLoadJobsMfg_Start: TSQLTimeStampField;
    qryLoadJobsNewMfgStart: TSQLTimeStampField;
    qryLoadJobsWeekDay: TWideStringField;
    qryLoadJobsJobNum: TFloatField;
    qryLoadJobsPart: TWideStringField;
    qryLoadJobsOrders: TWideStringField;
    qryLoadJobsContractor: TWideStringField;
    qryLoadJobsJob_Name: TWideStringField;
    qryLoadJobsProductionOrCustom: TStringField;
    qryLoadJobsSales_Initial: TWideStringField;
    qryLoadJobsSite_Ready_Date: TSQLTimeStampField;
    qryLoadJobsFinalized_Sales_Amount: TCurrencyField;
    qryLoadJobsLF_Size_Final: TFloatField;
    qryLoadJobsCommitted_Delivery_Date: TSQLTimeStampField;
    qryLoadJobsStorageToCommit: TFloatField;
    qryLoadJobsEarliestMfgStart: TSQLTimeStampField;
    qryLoadJobsDaysBetween_CommitSite: TIntegerField;
    qryLoadJobsMfgShopHours: TFloatField;
    qryLoadJobsCalcMFGShopHours: TFloatField;
    qryLoadJobsProjectName: TStringField;
    qryLoadJobsSpecHome: TStringField;
    qryLoadJobsCalcSelectionStatus: TWideStringField;
    qryLoadJobsMfgStartUpdated: TIntegerField;
    qryLoadJobsCalcAndMfgShopHours: TFloatField;
    qryLoadJobsPlanned_Install_Date: TSQLTimeStampField;
    qryLoadJobsServices: TWideStringField;
    qryLoadJobsCommitted_Delivery_Qualifier: TWideStringField;
    tvLoadJobsPlanned_Install_Date: TcxGridDBColumn;
    tvLoadJobsServices: TcxGridDBColumn;
    tvLoadJobsCommitted_Delivery_Qualifier: TcxGridDBColumn;
    qryLoadJobsManufHoursStage: TStringField;
    tvLoadJobsManufHoursStage: TcxGridDBColumn;
    ActionList1: TActionList;
    acSave: TAction;
    qryLoadJobsMovedUpdated: TBooleanField;
    qryLoadJobsChangedMfgStart: TSQLTimeStampField;
    tvLoadJobsChangedMfgStart: TcxGridDBColumn;
    tvLoadJobsMovedShopHours: TcxGridDBColumn;
    tvLoadJobsMovedUpdated: TcxGridDBColumn;
    qryLoadJobspd_Release: TIntegerField;
    qryLoadJobsLot_Num: TWideStringField;
    qryLoadJobspd_BuildSequence: TFloatField;
    qryLoadJobsBuildingNumber: TStringField;
    qryLoadJobsSelectionsReceived: TSQLTimeStampField;
    qryLoadJobsSelectionsComplete: TSQLTimeStampField;
    qryLoadJobsWeeksSelectReady: TIntegerField;
    qryLoadJobsCommittedWeekDay: TWideStringField;
    tvLoadJobspd_Release: TcxGridDBColumn;
    tvLoadJobsLot_Num: TcxGridDBColumn;
    tvLoadJobspd_BuildSequence: TcxGridDBColumn;
    tvLoadJobsBuildingNumber: TcxGridDBColumn;
    tvLoadJobsSelectionsReceived: TcxGridDBColumn;
    tvLoadJobsSelectionsComplete: TcxGridDBColumn;
    tvLoadJobsWeeksSelectReady: TcxGridDBColumn;
    tvLoadJobsCommittedWeekDay: TcxGridDBColumn;
    qryLoadJobsNewCommittedDeliveryDate: TDateTimeField;
    qryLoadJobsNewDaysFromSiteToCommitt: TIntegerField;
    qryGetWorkDays: TFDQuery;
    tvLoadJobsNewCommittedDeliveryDate: TcxGridDBColumn;
    tvLoadJobsNewDaysFromSiteToCommitt: TcxGridDBColumn;
    qryLoadJobsNotes: TStringField;
    tvLoadJobsNotes: TcxGridDBColumn;
    qryLoadJobsMovedCommittedWeekDay: TStringField;
    tvLoadJobsMovedCommittedWeekDay: TcxGridDBColumn;
    tvLoadJobsApproved: TcxGridDBColumn;
    qryLoadJobsApproved: TBooleanField;
    tvLoadJobsGreenFolderCompleted: TcxGridDBColumn;
    tvLoadJobsFinalized_Sales: TcxGridDBColumn;
    qryLoadJobsGreen_Folder_Completed: TSQLTimeStampField;
    qryLoadJobsFinalized_Sales: TSQLTimeStampField;
    qryWorkingDate: TFDQuery;
    pmReset: TPopupMenu;
    Reset1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvLoadJobsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvLoadJobsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvBalanceLoadJobsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvLoadJobsCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvLoadJobsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvLoadJobsOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvLoadJobsNewMfgStartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure qryLoadJobsCalcFields(DataSet: TDataSet);
    procedure btnDateRangeClick(Sender: TObject);
    procedure cbMfgStartPropertiesChange(Sender: TObject);
    procedure tvLoadJobsNewWeekDayStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure qryLoadJobsFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure tvLoadJobsDblClick(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure tvLoadJobsCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure qryLoadJobsBeforePost(DataSet: TDataSet);
    procedure Reset1Click(Sender: TObject);
  private
    HitColumn: Integer;
    YearBeginning, YearEnding: TDateTime;
    IsUpdated: Boolean;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure GetData;
    procedure InsertIntoChangeLog;
    function GetWorkDays(const aStartDate, aEndDate:TDateTime): integer;
    function GetWorkDaysDate(const aDate: TDateTime; aDays: integer): TDateTime;
    { Private declarations }
  public
    { Public declarations }
  end;

  const
    cGroupByWeek    = 1;
    cGroupByMonth   = 2;
    cGroupByQuarter = 3;
    cGroupByYear    = 4;

var
  frmBalanceLoadJobs: TfrmBalanceLoadJobs;

implementation

uses uGasBinder, uGridOperations, udmBalanceLoadJobs, ufrmDateRange,
  ufrmLoadJobsForm, ufrmMfgStartChangelog;

{$R *.dfm}

procedure TfrmBalanceLoadJobs.acSaveExecute(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if (qryLoadJobs.State in dsEditModes) then qryLoadJobs.Post;

  qryLoadJobs.DisableControls;
  qryLoadJobs.Filtered := True;
  InsertIntoChangeLog;
  qryLoadJobs.Filtered := False;
//  GetData;
  qryLoadJobs.EnableControls;
  Screen.Cursor := crDefault;
  IsUpdated := True;
end;

procedure TfrmBalanceLoadJobs.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    qryLoadjobs.Active and ((qryLoadJobs.ChangeCount > 0) or (qryLoadJobs.State in dsEditModes));
end;

procedure TfrmBalanceLoadJobs.btnDateRangeClick(Sender: TObject);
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
    GetData;
  end;
end;

procedure TfrmBalanceLoadJobs.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdLoadJobs, False, True, True, 'xls');
  end;
end;

procedure TfrmBalanceLoadJobs.cbMfgStartPropertiesChange(Sender: TObject);
begin
  inherited;
  tvLoadJobs.BeginSortingUpdate;
  tvLoadJobs.BeginGroupingUpdate;

  tvLoadJobsMfg_Start.SortOrder := TcxDataSortOrder.soNone;
  tvLoadJobsWeekDay.SortOrder := TcxDataSortOrder.soNone;
  tvLoadJobsMfg_Start.GroupIndex := -1;
  tvLoadJobsNewMfgStart.SortOrder := TcxDataSortOrder.soNone;
  tvLoadJobsNewWeekDay.SortOrder := TcxDataSortOrder.soNone;
  tvLoadJobsNewMfgStart.GroupIndex := -1;

  if cbMfgStart.ItemIndex = 0 then
  begin
    tvLoadJobsMfg_Start.SortOrder := TcxDataSortOrder.soAscending;
    tvLoadJobsWeekDay.SortOrder := TcxDataSortOrder.soAscending;
    tvLoadJobsMfg_Start.GroupIndex := 0;
    tvLoadJobsMfg_Start.Tag := 1;

    tvLoadJobsWeekDay.Visible := True;
    tvLoadJobsWeekDay.Tag := 0;
  end
  else
  begin
    tvLoadJobsNewMfgStart.SortOrder := TcxDataSortOrder.soAscending;
    tvLoadJobsNewWeekDay.SortOrder := TcxDataSortOrder.soAscending;
    tvLoadJobsNewMfgStart.GroupIndex := 0;
    tvLoadJobsNewMfgStart.Tag := 1;

    tvLoadJobsWeekDay.Visible := False;
    tvLoadJobsWeekDay.Tag := 0;
  end;

  tvLoadJobs.EndSortingUpdate;
  tvLoadJobs.EndGroupingUpdate;
end;

procedure TfrmBalanceLoadJobs.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

function TfrmBalanceLoadJobs.EndDateOfQuarter(ADate: TDateTime;
  AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmBalanceLoadJobs.FormCreate(Sender: TObject);
begin
  FormRev := '1.1n';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmBalanceLoadJobs.FormShow(Sender: TObject);
begin
  inherited;
  IsUpdated := False;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  tvLoadJobs.DataController.Filter.BeginUpdate;
  try
    tvLoadJobs.DataController.Filter.Root.Clear;
    tvLoadJobs.DataController.Filter.Root.AddItem(tvLoadJobsCalcSelectionStatus, foNotEqual, 'Selection Hold', 'Selection Hold');
    tvLoadJobs.DataController.Filter.Root.AddItem(tvLoadJobsMfg_Start, foGreaterEqual, DateToStr(Now), ''+DateToStr(Now)+'');
  finally
    tvLoadJobs.DataController.Filter.Active := True;
    tvLoadJobs.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvLoadJobs);
  GetData;
end;

procedure TfrmBalanceLoadJobs.GetData;
begin
  qryLoadJobs.Close;
  qryLoadJobs.ParamByName('StartDate').Value := YearBeginning;
  qryLoadJobs.ParamByName('EndDate').Value := YearEnding;
  qryLoadJobs.Open();
end;

function TfrmBalanceLoadJobs.GetDateQuarterValue(ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  sQtr := '';
  iQtr := -1;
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

function TfrmBalanceLoadJobs.GetWorkDays(const aStartDate,
  aEndDate: TDateTime): integer;
begin
  Result := 0;
  qryGetWorkDays.Close;
  qryGetWorkDays.ParamByName('StartDate').AsDateTime := aStartDate;
  qryGetWorkDays.ParamByName('EndDate').AsDateTime := aEndDate;
  qryGetWorkDays.Open();
  if qryGetWorkDays.RecordCount = 1 then
    Result := qryGetWorkDays.FieldByName('WorkDays').AsInteger;
  qryGetWorkDays.Close;
end;

function TfrmBalanceLoadJobs.GetWorkDaysDate(const aDate: TDateTime;
  aDays: integer): TDateTime;
begin
  qryWorkingDate.Close;
  qryWorkingDate.ParamByName('StartDate').AsDateTime := aDate;
  qryWorkingDate.ParamByName('Days').AsInteger := aDays;
  qryWorkingDate.Open();
  if qryWorkingDate.RecordCount = 1 then
    Result := qryWorkingDate.FieldByName('CalendarDays').AsDateTime;
  qryWorkingDate.Close;
end;

procedure TfrmBalanceLoadJobs.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBalanceLoadJobs.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBalanceLoadJobs.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBalanceLoadJobs.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBalanceLoadJobs.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBalanceLoadJobs.InsertIntoChangeLog;
begin
  qryLoadJobs.First;
  while not qryLoadJobs.eof do
  begin
//    if qryLoadJobs.FieldByName('NewMfgStart').AsDateTime <> qryLoadJobs.FieldByName('ChangedMfgStart').AsDateTime then
    begin
      updChangeLog.ParamByName('JobID').AsInteger := qryLoadjobs.FieldByName('JobID').AsInteger;
      updChangeLog.ParamByName('UserID').AsString := gasbinder.UserID;
      updChangeLog.ParamByName('MfgStartDate').AsDateTime := qryLoadjobs.FieldByName('Mfg_Start').AsDateTime;
      updChangeLog.ParamByName('NewMfgStartDate').AsDateTime := qryLoadjobs.FieldByName('NewMfgStart').AsDateTime;
      updChangeLog.ParamByName('Notes').AsString := qryLoadjobs.FieldByName('Notes').AsString;
      updChangeLog.ParamByName('Approved').AsString := qryLoadjobs.FieldByName('Approved').AsString;
      updChangeLog.Execute();

      qryLoadJobs.Edit;
      qryLoadJobs.FieldByName('MfgStartUpdated').AsInteger := 1;
      qryLoadJobs.FieldByName('ChangedMfgStart').AsDateTime := qryLoadjobs.FieldByName('NewMfgStart').AsDateTime;
      qryLoadJobs.Post;
    end;

    qryLoadJobs.Next;
  end;
  qryLoadJobs.First;
end;

procedure TfrmBalanceLoadJobs.qryLoadJobsBeforePost(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('Moved').AsBoolean :=
    (DataSet.FieldByName('Mfg_Start').AsDateTime <> DataSet.FieldByName('NewMfgStart').AsDateTime);
end;

procedure TfrmBalanceLoadJobs.qryLoadJobsCalcFields(DataSet: TDataSet);
  function GetDayNumber(const aDay: String): String;
  begin
    Result := '0';
    if aDay = 'Monday' then Result := '1'
    else
    if aDay = 'Tuesday' then Result :=  '2'
    else
    if aDay = 'Wednesday' then Result :=  '3'
    else
    if aDay = 'Thursday' then Result :=  '4'
    else
    if aDay = 'Friday' then Result :=  '5'
    else
    if aDay = 'Saturday' then Result :=  '6'
    else
    if aDay = 'Sunday' then Result :=  '7';
  end;

begin
  inherited;
  DataSet.FieldByName('MovedWeekDay').AsString
    := GetDayNumber(FormatDateTime('dddd', DataSet.FieldByName('NewMfgStart').AsDateTime))+' - '+FormatDateTime('dddd', DataSet.FieldByName('NewMfgStart').AsDateTime);

  if (DataSet.FieldByName('Mfg_Start').AsDateTime <> DataSet.FieldByName('NewMfgStart').AsDateTime) or
    not(DataSet.FieldByName('ChangedMfgStart').IsNull) then
  begin
    DataSet.FieldByName('Moved').AsBoolean := True;
    DataSet.FieldByName('MovedShopHours').AsFloat :=  DataSet.FieldByName('MFGShopHours').AsFloat;
    DataSet.FieldByName('MovedAmount').AsCurrency := DataSet.FieldByName('Finalized_Sales_Amount').AsCurrency;
    DataSet.FieldByName('MovedHours').AsFloat := DataSet.FieldByName('CalcAndMfgShopHours').AsFloat;

    DataSet.FieldByName('NewCommittedDeliveryDate').AsDateTime :=
      GetWorkDaysDate(DataSet.FieldByName('NewMfgStart').AsDateTime,7);

    DataSet.FieldByName('NewDaysFromSiteToCommitt').AsInteger :=
      GetWorkDays(DataSet.FieldByName('Site_Ready_Date').AsDateTime,DataSet.FieldByName('NewCommittedDeliveryDate').AsDateTime);

    DataSet.FieldByName('MovedCommittedWeekDay').AsString :=
      GetDayNumber(FormatDateTime('dddd', DataSet.FieldByName('NewCommittedDeliveryDate').AsDateTime))+' - '+FormatDateTime('dddd', DataSet.FieldByName('NewCommittedDeliveryDate').AsDateTime);
  end
  else
  begin
    DataSet.FieldByName('Moved').AsBoolean := False;
    DataSet.FieldByName('MovedShopHours').Clear;
    DataSet.FieldByName('MovedAmount').Clear;
    DataSet.FieldByName('MovedHours').Clear;
    DataSet.FieldByName('NewCommittedDeliveryDate').Clear;
    DataSet.FieldByName('NewDaysFromSiteToCommitt').Clear;
    DataSet.FieldByName('MovedCommittedWeekDay').Clear;
  end;
end;

procedure TfrmBalanceLoadJobs.qryLoadJobsFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  inherited;
  Accept := DataSet.FieldByName('Moved').AsString = 'True';
end;

procedure TfrmBalanceLoadJobs.Reset1Click(Sender: TObject);
var
  iRecordID: Integer;
  sJobID: String;
begin
  inherited;
  if tvLoadJobs.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvLoadJobs.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvLoadJobs.DataController.GetValue(iRecordID, tvLoadJobsJobID.Index);
  if qryLoadJobs.Locate('JobID',sJobID,[]) then
  begin
    qryLoadJobs.Edit;
    qryLoadJobs.FieldByName('NewMfgStart').AsDateTime := qryLoadJobs.FieldByName('Mfg_Start').AsDateTime;
    qryLoadJobs.FieldByName('Moved').AsBoolean := False;
    qryLoadJobs.FieldByName('MovedShopHours').Clear;
    qryLoadJobs.FieldByName('MovedAmount').Clear;
    qryLoadJobs.FieldByName('MovedHours').Clear;
    qryLoadJobs.FieldByName('NewCommittedDeliveryDate').Clear;
    qryLoadJobs.FieldByName('NewDaysFromSiteToCommitt').Clear;
    qryLoadJobs.FieldByName('MovedCommittedWeekDay').Clear;
    qryLoadJobs.FieldByName('ChangedMfgStart').Clear;
    qryLoadJobs.Post;
  end;
end;

function TfrmBalanceLoadJobs.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
  if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
  if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
  if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

procedure TfrmBalanceLoadJobs.tvLoadJobsCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmMfgStartChangelog: TfrmMfgStartChangelog;
begin
  inherited;
  if tvLoadJobs.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvLoadJobs.Controller.SelectedRecords[0].RecordIndex;

  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;

      if not(VarIsNull(tvLoadJobs.DataController.GetValue(iRecordID, tvLoadJobsMfgStartUpdated.Index))) then
      begin
        if AColumn.DataBinding.FieldName = 'MfgStartUpdated' then
        begin
          frmMfgStartChangelog := TfrmMfgStartChangelog.Create(Self);
          try
            frmMfgStartChangelog.JobID := StrToIntDef(VarToStr(tvLoadJobs.DataController.GetValue(iRecordID, tvLoadJobsJobID.Index)),0);
            frmMfgStartChangelog.ShowModal;
          finally
            frmMfgStartChangelog.Free;
          end;
        end;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmBalanceLoadJobs.tvLoadJobsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmBalanceLoadJobs.tvLoadJobsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmBalanceLoadJobs.tvLoadJobsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sJobID, sContractor, sStage: string;
  sReady, sStart, sDelivery, sInstall, sServices, sDeliveryStatus :String;
  frmLoadJobsForm :TfrmLoadJobsForm;
begin
  inherited;
  if tvLoadJobs.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  try
    iRecordID   := tvLoadJobs.Controller.SelectedRecords[0].RecordIndex;
    sJobID      := tvLoadJobs.DataController.GetValue(iRecordID, tvLoadJobsJobID.Index);
    sContractor := tvLoadJobs.DataController.GetValue(iRecordID, tvLoadJobsContractor.Index);
    sReady      := VarToStr(tvLoadJobs.DataController.GetValue(iRecordID, tvLoadJobsSite_Ready_Date.Index));
    sStart      := VarToStr(tvLoadJobs.DataController.GetValue(iRecordID, tvLoadJobsMfg_Start.Index));
    sDelivery   := VarToStr(tvLoadJobs.DataController.GetValue(iRecordID, tvLoadJobsCommitted_Delivery_Date.Index));
    sInstall    := VarToStr(tvLoadJobs.DataController.GetValue(iRecordID, tvLoadJobsPlanned_Install_Date.Index));
    sServices   := VarToStr(tvLoadJobs.DataController.GetValue(iRecordID, tvLoadJobsServices.Index));
    sDeliveryStatus := VarToStr(tvLoadJobs.DataController.GetValue(iRecordID, tvLoadJobsCommitted_Delivery_Qualifier.Index));
    sStage      := VarToStr(tvLoadJobs.DataController.GetValue(iRecordID, tvLoadJobsManufHoursStage.Index));


    frmLoadJobsForm := TfrmLoadJobsForm.Create(self);
    frmLoadJobsForm.sJobID := sJobID;
    frmLoadJobsForm.sContractor := sContractor;
    frmLoadJobsForm.sReady := sReady;
    frmLoadJobsForm.sStart := sStart;
    frmLoadJobsForm.sDelivery := sDelivery;
    frmLoadJobsForm.sInstall := sInstall;
    frmLoadJobsForm.sServices := sServices;
    frmLoadJobsForm.sDeliveryStatus := sDeliveryStatus;
    frmLoadJobsForm.sStage := sStage;
    frmLoadJobsForm.ShowModal;
  finally
    frmLoadJobsForm.Release;
    GetData;
  end;
  tvLoadJobs.DataController.Search.Locate(tvLoadJobsJobID.Index, sJobID);
  Screen.Cursor := crDefault;
end;

procedure TfrmBalanceLoadJobs.tvBalanceLoadJobsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
//  if not(lvActiveEmployees.Visible) then exit;

  if (TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    T := EndDateOfQuarter(V1, True);
    V := EndDateOfQuarter(V2, True);
    if T = V then
      Compare := 0
    else
    if T < V then
      Compare := -1
    else
    if T > V then
      Compare := 1;
  end
  //group by year
  else
  if (TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdLoadJobs.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  end
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmBalanceLoadJobs.tvLoadJobsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvLoadJobsNewMfgStart) or
      (AItem = tvLoadJobsNotes) or
       (AItem = tvLoadJobsApproved) then AAllow := True;
end;

procedure TfrmBalanceLoadJobs.tvLoadJobsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight)  then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end
    end
    else
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      pmReset.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmBalanceLoadJobs.tvLoadJobsNewMfgStartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cMfgStart, cApproved: TcxCustomGridTableItem;
  dtMfgStart, dtNewMfgDate: TDateTime;
  sNewMfgDate, sApproved: String;
begin
  inherited;

  cApproved := (Sender as TcxGridDBTableView).GetColumnByFieldName('Approved');
  if (cApproved <> nil) then
    sApproved := VarToStr(ARecord.Values[cApproved.Index]);

  if ContainsText(sApproved,'True') then
  begin
    AStyle := dmBalanceLoadJobs.styUpdated;
    exit;
  end;

  cMfgStart := (Sender as TcxGridDBTableView).GetColumnByFieldName('Mfg_Start');
  if (cMfgStart <> nil) then
    dtMfgStart := StrToDate(VarToStr(ARecord.Values[cMfgStart.Index]));
  sNewMfgDate := VarToStr(ARecord.Values[Aitem.Index]);
  if Length(sNewMfgDate) > 0 then
    dtNewMfgDate := StrToDate(sNewMfgDate);

  if dtMfgStart <> dtNewMfgDate then AStyle := dmBalanceLoadJobs.styChanged;
end;

procedure TfrmBalanceLoadJobs.tvLoadJobsNewWeekDayStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cMoved, cApproved: TcxCustomGridTableItem;
  sMoved, sApproved: String;
begin
  inherited;

  cApproved := (Sender as TcxGridDBTableView).GetColumnByFieldName('Approved');
  if (cApproved <> nil) then
    sApproved := VarToStr(ARecord.Values[cApproved.Index]);

  if ContainsText(sApproved,'True') then
  begin
    AStyle := dmBalanceLoadJobs.styUpdated;
    exit;
  end;

  cMoved := (Sender as TcxGridDBTableView).GetColumnByFieldName('Moved');
  if (cMoved <> nil) then
  begin
    sMoved := VarToStr(ARecord.Values[cMoved.Index]);
    if ContainsText(sMoved,'True') then AStyle := dmBalanceLoadJobs.styChanged;
  end;
end;

procedure TfrmBalanceLoadJobs.tvLoadJobsOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ContainsText((ARecord.Values[tvLoadJobsWeekDay.Index]),'Monday') then  AStyle := dmBalanceLoadJobs.styMonday;
  if ContainsText((ARecord.Values[tvLoadJobsWeekDay.Index]),'Tuesday') then  AStyle := dmBalanceLoadJobs.styTuesday;
  if ContainsText((ARecord.Values[tvLoadJobsWeekDay.Index]),'Wednesday') then  AStyle := dmBalanceLoadJobs.styWednesday;
  if ContainsText((ARecord.Values[tvLoadJobsWeekDay.Index]),'Thursday') then  AStyle := dmBalanceLoadJobs.styThursday;
  if ContainsText((ARecord.Values[tvLoadJobsWeekDay.Index]),'Friday') then  AStyle := dmBalanceLoadJobs.styFriday;
  if ContainsText((ARecord.Values[tvLoadJobsWeekDay.Index]),'Saturday') then  AStyle := dmBalanceLoadJobs.stySaturday;
end;

end.


