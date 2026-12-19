unit udmScorecard;

interface

uses
  SysUtils, Classes, DB, ImgList, Controls, ADODB, cxStyles, cxClasses,
  System.ImageList, uAppLog;

type
  TdmScorecard = class(TDataModule)
    dsReport: TDataSource;
    imgLstButtonGlyphs: TImageList;
    dsJobCosting: TDataSource;
    dsJobCostingComments: TDataSource;
    dbMPCS: TADOConnection;
    qryReport: TADOQuery;
    tblJobCosting: TADOTable;
    tblJobCostingComments: TADOTable;
    qryDataEntryView: TADOQuery;
    dsQryDataEntryView: TDataSource;
    ADOCommand1: TADOCommand;
    dsWO: TDataSource;
    qryWO: TADOQuery;
    dsInstall: TDataSource;
    qryInstall: TADOQuery;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxGreen: TcxStyle;
    cxRed: TcxStyle;
    dsPartsList: TDataSource;
    qryPartsList: TADOQuery;
    dbGasBinder: TADOConnection;
    dsSearchGB: TDataSource;
    qrySearchGB: TADOQuery;
    dsCrews: TDataSource;
    qryCrews: TADOQuery;
    dsWoodType: TDataSource;
    qryWoodType: TADOQuery;
    dsFinishType: TDataSource;
    qryFinishType: TADOQuery;
    dsFinishColor: TDataSource;
    qryFinishColor: TADOQuery;
    dsCategory: TDataSource;
    qryCategory: TADOQuery;
    qryDelScorecard: TADOQuery;
    dsDelScorecard: TDataSource;
    qryReport2: TADOQuery;
    dsReport2: TDataSource;
    qryWorkorders: TADOQuery;
    dsWorkorders: TDataSource;
    qryRework: TADOQuery;
    dsRework: TDataSource;
    dsInstScorecard: TDataSource;
    qryInstScorecard: TADOQuery;
    qryPunchScorecard: TADOQuery;
    dsPunchScorecard: TDataSource;
    dsWorkorders2: TDataSource;
    qryWorkorders2: TADOQuery;
    dsISReport: TDataSource;
    qryISReport: TADOQuery;
    dsPunch: TDataSource;
    qryPunch: TADOQuery;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    dsWOBarCode: TDataSource;
    qryWOBarCode: TADODataSet;
    qryJobDocs: TADODataSet;
    procedure tblJobCostingsqlBeforeEdit(DataSet: TDataSet);
    procedure qryPartsListAfterInsert(DataSet: TDataSet);
    procedure qryDelScorecardAfterEdit(DataSet: TDataSet);
    procedure qryInstScorecardAfterEdit(DataSet: TDataSet);
    procedure qryPunchScorecardAfterEdit(DataSet: TDataSet);
    procedure qryDelScorecardAfterInsert(DataSet: TDataSet);
    procedure qryInstScorecardAfterInsert(DataSet: TDataSet);
    procedure qryPunchScorecardAfterInsert(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qryInstallBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer: String;
    procedure SetDBServer(strDBServer: String);
  end;

var
  dmScorecard: TdmScorecard;

implementation

{$R *.dfm}

uses
  ufrmDelScoreForm, uGasBinder, ufrmScoreCardWorkorderList, udmGASBinder, StrUtils;

procedure TdmScorecard.DataModuleCreate(Sender: TObject);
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

procedure TdmScorecard.qryDelScorecardAfterEdit(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['KeyID']  := frmScoreCardWorkorderList.sJobID;
    FieldValues['Type']   := 'Delivery';
  end;
end;

procedure TdmScorecard.qryDelScorecardAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['KeyID']  := frmScoreCardWorkorderList.sJobID;
    FieldValues['Type']   := 'Delivery';
  end;
end;

procedure TdmScorecard.qryInstallBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('Closed_by_Delivery').IsNull then
  begin
    if not(DataSet.FieldByName('Punch_Inst_CompleteDate').IsNull) then
    begin
      DataSet.FieldByName('Closed_by_Delivery').AsDateTime := DataSet.FieldByName('Punch_Inst_CompleteDate').AsDateTime;
    end
    else
    if not(DataSet.FieldByName('InstallScorecardDate').IsNull) then
    begin
      DataSet.FieldByName('Closed_by_Delivery').AsDateTime := DataSet.FieldByName('InstallScorecardDate').AsDateTime;
    end
  end;
end;

procedure TdmScorecard.qryInstScorecardAfterEdit(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['KeyID']  := frmScoreCardWorkorderList.sJobID;
    FieldValues['Type']   := 'Install';
  end;
end;

procedure TdmScorecard.qryInstScorecardAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['KeyID']  := frmScoreCardWorkorderList.sJobID;
    FieldValues['Type']   := 'Install';
  end;
end;

procedure TdmScorecard.qryPartsListAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['JobID']  := frmDelScoreForm.sJobID;
    FieldValues['wonum']  := frmDelScoreForm.sWoNum;
    FieldValues['JobNum'] := frmDelScoreForm.sJobNum;
    FieldValues['Part']   := frmDelScoreForm.sPart;
    FieldValues['Type']           := frmDelScoreForm.sCaller;
    FieldValues['LoggedInDate']   := DateToStr(Now);
    FieldValues['LoggedInBy']     := gasBinder.UserID;
  end;
end;

procedure TdmScorecard.qryPunchScorecardAfterEdit(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['KeyID']  := frmScoreCardWorkorderList.sJobID;
    FieldValues['Type']   := 'Punchlist';
  end;
end;

procedure TdmScorecard.qryPunchScorecardAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['KeyID']  := frmScoreCardWorkorderList.sJobID;
    FieldValues['Type']   := 'Punchlist';
  end;
end;

procedure TdmScorecard.SetDBServer(strDBServer: String);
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

procedure TdmScorecard.tblJobCostingsqlBeforeEdit(
  DataSet: TDataSet);
begin
  if DataSet.State <> dsInsert then Abort;
end;

end.


