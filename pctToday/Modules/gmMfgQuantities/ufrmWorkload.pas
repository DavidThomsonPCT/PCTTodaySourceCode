unit ufrmWorkload;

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
  JvExtComponent, JvPanel, JvExExtCtrls, JvSecretPanel, cxLookAndFeelPainters,
  cxGroupBox, cxRadioGroup, cxLookAndFeels, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, dxBarBuiltInMenu, Vcl.AppEvnts, dxUIAClasses,
  Data.Win.ADODB;

type
  TfrmWorkload = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton3: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    cxGridPopupMenu1: TcxGridPopupMenu;
    grdWorkLoad: TcxGrid;
    tvWorkLoad: TcxGridDBTableView;
    lvWorkLoad: TcxGridLevel;
    tvWorkLoadDepartment: TcxGridDBColumn;
    tvWorkLoadTask_Group: TcxGridDBColumn;
    tvWorkLoadRemainingQty: TcxGridDBColumn;
    tvWorkLoadTask_Hours_Remaining: TcxGridDBColumn;
    tvWorkLoadBaselineHrs_Remaining: TcxGridDBColumn;
    tvWorkLoadJobSchedule: TcxGridDBColumn;
    tvWorkLoadStartRange: TcxGridDBColumn;
    tvWorkLoadJobSchedule_Adj: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvWorkLoadManufID: TcxGridDBColumn;
    tvWorkLoadWorkCell: TcxGridDBColumn;
    tvWorkLoadJobID: TcxGridDBColumn;
    tvWorkLoadTask_ID: TcxGridDBColumn;
    tvWorkLoadTotalQty: TcxGridDBColumn;
    tvWorkLoadCompletedQty: TcxGridDBColumn;
    tvWorkLoadPercentComplete: TcxGridDBColumn;
    tvWorkLoadJobNum: TcxGridDBColumn;
    tvWorkLoadPart: TcxGridDBColumn;
    tvWorkLoadSales_Class: TcxGridDBColumn;
    tvWorkLoadMfg_Start: TcxGridDBColumn;
    tvWorkLoadSchedule: TcxGridDBColumn;
    tvWorkLoadSort_Dept: TcxGridDBColumn;
    tvWorkLoadTask_Time_MinsPerUnit: TcxGridDBColumn;
    tvWorkLoadTask_Time_UnitsPerHour: TcxGridDBColumn;
    tvWorkLoadBaseline_UnitsPerHour: TcxGridDBColumn;
    tvWorkLoadTask_Type: TcxGridDBColumn;
    tvWorkLoadSort_Task: TcxGridDBColumn;
    tvWorkLoadWorkGroup: TcxGridDBColumn;
    tvWorkLoadOrders: TcxGridDBColumn;
    tvWorkLoadConstruction_Type: TcxGridDBColumn;
    tvWorkLoadWood_Type_Final: TcxGridDBColumn;
    tvWorkLoadFinish_Type: TcxGridDBColumn;
    tvWorkLoadWeekDays: TcxGridDBColumn;
    btnExport: TToolButton;
    SaveDialog1: TSaveDialog;
    tvWorkLoadCommitted_Delivery_Date: TcxGridDBColumn;
    tvWorkLoadStartRange2: TcxGridDBColumn;
    tvWorkLoadEndRange: TcxGridDBColumn;
    gvMfgWorkload: TcxGridDBTableView;
    gvMfgWorkloadManufID: TcxGridDBColumn;
    gvMfgWorkloadJobSchedule_Adj: TcxGridDBColumn;
    gvMfgWorkloadBaseline: TcxGridDBColumn;
    gvMfgWorkloadCumulative: TcxGridDBColumn;
    gvMfgWorkloadExpr1: TcxGridDBColumn;
    gvMfgWorkloadJobNum: TcxGridDBColumn;
    gvMfgWorkloadPart: TcxGridDBColumn;
    gvMfgWorkloadSales_Class: TcxGridDBColumn;
    gvMfgWorkloadMfg_Start: TcxGridDBColumn;
    gvMfgWorkloadOrders: TcxGridDBColumn;
    gvMfgWorkloadConstruction_Type: TcxGridDBColumn;
    gvMfgWorkloadWood_Type_Final: TcxGridDBColumn;
    gvMfgWorkloadFinish_Type: TcxGridDBColumn;
    gvMfgWorkloadWeekDays: TcxGridDBColumn;
    gvMfgWorkloadCommitted_Delivery_Date: TcxGridDBColumn;
    gvMfgWorkloadJobID: TcxGridDBColumn;
    gvMfgWorkloadTask_ID: TcxGridDBColumn;
    gvMfgWorkloadTotalQty: TcxGridDBColumn;
    gvMfgWorkloadCompletedQty: TcxGridDBColumn;
    gvMfgWorkloadRemainingQty: TcxGridDBColumn;
    gvMfgWorkloadTaskTime: TcxGridDBColumn;
    gvMfgWorkloadDepartment: TcxGridDBColumn;
    gvMfgWorkloadWorkCell: TcxGridDBColumn;
    gvMfgWorkloadTask_Group: TcxGridDBColumn;
    gvMfgWorkloadTask_Type: TcxGridDBColumn;
    gvMfgWorkloadJobSchedule: TcxGridDBColumn;
    gvMfgWorkloadStartRange: TcxGridDBColumn;
    gvMfgWorkloadPercentComplete: TcxGridDBColumn;
    gvMfgWorkloadSchedule: TcxGridDBColumn;
    gvMfgWorkloadSort_Task: TcxGridDBColumn;
    gvMfgWorkloadSort_Dept: TcxGridDBColumn;
    gvMfgWorkloadTask_Time_MinsPerUnit: TcxGridDBColumn;
    gvMfgWorkloadTask_Time_UnitsPerHour: TcxGridDBColumn;
    gvMfgWorkloadBaseline_UnitsPerHour: TcxGridDBColumn;
    gvMfgWorkloadWorkGroup: TcxGridDBColumn;
    gvMfgWorkloadEndRange: TcxGridDBColumn;
    gvMfgWorkloadAdjRange: TcxGridDBColumn;
    gvMfgWorkloadAdj_By: TcxGridDBColumn;
    gvMfgWorkloadAdj_Date: TcxGridDBColumn;
    tvWorkLoadOldValue: TcxGridDBColumn;
    tvWorkLoadBodies: TcxGridDBColumn;
    tvWorkLoadCumulativeTask: TcxGridDBColumn;
    rgDateRange: TcxRadioGroup;
    tvWorkLoadAdj_Task: TcxGridDBColumn;
    tvWorkLoadDeptCumulativeTask: TcxGridDBColumn;
    tvWorkLoadCumulativeTaskExclEng: TcxGridDBColumn;
    tvWorkLoadIsTaskLate: TcxGridDBColumn;
    tvWorkLoadTaskLateDays: TcxGridDBColumn;
    tvWorkLoadContractor: TcxGridDBColumn;
    tvWorkLoadJob_Name: TcxGridDBColumn;
    tvWorkLoadSales_Initial: TcxGridDBColumn;
    tvWorkLoadActualCumulativeTask: TcxGridDBColumn;
    tvWorkLoadActualDeptCumulativeTask: TcxGridDBColumn;
    tvWorkLoadActualCumulativeTaskExclEng: TcxGridDBColumn;
    tvWorkLoadActualBaseline: TcxGridDBColumn;
    tvWorkLoadProductivityPercent: TcxGridDBColumn;
    tvWorkLoadActualBodies: TcxGridDBColumn;
    tvWorkLoadCalc_Field: TcxGridDBColumn;
    tvWorkLoadPartType: TcxGridDBColumn;
    tvWorkLoadPartID: TcxGridDBColumn;
    tvWorkLoadPartDescription: TcxGridDBColumn;
    tvWorkLoadClosed_by_Mfg: TcxGridDBColumn;
    tvWorkLoadCADTool: TcxGridDBColumn;
    tvWorkLoadActualBodiesDecimal: TcxGridDBColumn;
    qryWorkLoad: TADODataSet;
    dsWorkLoad: TDataSource;
    tvWorkLoadScheduleDate: TcxGridDBColumn;
    tvWorkLoadEarlyFlag: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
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
    procedure tvWorkLoadCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvWorkLoadColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvWorkLoadOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWorkLoadMfg_StartGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnExportClick(Sender: TObject);
    procedure tvWorkLoadDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvWorkLoadPercentCompletePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    function VarNullToZero(varValue: Variant):String;
    procedure tvWorkLoadEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    function VarNullToString(varValue: Variant):String;
    procedure edPercentKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCalendarClick(Sender: TObject);
    procedure tvWorkLoadFakePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure rgDateRangeClick(Sender: TObject);
    procedure PCTResetGrid1Click(Sender: TObject);
    procedure tvWorkLoadScheduleStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWorkLoadProductivityPercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvWorkLoadDataControllerGroupingChanged(Sender: TObject);
    procedure ToolBar1DblClick(Sender: TObject);
  private
    { Private declarations }
    sButtonDown : Boolean;
    sColumn : TComponentName;
    BLoadingData : Boolean;
    HitColumn: Integer;
    bCaptions : boolean;
    procedure SetCaptionsToFieldNames;
    procedure SaveCaptionsToAlternate;
    procedure RestorealternateToCaptions;
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    sAccess, sPercent, sNewWorkload : string;
    sToday, sTomorrow, sTwoDays, sThreeDays : TDateTime;
    sJobID, sTaskID, sOldValue, sDepartment, sWorkstation, sTaskType, sManufID, sNewValue, sBaseline, sTotalQty, sWorkcell : String;
    sMfgCap, sMfgCap2, sMfgCap3, sMfgEnd, sMfgEnd2, sMfgEnd3 : String;
  end;

