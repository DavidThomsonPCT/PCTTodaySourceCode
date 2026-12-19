program gmCustomApps;

uses
  Forms,
  Dialogs,
  SysUtils,
  System.UITypes,
  pctUserClass in '..\..\..\gasBinder\Framework\pctUserClass.pas',
  udmGASBinder in '..\..\..\gasBinder\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ufrmLogin in '..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  ugasBinder in '..\..\..\gasBinder\Framework\ugasBinder.pas',
  ufrmgasBinderAdminMain in '..\..\..\gasBinder\Admin_Plugin\ufrmgasBinderAdminMain.pas' {frmGasBinderAdminMain},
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
  ufrmCustomAppsMain in 'ufrmCustomAppsMain.pas' {frmCustomAppsMain},
  udmCustomApps in 'udmCustomApps.pas' {dmCustomApps: TDataModule},
  ufrmCustomAppsReport in 'ufrmCustomAppsReport.pas' {frmCustomAppsReport},
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  ufrmSearchResults in 'ufrmSearchResults.pas' {frmSearchResults},
  ufrmSearchCustomApps in 'ufrmSearchCustomApps.pas' {frmSearchCustomApps},
  ufrmSearchResultsForm in '..\gmCustomAppsForm\ufrmSearchResultsForm.pas' {frmSearchResultsForm},
  ufrmCustomAppsDataEntryForm in '..\gmCustomAppsForm\ufrmCustomAppsDataEntryForm.pas' {frmCustomAppsDataEntryForm},
  ufrmSearchForm in '..\gmReports\Reports\gmDoorOrdersReport\ufrmSearchForm.pas' {frmSearchForm},
  udmDoorOrderReport in '..\gmReports\Reports\gmDoorOrdersReport\udmDoorOrderReport.pas' {dmDoorOrderReport: TDataModule},
  ufrmDoorOrderingFinish in '..\gmReports\Reports\gmDoorOrdersReport\ufrmDoorOrderingFinish.pas' {frmDoorOrderingFinish},
  ufrmDoorOrderReport in '..\gmReports\Reports\gmDoorOrdersReport\ufrmDoorOrderReport.pas' {frmDoorOrderReport},
  ufrmRemakeDoorOrderingFinish in '..\gmReports\Reports\gmDoorOrdersReport\ufrmRemakeDoorOrderingFinish.pas' {frmRemakeDoorOrderingFinish},
  udmCustomAppsForm in '..\gmCustomAppsForm\udmCustomAppsForm.pas' {dmCustomAppsForm: TDataModule},
  ufrmDoorOrderingDEF in '..\gmReports\Reports\gmDoorOrdersReport\ufrmDoorOrderingDEF.pas' {frmDoorOrderingDEF},
  ufrmCustomAppsChangelog in '..\gmCustomAppsForm\ufrmCustomAppsChangelog.pas' {frmCustomAppsChangelog},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  uAssocExec in '..\..\..\common\uAssocExec.pas',
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmDateRange in '..\..\..\common\ufrmDateRange.pas' {frmDateRange},
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmReAssignCustomApp in '..\gmCustomAppsForm\ufrmReAssignCustomApp.pas' {frmReAssignCustomApp},
  ufrmShowEmailInfo in '..\..\..\common\ufrmShowEmailInfo.pas' {frmShowEmailInfo};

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

    Application.Title := 'gmDCustomApps';
    Application.Hint := 'View Custom Applications Grid';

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
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
      Application.CreateForm(TdmCustomApps, dmCustomApps);
  Application.CreateForm(TdmCustomAppsForm, dmCustomAppsForm);
  Application.CreateForm(TfrmCustomAppsMain, frmCustomAppsMain);
  Application.CreateForm(TfrmShowEmailInfo, frmShowEmailInfo);
  //  Application.CreateForm(TfrmCustomAppsChangelog, frmCustomAppsChangelog);
  //  Application.CreateForm(TfrmDoorOrderingDEF, frmDoorOrderingDEF);
  //  Application.CreateForm(TdmDoorOrderReport, dmDoorOrderReport);
      Application.CreateForm(TfrmCustomAppsMain, frmCustomAppsMain);
      frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end 
    else begin
      // free resources
      AppLog.Msg:= 'Custom Applications Grid shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning

end.
