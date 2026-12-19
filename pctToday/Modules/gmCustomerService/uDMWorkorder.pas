unit uDMWorkorder;

interface

uses
  SysUtils, Classes, DB, ADODB, JvComponentBase, JvCreateProcess,
  JvTimer, cxStyles, ImgList, Controls, uAppLog, StrUtils, Forms, cxClasses,
  System.ImageList, System.Variants;

type
  TdmWorkorder = class(TDataModule)
    JvCreateProcess1: TJvCreateProcess;
    ConnDocManagement: TADOConnection;
    tblSvcDefaults: TADOTable;
    dsContractor: TDataSource;
    dbMPCS: TADOConnection;
    qryContractor: TADOQuery;
    dsWorkOrderGrid: TDataSource;
    qryWorkOrderGrid: TADOQuery;
    dsContractorGrid: TDataSource;
    qryContractorGrid: TADOQuery;
    dsWorkOrder: TDataSource;
    qryWorkOrder: TADOQuery;
    dsworkorderparts: TDataSource;
    qryworkorderparts: TADOQuery;
    tblworkorderparts: TADOTable;
    dsErrorLink: TDataSource;
    qryErrorLink: TADOQuery;
    dsContacts: TDataSource;
    qryContacts: TADOQuery;
    dsFollowUp: TDataSource;
    qryFollowup: TADOQuery;
    imgList: TImageList;
    dmSearchErrors: TDataSource;
    qrySearchErrors: TADOQuery;
    tblWorkorder: TADOTable;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    qrySearch3: TADOQuery;
    dsSearch3: TDataSource;
    qrySearch2: TADOQuery;
    dsSearch2: TDataSource;
    ADOCommand1: TADOCommand;
    dsVendors: TDataSource;
    qryVendors: TADOQuery;
    dsPendingWODetail: TDataSource;
    qryPendingWODetail: TADOQuery;
    dsPendingFollowup: TDataSource;
    qryPendingFollowup: TADOQuery;
    dsPONum: TDataSource;
    qryPONum: TADOQuery;
    dsWOReport: TDataSource;
    qryWOReport: TADOQuery;
    qryWorkdays: TADOQuery;
    dsWorkdays: TDataSource;
    tblCities: TADOTable;
    dsCities: TDataSource;
    tblMaterials: TADOTable;
    dsMaterials: TDataSource;
    tblCheckBoxes: TADOTable;
    dsCheckBoxes: TDataSource;
    tblStatusDetail: TADOTable;
    dsStatusDetail: TDataSource;
    tblDoorCompanies: TADOTable;
    dsDoorCompanies: TDataSource;
    tblLeads_Contacts: TADOTable;
    dsLeads_Contacts: TDataSource;
    tblLeads_FollowUP: TADOTable;
    dsLeads_FollowUp: TDataSource;
    qryPCJobData: TADOQuery;
    dsQryPCJobData: TDataSource;
    dbDocManagement: TADOConnection;
    tblDataEntryView: TADOTable;
    dsDataEntryView: TDataSource;
    tblContactTypes: TADOTable;
    dsContactTypes: TDataSource;
    tblUsers: TADOTable;
    dsUsers: TDataSource;
    qryWOFollowUps: TADOQuery;
    dsWOFollowups: TDataSource;
    cxStyleRepository1: TcxStyleRepository;
    styContractor: TcxStyle;
    styJob: TcxStyle;
    cxStyle1: TcxStyle;
    dsChangePart: TDataSource;
    qryChangePart: TADOQuery;
    qryDataEntry2: TADOQuery;
    dsCustomerService: TDataSource;
    qryCustomerService: TADOQuery;
    cxStyle2: TcxStyle;
    dsReinstate: TDataSource;
    qryReinstate: TADOQuery;
    dsJobInfo: TDataSource;
    qryJobInfo: TADOQuery;
    qrySearchGB: TADOQuery;
    dsSearchGB: TDataSource;
    dbGasBinder: TADOConnection;
    dsUpdateFollowups: TDataSource;
    qryUpdateFollowups: TADOQuery;
    qryFinishing: TADOQuery;
    dsFinishing: TDataSource;
    qryFinishingQueue: TADOQuery;
    dsFinishingQueue: TDataSource;
    dsPartsNeeded: TDataSource;
    qryPartsNeeded: TADOQuery;
    dsFinishingEntry: TDataSource;
    qryFinishingEntry: TADOQuery;
    dsWoodSearch: TDataSource;
    qryWoodSearch: TADOQuery;
    dsFinishTypeSearch: TDataSource;
    qryFinishTypeSearch: TADOQuery;
    dsFinishColorSearch: TDataSource;
    qryFinishColorSearch: TADOQuery;
    dsRequests: TDataSource;
    qryRequests: TADOQuery;
    qryShipped: TADOQuery;
    dsShipped: TDataSource;
    qryInitialContact: TADOQuery;
    dsInitialContact: TDataSource;
    dsDoorOrders: TDataSource;
    qryDoorOrders: TADOQuery;
    dsScorecard: TDataSource;
    qryScorecard: TADOQuery;
    cxStyle3: TcxStyle;
    dsScorecardForm: TDataSource;
    qryScorecardForm: TADOQuery;
    cxRed: TcxStyle;
    cxGreen: TcxStyle;
    cxYellow: TcxStyle;
    dsCategory: TDataSource;
    qryCategory: TADOQuery;
    dsRFAreport: TDataSource;
    qryRFAreport: TADOQuery;
    dsWorkOrderBtn: TDataSource;
    qryWorkOrderBtn: TADOQuery;
    spUpdateWOStages: TADOStoredProc;
    dsViewAll: TDataSource;
    qryViewAll: TADOQuery;
    dsWOBarCode: TDataSource;
    qryWOBarCode: TADODataSet;
    qryInstructions: TADOQuery;
    dsInstructions: TDataSource;
    qryJobDocs: TADODataSet;
    styOdd: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sNextPONum, sServer: String;
    procedure SetDBServer(strDBServer: String);
  end;

var
  dmWorkorder: TdmWorkorder;

implementation

uses
  ufrmWorkOrder, uGasBinder, udmGasBinder ;

{$R *.dfm}

procedure TdmWorkorder.DataModuleCreate(Sender: TObject);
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

procedure TdmWorkorder.SetDBServer(strDBServer: String);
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

