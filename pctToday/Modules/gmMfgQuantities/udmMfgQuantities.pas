unit udmMfgQuantities;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, DBClient, cxClasses, System.ImageList;

type
  TdmMfgQuantities = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    dsJobQuantities: TDataSource;
    qryJobQuantities: TADOQuery;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    qryJobInfo: TADOQuery;
    dsJobInfo: TDataSource;
    qryMfgQuantities: TADOQuery;
    dsMfgQuantities: TDataSource;
    styGrayHeader: TcxStyle;
    dsTasks: TDataSource;
    qryTasks: TADOQuery;
    dsFaceFrame: TDataSource;
    qryFaceFrame: TADOQuery;
    dsLaborRates: TDataSource;
    qryLaborRates: TADOQuery;
    ADOCommand1: TADOCommand;
    dsScheduling: TDataSource;
    qryScheduling: TADOQuery;
    qryMilling: TADOQuery;
    dsMilling: TDataSource;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    cxStyle4: TcxStyle;
    qryNailing: TADOQuery;
    dsNailing: TDataSource;
    dsCDR: TDataSource;
    qryCDR: TADOQuery;
    cxStyle5: TcxStyle;
    cdsScheduling: TClientDataSet;
    dsShopHours: TDataSource;
    qryShopHours: TADOQuery;
    dsTaskRanges: TDataSource;
    qryTaskRanges: TADOQuery;
    cxStyle6: TcxStyle;
    qryFinalAssembly: TADOQuery;
    dsFinalAssembly: TDataSource;
    cxStyle7: TcxStyle;
    dsFinishing: TDataSource;
    qryFinishing: TADOQuery;
    qryFinishForm: TADOQuery;
    dsFinishForm: TDataSource;
    dsFinishQuantities: TDataSource;
    qryFinishQuantities: TADOQuery;
    dsFinishRates: TDataSource;
    qryFinishRates: TADOQuery;
    dsWoodLookup: TDataSource;
    qryWoodLookup: TADOQuery;
    dsFinishTypeLookup: TDataSource;
    qryFinishTypeLookup: TADOQuery;
    dsFinishColorLookup: TDataSource;
    qryFinishColorLookup: TADOQuery;
    dsChangeLog: TDataSource;
    qryChangeLog: TADOQuery;
    dsTaskRangesForm: TDataSource;
    qryTaskRangesForm: TADOQuery;
    dsLaborRatesForm: TDataSource;
    qryLaborRatesForm: TADOQuery;
    dsDepartments: TDataSource;
    qryDepartments: TADOQuery;
    dsMolding: TDataSource;
    qryMolding: TADOQuery;
    dsShopEng: TDataSource;
    qryShopEng: TADOQuery;
    qrySpecialHardware: TADOQuery;
    dsSpecialHardware: TDataSource;
    dsSHLookup: TDataSource;
    qrySHLookup: TADOQuery;
    dsSpecialHardwareRate: TDataSource;
    qrySpecialHardwareRate: TADOQuery;
    dsSHTotalCalc: TDataSource;
    qrySHTotalCalc: TADOQuery;
    dsMainScheduling: TDataSource;
    qryMainScheduling: TADOQuery;
    dsFinishDept: TDataSource;
    qryFinishDept: TADOQuery;
    qryCustomItems: TADOQuery;
    dsCustomItems: TDataSource;
    dsCustomItemsRate: TDataSource;
    qryCustomItemsRate: TADOQuery;
    dsCITotalCalc: TDataSource;
    qryCITotalCalc: TADOQuery;
    qryHourTotals: TADOQuery;
    dsHourTotals: TDataSource;
    dsCILookup: TDataSource;
    qryCILookup: TADOQuery;
    dsWorkloadFF: TDataSource;
    qryWorkloadFF: TADOQuery;
    dsWorkloadFF2: TDataSource;
    qryWorkloadFF2: TADOQuery;
    dsWorkloadFFTitle: TDataSource;
    qryWorkloadFFTitle: TADOQuery;
    dsWorkloadMilCurrent: TDataSource;
    qryWorkloadMilCurrent: TADOQuery;
    dsWorkloadMilFuture: TDataSource;
    qryWorkloadMilFuture: TADOQuery;
    qryWorkloadNailCurrent: TADOQuery;
    qryWorkloadNailFuture: TADOQuery;
    dsWorkloadNailFuture: TDataSource;
    dsWorkloadNailCurrent: TDataSource;
    dsWorkloadCDRCurrent: TDataSource;
    qryWorkloadCDRCurrent: TADOQuery;
    dsWorkloadCDRFuture: TDataSource;
    qryWorkloadCDRFuture: TADOQuery;
    dsMfgEng: TDataSource;
    qryMfgEng: TADOQuery;
    qryMfgEngForm: TADOQuery;
    dsMfgEngForm: TDataSource;
    cxStyle8: TcxStyle;
    dsFinishLaborRates: TDataSource;
    qryFinishLaborRates: TADOQuery;
    dsCustomLaborRates: TDataSource;
    qryCustomLaborRates: TADOQuery;
    dsSHLaborRates: TDataSource;
    qrySHLaborRates: TADOQuery;
    qryEngLaborRates: TADOQuery;
    dsEngLaborRates: TDataSource;
    qryWorkloadFinalCurrent: TADOQuery;
    dsWorkloadFinalCurrent: TDataSource;
    qryWorkloadFinalFuture: TADOQuery;
    dsWorkloadFinalFuture: TDataSource;
    cxStyle9: TcxStyle;
    qryFinishView: TADOQuery;
    dsFinishView: TDataSource;
    dsMilTomorrow: TDataSource;
    qryMilTomorrow: TADOQuery;
    qryNailTomorrow: TADOQuery;
    dsNailTomorrow: TDataSource;
    dsCDRTomorrow: TDataSource;
    qryCDRTomorrow: TADOQuery;
    qryFinalTomorrow: TADOQuery;
    dsFinalTomorrow: TDataSource;
    dsFFTomorrow: TDataSource;
    qryFFTomorrow: TADOQuery;
    dsFinishCurrent: TDataSource;
    qryFinishCurrent: TADOQuery;
    dsFinishFuture: TDataSource;
    qryFinishFuture: TADOQuery;
    dsFinishTomorrow: TDataSource;
    qryFinishTomorrow: TADOQuery;
    qryEngCurrent: TADOQuery;
    dsEngCurrent: TDataSource;
    qryEngFuture: TADOQuery;
    dsEngFuture: TDataSource;
    qryEngTomorrow: TADOQuery;
    dsEngTomorrow: TDataSource;
    dsFinishHours: TDataSource;
    qryFinishHours: TADOQuery;
    qryFinishingQuantities: TADOQuery;
    dsFinishingQuantities: TDataSource;
    dsCDRForm2: TDataSource;
    qryCDRForm2: TADOQuery;
    qryDoorOrdering: TADOQuery;
    dsDoorOrdering: TDataSource;
    dsDoorQuantities: TDataSource;
    qryDoorQuantities: TADOQuery;
    dsDoorTasks: TDataSource;
    qryDoorTasks: TADOQuery;
    dsDoorQuantitiesForm: TDataSource;
    qryDoorQuantitiesForm: TADOQuery;
    dsManufLabor: TDataSource;
    qryManufLabor: TADOQuery;
    styMonday: TcxStyle;
    styTuesday: TcxStyle;
    styWednesday: TcxStyle;
    styThursday: TcxStyle;
    styFriday: TcxStyle;
    stySaturday: TcxStyle;
    qryDoorOrderingFinish: TADOQuery;
    dsDoorOrderingFinish: TDataSource;
    dsDoorOrderingFinishPost: TDataSource;
    qryDoorOrderingFinishPost: TADOQuery;
    dsDoorDeptForm: TDataSource;
    qryDoorDeptForm: TADOQuery;
    dsFinishMaterials: TDataSource;
    qryFinishMaterials: TADOQuery;
    cxStyle10: TcxStyle;
    qryPurchaseOrders: TADOQuery;
    dsPurchaseOrders: TDataSource;
    cxStyle11: TcxStyle;
    dsSeach2: TDataSource;
    qrySearch2: TADOQuery;
    dsCustom: TDataSource;
    qryCustom: TADOQuery;
    dsCommChangeLog: TDataSource;
    qryCommChangeLog: TADOQuery;
    qryGroupTaskRanges: TADOQuery;
    dsGroupTaskRanges: TDataSource;
    qryPreFinished: TADOQuery;
    dsPreFinished: TDataSource;
    dsVendorLookup: TDataSource;
    qryVendorLookup: TADOQuery;
    cxStyle12: TcxStyle;
    dsAllContacts: TDataSource;
    qryAllContacts: TADOQuery;
    dsMasterHistory: TDataSource;
    qryMasterHistory: TADOQuery;
    dsDateUpdates: TDataSource;
    qryDateUpdates: TADOQuery;
    dsRemakeDoorOrderingFinish: TDataSource;
    qryRemakeDoorOrderingFinish: TADOQuery;
    qrySearchGB: TADOQuery;
    dbGasBinder: TADOConnection;
    dsJobComplete: TDataSource;
    qryJobComplete: TADOQuery;
    qryWorkorders: TADOQuery;
    dsWorkorders: TDataSource;
    dsDP: TDataSource;
    qryDP: TADOQuery;
    dsInstall: TDataSource;
    qryInstall: TADOQuery;
    qryWoParts: TADOQuery;
    dsWoParts: TDataSource;
    dsPartsEdit: TDataSource;
    qryPartsEdit: TADOQuery;
    dsWoodSearch: TDataSource;
    qryWoodSearch: TADOQuery;
    dsFinishTypeSearch: TDataSource;
    qryFinishTypeSearch: TADOQuery;
    dsFinishColorSearch: TDataSource;
    qryFinishColorSearch: TADOQuery;
    dsCategory: TDataSource;
    qryCategory: TADOQuery;
    qryRequests: TADOQuery;
    dsRequests: TDataSource;
    qryMaintChangeLog: TADOQuery;
    dsMaintChangeLog: TDataSource;
    qryMaintDEF: TADOQuery;
    dsMaintDEF: TDataSource;
    qryEquipment: TADOQuery;
    dsEquipment: TDataSource;
    qryWOScorecard: TADOQuery;
    dsWOScorecard: TDataSource;
    dsFinishRef: TDataSource;
    qryFinishRef: TADOQuery;
    cxStyle13: TcxStyle;
    dsMfgGroup: TDataSource;
    qryMfgGroup: TADOQuery;
    dsMfgCustom: TDataSource;
    qryMfgCustom: TADOQuery;
    cxStyle14: TcxStyle;
    cxStyle15: TcxStyle;
    cxStyle16: TcxStyle;
    cxStyle17: TcxStyle;
    cxStyle18: TcxStyle;
    dsAllowScoreForm: TDataSource;
    qryAllowScoreForm: TADOQuery;
    dsSearch3: TDataSource;
    qrySearch3: TADOQuery;
    dsPLSpecs: TDataSource;
    qryPLSpecs: TADOQuery;
    dsWoMFG: TDataSource;
    qryWoMFG: TADOQuery;
    dsSearch4: TDataSource;
    qrySearch4: TADOQuery;
    cxStyle20: TcxStyle;
    dsWoSc: TDataSource;
    qryWoSc: TADOQuery;
    dsInstallSC: TDataSource;
    qryInstallSC: TADOQuery;
    dsShopScorecard: TDataSource;
    qryShopScorecard: TADOQuery;
    dsWorkorders2: TDataSource;
    qryWorkorders2: TADOQuery;
    dsRework: TDataSource;
    qryRework: TADOQuery;
    dsPartsEdit2: TDataSource;
    qryPartsEdit2: TADOQuery;
    cxNA: TcxStyle;
    dsAllowWoSc: TDataSource;
    qryAllowWoSc: TADOQuery;
    cxStyle19: TcxStyle;
    dsWorkload: TDataSource;
    qryWorkload: TADOQuery;
    dsManufLaborLog: TDataSource;
    qryManufLaborLog: TADOQuery;
    qryWorkload2: TADOQuery;
    dsWorkload2: TDataSource;
    cxStyle21: TcxStyle;
    qryWorkload3: TADOQuery;
    dsWorkload3: TDataSource;
    dsQuantity: TDataSource;
    qryQuantity: TADOQuery;
    dsQtyType: TDataSource;
    qryQtyType: TADOQuery;
    dsMasterSchedule: TDataSource;
    qryMasterSchedule: TADOQuery;
    qryManufMasterLog: TADOQuery;
    dsManufMasterLog: TDataSource;
    qryTaskSchedule: TADODataSet;
    styIsLate: TcxStyle;
    styBold: TcxStyle;
    styOdder: TcxStyle;
    styPreOrder: TcxStyle;
    cxStyle22: TcxStyle;
    cxStyle23: TcxStyle;
    styLower: TcxStyle;
    styUpper: TcxStyle;
    styLowerExtreme: TcxStyle;
    styUpperExtreme: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryFinishQuantitiesAfterInsert(DataSet: TDataSet);
    procedure qryDoorOrderingFinishAfterInsert(DataSet: TDataSet);
    procedure qryMasterHistoryAfterInsert(DataSet: TDataSet);
    procedure qryRemakeDoorOrderingFinishAfterInsert(DataSet: TDataSet);
    procedure qryPartsEditAfterInsert(DataSet: TDataSet);
    procedure qryMaintChangeLogAfterInsert(DataSet: TDataSet);
    procedure qryShopScorecardAfterEdit(DataSet: TDataSet);
    procedure qryShopScorecardAfterInsert(DataSet: TDataSet);
    procedure qryManufLaborLogAfterInsert(DataSet: TDataSet);

