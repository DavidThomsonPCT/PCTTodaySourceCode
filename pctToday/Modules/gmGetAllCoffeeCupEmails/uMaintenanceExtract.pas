unit uMaintenanceExtract;

interface

uses
  System.SysUtils, System.Classes, System.StrUtils, System.DateUtils,
  uEmailExtractUtils;

type
  TMaintenanceRequest = record
    RequestedBy: string;
    Department: string;
    Equipment: string;
    Request: string;
    RequestedDateRaw: string;
    RequestedDate: TDateTime;
    DateParsedOK: Boolean;
    EndMarkerFound: Boolean;   // true once a line containing 'IP Address' is seen
  end;

function MapDepartment(const Raw: string): string;
function ExtractMaintenanceRequest(const Body: string): TMaintenanceRequest;

implementation

function MapDepartment(const Raw: string): string;
begin
  // Mirrors the mapping in the existing TfrmGetMaintenance.ExtractData.
  // NOTE: both 'Line Sanding' and 'Nailing' map to a '05 -' prefix in the
  // original code - kept exactly as-is; flag if that's not intentional.
  if SameText(Raw, 'General') then Result := '00 - General'
  else if SameText(Raw, 'Building') then Result := '01 - Building'
  else if SameText(Raw, 'Milling') then Result := '02 - Milling'
  else if SameText(Raw, 'Face Frame') then Result := '03 - Face Frame'
  else if SameText(Raw, 'Line Sanding') then Result := '05 - Line Sanding'
  else if SameText(Raw, 'Nailing') then Result := '05 - Nailing'
  else if SameText(Raw, 'Custom') then Result := '06 - Custom'
  else if SameText(Raw, 'Finishing') then Result := '07 - Finishing'
  else if SameText(Raw, 'Final Assembly') then Result := '00 - General'
  else if SameText(Raw, 'Moulding') then Result := '09 - Moulding'
  else Result := Raw; // unmapped value - kept raw rather than dropped, so it's visible in the grid
end;

function ExtractMaintenanceRequest(const Body: string): TMaintenanceRequest;
var
  Lines: TStringList;
  I: Integer;
  Line: string;
begin
  Result := Default(TMaintenanceRequest);

  Lines := TStringList.Create;
  try
    Lines.Text := Body;

    for I := 0 to Lines.Count - 1 do
    begin
      Line := Lines[I];

      if ContainsText(Line, 'Submitted By') then
        Result.RequestedBy := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)))

      else if ContainsText(Line, 'Select Department') then
        Result.Department := MapDepartment(
          Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line))))

      // Guarded with Department <> '' so this can't match against an empty
      // string on lines seen before the department has been captured yet.
      else if (Result.Department <> '') and ContainsText(Line, Result.Department) then
        Result.Equipment := Trim(Copy(Line, Pos(':', Line) + 2, Length(Line) - Pos(':', Line)))

      else if ContainsText(Line, 'What Is The Problem') then
        Result.Request := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)))

      else if ContainsText(Line, 'Submitted On') then
      begin
        Result.RequestedDateRaw := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));
        Result.DateParsedOK := TryParseFormDate(Result.RequestedDateRaw, Result.RequestedDate);
      end

      else if ContainsText(Line, 'IP Address') then
        Result.EndMarkerFound := True;
    end;
  finally
    Lines.Free;
  end;
end;

end.
