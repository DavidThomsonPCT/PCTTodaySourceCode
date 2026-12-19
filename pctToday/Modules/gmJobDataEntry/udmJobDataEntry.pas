unit udmJobDataEntry;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, JvDataSource,
  cxStyles, Forms, Windows, Variants, StrUtils, uAppLog, Dialogs, cxContainer,
  cxEdit, cxClasses, System.ImageList, System.UITypes;

type
  TdmJobDataEntry = class(TDataModule)
    dbJobDataEntry: TADOConnection;
    qryDataEntry: TADOQuery;
    qryPCJobData: TADOQuery;
    qryCustomteamlog: TADOQuery;
    dsPCJobData: TDataSource;
    dsCustomteamlog: TDataSource;
    ButtonImageList: TImageList;
    qryLostJob: TADOQuery;
    qrySearch: TADOQuery;
    cxStyleRepository1: TcxStyleRepository;
    styRequiredField: TcxStyle;
    styEditField: TcxStyle;
    cxNormalEditStyle: TcxEditStyleController;
    cxRequiredEditStyle: TcxEditStyleController;
    dsLeadTypes: TDataSource;
    qryLeadTypes: TADOQuery;
    dsLeadCategories: TDataSource;
    qryLeadCategories: TADOQuery;
    dsLeadSources: TDataSource;
    qryLeadSources: TADOQuery;
    cxLockedEditStyle: TcxEditStyleController;
    styLockedField: TcxStyle;
    dsChangeLog: TDataSource;
    qryChangeLog: TADOQuery;
    qryDataEntry2: TADOQuery;
    qrySiteReadyPost: TADOQuery;
    qryCommittedDeliveryPost: TADOQuery;
    dsSiteReadyPost: TDataSource;
    dsCommittedDeliveryPost: TDataSource;
    dsSiteReady: TDataSource;
    qrySiteReady: TADOQuery;
    qryCommittedDel: TADOQuery;
    dsCommittedDel: TDataSource;
    tblStatusList: TADOTable;
    dsCutDate: TDataSource;
    qryCutDate: TADOQuery;
    dsStatusList: TDataSource;
    qrySiteReady2: TADOQuery;
    dsSiteReady2: TDataSource;
    dsFollowUpDatePost: TDataSource;
    qryFollowUpDatePost: TADOQuery;
    dsJobAddress: TDataSource;
    qryJobAddress: TADOQuery;
    qryFollowUp: TADOQuery;
    dsFollowUp: TDataSource;
    dsJobCosting: TDataSource;
    qryJobCosting: TADOQuery;
    ADOCommand1: TADOCommand;
    dsJobServices: TDataSource;
    qryJobServices: TADOQuery;
    qrySearch1: TADOQuery;
    qryJobPrep: TADOQuery;
    dsJobPrep: TDataSource;
    dsJobLeadLink: TDataSource;
    qryJobLeadLink: TADOQuery;
    dsManufPost: TDataSource;
    qryManufPost: TADOQuery;
    dsErrorJobList: TDataSource;
    qryErrorJobList: TADOQuery;
    qryMasterHistory: TADOQuery;
    dsMasterHistory: TDataSource;
    dsJobs: TDataSource;
    qryJobs: TADOQuery;
    dsSearch: TDataSource;
    dbGasBinder: TADOConnection;
    qrySearchUsers: TADOQuery;
    dsJDEdit: TDataSource;
    qryJDEdit: TADOQuery;
    dsJDAdmin: TDataSource;
    qryJDAdmin: TADOQuery;
    dsJDGod: TDataSource;
    qryJDGod: TADOQuery;
    dsContractor: TDataSource;
    qryContractor: TADOQuery;
    qryCustomerRep: TADODataSet;
    styBold: TcxStyle;
    styOdd: TcxStyle;
    qryProjectType: TADOQuery;
    dsProjectType: TDataSource;
    datApplianceJobs: TADODataSet;
    dsApplianceJobs: TDataSource;
    qryJobDepositInfo: TADODataSet;
    dsJobDepositInfo: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
    procedure qrySiteReadyAfterInsert(DataSet: TDataSet);
    procedure qryCommittedDelAfterInsert(DataSet: TDataSet);
    procedure qrySiteReadyAfterPost(DataSet: TDataSet);
    procedure qryCommittedDelAfterPost(DataSet: TDataSet);
    procedure qryCutDateAfterInsert(DataSet: TDataSet);
    procedure qryCutDateAfterPost(DataSet: TDataSet);
    procedure qryFollowUpAfterInsert(DataSet: TDataSet);
    procedure qryFollowUpAfterPost(DataSet: TDataSet);
    procedure qryPCJobDataAfterOpen(DataSet: TDataSet);
    procedure qryPCJobDataBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
    procedure GetApplianceJob(const aJobID: integer);
  public
    { Public declarations }
    RunLog: Boolean;
    sServer: String;
    sOldServer, sServerArray_A, sServerArray_B: String;
    dtNewSiteReady, dtOldSiteReady, dtOldCommitted, dtNewCommmitted: Tdatetime;
    dtOldCutDate, dtNewCutDate, dtOldFollowUpDate, dtNewFollowUpDate : Tdatetime;
    sJobNumFull : String;
    function GetUsersSalesInitials: String;
    function GetAppParamValue(sParam: String) : String;
    function GetCustomerRepInfo(const aSalesRep: string; var aName, aEmail: string): boolean;
    procedure SetDBServer(strDBServer: String);
  end;

