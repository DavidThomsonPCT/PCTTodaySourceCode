program gmTimeCards;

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
  ufrmTimeCards in 'ufrmTimeCards.pas' {frmTimeCards},
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  udmTimeCards in 'udmTimeCards.pas' {dmTimeCards: TDataModule},
  ufrmTimeCardsDEF in 'ufrmTimeCardsDEF.pas' {frmTimeCardsDEF},
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  uAssocExec in '..\..\..\common\uAssocExec.pas',
  uExecuteApp in '..\..\..\common\uExecuteApp.pas',
  ufrmTotalSubmittedHours in 'ufrmTotalSubmittedHours.pas' {frmTotalSubmittedHours},
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmDateRange in '..\..\..\common\ufrmDateRange.pas' {frmDateRange},
  ufrmFindEmployee in 'ufrmFindEmployee.pas' {frmFindEmployee},
  ufrmPayrollReport in 'ufrmPayrollReport.pas' {frmPayrollReport},
  ufrmEmployeeAliasNames in 'ufrmEmployeeAliasNames.pas' {frmEmployeeAliasNames},
  ufrmSearchForEmployee in 'ufrmSearchForEmployee.pas' {frmSearchForEmployee},
  ufrmNoTimeCardSubmissions in 'ufrmNoTimeCardSubmissions.pas' {frmNoTimeCardSubmissions},
  udmInstallTimecardsReport in '..\gmReports\Reports\gmInstallTimecardsReport\udmInstallTimecardsReport.pas' {dmInstallTimecardsReport: TDataModule},
  ufrmInstallTimecardsReport in '..\gmReports\Reports\gmInstallTimecardsReport\ufrmInstallTimecardsReport.pas' {frmInstallTimecardsReport},
  ufrmRoomCompletionPercentage in '..\gmInstallTaskTracking\ufrmRoomCompletionPercentage.pas',
  udmInstallTaskTracking in '..\gmInstallTaskTracking\udmInstallTaskTracking.pas';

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

    Application.Title := 'Outside Services Job Hours';
    Application.Hint := 'View Outside Services Job Hours';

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
      MessageDlg('This application must be run from pctToday.  '+
        #13+#10+''+#13+#10+
        'Please select the appropriate menu item'+
        #13+#10+
        'to run this program from inside pctToday.', mtWarning, [mbOK], 0);
      AppLog.Msg:= 'Application was not called by PCTToday, shutting down.';
      gasBinder.SecurityShutdown;
    end;

    if bRunApp then
    begin
      frmSplashScreen.WriteStatusLine('Loading frmJobHours...');
      AppLog.Msg := 'Loading frmJobHours...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

    Application.CreateForm(TdmTimeCards, dmTimeCards);
  Application.CreateForm(TfrmTimeCards, frmTimeCards);
  Application.CreateForm(TfrmSearchForEmployee, frmSearchForEmployee);
  Application.CreateForm(TdmInstallTimecardsReport, dmInstallTimecardsReport);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'frmJobHours shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.
