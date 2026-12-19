unit uTimeCardExtract;

interface

uses
  System.SysUtils, System.Classes, System.StrUtils, System.Generics.Collections,
  uEmailExtractUtils;

type
  TTimeCardEntry = record
    JobSeq: Integer;          // 1-based order this job appeared in within the email
    SubmittedBy: string;
    Employee: string;
    DateWorkedRaw: string;
    DateWorked: TDateTime;
    DateWorkedParsedOK: Boolean;
    JobNum: string;
    JobHours: string;
    InstallHours: string;
    InstallFixHours: string;
    WorkOrderHours: string;
    DeliveryHours: string;
    TouchUpDetailHours: string;
    FieldMeasureHours: string;
    TileFloorHours: string;
    SolidSurfaceHours: string;
    Comments: string;
    PrevailingWageJob: string;
  end;

// One Time Card email can contain several jobs (repeating 'Job#' blocks),
// so this returns an array rather than a single record.
function ExtractTimeCardEntries(const Body: string): TArray<TTimeCardEntry>;

implementation

function ExtractTimeCardEntries(const Body: string): TArray<TTimeCardEntry>;
var
  Lines: TStringList;
  I: Integer;
  Line: string;
  Results: TList<TTimeCardEntry>;
  JobCount: Integer;
  SubmittedBy, Employee, DateWorkedRaw, JobNum, JobHours: string;
  InstallHours, InstallFixHours, WorkOrderHours, DeliveryHours: string;
  TouchUpDetailHours, FieldMeasureHours, TileFloorHours: string;
  SolidSurfaceHours, Comments, PrevailingWageJob: string;

  procedure FlushEntry;
  var
    Entry: TTimeCardEntry;
  begin
    Entry := Default(TTimeCardEntry);
    Entry.JobSeq := JobCount;
    Entry.SubmittedBy := SubmittedBy;
    Entry.Employee := Employee;
    Entry.DateWorkedRaw := DateWorkedRaw;
    Entry.DateWorkedParsedOK := TryParseFormDate(DateWorkedRaw, Entry.DateWorked);
    Entry.JobNum := JobNum;
    Entry.JobHours := JobHours;
    Entry.InstallHours := InstallHours;
    Entry.InstallFixHours := InstallFixHours;
    Entry.WorkOrderHours := WorkOrderHours;
    Entry.DeliveryHours := DeliveryHours;
    Entry.TouchUpDetailHours := TouchUpDetailHours;
    Entry.FieldMeasureHours := FieldMeasureHours;
    Entry.TileFloorHours := TileFloorHours;
    Entry.SolidSurfaceHours := SolidSurfaceHours;
    Entry.Comments := Comments;
    Entry.PrevailingWageJob := PrevailingWageJob;
    Results.Add(Entry);

    // NOTE: mirrors the original TfrmGetTimeCards.ExtractData reset list
    // exactly - only these 7 fields get cleared between jobs in the same
    // email. JobHours, SolidSurfaceHours, Comments and PrevailingWageJob
    // are NOT reset, so if a later job block in the same email omits one
    // of those lines, it silently inherits the previous job's value.
    // Worth deciding whether that's intentional - easy to change.
    InstallHours := '';
    InstallFixHours := '';
    WorkOrderHours := '';
    DeliveryHours := '';
    TouchUpDetailHours := '';
    FieldMeasureHours := '';
    TileFloorHours := '';
  end;

begin
  Results := TList<TTimeCardEntry>.Create;
  try
    JobCount := 0;
    SubmittedBy := ''; Employee := ''; DateWorkedRaw := ''; JobNum := ''; JobHours := '';
    InstallHours := ''; InstallFixHours := ''; WorkOrderHours := ''; DeliveryHours := '';
    TouchUpDetailHours := ''; FieldMeasureHours := ''; TileFloorHours := '';
    SolidSurfaceHours := ''; Comments := ''; PrevailingWageJob := '';

    Lines := TStringList.Create;
    try
      Lines.Text := Body;

      for I := 0 to Lines.Count - 1 do
      begin
        Line := Lines[I];

        // Anchored to the START of the line (a genuine 'Label: value'
        // line), not a substring match anywhere in it. Originally these
        // were plain ContainsText checks matching the original code
        // exactly, but real data surfaced a genuine bug that demanded a
        // fix: a line like 'Job Hours: Install Hours' (the upstream
        // export tool apparently prints a neighboring field's label
        // instead of a value when hours are blank/zero) would satisfy
        // BOTH the 'Job Hours' AND 'Install Hours' ContainsText checks,
        // wrongly setting InstallHours from a line that was never an
        // Install Hours field at all. Anchoring to the line start fixes
        // this at the root: InstallHours now only gets set from a line
        // that's actually labeled Install Hours, so an email with no such
        // line leaves it genuinely blank - which correctly binds as 0 at
        // save time instead of tripping the "not numeric" flag.
        Line := TrimLeft(Line);

        if StartsText('Submitted By', Line) then
          SubmittedBy := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));

        if StartsText('Employee', Line) then
          Employee := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));

        if StartsText('Date worked', Line) then
          DateWorkedRaw := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));

        if StartsText('Job#', Line) then
        begin
          // A new Job# line means a new job block - flush the previous
          // one (if this isn't the first) before starting the next.
          if JobCount > 0 then
            FlushEntry;
          Inc(JobCount);
          JobNum := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));
        end;

        if StartsText('Job Hours', Line) then
          JobHours := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));

        if StartsText('Install Hours', Line) then
          InstallHours := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));

        if StartsText('Install Fix Hours', Line) then
          InstallFixHours := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));

        if StartsText('WorkOrder Hours', Line) then
          WorkOrderHours := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));

        if StartsText('Delivery Hours', Line) then
          DeliveryHours := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));

        if StartsText('Touch Up & Detail Hours', Line) then
          TouchUpDetailHours := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));

        if StartsText('Field Measurement Hours', Line) then
          FieldMeasureHours := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));

        if StartsText('Tile Floor Hours', Line) then
          TileFloorHours := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));

        if StartsText('Solid Surface Hours', Line) then
          SolidSurfaceHours := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));

        if StartsText('Prevailing Wage Job', Line) then
          PrevailingWageJob := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));

        // 'Commets' typo preserved exactly as in the original - looks
        // like it's there to catch a typo in the actual form label.
        if StartsText('Commets', Line) or StartsText('Comments', Line) then
          Comments := Trim(Copy(Lines[I], Pos(':', Lines[I]) + 1, Length(Lines[I]) - Pos(':', Lines[I])));

        if StartsText('IP Address', Line) then
          FlushEntry;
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
