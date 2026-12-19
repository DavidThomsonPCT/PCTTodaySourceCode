unit ufrmProgrammingTasks;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB, cxDBData,
  cxCalendar, cxTextEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, JvXPCore, JvXPButtons,
  Vcl.StdCtrls, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.AppEvnts,
  PCTExpandAll, PCTCollapseAll, PCTResetGrid, PCTRefreshButton,
  dxScrollbarAnnotations;

type
  TfrmProgrammingTasks = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    qryTasksView: TFDQuery;
    dsTasksView: TDataSource;
    MainMenu1: TMainMenu;
    Maintenance1: TMenuItem;
    Status1: TMenuItem;
    Report1: TMenuItem;
    Release1: TMenuItem;
    ToolBar1: TToolBar;
    btnNewProject: TToolButton;
    gbSearch: TGroupBox;
    edtGlobalSearch: TEdit;
    JvXPToolButton1: TJvXPToolButton;
    pnlTask: TPanel;
    grdTasks: TcxGrid;
    tvTasks: TcxGridDBTableView;
    tvTasksProjectID: TcxGridDBColumn;
    tvTasksProject: TcxGridDBColumn;
    tvTasksProjectRequestBy: TcxGridDBColumn;
    tvTasksProjectRequestDate: TcxGridDBColumn;
    tvTasksProjectStatus: TcxGridDBColumn;
    tvTasksProjectRequestedByName: TcxGridDBColumn;
    tvTasksTaskID: TcxGridDBColumn;
    tvTasksStatusID: TcxGridDBColumn;
    tvTasksTask: TcxGridDBColumn;
    tvTasksStartDateTime: TcxGridDBColumn;
    tvTasksClosedDateTime: TcxGridDBColumn;
    tvTasksTaskRequestDate: TcxGridDBColumn;
    tvTasksTaskRequestBy: TcxGridDBColumn;
    tvTasksAssignedDate: TcxGridDBColumn;
    tvTasksAssignedTo: TcxGridDBColumn;
    tvTasksTaskRequestByName: TcxGridDBColumn;
    tvTasksTaskAssignedToName: TcxGridDBColumn;
    tvTasksTaskStatus: TcxGridDBColumn;
    tvTasksHasComments: TcxGridDBColumn;
    tvTasksHasReleases: TcxGridDBColumn;
    lvTasks: TcxGridLevel;
    ApplicationEvents1: TApplicationEvents;
    rgTasks: TRadioGroup;
    pmGrid: TPopupMenu;
    btnRefreshGrid: TPCTRefreshButton;
    ToolButton1: TToolButton;
    btnResetGrid: TPCTResetGrid;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    ApplicationEvents2: TApplicationEvents;
    TrayIcon1: TTrayIcon;
    KPI1: TMenuItem;
    N1: TMenuItem;
    Maintenance2: TMenuItem;
    NewTask1: TMenuItem;
    tvTasksBusinessArea: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure btnNewProjectClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtGlobalSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure JvXPToolButton1Click(Sender: TObject);
    procedure Status1Click(Sender: TObject);
    procedure Release1Click(Sender: TObject);
    procedure tvTasksCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure ApplicationEvents1ShortCut(var Msg: TWMKey; var Handled: Boolean);
    procedure rgTasksClick(Sender: TObject);
    procedure tvTasksTaskStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ApplicationEvents2Minimize(Sender: TObject);
    procedure TrayIcon1Click(Sender: TObject);
    procedure KPI1Click(Sender: TObject);
    procedure Maintenance2Click(Sender: TObject);
    procedure NewTask1Click(Sender: TObject);

  private
    { Private declarations }
    sViewName : String;
    procedure GetTasks(const aSearch: String);
    procedure ShowErrorBalloon(const Mess: string);
    procedure ShowSuccessBalloon(const Mess: string);
  public
    { Public declarations }
  end;

var
  frmProgrammingTasks: TfrmProgrammingTasks;

implementation

uses uGasBinder, udmProgrammingTasks, ufrmProject, ufrmAppReleaseView,
  ufrmStatus, ufrmAppRelease, ufrmTask, uGridOperations, ufrmKPI,
  ufrmMaintenance;

{$R *.dfm}

procedure TfrmProgrammingTasks.ApplicationEvents1ShortCut(var Msg: TWMKey;
  var Handled: Boolean);
begin
  inherited;
  if Msg.CharCode = VK_F5 then GetTasks(edtGlobalSearch.Text);
end;

procedure TfrmProgrammingTasks.ApplicationEvents2Minimize(Sender: TObject);
begin
  inherited;
  ShowWindow(Application.Handle, SW_HIDE);
  TrayIcon1.Visible := True;
  TrayIcon1.BalloonTitle := 'Programming Tasks';
  TrayIcon1.BalloonHint := 'Programming Tasks';
  TrayIcon1.BalloonFlags := bfInfo;
  TrayIcon1.ShowBalloonHint;
  TrayIcon1.IconIndex := 17;
