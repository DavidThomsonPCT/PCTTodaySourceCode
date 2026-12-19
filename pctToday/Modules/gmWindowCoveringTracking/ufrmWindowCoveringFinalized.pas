unit ufrmWindowCoveringFinalized;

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
  cxGrid, cxMaskEdit, cxDropDownEdit, cxCalendar, System.UITypes;

type
  TfrmWindowCoveringFinalized = class(TForm)
    datWindowCoveringJobs: TADODataSet;
    dsWindowCoveringJobs: TDataSource;
    dsPOSummary: TDataSource;
    qryPOSummary: TADODataSet;
    pnlToolbar: TPanel;
    tbButtons: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    cdsWindowCoveringJobs: TClientDataSet;
    dspWindowCoveringJobs: TDataSetProvider;
    cdsWindowCoveringJobsID: TAutoIncField;
    cdsWindowCoveringJobsJobID: TIntegerField;
    cdsWindowCoveringJobsFinalized_Amount: TBCDField;
    cdsWindowCoveringJobsInstallAmount: TBCDField;
    cdsWindowCoveringJobsDiscountAmount: TBCDField;
    cdsWindowCoveringJobsCalcTotalContract: TCurrencyField;
    cdsWindowCoveringJobsContractLessDiscount: TCurrencyField;
    cdsWindowCoveringJobsProductAmount: TBCDField;
    cdsWindowCoveringJobsContractDiff: TCurrencyField;
    pnlMain: TPanel;
    cdsWindowCoveringJobsOrder_Number: TWideStringField;
    cdsWindowCoveringJobsOrdered_Date: TDateTimeField;
    cdsWindowCoveringJobsOrder_Requested_Date: TDateTimeField;
    cdsWindowCoveringJobsOrder_Available_Date: TDateTimeField;
    pnlFinalized: TPanel;
    pnlPOSummary: TPanel;
    pnlOrdered: TPanel;
    Label41: TLabel;
    Label14: TLabel;
    Label8: TLabel;
    edtFinalizedAmount: TcxDBCurrencyEdit;
    Label1: TLabel;
    edtProductAmount: TcxDBCurrencyEdit;
    Label4: TLabel;
    edtInstallAmount: TcxDBCurrencyEdit;
    Label5: TLabel;
    edtTotalContract: TcxDBCurrencyEdit;
    edtDifference: TcxDBCurrencyEdit;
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
    qryPOInfo: TADODataSet;
    dsPOInfo: TDataSource;
    Label2: TLabel;
    edtSalesTaxAmount: TcxDBCurrencyEdit;
    Label3: TLabel;
    edtFreightAmount: TcxDBCurrencyEdit;
    cdsWindowCoveringJobsSalesTaxAmount: TBCDField;
    cdsWindowCoveringJobsFreightAmount: TBCDField;
    Label6: TLabel;
    edtDesignFees: TcxDBCurrencyEdit;
    cdsWindowCoveringJobsDesignFees: TBCDField;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cdsWindowCoveringJobsCalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsWindowCoveringJobsBeforePost(DataSet: TDataSet);
    procedure Button1Click(Sender: TObject);
  private
    FWindowID: integer;
    FJobID: integer;
    FUserID: String;
    FAllowWindow: Boolean;
    FIsAdmin: Boolean;
    FProductLineID: integer;
    procedure LockDown(const aIsAdmin, aAllowWindow: Boolean);
    procedure SetIsAdmin(const Value: Boolean);
    procedure SetWindow(const Value: Boolean);
    procedure SetJobID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetWindowID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property WindowID: integer read FWindowID write FWindowID;
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property AllowWindow: Boolean read FAllowWindow write SetWindow;
    property IsAdmin: Boolean read FIsAdmin write SetIsAdmin;
    property ProductLineID: integer read FProductLineID write FProductLineID;
  end;

var
  frmWindowCoveringFinalized: TfrmWindowCoveringFinalized;

implementation

{$R *.dfm}

uses udmWindowCoveringTracking, ufrmProductPurchaseOrders, ufrmProductPurchaseOrderDEF;

procedure TfrmWindowCoveringFinalized.acCancelExecute(Sender: TObject);
begin
  if cdsWindowCoveringJobs.State in [dsEdit, dsInsert] then cdsWindowCoveringJobs.Cancel;
  if cdsWindowCoveringJobs.ChangeCount > 0 then cdsWindowCoveringJobs.CancelUpdates;
end;

procedure TfrmWindowCoveringFinalized.acSaveExecute(Sender: TObject);
begin
  if cdsWindowCoveringJobs.State in [dsEdit, dsInsert] then cdsWindowCoveringJobs.Post;
  if cdsWindowCoveringJobs.ChangeCount > 0 then cdsWindowCoveringJobs.ApplyUpdates(0);
end;

procedure TfrmWindowCoveringFinalized.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := cdsWindowCoveringJobs.Active
    and (cdsWindowCoveringJobs.State in [dsEdit, dsInsert]) and (cdsWindowCoveringJobs.RecordCount > 0);

  acCancel.Enabled := cdsWindowCoveringJobs.Active
    and (cdsWindowCoveringJobs.State in [dsEdit, dsInsert]) and (cdsWindowCoveringJobs.RecordCount > 0);
end;

procedure TfrmWindowCoveringFinalized.Button1Click(Sender: TObject);
var
  frmProductPurchaseOrders: TfrmProductPurchaseOrders;
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
  FNewPO, FEditPO: Boolean;
  FPONum : integer;
