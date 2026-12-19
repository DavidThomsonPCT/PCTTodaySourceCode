program gasGUM;
// gasBinder's Global Update Manager
// This application is called from gasBinder.Create method passing required info
// for the update process to check itself and proceed with copying new applications
uses
  Forms,
  ufrmGUM in 'ufrmGUM.pas' {frmGum},
  uAppLog in '..\..\common\uAppLog.pas',
  udmGASBinder in '..\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  uFindProcess in '..\..\common\uFindProcess.pas',
  uVersioning in '..\..\common\uVersioning.pas',
  ugasBinder in '..\Framework\ugasBinder.pas',
  pctUserClass in '..\Framework\pctUserClass.pas',
  uPCTSecureForm in '..\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  uAppMesg in '..\Framework\uAppMesg.pas',
  ufrmAppException in '..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmProgress in '..\..\common\ufrmProgress.pas' {frmProgress},
  ufrmLogin in '..\Framework\ufrmLogin.pas' {frmLogin},
  ufrmAbout in '..\..\common\ufrmAbout.pas' {frmAbout},
  uPctGlobalConst in '..\..\common\uPctGlobalConst.pas',
  ufrmGasBinderAdminMain in '..\Admin_Plugin\ufrmGasBinderAdminMain.pas' {frmGasBinderAdminMain},
  ufrmFindAD in '..\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmAllowMe in '..\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  udmgasGUM in 'udmgasGUM.pas' {dmgasGUM: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdmGASBinder, dmGASBinder);
  Application.CreateForm(TdmgasGUM, dmgasGUM);
  Application.CreateForm(TfrmGum, frmGum);
  Application.Run;
end.