//    procedure qryWIPAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
    sServer, sNextPONum, sShopComplete : String;
    procedure SetDBServer(strDBServer: String);
end;

var
  dmMfgQuantities: TdmMfgQuantities;

implementation

{$R *.dfm}

uses
  udmGASBinder, StrUtils, uGasBinder, ufrmLaborChangeLog, ufrmWorkorderScorecard,
  ufrmLoadJobsForm, ufrmMfgScoreForm, ufrmJobComplete, ufrmMaintForm,
  ufrmMfgQuantitiesForm, ufrmWorkorderScorecardForm;

procedure TdmMfgQuantities.DataModuleCreate(Sender: TObject);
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

procedure TdmMfgQuantities.qryDoorOrderingFinishAfterInsert(DataSet: TDataSet);
begin
  // get next PO# from NextWONumber table
  with dmMfgQuantities.qrySearch2 do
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
  with dmMfgQuantities.qrySearch2 do
  begin
    Edit;
    FieldByName('NextWONum').AsInteger := StrToInt(sNextPOnum) + 1;
    Post;
  end;
end;

procedure TdmMfgQuantities.qryFinishQuantitiesAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['JobID']  := frmMfgQuantitiesForm.sJobID;
  end;
end;

procedure TdmMfgQuantities.qryMaintChangeLogAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['LoggedInDate'] := Now;
    FieldValues['LoggedInBy']   := gasBinder.UserID;
  end;    // with
  frmMaintForm.btnPost.Enabled := True;
  frmMaintForm.btnCancel.Enabled := True;
