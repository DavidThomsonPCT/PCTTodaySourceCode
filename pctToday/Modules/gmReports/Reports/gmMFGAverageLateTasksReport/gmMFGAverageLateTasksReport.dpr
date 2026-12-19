program gmMFGAverageLateTasksReport;

uses
  Forms,
  Dialogs,
  SysUtils,
  System.UITypes,
  ugasBinder in '..\..\..\..\..\gasBinder\Framework\ugasBinder.pas',
  pctUserClass in '..\..\..\..\..\gasBinder\Framework\pctUserClass.pas',
//  ufrmManageForms in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmManageForms.pas',
  ufrmGasBinderAdminMain in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmGasBinderAdminMain.pas',
  ufrmSplashScreen in '..\..\..\..\..\common\ufrmSplashScreen.pas' {frmSplashScreen},
  ufrmAppException in '..\..\..\..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmLogin in '..\..\..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  udmGASBinder in '..\..\..\..\..\gasBinder\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  uHandleQuotes in '..\..\..\..\..\common\uHandleQuotes.pas',
  uAppLog in '..\..\..\..\..\common\uAppLog.pas',
  uAssocExec in '..\..\..\..\..\common\uAssocExec.pas',
  uCheckPrevious in '..\..\..\..\..\common\uCheckPrevious.pas',
  ufrmAbout in '..\..\..\..\..\common\ufrmAbout.pas' {frmAbout},
  uGridOperations in '..\..\..\..\..\common\uGridOperations.pas',
  uPCTSecureForm in '..\..\..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  uAppMesg in '..\..\..\..\..\gasBinder\Framework\uAppMesg.pas',
  uVersioning in '..\..\..\..\..\common\uVersioning.pas',
  ufrmProgress in '..\..\..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\..\..\common\uPctGlobalConst.pas',
  ufrmFindAD in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmAllowMe in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmMFGAverageLateTasksReport in 'ufrmMFGAverageLateTasksReport.pas' {frmMFGAverageLateTasksReport},
  udmMFGAverageLateTasksReport in 'udmMFGAverageLateTasksReport.pas' {dmMFGAverageLateTasksReport: TDataModule},
  ufrmDateRange in '..\..\..\..\..\common\ufrmDateRange.pas' {frmDateRange},
  udmLateTasks in 'udmLateTasks.pas' {dmLateTasks: TDataModule};

{$R *.res}
var
  bRunApp: Boolean;
  sFileName,
  sFilePath: String;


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

//    frmSplashScreen.Show;
    frmSplashScreen.Update;
    bRunApp := False;

    sFilename := ChangeFileExt(Application.ExeName, '.log');
    sFilename := ExtractFileName(sFileName);
    sFilePath := ExtractFilePath(Application.ExeName) + 'LogFiles\';
    if FileExists(sFilePath + sFileName) then
      DeleteFile(sFilePath + sFileName);

    AppLog:= TLogFile.Create(Application);

    Application.Title := 'gmMFGAverageLateTasksReport';
    Application.Hint := 'View Finish Quantity Report';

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

      frmSplashScreen.WriteStatusLine('Loading Finish Qty Report...');
      AppLog.Msg := 'Loading frmMFGAverageLateTasksReport...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
      Application.CreateForm(TdmMFGAverageLateTasksReport, dmMFGAverageLateTasksReport);
  Application.CreateForm(TdmLateTasks, dmLateTasks);
  Application.CreateForm(TfrmMFGAverageLateTasksReport, frmMFGAverageLateTasksReport);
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
