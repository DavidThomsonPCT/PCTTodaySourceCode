program gmEmployeeTraining;


uses
  Forms,
  Dialogs,
  SysUtils,
  System.UITypes,
  uPCTSecureForm in '..\..\..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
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
  uGridOperations in '..\..\..\..\..\common\uGridOperations.pas',
  ufrmEmployeeTraining in 'ufrmEmployeeTraining.pas' {frmEmployeeTraining},
  udmEmployeeTraining in 'udmEmployeeTraining.pas' {dmEmployeeTraining: TDataModule},
  ufrmTrainingDEF in '..\..\..\gmTraining\ufrmTrainingDEF.pas' {frmTrainingDEF},
  udmTrainingMain in '..\..\..\gmTraining\udmTrainingMain.pas' {dmTrainingMain: TDataModule},
  ufrmTrainingReference in '..\..\..\gmTraining\ufrmTrainingReference.pas' {frmTrainingReference},
  ufrmTrainingMain in '..\..\..\gmTraining\ufrmTrainingMain.pas' {frmTrainingMain},
  ufrmSuggest in '..\..\..\gmSuggestions\ufrmSuggest.pas' {frmSuggest},
  udmSuggest in '..\..\..\gmSuggestions\udmSuggest.pas' {dmSuggest: TDataModule},
  uAppMesg in '..\..\..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\..\..\common\uPctGlobalConst.pas',
  ufrmTrainingOT in '..\..\..\gmTraining\ufrmTrainingOT.pas' {frmOvertimeHours},
  ufrmTrainingEvals in '..\..\..\gmTraining\ufrmTrainingEvals.pas' {frmTrainingEvals},
  ufrmTrainingHistory in '..\..\..\gmTraining\ufrmTrainingHistory.pas' {frmTrainingHistory},
  ufrmTrainingTransfers in '..\..\..\gmTraining\ufrmTrainingTransfers.pas' {frmTrainingTransfers},
  uAssocExec in '..\..\..\..\..\common\uAssocExec.pas',
  ufrmDateRange in '..\..\..\..\..\common\ufrmDateRange.pas' {frmDateRange},
  ufrmAllowMe in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmFindAD in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmEmployeeTrainingTime in '..\..\..\gmTraining\ufrmEmployeeTrainingTime.pas' {frmEmployeeTrainingTime},
  uExecuteApp in '..\..\..\..\..\common\uExecuteApp.pas',
  udmInstallers in '..\..\..\gmInstallers\udmInstallers.pas' {dmInstallers: TDataModule},
  ufrmCrew in '..\..\..\gmInstallers\ufrmCrew.pas' {frmCrews},
  ufrmInstallCrew in '..\..\..\gmInstallers\ufrmInstallCrew.pas' {frmInstallCrews},
  ufrmInstallers in '..\..\..\gmInstallers\ufrmInstallers.pas' {frmInstallers},
  udmShopStaffing in '..\..\..\gmShopStaffing\udmShopStaffing.pas' {dmShopStaffing: TDataModule},
  ufrmShopStaffing in '..\..\..\gmShopStaffing\ufrmShopStaffing.pas' {frmShopStaffing},
  udmEmployeePTO in '..\..\..\gmEmployeePTO\udmEmployeePTO.pas' {dmEmployeePTO: TDataModule},
  ufrmEmployeeMultiPTO in '..\..\..\gmEmployeePTO\ufrmEmployeeMultiPTO.pas' {frmEmployeeMultiPTO},
  ufrmEmployeePTO in '..\..\..\gmEmployeePTO\ufrmEmployeePTO.pas' {frmEmployeePTO},
  ufrmEmployeePTODay in '..\..\..\gmEmployeePTO\ufrmEmployeePTODay.pas' {frmEmployeePTODay},
  ufrmEmployeePTOYear in '..\..\..\gmEmployeePTO\ufrmEmployeePTOYear.pas' {frmEmployeePTOYear},
  ufrmPCTCalendar in '..\..\..\gmEmployeePTO\ufrmPCTCalendar.pas' {frmPCTCalendar},
  ufrmOtherDepartments in '..\..\..\gmTraining\ufrmOtherDepartments.pas' {frmOtherDeparmentsForm},
  ufrmSuggestionsReport in '..\..\..\gmTraining\ufrmSuggestionsReport.pas' {frmSuggestionsReport},
  ufrmTrainingAddEmployee in '..\..\..\gmTraining\ufrmTrainingAddEmployee.pas' {frmTrainingAddEmployee},
  ufrmEmployeePerformance2 in '..\..\..\gmTraining\ufrmEmployeePerformance2.pas' {frmEmployeePerformance2},
  udmEmployeeFollowUpLog in '..\gmEmployeeFollowUpLog\udmEmployeeFollowUpLog.pas' {dmEmployeeFollowUpLog: TDataModule},
  ufrmEmployeeFollowUpLog in '..\gmEmployeeFollowUpLog\ufrmEmployeeFollowUpLog.pas' {frmEmployeeFollowupLog},
  ufrmSuggestDEF in '..\..\..\gmSuggestions\ufrmSuggestDEF.pas' {frmSuggestDEF},
  ufrmChangelogEmployeeJobTitle in '..\..\..\gmTraining\ufrmChangelogEmployeeJobTitle.pas',
  ufrmGroupPerformance in '..\..\..\gmTraining\ufrmGroupPerformance.pas',
  ufrmPartial in '..\..\..\gmShopStaffing\ufrmPartial.pas',
  ufrmEmployeePTOReport in '..\gmEmployeePTOReport\ufrmEmployeePTOReport.pas',
  udmEmployeePTOReport in '..\gmEmployeePTOReport\udmEmployeePTOReport.pas',
  ufrmEmployeeSkillMatrix in '..\..\..\gmShopStaffing\ufrmEmployeeSkillMatrix.pas',
  ufrmAddEmployee in '..\..\..\gmShopStaffing\ufrmAddEmployee.pas',
  ufrmShowEmailInfo in '..\..\..\..\..\common\ufrmShowEmailInfo.pas';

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

    Application.Title := 'gmDeliverySchedule';
    Application.Hint := 'View Outside Services Delivery Schedule';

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

      frmSplashScreen.WriteStatusLine('Loading frmEmployeeTraining...');
      AppLog.Msg := 'Loading frmDeliverySchedule...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
  Application.CreateForm(TdmEmployeeTraining, dmEmployeeTraining);
  Application.CreateForm(TfrmEmployeeTraining, frmEmployeeTraining);
  Application.CreateForm(TdmTrainingMain, dmTrainingMain);
  Application.CreateForm(TdmSuggest, dmSuggest);
  Application.CreateForm(TdmInstallers, dmInstallers);
  Application.CreateForm(TdmShopStaffing, dmShopStaffing);
  Application.CreateForm(TdmEmployeePTO, dmEmployeePTO);
  Application.CreateForm(TdmEmployeeFollowUpLog, dmEmployeeFollowUpLog);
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