end;

procedure TdmMfgQuantities.qryManufLaborLogAfterInsert(DataSet: TDataSet);
begin
//  with DataSet do
//  begin
//    FieldValues['Last_Changed_Date'] := Now;
//    FieldValues['Last_Changed_By']:= gasBinder.UserID;
//    FieldValues['LaborID'] := frmLaborChangeLog.sLaborID;
//    if frmLaborChangeLog.sSortDept <> '' then FieldValues['Sort_Dept'] := frmLaborChangeLog.sSortDept;
//    if frmLaborChangeLog.sSortTask <> '' then FieldValues['Sort_Task'] := StrToInt(frmLaborChangeLog.sSortTask);
//    if frmLaborChangeLog.sWorkCell <> '' then FieldValues['WorkCell'] := (frmLaborChangeLog.sWorkCell);
//    if frmLaborChangeLog.sDepartment <> '' then FieldValues['Department'] := (frmLaborChangeLog.sDepartment);
//    if frmLaborChangeLog.sWorkGroup <> '' then FieldValues['WorkGroup'] := (frmLaborChangeLog.sWorkGroup);
//    if frmLaborChangeLog.sTaskGroup <> '' then FieldValues['Task_Group'] := (frmLaborChangeLog.sTaskGroup);
//    if frmLaborChangeLog.sTaskType <> '' then FieldValues['Task_Type'] := (frmLaborChangeLog.sTaskType);
//    if frmLaborChangeLog.sTTUnit <> '' then FieldValues['Task_Time_MinsPerUnit'] := (frmLaborChangeLog.sTTUnit);
//    if frmLaborChangeLog.sTTHour <> '' then FieldValues['Task_Time_UnitsPerHour'] := (frmLaborChangeLog.sTTHour);
//    if frmLaborChangeLog.sBLHour <> '' then FieldValues['Baseline_UnitsPerHour'] := (frmLaborChangeLog.sBLHour);
//    if frmLaborChangeLog.sStartRange <> '' then FieldValues['StartRange'] := (frmLaborChangeLog.sStartRange);
//    if frmLaborChangeLog.sEndRange <> '' then FieldValues['EndRange'] := (frmLaborChangeLog.sEndRange);
//    if frmLaborChangeLog.sLateRange <> '' then FieldValues['LateRange'] := (frmLaborChangeLog.sLateRange);
////    if frmLaborChangeLog.sJobQty <> '' then FieldValues['Job_Quantity'] := (frmLaborChangeLog.sJobQty);
//    FieldValues['Job_Quantity'] := (frmLaborChangeLog.sJobQty);
//    if frmLaborChangeLog.sFinishQty <> '' then FieldValues['Finish_Quantity'] := (frmLaborChangeLog.sFinishQty);
//    if frmLaborChangeLog.sTaskCaption <> '' then FieldValues['Task_Caption'] := (frmLaborChangeLog.sTaskCaption);
//    if frmLaborChangeLog.sTaskCode <> '' then FieldValues['Task_Code'] := (frmLaborChangeLog.sTaskCode);
//    if frmLaborChangeLog.sTaskSplit <> '' then FieldValues['Task_Split'] := (frmLaborChangeLog.sTaskSplit);
//    if frmLaborChangeLog.sConstType <> '' then FieldValues['Construction_Type'] := (frmLaborChangeLog.sConstType);
//    if frmLaborChangeLog.sQtyID <> '' then FieldValues['Quantity_ID'] := StrToInt(frmLaborChangeLog.sQtyID);
//    if frmLaborChangeLog.sFinishComplete <> '' then FieldValues['Finish_Complete'] := (frmLaborChangeLog.sFinishComplete);
//    if frmLaborChangeLog.sUnitType <> '' then FieldValues['UnitType'] := (frmLaborChangeLog.sUnitType);
//    if frmLaborChangeLog.sCompletedType <> '' then FieldValues['CompletedType'] := (frmLaborChangeLog.sCompletedType);
////    FieldValues['Active'] := (frmLaborChangeLog.bActive);
//    if frmLaborChangeLog.sComments <> '' then FieldValues['Comments'] := (frmLaborChangeLog.sComments);
//    if frmLaborChangeLog.sCritical <> '' then FieldValues['Critical'] := (frmLaborChangeLog.sCritical);
//    if frmLaborChangeLog.sActive <> '' then FieldValues['Active'] := (frmLaborChangeLog.sActive);
//    if frmLaborChangeLog.sSchedField <> '' then FieldValues['Schedule_Field'] := (frmLaborChangeLog.sSchedField);
//    if frmLaborChangeLog.sSchedVar <> '' then FieldValues['Schedule_Var'] := (frmLaborChangeLog.sSchedVar);
//    end;
//
//  frmLaborChangeLog.btnPost.Enabled := True;
//  frmLaborChangeLog.btnCancel.Enabled := True;
end;

