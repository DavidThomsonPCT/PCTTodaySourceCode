unit udmCustomerSurveys;

interface

uses
  SysUtils, Classes, ExtCtrls, AppEvnts, DB, ADODB,
  Controls, uAppLog, Forms, Windows, System.ImageList, Vcl.ImgList, cxImageList,
  cxGraphics, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef,
  FireDAC.VCLUI.Wait, FireDAC.Comp.Client, cxStyles, cxClasses,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet;

type
  TdmCustomerSurveys = class(TDataModule)
    ApplicationEvents1: TApplicationEvents;
    tmrGetScannedSurveys: TTimer;
    imgLstSortGlyphs: TcxImageList;
    imgLstButtonGlyphs: TImageList;
    conMPCS: TFDConnection;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    styRed: TcxStyle;
    styGreen: TcxStyle;
    qryJobDocs: TFDQuery;
    procedure tmrGetScannedSurveysTimer(Sender: TObject);
    procedure DataModuleCreate(Sender: TObject);
    procedure ApplicationEvents1Idle(Sender: TObject; var Done: Boolean);
  private
    { Private declarations }
    AppLog: TLogFile;
    bGetSurveys: Boolean;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
    function SurveyDoc(const aJobnum: integer): string;
  end;

var
  dmCustomerSurveys: TdmCustomerSurveys;

implementation


{$R *.dfm}

uses udmGASBinder, StrUtils, ugasBinder, uGetScannedSurveys;

procedure TdmCustomerSurveys.ApplicationEvents1Idle(Sender: TObject;
  var Done: Boolean);
begin
  bGetSurveys:= True;
end;

procedure TdmCustomerSurveys.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmOperations.DataModuleCreate';
  if AppLog = nil then
    AppLog := TLogFile.Create(nil);

  sSrvr := dmGASBinder.GetAppParamValue('dbSERVER');
  if UpperCase(sSrvr) <> '' then
  else
  begin
    Self.sServer := dmGASBinder.GetDBServer;
    sSrvr := Self.sServer;
  end;
  SetDBServer(sSrvr);

  AppLog.Msg := '  Server in use: ' + sSrvr;
  AppLog.msg := 'EXIT dmOperations.DataModuleCreate';
end;

procedure TdmCustomerSurveys.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmCustomerSurveys.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmCustomerSurveys.SetDBServer(' + strDBServer + ')';
end;

function TdmCustomerSurveys.SurveyDoc(const aJobnum: integer): string;
var
  sPath, sServerA, sServerB: String;
begin
  Result := '';

  qryJobDocs.Close;
  qryJobDocs.Open;
  if qryJobDocs.RecordCount = 1 then
  begin
    sServerA := qryJobDocs.FieldByName('JobDocsServer1').AsString;
    sServerB := qryJobDocs.FieldByName('JobDocsServer2').AsString;
  end;

  qryJobDocs.Close;

  sPath := sServerA;
  sPath := sPath + IntToStr((aJobnum div 1000) * 1000);
  sPath := sPath + '\' + IntToStr(aJobNum);
  sPath := sPath + '\Customer Surveys\sur'+IntToStr(aJobNum)+'.pdf';

  if not FileExists(sPath) then
  begin
    sPath := sServerB;
    sPath := sPath + IntToStr((aJobnum div 1000) * 1000);
    sPath := sPath + '\' + IntToStr(aJobNum);
    sPath := sPath + '\Customer Surveys\sur'+IntToStr(aJobNum)+'.pdf';
    if FileExists(sPath) then
      Result := sPath
    else
      Result := '';
  end
  else
    Result := sPath;

end;

procedure TdmCustomerSurveys.tmrGetScannedSurveysTimer(Sender: TObject);
begin
  if bGetSurveys then
  begin
    bGetSurveys:= False;
    GetScannedSurveys;
  end;
end;

end.

