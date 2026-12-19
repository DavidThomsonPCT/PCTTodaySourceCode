unit ufrmLaborChangeLogReport;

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
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmLaborChangeLogReport = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdReport: TcxGrid;
    lvReport: TcxGridLevel;
    tvReport: TcxGridDBTableView;
    tvReportDepartment: TcxGridDBColumn;
    tvReportTask_Group: TcxGridDBColumn;
    tvReportTask_Type: TcxGridDBColumn;
    tvReportTask_Time_MinsPerUnit: TcxGridDBColumn;
    tvReportTask_Time_UnitsPerHour: TcxGridDBColumn;
    tvReportBaseline_UnitsPerHour: TcxGridDBColumn;
    tvReportStartRange: TcxGridDBColumn;
    tvReportEndRange: TcxGridDBColumn;
    tvReportLateRange: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    tvReportSort_Dept: TcxGridDBColumn;
    tvReportSort_Task: TcxGridDBColumn;
    tvReportWorkCell: TcxGridDBColumn;
    tvReportJob_Quantity: TcxGridDBColumn;
    tvReportFinish_Quantity: TcxGridDBColumn;
    tvReportTask_Caption: TcxGridDBColumn;
    tvReportTask_Code: TcxGridDBColumn;
    tvReportTask_Split: TcxGridDBColumn;
    tvReportConstruction_Type: TcxGridDBColumn;
    tvReportQuantity_ID: TcxGridDBColumn;
    tvReportFinish_Complete: TcxGridDBColumn;
    tvReportUnitType: TcxGridDBColumn;
    tvReportCompletedType: TcxGridDBColumn;
    tvReportID: TcxGridDBColumn;
    tvReportLast_Changed_By: TcxGridDBColumn;
    tvReportLast_Changed_Date: TcxGridDBColumn;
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
    tvReportWorkGroup: TcxGridDBColumn;
    tvReportComments: TcxGridDBColumn;
    tvReportLaborID: TcxGridDBColumn;
    tvReportMaster_Schedule_ID: TcxGridDBColumn;
    qryReport: TFDQuery;
    dsReport: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReportCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvReportColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvReportEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelClick(Sender: TObject);
    procedure gvManufLaborRatesLogSort_DeptPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvManufLaborRatesLogSort_TaskPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvManufLaborRatesLogWorkCellPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvManufLaborRatesLogTask_GroupPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvManufLaborRatesLogTask_TypePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvManufLaborRatesLogTask_Time_MinsPerUnitPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvManufLaborRatesLogTask_Time_UnitsPerHourPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvManufLaborRatesLogStartRangePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvManufLaborRatesLogFinish_QuantityPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvManufLaborRatesLogTask_CaptionPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvManufLaborRatesLogTask_CodePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvManufLaborRatesLogTask_SplitPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvManufLaborRatesLogFinish_CompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvManufLaborRatesLogUnitTypePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cxTabControl1Change(Sender: TObject);
    procedure tvReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvReportCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure btnDateRangeClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
        YearBeginning, YearEnding: TDateTime;
    sLaborID,sSortDept,sSortTask,sWorkCell,sDepartment,sTaskGroup,sTaskType,sTTUnit,sTTHour,sBLHour,sStartRange,sEndRange,sLateRange,sJobQty,sFinishQty,sTaskCaption, sTaskCode,
    sTaskSplit,sConstType,sQtyID,sFinishComplete,sUnitType,sCompletedType : String;
  end;

var
  frmLaborChangeLogReport: TfrmLaborChangeLogReport;
const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation

uses udmLaborChangeLogReport, uGasBinder, uGridOperations, ufrmDateRange;

{$R *.dfm}

procedure TfrmLaborChangeLogReport.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmLaborChangeLogReport.qryManufLaborLog.Cancel;
end;

procedure TfrmLaborChangeLogReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;

end;

procedure TfrmLaborChangeLogReport.FormShow(Sender: TObject);
var
  sToday, sSql1 : String;
begin
  inherited;

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  sToday := DateToStr(Now);
  cxTabControl1Change(self);
end;

procedure TfrmLaborChangeLogReport.tvReportCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmLaborChangeLogReport.tvReportColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmLaborChangeLogReport.tvReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvReport.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByYear) then begin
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
function TfrmLaborChangeLogReport.GetDateQuarterValue(ADate: TDateTime): String;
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
function TfrmLaborChangeLogReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
function TfrmLaborChangeLogReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

// return a dates ending quarter date
function TfrmLaborChangeLogReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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


procedure TfrmLaborChangeLogReport.tvReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
//  T,V: TDateTime;
begin
  inherited;

    //group by week
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
//    DecodeDate(V1, AYear, AMonth1, ADay);
//    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare := VarCompare(StartDateOfQuarter(V1{, True}), StartDateOfQuarter(V2{, True}));

  end
  //group by year
  else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

