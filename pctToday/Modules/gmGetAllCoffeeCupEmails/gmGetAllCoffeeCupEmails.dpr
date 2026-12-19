program gmGetAllCoffeeCupEmails;

uses
  Vcl.Forms,
  System.SysUtils,
  uMain in 'uMain.pas' {MainForm},
  uGraphMail in 'uGraphMail.pas',
  uAppDatabase in 'uAppDatabase.pas',
  uEmailExtractUtils in 'uEmailExtractUtils.pas',
  uMaintenanceExtract in 'uMaintenanceExtract.pas',
  uErrorsExtract in 'uErrorsExtract.pas',
  uTimeCardExtract in 'uTimeCardExtract.pas',
  uPreWalkExtract in 'uPreWalkExtract.pas',
  uTemperatureExtract in 'uTemperatureExtract.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TMainForm, MainForm);

  if FindCmdLineSwitch('auto', ['-', '/'], True) then
  begin
    // Scheduled/unattended run: do the work synchronously and exit.
    // Application.Run is never called, so the form is never shown.
    // (The HTTP calls in uGraphMail are synchronous THTTPClient calls, not
    // the async VCL component, so this works fine without a message loop.)
    MainForm.RunAutomated;
    MainForm.Free;
  end
  else
  begin
    Application.Run;
  end;
end.
