program HSMaintenance;

uses
  Forms,
  uHSMaintenance in 'uHSMaintenance.pas' {frmMaintenance};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TfrmMaintenance, frmMaintenance);
  Application.Run;
end.
