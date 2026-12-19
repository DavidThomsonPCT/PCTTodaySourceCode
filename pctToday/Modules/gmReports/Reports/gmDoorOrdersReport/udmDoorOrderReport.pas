unit udmDoorOrderReport;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmDoorOrderReport = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    qryReport: TADOQuery;
    dsReport: TDataSource;
    cxStyle1: TcxStyle;
    ADOCommand1: TADOCommand;
    cxStyle2: TcxStyle;
    qryDoorOrderingFinish: TADOQuery;
    dsDoorOrderingFinish: TDataSource;
    qryRemakeDoorOrderingFinish: TADOQuery;
    dsRemakeDoorOrderingFinish: TDataSource;
    qryDoorOrdering: TADOQuery;
    dsDoorOrdering: TDataSource;
    dsWoodLookup: TDataSource;
    qryWoodLookup: TADOQuery;
    dsFinishTypeLookup: TDataSource;
    qryFinishTypeLookup: TADOQuery;
    dsFinishColorLookup: TDataSource;
    qryFinishColorLookup: TADOQuery;
    dsVendorLookup: TDataSource;
    qryVendorLookup: TADOQuery;
    qrySearch: TADOQuery;
    dsSearch: TDataSource;
    dsStyleLookup: TDataSource;
    qryStyleLookup: TADOQuery;
    qryDovetailOrdering: TADOQuery;
    dsDovetailOrdering: TDataSource;
    dsDovetailRemake: TDataSource;
    qryDovetailRemake: TADOQuery;
    dsDefectLookup: TDataSource;
    qryDefectLookup: TADOQuery;
    dsDoorJobInfo: TDataSource;
    qryDoorJobInfo: TADOQuery;
    dsDoorOrders: TDataSource;
    qryDoorOrders: TADOQuery;
    dsOptionsPricing: TDataSource;
    qryOptionsPricing: TADOQuery;
    dsDoorSpecs: TDataSource;
    qryDoorSpecs: TADOQuery;
    dsSpecs: TDataSource;
    qrySpecs: TADOQuery;
    dbGasBinder: TADOConnection;
    dsUsers: TDataSource;
    qryUsers: TADOQuery;
    dsDoorInfo: TDataSource;
    qryDoorInfo: TADOQuery;
    dsDoorReorder: TDataSource;
    qryDoorReorder: TADOQuery;
    dsDStyle: TDataSource;
    qryDStyle: TADOQuery;
    dsMaterial: TDataSource;
    qryMaterial: TADOQuery;
    dsStain: TDataSource;
    qryStain: TADOQuery;
    dsDSpecs: TDataSource;
    qryDSpecs: TADOQuery;
    dsCabCon: TDataSource;
    qryCabCon: TADOQuery;
    dsPostOrders: TDataSource;
    qryPostOrders: TADOQuery;
    dsDoorReordering: TDataSource;
    qryDoorReordering: TADOQuery;
    dsDrawerTypeLookup: TDataSource;
    qryDrawerTypeLookup: TADOQuery;
    dsDRWStyle: TDataSource;
    qryDRWStyle: TADOQuery;
    dsErrorSubDept: TDataSource;
    qryErrorSubDept: TADOQuery;
    dsErrorStep: TDataSource;
    qryErrorStep: TADOQuery;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryDoorOrderingFinishAfterInsert(DataSet: TDataSet);
    procedure qryRemakeDoorOrderingFinishAfterInsert(DataSet: TDataSet);
    procedure qryDoorReorderAfterInsert(DataSet: TDataSet);
    procedure qryDoorOrderingFinishBeforePost(DataSet: TDataSet);
    procedure qryRemakeDoorOrderingFinishBeforePost(DataSet: TDataSet);
//    procedure qryWIPAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sNextPONum, sServer: String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmDoorOrderReport: TdmDoorOrderReport;

implementation

{$R *.dfm}
uses udmGASBinder, StrUtils, uGasBinder, ufrmDoorOrderingDEF;


procedure TdmDoorOrderReport.DataModuleCreate(Sender: TObject);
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


procedure TdmDoorOrderReport.qryDoorOrderingFinishAfterInsert(
  DataSet: TDataSet);
begin
  // get next PO# from NextWONumber table
  with dmDoorOrderReport.qrySearch do
  begin
    sql.Clear;
    sql.Add('Select * from NextWONumber where UserID = ''DoorOrders'' ');
    Open;
    sNextPONum := FieldByName('NextWONum').AsString;
  end; // end get next workorder

  with DataSet do
  begin
    FieldValues['Door_PONum']   := sNextPONum;
    FieldValues['LoggedInBy']   := gasBinder.UserID;
    FieldValues['LoggedInDate'] := Now;
  end;

  //increment NextPONum by 1
  with dmDoorOrderReport.qrySearch do
  begin
    Edit;
    FieldByName('NextWONum').AsInteger := StrToInt(sNextPOnum) + 1;
    Post;
  end;
end;

procedure TdmDoorOrderReport.qryDoorOrderingFinishBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldValues['Door_Confirmed_Box'] = 'True' then
  begin
    DataSet.FieldValues['Door_Confirmed_Date'] := Now;
    DataSet.FieldValues['Door_Confirmed_By']   := gasBinder.UserID;
  end;

  if DataSet.FieldValues['Door_Received_Box'] = 'True' then
  begin
    DataSet.FieldValues['Door_Received_Date'] := Now;
    DataSet.FieldValues['Door_Received_By']   := gasBinder.UserID;
  end;
end;

procedure TdmDoorOrderReport.qryDoorReorderAfterInsert(DataSet: TDataSet);
begin
  frmDoorOrderingDEF.btnPost.Enabled   := True;
  frmDoorOrderingDEF.btnCancel.Enabled := True;
end;

procedure TdmDoorOrderReport.qryRemakeDoorOrderingFinishAfterInsert(
  DataSet: TDataSet);
begin
  // get next PO# from NextWONumber table
  with dmDoorOrderReport.qrySearch do begin
    sql.Clear;
    sql.Add('Select * from NextWONumber where UserID = ''Remakes'' ');
    Open;
    sNextPONum := FieldByName('NextWONum').AsString;
  end; // end get next workorder

  with DataSet do begin
    FieldValues['Door_PONum']   := sNextPONum;
    FieldValues['LoggedInBy']   := gasBinder.UserID;
    FieldValues['LoggedInDate'] := Now;
    Edit;
  end;

  //increment NextPONum by 1
  with dmDoorOrderReport.qrySearch do begin
    Edit;
    FieldByName('NextWONum').AsInteger := StrToInt(sNextPOnum) + 1;
    Post;
  end;
end;

procedure TdmDoorOrderReport.qryRemakeDoorOrderingFinishBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldValues['Door_Confirmed_Box'] = 'True' then
  begin
    DataSet.FieldValues['Door_Confirmed_Date'] := Now;
    DataSet.FieldValues['Door_Confirmed_By']   := gasBinder.UserID;
  end;


  //CALCULATE COMPLETED QTY
  if DataSet.FieldValues['Door_Received_Box'] = 'True' then
  begin
    DataSet.FieldValues['Door_Received_Date'] := Now;
    DataSet.FieldValues['Door_Received_By']   := gasBinder.UserID;
  end;
end;

procedure TdmDoorOrderReport.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmDoorOrderReport.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmDoorOrderReport.SetDBServer(' + strDBServer + ')';
end;

end.
