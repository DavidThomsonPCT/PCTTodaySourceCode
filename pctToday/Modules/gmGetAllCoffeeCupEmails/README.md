# gmGetAllCoffeeCupEmails setup

VCL app that reads the `PCT-CoffeeCup` inbox via Microsoft Graph, sorts
messages into a tab per subject, and (once you approve it) writes
extracted data to SQL Server and deletes the source email. Run it
interactively with the buttons, or launch it with `/auto` for a silent,
unattended run (what Task Scheduler will eventually use).

## Project files

- `gmGetAllCoffeeCupEmails.dpr` - project source, handles the interactive vs. `/auto` split
- `uMain.pas` / `uMain.dfm` - the form: subject tabs, log tab, buttons, review grids
- `uGraphMail.pas` - Graph auth/fetch logic, no UI dependency
- `uAppDatabase.pas` - SQL Server config/connection, no UI dependency
- `uEmailExtractUtils.pas` - shared date-parsing helper used by all extraction units
- `uMaintenanceExtract.pas` - Maintenance body parsing
- `uErrorsExtract.pas` - Error body parsing
- `uTimeCardExtract.pas` - Time Card body parsing (one email can yield several rows)
- `uPreWalkExtract.pas` - Pre-Walk body parsing
- `uTemperatureExtract.pas` - Temperature CSV attachment parsing
- `gmGetAllCoffeeCupEmails.ini.sample` - copy to `gmGetAllCoffeeCupEmails.ini` and fill in

Create a new VCL Forms project in RAD Studio 13, then replace/add these
source files in place of the defaults it generates.

## 1. Register the app in Entra ID

1. **Entra admin center** -> App registrations -> New registration.
   Any name (e.g. `gmGetAllCoffeeCupEmails`), single tenant.
2. **Certificates & secrets** -> New client secret. Copy the value
   immediately - it's only shown once. Goes in `gmGetAllCoffeeCupEmails.ini`.
3. **API permissions** -> Add a permission -> Microsoft Graph ->
   **Application permissions** -> `Mail.ReadWrite` (using ReadWrite now
   even though nothing writes yet, so you don't need a second consent
   round when delete gets wired in).
4. **Grant admin consent** for the tenant.
5. Note the **Application (client) ID** and **Directory (tenant) ID**.

Optional but recommended once you're past initial testing: an Exchange
Online Application Access Policy to scope the app to just this mailbox
rather than every mailbox in the tenant - ask me for the PowerShell
commands when you're ready for that.

## 2. Configure

Copy `gmGetAllCoffeeCupEmails.ini.sample` -> `gmGetAllCoffeeCupEmails.ini` next to the
compiled `.exe`, fill in:
- `[AzureAD]` - tenant/client/secret
- `[Mailbox]` - the UPN
- `[Database]` - `Server`/`Database` (currently `PCT-SQLTEST` / `mpcs` -
  **still needs confirming**, see below), `WindowsAuth` or a SQL login,
  `ODBCAdvanced` for the `TrustServerCertificate` setting most internal
  SQL Servers need with modern ODBC drivers, and `DryRun` - leave at `1`
  until you trust the review grids (see below).

**Open question carried over from an earlier session**: a previously-used
ini for this server had `Database=DelphiSource`, but the database was
also confirmed as `mpcs` in conversation. The shipped `.ini.sample` uses
`mpcs` - flag it if that's wrong.

## 3. Try it

- **Test Connection** - acquires a token, shows Connected/Connection
  failed, logs details to the Log tab.
- **Read Emails** - fetches inbox messages 50 at a time, following
  Graph's pagination (`@odata.nextLink`) until the inbox is exhausted or
  a 2,500-message safety cap is hit (50 pages - raise `MAX_PAGES` in
  `DoReadEmails` if a mailbox is genuinely busier than that), sorts each
  into its subject tab (or logs it as unmatched), and logs per-subject
  counts. Messages are left in the inbox either way.
  (Earlier versions only fetched the first 50 messages total and
  silently never saw anything past that once the inbox grew larger -
  fixed now.)
