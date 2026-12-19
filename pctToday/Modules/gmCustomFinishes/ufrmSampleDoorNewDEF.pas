unit ufrmSampleDoorNewDEF;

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
  frxClass, dxUIAClasses, frxDBSet, System.Math, cxLookupEdit, cxDBLookupEdit;

type
  TfrmSampleDoorNewDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsSampleJobData: TDataSource;
    ToolButton1: TToolButton;
    pnlSampleDoorsGridFD: TJvCaptionPanel;
    datSampleJobData: TFDQuery;
    datSampleCustomTeamLog: TFDQuery;
    dsSampleCustomTeamLog: TDataSource;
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
    procedure datSampleJobDataAfterPost(DataSet: TDataSet);
    procedure datSampleJobDataNewRecord(DataSet: TDataSet);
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
    FDueDate: TDateTime;
    procedure GetSampleJobData(const aJobID: integer);
    procedure GetPartsQty(const aJobID: integer);
    procedure GetTasksQty(const aJobID: integer);
    procedure UpdateTasks;
    function GetDate(aDate: TDateTime; aDays: integer): TDateTime;
    function GetNextPart(): String;
    function IsEmptyDate(const aDate:TDateTime): Boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property DoorCount: integer read FDoorCount write FDoorCount;
    property CCID: integer read FCCID write FCCID;
    property NewSampleJobID: integer read FNewSampleJobID write FNewSampleJobID;
    property DueDate: TDateTime read FDueDate write FDueDate;
  end;

var
  frmSampleDoorNewDEF: TfrmSampleDoorNewDEF;

implementation

uses udmCustomFinishes;

{$R *.dfm}

const
  REVIEW_PARTID = 877;
  REVIEW_LABORID = 443;

procedure TfrmSampleDoorNewDEF.acCancelExecute(Sender: TObject);
begin
  datSampleJobData.Cancel;
  datSampleCustomTeamLog.Cancel;
  Close;
end;

procedure TfrmSampleDoorNewDEF.acSaveExecute(Sender: TObject);
begin
  if datSampleJobData.State in dsEditModes then datSampleJobData.Post;
  if datSampleCustomTeamLog.State in dsEditModes then datSampleCustomTeamLog.Post;
  Close;
end;

procedure TfrmSampleDoorNewDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSampleJobData.Active and (datSampleJobData.State in dsEditModes)) or
     (datSampleCustomTeamLog.Active and (datSampleCustomTeamLog.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSampleDoorNewDEF.btnPostMfgClick(Sender: TObject);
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
    qryTasksQty.ParamByName('JobID').AsInteger := FNewSampleJobID;
    qryTasksQty.Open;

    // Create 'Dummy' Manuf_Job_Quantities record
    cmdCreateManufJobQuantities.ParamByName('JobID').AsInteger := FNewSampleJobID;
    cmdCreateManufJobQuantities.Execute;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmSampleDoorNewDEF.datPartsQtyNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FNewSampleJobID;
  DataSet.FieldByName('PartID').AsInteger := REVIEW_PARTID;
  DataSet.FieldByName('TotalPartQty').AsInteger := FDoorCount;
end;

procedure TfrmSampleDoorNewDEF.datSampleJobDataAfterPost(DataSet: TDataSet);
begin
  FNewSampleJobID := DataSet.FieldByName('ID').AsInteger;

  datSampleCustomTeamLog.Close;
  datSampleCustomTeamLog.ParamByName('JobID').AsInteger := FNewSampleJobID;
  datSampleCustomTeamLog.Open;
  if datSampleCustomTeamLog.RecordCount = 0 then
  begin
    datSampleCustomTeamLog.Insert;
    datSampleCustomTeamLog.FieldByName('jobnum').AsInteger := FNewSampleJobID;
    datSampleCustomTeamLog.FieldByName('bidtype').AsString := 'Samples';
    datSampleCustomTeamLog.FieldByName('Number_Of_Units').AsInteger := 1;
    datSampleCustomTeamLog.FieldByName('loggedin').AsDateTime := Now;
    datSampleCustomTeamLog.FieldByName('LoggedInBy').AsString := FUserID;
    datSampleCustomTeamLog.FieldByName('Lead_Provider').AsString := edtLeadProvider.Text;
    datSampleCustomTeamLog.Post;
  end;
end;

procedure TfrmSampleDoorNewDEF.datSampleJobDataNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Job_Location').AsString := 'Will Call';
  DataSet.FieldByName('JobNum').AsInteger := 999;
  DataSet.FieldByName('AddOnPart').AsString := GetNextPart();
  DataSet.FieldByName('Department').AsString := 'Samples';
  DataSet.FieldByName('Part').AsString := DataSet.FieldByName('AddOnPart').AsString;
  if not(IsEmptyDate(FDueDate)) then
  begin
    DataSet.FieldByName('Site_Ready_Date').AsDateTime := FDueDate;
    DataSet.FieldByName('Committed_Delivery_Date').AsDateTime := FDueDate;
  end;
  DataSet.FieldByName('Sales_Initial').AsString := 'PT';
  DataSet.FieldByName('Finalized_Sales_Amount').AsCurrency := 0;
  DataSet.FieldByName('Construction_Type').AsString := 'Samples';
  DataSet.FieldByName('Services').AsString := 'Will-Call';
  DataSet.FieldByName('LF_Size_Final').AsInteger := 0;

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  DataSet.FieldByName('ContractorID').AsInteger := qryJobInfo.FieldByName('ContractorID').AsInteger;
  DataSet.FieldByName('Contractor').AsString := qryJobInfo.FieldByName('Contractor').AsString;

  qryRequestInfo.Close;
  qryRequestInfo.ParamByName('CCID').AsInteger := FCCID;
  qryRequestInfo.Open();

  if DataSet.State in dsEditModes then datSampleJobData.Edit;

  if FDoorCount > 1 then
    DataSet.FieldByName('Job_Name').AsString := 'Samples: '+IntToStr(FDoorCount)+' Doors'
  else
    DataSet.FieldByName('Job_Name').AsString := 'Samples: '+IntToStr(FDoorCount)+' Door';
  DataSet.FieldByName('Customer_Expected_Delivery').AsDateTime := GetDate(qryRequestInfo.FieldByName('LoggedDate').AsDateTime, 14);
  DataSet.FieldByName('Comments').AsString :=
    'Job# '+ qryJobInfo.FieldByName('JobNumPart').AsString+CHR(10)+
    'CC# '+qryRequestInfo.FieldByName('PCT_CC_Num').AsString;

  if not(qryRequestInfo.FieldByName('LoggedDate').IsNull) then
  begin
    DataSet.FieldByName('Green_Folder_Completed').AsDateTime :=  qryRequestInfo.FieldByName('LoggedDate').AsDateTime;
    DataSet.FieldByName('Deposit_Received').AsDateTime := qryRequestInfo.FieldByName('LoggedDate').AsDateTime;
    DataSet.FieldByName('Finalized_Sales').AsDateTime := qryRequestInfo.FieldByName('LoggedDate').AsDateTime;
  end;

  DataSet.FieldByName('Finish_Type').AsString := qryRequestInfo.FieldByName('PCT_CC_Num').AsString;

  if qryRequestInfo.FieldByName('WoodType').AsString = 'Custom' then
    DataSet.FieldByName('Wood_Type_Final').AsString := qryRequestInfo.FieldByName('CustomMaterialName').AsString
  else
    DataSet.FieldByName('Wood_Type_Final').AsString := qryRequestInfo.FieldByName('WoodType').AsString;

//  DataSet.FieldByName('Site_Ready_Date').AsDateTime :=  qryJobInfo.FieldByName('Customer_Expected_Delivery').AsDateTime;
  DataSet.FieldByName('Mfg_Start').AsDateTime := GetDate(Now, 7);
//  DataSet.FieldByName('Committed_Delivery_Date').AsDateTime :=  qryJobInfo.FieldByName('Customer_Expected_Delivery').AsDateTime;
  DataSet.FieldByName('ContractorID').AsInteger := qryJobInfo.FieldByName('ContractorID').AsInteger; // 6;

  edtLeadProvider.Text := qryJobInfo.FieldByName('Sales_Initial').AsString;

  qryJobInfo.Close;
  qryRequestInfo.Close;
end;

procedure TfrmSampleDoorNewDEF.datTasksQtyNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FNewSampleJobID;
  DataSet.FieldByName('PartID').AsInteger := REVIEW_PARTID;
end;

procedure TfrmSampleDoorNewDEF.edtGreenFolderCompletedPropertiesValidate(
  Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption;
  var Error: Boolean);
begin
  if (TcxDBDateEdit(Sender).EditingValue > Now) or (DisplayValue  > Now) then
  begin
    MessageDlg('Future dates are not allowed.', mtWarning, [mbOK], 0);
    Error := True;
  end;
end;

procedure TfrmSampleDoorNewDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datSampleJobData.State in dsEditModes) or (datSampleJobData.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      datSampleJobData.Post;
      datSampleCustomTeamLog.Post;
    end
    else
    begin
      datSampleJobData.Cancel;
      datSampleCustomTeamLog.Cancel;
    end;
  end;
end;

procedure TfrmSampleDoorNewDEF.FormShow(Sender: TObject);
begin
  qryContractors.Close;
  qryContractors.Open();

  qryEngineeringParts.Close;
  qryEngineeringParts.Open();

  qryPartsTasks.Close;
  qryPartsTasks.Open();

  GetSampleJobData(FNewSampleJobID);

  edtLogInBy.Text := FUserID;
  edtLogInDate.Text := FormatDateTime('mm/dd/yy', Now)
end;

function TfrmSampleDoorNewDEF.GetDate(aDate: TDateTime; aDays: integer): TDateTime;
begin
  qryGetDate.Close;
  qryGetDate.ParamByName('Date').AsDateTime := aDate;
  qryGetDate.ParamByName('Days').AsInteger := aDays;
  qryGetDate.Open();
  Result := qryGetDate.FieldByName('CalendarDays').AsDateTime;
  qryGetDate.Close;
end;

procedure TfrmSampleDoorNewDEF.GetSampleJobData(const aJobID: integer);
begin
  datSampleJobData.Close;
  datSampleJobData.ParamByName('JobID').AsInteger := aJobID;
  datSampleJobData.Open;
  if datSampleJobData.RecordCount = 0 then
  begin
    datSampleJobData.Insert;
    datSampleJobData.Post;
  end;
  GetPartsQty(aJobID);
  GetTasksQty(aJobID);
end;

function TfrmSampleDoorNewDEF.GetNextPart: String;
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

procedure TfrmSampleDoorNewDEF.GetPartsQty(const aJobID: integer);
begin
  datPartsQty.Close;
  datPartsQty.ParamByName('JobID').Value := aJobID;
  datPartsQty.Open;
  datPartsQty.Insert;
end;

procedure TfrmSampleDoorNewDEF.GetTasksQty(const aJobID: integer);
begin
  datTasksQty.Close;
  datTasksQty.Open;
  datTasksQty.Insert;

  qryTasksQty.Close;
  qryTasksQty.ParamByName('JobID').Value := aJobID;
  qryTasksQty.Open;
end;

function TfrmSampleDoorNewDEF.IsEmptyDate(const aDate: TDateTime): Boolean;
begin
  Result := SameValue(ADate, 0.0, 1E-10);
end;

procedure TfrmSampleDoorNewDEF.UpdateTasks;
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
  datTasksQty.ParamByName('JobID').AsInteger := FNewSampleJobID;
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