var
  frmWorkload: TfrmWorkload;
const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation

uses
  udmMfgQuantities, ufrmDateRange, uGridOperations, ufrmMfgQuantities, ufrmScoreForm,
  cxGridExportLink, ufrmCalendar, ufrmCalendarForm, uGasBinder;

{$R *.dfm}

procedure TfrmWorkload.btnCalendarClick(Sender: TObject);
var fci : TcxFilterCriteriaItemList;
begin
  inherited;
    screen.cursor := crSQLWait;
    try
    if frmCalendar = nil then
     Application.CreateForm(TfrmCalendar, frmCalendar);
     frmCalendar.ShowModal;
    finally
 screen.Cursor := crHourGlass;
 with dmMfgQuantities.qryWorkload do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM MfgWorkload_Dynamic_View ORDER BY JobSchedule_Adj, ManufID');
    Open;
  end;
    if sNewWorkload <> '' then
    with tvWorkLoad.DataController.Filter do begin
    Clear;
    fci := Root.AddItemList(fboAND);
    fci.AddItem(tvWorkLoadJobSchedule_Adj, foLessEqual, sNewWorkload, ''+sNewWorkload+'');
    Active := True;
    end;
    FreeAndNil(frmCalendar);
    screen.cursor := crDefault;
    end;
  screen.Cursor := crDefault;
