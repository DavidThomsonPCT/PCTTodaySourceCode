(******************************************************************************
* udmGASBinder.pas: gasBinder's datamodule
* Encapsulates all ADO Server connectivity
*
* NOTES:
*
******************************************************************************)
unit udmGASBinder;

interface
uses
  Windows, SysUtils, Dialogs, Forms, Classes, Controls, DB, uAppLog, ADODB, IniFiles;

type
  TdmGASBinder = class(TDataModule)
    dsGasBinderMap: TDataSource;
    dsUserDepts: TDataSource;
    dsGasForms: TDataSource;
    dsUsers: TDataSource;
    dsDeptDefaults: TDataSource;
    dsDeptGroups: TDataSource;

    dsgasApps: TDataSource;
    dsGasBinderPrefs: TDataSource;
    dsSearch: TDataSource;
    dsSearch2: TDataSource;
    dsAppExceptions: TDataSource;
    dsQrySearch: TDataSource;
    dsQrySearch1: TDataSource;
    dsQrySearch2: TDataSource;
    dsQrySearch3: TDataSource;
    dsGASComponentLists: TDataSource;
    dsGasGUM: TDataSource;
    dbGASBinder: TADOConnection;
    tblUsers: TADOTable;
    tblUserDepts: TADOTable;
    tblDeptGroups: TADOTable;
    tblAppExceptions: TADOTable;
    tblGasGUM: TADOTable;
    tblGASApps: TADOTable;
    tblGASForms: TADOTable;
    tblGASBinderMap: TADOTable;
    tblDeptDefaults: TADOTable;
    tblGASComponentLists: TADOTable;
    tblSearch: TADOTable;
    tblSearch2: TADOTable;
    qrySearch: TADOQuery;
    qrySearch1: TADOQuery;
    qrySearch2: TADOQuery;
    qrySearch3: TADOQuery;
    dsQryGasApps: TDataSource;
    qryGasApps: TADOQuery;
    dsQryGridView: TDataSource;
    qryGridView: TADOQuery;
    gasUserSiteID: TADODataSet;
    gasBinderPrefs: TADOQuery;
    updGasBinderMap: TADOCommand;
    qryNetworkSite: TADODataSet;
    qryBinderPrefs: TADODataSet;
    qryPrefsforUserDomain: TADODataSet;
    qryReportName: TADODataSet;
    qryIsAccountManager: TADODataSet;
    qryWhichSQLServerToUse: TADODataSet;
    qryProductLineColors: TADODataSet;
    qryIsProductSales: TADODataSet;
    updAudit: TADOCommand;
    qryIsProductionSales: TADODataSet;
    qryGASComponentLists: TADODataSet;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
    procedure ConnectError(Sender: TObject);
    procedure UpdateError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure PostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure dsGasGUMDataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
     AppLog: TLogFile;
    FUserSiteID: String;
    FIsNewVersionDlgOpen: boolean;
    FLiveTestPlay: String;
    FSQLServerName: String;
    procedure SetUserSiteID(const Value: String);
    function BuildConnectionString(const aConnectionSection: String;
      var sServer:String): String;
    procedure SetIsNewVersionDlgOpen(const Value: boolean);
    function GetSQLServer(const aLiveTestPlay: String): String;
    function GetSQLServerName: String;
  public
    { Public declarations }
    RunLog: Boolean;
    slAppParamsList: TStringList;
    sServer: String;
    procedure DoConnect;
    procedure DoDisConnect;
    function  GetAppParamValue(sParam: String): String;
    function GetDBServer: String;
    procedure SetDBServer(strDBServer: String);
    function  GetGridViewQuery(sQueryID: String): Variant;
    procedure AuditApp(const aAppID, aUserID: string);
    property UserSiteID: String read FUserSiteID write SetUserSiteID;
    property IsNewVersionDlgOpen: boolean read FIsNewVersionDlgOpen write SetIsNewVersionDlgOpen;
    property LiveTestPlay: String read FLiveTestPlay write FLiveTestPlay;
    property SQLServerName: String read GetSQLServerName write FSQLServerName;
  end;

var
  dmGASBinder: TdmGASBinder;
  sUserID,sAppID: String;

implementation

{$R *.dfm}

uses  StrUtils, ugasBinder, System.UITypes;


