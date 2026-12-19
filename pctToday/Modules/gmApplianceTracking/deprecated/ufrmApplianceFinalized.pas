unit ufrmApplianceFinalized;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxTextEdit, cxCurrencyEdit, cxContainer, Datasnap.Provider,
  Datasnap.DBClient, cxDBEdit, Vcl.StdCtrls, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxMaskEdit, cxDropDownEdit, cxCalendar, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, udmApplianceTracking;

type
  TfrmApplianceFinalized = class(TForm)
    dsApplianceJobs: TDataSource;
    dsPOSummary: TDataSource;
    pnlToolbar: TPanel;
    tbButtons: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlMain: TPanel;
    pnlFinalized: TPanel;
    pnlPOSummary: TPanel;
    pnlOrdered: TPanel;
    Label41: TLabel;
    Label14: TLabel;
    Label8: TLabel;
    edtFinalizedAmount: TcxDBCurrencyEdit;
    Label1: TLabel;
    edtProductAmount: TcxDBCurrencyEdit;
    Label2: TLabel;
    edtSalesTaxAmount: TcxDBCurrencyEdit;
    Label3: TLabel;
    edtFreightAmount: TcxDBCurrencyEdit;
    Label4: TLabel;
    edtInstallAmount: TcxDBCurrencyEdit;
    Label5: TLabel;
    edtTotalContract: TcxDBCurrencyEdit;
    edtDifference: TcxDBCurrencyEdit;
    Label6: TLabel;
    edtDiscountAmount: TcxDBCurrencyEdit;
    Label7: TLabel;
    edtContractLessDiscount: TcxDBCurrencyEdit;
    grdPOSummary: TcxGrid;
    tvPOSummary: TcxGridDBTableView;
    tvPOSummaryPOType: TcxGridDBColumn;
    tvPOSummaryPO_Num: TcxGridDBColumn;
    tvPOSummaryAmount: TcxGridDBColumn;
    lvPOSummary: TcxGridLevel;
    Label9: TLabel;
    edtOrderNumber: TcxDBTextEdit;
    Label10: TLabel;
    edtOrderDate: TcxDBDateEdit;
    Label11: TLabel;
    edtRequestDate: TcxDBDateEdit;
    Label12: TLabel;
    edtAvailableDate: TcxDBDateEdit;
    Panel1: TPanel;
    Label13: TLabel;
    Button1: TButton;
    dsPOInfo: TDataSource;
    edtBillingContactID: TcxDBLookupComboBox;
    Label15: TLabel;
    dsBillingContact: TDataSource;
    qryBillingContact: TFDQuery;
    qryPOInfo: TFDQuery;
    qryPOSummary: TFDQuery;
    datApplianceJobs: TFDQuery;
    datApplianceJobsApp_Job_ID: TFDAutoIncField;
    datApplianceJobsJobID: TIntegerField;
    datApplianceJobsFinalized_Amount: TFMTBCDField;
    datApplianceJobsProductAmount: TCurrencyField;
    datApplianceJobsSalesTaxAmount: TCurrencyField;
    datApplianceJobsFreightAmount: TCurrencyField;
    datApplianceJobsInstallAmount: TCurrencyField;
    datApplianceJobsDiscountAmount: TFMTBCDField;
    datApplianceJobsOrder_Number: TWideStringField;
    datApplianceJobsOrdered_Date: TSQLTimeStampField;
    datApplianceJobsOrder_Requested_Date: TSQLTimeStampField;
    datApplianceJobsOrder_Available_Date: TSQLTimeStampField;
    datApplianceJobsBillingContactID: TIntegerField;
    datApplianceJobsContractLessDiscount: TCurrencyField;
    datApplianceJobsContractDiff: TCurrencyField;
    datApplianceJobsCalcTotalContract: TCurrencyField;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button1Click(Sender: TObject);
    procedure datApplianceJobsBeforePost(DataSet: TDataSet);
    procedure datApplianceJobsCalcFields(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    FAllowAppliance: Boolean;
    FIsAdmin: Boolean;
    FProductLineID: integer;
    FApplianceID: integer;
    FdmApplianceTracking: TdmApplianceTracking;
    procedure LockDown(const aIsAdmin, aAllowAppliance: Boolean);
    procedure SaveAppliance;
    { Private declarations }
  public
    { Public declarations }
    property ApplianceID: integer read FApplianceID write FApplianceID;
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property AllowAppliance: Boolean read FAllowAppliance write FAllowAppliance;
    property IsAdmin: Boolean read FIsAdmin write FIsAdmin;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property dmApplianceTracking: TdmApplianceTracking read FdmApplianceTracking write FdmApplianceTracking;
  end;

var
  frmApplianceFinalized: TfrmApplianceFinalized;

implementation

{$R *.dfm}

uses ufrmProductPurchaseOrders, ufrmProductPurchaseOrderDEF;

procedure TfrmApplianceFinalized.acCancelExecute(Sender: TObject);
begin
  if datApplianceJobs.State in [dsEdit, dsInsert] then datApplianceJobs.Cancel;
  if datApplianceJobs.ChangeCount > 0 then datApplianceJobs.CancelUpdates;
end;

procedure TfrmApplianceFinalized.acSaveExecute(Sender: TObject);
begin
  if datApplianceJobs.State in [dsEdit, dsInsert] then datApplianceJobs.Post;
  if datApplianceJobs.ChangeCount > 0 then SaveAppliance;
end;

procedure TfrmApplianceFinalized.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datApplianceJobs.Active
    and (datApplianceJobs.State in [dsEdit, dsInsert]) and (datApplianceJobs.RecordCount > 0);

  acCancel.Enabled := datApplianceJobs.Active
    and (datApplianceJobs.State in [dsEdit, dsInsert]) and (datApplianceJobs.RecordCount > 0);
end;

procedure TfrmApplianceFinalized.Button1Click(Sender: TObject);
var
  frmProductPurchaseOrders: TfrmProductPurchaseOrders;
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
  FNewPO, FEditPO: Boolean;
  FPONum : integer;
begin
  FNewPO := False;
  FEditPO := False;
  Screen.Cursor := crHourGlass;
  try
    frmProductPurchaseOrders := TfrmProductPurchaseOrders.Create(Self);
    frmProductPurchaseOrders.JobID := FJobID;
    frmProductPurchaseOrders.ProductLineID := FProductLineID;
    frmProductPurchaseOrders.UserID := FUserID;
    frmProductPurchaseOrders.ShowModal;
  finally
    FPONum := frmProductPurchaseOrders.PONum;
    frmProductPurchaseOrders.Release;
    if (FNewPO) or (FEditPO) then
    begin
      try
        frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
        frmProductPurchaseOrderDEF.JobID := FJobID;
        frmProductPurchaseOrderDEF.ProductLineID := FProductLineID;
        frmProductPurchaseOrderDEF.UserID := FUserID;

        if FNewPO then frmProductPurchaseOrderDEF.PONum := 0;
        if FEditPO then frmProductPurchaseOrderDEF.PONum := FPONum;

        frmProductPurchaseOrderDEF.ShowModal;
      finally
        frmProductPurchaseOrderDEF.Release;
      end;
    end;
    qryPOSummary.Close;
    qryPOSummary.ParamByName('JobID').AsInteger := FJobID;
    qryPOSummary.Open;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceFinalized.datApplianceJobsBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('CalcTotalContract').AsCurrency <> 0 then
  begin
    if DataSet.FieldByName('CalcTotalContract').AsCurrency <> DataSet.FieldByName('Finalized_Amount').AsCurrency then
    begin
      MessageDlg('Finalized Amount does not match Contract Amount.', mtError, [mbOK], 0);
      Abort;
    end;
  end;
end;

procedure TfrmApplianceFinalized.datApplianceJobsCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('CalcTotalContract').AsCurrency :=
  	DataSet.FieldByName('ProductAmount').AsCurrency +
	    DataSet.FieldByName('SalesTaxAmount').AsCurrency +
      	DataSet.FieldByName('FreightAmount').AsCurrency +
        	DataSet.FieldByName('InstallAmount').AsCurrency;

  DataSet.FieldByName('ContractLessDiscount').AsCurrency :=
  	(DataSet.FieldByName('ProductAmount').AsCurrency +
	    DataSet.FieldByName('SalesTaxAmount').AsCurrency +
      	DataSet.FieldByName('FreightAmount').AsCurrency +
        	DataSet.FieldByName('InstallAmount').AsCurrency) -
            DataSet.FieldByName('DiscountAmount').AsCurrency;

  DataSet.FieldByName('ContractDiff').AsCurrency :=
    DataSet.FieldByName('Finalized_Amount').AsCurrency - DataSet.FieldByName('CalcTotalContract').AsCurrency;

  if DataSet.FieldByName('CalcTotalContract').AsCurrency <> DataSet.FieldByName('Finalized_Amount').AsCurrency then
    edtTotalContract.StyleDisabled.Color := clRed
  else
    edtTotalContract.StyleDisabled.Color := clBtnFace;
end;

procedure TfrmApplianceFinalized.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datApplianceJobs.State in [dsEdit, dsInsert] then datApplianceJobs.Post;
  if datApplianceJobs.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then SaveAppliance;
  end
  else
  begin
    datApplianceJobs.CancelUpdates;
  end;
end;

procedure TfrmApplianceFinalized.FormShow(Sender: TObject);
begin
  datApplianceJobs.Close;
  datApplianceJobs.ParamByName('ApplianceID').AsInteger := FApplianceID;
  datApplianceJobs.Open;

  LockDown(FIsAdmin, FAllowAppliance);

  qryPOSummary.Close;
  qryPOSummary.ParamByName('JobID').AsInteger := FJobID;
  qryPOSummary.Open;

  qryPOInfo.Close;
  qryPOInfo.ParamByName('JobID').AsInteger := FJobID;
  qryPOInfo.Open;

  qryBillingContact.Close;
  qryBillingContact.ParamByName('JobID').AsInteger := FJobID;
  qryBillingContact.Open;

  tbButtons.SetFocus;
end;

procedure TfrmApplianceFinalized.LockDown(const aIsAdmin,
  aAllowAppliance: Boolean);
begin
  edtProductAmount.Enabled :=
    aIsAdmin or
      (FAllowAppliance and datApplianceJobs.FieldByName('ProductAmount').IsNull);

  edtSalesTaxAmount.Enabled :=
      aIsAdmin or
        (FAllowAppliance and datApplianceJobs.FieldByName('SalesTaxAmount').IsNull);

  edtFreightAmount.Enabled :=
      aIsAdmin or
        (FAllowAppliance and datApplianceJobs.FieldByName('FreightAmount').IsNull);

  edtInstallAmount.Enabled :=
      aIsAdmin or
        (FAllowAppliance and datApplianceJobs.FieldByName('InstallAmount').IsNull);

  edtOrderDate.Enabled :=
      aIsAdmin or
        (FAllowAppliance and datApplianceJobs.FieldByName('Ordered_Date').IsNull);

  edtRequestDate.Enabled :=
      aIsAdmin or
        (FAllowAppliance and datApplianceJobs.FieldByName('Order_Requested_Date').IsNull);

  edtAvailableDate.Enabled :=
      aIsAdmin or
        (FAllowAppliance and datApplianceJobs.FieldByName('Order_Available_Date').IsNull);
end;

procedure TfrmApplianceFinalized.SaveAppliance;
var
  iErrors: integer;
begin
  if datApplianceJobs.State in [dsEdit, dsInsert] then datApplianceJobs.Post;
  if datApplianceJobs.ChangeCount > 0 then
  begin
    dmApplianceTracking.conMPCS.StartTransaction;
    iErrors := datApplianceJobs.ApplyUpdates;
    if iErrors = 0 then
    begin
      datApplianceJobs.CommitUpdates;
      dmApplianceTracking.conMPCS.Commit;
    end
    else
    dmApplianceTracking.conMPCS.Rollback;
  end;

end;

end.
