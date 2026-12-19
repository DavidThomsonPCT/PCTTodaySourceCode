unit uMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, System.StrUtils, System.NetEncoding, System.IniFiles,
  System.IOUtils,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.DBGrids, System.JSON,
  System.Generics.Collections, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Stan.Param,
  FireDAC.Phys, FireDAC.Phys.Intf, FireDAC.DApt, FireDAC.Comp.Client,
  FireDAC.Comp.DataSet, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef,
  FireDAC.Phys.ODBCBase, FireDAC.VCLUI.Wait,
  uGraphMail, uAppDatabase, uEmailExtractUtils, uMaintenanceExtract,
  uErrorsExtract, uTimeCardExtract, uPreWalkExtract, uTemperatureExtract;

type
  TMainForm = class(TForm)
    pnlButtons: TPanel;
    btnTestConnection: TButton;
    btnReadEmails: TButton;
    btnSaveToDatabase: TButton;
    chkDryRun: TCheckBox;
    pnlSubjects: TPanel;
    lblStatus: TLabel;
    pcMain: TPageControl;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnTestConnectionClick(Sender: TObject);
    procedure btnReadEmailsClick(Sender: TObject);
    procedure btnSaveToDatabaseClick(Sender: TObject);
    procedure chkDryRunClick(Sender: TObject);
  private
    FSubjectMemos: TDictionary<string, TMemo>;
    FSubjectCheckboxes: TDictionary<string, TCheckBox>;
    FLogMemo: TMemo;
    FAccessToken: string;
    FConfig: TGraphMailConfig;
    FDBConfig: TDatabaseConfig;
    FDBConnection: TFDConnection;
    FErrorPhotoPath: string;

    FMaintenanceTable: TFDMemTable;
    FMaintenanceDS: TDataSource;
    FErrorTable: TFDMemTable;
    FErrorDS: TDataSource;
    FTimeCardTable: TFDMemTable;
    FTimeCardDS: TDataSource;
    FPreWalkTable: TFDMemTable;
    FPreWalkDS: TDataSource;
    FTemperatureTable: TFDMemTable;
    FTemperatureDS: TDataSource;

    procedure BuildTabs;
    procedure BuildSubjectToggles;
    function LoadSubjectEnabled(const IniPath: string): TDictionary<string, Boolean>;
    function IsSubjectEnabled(const TabName: string): Boolean;
    function BuildReviewGrid(Sheet: TTabSheet; DS: TDataSource): TMemo;

    procedure BuildMaintenanceTable;
    procedure BuildErrorTable;
    procedure BuildTimeCardTable;
    procedure BuildPreWalkTable;
    procedure BuildTemperatureTable;

    procedure AddMaintenanceRow(const MessageID, Received, Body: string);
    procedure AddErrorRow(const MessageID, Received, Body: string);
    procedure AddTimeCardRows(const MessageID, Received, Body: string);
    procedure AddPreWalkRow(const MessageID, Received, Body: string);
    procedure AddTemperatureRows(const MessageID, Received, Body: string);

    procedure LogMsg(const Msg: string);
    function EnsureToken: Boolean;
    function EnsureDBConnection: Boolean;
    function IsDryRun: Boolean;
    procedure DoTestConnection;
    procedure DoReadEmails;
    procedure DoSaveToDatabase;
    procedure SaveMaintenanceApprovedRows;
    procedure SaveErrorApprovedRows;
    function CopyErrorAttachments(const MessageID, Received: string;
      out FailReason: string): Boolean;
    procedure SaveTimeCardApprovedRows;
    procedure SavePreWalkApprovedRows;
    procedure SaveTemperatureApprovedRows;
  public
    // Called from the .dpr when the app is launched with the /auto switch -
    // does the same work as clicking the two buttons in sequence, but the
    // form is never shown (see project source).
    procedure RunAutomated;
  end;

  TSubjectRule = record
    TabName: string;     // tab caption / display label / memo dictionary key
    MatchText: string;   // substring to look for (case-insensitive) in the email Subject
  end;

var
  MainForm: TMainForm;

const
  // Add new subject rules here as they come up - a tab gets created
  // automatically for each one at startup. Every subject here now has a
  // review grid (see BuildTabs/DoReadEmails); a new one without a spec
  // yet would fall back to a plain raw-body memo tab.
  //
  // Order matters: the first rule whose MatchText is found in the subject
  // wins, so the loose 'Data' match for Temperature is listed last, after
  // the more specific ones - otherwise it could swallow subjects meant for
  // another category.
  SUBJECT_RULES: array[0..4] of TSubjectRule = (
    (TabName: 'Maintenance'; MatchText: 'Request Maintenance'),
    (TabName: 'Error'; MatchText: 'Employee Error Report'),
    (TabName: 'Time Card'; MatchText: 'Time Card'),
    (TabName: 'Pre-Walk'; MatchText: 'Prewalk for'),
    (TabName: 'Temperature'; MatchText: 'Data')
  );

implementation

{$R *.dfm}

