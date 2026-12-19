program gmMixedConstruction;

uses
  Vcl.Forms,
  ufrmMixedConstruction in 'ufrmMixedConstruction.pas' {frmMixedConstruction},
  udmMixedConstruction in 'udmMixedConstruction.pas' {dmMixedConstruction: TDataModule},
  ufrmTasks in 'ufrmTasks.pas' {frmTasks},
  ufrmTaskList in 'ufrmTaskList.pas',
  ufrmJobNumPart in 'ufrmJobNumPart.pas' {frmJobNumPart};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmJobNumPart, frmJobNumPart);
  Application.CreateForm(TdmMixedConstruction, dmMixedConstruction);
  Application.Run;
end.
