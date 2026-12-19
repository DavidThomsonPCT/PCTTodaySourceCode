unit ufrmSampleDoor;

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
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid;

type
  TfrmSampleDoor = class(TForm)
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
    edtContractor: TcxDBTextEdit;
    edtLeadProvider: TcxDBTextEdit;
    edtCustomerExpectedDelivery: TcxDBDateEdit;
    cxLabel12: TcxLabel;
    cxLabel13: TcxLabel;
    edtLoggedIn: TcxDBDateEdit;
    edtLoggedInBy: TcxDBTextEdit;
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
    cxLabel18: TcxLabel;
    edtFinishType: TcxDBTextEdit;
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
    btnPrint: TToolButton;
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
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datCustomTeamLogBeforePost(DataSet: TDataSet);
    procedure datPCJobDataAfterOpen(DataSet: TDataSet);
    procedure datTasksQtyNewRecord(DataSet: TDataSet);
    procedure btnPostMfgClick(Sender: TObject);
  private
    FUserID: String;
    FJobID: integer;
    procedure GetLongLeadData(var aLongLeadMaterial, aLongLeadComments: String);
    procedure UpdateTasks;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmSampleDoor: TfrmSampleDoor;

implementation

uses udmSampleDoors;

{$R *.dfm}

const
  REVIEW_PARTID = 5;
  REVIEW_LABORID = 443;

procedure TfrmSampleDoor.acCancelExecute(Sender: TObject);
begin
  datPCJobData.Cancel;
  datCustomTeamLog.Cancel;
  Close;
end;

procedure TfrmSampleDoor.acSaveExecute(Sender: TObject);
begin
  if datPCJobData.State in [dsEdit, dsInsert] then datPCJobData.Post;
  if datCustomTeamLog.State in [dsEdit, dsInsert] then datCustomTeamLog.Post;
end;

procedure TfrmSampleDoor.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datPCJobData.Active and (datPCJobData.State in [dsEdit, dsInsert])) or
     (datCustomTeamLog.Active and (datCustomTeamLog.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSampleDoor.btnPostMfgClick(Sender: TObject);
var
  sLongLeadMaterial, sLongLeadComments: string;
  iErrors: integer;
begin
  try
    GetLongLeadData(sLongLeadMaterial, sLongLeadComments);

    if datPartsQty.State in [dsEdit, dsInsert] then datPartsQty.Post;
    if datPartsQty.ChangeCount > 0 then
    begin
      dmSampleDoors.conMPCS.StartTransaction;
      iErrors := datPartsQty.ApplyUpdates;
      if iErrors = 0 then
      begin
        datPartsQty.CommitUpdates;
        dmSampleDoors.conMPCS.Commit;
      end
      else
      dmSampleDoors.conMPCS.Rollback;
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

procedure TfrmSampleDoor.datCustomTeamLogBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('Finalized_Sales_Amount').AsCurrency := 0;
  DataSet.FieldByName('LF_Size_Final').AsInteger := 0;
  DataSet.FieldByName('Services').AsString := 'Will- Call';
  DataSet.FieldByName('Construction_Type').AsString := 'Samples';
end;

procedure TfrmSampleDoor.datPCJobDataAfterOpen(DataSet: TDataSet);
begin
  edtSiteReadyDate.Enabled := DataSet.FieldByName('Closed_by_Mfg').IsNull;
  edtMfg_Start.Enabled := DataSet.FieldByName('Closed_by_Mfg').IsNull;
  edtCommittedDeliveryDate.Enabled := DataSet.FieldByName('Closed_by_Mfg').IsNull;
end;

procedure TfrmSampleDoor.datTasksQtyNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmSampleDoor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datPCJobData.State in [dsEdit, dsinsert]) or (datCustomTeamLog.State in [dsEdit, dsinsert]) then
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

procedure TfrmSampleDoor.FormShow(Sender: TObject);
begin
  datPCJobData.Close;
  datPCJobData.Open;

  datCustomTeamLog.Close;
  datCustomTeamLog.Open;
end;

procedure TfrmSampleDoor.GetLongLeadData(var aLongLeadMaterial,
  aLongLeadComments: String);
begin
  if (datPartsQty.Active) and (datPartsQty.Locate('PartID',REVIEW_PARTID,[])) then
  begin
    if datPartsQty.FieldByName('TotalPartQty').AsFloat > 0 then
      aLongLeadMaterial := '1'
    else
      aLongLeadMaterial := '0';

    aLongLeadComments := datPartsQty.FieldByName('Comments').AsString;
  end
  else
  begin
    aLongLeadMaterial := '0';
  end;
end;

procedure TfrmSampleDoor.UpdateTasks;
var
  PartsQtyID: integer;
  JobID: integer;
  LaborID: integer;
  PartID: integer;
  iErrors: integer;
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
        datTasksQty.Post;
      end;
      qryPartsTasks.Next;
    end;
    datPartsQty.Next;
  end;
  if datTasksQty.State in [dsEdit, dsInsert] then datTasksQty.Post;
  if datTasksQty.ChangeCount > 0 then
  begin
    dmSampleDoors.conMPCS.StartTransaction;
    iErrors := datTasksQty.ApplyUpdates;
    if iErrors = 0 then
    begin
      datTasksQty.CommitUpdates;
      dmSampleDoors.conMPCS.Commit;
    end
    else
    dmSampleDoors.conMPCS.Rollback;
  end;
end;

end.



