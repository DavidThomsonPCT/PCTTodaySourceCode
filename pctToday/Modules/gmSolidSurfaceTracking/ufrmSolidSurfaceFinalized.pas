unit ufrmSolidSurfaceFinalized;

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
  TfrmSolidSurfaceFinalized = class(TForm)
    datCounterTopJobs: TADODataSet;
    dsCounterTopJobs: TDataSource;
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
    cdsCounterTopJobs: TClientDataSet;
    dspCounterTopJobs: TDataSetProvider;
    cdsCounterTopJobsID: TAutoIncField;
    cdsCounterTopJobsJobID: TIntegerField;
    cdsCounterTopJobsFinalized_Amount: TBCDField;
    cdsCounterTopJobsInstallAmount: TBCDField;
    cdsCounterTopJobsDiscountAmount: TBCDField;
    cdsCounterTopJobsCalcTotalContract: TCurrencyField;
    cdsCounterTopJobsContractLessDiscount: TCurrencyField;
    cdsCounterTopJobsProductAmount: TBCDField;
    cdsCounterTopJobsContractDiff: TCurrencyField;
    pnlMain: TPanel;
    cdsCounterTopJobsOrder_Number: TWideStringField;
    cdsCounterTopJobsOrdered_Date: TDateTimeField;
    cdsCounterTopJobsOrder_Requested_Date: TDateTimeField;
    cdsCounterTopJobsOrder_Available_Date: TDateTimeField;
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
    Label6: TLabel;
    edtSalesCommissionAmount: TcxDBCurrencyEdit;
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
    qryPOInfo: TADODataSet;
    dsPOInfo: TDataSource;
    cdsCounterTopJobsSalesCommissionAmount: TBCDField;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cdsCounterTopJobsCalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsCounterTopJobsBeforePost(DataSet: TDataSet);
    procedure Button1Click(Sender: TObject);
  private
    FSolidSurfaceID: integer;
    FJobID: integer;
    FUserID: String;
    FIsAdmin: Boolean;
    FAllowSolidSurface: Boolean;
    FProductLineID: integer;
    procedure SetSolidSurfaceID(const Value: integer);
    procedure SetJobID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure LockDown(const aIsAdmin, aAllowSolidSurface: Boolean);
    procedure SetAllowSolidSurface(const Value: Boolean);
    procedure SetIsAdmin(const Value: Boolean);
    { Private declarations }
  public
    { Public declarations }
    property SolidSurfaceID: integer read FSolidSurfaceID write SetSolidSurfaceID;
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
    property AllowSolidSurface: Boolean read FAllowSolidSurface write SetAllowSolidSurface;
    property IsAdmin: Boolean read FIsAdmin write SetIsAdmin;
    property ProductLineID: integer read FProductLineID write FProductLineID;
  end;

var
  frmSolidSurfaceFinalized: TfrmSolidSurfaceFinalized;

implementation

{$R *.dfm}

uses udmSolidSurfaceTracking, ufrmProductPurchaseOrders, ufrmProductPurchaseOrderDEF;

procedure TfrmSolidSurfaceFinalized.acCancelExecute(Sender: TObject);
begin
  if cdsCounterTopJobs.State in [dsEdit, dsInsert] then cdsCounterTopJobs.Cancel;
  if cdsCounterTopJobs.ChangeCount > 0 then cdsCounterTopJobs.CancelUpdates;
end;

procedure TfrmSolidSurfaceFinalized.acSaveExecute(Sender: TObject);
begin
  if cdsCounterTopJobs.State in [dsEdit, dsInsert] then cdsCounterTopJobs.Post;
  if cdsCounterTopJobs.ChangeCount > 0 then cdsCounterTopJobs.ApplyUpdates(0);
end;

procedure TfrmSolidSurfaceFinalized.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := cdsCounterTopJobs.Active
    and (cdsCounterTopJobs.State in [dsEdit, dsInsert]) and (cdsCounterTopJobs.RecordCount > 0);

  acCancel.Enabled := cdsCounterTopJobs.Active
    and (cdsCounterTopJobs.State in [dsEdit, dsInsert]) and (cdsCounterTopJobs.RecordCount > 0);
end;

procedure TfrmSolidSurfaceFinalized.Button1Click(Sender: TObject);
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
    FNewPO := frmProductPurchaseOrders.NewPO;
    FEditPO := frmProductPurchaseOrders.EditPO;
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
    qryPOSummary.Parameters.ParamByName('JobID').Value := FJobID;
    qryPOSummary.Open;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmSolidSurfaceFinalized.cdsCounterTopJobsBeforePost(DataSet: TDataSet);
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

