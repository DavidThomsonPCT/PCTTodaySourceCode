unit ufrmReconcileTasks;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, dxSkinscxPCPainter, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  PCTExpandAll, PCTCollapseAll, PCTPrint, PCTPageSetup, PCTPrintPreview,
  PCTResetGrid, PCTRefreshButton, cxPC, ComCtrls, ToolWin, ExtCtrls, Menus,
  JvMenus, JvComponentBase, JvSystemPopup, JvExControls, JvGradient,
  cxTextEdit, cxCalendar, ADODB, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxBarBuiltInMenu,
  dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmReconcileTasks = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    cxTabControl1: TcxTabControl;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    PCTPrint1: TPCTPrint;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    gvReconcileTasks: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    dsReconcileTasks: TDataSource;
    qryReconcileTasks: TADOQuery;
    gvReconcileTasksID: TcxGridDBColumn;
    gvReconcileTasksJobNum: TcxGridDBColumn;
    gvReconcileTasksPart: TcxGridDBColumn;
    gvReconcileTasksContractor: TcxGridDBColumn;
    gvReconcileTasksJob_Name: TcxGridDBColumn;
    gvReconcileTasksDepartment: TcxGridDBColumn;
    gvReconcileTasksTaskName: TcxGridDBColumn;
    gvReconcileTasksRequest_Date: TcxGridDBColumn;
    gvReconcileTasksRequest_By: TcxGridDBColumn;
    gvReconcileTasksNeeded_Date: TcxGridDBColumn;
    gvReconcileTasksRequest_Comments: TcxGridDBColumn;
    gvReconcileTasksAssigned_Eng: TcxGridDBColumn;
    gvReconcileTasksTimeID: TcxGridDBColumn;
    gvReconcileTasksLoggedInDate: TcxGridDBColumn;
    gvReconcileTasksLoggedInBy: TcxGridDBColumn;
    gvReconcileTasksComments: TcxGridDBColumn;
    gvReconcileTasksTimeOnTask: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvReconcileTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvReconcileTasksCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmReconcileTasks: TfrmReconcileTasks;

implementation
uses udmProdSchedule, ufrmProdSchedule, uGASBinder;

{$R *.dfm}

procedure TfrmReconcileTasks.cxTabControl1Change(Sender: TObject);
begin
  inherited;
  if cxTabControl1.TabIndex = 0 then begin
    with qryReconcileTasks do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Prod_Task_Time_View  ');
      sql.Add('WHERE CONVERT(VARCHAR(10),LoggedInDate,1)  = ');
      sql.Add(' CONVERT(VARCHAR(10),(SELECT Top(1) CalendarDays FROM Calendar WHERE OfficeWorkdays LIKE ''Workday'' AND CalendarDays <= GETDATE() ORDER BY CalendarDays DESC),1)  ');
      Open;
    end;
  end;

  if cxTabControl1.TabIndex = 1 then begin
    with qryReconcileTasks do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Prod_Task_Time_View  ');
      sql.Add('WHERE CONVERT(VARCHAR(10),LoggedInDate,1)  = ');
      sql.Add(' CONVERT(VARCHAR(10),(SELECT Top(1) CalendarDays FROM Calendar WHERE OfficeWorkdays LIKE ''Workday'' AND CalendarDays <= DATEADD(Day, -1, GETDATE()) ORDER BY CalendarDays DESC),1)  ');
      Open;
    end;
  end;
  with gvReconcileTasks.DataController.Filter do begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvReconcileTasksLoggedInBy, foLIKE, GasBinder.UserID, GasBinder.UserID);
      Active := True;
    end;

end;



procedure TfrmReconcileTasks.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmReconcileTasks.FormShow(Sender: TObject);
begin
  inherited;
  cxTabControl1.TabIndex := 0;
  cxTabControl1Change(self);
end;

procedure TfrmReconcileTasks.gvReconcileTasksCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmReconcileTasks.gvReconcileTasksEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if (AItem = gvReconcileTasksTimeOnTask) or (AItem = gvReconcileTasksLoggedInDate) then AAllow := True else AAllow:= False;
end;

end.
