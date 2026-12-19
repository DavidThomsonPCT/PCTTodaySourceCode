unit udmEmployees;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet, cxStyles, cxClasses, System.ImageList, Vcl.ImgList,
  Vcl.Controls, cxImageList, cxGraphics;

type
  TdmEmployees = class(TDataModule)
    conHR: TFDConnection;
    qryDepartments: TFDQuery;
    qryEEOC: TFDQuery;
    qryJobTitles: TFDQuery;
    qryLocations: TFDQuery;
    qryStatus: TFDQuery;
    dsDepartments: TDataSource;
    dsEEOC: TDataSource;
    dsJobTitles: TDataSource;
    dsLocations: TDataSource;
    dsStatus: TDataSource;
    cxImages: TcxImageList;
    pctImages: TcxImageList;
    Styles: TcxStyleRepository;
    styOdd: TcxStyle;
    styBold: TcxStyle;
    styRed: TcxStyle;
    styLime: TcxStyle;
    qryEvalTypes: TFDQuery;
    qryCurrentUser: TFDQuery;
    dsEvalTypes: TDataSource;
    qryEmployees: TFDQuery;
    dsEmployees: TDataSource;
    qryManagersList: TFDQuery;
    dsManagersList: TDataSource;
    qryEEOCJobClass: TFDQuery;
    dsEEOCJobClass: TDataSource;
    qryWorkerCategories: TFDQuery;
    dsWorkerCategories: TDataSource;
    qryMainDepartments: TFDQuery;
    dsMainDepartments: TDataSource;
    styPointsExpired: TcxStyle;
    styOnLeave: TcxStyle;
    qryTermReason: TFDQuery;
    dsTermReason: TDataSource;
    qryDeptEmployees: TFDQuery;
    dsDeptEmployees: TDataSource;
    qryWarningTypes: TFDQuery;
    dsWarningTypes: TDataSource;
    qryPayRate: TFDQuery;
    dsPayRate: TDataSource;
    qryIntermediateDepartments: TFDQuery;
    dsIntermediateDepartments: TDataSource;
    qryRefferedBy: TFDQuery;
    dsRefferedBy: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
    function CurrentUserID(): integer;
  end;

var
  dmEmployees: TdmEmployees;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

uses udmGASBinder, StrUtils, ugasBinder, uAppLog;

function TdmEmployees.CurrentUserID: integer;
begin
  Result := 0;
  qryCurrentUser.Close;
  qryCurrentUser.ParamByName('UserID').AsString := gasBinder.UserID;
  qryCurrentUser.Open;
  if qryCurrentUser.RecordCount = 1 then
    Result := qryCurrentUser.FieldByName('ID').AsInteger;
  qryCurrentUser.Close;
end;

procedure TdmEmployees.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
  I: Integer;
begin
  AppLog.msg := 'ENTER dmEmployees.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmEmployees.DataModuleCreate';
end;

procedure TdmEmployees.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmEmployees.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmEmployees.SetDBServer(' + strDBServer + ')';
end;

end.