- **Per-subject checkboxes** (below the buttons, one per subject,
  checked by default) - unchecking one means its emails are skipped
  entirely on both Read Emails (left as Unmatched) and Save to Database
  (that subject's save pass is skipped). Useful for running one subject
  at a time - e.g. uncheck everything except Temperature to test just
  that pipeline. Seeded at startup from the `[Subjects]` section of the
  ini; the checkbox is what's actually checked from then on, same
  pattern as `DryRun`.

## 4. Scheduled/silent mode

Task Scheduler action:
- Program: path to `gmGetAllCoffeeCupEmails.exe`
- Arguments: `/auto`
- "Run whether user is logged on or not" - fine here, since auth is
  app-only.
- **Start in**: the folder containing the `.exe`, so the relative `.ini`
  and log paths resolve.

In `/auto` mode the form never appears - it runs Test Connection + Read
Emails back to back, everything goes to the log file (path set in the
ini), and the process exits.

## Review grids

All five subjects have a review grid now: `Maintenance`, `Error`,
`Time Card`, `Pre-Walk`, and `Temperature`. Every matching email gets
parsed and added as one or more rows, with a `Status` column reading
`OK` or a list of what's questionable.

Temperature is structurally different from the other four - its data
lives in CSV attachments, not the body, so reading it makes a second
Graph call per email (`FetchAttachments`) to pull the attachment content.
One upside: the CSV date format is fully known from your code
(`YYYY-MM-DD HH:MM`), so unlike the other four subjects, Temperature's
date parsing isn't a guess - `TryParseCSVFrequency` implements the exact
rearrangement your original code did.

Open items to settle once you've run "Read Emails" against real messages:

- **Date formats** - `TryParseFormDate` (`uEmailExtractUtils.pas`) is
  guessing at a few likely formats for every date field (Maintenance's
  `RequestedDate`, Error's `SubmittedDate`/`SubmittedOn`, Time Card's
  `DateWorked`, Pre-Walk's `DateOfPreWalk`) since we haven't confirmed a
  real value for any of them yet. Check the `...Raw` columns against
  what actually parsed.
- **Time Card's reset gap** - within a single email, `JobHours`,
  `SolidSurfaceHours`, `Comments`, and `PrevailingWageJob` don't get
  cleared between job entries (matches the original code exactly). If a
  second job in the same email doesn't repeat one of those lines, it'll
  show the previous job's value. Worth deciding if that should change.
- **Maintenance's Equipment-line match** - still unverified against a
  real body (flagged a few sessions back, not yet confirmed either way).

## Saving to the database

There's now a **Save to Database and Delete Emails** button alongside
Test Connection and Read Emails. It processes rows currently marked
`Status = OK` in the grids, and only those - anything flagged stays in
the inbox untouched. As the caption says, a successful save also deletes
the source email - there's no longer a "write but don't delete" middle
ground; that's what the `DryRun` switch is for (see below), which gates
the button and the whole operation as one unit rather than the delete
step alone.

For each approved row:
1. Run the insert as a parameterized query inside a transaction.
2. Only if the insert is *confirmed* to have actually happened (see
   below) - commit, then delete the source email via Graph.
3. If the delete fails after a successful DB write, the row is **not**
   removed from the grid - its Status changes to say so, so you don't
   end up with a duplicate import next time the same email gets read.
4. Any DB error rolls back and leaves both the row and the email alone,
   with the error visible in Status and the log.

**Now wired for all five subjects**: `SaveMaintenanceApprovedRows`,
`SaveErrorApprovedRows`, `SaveTimeCardApprovedRows`,
`SavePreWalkApprovedRows`, and `SaveTemperatureApprovedRows`. Each
appends a `@ROWSINSERTED`-style variable and a trailing `SELECT` to the
original SQL so Delphi can confirm a row actually landed rather than
guessing - nothing about the existing insert logic (equipment/badge/
employee lookups, fallbacks) changed.

**Time Card is all-or-nothing per email** (see below); **Temperature is
per-row but per-email delete**: since each reading is an independent
data point rather than part of a linked record set, every `OK` row saves
on its own, but the source email is only deleted once *every* reading
extracted from it - across however many CSV attachments it had - has
been successfully saved. If any reading from that email is still flagged
or failed to save, the email stays put even though some of its readings
already made it into `MfgTemperature`.

**Time Card is the one exception to "per-row"**: since one email can
produce several job rows, all of an email's rows are written in a single
transaction and the email is only deleted once every job in it has
committed. If even one job in the email is flagged, the whole email -
not just that job - is left alone.

One real gap in the original Maintenance SQL is worth knowing about: if
the equipment lookup fails even after the `Misc` fallback, the original
`INSERT` is silently skipped - no error, no way to tell it didn't happen.
The `@ROWSINSERTED` addition surfaces this as a flagged row instead of a
silent no-op. Errors and Pre-Walk's inserts aren't conditionally guarded
in the original SQL, so the same addition there is more about confirming
success and surfacing lookup failures (e.g. a badge number or Employee ID
that didn't resolve) than gating an insert that would happen anyway.

The `StrToFloatDef(..., 0)` gap in Time Card's hours fields is now closed
on the Delphi side: `AddTimeCardRows` flags any hours field that's
non-blank but not a valid number, so it never reaches `Status = OK` and
never gets silently zeroed at save time. A genuinely blank hours field
still binds as `0`, which is expected (not every job touches every
category).

### The `DryRun` switch

**Dry Run (no save/delete)** is the single switch that gates the entire
save+delete operation, for both the interactive button and `/auto` runs -
seeded at startup from `DryRun` in the ini (`[Database]` section,
defaults to `1`/on).

- **Checked (on)**: the **Save to Database and Delete Emails** button is
  disabled on screen, and `DoSaveToDatabase` exits immediately if called
  from `/auto` - a full no-op, nothing written, nothing deleted.
- **Unchecked (off)**: the button is enabled; clicking it (or an `/auto`
  run) writes every approved row to SQL Server *and* deletes its source
  email, together, for each row that saves successfully.

Unlike the ini fields that only take effect at startup, this one also
controls the checkbox itself, so flipping it during a session doesn't
need an ini edit or restart - and it works identically whether triggered
by hand or by `/auto`, since `/auto` has no UI interaction to change it,
so it just runs with whatever the ini set at startup.

Recommended order of operations: leave `DryRun=1` and use Read Emails
only until the grids look right, then set it to `0` (either in the ini
or via the checkbox) and try Save to Database and Delete Emails on a
small batch by hand before trusting `/auto` to run unattended with it off.

## Remaining open items

- **Date formats** - `TryParseFormDate` is still guessing at a few likely
  formats for every date field, since we haven't confirmed a real value
  for most of them. Check the `...Raw` columns against what parsed.
- **Time Card's reset gap** - within a single email, `JobHours`,
  `SolidSurfaceHours`, `Comments`, and `PrevailingWageJob` don't get
  cleared between job entries (matches the original code exactly). If a
  second job in the same email doesn't repeat one of those lines, it'll
  show the previous job's value.
- **Maintenance's Equipment-line match** - still unverified against a
  real body (flagged a few sessions back).
- **Pre-Walk's SQL2** - the job-number-part matching against `PCJobData`
  is a separate periodic batch step in the original design, run after a
  batch of Pre-Walk emails have been imported. Not automated here - ask
  if/when that should be wired in too, and how it should be triggered
  (its own button? part of `/auto`? a separate scheduled task?).
- **Database server/name** - see the open question under Configure above.
- **Temperature: zero/no-CSV attachment emails** - currently just logged
  and left in the inbox untouched (nothing to save, so nothing to
  delete). Confirm that's right, or whether those should actually be
  deleted since there's nothing to process.
- **Temperature: large attachments** - `FetchAttachments` relies on
  Graph returning `contentBytes` inline, which works for typical small
  CSV logs but may not for a genuinely large file (multi-MB). Not
  expected for periodic temperature logs, but flagged in case one ever
  shows up - a missing `contentBytes` is logged rather than silently
  skipped, so it'll be visible if it happens.
- **Temperature: `Mail.ReadWrite`** already covers reading attachments -
  no extra Azure API permission needed for `FetchAttachments`.
