unit uDocumentProcessService;

interface

uses
  Winapi.Windows,
  System.SysUtils,
  System.Classes,

  Vcl.SvcMgr,
  Vcl.ExtCtrls,

  uConfig,
  uLogging,
  uDocumentMover,
  uDocumentRepository,
  uDocumentProcessEngine;

type
  TDocumentProcessService = class(TService)
    procedure ServiceStart(
      Sender: TService;
      var Started: Boolean);

    procedure ServiceStop(
      Sender: TService;
      var Stopped: Boolean);

    procedure ServiceExecute(
      Sender: TService);

  private
    FTimer: TTimer;

    FConfig: TDocumentProcessConfig;
    FRepository: TDocumentRepository;
    FMover: TDocumentMover;
    FLogger: IDocumentLogger;
    FEngine: TDocumentProcessEngine;

    procedure TimerEvent(Sender: TObject);
    procedure ProcessNow;

  public
    function GetServiceController: TServiceController; override;
  end;

var
  DocumentProcessService: TDocumentProcessService;

implementation

{$R *.dfm}

uses
  udmDocumentProcess;

procedure ServiceController(CtrlCode: DWord); stdcall;
begin
  DocumentProcessService.Controller(CtrlCode);
end;

function TDocumentProcessService.GetServiceController: TServiceController;
begin
  Result := ServiceController;
end;

procedure TDocumentProcessService.ServiceStart(
  Sender: TService;
  var Started: Boolean);
begin
  Started := False;

  try

    dmDocumentProcess :=
      TdmDocumentProcess.Create(nil);

    dmDocumentProcess.Connect;

    FLogger :=
      TFileLogger.Create(
        'C:\ProgramData\DocumentProcess\DocumentProcess.log');

    FRepository :=
      TDocumentRepository.Create(
        dmDocumentProcess.ConnDocManagement,
        dmDocumentProcess.ConnMPCS);

    FConfig :=
      FRepository.LoadConfiguration;

    FMover :=
      TDocumentMover.Create(
        FConfig);

    FEngine :=
      TDocumentProcessEngine.Create(
        FRepository,
        FMover,
        FLogger,
        FConfig);

    FTimer := TTimer.Create(nil);

    FTimer.Enabled := False;

    if FConfig.ScanIntervalSec > 0 then
      FTimer.Interval := FConfig.ScanIntervalSec * 1000
    else
      FTimer.Interval := 60000;

    FTimer.OnTimer := TimerEvent;

    FLogger.Info(
      'DocumentProcess service started.');

    ProcessNow;

    FTimer.Enabled := True;

    Started := True;

  except
    on E: Exception do
    begin

      if Assigned(FLogger) then
        FLogger.Error(
          'Service startup failed: ' +
          E.Message);

      Started := False;
    end;
  end;
end;

procedure TDocumentProcessService.ServiceStop(
  Sender: TService;
  var Stopped: Boolean);
begin

  try

    if Assigned(FTimer) then
      FTimer.Enabled := False;

    if Assigned(FLogger) then
      FLogger.Info(
        'DocumentProcess service stopping.');

    FreeAndNil(FEngine);
    FreeAndNil(FMover);
    FreeAndNil(FConfig);
    FreeAndNil(FRepository);

    if Assigned(dmDocumentProcess) then
    begin
      dmDocumentProcess.Disconnect;
      FreeAndNil(dmDocumentProcess);
    end;

  finally

    FreeAndNil(FTimer);

    Stopped := True;
  end;
end;

procedure TDocumentProcessService.ServiceExecute(
  Sender: TService);
begin
  while not Terminated do
  begin
    ServiceThread.ProcessRequests(True);
  end;
end;

procedure TDocumentProcessService.TimerEvent(
  Sender: TObject);
begin
  ProcessNow;
end;

procedure TDocumentProcessService.ProcessNow;
begin

  if not Assigned(FEngine) then
    Exit;

  try

    FTimer.Enabled := False;

    FLogger.Info(
      'Processing cycle started.');

    FEngine.ProcessInbox;

    FLogger.Info(
      'Processing cycle completed.');

  except
    on E: Exception do
      FLogger.Error(
        'Processing cycle failed: ' +
        E.Message);
  end;

  FTimer.Enabled := True;
end;

end.