procedure TMainForm.FormCreate(Sender: TObject);
begin
  FSubjectMemos := TDictionary<string, TMemo>.Create;
  FSubjectCheckboxes := TDictionary<string, TCheckBox>.Create;
  BuildMaintenanceTable;
  BuildErrorTable;
  BuildTimeCardTable;
  BuildPreWalkTable;
  BuildTemperatureTable;
  BuildTabs;
  BuildSubjectToggles;
  FConfig := LoadGraphMailConfig(ChangeFileExt(ParamStr(0), '.ini'));
  FDBConfig := LoadDatabaseConfig(ChangeFileExt(ParamStr(0), '.ini'));
  with TIniFile.Create(ChangeFileExt(ParamStr(0), '.ini')) do
  try
    FErrorPhotoPath := ReadString('Errors', 'PhotoPath',
      '\\pct-fs1\PCT Public Share\Manufacturing Shared\Error Tracking Grid & X-Training Forms\Employee Error Tracking Photos\');
  finally
    Free;
  end;
  chkDryRun.Checked := FDBConfig.DryRun;
  btnSaveToDatabase.Enabled := not chkDryRun.Checked;
end;

procedure TMainForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FSubjectMemos.Free;
  FSubjectCheckboxes.Free;
  if Assigned(FDBConnection) then
    FDBConnection.Free;
end;

{ ------------------------------------------------------------------------ }
{  In-memory review tables - field sizes match the corresponding SQL       }
{  parameter declarations from each existing updXxx query where known.     }
{ ------------------------------------------------------------------------ }

procedure TMainForm.BuildMaintenanceTable;
begin
  FMaintenanceTable := TFDMemTable.Create(Self);
  FMaintenanceTable.FieldDefs.Add('MessageID', ftString, 200);
  FMaintenanceTable.FieldDefs.Add('Received', ftString, 40);
  FMaintenanceTable.FieldDefs.Add('RequestedBy', ftString, 50);
  FMaintenanceTable.FieldDefs.Add('Department', ftString, 150);
  FMaintenanceTable.FieldDefs.Add('Equipment', ftString, 150);
  FMaintenanceTable.FieldDefs.Add('Request', ftString, 500);
  FMaintenanceTable.FieldDefs.Add('RequestedDateRaw', ftString, 60);
  FMaintenanceTable.FieldDefs.Add('RequestedDate', ftDateTime);
  FMaintenanceTable.FieldDefs.Add('Status', ftString, 150);
  FMaintenanceTable.CreateDataSet;
  FMaintenanceTable.Active := True;

  FMaintenanceDS := TDataSource.Create(Self);
  FMaintenanceDS.DataSet := FMaintenanceTable;
end;

procedure TMainForm.BuildErrorTable;
begin
  FErrorTable := TFDMemTable.Create(Self);
  FErrorTable.FieldDefs.Add('MessageID', ftString, 200);
  FErrorTable.FieldDefs.Add('Received', ftString, 40);
  FErrorTable.FieldDefs.Add('SubmittedBy', ftString, 150);
  FErrorTable.FieldDefs.Add('SubmittedByName', ftString, 150);
  FErrorTable.FieldDefs.Add('SubmittedDateRaw', ftString, 60);
  FErrorTable.FieldDefs.Add('SubmittedDate', ftDateTime);
  FErrorTable.FieldDefs.Add('SubmittedOnRaw', ftString, 60);
  FErrorTable.FieldDefs.Add('SubmittedOn', ftDateTime);
  FErrorTable.FieldDefs.Add('Department', ftString, 150);
  FErrorTable.FieldDefs.Add('EmployeeName', ftString, 150);
  FErrorTable.FieldDefs.Add('OtherEmployeeName', ftString, 150);
  FErrorTable.FieldDefs.Add('JobNum', ftString, 20);
  FErrorTable.FieldDefs.Add('RoomCabinetNumber', ftString, 50);
  FErrorTable.FieldDefs.Add('DepartmentError', ftString, 150);
  FErrorTable.FieldDefs.Add('SeverityLevel', ftString, 50);
  FErrorTable.FieldDefs.Add('Comments', ftString, 2000);
  FErrorTable.FieldDefs.Add('Attachment1', ftString, 150);
  FErrorTable.FieldDefs.Add('Attachment2', ftString, 150);
  FErrorTable.FieldDefs.Add('Attachment3', ftString, 150);
  FErrorTable.FieldDefs.Add('Status', ftString, 200);
  FErrorTable.CreateDataSet;
  FErrorTable.Active := True;

  FErrorDS := TDataSource.Create(Self);
  FErrorDS.DataSet := FErrorTable;
end;

procedure TMainForm.BuildTimeCardTable;
begin
  FTimeCardTable := TFDMemTable.Create(Self);
  FTimeCardTable.FieldDefs.Add('MessageID', ftString, 200);
  FTimeCardTable.FieldDefs.Add('Received', ftString, 40);
  FTimeCardTable.FieldDefs.Add('JobSeq', ftInteger);
  FTimeCardTable.FieldDefs.Add('SubmittedBy', ftString, 50);
  FTimeCardTable.FieldDefs.Add('Employee', ftString, 50);
  FTimeCardTable.FieldDefs.Add('DateWorkedRaw', ftString, 60);
  FTimeCardTable.FieldDefs.Add('DateWorked', ftDateTime);
  FTimeCardTable.FieldDefs.Add('JobNum', ftString, 50);
  FTimeCardTable.FieldDefs.Add('JobHours', ftString, 100);
  FTimeCardTable.FieldDefs.Add('InstallHours', ftString, 20);
  FTimeCardTable.FieldDefs.Add('InstallFixHours', ftString, 20);
  FTimeCardTable.FieldDefs.Add('WorkOrderHours', ftString, 20);
  FTimeCardTable.FieldDefs.Add('DeliveryHours', ftString, 20);
  FTimeCardTable.FieldDefs.Add('TouchUpDetailHours', ftString, 20);
  FTimeCardTable.FieldDefs.Add('FieldMeasureHours', ftString, 20);
  FTimeCardTable.FieldDefs.Add('TileFloorHours', ftString, 20);
  FTimeCardTable.FieldDefs.Add('SolidSurfaceHours', ftString, 20);
  FTimeCardTable.FieldDefs.Add('Comments', ftString, 250);
  FTimeCardTable.FieldDefs.Add('PrevailingWageJob', ftString, 10);
  FTimeCardTable.FieldDefs.Add('Status', ftString, 200);
  FTimeCardTable.CreateDataSet;
  FTimeCardTable.Active := True;

  FTimeCardDS := TDataSource.Create(Self);
  FTimeCardDS.DataSet := FTimeCardTable;
end;

procedure TMainForm.BuildPreWalkTable;
begin
  FPreWalkTable := TFDMemTable.Create(Self);
  FPreWalkTable.FieldDefs.Add('MessageID', ftString, 200);
  FPreWalkTable.FieldDefs.Add('Received', ftString, 40);
  FPreWalkTable.FieldDefs.Add('JobNum', ftString, 10);
  FPreWalkTable.FieldDefs.Add('DateOfPreWalkRaw', ftString, 60);
  FPreWalkTable.FieldDefs.Add('DateOfPreWalk', ftDateTime);
  FPreWalkTable.FieldDefs.Add('PreWalkBy', ftString, 50);
  FPreWalkTable.FieldDefs.Add('IsThisALivedInHouse', ftString, 10);
  FPreWalkTable.FieldDefs.Add('SalePerson', ftString, 50);
  FPreWalkTable.FieldDefs.Add('EmergencyCalls', ftString, 10);
  FPreWalkTable.FieldDefs.Add('Breakers', ftString, 10);
  FPreWalkTable.FieldDefs.Add('AreaClear', ftString, 10);
  FPreWalkTable.FieldDefs.Add('SafetyCones', ftString, 10);
  FPreWalkTable.FieldDefs.Add('HandRails', ftString, 10);
  FPreWalkTable.FieldDefs.Add('RestRooms', ftString, 10);
  FPreWalkTable.FieldDefs.Add('TruckAccess', ftString, 50);
  FPreWalkTable.FieldDefs.Add('BuildingEntrance', ftString, 50);
  FPreWalkTable.FieldDefs.Add('FloorProtection', ftString, 10);
  FPreWalkTable.FieldDefs.Add('TypeFloorProtection', ftString, 50);
  FPreWalkTable.FieldDefs.Add('PlaceCabinets', ftString, 50);
  FPreWalkTable.FieldDefs.Add('InstallToeSkin', ftString, 10);
  FPreWalkTable.FieldDefs.Add('CutDownCabinets', ftString, 10);
  FPreWalkTable.FieldDefs.Add('InstallDays', ftString, 10);
  FPreWalkTable.FieldDefs.Add('InstallerCount', ftString, 10);
  FPreWalkTable.FieldDefs.Add('PlaceGarbage', ftString, 50);
  FPreWalkTable.FieldDefs.Add('ChargeGarbage', ftString, 10);
  FPreWalkTable.FieldDefs.Add('StartTime', ftString, 10);
  FPreWalkTable.FieldDefs.Add('Status', ftString, 200);
  FPreWalkTable.CreateDataSet;
  FPreWalkTable.Active := True;

  FPreWalkDS := TDataSource.Create(Self);
  FPreWalkDS.DataSet := FPreWalkTable;
end;

procedure TMainForm.BuildTemperatureTable;
begin
  FTemperatureTable := TFDMemTable.Create(Self);
  FTemperatureTable.FieldDefs.Add('MessageID', ftString, 200);
  FTemperatureTable.FieldDefs.Add('Received', ftString, 40);
  FTemperatureTable.FieldDefs.Add('AttachmentName', ftString, 255);
  FTemperatureTable.FieldDefs.Add('FrequencyRaw', ftString, 30);
  FTemperatureTable.FieldDefs.Add('Frequency', ftDateTime);
  FTemperatureTable.FieldDefs.Add('Temperature', ftString, 20);
  FTemperatureTable.FieldDefs.Add('Humidity', ftString, 20);
  FTemperatureTable.FieldDefs.Add('Area', ftString, 50);
  FTemperatureTable.FieldDefs.Add('Status', ftString, 200);
  FTemperatureTable.CreateDataSet;
  FTemperatureTable.Active := True;

  FTemperatureDS := TDataSource.Create(Self);
  FTemperatureDS.DataSet := FTemperatureTable;
end;

{ ------------------------------------------------------------------------ }
{  Tab layout - grid on top (review data), raw body memo below (source    }
{  text, for checking the grid against it)                                 }
{ ------------------------------------------------------------------------ }

function TMainForm.BuildReviewGrid(Sheet: TTabSheet; DS: TDataSource): TMemo;
var
  Grid: TDBGrid;
  Splitter: TSplitter;
  Col: TColumn;
  I: Integer;
begin
  Grid := TDBGrid.Create(Sheet);
  Grid.Parent := Sheet;
  Grid.Align := alTop;
  Grid.Height := 220;
  Grid.DataSource := DS;
  Grid.ReadOnly := True;
  Grid.TitleFont.Style := [fsBold];

  // Explicit columns rather than the grid's auto-generated ones, so every
  // column gets a consistent, readable width instead of being auto-sized
  // from each field's DisplayWidth (which squeezes wide text fields like
  // Request/Comments down to almost nothing). Table/fields are already
  // built by this point (BuildXTable runs before BuildTabs in FormCreate).
  Grid.Columns.Clear;
  for I := 0 to DS.DataSet.FieldCount - 1 do
  begin
    Col := Grid.Columns.Add;
    Col.FieldName := DS.DataSet.Fields[I].FieldName;
    Col.Width := 250;
  end;

  Splitter := TSplitter.Create(Sheet);
  Splitter.Parent := Sheet;
  Splitter.Align := alTop;
  Splitter.Height := 5;

  Result := TMemo.Create(Sheet);
  Result.Parent := Sheet;
  Result.Align := alClient;
  Result.ScrollBars := ssBoth;
  Result.ReadOnly := True;
  Result.WordWrap := False;
  Result.Font.Name := 'Consolas';
  Result.Font.Size := 9;
end;

procedure TMainForm.BuildTabs;
var
  Rule: TSubjectRule;
  Sheet: TTabSheet;
  Memo: TMemo;
begin
  for Rule in SUBJECT_RULES do
  begin
    Sheet := TTabSheet.Create(pcMain);
    Sheet.PageControl := pcMain;
    Sheet.Caption := Rule.TabName;

    if Rule.TabName = 'Maintenance' then
      FSubjectMemos.Add(Rule.TabName, BuildReviewGrid(Sheet, FMaintenanceDS))
    else if Rule.TabName = 'Error' then
      FSubjectMemos.Add(Rule.TabName, BuildReviewGrid(Sheet, FErrorDS))
    else if Rule.TabName = 'Time Card' then
      FSubjectMemos.Add(Rule.TabName, BuildReviewGrid(Sheet, FTimeCardDS))
    else if Rule.TabName = 'Pre-Walk' then
      FSubjectMemos.Add(Rule.TabName, BuildReviewGrid(Sheet, FPreWalkDS))
    else if Rule.TabName = 'Temperature' then
      FSubjectMemos.Add(Rule.TabName, BuildReviewGrid(Sheet, FTemperatureDS))
    else
    begin
      // Fallback for any future subject added without a spec yet - raw
      // body only, same as every subject started out as.
      Memo := TMemo.Create(Sheet);
      Memo.Parent := Sheet;
      Memo.Align := alClient;
      Memo.ScrollBars := ssBoth;
      Memo.ReadOnly := True;
      Memo.WordWrap := False;
      Memo.Font.Name := 'Consolas';
      Memo.Font.Size := 9;

      FSubjectMemos.Add(Rule.TabName, Memo);
    end;
  end;

  // Log tab, always last
  Sheet := TTabSheet.Create(pcMain);
  Sheet.PageControl := pcMain;
  Sheet.Caption := 'Log';

  FLogMemo := TMemo.Create(Sheet);
  FLogMemo.Parent := Sheet;
  FLogMemo.Align := alClient;
  FLogMemo.ScrollBars := ssBoth;
  FLogMemo.ReadOnly := True;
  FLogMemo.Font.Name := 'Consolas';
  FLogMemo.Font.Size := 9;
end;

// One checkbox per subject in SUBJECT_RULES, built dynamically so a future
// subject added to that array gets a toggle automatically. Same pattern as
// chkDryRun: the ini value only seeds the initial Checked state - from
// then on the checkbox itself is authoritative, which is what makes this
// work the same way for interactive clicks and /auto runs without any
// special-casing.
procedure TMainForm.BuildSubjectToggles;
var
  Rule: TSubjectRule;
  Enabled: TDictionary<string, Boolean>;
  Chk: TCheckBox;
  I: Integer;
begin
  Enabled := LoadSubjectEnabled(ChangeFileExt(ParamStr(0), '.ini'));
  try
    I := 0;
    for Rule in SUBJECT_RULES do
    begin
      Chk := TCheckBox.Create(pnlSubjects);
      Chk.Parent := pnlSubjects;
      Chk.Left := 16 + I * 140;
      Chk.Top := 9;
      Chk.Width := 130;
      Chk.Height := 17;
      Chk.Caption := Rule.TabName;
      Chk.Checked := Enabled[Rule.TabName];
      FSubjectCheckboxes.Add(Rule.TabName, Chk);
      Inc(I);
    end;
  finally
    Enabled.Free;
  end;
end;

function TMainForm.LoadSubjectEnabled(const IniPath: string): TDictionary<string, Boolean>;
var
  Ini: TIniFile;
  Rule: TSubjectRule;
begin
  Result := TDictionary<string, Boolean>.Create;
  Ini := TIniFile.Create(IniPath);
  try
    for Rule in SUBJECT_RULES do
      Result.Add(Rule.TabName, Ini.ReadBool('Subjects', Rule.TabName, True));
  finally
    Ini.Free;
  end;
end;

function TMainForm.IsSubjectEnabled(const TabName: string): Boolean;
begin
  Result := FSubjectCheckboxes[TabName].Checked;
end;

procedure TMainForm.LogMsg(const Msg: string);
var
  Line: string;
begin
  Line := FormatDateTime('yyyy-mm-dd hh:nn:ss', Now) + '  ' + Msg;
  if Assigned(FLogMemo) then
    FLogMemo.Lines.Add(Line);
  // Mirror to a log file too - during an /auto run there's nobody watching the screen
  AppendLogFile(FConfig.LogFile, Line);
end;

function TMainForm.EnsureToken: Boolean;
begin
  if FAccessToken = '' then
    FAccessToken := GetAccessToken(FConfig, LogMsg);
  Result := FAccessToken <> '';
end;

function TMainForm.EnsureDBConnection: Boolean;
begin
  if not Assigned(FDBConnection) then
    FDBConnection := CreateDBConnection(FDBConfig);

  if not FDBConnection.Connected then
  begin
    try
      FDBConnection.Connected := True;
      LogMsg('Database connected (' + FDBConfig.Server + ' / ' + FDBConfig.Database + ').');
    except
      on E: Exception do
        LogMsg('Database connection FAILED: ' + E.Message);
    end;
  end;

  Result := Assigned(FDBConnection) and FDBConnection.Connected;
end;

// The checkbox, not the ini value, is authoritative once the form exists -
// FormCreate seeds it from the ini, and only a human clicking it changes
// it after that, so /auto runs (no UI interaction) naturally keep
// whatever the ini said.
function TMainForm.IsDryRun: Boolean;
begin
  Result := chkDryRun.Checked;
end;

procedure TMainForm.DoTestConnection;
begin
  LogMsg('Testing connection...');
  FAccessToken := ''; // force a fresh token rather than reuse a stale one
  if EnsureToken then
  begin
    lblStatus.Caption := 'Connected';
    LogMsg('Connected OK - access token acquired.');
  end
  else
  begin
    lblStatus.Caption := 'Connection failed';
    LogMsg('Connection FAILED - see messages above.');
  end;
end;

procedure TMainForm.btnTestConnectionClick(Sender: TObject);
begin
  DoTestConnection;
end;

procedure TMainForm.DoSaveToDatabase;
begin
  if IsDryRun then
  begin
    LogMsg('DRY RUN is ON - Save to Database is disabled. Nothing will be written or deleted this run.');
    Exit;
  end;

  if not EnsureToken then
  begin
    LogMsg('Cannot save - no valid Graph access token (needed to delete processed emails).');
    Exit;
  end;
  if not EnsureDBConnection then
  begin
    LogMsg('Cannot save - no database connection.');
    Exit;
  end;

  if IsSubjectEnabled('Maintenance') then
    SaveMaintenanceApprovedRows
  else
    LogMsg('Maintenance is unchecked - skipping its save pass.');

  if IsSubjectEnabled('Error') then
    SaveErrorApprovedRows
  else
    LogMsg('Error is unchecked - skipping its save pass.');

  if IsSubjectEnabled('Time Card') then
    SaveTimeCardApprovedRows
  else
    LogMsg('Time Card is unchecked - skipping its save pass.');

  if IsSubjectEnabled('Pre-Walk') then
    SavePreWalkApprovedRows
  else
    LogMsg('Pre-Walk is unchecked - skipping its save pass.');

  if IsSubjectEnabled('Temperature') then
    SaveTemperatureApprovedRows
  else
    LogMsg('Temperature is unchecked - skipping its save pass.');
end;

procedure TMainForm.btnSaveToDatabaseClick(Sender: TObject);
begin
  DoSaveToDatabase;
end;

procedure TMainForm.chkDryRunClick(Sender: TObject);
begin
  btnSaveToDatabase.Enabled := not chkDryRun.Checked;
end;

{ ------------------------------------------------------------------------ }
{  Per-subject row builders - extract, flag anything questionable in       }
{  Status, add to the review grid. Actual database writes and message      }
{  deletion happen separately, in the SaveXxxApprovedRows procedures       }
{  below (currently just Maintenance - see SaveMaintenanceApprovedRows).   }
{ ------------------------------------------------------------------------ }

procedure TMainForm.AddMaintenanceRow(const MessageID, Received, Body: string);
var
  Req: TMaintenanceRequest;
  StatusParts: TStringList;
begin
  Req := ExtractMaintenanceRequest(Body);

  StatusParts := TStringList.Create;
  try
    StatusParts.Delimiter := ';';
    StatusParts.StrictDelimiter := True;

    if Req.RequestedBy = '' then StatusParts.Add('missing RequestedBy');
    if Req.Department = '' then StatusParts.Add('missing Department');
    // Equipment is optional - a blank value already falls through to the
    // 'Misc' lookup in the SaveData SQL, so it's not flagged here.
    if Req.Request = '' then StatusParts.Add('missing Request');
    if not Req.DateParsedOK then StatusParts.Add('date not parsed: "' + Req.RequestedDateRaw + '"');
    if not Req.EndMarkerFound then StatusParts.Add('no end marker found');

    FMaintenanceTable.Insert;
    FMaintenanceTable.FieldByName('MessageID').AsString := MessageID;
    FMaintenanceTable.FieldByName('Received').AsString := Received;
    FMaintenanceTable.FieldByName('RequestedBy').AsString := Req.RequestedBy;
    FMaintenanceTable.FieldByName('Department').AsString := Req.Department;
    FMaintenanceTable.FieldByName('Equipment').AsString := Req.Equipment;
    FMaintenanceTable.FieldByName('Request').AsString := Req.Request;
    FMaintenanceTable.FieldByName('RequestedDateRaw').AsString := Req.RequestedDateRaw;
    if Req.DateParsedOK then
      FMaintenanceTable.FieldByName('RequestedDate').AsDateTime := Req.RequestedDate;
    FMaintenanceTable.FieldByName('Status').AsString :=
      IfThen(StatusParts.Count = 0, 'OK', StatusParts.DelimitedText);
    FMaintenanceTable.Post;

    if StatusParts.Count > 0 then
      LogMsg('Maintenance row flagged (' + Received + '): ' + StatusParts.DelimitedText);
  finally
    StatusParts.Free;
  end;
end;

// Writes every 'OK' Maintenance row to Maintenance_Requests, then deletes
// the source email - but only once the write is confirmed. This is the
// worked example for the save/delete pattern; Error, Time Card, and
// Pre-Walk follow the same shape once their SQL is wired in the same way.
procedure TMainForm.SaveMaintenanceApprovedRows;
var
  Q: TFDQuery;
  RowsToProcess: TList<string>;
  MsgID: string;
  Saved, Skipped, Failed: Integer;
begin
  RowsToProcess := TList<string>.Create;
  try
    FMaintenanceTable.DisableControls;
    try
      FMaintenanceTable.First;
      while not FMaintenanceTable.Eof do
      begin
        if FMaintenanceTable.FieldByName('Status').AsString = 'OK' then
          RowsToProcess.Add(FMaintenanceTable.FieldByName('MessageID').AsString);
        FMaintenanceTable.Next;
      end;
    finally
      FMaintenanceTable.EnableControls;
    end;

    Saved := 0;
    Skipped := 0;
    Failed := 0;

    for MsgID in RowsToProcess do
    begin
      if not FMaintenanceTable.Locate('MessageID', MsgID, []) then
        Continue; // shouldn't happen, but don't let it take the whole pass down

      Q := TFDQuery.Create(nil);
      try
        Q.Connection := FDBConnection;
        // Same logic as the original SaveData SQL, with two additions:
        // @ROWSINSERTED and the trailing SELECT, so Delphi can tell for
        // certain whether the insert happened (the original silently does
        // nothing if the equipment/Misc lookup both fail).
        Q.SQL.Text :=
          'DECLARE @REQUESTEDBY VARCHAR(50) = :RequestedBy' + sLineBreak +
          'DECLARE @DEPARTMENT VARCHAR(150) = :Department' + sLineBreak +
          'DECLARE @EQUIPMENT VARCHAR(150) = :Equipment' + sLineBreak +
          'DECLARE @REQUEST VARCHAR(500) = :Request' + sLineBreak +
          'DECLARE @REQUESTEDDATE DATETIME = :RequestedDate' + sLineBreak +
          'DECLARE @EQUIPMENTID INT' + sLineBreak +
          'DECLARE @ROWSINSERTED INT = 0' + sLineBreak +
          '' + sLineBreak +
          'SET @EQUIPMENTID = (SELECT TOP 1 ID FROM Maintenance WHERE Name = @EQUIPMENT)' + sLineBreak +
          'IF @EQUIPMENTID IS NULL' + sLineBreak +
          'BEGIN' + sLineBreak +
          '  SET @EQUIPMENT = ''Misc''' + sLineBreak +
          '  SET @EQUIPMENTID = (SELECT TOP 1 ID FROM Maintenance WHERE Name = @EQUIPMENT AND Dept = @DEPARTMENT)' + sLineBreak +
          'END' + sLineBreak +
          'IF @EQUIPMENTID IS NOT NULL' + sLineBreak +
          'BEGIN' + sLineBreak +
          '  INSERT INTO Maintenance_Requests' + sLineBreak +
          '    (Dept,Equipment,EquipID,RequestedBy,RequestedDate,Comments,Stage,StageDate)' + sLineBreak +
          '  VALUES' + sLineBreak +
          '    (@DEPARTMENT, @EQUIPMENT, @EQUIPMENTID, @REQUESTEDBY, @REQUESTEDDATE, @REQUEST, ''1 - Review/Assess'', GETDATE())' + sLineBreak +
          '  SET @ROWSINSERTED = @@ROWCOUNT' + sLineBreak +
          'END' + sLineBreak +
          '' + sLineBreak +
          'SELECT @ROWSINSERTED AS RowsInserted, @EQUIPMENTID AS EquipmentID';

        Q.ParamByName('RequestedBy').AsString := FMaintenanceTable.FieldByName('RequestedBy').AsString;
        Q.ParamByName('Department').AsString := FMaintenanceTable.FieldByName('Department').AsString;
        Q.ParamByName('Equipment').AsString := FMaintenanceTable.FieldByName('Equipment').AsString;
        Q.ParamByName('Request').AsString := FMaintenanceTable.FieldByName('Request').AsString;
        Q.ParamByName('RequestedDate').AsDateTime := FMaintenanceTable.FieldByName('RequestedDate').AsDateTime;

        FDBConnection.StartTransaction;
        try
          Q.Open;

          if Q.FieldByName('RowsInserted').AsInteger > 0 then
          begin
            FDBConnection.Commit;

            if DeleteMessage(FConfig, FAccessToken, MsgID, LogMsg) then
            begin
              FMaintenanceTable.Delete;
              Inc(Saved);
              LogMsg('Maintenance saved & deleted (EquipmentID=' +
                Q.FieldByName('EquipmentID').AsString + ').');
            end
            else
            begin
              Inc(Saved);
              FMaintenanceTable.Edit;
              FMaintenanceTable.FieldByName('Status').AsString :=
                'Saved to DB but delete from mailbox failed';
              FMaintenanceTable.Post;
              LogMsg('Maintenance saved to DB but failed to delete the source ' +
                'email - left in inbox rather than risk a duplicate import.');
            end;
          end
          else
          begin
            FDBConnection.Rollback;
            Inc(Skipped);
            FMaintenanceTable.Edit;
            FMaintenanceTable.FieldByName('Status').AsString :=
              'DB insert produced 0 rows - equipment/Misc lookup failed';
            FMaintenanceTable.Post;
            LogMsg('Maintenance row not inserted - equipment lookup (incl. Misc ' +
              'fallback) failed. Left in inbox for review.');
          end;
        except
          on E: Exception do
          begin
            FDBConnection.Rollback;
            Inc(Failed);
            FMaintenanceTable.Edit;
            FMaintenanceTable.FieldByName('Status').AsString := 'DB error: ' + E.Message;
            FMaintenanceTable.Post;
            LogMsg('Maintenance DB write failed: ' + E.Message);
          end;
        end;
      finally
        Q.Free;
      end;
    end;

    if Skipped > 0 then
      LogMsg(Format('Maintenance save pass: %d saved, %d skipped (lookup failed), %d error(s).',
        [Saved, Skipped, Failed]))
    else
      LogMsg(Format('Maintenance save pass: %d saved, %d skipped, %d error(s).',
        [Saved, Skipped, Failed]));
  finally
    RowsToProcess.Free;
  end;
end;

procedure TMainForm.AddErrorRow(const MessageID, Received, Body: string);
var
  Rep: TErrorReport;
  StatusParts: TStringList;
begin
  Rep := ExtractErrorReport(Body);

  StatusParts := TStringList.Create;
  try
    StatusParts.Delimiter := ';';
    StatusParts.StrictDelimiter := True;

    // Mirrors the original SaveData guard: nothing gets written to
    // ShopErrors unless SubmittedBy is present.
    if Rep.SubmittedBy = '' then StatusParts.Add('missing SubmittedBy - would not insert');
    if Rep.Department = '' then StatusParts.Add('missing Department');
    if Rep.DepartmentError = '' then StatusParts.Add('missing Error description');
    if not Rep.SubmittedDateParsedOK then StatusParts.Add('SubmittedDate not parsed: "' + Rep.SubmittedDateRaw + '"');
    if not Rep.SubmittedOnParsedOK then StatusParts.Add('SubmittedOn not parsed: "' + Rep.SubmittedOnRaw + '"');
    if not Rep.EndMarkerFound then StatusParts.Add('no end marker found');

    FErrorTable.Insert;
    FErrorTable.FieldByName('MessageID').AsString := MessageID;
    FErrorTable.FieldByName('Received').AsString := Received;
    FErrorTable.FieldByName('SubmittedBy').AsString := Rep.SubmittedBy;
    FErrorTable.FieldByName('SubmittedByName').AsString := Rep.SubmittedByName;
    FErrorTable.FieldByName('SubmittedDateRaw').AsString := Rep.SubmittedDateRaw;
    if Rep.SubmittedDateParsedOK then
      FErrorTable.FieldByName('SubmittedDate').AsDateTime := Rep.SubmittedDate;
    FErrorTable.FieldByName('SubmittedOnRaw').AsString := Rep.SubmittedOnRaw;
    if Rep.SubmittedOnParsedOK then
      FErrorTable.FieldByName('SubmittedOn').AsDateTime := Rep.SubmittedOn;
    FErrorTable.FieldByName('Department').AsString := Rep.Department;
    FErrorTable.FieldByName('EmployeeName').AsString := Rep.EmployeeName;
    FErrorTable.FieldByName('OtherEmployeeName').AsString := Rep.OtherEmployeeName;
    FErrorTable.FieldByName('JobNum').AsString := Rep.JobNum;
    FErrorTable.FieldByName('RoomCabinetNumber').AsString := Rep.RoomCabinetNumber;
    FErrorTable.FieldByName('DepartmentError').AsString := Rep.DepartmentError;
    FErrorTable.FieldByName('SeverityLevel').AsString := Rep.SeverityLevel;
    FErrorTable.FieldByName('Comments').AsString := Rep.Comments;
    FErrorTable.FieldByName('Attachment1').AsString := Rep.Attachment1;
    FErrorTable.FieldByName('Attachment2').AsString := Rep.Attachment2;
    FErrorTable.FieldByName('Attachment3').AsString := Rep.Attachment3;
    FErrorTable.FieldByName('Status').AsString :=
      IfThen(StatusParts.Count = 0, 'OK', StatusParts.DelimitedText);
    FErrorTable.Post;

    if StatusParts.Count > 0 then
      LogMsg('Error row flagged (' + Received + '): ' + StatusParts.DelimitedText);
  finally
    StatusParts.Free;
  end;
end;

// Copies the real file attachments on one Errors email into FErrorPhotoPath
// (the shared 'Employee Error Tracking Photos' folder). Called BEFORE the DB
// insert and before the delete, so a failed copy leaves the email in the inbox
// and nothing is saved - the next run retries the whole email, and no photo is
// lost. Returns True when there was nothing to copy or every file landed.
//
// - Inline images (signature logos etc.) and non-file attachments are skipped.
// - Files keep their original attachment name. If that name already exists in
//   the folder with the SAME size it is treated as already copied (a rerun);
//   with a different size it is saved as name_2.ext, name_3.ext... so nothing
//   already on the share is ever overwritten.
// - Small files come inline in the attachment list; larger ones are pulled
//   with a separate /$value download.
function TMainForm.CopyErrorAttachments(const MessageID, Received: string;
  out FailReason: string): Boolean;

  function SizeOfFile(const FileName: string): Int64;
  var
    FS: TFileStream;
  begin
    FS := TFileStream.Create(FileName, fmOpenRead or fmShareDenyNone);
    try
      Result := FS.Size;
    finally
      FS.Free;
    end;
  end;

var
  RootObj: TJSONObject;
  AttachArr: TJSONArray;
  AttachVal: TJSONValue;
  AttachObj: TJSONObject;
  ODataType, AttachName, AttachID, B64, DestFolder, DestFile, BaseName, Ext: string;
  Bytes: TBytes;
  C: Char;
  N, Copied: Integer;
  AlreadyThere: Boolean;
begin
  Result := False;
  FailReason := '';
  Copied := 0;
  DestFolder := IncludeTrailingPathDelimiter(FErrorPhotoPath);

  RootObj := FetchAttachments(FConfig, FAccessToken, MessageID, LogMsg);
  if not Assigned(RootObj) then
  begin
    FailReason := 'could not fetch the attachment list from the mailbox';
    Exit;
  end;

  try
    AttachArr := RootObj.GetValue('value') as TJSONArray;
    if (not Assigned(AttachArr)) or (AttachArr.Count = 0) then
    begin
      LogMsg('Error (' + Received + '): no attachments on this email.');
      Result := True;
      Exit;
    end;

    if not DirectoryExists(DestFolder) then
    begin
      FailReason := 'photo folder not reachable: ' + DestFolder;
      Exit;
    end;

    for AttachVal in AttachArr do
    begin
      AttachObj := AttachVal as TJSONObject;
      ODataType := StringReplace(AttachObj.GetValue<string>('@odata.type', ''), '#', '', [rfReplaceAll]);
      AttachName := AttachObj.GetValue<string>('name', '');
      AttachID := AttachObj.GetValue<string>('id', '');

      if (ODataType <> '') and (not SameText(ODataType, 'microsoft.graph.fileAttachment')) then
      begin
        LogMsg('Error (' + Received + '): attachment "' + AttachName +
          '" skipped - not a file attachment (type "' + ODataType + '").');
        Continue;
      end;

      if AttachObj.GetValue<Boolean>('isInline', False) then
      begin
        LogMsg('Error (' + Received + '): attachment "' + AttachName +
          '" skipped - inline image (signature/logo), not a form photo.');
        Continue;
      end;

      // Strip any path parts and characters Windows won't allow in a name.
      AttachName := TPath.GetFileName(AttachName);
      for C in TPath.GetInvalidFileNameChars do
        AttachName := StringReplace(AttachName, C, '_', [rfReplaceAll]);
      if Trim(AttachName) = '' then
        AttachName := 'attachment';

      B64 := AttachObj.GetValue<string>('contentBytes', '');
      if B64 <> '' then
      begin
        try
          Bytes := TNetEncoding.Base64.Decode(TEncoding.ASCII.GetBytes(B64));
        except
          on E: Exception do
          begin
            FailReason := 'could not decode attachment "' + AttachName + '": ' + E.Message;
            Exit;
          end;
        end;
      end
      else if not DownloadAttachmentBytes(FConfig, FAccessToken, MessageID, AttachID,
        LogMsg, Bytes) then
      begin
        FailReason := 'could not download attachment "' + AttachName + '"';
        Exit;
      end;

      if Length(Bytes) = 0 then
      begin
        FailReason := 'attachment "' + AttachName + '" came back empty';
        Exit;
      end;

      BaseName := TPath.GetFileNameWithoutExtension(AttachName);
      Ext := TPath.GetExtension(AttachName);
      DestFile := DestFolder + AttachName;
      N := 1;
      AlreadyThere := False;
      while TFile.Exists(DestFile) do
      begin
        if SizeOfFile(DestFile) = Length(Bytes) then
        begin
          AlreadyThere := True;
          Break;
        end;
        Inc(N);
        DestFile := DestFolder + BaseName + '_' + N.ToString + Ext;
      end;

      if AlreadyThere then
        LogMsg(Format('Error (%s): "%s" already in the photo folder (same size) - not rewritten.',
          [Received, TPath.GetFileName(DestFile)]))
      else
      begin
        try
          TFile.WriteAllBytes(DestFile, Bytes);
          if SizeOfFile(DestFile) <> Length(Bytes) then
          begin
            FailReason := 'size check failed after writing "' + DestFile + '"';
            Exit;
          end;
        except
          on E: Exception do
          begin
            FailReason := 'could not write "' + DestFile + '": ' + E.Message;
            Exit;
          end;
        end;
        LogMsg(Format('Error (%s): attachment saved as "%s" (%d bytes).',
          [Received, TPath.GetFileName(DestFile), Length(Bytes)]));
      end;
      Inc(Copied);
    end;

    LogMsg(Format('Error (%s): %d attachment(s) copied to the photo folder.', [Received, Copied]));
    Result := True;
  finally
    RootObj.Free;
  end;
end;

// Same shape as SaveMaintenanceApprovedRows - single insert per email, no
// IF-guard in the original SQL, so the rowcount check mainly confirms the
// insert genuinely ran and surfaces whether the badge-number lookups found
// a match, rather than gating success the way Maintenance's equipment
// lookup does.
procedure TMainForm.SaveErrorApprovedRows;
var
  Q: TFDQuery;
  RowsToProcess: TList<string>;
  MsgID, CopyFail: string;
  Saved, Skipped, Failed: Integer;
begin
  RowsToProcess := TList<string>.Create;
  try
    FErrorTable.DisableControls;
    try
      FErrorTable.First;
      while not FErrorTable.Eof do
      begin
        if FErrorTable.FieldByName('Status').AsString = 'OK' then
          RowsToProcess.Add(FErrorTable.FieldByName('MessageID').AsString);
        FErrorTable.Next;
      end;
    finally
      FErrorTable.EnableControls;
    end;

    Saved := 0;
    Skipped := 0;
    Failed := 0;

    for MsgID in RowsToProcess do
    begin
      if not FErrorTable.Locate('MessageID', MsgID, []) then
        Continue;

      // Photos first: if they can't be copied, don't save and don't delete.
      if not CopyErrorAttachments(MsgID, FErrorTable.FieldByName('Received').AsString,
        CopyFail) then
      begin
        Inc(Failed);
        FErrorTable.Edit;
        FErrorTable.FieldByName('Status').AsString := 'Attachment copy failed: ' + CopyFail;
        FErrorTable.Post;
        LogMsg('Error attachment copy failed (' + CopyFail + ') - not saved, ' +
          'left in inbox so the next run retries it.');
        Continue;
      end;

      Q := TFDQuery.Create(nil);
      try
        Q.Connection := FDBConnection;
        Q.SQL.Text :=
          'DECLARE @SUBMITTEDBY VARCHAR(150) = :SubmittedBy' + sLineBreak +
          'DECLARE @SUBMITTEDBYNAME VARCHAR(150) = :SubmittedByName' + sLineBreak +
          'DECLARE @SUBMITTEDDATE DATETIME = :SubmittedDate' + sLineBreak +
          'DECLARE @SUBMITTEDON DATETIME = :SubmittedOn' + sLineBreak +
          'DECLARE @DEPARTMENT VARCHAR(150) = :Department' + sLineBreak +
          'DECLARE @EMPLOYEENAME VARCHAR(150) = :EmployeeName' + sLineBreak +
          'DECLARE @OTHEREMPLOYEENAME VARCHAR(150) = :OtherEmployeeName' + sLineBreak +
          'DECLARE @JOBNUM VARCHAR(20) = :JobNum' + sLineBreak +
          'DECLARE @ROOMCABINETNUMBER VARCHAR(50) = :RoomCabinetNumber' + sLineBreak +
          'DECLARE @DEPARTMENTERROR VARCHAR(150) = :DepartmentError' + sLineBreak +
          'DECLARE @SEVERITYLEVEL VARCHAR(50) = :SeverityLevel' + sLineBreak +
          'DECLARE @COMMENTS VARCHAR(2000) = :Comments' + sLineBreak +
          'DECLARE @ATTACHMENT1 VARCHAR(150) = :Attachment1' + sLineBreak +
          'DECLARE @ATTACHMENT2 VARCHAR(150) = :Attachment2' + sLineBreak +
          'DECLARE @ATTACHMENT3 VARCHAR(150) = :Attachment3' + sLineBreak +
          '' + sLineBreak +
          'DECLARE @SUBMITTEDBADGENUMBER INT' + sLineBreak +
          'DECLARE @EMPLOYEEIDBADGENUMBER INT' + sLineBreak +
          'DECLARE @ROWSINSERTED INT = 0' + sLineBreak +
          '' + sLineBreak +
          'SET @EMPLOYEENAME = CASE WHEN CHARINDEX(''('',@EMPLOYEENAME) = 0 THEN @EMPLOYEENAME ELSE (SELECT RTRIM(LEFT(@EMPLOYEENAME, CHARINDEX(''('',@EMPLOYEENAME) - 1))) END' + sLineBreak +
          'SET @SUBMITTEDBADGENUMBER = (SELECT TOP 1 BadgeNumber FROM HR.dbo.vEmployeeList EL WHERE EL.FullName = CASE WHEN @SUBMITTEDBY = ''Other'' THEN @SUBMITTEDBYNAME ELSE @SUBMITTEDBY END)' + sLineBreak +
          'SET @EMPLOYEEIDBADGENUMBER = (SELECT TOP 1 BadgeNumber FROM HR.dbo.vEmployeeList EL WHERE EL.FullName = CASE WHEN @EMPLOYEENAME = ''Other'' THEN @OTHEREMPLOYEENAME ELSE @EMPLOYEENAME END)' + sLineBreak +
          '' + sLineBreak +
          'INSERT INTO ShopErrors' + sLineBreak +
          '  (SubmittedBy,SubmittedByName,SubmittedByBadgeNumber,SubmittedDate,SubmittedOn,Department,' + sLineBreak +
          '   EmployeeName,OtherEmployeeName,EmployeeBadgeNumber,JobNum,RoomCabinetNumber,DepartmentError,' + sLineBreak +
          '   SeverityLevel,Comments,Attachment1,Attachment2,Attachment3)' + sLineBreak +
          'VALUES' + sLineBreak +
          '  (@SUBMITTEDBY,@SUBMITTEDBYNAME,@SUBMITTEDBADGENUMBER,@SUBMITTEDDATE,@SUBMITTEDON,@DEPARTMENT,' + sLineBreak +
          '   @EMPLOYEENAME,@OTHEREMPLOYEENAME,@EMPLOYEEIDBADGENUMBER,@JOBNUM,@ROOMCABINETNUMBER,@DEPARTMENTERROR,' + sLineBreak +
          '   @SEVERITYLEVEL,@COMMENTS,@ATTACHMENT1,@ATTACHMENT2,@ATTACHMENT3)' + sLineBreak +
          '' + sLineBreak +
          'SET @ROWSINSERTED = @@ROWCOUNT' + sLineBreak +
          '' + sLineBreak +
          'SELECT @ROWSINSERTED AS RowsInserted, @SUBMITTEDBADGENUMBER AS SubmittedBadgeNumber, ' +
          '@EMPLOYEEIDBADGENUMBER AS EmployeeBadgeNumber';

        Q.ParamByName('SubmittedBy').AsString := FErrorTable.FieldByName('SubmittedBy').AsString;
        Q.ParamByName('SubmittedByName').AsString := FErrorTable.FieldByName('SubmittedByName').AsString;
        Q.ParamByName('SubmittedDate').AsDateTime := FErrorTable.FieldByName('SubmittedDate').AsDateTime;
        Q.ParamByName('SubmittedOn').AsDateTime := FErrorTable.FieldByName('SubmittedOn').AsDateTime;
        Q.ParamByName('Department').AsString := FErrorTable.FieldByName('Department').AsString;
        Q.ParamByName('EmployeeName').AsString := FErrorTable.FieldByName('EmployeeName').AsString;
        Q.ParamByName('OtherEmployeeName').AsString := FErrorTable.FieldByName('OtherEmployeeName').AsString;
        Q.ParamByName('JobNum').AsString := FErrorTable.FieldByName('JobNum').AsString;
        Q.ParamByName('RoomCabinetNumber').AsString := FErrorTable.FieldByName('RoomCabinetNumber').AsString;
        Q.ParamByName('DepartmentError').AsString := FErrorTable.FieldByName('DepartmentError').AsString;
        Q.ParamByName('SeverityLevel').AsString := FErrorTable.FieldByName('SeverityLevel').AsString;
        Q.ParamByName('Comments').AsString := FErrorTable.FieldByName('Comments').AsString;
        Q.ParamByName('Attachment1').AsString := FErrorTable.FieldByName('Attachment1').AsString;
        Q.ParamByName('Attachment2').AsString := FErrorTable.FieldByName('Attachment2').AsString;
        Q.ParamByName('Attachment3').AsString := FErrorTable.FieldByName('Attachment3').AsString;

        FDBConnection.StartTransaction;
        try
          Q.Open;

          if Q.FieldByName('RowsInserted').AsInteger > 0 then
          begin
            FDBConnection.Commit;

            if DeleteMessage(FConfig, FAccessToken, MsgID, LogMsg) then
            begin
              FErrorTable.Delete;
              Inc(Saved);
              LogMsg('Error saved & deleted.');
            end
            else
            begin
              Inc(Saved);
              FErrorTable.Edit;
              FErrorTable.FieldByName('Status').AsString :=
                'Saved to DB but delete from mailbox failed';
              FErrorTable.Post;
              LogMsg('Error saved to DB but failed to delete the source ' +
                'email - left in inbox rather than risk a duplicate import.');
            end;
          end
          else
          begin
            FDBConnection.Rollback;
            Inc(Skipped);
            FErrorTable.Edit;
            FErrorTable.FieldByName('Status').AsString := 'DB insert produced 0 rows (unexpected)';
            FErrorTable.Post;
            LogMsg('Error row not inserted for an unexpected reason - left in inbox for review.');
          end;
        except
          on E: Exception do
          begin
            FDBConnection.Rollback;
            Inc(Failed);
            FErrorTable.Edit;
            FErrorTable.FieldByName('Status').AsString := 'DB error: ' + E.Message;
            FErrorTable.Post;
            LogMsg('Error DB write failed: ' + E.Message);
          end;
        end;
      finally
        Q.Free;
      end;
    end;

    LogMsg(Format('Error save pass: %d saved, %d skipped, %d error(s).', [Saved, Skipped, Failed]));
  finally
    RowsToProcess.Free;
  end;
end;

procedure TMainForm.AddTimeCardRows(const MessageID, Received, Body: string);
var
  Entries: TArray<TTimeCardEntry>;
  Entry: TTimeCardEntry;
  StatusParts: TStringList;
begin
  Entries := ExtractTimeCardEntries(Body);

  if Length(Entries) = 0 then
  begin
    LogMsg('Time Card (' + Received + '): no job blocks found (no "Job#" / "IP Address" markers?)');
    Exit;
  end;

  for Entry in Entries do
  begin
    StatusParts := TStringList.Create;
    try
      StatusParts.Delimiter := ';';
      StatusParts.StrictDelimiter := True;

      // Mirrors the original SaveData guard: nothing gets written to
      // TimeCards/_dmJobHours* unless SubmittedBy is present.
      if Entry.SubmittedBy = '' then StatusParts.Add('missing SubmittedBy - would not insert');
      if Entry.Employee = '' then StatusParts.Add('missing Employee');
      if Entry.JobNum = '' then StatusParts.Add('missing JobNum');
      if not Entry.DateWorkedParsedOK then StatusParts.Add('DateWorked not parsed: "' + Entry.DateWorkedRaw + '"');

      // A blank hours field is fine (binds as 0 at save time - not every
      // job touches every category) but anything non-blank that isn't a
      // number gets flagged here instead of being silently zeroed by
      // StrToFloatDef when the row is actually saved. JobHours is excluded -
      // it's a VARCHAR column bound as-is, not converted to a number.
      if not IsBlankOrNumeric(Entry.InstallHours) then StatusParts.Add('InstallHours not numeric: "' + Entry.InstallHours + '"');
      if not IsBlankOrNumeric(Entry.InstallFixHours) then StatusParts.Add('InstallFixHours not numeric: "' + Entry.InstallFixHours + '"');
      if not IsBlankOrNumeric(Entry.WorkOrderHours) then StatusParts.Add('WorkOrderHours not numeric: "' + Entry.WorkOrderHours + '"');
      if not IsBlankOrNumeric(Entry.DeliveryHours) then StatusParts.Add('DeliveryHours not numeric: "' + Entry.DeliveryHours + '"');
      if not IsBlankOrNumeric(Entry.TouchUpDetailHours) then StatusParts.Add('TouchUpDetailHours not numeric: "' + Entry.TouchUpDetailHours + '"');
      if not IsBlankOrNumeric(Entry.FieldMeasureHours) then StatusParts.Add('FieldMeasureHours not numeric: "' + Entry.FieldMeasureHours + '"');
      if not IsBlankOrNumeric(Entry.TileFloorHours) then StatusParts.Add('TileFloorHours not numeric: "' + Entry.TileFloorHours + '"');
      if not IsBlankOrNumeric(Entry.SolidSurfaceHours) then StatusParts.Add('SolidSurfaceHours not numeric: "' + Entry.SolidSurfaceHours + '"');

      FTimeCardTable.Insert;
      FTimeCardTable.FieldByName('MessageID').AsString := MessageID;
      FTimeCardTable.FieldByName('Received').AsString := Received;
      FTimeCardTable.FieldByName('JobSeq').AsInteger := Entry.JobSeq;
      FTimeCardTable.FieldByName('SubmittedBy').AsString := Entry.SubmittedBy;
      FTimeCardTable.FieldByName('Employee').AsString := Entry.Employee;
      FTimeCardTable.FieldByName('DateWorkedRaw').AsString := Entry.DateWorkedRaw;
      if Entry.DateWorkedParsedOK then
        FTimeCardTable.FieldByName('DateWorked').AsDateTime := Entry.DateWorked;
      FTimeCardTable.FieldByName('JobNum').AsString := Entry.JobNum;
      FTimeCardTable.FieldByName('JobHours').AsString := Entry.JobHours;
      FTimeCardTable.FieldByName('InstallHours').AsString := Entry.InstallHours;
      FTimeCardTable.FieldByName('InstallFixHours').AsString := Entry.InstallFixHours;
      FTimeCardTable.FieldByName('WorkOrderHours').AsString := Entry.WorkOrderHours;
      FTimeCardTable.FieldByName('DeliveryHours').AsString := Entry.DeliveryHours;
      FTimeCardTable.FieldByName('TouchUpDetailHours').AsString := Entry.TouchUpDetailHours;
      FTimeCardTable.FieldByName('FieldMeasureHours').AsString := Entry.FieldMeasureHours;
      FTimeCardTable.FieldByName('TileFloorHours').AsString := Entry.TileFloorHours;
      FTimeCardTable.FieldByName('SolidSurfaceHours').AsString := Entry.SolidSurfaceHours;
      FTimeCardTable.FieldByName('Comments').AsString := Entry.Comments;
      FTimeCardTable.FieldByName('PrevailingWageJob').AsString := Entry.PrevailingWageJob;
      FTimeCardTable.FieldByName('Status').AsString :=
        IfThen(StatusParts.Count = 0, 'OK', StatusParts.DelimitedText);
      FTimeCardTable.Post;

      if StatusParts.Count > 0 then
        LogMsg(Format('Time Card row flagged (%s, job #%d): %s',
          [Received, Entry.JobSeq, StatusParts.DelimitedText]));
    finally
      StatusParts.Free;
    end;
  end;

  LogMsg(Format('Time Card (%s): %d job row(s) extracted', [Received, Length(Entries)]));
end;

// Unlike the other three, one Time Card email can produce several grid
// rows (one per job). All of an email's rows are written in a single
// transaction and the email is only deleted if every one of them commits -
// if even one job in the email is flagged (Status <> 'OK') or fails to
// write, the whole email is left alone rather than partially imported.
procedure TMainForm.SaveTimeCardApprovedRows;
type
  TTimeCardRowSnapshot = record
    Employee, JobNum, JobHours: string;
    InstallHours, InstallFixHours, WorkOrderHours, DeliveryHours: string;
    TouchUpDetailHours, FieldMeasureHours, TileFloorHours, SolidSurfaceHours: string;
    Comments, PrevailingWageJob: string;
    DateWorked: TDateTime;
    Received: string; // human-readable timestamp, for log messages - MsgID is not
  end;
var
  MessageAllOK: TDictionary<string, Boolean>;
  MessageOrder: TList<string>;
  MsgID, SubmittedBy: string;
  Rows: TList<TTimeCardRowSnapshot>;
  Snap: TTimeCardRowSnapshot;
  Q: TFDQuery;
  SavedEmails, SkippedEmails, FailedEmails: Integer;
  AnyFailure: Boolean;
  ErrMsg: string;
begin
  MessageAllOK := TDictionary<string, Boolean>.Create;
  MessageOrder := TList<string>.Create;
  try
    // Pass 1: figure out which emails have every job row marked OK.
    FTimeCardTable.DisableControls;
    try
      FTimeCardTable.First;
      while not FTimeCardTable.Eof do
      begin
        MsgID := FTimeCardTable.FieldByName('MessageID').AsString;
        if not MessageAllOK.ContainsKey(MsgID) then
        begin
          MessageAllOK.Add(MsgID, True);
          MessageOrder.Add(MsgID);
        end;
        if FTimeCardTable.FieldByName('Status').AsString <> 'OK' then
          MessageAllOK[MsgID] := False;
        FTimeCardTable.Next;
      end;
    finally
      FTimeCardTable.EnableControls;
    end;

    SavedEmails := 0;
    SkippedEmails := 0;
    FailedEmails := 0;

    for MsgID in MessageOrder do
    begin
      if not MessageAllOK[MsgID] then
      begin
        Inc(SkippedEmails);
        Continue; // at least one job in this email is flagged - leave the whole email alone
      end;

      // Snapshot every job row for this email before touching the DB/Graph,
      // so later inserts/deletes on the grid don't disturb this pass.
      Rows := TList<TTimeCardRowSnapshot>.Create;
      SubmittedBy := '';
      try
        FTimeCardTable.DisableControls;
        try
          FTimeCardTable.First;
          while not FTimeCardTable.Eof do
          begin
            if FTimeCardTable.FieldByName('MessageID').AsString = MsgID then
            begin
              SubmittedBy := FTimeCardTable.FieldByName('SubmittedBy').AsString;
              Snap.Received := FTimeCardTable.FieldByName('Received').AsString;
              Snap.Employee := FTimeCardTable.FieldByName('Employee').AsString;
              Snap.DateWorked := FTimeCardTable.FieldByName('DateWorked').AsDateTime;
              Snap.JobNum := FTimeCardTable.FieldByName('JobNum').AsString;
              Snap.JobHours := FTimeCardTable.FieldByName('JobHours').AsString;
              Snap.InstallHours := FTimeCardTable.FieldByName('InstallHours').AsString;
              Snap.InstallFixHours := FTimeCardTable.FieldByName('InstallFixHours').AsString;
              Snap.WorkOrderHours := FTimeCardTable.FieldByName('WorkOrderHours').AsString;
              Snap.DeliveryHours := FTimeCardTable.FieldByName('DeliveryHours').AsString;
              Snap.TouchUpDetailHours := FTimeCardTable.FieldByName('TouchUpDetailHours').AsString;
              Snap.FieldMeasureHours := FTimeCardTable.FieldByName('FieldMeasureHours').AsString;
              Snap.TileFloorHours := FTimeCardTable.FieldByName('TileFloorHours').AsString;
              Snap.SolidSurfaceHours := FTimeCardTable.FieldByName('SolidSurfaceHours').AsString;
              Snap.Comments := FTimeCardTable.FieldByName('Comments').AsString;
              Snap.PrevailingWageJob := FTimeCardTable.FieldByName('PrevailingWageJob').AsString;
              Rows.Add(Snap);
            end;
            FTimeCardTable.Next;
          end;
        finally
          FTimeCardTable.EnableControls;
        end;

        AnyFailure := False;
        ErrMsg := '';

        FDBConnection.StartTransaction;
        try
          for Snap in Rows do
          begin
            Q := TFDQuery.Create(nil);
            try
              Q.Connection := FDBConnection;
              Q.SQL.Text :=
                'DECLARE @SUBMITTEDBY VARCHAR(50) = :SubmittedBy' + sLineBreak +
                'DECLARE @EMPLOYEE VARCHAR(50) = :Employee' + sLineBreak +
                'DECLARE @DATEWORKED DATETIME = :DateWorked' + sLineBreak +
                'DECLARE @JOBNUM VARCHAR(50) = :JobNum' + sLineBreak +
                'DECLARE @JOBHOURS VARCHAR(100) = :JobHours' + sLineBreak +
                'DECLARE @INSTALLHOURS DECIMAL(7,2) = :InstallHours' + sLineBreak +
                'DECLARE @INSTALLFIXHOURS DECIMAL(7,2) = :InstallFixHours' + sLineBreak +
                'DECLARE @WORKORDERHOURS DECIMAL(7,2) = :WorkOrderHours' + sLineBreak +
                'DECLARE @DELIVERYHOURS DECIMAL(7,2) = :DeliveryHours' + sLineBreak +
                'DECLARE @TOUCHUPDETAILHOURS DECIMAL(7,2) = :TouchUpDetailHours' + sLineBreak +
                'DECLARE @FIELDMEASUREHOURS DECIMAL(7,2) = :FieldMeasureHours' + sLineBreak +
                'DECLARE @TILEFLOORHOURS DECIMAL(7,2) = :TileFloorHours' + sLineBreak +
                'DECLARE @SOLIDSURFACEHOURS DECIMAL(7,2) = :SolidSurfaceHours' + sLineBreak +
                'DECLARE @COMMENTS VARCHAR(250) = :Comments' + sLineBreak +
                'DECLARE @PREVAILINGWAGEJOB VARCHAR(10) = :PrevailingWageJob' + sLineBreak +
                '' + sLineBreak +
                'DECLARE @ID INT' + sLineBreak +
                'DECLARE @EMPLOYEEID INT' + sLineBreak +
                'DECLARE @SUBMITTEDBYID INT' + sLineBreak +
                'DECLARE @SUBMITTEDBADGENUMBER INT' + sLineBreak +
                'DECLARE @EMPLOYEEIDBADGENUMBER INT' + sLineBreak +
                '' + sLineBreak +
                'SET @EMPLOYEEID = (SELECT TOP 1 ID FROM Training_Employees TE WHERE TE.FullName = @EMPLOYEE AND TE.TermDate IS NULL)' + sLineBreak +
                'SET @SUBMITTEDBYID = (SELECT TOP 1 ID FROM Training_Employees TE WHERE TE.FullName = @SUBMITTEDBY AND TE.TermDate IS NULL)' + sLineBreak +
                '' + sLineBreak +
                'SET @SUBMITTEDBADGENUMBER = (SELECT TOP 1 BadgeNumber FROM HR.dbo.vEmployeeList TE WHERE TE.FullName = @SUBMITTEDBY)' + sLineBreak +
                'SET @EMPLOYEEIDBADGENUMBER = (SELECT TOP 1 BadgeNumber FROM HR.dbo.vEmployeeList TE WHERE TE.FullName = @EMPLOYEE)' + sLineBreak +
                '' + sLineBreak +
                'INSERT INTO TimeCards VALUES' + sLineBreak +
                '  (@SUBMITTEDBY, @SUBMITTEDBYID, @EMPLOYEE, @EMPLOYEEID, @DATEWORKED, @JOBNUM, @JOBHOURS,' + sLineBreak +
                '   @INSTALLHOURS, @INSTALLFIXHOURS, @WORKORDERHOURS, @DELIVERYHOURS, @TOUCHUPDETAILHOURS,' + sLineBreak +
                '   @FIELDMEASUREHOURS, @TILEFLOORHOURS, @SOLIDSURFACEHOURS, @COMMENTS, @PREVAILINGWAGEJOB,' + sLineBreak +
                '   @SUBMITTEDBADGENUMBER, @EMPLOYEEIDBADGENUMBER)' + sLineBreak +
                '' + sLineBreak +
                'INSERT INTO _dmJobHoursHeader' + sLineBreak +
                '  (InstallerName, EmployeeID, DateStartTime, TotalHours, submittingUser, BadgeNumber)' + sLineBreak +
                'VALUES' + sLineBreak +
                '  (@EMPLOYEE, @EMPLOYEEID, @DATEWORKED,' + sLineBreak +
                '   @INSTALLHOURS+@INSTALLFIXHOURS+@WORKORDERHOURS+@DELIVERYHOURS+@TOUCHUPDETAILHOURS+@FIELDMEASUREHOURS+@TILEFLOORHOURS+@SOLIDSURFACEHOURS,' + sLineBreak +
                '   @SUBMITTEDBY, @EMPLOYEEIDBADGENUMBER)' + sLineBreak +
                '' + sLineBreak +
                'SET @ID = @@IDENTITY' + sLineBreak +
                '' + sLineBreak +
                'INSERT INTO _dmJobHoursDetail' + sLineBreak +
                '  (HeaderID, JobNum, InstallHours, FixInstallHours, WorkorderHours, DeliveryHours, TouchUpDetailHours, FieldMeasureHours, TileFloorHours, SolidSurfaceHours, Comments, PrevailingWageJob)' + sLineBreak +
                'VALUES' + sLineBreak +
                '  (@ID, @JOBNUM, @INSTALLHOURS, @INSTALLFIXHOURS, @WORKORDERHOURS, @DELIVERYHOURS, @TOUCHUPDETAILHOURS, @FIELDMEASUREHOURS, @TILEFLOORHOURS, @SOLIDSURFACEHOURS, @COMMENTS, @PREVAILINGWAGEJOB)' + sLineBreak +
                '' + sLineBreak +
                'SELECT @EMPLOYEEID AS EmployeeID, @SUBMITTEDBYID AS SubmittedByID, @ID AS HeaderID';

              Q.ParamByName('SubmittedBy').AsString := SubmittedBy;
              Q.ParamByName('Employee').AsString := Snap.Employee;
              Q.ParamByName('DateWorked').AsDateTime := Snap.DateWorked;
              Q.ParamByName('JobNum').AsString := Snap.JobNum;
              Q.ParamByName('JobHours').AsString := Snap.JobHours;
              Q.ParamByName('InstallHours').AsFloat := StrToFloatDef(Trim(Snap.InstallHours), 0);
              Q.ParamByName('InstallFixHours').AsFloat := StrToFloatDef(Trim(Snap.InstallFixHours), 0);
              Q.ParamByName('WorkOrderHours').AsFloat := StrToFloatDef(Trim(Snap.WorkOrderHours), 0);
              Q.ParamByName('DeliveryHours').AsFloat := StrToFloatDef(Trim(Snap.DeliveryHours), 0);
              Q.ParamByName('TouchUpDetailHours').AsFloat := StrToFloatDef(Trim(Snap.TouchUpDetailHours), 0);
              Q.ParamByName('FieldMeasureHours').AsFloat := StrToFloatDef(Trim(Snap.FieldMeasureHours), 0);
              Q.ParamByName('TileFloorHours').AsFloat := StrToFloatDef(Trim(Snap.TileFloorHours), 0);
              Q.ParamByName('SolidSurfaceHours').AsFloat := StrToFloatDef(Trim(Snap.SolidSurfaceHours), 0);
              Q.ParamByName('Comments').AsString := Snap.Comments;
              Q.ParamByName('PrevailingWageJob').AsString := Snap.PrevailingWageJob;

              Q.Open;

              // Not fatal on their own (there's no IF-guard around these
              // inserts, unlike Maintenance) but worth knowing about.
              if Q.FieldByName('EmployeeID').IsNull then
                LogMsg('Time Card (' + Snap.Received + ', job ' + Snap.JobNum +
                  '): no active Training_Employees match for Employee "' + Snap.Employee + '".');
              if Q.FieldByName('SubmittedByID').IsNull then
                LogMsg('Time Card (' + Snap.Received + ', job ' + Snap.JobNum +
                  '): no active Training_Employees match for SubmittedBy "' + SubmittedBy + '".');
            finally
              Q.Free;
            end;
          end;

          FDBConnection.Commit;
        except
          on E: Exception do
          begin
            FDBConnection.Rollback;
            AnyFailure := True;
            ErrMsg := E.Message;
          end;
        end;

        if AnyFailure then
        begin
          Inc(FailedEmails);
          FTimeCardTable.DisableControls;
          try
            FTimeCardTable.First;
            while not FTimeCardTable.Eof do
            begin
              if FTimeCardTable.FieldByName('MessageID').AsString = MsgID then
              begin
                FTimeCardTable.Edit;
                FTimeCardTable.FieldByName('Status').AsString := 'DB error: ' + ErrMsg;
                FTimeCardTable.Post;
              end;
              FTimeCardTable.Next;
            end;
          finally
            FTimeCardTable.EnableControls;
          end;
          LogMsg(Format('Time Card email failed to save (%d job row(s)): %s', [Rows.Count, ErrMsg]));
        end
        else
        begin
          if DeleteMessage(FConfig, FAccessToken, MsgID, LogMsg) then
          begin
            while FTimeCardTable.Locate('MessageID', MsgID, []) do
              FTimeCardTable.Delete;
            Inc(SavedEmails);
            LogMsg(Format('Time Card email saved & deleted (%d job row(s)).', [Rows.Count]));
          end
          else
          begin
            FTimeCardTable.DisableControls;
            try
              FTimeCardTable.First;
              while not FTimeCardTable.Eof do
              begin
                if FTimeCardTable.FieldByName('MessageID').AsString = MsgID then
                begin
                  FTimeCardTable.Edit;
                  FTimeCardTable.FieldByName('Status').AsString :=
                    'Saved to DB but delete from mailbox failed';
                  FTimeCardTable.Post;
                end;
                FTimeCardTable.Next;
              end;
            finally
              FTimeCardTable.EnableControls;
            end;
            Inc(SavedEmails);
            LogMsg('Time Card email saved to DB but failed to delete the source ' +
              'email - left in inbox rather than risk a duplicate import.');
          end;
        end;
      finally
        Rows.Free;
      end;
    end;

    if SkippedEmails > 0 then
      LogMsg(Format('Time Card save pass: %d email(s) saved, %d skipped (a job was flagged), %d failed.',
        [SavedEmails, SkippedEmails, FailedEmails]))
    else
      LogMsg(Format('Time Card save pass: %d email(s) saved, %d skipped, %d failed.',
        [SavedEmails, SkippedEmails, FailedEmails]));
  finally
    MessageOrder.Free;
    MessageAllOK.Free;
  end;
end;

procedure TMainForm.AddPreWalkRow(const MessageID, Received, Body: string);
var
  Entry: TPreWalkEntry;
  StatusParts: TStringList;
begin
  Entry := ExtractPreWalk(Body);

  StatusParts := TStringList.Create;
  try
    StatusParts.Delimiter := ';';
    StatusParts.StrictDelimiter := True;

    if Entry.JobNum = '' then StatusParts.Add('missing JobNum');
    if not Entry.DateParsedOK then StatusParts.Add('date not parsed: "' + Entry.DateOfPreWalkRaw + '"');
    if not Entry.EndMarkerFound then StatusParts.Add('no end marker found');

    FPreWalkTable.Insert;
    FPreWalkTable.FieldByName('MessageID').AsString := MessageID;
    FPreWalkTable.FieldByName('Received').AsString := Received;
    FPreWalkTable.FieldByName('JobNum').AsString := Entry.JobNum;
    FPreWalkTable.FieldByName('DateOfPreWalkRaw').AsString := Entry.DateOfPreWalkRaw;
    if Entry.DateParsedOK then
      FPreWalkTable.FieldByName('DateOfPreWalk').AsDateTime := Entry.DateOfPreWalk;
    FPreWalkTable.FieldByName('PreWalkBy').AsString := Entry.PreWalkBy;
    FPreWalkTable.FieldByName('IsThisALivedInHouse').AsString := Entry.IsThisALivedInHouse;
    FPreWalkTable.FieldByName('SalePerson').AsString := Entry.SalePerson;
    FPreWalkTable.FieldByName('EmergencyCalls').AsString := Entry.EmergencyCalls;
    FPreWalkTable.FieldByName('Breakers').AsString := Entry.Breakers;
    FPreWalkTable.FieldByName('AreaClear').AsString := Entry.AreaClear;
    FPreWalkTable.FieldByName('SafetyCones').AsString := Entry.SafetyCones;
    FPreWalkTable.FieldByName('HandRails').AsString := Entry.HandRails;
    FPreWalkTable.FieldByName('RestRooms').AsString := Entry.RestRooms;
    FPreWalkTable.FieldByName('TruckAccess').AsString := Entry.TruckAccess;
    FPreWalkTable.FieldByName('BuildingEntrance').AsString := Entry.BuildingEntrance;
    FPreWalkTable.FieldByName('FloorProtection').AsString := Entry.FloorProtection;
    FPreWalkTable.FieldByName('TypeFloorProtection').AsString := Entry.TypeFloorProtection;
    FPreWalkTable.FieldByName('PlaceCabinets').AsString := Entry.PlaceCabinets;
    FPreWalkTable.FieldByName('InstallToeSkin').AsString := Entry.InstallToeSkin;
    FPreWalkTable.FieldByName('CutDownCabinets').AsString := Entry.CutDownCabinets;
    FPreWalkTable.FieldByName('InstallDays').AsString := Entry.InstallDays;
    FPreWalkTable.FieldByName('InstallerCount').AsString := Entry.InstallerCount;
    FPreWalkTable.FieldByName('PlaceGarbage').AsString := Entry.PlaceGarbage;
    FPreWalkTable.FieldByName('ChargeGarbage').AsString := Entry.ChargeGarbage;
    FPreWalkTable.FieldByName('StartTime').AsString := Entry.StartTime;
    FPreWalkTable.FieldByName('Status').AsString :=
      IfThen(StatusParts.Count = 0, 'OK', StatusParts.DelimitedText);
    FPreWalkTable.Post;

    if StatusParts.Count > 0 then
      LogMsg('Pre-Walk row flagged (' + Received + '): ' + StatusParts.DelimitedText);
  finally
    StatusParts.Free;
  end;
end;

// Same single-insert-per-email shape as Maintenance/Error. Note this only
// covers SQL1 (the PreWalks insert) - SQL2, the job-number-part matching
// against PCJobData, is a separate periodic batch step run after a batch
// of Pre-Walk emails have been imported, not part of per-email saving.
// Ask if/when that should be automated too.
procedure TMainForm.SavePreWalkApprovedRows;
var
  Q: TFDQuery;
  RowsToProcess: TList<string>;
  MsgID: string;
  Saved, Skipped, Failed: Integer;
begin
  RowsToProcess := TList<string>.Create;
  try
    FPreWalkTable.DisableControls;
    try
      FPreWalkTable.First;
      while not FPreWalkTable.Eof do
      begin
        if FPreWalkTable.FieldByName('Status').AsString = 'OK' then
          RowsToProcess.Add(FPreWalkTable.FieldByName('MessageID').AsString);
        FPreWalkTable.Next;
      end;
    finally
      FPreWalkTable.EnableControls;
    end;

    Saved := 0;
    Skipped := 0;
    Failed := 0;

    for MsgID in RowsToProcess do
    begin
      if not FPreWalkTable.Locate('MessageID', MsgID, []) then
        Continue;

      Q := TFDQuery.Create(nil);
      try
        Q.Connection := FDBConnection;
        Q.SQL.Text :=
          'DECLARE @JOBNUM VARCHAR(10) = :JobNum' + sLineBreak +
          'DECLARE @DATEOFPREWALK DATETIME = :DateOfPreWalk' + sLineBreak +
          'DECLARE @PREWALKBY VARCHAR(50) = :PreWalkBy' + sLineBreak +
          'DECLARE @ISTHISALIVEDINHOUSE VARCHAR(10) = :IsThisALivedInHouse' + sLineBreak +
          'DECLARE @SALEPERSON VARCHAR(50) = :SalePerson' + sLineBreak +
          'DECLARE @EMERGENCYCALLS VARCHAR(10) = :EmergencyCalls' + sLineBreak +
          'DECLARE @BREAKERS VARCHAR(10) = :Breakers' + sLineBreak +
          'DECLARE @AREACLEAR VARCHAR(10) = :AreaClear' + sLineBreak +
          'DECLARE @SAFETYCONES VARCHAR(10) = :SafetyCones' + sLineBreak +
          'DECLARE @HANDRAILS VARCHAR(10) = :HandRails' + sLineBreak +
          'DECLARE @RESTROOMS VARCHAR(10) = :RestRooms' + sLineBreak +
          'DECLARE @TRUCKACCESS VARCHAR(50) = :TruckAccess' + sLineBreak +
          'DECLARE @BUILDINGENTRANCE VARCHAR(50) = :BuildingEntrance' + sLineBreak +
          'DECLARE @FLOORPROTECTION VARCHAR(10) = :FloorProtection' + sLineBreak +
          'DECLARE @TYPEFLOORPROTECTION VARCHAR(50) = :TypeFloorProtection' + sLineBreak +
          'DECLARE @PLACECABINETS VARCHAR(50) = :PlaceCabinets' + sLineBreak +
          'DECLARE @INSTALLTOESKIN VARCHAR(10) = :InstallToeSkin' + sLineBreak +
          'DECLARE @CUTDOWNCABINETS VARCHAR(10) = :CutDownCabinets' + sLineBreak +
          'DECLARE @INSTALLDAYS VARCHAR(10) = :InstallDays' + sLineBreak +
          'DECLARE @INSTALLERCOUNT VARCHAR(10) = :InstallerCount' + sLineBreak +
          'DECLARE @PLACEGARBAGE VARCHAR(50) = :PlaceGarbage' + sLineBreak +
          'DECLARE @CHARGEGARBAGE VARCHAR(10) = :ChargeGarbage' + sLineBreak +
          'DECLARE @STARTTIME VARCHAR(10) = :StartTime' + sLineBreak +
          'DECLARE @ROWSINSERTED INT = 0' + sLineBreak +
          '' + sLineBreak +
          'INSERT INTO PreWalks VALUES' + sLineBreak +
          '  (@JOBNUM, @DATEOFPREWALK, @PREWALKBY, @ISTHISALIVEDINHOUSE, @SALEPERSON, @EMERGENCYCALLS,' + sLineBreak +
          '   @BREAKERS, @AREACLEAR, @SAFETYCONES, @HANDRAILS, @RESTROOMS, @TRUCKACCESS, @BUILDINGENTRANCE,' + sLineBreak +
          '   @FLOORPROTECTION, @TYPEFLOORPROTECTION, @PLACECABINETS, @INSTALLTOESKIN, @CUTDOWNCABINETS,' + sLineBreak +
          '   @INSTALLDAYS, @INSTALLERCOUNT, @PLACEGARBAGE, @CHARGEGARBAGE, @STARTTIME, 0)' + sLineBreak +
          '' + sLineBreak +
          'SET @ROWSINSERTED = @@ROWCOUNT' + sLineBreak +
          '' + sLineBreak +
          'SELECT @ROWSINSERTED AS RowsInserted';

        Q.ParamByName('JobNum').AsString := FPreWalkTable.FieldByName('JobNum').AsString;
        Q.ParamByName('DateOfPreWalk').AsDateTime := FPreWalkTable.FieldByName('DateOfPreWalk').AsDateTime;
        Q.ParamByName('PreWalkBy').AsString := FPreWalkTable.FieldByName('PreWalkBy').AsString;
        Q.ParamByName('IsThisALivedInHouse').AsString := FPreWalkTable.FieldByName('IsThisALivedInHouse').AsString;
        Q.ParamByName('SalePerson').AsString := FPreWalkTable.FieldByName('SalePerson').AsString;
        Q.ParamByName('EmergencyCalls').AsString := FPreWalkTable.FieldByName('EmergencyCalls').AsString;
        Q.ParamByName('Breakers').AsString := FPreWalkTable.FieldByName('Breakers').AsString;
        Q.ParamByName('AreaClear').AsString := FPreWalkTable.FieldByName('AreaClear').AsString;
        Q.ParamByName('SafetyCones').AsString := FPreWalkTable.FieldByName('SafetyCones').AsString;
        Q.ParamByName('HandRails').AsString := FPreWalkTable.FieldByName('HandRails').AsString;
        Q.ParamByName('RestRooms').AsString := FPreWalkTable.FieldByName('RestRooms').AsString;
        Q.ParamByName('TruckAccess').AsString := FPreWalkTable.FieldByName('TruckAccess').AsString;
        Q.ParamByName('BuildingEntrance').AsString := FPreWalkTable.FieldByName('BuildingEntrance').AsString;
        Q.ParamByName('FloorProtection').AsString := FPreWalkTable.FieldByName('FloorProtection').AsString;
        Q.ParamByName('TypeFloorProtection').AsString := FPreWalkTable.FieldByName('TypeFloorProtection').AsString;
        Q.ParamByName('PlaceCabinets').AsString := FPreWalkTable.FieldByName('PlaceCabinets').AsString;
        Q.ParamByName('InstallToeSkin').AsString := FPreWalkTable.FieldByName('InstallToeSkin').AsString;
        Q.ParamByName('CutDownCabinets').AsString := FPreWalkTable.FieldByName('CutDownCabinets').AsString;
        Q.ParamByName('InstallDays').AsString := FPreWalkTable.FieldByName('InstallDays').AsString;
        Q.ParamByName('InstallerCount').AsString := FPreWalkTable.FieldByName('InstallerCount').AsString;
        Q.ParamByName('PlaceGarbage').AsString := FPreWalkTable.FieldByName('PlaceGarbage').AsString;
        Q.ParamByName('ChargeGarbage').AsString := FPreWalkTable.FieldByName('ChargeGarbage').AsString;
        Q.ParamByName('StartTime').AsString := FPreWalkTable.FieldByName('StartTime').AsString;

        FDBConnection.StartTransaction;
        try
          Q.Open;

          if Q.FieldByName('RowsInserted').AsInteger > 0 then
          begin
            FDBConnection.Commit;

            if DeleteMessage(FConfig, FAccessToken, MsgID, LogMsg) then
            begin
              FPreWalkTable.Delete;
              Inc(Saved);
              LogMsg('Pre-Walk saved & deleted.');
            end
            else
            begin
              Inc(Saved);
              FPreWalkTable.Edit;
              FPreWalkTable.FieldByName('Status').AsString :=
                'Saved to DB but delete from mailbox failed';
              FPreWalkTable.Post;
              LogMsg('Pre-Walk saved to DB but failed to delete the source ' +
                'email - left in inbox rather than risk a duplicate import.');
            end;
          end
          else
          begin
            FDBConnection.Rollback;
            Inc(Skipped);
            FPreWalkTable.Edit;
            FPreWalkTable.FieldByName('Status').AsString := 'DB insert produced 0 rows (unexpected)';
            FPreWalkTable.Post;
            LogMsg('Pre-Walk row not inserted for an unexpected reason - left in inbox for review.');
          end;
        except
          on E: Exception do
          begin
            FDBConnection.Rollback;
            Inc(Failed);
            FPreWalkTable.Edit;
            FPreWalkTable.FieldByName('Status').AsString := 'DB error: ' + E.Message;
            FPreWalkTable.Post;
            LogMsg('Pre-Walk DB write failed: ' + E.Message);
          end;
        end;
      finally
        Q.Free;
      end;
    end;

    LogMsg(Format('Pre-Walk save pass: %d saved, %d skipped, %d error(s).', [Saved, Skipped, Failed]));
  finally
    RowsToProcess.Free;
  end;
end;

// Temperature is structurally different from the other four: the data
// lives in CSV attachments, not the body, so this makes its own Graph
// call to fetch the attachment list (FetchAttachments is a separate
// endpoint from the message fetch DoReadEmails already did). Body is
// accepted for signature consistency with the other AddXRow methods but
// isn't used - there's nothing useful in it for this subject.
procedure TMainForm.AddTemperatureRows(const MessageID, Received, Body: string);
var
  RootObj: TJSONObject;
  AttachArr: TJSONArray;
  AttachVal: TJSONValue;
  AttachObj: TJSONObject;
  ODataType, AttachName, ContentBytesB64: string;
  RawBytes: TBytes;
  CSVText: string;
  Readings: TArray<TTemperatureReading>;
  Reading: TTemperatureReading;
  CSVAttachmentCount: Integer;
  StatusParts: TStringList;
begin
  RootObj := FetchAttachments(FConfig, FAccessToken, MessageID, LogMsg);
  if not Assigned(RootObj) then
  begin
    LogMsg('Temperature (' + Received + '): failed to fetch attachment list.');
    Exit;
  end;

  try
    AttachArr := RootObj.GetValue('value') as TJSONArray;

    if AttachArr.Count = 0 then
    begin
      LogMsg('Temperature (' + Received + '): no attachments on this email - left in inbox.');
      Exit;
    end;

    LogMsg(Format('Temperature (%s): %d attachment(s) found on this email.', [Received, AttachArr.Count]));

    CSVAttachmentCount := 0;

    for AttachVal in AttachArr do
    begin
      AttachObj := AttachVal as TJSONObject;
      // Graph's GET response omits the leading '#' - that prefix is only
      // used when specifying a type in a request body (e.g. POSTing a new
      // attachment), not when Graph returns one to you. Strip it if present
      // anyway, so this keeps working if that ever changes.
      ODataType := StringReplace(AttachObj.GetValue<string>('@odata.type', ''), '#', '', [rfReplaceAll]);
      AttachName := AttachObj.GetValue<string>('name', '');

      LogMsg(Format('Temperature (%s): attachment "%s" (type: %s)', [Received, AttachName, ODataType]));

      // Graph's default 'minimal metadata' response mode omits @odata.type
      // when it's the default/inferable type for the context - for message
      // attachments, that default is a plain file attachment. So a blank
      // type here means "assume file attachment", not "reject it" - only
      // an explicit different type (itemAttachment, referenceAttachment)
      // should actually be skipped.
      if (ODataType <> '') and (not SameText(ODataType, 'microsoft.graph.fileAttachment')) then
      begin
        LogMsg('Temperature (' + Received + '): attachment "' + AttachName +
          '" skipped - not a file attachment (type was "' + ODataType + '").');
        Continue;
      end;

      if not AttachName.ToLower.EndsWith('.csv') then
      begin
        LogMsg('Temperature (' + Received + '): attachment "' + AttachName +
          '" skipped - name does not end in ".csv".');
        Continue;
      end;

      Inc(CSVAttachmentCount);

      ContentBytesB64 := AttachObj.GetValue<string>('contentBytes', '');
      if ContentBytesB64 = '' then
      begin
        LogMsg('Temperature (' + Received + '): attachment "' + AttachName +
          '" has no contentBytes (too large for inline retrieval?) - skipped.');
        Continue;
      end;

      try
        RawBytes := TNetEncoding.Base64.Decode(TEncoding.ASCII.GetBytes(ContentBytesB64));
        CSVText := TEncoding.UTF8.GetString(RawBytes);
      except
        on E: Exception do
        begin
          LogMsg('Temperature (' + Received + '): failed to decode attachment "' +
            AttachName + '": ' + E.Message);
          Continue;
        end;
      end;

      Readings := ExtractTemperatureReadings(CSVText, AttachName);

      for Reading in Readings do
      begin
        StatusParts := TStringList.Create;
        try
          StatusParts.Delimiter := ';';
          StatusParts.StrictDelimiter := True;

          if not Reading.FrequencyParsedOK then
            StatusParts.Add('Frequency not parsed: "' + Reading.FrequencyRaw + '"');
          if not IsBlankOrNumeric(Reading.Temperature) then
            StatusParts.Add('Temperature not numeric: "' + Reading.Temperature + '"');
          if not IsBlankOrNumeric(Reading.Humidity) then
            StatusParts.Add('Humidity not numeric: "' + Reading.Humidity + '"');
          if Reading.Area = '' then
            StatusParts.Add('Area not recognized from filename "' + AttachName + '"');

          FTemperatureTable.Insert;
          FTemperatureTable.FieldByName('MessageID').AsString := MessageID;
          FTemperatureTable.FieldByName('Received').AsString := Received;
          FTemperatureTable.FieldByName('AttachmentName').AsString := AttachName;
          FTemperatureTable.FieldByName('FrequencyRaw').AsString := Reading.FrequencyRaw;
          if Reading.FrequencyParsedOK then
            FTemperatureTable.FieldByName('Frequency').AsDateTime := Reading.Frequency;
          FTemperatureTable.FieldByName('Temperature').AsString := Reading.Temperature;
          FTemperatureTable.FieldByName('Humidity').AsString := Reading.Humidity;
          FTemperatureTable.FieldByName('Area').AsString := Reading.Area;
          FTemperatureTable.FieldByName('Status').AsString :=
            IfThen(StatusParts.Count = 0, 'OK', StatusParts.DelimitedText);
          FTemperatureTable.Post;
        finally
          StatusParts.Free;
        end;
      end;

      LogMsg(Format('Temperature (%s): attachment "%s" - %d reading(s) extracted.',
        [Received, AttachName, Length(Readings)]));
    end;

    if CSVAttachmentCount = 0 then
      LogMsg('Temperature (' + Received + '): no CSV attachments among ' +
        IntToStr(AttachArr.Count) + ' attachment(s) - left in inbox.');
  finally
    RootObj.Free;
  end;
end;

// Unlike the other four, this saves per-ROW (each reading is independent,
// there's no relational link between rows the way Time Card's job entries
// share a HeaderID). The source email is only deleted once every reading
// extracted from it - across however many CSV attachments it had - has
// been successfully saved; if any row for that email is still flagged or
// failed to save, the email is left alone.
procedure TMainForm.SaveTemperatureApprovedRows;
var
  Q: TFDQuery;
  MsgID: string;
  TouchedMessages: TList<string>;
  Saved, Skipped, Failed, EmailsDone, EmailsLeft: Integer;
  RowTemperature, RowHumidity, RowArea: string;
  RowFrequency: TDateTime;
begin
  TouchedMessages := TList<string>.Create;
  try
    Saved := 0;
    Skipped := 0;
    Failed := 0;

    FTemperatureTable.DisableControls;
    try
      FTemperatureTable.First;
      while not FTemperatureTable.Eof do
      begin
        if FTemperatureTable.FieldByName('Status').AsString <> 'OK' then
        begin
          FTemperatureTable.Next;
          Continue;
        end;

        MsgID := FTemperatureTable.FieldByName('MessageID').AsString;
        if not TouchedMessages.Contains(MsgID) then
          TouchedMessages.Add(MsgID);

        RowFrequency := FTemperatureTable.FieldByName('Frequency').AsDateTime;
        RowTemperature := FTemperatureTable.FieldByName('Temperature').AsString;
        RowHumidity := FTemperatureTable.FieldByName('Humidity').AsString;
        RowArea := FTemperatureTable.FieldByName('Area').AsString;

        Q := TFDQuery.Create(nil);
        try
          Q.Connection := FDBConnection;
          Q.SQL.Text :=
            'DECLARE @FREQUENCY DATETIME = :Frequency' + sLineBreak +
            'DECLARE @TEMPERATURE FLOAT = :Temperature' + sLineBreak +
            'DECLARE @HUMIDITY FLOAT = :Humidity' + sLineBreak +
            'DECLARE @AREA VARCHAR(50) = :Area' + sLineBreak +
            'DECLARE @ROWSINSERTED INT = 0' + sLineBreak +
            '' + sLineBreak +
            'INSERT INTO MfgTemperature (Frequency, Temperature, Humidity, Area)' + sLineBreak +
            'VALUES (@FREQUENCY, @TEMPERATURE, @HUMIDITY, @AREA)' + sLineBreak +
            '' + sLineBreak +
            'SET @ROWSINSERTED = @@ROWCOUNT' + sLineBreak +
            '' + sLineBreak +
            'SELECT @ROWSINSERTED AS RowsInserted';

          Q.ParamByName('Frequency').AsDateTime := RowFrequency;
          if Trim(RowTemperature) = '' then
            Q.ParamByName('Temperature').Clear
          else
            Q.ParamByName('Temperature').AsFloat := StrToFloat(Trim(RowTemperature));
          if Trim(RowHumidity) = '' then
            Q.ParamByName('Humidity').Clear
          else
            Q.ParamByName('Humidity').AsFloat := StrToFloat(Trim(RowHumidity));
          Q.ParamByName('Area').AsString := RowArea;

          FDBConnection.StartTransaction;
          try
            Q.Open;

            if Q.FieldByName('RowsInserted').AsInteger > 0 then
            begin
              FDBConnection.Commit;
              Inc(Saved);
              FTemperatureTable.Delete; // repositions the cursor on its own
              Continue; // skip the Next below - Delete already moved us on
            end
            else
            begin
              FDBConnection.Rollback;
              Inc(Skipped);
              FTemperatureTable.Edit;
              FTemperatureTable.FieldByName('Status').AsString := 'DB insert produced 0 rows (unexpected)';
              FTemperatureTable.Post;
            end;
          except
            on E: Exception do
            begin
              FDBConnection.Rollback;
              Inc(Failed);
              FTemperatureTable.Edit;
              FTemperatureTable.FieldByName('Status').AsString := 'DB error: ' + E.Message;
              FTemperatureTable.Post;
            end;
          end;
        finally
          Q.Free;
        end;

        FTemperatureTable.Next;
      end;
    finally
      FTemperatureTable.EnableControls;
    end;

    LogMsg(Format('Temperature save pass: %d reading(s) saved, %d skipped, %d error(s).',
      [Saved, Skipped, Failed]));

    // Now decide, per email touched, whether every reading from it made it
    // in - only delete if none of its rows remain in the grid.
    EmailsDone := 0;
    EmailsLeft := 0;

    for MsgID in TouchedMessages do
    begin
      if FTemperatureTable.Locate('MessageID', MsgID, []) then
      begin
        Inc(EmailsLeft);
        Continue; // still has unsaved/flagged rows - leave the email alone
      end;

      if DeleteMessage(FConfig, FAccessToken, MsgID, LogMsg) then
      begin
        Inc(EmailsDone);
        LogMsg('Temperature email fully saved & deleted.');
      end
      else
        LogMsg('Temperature email fully saved to DB but failed to delete - left in inbox.');
    end;

    LogMsg(Format('Temperature: %d email(s) fully processed, %d email(s) still have unsaved/flagged rows.',
      [EmailsDone, EmailsLeft]));
  finally
    TouchedMessages.Free;
  end;
end;

{ ------------------------------------------------------------------------ }
{  Read + dispatch                                                         }
{ ------------------------------------------------------------------------ }

procedure TMainForm.DoReadEmails;
const
  MAX_PAGES = 50; // 50 pages * up to 50 msgs/page = 2,500 msg safety cap
var
  RootObj: TJSONObject;
  MessagesArr: TJSONArray;
  MsgVal: TJSONValue;
  MsgObj: TJSONObject;
  Subject, Body, Received, MsgID, NextURL: string;
  Rule: TSubjectRule;
  Matched: Boolean;
  Memo: TMemo;
  Counts: TDictionary<string, Integer>;
  UnmatchedCount, PageNum, TotalFetched: Integer;
begin
  if not EnsureToken then
  begin
    LogMsg('Cannot read emails - no valid access token.');
    Exit;
  end;

  Counts := TDictionary<string, Integer>.Create;
  try
    for Rule in SUBJECT_RULES do
      Counts.Add(Rule.TabName, 0);
    UnmatchedCount := 0;

    for Rule in SUBJECT_RULES do
      if not IsSubjectEnabled(Rule.TabName) then
        LogMsg(Rule.TabName + ' is unchecked - its emails will be left as Unmatched this run.');

    LogMsg('Fetching messages from ' + FConfig.MailboxUPN + '...');

    // Loops across pages via Graph's '@odata.nextLink' - a busy inbox
    // (more than 50 messages) used to mean anything past the first page
    // was silently never seen. Each page is fully processed and freed
    // before the next one is fetched.
    NextURL := '';   // '' -> FetchMessages builds the default first-page query
    PageNum := 0;
    TotalFetched := 0;

    repeat
      Inc(PageNum);
      RootObj := FetchMessages(FConfig, FAccessToken, LogMsg, NextURL);
      if not Assigned(RootObj) then
      begin
        LogMsg('Fetch failed on page ' + IntToStr(PageNum) +
          ' - stopping here (messages from earlier pages, if any, were already processed).');
        Break;
      end;

      try
        MessagesArr := RootObj.GetValue('value') as TJSONArray;
        Inc(TotalFetched, MessagesArr.Count);

        for MsgVal in MessagesArr do
        begin
          MsgObj   := MsgVal as TJSONObject;
          Subject  := MsgObj.GetValue<string>('subject', '');
          MsgID    := MsgObj.GetValue<string>('id', '');
          Received := MsgObj.GetValue<string>('receivedDateTime', '');
          Body     := (MsgObj.GetValue('body') as TJSONObject).GetValue<string>('content', '');

          Matched := False;
          for Rule in SUBJECT_RULES do
          begin
            if not IsSubjectEnabled(Rule.TabName) then
              Continue;

            if Subject.ToLower.Contains(Rule.MatchText.ToLower) then
            begin
              // Grid-backed subjects don't use the raw-body memo the same
              // way as plain subjects, but we still keep one per tab (see
              // BuildReviewGrid) so the source text is visible for
              // cross-checking against the extracted row(s).
              Memo := FSubjectMemos[Rule.TabName];
              Memo.Lines.Add('----- ' + Received + ' | ' + Subject + ' -----');
              Memo.Lines.Add(Body);
              Memo.Lines.Add('');
              Counts[Rule.TabName] := Counts[Rule.TabName] + 1;
              Matched := True;

              if Rule.TabName = 'Maintenance' then
                AddMaintenanceRow(MsgID, Received, Body)
              else if Rule.TabName = 'Error' then
                AddErrorRow(MsgID, Received, Body)
              else if Rule.TabName = 'Time Card' then
                AddTimeCardRows(MsgID, Received, Body)
              else if Rule.TabName = 'Pre-Walk' then
                AddPreWalkRow(MsgID, Received, Body)
              else if Rule.TabName = 'Temperature' then
                AddTemperatureRows(MsgID, Received, Body);

              Break;
            end;
          end;

          if not Matched then
          begin
            Inc(UnmatchedCount);
            LogMsg('No subject match, left unread: "' + Subject + '"');
          end;
        end;

        NextURL := RootObj.GetValue<string>('@odata.nextLink', '');
      finally
        RootObj.Free;
      end;

      if (NextURL <> '') and (PageNum >= MAX_PAGES) then
      begin
        LogMsg(Format('Reached the %d-page safety limit (%d messages fetched) - stopping ' +
          'even though more pages remain. Raise MAX_PAGES in DoReadEmails if the inbox is ' +
          'genuinely this backed up.', [MAX_PAGES, TotalFetched]));
        NextURL := '';
      end;
    until NextURL = '';

    LogMsg(Format('Fetched %d message(s) across %d page(s).', [TotalFetched, PageNum]));

    for Rule in SUBJECT_RULES do
      LogMsg(Format('%s: %d message(s)', [Rule.TabName, Counts[Rule.TabName]]));
    LogMsg(Format('Unmatched: %d message(s)', [UnmatchedCount]));
  finally
    Counts.Free;
  end;
end;

procedure TMainForm.btnReadEmailsClick(Sender: TObject);
begin
  DoReadEmails;
end;

procedure TMainForm.RunAutomated;
begin
  LogMsg('=== Automated run started ===');
  DoTestConnection;
  if FAccessToken <> '' then
  begin
    DoReadEmails;
    DoSaveToDatabase; // internally does nothing if Dry Run is checked
  end;
  LogMsg('=== Automated run complete ===');
end;

end.
