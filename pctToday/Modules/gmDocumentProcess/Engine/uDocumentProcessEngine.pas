unit uDocumentProcessEngine;

interface

uses
  System.SysUtils,
  System.Types,
  System.Classes,
  uTypes,
  uConfig,
  uLogging,
  uDocumentParser,
  uDocumentMover,
  uDocumentRepository,
  uDocumentExceptions;

type
  TDocumentProcessEngine = class
  private
    FInUseFiles: TStringList;
    FParser: TDocumentParser;
    FRepository: TDocumentRepository;
    FMover: TDocumentMover;
    FLogger: IDocumentLogger;
    FConfig: TDocumentProcessConfig;

    procedure ProcessGreenFolder(
      var ADocument: TDocumentInfo);

    procedure ProcessWorkOrder(
      var ADocument: TDocumentInfo);

    procedure ProcessCustomApp(
      var ADocument: TDocumentInfo);

    procedure ProcessSurvey(
      var ADocument: TDocumentInfo);

  public
    constructor Create(
      ARepository: TDocumentRepository;
      AMover: TDocumentMover;
      ALogger: IDocumentLogger;
      AConfig: TDocumentProcessConfig);

    destructor Destroy; override;

    procedure ProcessInbox;
  end;

implementation

uses
  System.IOUtils;

const
  PROCESS_SURVEY       = 2;
  PROCESS_GREEN_FOLDER = 3;
  PROCESS_WORKORDER    = 7;
  PROCESS_CUSTOM_APP   = 8;

{ TDocumentProcessEngine }

constructor TDocumentProcessEngine.Create(
  ARepository: TDocumentRepository;
  AMover: TDocumentMover;
  ALogger: IDocumentLogger;
  AConfig: TDocumentProcessConfig);
begin
  inherited Create;

  FInUseFiles := TStringList.Create;
  FInUseFiles.Sorted := True;
  FInUseFiles.Duplicates := dupIgnore;
  FInUseFiles.CaseSensitive := False;

  FRepository := ARepository;
  FMover := AMover;
  FLogger := ALogger;
  FConfig := AConfig;

  FParser := TDocumentParser.Create;
end;

destructor TDocumentProcessEngine.Destroy;
begin
  FParser.Free;
  FInUseFiles.Free;
  inherited;
end;

procedure TDocumentProcessEngine.ProcessInbox;
var
  FileName: string;
  Files: TStringDynArray;
  Doc: TDocumentInfo;
  Idx: Integer;

  procedure LogInUseOnce(
    const AMsg: string);
  begin
    if FInUseFiles.IndexOf(FileName) < 0 then
    begin
      FInUseFiles.Add(FileName);
      FLogger.Info(AMsg);
    end;
  end;

  procedure ForgetInUse;
  begin
    Idx := FInUseFiles.IndexOf(FileName);
    if Idx >= 0 then
      FInUseFiles.Delete(Idx);
  end;

begin
  Files :=
    TDirectory.GetFiles(
      FConfig.InboxPath,
      '*.pdf',
      TSearchOption.soTopDirectoryOnly);

  FLogger.Info(
    Format(
      'Found %d PDF file(s)',
      [Length(Files)]));

  for FileName in Files do
  begin

    // Leave open files in the inbox; retry on the next scan
    if TDocumentMover.IsFileInUse(FileName) then
    begin
      LogInUseOnce(
        'Skipped (in use): ' +
        ExtractFileName(FileName));

      Continue;
    end;

    try

      Doc := FParser.Parse(FileName);

      FLogger.Info(
        Format(
          'Parsed File=%s Type=%d Job=%d Part=%s',
          [
            Doc.FileName,
            Ord(Doc.DocumentType),
            Doc.JobNumber,
            Doc.Part
          ]));

      case Doc.DocumentType of

        dtGreenFolder:
          ProcessGreenFolder(Doc);

        dtWorkOrder:
          ProcessWorkOrder(Doc);

        dtCustomApp:
          ProcessCustomApp(Doc);

        dtSurvey:
          ProcessSurvey(Doc);

      else
        raise Exception.Create(
          'Unknown document type: ' +
          Doc.FileName);
      end;

      ForgetInUse;

    except
      on E: Exception do
      begin

        // Inbox file or existing destination file is open: not an error
        if (E is EFileInUseException) or
           TDocumentMover.IsFileInUse(FileName) then
        begin
          LogInUseOnce(
            Format(
              'Skipped (in use): %s. %s',
              [
                ExtractFileName(FileName),
                E.Message
              ]));

          Continue;
        end;

        ForgetInUse;

        try
          FMover.MoveToErrorFolder(FileName);

          FLogger.Error(
            Format(
              '%s moved to Error folder. %s',
              [
                ExtractFileName(FileName),
                E.Message
              ]));

        except
          on MoveEx: Exception do
            FLogger.Error(
              Format(
                '%s failed: %s. Could not move it to Error folder: %s',
                [
                  ExtractFileName(FileName),
                  E.Message,
                  MoveEx.Message
                ]));
        end;
      end;
    end;
  end;
