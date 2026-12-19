unit udmSalesDEF;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmSalesDEF = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsGrid: TDataSource;
    qryGrid: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    dsFollowup: TDataSource;
    qryFollowup: TADOQuery;
    tblStatusList: TADOTable;
    dsStatusList: TDataSource;
    qrySiteReady: TADOQuery;
    dsSiteReady: TDataSource;
    dsBidCloseDetail: TDataSource;
    qryBidCloseDetail: TADOQuery;
    dsDates: TDataSource;
    qryDates: TADOQuery;
    qrySearch: TADOQuery;
    dsSearch: TDataSource;
    dsCloseDetail: TDataSource;
    qryCloseDetail: TADOQuery;
    qryContractors: TADOQuery;
    qryCompetitors: TADOQuery;
    dsCompetitors: TDataSource;
    dsContractors: TDataSource;
    dsJobInfo: TDataSource;
    qryJobInfo: TADOQuery;
    tblCompetitors: TADOTable;
    ConnCompetitors: TADOConnection;
    dsTblCompetitors: TDataSource;
    qryContractor: TADOQuery;
    dsContractor: TDataSource;
    qryBuyer: TADOQuery;
    dsBuyer: TDataSource;
    qryOwner: TADOQuery;
    dsOwner: TDataSource;
    qryJobSuper: TADOQuery;
    dsJobSuper: TDataSource;
    qryDesigner: TADOQuery;
    dsDesigner: TDataSource;
    qryCustomerService: TADOQuery;
    dsCustomerService: TDataSource;
    qryOther: TADOQuery;
    dsOther: TDataSource;
    dsMasterHistory: TDataSource;
    qryMasterHistory: TADOQuery;
    dbGasBinder: TADOConnection;
    dsDateUpdates: TDataSource;
    qryDateUpdates: TADOQuery;
    ADOCommand1: TADOCommand;
    dsSearch2: TDataSource;
    qrySearch2: TADOQuery;
    cxStyle1: TcxStyle;
    qryServices: TADOQuery;
    dsServices: TDataSource;
    qryEmailGreen: TADOQuery;
    qryCustomerRep: TADODataSet;
    procedure qryFollowupAfterEdit(DataSet: TDataSet);
    procedure qryFollowupAfterInsert(DataSet: TDataSet);
    procedure qryFollowupAfterPost(DataSet: TDataSet);
    procedure qrySiteReadyAfterInsert(DataSet: TDataSet);
    procedure qrySiteReadyAfterPost(DataSet: TDataSet);
    procedure qryMasterHistoryAfterEdit(DataSet: TDataSet);
    procedure qryMasterHistoryNewRecord(DataSet: TDataSet);
    procedure qryGridAfterOpen(DataSet: TDataSet);
    procedure qryMasterHistoryAfterPost(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    AppLog: TLogFile;
    FCallingApp: String;
    defSiteReady, defMfgStart, defCommittedDelivery, defInstall: TDateTime;
    defDeliveryStatus, defServices: String;
    procedure SetCallingApp(const Value: String);
  public
    { Public declarations }
    dtNewSiteReady, dtOldSiteReady: Tdatetime;
    sServer: String;
    function GetCustomerRepInfo(const aSalesRep: string; var aName, aEmail: string): boolean;
    property CallingApp: String read FCallingApp write SetCallingApp;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmSalesDEF: TdmSalesDEF;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, ufrmSalesDEF, uGasBinder, ufrmSiteReady, ufrmBidDEF;


procedure TdmSalesDEF.DataModuleCreate(Sender: TObject);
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

function TdmSalesDEF.GetCustomerRepInfo(const aSalesRep: string; var aName,
  aEmail: string): boolean;
begin
  Result := False;
  qryCustomerRep.Close;
  qryCustomerRep.Parameters.ParamByName('SalesRep').Value := aSalesRep;
  qryCustomerRep.Open;
  if qryCustomerRep.RecordCount = 1 then
  begin
    aName  := qryCustomerRep.FieldByName('UserName').AsString;
    aEmail := qryCustomerRep.FieldByName('Email').AsString;
    Result := True;
  end;
end;

procedure TdmSalesDEF.qryFollowupAfterEdit(DataSet: TDataSet);
begin
  frmBidDEF.btnPost.Enabled    := True;
  frmBidDEF.btnCancel.Enabled  := True;
end;

procedure TdmSalesDEF.qryFollowupAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['Datelogged']:= Now;
    FieldValues['userlogged']:= gasBinder.UserID; //.Identification.LocalUserName;
    FieldValues['Fielda']:= 'FollowUp';
    FieldValues['JobID']:= frmBidDEF.sJobNumFull;
    FieldValues['ChageFrom']  := frmBidDEF.dtLastChangeDate;
    FieldValues['FollowUpSource']:= 'PCT';
    FieldValues['JobID_New']:= frmBidDEF.sJobID;
    if FCallingApp = 'New Bid Log' then
      FieldByName('ProductType').Value := 'General Bid';
    if (FCallingApp = 'Weekly Sales Forecast') or (FCallingApp = 'Delivery') then
      FieldByName('ProductType').Value := 'Cabinets';
  end;
  qryFollowUPAfterEdit(DataSet);
end;

procedure TdmSalesDEF.qryFollowupAfterPost(DataSet: TDataSet);
begin
  frmBidDEF.dtNewDateOut := Dataset.FieldValues['ChangeTo'];
end;

procedure TdmSalesDEF.qryGridAfterOpen(DataSet: TDataSet);
begin
  defSiteReady := DataSet.FieldByName('Site_Ready_Date').AsDateTime;
  defMfgStart := DataSet.FieldByName('Mfg_Start').AsDateTime;
  defCommittedDelivery := DataSet.FieldByName('Committed_Delivery_Date').AsDateTime;
	defDeliveryStatus := DataSet.FieldByName('Committed_Delivery_Qualifier').AsString;
  defInstall := DataSet.FieldByName('Planned_Install_Date').AsDateTime;
  defServices := DataSet.FieldByName('Services').AsString;
end;

procedure TdmSalesDEF.qryMasterHistoryAfterEdit(DataSet: TDataSet);
begin
  frmSalesDEF.btnPost.Enabled := True;
  frmSalesDEF.btnCancel.Enabled := True;
end;

procedure TdmSalesDEF.qryMasterHistoryAfterPost(DataSet: TDataSet);
begin
  defSiteReady := DataSet.FieldByName('SiteReady').AsDateTime;
  defMfgStart := DataSet.FieldByName('MfgStart').AsDateTime;
  defCommittedDelivery := DataSet.FieldByName('CommittedDelivery').AsDateTime;
  defInstall := DataSet.FieldByName('PlannedInstall').AsDateTime;
	defDeliveryStatus := DataSet.FieldByName('DeliveryStatus').AsString;
  defServices := DataSet.FieldByName('Services').AsString;
end;

procedure TdmSalesDEF.qryMasterHistoryNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('SiteReady').AsDateTime := defSiteReady;
  DataSet.FieldByName('MfgStart').AsDateTime := defMfgStart;
  DataSet.FieldByName('CommittedDelivery').AsDateTime := defCommittedDelivery;
	DataSet.FieldByName('DeliveryStatus').AsString := defDeliveryStatus;
  DataSet.FieldByName('PlannedInstall').AsDateTime := defInstall;
  DataSet.FieldByName('Services').AsString := defServices;

  DataSet.FieldByName('LogInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := gasBinder.UserID;
//
//  if frmSalesDEF.sSiteReady = '' then
//    DataSet.FieldByName('SiteReady').Clear
//  else
//    StrToDate(frmSalesDEF.sSiteReady);
//
//  if frmSalesDEF.sOldMfgStart = '' then
//    DataSet.FieldByName('MfgStart').Clear
//  else
//    StrToDate(frmSalesDEF.sOldMfgStart);
//
//  if frmSalesDEF.sOldDelivery = '' then
//    DataSet.FieldByName('CommittedDelivery').Clear
//  else
//  StrToDate(frmSalesDEF.sOldDelivery);
//
//  if frmSalesDEF.sOldStatus = '' then
//    DataSet.FieldByName('DeliveryStatus').Clear;

  qryMasterHistoryAfterEdit(DataSet);
end;

procedure TdmSalesDEF.qrySiteReadyAfterInsert(DataSet: TDataSet);
begin
  DataSet.Edit;
  DataSet.FieldValues['LogInDate'] := Now;
  DataSet.FieldValues['OldReadyDate']  := frmSalesDEF.dtOldSiteReady;
  DataSet.FieldValues['LoggedInBy'] := gasBinder.UserID;
  DataSet.FieldValues['JobID']      := frmSiteReady.sJobNumFull;
  frmSiteReady.btnPost.Enabled := true;
  DataSet.Open;
end;

procedure TdmSalesDEF.qrySiteReadyAfterPost(DataSet: TDataSet);
begin
  dtNewSiteReady := qrySiteReady.FieldValues['NewReadyDate'];
end;

procedure TdmSalesDEF.SetCallingApp(const Value: String);
begin
  FCallingApp := Value;
end;

procedure TdmSalesDEF.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmSalesDEF.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmSalesDEF.SetDBServer(' + strDBServer + ')';
end;

end.

