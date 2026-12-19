unit uPreWalkExtract;

interface

uses
  System.SysUtils, System.Classes, System.StrUtils, uEmailExtractUtils;

type
  TPreWalkEntry = record
    JobNum: string;
    DateOfPreWalkRaw: string;
    DateOfPreWalk: TDateTime;
    DateParsedOK: Boolean;
    PreWalkBy: string;
    IsThisALivedInHouse: string;
    SalePerson: string;
    EmergencyCalls: string;
    Breakers: string;
    AreaClear: string;
    SafetyCones: string;
    HandRails: string;
    RestRooms: string;
    TruckAccess: string;
    BuildingEntrance: string;
    FloorProtection: string;
    TypeFloorProtection: string;
    PlaceCabinets: string;
    InstallToeSkin: string;
    CutDownCabinets: string;
    InstallDays: string;
    InstallerCount: string;
    PlaceGarbage: string;
    ChargeGarbage: string;
    StartTime: string;
    EndMarkerFound: Boolean;
  end;

function ExtractPreWalk(const Body: string): TPreWalkEntry;

implementation

function ExtractPreWalk(const Body: string): TPreWalkEntry;
var
  Lines: TStringList;
  I: Integer;
  Line: string;
begin
  Result := Default(TPreWalkEntry);

  Lines := TStringList.Create;
  try
    Lines.Text := Body;

    for I := 0 to Lines.Count - 1 do
    begin
      Line := Lines[I];

      // Independent 'if's, matching the original TfrmGetPreWalks.ExtractData.
      // The original also has a JobCount variable that's initialized but
      // never incremented or otherwise used - dead code, left out here.
      // Unlike Time Card, a PreWalk email produces exactly one row.

      if ContainsText(Line, 'Job#') then
        Result.JobNum := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Date of Pre-Walk') then
      begin
        Result.DateOfPreWalkRaw := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));
        Result.DateParsedOK := TryParseFormDate(Result.DateOfPreWalkRaw, Result.DateOfPreWalk);
      end;

      // Original skips 2 chars after the colon here (rather than 1) -
      // kept exactly as-is, same pattern as Maintenance's Equipment field.
      if ContainsText(Line, 'Pre-Walk by:') then
        Result.PreWalkBy := Trim(Copy(Line, Pos(':', Line) + 2, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Is This a Lived in House') then
        Result.IsThisALivedInHouse := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Sale Person') then
        Result.SalePerson := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Is There Cell Service For Emergency Calls') then
        Result.EmergencyCalls := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Are the Breakers off in Rooms for Install') then
        Result.Breakers := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Is the Work Area Clear of Person Property that could be Damaged') then
        Result.AreaClear := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Are Safety Cones needed for Delivery') then
        Result.SafetyCones := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Are Hand Rails Installed') then
        Result.HandRails := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Restroom Outhouse on site') then
        Result.RestRooms := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Truck Access/Parking Concerns') then
        Result.TruckAccess := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Where do we Enter the Building') then
        Result.BuildingEntrance := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Floor Protection Needed') then
        Result.FloorProtection := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Type of Floor Protection') then
        Result.TypeFloorProtection := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Place Cabinets in Following') then
        Result.PlaceCabinets := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Install Toe Skin') then
        Result.InstallToeSkin := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Cut Down Cabinets') then
        Result.CutDownCabinets := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'How Many Install Days') then
        Result.InstallDays := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'How Many Installer') then
        Result.InstallerCount := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Where do we Place Garbage') then
        Result.PlaceGarbage := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'PCT Charge for Garbage') then
        Result.ChargeGarbage := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Start Time') then
        Result.StartTime := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'IP Address') then
        Result.EndMarkerFound := True;
    end;
  finally
    Lines.Free;
  end;
end;

end.
