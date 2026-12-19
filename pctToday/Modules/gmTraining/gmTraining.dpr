program gmTraining;


uses
  Forms,
  Dialogs,
  SysUtils,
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
  udmTrainingMain in 'udmTrainingMain.pas' {dmTrainingMain: TDataModule},
  ufrmTrainingMain in 'ufrmTrainingMain.pas' {frmTrainingMain},
  ufrmTrainingTransfers in 'ufrmTrainingTransfers.pas' {frmTrainingTransfers},
  ufrmTrainingEvals in 'ufrmTrainingEvals.pas' {frmTrainingEvals},
  udmEmployeeTraining in '..\gmReports\Reports\gmEmployeeTraining\udmEmployeeTraining.pas' {dmEmployeeTraining: TDataModule},
  ufrmEmployeeTraining in '..\gmReports\Reports\gmEmployeeTraining\ufrmEmployeeTraining.pas' {frmEmployeeTraining},
  ufrmTrainingHistory in 'ufrmTrainingHistory.pas' {frmTrainingHistory},
  ufrmEmployeeTrainingSkill in '..\gmReports\Reports\gmEmployeeTrainingSkill\ufrmEmployeeTrainingSkill.pas' {frmEmployeeTrainingSkill},
  udmEmployeeTrainingSkill in '..\gmReports\Reports\gmEmployeeTrainingSkill\udmEmployeeTrainingSkill.pas' {dmEmployeeTrainingSkill: TDataModule},
  ufrmTrainingReference in 'ufrmTrainingReference.pas' {frmTrainingReference},
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  ufrmEmployeePerformance2 in 'ufrmEmployeePerformance2.pas' {frmEmployeePerformance2},
  ufrmTrainingDEF in 'ufrmTrainingDEF.pas' {frmTrainingDEF},
  ufrmTrainingOT in 'ufrmTrainingOT.pas' {frmOvertimeHours},
  ufrmTrainingAddEmployee in 'ufrmTrainingAddEmployee.pas' {frmTrainingAddEmployee},
  ufrmSuggestionsReport in 'ufrmSuggestionsReport.pas' {frmSuggestionsReport},
  ufrmEmployeeOvertime in '..\gmReports\Reports\gmEmployeeTraining\ufrmEmployeeOvertime.pas' {frmEmployeeOvertime},
  ufrmOtherDepartments in 'ufrmOtherDepartments.pas' {frmOtherDeparmentsForm},
  udmEmployeePTO in '..\gmEmployeePTO\udmEmployeePTO.pas' {dmEmployeePTO: TDataModule},
  ufrmEmployeePTO in '..\gmEmployeePTO\ufrmEmployeePTO.pas' {frmEmployeePTO},
  ufrmPCTCalendar in '..\gmEmployeePTO\ufrmPCTCalendar.pas' {frmPCTCalendar},
  udmShopStaffing in '..\gmShopStaffing\udmShopStaffing.pas' {dmShopStaffing: TDataModule},
  ufrmShopStaffing in '..\gmShopStaffing\ufrmShopStaffing.pas' {frmShopStaffing},
  ufrmInstallCrew in '..\gmInstallers\ufrmInstallCrew.pas' {frmInstallCrews},
  ufrmCrew in '..\gmInstallers\ufrmCrew.pas' {frmCrews},
  udmInstallers in '..\gmInstallers\udmInstallers.pas' {dmInstallers: TDataModule},
  ufrmEmployeePTOYear in '..\gmEmployeePTO\ufrmEmployeePTOYear.pas' {frmEmployeePTOYear},
  ufrmEmployeePTODay in '..\gmEmployeePTO\ufrmEmployeePTODay.pas' {frmEmployeePTODay},
  ufrmEmployeeMultiPTO in '..\gmEmployeePTO\ufrmEmployeeMultiPTO.pas' {frmEmployeeMultiPTO},
  udmADOMPCS in '..\..\..\common\udmADOMPCS.pas' {dmADOMPCS: TDataModule},
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmDateRange in '..\..\..\common\ufrmDateRange.pas' {frmDateRange},
  uAssocExec in '..\..\..\common\uAssocExec.pas',
  udmEmployeeFollowUpLog in '..\gmReports\Reports\gmEmployeeFollowUpLog\udmEmployeeFollowUpLog.pas' {dmEmployeeFollowUpLog: TDataModule},
  ufrmEmployeeFollowUpLog in '..\gmReports\Reports\gmEmployeeFollowUpLog\ufrmEmployeeFollowUpLog.pas' {frmEmployeeFollowupLog},
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  uExecuteApp in '..\..\..\common\uExecuteApp.pas',
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmEmployeeTrainingTime in 'ufrmEmployeeTrainingTime.pas' {frmEmployeeTrainingTime},
  ufrmGroupPerformance in 'ufrmGroupPerformance.pas' {frmGroupPerformance},
  ufrmChangelogEmployeeJobTitle in 'ufrmChangelogEmployeeJobTitle.pas' {frmChangelogEmployeeJobTitle},
  ufrmEmployeeSkillMatrix in '..\gmShopStaffing\ufrmEmployeeSkillMatrix.pas' {frmEmployeeSkillMatrix},
  ufrmAddEmployee in '..\gmShopStaffing\ufrmAddEmployee.pas' {frmAddEmployee},
  ufrmPartial in '..\gmShopStaffing\ufrmPartial.pas',
  udmEmployeePTOReport in '..\gmReports\Reports\gmEmployeePTOReport\udmEmployeePTOReport.pas' {dmEmployeePTOReport: TDataModule},
  ufrmEmployeePTOReport in '..\gmReports\Reports\gmEmployeePTOReport\ufrmEmployeePTOReport.pas' {frmEmployeePTOReport};

