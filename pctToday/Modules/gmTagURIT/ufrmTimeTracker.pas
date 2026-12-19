unit ufrmTimeTracker;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, htmltv, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.DateUtils,
  AdvSmoothCalendar, DBPlanner, Vcl.Menus, Planner, System.Actions,
  Vcl.ActnList, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.StrUtils,
  Vcl.PlatformDefaultStyleActnCtrls, System.UITypes, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.StdCtrls, cxButtons, Vcl.AppEvnts, cxControls,
  cxContainer, cxEdit, cxLabel;

type
  TTreeItem = Record
    TaskID: integer;
    ProjectID: integer;
    Requestor: String;
    RequestDate: TDateTime;
    DueDate: TDateTime;
    PHG: String;
    Status: String;
  end;

type
  TfrmTimeTracker = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    tvTasks: THTMLTreeview;
    datProjects: TFDQuery;
    datTasks: TFDQuery;
    cMonthCalendar: TAdvSmoothCalendar;
    dsTaskTime: TDataSource;
    DaySource: TDBDaySource;
    pmTree: TPopupMenu;
    ExpandAll1: TMenuItem;
    CollapseAll1: TMenuItem;
    pcDayWeek: TPageControl;
    tsDay: TTabSheet;
    pnTasks: TDBPlanner;
    tsWeek: TTabSheet;
    datTaskTime: TFDQuery;
    ActionManager1: TActionManager;
    ActionToolBar1: TActionToolBar;
    acSave: TAction;
    acCancel: TAction;
    datTaskTimeID: TFDAutoIncField;
    datTaskTimetagMainID: TIntegerField;
    datTaskTimeTaskDate: TSQLTimeStampField;
    datTaskTimeUserID: TStringField;
    datTaskTimeStartTime: TSQLTimeStampField;
    datTaskTimeEndTime: TSQLTimeStampField;
    datTaskTimeStatusID: TIntegerField;
    datTaskTimeCalcMinutesWorked: TIntegerField;
    datTaskTimeCalcHoursWorked: TFMTBCDField;
    datTaskTimeMinutesWorked: TIntegerField;
    datTaskTimeHoursWorked: TFMTBCDField;
    datTaskTimeDescription: TStringField;
    btnMaintenance: TcxButton;
    qryGetUser: TFDQuery;
    ApplicationEvents1: TApplicationEvents;
    TrayIcon1: TTrayIcon;
    acRefresh: TAction;
    cxLabel1: TcxLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvTasksChange(Sender: TObject; Node: TTreeNode);
    procedure tvTasksMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ExpandAll1Click(Sender: TObject);
    procedure CollapseAll1Click(Sender: TObject);
    procedure pcDayWeekChange(Sender: TObject);
    procedure pnTasksDragDropCell(Sender, Source: TObject; X, Y: Integer);
    procedure pnTasksDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure pnTasksItemDelete(Sender: TObject; Item: TPlannerItem);
    procedure pnTasksPlannerNext(Sender: TObject);
    procedure pnTasksPlannerPrev(Sender: TObject);
    procedure cMonthCalendarClick(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datTaskTimeNewRecord(DataSet: TDataSet);
    procedure datTaskTimeBeforePost(DataSet: TDataSet);
    procedure btnMaintenanceClick(Sender: TObject);
    procedure ApplicationEvents1Minimize(Sender: TObject);
    procedure TrayIcon1Click(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
  private
    FUserID: string;
    TreeItems: Array of TTreeItem;
    FShowDays, FMonthNumber, FCurrentWeek, FTaskID, FProjectID : integer;
    FTimeProjectID, FTimeTaskID: integer;
    procedure LoadTreeView;
    procedure AddTreeItem(const aIndex, aTaskID, aProjectID: integer;
      const aRequestor: string; const aRequestDate, aDueDate: TDateTime;
      const aPHG, aStatus: String);
    procedure GetTaskTime(const aUserID: string; const aStartDate, aEndDate: TDateTime);
    procedure UpdateHeaders;
    function GetUserID(): string;
    { Private declarations }
  public
    { Public declarations }
    property UserID: string read FUserID write FUserID;
  end;

var
  frmTimeTracker: TfrmTimeTracker;

implementation

{$R *.dfm}

uses udmtagTimeTracking, ufrmtagTimeTracking;

const
  ProjectFormat = 'Project: <b><font color="#2E2EFE">';
  HelpdeskFormat = '<b><font color="#2E2EFE">';
  GeneralFormat = '<b><font color="#2E2EFE">';
  TaskFormat = 'Task:<font color="clPurple">';
  TimeFormat = '<font color="clPurple">';
  StatusFormat = '<font color="#FE9A2E">';
  HTMLEnd = '</b></font>';

procedure TfrmTimeTracker.acCancelExecute(Sender: TObject);
begin
  datTaskTime.Cancel;
  datTaskTime.CancelUpdates;
  GetTaskTime(FUserID, StartOfTheWeek(Date), EndOfTheWeek(Date));
end;

procedure TfrmTimeTracker.acRefreshExecute(Sender: TObject);
begin
  if datTaskTime.State in dsEditModes then datTaskTime.Post;
  if datTaskTime.ChangeCount > 0 then datTaskTime.ApplyUpdates(0);

  try
    GetTaskTime(FUserID, StartOfTheWeek(Date), EndOfTheWeek(Date));
    DaySource.Day := Date();
    cMonthCalendar.SelectedDate := Date();
    UpdateHeaders;
  finally
    Screen.Cursor := crDefault;
  end;
  LoadTreeView;
end;

procedure TfrmTimeTracker.acSaveExecute(Sender: TObject);
begin
  if datTaskTime.State in dsEditModes then datTaskTime.Post;
  if datTaskTime.ChangeCount > 0 then datTaskTime.ApplyUpdates(0);
  GetTaskTime(FUserID, StartOfTheWeek(Date), EndOfTheWeek(Date));
end;

procedure TfrmTimeTracker.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datTaskTime.Active and ((datTaskTime.State in dsEditModes) or (datTaskTime.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmTimeTracker.AddTreeItem(const aIndex, aTaskID,
  aProjectID: integer; const aRequestor: string; const aRequestDate,
  aDueDate: TDateTime; const aPHG, aStatus: String);
begin
  SetLength(TreeItems, aIndex + 1);
  with TreeItems[aIndex] do
  begin
    TaskID := aTaskID;
    ProjectID := aProjectID;
    Requestor := aRequestor;
    RequestDate := aRequestDate;
    DueDate := aDueDate;
    PHG := aPHG;
    Status := aStatus;
  end;
end;

procedure TfrmTimeTracker.ApplicationEvents1Minimize(Sender: TObject);
begin
  ShowWindow(Application.Handle, SW_HIDE);
  TrayIcon1.Visible := True;
end;

procedure TfrmTimeTracker.btnMaintenanceClick(Sender: TObject);
var
  frmtagTimeTracking: TfrmtagTimeTracking;
begin
  frmtagTimeTracking := TfrmtagTimeTracking.Create(Self);
  try
    frmtagTimeTracking.ShowModal;
  finally
    frmtagTimeTracking.Release;
  end;
end;

procedure TfrmTimeTracker.cMonthCalendarClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  try
    if FCurrentWeek <> WeekOf(cMonthCalendar.SelectedDate) then
    begin
      GetTaskTime(FUserID, StartOfTheWeek(cMonthCalendar.SelectedDate),
                  EndOfTheWeek(cMonthCalendar.SelectedDate));
      FCurrentWeek := WeekOf(cMonthCalendar.SelectedDate);
    end;

    case FShowDays of
      1: begin
          DaySource.Day := cMonthCalendar.SelectedDate;
      end;
      7: begin
          DaySource.Day := StartOfTheWeek(cMonthCalendar.SelectedDate);
      end;
    end;
    UpdateHeaders;

    if FMonthNumber <> MonthOfTheYear(cMonthCalendar.SelectedDate) then
    begin
      FMonthNumber := MonthOfTheYear(cMonthCalendar.SelectedDate);
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmTimeTracker.CollapseAll1Click(Sender: TObject);
begin
  tvTasks.FullCollapse;
end;

procedure TfrmTimeTracker.datTaskTimeBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('TaskDate').AsDateTime := DataSet.FieldByName('StartTime').AsDateTime;
end;

procedure TfrmTimeTracker.datTaskTimeNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('tagMainID').AsInteger := FTaskID;
  DataSet.FieldByName('UserID').AsString := FUserID;
end;

procedure TfrmTimeTracker.ExpandAll1Click(Sender: TObject);
begin
  tvTasks.FullExpand;
end;

procedure TfrmTimeTracker.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datTaskTime.State in dsEditModes then datTaskTime.Post;
  if datTaskTime.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datTaskTime.ApplyUpdates(0)
    else
    begin
      datTaskTime.CancelUpdates;
    end;
  end;
end;

procedure TfrmTimeTracker.FormCreate(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  Application.ProcessMessages;
  FShowDays := 1;
  FCurrentWeek := WeekOf(Date);
  FMonthNumber := MonthOfTheYear(Date);
  if Length(FUserID) = 0 then
    FUserID := GetUserID;
end;

procedure TfrmTimeTracker.FormShow(Sender: TObject);
begin
  try
    GetTaskTime(FUserID, StartOfTheWeek(Date), EndOfTheWeek(Date));
    DaySource.Day := Date();
    cMonthCalendar.SelectedDate := Date();
    UpdateHeaders;
  finally
    Screen.Cursor := crDefault;
  end;
  LoadTreeView;
end;

procedure TfrmTimeTracker.GetTaskTime(const aUserID: string; const aStartDate,
  aEndDate: TDateTime);
begin
  datTaskTime.Close;
  datTaskTime.ParamByName('UserID').AsString := aUserID;
  datTaskTime.ParamByName('StartWeek').AsDateTime := aStartDate;
  datTaskTime.ParamByName('EndWeek').AsDateTime :=  aEndDate;
  datTaskTime.Open();
end;

function TfrmTimeTracker.GetUserID: string;
begin
  Result := '';
  var sCurrentUser := GetEnvironmentVariable('UserName');
  if ContainsText(sCurrentUser,'SQLDEV03') then
    sCurrentUser := 'PCTINTERNAL\David-Thomson';

  qryGetUser.Close;
  qryGetUser.ParamByName('WindowsAuth').AsString := sCurrentUser;
  qryGetUser.Open();
  if qryGetUser.RecordCount = 1 then
    Result := qryGetUser.FieldByName('UserID').AsString;

  Self.Caption := 'Time Tracker: '+Result;
  qryGetUser.Close;
end;

procedure TfrmTimeTracker.LoadTreeView;
var
  ProjectNode, TaskNode : TTreeNode;
  FType: String;
begin
  tvTasks.BeginUpdate;
  tvTasks.Items.Clear;
  datProjects.Close;
  try
    datProjects.Open;
    datProjects.First;
    while not datProjects.Eof do
    begin
      FType := ProjectFormat;

      datTasks.Close;
      datTasks.ParamByName('UserID').AsString := FUserID;
      datTasks.ParamByName('ProjectID').AsInteger := datProjects.FieldByName('ProjectID').AsInteger;
      datTasks.Open;

      if datTasks.RecordCount > 0 then
      begin
        ProjectNode :=
          tvTasks.Items.Add
            (nil,FType+datProjects.FieldByName('Description').AsString);
        AddTreeItem(ProjectNode.AbsoluteIndex,
                    datProjects.FieldByName('TaskID').AsInteger,
                    datProjects.FieldByName('TaskID').AsInteger,
                    datProjects.FieldByName('Requestor').AsString,
                    datProjects.FieldByName('RequestDate').AsDateTime,
                    datProjects.FieldByName('DueDate').AsDateTime,
                    datProjects.FieldByName('Type').AsString,
                    datProjects.FieldByName('Status').AsString);
        datTasks.First;
        while not datTasks.Eof do
        begin
          TaskNode :=
            tvTasks.Items.AddChild
              (ProjectNode,TaskFormat+datTasks.FieldByName('Description').AsString+htmlend +
              Statusformat+' ('+datTasks.FieldByName('Status').AsString+')'+htmlend);
          AddTreeItem(TaskNode.AbsoluteIndex,
                      datTasks.FieldByName('TaskID').AsInteger,
                      datTasks.FieldByName('FKProjectID').AsInteger,
                      datTasks.FieldByName('Requestor').AsString,
                      datTasks.FieldByName('RequestDate').AsDateTime,
                      datTasks.FieldByName('DueDate').AsDateTime,
                      datTasks.FieldByName('Type').AsString,
                      datTasks.FieldByName('Status').AsString);
          datTasks.Next;
        end;
      end;
      datProjects.Next;
    end;
  finally
    datTasks.Close;
    datProjects.Close;
    if Assigned(TreeItems) then
    begin
      FTaskID := TreeItems[0].TaskID;
      FProjectID := TreeItems[0].ProjectID;
//      lbRequestor.Caption := TreeItems[0].Requestor;
//      lbRequestDate.Caption := DateToStr(TreeItems[0].RequestDate);
//      lbDueDate.Caption := DateToStr(TreeItems[0].DueDate);
    end;
    tvTasks.EndUpdate;
  end;

end;

procedure TfrmTimeTracker.pcDayWeekChange(Sender: TObject);
begin
  if pcDayWeek.ActivePage = tsDay then
  begin
    DaySource.Day := cMonthCalendar.SelectedDate;
    FShowDays := 1;
    pnTasks.Parent := tsDay;
    pnTasks.Balloon.Enable := False;
  end;

  if pcDayWeek.ActivePage = tsWeek then
  begin
    DaySource.Day := StartOfTheWeek(cMonthCalendar.SelectedDate);
    FShowDays := 7;
    pnTasks.Parent := tsWeek;
    pnTasks.Balloon.Enable := True;
  end;

  with pnTasks do
  begin
    Positions := FShowDays;
    PositionWidth := (Width - Sidebar.Width - 20) div FShowDays;
  end;
  DaySource.NumberOfDays := FShowDays;
  UpdateHeaders;
end;

procedure TfrmTimeTracker.pnTasksDragDropCell(Sender, Source: TObject; X,
  Y: Integer);
begin
  pnTasks.Items.Selected:=nil;
  pnTasks.SelectCells(Y,Y,x);

  if pnTasks.Items.HasItem(pnTasks.SelItemBegin, pnTasks.SelItemEnd, pnTasks.SelPosition) then
  begin
    ShowMessage('Cannot create item.'#13#10'Selected period already contains an item without overlap !');
    Exit;
  end;

  pnTasks.Items.BeginUpdate;
  with (pnTasks.CreateItemAtSelection) do
  begin
    if (Source is THTMLTreeView) then Text.Add((Source as THTMLTreeView).Selected.Text);
    FixedPos := False;
    FixedSize := False;
    Update;
  end;
  pnTasks.Items.EndUpdate;
end;

procedure TfrmTimeTracker.pnTasksDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  if (Source is THTMLTreeView) then
    Accept := True
  else
    Accept := False;
end;

procedure TfrmTimeTracker.pnTasksItemDelete(Sender: TObject;
  Item: TPlannerItem);
begin
  pnTasks.FreeItem(Item);
end;

procedure TfrmTimeTracker.pnTasksPlannerNext(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  try
    if FCurrentWeek <> WeekOf(DaySource.Day) then
    begin
      GetTaskTime(FUserID, StartOfTheWeek(DaySource.Day), EndOfTheWeek(DaySource.Day));
      FCurrentWeek := WeekOf(DaySource.Day);
    end;
    case FShowDays of
      1: begin
        cMonthCalendar.SelectedDate := cMonthCalendar.SelectedDate + 1;
        DaySource.Day := cMonthCalendar.SelectedDate;
      end;
      7: begin
        cMonthCalendar.SelectedDate := cMonthCalendar.SelectedDate + 7;
        DaySource.Day := StartOfTheWeek(cMonthCalendar.SelectedDate);
      end;
    end;
  finally
    UpdateHeaders;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmTimeTracker.pnTasksPlannerPrev(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  try
    if FCurrentWeek <> WeekOf(DaySource.Day) then
    begin
      GetTaskTime(FUserID, StartOfTheWeek(DaySource.Day), EndOfTheWeek(DaySource.Day));
      FCurrentWeek := WeekOf(DaySource.Day);
    end;
    case FShowDays of
      1: begin
        cMonthCalendar.SelectedDate := cMonthCalendar.SelectedDate - 1;
        DaySource.Day := cMonthCalendar.SelectedDate;
      end;
      7: begin
        cMonthCalendar.SelectedDate := cMonthCalendar.SelectedDate - 7;
        DaySource.Day := StartOfTheWeek(cMonthCalendar.SelectedDate);
      end;
    end;
  finally
    UpdateHeaders;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmTimeTracker.TrayIcon1Click(Sender: TObject);
begin
  TrayIcon1.Visible := False;
  WindowState := wsNormal;
  SetWindowPos(Handle, HWND_TOPMOST,0,0,0,0,SWP_NOSIZE or SWP_NOMOVE);
  SetWindowPos(Handle, HWND_NOTOPMOST,0,0,0,0,SWP_NOSIZE or SWP_NOMOVE);
  ShowWindow(Application.Handle, SW_SHOWNORMAL);
end;

procedure TfrmTimeTracker.tvTasksChange(Sender: TObject; Node: TTreeNode);
begin
  FTaskID := TreeItems[Node.AbsoluteIndex].TaskID;

  if Node.Parent = nil then
    FProjectID := TreeItems[Node.AbsoluteIndex].TaskID
  else
    FProjectID := TreeItems[Node.AbsoluteIndex].ProjectID;

  FTimeProjectID := FProjectID;
  FTimeTaskID := FTaskID;
end;

procedure TfrmTimeTracker.tvTasksMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if tvTasks.Selected = nil then exit;
  begin
    if Button = mbLeft then  { drag only if left button pressed }
      with Sender as THTMLTreeView do
        begin
          BeginDrag(False);  { if so, drag it }
        end;
  end;
end;

procedure TfrmTimeTracker.UpdateHeaders;
begin
  pnTasks.Header.Captions.Clear;
  pnTasks.Header.Captions.Add('');

  for var i := 0 to FShowDays - 1 do
  begin
    if FShowDays = 1 then
      pnTasks.Header.Captions.Add(FormatDateTime('DDDD'+#10#13 +' mm/dd/yyyy',DaySource.Day+i));
    if FShowDays = 7 then
      pnTasks.Header.Captions.Add(FormatDateTime('DDD'+#10#13 +' dd',DaySource.Day+i));
  end;

  pnTasks.Positions := FShowDays;
  var theDate := FormatDateTime('     dddd - mmmm, yyyy',DaySource.Day);
  pnTasks.Caption.Title := TimeFormat + theDate + HTMLEnd
end;

end.