end;

procedure TfrmWorkload.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdWorkLoad, False, True, True, 'xls');
  end;
end;

procedure TfrmWorkload.edPercentKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
    SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

procedure TfrmWorkload.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(frmWorkload);
end;

procedure TfrmWorkload.FormCreate(Sender: TObject);
begin
  FormRev := '1.9f';
  inherited;
  bCaptions := True;
end;

procedure TfrmWorkload.FormShow(Sender: TObject);
var
  sSql1 : String;
  i, iRecIndex, iBaseline, iTotal : Integer;
  fci, scheduleFilter : TcxFilterCriteriaItemList;
begin
  inherited;

  //PULL DATA
  qryWorkload.Close;
  qryWorkLoad.Open;

  with tvWorkLoad.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    scheduleFilter := Root.AddItemList(fboOR);
    scheduleFilter.AddItem(tvWorkLoadSchedule, foLike, '%Today', 'Today');
    scheduleFilter.AddItem(tvWorkLoadSchedule, foLike, '%Tomorrow', 'Tomorrow');
    scheduleFilter.AddItem(tvWorkLoadSchedule, foLike, '%Two Days Out', 'Two Days Out');
    Active := True;
  end;

  dxComponentPrinter1Link1.ReportTitle.Text := 'Shop Work Load : ' + DateToStr(Date);
  ExpandViewGroups(tvWorkLoad,0);
  SaveGridToRegistry(tvWorkLoad);