procedure TdmMfgQuantities.qryMasterHistoryAfterInsert(DataSet: TDataSet);
begin
  frmLoadJobsForm.btnPost.Enabled := True;
  frmLoadJobsForm.btnCancel.Enabled := True;
end;

procedure TdmMfgQuantities.qryPartsEditAfterInsert(DataSet: TDataSet);
begin
  if frmMfgScoreForm.sType = 'Punch List' then
  with DataSet do
  begin
    FieldValues['JobID']  := frmMfgScoreForm.sJobID;
    FieldValues['JobNum'] := frmMfgScoreForm.edJobNum.Text;
    FieldValues['Part']   := frmMfgScoreForm.edPart.Text;
    FieldValues['Type']       := 'Punch List';
    FieldValues['LoggedInDate']   := DateToStr(Now);
    FieldValues['LoggedInBy']     := gasBinder.UserID;
  end;

  if frmMfgScoreForm.sType <> 'Punch List' then
  with DataSet do
  begin
    FieldValues['wonum']  := frmMfgScoreForm.sWoNum;
    FieldValues['LoggedInDate']   := DateToStr(Now);
    FieldValues['LoggedInBy']   := gasBinder.UserID;
  end;
  frmMfgScoreForm.btnPost.Enabled    := True;
  frmMfgScoreForm.btnCancel.Enabled  := True;
end;

procedure TdmMfgQuantities.qryRemakeDoorOrderingFinishAfterInsert(
  DataSet: TDataSet);
begin
  // get next PO# from NextWONumber table
  with dmMfgQuantities.qrySearch2 do
  begin
    sql.Clear;
    sql.Add('Select * from NextWONumber where UserID = ''Remakes'' ');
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
  with dmMfgQuantities.qrySearch2 do
  begin
    Edit;
    FieldByName('NextWONum').AsInteger := StrToInt(sNextPOnum) + 1;
    Post;
  end;
end;

procedure TdmMfgQuantities.qryShopScorecardAfterEdit(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['KeyID']  := frmWorkorderScorecard.JobID;
    FieldValues['Type']   := 'Shop';
  end;
end;

procedure TdmMfgQuantities.qryShopScorecardAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['KeyID']  := frmWorkorderScorecard.JobID;
    FieldValues['Type']   := 'Shop';
  end;
end;

procedure TdmMfgQuantities.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmManufQuantities.SetDBServer(' + strDBServer + ')';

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
  AppLog.Msg := '  EXIT dmManufQuantities.SetDBServer(' + strDBServer + ')';
end;

end.