procedure TfrmSolidSurfaceFinalized.cdsCounterTopJobsCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('CalcTotalContract').AsCurrency :=
  	DataSet.FieldByName('ProductAmount').AsCurrency +
//	    DataSet.FieldByName('SalesTaxAmount').AsCurrency +
//      	DataSet.FieldByName('FreightAmount').AsCurrency +
        	DataSet.FieldByName('InstallAmount').AsCurrency;

  DataSet.FieldByName('ContractLessDiscount').AsCurrency :=
  	(DataSet.FieldByName('ProductAmount').AsCurrency +
//	    DataSet.FieldByName('SalesTaxAmount').AsCurrency +
//      	DataSet.FieldByName('FreightAmount').AsCurrency +
        	DataSet.FieldByName('InstallAmount').AsCurrency) -
            DataSet.FieldByName('SalesCommissionAmount').AsCurrency;
//              DataSet.FieldByName('DiscountAmount').AsCurrency;

  DataSet.FieldByName('ContractDiff').AsCurrency :=
    DataSet.FieldByName('Finalized_Amount').AsCurrency - DataSet.FieldByName('CalcTotalContract').AsCurrency;

  if DataSet.FieldByName('CalcTotalContract').AsCurrency <> DataSet.FieldByName('Finalized_Amount').AsCurrency then
    edtTotalContract.StyleDisabled.Color := clRed
  else
    edtTotalContract.StyleDisabled.Color := clBtnFace;
end;

procedure TfrmSolidSurfaceFinalized.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsCounterTopJobs.State in [dsEdit, dsInsert] then cdsCounterTopJobs.Post;
  if cdsCounterTopJobs.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsCounterTopJobs.ApplyUpdates(0);
  end
  else
  begin
    cdsCounterTopJobs.CancelUpdates;
  end;
end;

procedure TfrmSolidSurfaceFinalized.FormShow(Sender: TObject);
begin
  cdsCounterTopJobs.Close;
  datCounterTopJobs.Parameters.ParamByName('SolidSurfaceID').Value := FSolidSurfaceID;
  cdsCounterTopJobs.Open;

  LockDown(FIsAdmin, FAllowSolidSurface);

  qryPOSummary.Close;
  qryPOSummary.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOSummary.Open;

  qryPOInfo.Close;
  qryPOInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOInfo.Open;

  tbButtons.SetFocus;
end;

procedure TfrmSolidSurfaceFinalized.LockDown(const aIsAdmin,
  aAllowSolidSurface: Boolean);
begin
  edtProductAmount.Enabled :=
    aIsAdmin or
      (FAllowSolidSurface and cdsCounterTopJobs.FieldByName('ProductAmount').IsNull);

//  edtSalesTaxAmount.Enabled :=
//      aIsAdmin or
//        (FAllowSolidSurface and cdsCounterTopJobs.FieldByName('SalesTaxAmount').IsNull);
//
//  edtFreightAmount.Enabled :=
//      aIsAdmin or
//        (FAllowSolidSurface and cdsCounterTopJobs.FieldByName('FreightAmount').IsNull);

  edtInstallAmount.Enabled :=
      aIsAdmin or
        (FAllowSolidSurface and cdsCounterTopJobs.FieldByName('InstallAmount').IsNull);

  edtOrderDate.Enabled :=
      aIsAdmin or
        (FAllowSolidSurface and cdsCounterTopJobs.FieldByName('Ordered_Date').IsNull);

  edtRequestDate.Enabled :=
      aIsAdmin or
        (FAllowSolidSurface and cdsCounterTopJobs.FieldByName('Order_Requested_Date').IsNull);

  edtAvailableDate.Enabled :=
      aIsAdmin or
        (FAllowSolidSurface and cdsCounterTopJobs.FieldByName('Order_Available_Date').IsNull);
end;

procedure TfrmSolidSurfaceFinalized.SetSolidSurfaceID(const Value: integer);
begin
  FSolidSurfaceID:= Value;
end;

procedure TfrmSolidSurfaceFinalized.SetAllowSolidSurface(const Value: Boolean);
begin
  FAllowSolidSurface := Value;
end;

procedure TfrmSolidSurfaceFinalized.SetIsAdmin(const Value: Boolean);
begin
  FIsAdmin := Value;
end;

procedure TfrmSolidSurfaceFinalized.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmSolidSurfaceFinalized.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