var
  dmJobDataEntry: TdmJobDataEntry;

implementation
uses uGasBinder, udmGasBinder, ufrmJobDataEntry, ufrmFollowUpChangeLog, ufrmSiteReadyChangeLog, ufrmCommittedChangeLog, ufrmCutDateChangeLog;
{$R *.dfm}

// create datamodule

procedure TdmJobDataEntry.DataModuleCreate(Sender: TObject);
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

// retrieve a sales reps initials
function TdmJobDataEntry.GetUsersSalesInitials: String;
begin
  Result := '';
  with qrySearch do begin
    sql.Clear;
    sql.Add('Select SalesRep from SalesReps where UserID = ''' + gasBinder.UserID + '''');
    Open;
    Result := FieldByName('SalesRep').AsString;
    Close;
  end;
end;

// on post error
procedure TdmJobDataEntry.qryCommittedDelAfterInsert(DataSet: TDataSet);
begin
  DataSet.Edit;
  DataSet.FieldValues['LogInDate'] := Now;
  DataSet.FieldValues['OldCommitDate']  := frmJobDataEntry.dtOldCommitted;
  DataSet.FieldValues['LoggedInBy'] := gasBinder.UserID;
  DataSet.FieldValues['JobID'] := frmCommittedChangeLog.sJobNumFull;
  frmCommittedChangeLog.btnPost.Enabled := true;
  DataSet.Open;
end;

procedure TdmJobDataEntry.qryCommittedDelAfterPost(DataSet: TDataSet);
begin
  dtNewCommmitted := qryCommittedDel.FieldValues['NewCommitDate'];
end;

procedure TdmJobDataEntry.qryCutDateAfterInsert(DataSet: TDataSet);
begin
  DataSet.Edit;
  DataSet.FieldValues['LogInDate'] := Now;
  DataSet.FieldValues['OldCutDate']  := frmJobDataEntry.dtOldCutDate;
  DataSet.FieldValues['LoggedInBy'] := gasBinder.UserID;
  DataSet.FieldValues['JobID'] := frmCutDateChangeLog.sJobNumFull;
  frmCutDateChangeLog.btnPost.Enabled := true;
  DataSet.Open;
end;

procedure TdmJobDataEntry.qryCutDateAfterPost(DataSet: TDataSet);
begin
  dtNewCutDate := qryCutDate.FieldValues['NewCutDate'];
end;

procedure TdmJobDataEntry.qryFollowUpAfterInsert(DataSet: TDataSet);
begin
  DataSet.Edit;
  DataSet.FieldValues['Datelogged']:= Now;
  DataSet.FieldValues['userlogged']:= gasBinder.UserID;
  DataSet.FieldValues['Fielda']:= 'FollowUp';
  DataSet.FieldValues['JobID']:= frmFollowupChangeLog.sJobNumFull;
  DataSet.FieldValues['ChageFrom']  := frmJobDataEntry.dtOldFollowUpDate;
  frmFollowupChangeLog.btnPost.Enabled := True;
  DataSet.Open;
end;

procedure TdmJobDataEntry.qryFollowUpAfterPost(DataSet: TDataSet);
begin
  dtNewFollowUpDate := qryFollowUp.FieldValues['changeto'];
end;

procedure TdmJobDataEntry.qryPCJobDataAfterOpen(DataSet: TDataSet);
begin
  GetApplianceJob(DataSet.FieldByName('ID').AsInteger);
end;

procedure TdmJobDataEntry.qryPCJobDataBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('Closed_by_Payment').IsNull) then
  begin
    DataSet.FieldByName('ClosedByPaymentUser').AsString := gasBinder.UserID;
    DataSet.FieldByName('ClosedByPaymentDate').AsDateTime := Now;
  end;
end;

procedure TdmJobDataEntry.qrySiteReadyAfterInsert(DataSet: TDataSet);
begin
  DataSet.Edit;
  DataSet.FieldValues['LogInDate'] := Now;
  DataSet.FieldValues['OldReadyDate'] := frmJobDataEntry.dtOldSiteReady;
  DataSet.FieldValues['LoggedInBy'] := gasBinder.UserID;
  DataSet.FieldValues['JobID'] := frmSiteReadyChangeLog.sJobNumFull;
  frmSiteReadyChangeLog.btnPost.Enabled := true;
  DataSet.Open;
end;

procedure TdmJobDataEntry.qrySiteReadyAfterPost(DataSet: TDataSet);
begin
  inherited;
  dtNewSiteReady := qrySiteReady.FieldValues['NewReadyDate'];
end;

procedure TdmJobDataEntry.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmJobDataEntry.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmJobDataEntry.SetDBServer(' + strDBServer + ')';
end;

//**************************************************************************
// GetAppParamValue
// Description: iterate through the list of command line parameters
// if it exists, return the parameters value or *unassigned*
// otherwise, return the string *not found*
// 04/05/06: Dennis Dean
//**************************************************************************
procedure TdmJobDataEntry.GetApplianceJob(const aJobID: integer);
begin
  datApplianceJobs.Close;
  datApplianceJobs.Parameters.ParamByName('JobID').Value :=
    dmJobDataEntry.qryPCJobData.FieldByName('ID').AsInteger;
  datApplianceJobs.Open;
  frmJobDataEntry.edAppDiscountAmount.Enabled := datApplianceJobs.RecordCount = 1;
end;

function TdmJobDataEntry.GetAppParamValue(sParam: String) : String;
var i: Integer;
    pName, pValue: String;
begin
  AppLog.msg := '  ENTER dmPctToday.GetAppParamValue(' + sParam + ')';
  Result := '';
  pValue := '*not found*';                   // DEFAULT: param not found

  if dmgasBinder.slAppParamslist.Count > 0  then begin
   for i := 0 to dmgasBinder.slAppParamsList.Count - 1 do begin    // Iterate
     pName  := Copy(dmgasBinder.slAppParamsList[i], 0, Pos('=', dmgasBinder.slAppParamsList[i])-1);  // extract name
     // if this is the requested parameter
     if UpperCase(pName) = UpperCase(sParam) then begin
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

function TdmJobDataEntry.GetCustomerRepInfo(const aSalesRep: string; var aName,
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

end.

