unit uErrorsExtract;

interface

uses
  System.SysUtils, System.Classes, System.StrUtils, uEmailExtractUtils;

type
  TErrorReport = record
    SubmittedBy: string;
    SubmittedByName: string;
    SubmittedDateRaw: string;
    SubmittedDate: TDateTime;
    SubmittedDateParsedOK: Boolean;
    SubmittedOnRaw: string;
    SubmittedOn: TDateTime;
    SubmittedOnParsedOK: Boolean;
    Department: string;
    EmployeeName: string;
    OtherEmployeeName: string;
    JobNum: string;
    RoomCabinetNumber: string;
    DepartmentError: string;
    SeverityLevel: string;
    Comments: string;
    Attachment1: string;
    Attachment2: string;
    Attachment3: string;
    EndMarkerFound: Boolean;
  end;

function ExtractErrorReport(const Body: string): TErrorReport;

implementation

function ExtractErrorReport(const Body: string): TErrorReport;
var
  Lines: TStringList;
  I: Integer;
  Line: string;
begin
  Result := Default(TErrorReport);

  Lines := TStringList.Create;
  try
    Lines.Text := Body;

    for I := 0 to Lines.Count - 1 do
    begin
      Line := Lines[I];

      // NOTE: matches the original TfrmGetShopErrors.ExtractData exactly -
      // independent 'if's, not an 'else if' chain like Maintenance uses.
      // That means a single line matching more than one label fragment
      // (e.g. the bare word 'Employee' inside a free-text Comments line)
      // could set more than one field from that one line. Kept faithful
      // to the original rather than changed.

      if ContainsText(Line, 'Submitted By:') then
        Result.SubmittedBy := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Submitted By Name:') then
        Result.SubmittedByName := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Select Department:') then
        Result.Department := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Employee') then
        Result.EmployeeName := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Other Enter Name') then
        Result.OtherEmployeeName := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Date:') then
      begin
        Result.SubmittedDateRaw := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));
        Result.SubmittedDateParsedOK := TryParseFormDate(Result.SubmittedDateRaw, Result.SubmittedDate);
      end;

      if ContainsText(Line, 'Job#:') then
        Result.JobNum := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Rm / Cab#:') then
        Result.RoomCabinetNumber := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Error:') then
        Result.DepartmentError := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      // Original strips ALL spaces out of the attachment reference (not
      // just leading/trailing) - kept as-is.
      if ContainsText(Line, 'Picture / pdf 1 ') then
        Result.Attachment1 := StringReplace(
          Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line))), ' ', '', [rfReplaceAll]);

      if ContainsText(Line, 'Picture / pdf 2 ') then
        Result.Attachment2 := StringReplace(
          Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line))), ' ', '', [rfReplaceAll]);

      if ContainsText(Line, 'Picture / pdf 3 ') then
        Result.Attachment3 := StringReplace(
          Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line))), ' ', '', [rfReplaceAll]);

      if ContainsText(Line, 'Comments:') then
        Result.Comments := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Severity') then
        Result.SeverityLevel := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));

      if ContainsText(Line, 'Submitted On:') then
      begin
        Result.SubmittedOnRaw := Trim(Copy(Line, Pos(':', Line) + 1, Length(Line) - Pos(':', Line)));
        Result.SubmittedOnParsedOK := TryParseFormDate(Result.SubmittedOnRaw, Result.SubmittedOn);
      end;

      if ContainsText(Line, 'IP Address') then
        Result.EndMarkerFound := True;
    end;
  finally
    Lines.Free;
  end;
end;

end.
