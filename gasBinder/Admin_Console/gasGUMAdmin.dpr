program gasGUMAdmin;

uses
  Forms,
  SysUtils,
  uVersioning in '..\..\Common\uVersioning.pas',
  uAppLog in '..\..\Common\uAppLog.pas',
  uAppParams in '..\..\Common\uAppParams.pas',
  ufrmAbout in '..\..\Common\ufrmAbout.pas' {frmAbout},
  ufrmAppException in '..\..\Common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmSplashScreen in '..\..\Common\ufrmSplashScreen.pas' {frmSplashScreen},
  ugasBinder in '..\framework\ugasBinder.pas',
  ufrmLogin in '..\framework\ufrmLogin.pas',
  ufrmGUMAdmin in 'ufrmGUMAdmin.pas' {frmGUMAdmin},
  uPCTSecureForm in '..\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  udmGASBinder in '..\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  pctUserClass in '..\Framework\pctUserClass.pas',
  uAppMesg in '..\Framework\uAppMesg.pas',
  uAssocExec in '..\..\Common\uAssocExec.pas',
  ufrmProgress in '..\..\Common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\Common\uPctGlobalConst.pas',
  ufrmGasBinderAdminMain in '..\Admin_Plugin\ufrmGasBinderAdminMain.pas' {frmGasBinderAdminMain},
//  ufrmManageForms in '..\Admin_Plugin\ufrmManageForms.pas' {frmManageFormSecurity},
  ufrmFindAD in '..\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmAllowMe in '..\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe};

{$R *.res}
var
  bRunApp: Boolean;
  sFileName,
  sFilePath: String;
begin
  Application.Initialize;
  frmSplashScreen := TfrmSplashScreen.Create(Application) ;
  frmSplashScreen.Show;
  frmSplashScreen.Update;
  bRunApp := False;

  sFilename := ChangeFileExt(Application.ExeName, '.log');
  sFilename := ExtractFileName(sFileName);
  sFilePath := ExtractFilePath(Application.ExeName) + 'LogFiles\';
  if FileExists(sFilePath + sFileName) then
    DeleteFile(sFilePath + sFileName);


  AppLog:= TLogFile.Create(Application);

  Application.Title := 'gasGUM Admin Console';

  Application.Hint := 'Gasbinder Global Update Manager Admin Console';

  frmSplashScreen.WriteStatusLine('Loading gasBinder datamodule...');
  frmSplashScreen.Update;
  AppLog.Msg := 'Loading gasBinder datamodule...';
  dmGasBinder := TdmGASBinder.Create(Application);

  frmSplashScreen.WriteStatusLine('Loading gasBinder...');
  frmSplashScreen.Update;
  AppLog.Msg := 'Loading gasBinder...';
  gasBinder := TgasBinder.Create(Application);

  frmAppExceptionHandler:= TfrmAppExceptionHandler.Create(Application);
  Application.OnException:= frmAppExceptionHandler.AppException;

  if UpperCase(dmgasBinder.GetAppParamValue('Key')) = 'PCTTODAY' then begin
    gasBinder.UserID := dmgasBinder.GetAppParamValue('USER');
    frmSplashScreen.WriteStatusLine('Loading frmLogin...');
    frmSplashScreen.Update;
    AppLog.Msg := 'Loading frmLogin..';
    if gasBinder.Login(lmSilent) then
      bRunApp := True;
  end
  else if gasBinder.Login(lmVisual) then
    bRunApp:= True;

  if bRunApp then begin
    //create forms here
    frmSplashScreen.WriteStatusLine('Loading frmGUMAdmin...');
    frmSplashScreen.Update;
    AppLog.Msg := 'Loading frmGUMAdmin...';
    Application.CreateForm(TfrmGUMAdmin, frmGUMAdmin);
  frmSplashScreen.Hide;
    Application.Run;
  end else begin
    // free resources
    AppLog.Msg:= 'gasGUMAdmin shutting down...';
    FreeAndNil(frmSplashScreen);
    FreeAndNil(dmGASBinder);
    FreeAndNil(GASBinder);
    FreeAndNil(AppLog);
  end;
end.

