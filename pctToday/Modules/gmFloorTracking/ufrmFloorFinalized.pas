unit ufrmFloorFinalized;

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
  TfrmFloorFinalized = class(TForm)
    datFloorJobs: TADODataSet;
    dsFloorJobs: TDataSource;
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
    cdsFloorJobs: TClientDataSet;
    dspFloorJobs: TDataSetProvider;
    cdsFloorJobsID: TAutoIncField;
    cdsFloorJobsJobID: TIntegerField;
    cdsFloorJobsFinalized_Amount: TBCDField;
    cdsFloorJobsInstallAmount: TBCDField;
    cdsFloorJobsDiscountAmount: TBCDField;
    cdsFloorJobsCalcTotalContract: TCurrencyField;
    cdsFloorJobsContractLessDiscount: TCurrencyField;
    cdsFloorJobsProductAmount: TBCDField;
    cdsFloorJobsContractDiff: TCurrencyField;
    pnlMain: TPanel;
    cdsFloorJobsOrder_Number: TWideStringField;
    cdsFloorJobsOrdered_Date: TDateTimeField;
    cdsFloorJobsOrder_Requested_Date: TDateTimeField;
    cdsFloorJobsOrder_Available_Date: TDateTimeField;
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
    qryPOInfo: TADODataSet;
    dsPOInfo: TDataSource;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cdsFloorJobsCalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsFloorJobsBeforePost(DataSet: TDataSet);
    procedure Button1Click(Sender: TObject);
  private
    FFloorID: integer;
    FJobID: integer;
    FUserID: String;
    FAllowFloor: Boolean;
    FIsAdmin: Boolean;
    FProductLineID: integer;
    procedure LockDown(const aIsAdmin, aAllowFloor: Boolean);
    procedure SetFloor(const Value: Boolean);
    procedure SetIsAdmin(const Value: Boolean);
    { Private declarations }
  public
    { Public declarations }
    property FloorID: integer read FFloorID write FFloorID;
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property AllowFloor: Boolean read FAllowFloor write SetFloor;
    property IsAdmin: Boolean read FIsAdmin write SetIsAdmin;
    property ProductLineID: integer read FProductLineID write FProductLineID;
  end;

var
  frmFloorFinalized: TfrmFloorFinalized;

implementation

{$R *.dfm}

uses udmFloorTracking, ufrmProductPurchaseOrders, ufrmProductPurchaseOrderDEF;

procedure TfrmFloorFinalized.acCancelExecute(Sender: TObject);
begin
  if cdsFloorJobs.State in [dsEdit, dsInsert] then cdsFloorJobs.Cancel;
  if cdsFloorJobs.ChangeCount > 0 then cdsFloorJobs.CancelUpdates;
end;

procedure TfrmFloorFinalized.acSaveExecute(Sender: TObject);
begin
  if cdsFloorJobs.State in [dsEdit, dsInsert] then cdsFloorJobs.Post;
  if cdsFloorJobs.ChangeCount > 0 then cdsFloorJobs.ApplyUpdates(0);
end;

procedure TfrmFloorFinalized.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := cdsFloorJobs.Active
    and (cdsFloorJobs.State in [dsEdit, dsInsert]) and (cdsFloorJobs.RecordCount > 0);

  acCancel.Enabled := cdsFloorJobs.Active
    and (cdsFloorJobs.State in [dsEdit, dsInsert]) and (cdsFloorJobs.RecordCount > 0);
end;

procedure TfrmFloorFinalized.Button1Click(Sender: TObject);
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
    begin
      frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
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

procedure TfrmFloorFinalized.cdsFloorJobsBeforePost(DataSet: TDataSet);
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

procedure TfrmFloorFinalized.cdsFloorJobsCalcFields(DataSet: TDataSet);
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
            DataSet.FieldByName('DiscountAmount').AsCurrency;

  DataSet.FieldByName('ContractDiff').AsCurrency :=
    DataSet.FieldByName('Finalized_Amount').AsCurrency - DataSet.FieldByName('CalcTotalContract').AsCurrency;

  if DataSet.FieldByName('CalcTotalContract').AsCurrency <> DataSet.FieldByName('Finalized_Amount').AsCurrency then
    edtTotalContract.StyleDisabled.Color := clRed
  else
    edtTotalContract.StyleDisabled.Color := clBtnFace;
end;

procedure TfrmFloorFinalized.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsFloorJobs.State in [dsEdit, dsInsert] then cdsFloorJobs.Post;
  if cdsFloorJobs.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsFloorJobs.ApplyUpdates(0);
  end
  else
  begin
    cdsFloorJobs.CancelUpdates;
  end;
end;

procedure TfrmFloorFinalized.FormShow(Sender: TObject);
begin
  cdsFloorJobs.Close;
  datFloorJobs.Parameters.ParamByName('FloorID').Value := FFloorID;
  cdsFloorJobs.Open;
  LockDown(FIsAdmin, FAllowFloor);

  qryPOSummary.Close;
  qryPOSummary.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOSummary.Open;

  qryPOInfo.Close;
  qryPOInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOInfo.Open;

  tbButtons.SetFocus;
end;

procedure TfrmFloorFinalized.LockDown(const aIsAdmin, aAllowFloor: Boolean);
begin
  edtProductAmount.Enabled :=
    aIsAdmin or
      (FAllowFloor and cdsFloorJobs.FieldByName('ProductAmount').IsNull);

//  edtSalesTaxAmount.Enabled :=
//      aIsAdmin or
//        (FAllowFloor and cdsFloorJobs.FieldByName('SalesTaxAmount').IsNull);
//
//  edtFreightAmount.Enabled :=
//      aIsAdmin or
//        (FAllowFloor and cdsFloorJobs.FieldByName('FreightAmount').IsNull);

  edtInstallAmount.Enabled :=
      aIsAdmin or
        (FAllowFloor and cdsFloorJobs.FieldByName('InstallAmount').IsNull);

  edtOrderDate.Enabled :=
      aIsAdmin or
        (FAllowFloor and cdsFloorJobs.FieldByName('Ordered_Date').IsNull);

  edtRequestDate.Enabled :=
      aIsAdmin or
        (FAllowFloor and cdsFloorJobs.FieldByName('Order_Requested_Date').IsNull);

  edtAvailableDate.Enabled :=
      aIsAdmin or
        (FAllowFloor and cdsFloorJobs.FieldByName('Order_Available_Date').IsNull);
end;

procedure TfrmFloorFinalized.SetFloor(const Value: Boolean);
begin
  FAllowFloor := Value;
end;

procedure TfrmFloorFinalized.SetIsAdmin(const Value: Boolean);
begin
  FIsAdmin := Value;
end;

end.
