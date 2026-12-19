unit ufrmLaborRates;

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
  cxGridPopupMenu, cxMemo, cxHint, cxButtonEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScreenTip, dxCustomHint, dxScrollbarAnnotations,
  dxPScxDBEditorLnks, dxPSTextLnk, System.UITypes, System.Types,
  cxImageComboBox, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmLaborRates = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGrid1: TcxGrid;
    gvLaborRates: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    gvLaborRatesID: TcxGridDBColumn;
    gvLaborRatesDept: TcxGridDBColumn;
    gvLaborRatesTask: TcxGridDBColumn;
    gvLaborRatesMinutesPerPiece: TcxGridDBColumn;
    gvLaborRatesPerHour: TcxGridDBColumn;
    gvLaborRatesLaborRateDate: TcxGridDBColumn;
    btnAddNewLaborRate: TToolButton;
    ToolButton6: TToolButton;
    cxTabControl1: TcxTabControl;
    gvEngLaborRates: TcxGridDBTableView;
    gvCustomLaborRates: TcxGridDBTableView;
    gvSHLaborRates: TcxGridDBTableView;
    gvFinishLaborRates: TcxGridDBTableView;
    gvFinishLaborRatesID: TcxGridDBColumn;
    gvFinishLaborRatesItem: TcxGridDBColumn;
    gvFinishLaborRatesUnfinished: TcxGridDBColumn;
    gvFinishLaborRatesClear: TcxGridDBColumn;
    gvFinishLaborRatesStain: TcxGridDBColumn;
    gvFinishLaborRatesStainGlaze: TcxGridDBColumn;
    gvFinishLaborRatesSpecialStain: TcxGridDBColumn;
    gvFinishLaborRatesPaint: TcxGridDBColumn;
    gvFinishLaborRatesPaintGlaze: TcxGridDBColumn;
    gvFinishLaborRatesSpecialPaint: TcxGridDBColumn;
    gvFinishLaborRatesLaborRateDate: TcxGridDBColumn;
    gvEngLaborRatesID: TcxGridDBColumn;
    gvEngLaborRatesDoorOrder_LaborRate: TcxGridDBColumn;
    gvEngLaborRatesJobPrep_LaborRate: TcxGridDBColumn;
    gvEngLaborRatesJobEng_LaborRate: TcxGridDBColumn;
    gvEngLaborRatesCheckOptimization_LaborRate: TcxGridDBColumn;
    gvEngLaborRatesJobReview_LaborRate: TcxGridDBColumn;
    gvEngLaborRatesLaborRate_Date: TcxGridDBColumn;
    gvCustomLaborRatesID: TcxGridDBColumn;
    gvCustomLaborRatesName: TcxGridDBColumn;
    gvCustomLaborRatesHoursPerPiece: TcxGridDBColumn;
    gvCustomLaborRatesLoggedInDate: TcxGridDBColumn;
    gvCustomLaborRatesProdBaseRate: TcxGridDBColumn;
    gvSHLaborRatesTypeID: TcxGridDBColumn;
    gvSHLaborRatesName: TcxGridDBColumn;
    gvSHLaborRatesLaborRate: TcxGridDBColumn;
    gvSHLaborRatesLoggedInDate: TcxGridDBColumn;
    gvSHLaborRatesLoggedInBy: TcxGridDBColumn;
    gvManufLaborRates: TcxGridDBTableView;
    gvManufLaborRatesLaborID: TcxGridDBColumn;
    gvManufLaborRatesDepartment: TcxGridDBColumn;
    gvManufLaborRatesTask_Group: TcxGridDBColumn;
    gvManufLaborRatesTask_Type: TcxGridDBColumn;
    gvManufLaborRatesTask_Time_MinsPerUnit: TcxGridDBColumn;
    gvManufLaborRatesTask_Time_UnitsPerHour: TcxGridDBColumn;
    gvManufLaborRatesBaseline_UnitsPerHour: TcxGridDBColumn;
    gvManufLaborRatesStartRange: TcxGridDBColumn;
    gvManufLaborRatesEndRange: TcxGridDBColumn;
    gvManufLaborRatesLateRange: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    gvManufLaborRatesSort_Dept: TcxGridDBColumn;
    gvManufLaborRatesSort_Task: TcxGridDBColumn;
    gvManufLaborRatesWorkCell: TcxGridDBColumn;
    gvManufLaborRatesJob_Quantity: TcxGridDBColumn;
    gvManufLaborRatesFinish_Quantity: TcxGridDBColumn;
    gvManufLaborRatesTask_Caption: TcxGridDBColumn;
    gvManufLaborRatesTask_Code: TcxGridDBColumn;
    gvManufLaborRatesTask_Split: TcxGridDBColumn;
    gvManufLaborRatesLaborRateDate: TcxGridDBColumn;
    gvManufLaborRatesConstruction_Type: TcxGridDBColumn;
    gvManufLaborRatesQuantity_ID: TcxGridDBColumn;
    gvManufLaborRatesFinish_Complete: TcxGridDBColumn;
    gvManufLaborRatesUnitType: TcxGridDBColumn;
    gvManufLaborRatesCompletedType: TcxGridDBColumn;
    JvMainMenu1: TJvMainMenu;
    mitmReports: TMenuItem;
    askChangeLogReport1: TMenuItem;
    gvManufLaborRatesWorkGroup: TcxGridDBColumn;
    gvManufLaborRatesCalc_Field: TcxGridDBColumn;
    gvManufLaborRatesCalc_Variable: TcxGridDBColumn;
    gvManufLaborRatesColumn: TcxGridDBColumn;
    gvManufLaborRatesCaption: TcxGridDBColumn;
    gvManufLaborRatesMaster_Schedule_ID: TcxGridDBColumn;
    gvManufLaborRatesActive: TcxGridDBColumn;
    gvManufLaborRatesLabor_Ref_Comment: TcxGridDBColumn;
    cxHintStyleController1: TcxHintStyleController;
    gvManufLaborRatesCritical: TcxGridDBColumn;
    gvManufLaborRatesPartCount: TcxGridDBColumn;
    pmShowParts: TPopupMenu;
    Parts1: TMenuItem;
    btnParts: TToolButton;
    ToolButton3: TToolButton;
    btnBridge: TToolButton;
    gvManufLaborRatesTaskDepartmentID: TcxGridDBColumn;
    gvManufLaborRatesProdDeptPercent: TcxGridDBColumn;
    ToolButton7: TToolButton;
    btnNewLaborRate: TToolButton;
    ToolButton8: TToolButton;
    btnEditLaborRate: TToolButton;
    cxLookAndFeelController1: TcxLookAndFeelController;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAddNewLaborRateClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvManufLaborRatesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure gvManufLaborRatesDblClick(Sender: TObject);
    procedure askChangeLogReport1Click(Sender: TObject);
    procedure gvManufLaborRatesColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvManufLaborRatesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvManufLaborRatesMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure Parts1Click(Sender: TObject);
    procedure pmShowPartsPopup(Sender: TObject);
    procedure btnPartsClick(Sender: TObject);
    procedure btnBridgeClick(Sender: TObject);
    procedure btnNewLaborRateClick(Sender: TObject);
    procedure gvManufLaborRatesCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnEditLaborRateClick(Sender: TObject);
    procedure gvManufLaborRatesMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    sLaborID,sSortDept,sSortTask,sWorkCell,sDepartment,sTaskGroup,sTaskType,sTTUnit,
    sTTHour,sBLHour,sStartRange,sEndRange,sLateRange,sJobQty,sFinishQty,sTaskCaption,
    sTaskCode, sTaskSplit,sConstType,sQtyID,sFinishComplete,sUnitType,sCompletedType,
    sWorkgroup, sSchedField, sSchedVar, sMasterScheduleID, sTaskDepartmentID : String;
    sActive, sCritical: String;
  end;

