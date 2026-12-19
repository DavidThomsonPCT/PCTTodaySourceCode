program DelphiIDEShortCuts;

uses
  Vcl.Forms,
  ufrmDelphiIDEShortCuts in 'ufrmDelphiIDEShortCuts.pas' {frmDelphiIDEShortCuts};

{$R *.res}

begin
  Application.Initialize;
//  Application.MainFormOnTaskbar := True;
  Application.MainFormOnTaskbar := False;
  Application.CreateForm(TfrmDelphiIDEShortCuts, frmDelphiIDEShortCuts);
  Application.Run;
end.
