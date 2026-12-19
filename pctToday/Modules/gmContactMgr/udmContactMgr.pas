unit udmContactMgr;

interface

uses
  SysUtils, Classes, DB, ADODB,Forms, strUtils, uAppLog, ImgList, Controls,
  cxStyles, cxClasses, System.ImageList;

type
  TdmContactMgr = class(TDataModule)
    dbMPCS: TADOConnection;
    ADOCommand1: TADOCommand;
    qrySearch: TADOQuery;
    imgLstButtonGlyphs: TImageList;
    qryCustomers: TADOQuery;
    dsCustomers: TDataSource;
    dsStatusDetail: TDataSource;
    qryStatusDetail: TADOQuery;
    dsResults: TDataSource;
    qryResults: TADOQuery;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    qryDuplicates: TADOQuery;
    dsDuplicates: TDataSource;
    dsIncomplete: TDataSource;
    qryIncomplete: TADOQuery;
    dsOrphans: TDataSource;
    qryOrphans: TADOQuery;
    qryMissing: TADOQuery;
    dsMissing: TDataSource;
    dsVerify: TDataSource;
    qryVerify: TADOQuery;
    qryVerifyForm: TADOQuery;
    dsVerifyForm: TDataSource;
    adoCommand: TADOCommand;
    dsProcess: TDataSource;
    qryProcess: TADOQuery;
    dscon: TDataSource;
    qrycon: TADOQuery;
    dscontact: TDataSource;
    qrycontact: TADOQuery;
    qryfollowup: TADOQuery;
    dsfollowup: TDataSource;
    dsmarketing: TDataSource;
    qrymarketing: TADOQuery;
    dsCities: TDataSource;
    qryCities: TADOQuery;
    dsContactHistory: TDataSource;
    qryContactHistory: TADOQuery;
    cxStyle1: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sServer: String;
    slAppParamsList: TStringList;
    function  GetAppParamValue(sParam: String): String;
    procedure SetDBServer(strDBServer: String);        
  end;

var
  dmContactMgr: TdmContactMgr;

implementation
uses ugasBinder, udmGasBinder ;
{$R *.dfm}


procedure TdmContactMgr.DataModuleCreate(Sender: TObject);
var
  sSrvr, sConnectionString: String;
  I: Integer;
begin
  AppLog.msg := 'ENTER dmContactMgr.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmContactMgr.DataModuleCreate';
end;

function TdmContactMgr.GetAppParamValue(sParam: String): String;
var i: Integer;
    pName, pValue: String;
begin
  AppLog.msg := '  ENTER dmGasBinder.GetAppParamValue('+sParam+')';
  Result := '';
  pValue := '*not found*';                   // DEFAULT: param not found

  if slAppParamslist.Count > 0  then begin
   for i := 0 to slAppParamsList.Count - 1 do begin    // Iterate
     pName  := Copy(slAppParamsList[i], 0, Pos('=', slAppParamsList[i])-1);  // extract name
     // if this is the requested parameter
     if UpperCase(pName) = UpperCase(sParam) then begin
       pValue := Copy(slAppParamsList[i], Pos('=', slAppParamsList[i])+1, Length(slAppParamsList[i]));
       if Length(pValue) < 1 then    // if the value does not exist
         Result := '*unassigned*'    // assign value *unassigned*
       else
         // extract value
         Result := pValue;
       break;                         // got what we need, exit routine
     end;
   end;    // for
  end; //if

  AppLog.msg := '  EXIT dmGasBinder.GetAppParamValue('+sParam + ' = ' + Result + ')';
end;

procedure TdmContactMgr.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmSalesEngineering.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmSalesEngineering.SetDBServer(' + strDBServer + ')';
end;

end.

