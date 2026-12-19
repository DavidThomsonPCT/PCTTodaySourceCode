unit uLogging;

interface

uses
  System.SysUtils,
  System.Classes;

type
  IDocumentLogger = interface
    ['{562F1481-80C0-447F-BF6F-97F70D84A090}']

    procedure Info(
      const AMsg : string);

    procedure Error(
      const AMsg : string);
  end;

  TFileLogger = class(
    TInterfacedObject,
    IDocumentLogger)
  private
    FLogFile : string;

    procedure WriteEntry(
      const ALevel : string;
      const AMsg   : string);
  public
    constructor Create(
      const ALogFile : string);

    procedure Info(
      const AMsg : string);

    procedure Error(
      const AMsg : string);
  end;

implementation

{ TFileLogger }

constructor TFileLogger.Create(
  const ALogFile : string);
begin
  inherited Create;

  FLogFile := ALogFile;
end;

procedure TFileLogger.Info(
  const AMsg : string);
begin
  WriteEntry(
    'INFO',
    AMsg);
end;

procedure TFileLogger.Error(
  const AMsg : string);
begin
  WriteEntry(
    'ERROR',
    AMsg);
end;

procedure TFileLogger.WriteEntry(
  const ALevel : string;
  const AMsg   : string);
var
  SL : TStringList;
begin

  ForceDirectories(
    ExtractFilePath(FLogFile));

  SL := TStringList.Create;
  try

    if FileExists(FLogFile) then
      SL.LoadFromFile(FLogFile);

    SL.Add(
      Format(
        '[%s] [%s] %s',
        [
          FormatDateTime(
            'yyyy-mm-dd hh:nn:ss',
            Now),
          ALevel,
          AMsg
        ]));

    SL.SaveToFile(FLogFile);

  finally
    SL.Free;
  end;
end;

end.