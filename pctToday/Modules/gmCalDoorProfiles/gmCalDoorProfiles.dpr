program gmCalDoorProfiles;

uses
  Forms,
  Dialogs,
  SysUtils,
  MidasLib,
  System.UITypes,
  pctUserClass in '..\..\..\gasBinder\Framework\pctUserClass.pas',
  udmGASBinder in '..\..\..\gasBinder\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ufrmLogin in '..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  ugasBinder in '..\..\..\gasBinder\Framework\ugasBinder.pas',
  ufrmgasBinderAdminMain in '..\..\..\gasbinder\Admin_Plugin\ufrmgasBinderAdminMain.pas',
//  ufrmManageForms in '..\..\..\gasBinder\Admin_Plugin\ufrmManageForms.pas' {frmManageFormSecurity},
  uHandleQuotes in '..\..\..\Common\uHandleQuotes.pas',
  uSaveGrid in '..\..\..\Common\uSaveGrid.pas',
  uVersioning in '..\..\..\Common\uVersioning.pas',
  uAppLog in '..\..\..\Common\uAppLog.pas',
  ufrmAbout in '..\..\..\Common\ufrmAbout.pas' {frmAbout},
  ufrmAppException in '..\..\..\Common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmSplashScreen in '..\..\..\Common\ufrmSplashScreen.pas' {frmSplashScreen},
  uCheckPrevious in '..\..\..\Common\uCheckPrevious.pas',
  uGridComparisons in '..\..\..\Common\uGridComparisons.pas',
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\Common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\Common\uPctGlobalConst.pas',
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  udmCalDoorProfiles in 'udmCalDoorProfiles.pas' {dmCalDoorProfiles: TDataModule},
  ufrmCalDoorProfiles in 'ufrmCalDoorProfiles.pas' {frmCalDoorProfiles},
  ufrmCalDoorAppliedMoldingsDEF in 'ufrmCalDoorAppliedMoldingsDEF.pas' {frmCalDoorAppliedMoldingsDEF},
  ufrmCalDoorConstructionsDEF in 'ufrmCalDoorConstructionsDEF.pas' {frmCalDoorConstructionsDEF},
  ufrmCalDoorInsideEdgesDEF in 'ufrmCalDoorInsideEdgesDEF.pas' {frmCalDoorInsideEdgesDEF},
  ufrmCalDoorOutsideEdgesDEF in 'ufrmCalDoorOutsideEdgesDEF.pas' {frmCalDoorOutsideEdgesDEF},
  ufrmCalDoorPanelDetailsDEF in 'ufrmCalDoorPanelDetailsDEF.pas' {frmCalDoorPanelDetailsDEF},
  ufrmCalDoorPanelsDEF in 'ufrmCalDoorPanelsDEF.pas' {frmCalDoorPanelsDEF},
  ufrmCalDoorRailSizesDEF in 'ufrmCalDoorRailSizesDEF.pas' {frmCalDoorRailSizesDEF},
  ufrmCalDoorWoodTypesDEF in 'ufrmCalDoorWoodTypesDEF.pas' {frmCalDoorWoodTypesDEF},
  ufrmCalDoorProfilesDEF in 'ufrmCalDoorProfilesDEF.pas' {frmCalDoorProfilesDEF},
  ufrmCalDoorStyleSizesDEF in 'ufrmCalDoorStyleSizesDEF.pas' {frmCalDoorStyleSizesDEF};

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

    Application.Title := 'DoorProfiles';
    Application.Hint := 'View DoorProfiles';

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
      frmSplashScreen.WriteStatusLine('Loading frmCalDoorProfiles...');
      AppLog.Msg := 'Loading frmCalDoorProfiles...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      Application.CreateForm(TdmCalDoorProfiles, dmCalDoorProfiles);
  Application.CreateForm(TfrmCalDoorProfiles, frmCalDoorProfiles);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'frmCalDoorProfiles shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.



