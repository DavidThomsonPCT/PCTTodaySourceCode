unit uDocumentProcessSvc;

interface

uses
  Winapi.Windows,
  System.SysUtils,
  System.Classes,
  Vcl.SvcMgr,

  FireDAC.ConsoleUI.Wait,  // FireDAC wait cursor for a non-GUI process

  uConfig,
  uLogging,
  udmDocumentProcess,
  uDocumentRepository,
  uDocumentMover,
  uDocumentProcessEngine;

type
  TDocumentProcessSvc = class(TService)
    procedure ServiceStart(Sender: TService; var Started: Boolean);
    procedure ServiceStop(Sender: TService; var Stopped: Boolean);
    procedure ServiceExecute(Sender: TService);
  private
    FDM         : TdmDocumentProcess;
    FRepository : TDocumentRepository;
    FConfig     : TDocumentProcessConfig;
    FMover      : TDocumentMover;
    FEngine     : TDocumentProcessEngine;
    FLogger     : IDocumentLogger;

    procedure FreeEngine;
    procedure WaitForNextScan;
  public
    function GetServiceController: TServiceController; override;
  end;

var
  DocumentProcessSvc: TDocumentProcessSvc;

implementation

{$R *.dfm}

const
  // Separate from the GUI's log so the two processes never write the same file
  LOG_FILE     = 'C:\ProgramData\DocumentProcess\DocumentProcessSvc.log';
  MIN_SCAN_SEC = 10;

procedure ServiceController(CtrlCode: DWord); stdcall;
begin
  DocumentProcessSvc.Controller(CtrlCode);
end;

function TDocumentProcessSvc.GetServiceController: TServiceController;
begin
  Result := ServiceController;
end;

procedure TDocumentProcessSvc.ServiceStart(
  Sender: TService;
  var Started: Boolean);
begin
  Started := False;

  FLogger := TFileLogger.Create(LOG_FILE);

  try
    FDM := TdmDocumentProcess.Create(nil);
    FDM.Connect;

    FRepository := TDocumentRepository.Create(FDM.ConMPCS, FLogger);
    FConfig     := FRepository.LoadConfiguration;
    FMover      := TDocumentMover.Create(FConfig);
    FEngine     := TDocumentProcessEngine.Create(FRepository, FMover, FLogger, FConfig);

    FLogger.Info('Service started. Inbox= ' + FConfig.InboxPath);
    FLogger.Info('SQL Server= ' + FConfig.Server);
    Started := True;
  except
    on E: Exception do
    begin
      FLogger.Error('Service failed to start: ' + E.Message);
      LogMessage('Service failed to start: ' + E.Message, EVENTLOG_ERROR_TYPE);
      FreeEngine;
    end;
  end;
end;

procedure TDocumentProcessSvc.ServiceExecute(Sender: TService);
begin
  while not Terminated do
  begin
    try
      FEngine.ProcessInbox;
    except
      on E: Exception do
        FLogger.Error('Scan failed: ' + E.Message);
    end;

    WaitForNextScan;
  end;
end;

procedure TDocumentProcessSvc.WaitForNextScan;
var
  Remaining: Integer;
begin
  Remaining := FConfig.ScanIntervalSec;
  if Remaining < MIN_SCAN_SEC then
    Remaining := MIN_SCAN_SEC;

  // Wake every second so a Stop request is handled promptly.
  // Stop requests are only processed here, never in the middle of a scan.
  while (Remaining > 0) and not Terminated do
  begin
    ServiceThread.ProcessRequests(False);
    Sleep(1000);
    Dec(Remaining);
  end;
end;

procedure TDocumentProcessSvc.ServiceStop(
  Sender: TService;
  var Stopped: Boolean);
begin
  if Assigned(FLogger) then
    FLogger.Info('Service stopped');

  FreeEngine;
  Stopped := True;
end;

procedure TDocumentProcessSvc.FreeEngine;
begin
  FreeAndNil(FEngine);
  FreeAndNil(FMover);
  FreeAndNil(FConfig);
  FreeAndNil(FRepository);

  if Assigned(FDM) then
    FDM.Disconnect;
  FreeAndNil(FDM);
end;

end.
