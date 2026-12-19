unit udmCustomAppsForm;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList, frxClass, frxDBSet,
  frxExportBaseDialog, frxExportPDF, frCoreClasses;

type
  TdmCustomAppsForm = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsGrid: TDataSource;
    qryGrid: TADOQuery;
    qryCustomApp: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    dsCustomApp: TDataSource;
    qrySearch: TADOQuery;
    qryJobInfo: TADOQuery;
    dsJobInfo: TDataSource;
    dsMainCat: TDataSource;
    qryMainCat: TADOQuery;
    qrySubCat: TADOQuery;
    dsSubCat: TDataSource;
    dsStatusReason: TDataSource;
    qryStatusReason: TADOQuery;
    dsStage: TDataSource;
    qryStage: TADOQuery;
    ADOCommand1: TADOCommand;
    qryPartLookup: TADOQuery;
    dsPartLookup: TDataSource;
    qryDoors: TADOQuery;
    dsDoors: TDataSource;
    qryHardware: TADOQuery;
    dsHardware: TDataSource;
    qryFinish: TADOQuery;
    dsFinish: TDataSource;
    dsMaterialLookup: TDataSource;
    qryMaterialLookup: TADOQuery;
    dsDoorStyleLookup: TDataSource;
    qryDoorStyleLookup: TADOQuery;
    dsFinishColor: TDataSource;
    qryFinishColor: TADOQuery;
    dsConstruction: TDataSource;
    qryConstruction: TADOQuery;
    qrySupplier: TADOQuery;
    dsSupplier: TDataSource;
    dbGASBinder: TADOConnection;
    qryGBSearch: TADOQuery;
    dsCustomAppHours: TDataSource;
    qryCustomAppHours: TADOQuery;
    cxStyle1: TcxStyle;
    dsAllowCA: TDataSource;
    qryAllowCA: TADOQuery;
    dsCAChangelog: TDataSource;
    qryCAChangelog: TADOQuery;
    frxPDFExport1: TfrxPDFExport;
    frxDBJobInfo: TfrxDBDataset;
    frxDBCustomApp: TfrxDBDataset;
    frxDBHardware: TfrxDBDataset;
    frxDBFinish: TfrxDBDataset;
    frxDBDoors: TfrxDBDataset;
    frxFinishDoorRequest: TfrxReport;
    frxCustomDoor: TfrxReport;
    frxConstruction: TfrxReport;
    frxFinish: TfrxReport;
    frxHardwareandDecorative: TfrxReport;
    frxCustomAppRequest: TfrxReport;
    frxMaterial: TfrxReport;
    frxAppliancePanelRequest: TfrxReport;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    vSearchValue: Variant;
    sServer: String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmCustomAppsForm: TdmCustomAppsForm;

implementation

{$R *.dfm}

uses
  udmGASBinder, StrUtils, ugasBinder;

procedure TdmCustomAppsForm.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmCustomAppsForm.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmCustomAppsForm.DataModuleCreate';
end;

procedure TdmCustomAppsForm.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmCustomAppsForm..SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmCustomAppsForm..SetDBServer(' + strDBServer + ')';
end;

end.
