unit ufrmCarpetFinalized;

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
  TfrmCarpetFinalized = class(TForm)
    datCarpetJobs: TADODataSet;
    dsCarpetJobs: TDataSource;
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
    cdsCarpetJobs: TClientDataSet;
    dspCarpetJobs: TDataSetProvider;
    cdsCarpetJobsID: TAutoIncField;
    cdsCarpetJobsJobID: TIntegerField;
    cdsCarpetJobsFinalized_Amount: TBCDField;
    cdsCarpetJobsInstallAmount: TBCDField;
    cdsCarpetJobsDiscountAmount: TBCDField;
    cdsCarpetJobsCalcTotalContract: TCurrencyField;
    cdsCarpetJobsContractLessDiscount: TCurrencyField;
    cdsCarpetJobsProductAmount: TBCDField;
    cdsCarpetJobsContractDiff: TCurrencyField;
    pnlMain: TPanel;
    cdsCarpetJobsOrder_Number: TWideStringField;
    cdsCarpetJobsOrdered_Date: TDateTimeField;
    cdsCarpetJobsOrder_Requested_Date: TDateTimeField;
    cdsCarpetJobsOrder_Available_Date: TDateTimeField;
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
    procedure cdsCarpetJobsCalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsCarpetJobsBeforePost(DataSet: TDataSet);
    procedure Button1Click(Sender: TObject);
  private
    FCarpetID: integer;
    FJobID: integer;
    FUserID: String;
    FAllowCarpet: Boolean;
    FIsAdmin: Boolean;
    FProductLineID: integer;
    procedure LockDown(const aIsAdmin, aAllowCarpet: Boolean);
    procedure SetIsAdmin(const Value: Boolean);
    { Private declarations }
  public
    { Public declarations }
    property CarpetID: integer read FCarpetID write FCarpetID;
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property AllowCarpet: Boolean read FAllowCarpet write FAllowCarpet;
    property IsAdmin: Boolean read FIsAdmin write SetIsAdmin;
    property ProductLineID: integer read FProductLineID write FProductLineID;
  end;

var
  frmCarpetFinalized: TfrmCarpetFinalized;

implementation

{$R *.dfm}

uses udmFloorTracking, ufrmProductPurchaseOrders, ufrmProductPurchaseOrderDEF;

procedure TfrmCarpetFinalized.acCancelExecute(Sender: TObject);
begin
  if cdsCarpetJobs.State in [dsEdit, dsInsert] then cdsCarpetJobs.Cancel;
  if cdsCarpetJobs.ChangeCount > 0 then cdsCarpetJobs.CancelUpdates;
end;

procedure TfrmCarpetFinalized.acSaveExecute(Sender: TObject);
begin
  if cdsCarpetJobs.State in [dsEdit, dsInsert] then cdsCarpetJobs.Post;
  if cdsCarpetJobs.ChangeCount > 0 then cdsCarpetJobs.ApplyUpdates(0);
end;

procedure TfrmCarpetFinalized.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := cdsCarpetJobs.Active
    and (cdsCarpetJobs.State in [dsEdit, dsInsert]) and (cdsCarpetJobs.RecordCount > 0);

  acCancel.Enabled := cdsCarpetJobs.Active
    and (cdsCarpetJobs.State in [dsEdit, dsInsert]) and (cdsCarpetJobs.RecordCount > 0);
end;

procedure TfrmCarpetFinalized.Button1Click(Sender: TObject);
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

procedure TfrmCarpetFinalized.cdsCarpetJobsBeforePost(DataSet: TDataSet);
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

procedure TfrmCarpetFinalized.cdsCarpetJobsCalcFields(DataSet: TDataSet);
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

procedure TfrmCarpetFinalized.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsCarpetJobs.State in [dsEdit, dsInsert] then cdsCarpetJobs.Post;
  if cdsCarpetJobs.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsCarpetJobs.ApplyUpdates(0);
  end
  else
  begin
    cdsCarpetJobs.CancelUpdates;
  end;
end;

procedure TfrmCarpetFinalized.FormShow(Sender: TObject);
begin
  cdsCarpetJobs.Close;
  datCarpetJobs.Parameters.ParamByName('CarpetID').Value := FCarpetID;
  cdsCarpetJobs.Open;
  LockDown(FIsAdmin, FAllowCarpet);

  qryPOSummary.Close;
  qryPOSummary.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOSummary.Open;

  qryPOInfo.Close;
  qryPOInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOInfo.Open;

  tbButtons.SetFocus;
end;

procedure TfrmCarpetFinalized.LockDown(const aIsAdmin, aAllowCarpet: Boolean);
begin
  edtProductAmount.Enabled :=
    aIsAdmin or
      (FAllowCarpet and cdsCarpetJobs.FieldByName('ProductAmount').IsNull);

//  edtSalesTaxAmount.Enabled :=
//      aIsAdmin or
//        (FAllowCarpet and cdsCarpetJobs.FieldByName('SalesTaxAmount').IsNull);
//
//  edtFreightAmount.Enabled :=
//      aIsAdmin or
//        (FAllowCarpet and cdsCarpetJobs.FieldByName('FreightAmount').IsNull);

  edtInstallAmount.Enabled :=
      aIsAdmin or
        (FAllowCarpet and cdsCarpetJobs.FieldByName('InstallAmount').IsNull);

  edtOrderDate.Enabled :=
      aIsAdmin or
        (FAllowCarpet and cdsCarpetJobs.FieldByName('Ordered_Date').IsNull);

  edtRequestDate.Enabled :=
      aIsAdmin or
        (FAllowCarpet and cdsCarpetJobs.FieldByName('Order_Requested_Date').IsNull);

  edtAvailableDate.Enabled :=
      aIsAdmin or
        (FAllowCarpet and cdsCarpetJobs.FieldByName('Order_Available_Date').IsNull);
end;

procedure TfrmCarpetFinalized.SetIsAdmin(const Value: Boolean);
begin
  FIsAdmin := Value;
end;

end.
