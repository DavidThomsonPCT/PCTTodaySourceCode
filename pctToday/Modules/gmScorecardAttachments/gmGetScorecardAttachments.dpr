program gmGetScorecardAttachments;

uses
  Vcl.Forms,
  ufrmScorecardAttachments in 'ufrmScorecardAttachments.pas' {frmScorecardAttachments};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmScorecardAttachments, frmScorecardAttachments);
  Application.Run;
end.
