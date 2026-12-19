unit ufrmSampleDoorDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLabel, cxCurrencyEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxDBLookupComboBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, frCoreClasses,
  frxClass, dxUIAClasses, frxDBSet, cxLookupEdit, cxDBLookupEdit;

type
  TfrmSampleDoorDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsPCJobData: TDataSource;
    ToolButton1: TToolButton;
    pnlSampleDoorsGridFD: TJvCaptionPanel;
    datPCJobData: TFDQuery;
    datCustomTeamLog: TFDQuery;
    dsCustomTeamLog: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    cxLabel11: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtSalesInitial: TcxDBTextEdit;
    edtNumberOfUnits: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtBidType: TcxDBTextEdit;
    edtCustomerExpectedDelivery: TcxDBDateEdit;
    cxLabel12: TcxLabel;
    cxLabel13: TcxLabel;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    cxLabel14: TcxLabel;
    edtGreenFolderCompleted: TcxDBDateEdit;
    cxLabel15: TcxLabel;
    edtDepartment: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edtFinishTypeAgain: TcxDBTextEdit;
    cxLabel16: TcxLabel;
    edtDepositReceived: TcxDBDateEdit;
    cxLabel17: TcxLabel;
    edtFinalizedSales: TcxDBDateEdit;
    cxLabel19: TcxLabel;
    edtWoodTypeFinal: TcxDBTextEdit;
    cxLabel20: TcxLabel;
    edtFinalizedSalesAmount: TcxDBCurrencyEdit;
    cxLabel21: TcxLabel;
    edtServices: TcxDBTextEdit;
    cxLabel22: TcxLabel;
    edtLFSizeFinal: TcxDBCurrencyEdit;
    cxLabel23: TcxLabel;
    edtConstructionType: TcxDBTextEdit;
    cxLabel24: TcxLabel;
    edtSiteReadyDate: TcxDBDateEdit;
    cxLabel25: TcxLabel;
    edtMfg_Start: TcxDBDateEdit;
    cxLabel26: TcxLabel;
    edtCommittedDeliveryDate: TcxDBDateEdit;
    cxLabel27: TcxLabel;
    edtClosedbyMfg: TcxDBDateEdit;
    qryPartsTasks: TFDQuery;
    qryEngineeringParts: TFDQuery;
    qryTasksQty: TFDQuery;
    datTasksQty: TFDQuery;
    datPartsQty: TFDQuery;
    dsPartsQty: TDataSource;
    dsTasksQty: TDataSource;
    dsqryTasksQty: TDataSource;
    dsEngineeringParts: TDataSource;
    dsPartsTasks: TDataSource;
    pnlParts: TPanel;
    grdPartsQty: TcxGrid;
    tvPartsQty: TcxGridDBTableView;
    tvPartsQtyPartsQtyID: TcxGridDBColumn;
    tvPartsQtyJobID: TcxGridDBColumn;
    tvPartsQtyPartID: TcxGridDBColumn;
    tvPartsQtyTotalPartQty: TcxGridDBColumn;
    tvPartsQtyComments: TcxGridDBColumn;
    tvTasks: TcxGridDBTableView;
    tvTasksJobID: TcxGridDBColumn;
    tvTasksPartID: TcxGridDBColumn;
    tvTasksLaborID: TcxGridDBColumn;
    tvTasksDepartment: TcxGridDBColumn;
    tvTasksWorkCell: TcxGridDBColumn;
    tvTasksTask_Group: TcxGridDBColumn;
    tvTasksTask_Type: TcxGridDBColumn;
    tvTasksTotalTaskQty: TcxGridDBColumn;
    tvTasksCompletedTaskQty: TcxGridDBColumn;
    tvTasksRemainingTaskQty: TcxGridDBColumn;
    tvTasksPercentComplete: TcxGridDBColumn;
    tvTasksTotalBaselineHours: TcxGridDBColumn;
    tvTasksPart: TcxGridDBColumn;
    tvTasksPartType: TcxGridDBColumn;
    tvTasksSort_Dept: TcxGridDBColumn;
    tvTasksWorkStation: TcxGridDBColumn;
    lvPartsQty: TcxGridLevel;
    lvTasks: TcxGridLevel;
    btnPostMfg: TButton;
    cmdCreateManufJobQuantities: TFDCommand;
    cxLabel28: TcxLabel;
    edtShipped: TcxDBDateEdit;
    cxLabel18: TcxLabel;
    mComments: TcxDBMemo;
    qryJobInfo: TFDQuery;
    qryRequestInfo: TFDQuery;
    qryGetDate: TFDQuery;
    qryGetNextPart: TFDQuery;
    edtLeadProvider: TcxTextEdit;
    edtLogInBy: TcxTextEdit;
    edtLogInDate: TcxTextEdit;
    qryContractors: TFDQuery;
    dsContractors: TDataSource;
    cbContractorID: TcxDBLookupComboBox;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datTasksQtyNewRecord(DataSet: TDataSet);
    procedure btnPostMfgClick(Sender: TObject);
    procedure datPCJobDataAfterPost(DataSet: TDataSet);
    procedure datPCJobDataNewRecord(DataSet: TDataSet);
    procedure datPartsQtyNewRecord(DataSet: TDataSet);
    procedure edtGreenFolderCompletedPropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
  private
    FUserID: String;
    FJobID: integer;
    FDoorCount: integer;
    FCCID: integer;
    FNewSampleJobID: integer;
    FContractorID : integer;
    FContractor : String;
    procedure GetJobData(const aJobID: integer);
    procedure GetPartsQty(const aJobID: integer);
    procedure GetTasksQty(const aJobID: integer);
    procedure UpdateTasks;
    procedure SampleDefaultData;
    function GetDate(aDate: TDateTime; aDays: integer): TDateTime;
    function GetNextPart(): String;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property DoorCount: integer read FDoorCount write FDoorCount;
    property CCID: integer read FCCID write FCCID;
    property NewSampleJobID: integer read FNewSampleJobID write FNewSampleJobID;
  end;

