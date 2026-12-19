unit udmOptionsPricing;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Comp.Client;

type
  TdmOptionsPricing = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsGrid: TDataSource;
    qryGrid: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    dsCategory: TDataSource;
    qryCategory: TADOQuery;
    dsVendor: TDataSource;
    qryVendor: TADOQuery;
    dsOptionsPricing: TDataSource;
    qryOptionsPricing: TADOQuery;
    dsType: TDataSource;
    qryType: TADOQuery;
    dsWood: TDataSource;
    qryWood: TADOQuery;
    qryWoodMain: TADOQuery;
    dsWoodMain: TDataSource;
    dsFinish: TDataSource;
    qryFinish: TADOQuery;
    qryFinishMain: TADOQuery;
    dsFinishMain: TDataSource;
    styBold: TcxStyle;
    qryManufacturer: TADODataSet;
    qryProductType: TADODataSet;
    dsManufacturer: TDataSource;
    dsProductType: TDataSource;
    qryPrimaryVendor: TADODataSet;
    dsPrimaryVendor: TDataSource;
    qryMaterial: TADODataSet;
    dsMaterial: TDataSource;
    qrySecondaryVendor: TADODataSet;
    dsSecondaryVendor: TDataSource;
    qryProduct: TADODataSet;
    dsProduct: TDataSource;
    qryMaterialClasses: TADOQuery;
    dsMaterialClasses: TDataSource;
    conMPCS: TFDConnection;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryWoodMainAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmOptionsPricing: TdmOptionsPricing;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ufrmOptionsPricingForm, ugasBinder;

procedure TdmOptionsPricing.DataModuleCreate(Sender: TObject);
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

procedure TdmOptionsPricing.qryWoodMainAfterInsert(DataSet: TDataSet);
begin
  frmOptionsPricingForm.btnPost.Enabled := True;
end;

procedure TdmOptionsPricing.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmOptionsPricing.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmOptionsPricing.SetDBServer(' + strDBServer + ')';
end;

end.

