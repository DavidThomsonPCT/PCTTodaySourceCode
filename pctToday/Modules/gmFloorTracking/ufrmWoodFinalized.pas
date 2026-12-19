unit ufrmWoodFinalized;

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
  TfrmWoodFinalized = class(TForm)
    datWoodJobs: TADODataSet;
    dsWoodJobs: TDataSource;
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
    cdsWoodJobs: TClientDataSet;
    dspWoodJobs: TDataSetProvider;
    cdsWoodJobsID: TAutoIncField;
    cdsWoodJobsJobID: TIntegerField;
    cdsWoodJobsFinalized_Amount: TBCDField;
    cdsWoodJobsInstallAmount: TBCDField;
    cdsWoodJobsDiscountAmount: TBCDField;
    cdsWoodJobsCalcTotalContract: TCurrencyField;
    cdsWoodJobsContractLessDiscount: TCurrencyField;
    cdsWoodJobsProductAmount: TBCDField;
    cdsWoodJobsContractDiff: TCurrencyField;
    pnlMain: TPanel;
    cdsWoodJobsOrder_Number: TWideStringField;
    cdsWoodJobsOrdered_Date: TDateTimeField;
    cdsWoodJobsOrder_Requested_Date: TDateTimeField;
    cdsWoodJobsOrder_Available_Date: TDateTimeField;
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
    procedure cdsWoodJobsCalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsWoodJobsBeforePost(DataSet: TDataSet);
    procedure Button1Click(Sender: TObject);
  private
    FWoodID: integer;
    FJobID: integer;
    FUserID: String;
    FAllowWood: Boolean;
    FIsAdmin: Boolean;
    FProductLineID: integer;
    procedure LockDown(const aIsAdmin, aAllowWood: Boolean);
    procedure SetIsAdmin(const Value: Boolean);
    { Private declarations }
  public
    { Public declarations }
    property WoodID: integer read FWoodID write FWoodID;
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property AllowWood: Boolean read FAllowWood write FAllowWood;
    property IsAdmin: Boolean read FIsAdmin write SetIsAdmin;
    property ProductLineID: integer read FProductLineID write FProductLineID;
  end;

var
  frmWoodFinalized: TfrmWoodFinalized;

implementation

{$R *.dfm}

uses udmFloorTracking, ufrmProductPurchaseOrders, ufrmProductPurchaseOrderDEF;

procedure TfrmWoodFinalized.acCancelExecute(Sender: TObject);
begin
  if cdsWoodJobs.State in [dsEdit, dsInsert] then cdsWoodJobs.Cancel;
  if cdsWoodJobs.ChangeCount > 0 then cdsWoodJobs.CancelUpdates;
end;

procedure TfrmWoodFinalized.acSaveExecute(Sender: TObject);
begin
  if cdsWoodJobs.State in [dsEdit, dsInsert] then cdsWoodJobs.Post;
  if cdsWoodJobs.ChangeCount > 0 then cdsWoodJobs.ApplyUpdates(0);
end;

procedure TfrmWoodFinalized.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := cdsWoodJobs.Active
    and (cdsWoodJobs.State in [dsEdit, dsInsert]) and (cdsWoodJobs.RecordCount > 0);

  acCancel.Enabled := cdsWoodJobs.Active
    and (cdsWoodJobs.State in [dsEdit, dsInsert]) and (cdsWoodJobs.RecordCount > 0);
end;

procedure TfrmWoodFinalized.Button1Click(Sender: TObject);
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

procedure TfrmWoodFinalized.cdsWoodJobsBeforePost(DataSet: TDataSet);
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

procedure TfrmWoodFinalized.cdsWoodJobsCalcFields(DataSet: TDataSet);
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

procedure TfrmWoodFinalized.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsWoodJobs.State in [dsEdit, dsInsert] then cdsWoodJobs.Post;
  if cdsWoodJobs.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsWoodJobs.ApplyUpdates(0);
  end
  else
  begin
    cdsWoodJobs.CancelUpdates;
  end;
end;

procedure TfrmWoodFinalized.FormShow(Sender: TObject);
begin
  cdsWoodJobs.Close;
  datWoodJobs.Parameters.ParamByName('WoodID').Value := FWoodID;
  cdsWoodJobs.Open;
  LockDown(FIsAdmin, FAllowWood);

  qryPOSummary.Close;
  qryPOSummary.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOSummary.Open;

  qryPOInfo.Close;
  qryPOInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOInfo.Open;

  tbButtons.SetFocus;
end;

procedure TfrmWoodFinalized.LockDown(const aIsAdmin, aAllowWood: Boolean);
begin
  edtProductAmount.Enabled :=
    aIsAdmin or
      (FAllowWood and cdsWoodJobs.FieldByName('ProductAmount').IsNull);

//  edtSalesTaxAmount.Enabled :=
//      aIsAdmin or
//        (FAllowWood and cdsWoodJobs.FieldByName('SalesTaxAmount').IsNull);
//
//  edtFreightAmount.Enabled :=
//      aIsAdmin or
//        (FAllowWood and cdsWoodJobs.FieldByName('FreightAmount').IsNull);

  edtInstallAmount.Enabled :=
      aIsAdmin or
        (FAllowWood and cdsWoodJobs.FieldByName('InstallAmount').IsNull);

  edtOrderDate.Enabled :=
      aIsAdmin or
        (FAllowWood and cdsWoodJobs.FieldByName('Ordered_Date').IsNull);

  edtRequestDate.Enabled :=
      aIsAdmin or
        (FAllowWood and cdsWoodJobs.FieldByName('Order_Requested_Date').IsNull);

  edtAvailableDate.Enabled :=
      aIsAdmin or
        (FAllowWood and cdsWoodJobs.FieldByName('Order_Available_Date').IsNull);
end;

procedure TfrmWoodFinalized.SetIsAdmin(const Value: Boolean);
begin
  FIsAdmin := Value;
end;

end.
