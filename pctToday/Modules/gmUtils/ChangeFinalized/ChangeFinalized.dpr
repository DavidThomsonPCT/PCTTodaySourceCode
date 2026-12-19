program ChangeFinalized;

uses
  Vcl.Forms,
  ufrmChangeFinalized in 'ufrmChangeFinalized.pas' {frmChangeFinalized},
  ufrmFindJob in 'ufrmFindJob.pas' {frmFindJob},
  udmChangeFinalized in 'udmChangeFinalized.pas' {dmChangeFinalized: TDataModule},
  ufrmChangeReason in 'ufrmChangeReason.pas' {frmChangeReason};

{$R *.res}

begin
  Application.Title := 'Change Finalized';
  Application.Hint := 'View Change Finalized';

  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmChangeFinalized, frmChangeFinalized);
  Application.CreateForm(TdmChangeFinalized, dmChangeFinalized);
  Application.CreateForm(TfrmChangeReason, frmChangeReason);
  Application.Run;
end.