begin
  FNewPO := False;
  FEditPO := False;
  Screen.Cursor := crHourGlass;
  frmProductPurchaseOrders := TfrmProductPurchaseOrders.Create(Self);
  try
    frmProductPurchaseOrders.JobID := FJobID;
    frmProductPurchaseOrders.ProductLineID := FProductLineID;
    frmProductPurchaseOrders.UserID := FUserID;
    frmProductPurchaseOrders.ShowModal;
  finally
    FNewPO := frmProductPurchaseOrders.NewPO;
    FEditPO := frmProductPurchaseOrders.EditPO;
    FPONum := frmProductPurchaseOrders.PONum;
    frmProductPurchaseOrders.Release;
    if (FNewPO) or (FEditPO) then
    frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
    begin
      try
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
    qryPOSummary.Parameters.ParamByName('JobID').Value := FJobID;
    qryPOSummary.Open;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmWindowCoveringFinalized.cdsWindowCoveringJobsBeforePost(DataSet: TDataSet);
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

procedure TfrmWindowCoveringFinalized.cdsWindowCoveringJobsCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('CalcTotalContract').AsCurrency :=
  	DataSet.FieldByName('ProductAmount').AsCurrency +
	    DataSet.FieldByName('SalesTaxAmount').AsCurrency +
      	DataSet.FieldByName('FreightAmount').AsCurrency +
        	DataSet.FieldByName('InstallAmount').AsCurrency +
          	DataSet.FieldByName('DesignFees').AsCurrency;

  DataSet.FieldByName('ContractLessDiscount').AsCurrency :=
  	(DataSet.FieldByName('ProductAmount').AsCurrency +
	    DataSet.FieldByName('SalesTaxAmount').AsCurrency +
      	DataSet.FieldByName('FreightAmount').AsCurrency +
        	DataSet.FieldByName('InstallAmount').AsCurrency +
          	DataSet.FieldByName('DesignFees').AsCurrency) -
              DataSet.FieldByName('DiscountAmount').AsCurrency;

  DataSet.FieldByName('ContractDiff').AsCurrency :=
    DataSet.FieldByName('Finalized_Amount').AsCurrency - DataSet.FieldByName('CalcTotalContract').AsCurrency;

  if DataSet.FieldByName('CalcTotalContract').AsCurrency <> DataSet.FieldByName('Finalized_Amount').AsCurrency then
    edtTotalContract.StyleDisabled.Color := clRed
  else
    edtTotalContract.StyleDisabled.Color := clBtnFace;
end;

procedure TfrmWindowCoveringFinalized.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsWindowCoveringJobs.State in [dsEdit, dsInsert] then cdsWindowCoveringJobs.Post;
  if cdsWindowCoveringJobs.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsWindowCoveringJobs.ApplyUpdates(0);
  end
  else
  begin
    cdsWindowCoveringJobs.CancelUpdates;
  end;
end;

procedure TfrmWindowCoveringFinalized.FormShow(Sender: TObject);
begin
  cdsWindowCoveringJobs.Close;
  datWindowCoveringJobs.Parameters.ParamByName('WindowID').Value := FWindowID;
  cdsWindowCoveringJobs.Open;
  LockDown(FIsAdmin, FAllowWindow);

  qryPOSummary.Close;
  qryPOSummary.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOSummary.Open;

  qryPOInfo.Close;
  qryPOInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOInfo.Open;

  tbButtons.SetFocus;
end;

procedure TfrmWindowCoveringFinalized.LockDown(const aIsAdmin,
  aAllowWindow: Boolean);
begin
  edtProductAmount.Enabled :=
    aIsAdmin or
      (FAllowWindow and cdsWindowCoveringJobs.FieldByName('ProductAmount').IsNull);

  edtSalesTaxAmount.Enabled :=
      aIsAdmin or
        (FAllowWindow and cdsWindowCoveringJobs.FieldByName('SalesTaxAmount').IsNull);
//
  edtFreightAmount.Enabled :=
      aIsAdmin or
        (FAllowWindow and cdsWindowCoveringJobs.FieldByName('FreightAmount').IsNull);

  edtInstallAmount.Enabled :=
      aIsAdmin or
        (FAllowWindow and cdsWindowCoveringJobs.FieldByName('InstallAmount').IsNull);

  edtDesignFees.Enabled :=
      aIsAdmin or
        (FAllowWindow and cdsWindowCoveringJobs.FieldByName('DesignFees').IsNull);

  edtOrderDate.Enabled :=
      aIsAdmin or
        (FAllowWindow and cdsWindowCoveringJobs.FieldByName('Ordered_Date').IsNull);

  edtRequestDate.Enabled :=
      aIsAdmin or
        (FAllowWindow and cdsWindowCoveringJobs.FieldByName('Order_Requested_Date').IsNull);

  edtAvailableDate.Enabled :=
      aIsAdmin or
        (FAllowWindow and cdsWindowCoveringJobs.FieldByName('Order_Available_Date').IsNull);
end;

procedure TfrmWindowCoveringFinalized.SetWindow(const Value: Boolean);
begin
  FAllowWindow := Value;
end;

procedure TfrmWindowCoveringFinalized.SetWindowID(const Value: integer);
begin
  FWindowID:= Value;
end;

procedure TfrmWindowCoveringFinalized.SetIsAdmin(const Value: Boolean);
begin
  FIsAdmin := Value;
end;

procedure TfrmWindowCoveringFinalized.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmWindowCoveringFinalized.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
