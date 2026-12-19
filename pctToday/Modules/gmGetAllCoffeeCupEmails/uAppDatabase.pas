unit uAppDatabase;

interface

uses
  System.SysUtils, System.IniFiles,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.Phys.Intf, FireDAC.DApt, FireDAC.Comp.Client,
  FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.Phys.ODBCBase;

type
  TDatabaseConfig = record
    Server: string;
    Database: string;
    WindowsAuth: Boolean;
    Username: string;
    Password: string;
    // Raw FireDAC ODBCAdvanced pass-through value, e.g.
    // 'TrustServerCertificate=yes' (with the surrounding single quotes -
    // FireDAC's Params list splits on '=' and ';', so a value that
    // contains its own '=' needs to be quoted or it gets misparsed).
    // Read from ini and passed through unmodified rather than rebuilt,
    // so that quoting survives intact.
    ODBCAdvanced: string;
    // The single gate for Save to Database, in both the interactive
    // button and /auto runs. If True, nothing gets written to the
    // database and nothing gets deleted from the mailbox - a full no-op,
    // not just "skip delete". The ini value seeds the on-screen checkbox
    // at startup; from then on the checkbox is what's actually checked
    // (works the same for interactive clicks and /auto runs), and it
    // also disables the Save to Database button while checked.
    DryRun: Boolean;
  end;

function LoadDatabaseConfig(const IniPath: string): TDatabaseConfig;

// Builds the connection object but does not connect - caller decides when
// (see TMainForm.EnsureDBConnection), so a missing/unreachable database
// doesn't break app startup.
function CreateDBConnection(const Config: TDatabaseConfig): TFDConnection;

implementation

function LoadDatabaseConfig(const IniPath: string): TDatabaseConfig;
var
  Ini: TIniFile;
begin
  Ini := TIniFile.Create(IniPath);
  try
    Result.Server           := Ini.ReadString('Database', 'Server', '');
    Result.Database         := Ini.ReadString('Database', 'Database', '');
    Result.WindowsAuth      := Ini.ReadBool('Database', 'WindowsAuth', True);
    Result.Username         := Ini.ReadString('Database', 'Username', '');
    Result.Password         := Ini.ReadString('Database', 'Password', '');
    Result.ODBCAdvanced     := Ini.ReadString('Database', 'ODBCAdvanced', '');
    Result.DryRun           := Ini.ReadBool('Database', 'DryRun', True);
  finally
    Ini.Free;
  end;
end;

function CreateDBConnection(const Config: TDatabaseConfig): TFDConnection;
begin
  Result := TFDConnection.Create(nil);
  Result.DriverName := 'MSSQL';
  Result.Params.Add('Server=' + Config.Server);
  Result.Params.Add('Database=' + Config.Database);
  if Config.WindowsAuth then
    Result.Params.Add('OSAuthent=Yes')
  else
  begin
    Result.Params.Add('User_Name=' + Config.Username);
    Result.Params.Add('Password=' + Config.Password);
  end;
  if Trim(Config.ODBCAdvanced) <> '' then
    Result.Params.Add('ODBCAdvanced=' + Config.ODBCAdvanced);
  Result.LoginPrompt := False;
end;

end.
