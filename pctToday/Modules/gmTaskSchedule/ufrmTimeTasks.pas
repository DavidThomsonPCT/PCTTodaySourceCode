unit ufrmTimeTasks;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxDBLookupComboBox, System.UITypes,
  Vcl.Menus, cxDropDownEdit, Vcl.ComCtrls, PCTRefreshButton, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridExportLink, cxCalendar, cxMemo, dxBarBuiltInMenu, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxImageComboBox;

type
  TfrmTimeTasks = class(TForm)
    qryTasks: TFDQuery;
    dsTasks: TDataSource;
    pnlTimes: TJvCaptionPanel;
    tvTasks: TcxGridDBTableView;
    lvTasks: TcxGridLevel;
    grdTasks: TcxGrid;
    qryDepartments: TFDQuery;
    dsDepartments: TDataSource;
    tvTasksID: TcxGridDBColumn;
    tvTasksDescription: TcxGridDBColumn;
    tvTasksDepartmentID: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    askCategories1: TMenuItem;
    tvTasksTaskCategoryID: TcxGridDBColumn;
    qryCategories: TFDQuery;
    dsCategories: TDataSource;
    tvTasksStatus: TcxGridDBColumn;
    PCTRefreshButton1: TPCTRefreshButton;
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
    ToolButton4: TToolButton;
    btnExport: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    tvTasksLoggedBy: TcxGridDBColumn;
    tvTasksLoggedDate: TcxGridDBColumn;
    tvTasksComments: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    ToolButton2: TToolButton;
    btnNewTask: TToolButton;
    tvTasksProcessImprovementClosedDate: TcxGridDBColumn;
    tvTasksProcessImprovementClosedBy: TcxGridDBColumn;
    tvTasksTimeTrackingClosedDate: TcxGridDBColumn;
    tvTasksTimeTrackingClosedBy: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure askCategories1Click(Sender: TObject);
    procedure tvTasksDblClick(Sender: TObject);
    procedure tvTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnExportClick(Sender: TObject);
    procedure btnNewTaskClick(Sender: TObject);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmTimeTasks: TfrmTimeTasks;

implementation

{$R *.dfm}

uses udmTimeTracking, ufrmTaskCategories, ufrmTimeTasksDEF, uGridOperations;

procedure TfrmTimeTasks.askCategories1Click(Sender: TObject);
var
  frmTaskCategories: TfrmTaskCategories;
begin
  frmTaskCategories := TfrmTaskCategories.Create(Self);
  try
    frmTaskCategories.ShowModal;
  finally
    frmTaskCategories.Release;
  end;
  qryCategories.Close;
  qryCategories.Open();
end;

procedure TfrmTimeTasks.btnExportClick(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdTasks, False, True, True, 'xls');
  end;
end;

procedure TfrmTimeTasks.btnNewTaskClick(Sender: TObject);
var
  frmTimeTasksDEF : TfrmTimeTasksDEF;
begin
  frmTimeTasksDEF := TfrmTimeTasksDEF.Create(Self);
  try
    frmTimeTasksDEF.TaskID := 0;
    frmTimeTasksDEF.UserID := FUserID;
    frmTimeTasksDEF.ShowModal;
  finally
    frmTimeTasksDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmTimeTasks.FormShow(Sender: TObject);
begin
  tvTasks.DataController.Filter.BeginUpdate;
  try
    tvTasks.DataController.Filter.Root.Clear;
    tvTasks.DataController.Filter.Root.AddItem
          (tvTasksStatus, foEqual, 'Active', 'Active');
  finally
    tvTasks.DataController.Filter.Active := True;
    tvTasks.DataController.Filter.EndUpdate;
  end;
  SaveGridToRegistry(tvTasks);

  qryDepartments.Close;
  qryDepartments.Open();

  qryCategories.Close;
  qryCategories.Open();

  qryTasks.Close;
  qryTasks.Open();
end;

procedure TfrmTimeTasks.tvTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTimeTasks.tvTasksDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sTaskID: String;
  frmTimeTasksDEF: TfrmTimeTasksDEF;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvTasks.Controller.SelectedRecords[0].RecordIndex;
      sTaskID := VarToStr(tvTasks.DataController.GetValue(iRecordID, tvTasksID.Index));

      frmTimeTasksDEF := TfrmTimeTasksDEF.Create(Self);
      try
        frmTimeTasksDEF.TaskID := StrToIntDef(sTaskID,0);
        frmTimeTasksDEF.UserID := FUserID;
        frmTimeTasksDEF.ShowModal;
      finally
        frmTimeTasksDEF.Release;
        btnRefreshGrid.Click;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTimeTasks.tvTasksEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
