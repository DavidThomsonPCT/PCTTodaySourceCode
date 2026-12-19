program gmFoldersUpdated;

uses
  Vcl.Forms,
  ufrmFoldersUpdated in 'ufrmFoldersUpdated.pas' {frmFoldersUpdated};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmFoldersUpdated, frmFoldersUpdated);
  Application.Run;
end.
