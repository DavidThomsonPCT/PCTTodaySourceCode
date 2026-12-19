unit udmProdSchedule;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, System.ImageList, cxClasses, Dialogs, System.UITypes;

type
  TdmProdSchedule = class(TDataModule)
    dbMPCS: TADOConnection;
    dsProdDelivery: TDataSource;
    qryProdDelivery: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    imgList: TImageList;
    cxStyle1: TcxStyle;
    cxGrayText: TcxStyle;
    qrySelections: TADOQuery;
    dsSelections: TDataSource;
    cxStyle2: TcxStyle;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    ADOCommand1: TADOCommand;
    dsSelectionsForm: TDataSource;
    qrySelectionsForm: TADOQuery;
    dsJobs: TDataSource;
    qryJobs: TADOQuery;
    cxStyle3: TcxStyle;
    dsCalc: TDataSource;
    qryCalc: TADOQuery;
    dsMasterHistory: TDataSource;
    qryMasterHistory: TADOQuery;
    dsDeliveryForm: TDataSource;
    qryDeliveryForm: TADOQuery;
    dsDelivery: TDataSource;
    qryDelivery: TADOQuery;
    qryMainHistory: TADOQuery;
    dsMainHistory: TDataSource;
    dsAssigned: TDataSource;
    qryAssigned: TADOQuery;
    cxStyle4: TcxStyle;
    dsAllContacts: TDataSource;
    qryAllContacts: TADOQuery;
    cxRed: TcxStyle;
    cxYellow: TcxStyle;
    cxOrange: TcxStyle;
    cxGray: TcxStyle;
    dsAvailable: TDataSource;
    qryAvailable: TADOQuery;
    dsFieldManager: TDataSource;
    qryFieldManager: TADOQuery;
    qryDateUpdates: TADOQuery;
    dsDateUpdates: TDataSource;
    cxGrayFont: TcxStyle;
    qryVar: TADOQuery;
    dsVar: TDataSource;
    dsMeeting: TDataSource;
    qryMeeting: TADOQuery;
    dsMeetingForm: TDataSource;
    qryMeetingForm: TADOQuery;
    dsFollowup: TDataSource;
    qryFollowup: TADOQuery;
    dbGasBinder: TADOConnection;
    dsSearchGB: TDataSource;
    qrySearchGB: TADOQuery;
    dsFinalizeForm: TDataSource;
    qryFinalizeForm: TADOQuery;
    dsFinalize: TDataSource;
    qryFinalize: TADOQuery;
    qrySearch2: TADOQuery;
    dsSearch2: TDataSource;
    cxStyle5: TcxStyle;
    dsPricing: TDataSource;
    qryPricing: TADOQuery;
    dsDeliveryStage: TDataSource;
    qryDeliveryStage: TADOQuery;
    cxStyle6: TcxStyle;
    cxStyle7: TcxStyle;
    dsRetailSales: TDataSource;
    qryRetailSales: TADOQuery;
    dsStageStep: TDataSource;
    qryStageStep: TADOQuery;
    dsNRT: TDataSource;
    qryNRT: TADOQuery;
    dsProposalForm: TDataSource;
    qryProposalForm: TADOQuery;
    dsBidCloseDetail: TDataSource;
    qryBidCloseDetail: TADOQuery;
    dsCloseDetail: TDataSource;
    qryCloseDetail: TADOQuery;
    qryContractors: TADOQuery;
    dsContractors: TDataSource;
    qryCompetitors: TADOQuery;
    dsCompetitors: TDataSource;
    ConnCompetitors: TADOConnection;
    qryGrid: TADOQuery;
    dsGrid: TDataSource;
    dsGreen: TDataSource;
    qryGreen: TADOQuery;
    dsJobInfo: TDataSource;
    qryJobInfo: TADOQuery;
    dsSurvey: TDataSource;
    qrySurvey: TADOQuery;
    dsSelectionsFollowUp: TDataSource;
    qrySelectionsFollowUp: TADOQuery;
    dsAgePro: TDataSource;
    qryAgePro: TADOQuery;
    dsMISC: TDataSource;
    qryMISC: TADOQuery;
    dsCapacity: TDataSource;
    qryCapacity: TADOQuery;
    qryReport: TADOQuery;
    dsReport: TDataSource;
    dsBuyerNot: TDataSource;
    qryBuyerNot: TADOQuery;
    dsPOs: TDataSource;
    qryPOs: TADOQuery;
    dsPOsend: TDataSource;
    qryPOsend: TADOQuery;
    dsGF: TDataSource;
    qryGF: TADOQuery;
    dsDelStatus: TDataSource;
    qryDelStatus: TADOQuery;
    cxPurple: TcxStyle;
    cxBlack: TcxStyle;
    cxGreen: TcxStyle;
    cxAqua: TcxStyle;
    dsDeliveryStatus: TDataSource;
    qryDeliveryStatus: TADOQuery;
    dsPurchase: TDataSource;
    qryPurchase: TADOQuery;
    dsPreEng: TDataSource;
    qryPreEng: TADOQuery;
    qryPM: TADOQuery;
    dsPM: TDataSource;
    qryTaskTracking: TADOQuery;
    dsTaskTracking: TDataSource;
    dsDeliveryScheduleNew: TDataSource;
    qryDeliveryScheduleNew: TADOQuery;
    dsHighlightDates: TDataSource;
    adodshighlightDates: TADODataSet;
    qryAllowProductionSched: TADODataSet;
    qryPA: TADOQuery;
    dsPA: TDataSource;
    styClosed: TcxStyle;
    styOpen: TcxStyle;
    styRed: TcxStyle;
    styGreen: TcxStyle;
    qry: TADOQuery;
    qryPCTDes: TADOQuery;
    dsPCTDes: TDataSource;
    qryPCTPM: TADOQuery;
    qryJobDocs: TADODataSet;
    styNotRequired: TcxStyle;
    styDisabled: TcxStyle;
    cxLightGreen: TcxStyle;
    styActive: TcxStyle;
    stySubmitted: TcxStyle;
    styCancelled: TcxStyle;
    styCustomerApproved: TcxStyle;
    styBuilderApproved: TcxStyle;
    styPCOStatus: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryAvailableAfterEdit(DataSet: TDataSet);
    procedure qryFollowupAfterInsert(DataSet: TDataSet);
    procedure qryAssignedAfterEdit(DataSet: TDataSet);
    procedure qryJobFollowup_delAfterEdit(DataSet: TDataSet);
    procedure qrySelectionsFollowUpAfterInsert(DataSet: TDataSet);
    procedure qrySelectionsFollowUpAfterEdit(DataSet: TDataSet);
    procedure qrySelectionsFollowUpAfterPost(DataSet: TDataSet);
    procedure qrySelectionsFollowUpBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    function AllowProductionSched(const aUserID: String): boolean;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmProdSchedule: TdmProdSchedule;