var
  frmSampleDoorDEF: TfrmSampleDoorDEF;

implementation

uses udmCustomFinishes;

{$R *.dfm}

const
  REVIEW_PARTID = 877;
  REVIEW_LABORID = 443;

procedure TfrmSampleDoorDEF.acCancelExecute(Sender: TObject);
begin
  datPCJobData.Cancel;
  datCustomTeamLog.Cancel;
//  GetJobData(FJobID);
//  Close;
end;

procedure TfrmSampleDoorDEF.acSaveExecute(Sender: TObject);
begin
  if datPCJobData.State in dsEditModes then datPCJobData.Post;
  if datCustomTeamLog.State in dsEditModes then datCustomTeamLog.Post;
  Close;
//  GetJobData(FJobID);
end;

procedure TfrmSampleDoorDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datPCJobData.Active and (datPCJobData.State in dsEditModes)) or
     (datCustomTeamLog.Active and (datCustomTeamLog.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSampleDoorDEF.btnPostMfgClick(Sender: TObject);
var
  iErrors: integer;
begin
  try
    if datPartsQty.State in dsEditModes then datPartsQty.Post;
    if datPartsQty.ChangeCount > 0 then
    begin
      dmCustomFinishes.conMPCS.StartTransaction;
      iErrors := datPartsQty.ApplyUpdates;
      if iErrors = 0 then
      begin
        datPartsQty.CommitUpdates;
        dmCustomFinishes.conMPCS.Commit;
      end
      else
      dmCustomFinishes.conMPCS.Rollback;
    end;

    datPartsQty.Refresh;

    UpdateTasks;

    qryTasksQty.Close;
    qryTasksQty.ParamByName('JobID').AsInteger := FJobID;
    qryTasksQty.Open;

    // Create 'Dummy' Manuf_Job_Quantities record
    cmdCreateManufJobQuantities.ParamByName('JobID').AsInteger := FJobID;
    cmdCreateManufJobQuantities.Execute;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmSampleDoorDEF.datPartsQtyNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('PartID').AsInteger := REVIEW_PARTID;
  DataSet.FieldByName('TotalPartQty').AsInteger := FDoorCount;
end;

procedure TfrmSampleDoorDEF.datPCJobDataAfterPost(DataSet: TDataSet);
begin
  FJobID := DataSet.FieldByName('ID').AsInteger;
  NewSampleJobID := FJobID;

  datCustomTeamLog.Close;
  datCustomTeamLog.ParamByName('JobID').AsInteger := FJobID;
  datCustomTeamLog.Open;
  if datCustomTeamLog.RecordCount = 0 then
  begin
    datCustomTeamLog.Insert;
    datCustomTeamLog.FieldByName('jobnum').AsInteger := FJobID;
    datCustomTeamLog.FieldByName('bidtype').AsString := 'Samples';
    datCustomTeamLog.FieldByName('Number_Of_Units').AsInteger := 1;
    datCustomTeamLog.FieldByName('loggedin').AsDateTime := Now;
    datCustomTeamLog.FieldByName('LoggedInBy').AsString := FUserID;
    datCustomTeamLog.FieldByName('Lead_Provider').AsString := edtLeadProvider.Text;
    datCustomTeamLog.Post;
  end;
end;

procedure TfrmSampleDoorDEF.datPCJobDataNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('Contractor').AsString := FContractor; // 'Precision Cabinets';
  DataSet.FieldByName('Job_Location').AsString := 'Will Call';
  DataSet.FieldByName('JobNum').AsInteger := 999;
  DataSet.FieldByName('AddOnPart').AsString := GetNextPart();
  DataSet.FieldByName('Department').AsString := 'Samples';
  DataSet.FieldByName('Part').AsString := DataSet.FieldByName('AddOnPart').AsString;
end;

procedure TfrmSampleDoorDEF.datTasksQtyNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('PartID').AsInteger := REVIEW_PARTID;
end;

procedure TfrmSampleDoorDEF.edtGreenFolderCompletedPropertiesValidate(
  Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption;
  var Error: Boolean);
begin
  if (TcxDBDateEdit(Sender).EditingValue > Now) or (DisplayValue  > Now) then
  begin
    MessageDlg('Future dates are not allowed.', mtWarning, [mbOK], 0);
    Error := True;
  end;
end;

procedure TfrmSampleDoorDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datPCJobData.State in dsEditModes) or (datCustomTeamLog.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      datPCJobData.Post;
      datCustomTeamLog.Post;
    end
    else
    begin
      datPCJobData.Cancel;
      datCustomTeamLog.Cancel;
    end;
  end;
end;

procedure TfrmSampleDoorDEF.FormShow(Sender: TObject);
begin
  qryContractors.Close;
  qryContractors.Open();

  qryEngineeringParts.Close;
  qryEngineeringParts.Open();

  qryPartsTasks.Close;
  qryPartsTasks.Open();

  GetJobData(FJobID);

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  edtLeadProvider.Text := qryJobInfo.FieldByName('Sales_Initial').AsString;

  FContractorID := qryJobInfo.FieldByName('ContractorID').AsInteger;
  FContractor := qryJobInfo.FieldByName('Contractor').AsString;

  qryJobInfo.Close;

  edtLogInBy.Text := FUserID;
  edtLogInDate.Text := FormatDateTime('mm/dd/yy', Now)
end;

function TfrmSampleDoorDEF.GetDate(aDate: TDateTime; aDays: integer): TDateTime;
begin
  qryGetDate.Close;
  qryGetDate.ParamByName('Date').AsDateTime := aDate;
  qryGetDate.ParamByName('Days').AsInteger := aDays;
  qryGetDate.Open();
  Result := qryGetDate.FieldByName('CalendarDays').AsDateTime;
  qryGetDate.Close;
end;

procedure TfrmSampleDoorDEF.GetJobData(const aJobID: integer);
begin
  datPCJobData.Close;
  datPCJobData.ParamByName('JobID').AsInteger := aJobID;
  datPCJobData.Open;
  if datPCJobData.RecordCount = 0 then
  begin
    datPCJobData.Insert;
    SampleDefaultData;
  end;
  GetPartsQty(aJobID);
  GetTasksQty(aJobID);
end;

function TfrmSampleDoorDEF.GetNextPart: String;
begin
  Result := '';
  qryGetNextPart.Close;
  qryGetNextPart.Open();
  if qryGetNextPart.RecordCount = 1 then
  begin
    Result := IntToStr(qryGetNextPart.FieldByName('AddOnPart').AsInteger + 1);
  end;
  qryGetNextPart.Close;
end;

procedure TfrmSampleDoorDEF.GetPartsQty(const aJobID: integer);
begin
  datPartsQty.Close;
  datPartsQty.ParamByName('JobID').Value := aJobID;
  datPartsQty.Open;
  if datPartsQty.RecordCount = 0 then datPartsQty.Insert;
end;

procedure TfrmSampleDoorDEF.GetTasksQty(const aJobID: integer);
begin
  datTasksQty.Close;
  datTasksQty.ParamByName('JobID').Value := aJobID;
  datTasksQty.Open;
  if datTasksQty.RecordCount = 0 then datPartsQty.Insert;

  qryTasksQty.Close;
  qryTasksQty.ParamByName('JobID').Value := aJobID;
  qryTasksQty.Open;
end;

procedure TfrmSampleDoorDEF.SampleDefaultData;
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  qryRequestInfo.Close;
  qryRequestInfo.ParamByName('CCID').AsInteger := FCCID;
  qryRequestInfo.Open();


  if FDoorCount > 1 then
    datPCJobData.FieldByName('Job_Name').AsString := 'Samples: '+IntToStr(FDoorCount)+' Doors'
  else
    datPCJobData.FieldByName('Job_Name').AsString := 'Samples: '+IntToStr(FDoorCount)+' Door';
  datPCJobData.FieldByName('Customer_Expected_Delivery').AsDateTime := GetDate(qryRequestInfo.FieldByName('LoggedDate').AsDateTime, 14);
  datPCJobData.FieldByName('Comments').AsString :=
    'Job# '+ qryJobInfo.FieldByName('JobNumPart').AsString+CHR(10)+
    'CC# '+qryRequestInfo.FieldByName('PCT_CC_Num').AsString;

  if not(qryRequestInfo.FieldByName('LoggedDate').IsNull) then
  begin
    datPCJobData.FieldByName('Green_Folder_Completed').AsDateTime :=  qryRequestInfo.FieldByName('LoggedDate').AsDateTime;
    datPCJobData.FieldByName('Deposit_Received').AsDateTime := qryRequestInfo.FieldByName('LoggedDate').AsDateTime;
    datPCJobData.FieldByName('Finalized_Sales').AsDateTime := qryRequestInfo.FieldByName('LoggedDate').AsDateTime;
  end;

  datPCJobData.FieldByName('Finish_Type').AsString := qryRequestInfo.FieldByName('PCT_CC_Num').AsString;
  datPCJobData.FieldByName('Wood_Type_Final').AsString := qryRequestInfo.FieldByName('WoodType').AsString;
  datPCJobData.FieldByName('Site_Ready_Date').AsDateTime :=  qryJobInfo.FieldByName('Customer_Expected_Delivery').AsDateTime;
  datPCJobData.FieldByName('Mfg_Start').AsDateTime := GetDate(Now, 7);
  datPCJobData.FieldByName('Committed_Delivery_Date').AsDateTime :=  qryJobInfo.FieldByName('Customer_Expected_Delivery').AsDateTime;

  qryJobInfo.Close;
  qryRequestInfo.Close;
end;

procedure TfrmSampleDoorDEF.UpdateTasks;
var
  PartsQtyID: integer;
  JobID: integer;
  LaborID: integer;
  PartID: integer;
  iErrors: integer;
  Department: String;
begin
  // for each PartsQty, get PartsTasks,
  datTasksQty.Close;
  datTasksQty.ParamByName('JobID').AsInteger := FJobID;
  datTasksQty.Open;

  datPartsQty.First;
  while not datPartsQty.eof do
  begin
    qryPartsTasks.Close;
    qryPartsTasks.ParamByName('PartID').AsInteger := datPartsQty.FieldByName('PartID').AsInteger;
    qryPartsTasks.Open;
    qryPartsTasks.First;
    while not qryPartsTasks.eof do
    begin
      PartsQtyID := datPartsQty.FieldByName('PartsQtyID').AsInteger;
      JobID := datPartsQty.FieldByName('JobID').AsInteger;
      LaborID := qryPartsTasks.FieldByName('LaborID').AsInteger;
      PartID := datPartsQty.FieldByName('PartID').AsInteger;
      Department := qryPartsTasks.FieldByName('Department').AsString;

      if datTasksQty.Locate('PartsQtyID;JobID;Task_ID',VarArrayOf([PartsQtyID,JobID,LaborID]),[]) then
      begin
        datTasksQty.Edit;
        datTasksQty.FieldByName('TotalQty').AsFloat := datPartsQty.FieldByName('TotalPartQty').AsFloat;
        datTasksQty.Post;
      end
      else
      begin
        datTasksQty.Insert;
        datTasksQty.FieldByName('JobID').AsInteger := JobID;
        datTasksQty.FieldByName('TotalQty').AsFloat := datPartsQty.FieldByName('TotalPartQty').AsFloat;
        datTasksQty.FieldByName('PartsQtyID').AsInteger := PartsQtyID;
        datTasksQty.FieldByName('PartID').AsInteger := PartID;
        datTasksQty.FieldByName('Task_ID').AsInteger := LaborID;
        datTasksQty.FieldByName('Department').AsString := Department;
        datTasksQty.Post;
      end;
      qryPartsTasks.Next;
    end;
    datPartsQty.Next;
  end;
  if datTasksQty.State in [dsEdit, dsInsert] then datTasksQty.Post;
  if datTasksQty.ChangeCount > 0 then
  begin
    dmCustomFinishes.conMPCS.StartTransaction;
    iErrors := datTasksQty.ApplyUpdates;
    if iErrors = 0 then
    begin
      datTasksQty.CommitUpdates;
      dmCustomFinishes.conMPCS.Commit;
    end
    else
    dmCustomFinishes.conMPCS.Rollback;
  end;
end;

end.



