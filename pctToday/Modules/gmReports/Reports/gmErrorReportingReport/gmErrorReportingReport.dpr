program gmErrorReportingReport;

uses
  Forms,
  SysUtils,
  System.UITypes,
  Dialogs,
  uVersioning in '..\..\..\..\..\common\uVersioning.pas',
  uImportFilters in '..\..\..\..\..\common\uImportFilters.pas',
  uAppLog in '..\..\..\..\..\common\uAppLog.pas',
  uCheckPrevious in '..\..\..\..\..\common\uCheckPrevious.pas',
  ufrmAbout in '..\..\..\..\..\common\ufrmAbout.pas',
  ufrmAppException in '..\..\..\..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmSplashScreen in '..\..\..\..\..\common\ufrmSplashScreen.pas' {frmSplashScreen},
  udmGASBinder in '..\..\..\..\..\gasBinder\FrameWork\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ugasBinder in '..\..\..\..\..\gasBinder\FrameWork\ugasBinder.pas',
  ufrmManageForms in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmManageForms.pas' {frmManageFormSecurity},
  uHandleQuotes in '..\..\..\..\..\common\uHandleQuotes.pas',
  uSaveGrid in '..\..\..\..\..\common\uSaveGrid.pas',
  uGridComparisons in '..\..\..\..\..\common\uGridComparisons.pas',
  uGridOperations in '..\..\..\..\..\common\uGridOperations.pas',
  ufrmGasBinderAdminMain in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmGasBinderAdminMain.pas' {frmGasBinderAdminMain},
  ufrmDateRange in 'ufrmDateRange.pas' {frmDateRange},
  ufrmErrorReportingReport in 'ufrmErrorReportingReport.pas' {frmErrorReportingReport},
  ufrmSQLInfo in '..\..\..\..\..\common\ufrmSQLInfo.pas' {frmSQLInfo},
  uPCTSecureForm in '..\..\..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  pctUserClass in '..\..\..\..\..\gasBinder\Framework\pctUserClass.pas',
  uAppMesg in '..\..\..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\..\..\common\ufrmProgress.pas' {frmProgress},
  ufrmLogin in '..\..\..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  uPctGlobalConst in '..\..\..\..\..\common\uPctGlobalConst.pas',
  uAssocExec in '..\..\..\..\..\common\uAssocExec.pas',
  uExecuteApp in '..\..\..\..\..\common\uExecuteApp.pas',
  ufrmFindAD in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  uStrSimilar in '..\..\..\..\..\common\uStrSimilar.pas',
  udmErrorReportingReport in 'udmErrorReportingReport.pas' {dmErrorReportingReport: TDataModule},
  ufrmAllowMe in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe};

{$R *.res}
{$DEFINE GMERRORREPORTING}  // define this application
var bRunApp: Boolean;
    sFile: String;
    SR: TSearchRec;

begin
  if not RestoreIfRunning(Application.Handle, 1) then begin
    // application settings
    with Application do begin 
      Initialize;
      MainFormOnTaskbar := True;
      Title := 'PCT Internal Error Tracking Tool';
      Hint  := 'Tracking tool for analyzing internal errors';
    end;

    // reset logfile if size > 5000 k
    sfile := ExtractFilePath(Application.ExeName);
    sFile := sfile + 'LogFiles\' + ExtractFileName(Application.ExeName);
    sfile := ChangeFileExt(sfile, '.log');
    if (FindFirst(sFile, faAnyFile, SR) = 0) then
      if SR.Size > 5000 then   // 5000 K
        DeleteFile(sfile);
    FindClose(SR);

    frmSplashScreen         := TfrmSplashScreen.Create(Application);
    frmSplashScreen.Caption := 'gmErrorReporting - Loading...';
    with frmSplashScreen.ProgressBar do begin
      Visible:= True;
      max:= 6;
      Step:= 1;
    end;    // with

    frmSplashScreen.Show;
    frmSplashScreen.Update;
    bRunApp := False;
    AppLog  := TLogFile.Create(Application);
    Application.OnException := frmAppExceptionHandler.AppException;
    
    frmSplashScreen.WriteStatusLine('Loading gasBinder datamodule...');
    frmSplashScreen.ProgressBar.StepIt;
    frmSplashScreen.Update;
    AppLog.Msg := 'Loading gasBinder datamodule...';
    dmGasBinder := TdmGASBinder.Create(Application);

    frmSplashScreen.WriteStatusLine('Loading gasBinder framework...');
    frmSplashScreen.ProgressBar.StepIt;
    frmSplashScreen.Update;
    AppLog.Msg := 'Loading gasBinder framework...';
    gasBinder := TgasBinder.Create(Application);

    frmAppExceptionHandler  := TfrmAppExceptionHandler.Create(Application);    

    if UpperCase(dmgasBinder.GetAppParamValue('Key')) = 'PCTTODAY' then begin
      gasBinder.UserID := dmgasBinder.GetAppParamValue('USER');
      frmSplashScreen.WriteStatusLine('Loading frmLogin...');
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
      AppLog.Msg := 'Loading frmLogin...';
      if gasBinder.Login(lmSilent) then
        bRunApp := True;
    end
    else begin
      MessageDlg('        This application must be run from pctToday.  '+#13+#10+''+#13+#10+'Please select the appropriate menu item to execute this'+#13+#10+'                program from inside pctToday.', mtWarning, [mbOK], 0);
      AppLog.Msg:= 'Application was not called by PCTToday, shutting down.';
      gasBinder.SecurityShutdown;
    end;

    if bRunApp then begin
      frmSplashScreen.WriteStatusLine('Loading Errors datamodule...');
      frmSplashScreen.ProgressBar.StepIt;
      AppLog.Msg := 'Loading Internal Errors Report...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
      frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Title := 'PCT Internal Errors Report';
      Application.CreateForm(TdmErrorReportingReport, dmErrorReportingReport);
  Application.CreateForm(TfrmErrorReportingReport, frmErrorReportingReport);
  Application.CreateForm(TfrmAllowMe, frmAllowMe);
  Application.Run;
    end
    else begin
      // free resources
      AppLog.Msg:= 'Shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end;
end.
