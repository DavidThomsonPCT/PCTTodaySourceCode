unit udmMaintenance;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmMaintenance = class(TDataModule)
    conMPCS: TADOConnection;
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxStyle1: TcxStyle;
    styGreen: TcxStyle;
    styRed: TcxStyle;
    styOrange: TcxStyle;
    updTotalTime: TADOCommand;
    styHigh: TcxStyle;
    styMed: TcxStyle;
    styLow: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryChangeLogAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmMaintenance: TdmMaintenance;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ufrmMaintForm, uGasBinder, ufrmMaintRequestHistory;


procedure TdmMaintenance.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmDataModule.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmDataModule.DataModuleCreate';
end;

procedure TdmMaintenance.qryChangeLogAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['LoggedInDate'] := Now;
    FieldValues['LoggedInBy']   := gasBinder.UserID;
  end;    // with
  frmMaintForm.btnPost.Enabled := True;
  frmMaintForm.btnCancel.Enabled := True;
end;

procedure TdmMaintenance.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmMaintenance.SetDBServer(' + strDBServer + ')';

  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TADOConnection then
    begin
      with TADOConnection(Components[I]) do
      begin
        AppLog.Msg:= '    Changing connection for ' + Name;
        Close;
        Connected := False;
        Applog.Msg:= '      Original ConnectionString = ' + ConnectionString;
        sServer:= gasBinder.ExtractServerName(ConnectionString);
        ConnectionString:= StringReplace(ConnectionString,sServer,strDBServer,[]);
        Applog.Msg:= '      New ConnectionString = ' + ConnectionString;
      end;
    end;
  end;
  Self.sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sServer + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT dmMaintenance.SetDBServer(' + strDBServer + ')';
end;

end.

