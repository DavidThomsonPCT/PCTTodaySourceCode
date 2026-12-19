unit uConfig;

interface

uses
  System.SysUtils;

type
  TDocumentProcessConfig = class
  public
    Server: string;
    RootFolder: string;
    InboundFolder: string;
    ServiceServer: string;

    EmailServerName: string;
    EmailServerPort: Integer;

    JobDocsServerA: string;
    JobDocsServerB: string;

    ScanIntervalSec: Integer;

    function RootPath: string;
    function InboxPath: string;
  end;

implementation

function TDocumentProcessConfig.InboxPath: string;
begin
  Result :=
    ExcludeTrailingPathDelimiter(Server) +
    PathDelim +
    ExcludeTrailingPathDelimiter(RootFolder) +
    PathDelim +
    ExcludeTrailingPathDelimiter(InboundFolder);
end;

function TDocumentProcessConfig.RootPath: string;
begin
  Result :=
    ExcludeTrailingPathDelimiter(Server) +
    PathDelim +
    ExcludeTrailingPathDelimiter(RootFolder);
end;

end.
