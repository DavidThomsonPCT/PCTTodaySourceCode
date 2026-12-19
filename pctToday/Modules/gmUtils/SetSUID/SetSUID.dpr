program SetSUID;

uses
  Vcl.Forms,
  uSetSUID in 'uSetSUID.pas' {frmComponentSUID},
  uSUIDbyComponent in 'uSUIDbyComponent.pas' {frmSUIDByComponent},
  udmSUID in 'udmSUID.pas' {dmSUID: TDataModule},
  ufrmMisMatchSUID in 'ufrmMisMatchSUID.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdmSUID, dmSUID);
  Application.CreateForm(TfrmComponentSUID, frmComponentSUID);
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
