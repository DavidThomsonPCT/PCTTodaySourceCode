unit uTimeSheet;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, Grids, DBGrids, Planner, ComCtrls,
  JvDBTreeView, ExtCtrls, Menus, StdCtrls, DBPlanner, DBCtrls, Buttons,
  DateUtils, DBClient, Provider, RecError, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, JvExComCtrls;

type
  TTimeSheetForm = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    dsTask: TDataSource;
    dsReoccurr: TDataSource;
    Panel3: TPanel;
    Label1: TLabel;
    dbProjectTree: TJvDBTreeView;
    Panel4: TPanel;
    lbHelpdesk: TLabel;
    dbReOccurrTree: TJvDBTreeView;
    Splitter1: TSplitter;
    DBPlanner1: TDBPlanner;
    DBDaySource1: TDBDaySource;
    dsDayTime: TDataSource;
    StatusBar1: TStatusBar;
    btnSave: TButton;
    btnExit: TButton;
    pmProject: TPopupMenu;
    ExpandAll1: TMenuItem;
    CollapseAll1: TMenuItem;
    adoDayTime: TFDQuery;
    adoTask: TFDQuery;
    adoReOccurr: TFDQuery;
    ds: TFDQuery;
    procedure cdsDayTimeAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure Planner1DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure FormActivate(Sender: TObject);
    procedure DBPlanner1DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure DBPlanner1DragDropCell(Sender, Source: TObject; X,
      Y: Integer);
    procedure DBPlanner1ItemDelete(Sender: TObject; Item: TPlannerItem);
    procedure DBPlanner1PlannerNext(Sender: TObject);
    procedure DBPlanner1PlannerPrev(Sender: TObject);
    procedure dbProjectTreeMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure dbReOccurrTreeMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsDayTimeReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cdsDayTimeCalcFields(DataSet: TDataSet);
    procedure btnSaveClick(Sender: TObject);
    procedure btnExitClick(Sender: TObject);
    procedure DBPlanner1ItemSelect(Sender: TObject; Item: TPlannerItem);
    procedure adoReOccurrAfterOpen(DataSet: TDataSet);
    procedure ExpandAll1Click(Sender: TObject);
    procedure CollapseAll1Click(Sender: TObject);
    procedure adoDayTimeNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    ShowDays : string;
    FUserID: integer;
    fmonth: integer;
    FtagMainID: integer;
    procedure UpdateHeaders;
    procedure HowLong(atotalMinutes: integer; var aDays, aHours, aMinutes: integer);
    procedure ShowTimes(aTaskID:integer);
    function GetProjectDescription(aID: integer): string;
    function GetTaskDescription(aID: integer): string;
  public
    { Public declarations }
    property tagMainID: integer read FtagMainID write FtagMainID;
    property UserID: string read FUserID write FUserID;
  end;

var
  TimeSheetForm: TTimeSheetForm;

implementation

uses udmtagTimeTracking;

{$R *.dfm}

procedure TTimeSheetForm.Planner1DragOver(Sender, Source: TObject; X, Y: Integer;
  State: TDragState; var Accept: Boolean);
begin
  if Source is TJvDBTreeView then
    Accept := True
  else
    Accept := False;
end;

procedure TTimeSheetForm.DBPlanner1DragOver(Sender, Source: TObject; X, Y: Integer;
  State: TDragState; var Accept: Boolean);
begin
  if (Source is TJvDBTreeView) or (Source is TLabel) then
    Accept := True
  else
    Accept := False;
end;

procedure TTimeSheetForm.DBPlanner1DragDropCell(Sender, Source: TObject; X,
  Y: Integer);
