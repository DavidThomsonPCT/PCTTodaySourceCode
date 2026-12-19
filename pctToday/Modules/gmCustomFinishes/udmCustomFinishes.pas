unit udmCustomFinishes;

interface

uses
  SysUtils, Classes, ADODB, cxStyles, ImgList, Controls, DB, cxClasses,
  System.ImageList, frxClass, frxDBSet, frxExportBaseDialog, frxExportPDF,
  uAppLog, frCoreClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Comp.Client, cxImageList,
  cxGraphics;

type
  TdmCustomFinishes = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styBold: TcxStyle;
    dsBuyer: TDataSource;
    qryBuyer: TADOQuery;
    dsOwner: TDataSource;
    qryOwner: TADOQuery;
    dsPCTSales: TDataSource;
    qryPCTSales: TADOQuery;
    dsDesigner: TDataSource;
    qryDesigner: TADOQuery;
    dsContractor: TDataSource;
    qryContractor: TADOQuery;
    styRed: TcxStyle;
    qryCustomFinishes: TADODataSet;
    dsCustomFinishes: TDataSource;
    frxPDFExport1: TfrxPDFExport;
    frxCustomFinishDoorReq: TfrxReport;
    ADOCommand1: TADOCommand;
    frxCustomFinishes: TfrxReport;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    frxDBCustomFinishes: TfrxDBDataset;
    conMPCS: TFDConnection;
    frxDoorSamples: TfrxReport;
    cxImageList1: TcxImageList;
    procedure DataModuleCreate(Sender: TObject);
    procedure frxCustomFinishesBeforePrint(Sender: TfrxReportComponent);
    procedure frxCustomFinishDoorReqBeforePrint(Sender: TfrxReportComponent);


  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
  end;

var
  dmCustomFinishes: TdmCustomFinishes;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ugasBinder;

procedure TdmCustomFinishes.DataModuleCreate(Sender: TObject);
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

procedure TdmCustomFinishes.frxCustomFinishDoorReqBeforePrint(
  Sender: TfrxReportComponent);
begin
  if Sender.Name = 'Picture5' then
  begin
    if FileExists(qryCustomFinishes.FieldByName('SampleFilename').AsString) then
      TfrxPictureView(Sender).Picture.LoadFromFile(qryCustomFinishes.FieldByName('SampleFilename').AsString);
  end;

  if Sender.Name = 'Picture6' then
  begin
    if FileExists(qryCustomFinishes.FieldByName('SignatureFilename').AsString) then
      TfrxPictureView(Sender).Picture.LoadFromFile(qryCustomFinishes.FieldByName('SignatureFilename').AsString);
  end;
end;

procedure TdmCustomFinishes.frxCustomFinishesBeforePrint(
  Sender: TfrxReportComponent);
begin
  if Sender.Name = 'Picture1' then
  begin
    if FileExists(qryCustomFinishes.FieldByName('SignatureFilename').AsString) then
      TfrxPictureView(Sender).Picture.LoadFromFile(qryCustomFinishes.FieldByName('SignatureFilename').AsString);
  end;

  if Sender.Name = 'Picture2' then
  begin
    if FileExists(qryCustomFinishes.FieldByName('SampleFilename').AsString) then
      TfrxPictureView(Sender).Picture.LoadFromFile(qryCustomFinishes.FieldByName('SampleFilename').AsString);
  end;
end;

procedure TdmCustomFinishes.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmCustomFinishes.SetDBServer(' + strDBServer + ')';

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
    end
    else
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
  AppLog.Msg := '  EXIT dmCustomFinishes.SetDBServer(' + strDBServer + ')';
end;

end.