//    PCTCollapseAll1.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkload.gvMfgWOScorecardCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWorkload.gvMfgWOScorecardMfgPercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmWorkload.gvScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmWorkload.gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmWorkload.tvWorkLoadColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmWorkload.tvWorkLoadCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWorkload.tvWorkLoadDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
begin
  inherited;
  //  // default compare
  if VarType(V1) = varNull then begin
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

procedure TfrmWorkload.tvWorkLoadDataControllerGroupingChanged(
  Sender: TObject);
var
  I, GroupByCount: Integer;
begin
  inherited;
  GroupByCount := 0;
  for I := 0 to tvWorkLoad.ViewData.RowCount - 1 do
  if tvWorkLoad.ViewData.Rows[I] is TcxGridGroupRow then
    Inc(GroupByCount);

  if GroupByCount = 0 then
  begin

  end;
end;

procedure TfrmWorkload.tvWorkLoadEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
//  if AItem = tvWorkLoadPercentComplete then AAllow := True;

end;

procedure TfrmWorkload.tvWorkLoadFakePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sJobID, sTaskID, sOldValue, sNewValue, sCompletedQty, sBaseline, sSql, sDepartment, sWorkstation, sTaskType, sManufID : String;
  sSchedule: String;
begin
  inherited;
  //Set variables
  sJobID      := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadJobID.Index);
  sTaskID     := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadTask_ID.Index);
  sOldValue   := VarNullToZero(tvWorkLoad.DataController.DataSet.FieldValues['PercentComplete']);
  sDepartment := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadDepartment.Index);
  sWorkstation:= tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadTask_Group.Index);
  sTaskType   := VarNullToString(tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadTask_Type.Index));
  sManufID    := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadManufID.Index);
  sSchedule   := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadSchedule.Index);

  //prevent NULL
  if DisplayValue = '' then
  begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) then
  begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  sCompletedQty := DisplayValue * tvWorkLoad.DataController.DataSet.FieldValues['TotalQty'];

 //Get baseline
  with dmMfgQuantities.qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Baseline_UnitsPerHour FROM Manuf_Reference_Labor WHERE LaborID LIKE '''+sTaskID+''' ');
    Open;
    sBaseline := VarNullToZero(FieldValues['Baseline_UnitsPerHour']);
  end;

  sNewValue := sCompletedQty;

  //Post changes to ChangeLog
  sSql := 'INSERT INTO ChangeLog_MfgQuantities (JobID,LaborID,ManufID,Department,Task,Description,OldValue,NewValue,LoggedInBy,LoggedInDate,TaskCompleteDate,ProdBaseline,Schedule)';
  sSql := sSql + ' VALUES('''+sJobID+''', '''+sTaskID+''', '''+sManufID+''', '''+sDepartment+''','''+sWorkstation+''', '''+sTaskType+''', '''+sOldValue+''', '''+sNewValue+''', '''+gasBinder.UserID+''', '''+DateTimeToStr(Now)+''', '''+DateTimeToStr(Now)+''','''+sBaseline+''','''+sSchedule+''') ';
  dmMfgQuantities.ADOCommand1.CommandText := sSql;
  dmMfgQuantities.ADOCommand1.Execute;

    //UPDATE TASK QTY TABLE
//    sSql := 'UPDATE Manuf_Task_Quantities SET CompletedQty = '''+sCompletedQty+''', PercentComplete = '''+DisplayValue+''' WHERE ManufID = '''+sManufID+''' ';
    sSql :=
      'UPDATE Manuf_Task_Quantities SET '+
              ' CompletedQty     = '+QuotedStr(sCompletedQty)+
              ',PercentComplete  = '+QuotedStr(DisplayValue)+
              ',LastUpdatedBy    = '+QuotedStr(gasBinder.UserID)+
              ',LastUpdated_Date = '+QuotedStr(DateTimeToStr(Now))+
      ' WHERE ManufID = '+sManufID;

    dmMfgQuantities.ADOCommand1.CommandText := sSql;
    dmMfgQuantities.ADOCommand1.Execute;
end;

procedure TfrmWorkload.tvWorkLoadMfg_StartGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var DateVal: TDateTime;
    sDate, sAdd: ShortString;   iRecordID : Integer;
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
      sDate[3] := #0;
      sDate[4] := #0;
      sDate := Trim(sDate);
    end;
    AText:= IntToStr(MonthOf(DateVal)) + '/' + IntToStr(DayOf(DateVal)) {+ '/' + sDate};
  end;
end;

procedure TfrmWorkload.tvWorkLoadOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[tvWorkLoadWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[tvWorkLoadWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[tvWorkLoadWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[tvWorkLoadWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[tvWorkLoadWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[tvWorkLoadWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmWorkload.tvWorkLoadPercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sJobID, sTaskID, sOldValue, sNewValue, sCompletedQty, sBaseline, sSql, sDepartment, sWorkstation, sTaskType, sManufID : String;
begin
  inherited;
  //Set variables
  sJobID      := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadJobID.Index);
  sTaskID     := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadTask_ID.Index);
  sOldValue   := VarNullToZero(tvWorkLoad.DataController.DataSet.FieldValues['PercentComplete']);
  sDepartment := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadDepartment.Index);
  sWorkstation:= tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadTask_Group.Index);
  sTaskType   := VarNullToString(tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadTask_Type.Index));
  sManufID    := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadManufID.Index);

  //prevent NULL
  if DisplayValue = '' then
  begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) then
  begin
//    DisplayValue := '';
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  sCompletedQty := DisplayValue * tvWorkLoad.DataController.DataSet.FieldValues['TotalQty'];

 //Get baseline
  with dmMfgQuantities.qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Baseline_UnitsPerHour FROM Manuf_Reference_Labor WHERE LaborID LIKE '''+sTaskID+''' ');
    Open;
    sBaseline := VarNullToZero(FieldValues['Baseline_UnitsPerHour']);
  end;

  sNewValue := DisplayValue;

    //Post changes to ChangeLog
    sSql := 'INSERT INTO ChangeLog_MfgQuantities (JobID,LaborID,ManufID, Department,Task, Description,  OldValue,NewValue,LoggedInBy,LoggedInDate,TaskCompleteDate,ProdBaseline)';
    sSql := sSql + ' VALUES('''+sJobID+''', '''+sTaskID+''', '''+sManufID+''', '''+sDepartment+''','''+sWorkstation+''', '''+sTaskType+''', '''+sCompletedQty+''', '''+DisplayValue+''', '''+gasBinder.UserID+''', '''+DateTimeToStr(Now)+''', '''+DateTimeToStr(Now)+''','''+sBaseline+''') ';
    dmMfgQuantities.ADOCommand1.CommandText := sSql;
    dmMfgQuantities.ADOCommand1.Execute;

    //UPDATE TASK QTY TABLE
    sSql := 'UPDATE Manuf_Task_Quantities SET CompletedQty = '''+sCompletedQty+''', PercentComplete = '''+DisplayValue+''' WHERE ManufID = '''+sManufID+''' ';
    dmMfgQuantities.ADOCommand1.CommandText := sSql;
    dmMfgQuantities.ADOCommand1.Execute;

end;

procedure TfrmWorkload.tvWorkLoadProductivityPercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + ' %';

end;

procedure TfrmWorkload.tvWorkLoadScheduleStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  IsLate: TcxCustomGridTableItem;
begin
  inherited;
  IsLate := (Sender as TcxGridDBTableView).GetColumnByFieldName('IsTaskLate');

  if (IsLate <> nil) and
     (UpperCase(VarToStr(ARecord.Values[IsLate.Index])) = 'Y') then
    aStyle := dmMfgQuantities.styIsLate;
end;

function TfrmWorkload.VarNullToZero(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := '0'
  else
    Result := varValue;
end;

function TfrmWorkload.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;


procedure TfrmWorkload.PCTResetGrid1Click(Sender: TObject);
begin
  inherited;
  rgDateRange.ItemIndex := -1;
end;

procedure TfrmWorkload.RestoreAlternateToCaptions;
var
  i: integer;
begin
  for I := 0 to tvWorkLoad.ColumnCount -1 do
  begin
    tvWorkLoad.Columns[i].Caption := tvWorkLoad.Columns[i].AlternateCaption;
  end;
end;

procedure TfrmWorkload.rgDateRangeClick(Sender: TObject);
var
  ChosenItem : integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  ChosenItem := rgDateRange.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      //PULL DATA
        with dmMfgQuantities.qryWorkload do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT * FROM Mfg_Workload_NoCabs ORDER BY JobSchedule_Adj');
          Open;
          if RecordCount < 1 then
          begin
            MessageDlg('There are no available records to show at this time.', mtInformation, [mbOK], 0);
            exit;
          end;
        end;

      with tvWorkLoad.DataController.Filter do
      begin
          Clear;
          Root.BoolOperatorKind := fboAND;
          AddItem(Root,tvWorkLoadSchedule, foLike, '%Today', 'Today' );
          Active := True;
      end;
      PCTExpandAll1.Click;
      end;
    1:
      begin
      //PULL DATA
        with dmMfgQuantities.qryWorkload do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT * FROM Mfg_Workload_NoCabs ORDER BY JobSchedule_Adj');
          Open;
          if RecordCount < 1 then
          begin
            MessageDlg('There are no available records to show at this time.', mtInformation, [mbOK], 0);
            exit;
          end;
        end;
      with tvWorkLoad.DataController.Filter do
      begin
          Clear;
          Root.BoolOperatorKind := fboAND;
          AddItem(Root,tvWorkLoadSchedule, foLike, '%Tomorrow', 'Tomorrow' );
          Active := True;
      end;
      PCTExpandAll1.Click;
      end;
    2: // its a zero based array
      begin
      //PULL DATA
        with dmMfgQuantities.qryWorkload do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT * FROM Mfg_Workload_NoCabs WHERE RemainingQty > 0 ORDER BY JobSchedule_Adj');
          Open;
        end;
      with tvWorkLoad.DataController.Filter do
      begin
          Clear;
          Active := True;
      end;
      PCTExpandAll1.Click;
      end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkload.SaveCaptionsToAlternate;
var
  I: integer;
begin
  for I := 0 to tvWorkLoad.ColumnCount -1 do
  begin
    tvWorkLoad.Columns[i].AlternateCaption := tvWorkLoad.Columns[i].Caption;
  end;
end;

procedure TfrmWorkload.SetCaptionsToFieldNames;
var
  I: Integer;
begin
  for I := 0 to tvWorkLoad.ColumnCount -1 do
  begin
    tvWorkLoad.Columns[i].Caption := tvWorkLoad.Columns[i].DataBinding.FieldName;
  end;
end;

procedure TfrmWorkload.ToolBar1DblClick(Sender: TObject);
begin
  inherited;
  if bCaptions then
  begin
    SaveCaptionstoAlternate;
    SetCaptionsToFieldNames;
    bCaptions := False;
  end
  else
  begin
    RestoreAlternateToCaptions;
    bCaptions := True;
  end;
end;

end.
