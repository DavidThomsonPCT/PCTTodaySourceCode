unit ufrmTaskTrackingMaintenance;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, cxTextEdit,
  cxImageComboBox, cxHyperLinkEdit, cxCalendar, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmTaskTrackingMaintenance = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    tvTasks: TcxGridDBTableView;
    lvTasks: TcxGridLevel;
    grdTasks: TcxGrid;
    qryTasks: TADODataSet;
    dsTasks: TDataSource;
    tvTasksDepartmentID: TcxGridDBColumn;
    tvTasksDepartment: TcxGridDBColumn;
    tvTasksTaskID: TcxGridDBColumn;
    tvTasksTaskNum: TcxGridDBColumn;
    tvTasksName: TcxGridDBColumn;
    tvTasksDescription: TcxGridDBColumn;
    tvTasksPriority: TcxGridDBColumn;
    tvTasksAvg_TimeOnTask: TcxGridDBColumn;
    tvTasksTaskActive: TcxGridDBColumn;
    tvTasksDocumentLink: TcxGridDBColumn;
    tvTasksRateID: TcxGridDBColumn;
    tvTasksTaskRate: TcxGridDBColumn;
    tvTasksLoggedIn: TcxGridDBColumn;
    tvTasksLoggedInBy: TcxGridDBColumn;
    tvTasksUsedCount: TcxGridDBColumn;
    tvTasksTotalTimeOnTask: TcxGridDBColumn;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    ToolButton3: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnDepartments: TToolButton;
    ToolButton6: TToolButton;
    btnResetGrid: TPCTResetGrid;
    btnRefreshGrid: TPCTRefreshButton;
    SaveDialog1: TSaveDialog;
    btnNewTask: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure tvTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvTasksDblClick(Sender: TObject);
    procedure btnDepartmentsClick(Sender: TObject);
    procedure tvTasksDocumentLinkGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure btnExportClick(Sender: TObject);
    procedure btnNewTaskClick(Sender: TObject);
  private
    { Private declarations }
    procedure GetTasks;
  public
    { Public declarations }
  end;

var
  frmTaskTrackingMaintenance: TfrmTaskTrackingMaintenance;

implementation

uses uGasBinder, udmTaskTrackingMaintenance, ufrmTaskDEF, ufrmDepartmentDEF,
    uGridOperations, cxGridExportLink;

{$R *.dfm}

procedure TfrmTaskTrackingMaintenance.btnDepartmentsClick(Sender: TObject);
var
  frmDepartmentDEF: TfrmDepartmentDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmDepartmentDEF := TfrmDepartmentDEF.Create(Self);
  try
    frmDepartmentDEF.ShowModal;
  finally
    frmDepartmentDEF.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTaskTrackingMaintenance.btnExportClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdTasks, False, True, True, 'xls');
  end;
end;

procedure TfrmTaskTrackingMaintenance.btnNewTaskClick(Sender: TObject);
var
  frmTaskDEF: TfrmTaskDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  frmTaskDEF := TfrmTaskDEF.Create(Self);
  try
    frmTaskDEF.TaskID := 0;
    frmTaskDEF.UserID := gasBinder.UserID;
    frmTaskDEF.ShowModal;
  finally
    frmTaskDEF.Free;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTaskTrackingMaintenance.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmTaskTrackingMaintenance.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvTasks);
  GetTasks;
end;

procedure TfrmTaskTrackingMaintenance.GetTasks;
begin
  qryTasks.Close;
  qryTasks.Open;
end;

procedure TfrmTaskTrackingMaintenance.tvTasksCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTaskTrackingMaintenance.tvTasksDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmTaskDEF: TfrmTaskDEF;
  sTaskID: String;
  FBookMark : TBookmark;
begin
  inherited;
  if tvTasks.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  FBookMark := TcxGridDBTableView(grdTasks.ActiveView).DataController.DataSet.BookMark;

  iRecordID := tvTasks.Controller.SelectedRecords[0].RecordIndex;
  sTaskID := VarToStr(tvTasks.DataController.GetValue(iRecordID, tvTasksTaskID.Index));
  frmTaskDEF := TfrmTaskDEF.Create(Self);
  try
    frmTaskDEF.TaskID := StrToINt(sTaskID);
    frmTaskDEF.UserID := gasBinder.UserID;
    frmTaskDEF.ShowModal;
  finally
    frmTaskDEF.Free;
    GetTasks;
    TcxGridDBTableView(grdTasks.ActiveView).DataController.DataSet.BookMark := FBookMark;
    if tvTasks.DataController.Search.Locate(tvTasksTaskID.Index, sTaskID) then
    begin
      if not(tvTasks.Controller.FocusedRow.IsData) then
      begin
        tvTasks.Controller.FocusedRow.Expand(false);
        tvTasks.Controller.GoToNext(False);
      end;
    end;
    tvTasks.Controller.MakeFocusedRecordVisible;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTaskTrackingMaintenance.tvTasksDocumentLinkGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if Length(AText) > 0 then
  begin
    AText := ExtractFilename(AText);
  end;
end;

procedure TfrmTaskTrackingMaintenance.tvTasksEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.

