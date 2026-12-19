unit ufrmDesignFinalized;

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
  TfrmDesignFinalized = class(TForm)
    datDesignJobs: TADODataSet;
    dsDesignJobs: TDataSource;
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
    cdsDesignJobs: TClientDataSet;
    dspDesignJobs: TDataSetProvider;
    cdsDesignJobsID: TAutoIncField;
    cdsDesignJobsJobID: TIntegerField;
    cdsDesignJobsFinalized_Amount: TBCDField;
    cdsDesignJobsInstallAmount: TBCDField;
    cdsDesignJobsDiscountAmount: TBCDField;
    cdsDesignJobsCalcTotalContract: TCurrencyField;
    cdsDesignJobsContractLessDiscount: TCurrencyField;
    cdsDesignJobsProductAmount: TBCDField;
    cdsDesignJobsContractDiff: TCurrencyField;
    pnlMain: TPanel;
    cdsDesignJobsOrder_Number: TWideStringField;
    cdsDesignJobsOrdered_Date: TDateTimeField;
    cdsDesignJobsOrder_Requested_Date: TDateTimeField;
    cdsDesignJobsOrder_Available_Date: TDateTimeField;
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
    procedure cdsDesignJobsCalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsDesignJobsBeforePost(DataSet: TDataSet);
    procedure Button1Click(Sender: TObject);
  private
    FDesignID: integer;
    FJobID: integer;
    FUserID: String;
    FAllowDesign: Boolean;
    FIsAdmin: Boolean;
    FProductLineID: integer;
    procedure LockDown(const aIsAdmin, aAllowDesign: Boolean);
    procedure SetDesign(const Value: Boolean);
    procedure SetIsAdmin(const Value: Boolean);
    { Private declarations }
  public
    { Public declarations }
    property DesignID: integer read FDesignID write FDesignID;
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property AllowDesign: Boolean read FAllowDesign write SetDesign;
    property IsAdmin: Boolean read FIsAdmin write SetIsAdmin;
    property ProductLineID: integer read FProductLineID write FProductLineID;
  end;

var
  frmDesignFinalized: TfrmDesignFinalized;

implementation

{$R *.dfm}

uses udmDesignTracking, ufrmProductPurchaseOrders, ufrmProductPurchaseOrderDEF;

procedure TfrmDesignFinalized.acCancelExecute(Sender: TObject);
begin
  if cdsDesignJobs.State in [dsEdit, dsInsert] then cdsDesignJobs.Cancel;
  if cdsDesignJobs.ChangeCount > 0 then cdsDesignJobs.CancelUpdates;
end;

procedure TfrmDesignFinalized.acSaveExecute(Sender: TObject);
begin
  if cdsDesignJobs.State in [dsEdit, dsInsert] then cdsDesignJobs.Post;
  if cdsDesignJobs.ChangeCount > 0 then cdsDesignJobs.ApplyUpdates(0);
end;

procedure TfrmDesignFinalized.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := cdsDesignJobs.Active
    and (cdsDesignJobs.State in [dsEdit, dsInsert]) and (cdsDesignJobs.RecordCount > 0);

  acCancel.Enabled := cdsDesignJobs.Active
    and (cdsDesignJobs.State in [dsEdit, dsInsert]) and (cdsDesignJobs.RecordCount > 0);
end;

procedure TfrmDesignFinalized.Button1Click(Sender: TObject);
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
      frmProductPurchaseOrderDEF := frmProductPurchaseOrderDEF.Create(Self);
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

procedure TfrmDesignFinalized.cdsDesignJobsBeforePost(DataSet: TDataSet);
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

procedure TfrmDesignFinalized.cdsDesignJobsCalcFields(DataSet: TDataSet);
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

procedure TfrmDesignFinalized.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsDesignJobs.State in [dsEdit, dsInsert] then cdsDesignJobs.Post;
  if cdsDesignJobs.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsDesignJobs.ApplyUpdates(0);
  end
  else
  begin
    cdsDesignJobs.CancelUpdates;
  end;
end;

procedure TfrmDesignFinalized.FormShow(Sender: TObject);
begin
  cdsDesignJobs.Close;
  datDesignJobs.Parameters.ParamByName('DesignID').Value := FDesignID;
  cdsDesignJobs.Open;
  LockDown(FIsAdmin, FAllowDesign);

  qryPOSummary.Close;
  qryPOSummary.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOSummary.Open;

  qryPOInfo.Close;
  qryPOInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOInfo.Open;

  tbButtons.SetFocus;
end;

procedure TfrmDesignFinalized.LockDown(const aIsAdmin, aAllowDesign: Boolean);
begin
  edtProductAmount.Enabled :=
    aIsAdmin or
      (FAllowDesign and cdsDesignJobs.FieldByName('ProductAmount').IsNull);

//  edtSalesTaxAmount.Enabled :=
//      aIsAdmin or
//        (FAllowDesign and cdsDesignJobs.FieldByName('SalesTaxAmount').IsNull);
//
//  edtFreightAmount.Enabled :=
//      aIsAdmin or
//        (FAllowDesign and cdsDesignJobs.FieldByName('FreightAmount').IsNull);

  edtInstallAmount.Enabled :=
      aIsAdmin or
        (FAllowDesign and cdsDesignJobs.FieldByName('InstallAmount').IsNull);

  edtOrderDate.Enabled :=
      aIsAdmin or
        (FAllowDesign and cdsDesignJobs.FieldByName('Ordered_Date').IsNull);

  edtRequestDate.Enabled :=
      aIsAdmin or
        (FAllowDesign and cdsDesignJobs.FieldByName('Order_Requested_Date').IsNull);

  edtAvailableDate.Enabled :=
      aIsAdmin or
        (FAllowDesign and cdsDesignJobs.FieldByName('Order_Available_Date').IsNull);
end;

procedure TfrmDesignFinalized.SetDesign(const Value: Boolean);
begin
  FAllowDesign := Value;
end;

procedure TfrmDesignFinalized.SetIsAdmin(const Value: Boolean);
begin
  FIsAdmin := Value;
end;

end.
