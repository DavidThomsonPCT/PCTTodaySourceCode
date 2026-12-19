unit dmDocumentProcess;

interface

uses
  System.SysUtils,
  System.Classes,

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
    ConnDocManagement: TFDConnection;
    ConnMPCS: TFDConnection;
    FDPhysMSSQLDriverLink1: TFDPhysMSSQLDriverLink;

  private
    procedure ConfigureConnection(
      AConnection : TFDConnection;
      const ADatabase : string);

  public
    procedure Connect;

    procedure Disconnect;
  end;

var
  DocumentProcessDM : TdmDocumentProcess;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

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

  if not ConnDocManagement.Connected then
  begin
    ConfigureConnection(
      ConnDocManagement,
      'DocManagement');

    ConnDocManagement.Connected := True;
  end;

  if not ConnMPCS.Connected then
  begin
    ConfigureConnection(
      ConnMPCS,
      'MPCS');

    ConnMPCS.Connected := True;
  end;
end;

procedure TdmDocumentProcess.Disconnect;
begin

  if ConnMPCS.Connected then
    ConnMPCS.Connected := False;

  if ConnDocManagement.Connected then
    ConnDocManagement.Connected := False;
end;

end.