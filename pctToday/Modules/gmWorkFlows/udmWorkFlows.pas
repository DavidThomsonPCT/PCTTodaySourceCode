unit udmWorkFlows;

interface

uses
  System.SysUtils, System.Classes, cxStyles, cxClasses, System.ImageList,
  Vcl.ImgList, Vcl.Controls, uAppLog, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait,
  FireDAC.Comp.Client;

type
  TdmWorkFlows = class(TDataModule)
    ButtonImageList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styBold: TcxStyle;
    conWorkFlows: TFDConnection;
    styMerge: TcxStyle;
    stySpace: TcxStyle;
    styHeader: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    AppLog: TLogFile;
    FCloseWorkFlowForm: boolean;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
    property CloseWorkFlowForm: boolean read FCloseWorkFlowForm write FCloseWorkFlowForm;
  end;

var
  dmWorkFlows: TdmWorkFlows;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

uses udmGASBinder, StrUtils, ugasBinder;

procedure TdmWorkFlows.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  FCloseWorkFlowForm := False;
  AppLog.msg := 'ENTER dmWorkFlows.DataModuleCreate';
  if AppLog = nil then
    AppLog := TLogFile.Create(nil);

  sSrvr := dmGASBinder.GetAppParamValue('dbSERVER');  // do we have a parameter?
  if UpperCase(sSrvr) <> '' then
  else
  begin
    Self.sServer := dmGASBinder.GetDBServer;
    sSrvr := Self.sServer;
  end;
  SetDBServer(sSrvr);                   // yes so set new value

  AppLog.Msg := '  Server in use: ' + sSrvr;
  AppLog.msg := 'EXIT dmWorkFlows.DataModuleCreate';
end;

procedure TdmWorkFlows.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmWorkFlows.SetDBServer(' + strDBServer + ')';

  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TFDConnection then
    begin
      with TFDConnection(Components[I]) do
      begin
        AppLog.Msg:= '    Changing connection for ' + Name;
        Close;
        Connected := False;
        Applog.Msg:= '      Original ConnectionString = ' + ConnectionString;
        sServer:= Params.Values['Server'];
        Params.Values['Server'] := strDBServer;
        Applog.Msg:= '      New ConnectionString = ' + ConnectionString;
      end;
    end;
  end;
  Self.sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sServer + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT dmWorkFlows.SetDBServer(' + strDBServer + ')';
end;

end.



