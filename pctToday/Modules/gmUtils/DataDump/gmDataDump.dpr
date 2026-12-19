program gmDataDump;

uses
  Vcl.Forms,
  ufrmDataDump in 'ufrmDataDump.pas' {frmDataDump};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmDataDump, frmDataDump);
  Application.Run;
end.