var
  frmLaborRates: TfrmLaborRates;

implementation

uses
  udmMfgQuantities, ufrmMfgQuantities, ufrmAddNewLaborRate, ufrmLaborChangeLog,
  ufrmLaborChangeLogReport, ufrmTaskParts, ufrmParts, ufrmPartsTasksBridge,
  ufrmLaborReference, ugasBinder;

{$R *.dfm}

procedure TfrmLaborRates.askChangeLogReport1Click(Sender: TObject);
begin
  Screen.cursor := crSQLWait;
  try
  if frmLaborChangeLogReport = nil then
   Application.CreateForm(TfrmLaborChangeLogReport, frmLaborChangeLogReport);
   frmLaborChangeLogReport.ShowModal;
  finally
  FreeAndNil(frmLaborChangeLogReport);
  end;
  Screen.cursor := crDefault;
end;

procedure TfrmLaborRates.btnAddNewLaborRateClick(Sender: TObject);
begin
  screen.cursor := crSQLWait;
  try
    if frmAddNewLaborRate = nil then
       Application.CreateForm(TfrmAddNewLaborRate, frmAddNewLaborRate);
    frmAddNewLaborRate.ShowModal;
  finally
    FreeAndNil(frmAddNewLaborRate);
    PCTRefreshButton1.Click;
  end;
  Screen.cursor := crDefault;
