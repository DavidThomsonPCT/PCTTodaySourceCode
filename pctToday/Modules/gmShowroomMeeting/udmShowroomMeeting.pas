unit udmShowroomMeeting;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, System.ImageList, cxClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.Client, FireDAC.Comp.DataSet;

type
  TdmShowroomMeeting = class(TDataModule)
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styBold: TcxStyle;
    imgList: TImageList;
    styFixed: TcxStyle;
    styRequired: TcxStyle;
    styBrentwood: TcxStyle;
    styPleasanton: TcxStyle;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styTile: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styGreen: TcxStyle;
    styYellow: TcxStyle;
    styRed: TcxStyle;
    conMPCS: TFDConnection;
    qryIsAdmin: TFDQuery;
    qryDefaultMeetingType: TFDQuery;
    spGetNextID: TFDStoredProc;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    function IsAdmin(const aUserID:String): Boolean;
    function GetNextID(aTableName: String): Integer;
    procedure SetDBServer(strDBServer: String);
    function DefaultMeetingType(const aUserID: String) : String;
end;

var
  dmShowroomMeeting: TdmShowroomMeeting;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;


procedure TdmShowroomMeeting.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmShowroomMeeting.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmShowroomMeeting.DataModuleCreate';
end;

function TdmShowroomMeeting.DefaultMeetingType(const aUserID: String): String;
begin
  Result := 'Cabinets';
  qryDefaultMeetingType.Close;
  qryDefaultMeetingType.ParamByName('UserID').Value := aUserID;
  qryDefaultMeetingType.Open;
  if qryDefaultMeetingType.RecordCount = 1 then
  begin
    Result := qryDefaultMeetingType.FieldByName('MeetingType').AsString;
  end;
  qryDefaultMeetingType.Close;
end;

function TdmShowroomMeeting.GetNextID(aTableName: String): Integer;
begin
  try
    spGetNextID.ParamByName('@TableName').Value := aTableName;
    spGetNextID.ExecProc;
    Result := spGetNextID.ParamByName('@Return_Value').Value;
  except
    on E: Exception
    do begin
    end;
  end;
end;

function TdmShowroomMeeting.IsAdmin(const aUserID: String): Boolean;
begin
  Result := False;
  qryIsAdmin.Close;
  qryIsAdmin.ParamByName('UserID').Value := aUserID;
  qryIsAdmin.Open;
  if qryIsAdmin.RecordCount = 1 then
    Result := qryIsAdmin.FieldByName('AllowMeetingCancel').AsBoolean;
  qryIsAdmin.Close;
end;

procedure TdmShowroomMeeting.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmShowroomMeeting.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmShowroomMeeting.SetDBServer(' + strDBServer + ')';
end;

end.

