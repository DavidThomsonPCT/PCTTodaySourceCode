unit uExecuteApp;

interface

uses uAssocExec, uAppLog, ufrmProgress, Forms, StrUtils, SysUtils,
  JvCreateProcess, udmGasBinder, Dialogs, variants, uGASBinder, ADODB, DB,
  System.UITypes;

procedure ExecuteApp(sAppName, sPath: String; AppLog: TLogFile); overload;
procedure ExecuteApp(sAppName, sPath: String); overload;
procedure GetLatestAppVersion(sSentAppName: String; AppLog: TLogFile); overload;
procedure GetLatestAppVersion(sSentAppName: String); overload;


implementation
//uses udmLeads;

procedure ExecuteApp(sAppName, sPath: String; AppLog: TLogFile);
var
  sPswrd, sColSec, sCommandLine, sAppName1: String;
  AssExc: TAssocExec;
  sAppType: String;
  jvCreateProcess: TJvCreateProcess;
begin
  try
    AppLog.Msg := '  Enter Execute App: [' + sAppName+', '+ sPath + ']';
    jvCreateProcess:= TJvCreateProcess.Create(nil);
    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(nil);
      frmProgress.lblCaption.Caption := 'Executing... ' + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := 'Executing... ' + sPath + '\  ' + sAppName;
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
      frmProgress.Show;
      frmProgress.Update;
      AppLog.Msg := 'Executing: ' + sAppName;
    end;    // with
    Application.ProcessMessages;

    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);
    if pos('.\', sAppName1) = 1 then begin
      sAppName1:= RightStr(sAppName1, Length(sAppName1) - 2);
      sAppName1:= ExtractFilePath(Application.ExeName) + sAppName1;
    end;

    // get path if an executable  (normally this is shared path)
    if Length(sPath) > 0 then
    begin
      frmProgress.lblStatement.Caption := '  this is a pctToday Module';
      AppLog.Msg := '  this is a pctToday module';
      sAppType := 'MOD';
    end
    else
    begin
      frmProgress.lblStatement.Caption := '  this is an external application...';
      AppLog.Msg := '  this is an external application...';
      sAppType := 'EXE';
    end;
    frmProgress.Update;

    // get user's information
    frmProgress.lblStatement.Caption := 'Logging into ' + ExtractFileName(sAppName1);
    frmProgress.Update;
    AppLog.Msg := '  logging into ' + ExtractFileName(sAppName1);
    with dmGasBinder.tblUsers do begin
      Locate('UserID',gasBinder.UserID,[loCaseInsensitive]);
      sPswrd  := FieldByName('Password').AsString;
      sColSec := FieldByName('AllowedCols').AsString;
    end;    // with
    frmProgress.Update;
    Application.ProcessMessages;

    // path is not blank, it's a module get it from the app's table
    if sAppType = 'MOD' then
    begin
      // if this is a module and the file does not exist, then get latest module version.
      if Pos('\',sAppName1) < 1 then sAppName1 := sPath + sAppName1;

      if (not FileExists(sAppName1)) then
      begin
        frmProgress.lblCaption.Caption   := 'Update Required';
        frmProgress.lblStatement.Caption := 'Getting latest version of ' + ExtractFileName(sAppName1);
        frmProgress.Show;
        GetLatestAppVersion(sAppName, AppLog); //calls gasGUM, which will execute the app.
        AppLog.Msg := '  Exit Execute App: [' + sAppName+', '+ sPath + ']';
        exit;
      end;

      frmProgress.Update;
      Application.ProcessMessages;
      sAppName1 := ExtractFileName(sAppName1);

      with jvCreateProcess do
      begin
        // is this a Legacy MPCS module?
        if Copy(sAppName, Pos('.', sAppName)+1, Length(sAppName)) = 'mdb' then
            sCommandLine := '''\program Files\Microsoft office\Office10\MSACCESS.EXE\'' ' + sPath + sAppName
          // engineering log
        else if UpperCase(sAppName1) = 'PROJECT1.EXE' then
            sCommandLine := sPath + sAppName1 + ' ColSec=' + sColSec + ' gooberology KEY=pctToday User=' + gasBinder.UserID + ' dbServer ='+ dmgasBinder.sServer + ''''
          // bid/sales log
        else if UpperCase(sAppName1) = 'PROJECT2.EXE' then
            sCommandLine := sPath + sAppName1 + ' ColSec=' + sColSec + ' gooberology KEY=pctToday  User=' + gasBinder.UserID + ' dbServer ='+ dmgasBinder.sServer + ''''
          // its a gasBinder application, pass login info.
        else
            sCommandLine := sPath + sAppName1 + ' KEY=pctToday User=' + gasBinder.UserID +' ' + sPswrd + ' dbServer ='+ dmgasBinder.sServer + '''';

        // execute the app
        frmProgress.Update;
        Application.ProcessMessages;
        AppLog.Msg := '  Executing: ['+ sCommandLine + ']';
        jvCreateProcess.Commandline  := sCommandLine;
        jvCreateProcess.CurrentDirectory := sPath;
        WaitForTerminate := False;
        jvCreateProcess.Run;
        Application.ProcessMessages;
        frmProgress.Update;
      end; // with createprocess
    end // if sPath = ''
    // path was not specified... run external application
    else
    begin
      sCommandLine := sAppName;       // retrieve commandline

      if (sPath = '') or (sPath = NULL) then sPath := ExtractFilePath(sAppName);

      // if file is not executable, check for windows registered application
      sPswrd := UpperCase(Copy(sAppName, Length(sAppName1)-2, 3));
      if sPswrd <> 'EXE' then
      begin
        AssExc := TAssocExec.Create(nil);
        if sCommandLine = '' then
          sCommandLine := sAppName;
        AssExc.FileName := sPath + sCommandLine;
        AssExc.Execute;
        FreeAndNil(AssExc);
        Exit;
      end
      // execute application
      else
      begin
        AppLog.Msg := '  Executing: ['+ sPath + '\' + sCommandLine + ']';
        with jvCreateProcess do begin
          Application.ProcessMessages;
          frmProgress.Update;
          if sCommandLine = '' then sCommandLine := sAppName;

          if UpperCase(sPath) <> UpperCase(ExtractFilePath(sCommandLine))  then
            jvCreateProcess.CommandLine := sPath + sCommandLine
          else
            jvCreateProcess.CommandLine := sCommandLine;

          jvCreateProcess.CurrentDirectory := sPath;
          jvCreateProcess.WaitForTerminate := False;
          jvCreateProcess.Run;
          Application.ProcessMessages;
          frmProgress.Update;
        end;
      end;
    end;
    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
    FreeAndNil(jvCreateProcess);
  end;  // try/except
end;

procedure ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1: String;
  sCurrDir: String;
  jvCreateProcess: TJvCreateProcess;
begin
  try
    jvCreateProcess:= TJvCreateProcess.Create(nil);
    with frmProgress do begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';// + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
    end;    // with
    Application.ProcessMessages;

    // remove the application parameters
    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
//    ShowStatusMsg(sCurrDir);
    if (not FileExists(sAppName1)) then
    begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName); //calls gasGUM, which will execute the app.
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with JvCreateProcess do
    begin
      frmProgress.Update;
      Application.ProcessMessages;
      CommandLine  := sCommandLine;
      CurrentDirectory := sPath;
      WaitForTerminate := False;
      Run;
      Application.ProcessMessages;
      frmProgress.Update;
    end; // with createprocess

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
    FreeAndNil(jvCreateProcess);
  end;  // try/except
