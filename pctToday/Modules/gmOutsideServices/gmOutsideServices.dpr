program gmOutsideServices;


uses
  Forms,
  Dialogs,
  SysUtils,
  Midas,
  System.UITypes,
  pctUserClass in '..\..\..\gasBinder\Framework\pctUserClass.pas',
  udmGASBinder in '..\..\..\gasBinder\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ufrmLogin in '..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  ugasBinder in '..\..\..\gasBinder\Framework\ugasBinder.pas',
  ufrmgasBinderAdminMain in '..\..\..\gasBinder\Admin_Plugin\ufrmgasBinderAdminMain.pas',
  ufrmManageForms in '..\..\..\gasBinder\Admin_Plugin\ufrmManageForms.pas' {frmManageFormSecurity},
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
  udmOutsideServices in 'udmOutsideServices.pas' {dmOutsideServices: TDataModule},
  ufrmOutsideServices in 'ufrmOutsideServices.pas' {frmOutsideServices},
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  udmInstallers in '..\gmInstallers\udmInstallers.pas' {dmInstallers: TDataModule},
  ufrmCrew in '..\gmInstallers\ufrmCrew.pas' {frmCrews},
  ufrmInstallCrew in '..\gmInstallers\ufrmInstallCrew.pas' {frmInstallCrews},
  ufrmInstallers in '..\gmInstallers\ufrmInstallers.pas' {frmInstallers},
  udmTrainingMain in '..\gmTraining\udmTrainingMain.pas' {dmTrainingMain: TDataModule},
  ufrmEmployeePerformance in '..\gmTraining\ufrmEmployeePerformance.pas' {frmEmployeePerformance},
  ufrmEmployeePerformance2 in '..\gmTraining\ufrmEmployeePerformance2.pas' {frmEmployeePerformance2},
  ufrmOtherDepartments in '..\gmTraining\ufrmOtherDepartments.pas' {frmOtherDeparmentsForm},
  ufrmSuggestionsReport in '..\gmTraining\ufrmSuggestionsReport.pas' {frmSuggestionsReport},
  ufrmTrainingAddEmployee in '..\gmTraining\ufrmTrainingAddEmployee.pas' {frmTrainingAddEmployee},
  ufrmTrainingDEF in '..\gmTraining\ufrmTrainingDEF.pas' {frmTrainingDEF},
  ufrmTrainingEvals in '..\gmTraining\ufrmTrainingEvals.pas' {frmTrainingEvals},
  ufrmTrainingHistory in '..\gmTraining\ufrmTrainingHistory.pas' {frmTrainingHistory},
  ufrmTrainingOT in '..\gmTraining\ufrmTrainingOT.pas' {frmOvertimeHours},
  ufrmTrainingReference in '..\gmTraining\ufrmTrainingReference.pas' {frmTrainingReference},
  ufrmTrainingTransfers in '..\gmTraining\ufrmTrainingTransfers.pas' {frmTrainingTransfers},
  udmEmployeePTO in '..\gmEmployeePTO\udmEmployeePTO.pas' {dmEmployeePTO: TDataModule},
  ufrmEmployeePTO in '..\gmEmployeePTO\ufrmEmployeePTO.pas' {frmEmployeePTO},
  ufrmPCTCalendar in '..\gmEmployeePTO\ufrmPCTCalendar.pas' {frmPCTCalendar},
  udmEmployeeTraining in '..\gmReports\Reports\gmEmployeeTraining\udmEmployeeTraining.pas' {dmEmployeeTraining: TDataModule},
  ufrmEmployeeOvertime in '..\gmReports\Reports\gmEmployeeTraining\ufrmEmployeeOvertime.pas' {frmEmployeeOvertime},
  ufrmEmployeeTraining in '..\gmReports\Reports\gmEmployeeTraining\ufrmEmployeeTraining.pas' {frmEmployeeTraining},
  ufrmTrainingMain in '..\gmTraining\ufrmTrainingMain.pas' {frmTrainingMain},
  udmShopStaffing in '..\gmShopStaffing\udmShopStaffing.pas' {dmShopStaffing: TDataModule},
  ufrmShopStaffing in '..\gmShopStaffing\ufrmShopStaffing.pas' {frmShopStaffing},
  udmEmployeeTrainingSkill in '..\gmReports\Reports\gmEmployeeTrainingSkill\udmEmployeeTrainingSkill.pas' {dmEmployeeTrainingSkill: TDataModule},
  ufrmEmployeeTrainingSkill in '..\gmReports\Reports\gmEmployeeTrainingSkill\ufrmEmployeeTrainingSkill.pas' {frmEmployeeTrainingSkill},
  ufrmEmployeePTOYear in '..\gmEmployeePTO\ufrmEmployeePTOYear.pas' {frmEmployeePTOYear},
  ufrmEmployeeMultiPTO in '..\gmEmployeePTO\ufrmEmployeeMultiPTO.pas' {frmEmployeeMultiPTO},
  ufrmEmployeePTODay in '..\gmEmployeePTO\ufrmEmployeePTODay.pas' {frmEmployeePTODay},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  udmEmployeeFollowUpLog in '..\gmReports\Reports\gmEmployeeFollowUpLog\udmEmployeeFollowUpLog.pas' {dmEmployeeFollowUpLog: TDataModule},
  ufrmEmployeeFollowUpLog in '..\gmReports\Reports\gmEmployeeFollowUpLog\ufrmEmployeeFollowUpLog.pas' {dmEmployeeFollowUpLog: TDataModule},
  uAssocExec in '..\..\..\common\uAssocExec.pas',
  ufrmDateRange in '..\..\..\common\ufrmDateRange.pas' {frmDateRange},
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  uExecuteApp in '..\..\..\common\uExecuteApp.pas',
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmEmployeeTrainingTime in '..\gmTraining\ufrmEmployeeTrainingTime.pas' {frmEmployeeTrainingTime},
  ufrmChangelogEmployeeJobTitle in '..\gmTraining\ufrmChangelogEmployeeJobTitle.pas',
  ufrmGroupPerformance in '..\gmTraining\ufrmGroupPerformance.pas',
  ufrmPartial in '..\gmShopStaffing\ufrmPartial.pas',
  ufrmEmployeePTOReport in '..\gmReports\Reports\gmEmployeePTOReport\ufrmEmployeePTOReport.pas',
  udmEmployeePTOReport in '..\gmReports\Reports\gmEmployeePTOReport\udmEmployeePTOReport.pas',
  ufrmEmployeeSkillMatrix in '..\gmShopStaffing\ufrmEmployeeSkillMatrix.pas',
  ufrmAddEmployee in '..\gmShopStaffing\ufrmAddEmployee.pas';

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

    Application.Title := 'Outside Services Employees';
    Application.Hint := 'View Outside Services Employees';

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
      frmSplashScreen.WriteStatusLine('Loading frmOutsideServices...');
      AppLog.Msg := 'Loading frmOutsideServices...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      Application.CreateForm(TdmOutsideServices, dmOutsideServices);
  Application.CreateForm(TfrmOutsideServices, frmOutsideServices);
  Application.CreateForm(TdmTrainingMain, dmTrainingMain);
  Application.CreateForm(TdmEmployeePTO, dmEmployeePTO);
  Application.CreateForm(TdmInstallers, dmInstallers);
  Application.CreateForm(TdmEmployeeFollowUpLog, dmEmployeeFollowUpLog);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'frmOutsideServices shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.

