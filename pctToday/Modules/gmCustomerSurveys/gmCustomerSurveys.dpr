program gmCustomerSurveys;

uses
  Forms,
  Dialogs,
  SysUtils,
  MidasLib,
  System.UITypes,
  uPCTSecureGridForm in '..\..\..\gasBinder\FrameWork\uPCTSecureGridForm.pas' {PCTSecureGridForm},
  udmADOMPCS in '..\..\..\common\udmADOMPCS.pas' {dmADOMPCS: TDataModule},
  uAppLog in '..\..\..\common\uAppLog.pas',
  uCheckPrevious in '..\..\..\common\uCheckPrevious.pas',
  ufrmAbout in '..\..\..\common\ufrmAbout.pas' {frmAbout},
  ufrmAppException in '..\..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmSplashScreen in '..\..\..\common\ufrmSplashScreen.pas' {frmSplashScreen},
  uVersioning in '..\..\..\common\uVersioning.pas',
  ugasBinder in '..\..\..\gasBinder\FrameWork\ugasBinder.pas',
  udmGASBinder in '..\..\..\gasBinder\FrameWork\udmGASBinder.pas' {dmGASBinder: TDataModule},
  uPCTSecureForm in '..\..\..\gasBinder\FrameWork\uPCTSecureForm.pas' {PCTSecureForm},
  uGetScannedSurveys in 'uGetScannedSurveys.pas',
  udmCustomerSurveys in 'udmCustomerSurveys.pas' {dmCustomerSurveys: TDataModule},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  pctUserClass in '..\..\..\gasBinder\Framework\pctUserClass.pas',
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  ufrmLogin in '..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmGasBinderAdminMain in '..\..\..\gasBinder\Admin_Plugin\ufrmGasBinderAdminMain.pas' {frmGasBinderAdminMain},
  uAssocExec in '..\..\..\common\uAssocExec.pas',
  ufrmCustomerSurveyDEF in 'ufrmCustomerSurveyDEF.pas' {frmCustomerSurveyDEF},
  ufrmCustomerSurveys in 'ufrmCustomerSurveys.pas' {frmCustomerSurveys},
  udmContacts in '..\gmContactsV2\udmContacts.pas' {dmContacts: TDataModule},
  ufrmAssignRole in '..\gmContactsV2\ufrmAssignRole.pas' {frmAssignRole},
  ufrmContactCRUD in '..\gmContactsV2\ufrmContactCRUD.pas' {frmContactCRUD},
  ufrmContacts in '..\gmContactsV2\ufrmContacts.pas' {frmContactsV2},
  ufrmContactType in '..\gmContactsV2\ufrmContactType.pas' {frmContactType},
  uGridOperations in '..\..\..\common\PCT Default Buttons13\uGridOperations.pas';

{$R *.res}

var
  bRunApp: Boolean;
  sFileName,
  sFilePath: String;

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
    
	Application.Title := 'Customer Surveys';
    Application.Hint := 'View Customer Surveys';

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
      frmSplashScreen.WriteStatusLine('Loading Customer Surveys...');
      AppLog.Msg := 'Loading Customer Surveys...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      Application.CreateForm(TdmCustomerSurveys, dmCustomerSurveys);
  Application.CreateForm(TfrmCustomerSurveys, frmCustomerSurveys);
  Application.CreateForm(TdmContacts, dmContacts);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'Customer Surveys shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.
