unit ufrmPartsTasksBridge;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ToolWin, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxButtonEdit, cxCurrencyEdit, cxDBLookupComboBox, cxCheckBox, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon, Midaslib,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, StdCtrls, Buttons, ActnList,
  DBClient, Provider, ADODB, cxPC, cxGridExportLink, cxLookAndFeelPainters,
  cxButtons, cxCalendar, cxMemo, cxDBEdit, cxContainer, cxLabel, cxBlobEdit,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxLookAndFeels, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.Actions,
  dxScrollbarAnnotations, dxPScxDBEditorLnks, dxPSTextLnk, dxPSContainerLnk,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, System.UITypes, dxUIAClasses;

type
  TfrmPartsTasksBridge = class(TPCTSecureForm)
    qryParts: TADODataSet;
    dsParts: TDataSource;
    datPartsTasks: TADODataSet;
    dspPartsTasks: TDataSetProvider;
    cdsPartsTasks: TClientDataSet;
    dsPartsTasks: TDataSource;
    qryPartsTasksParts: TADODataSet;
    dsPartsTasksParts: TDataSource;
    qryPartsTasksTasks: TADODataSet;
    dsPartsTasksTasks: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryTasks: TADODataSet;
    dsTasks: TDataSource;
    dxPartsTasks: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    pnlMain: TPanel;
    pcPartstasks: TcxPageControl;
    tsMaintenance: TcxTabSheet;
    tsView: TcxTabSheet;
    pnlMaintenance: TPanel;
    splLeft: TSplitter;
    splRight: TSplitter;
    pnlParts: TPanel;
    pnlPartsSearch: TPanel;
    Label1: TLabel;
    btnClearPartSearch: TSpeedButton;
    edtPartSearch: TEdit;
    grdParts: TcxGrid;
    tvParts: TcxGridDBTableView;
    tvPartsConstructionTypeID: TcxGridDBColumn;
    tvPartsConstructionType: TcxGridDBColumn;
    tvPartsPartID: TcxGridDBColumn;
    tvPartsPartType: TcxGridDBColumn;
    tvPartsPart: TcxGridDBColumn;
    tvPartsPartTypeID: TcxGridDBColumn;
    tvPartsTasks: TcxGridDBColumn;
    tvPartsSelect: TcxGridDBColumn;
    tvPartsActive: TcxGridDBColumn;
    lvParts: TcxGridLevel;
    pnlPartsTasks: TPanel;
    grdPartsandTasks: TcxGrid;
    tvPartsandTasks: TcxGridDBTableView;
    tvPartsandTasksPartID_ID: TcxGridDBColumn;
    tvPartsandTasksLaborID_ID: TcxGridDBColumn;
    tvPartsandTasksPartsTasksID: TcxGridDBColumn;
    tvPartsandTasksPartID: TcxGridDBColumn;
    tvPartsandTasksLaborID: TcxGridDBColumn;
    tvPartsandTasksMultiplier: TcxGridDBColumn;
    tvPartsandTasksActive: TcxGridDBColumn;
    lvPartsandTasks: TcxGridLevel;
    tbSaveCancel: TToolBar;
    tbSepLeft: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    tbSepRight: TToolButton;
    pnlTasks: TPanel;
    pnlTasksSearch: TPanel;
    Label2: TLabel;
    btnClearTaskSearch: TSpeedButton;
    edtTaskTypeSearch: TEdit;
    grdTasks: TcxGrid;
    tvTasks: TcxGridDBTableView;
    tvTasksAssign: TcxGridDBColumn;
    tvTasksLaborID: TcxGridDBColumn;
    tvTasksTask_Type: TcxGridDBColumn;
    tvTasksJob_Quantity: TcxGridDBColumn;
    tvTasksSort_Dept: TcxGridDBColumn;
    tvTasksDepartment: TcxGridDBColumn;
    tvTasksConstruction_Type: TcxGridDBColumn;
    tvTasksWorkStation: TcxGridDBColumn;
    tvTasksTask_Code: TcxGridDBColumn;
    tvTasksWorkCell: TcxGridDBColumn;
    tvTasksTask_Group: TcxGridDBColumn;
    tvTasksBaseline_UnitsPerHour: TcxGridDBColumn;
    lvTasks: TcxGridLevel;
    qryPartsTasks: TADODataSet;
    dsqryPartsTasks: TDataSource;
    tvView: TcxGridDBTableView;
    lvView: TcxGridLevel;
    grdView: TcxGrid;
    tvViewPartsTasksID: TcxGridDBColumn;
    tvViewPartID: TcxGridDBColumn;
    tvViewLaborID: TcxGridDBColumn;
    tvViewMultiplier: TcxGridDBColumn;
    tvViewConstructionType: TcxGridDBColumn;
    tvViewPart: TcxGridDBColumn;
    tvViewSort_Dept: TcxGridDBColumn;
    tvViewDepartment: TcxGridDBColumn;
    tvViewWorkCell: TcxGridDBColumn;
    tvViewWorkstation: TcxGridDBColumn;
    tvViewTask_Type: TcxGridDBColumn;
    tvViewPartsTasksActive: TcxGridDBColumn;
    tvViewPartActive: TcxGridDBColumn;
    tvViewTaskActive: TcxGridDBColumn;
    tvViewCritical: TcxGridDBColumn;
    tbSepMiddle: TToolButton;
    tvTasksActive: TcxGridDBColumn;
    tvViewConstructionTypeID: TcxGridDBColumn;
    tvViewPartTypeID: TcxGridDBColumn;
    tvViewPartType: TcxGridDBColumn;
    tvViewDisplaySequence: TcxGridDBColumn;
    tvPartsFinishTypeID: TcxGridDBColumn;
    tvPartsFinishType: TcxGridDBColumn;
    tsPartsTasks: TcxTabSheet;
    tsTaskParts: TcxTabSheet;
    tvPT: TcxGridDBTableView;
    lvPT: TcxGridLevel;
    grdPT: TcxGrid;
    qryTasksPartsCount: TADODataSet;
    qryPartsTasksCount: TADODataSet;
    dsPartsTasksCount: TDataSource;
    dsTasksPartsCount: TDataSource;
    tvPTConstructionTypeID: TcxGridDBColumn;
    tvPTConstructionType: TcxGridDBColumn;
    tvPTPartID: TcxGridDBColumn;
    tvPTPart: TcxGridDBColumn;
    tvPTPartTypeID: TcxGridDBColumn;
    tvPTPartType: TcxGridDBColumn;
    tvPTDisplaySequence: TcxGridDBColumn;
    tvPTActive: TcxGridDBColumn;
    tvPTCalculated: TcxGridDBColumn;
    tvPTMaxValue: TcxGridDBColumn;
    tvPTFinishTypeID: TcxGridDBColumn;
    tvPTFinishType: TcxGridDBColumn;
    tvPTTasksCount: TcxGridDBColumn;
    tvTP: TcxGridDBTableView;
    lvTP: TcxGridLevel;
    grdTP: TcxGrid;
    tvTPLaborID: TcxGridDBColumn;
    tvTPTask_Type: TcxGridDBColumn;
    tvTPJob_Quantity: TcxGridDBColumn;
    tvTPSort_Dept: TcxGridDBColumn;
    tvTPDepartment: TcxGridDBColumn;
    tvTPConstruction_Type: TcxGridDBColumn;
    tvTPWorkStation: TcxGridDBColumn;
    tvTPTask_Code: TcxGridDBColumn;
    tvTPWorkCell: TcxGridDBColumn;
    tvTPTask_Group: TcxGridDBColumn;
    tvTPBaseline_UnitsPerHour: TcxGridDBColumn;
    tvTPActive: TcxGridDBColumn;
    tvTPCritical: TcxGridDBColumn;
    tvTPProductivity: TcxGridDBColumn;
    tvTPPartsCount: TcxGridDBColumn;
    tvPTCalcParts: TcxGridDBColumn;
    tvViewIsCalculated: TcxGridDBColumn;
    tvPTJobCount: TcxGridDBColumn;
    tvPTLatestMfgStartDate: TcxGridDBColumn;
    Splitter1: TSplitter;
    pnlBridgeComments: TPanel;
    cxLabel1: TcxLabel;
    tsBridge: TcxTabSheet;
    tvBridge: TcxGridDBTableView;
    lvBridge: TcxGridLevel;
    grdBridge: TcxGrid;
    qryBridge: TADODataSet;
    dsBridge: TDataSource;
    tvBridgePartsTasksID: TcxGridDBColumn;
    tvBridgePartID: TcxGridDBColumn;
    tvBridgeLaborID: TcxGridDBColumn;
    tvBridgeActive: TcxGridDBColumn;
    tvBridgeComments: TcxGridDBColumn;
    tvBridgeConstructionTypeID: TcxGridDBColumn;
    tvBridgeConstructionType: TcxGridDBColumn;
    tvBridgePart: TcxGridDBColumn;
    tvBridgePartTypeID: TcxGridDBColumn;
    tvBridgePartType: TcxGridDBColumn;
    tvBridgeDisplaySequence: TcxGridDBColumn;
    tvBridgePartActive: TcxGridDBColumn;
    tvBridgeMaxValue: TcxGridDBColumn;
    tvBridgeFinishTypeID: TcxGridDBColumn;
    tvBridgeFinishType: TcxGridDBColumn;
    tvBridgePartCategoryID: TcxGridDBColumn;
    tvBridgeCategory: TcxGridDBColumn;
    tvBridgeTask_Type: TcxGridDBColumn;
    tvBridgeJob_Quantity: TcxGridDBColumn;
    tvBridgeDepartment: TcxGridDBColumn;
    tvBridgeConstruction_Type: TcxGridDBColumn;
    tvBridgeWorkStation: TcxGridDBColumn;
    tvBridgeTask_Code: TcxGridDBColumn;
    tvBridgeWorkCell: TcxGridDBColumn;
    tvBridgeTask_Group: TcxGridDBColumn;
    tvBridgeBaseline_UnitsPerHour: TcxGridDBColumn;
    tvBridgeTaskActive: TcxGridDBColumn;
    tvBridgeCritical: TcxGridDBColumn;
    tvBridgeMaster_Schedule_ID: TcxGridDBColumn;
    tvBridgeTaskDepartmentID: TcxGridDBColumn;
    tvBridgeSort_Dept: TcxGridDBColumn;
    tvBridgeStartRange: TcxGridDBColumn;
    tvBridgeCalc_Field: TcxGridDBColumn;
    tvBridgeCalc_Variable: TcxGridDBColumn;
    tvBridgeTaskDepartment: TcxGridDBColumn;
    tvBridgeProductivityPercent: TcxGridDBColumn;
    tvBridgeSortSequence: TcxGridDBColumn;
    tvBridgeSortDepartment: TcxGridDBColumn;
    tvBridgeColumn: TcxGridDBColumn;
    tvBridgeCaption: TcxGridDBColumn;
    tvBridgeCaptionStartRange: TcxGridDBColumn;
    tvBridgeDaily_Start_Range_Adj: TcxGridDBColumn;
    tvBridgeShop_Hours: TcxGridDBColumn;
    tvBridgeRunning_Late_Adj: TcxGridDBColumn;
    tvBridgeCalculated_1: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    OpenDialog1: TOpenDialog;
    edtComments: TcxDBMemo;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvViewStartRange: TcxGridDBColumn;
    dxMaintenance: TdxComponentPrinter;
    dxMaintenanceLink1: TdxCustomContainerReportLink;
    dxView: TdxComponentPrinter;
    dxViewLink1: TdxGridReportLink;
    dxTasksParts: TdxComponentPrinter;
    dxBridge: TdxComponentPrinter;
    dxBridgeLink1: TdxGridReportLink;
    dxPartsTasksLink1: TdxGridReportLink;
    dxTasksPartsLink1: TdxGridReportLink;
    cdsPartsTasksPartsTasksID: TAutoIncField;
    cdsPartsTasksPartID: TIntegerField;
    cdsPartsTasksLaborID: TIntegerField;
    cdsPartsTasksMultiplier: TFloatField;
    cdsPartsTasksActive: TBooleanField;
    cdsPartsTasksComments: TStringField;
    cdsPartsTasksTaskCode: TStringField;
    tvPartsandTasksTaskCode: TcxGridDBColumn;
    pnlToolBar: TPanel;
    tbPCT: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TPCTRefreshButton;
    ToolButton6: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    ToolButton4: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    ToolButton5: TToolButton;
    btnChangeLog: TToolButton;
    ToolButton3: TToolButton;
    btnSaveGridLayout: TToolButton;
    btnLoadGridLayout: TToolButton;
    Label3: TLabel;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure cdsPartsTasksNewRecord(DataSet: TDataSet);
    procedure edtPartSearchChange(Sender: TObject);
    procedure edtTaskTypeSearchChange(Sender: TObject);
    procedure tvPartsandTasksActivePropertiesChange(Sender: TObject);
    procedure tvPartTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPartsSelectPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tvTasksAssignPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btnClearPartSearchClick(Sender: TObject);
    procedure btnClearTaskSearchClick(Sender: TObject);
    procedure pcPartstasksChange(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvViewCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPartsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnChangeLogClick(Sender: TObject);
    procedure btnSaveGridLayoutClick(Sender: TObject);
    procedure btnLoadGridLayoutClick(Sender: TObject);
    procedure cdsPartsTasksBeforeDelete(DataSet: TDataSet);
    procedure tvPartsStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    FPartID : integer;
    procedure GetPartsTasks;
    procedure ToolButtonPosition;
    procedure OpenMaintenace;
    procedure OpenView;
    procedure OpenPartsTasks;
    procedure OpenTasksParts;
    procedure OpenBridge;
  public
    { Public declarations }
  end;

var
  frmPartsTasksBridge: TfrmPartsTasksBridge;

implementation

uses uGasBinder, udmPartsTasksBridge, ufrmPartsTasksChangeLog;

{$R *.dfm}
const
  SHAREDDRIVE = '\\PCT-FS1\Public\IT\LogFiles\SaveGridLayouts\';

procedure TfrmPartsTasksBridge.acCancelExecute(Sender: TObject);
begin
  inherited;
  if cdsPartsTasks.State in [dsEdit, dsInsert] then cdsPartsTasks.Post;
  if cdsPartsTasks.ChangeCount > 0 then cdsPartsTasks.CancelUpdates;
end;

procedure TfrmPartsTasksBridge.acSaveExecute(Sender: TObject);
begin
  inherited;
  if cdsPartsTasks.State in [dsEdit, dsInsert] then cdsPartsTasks.Post;
  if cdsPartsTasks.ChangeCount > 0 then cdsPartsTasks.ApplyUpdates(0);
  OpenMaintenace;
end;

procedure TfrmPartsTasksBridge.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  if cdsPartsTasks.Active then
  begin
    acCancel.Enabled := ((cdsPartsTasks.ChangeCount > 0) or (cdsPartsTasks.State in [dsEdit, dsInsert]));
    acSave.Enabled := ((cdsPartsTasks.ChangeCount > 0) or (cdsPartsTasks.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmPartsTasksBridge.btnChangeLogClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmPartsTasksChangeLog = nil then
    begin
      Application.CreateForm(TfrmPartsTasksChangeLog, frmPartsTasksChangeLog);
    end;
    frmPartsTasksChangeLog.PartID := 0;
    frmPartsTasksChangeLog.ShowModal;
  finally
    FreeAndNil(frmPartsTasksChangeLog);
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmPartsTasksBridge.btnClearPartSearchClick(Sender: TObject);
begin
  inherited;
  edtPartSearch.Clear;
end;

procedure TfrmPartsTasksBridge.btnClearTaskSearchClick(Sender: TObject);
begin
  inherited;
  edtTaskTypeSearch.Clear;
end;

procedure TfrmPartsTasksBridge.btnExcelClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdView, False, True, True, 'xls');
  end;
end;

procedure TfrmPartsTasksBridge.btnLoadGridLayoutClick(Sender: TObject);
begin
  inherited;
  OpenDialog1.InitialDir := SharedDrive;
  if OpenDialog1.Execute then
    tvBridge.RestoreFromIniFile(OpenDialog1.FileName,true, true,[gsoUseFilter, gsoUseSummary]);
end;

procedure TfrmPartsTasksBridge.btnSaveGridLayoutClick(Sender: TObject);
var
  aFilename: String;
  aPath: String;
begin
  inherited;
  aPath := SharedDrive + ExtractFileName(Application.ExeName);
  if not(DirectoryExists(aPath)) then
    ForceDirectories(aPath);

  aFilename :=
    SharedDrive + ExtractFileName(Application.ExeName)+'\grdBridge'+'tvBridge'+ FormatDateTime('yyyymmddhhmmss',Now)+'.ini';

  tvBridge.StoreToIniFile(aFilename,true,[gsoUseFilter, gsoUseSummary]);
end;

procedure TfrmPartsTasksBridge.cdsPartsTasksBeforeDelete(DataSet: TDataSet);
begin
  inherited;
  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please enter a comment before removing a Bridge record.', mtWarning, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPartsTasksBridge.cdsPartsTasksNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('PartID').AsInteger := FPartID;
  DataSet.FieldByName('Active').AsBoolean := True;
end;

procedure TfrmPartsTasksBridge.edtPartSearchChange(Sender: TObject);
var
  sFilter: String;
begin
  inherited;
  if (Length(edtPartSearch.Text) > 0) then
  begin
    sFilter :=
      'UpperCasePart LIKE '+QuotedStr('%'+UpperCase(edtPartSearch.Text)+'%') +
      ' OR StrPartID LIKE '+QuotedStr('%'+UpperCase(edtPartSearch.Text)+'%');
    qryParts.Filter := sFilter;
    qryParts.Filtered := True;
  end
  else
    qryParts.Filtered := False;
end;

procedure TfrmPartsTasksBridge.edtTaskTypeSearchChange(Sender: TObject);
var
  sFilter: String;
begin
  inherited;
  if (Length(edtTaskTypeSearch.Text) > 0) then
  begin
    sFilter := '%'+edtTaskTypeSearch.Text+'%';
    sFilter :=
      '(UpperCaseTask LIKE '+QuotedStr(sFilter)+') OR ' +
        '(UpperCaseJobQuantity LIKE '+QuotedStr(sFilter)+')' +
          ' OR StrLaborID LIKE '+QuotedStr(UpperCase(sFilter));
    qryTasks.Filter := sFilter;
    qryTasks.Filtered := True;
  end
  else
    qryTasks.Filtered := False;
end;

procedure TfrmPartsTasksBridge.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if cdsPartsTasks.State in [dsEdit, dsInsert] then cdsPartsTasks.Post;
  if cdsPartsTasks.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsPartsTasks.ApplyUpdates(0)
    else
      cdsPartsTasks.CancelUpdates;
  end;
end;

procedure TfrmPartsTasksBridge.FormCreate(Sender: TObject);
begin
  FormRev := '2.0f';
  inherited;
  WindowState := wsMaximized;
end;

procedure TfrmPartsTasksBridge.FormShow(Sender: TObject);
begin
  inherited;
  btnSaveGridLayout.Visible := False;
  btnLoadGridLayout.Visible := False;

  ToolButtonPosition;

  acCancel.Enabled := cdsPartsTasks.Active;
  acSave.Enabled := cdsPartsTasks.Active;

  tvParts.DataController.Filter.BeginUpdate;
  try
    tvParts.DataController.Filter.Root.Clear;
    tvParts.DataController.Filter.Root.AddItem
        (tvPartsActive, foEqual, 'TRUE', 'TRUE');
  finally
    tvParts.DataController.Filter.Active := True;
    tvParts.DataController.Filter.EndUpdate;
  end;

  tvTasks.DataController.Filter.BeginUpdate;
  try
    tvTasks.DataController.Filter.Root.Clear;
    tvTasks.DataController.Filter.Root.AddItem
        (tvTasksActive, foEqual, 'TRUE', 'TRUE');
  finally
    tvTasks.DataController.Filter.Active := True;
    tvTasks.DataController.Filter.EndUpdate;
  end;

  pcPartstasks.ActivePageIndex := 0;

  if not(qryParts.Active) then OpenMaintenace;
end;

procedure TfrmPartsTasksBridge.GetPartsTasks;
begin
  FPartID := qryParts.FieldByName('PartID').AsInteger;

  cdsPartsTasks.Close;
  datPartstasks.Parameters.ParamByName('PartID').Value := FPartID;
  cdsPartsTasks.Open;

  if cdsPartstasks.RecordCount = 0 then cdsPartsTasks.Insert;
end;

procedure TfrmPartsTasksBridge.OpenBridge;
begin
  Screen.Cursor := crSQLWait;
  try
    qryBridge.Close;
    qryBridge.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPartsTasksBridge.OpenMaintenace;
begin
  Screen.Cursor := crSQLWait;
  try
    qryParts.Close;
    qryParts.Open;

    qryTasks.Close;
    qryTasks.Open;

    qryPartsTasksParts.Close;
    qryPartsTasksParts.Open;
    qryPartsTasksTasks.Close;
    qryPartsTasksTasks.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPartsTasksBridge.OpenPartsTasks;
begin
  Screen.Cursor := crSQLWait;
  try
    qryPartsTasksCount.Close;
    qryPartsTasksCount.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPartsTasksBridge.OpenTasksParts;
begin
  Screen.Cursor := crSQLWait;
  try
    qryTasksPartsCount.Close;
    qryTasksPartsCount.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPartsTasksBridge.OpenView;
begin
  Screen.Cursor := crSQLWait;
  try
    qryPartsTasks.Close;
    qryPartsTasks.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPartsTasksBridge.pcPartstasksChange(Sender: TObject);
begin
  inherited;
  tbPCT.Enabled := pcPartstasks.ActivePage <> tsMaintenance;

  btnSaveGridLayout.Visible := pcPartstasks.ActivePage = tsBridge;
  btnLoadGridLayout.Visible := pcPartstasks.ActivePage = tsBridge;

  if pcPartstasks.ActivePage = tsMaintenance then
  begin
    if not(qryParts.Active) then OpenMaintenace;
  end
  else
  if pcPartstasks.ActivePage = tsView then
  begin
    if not(qryPartsTasks.Active) then OpenView;

    btnPrint.dxPrinter := dxView;
    btnPrintPreview.dxPrinter := dxView;
    btnCollapseAll.GridLink := grdView;
    btnExpandAll.GridLink := grdView;
    btnRefresh.GridLink := grdView;
  end
  else
  if pcPartstasks.ActivePage = tsPartsTasks then
  begin
    if not(qryPartsTasksCount.Active) then OpenPartsTasks;

    btnPrint.dxPrinter := dxPartsTasks;
    btnPrintPreView.dxPrinter := dxPartsTasks;
    btnCollapseAll.GridLink := grdPT;
    btnExpandAll.GridLink := grdPT;
    btnRefresh.GridLink := grdPT;
  end
  else
  if pcPartstasks.ActivePage = tsTaskParts then
  begin
    if not(qryTasksPartsCount.Active) then OpenTasksParts;
    btnPrint.dxPrinter := dxTasksParts;
    btnPrintPreView.dxPrinter := dxTasksParts;
    btnCollapseAll.GridLink := grdTP;
    btnExpandAll.GridLink := grdTP;
    btnRefresh.GridLink := grdTP;
  end
  else
  if pcPartstasks.ActivePage = tsBridge then
  begin
    if not(qryBridge.Active) then OpenBridge;
    btnPrint.dxPrinter := dxBridge;
    btnPrintPreView.dxPrinter := dxBridge;
    btnCollapseAll.GridLink := grdBridge;
    btnExpandAll.GridLink := grdBridge;
    btnRefresh.GridLink := grdBridge;
  end;
end;

procedure TfrmPartsTasksBridge.ToolButtonPosition;
var
  iWidth: integer;
begin
  iWidth := tbSaveCancel.Width;
  iWidth := iWidth - (btnSave.Width + btnCancel.Width+ tbSepMiddle.Width);
  tbSepLeft.Width := Round(iWidth / 2);
  tbSepRight.Width := tbSepLeft.Width;
end;

procedure TfrmPartsTasksBridge.tvPartsandTasksActivePropertiesChange(
  Sender: TObject);
begin
  inherited;
  if cdsPartsTasks.FieldByName('PartID').AsInteger = 0 then
  begin
    MessageDlg('Part must Selected', mtError, [mbOK], 0);
    cdsPartsTasks.CancelUpdates;
  end;

  if cdsPartsTasks.FieldByName('LaborID').AsInteger = 0 then
  begin
    MessageDlg('Task must Selected', mtError, [mbOK], 0);
    cdsPartsTasks.CancelUpdates;
  end;
end;

procedure TfrmPartsTasksBridge.tvPartsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPartsTasksBridge.tvPartsSelectPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  GetPartsTasks;
end;

procedure TfrmPartsTasksBridge.tvPartsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ActiveColumn: TcxCustomGridTableItem;
begin
  inherited;
  ActiveColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Active');
  if (ActiveColumn <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[ActiveColumn.Index])) = 'FALSE') then
      aStyle := dmPartsTasksBridge.styInactive;
  end;
end;

procedure TfrmPartsTasksBridge.tvPartTasksCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPartsTasksBridge.tvTasksAssignPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  if not(qryTasks.Active) then qryTasks.Open;

  qryTasks.DisableControls;
  try
    if not(cdsPartsTasks.Locate('PartID;LaborID',VarArrayOf([FPartID,qryTasks.FieldByName('LaborID').AsInteger]),[])) then
    begin
      cdsPartsTasks.Insert;
      cdsPartsTasks.FieldByName('LaborID').AsInteger := qryTasks.FieldByName('LaborID').AsInteger;
      cdsPartsTasks.Post;
    end;
  finally
    qryTasks.EnableControls;
  end;
end;

procedure TfrmPartsTasksBridge.tvViewCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);

end;

end.