end;

procedure TfrmLaborRates.btnBridgeClick(Sender: TObject);
begin
  try
    if frmPartsTasksBridge = nil then
      Application.CreateForm(TfrmPartsTasksBridge, frmPartsTasksBridge);

      frmPartsTasksBridge.ShowModal;
  finally
    FreeAndNil(frmPartsTasksBridge);
 end;
end;

procedure TfrmLaborRates.btnEditLaborRateClick(Sender: TObject);
var
  frmLaborReference: TfrmLaborReference;
  iRecordID : integer;
begin
  Screen.Cursor := crSQLWait;
  if gvManufLaborRates.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := gvManufLaborRates.Controller.SelectedRecords[0].RecordIndex;
  sLaborID := gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesLaborID.Index);

  frmLaborReference := TfrmLaborReference.Create(Self);
  try
    frmLaborReference.LaborID := StrToIntDef(sLaborID,0);
    frmLaborReference.ShowModal;
  finally
    frmLaborReference.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLaborRates.btnExcelClick(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmLaborRates.btnNewLaborRateClick(Sender: TObject);
var
  frmLaborReference: TfrmLaborReference;
begin
  Screen.Cursor := crSQLWait;
  frmLaborReference := TfrmLaborReference.Create(Self);
  try
    frmLaborReference.LaborID := -1;
    frmLaborReference.ShowModal;
  finally
    frmLaborReference.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLaborRates.btnPartsClick(Sender: TObject);
var
  frmParts: TfrmParts;
begin
  Screen.Cursor := crSQLWait;
  frmParts := TfrmParts.Create(Self);
  try
    frmParts.ShowModal;
  finally
    frmParts.Release;
   end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLaborRates.cxTabControl1Change(Sender: TObject);
begin
  if cxTabControl1.TabIndex = 0 then
  begin
    cxGrid1Level1.GridView := gvManufLaborRates;
    with dmMfgQuantities.qryManufLabor do
    begin
      Close;
      sql.Clear;
      sql.Add
      (
      'SELECT *, TD.TaskDepartment+ '' - ''+ CAST((TD.ProductivityPercent * 100) AS VARCHAR(10))+''%'' AS ProdDeptPercent '+
      'FROM Manuf_Reference_Labor MRL '+
      '	LEFT OUTER JOIN Manuf_Master_Schedule_Columns MSC ON MSC.Master_Schedule_ID = MRL.Master_Schedule_ID '+
      '	LEFT OUTER JOIN Manuf_Task_Department TD ON TD.TaskDepartmentID =  MRL.TaskDepartmentID '+
      '	LEFT OUTER JOIN '+
      '	(SELECT T.LaborID, COUNT(DISTINCT PT.PartID) AS PartCount '+
      '	 FROM _vMfgTasks T '+
      '		LEFT OUTER JOIN _vMfgPartsTasks PT ON PT.LaborID = T.LaborID '+
      '	 GROUP BY T.LaborID) PC ON PC.LaborID = MRL.LaborID '+
      'ORDER BY Sort_Dept, Sort_Task '
      );
      Open;
    end;
  end;
end;

procedure TfrmLaborRates.FormCreate(Sender: TObject);
begin
  WindowState := wsMaximized;
end;

procedure TfrmLaborRates.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;
  cxTabControl1Change(Self);
end;

procedure TfrmLaborRates.gvManufLaborRatesCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
begin
  if gvManufLaborRates.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := gvManufLaborRates.Controller.SelectedRecords[0].RecordIndex;
  sLaborID := gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesLaborID.Index);
end;

procedure TfrmLaborRates.gvManufLaborRatesColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmLaborRates.gvManufLaborRatesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLaborRates.gvManufLaborRatesDblClick(Sender: TObject);
var
  iRecordID, iLaborID : Integer;
  frmLaborChangeLog : TfrmLaborChangeLog;
