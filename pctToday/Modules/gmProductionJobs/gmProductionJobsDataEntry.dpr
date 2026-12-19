program gmProductionJobsDataEntry;


uses
  Forms,
  Dialogs,
  SysUtils,
  MidasLib,
  System.UITypes,
  uAppLog in '..\..\..\common\uAppLog.pas',
  uCheckPrevious in '..\..\..\common\uCheckPrevious.pas',
  ufrmAbout in '..\..\..\common\ufrmAbout.pas' {frmAbout},
  ufrmAppException in '..\..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  ufrmSplashScreen in '..\..\..\common\ufrmSplashScreen.pas' {frmSplashScreen},
  uGridComparisons in '..\..\..\common\uGridComparisons.pas',
  uGridOperations in '..\..\..\common\uGridOperations.pas',
  uHandleQuotes in '..\..\..\common\uHandleQuotes.pas',
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  uSaveGrid in '..\..\..\common\uSaveGrid.pas',
  uVersioning in '..\..\..\common\uVersioning.pas',
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmgasBinderAdminMain in '..\..\..\gasBinder\Admin_Plugin\ufrmgasBinderAdminMain.pas',
//  ufrmManageForms in '..\..\..\gasBinder\Admin_Plugin\ufrmManageForms.pas' {frmManageFormSecurity},
  pctUserClass in '..\..\..\gasBinder\Framework\pctUserClass.pas',
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  udmGASBinder in '..\..\..\gasBinder\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ufrmLogin in '..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  ugasBinder in '..\..\..\gasBinder\Framework\ugasBinder.pas',
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  udmProjectTimeline in '..\gmProjectTimeline\udmProjectTimeline.pas' {dmProjectTimeline: TDataModule},
  ufrmAmendmentDEF in '..\gmProjectTimeline\ufrmAmendmentDEF.pas' {frmAmendmentDEF},
  ufrmProjectDEF in '..\gmProjectTimeline\ufrmProjectDEF.pas' {frmProjectDEF},
  ufrmProjectJobList in '..\gmProjectTimeline\ufrmProjectJobList.pas' {frmProjectJobList},
  ufrmProjects in '..\gmProjectTimeline\ufrmProjects.pas' {frmProjects},
  ufrmProjectScheduleDEF in '..\gmProjectTimeline\ufrmProjectScheduleDEF.pas',
  udmProductionJobsDataEntry in 'udmProductionJobsDataEntry.pas' {dmProductionJobsDataEntry: TDataModule},
  ufrmProductionJobsDataEntry in 'ufrmProductionJobsDataEntry.pas' {frmProductionJobsDataEntry},
  uNewOrUpdate in 'uNewOrUpdate.pas' {frmNewOrUpdate},
  ufrmProjectPlans in '..\gmProjectTimeline\ufrmProjectPlans.pas',
  ufrmPlanDEF in '..\gmProjectTimeline\ufrmPlanDEF.pas',
  ufrmRoomLocationsDEF in '..\gmProjectPlansAmendments\ufrmRoomLocationsDEF.pas',
  udmProjectPlansAmendments in '..\gmProjectPlansAmendments\udmProjectPlansAmendments.pas',
  ufrmRoomImage in '..\gmProjectPlansAmendments\ufrmRoomImage.pas',
  ufrmRoomTypesDEF in '..\gmProjectPlansAmendments\ufrmRoomTypesDEF.pas';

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

    Application.Title := 'Production Job Data Entry';
    Application.Hint := 'View Production Job Data Entry';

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
      frmSplashScreen.WriteStatusLine('Loading frmProductionJobDataEntry...');
      AppLog.Msg := 'Loading frmProductionJobDataEntry...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      Application.CreateForm(TdmProductionJobsDataEntry, dmProductionJobsDataEntry);
  Application.CreateForm(TfrmNewOrUpdate, frmNewOrUpdate);
  Application.CreateForm(TfrmProductionJobsDataEntry, frmProductionJobsDataEntry);
  Application.CreateForm(TdmProjectTimeline, dmProjectTimeline);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'frmProductionJobDataEntry shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.

