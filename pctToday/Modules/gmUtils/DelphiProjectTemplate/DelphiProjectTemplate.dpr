program DelphiProjectTemplate;

uses
  Vcl.Forms,
  ufrmDelphProjectTemplate in 'ufrmDelphProjectTemplate.pas' {ufrmDelphiProjectTemplate},
  ufrmSetProjectPath in 'ufrmSetProjectPath.pas' {frmSetProjectPath},
  ufrmCode in 'ufrmCode.pas' {frmCode},
  udmTemplate in 'udmTemplate.pas' {dmTemplate: TDataModule},
  ufrmMemo in 'ufrmMemo.pas' {frmMemo};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdmTemplate, dmTemplate);
  Application.CreateForm(TufrmDelphiProjectTemplate, ufrmDelphiProjectTemplate);
  Application.CreateForm(TfrmMemo, frmMemo);
  Application.Run;
end.