end;

procedure TfrmProgrammingTasks.btnNewProjectClick(Sender: TObject);
var
  frmProject: TfrmProject;
begin
  inherited;
  try
    frmProject := TfrmProject.Create(Self);
    frmProject.ProjectID := -1;
    frmProject.ShowModal;
  finally
    frmProject.Release;
  end;
  GetTasks(edtGlobalSearch.Text);
end;

procedure TfrmProgrammingTasks.edtGlobalSearchKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtGlobalSearch.text) > 0) then
    begin
      GetTasks(EdtGlobalSearch.Text);
    end;
  end;
end;

procedure TfrmProgrammingTasks.FormCreate(Sender: TObject);
begin
  FormRev := '0.0h';
  inherited;
end;

procedure TfrmProgrammingTasks.FormShow(Sender: TObject);
var
  StatusFilter: TcxFilterCriteriaItemList;
begin
  inherited;
  GetTasks(edtGlobalSearch.Text);
  with tvTasks.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    StatusFilter := Root.AddItemList(fboAND);
    StatusFilter.AddItem(tvTasksTaskStatus, foNotEqual, 'Complete', 'Complete');
    StatusFilter.AddItem(tvTasksTaskStatus, foNotEqual, 'Cancelled', 'Cancelled');
    Active := True;
  end;
  SaveGridToRegistry(tvTasks);
end;

procedure TfrmProgrammingTasks.GetTasks(const aSearch: String);
begin
  if Length(sViewName) = 0 then sViewName := 'vAllTasks';

  qryTasksView.Close;
  qryTasksView.ParamByName('Search').AsString := aSearch;
  qryTasksView.ParamByName('ViewName').AsString := sViewName;
  qryTasksView.Open();
end;

procedure TfrmProgrammingTasks.JvXPToolButton1Click(Sender: TObject);
begin
  inherited;
  edtGlobalSearch.Clear;
  GetTasks(edtGlobalSearch.Text);
end;

procedure TfrmProgrammingTasks.KPI1Click(Sender: TObject);
var
  frmKPI : TfrmKPI;
begin
  inherited;
  try
    frmKPI := TfrmKPI.Create(Self);
    frmKPI.ShowModal;
  finally
    frmKPI.Release;
  end;
end;

procedure TfrmProgrammingTasks.Maintenance2Click(Sender: TObject);
var
  frmMaintenance: TfrmMaintenance;
begin
  inherited;
  try
    frmMaintenance := TfrmMaintenance.Create(Self);
    frmMaintenance.ShowModal;
  finally
    frmMaintenance.Release;
  end;
  GetTasks(edtGlobalSearch.Text);
end;

procedure TfrmProgrammingTasks.NewTask1Click(Sender: TObject);
var
  frmTask: TfrmTask;
  iRecordID : Integer;
begin
  inherited;
  if tvTasks.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvTasks.Controller.SelectedRecords[0].RecordIndex;

  frmTask := TfrmTask.Create(Self);
  frmTask.ProjectID := tvTasks.DataController.GetValue(iRecordID, tvTasksProjectID.Index);
  frmTask.TaskID := -1;
  frmTask.ShowModal;
  frmTask.Release;
  GetTasks(edtGlobalSearch.Text);
end;

procedure TfrmProgrammingTasks.Release1Click(Sender: TObject);
var
  frmAppReleaseView : TfrmAppReleaseView;
begin
  inherited;
  try
    frmAppReleaseView := TfrmAppReleaseView.Create(Self);
    frmAppReleaseView.ShowModal;
  finally
    frmAppReleaseView.Release;
  end;
end;

procedure TfrmProgrammingTasks.rgTasksClick(Sender: TObject);
begin
  inherited;
  case rgTasks.ItemIndex of
  0: sViewName := 'vAllTasks';
  1: sViewName := 'vHelpdeskTasks';
  2: sViewName := 'vProjectTasks';
  end;
  GetTasks(edtGlobalSearch.Text);
end;

procedure TfrmProgrammingTasks.ShowErrorBalloon(const Mess: string);
begin
  if TrayIcon1.Visible then
  begin
    TrayIcon1.IconIndex := 2;
    TrayIcon1.BalloonFlags := bfError;
    TrayIcon1.BalloonTitle := 'Error occurred';
    TrayIcon1.BalloonHint := 'Balloon Hint';
    TrayIcon1.ShowBalloonHint;
  end;
end;

procedure TfrmProgrammingTasks.ShowSuccessBalloon(const Mess: string);
begin
  if TrayIcon1.Visible then
  begin
    if Mess = 'New Helpdesk Request' then
      TrayIcon1.IconIndex := 18
    else
      TrayIcon1.IconIndex := 17;

    TrayIcon1.BalloonFlags := bfInfo;
    TrayIcon1.BalloonTitle := Mess;
    TrayIcon1.BalloonHint := 'Click Icon to Open';
    TrayIcon1.ShowBalloonHint;
  end;
  TrayIcon1.Refresh;
