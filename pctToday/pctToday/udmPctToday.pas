unit udmPctToday;

interface

uses
  Windows, SysUtils, Dialogs, Forms, Classes, Controls, DB,
  udmGasBinder, uAppLog, strUtils, ImgList, System.ImageList,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.UI.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef,
  FireDAC.VCLUI.Wait, FireDAC.Comp.Client, FireDAC.Comp.DataSet, Data.Win.ADODB,
  cxStyles, cxClasses;

type
  TdmPctToday = class(TDataModule)
    dbPctToday: TADOConnection;
    dsDeptApps: TDataSource;
    imgLstButtonGlyphs: TImageList;
    qryDeptApps: TFDQuery;
    conPCTToday: TFDConnection;
    conMPCS: TFDConnection;
    conGasBinder: TFDConnection;
    qryAllowStuff: TFDQuery;
    qryIsProduction: TFDQuery;
    qrySearch: TFDQuery;
    qryGeneral: TFDQuery;
    dbMPCS: TADOConnection;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    styRed: TcxStyle;
    styGreen: TcxStyle;
    styYellow: TcxStyle;
    procedure dbPctTodaySqlConnectError(Sender: TObject);
    procedure DataModuleCreate(Sender: TObject);

  private
    FShowAccounting, FShowAdmin, FShowPDS : boolean;
    FShowIT: boolean;
    FShowHR: boolean;
    FShowArchive: boolean;

    { Private declarations }
  public
    { Public declarations }
    sServer: String;
    function GetAppParamValue(sParam: String) : String;
    function GetUsersSalesInitials: String;
    procedure SetDBServer(strDBServer: String);
    function GetDBServer: String;
    function IsProduction(const aUserID: String): boolean;
    property ShowAccounting: boolean read FShowAccounting write FShowAccounting;
    property ShowAdmin: boolean read FShowAdmin write FShowAdmin;
    property ShowPDS: boolean read FShowPDS write FShowPDS;
    property ShowIT: boolean read FShowIT write FShowIT;
    property ShowHR: boolean read FShowHR write FShowHR;
    property ShowArchive: boolean read FShowArchive write FShowArchive;
  end;

var
  dmPctToday: TdmPctToday;
  sUserID,sAppID: String;
  AppLog: TLogFile;

implementation

uses
  uGasBinder;

{$R *.dfm}

procedure TdmPctToday.DataModuleCreate(Sender: TObject);
var
  sSrvr : string;
begin
  AppLog.msg := 'ENTER dmDataModule.DataModuleCreate';
  if AppLog = nil then AppLog := TLogFile.Create(nil);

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

  dbPctToday.Close;
  dbPctToday.Open;

  dbMPCS.Close;
  dbMPCS.Open;

  FShowAccounting:= False;
  FShowAdmin := False;
  FShowPDS := False;
  FShowIT := False;
  FShowHR := False;
  FShowArchive := False;

  qryAllowStuff.Close;
  qryAllowStuff.ParamByName('UserID').AsString := gasBinder.UserID;
  qryAllowStuff.Open;


  if qryAllowStuff.RecordCount = 1 then
  begin
    FShowAccounting := qryAllowStuff.FieldByName('AllowAccounting').AsBoolean;
    FShowAdmin := qryAllowStuff.FieldByName('AllowAdmin').AsBoolean;
    FShowPDS := qryAllowStuff.FieldByName('AllowPDS').AsBoolean;
    FShowIT :=  qryAllowStuff.FieldByName('AllowHelpdesk').AsBoolean;
    FShowHR :=  qryAllowStuff.FieldByName('AllowHR').AsBoolean;
    FShowArchive :=  qryAllowStuff.FieldByName('AllowArchive').AsBoolean;
  end;
end;

procedure TdmPctToday.dbPctTodaySqlConnectError(Sender: TObject);
var
  uResult: TModalResult;
begin
  AppLog.msg := '  ENTER dmPctToday.ConnectError';
  while True do
  begin
    uResult := MessageBox(0, 'Unable to connect to SQL Server.  The database is not presently available.'+
                     #13+#10+'                          Please try again later.',
                           'gasBinder Security Notice', MB_ICONWARNING or MB_RETRYCANCEL);
    if uResult = mrRetry then
    begin
      EXIT;
    end
    else
    if uResult = mrCancel then
    begin
      MessageDlg('The application cannot access the database.'+#13+#10+''+#13+#10
                 +'           gasBinder is shutting down.',
                 mtInformation, [mbOK], 0);
      AppLog.msg := '  EXIT dmPctToday.ConnectError: Halting Application.';
      Halt(001);
    end;
  end;
  AppLog.msg := '  EXIT dmPctToday.dbPctTodayConnectError';
