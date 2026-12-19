unit uTimeMaintenance;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, AdvSmoothCalendar, ADODB, DBClient, Provider, DBPlanner,
  VclTee.TeeGDIPlus, Data.DB, Vcl.Menus, VCLTee.TeEngine, VCLTee.Series,
  VCLTee.TeeProcs, VCLTee.Chart, VCLTee.DBChart, Planner, Vcl.ComCtrls,
  Vcl.ExtCtrls, AdvPanel, htmltv, DateUtils;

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
  TTimeLogForm = class(TForm)
    plTasks: TPanel;
    plPlanner: TPanel;
    plBottom: TPanel;
    btnClose: TButton;
    plTasksList: TPanel;
    btnSave: TButton;
    dsTasks: TDataSource;
    tblTasks: TADODataSet;
    ds: TADODataSet;
    dsTaskTime: TDataSource;
    DaySource: TDBDaySource;
    BoldDate: TADODataSet;
    dspBoldDate: TDataSetProvider;
    cdsBoldDate: TClientDataSet;
    pcDayWeek: TPageControl;
    tsDay: TTabSheet;
    tsWeek: TTabSheet;
    pnTasks: TDBPlanner;
    tblProjects: TADODataSet;
    dsProjects: TDataSource;
    plTaskDetail: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    lbRequestDate: TLabel;
    lbDueDate: TLabel;
    lbRequestor: TLabel;
    cmd: TADOCommand;
    tblTimeSummary: TADODataSet;
    tvTasks: THTMLTreeview;
    dspProjects: TDataSetProvider;
    dspTasks: TDataSetProvider;
    cdsProjects: TClientDataSet;
    cdsTasks: TClientDataSet;
    Splitter1: TSplitter;
    plCalendar: TPanel;
    DBChart1: TDBChart;
    Series2: TPieSeries;
    Splitter2: TSplitter;
    MonthCalendar: TAdvSmoothCalendar;
    AdvPanel1: TAdvPanel;
    rgStatus: TRadioGroup;
    pmTree: TPopupMenu;
    ExpandAll1: TMenuItem;
    CollapseAll1: TMenuItem;
    TaskTimeLog: TADODataSet;
    dspTaskTimeLog: TDataSetProvider;
    cdsTaskTimeLog: TClientDataSet;
    GuidField1: TGuidField;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    DateTimeField1: TDateTimeField;
    DateTimeField2: TDateTimeField;
    IntegerField3: TIntegerField;
    cdsTaskTimeDescription: TStringField;
    procedure btnCloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure tvTasksMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvTasksChange(Sender: TObject; Node: TTreeNode);
    procedure pnTasksDragDropCell(Sender, Source: TObject; X, Y: Integer);
    procedure pnTasksDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure pnTasksPlannerNext(Sender: TObject);
    procedure pnTasksPlannerPrev(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure pnTasksItemDelete(Sender: TObject; Item: TPlannerItem);
    procedure pcDayWeekChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbShowAllClick(Sender: TObject);
    procedure MonthCalendarClick(Sender: TObject);
    procedure MonthCalendarDateFill(Sender: TObject; AFill: TGDIPFill;
      AFont: TFont; Date: TDateTime; DateKind: TAdvSmoothCalendarDateKind);
    procedure rgStatusChange(Sender: TObject; ButtonIndex: Integer);
    procedure ExpandAll1Click(Sender: TObject);
    procedure CollapseAll1Click(Sender: TObject);
    procedure cdsTaskTimeLogAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsTaskTimeLogBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsTaskTimeLogCalcFields(DataSet: TDataSet);
    procedure cdsTaskTimeLogNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    ShowDays : integer;
    FOwnerID, FTaskID, FProjectID : integer;
    TreeItems: Array of TTreeItem;
    MonthNumber: integer;
    CurrentWeek : integer;
    procedure AddTreeItem(const aIndex, aTaskID, aProjectID: integer;
      const aRequestor: string; const aRequestDate, aDueDate: TDateTime;
      const aPHG, aStatus: String);
    procedure LoadTreeView;
    procedure GetDataforMonth(const aMonth: integer);
    procedure GetTaskTime(const aOwnerID: integer; const aStartDate, aEndDate: TDateTime);
    procedure UpdateHeaders;
  public
    { Public declarations }
    constructor Create(const aOwnerID: integer);
  end;

var
  TimeLogForm: TTimeLogForm;

implementation

uses dmtagTimeTracking;

{$R *.dfm}

const
  ProjectFormat = 'Project: <b><font color="#2E2EFE">';
  HelpdeskFormat = '<b><font color="#2E2EFE">';
  GeneralFormat = '<b><font color="#2E2EFE">';
  TaskFormat = 'Task:<font color="clPurple">';
  TimeFormat = '<font color="clPurple">';
  StatusFormat = '<font color="#FE9A2E">';
  HTMLEnd = '</b></font>';

procedure TTimeLogForm.AddTreeItem(const aIndex, aTaskID, aProjectID: integer;
  const aRequestor: string; const aRequestDate, aDueDate: TDateTime;
  const aPHG, aStatus: String);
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

procedure TTimeLogForm.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TTimeLogForm.btnSaveClick(Sender: TObject);
begin
  if cdsTaskTimeLog.State in [dsEdit, dsInsert] then cdsTaskTimeLog.Post;
  if cdsTaskTimeLog.ChangeCount > 0  then cdsTaskTimeLog.ApplyUpdates(0);

  Close;
end;

procedure TTimeLogForm.cbShowAllClick(Sender: TObject);
begin
  LoadTreeView;
end;

procedure TTimeLogForm.cdsTaskTimeLogAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  UpdateActuals;
end;

procedure TTimeLogForm.cdsTaskTimeLogBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  cdsTaskTimeLogChanges.Data := cdsTaskTimeLog.Delta;
end;

procedure TTimeLogForm.cdsTaskTimeLogCalcFields(DataSet: TDataSet);
var
  ProjectID, TaskID: integer;
begin
  ProjectID := DataSet.FieldByName('FKProjectID').AsInteger;
  TaskID := DataSet.FieldByName('FKTaskID').AsInteger;

//  <I><FONT color="#008000">Project</FONT></I>

  DataSet.FieldByName('Description').AsString :=
    GetTaskDescription(TaskID)+ '<I><FONT color="#008000"> ('+
    GetProjectDescription(ProjectID) + ')</FONT></I>';
end;

procedure TTimeLogForm.cdsTaskTimeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('FKProjectID').AsInteger := FTimeProjectID;
  DataSet.FieldByName('FKTaskID').AsInteger := FTimeTaskID;
  DataSet.FieldByName('FKOwnerID').AsInteger := UserID;
end;

procedure TTimeLogForm.CollapseAll1Click(Sender: TObject);
begin
  tvTasks.FullCollapse;
end;

constructor TTimeLogForm.Create(const aOwnerID: integer);
begin
  inherited Create(Application);
  FOwnerID := aOwnerID;
end;

procedure TTimeLogForm.ExpandAll1Click(Sender: TObject);
begin
  tvTasks.FullExpand;
end;

procedure TTimeLogForm.pnTasksDragDropCell(Sender, Source: TObject; X, Y: Integer);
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

procedure TTimeLogForm.pnTasksDragOver(Sender, Source: TObject; X, Y: Integer;
  State: TDragState; var Accept: Boolean);
begin
  if (Source is THTMLTreeView) then
    Accept := True
  else
    Accept := False;
end;

procedure TTimeLogForm.pnTasksItemDelete(Sender: TObject; Item: TPlannerItem);
begin
  pnTasks.FreeItem(Item);
end;

procedure TTimeLogForm.pnTasksPlannerNext(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  try
    if CurrentWeek <> WeekOf(DaySource.Day) then
    begin
      GetTaskTime(FOwnerID, StartOfTheWeek(DaySource.Day), EndOfTheWeek(DaySource.Day));
      CurrentWeek := WeekOf(DaySource.Day);
    end;
    case ShowDays of
      1: begin
        MonthCalendar.SelectedDate := MonthCalendar.SelectedDate + 1;
        DaySource.Day := MonthCalendar.SelectedDate;
      end;
      7: begin
        MonthCalendar.SelectedDate := MonthCalendar.SelectedDate + 7;
        DaySource.Day := StartOfTheWeek(MonthCalendar.SelectedDate);
      end;
    end;
  finally
    UpdateHeaders;
    Screen.Cursor := crDefault;
  end;
end;

procedure TTimeLogForm.pnTasksPlannerPrev(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  try
    if CurrentWeek <> WeekOf(DaySource.Day) then
    begin
      GetTaskTime(FOwnerID, StartOfTheWeek(DaySource.Day), EndOfTheWeek(DaySource.Day));
      CurrentWeek := WeekOf(DaySource.Day);
    end;
    case ShowDays of
      1: begin
        MonthCalendar.SelectedDate := MonthCalendar.SelectedDate - 1;
        DaySource.Day := MonthCalendar.SelectedDate;
      end;
      7: begin
        MonthCalendar.SelectedDate := MonthCalendar.SelectedDate - 7;
        DaySource.Day := StartOfTheWeek(MonthCalendar.SelectedDate);
      end;
    end;
  finally
    UpdateHeaders;
    Screen.Cursor := crDefault;
  end;
end;

procedure TTimeLogForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if dmTM.cdsTaskTimeLog.State in [dsEdit, dsInsert] then dmTM.cdsTaskTimeLog.Post;
  if dmTM.cdsTaskTimeLog.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to keep them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      dmTM.cdsTaskTimeLog.ApplyUpdates(0);
    end
    else
    begin
      dmTM.cdsTaskTimeLog.CancelUpdates;
    end;
  end;

  dmTM.cdsTaskTimeLog.Close;
end;

procedure TTimeLogForm.FormCreate(Sender: TObject);
begin
//  FOwnerID := dmTM.UserID;
  Screen.Cursor := crHourGlass;
  Application.ProcessMessages;
  ShowDays := 1;
  CurrentWeek := WeekOf(Date);
  MonthNumber := MonthOfTheYear(Date);
  try
    GetDataForMonth(MonthNumber);
    GetTaskTime(FOwnerID, StartOfTheWeek(Date), EndOfTheWeek(Date));
    rgStatus.OnChange(Self,1);
    DaySource.Day := Date();
    MonthCalendar.SelectedDate := Date();
    UpdateHeaders;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TTimeLogForm.GetDataforMonth(const aMonth: integer);
begin
  tblTimeSummary.Close;
  tblTimeSummary.Parameters[0].Value := aMonth;
  tblTimeSummary.Parameters[1].Value := aMonth;
  tblTimeSummary.Parameters[2].Value := FOwnerID;
  tblTimeSummary.Open;

//  cdsTaskTime.Close;
//  TaskTime.Parameters.ParamByName('Month').Value := aMonth;
//  cdsTaskTime.Open;
end;

procedure TTimeLogForm.GetTaskTime(const aOwnerID: integer; const aStartDate,
  aEndDate: TDateTime);
begin
  dmTM.cdsTaskTimeLog.Close;
  dmTM.TaskTimeLog.Parameters.ParamByName('OwnerID').Value := aOwnerID;
  dmTM.TaskTimeLog.Parameters.ParamByName('StartWeek').Value := aStartDate;
  dmTM.TaskTimeLog.Parameters.ParamByName('EndWeek').Value :=  aEndDate;
  dmTM.cdsTaskTimeLog.Open;
end;

procedure TTimeLogForm.rgStatusChange(Sender: TObject;
  ButtonIndex: Integer);
begin
  case ButtonIndex of
    0: begin
        cdsTasks.Filter :=
          '(Status = ' + QuotedStr('Not Started')+ ')';
    end;
    1: begin
        cdsTasks.Filter :=
          '(Status = ' + QuotedStr('WIP') + ')';
    end;
    2: begin
        cdsTasks.Filter :=
          '(Status = ' + QuotedStr('Completed') + ')';
    end;
    3: begin
        cdsTasks.Filter :=
          '(Status = ' + QuotedStr('Cancelled') + ')';
    end;
    4: begin
        cdsTasks.Filter :=
          '(Status = ' + QuotedStr('Pending') + ')';
    end;
    5: begin
        cdsTasks.Filter := '';
    end;
    6: begin
        cdsTasks.Filter := '(Touched = 1)';
    end;
    7: begin
        cdsTasks.Filter := '(Status = ' + QuotedStr('Reoccurring') + ')';
    end;
  end;
  cdsTasks.Filtered := True;
  LoadTreeView;
end;

procedure TTimeLogForm.LoadTreeView;
var
  ProjectNode, TaskNode : TTreeNode;
  FType: String;
begin
  tvTasks.BeginUpdate;
  tvTasks.Items.Clear;
  cdsProjects.Close;
  tblProjects.Parameters[0].Value := FOwnerID;
  try
    cdsProjects.Open;
    cdsProjects.First;
    while not cdsProjects.Eof do
    begin
      FType := ProjectFormat;

      cdsTasks.Close;
      tblTasks.Parameters[0].Value := FOwnerID;
      tblTasks.Parameters[1].Value := cdsProjects.FieldByName('TaskID').AsInteger;
      cdsTasks.Open;

      if cdsTasks.RecordCount > 0 then
      begin
        ProjectNode :=
          tvTasks.Items.Add
            (nil,FType+cdsProjects.FieldByName('Description').AsString);
//              Statusformat+' ('+cdsProjects.FieldByName('Status').AsString+')'+htmlend);
//              Statusformat+' (Status: '+cdsProjects.FieldByName('Status').AsString+')'+htmlend);
        AddTreeItem(ProjectNode.AbsoluteIndex,
                    cdsProjects.FieldByName('TaskID').AsInteger,
                    cdsProjects.FieldByName('TaskID').AsInteger,
                    cdsProjects.FieldByName('Requestor').AsString,
                    cdsProjects.FieldByName('RequestDate').AsDateTime,
                    cdsProjects.FieldByName('DueDate').AsDateTime,
                    cdsProjects.FieldByName('Type').AsString,
                    cdsProjects.FieldByName('Status').AsString);
        cdsTasks.First;
        while not cdsTasks.Eof do
        begin
          TaskNode :=
            tvTasks.Items.AddChild
              (ProjectNode,TaskFormat+cdsTasks.FieldByName('Description').AsString+htmlend +
              Statusformat+' ('+cdsTasks.FieldByName('Status').AsString+')'+htmlend);
          AddTreeItem(TaskNode.AbsoluteIndex,
                      cdsTasks.FieldByName('TaskID').AsInteger,
                      cdsTasks.FieldByName('FKProjectID').AsInteger,
                      cdsTasks.FieldByName('Requestor').AsString,
                      cdsTasks.FieldByName('RequestDate').AsDateTime,
                      cdsTasks.FieldByName('DueDate').AsDateTime,
                      cdsTasks.FieldByName('Type').AsString,
                      cdsTasks.FieldByName('Status').AsString);
          cdsTasks.Next;
        end;
      end;
      cdsProjects.Next;
    end;
  finally
    tblTasks.Close;
    tblProjects.Close;
    if Assigned(TreeItems) then
    begin
      FTaskID := TreeItems[0].TaskID;
      FProjectID := TreeItems[0].ProjectID;
      lbRequestor.Caption := TreeItems[0].Requestor;
      lbRequestDate.Caption := DateToStr(TreeItems[0].RequestDate);
      lbDueDate.Caption := DateToStr(TreeItems[0].DueDate);
    end;
    tvTasks.EndUpdate;
  end;
end;

procedure TTimeLogForm.MonthCalendarClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  try
    if CurrentWeek <> WeekOf(MonthCalendar.SelectedDate) then
    begin
      GetTaskTime(FOwnerID, StartOfTheWeek(MonthCalendar.SelectedDate),
                  EndOfTheWeek(MonthCalendar.SelectedDate));
      CurrentWeek := WeekOf(MonthCalendar.SelectedDate);
    end;

    case ShowDays of
      1: begin
          DaySource.Day := MonthCalendar.SelectedDate;
      end;
      7: begin
          DaySource.Day := StartOfTheWeek(MonthCalendar.SelectedDate);
      end;
    end;
    UpdateHeaders;

    if MonthNumber <> MonthOfTheYear(MonthCalendar.SelectedDate) then
    begin
      MonthNumber := MonthOfTheYear(MonthCalendar.SelectedDate);
      GetDataForMonth(MonthNumber);
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TTimeLogForm.MonthCalendarDateFill(Sender: TObject; AFill: TGDIPFill;
  AFont: TFont; Date: TDateTime; DateKind: TAdvSmoothCalendarDateKind);
begin
  cdsBoldDate.Open;
  while not cdsBoldDate.Eof do
  begin
    if Date = cdsBoldDate.FieldByName('BoldDate').AsDateTime then
    begin
      AFill.Opacity := 255;
      AFill.Color := clTeal;
      AFill.OpacityTo := 100;
      AFill.ColorTo := clGreen;
      AFill.ColorMirror := clNone;
      AFill.GradientMirrorType := gtNone;
      AFont.Color := clWhite;
//      AFont.Size := 12;
    end;
    cdsBoldDate.Next;
  end;
  cdsBoldDate.Close;
end;

procedure TTimeLogForm.pcDayWeekChange(Sender: TObject);
begin
  if pcDayWeek.ActivePage = tsDay then
  begin
    DaySource.Day := MonthCalendar.SelectedDate;
    ShowDays := 1;
    pnTasks.Parent := tsDay;
    pnTasks.Balloon.Enable := False;
  end;

  if pcDayWeek.ActivePage = tsWeek then
  begin
    DaySource.Day := StartOfTheWeek(MonthCalendar.SelectedDate);
    ShowDays := 7;
    pnTasks.Parent := tsWeek;
    pnTasks.Balloon.Enable := True;
  end;

  with pnTasks do
  begin
    Positions := ShowDays;
    PositionWidth := (Width - Sidebar.Width - 20) div ShowDays;
  end;
  DaySource.NumberOfDays := ShowDays;
  UpdateHeaders;
end;

procedure TTimeLogForm.tvTasksChange(Sender: TObject; Node: TTreeNode);
begin
  FTaskID := TreeItems[Node.AbsoluteIndex].TaskID;

  if Node.Parent = nil then
    FProjectID := TreeItems[Node.AbsoluteIndex].TaskID
  else
    FProjectID := TreeItems[Node.AbsoluteIndex].ProjectID;


  lbRequestor.Caption := TreeItems[Node.AbsoluteIndex].Requestor;
  lbRequestDate.Caption := DateToStr(TreeItems[Node.AbsoluteIndex].RequestDate);
  lbDueDate.Caption := DateToStr(TreeItems[Node.AbsoluteIndex].DueDate);
  dmTM.TimeProjectID := FProjectID;
  dmTM.TimeTaskID := FTaskID;
end;

procedure TTimeLogForm.tvTasksMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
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

procedure TTimeLogForm.UpdateHeaders;
var
  i : integer;
  theDate: string;
begin
  pnTasks.Header.Captions.Clear;
  pnTasks.Header.Captions.Add('');

  for i := 0 to ShowDays - 1 do
  begin
    if ShowDays = 1 then
      pnTasks.Header.Captions.Add(FormatDateTime('DDDD'+#10#13 +' mm/dd/yyyy',DaySource.Day+i));
    if ShowDays = 7 then
      pnTasks.Header.Captions.Add(FormatDateTime('DDD'+#10#13 +' dd',DaySource.Day+i));
  end;

  theDate := FormatDateTime('     mmmm, yyyy',DaySource.Day);
  pnTasks.Caption.Title := TimeFormat + theDate + HTMLEnd
end;


end.
