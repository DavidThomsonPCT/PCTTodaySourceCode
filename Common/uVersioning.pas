(******************************************************************************
* uVersioning.pas: Legacy Application Versioning System
* Describes Applications and their forms version sequencing
* This unit contains version history information for the application and all
* forms.
*
* NOTES:
* 6/28/05: Dennis Dean 1998..2005
******************************************************************************)
unit uVersioning;

interface

uses  Windows, Dialogs, Forms, SysUtils, Classes, Graphics, jvCreateProcess, 
      ADODB, System.UITypes;

const
  CInfoStr : array[1..4] of string =
    ( 'FileVersion', 'ProductName', 'LegalCopyright', 'ProductVersion' );

type
  PTransBuffer = ^TTransBuffer;
  TTransBuffer = array[1..4] of smallint;

function ExtractEXEVersion: String; overload; // return app version as string x.x.x.x
function ExtractEXEVersion(sSentPath: String): String; overload; // return app version as string x.x.x.x
function CheckForUpdate: Boolean;   // see if user has most recent version
procedure UpdateApplication(sAppID, sAppVer: String); // update user to current version

implementation

uses
  udmgasBinder, uAppLog, StrUtils;

//*****************************************************************************
// DESCRIPTION: get application version information from windows subsystem
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
function ExtractEXEVersion: String;
var
  AVersionList : TStringList;
  filename: string;
  i:        integer;
  infoSize: DWORD;
  ptrans:   PTransBuffer;
  transStr: string;
  typeStr:  string;
  value:    PChar;
  verBuf:   pointer;
  verSize:  DWORD;
  wnd:      DWORD;
begin
  AVersionList := nil;
  try
    AVersionList := TStringList.Create;
    AVersionList.Add('Test String');
    AVersionList.Clear;
    Filename := Application.ExeName;
    InfoSize := GetFileVersioninfoSize(PChar(filename), wnd);

    // get the version information from windows
    if infoSize <> 0 then begin
      GetMem(verBuf, infoSize);
      try
        if GetFileVersionInfo(PChar(filename), wnd, infoSize, verBuf) then begin
          VerQueryvalue(verBuf, PChar('\VarFileInfo\Translation'),
                        Pointer(ptrans), verSize);
          transStr := IntToHex(ptrans^[1], 4) + IntToHex(ptrans^[2], 4);
          for i := Low(CInfoStr) to High(CInfoStr) do begin
            typeStr := 'StringFileInfo\' + transStr + '\' + CInfoStr[i];
            if VerQueryvalue(verBuf, PChar(typeStr), Pointer(value), verSize) then
              AVersionList.Add(value);
          end  // for
        end;  // if getfilversoninfo
      finally
        FreeMem(verBuf);
      end;  // try
      Result := AVersionList[0];
    end;  // if infosize <> 0
  finally
    FreeAndNil(AVersionList);
  end;
end;


//*****************************************************************************
// DESCRIPTION: get application version information from windows subsystem
// PARAMETERS: File path
// BY: Dennis Dean 6/28/05  Tweaked by Casey Gray 2/5/07
// NOTES:
//*****************************************************************************
function ExtractEXEVersion(sSentPath: String): String;
var
  AVersionList : TStringList;
  filename: string;
  i:        integer;
  infoSize: DWORD;
  ptrans:   PTransBuffer;
  transStr: string;
  typeStr:  string;
  value:    PChar;
  verBuf:   pointer;
  verSize:  DWORD;
  wnd:      DWORD;
begin
  AVersionList := nil;
  try
    AVersionList := TStringList.Create;
    AVersionList.Add('Test String');
    AVersionList.Clear;
    Filename := sSentPath;
    if not FileExists(filename) then begin
      MessageDlg(filename + ' not found.', mtError, [mbOK], 0);
      Result := '';
      exit;
    end;
    InfoSize := GetFileVersioninfoSize(PChar(filename), wnd);

    // get the version information from windows
    if infoSize <> 0 then begin
      GetMem(verBuf, infoSize);
      try
        if GetFileVersionInfo(PChar(filename), wnd, infoSize, verBuf) then begin
          VerQueryvalue(verBuf, PChar('\VarFileInfo\Translation'),
                        Pointer(ptrans), verSize);
          transStr := IntToHex(ptrans^[1], 4) + IntToHex(ptrans^[2], 4);
          for i := Low(CInfoStr) to High(CInfoStr) do begin
            typeStr := 'StringFileInfo\' + transStr + '\' + CInfoStr[i];
            if VerQueryvalue(verBuf, PChar(typeStr), Pointer(value), verSize) then
              AVersionList.Add(value);
          end  // for
        end;  // if getfilversoninfo
      finally
        FreeMem(verBuf);
      end;  // try
      Result := AVersionList[0];
    end;  // if infosize <> 0
  finally
    FreeAndNil(AVersionList);
  end;
