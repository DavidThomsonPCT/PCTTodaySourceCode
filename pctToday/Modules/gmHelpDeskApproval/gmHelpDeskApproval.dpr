program gmHelpDeskApproval;

uses
  Vcl.Forms,
  ufrmHelpdeskApproval in 'ufrmHelpdeskApproval.pas' {frmHelpdeskApproval};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmHelpdeskApproval, frmHelpdeskApproval);
  Application.Run;
end.
