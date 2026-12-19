unit udmManufQuantities;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmManufQuantities = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    ADOCommand1: TADOCommand;
    qryManufJobQuantities: TADOQuery;
    dsManufJobQuantities: TDataSource;
    dsManufTaskQuantities: TDataSource;
    qryManufTaskQuantities: TADOQuery;
    dsTaskValidate: TDataSource;
    qryTaskValidate: TADOQuery;
    dsManufUpdate: TDataSource;
    qryManufUpdate: TADOQuery;
    qryGroupQtyPost: TADOQuery;
    dsGroupQtyPost: TDataSource;
    dsGroupUpdate: TDataSource;
    qryGroupUpdate: TADOQuery;
    qryGroupValidate: TADOQuery;
    dsGroupValidate: TDataSource;
    dsDoors: TDataSource;
    qryDoors: TADOQuery;
    dsManufFinishQuantities: TDataSource;
    qryManufFinishQuantities: TADOQuery;
    cxStyle1: TcxStyle;
    qryManufGroupQuantities: TADOQuery;
    dsManufGroupQuantities: TDataSource;
    qryTaskTypeLookup: TADOQuery;
    dsTaskTypeLookup: TDataSource;
    dsJobInfo: TDataSource;
    qryJobInfo: TADOQuery;
    dsWoodLookup: TDataSource;
    qryWoodLookup: TADOQuery;
    dsFinishTypeLookup: TDataSource;
    qryFinishTypeLookup: TADOQuery;
    dsFinishColorLookup: TDataSource;
    qryFinishColorLookup: TADOQuery;
    qryTaskGroupLookup: TADOQuery;
    dsTaskGroupLookup: TDataSource;
    dsMfgDeptTasksPost: TDataSource;
    qryMfgDeptTasksPost: TADOQuery;
    qryMfgPartLookup: TADOQuery;
    dsMfgPartLookup: TDataSource;
    qryMfgGroupQuantitiesPost: TADOQuery;
    dsMfgGroupQuantitiesPost: TDataSource;
    qryMilling: TADOQuery;
    dsMilling: TDataSource;
    dsMillingForm: TDataSource;
    qryMillingForm: TADOQuery;
    dsMillingFormNew: TDataSource;
    qryMillingFormNew: TADOQuery;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    dsChangeLog: TDataSource;
    qryChangeLog: TADOQuery;
    styGreen: TcxStyle;
    styRed: TcxStyle;
    styYellow: TcxStyle;
    styMonday: TcxStyle;
    styTuesday: TcxStyle;
    styWednesday: TcxStyle;
    styThursday: TcxStyle;
    styFriday: TcxStyle;
    stySaturday: TcxStyle;
    cxStyle4: TcxStyle;
    dsFaceFrameFormNew: TDataSource;
    qryFaceFrameFormNew: TADOQuery;
    qryNailingFormNew: TADOQuery;
    dsNailingFormNew: TDataSource;
    dsFinishPost: TDataSource;
    qryFinishPost: TADOQuery;
    qryCDRFormNew: TADOQuery;
    dsCDRFormNew: TDataSource;
    qryGroupQuantitiesForm: TADOQuery;
    dsGroupQuantitiesForm: TDataSource;
    qryFinalAssemblyFormNEW: TADOQuery;
    dsFinalAssemblyFormNEW: TDataSource;
    dsMoldingForm: TDataSource;
    qryMoldingForm: TADOQuery;
    dsFinishDrawers: TDataSource;
    qryFinishDrawers: TADOQuery;
    qryFinishDrawersForm: TADOQuery;
    dsFinishDrawersForm: TDataSource;
    dsFinishFormNEW: TDataSource;
    qryFinishFormNEW: TADOQuery;
    dsCheckSumReport: TDataSource;
    qryCheckSumReport: TADOQuery;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    dsSearch2: TDataSource;
    qrySearch2: TADOQuery;
    cxStyle5: TcxStyle;
    qryCheckSumJobQty: TADOQuery;
    dsCheckSumJobQty: TDataSource;
    qryCheckSumPercent: TADOQuery;
    dsCheckSumPercent: TDataSource;
    qryMfgEngFormNew: TADOQuery;
    dsMfgEngFormNew: TDataSource;
    qryTaskQty: TADOQuery;
    dsTaskQty: TDataSource;
    dsGroupQty: TDataSource;
    qryGroupQty: TADOQuery;
    dsPanels: TDataSource;
    qryPanels: TADOQuery;
    dsFFMisc: TDataSource;
    qryFFMisc: TADOQuery;
    dsBeadedOpenings: TDataSource;
    qryBeadedOpenings: TADOQuery;
    qryCompanyErrors: TADOQuery;
    dsCompanyErrors: TDataSource;
    dsSheetGoods: TDataSource;
    qrySheetGoods: TADOQuery;
    styBlue: TcxStyle;
    cxStyle6: TcxStyle;
    cxStyle7: TcxStyle;
    cxStyle8: TcxStyle;
    qryTaskSchedule: TADODataSet;
    styBold: TcxStyle;
    dsCustomFinishes: TDataSource;
    qryCustomFinishes: TADOQuery;
    qryCustomFinishDEF: TADOQuery;
    dsCustomFinishDEF: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer, sJobID: String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmManufQuantities: TdmManufQuantities;

implementation

{$R *.dfm}

uses
  udmGASBinder, StrUtils, ugasbinder, ADOInt;

procedure TdmManufQuantities.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER TdmManufQuantities.DataModuleCreate';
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
  AppLog.msg := 'EXIT TdmManufQuantities.DataModuleCreate';
end;


procedure TdmManufQuantities.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER TdmManufQuantities.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT TdmManufQuantities.SetDBServer(' + strDBServer + ')';
end;

end.

