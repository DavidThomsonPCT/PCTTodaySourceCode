unit uTemperatureExtract;

interface

uses
  System.SysUtils, System.Classes, System.StrUtils, System.Generics.Collections;

type
  TTemperatureReading = record
    FrequencyRaw: string;
    Frequency: TDateTime;
    FrequencyParsedOK: Boolean;
    Temperature: string;
    Humidity: string;
    Area: string;
  end;

// Derives the Area value from the attachment filename, matching the
// original TfrmGetTemperature.ProcessAttachments exactly - independent
// 'if's in this order (not 'else if'), so if a filename happened to match
// more than one keyword, the last match wins. Faithful to the original,
// which has the same last-match-wins behavior.
function DeriveAreaFromFileName(const FileName: string): string;

function TryParseCSVFrequency(const Raw: string; out DT: TDateTime): Boolean;

// CSVContent is the whole decoded attachment text; FileName is the
// attachment's name (used to derive Area). The first line is treated as
// a header and skipped, matching the original ('Skip First Line').
function ExtractTemperatureReadings(const CSVContent, FileName: string): TArray<TTemperatureReading>;

implementation

function DeriveAreaFromFileName(const FileName: string): string;
begin
  Result := '';
  if ContainsText(FileName, 'Main') then Result := 'Main Shop';
  if ContainsText(FileName, 'Finishing 1') then Result := 'Finishing-1';
  if ContainsText(FileName, 'Finishing 2') then Result := 'Finishing-2';
  if ContainsText(FileName, 'Warehouse') then Result := 'Warehouse';
  if ContainsText(FileName, 'Outside') then Result := 'Outside';
  if ContainsText(FileName, 'Molding') then Result := 'Molding';
end;

function TryParseCSVFrequency(const Raw: string; out DT: TDateTime): Boolean;
var
  Rearranged: string;
  FS: TFormatSettings;
begin
  DT := 0;
  Result := False;
  if Length(Raw) < 16 then Exit;

  // Original CSV format: 'YYYY-MM-DD HH:MM' (position 1-4 year, 6-7
  // month, 9-10 day, 12-16 time), rearranged to US 'MM/DD/YYYY HH:MM' -
  // same Copy() positions as the original ProcessAttachments.
  Rearranged :=
    Copy(Raw, 6, 2) + '/' +
    Copy(Raw, 9, 2) + '/' +
    Copy(Raw, 1, 4) + ' ' +
    Copy(Raw, 12, 5);

  FS := TFormatSettings.Create('en-US');
  Result := TryStrToDateTime(Rearranged, DT, FS);
end;

function ParseTemperatureLine(const Line, Area: string): TTemperatureReading;
var
  Fields: TStringList;
begin
  Result := Default(TTemperatureReading);
  Result.Area := Area;

  Fields := TStringList.Create;
  try
    Fields.StrictDelimiter := True;
    Fields.Delimiter := ',';
    Fields.DelimitedText := Line;

    if Fields.Count >= 1 then
    begin
      Result.FrequencyRaw := Fields[0];
      Result.FrequencyParsedOK := TryParseCSVFrequency(Fields[0], Result.Frequency);
    end;
    if Fields.Count >= 2 then
      Result.Temperature := Fields[1];
    if Fields.Count >= 3 then
      Result.Humidity := Fields[2];
  finally
    Fields.Free;
  end;
end;

function ExtractTemperatureReadings(const CSVContent, FileName: string): TArray<TTemperatureReading>;
var
  Lines: TStringList;
  I: Integer;
  Area: string;
  Results: TList<TTemperatureReading>;
begin
  Area := DeriveAreaFromFileName(FileName);

  Results := TList<TTemperatureReading>.Create;
  try
    Lines := TStringList.Create;
    try
      Lines.Text := CSVContent;

      for I := 1 to Lines.Count - 1 do // 0 is the header line - skipped
      begin
        // Skip stray blank lines (e.g. a trailing newline at EOF) rather
        // than inserting an empty reading for one - the original's
        // repeat/until loop would have inserted a blank record for this,
        // which reads as an unintentional artifact rather than real data.
        if Trim(Lines[I]) = '' then Continue;
        Results.Add(ParseTemperatureLine(Lines[I], Area));
      end;
    finally
      Lines.Free;
    end;

    Result := Results.ToArray;
  finally
    Results.Free;
  end;
end;

end.
