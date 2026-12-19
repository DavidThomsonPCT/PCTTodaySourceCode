program gmCompanyEventDates;

uses
  Vcl.Forms,
  System.SysUtils,
  Vcl.Dialogs,
  System.UITypes,
  uAppLog in '..\..\..\common\uAppLog.pas',
  udmGASBinder in '..\..\..\gasBinder\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ugasBinder in '..\..\..\gasBinder\Framework\ugasBinder.pas',
  uCheckPrevious in '..\..\..\common\uCheckPrevious.pas',
  ufrmSplashScreen in '..\..\..\common\ufrmSplashScreen.pas' {frmSplashScreen},
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  pctUserClass in '..\..\..\gasBinder\Framework\pctUserClass.pas',
  uVersioning in '..\..\..\common\uVersioning.pas',
  ufrmLogin in '..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  ufrmAbout in '..\..\..\common\ufrmAbout.pas' {frmAbout},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmGasBinderAdminMain in '..\..\..\gasBinder\Admin_Plugin\ufrmGasBinderAdminMain.pas' {frmGasBinderAdminMain},
  ufrmAppException in '..\..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmCompanyEventDates in 'ufrmCompanyEventDates.pas' {frmCompanyEventDates},
  ufrmCompanyEventDatesDEF in 'ufrmCompanyEventDatesDEF.pas' {frmCompanyEventDatesDEF},
  udmCompanyEvents in 'udmCompanyEvents.pas' {dmCompanyEvents: TDataModule};

var
  bRunApp: Boolean;
  sFileName,
  sFilePath: String;

  {$R *.res}

begin
 if not RestoreIfRunning(Application.Handle,1) then
 begin //if app is running, bring to front, else start app.
    Application.Initialize;
    Application.MainFormOnTaskbar := True;
    frmSplashScreen := TfrmSplashScreen.Create(Application) ;
    with frmSplashScreen.ProgressBar do
    begin
      Visible:= True;
      max:= 7;
      Step:= 1;
    end;    // with

    frmSplashScreen.Show;
    frmSplashScreen.Update;
    bRunApp := False;

    sFilename := ChangeFileExt(Application.ExeName, '.log');
    sFilename := ExtractFileName(sFileName);
    sFilePath := ExtractFilePath(Application.ExeName) + 'LogFiles\';
    if FileExists(sFilePath + sFileName) then
      DeleteFile(sFilePath + sFileName);

    AppLog:= TLogFile.Create(Application);
	
    Application.Title := 'Company Event Dates';
    Application.Hint := 'View Company Event Dates';	

    frmSplashScreen.WriteStatusLine('Loading gasBinder datamodule...');
    frmSplashScreen.ProgressBar.StepIt;
    frmSplashScreen.Update;
    AppLog.Msg := 'Loading gasBinder datamodule...';
    dmGasBinder := TdmGASBinder.Create(Application);

    frmSplashScreen.WriteStatusLine('Loading gasBinder...');
    frmSplashScreen.ProgressBar.StepIt;
    frmSplashScreen.Update;
    AppLog.Msg := 'Loading gasBinder...';
    gasBinder := TgasBinder.Create(Application);

    frmAppExceptionHandler:= TfrmAppExceptionHandler.Create(Application);

    // is a pcttoday module?
    if UpperCase(dmgasBinder.GetAppParamValue('Key')) = 'PCTTODAY' then
    begin
      // user specified on commandline?
      if dmgasBinder.GetAppParamValue('USER') <> '' then
      begin
        gasBinder.UserID := dmgasBinder.GetAppParamValue('USER');
        frmSplashScreen.WriteStatusLine('Loading frmLogin...');
        frmSplashScreen.ProgressBar.StepIt;
        frmSplashScreen.Update;
        AppLog.Msg := 'Loading frmLogin..';
        if gasBinder.Login(lmSilent) then bRunApp := True;
      end
      // no... get user to login
      else
      begin
        AppLog.Msg := 'Loading frmLogin..';
        if gasBinder.Login(lmVisual) then bRunApp:= True;   //remove visual login mode
      end;
    end
    else
    begin
      MessageDlg('        This application must be run from pctToday.  '+#13+#10+''+#13+#10+'Please select the appropriate menu item to execute this'+#13+#10+'                program from inside pctToday.', mtWarning, [mbOK], 0);
      AppLog.Msg:= 'Application was not called by PCTToday, shutting down.';
      gasBinder.SecurityShutdown;
    end;

    if bRunApp then
    begin
      frmSplashScreen.WriteStatusLine('Loading Company Events...');
      AppLog.Msg := 'Loading Company Events...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      Application.CreateForm(TdmCompanyEvents, dmCompanyEvents);
      Application.CreateForm(TfrmCompanyEventDates, frmCompanyEventDates);
      Application.Run;
      frmSplashScreen.Hide;
      frmSplashScreen.Free;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'Company Events shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.