end;


procedure GetLatestAppVersion(sSentAppName: String; AppLog: TLogFile);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
  jvCreateProcess: TJvCreateProcess;
begin
  AppLog.Msg := '    Enter GetLatestAppVersion: [' + sSentAppName + ']';

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';  //get parameter for app being called
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);  //strip off parameters
  sWorkingDirectory:=  GetCurrentDir; //ExtractFileDir(sAppName);
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= dmgasBinder.sServer;
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch3 do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end
    else begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;    // with

  sCommandLine := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\gasGUM.EXE AppID=' + sAppName +
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + 'dbServer=' + sDBServer + ' ' + sAppParams;
  AppLog.Msg := '          CommandLine = ' + sCommandLine;
  Applog.Msg := '    Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

  if jvCreateProcess = nil then jvCreateProcess:= TJvCreateProcess.Create(nil);
  with JvCreateProcess do
  begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate := WaitForTerminate;  //save last wait state
    WaitForTerminate := True;
    Run;
    while JvCreateProcess.state = psWaiting do
    begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with

  FreeAndNil(jvCreateProcess);
  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
end;

procedure GetLatestAppVersion(sSentAppName: String);
var
  sAppName, sAppParams, sWorkingDirectory, sAppVer, sDBServer, sCommandLine: String;
  bWaitForTerminate: Boolean;
  jvCreateProcess: TJvCreateProcess;
begin
  AppLog.Msg := '    Enter GetLatestAppVersion: [' + sSentAppName + ']';

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';  //get parameter for app being called
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);  //strip off parameters
  sWorkingDirectory:=  GetCurrentDir; //ExtractFileDir(sAppName);
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= dmgasBinder.sServer;
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch3 do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end else begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;    // with

  sCommandLine := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\gasGUM.EXE AppID=' + sAppName +
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + 'dbServer=' + sDBServer + ' ' + sAppParams;
  AppLog.Msg := 'CommandLine = ' + sCommandLine;
  Applog.Msg := 'Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

  if jvCreateProcess = nil then jvCreateProcess:= TJvCreateProcess.Create(nil);

  with JvCreateProcess do
  begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;  //save last wait state
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do
    begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with

  FreeAndNil(jvCreateProcess);
  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';

end;

end.