//*****************************************************************************
// DESCRIPTION: Create the datamodule
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TdmGASBinder.DataModuleCreate(Sender: TObject);
var
  i: Integer;
  sSrvr, sConnectionString: String;
begin
//  if AppLog = nil then
  AppLog := TLogFile.Create(nil);
  AppLog.Msg := '';
  AppLog.Msg := '';
  AppLog.Msg := '';
  AppLog.Msg := '';
  AppLog.msg := '************************************************************';
  AppLog.msg := 'Starting new gasBinder Session: ';
  AppLog.msg := '************************************************************';
  AppLog.msg := 'ENTER dmGASBinder.DataModuleCreate';
  AppLog.msg := '  Firing up Logging';

  AppLog.Msg := '  Loading commandline parameters ';

  if ContainsText(ExtractFilePath(Application.ExeName), '\pctToday\') then
    FLiveTestPlay := 'Live'
  else
  if ContainsText(ExtractFilePath(Application.ExeName), '\pctTest\') then
    FLiveTestPlay := 'Test'
  else
  if ContainsText(ExtractFilePath(Application.ExeName), '\pctPlay\') then
    FLiveTestPlay := 'Play';

  slAppParamsList := TStringList.Create;
  for i := 0 to ParamCount do
  begin
    slAppParamsList.Add(ParamStr(i));
    AppLog.Msg := '    Added cmd param: ' + ParamStr(i);
  end;

  if Length(FLiveTestPlay) = 0 then
  begin
    // add the application parameters to a list : slAppParamsList

    sConnectionString := BuildConnectionString('SQLConnection',sServer);

    if Length(sConnectionString) > 0 then
    begin
      dbGASBinder.Close;
      dbGASBinder.ConnectionString := '';
      dbGASBinder.ConnectionString := sConnectionString;
      sSrvr := GetAppParamValue('dbSERVER');

      if UpperCase(sSrvr) <> '' then SetDBServer(sSrvr);
      AppLog.Msg := '      Using Server: ' + sServer;
      Application.ProcessMessages;
      dbGASBinder.Open;
    end
    else
    begin
      {$region 'Current SQL Connection Code'}
//      with dbGASBinder do
//      begin
//        sServer:= gasBinder.ExtractServerName(ConnectionString);
//      end;
//      if Pos(';', sServer) > 0 then sServer:= LeftStr(sServer, Pos(';', sServer) - 1);
//
//      sSrvr := GetAppParamValue('dbSERVER');
//
//      if UpperCase(sSrvr) <> '' then SetDBServer(sSrvr);
//
//      AppLog.Msg := '      Using Server: ' + sServer;
//      Application.ProcessMessages;
//      Self.dbGASBinder.Open;
//
//      DoConnect;
      {$endregion}

      {$region 'Future SQL Connection Code'}
      sServer:= GetSQLServerName;

      if Length(sServer) = 0 then
      begin
        with dbGASBinder do
        begin
          sServer:= gasBinder.ExtractServerName(ConnectionString);
        end;
      end;
      if Pos(';', sServer) > 0 then sServer:= LeftStr(sServer, Pos(';', sServer) - 1);

      sSrvr := GetAppParamValue('dbSERVER');

      if Length(sSrvr) <> 0 then
        SetDBServer(sSrvr)
      else
      begin
        SetDBServer(sServer)
      end;

      AppLog.Msg := '      Using Server ('+FLiveTestPlay+'): ' + sServer;
      Application.ProcessMessages;
      Self.dbGASBinder.Open;

      DoConnect;
      {$endregion}
    end;
  end
  else
  begin
    {$region 'Future SQL Connection Code'}
    sServer:= GetSQLServerName;

    if Length(sServer) = 0 then
    begin
      with dbGASBinder do
      begin
        sServer:= gasBinder.ExtractServerName(ConnectionString);
      end;
    end;
    if Pos(';', sServer) > 0 then sServer:= LeftStr(sServer, Pos(';', sServer) - 1);

    sSrvr := GetAppParamValue('dbSERVER');

    if Length(sSrvr) <> 0 then
      SetDBServer(sSrvr)
    else
    begin
      SetDBServer(sServer)
    end;

    AppLog.Msg := '      Using Server ('+FLiveTestPlay+'): ' + sServer;
    Application.ProcessMessages;
    Self.dbGASBinder.Open;

    DoConnect;
    {$endregion}

    {$region 'Current SQL Connection Code'}
//    sServer := GetSQLServer(FLiveTestPlay);
//    DoConnect;
    {$endregion}
  end;

  gasUserSiteID.Close;
  gasUserSiteID.Parameters.ParamByName('UserDomain').Value := GetEnvironmentVariable('userdomain');
  gasUserSiteID.Open;
  FUserSiteID := gasUserSiteID.Fields[0].AsString;
  gasUserSiteID.Close;
  AppLog.msg := 'EXIT dmGASBinder.DataModuleCreate';
end;

//*****************************************************************************
// DESCRIPTION: Connect the sql database to the application and open tables.
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TdmGASBinder.DoConnect;
begin
  AppLog.msg := '  ENTER dmGASBinder.DoConnect';
  tblUserDepts.Open;
  AppLog.msg := '    EXIT dmGASBinder.DoConnect';
end;

//*****************************************************************************
// DESCRIPTION: Destroy the datamodule
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TdmGASBinder.DataModuleDestroy(Sender: TObject);
begin
  AppLog.msg := 'ENTER dmGASBinder.DataModuleDestroy';
  DoDisconnect;
  AppLog.msg := 'EXIT dmGASBinder.DatamoduleDestroy';
  FreeAndNil(slAppParamsList);
  FreeAndNil(AppLog);
end;

//*****************************************************************************
// DESCRIPTION: Disconnect the database.
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TdmGASBinder.DoDisconnect;
begin
  AppLog.msg := '  ENTER dmGASBinder.DoDisConnect';
  try
    dbGASBinder.Close;
    AppLog.Msg := '  dbGasBinder database closed.';
  except

  end;

  AppLog.msg := '  EXIT dmGASBinder.DoDisConnect';
end;

procedure TdmGASBinder.dsGasGUMDataChange(Sender: TObject; Field: TField);
begin

end;

//*****************************************************************************
// DESCRIPTION: Return the query text for a given query id.
// PARAMETERS: sQueryID: the query to search for
// BY: Dennis Dean 10/28/09
// NOTES:  Returns empty list if queryID is not found
//*****************************************************************************
function  TdmGASBinder.GetGridViewQuery(sQueryID: String): Variant;
begin
  AppLog.Msg := ' ENTER dmGASBinder.GetGridViewQuery(''' + sQueryID + ''')';
  // retrieve the query text for the given querid
  with qryGridView do begin
    sql.Clear;
    sql.Add('SELECT * from GridViewQueries where QueryID=''' + sQueryID + '''');
    Open;
    // check query result, if found return query text, otherwise log condition.
    // caller is responsible for handling empty list.
    if RecordCount <= 0 then begin
      AppLog.Msg := '    *** Query NOT FOUND ***';
    end
    else if RecordCount = 1 then begin
      AppLog.Msg := '    Found/Returned Query Text';
      Result := FieldValues['QueryText'];
    end
    else
      AppLog.Msg := '    *** More than one match for this form/gridview exists';
  end;

  AppLog.Msg := ' EXIT dmGASBinder.GetGridViewQuery(''' + sQueryID + ''')';
end;


function TdmGASBinder.GetSQLServer(const aLiveTestPlay: String): String;
begin
  Result := '';
  qryWhichSQLServerToUse.Close;
  qryWhichSQLServerToUse.Parameters.ParamByName('LiveTestPlay').Value := aLiveTestPlay;
  qryWhichSQLServerToUse.Open;
  if qryWhichSQLServerToUse.RecordCount = 1 then
    Result := qryWhichSQLServerToUse.FieldByName('ServerName').AsString;
  qryWhichSQLServerToUse.Close;
end;

function TdmGASBinder.GetSQLServerName: String;
var
  IniFile: TInifile;
  IniName, sServerName: String;
begin
  IniName := '\\PCT-FS1\pcti$\Applications\pctToday\SQLServerName.ini';
  AppLog.msg := 'CONNECTION: The configuration file looking...' + IniName;
  if (FileExists(IniName)) then
  begin
    AppLog.msg := 'CONNECTION: The configuration file Found.';
    IniFile := TIniFile.Create(IniName);
    try
      sServerName := IniFile.ReadString('SQLServerName','ServerName','?')
    finally
      IniFile.Free;
    end;
  end
  else
  begin
    AppLog.msg := 'CONNECTION: The configuration file is missing.';
  end;
//  FSQLServerName := sServerName;
  Result := sServerName;
end;

//*****************************************************************************
// DESCRIPTION: Change the database server
// PARAMETERS: strDBServer: String: Name of sql database server to use
// BY: Dennis Dean 5/19/06
// NOTES:
//*****************************************************************************
procedure TdmGASBinder.SetDBServer(strDBServer: String);
var
  sFirst, sSecond, sOrigSvr, sConnectionString: String;
  slConnection: TStringList;
  I: integer;
begin
  slConnection := TStringList.Create;
  AppLog.Msg := '  ENTER TdmGASBinder.SetDBServer(' + strDBServer + ')';
  sOrigSvr:= sServer;
//  dbgasBinder.Params.Values['SERVER NAME'] := strDBServer;
  with dbGASBinder do
  begin
    Close;
    Connected := False;
    Applog.Msg:= '    Original ConnectionString = ' + ConnectionString;
    sConnectionString := ConnectionString;

    {$region 'Current SQL Connection'}
//    sFirst:= LeftStr(sConnectionString,Pos(sServer,sConnectionString) - 1);
//    sSecond:= RightStr(sConnectionString,Length(sConnectionString) - Pos(sServer,sConnectionString) - Length(sServer) + 1);
//    ConnectionString:= sFirst + strDBServer + sSecond;
    {$endregion}

    {$region 'Future SQL Connection Code'}
    slConnection.Delimiter := ';';
    slConnection.StrictDelimiter := True;
    slConnection.DelimitedText := ConnectionString;
    for I := 0 to slConnection.Count - 1 do
    begin
      if ContainsText(slConnection.Strings[i],'Data Source') then
      begin
        slConnection.Strings[i] := 'Data Source='+strDBServer;
        continue;
      end;
    end;
    sConnectionString :='';
    for I := 0 to slConnection.Count - 1 do
    begin
      sConnectionString := sConnectionString + slConnection.Strings[i]+';';
    end;
    ConnectionString:= sConnectionString;
    {$endregion}

    Applog.Msg:= '    New ConnectionString = ' + ConnectionString;
//   Open;
    sServer:= strDBServer;
  end;
  AppLog.msg := '    DB Server changed from: ' + sOrigSvr + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT TdmGASBinder.SetDBServer(' + strDBServer + ')';
  slConnection.Free;
end;

procedure TdmGASBinder.SetIsNewVersionDlgOpen(const Value: boolean);
begin
  FIsNewVersionDlgOpen := Value;
end;

procedure TdmGASBinder.SetUserSiteID(const Value: String);
begin
  FUserSiteID := Value;
end;

//*****************************************************************************
// DESCRIPTION: Report any table/query post errors
// PARAMETERS: DataSet: TDataset: Name of Dataset that caused the error
// BY: Dennis Dean 5/4/07
// NOTES:
//*****************************************************************************
procedure TdmGASBinder.PostError(DataSet: TDataSet; E: EDatabaseError;  var Action: TDataAction);
var sMsg: string;
begin
  AppLog.msg := 'ENTER dmGASBinder.PostError';
  sMsg := 'POST ERROR('+Dataset.Name+'): An error occurred while trying to save a record.'; 
  MessageBox(0, pChar(sMsg), 'Database post error', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
  Action := daAbort;
  DataSet.Cancel;
  AppLog.Msg := 'POST ERROR('+Dataset.Name+'): An error occurred while trying to save a record. (dmGASBinder)';
  AppLog.msg := 'EXIT dmGASBinder.PostError';
end;

//*****************************************************************************
// DESCRIPTION: Report any table/query update errors
// PARAMETERS: DataSet: TDataset: Name of Dataset that caused the error
// BY: Dennis Dean 5/4/07
// NOTES:
//*****************************************************************************
procedure TdmGASBinder.UpdateError(DataSet: TDataSet;   E: EDatabaseError; var Action: TDataAction);
var sMsg: string;
begin
  AppLog.msg := 'ENTER dmGASBinder.UpdateError';
  sMsg := 'UPDATE ERROR('+Dataset.Name+'): Another user has modified and saved  this record'+#13+#10+
          '                            since you opened it. (dmPlantMfg)';
  MessageBox(0, PChar(sMsg), 'Database update error', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
  Action := daAbort;
  DataSet.Cancel;
  AppLog.Msg := 'UPDATE ERROR('+Dataset.Name+'): Another user has modified and saved  this record since you opened it. (dmGASBinder)'  ;
  AppLog.msg := 'EXIT dmGASBinder.UpdateError';
end;

//*****************************************************************************
// DESCRIPTION: handle a connection error.
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TdmGASBinder.AuditApp(const aAppID, aUserID: string);
begin
  updAudit.Parameters.ParamByName('AppID').Value := aAppID;
  updAudit.Parameters.ParamByName('UserID').Value := aUserID;
  updAudit.Execute;
end;

function TdmGASBinder.BuildConnectionString(
  const aConnectionSection: String; var sServer:String): String;
var
  IniFile: TInifile;
  IniName: String;
  KeyValues: TStringList;
  i: Integer;
begin
  Result := '';
  IniName := ChangeFileExt(Application.ExeName, '.INI');
  if (FileExists(IniName)) then
  begin
    KeyValues := TStringList.Create;
    IniFile := TIniFile.Create(IniName);
    try
      IniFile.ReadSectionValues(aConnectionSection, KeyValues);
      for i := 0 to KeyValues.Count - 1 do
        Result := Result + KeyValues[i] + ';';

      sServer := IniFile.ReadString('SQLConnection','Data Source','?')
    finally
      IniFile.Free;
      KeyValues.Free;
    end;
  end else
  begin
    AppLog.msg := 'CONNECTION: The configuration file is missing.';
  end;
end;

procedure TdmGASBinder.ConnectError(Sender: TObject);
var
  uResult: TModalResult;
begin
  AppLog.msg := 'ENTER dmGASBinder.ConnectError';
  while True do begin
    uResult := MessageBox(0, 'Unable to connect to SQL Server.  The database is not presently available.'+
                           #13+#10+'                               Please try again later.',
                           'gasBinder Security Notice', MB_ICONWARNING or MB_RETRYCANCEL or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
    if uResult = mrRetry then begin
      DoDisconnect;
      doConnect;
      if dbGASBinder.Connected then
        //exit
        break;  //execute last line after while loop.
    end
    else if uResult = mrCancel then begin
      MessageDlg('The application cannot access the database.'+#13+#10+''+#13+#10+'           gasBinder is shutting down.', mtInformation, [mbOK], 0);
      AppLog.msg := '  ENTER dmGASBinder.SQLServer1ConnectError: Halting Application.';
      Halt(001);
    end;
  end;
  AppLog.msg := 'EXIT dmGASBinder.ConnectError';
end;

//**************************************************************************
// GetAppParamValue
// Description: iterate through the list of command line parameters
// if it exists, return the parameters value or *unassigned*
// otherwise, return the string *not found*
// 04/05/06: Dennis Dean
//**************************************************************************
function TdmGASBinder.GetAppParamValue(sParam: String): String;
var
  i: Integer;
  pName, pValue: String;
begin
  AppLog.msg := '  ENTER dmGASBinder.GetAppParamValue('+sParam+')';
  Result := '';
  pValue := '*not found*';                   // DEFAULT: param not found

  if slAppParamslist.Count > 0  then begin
   for i := 0 to slAppParamsList.Count - 1 do begin    // Iterate
     pName  := Copy(slAppParamsList[i], 0, Pos('=', slAppParamsList[i])-1);  // extract name
     // if this is the requested parameter
     if UpperCase(pName) = UpperCase(sParam) then begin
       pValue := Copy(slAppParamsList[i], Pos('=', slAppParamsList[i])+1, Length(slAppParamsList[i]));
       if Length(pValue) < 1 then    // if the value does not exist
         Result := '*unassigned*'    // assign value *unassigned*
       else
         // extract value
         Result := pValue;
       break;                         // got what we need, exit routine
     end;
   end;    // for
  end; //if

  AppLog.msg := '  EXIT dmGASBinder.GetAppParamValue('+sParam + ' = ' + Result + ')';
end;

function TdmGASBinder.GetDBServer: String;
begin
  with dbGASBinder do
  begin
    sServer:= gasBinder.ExtractServerName(ConnectionString);
  end;

  if Pos(';', sServer) > 0 then
    sServer:= LeftStr(sServer, Pos(';', sServer) - 1);

  Result := sServer;
end;

end.