end;



(*******************************************************************************
// Check the users application version against the database active version
// to see if user has the most recent release.
// NOTE: The application is in the process of being loaded.
//       This may or may not be a stand-alone application or a module.
*******************************************************************************)
function CheckForUpdate: Boolean;
var
  sDBVer, sExeVer, sAppName: String;
begin
  Result := False;  // default

  if AppLog = nil then
    AppLog := TLogFile.Create(Application);
  AppLog.Msg := 'ENTER CheckForUpdate';

  if dmGasBinder = nil then begin
    AppLog.Msg := '  dmGasBinder Datamodule not open';
    FreeAndNil(AppLog);
    exit;
  end;

  sExeVer := ExtractEXEVersion;                      // get users app version
  sAppName := ExtractFileName(Application.ExeName);  // get appname

  // check to see if this application is in gasBinder
  // if so, check version and assign result
  with dmgasBinder do
  begin
    dmgasBinder.qrySearch.Close;
    dmgasBinder.qrySearch.SQL.Clear;
    dmgasBinder.qrySearch.SQL.Add('Select * from gasApps where AppID=''' + sAppName + ''' and CurrentVersion = ''' + sExeVer + '''');
    dmgasBinder.qrySearch.Open;
    if dmGASBinder.qrySearch.RecordCount = 0 then begin //haven't seen this AppID before, must be a new version,
                                                        //let gasbinder handle the version change.
      Applog.Msg:= 'AppID ''' + sAppName + '-' + sExeVer + ''' is not in the gasApps table.';
    end

    // application has been registered before check for an Active version.
    else
    begin
      dmgasBinder.qrySearch.Close;
      dmgasBinder.qrySearch.SQL.Clear;
      dmgasBinder.qrySearch.SQL.Add('Select * from gasApps where AppID=''' + sAppName + ''' and Active=''True''');
      dmgasBinder.qrySearch.Open;
      if dmgasBinder.qrySearch.Recordcount > 0 then begin  // have an active version lets check versions

        // multiple recordset returned found more than one
        if dmgasBinder.qrySearch.RecordCount > 1 then begin
          MessageBox(0, 'This application has more than one database entry.'+#13+#10+
                        '   The last update did set the active flag.'+#13+#10+
                        '           Please contact support.', 'GUM Alert', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST);
          AppLog.Msg := 'This application has more than one database entry.'+#13+#10+'   The last update did set the active flag.';
          exit;
        end;
        sDBver := dmgasBinder.qrySearch.FieldByName('CurrentVersion').AsString;
        // if versions are different, then time to upgrade to next version.
        if sExeVer < sDBVer then
        begin
          Result := True;
          if not(dmGasbinder.IsNewVersionDlgOpen) then
          begin
            dmGasbinder.IsNewVersionDlgOpen := True;
            if (MessageBox(0, PChar('There is a newer release of '+ sAppName + ' in production.'+#13+#10+'Would you like to update your system now?'), 'Global Update Manager', MB_ICONQUESTION or MB_YESNO or MB_SETFOREGROUND or MB_TOPMOST or MB_DEFBUTTON1) = idYes) then
            //MessageBox(0, PChar('    There is a newer version of '+sAppName+' online.  '+#13+#10+'Please wait while we upgrade you to the newer version'), 'gasBinder GUM Notice', MB_SETFOREGROUND or MB_TOPMOST or MB_ICONINFORMATION or MB_OK);
              UpdateApplication(sAppName, sDBVer)
            else
              dmGasbinder.IsNewVersionDlgOpen := False;
          end
          else
          begin
            AppLog.Msg := '  Versions same, update not required.';
          end;
        end;
      end  //if locate the application in gasBinder
      else begin
        AppLog.Msg := '  Application not registered in gasBinder. NEW APP REGISTRATION';
        Applog.Msg:= 'AppID ''' + sAppName + '-' + sExeVer + ''' is not in the gasApps table.';
      end;
    end;  //else
  end; // with dmGasBinder
  AppLog.Msg := 'EXIT CheckForUpdate';
end;


// update users version of the application from the shared application depository
// spawns off to Global Update Manager. GUM performs actual file transfers.
// this process WAITS until external application has finished.
procedure UpdateApplication(sAppID, sAppVer: String);
var jcp: TjvCreateProcess;
    sCommandLine: String;
    sWorkingDirectory: String;
    sAppParams: String;
    sDBServer: String;
    sAppServerName: String;
    tblGasBinder: TADOTable;
    I: Integer;
    sSiteID: String;
begin
  jcp := TjvCreateProcess.Create(nil);
  try
    // collect the parameters
    sAppParams:= '';
    for I := 1 to ParamCount do begin    // Iterate
      sAppParams:= sAppParams + ParamStr(I) + ' ';
    end;    // for
    if sAppParams <> '' then begin
      sAppParams:= LeftStr(sAppParams, Length(sAppParams) - 1); //remove last ' '
      sAppParams:= 'AppParams="' + sAppParams + '"';
    end;

    // retrieve the db server
    sDBServer:= dmGASBinder.GetAppParamValue('dbServer');
    if sDBServer <> '' then
      sDBServer:= 'dbServer=' + sDBServer;

    sWorkingDirectory:= ExtractFilePath(Application.ExeName);

    sSiteID := 'BRENTWOOD';
    dmgasBinder.qryPrefsforUserDomain.Close;
    dmgasBinder.qryPrefsforUserDomain.Parameters.ParamByName('UserDomain').Value := GetEnvironmentVariable('userdomain');
    dmgasBinder.qryPrefsforUserDomain.Open;
    if dmgasBinder.qryPrefsforUserDomain.RecordCount = 1 then
    begin
      sSiteID := dmgasBinder.qryPrefsforUserDomain.FieldByName('SiteID').AsString;
    end;
    dmgasBinder.qryPrefsforUserDomain.Close;

    dmgasBinder.qryBinderPrefs.Close;
    dmgasBinder.qryBinderPrefs.Parameters.ParamByName('SiteID').Value := sSiteID;
    dmgasBinder.qryBinderPrefs.Open;

    if dmgasBinder.qryBinderPrefs.RecordCount = 1 then
    begin
      sAppServerName := dmgasBinder.qryBinderPrefs.FieldByName('AppServer').AsString;
      dmgasBinder.qryBinderPrefs.Close;
    end
    else
    begin
      dmgasBinder.gasBinderPrefs.Close;
      dmgasBinder.gasBinderPrefs.Open;
      dmgasBinder.gasBinderPrefs.First;

      if dmgasBinder.gasBinderPrefs.RecordCount = 1 then
        sAppServerName := dmgasBinder.gasBinderPrefs.FieldByName('AppServer').AsString
      else
      begin
        with dmgasBinder.gasBinderPrefs do
        begin
          Open;
          First;
          sAppServerName := FieldByName('AppServer').AsString;
          Close;
        end;
      end;
    end;

    sCommandLine := '\\' + sAppServerName + '\PCTI$\APPLICATIONS\gasGUM.exe AppID=' + sAppID + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;

		if ContainsText(GetEnvironmentVariable('userdomain'),'PCTINTERNAL') then
		else
      sCommandLine := StringReplace(sCommandLine,'pct-fs1','Perseus.pds.local',[]);

    AppLog.msg := ' ';
    AppLog.msg := '***********************************************';
    AppLog.msg := ' Command Line: '+scommandline;
    AppLog.msg := ' AppVer: '+scommandline;
    AppLog.msg := ' AppVer: '+sAppVer;
    AppLog.msg := ' AppDir: '+sWorkingDirectory;
    AppLog.msg := '***********************************************';

    with jcp do begin
      Commandline  := sCommandLine;
      //CurrentDirectory := '\\pctShare\pcti$\Applications\';
      //WaitForTerminate := True; // wait for the update to complete before continuing
      Run;  // the update
      {while state = psWaiting do begin  //execution continues, check the state until it is complete
        Application.ProcessMessages;
      end;    // while }
    end;  // with

    AppLog.Msg:= 'Calling gasGUM - terminating this instance.';
    Application.Terminate;
    while True do begin
      Application.ProcessMessages;
      sleep(100);
    end;
  finally
  	// free resources
    FreeAndNil(jcp);
  end;  // try/finally
end;

end.
