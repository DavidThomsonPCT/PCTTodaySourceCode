unit udmLeads;

interface

uses
  SysUtils, Classes, DB, ADODB, uAppLog, ImgList,
  Controls, JvDataSource, cxStyles, Dialogs, cxClasses, System.ImageList,
  Datasnap.DBClient, Datasnap.Provider, System.UITypes;

type
  TdmLeads = class(TDataModule)
    dsContractor: TDataSource;
    dsTradePartners: TDataSource;
    dsNewJobLeads: TDataSource;
    dsContractorHistory: TDataSource;
    dsFinalizedSales: TDataSource;
    dsContractorFollowUp: TDataSource;
    dsContacts: TDataSource;
    dsQryContractor: TDataSource;
    dsContactDetail: TDataSource;
    dsContactFollowUp: TDataSource;
    dsJobLeadsFollowUp: TDataSource;
    dsForcast: TDataSource;
    dsCities: TDataSource;
    dsJobFollowUp: TDataSource;
    dsJobInfo: TDataSource;
    dsExtraQry: TDataSource;
    dsExtraQry2: TDataSource;
    dsCompetitors: TDataSource;
    dsStates: TDataSource;
    dsCabinet_Sources: TDataSource;
    dsComment_Options: TDataSource;
    dsComparisons: TDataSource;
    dsTerritories: TDataSource;
    dsTrucks: TDataSource;
    dsComments: TDataSource;
    dsCompAnalytics: TDataSource;
    dsTblCompetitors: TDataSource;
    dsLostJobs: TDataSource;
    dsCustomTeamLog: TDataSource;
    imgLstNavButtons: TImageList;
    dsBusiness_Types: TDataSource;
    dsDataEntryView: TDataSource;
    ConnMPCS: TADOConnection;
    qryExtraQry2: TADOQuery;
    qryExtraQry: TADOQuery;
    tblContractor: TADOTable;
    qryTradePartners: TADOQuery;
    qryNewJobLeads: TADOQuery;
    qryContractorHistory: TADOQuery;
    qryFinalizedSales: TADOQuery;
    qryContractorFollowUp: TADOQuery;
    qryContacts: TADOQuery;
    qryForcast: TADOQuery;
    tblCities: TADOTable;
    qryJobFollowUp: TADOQuery;
    qryJobInfo: TADOQuery;
    qryContractor: TADOQuery;
    qryContactDetail: TADOQuery;
    qryContactFollowUp: TADOQuery;
    qryJobLeadsFollowUp: TADOQuery;
    qryCustomTeamLog: TADOQuery;
    ADOCommand1: TADOCommand;
    ConnCompetitors: TADOConnection;
    tblCompetitors: TADOTable;
    tblStates: TADOTable;
    tblCabinet_Sources: TADOTable;
    tblComment_Options: TADOTable;
    qryCompAnalytics: TADOQuery;
    tblComparisons: TADOTable;
    tblTerritories: TADOTable;
    tblTrucks: TADOTable;
    qryComments: TADOQuery;
    tblBusiness_Types: TADOTable;
    qryCompetitors: TADOQuery;
    qryLostJobs: TADOQuery;
    qryDataEntryView: TADOQuery;
    dsPCJobData: TDataSource;
    qryPCJobData: TADOQuery;
    dsContractorStatus: TDataSource;
    tblContractorStatus: TADOTable;
    dsContSPHistory: TDataSource;
    qryContSPHistory: TADOQuery;
    dsSalesReps: TDataSource;
    tblSalesReps: TADOTable;
    dsContrCreditTermsHist: TDataSource;
    qryContrCreditTermsHist: TADOQuery;
    dstblStatusDetail: TDataSource;
    tblStatusDetail: TADOTable;
    qryContrStatusHist: TADOQuery;
    dsqryContrStatusHist: TDataSource;
    dsMarketingHistory: TDataSource;
    qryMarketingHistory: TADOQuery;
    dsQrySearch: TDataSource;
    qrySearch: TADOQuery;
    dsMarkets: TDataSource;
    tblMarkets: TADOTable;
    dsContractorStatusInfo: TDataSource;
    qryContractorStatusInfo: TADOQuery;
    dstblContractorStatusInfo: TDataSource;
    tblContractorStatusInfo: TADOTable;
    dsPermitHistory: TDataSource;
    qryPermitHistory: TADOQuery;
    ConnPermits: TADOConnection;
    dsProjCoord: TDataSource;
    qryProjCoord: TADOQuery;
    dsProjCoordHistory: TDataSource;
    qryProjCoordHistory: TADOQuery;
    dsReport: TDataSource;
    qryReport: TADOQuery;
    cxStyleRepository1: TcxStyleRepository;
    styOddRowColor: TcxStyle;
    styCalculatedFieldHeader: TcxStyle;
    styFilteredColumnHeader: TcxStyle;
    dsFollowupActions: TDataSource;
    dsLeadCloseReasons: TDataSource;
    qryLeadCloseReasons: TADOQuery;
    dsBidLog: TDataSource;
    qryBidLog: TADOQuery;
    dsBidCloseDetail: TDataSource;
    qryBidCloseDetail: TADOQuery;
    dsCloseDetail: TDataSource;
    qryCloseDetail: TADOQuery;
    qryContractors: TADOQuery;
    qryExtraQry3: TADOQuery;
    dsContacts2: TDataSource;
    qryContacts2: TADOQuery;
    dsFollowUp: TDataSource;
    qryFollowUP: TADOQuery;
    dsBidChangelog: TDataSource;
    qryBidChangelog: TADOQuery;
    adoCommand: TADOCommand;
    dsSiteReady: TDataSource;
    qrySiteReady: TADOQuery;
    tblStatusList: TADOTable;
    dsStatusList: TDataSource;
    dsContractorView: TDataSource;
    qryContractorView: TADOQuery;
    ADOCommand2: TADOCommand;
    ADOCommand3: TADOCommand;
    dsTotalTimeOnBid: TDataSource;
    qryTotalTimeOnBid: TADOQuery;
    dbDocManagement: TADOConnection;
    tblSvcDefaults: TADOTable;
    dsActivities: TDataSource;
    qryActivities: TADOQuery;
    cxStyle1: TcxStyle;
    dsTestBidLog: TDataSource;
    qryTestBidLog: TADOQuery;
    qryBidLog2: TADOQuery;
    dsBidLog2: TDataSource;
    dsContractorGrid: TDataSource;
    qryContractorGrid: TADOQuery;
    dsDateChange: TDataSource;
    qryDateChange: TADOQuery;
    dsContractorStatusDetail: TDataSource;
    qryContractorStatusDetail: TADOQuery;
    SaveDialog1: TSaveDialog;
    dsBuyingProfile: TDataSource;
    qryBuyingProfile: TADOQuery;
    qrySearch2: TADOQuery;
    dsQrySearch2: TDataSource;
    dsGreenFolder: TDataSource;
    qryGreenFolder: TADOQuery;
    dsCompCity: TDataSource;
    qryCompCity: TADOQuery;
    dbGasBinder: TADOConnection;
    dsAllowLeads: TDataSource;
    qryAllowLeads: TADOQuery;
    dsCabinetDelivery: TDataSource;
    qryCabinetDelivery: TADOQuery;
    dsPolicyCL: TDataSource;
    qryPolicyCL: TADOQuery;
    dsMDept: TDataSource;
    qryMDept: TADOQuery;
    dsSDept: TDataSource;
    qrySDept: TADOQuery;
    cxStyle4: TcxStyle;
    cxRedFont: TcxStyle;
    ADOCommandComp: TADOCommand;
    qrySearchComp: TADOQuery;
    qryAcctStatus: TADOQuery;
    dsAcctStatus: TDataSource;
    dsAcctStage: TDataSource;
    qryAcctStage: TADOQuery;
    qryContactLookup: TADOQuery;
    dsContactLookup: TDataSource;
    styBold: TcxStyle;
    qryDesignerView: TADOQuery;
    dsDesignerView: TDataSource;
    qryArchitectView: TADOQuery;
    dsArchitectView: TDataSource;
    qryDocsAvailable: TADODataSet;
    dsDocsAvailable: TDataSource;
    dsApplianceDelivery: TDataSource;
    qryApplianceDelivery: TADOQuery;
    styCabinet: TcxStyle;
    styAppliance: TcxStyle;
    styGreen: TcxStyle;
    styRed: TcxStyle;
    styYellow: TcxStyle;
    dsBidLogCabinetsandAppliances: TDataSource;
    qryBidLogCabinetsandAppliances: TADOQuery;
    qryBusiness: TADODataSet;
    dsBusiness: TDataSource;
    styClosed: TcxStyle;
    styOpen: TcxStyle;
    styGrey: TcxStyle;
    qryContractorLookup: TADOQuery;
    dsContractorLookup: TDataSource;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styTile: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styOrange: TcxStyle;
    styReadOnly: TcxStyle;
    dsCustomerGrid: TDataSource;
    qryCustomerGrid: TADOQuery;
    qryFollowUpActions: TADODataSet;
    styFlooring: TcxStyle;
    qryBuilderInitials: TADODataSet;
