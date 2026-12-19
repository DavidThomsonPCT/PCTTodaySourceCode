program gasBinderRC;

uses
  Forms,
  ugasBinder in '..\Framework\ugasBinder.pas',
  uAppMesg in '..\Framework\uAppMesg.pas',
  uFrmLogin in '..\Framework\uFrmLogin.pas',
  pctuserclass in '..\Framework\pctuserclass.pas',
  ufrmRemoteControl in 'ufrmRemoteControl.pas' {frmRemoteControl},
  ufrmProgress in '..\..\common\ufrmProgress.pas' {frmProgress},
  ufrmFileViewer in '..\..\common\ufrmFileViewer.pas' {frmFileViewer},
  uAppLog in '..\..\common\uAppLog.pas',
  uVersioning in '..\..\common\uVersioning.pas',
  ufrmAppException in '..\..\common\ufrmAppException.pas',
  uPCTSecureForm in '..\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  ufrmAbout in '..\..\common\ufrmAbout.pas' {frmAbout},
  uPctGlobalConst in '..\..\common\uPctGlobalConst.pas',
  ufrmGasBinderAdminMain in '..\Admin_Plugin\ufrmGasBinderAdminMain.pas' {frmGasBinderAdminMain},
  ufrmAllowMe in '..\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmFindAD in '..\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  udmGASBinder in '..\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'gasBinder Remote Control';

  dmGasbinder := TdmGasBinder.Create(Application);
  gasBinder := Tgasbinder.Create(Application);

  if gasBinder.Login(lmVisual) then begin

    Application.CreateForm(TfrmRemoteControl, frmRemoteControl);
  Application.CreateForm(TfrmProgress, frmProgress);
  Application.CreateForm(TfrmFileViewer, frmFileViewer);
  Application.CreateForm(TPCTSecureForm, PCTSecureForm);
  Application.CreateForm(TfrmAbout, frmAbout);
  Application.CreateForm(TfrmGasBinderAdminMain, frmGasBinderAdminMain);
  Application.CreateForm(TfrmAllowMe, frmAllowMe);
  Application.CreateForm(TdmGASBinder, dmGASBinder);
  Application.Run;
  end;
  Application.Terminate;
end.
