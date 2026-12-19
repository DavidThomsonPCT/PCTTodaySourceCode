unit ufrmTasks;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, ActnList,
  StdCtrls, ToolWin, DB, DBClient, Provider, ADODB, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxGridExportLink, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPScxCommon, PCTExpandAll, PCTCollapseAll, PCTPrintPreview,
  PCTPrint, cxTextEdit, Midaslib, cxMemo, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, System.Actions, dxScrollbarAnnotations, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmTasks = class(TPCTSecureForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datTask: TADODataSet;
    dspTask: TDataSetProvider;
    cdsTask: TClientDataSet;
    dsTask: TDataSource;
    acNew: TAction;
    pnlMain: TPanel;
    grdTasks: TcxGrid;
    tvTasks: TcxGridDBTableView;
    tvTasksLaborID: TcxGridDBColumn;
    tvTasksSort_Task: TcxGridDBColumn;
    tvTasksWorkGroup: TcxGridDBColumn;
    tvTasksDepartment: TcxGridDBColumn;
    tvTasksSort_Dept: TcxGridDBColumn;
    tvTasksWorkCell: TcxGridDBColumn;
    tvTasksTask_Group: TcxGridDBColumn;
    tvTasksTask_Type: TcxGridDBColumn;
    tvTasksConstruction_Type: TcxGridDBColumn;
    tvTasksCompletedType: TcxGridDBColumn;
    tvTasksUnitType: TcxGridDBColumn;
    tvTasksCalc_Field: TcxGridDBColumn;
    tvTasksTask_Time_MinsPerUnit: TcxGridDBColumn;
    tvTasksTask_Time_UnitsPerHour: TcxGridDBColumn;
    tvTasksBaseline_UnitsPerHour: TcxGridDBColumn;
    tvTasksStartRange0: TcxGridDBColumn;
    tvTasksEndRange0: TcxGridDBColumn;
    tvTasksLateRange0: TcxGridDBColumn;
    tvTasksJob_Quantity: TcxGridDBColumn;
    tvTasksFinish_Quantity: TcxGridDBColumn;
    tvTasksTask_Code: TcxGridDBColumn;
    tvTasksTask_Split: TcxGridDBColumn;
    tvTasksQuantityID: TcxGridDBColumn;
    tvTasksFinish_Complete: TcxGridDBColumn;
    tvTasksCalc_Variable: TcxGridDBColumn;
    tvTasksMaster_Schedule_ID: TcxGridDBColumn;
    tvTasksActive: TcxGridDBColumn;
    tvTasksTask_Caption: TcxGridDBColumn;
    tvTasksBaseline_MinsPerUnit: TcxGridDBColumn;
    tvTasksLaborRateDate: TcxGridDBColumn;
    tvTasksQuantity_Type: TcxGridDBColumn;
    tvTasksAdjRange: TcxGridDBColumn;
    tvTasksStartRange: TcxGridDBColumn;
    tvTasksEndRange: TcxGridDBColumn;
    tvTasksLateRange: TcxGridDBColumn;
    tvTasksTask_Time_MinsPerUnit_NEW: TcxGridDBColumn;
    tvTaskswlWeight: TcxGridDBColumn;
    tvTasksLabor_Ref_Comment: TcxGridDBColumn;
    lvTasks: TcxGridLevel;
    pmChangeLog: TPopupMenu;
    ShowChangeLog1: TMenuItem;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    tvTasksCritical: TcxGridDBColumn;
    pnlTop: TPanel;
    tbPCT: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton3: TToolButton;
    btnAddNewLaborRate: TToolButton;
    btnExcel: TToolButton;
    ToolButton4: TToolButton;
    btnChangeLog: TToolButton;
    ToolButton5: TToolButton;
    btnParts: TToolButton;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    GroupBox1: TGroupBox;
    edtSearch: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure edtSearchChange(Sender: TObject);
    procedure cdsTaskBeforePost(DataSet: TDataSet);
    procedure ShowChangeLog1Click(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure btnChangeLogClick(Sender: TObject);
    procedure ToolButton12Click(Sender: TObject);
    procedure ToolButton7Click(Sender: TObject);
    procedure tvTasksColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvTasksEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvTasksKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvTasksCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);

  private
    { Private declarations }
    procedure FilterTasks(const aSearch: string);
    procedure OpenDataSets;
  public
    { Public declarations }
  end;

var
  frmTasks: TfrmTasks;

implementation
uses uGasBinder, udmTasks, ufrmParts, ufrmTasksChangeLog, ufrmPartsTasksBridge;

{$R *.dfm}

procedure TfrmTasks.acCancelExecute(Sender: TObject);
begin
  inherited;
  if cdsTask.State in [dsEdit, dsInsert] then cdsTask.Post;
  if (MessageDlg('Are you sure you want to Cancel these changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cdsTask.CancelUpdates;
  end;
end;

procedure TfrmTasks.acNewExecute(Sender: TObject);
begin
  inherited;
  if cdsTask.State in [dsEdit, dsInsert] then cdsTask.Post;
  cdsTask.Insert;
end;

procedure TfrmTasks.acSaveExecute(Sender: TObject);
begin
  inherited;
  if cdsTask.State in [dsEdit, dsInsert] then cdsTask.Post;
  if cdsTask.ChangeCount > 0 then
  begin
    if (MessageDlg('Are you sure you want to Save these changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsTask.ApplyUpdates(0);
  end;

  cdsTask.Close;
  cdsTask.open;
end;

procedure TfrmTasks.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  if cdsTask.Active then
  begin
    acCancel.Enabled := ((cdsTask.ChangeCount > 0) or (cdsTask.State in [dsEdit, dsInsert]));
    acSave.Enabled := ((cdsTask.ChangeCount > 0) or (cdsTask.State in [dsEdit, dsInsert]));
    acNew.Enabled  := ((cdsTask.RecordCount > 0) or (cdsTask.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmTasks.btnChangeLogClick(Sender: TObject);
begin
  inherited;
  if cdsTask.State in [dsEdit, dsInsert] then cdsTask.Post;
  if cdsTask.ChangeCount > 0 then cdsTask.ApplyUpdates(0);

  try
    if frmTasksChangeLog = nil then
      Application.CreateForm(TfrmTasksChangeLog, frmTasksChangeLog);

    with frmTasksChangeLog do
    begin
      frmTasksChangeLog.ShowModal;
  end;
  finally
    FreeAndNil(frmTasksChangeLog);
 end;
 OpenDataSets;
end;

procedure TfrmTasks.btnExcelClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdTasks, False, True, True, 'xls');
  end;
end;

procedure TfrmTasks.cdsTaskBeforePost(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('LastChangedBy').AsString := gasBinder.UserID;
  DataSet.FieldByName('LastChangedDate').AsDateTime := Now;
end;

procedure TfrmTasks.edtSearchChange(Sender: TObject);
begin
  inherited;
  if Length(edtSearch.Text) > 0 then
  begin
    FilterTasks(edtSearch.Text);
    cdsTask.Filtered := True;
  end
  else
    cdsTask.Filtered := False;
end;

procedure TfrmTasks.FilterTasks(const aSearch: string);
begin
  cdsTask.Filter := 'Upper(Task_Type) LIKE ' + QuotedStr('%'+UpperCase(aSearch)+'%');
end;

procedure TfrmTasks.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if cdsTask.State in [dsEdit, dsInsert] then cdsTask.Post;

  if cdsTask.ChangeCount <> 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      cdsTask.ApplyUpdates(0);
    end
    else
    begin
      cdsTask.CancelUpdates;
    end;
  end;
end;

procedure TfrmTasks.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;
end;

procedure TfrmTasks.FormShow(Sender: TObject);
begin
  inherited;
  OpenDataSets;
end;

procedure TfrmTasks.OpenDataSets;
begin
  cdsTask.Close;
  cdsTask.Open;
end;

procedure TfrmTasks.ShowChangeLog1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmTasksChangeLog = nil then
    begin
      Application.CreateForm(TfrmTasksChangeLog, frmTasksChangeLog);
    end;
    frmTasksChangeLog.TaskID := cdsTask.FieldByName('LaborID').AsInteger;
    frmTasksChangeLog.ShowModal;
  finally
    FreeAndNil(frmTasksChangeLog);
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmTasks.ToolButton12Click(Sender: TObject);
var
  frmParts: TfrmParts;
begin
  inherited;
  if cdsTask.State in [dsEdit, dsInsert] then cdsTask.Post;
  if cdsTask.ChangeCount > 0 then cdsTask.ApplyUpdates(0);

  frmParts := TfrmParts.Create(Self);
  try
    frmParts.ShowModal;
  finally
    frmParts.Release;
  end;
  OpenDataSets;
end;

procedure TfrmTasks.ToolButton7Click(Sender: TObject);
begin
  inherited;
  if cdsTask.State in [dsEdit, dsInsert] then cdsTask.Post;
  if cdsTask.ChangeCount > 0 then cdsTask.ApplyUpdates(0);

  try
    if frmPartsTasksBridge = nil then
      Application.CreateForm(TfrmPartsTasksBridge, frmPartsTasksBridge);

    with frmPartsTasksBridge do
    begin
      frmPartsTasksBridge.ShowModal;
  end;
  finally
    FreeAndNil(frmPartsTasksBridge);
 end;
 OpenDataSets;
end;

procedure TfrmTasks.tvTasksCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmTasks.tvTasksColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmTasks.tvTasksEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmTasks.tvTasksKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if tvTasks.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

end.