begin
  if (Source is TJvDBTreeView) then

  DBPlanner1.Items.Selected:=nil;
  DBPlanner1.SelectCells(Y,Y,0);

  if DBPlanner1.Items.HasItem(DBPlanner1.SelItemBegin,DBPlanner1.SelItemEnd,DBPlanner1.SelPosition) then
  begin
    ShowMessage('Cannot create item.'#13#10'Selected period already contains an item without overlap !');
    Exit;
  end;

  DBPlanner1.Items.BeginUpdate;
  with (DBPlanner1.CreateItemAtSelection) do
  begin
    if (Source is TJvDBTreeView) then
      Text.Add((Source as TJvDBTreeView).Selected.Text);
    FixedPos := False;
    FixedSize := False;
    Update;
  end;
  DBPlanner1.Items.EndUpdate;

  ShowTimes(adoTask.FieldByName('Child').AsInteger);

end;

procedure TTimeSheetForm.UpdateHeaders;
var
  i : integer;
begin
//  DBPlanner1.Display.BeginUpdate;
  DBPlanner1.Header.Captions.Clear;
  DBPlanner1.Header.Captions.Add('');
  for i := 0 to ShowDays - 1 do
  begin
    DBPlanner1.Header.Captions.Add(FormatDateTime('DDD mm/dd/yyyy',DBDaySource1.Day+i));
  end;
  DBPlanner1.Positions := ShowDays;
//  DBPlanner1.Display.EndUpdate;
end;

procedure TTimeSheetForm.DBPlanner1ItemDelete(Sender: TObject; Item: TPlannerItem);
begin
  DBPlanner1.FreeItem(Item);
end;

procedure TTimeSheetForm.DBPlanner1PlannerNext(Sender: TObject);
begin
  if DBDaySource1.Day > Date() then
  begin
    MessageDlg('You cannot entry time for what you did tomorrow.', mtError, [mbOK], 0);
    DBDaySource1.Day := Date();
    exit;
  end;

  Screen.Cursor := crHourGlass;
  try
    UpdateHeaders;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TTimeSheetForm.DBPlanner1PlannerPrev(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  try
    UpdateHeaders;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TTimeSheetForm.dbProjectTreeMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  IsParent: Boolean;
begin
  if dbProjectTree.Selected = nil then exit;

  IsParent := dbProjectTree.Selected.Parent = nil;
  FtagMainID := adoTask.FieldByName('Child').AsInteger;

  if not IsParent then
  begin
    ShowTimes(FtagMainID);
    if Button = mbLeft then  { drag only if left button pressed }
      with Sender as TJvDBTreeView do
        begin
          BeginDrag(False);  { if so, drag it }
        end;
  end;
end;

procedure TTimeSheetForm.dbReOccurrTreeMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  IsParent: Boolean;
begin
  if dbReOccurrTree.Selected = nil then exit;

  IsParent := dbReOccurrTree.Selected.Parent = nil;

  FtagMainID := adoReOccurr.FieldByName('Child').AsInteger;

  if not IsParent then
  begin
    ShowTimes(FtagMainID);
    if Button = mbLeft then  { drag only if left button pressed }
      with Sender as TJvDBTreeView do
        begin
          BeginDrag(False);  { if so, drag it }
        end;
  end;
end;

procedure TTimeSheetForm.HowLong(atotalMinutes: integer; var aDays, aHours,
  aMinutes: integer);
begin
  aDays := 0;
  aHours := 0;
  aMinutes := 0;
  if atotalMinutes = 0 then exit;

  aDays  := Trunc(atotalMinutes / 1440);

  aHours := Trunc((atotalMinutes - (aDays * 1440)) / 60);

  aMinutes := atotalMinutes - (aDays * 1440) - (aHours * 60);
end;

procedure TTimeSheetForm.ShowTimes(aTaskID: integer);
var
  totalminutes: integer;
  Days, Hours, Minutes: integer;
begin
//  totalminutes := dmProjectManager.CalcActualMinutes(aTaskID);
  HowLong(totalminutes,Days,Hours,Minutes);
  Statusbar1.Panels[1].Text := 'Days: ' + IntToStr(Days);
  Statusbar1.Panels[2].Text := 'Hours: ' + IntToStr(Hours);
  Statusbar1.Panels[3].Text := 'Mins: ' + IntToStr(Minutes);
end;

procedure TTimeSheetForm.FormClose(Sender: TObject; var Action: TCloseAction);
const
  msg = '       You have made changes.'+#13+#10+'Do you want to Save these Changes?';
begin
  adoDayTime.DisableControls;
  Screen.Cursor := crHourGlass;
  try
    if adoDayTime.State in [dsEdit, dsInsert] then adoDayTime.Post;

    if adoDayTime.ChangeCount > 0 then
    begin
      case MessageDlg(msg, mtWarning, [mbYes, mbNo, mbCancel], 0) of
        mrYes: begin
          adoDayTime.ApplyUpdates(0);
        end;

        mrCancel: begin
          Action := caNone;
          exit;
        end;
      end;
    end;

    adoDayTime.Close;
    adoTask.Close;
    adoReOccurr.Close;

  finally
    adoDayTime.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TTimeSheetForm.cdsDayTimeReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
 Action := HandleReconcileError(DataSet, UpdateKind, E);
// Action := raSkip;
end;

procedure TTimeSheetForm.cdsDayTimeCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('AlterDescription').AsString :=
    GetProjectDescription(DataSet.FieldByName('FKTaskID').AsInteger) + ' - ' +
    GetTaskDescription(DataSet.FieldByName('FKTaskID').AsInteger);
end;

function TTimeSheetForm.GetTaskDescription(aID: integer): string;
begin
  Result := 'No App Name Found';
  try
    ds.Connection := dmtagTimeTracking.conITAssetsV2;
    ds.SQL.Append('SELECT AppName FROM tagApp ' + 'WHERE ID = ' + IntToStr(aID));
    ds.Open;
    if ds.RecordCount = 1 then Result := ds.FieldByName('AppName').AsString;
  finally
    ds.Close;
  end;
end;

procedure TTimeSheetForm.btnSaveClick(Sender: TObject);
begin
  if adoDayTime.State in [dsEdit, dsInsert] then adoDayTime.Post;

  if adoDayTime.ChangeCount > 0 then
  begin
    adoDayTime.ApplyUpdates(0);
  end;
  Close;
end;

procedure TTimeSheetForm.btnExitClick(Sender: TObject);
begin
  if adoDayTime.State in [dsEdit, dsInsert] then adoDayTime.Post;
  Close;
end;

procedure TTimeSheetForm.DBPlanner1ItemSelect(Sender: TObject;
  Item: TPlannerItem);
begin
  StatusBar1.Panels[5].Text := Item.Text[0];
end;

procedure TTimeSheetForm.adoReOccurrAfterOpen(DataSet: TDataSet);
begin
  dbReOccurrTree.Enabled := adoReOccurr.RecordCount > 0;
end;

procedure TTimeSheetForm.ExpandAll1Click(Sender: TObject);
begin
  dbProjectTree.FullExpand;
end;

procedure TTimeSheetForm.CollapseAll1Click(Sender: TObject);
begin
  dbProjectTree.FullCollapse;
end;

procedure TTimeSheetForm.adoDayTimeNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('tagMainID').AsInteger := FtagMainID;
  DataSet.FieldByName('UserID').AsInteger := FUserID;
end;

procedure TTimeSheetForm.FormActivate(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  Application.ProcessMessages;
  try
    adoTask.Close;
    adoReOccurr.Close;

    adoDayTime.ParamByName('UserID').AsString := FUserID;
    adoDayTime.Open;

    DBDaySource1.Day := Date();
    ShowDays := 1;
    UpdateHeaders;

    fmonth := 0;

    adoTask.Parameters[0].Value := FUserID;
    adoTask.Parameters[1].Value := FUserID;
    adoTask.Parameters[2].Value := FUserID;
    adoTask.Parameters[3].Value := FUserID;
    adoTask.Open;

    adoReOccurr.Parameters[0].Value := FUserID;
    adoReOccurr.Parameters[1].Value := FUserID;
    adoReOccurr.Parameters[2].Value := FUserID;
    adoReOccurr.Parameters[3].Value := FUserID;
    adoReOccurr.Open;

//    dbProjectTree.FullExpand;
    dbReOccurrTree.FullExpand;
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TTimeSheetForm.GetProjectDescription(aTaskID: integer): string;
begin
  Result := 'No Project Found';
  try
    ds.Connection := dmProjectManager.Connection;
    ds.CommandText :=
      'SELECT dbo.Task.TaskID, dbo.Project.Description ' +
      'FROM dbo.Task INNER JOIN ' +
      ' dbo.Project ON dbo.Task.FKProjectID = dbo.Project.ProjectID ' +
      'WHERE (dbo.Task.TaskID = '+ IntToStr(aTaskID) +')';
    ds.Open;
    if ds.RecordCount = 1 then Result := ds.FieldByName('Description').AsString;
  finally
    ds.Close;
  end;
end;

procedure TTimeSheetForm.cdsDayTimeAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  dmProjectManager.UpdateRecentActivityDate(fTaskID, Now());
  dmProjectManager.UpdateTaskInfo(fTaskID);
end;

end.
