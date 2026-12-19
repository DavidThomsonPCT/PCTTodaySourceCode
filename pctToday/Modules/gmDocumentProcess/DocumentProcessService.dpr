program DocumentProcessService;

uses
  Vcl.SvcMgr,
  uDocumentProcessSvc in 'Service\uDocumentProcessSvc.pas' {DocumentProcessSvc: TService},
  udmDocumentProcess in 'Data\udmDocumentProcess.pas' {dmDocumentProcess: TDataModule},
  uTypes in 'Shared\uTypes.pas',
  uConfig in 'Shared\uConfig.pas',
  uLogging in 'Shared\uLogging.pas',
  uDocumentParser in 'Engine\uDocumentParser.pas',
  uDocumentMover in 'Engine\uDocumentMover.pas',
  uDocumentRepository in 'Engine\uDocumentRepository.pas',
  uDocumentProcessEngine in 'Engine\uDocumentProcessEngine.pas',
  uDocumentExceptions in 'Engine\uDocumentExceptions.pas';

{$R *.RES}

begin
  if not Application.DelayInitialize or Application.Installing then
    Application.Initialize;

  // Only the service is auto-created. The service creates its own data module.
  Application.CreateForm(TDocumentProcessSvc, DocumentProcessSvc);
  Application.Run;
end.