procedure TfrmLaborChangeLogReport.tvReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmLaborChangeLogReport.tvReportEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmLaborChangeLogReport.gvManufLaborRatesLogFinish_CompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sFinishComplete := DisplayValue;
end;

procedure TfrmLaborChangeLogReport.gvManufLaborRatesLogFinish_QuantityPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sFinishQty := DisplayValue;
end;

procedure TfrmLaborChangeLogReport.gvManufLaborRatesLogSort_DeptPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sSortDept := DisplayValue;
end;

procedure TfrmLaborChangeLogReport.gvManufLaborRatesLogSort_TaskPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sSortTask := DisplayValue;
end;

procedure TfrmLaborChangeLogReport.gvManufLaborRatesLogStartRangePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sStartRange := DisplayValue;
end;

procedure TfrmLaborChangeLogReport.gvManufLaborRatesLogTask_CaptionPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sTaskCaption := DisplayValue;
end;

procedure TfrmLaborChangeLogReport.gvManufLaborRatesLogTask_CodePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sTaskCode := DisplayValue;
end;

procedure TfrmLaborChangeLogReport.gvManufLaborRatesLogTask_GroupPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sTaskGroup := DisplayValue;
end;

procedure TfrmLaborChangeLogReport.gvManufLaborRatesLogTask_SplitPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sTaskSplit := DisplayValue;
end;

procedure TfrmLaborChangeLogReport.gvManufLaborRatesLogTask_Time_MinsPerUnitPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sTTUnit := DisplayValue;
end;

procedure TfrmLaborChangeLogReport.gvManufLaborRatesLogTask_Time_UnitsPerHourPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sTTHour := DisplayValue;
end;

procedure TfrmLaborChangeLogReport.gvManufLaborRatesLogTask_TypePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sTaskType := DisplayValue;
end;

procedure TfrmLaborChangeLogReport.gvManufLaborRatesLogUnitTypePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sUnitType := DisplayValue;
end;

procedure TfrmLaborChangeLogReport.gvManufLaborRatesLogWorkCellPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sWorkCell := DisplayValue;
end;

procedure TfrmLaborChangeLogReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    with frmDateRange do begin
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
    FreeAndNil(frmDateRange);
    cxTabControl1Change(self);
  end;
end;

procedure TfrmLaborChangeLogReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSql: String;
begin
  inherited;
  try
    btnDateRange.Enabled:= False;
    tvReportLast_Changed_Date.GroupIndex := 0;
    screen.Cursor:= crSQLWait;

     //GROUPS--------------------------------------------------------------
      // group by week
      if cxTabControl1.TabIndex = 0 then begin
        tvReportLast_Changed_Date.Tag := 0;
        tvReportLast_Changed_Date.DateTimeGrouping := dtgbyDate;
      end;
      // group by week
      if cxTabControl1.TabIndex = 1 then begin
        tvReportLast_Changed_Date.Tag := 0;
        tvReportLast_Changed_Date.DateTimeGrouping := dtgbyDate;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        btnDateRange.Enabled:= True;
        tvReportLast_Changed_Date.Tag := cGroupByWeek;
        tvReportLast_Changed_Date.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by month
      if cxTabControl1.TabIndex = 3 then begin
        btnDateRange.Enabled:= True;
        tvReportLast_Changed_Date.Tag := cGroupByMonth;
        tvReportLast_Changed_Date.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by quarter
      if cxTabControl1.TabIndex = 4 then begin
        btnDateRange.Enabled:= True;
        tvReportLast_Changed_Date.Tag := cGroupByQuarter;
        tvReportLast_Changed_Date.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by quarteryear
      if cxTabControl1.TabIndex = 5 then begin
        btnDateRange.Enabled:= True;
        tvReportLast_Changed_Date.Tag := cGroupByYear;
        tvReportLast_Changed_Date.DateTimeGrouping := dtgByDateAndTime;
      end;

   //QUERIES------------------------------------------------------------------------
    with qryReport do
    begin
        Close;
        SQL.Clear;
        sSQL := 'SELECT * FROM ChangeLog_Manuf_Reference_Labor ';// WHERE woclass = ''DP'' ';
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
          sSql := sSql + 'WHERE (Last_Changed_Date > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Last_Changed_Date <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          SaveGridToRegistry(tvReport);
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
          sSql := sSql + 'WHERE (Last_Changed_Date > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Last_Changed_Date <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          SaveGridToRegistry(tvReport);
          PCTExpandAll1.Click;
        end
        //other views
        else begin
          sSql := sSql + 'WHERE (Last_Changed_Date > ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Last_Changed_Date <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          SaveGridToRegistry(tvReport);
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

procedure TfrmLaborChangeLogReport.Format2DigitYear(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
var DateVal: TDateTime;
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
