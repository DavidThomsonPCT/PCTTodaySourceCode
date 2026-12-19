program gmCustomFinishes;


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
  ufrmgasBinderAdminMain in '..\..\..\gasBinder\Admin_Plugin\ufrmgasBinderAdminMain.pas',
//  ufrmManageForms in '..\..\..\gasBinder\Admin_Plugin\ufrmManageForms.pas' {frmManageFormSecurity},
  uHandleQuotes in '..\..\..\common\uHandleQuotes.pas',
  uSaveGrid in '..\..\..\common\uSaveGrid.pas',
  uVersioning in '..\..\..\common\uVersioning.pas',
  uAppLog in '..\..\..\common\uAppLog.pas',
  ufrmAbout in '..\..\..\common\ufrmAbout.pas' {frmAbout},
  ufrmAppException in '..\..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmSplashScreen in '..\..\..\common\ufrmSplashScreen.pas' {frmSplashScreen},
  uCheckPrevious in '..\..\..\common\uCheckPrevious.pas',
  uGridComparisons in '..\..\..\common\uGridComparisons.pas',
  uGridOperations in '..\..\..\common\uGridOperations.pas',
  ufrmCustomFinishesMain in 'ufrmCustomFinishesMain.pas' {frmCustomFinishesMain},
  ufrmCustomFinishesDEF in 'ufrmCustomFinishesDEF.pas' {frmCustomFinishesDEF},
  ufrmCustomFinishesProcessing in 'ufrmCustomFinishesProcessing.pas' {frmCustomFinishesProcessing},
  udmCustomFinishes in 'udmCustomFinishes.pas' {dmCustomFinishes: TDataModule},
  ufrmSampleRequest in 'ufrmSampleRequest.pas' {frmSampleRequest},
  ufrmJobSelect in 'ufrmJobSelect.pas' {frmJobSelect},
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmCustomFinishesImages in 'ufrmCustomFinishesImages.pas' {frmCustomFinishesImages},
  ufrmSampleProcessing in 'ufrmSampleProcessing.pas' {frmSampleProcessing},
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmCustomFinishesDEF2 in 'ufrmCustomFinishesDEF2.pas' {frmCustomFinishesDEF2},
  ufrmShowEmailInfo in '..\..\..\common\ufrmShowEmailInfo.pas' {frmShowEmailInfo},
  ufrmCutTypesDEF in 'ufrmCutTypesDEF.pas' {frmCutTypesDEF},
  ufrmCustomColorRequest in 'ufrmCustomColorRequest.pas' {frmCustomColorRequest},
  ufrmCustomFinishRequest in 'ufrmCustomFinishRequest.pas' {frmCustomFinishRequest},
  ufrmSampleDoorDEF in 'ufrmSampleDoorDEF.pas' {frmSampleDoorDEF},
  ufrmDoorConstructionsDEF in 'ufrmDoorConstructionsDEF.pas' {frmDoorConstructionsDEF},
  ufrmDoorInsideEdgesDEF in 'ufrmDoorInsideEdgesDEF.pas' {frmDoorInsideEdgesDEF},
  ufrmDoorPanelDetailsDEF in 'ufrmDoorPanelDetailsDEF.pas' {frmDoorPanelDetailsDEF},
  ufrmDoorAppliedMoldingsDEF in 'ufrmDoorAppliedMoldingsDEF.pas' {frmDoorAppliedMoldingsDEF},
  ufrmSampleDoorNewDEF in 'ufrmSampleDoorNewDEF.pas',
  ufrmDoorProfilesDEF in 'ufrmDoorProfilesDEF.pas' {frmDoorProfilesDEF},
  ufrmDoorProfiles in 'ufrmDoorProfiles.pas' {frmDoorProfiles};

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

    Application.Title := 'Custom Finishes';
    Application.Hint := 'View Custom Finishes';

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
      frmSplashScreen.WriteStatusLine('Loading frmCustomFinishesMain...');
      AppLog.Msg := 'Loading frmCustomFinishesMain...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      Application.CreateForm(TdmCustomFinishes, dmCustomFinishes);
  Application.CreateForm(TfrmCustomFinishesMain, frmCustomFinishesMain);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'frmCustomFinishesMain shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.


