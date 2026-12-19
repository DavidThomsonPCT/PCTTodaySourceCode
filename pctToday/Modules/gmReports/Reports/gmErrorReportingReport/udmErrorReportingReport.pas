unit udmErrorReportingReport;

interface

uses
  System.SysUtils, System.Classes, cxStyles, cxClasses, System.ImageList,
  Vcl.ImgList, Vcl.Controls, Data.DB, Data.Win.ADODB, uAppLog;

type
  TdmErrorReportingReport = class(TDataModule)
    conMPCS: TADOConnection;
    imgLstButtonGlyphs: TImageList;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    styRequired: TcxStyle;
    styNormal: TcxStyle;
    styInFocus: TcxStyle;
    styHover: TcxStyle;
    cxRed: TcxStyle;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    stySelected: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
  end;

var
  dmErrorReportingReport: TdmErrorReportingReport;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmGASBinder, StrUtils, ugasBinder;

{$R *.dfm}

procedure TdmErrorReportingReport.DataModuleCreate(Sender: TObject);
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

procedure TdmErrorReportingReport.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmApplianceTracking.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmApplianceTracking.SetDBServer(' + strDBServer + ')';
end;

end.

