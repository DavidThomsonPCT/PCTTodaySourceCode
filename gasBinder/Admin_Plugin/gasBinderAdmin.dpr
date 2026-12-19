Program gasBinderAdmin;

uses
  Forms,
  uPCTSecureForm in '..\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  ugasBinder in '..\Framework\ugasBinder.pas',
  udmGASBinder in '..\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ufrmLogin in '..\Framework\ufrmLogin.pas' {frmLogin},
  ufrmGasBinderAdminMain in 'ufrmGasBinderAdminMain.pas' {frmMain},
  ufrmManageForms in 'ufrmManageForms.pas' {frmManageFormSecurity},
  ufrmFindAD in 'ufrmFindAD.pas' {frmFindAD},
  ufrmAllowMe in 'ufrmAllowMe.pas' {frmAllowMe},
  uAppMesg in '..\Framework\uAppMesg.pas',
  uAppLog in '..\..\common\uAppLog.pas',
  uVersioning in '..\..\common\uVersioning.pas',
  pctUserClass in '..\Framework\pctUserClass.pas',
  ufrmProgress in '..\..\common\ufrmProgress.pas' {frmProgress},
  ufrmAppException in '..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmAbout in '..\..\common\ufrmAbout.pas' {frmAbout},
  uPctGlobalConst in '..\..\common\uPctGlobalConst.pas';

{$E exe}

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'gasBinder Administration';

  dmgasBinder := TdmgasBinder.Create(Application);
  gasBinder := TgasBinder.Create(Application);

  // call login, if pass, run application
  if gasBinder.Login(lmVisual) then
  begin
    Application.CreateForm(TfrmgasBinderAdminMain, frmgasBinderAdminMain);
  Application.CreateForm(TfrmManageFormSecurity, frmManageFormSecurity);
  Application.CreateForm(TfrmAllowMe, frmAllowMe);
  Application.CreateForm(TfrmProgress, frmProgress);
  Application.CreateForm(TfrmAppExceptionHandler, frmAppExceptionHandler);
  Application.CreateForm(TfrmAbout, frmAbout);
  Application.Run;
  end;
//  gasBinder.SecurityShutdown;
  Application.Terminate;
end.
