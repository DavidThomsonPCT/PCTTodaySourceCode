program gmDesEngSched;

uses
  Forms,
  Dialogs,
  SysUtils,
  System.UITypes,
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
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
  ufrmDesEngSched in 'ufrmDesEngSched.pas' {frmDesEngSched},
  udmDesEngSched in 'udmDesEngSched.pas' {dmDesEngSched: TDataModule},
  ufrmReconcile in 'ufrmReconcile.pas' {frmReconcile},
  ufrmSearchResultsForm in '..\gmCustomAppsForm\ufrmSearchResultsForm.pas' {frmSearchResultsForm},
  ufrmCustomAppsDataEntryForm in '..\gmCustomAppsForm\ufrmCustomAppsDataEntryForm.pas' {frmCustomAppsDataEntryForm},
  udmCustomAppsForm in '..\gmCustomAppsForm\udmCustomAppsForm.pas' {dmCustomAppsForm: TDataModule},
  ufrmTaskTracking in '..\gmTaskTrackingForm\ufrmTaskTracking.pas' {frmTaskTracking},
  udmTaskTracking in '..\gmTaskTrackingForm\udmTaskTracking.pas' {dmTaskTracking: TDataModule},
  ufrmTaskTrackingDEF in '..\gmTaskTrackingForm\ufrmTaskTrackingDEF.pas' {frmTaskTrackingDEF},
  ufrmSalesIssues in '..\gmSalesIssues\ufrmSalesIssues.pas' {frmSalesIssues},
  udmSalesIssues in '..\gmSalesIssues\udmSalesIssues.pas' {dmSalesIssues: TDataModule},
  ufrmSalesIssuesForm in '..\gmSalesIssues\ufrmSalesIssuesForm.pas' {frmSalesIssuesForm},
  ufrmTaskRate in 'ufrmTaskRate.pas' {frmTaskRate},
  ufrmCustomAppsChangelog in '..\gmCustomAppsForm\ufrmCustomAppsChangelog.pas' {frmCustomAppsChangelog},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  uAssocExec in '..\..\..\common\uAssocExec.pas',
  ufrmFindJobDesEng in 'ufrmFindJobDesEng.pas' {frmFindJobDesEng},
  ufrmDateRange in '..\..\..\common\ufrmDateRange.pas' {frmDateRange},
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmShowEmailInfo in '..\..\..\common\ufrmShowEmailInfo.pas' {frmShowEmailInfo},
  ufrmReAssignCustomApp in '..\gmCustomAppsForm\ufrmReAssignCustomApp.pas' {frmReAssignCustomApp},
  ufrmSalesIssuesByProject in '..\gmProdSchedule\ufrmSalesIssuesByProject.pas',
  udmSalesIssuesByProject in '..\gmProdSchedule\udmSalesIssuesByProject.pas';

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

    Application.Title := 'gmDesEngSched';
    Application.Hint := 'View Design Engineer Schedule';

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
      frmSplashScreen.WriteStatusLine('Loading Data Module..');
      AppLog.Msg := 'Loading dmDesEngSched...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
      Application.CreateForm(TdmDesEngSched, dmDesEngSched);
  Application.CreateForm(TfrmDesEngSched, frmDesEngSched);
  Application.CreateForm(TdmTaskTracking, dmTaskTracking);
  Application.CreateForm(TdmSalesIssues, dmSalesIssues);
  Application.CreateForm(TdmCustomAppsForm, dmCustomAppsForm);
  frmSplashScreen.WriteStatusLine('Loading Main Form..');
      AppLog.Msg := 'Loading frmDesEngSched...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end 
    else begin
      // free resources
      AppLog.Msg:= 'Design Engineer Schedule shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.