implementation

{$R *.dfm}

uses
  udmGASBinder, StrUtils, ufrmProposalsForm, uGasBinder,
  ufrmAssignContact, ufrmSelectionsSchedForm;

function TdmProdSchedule.AllowProductionSched(const aUserID: String): boolean;
begin
  Result := False;
  qryAllowProductionSched.Close;
  qryAllowProductionSched.Parameters.ParamByName('UserID').Value := aUserID;
  qryAllowProductionSched.Open;
  if qryAllowProductionSched.RecordCount = 1 then
    Result := qryAllowProductionSched.FieldByName('AllowProductionSched').AsBoolean;
  qryAllowProductionSched.Close;
end;

procedure TdmProdSchedule.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmProdSchedule.DataModuleCreate';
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
  AppLog.msg := 'EXIT dmProdSchedule.DataModuleCreate';
end;


procedure TdmProdSchedule.qryAssignedAfterEdit(DataSet: TDataSet);
begin
  frmAssignContact.btnPost.Enabled := True;
  frmAssignContact.btnCancel.Enabled := True;
end;

procedure TdmProdSchedule.qryAvailableAfterEdit(DataSet: TDataSet);
begin
  frmAssignContact.btnPost.Enabled := True;
  frmAssignContact.btnCancel.Enabled := True;
end;

procedure TdmProdSchedule.qryFollowupAfterInsert(DataSet: TDataSet);
begin
  frmSelectionsSchedForm.btnPost.Enabled := True;
  frmSelectionsSchedForm.btnCancel.Enabled := True;

  with DataSet do begin
    Edit;
    FieldValues['LogInDate']  := Now;
    FieldValues['LoggedInBy'] := gasBinder.UserID;
    FieldValues['JobID']      := frmSelectionsSchedForm.sJobID;
  end;
end;

procedure TdmProdSchedule.qryJobFollowup_delAfterEdit(DataSet: TDataSet);
begin
  frmProposalsForm.btnPost.Enabled    := True;
  frmProposalsForm.btnCancel.Enabled  := True;
end;

procedure TdmProdSchedule.qrySelectionsFollowUpAfterEdit(
  DataSet: TDataSet);
begin
  frmSelectionsSchedForm.btnPost.Enabled    := True;
  frmSelectionsSchedForm.btnCancel.Enabled  := True;
end;

procedure TdmProdSchedule.qrySelectionsFollowUpAfterInsert(DataSet: TDataSet);
var sJobNumFull : String;
begin
  //FOLLOWUPS
  if frmSelectionsSchedForm.edPart.Text <> '' then
      sJobNumFull := frmSelectionsSchedForm.edJobNum.Text + '-' + frmSelectionsSchedForm.edPart.Text
    else
      sJobNumFull:= frmSelectionsSchedForm.edJobNum.Text;

  with DataSet do begin
    FieldValues['Datelogged'] := Now;
    FieldValues['userlogged'] := gasBinder.UserID; //.Identification.LocalUserName;
    FieldValues['Fielda']     := 'FollowUp';
    FieldValues['JobID']      := sJobNumFull;
    FieldValues['ChageFrom']  := frmSelectionsSchedForm.dtLastChangeDate;
    FieldValues['JobID_New']  := frmSelectionsSchedForm.sJobID;
  end;    // with
  qrySelectionsFollowUPAfterEdit(DataSet);

end;

procedure TdmProdSchedule.qrySelectionsFollowUpAfterPost(
  DataSet: TDataSet);
begin
  frmSelectionsSchedForm.dtNewDateOut := Dataset.FieldValues['ChangeTo'];
end;

procedure TdmProdSchedule.qrySelectionsFollowUpBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('changeto').IsNull then
  begin
    MessageDlg('Please enter a Follow-Up Date.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TdmProdSchedule.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmProdSchedule.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmProdSchedule.SetDBServer(' + strDBServer + ')';
end;

end.

