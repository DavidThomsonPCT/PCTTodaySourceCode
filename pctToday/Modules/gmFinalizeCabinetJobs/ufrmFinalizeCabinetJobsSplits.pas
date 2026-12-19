unit ufrmFinalizeCabinetJobsSplits;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, dxUIAClasses,
  cxContainer, Vcl.StdCtrls, cxLabel, System.UITypes;

type
  TfrmFinalizeCabinetJobsSplits = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlLookups: TJvCaptionPanel;
    tvSplits: TcxGridDBTableView;
    lvSplits: TcxGridLevel;
    grdSplits: TcxGrid;
    datSplits: TFDQuery;
    dsSplits: TDataSource;
    Panel1: TPanel;
    cxLabel1: TcxLabel;
    edtSplitCount: TcxCurrencyEdit;
    btnSplit: TButton;
    tvSplitsJobNum: TcxGridDBColumn;
    qryParts: TFDQuery;
    datPCJobData: TFDQuery;
    datCustomTeamLog: TFDQuery;
    cmdCopyChangeLog: TFDCommand;
    qrySplit: TFDQuery;
    updSetNoBid: TFDCommand;
    tvSplitsNewUpdate: TcxGridDBColumn;
    updJobPart: TFDCommand;
    tvSplitsAddOnPart: TcxGridDBColumn;
    tvSplitsCalcPart: TcxGridDBColumn;
    tvSplitsSplitPart: TcxGridDBColumn;
    updProductionData: TFDCommand;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnSplitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datPCJobDataAfterPost(DataSet: TDataSet);
    procedure datCustomTeamLogBeforePost(DataSet: TDataSet);
    procedure datCustomTeamLogNewRecord(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    FSplitsAdded: boolean;
    procedure CreateSplits;
    procedure UpdateJob(const aJobID: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmFinalizeCabinetJobsSplits: TfrmFinalizeCabinetJobsSplits;

implementation

{$R *.dfm}

uses udmFinalizeCabinetJobs;

procedure TfrmFinalizeCabinetJobsSplits.acCancelExecute(Sender: TObject);
begin
  datSplits.Cancel;

  qryParts.Close;
  qryParts.ParamByName('JobID').AsInteger := FJobID;
  qryParts.Open();
  dsSplits.DataSet := qryParts;
  FSplitsAdded := False;
  edtSplitCount.Clear;
end;

procedure TfrmFinalizeCabinetJobsSplits.acSaveExecute(Sender: TObject);
begin
  if datSplits.State in [dsEdit, dsInsert] then datSplits.Post;
  CreateSplits;
end;

procedure TfrmFinalizeCabinetJobsSplits.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSplits.Active) and (datSplits.State in [dsEdit, dsInsert]) or (FSplitsAdded);
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmFinalizeCabinetJobsSplits.btnSplitClick(Sender: TObject);
begin
  if edtSplitCount.Value > 0 then
  begin
    datSplits.Close;
    datSplits.ParamByName('JobID').AsInteger := FJobID;
    datSplits.ParamByName('SplitCount').AsInteger := Round(edtSplitCount.Value);
    datSplits.Open();
    dsSplits.DataSet := datSplits;
    FSplitsAdded := True;
  end;
end;

procedure TfrmFinalizeCabinetJobsSplits.CreateSplits;
begin
  qrySplit.Close;
  qrySplit.ParamByName('JobID').AsInteger := FJobID;
  qrySplit.Open;

  datPCJobData.Close;
  datPCJobData.ParamByName('JobID').AsInteger := FJobID;
  datPCJobData.Open();

  datCustomTeamLog.Close;
  datCustomTeamLog.ParamByName('JobID').AsInteger := FJobID;
  datCustomTeamLog.Open();

  datSplits.First;
  while not datSplits.eof do
  begin
    if datSplits.FieldByName('NewUpdate').AsString = 'U' then
    begin
      UpdateJob(FJobID);
    end
    else
    begin
      datPCJobData.Insert;
      datPCJobData.FieldByName('JobNum').AsInteger := qrySplit.FieldByName('JobNum').AsInteger;
      datPCJobData.FieldByName('AddOnPart').AsString := datSplits.FieldByName('AddOnPart').AsString;
      datPCJobData.FieldByName('SplitPart').AsString := datSplits.FieldByName('SplitPart').AsString;
      datPCJobData.FieldByName('CCPart').AsString := datSplits.FieldByName('CCPart').AsString;
      datPCJobData.FieldByName('RPart').AsString := datSplits.FieldByName('RPart').AsString;
      datPCJobData.FieldByName('Part').AsString := datSplits.FieldByName('CalcPart').AsString;
      datPCJobData.FieldByName('Contractor').AsString := qrySplit.FieldByName('Contractor').AsString;
      datPCJobData.FieldByName('ContractorID').AsInteger := qrySplit.FieldByName('ContractorID').AsInteger;
      datPCJobData.FieldByName('ArchitectID').AsInteger := qrySplit.FieldByName('ArchitectID').AsInteger;
      datPCJobData.FieldByName('DesignerID').AsInteger := qrySplit.FieldByName('DesignerID').AsInteger;
      datPCJobData.FieldByName('Job_Name').AsString := qrySplit.FieldByName('Job_Name').AsString;
      datPCJobData.FieldByName('Job_Location').AsString := qrySplit.FieldByName('Job_Location').AsString;
      datPCJobData.FieldByName('Sales_Initial').AsString := qrySplit.FieldByName('Sales_Initial').AsString;
      if not(qrySplit.FieldByName('Customer_Expected_Delivery').IsNull) then
        datPCJobData.FieldByName('Customer_Expected_Delivery').AsDateTime := qrySplit.FieldByName('Customer_Expected_Delivery').AsDateTime;
      if not(qrySplit.FieldByName('Sales_Field_Measure').IsNull) then
        datPCJobData.FieldByName('Sales_Field_Measure').AsDateTime := qrySplit.FieldByName('Sales_Field_Measure').AsDateTime;
      if not(qrySplit.FieldByName('Final_Field_Measure').IsNull) then
        datPCJobData.FieldByName('Final_Field_Measure').AsDateTime := qrySplit.FieldByName('Final_Field_Measure').AsDateTime;
      if not(qrySplit.FieldByName('Implement_Sales_Issues').IsNull) then
        datPCJobData.FieldByName('Implement_Sales_Issues').AsDateTime := qrySplit.FieldByName('Implement_Sales_Issues').AsDateTime;
      if not(qrySplit.FieldByName('Approved_Sales').IsNull) then
        datPCJobData.FieldByName('Approved_Sales').AsDateTime := qrySplit.FieldByName('Approved_Sales').AsDateTime;
      if not(qrySplit.FieldByName('Green_Folder_Completed').IsNull) then
        datPCJobData.FieldByName('Green_Folder_Completed').AsDateTime := qrySplit.FieldByName('Green_Folder_Completed').AsDateTime;
      if not(qrySplit.FieldByName('Planned_Install_Date').IsNull) then
        datPCJobData.FieldByName('Planned_Install_Date').AsDateTime := qrySplit.FieldByName('Planned_Install_Date').AsDateTime;
      if not(qrySplit.FieldByName('Design_Deposit_Received').IsNull) then
        datPCJobData.FieldByName('Design_Deposit_Received').AsDateTime := qrySplit.FieldByName('Design_Deposit_Received').AsDateTime;
      if not(qrySplit.FieldByName('Deposit_Invoiced').IsNull) then
        datPCJobData.FieldByName('Deposit_Invoiced').AsDateTime := qrySplit.FieldByName('Deposit_Invoiced').AsDateTime;
      if not(qrySplit.FieldByName('PreLien_Sent').IsNull) then
        datPCJobData.FieldByName('PreLien_Sent').AsDateTime := qrySplit.FieldByName('PreLien_Sent').AsDateTime;
      if not(qrySplit.FieldByName('PreBill_Sent').IsNull) then
        datPCJobData.FieldByName('PreBill_Sent').AsDateTime := qrySplit.FieldByName('PreBill_Sent').AsDateTime;
      if not(qrySplit.FieldByName('Site_Ready_Date').IsNull) then
        datPCJobData.FieldByName('Site_Ready_Date').AsDateTime := qrySplit.FieldByName('Site_Ready_Date').AsDateTime;
      if not(qrySplit.FieldByName('Committed_Delivery_Date').IsNull) then
        datPCJobData.FieldByName('Committed_Delivery_Date').AsDateTime := qrySplit.FieldByName('Committed_Delivery_Date').AsDateTime;
      if not(qrySplit.FieldByName('Mfg_Start').IsNull) then
        datPCJobData.FieldByName('Mfg_Start').AsDateTime := qrySplit.FieldByName('Mfg_Start').AsDateTime;
      if not(qrySplit.FieldByName('Planned_Install_Date').IsNull) then
        datPCJobData.FieldByName('Planned_Install_Date').AsDateTime := qrySplit.FieldByName('Planned_Install_Date').AsDateTime;
      if not(qrySplit.FieldByName('Scheduled_For_Measure').IsNull) then
        datPCJobData.FieldByName('Scheduled_For_Measure').AsDateTime := qrySplit.FieldByName('Scheduled_For_Measure').AsDateTime;
      if not(qrySplit.FieldByName('pd_POApproval').IsNull) then
        datPCJobData.FieldByName('pd_POApproval').AsDateTime := qrySplit.FieldByName('pd_POApproval').AsDateTime;
        //      datPCJobData.FieldByName('Deposit_Received').AsDateTime := qrySplit.FieldByName('Deposit_Received').AsDateTime;

      datPCJobData.FieldByName('Department').AsString := qrySplit.FieldByName('Department').AsString;
      datPCJobData.FieldByName('Buyer').AsString := qrySplit.FieldByName('Buyer').AsString;
      datPCJobData.FieldByName('Owner').AsString := qrySplit.FieldByName('Owner').AsString;
      datPCJobData.FieldByName('Installed').AsString := qrySplit.FieldByName('Installed').AsString;
      datPCJobData.FieldByName('Services').AsString := qrySplit.FieldByName('Services').AsString;
      datPCJobData.FieldByName('Role_Contractor').AsString := qrySplit.FieldByName('Role_Contractor').AsString;
      datPCJobData.FieldByName('Role_Buyer').AsString := qrySplit.FieldByName('Role_Buyer').AsString;
      datPCJobData.FieldByName('Role_Owner').AsString := qrySplit.FieldByName('Role_Owner').AsString;
      datPCJobData.FieldByName('Role_Designer').AsString := qrySplit.FieldByName('Role_Designer').AsString;
      datPCJobData.FieldByName('Role_JobSuper').AsString := qrySplit.FieldByName('Role_JobSuper').AsString;
      datPCJobData.FieldByName('Lot_Num').AsString := qrySplit.FieldByName('Lot_Num').AsString;
      datPCJobData.FieldByName('pd_Release').AsString := qrySplit.FieldByName('pd_Release').AsString;
      datPCJobData.FieldByName('pd_Plan').AsString := qrySplit.FieldByName('pd_Plan').AsString;
      datPCJobData.FieldByName('pd_pctPM').AsString := qrySplit.FieldByName('pd_pctPM').AsString;
      datPCJobData.FieldByName('pd_BuildSequence').AsString := qrySplit.FieldByName('pd_BuildSequence').AsString;
      datPCJobData.FieldByName('pd_PlannedFinalized').AsString := qrySplit.FieldByName('pd_PlannedFinalized').AsString;
      if not(qrySplit.FieldByName('Committed_Delivery_Qualifier').IsNull) then
        datPCJobData.FieldByName('Committed_Delivery_Qualifier').AsString := qrySplit.FieldByName('Committed_Delivery_Qualifier').AsString;
      datPCJobData.FieldByName('Comments').AsString := qrySplit.FieldByName('Comments').AsString;
      datPCJobData.FieldByName('AccountManagerID').AsString := qrySplit.FieldByName('AccountManagerID').AsString;
      datPCJobData.FieldByName('JobFolderLink').AsString := qrySplit.FieldByName('JobFolderLink').AsString;
      datPCJobData.FieldByName('Sales_Class').AsString := qrySplit.FieldByName('Sales_Class').AsString;
      datPCJobData.FieldByName('SplitJob').AsBoolean := (qrySplit.FieldByName('SplitJob').AsInteger = 1);
      datPCJobData.FieldByName('Site_Issues_Sent').AsString := qrySplit.FieldByName('Site_Issues_Sent').AsString;
      datPCJobData.FieldByName('ProjectID').AsInteger := qrySplit.FieldByName('ProjectID').AsInteger;
      datPCJobData.FieldByName('Deposit_Received').AsDateTime := qrySplit.FieldByName('Deposit_Received').AsDateTime;
      datPCJobData.FieldByName('pd_pctDES').AsString := qrySplit.FieldByName('pd_pctDES').AsString;
      datPCJobData.FieldByName('pd_SelectionsNeeded').AsDateTime := qrySplit.FieldByName('pd_SelectionsNeeded').AsDateTime;
      datPCJobData.FieldByName('pd_ConstructionCutOffDate').AsDateTime := qrySplit.FieldByName('pd_ConstructionCutOffDate').AsDateTime;
      datPCJobData.FieldByName('pd_CustomerMeeting').AsDateTime := qrySplit.FieldByName('pd_CustomerMeeting').AsDateTime;
      datPCJobData.Post;

      datCustomTeamLog.Insert;
      datCustomTeamLog.FieldByName('BidType').AsString := qrySplit.FieldByName('BidType').AsString;
      datCustomTeamLog.FieldByName('street_num').AsString := qrySplit.FieldByName('street_num').AsString;
      datCustomTeamLog.FieldByName('street_name').AsString := qrySplit.FieldByName('street_name').AsString;
      datCustomTeamLog.FieldByName('Zip').AsString := qrySplit.FieldByName('Zip').AsString;
      datCustomTeamLog.FieldByName('Lead_Provider').AsString := qrySplit.FieldByName('Lead_Provider').AsString;
      if not(qrySplit.FieldByName('Lead_Type').IsNull) then
        datCustomTeamLog.FieldByName('Lead_Type').AsString := qrySplit.FieldByName('Lead_Type').AsString;
      if not(qrySplit.FieldByName('Lead_Category').IsNull) then
        datCustomTeamLog.FieldByName('Lead_Category').AsString := qrySplit.FieldByName('Lead_Category').AsString;
      datCustomTeamLog.FieldByName('Lead_Source').AsString := qrySplit.FieldByName('Lead_Source').AsString;
      datCustomTeamLog.FieldByName('Number_of_Units').AsFloat := qrySplit.FieldByName('Number_of_Units').AsFloat;
      if not(qrySplit.FieldByName('bidsubmitted').IsNull) then
        datCustomTeamLog.FieldByName('bidsubmitted').AsDateTime := qrySplit.FieldByName('bidsubmitted').AsDateTime;
      datCustomTeamLog.FieldByName('LoggedIn').AsDateTime := Now;
      datCustomTeamLog.FieldByName('LoggedInBy').AsString := FUserID;
      datCustomTeamLog.Post;
    end;

    datSplits.Next;
  end;

  qrySplit.Close;
  datPCJobData.Close;
  datCustomTeamLog.Open();

  datSplits.Filtered := False;
  datSplits.Close;
  MessageDlg('Splits Created.', mtWarning, [mbOK], 0);
  Close;
end;

procedure TfrmFinalizeCabinetJobsSplits.datCustomTeamLogBeforePost(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('jobnum').AsInteger := FJobID;
end;

procedure TfrmFinalizeCabinetJobsSplits.datCustomTeamLogNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('State').AsString := 'CA';
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('LoggedIn').AsDateTime := Now;
end;

procedure TfrmFinalizeCabinetJobsSplits.datPCJobDataAfterPost(
  DataSet: TDataSet);
var
  FPreviousJobID: integer;
begin
  inherited;
  FPreviousJobID := FJobID;
  FJobID := DataSet.FieldByName('ID').AsInteger;
//  if DataSet.FieldByName('SplitJob').AsBoolean then
  begin
    cmdCopyChangeLog.ParamByName('JobIDFrom').AsInteger := FPreviousJobID;
    cmdCopyChangeLog.ParamByName('JobIDTo').AsInteger := FJobID;
    cmdCopyChangeLog.Execute();
  end;
  updSetNoBid.ParamByName('ContractorID').AsInteger := DataSet.FieldByName('ContractorID').AsInteger;
  updSetNoBid.ParamByName('JobID').AsInteger := FJobID;
  updSetNoBid.Execute();

  updProductionData.ParamByName('OldJobID').AsInteger := FPreviousJobID;
  updProductionData.ParamByName('NewJobID').AsInteger := FJobID;
  updProductionData.Execute();
end;

procedure TfrmFinalizeCabinetJobsSplits.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datSplits.State in [dsEdit, dsInsert]) or (datSplits.ChangeCount > 0) then
  begin
    if (MessageDlg('Save Splits?', mtConfirmation, [mbYes], 0) = mrYes) then
    begin
      CreateSplits;
    end;
  end;
end;

procedure TfrmFinalizeCabinetJobsSplits.FormShow(Sender: TObject);
begin
  qryParts.Close;
  qryParts.ParamByName('JobID').AsInteger := FJobID;
  qryParts.Open();
  dsSplits.DataSet := qryParts;
  FSplitsAdded := False;
end;

procedure TfrmFinalizeCabinetJobsSplits.UpdateJob(const aJobID: integer);
begin
  updJobPart.ParamByName('JobID').AsInteger := aJobID;
  updJobPart.Execute();
end;

end.