end;

procedure TfrmProgrammingTasks.Status1Click(Sender: TObject);
var
  frmStatus : TfrmStatus;
begin
  inherited;
  try
    frmStatus := TfrmStatus.Create(Self);
    frmStatus.ShowModal;
  finally
    frmStatus.Release;
  end;
end;

procedure TfrmProgrammingTasks.TrayIcon1Click(Sender: TObject);
begin
  inherited;
  TrayIcon1.Visible := False;
  ShowWindow(Application.Handle, SW_SHOWNORMAL);
  WindowState := wsNormal;
  SetWindowPos(Handle, HWND_TOPMOST,0,0,0,0,SWP_NOSIZE or SWP_NOMOVE);
  SetWindowPos(Handle, HWND_NOTOPMOST,0,0,0,0,SWP_NOSIZE or SWP_NOMOVE);
  GetTasks(edtGlobalSearch.Text);
end;

procedure TfrmProgrammingTasks.tvTasksCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmProject: TfrmProject;
  frmTask: TfrmTask;
  sTaskID: String;
begin
  inherited;
  if tvTasks.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvTasks.Controller.SelectedRecords[0].RecordIndex;

  Screen.Cursor := crSQLWait;
  try

    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if not(VarIsNull(tvTasks.DataController.GetValue(iRecordID, tvTasksProjectID.Index))) then
      begin

        if AColumn.DataBinding.FieldName = 'Project' then
        begin
        try
          frmProject := TfrmProject.Create(Self);
          frmProject.ProjectID := tvTasks.DataController.GetValue(iRecordID, tvTasksProjectID.Index);
          frmProject.ShowModal;
        finally
          frmProject.Free;
        end;
        end
        else
        if AColumn.DataBinding.FieldName = 'HasReleases' then
        begin
          try
            sTaskID := VarToStr(tvTasks.DataController.GetValue(iRecordID, tvTasksTaskID.Index));
            if Length(sTaskID) = 0 then
            begin
              MessageDlg('No tasks.', mtError, [mbOK], 0);
              Exit;
            end;

            frmAppRelease := TfrmAppRelease.Create(Self);
            frmAppRelease.ProjectID := tvTasks.DataController.GetValue(iRecordID, tvTasksProjectID.Index);
            frmAppRelease.TaskID := tvTasks.DataController.GetValue(iRecordID, tvTasksTaskID.Index);
            frmAppRelease.TaskDescription := tvTasks.DataController.GetValue(iRecordID, tvTasksTask.Index);
            frmAppRelease.ShowModal;
          finally
            frmAppRelease.Free;
          end;
        end
        else
        begin
          try
            frmTask := TfrmTask.Create(Self);
            frmTask.ProjectID := tvTasks.DataController.GetValue(iRecordID, tvTasksProjectID.Index);

            if VarIsNull(tvTasks.DataController.GetValue(iRecordID, tvTasksTaskID.Index)) then
              frmTask.TaskID := -1
            else
            begin
              sTaskID := tvTasks.DataController.GetValue(iRecordID, tvTasksTaskID.Index);
              frmTask.TaskID := tvTasks.DataController.GetValue(iRecordID, tvTasksTaskID.Index);
            end;
            frmTask.ShowModal;
          finally
            frmTask.Free;
          end;
        end;
      end;
      GetTasks(edtGlobalSearch.Text);
      if sTaskID <> '' then
      begin
        qryTasksView.Locate('TaskID',sTaskID);
        tvTasks.DataController.Search.Locate(tvTasksTaskID.Index, sTaskID);
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProgrammingTasks.tvTasksTaskStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  StatusColumn: TcxCustomGridTableItem;
begin
  inherited;
  StatusColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('TaskStatus');

  if (StatusColumn <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[StatusColumn.Index])) = 'NOT STARTED') then aStyle := dmProgrammingTasks.styNotStarted;
    if (UpperCase(VarToStr(ARecord.Values[StatusColumn.Index])) = 'IN PROCESS')  then aStyle := dmProgrammingTasks.styInProcess;
    if (UpperCase(VarToStr(ARecord.Values[StatusColumn.Index])) = 'COMPLETE')    then aStyle := dmProgrammingTasks.styComplete;
    if (UpperCase(VarToStr(ARecord.Values[StatusColumn.Index])) = 'CANCELLED')   then aStyle := dmProgrammingTasks.styCancelled;
    if (UpperCase(VarToStr(ARecord.Values[StatusColumn.Index])) = 'COMPLETE')    then aStyle := dmProgrammingTasks.styComplete;
    if (UpperCase(VarToStr(ARecord.Values[StatusColumn.Index])) = 'ON HOLD')     then aStyle := dmProgrammingTasks.styOnHold;
  end;
end;

end.