//    procedure qryContractorFollowUpSQLBeforePost(DataSet: TDataSet);
    procedure qryContractorFollowUpSQLAfterInsert(DataSet: TDataSet);
    procedure qryContractorFollowUpSQLAfterEdit(DataSet: TDataSet);
    procedure qryContractorSQLAfterInsert(DataSet: TDataSet);
//    procedure qryContractorSQLBeforePost(DataSet: TDataSet);
    procedure qryContactDetailSQLAfterEdit(DataSet: TDataSet);
    procedure qryContactDetailSQLAfterInsert(DataSet: TDataSet);
    procedure qryContactDetailSQLBeforePost(DataSet: TDataSet);
    procedure qryContactFollowUpSQLAfterInsert(DataSet: TDataSet);
    procedure qryContactFollowUpSQLAfterPost(DataSet: TDataSet);
    procedure qryNewJobLeadsSQLAfterEdit(DataSet: TDataSet);
    procedure qryNewJobLeadsSQLBeforePost(DataSet: TDataSet);
    procedure qryJobLeadsFollowUpSQLBeforeInsert(DataSet: TDataSet);
    procedure qryJobLeadsFollowUpSQLAfterInsert(DataSet: TDataSet);
    procedure qryJobLeadsFollowUpSQLBeforePost(DataSet: TDataSet);
    procedure qryContractorHistoryBeforePost(DataSet: TDataSet);
    procedure qryJobFollowUpSQLBeforePost(DataSet: TDataSet);
    procedure qryJobFollowUpSQLAfterInsert(DataSet: TDataSet);
    procedure qryJobFollowUpSQLAfterEdit(DataSet: TDataSet);
    procedure qryJobInfoSQLBeforePost(DataSet: TDataSet);
    procedure qryCompetitorsSQLBeforePost(DataSet: TDataSet);
    procedure qryCommentsSQLAfterInsert(DataSet: TDataSet);
    procedure qryCommentsSQLBeforePost(DataSet: TDataSet);
    procedure dbCompetitorsConnectError(Sender: TObject);
    procedure qryContactFollowUpSQLBeforePost(DataSet: TDataSet);
    procedure qryCustomTeamLogSQLBeforePost(DataSet: TDataSet);
    procedure UpdateError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure PostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure qryCustomTeamLogSQLExecuteError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure qryNewJobLeadsAfterEdit(DataSet: TDataSet);
    procedure qryNewJobLeadsBeforePost(DataSet: TDataSet);
    procedure qryContractorFollowUpAfterEdit(DataSet: TDataSet);
    procedure qryContractorFollowUpAfterInsert(DataSet: TDataSet);
    procedure qryContractorFollowUpBeforePost(DataSet: TDataSet);
    procedure qryForcastAfterInsert(DataSet: TDataSet);
    procedure qryForcastAfterPost(DataSet: TDataSet);
    procedure qryForcastBeforePost(DataSet: TDataSet);
    procedure qryJobFollowUpAfterEdit(DataSet: TDataSet);
    procedure qryJobFollowUpAfterInsert(DataSet: TDataSet);
    procedure qryJobFollowUpBeforePost(DataSet: TDataSet);
    procedure qryContractorAfterInsert(DataSet: TDataSet);
    procedure qryContractorBeforePost(DataSet: TDataSet);
    procedure qryContactDetailAfterEdit(DataSet: TDataSet);
    procedure qryContactFollowUpAfterInsert(DataSet: TDataSet);
    procedure qryContactFollowUpAfterPost(DataSet: TDataSet);
    procedure qryJobLeadsFollowUpAfterEdit(DataSet: TDataSet);
    procedure qryJobLeadsFollowUpAfterInsert(DataSet: TDataSet);
    procedure qryJobLeadsFollowUpBeforeInsert(DataSet: TDataSet);
    procedure qryJobLeadsFollowUpBeforePost(DataSet: TDataSet);
    procedure qryCommentsAfterInsert(DataSet: TDataSet);
    procedure qryCommentsBeforePost(DataSet: TDataSet);
    procedure qryContactFollowUpBeforePost(DataSet: TDataSet);
    procedure qryFollowUPAfterEdit(DataSet: TDataSet);
    procedure qryFollowUPAfterInsert(DataSet: TDataSet);
    procedure qryFollowUPAfterPost(DataSet: TDataSet);
    procedure qryBidChangelogAfterInsert(DataSet: TDataSet);
    procedure qrySiteReadyAfterInsert(DataSet: TDataSet);
    procedure qrySiteReadyAfterPost(DataSet: TDataSet);
    procedure qryPolicyCLAfterInsert(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qryContractorFollowUpBeforeInsert(DataSet: TDataSet);
    procedure qryContractorNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
    FPCTorPDS: String;
    FProductLine: String;
    FCurrentContractor: String;
    FContractorID: integer;
    procedure SetPCTorPDS(const Value: String);
    function ValidWebSite(const aWebSite: String): string;
    procedure SetProductLine(const Value: String);
    procedure SetCurrentContractor(const Value: String);
    procedure SetContractorID(const Value: integer);
    function BuilderInitialsAlreadyExists(const aContractorID: integer; aBuilderInitials: String): boolean;
  public
    { Public declarations }
    RunLog: Boolean;
    sServer: String;
    sOldServer, sServerArray_A, sServerArray_B : String;
    dtNewSiteReady, dtOldSiteReady: Tdatetime;
    procedure SetDBServer(strDBServer: String);
    function GetUsersSalesInitials: String;
    property PCTorPDS: String read FPCTorPDS write SetPCTorPDS;
    property ProductLine: String read FProductLine write SetProductLine;
    property CurrentContractor: String read FCurrentContractor write SetCurrentContractor;
    property ContractorID: integer read FContractorID write SetContractorID;
  end;

var
  dmLeads: TdmLeads;

implementation

{$R *.dfm}

uses
  udmGASBinder, Forms, Windows, uHandleQuotes, ufrmLeadsDataEntry, uGasBinder, Variants,
  ufrmTPDataEntry, ufrmNJLDataEntry,  ufrmForcast,
  StrUtils, ufrmCompetitorDataEntry, ufrmBidChangeLog, ufrmSalesForm, ufrmSiteReadyChangeLog;

procedure TdmLeads.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TdmLeads.SetCurrentContractor(const Value: String);
begin
  FCurrentContractor := Value;
end;

procedure TdmLeads.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmLeads.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmLeads.SetDBServer(' + strDBServer + ')';
end;

procedure TdmLeads.SetPCTorPDS(const Value: String);
begin
  FPCTorPDS := Value;
end;

procedure TdmLeads.SetProductLine(const Value: String);
begin
  FProductLine := Value;
end;

procedure TdmLeads.UpdateError(DataSet: TDataSet; E: EDatabaseError;
  var Action: TDataAction);
var
  sMsg: String;
begin
  AppLog.Msg:= 'ENTER dmLeads.UpdateError';
  sMsg:= ('UPDATE ERROR ' + DataSet.Name + ': Another user has modified and saved  this record'+#13+#10+
                '                            since you opened it. (dmLeads)');
  MessageBox(0, pChar(sMsg), 'Database update error', MB_ICONERROR or MB_OK);
  Action := daAbort;
  DataSet.Cancel;
  AppLog.Msg:= sMsg;
  AppLog.Msg:= 'EXIT dmLeads.UpdateError';
end;


function TdmLeads.ValidWebSite(const aWebSite: String): string;
var
  sWebSite: String;
begin
  Result := aWebSite;
  if Length(Trim(aWebSite)) > 0 then
  begin
    sWebSite := aWebSite;

    if Pos('http://', sWebSite) > 0 then
      sWebSite := StringReplace(sWebSite,'http://','',[]);

    if Pos('https://', sWebSite) > 0 then
      sWebSite := StringReplace(sWebSite,'https://','',[]);

    if not(Copy(Uppercase(sWebSite),1,4) = 'WWW.') then
      sWebSite := 'www.'+sWebSite;

    Result := sWebSite;
  end;
end;

procedure TdmLeads.PostError(DataSet: TDataSet; E: EDatabaseError;
  var Action: TDataAction);
var
  sMsg: String;
begin
  AppLog.msg := 'ENTER dmLeads.PostError';
  sMsg := 'POST ERROR (' + Dataset.Name + '): An error occurred while trying to save a record. (dmLeads)';
  MessageBox(0, pChar(sMsg), 'Database post error', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
  Action := daAbort;
  DataSet.Cancel;
  AppLog.Msg := sMsg;
  AppLog.msg := 'EXIT dmLeads.PostError';
end;

procedure TdmLeads.qryContractorFollowUpSQLAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['EntryDate']:= Now;
    FieldValues['UserName']:= GASBinder.UserID;
    FieldValues['Contractor']:= frmLeadsDataEntry.CurrentContractor;
    FieldValues['ContractorID']:= frmLeadsDataEntry.iContractorID;
  end;
  frmLeadsDataEntry.btnPost.Enabled:= True;
  frmLeadsDataEntry.btnCancel.Enabled:= True;
end;

procedure TdmLeads.qryContractorAfterInsert(DataSet: TDataSet);
begin
  DataSet.FieldValues['State']:= 'CA';
  DataSet.FieldValues['Name']:= frmLeadsDataEntry.edCompanyName.Text;
  frmLeadsDataEntry.btnEditContractor.Enabled:= False;
  frmLeadsDataEntry.btnPost.Enabled:= True;
  frmLeadsDataEntry.btnCancel.Enabled:= True;
end;

procedure TdmLeads.qryContractorBeforePost(DataSet: TDataSet);
var
  I: Integer;
begin
  if DataSet.State in [dsBrowse] then DataSet.Edit;

  DataSet.FieldValues['LastUpdateOn']:= Now;
  DataSet.FieldValues['LastUpdateBy']:= GasBinder.UserID;
  DataSet.FieldByName('Web_Site').AsString := ValidWebSite(DataSet.FieldByName('Web_Site').AsString);

  for I := 0 to DataSet.FieldCount - 1 do
  begin
    if (DataSet.Fields[I].AsString = '') and (not (DataSet.Fields[I].IsNull)) then
      DataSet.Fields[I].Value:= NULL;
  end;

  if Length(DataSet.FieldByName('BuilderInitials').AsString) > 0 then
  begin
    if BuilderInitialsAlreadyExists(DataSet.FieldByName('ID').AsInteger, DataSet.FieldByName('BuilderInitials').AsString) then
    begin
      MessageDlg('Builder Initials already used.'+#13+#10+'Please enter Unique Initials.', mtError, [mbOK], 0);
      Abort;
    end;
  end;
end;

procedure TdmLeads.qryContractorFollowUpAfterEdit(DataSet: TDataSet);
begin
  frmLeadsDataEntry.btnPost.Enabled:= True;
end;

procedure TdmLeads.qryContractorFollowUpAfterInsert(DataSet: TDataSet);
var
  tmpTeam: String;
begin
  frmLeadsDataEntry.btnPost.Enabled:= True;
  tmpTeam := 'Cab';
  if ContainsText(FProductLine,'Appliance') then tmpTeam := 'App';
  if ContainsText(FProductLine,'Solid Surface') then tmpTeam := 'SS';
  if ContainsText(FProductLine,'Flooring') then tmpTeam := 'CF';
  if ContainsText(FProductLine,'Design') then tmpTeam := 'DS';
  if ContainsText(FProductLine,'Window') then tmpTeam := 'WC';
  if ContainsText(FProductLine,'AccountManager') then tmpTeam := 'AM';

  with DataSet do
  begin
    FieldValues['EntryDate']:= Now;
    FieldValues['UserName']:= GASBinder.UserID;
    FieldValues['Contractor']:= FCurrentContractor;
    FieldValues['ContractorID']:= FContractorID;
    FieldValues['FollowUpSource']:= tmpTeam;
    FieldValues['AccountManagerID'] := qryContractor.FieldByName('AccountManagerID').AsInteger;
    FieldValues['ContractorCabSalesRep'] := qryContractor.FieldByName('Sales_Person').AsString;
  end;
end;

procedure TdmLeads.qryContractorFollowUpBeforeInsert(DataSet: TDataSet);
begin
  if qryContractor.FieldByName('ID').AsInteger = 0 then
  begin
    MessageDlg('New Contractors must be saved before FollowUps can be assigned to the Contractor.', mtInformation, [mbOK], 0);
    Abort;
  end;
end;

procedure TdmLeads.qryContractorFollowUpBeforePost(DataSet: TDataSet);
begin
  if not frmLeadsDataEntry.bPostBtnClicked then Abort;

  if Dataset.FieldByName('NextFollowup').IsNull then
  begin
    MessageDlg('The next followup date is required.'+#13+#10
         +'Please enter a date.', mtInformation, [mbOK], 0);
    Abort;
  end;

  if Dataset.FieldByName('ActionTaken').IsNull then
  begin
    MessageDlg('The Contact Method field is required.'+#13+#10
         +'Please choose from the list.', mtInformation, [mbOK], 0);
    Abort;
  end;

  if Dataset.FieldByName('Contact').IsNull then
  begin
    MessageDlg('The Contact field is required.', mtInformation, [mbOK], 0);
    Abort;
  end;

  if Dataset.FieldByName('Comments').IsNull then
  begin
    MessageDlg('The Comments field is required.', mtInformation, [mbOK], 0);
    Abort;
  end;

  if Dataset.FieldByName('PurposeID').IsNull then
  begin
    MessageDlg('The Follow-Up Purpose field is required.'+#13+#10
         +'Please choose from the list.', mtInformation, [mbOK], 0);
    Abort;
 end;
end;

procedure TdmLeads.qryContractorFollowUpSQLAfterEdit(DataSet: TDataSet);
begin
  frmLeadsDataEntry.btnPost.Enabled:= True;
end;

procedure TdmLeads.qryContractorSQLAfterInsert(DataSet: TDataSet);
begin
  frmLeadsDataEntry.btnPost.Enabled:= True;
  DataSet.FieldValues['State']:= 'CA';
  DataSet.FieldValues['Name']:= frmLeadsDataEntry.edCompanyName.Text;
  frmLeadsDataEntry.btnEditContractor.Enabled:= False;
end;

procedure TdmLeads.qryContactDetailAfterEdit(DataSet: TDataSet);
begin
  frmTPDataEntry.btnPost.Enabled   := True;
  frmTPDataEntry.btnCancel.Enabled := True;
end;

procedure TdmLeads.qryContactDetailSQLAfterEdit(DataSet: TDataSet);
begin
  frmTPDataEntry.btnPost.Enabled   := True;
  frmTPDataEntry.btnCancel.Enabled := True;
end;

procedure TdmLeads.qryContactDetailSQLAfterInsert(DataSet: TDataSet);
begin
  with frmTPDataEntry do
  begin
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;

    with DataSet do
    begin
      FieldValues['Contact_Type']:= sContactType;
      FieldValues['Login_Date']:= Now;
      if UpperCase(sContactType) = 'CONTRACTOR' then
      begin
        with qryExtraQry do
        begin
          Close;
          SQL.Clear;
          SQL.Add(
            'SELECT * '+
            'FROM Contractor '+
            'WHERE Name = ''' + HandleQuotes(sCompanyName) + '''');
          Open;
        end;
        FieldValues['Company_Name']:= sCompanyName;
        FieldValues['Street_Number'] := qryExtraQry.FieldByName('Street_Number').AsString;
        FieldValues['Street_Name'] := qryExtraQry.FieldByName('Street_Name').AsString;
        FieldValues['Address2'] := qryExtraQry.FieldByName('Address2').AsString;
        FieldValues['City'] := qryExtraQry.FieldByName('City').AsString;
        FieldValues['Zip'] := qryExtraQry.FieldByName('Zip').AsString;
        FieldValues['State'] := qryExtraQry.FieldByName('State').AsString;
      end else if UpperCase(sContactType) = 'NEW LEAD' then begin
        FieldValues['Lead_Number']:= qryNewJobLeads.FieldValues['Lead_Number'];
      end else if UpperCase(frmTPDataEntry.sContactType) = 'JOB' then begin
        FieldValues['Lead_Number']:= frmTPDataEntry.fJobID;
      end;
    end;
    grdFollowUp.Enabled:= False;
  end;
end;

procedure TdmLeads.qryContactDetailSQLBeforePost(DataSet: TDataSet);
var
  slExcludeFields: TStringList;
begin
  try
    slExcludeFields:= TStringList.Create;
    slExcludeFields.Add('ID');
  finally
    FreeAndNil(slExcludeFields);
  end;
end;

procedure TdmLeads.qryContactFollowUpAfterInsert(DataSet: TDataSet);
begin
  DataSet.FieldValues['EntryDate']:= Now;
  DataSet.FieldValues['UserName']:= GasBinder.UserID;
  DataSet.FieldValues['ContactID']:= qryContactDetail.FieldByName('ID').Value;
  frmTPDataEntry.btnPost.Enabled:= True;
  frmTPDataEntry.btnCancel.Enabled := True;
end;

procedure TdmLeads.qryContactFollowUpAfterPost(DataSet: TDataSet);
begin
  with qryContactDetail do
  begin
    Edit;
    FieldValues['NextFollowUp']:= DataSet.FieldByName('NextFollowUp').AsDateTime;
  end;
end;

procedure TdmLeads.qryContactFollowUpBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldValues['NextFollowup'] = NULL then
  begin
    MessageDlg('Followup date is a required field.'+#13+#10
      +'       Please enter a date.', mtInformation, [mbOK], 0);
    Abort;
  end;
end;

procedure TdmLeads.qryContactFollowUpSQLAfterInsert(DataSet: TDataSet);
begin
  DataSet.FieldValues['EntryDate']:= Now;
  DataSet.FieldValues['UserName']:= GasBinder.UserID;
  DataSet.FieldValues['ContactID']:= qryContactDetail.FieldByName('ID').Value;
  frmTPDataEntry.btnPost.Enabled:= True;
  frmTPDataEntry.btnCancel.Enabled := True;
end;

procedure TdmLeads.qryContactFollowUpSQLAfterPost(DataSet: TDataSet);
begin
  with qryContactDetail do
  begin
    Edit;
    FieldValues['NextFollowUp']:= DataSet.FieldByName('NextFollowUp').AsDateTime;
  end;
end;

procedure TdmLeads.qryNewJobLeadsAfterEdit(DataSet: TDataSet);
begin
  if frmNJLDataEntry <> nil then
  begin
    frmNJLDataEntry.btnPost.Enabled:= True;
  end;
end;

procedure TdmLeads.qryNewJobLeadsBeforePost(DataSet: TDataSet);
begin
  if not frmNJLDataEntry.bPostBtnClicked then Abort;
end;

procedure TdmLeads.qryNewJobLeadsSQLAfterEdit(DataSet: TDataSet);
begin
  if frmNJLDataEntry <> nil then
  begin
    frmNJLDataEntry.btnPost.Enabled:= True;
    frmTPDataEntry.btnCancel.Enabled := True;
  end;
end;

procedure TdmLeads.qryNewJobLeadsSQLBeforePost(DataSet: TDataSet);
var
  slExcludeFields: TStringList;
begin
  if not frmNJLDataEntry.bPostBtnClicked then Abort;
  try
    slExcludeFields:= TStringList.Create;
    slExcludeFields.Add('LEAD_NUMBER');
  finally
    FreeAndNil(slExcludeFields);
  end;
end;

procedure TdmLeads.qryPolicyCLAfterInsert(DataSet: TDataSet);
begin
  DataSet.FieldValues['LoggedInDate']   := Now;
  DataSet.FieldValues['LoggedInBy']     := gasBinder.UserID;
  DataSet.FieldValues['Main_Dept']      := 'Sales';
end;

procedure TdmLeads.qrySiteReadyAfterInsert(DataSet: TDataSet);
begin
  DataSet.Edit;
  DataSet.FieldValues['LogInDate'] := Now;
  DataSet.FieldValues['OldReadyDate']  := dtOldSiteReady;
  DataSet.FieldValues['LoggedInBy'] := gasBinder.UserID;
  DataSet.FieldValues['JobID']      := frmSiteReadyChangeLog.sJobNumFull;
  frmSiteReadyChangeLog.btnPost.Enabled := true;
  DataSet.Open;
end;

procedure TdmLeads.qrySiteReadyAfterPost(DataSet: TDataSet);
begin
  dtNewSiteReady := qrySiteReady.FieldValues['NewReadyDate'];
end;

procedure TdmLeads.qryJobLeadsFollowUpSQLBeforeInsert(DataSet: TDataSet);
begin
  if qryNewJobLeads.State = dsInsert then
  begin
    MessageDlg('Please fill out the ''Company Data'' section and post the new ' +
              'record before entering follow-up information.', mtWarning, [mbOK],0);
    Abort;
  end;
end;

procedure TdmLeads.qryJobLeadsFollowUpAfterEdit(DataSet: TDataSet);
begin
  if frmNJLDataEntry <> nil then
  begin
    frmNJLDataEntry.btnPost.Enabled:= True;
  end;
end;

procedure TdmLeads.qryJobLeadsFollowUpAfterInsert(DataSet: TDataSet);
begin
  qryNewJobLeadsAfterEdit(DataSet);
  with DataSet do
  begin
    FieldValues['Login_Date']:= Now;
    FieldValues['User_Name']:= GASBinder.UserID;
    FieldValues['Lead_Number']:= qryNewJobLeads.FieldValues['Lead_Number'];
  end;
end;

procedure TdmLeads.qryJobLeadsFollowUpBeforeInsert(DataSet: TDataSet);
begin
  if qryNewJobLeads.State = dsInsert then
  begin
    MessageDlg('Please fill out the ''Company Data'' section and post the new ' +
              'record before entering follow-up information.', mtWarning, [mbOK],0);
    Abort;
  end;
end;

procedure TdmLeads.qryJobLeadsFollowUpBeforePost(DataSet: TDataSet);
begin
  if not frmNJLDataEntry.bPostBtnClicked then Abort;

  if DataSet.FieldByName('FollowUp_Date').IsNull then
  begin
    MessageDlg('Please enter a FollowUp Date.', mtError, [mbOK], 0);
    Abort;
  end;

  with qryNewJobLeads do
  begin
    Edit;
    FieldValues['Next_Follow_up']:= DataSet.FieldValues['Followup_Date'];
    Post;
  end;
end;

procedure TdmLeads.qryJobLeadsFollowUpSQLAfterInsert(DataSet: TDataSet);
begin
  qryNewJobLeadsAfterEdit(DataSet);
  with DataSet do
  begin
    FieldValues['Login_Date']:= Now;
    FieldValues['User_Name']:= GASBinder.UserID;
    FieldValues['Lead_Number']:= qryNewJobLeads.FieldValues['Lead_Number'];
  end;
end;

procedure TdmLeads.qryJobLeadsFollowUpSQLBeforePost(DataSet: TDataSet);
var
  slExcludeFields: TStringList;
begin
  if not frmNJLDataEntry.bPostBtnClicked then Abort;

  with qryNewJobLeads do
  begin
    Edit;
    FieldValues['Next_Follow_up']:= DataSet.FieldValues['Followup_Date'];
    Post;
  end;

  try
    slExcludeFields:= TStringList.Create;
    slExcludeFields.Add('ID');
  finally
    FreeAndNil(slExcludeFields);
  end;
end;

procedure TdmLeads.qryContractorHistoryBeforePost(DataSet: TDataSet);
var
  slExcludeFields: TStringList;
begin
  try
    slExcludeFields:= TStringList.Create;
    slExcludeFields.Add('ID');
  finally
    FreeAndNil(slExcludeFields);
  end;
end;

procedure TdmLeads.qryContractorNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LogInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := gasBinder.UserID;
end;

procedure TdmLeads.qryFollowUPAfterEdit(DataSet: TDataSet);
begin
  frmSalesForm.btnPost.Enabled    := True;
  frmSalesForm.btnCancel.Enabled  := True;
end;

procedure TdmLeads.qryFollowUPAfterInsert(DataSet: TDataSet);
begin
  inherited;
  with DataSet do
  begin
    FieldValues['Datelogged']:= Now;
    FieldValues['userlogged']:= gasBinder.UserID;
    FieldValues['Fielda']:= 'FollowUp';
    FieldValues['JobID']:= frmSalesForm.sJobNumFull;
    FieldValues['ChageFrom']  := frmSalesForm.dtLastChangeDate;
  end;
  qryFollowUPAfterEdit(DataSet);
end;


procedure TdmLeads.qryFollowUPAfterPost(DataSet: TDataSet);
begin
  inherited;
  frmSalesForm.dtNewDateOut := Dataset.FieldValues['ChangeTo'];
end;

procedure TdmLeads.qryForcastAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldByName('Contractor').Value     := frmForcast.sContractor;
    FieldByName('last_edit_date').Value := Now;
    FieldByName('last_edit_by').Value   := gasBinder.UserID;
    if frmForcast.grdForcastDBTableView1Start_Date.EditValue = NULL then
      FieldByName('Quarter').Clear
    else
    begin
      FieldByName('Quarter').Value := FrmForcast.GetQuarter(FieldByName('Start_Date').AsDateTime);
      if FieldByName('Quarter').Value = '' then
        FieldByName('Quarter').Clear;
    end;
  end;
end;

procedure TdmLeads.qryForcastAfterPost(DataSet: TDataSet);
begin
  frmForcast.UpdateTotals;
end;

procedure TdmLeads.qryForcastBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsedit) or (DataSet.State = dsInsert) then
  begin
    with qryForcast do
    begin
      if frmForcast.grdForcastDBTableView1Start_Date.EditValue <> NULL then
        FieldValues['Quarter']:= frmForcast.GetQuarter(FieldByName('Start_Date').AsDateTime)
      else
        FieldByName('Quarter').Clear;
    end;
  end;
end;



procedure TdmLeads.qryJobFollowUpSQLBeforePost(DataSet: TDataSet);
var
  slExcludeFields: TStringList;
begin
  if not frmSalesForm.bPostBtnClicked then Abort;

  try
    slExcludeFields:= TStringList.Create;
    slExcludeFields.Add('ID');
  finally
    FreeAndNil(slExcludeFields);
  end;
end;

procedure TdmLeads.qryJobFollowUpSQLAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['Datelogged']:= Now;
    FieldValues['userlogged']:= GASBinder.UserID;
    FieldValues['Fielda']:= 'FollowUp';
    FieldValues['JobID']:= frmSalesForm.sJobNumFull;
  end;
  frmSalesForm.btnPost.Enabled:= True;
end;

procedure TdmLeads.qryJobFollowUpAfterEdit(DataSet: TDataSet);
begin
  frmSalesForm.btnPost.Enabled:= True;
end;

procedure TdmLeads.qryJobFollowUpAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['Datelogged']:= Now;
    FieldValues['userlogged']:= GASBinder.UserID;
    FieldValues['Fielda']:= 'FollowUp';
    FieldValues['JobID']:= frmSalesForm.sJobNumFull;
  end;
  frmSalesForm.btnPost.Enabled:= True;
end;

procedure TdmLeads.qryJobFollowUpBeforePost(DataSet: TDataSet);
begin
  if not frmSalesForm.bPostBtnClicked then Abort;
end;

procedure TdmLeads.qryJobFollowUpSQLAfterEdit(DataSet: TDataSet);
begin
  frmSalesForm.btnPost.Enabled:= True;
end;

procedure TdmLeads.qryJobInfoSQLBeforePost(DataSet: TDataSet);
var
  slExcludeFields: TStringList;
begin
  if not frmSalesForm.bPostBtnClicked then Abort;
  try
    slExcludeFields:= TStringList.Create;
    slExcludeFields.Add('ID');
  finally
    FreeAndNil(slExcludeFields);
  end;
end;

procedure TdmLeads.qryCompetitorsSQLBeforePost(DataSet: TDataSet);
var
  slExcludeFields: TStringList;
begin
  try
    slExcludeFields:= TStringList.Create;
    slExcludeFields.Add('ID');
  finally
    FreeAndNil(slExcludeFields);
  end;
end;

procedure TdmLeads.qryBidChangelogAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['LoggedInBy']   := gasBinder.UserID;
    FieldValues['LoggedInDate'] := Now;
    FieldValues['txfr_from']    := frmBidChangelog.sOldRep;
    FieldValues['JobID']        := frmBidChangelog.sJobID;
  end;
  with frmBidChangelog do
  begin
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;
end;

procedure TdmLeads.qryCommentsAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['CompetitorID']:= qryCompetitors.FieldValues['ID'];
    FieldValues['UserID']:= GASBinder.UserID;
    FieldValues['Date']:= Now;
  end;
end;

procedure TdmLeads.qryCommentsBeforePost(DataSet: TDataSet);
begin
  if not frmCompetitorDataEntry.bPostBtnClicked then Abort;
end;

procedure TdmLeads.qryCommentsSQLAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['CompetitorID']:= qryCompetitors.FieldValues['ID'];
    FieldValues['UserID']:= GASBinder.UserID;
    FieldValues['Date']:= Now;
  end;
end;

procedure TdmLeads.qryCommentsSQLBeforePost(DataSet: TDataSet);
var
  slExcludeFields: TStringList;
begin
  if not frmCompetitorDataEntry.bPostBtnClicked then Abort;
  try
    slExcludeFields:= TStringList.Create;
    slExcludeFields.Add('ID');
  finally
    FreeAndNil(slExcludeFields);
  end;
end;

function TdmLeads.BuilderInitialsAlreadyExists(
  const aContractorID: integer; aBuilderInitials: String): boolean;
begin
  Result := False;
  qryBuilderInitials.Close;
  qryBuilderInitials.Parameters.ParamByName('ContractorID').Value := aContractorID;
  qryBuilderInitials.Parameters.ParamByName('BuilderInitials').Value := aBuilderInitials;
  qryBuilderInitials.Open;
  Result := (qryBuilderInitials.RecordCount = 1) and (qryBuilderInitials.FieldByName('RecordsFound').AsInteger = 1);
  qryBuilderInitials.Close;
end;

procedure TdmLeads.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmDataModule.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmDataModule.DataModuleCreate';
end;

procedure TdmLeads.dbCompetitorsConnectError(Sender: TObject);
var
  uResult: TModalResult;
begin
  AppLog.Msg:= '  ENTER dmLeads.ConnectError';
  while True do
  begin
    uResult :=
      MessageBox(0, 'Unable to connect to SQL Server.  The database is not presently available.'+
                    #13+#10+'                               Please try again later.',
                    'gasBinder Security Notice', MB_ICONWARNING or MB_RETRYCANCEL or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
    if uResult = mrRetry then
    begin
      if TADOConnection(Sender).Connected then break;
    end
    else
    if uResult = mrCancel then
    begin
      break;
    end;
  end;
  AppLog.Msg:= '  EXIT dmLeads.ConnectError';
end;

procedure TdmLeads.qryContactFollowUpSQLBeforePost(DataSet: TDataSet);
var
  slExcludeFields: TStringList;
begin
  try
    slExcludeFields:= TStringList.Create;
    slExcludeFields.Add('ID');
  finally
    FreeAndNil(slExcludeFields);
  end;
end;

procedure TdmLeads.qryCustomTeamLogSQLBeforePost(DataSet: TDataSet);
var
  slExcludeFields: TStringList;
begin
  try
    slExcludeFields:= TStringList.Create;
    slExcludeFields.Add('ID');
  finally
    FreeAndNil(slExcludeFields);
  end;
end;

procedure TdmLeads.qryCustomTeamLogSQLExecuteError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
  MessageDlg('Execute Error in ' + DataSet.Name, mtError, [mbOK],0);
end;

function TdmLeads.GetUsersSalesInitials: String;
begin
  Result := '';
  with dmLeads.qryExtraQry do
  begin
    sql.Clear;
    sql.Add('Select SalesRep from SalesReps where UserID = ''' + gasBinder.UserID + '''');
    Open;
    Result := FieldByName('SalesRep').AsString;
      Close;
  end;
end;


end.