var
  bRunApp: Boolean;
  sFileName,
  sFilePath: String;
{$R *.res}

begin
 if not RestoreIfRunning(Application.Handle,1) then begin //if app is running, bring to front, else start app.
    Application.Initialize;
    Application.MainFormOnTaskbar := True;
    frmSplashScreen := TfrmSplashScreen.Create(Application) ;
    with frmSplashScreen.ProgressBar do begin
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

    Application.Title := 'gmEmployeeTraining';
    Application.Hint := 'View Employee Training Program';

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
    if UpperCase(dmgasBinder.GetAppParamValue('Key')) = 'PCTTODAY' then begin
      // user specified on commandline?
      if dmgasBinder.GetAppParamValue('USER') <> '' then begin
        gasBinder.UserID := dmgasBinder.GetAppParamValue('USER');
        frmSplashScreen.WriteStatusLine('Loading frmLogin...');
        frmSplashScreen.ProgressBar.StepIt;
        frmSplashScreen.Update;
        AppLog.Msg := 'Loading frmLogin..';
        if gasBinder.Login(lmSilent) then
          bRunApp := True;
      end
      // no... get user to login
      else begin
        AppLog.Msg := 'Loading frmLogin..';
        if gasBinder.Login(lmVisual) then
          bRunApp:= True;   //remove visual login mode
      end;
    end
    else begin
        MessageDlg('        This application must be run from pctToday.  '+#13+#10+''+#13+#10+'Please select the appropriate menu item to execute this'+#13+#10+'                program from inside pctToday.', mtWarning, [mbOK], 0);
        AppLog.Msg:= 'Application was not called by PCTToday, shutting down.';
        gasBinder.SecurityShutdown;
    end;

    if bRunApp then begin

      frmSplashScreen.WriteStatusLine('Loading frmTrainingMain...');
      AppLog.Msg := 'Loading frmTrainingMain...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
      Application.CreateForm(TdmTrainingMain, dmTrainingMain);
  Application.CreateForm(TfrmTrainingMain, frmTrainingMain);
  Application.CreateForm(TdmEmployeeTraining, dmEmployeeTraining);
  Application.CreateForm(TdmEmployeeTrainingSkill, dmEmployeeTrainingSkill);
  Application.CreateForm(TdmShopStaffing, dmShopStaffing);
  Application.CreateForm(TdmEmployeePTO, dmEmployeePTO);
  Application.CreateForm(TdmInstallers, dmInstallers);
  Application.CreateForm(TdmEmployeeFollowUpLog, dmEmployeeFollowUpLog);
  Application.CreateForm(TfrmEmployeeSkillMatrix, frmEmployeeSkillMatrix);
  Application.CreateForm(TfrmAddEmployee, frmAddEmployee);
  Application.CreateForm(TfrmEmployeePTOReport, frmEmployeePTOReport);
  //  Application.CreateForm(TfrmSuggestionsReport, frmSuggestionsReport);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end 
    else begin
      // free resources
      AppLog.Msg:= 'Leads shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.