begin
  Screen.Cursor := crSQLWait;
  if gvManufLaborRates.Controller.SelectedRecordCount < 1 then exit;

  iRecordID   := gvManufLaborRates.Controller.SelectedRecords[0].RecordIndex;
  iLaborID    := StrToIntDef(VarToStr(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesLaborID.Index)),0);

//  sSortDept   := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesSort_Dept.Index));
//  sSortTask   := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesSort_Task.Index));
//  sWorkCell   := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesWorkCell.Index));
//  sDepartment := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesDepartment.Index));
//  sTaskGroup  := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesTask_Group.Index));
//  sTaskType   := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesTask_Type.Index));
//  sTTUnit     := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesTask_Time_MinsPerUnit.Index));
//  sTTHour     := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesTask_Time_UnitsPerHour.Index));
//  sBLHour     := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesBaseline_UnitsPerHour.Index));
//  sStartRange := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesStartRange.Index));
//  sEndRange   := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesEndRange.Index));
//  sLateRange  := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesLateRange.Index));
//  sJobQty     := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesJob_Quantity.Index));
//  sFinishQty  := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesFinish_Quantity.Index));
//  sTaskCaption:= frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesTask_Caption.Index));
//  sTaskCode   := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesTask_Code.Index));
//  sTaskSplit  := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesTask_Split.Index));
//  sConstType  := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesConstruction_Type.Index));
//  sQtyID      := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesQuantity_ID.Index));
//  sFinishComplete   := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesFinish_Complete.Index));
//  sUnitType         := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesUnitType.Index));
//  sCompletedType    := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesCompletedType.Index));
//  sWorkgroup        := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesWorkGroup.Index));
//  sSchedField       := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesCalc_Field.Index));
//  sSchedVar         := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesCalc_Variable.Index));
//  sMasterScheduleID := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesMaster_Schedule_ID.Index));
//  sTaskDepartmentID := frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesTaskDepartmentID.Index));
//
//  if frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesCritical.Index)) = 'False' then
//    sCritical := '0';
//  if frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesCritical.Index)) = 'True' then
//    sCritical := '1';
//  if frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesActive.Index)) = 'False' then
//    sActive := '0';
//  if frmMfgQuantities.VarNullToString(gvManufLaborRates.DataController.GetValue(iRecordID, gvManufLaborRatesActive.Index)) = 'True' then
//    sActive := '1';
//
  frmLaborChangeLog := TfrmLaborChangeLog.Create(Self);
  try
//    frmLaborChangeLog.LaborID  := self.sLaborID;
//    frmLaborChangeLog.sSortDept  := self.sSortDept;
//    frmLaborChangeLog.sSortTask  := self.sSortTask;
//    frmLaborChangeLog.sWorkCell  := self.sWorkCell;
//    frmLaborChangeLog.sDepartment  := self.sDepartment;
//    frmLaborChangeLog.sTaskGroup  := self.sTaskGroup;
//    frmLaborChangeLog.sTaskType  := self.sTaskType;
//    frmLaborChangeLog.sTTUnit  := self.sTTUnit;
//    frmLaborChangeLog.sTTHour  := self.sTTHour;
//    frmLaborChangeLog.sBLHour  := self.sBLHour;
//    frmLaborChangeLog.sStartRange  := self.sStartRange;
//    frmLaborChangeLog.sEndRange  := self.sEndRange;
//    frmLaborChangeLog.sLateRange  := self.sLateRange;
//    frmLaborChangeLog.sJobQty  := self.sJobQty;
//    frmLaborChangeLog.sFinishQty  := self.sFinishQty;
//    frmLaborChangeLog.sTaskCaption  := self.sTaskCaption;
//    frmLaborChangeLog.sTaskCode  := self.sTaskCode;
//    frmLaborChangeLog.sTaskSplit  := self.sTaskSplit;
//    frmLaborChangeLog.sConstType  := self.sConstType;
//    frmLaborChangeLog.sQtyID  := self.sQtyID;
//    frmLaborChangeLog.sFinishComplete  := self.sFinishComplete;
//    frmLaborChangeLog.sUnitType  := self.sUnitType;
//    frmLaborChangeLog.sCompletedType  := self.sCompletedType;
//    frmLaborChangeLog.sWorkgroup  := self.sWorkgroup;
//    frmLaborChangeLog.sSchedField   := self.sSchedField;
//    frmLaborChangeLog.sSchedVar     := self.sSchedVar;
//    frmLaborChangeLog.sMasterScheduleID := self.sMasterScheduleID;
//    frmLaborChangeLog.sCritical := self.sCritical;
//    frmLaborChangeLog.sActive := self.sActive;
//    frmLaborChangeLog.sSchedField := self.sSchedField;
//    frmLaborChangeLog.sSchedVar := self.sSchedVar;
//    frmLaborChangeLog.sTaskDepartmentID := self.sTaskDepartmentID;

    frmLaborChangeLog.LaborID  := iLaborID;
    frmLaborChangeLog.UserID  := gasBinder.UserID;
    frmLaborChangeLog.ShowModal;
  finally
    frmLaborChangeLog.Release;
    PCTRefreshButton1.Click;
    PCTExpandAll1.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmLaborRates.gvManufLaborRatesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmLaborRates.gvManufLaborRatesMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  AHitTest : TcxCustomGridHitTest;
  Site: TcxGridSite;
  APoint: TPoint;
