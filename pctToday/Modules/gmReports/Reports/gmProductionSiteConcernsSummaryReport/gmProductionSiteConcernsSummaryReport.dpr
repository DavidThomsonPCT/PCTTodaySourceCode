program gmProductionSiteConcernsSummaryReport;

uses
  Forms,
  Dialogs,
  SysUtils,
  MidasLib,
  System.UITypes,
  pctUserClass in '..\..\..\..\..\gasBinder\Framework\pctUserClass.pas',
  udmGASBinder in '..\..\..\..\..\gasBinder\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ufrmLogin in '..\..\..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  ugasBinder in '..\..\..\..\..\gasBinder\Framework\ugasBinder.pas',
  ufrmgasBinderAdminMain in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmgasBinderAdminMain.pas',
  ufrmManageForms in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmManageForms.pas' {frmManageFormSecurity},
  uHandleQuotes in '..\..\..\..\..\common\uHandleQuotes.pas',
  uSaveGrid in '..\..\..\..\..\common\uSaveGrid.pas',
  uVersioning in '..\..\..\..\..\common\uVersioning.pas',
  uAppLog in '..\..\..\..\..\common\uAppLog.pas',
  ufrmAbout in '..\..\..\..\..\common\ufrmAbout.pas' {frmAbout},
  ufrmAppException in '..\..\..\..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmSplashScreen in '..\..\..\..\..\common\ufrmSplashScreen.pas' {frmSplashScreen},
  uCheckPrevious in '..\..\..\..\..\common\uCheckPrevious.pas',
  uGridComparisons in '..\..\..\..\..\common\uGridComparisons.pas',
  uPCTSecureForm in '..\..\..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  uAppMesg in '..\..\..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\..\..\common\uPctGlobalConst.pas',
  ufrmAllowMe in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmFindAD in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  udmProductionSiteConcernsSummaryReport in 'udmProductionSiteConcernsSummaryReport.pas' {dmProductionSiteConcernsSummaryReport: TDataModule},
  ufrmProductionSiteConcernsSummaryReport in 'ufrmProductionSiteConcernsSummaryReport.pas' {frmProductionSiteConcernsSummaryReport},
  ufrmDateRange in '..\..\..\..\..\common\ufrmDateRange.pas' {frmDateRange},
  udmInstallTaskTracking in '..\..\..\gmInstallTaskTracking\udmInstallTaskTracking.pas' {dmInstallTaskTracking: TDataModule},
  ufrmRoomCompletionPercentage in '..\..\..\gmInstallTaskTracking\ufrmRoomCompletionPercentage.pas' {frmRoomCompletionPercentage},
  ufrmIssueTypesDEF in '..\..\..\gmProdSchedule\ufrmIssueTypesDEF.pas' {frmIssueTypesDEF},
  udmProductionSiteIssues in '..\..\..\gmProdSchedule\udmProductionSiteIssues.pas' {dmProductionSiteIssues: TDataModule},
  ufrmProductionSiteIssuesDEF in '..\..\..\gmProdSchedule\ufrmProductionSiteIssuesDEF.pas' {frmProductionSiteIssuesDEF},
  ufrmProductionSiteIssues in '..\..\..\gmProdSchedule\ufrmProductionSiteIssues.pas',
  udmProductionSiteConcernsReport in '..\gmProductionSiteConcernsReport\udmProductionSiteConcernsReport.pas',
  ufrmProductionSiteConcernsReport in '..\gmProductionSiteConcernsReport\ufrmProductionSiteConcernsReport.pas',
  uGridOperations in '..\..\..\..\..\common\uGridOperations.pas',
  ufrmProjectSiteConcerns in '..\..\..\gmProdSchedule\ufrmProjectSiteConcerns.pas';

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

    Application.Title := 'ProductionSiteConcernsSummaryReport';
    Application.Hint := 'View ProductionSiteConcernsSummaryReport';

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
      frmSplashScreen.WriteStatusLine('Loading frmProductionSiteConcernsSummaryReport...');
      AppLog.Msg := 'Loading frmProductionSiteConcernsSummaryReport...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      Application.CreateForm(TdmProductionSiteConcernsSummaryReport, dmProductionSiteConcernsSummaryReport);
  Application.CreateForm(TfrmProductionSiteConcernsSummaryReport, frmProductionSiteConcernsSummaryReport);
  Application.CreateForm(TdmProductionSiteIssues, dmProductionSiteIssues);
  Application.CreateForm(TdmInstallTaskTracking, dmInstallTaskTracking);
  Application.CreateForm(TdmProductionSiteConcernsReport, dmProductionSiteConcernsReport);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'frmProductionSiteConcernsSummaryReport shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.
