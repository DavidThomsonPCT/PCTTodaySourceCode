unit udmDocumentProcess;

interface

uses
  System.SysUtils,
  System.Classes,
  System.IniFiles,

  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.Stan.Error,
  FireDAC.Stan.Def,
  FireDAC.Stan.Pool,
  FireDAC.Stan.Async,
  FireDAC.Stan.ExprFuncs,

  FireDAC.Phys.Intf,
  FireDAC.Phys,
  FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef,

  FireDAC.Comp.Client,
  FireDAC.Comp.DataSet, FireDAC.UI.Intf, FireDAC.VCLUI.Wait,
  FireDAC.Phys.ODBCBase, Data.DB;

type
  TdmDocumentProcess = class(TDataModule)
    conMPCS: TFDConnection;
    FDPhysMSSQLDriverLink1: TFDPhysMSSQLDriverLink;
  private
    procedure LoadConnectionParams;
    procedure ConfigureConnection(AConnection : TFDConnection;
      const ADatabase : string);
  public
    procedure Connect;
    procedure Disconnect;
  end;

var
  dmDocumentProcess : TdmDocumentProcess;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

const
  INI_SECTION = 'MPCS';

procedure TdmDocumentProcess.ConfigureConnection(
  AConnection : TFDConnection;
  const ADatabase : string);
begin
  AConnection.LoginPrompt := False;
  AConnection.Params.Clear;

  //
  // Recommended:
  // Use Windows Authentication
  //
  // Replace with SQL Login only if required.
  //

  AConnection.Params.Add('DriverID=MSSQL');
  AConnection.Params.Add('Server=PCT-SQLTest');
  AConnection.Params.Add('Database=' + ADatabase);
  AConnection.Params.Add('OSAuthent=Yes');
  AConnection.Params.Add('OSAuthent=Yes');
  AConnection.Params.Add('ODBCAdvanced=TrustServerCertificate=yes');
  AConnection.ResourceOptions.SilentMode := True;
  AConnection.UpdateOptions.LockWait := True;
end;

procedure TdmDocumentProcess.Connect;
begin
  if not conMPCS.Connected then
  begin
    LoadConnectionParams;
    conMPCS.Connected := True;
  end;
end;

procedure TdmDocumentProcess.Disconnect;
begin
  if conMPCS.Connected then
    conMPCS.Connected := False;
end;

procedure TdmDocumentProcess.LoadConnectionParams;
var
  IniFileName: string;
  Ini: TMemIniFile;
  Values: TStringList;
begin
  IniFileName := ChangeFileExt(ParamStr(0), '.ini');

  if not FileExists(IniFileName) then
    raise Exception.CreateFmt('Configuration file not found: %s', [IniFileName]);

  Ini := TMemIniFile.Create(IniFileName);
  Values := TStringList.Create;
  try
    Ini.ReadSectionValues(INI_SECTION, Values);

    if Values.Count = 0 then
      raise Exception.CreateFmt('Section [%s] is missing or empty in %s',
        [INI_SECTION, IniFileName]);

    conMPCS.Params.Clear;
    conMPCS.Params.AddStrings(Values);
  finally
    Values.Free;
    Ini.Free;
  end;

  conMPCS.LoginPrompt := False;
  conMPCS.ResourceOptions.SilentMode := True;
  conMPCS.UpdateOptions.LockWait := True;
end;

end.