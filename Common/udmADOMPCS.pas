unit udmADOMPCS;

interface

uses
  SysUtils, Classes, ADODB, DB, uAppLog, ImgList, Controls, System.UITypes,
  Forms, Dialogs;

type
  TdmADOMPCS = class(TDataModule)
    dbMPCS: TADOConnection;
    ADOQueryHoliday: TADOQuery;
    dsBidLog: TDataSource;
    dsSalesLog: TDataSource;
    dsScheduleLog: TDataSource;
    dsDesignLog: TDataSource;
    qryDesignLog: TADOQuery;
    qryScheduleLog: TADOQuery;
    qrySalesLog: TADOQuery;
    qryBidLog: TADOQuery;
    dsEngineeringLog: TDataSource;
    dsApprovalLog: TDataSource;
    dsFinalizedLog: TDataSource;
    dsSummary: TDataSource;
    tblEngineeringLog: TADOTable;
    tblApprovalLog: TADOTable;
    tblFinalizedLog: TADOTable;
    tblSummary: TADOQuery;
    dsSysObjects: TDataSource;
    qrySysObjects: TADOQuery;
    dsUsers: TDataSource;
    tblUsers: TADOTable;
    dsWorkorderView: TDataSource;
    tblWorkorderView: TADOTable;
    dsWorkorder: TDataSource;
    tblWorkorder: TADOTable;
    dsPCJobData: TDataSource;
    tblPCJobData: TADOTable;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    qrySearch1: TADOQuery;
    dsSearch1: TDataSource;
    qrySearch2: TADOQuery;
    dsSearch2: TDataSource;
    qrySearch3: TADOQuery;
    dsSearch3: TDataSource;
    dsDataEntryView: TDataSource;
    tblDataEntryView: TADOTable;
    dsLeads_Contacts: TDataSource;
    tblLeads_Contacts: TADOTable;
    dsChangeLog: TDataSource;
    tblChangeLog: TADOTable;
    dsLeads_FollowUp: TDataSource;
    tblLeads_FollowUP: TADOTable;
    dsContractor: TDataSource;
    tblContractor: TADOTable;
    dsErrorCodes: TDataSource;
    TBLErrorCodes: TADOTable;
    dsDoorCompanies: TDataSource;
    tblDoorCompanies: TADOTable;
    dsWoSubCategory: TDataSource;
    tblWoSubCategory: TADOTable;
    dsCustomTeamLog: TDataSource;
    tblCustomTeamLog: TADOTable;
    dsQryPCJobData: TDataSource;
    dsQryCustomTeamLog: TDataSource;
    dsQryWorkorder: TDataSource;
    qryWorkorder: TADOQuery;
    qryCustomTeamLog: TADOQuery;
    qryPCJobData: TADOQuery;
    dsQryChangeLog: TDataSource;
    qryChangeLog: TADOQuery;
    ADOCommand1: TADOCommand;
    dsPendingWO: TDataSource;
    qryPendingWO: TADOQuery;
    dsPendingWODetail: TDataSource;
    qryPendingWODetail: TADOQuery;
    tblCities: TADOTable;
    dsCities: TDataSource;
    dsMaterials: TDataSource;
    tblMaterials: TADOTable;
    dsCheckBoxes: TDataSource;
    tblCheckBoxes: TADOTable;
    qryDataEntryView: TADOQuery;
    dsQryDataEntryView: TDataSource;
    dsContactTypes: TDataSource;
    tblContactTypes: TADOTable;
    dsSurveyView: TDataSource;
    tblSurveyView: TADOTable;
    dsCustomerSurveys: TDataSource;
    tblCustomerSurveys: TADOTable;
    dsErrorCategories: TDataSource;
    tblErrorCategories: TADOTable;
    dsErrDeptCategory: TDataSource;
    tblErrDeptCategory: TADOTable;
    dsErrDeptCode: TDataSource;
    tblErrDeptCode: TADOTable;
    dsErrorCodeDescriptions: TDataSource;
    tblErrorCodeDescriptions: TADOTable;
    dsErrorCodeView: TDataSource;
    tblErrorCodeView: TADOTable;
    dsErrorCodeLookups: TDataSource;
    tblErrorCodeLookups: TADOTable;
    dbDocManagement: TADOConnection;
    tblSvcDefaults: TADOTable;
    dbCompetitors: TADOConnection;
    tblStates: TADOTable;
    dsStates: TDataSource;
    tblBidCloseDetail: TADOTable;
    dsBidCloseDetail: TDataSource;
    dsQryWorkOrderView: TDataSource;
    qryWorkOrderView: TADOQuery;
    dmSearchErrors: TDataSource;
    qrySearchErrors: TADOQuery;
    tblStatusDetail: TADOTable;
    dsStatusDetail: TDataSource;
    procedure qrySalesLogBeforePost(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure dsContractorStateChange(Sender: TObject);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    function ExtractServerName(const aConnectionString: String): String;
    function  GetAppParamValue(sParam: String): String;
    procedure SetDBServer(strDBServer: String);
  end;

var
  dmADOMPCS: TdmADOMPCS;

implementation

{$R *.dfm}

uses
  StrUtils, udmGASBinder, ugasBinder;

procedure TdmADOMPCS.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmDataModule.DataModuleCreate';
  if AppLog = nil then
    AppLog := TLogFile.Create(nil);

  sSrvr := dmGASBinder.GetAppParamValue('dbSERVER');  // do we have a parameter?
  if UpperCase(sSrvr) <> '' then
    SetDBServer(sSrvr)
  else
    Self.sServer := dmGASBinder.GetDBServer;                   // yes so set new value

  AppLog.Msg := '  Server in use: ' + sSrvr;
  AppLog.msg := 'EXIT dmDataModule.DataModuleCreate';
end;

procedure TdmADOMPCS.dsContractorStateChange(Sender: TObject);
var
  sState: String; //debug
begin
  with Sender as TDataSource do begin
    if State = dsEdit then
      sState:= 'dsEdit'
    else if State = dsInsert then
      sState:= 'dsInsert'
    else if State = dsBrowse then
      sState:= 'dsBrowse'
    else if State = dsInactive then
      sState:= 'dsInactive';
  end;

  MessageDlg('State changed, now ' + sState, mtInformation, [mbOK],0);
end;

function TdmADOMPCS.ExtractServerName(const aConnectionString: String): String;
var
  iB, iE: integer;
  sT: String;
begin
  Result := '';
  iB := Pos('Data Source=',aConnectionString) + 12;
  sT := Copy(aConnectionString,iB,Length(aConnectionString) - iB);
  sT := ReverseString(sT);
  iE := Pos(';',sT);
  Result := Copy(aConnectionString,iB,iE);
end;

function TdmADOMPCS.GetAppParamValue(sParam: String): String;
begin

end;

procedure TdmADOMPCS.qrySalesLogBeforePost(DataSet: TDataSet);
begin
  // handle spaces and convert to nulls before post
  with Dataset do
    if (fieldvalues['bidresult'] = '') or (fieldvalues['bidresult'] = ' ') then begin
      Edit;
      FieldValues['bidresult'] := #0;
    end;
end;

procedure TdmADOMPCS.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmADOMPCS.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmADOMPCS.SetDBServer(' + strDBServer + ')';
end;

end.