begin
  if (Button = mbRight) then
  begin
    Site := Sender as TcxGridSite;
    AHitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if AHitTest is TcxGridRecordCellHitTest then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      pmShowParts.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmLaborRates.gvManufLaborRatesMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var
  AHitTest: TcxCustomGridHitTest;
  AHint: string;
  AColumn: TcxGridColumn;
begin
  if not Assigned(Sender) then exit;
  if not (Sender is TcxGridSite) then exit;

  //determine the current mouse position
  AHitTest := TcxGridSite(Sender).ViewInfo.GetHitTest(X, Y);

  //hide displayed hint if mouse is not over a grid header
  if AHitTest.HitTestCode <> htColumnHeader then
  begin
    TcxCustomHintStyleController(cxHintStyleController1).HideHint;
    Exit;
  end;

  if AHitTest.HitTestCode = htColumnHeader then
  with TcxGridColumnHeaderHitTest(AHitTest) do
  begin
    {check the current column over which the mouse is placed}
    AColumn := Column;
    if TcxGridDBColumn(AColumn).DataBinding.FieldName = 'SupplyNeeded' then
    begin
      AHint := 'Projected next 6 months sales'
       +#13#10+'based on previous 12 months'
       +#13#10+'average monthly sales';
      with gvManufLaborRates.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
    if TcxGridDBColumn(AColumn).DataBinding.FieldName = 'Job_Quantity' then
    begin
      AHint :=  'Manuf_Job_Quantities uses this column'
        +#13#10+'to create tasks';
      with gvManufLaborRates.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
      cxHintStyleController1.HideHint;
  end;
end;

procedure TfrmLaborRates.Parts1Click(Sender: TObject);
var
  i: integer;
  LaborID: String;
begin
  Screen.Cursor := crSQLWait;
    for i := 0 to gvManufLaborRates.ViewData.RecordCount -1 do
    begin
      if gvManufLaborRates.ViewData.Records[i].Selected then
      begin
        LaborID := gvManufLaborRates.DataController.Values[gvManufLaborRates.ViewData.Records[i].RecordIndex,0];
        if StrToIntDef(LaborID,0) <> 0 then
        begin
          try
            if frmTaskPartsForm = nil then
            begin
              Application.CreateForm(TfrmTaskPartsForm, frmTaskPartsForm);
              frmTaskPartsForm.LaborID := StrToInt(LaborID);
              frmTaskPartsForm.ShowModal;
            end;
          finally
            FreeAndNil(frmTaskPartsForm);
          end;
        end
        else
          MessageDlg('No Parts to Show', mtInformation, [mbOK], 0);
      end;
    end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLaborRates.pmShowPartsPopup(Sender: TObject);
begin
  Parts1.Enabled := dmMfgQuantities.qryManufLabor.FieldByName('PartCount').AsInteger > 0;
end;

procedure TfrmLaborRates.Format2DigitYear(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
var
  DateVal: TDateTime;
  sDate: String;
begin
  if Pos(':',AText) > 0 then
  begin
    AText := Copy(AText, Pos(':',AText)+1, Length(AText));
    Trim(AText);
  end;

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

end.
