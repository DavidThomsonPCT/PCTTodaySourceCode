program gmPCOList;

uses
  Forms,
  Dialogs,
  SysUtils,
  MidasLib,
  System.UITypes,
  pctUserClass in '..\..\..\gasBinder-ADOXE\Framework\pctUserClass.pas',
  udmGASBinder in '..\..\..\gasBinder-ADOXE\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ufrmLogin in '..\..\..\gasBinder-ADOXE\Framework\ufrmLogin.pas' {frmLogin},
  ugasBinder in '..\..\..\gasBinder-ADOXE\Framework\ugasBinder.pas',
  ufrmgasBinderAdminMain in '..\..\..\gasbinder-ADOXE\Admin_Plugin\ufrmgasBinderAdminMain.pas',
  ufrmManageForms in '..\..\..\gasBinder-ADOXE\Admin_Plugin\ufrmManageForms.pas' {frmManageFormSecurity},
  uHandleQuotes in '..\..\..\Common-ADOXE\uHandleQuotes.pas',
  uSaveGrid in '..\..\..\Common-ADOXE\uSaveGrid.pas',
  uVersioning in '..\..\..\Common-ADOXE\uVersioning.pas',
  uAppLog in '..\..\..\Common-ADOXE\uAppLog.pas',
  ufrmAbout in '..\..\..\Common-ADOXE\ufrmAbout.pas' {frmAbout},
  ufrmAppException in '..\..\..\Common-ADOXE\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmSplashScreen in '..\..\..\Common-ADOXE\ufrmSplashScreen.pas' {frmSplashScreen},
  uCheckPrevious in '..\..\..\Common-ADOXE\uCheckPrevious.pas',
  uGridComparisons in '..\..\..\Common-ADOXE\uGridComparisons.pas',
  uGridOperations in '..\..\..\Common-ADOXE\uGridOperations.pas',
  uPCTSecureForm in '..\..\..\gasBinder-ADOXE\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  uAppMesg in '..\..\..\gasBinder-ADOXE\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\Common-ADOXE\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\Common-ADOXE\uPctGlobalConst.pas',
  ufrmAllowMe in '..\..\..\gasBinder-ADOXE\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmFindAD in '..\..\..\gasBinder-ADOXE\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  udmPCOList in 'udmPCOList.pas' {dmPCOList: TDataModule},
  ufrmPCOList in 'ufrmPCOList.pas' {frmPCOList};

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

    Application.Title := 'PCOList';
    Application.Hint := 'View PCOList';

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
      frmSplashScreen.WriteStatusLine('Loading frmPCOList...');
      AppLog.Msg := 'Loading frmPCOList...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      Application.CreateForm(TfrmPCOList, frmPCOList);
  Application.CreateForm(TdmPCOList, dmPCOList);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'frmPCOList shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.


