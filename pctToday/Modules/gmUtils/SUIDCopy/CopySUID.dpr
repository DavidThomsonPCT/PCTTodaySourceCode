program CopySUID;

uses
  Vcl.Forms,
  ufrmSUIDCopy in 'ufrmSUIDCopy.pas' {fmSUIDCopy},
  ufrmCompareSUID in 'ufrmCompareSUID.pas' {frmCompareSUID},
  udmSUID in 'udmSUID.pas' {dmSUID: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfmSUIDCopy, fmSUIDCopy);
  Application.CreateForm(TfrmCompareSUID, frmCompareSUID);
  Application.CreateForm(TdmSUID, dmSUID);
  Application.Run;
end.