end;

function TdmPctToday.GetAppParamValue(sParam: String) : String;
var
  i: Integer;
  pName, pValue: String;
begin
  AppLog.msg := '  ENTER dmPctToday.GetAppParamValue(' + sParam + ')';
  Result := '';
  pValue := '*not found*';                   // DEFAULT: param not found

  if dmgasBinder.slAppParamslist.Count > 0  then
  begin
   for i := 0 to dmgasBinder.slAppParamsList.Count - 1 do
   begin    // Iterate
     pName  := Copy(dmgasBinder.slAppParamsList[i], 0, Pos('=', dmgasBinder.slAppParamsList[i])-1);  // extract name
     // if this is the requested parameter
     if UpperCase(pName) = UpperCase(sParam) then
     begin
       pValue := Copy(dmgasBinder.slAppParamsList[i], Pos('=', dmgasBinder.slAppParamsList[i])+1, Length(dmgasBinder.slAppParamsList[i]));
       if Length(pValue) < 1 then    // if the value does not exist
         Result := '*unassigned*'    // assign value *unassigned*
       else
         // extract value
         Result := pValue;
       break;                         // got what we need, exit routine
     end;
   end;    // for
  end; //if

  AppLog.msg := '  EXIT dmPctToday.GetAppParamValue('+sParam + ' = ' + Result + ')';
end;

function TdmPctToday.GetDBServer: String;
begin
//  with dbPctToday do
//  begin
//    sServer:= gasBinder.ExtractServerName(ConnectionString);
//  end;
//
//  if Pos(';', sServer) > 0 then
//    sServer:= LeftStr(sServer, Pos(';', sServer) - 1);
//
  Result := dmgasBinder.sServer;
end;

procedure TdmPctToday.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmPctToday.SetDBServer(' + strDBServer + ')';

  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TADOConnection then
    begin
      with TADOConnection(Components[I]) do
      begin
        AppLog.Msg:= '    ADO Changing connection for ' + Name;
        Close;
        Connected := False;
        Applog.Msg:= '      ADO Original ConnectionString = ' + ConnectionString;
        sServer:= gasBinder.ExtractServerName(ConnectionString);
        ConnectionString:= StringReplace(ConnectionString,sServer,strDBServer,[]);
        Applog.Msg:= '      ADO New ConnectionString = ' + ConnectionString;
      end;
    end
    else
    if Components[I] is TFDConnection then
    begin
      with TFDConnection(Components[I]) do
      begin
        AppLog.Msg:= '    FD Changing connection for ' + Name;
        Close;
        Connected := False;
        Applog.Msg:= '      FD Original ConnectionString = ' + ConnectionString;
        sServer:= Params.Values['Server'];
        Params.Values['Server'] := strDBServer;
        Applog.Msg:= '      FD New ConnectionString = ' + ConnectionString;
      end;
    end;
  end;
  Self.sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sServer + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT dmPctToday.SetDBServer(' + strDBServer + ')';
end;

// retrieve a sales reps initials from UserID
function TdmPctToday.GetUsersSalesInitials: String;
begin
  Result := '';

  with qryGeneral do
  begin
    sql.Clear;
    sql.Add('Select * from SalesReps where UserID = ''' + gasBinder.UserID + '''');
    Open;
    Result := FieldByName('SalesRep').AsString;
    if Result = '' then
    begin
      sql.Clear;
      sql.Add('Select * from SalesReps where DesignEng = ''' + gasBinder.UserID + '''');
      Open;
      Result := FieldByName('SalesRep').AsString;
    end;
    Close;
  end;
end;

function TdmPctToday.IsProduction(const aUserID: String): boolean;
begin
  Result := False;
  qryIsProduction.Close;
  qryIsProduction.ParamByName('UserID').AsString := aUserID;
  qryIsProduction.Open();
  if qryIsProduction.RecordCount > 0 then
    Result := qryIsProduction.FieldByName('ProductionPM').AsBoolean;
  qryIsProduction.Close;
end;

end.