end;

procedure TDocumentProcessEngine.ProcessGreenFolder(
  var ADocument: TDocumentInfo);
var
  DestinationFile: string;
begin
  ADocument.Destination :=
    FMover.BuildGreenFolderPath(
      ADocument.JobNumber);

  DestinationFile :=
    FMover.MoveDocument(
      ADocument.FullPath,
      ADocument.Destination);

  FRepository.UpdateGreenFolderLink(
    ADocument.JobNumber,
    ADocument.Part,
    DestinationFile);

  FRepository.WriteLog(
    PROCESS_GREEN_FOLDER,
    DestinationFile,
    0,
    0);

  FLogger.Info(
    Format(
      'Green Folder Processed Job=%d Part=%s',
      [
        ADocument.JobNumber,
        ADocument.Part
      ]));
end;

procedure TDocumentProcessEngine.ProcessWorkOrder(
  var ADocument: TDocumentInfo);
var
  DestinationFile: string;
begin
  ADocument.JobNumber :=
    FRepository.GetWorkOrderJobNum(
      ADocument.DocumentID);

  if ADocument.JobNumber = 0 then
    raise Exception.CreateFmt(
      'Work Order %s not found',
      [ADocument.DocumentID]);

  ADocument.Destination :=
    FMover.BuildWorkOrderPath(
      ADocument.JobNumber);

  DestinationFile :=
    FMover.MoveDocument(
      ADocument.FullPath,
      ADocument.Destination);

  FRepository.UpdateWorkOrderLink(
    ADocument.DocumentID,
    DestinationFile);

  FRepository.WriteLog(
    PROCESS_WORKORDER,
    DestinationFile,
    0,
    0);

  FLogger.Info(
    Format(
      'Work Order %s processed for Job %d',
      [
        ADocument.DocumentID,
        ADocument.JobNumber
      ]));
end;

procedure TDocumentProcessEngine.ProcessCustomApp(
  var ADocument: TDocumentInfo);
var
  DestinationFile: string;
begin
  ADocument.JobNumber :=
    FRepository.GetCustomAppJobNum(
      ADocument.DocumentID);

  if ADocument.JobNumber = 0 then
    raise Exception.CreateFmt(
      'Custom App %s not found',
      [ADocument.DocumentID]);

  ADocument.Destination :=
    FMover.BuildCustomAppPath(
      ADocument.JobNumber);

  DestinationFile :=
    FMover.MoveDocument(
      ADocument.FullPath,
      ADocument.Destination);

  FRepository.UpdateCustomAppLink(
    ADocument.DocumentID,
    DestinationFile);

  FRepository.WriteLog(
    PROCESS_CUSTOM_APP,
    DestinationFile,
    0,
    0);

  FLogger.Info(
    Format(
      'Custom App %s processed for Job %d',
      [
        ADocument.DocumentID,
        ADocument.JobNumber
      ]));
end;

procedure TDocumentProcessEngine.ProcessSurvey(
  var ADocument: TDocumentInfo);
var
  DestinationFile: string;
begin
  ADocument.JobNumber :=
    FRepository.GetSurveyJobNum(
      ADocument.DocumentID);

  if ADocument.JobNumber = 0 then
    raise Exception.CreateFmt(
      'Customer Survey %s not found',
      [ADocument.DocumentID]);

  ADocument.Destination :=
    FMover.BuildSurveyPath(
      ADocument.JobNumber);

  DestinationFile :=
    FMover.MoveDocument(
      ADocument.FullPath,
      ADocument.Destination);

  FRepository.UpdateSurveyLink(
    ADocument.JobNumber,
    DestinationFile);

  FRepository.WriteLog(
    PROCESS_SURVEY,
    DestinationFile,
    0,
    0);

  FLogger.Info(
    Format(
      'Customer Survey %s processed for Job %d',
      [
        ADocument.DocumentID,
        ADocument.JobNumber
      ]));

end;

end.
