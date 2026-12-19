unit uDocumentMover;

interface

uses
  System.SysUtils,
  Winapi.Windows,
  uConfig,
  uDocumentExceptions;

type
  TDocumentMover = class
  private
    FConfig: TDocumentProcessConfig;

    function GetJobRootFolder(
      AJobNum: Integer): string;

  public
    constructor Create(
      AConfig: TDocumentProcessConfig);

    function BuildGreenFolderPath(
      AJobNum: Integer): string;

    function BuildWorkOrderPath(
      AJobNum: Integer): string;

    function BuildCustomAppPath(
      AJobNum: Integer): string;

    function BuildSurveyPath(
      AJobNum: Integer): string;

    function MoveDocument(
      const ASourceFile: string;
      const ADestinationFolder: string): string;

    procedure MoveToErrorFolder(
      const ASourceFile: string);

    class function IsFileInUse(
      const AFileName: string): Boolean; static;
  end;

implementation

uses
  System.IOUtils;

constructor TDocumentMover.Create(
  AConfig: TDocumentProcessConfig);
begin
  inherited Create;

  FConfig := AConfig;
end;

function TDocumentMover.GetJobRootFolder(AJobNum: Integer): string;
var
  JobSubPath: string;
begin
  if Trim(FConfig.JobDocsServerB) = '' then
    raise Exception.Create('JobDocsServer2 is not configured');

  JobSubPath :=
    IntToStr((AJobNum div 1000) * 1000) + PathDelim + IntToStr(AJobNum);

  if (Trim(FConfig.JobDocsServerA) <> '') and
     DirectoryExists(IncludeTrailingPathDelimiter(FConfig.JobDocsServerA) + JobSubPath) then
    Result := IncludeTrailingPathDelimiter(FConfig.JobDocsServerA) + JobSubPath
  else
    Result := IncludeTrailingPathDelimiter(FConfig.JobDocsServerB) + JobSubPath;
end;

class function TDocumentMover.IsFileInUse(
  const AFileName: string): Boolean;
var
  Handle: THandle;
  Err: DWORD;
begin
  // Try to open the file exclusively. If another process has it open,
  // Windows refuses with a sharing or lock violation.
  Handle :=
    CreateFile(
      PChar(AFileName),
      GENERIC_READ or GENERIC_WRITE,
      0,                        // no sharing
      nil,
      OPEN_EXISTING,
      FILE_ATTRIBUTE_NORMAL,
      0);

  if Handle <> INVALID_HANDLE_VALUE then
  begin
    CloseHandle(Handle);
    Exit(False);
  end;

  Err := GetLastError;

  Result :=
    (Err = ERROR_SHARING_VIOLATION) or
    (Err = ERROR_LOCK_VIOLATION);
end;

function TDocumentMover.BuildSurveyPath(AJobNum: Integer): string;
begin
  Result :=
    IncludeTrailingPathDelimiter(
      GetJobRootFolder(AJobNum)) +
    'Customer Surveys';
end;

function TDocumentMover.BuildGreenFolderPath(
  AJobNum: Integer): string;
begin
  Result :=
    IncludeTrailingPathDelimiter(
      GetJobRootFolder(AJobNum)) +
    'Green Folders';
end;

function TDocumentMover.BuildWorkOrderPath(
  AJobNum: Integer): string;
begin
  Result :=
    IncludeTrailingPathDelimiter(
      GetJobRootFolder(AJobNum)) +
    'Work Orders';
end;

function TDocumentMover.BuildCustomAppPath(
  AJobNum: Integer): string;
begin
  Result :=
    IncludeTrailingPathDelimiter(
      GetJobRootFolder(AJobNum)) +
    'Custom Apps';
end;

function TDocumentMover.MoveDocument(
  const ASourceFile: string;
  const ADestinationFolder: string): string;
var
  DestinationFile: string;
begin
  ForceDirectories(ADestinationFolder);

  DestinationFile :=
    IncludeTrailingPathDelimiter(
      ADestinationFolder) +
    ExtractFileName(
      ASourceFile);

  if TFile.Exists(DestinationFile) then
  begin
    if IsFileInUse(DestinationFile) then
      raise EFileInUseException.CreateFmt(
        'Destination file is in use: %s',
        [DestinationFile]);

    try
      TFile.Delete(DestinationFile);
    except
      // Opened between the check and the delete
      on E: Exception do
        if IsFileInUse(DestinationFile) then
          raise EFileInUseException.CreateFmt(
            'Destination file is in use: %s',
            [DestinationFile])
        else
          raise;
    end;
  end;

  TFile.Move(
    ASourceFile,
    DestinationFile);

  Result := DestinationFile;
end;

procedure TDocumentMover.MoveToErrorFolder(
  const ASourceFile: string);
var
  ErrorFolder: string;
  DestinationFile: string;
begin
  ErrorFolder :=
    IncludeTrailingPathDelimiter(
      FConfig.InboxPath) +
    'Error';

  ForceDirectories(
    ErrorFolder);

  DestinationFile :=
    IncludeTrailingPathDelimiter(
      ErrorFolder) +
    ExtractFileName(
      ASourceFile);

  if TFile.Exists(DestinationFile) then
    TFile.Delete(DestinationFile);

  TFile.Move(
    ASourceFile,
    DestinationFile);
end;

end.
