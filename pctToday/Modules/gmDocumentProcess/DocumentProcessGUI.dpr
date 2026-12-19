program DocumentProcessGUI;

uses
  Vcl.Forms,
  System.SysUtils,
  ufrmMainForm in 'GUI\ufrmMainForm.pas' {frmMainForm},
  ufrmSettingsForm in 'GUI\ufrmSettingsForm.pas' {frmSettingsForm},
  ufrmHistoryForm in 'GUI\ufrmHistoryForm.pas' {frmHistoryForm},
  udmDocumentProcess in 'Data\udmDocumentProcess.pas' {dmDocumentProcess: TDataModule},
  uTypes in 'Shared\uTypes.pas',
  uConfig in 'Shared\uConfig.pas',
  uLogging in 'Shared\uLogging.pas',
  uDocumentParser in 'Engine\uDocumentParser.pas',
  uDocumentMover in 'Engine\uDocumentMover.pas',
  uDocumentRepository in 'Engine\uDocumentRepository.pas' {$R *.res},
  uDocumentProcessEngine in 'Engine\uDocumentProcessEngine.pas' {$R *.res},
  uDocumentExceptions in 'Engine\uDocumentExceptions.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TdmDocumentProcess, dmDocumentProcess);
  Application.CreateForm(TfrmMainForm, frmMainForm);
  Application.CreateForm(TfrmSettingsForm, frmSettingsForm);
  Application.CreateForm(TfrmHistoryForm, frmHistoryForm);
  Application.Run;
end.

