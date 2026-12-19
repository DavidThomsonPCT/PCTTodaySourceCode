unit ufrmTileFinalized;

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
  TfrmTileFinalized = class(TForm)
    datTileJobs: TADODataSet;
    dsTileJobs: TDataSource;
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
    cdsTileJobs: TClientDataSet;
    dspTileJobs: TDataSetProvider;
    cdsTileJobsID: TAutoIncField;
    cdsTileJobsJobID: TIntegerField;
    cdsTileJobsFinalized_Amount: TBCDField;
    cdsTileJobsInstallAmount: TBCDField;
    cdsTileJobsDiscountAmount: TBCDField;
    cdsTileJobsCalcTotalContract: TCurrencyField;
    cdsTileJobsContractLessDiscount: TCurrencyField;
    cdsTileJobsProductAmount: TBCDField;
    cdsTileJobsContractDiff: TCurrencyField;
    pnlMain: TPanel;
    cdsTileJobsOrder_Number: TWideStringField;
    cdsTileJobsOrdered_Date: TDateTimeField;
    cdsTileJobsOrder_Requested_Date: TDateTimeField;
    cdsTileJobsOrder_Available_Date: TDateTimeField;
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
    btnViewPO: TButton;
    qryPOInfo: TADODataSet;
    dsPOInfo: TDataSource;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cdsTileJobsCalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsTileJobsBeforePost(DataSet: TDataSet);
    procedure btnViewPOClick(Sender: TObject);
  private
    FTileID: integer;
    FJobID: integer;
    FUserID: String;
    FAllowTile: Boolean;
    FIsAdmin: Boolean;
    FProductLineID: integer;
    procedure LockDown(const aIsAdmin, aAllowTile: Boolean);
    procedure SetIsAdmin(const Value: Boolean);
    { Private declarations }
  public
    { Public declarations }
    property TileID: integer read FTileID write FTileID;
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property AllowTile: Boolean read FAllowTile write FAllowTile;
    property IsAdmin: Boolean read FIsAdmin write SetIsAdmin;
    property ProductLineID: integer read FProductLineID write FProductLineID;
  end;

var
  frmTileFinalized: TfrmTileFinalized;

implementation

{$R *.dfm}

uses udmFloorTracking, ufrmProductPurchaseOrders, ufrmProductPurchaseOrderDEF;

procedure TfrmTileFinalized.acCancelExecute(Sender: TObject);
begin
  if cdsTileJobs.State in [dsEdit, dsInsert] then cdsTileJobs.Cancel;
  if cdsTileJobs.ChangeCount > 0 then cdsTileJobs.CancelUpdates;
end;

procedure TfrmTileFinalized.acSaveExecute(Sender: TObject);
begin
  if cdsTileJobs.State in [dsEdit, dsInsert] then cdsTileJobs.Post;
  if cdsTileJobs.ChangeCount > 0 then cdsTileJobs.ApplyUpdates(0);
end;

procedure TfrmTileFinalized.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := cdsTileJobs.Active
    and (cdsTileJobs.State in [dsEdit, dsInsert]) and (cdsTileJobs.RecordCount > 0);

  acCancel.Enabled := cdsTileJobs.Active
    and (cdsTileJobs.State in [dsEdit, dsInsert]) and (cdsTileJobs.RecordCount > 0);
end;

procedure TfrmTileFinalized.btnViewPOClick(Sender: TObject);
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
//        frmProductPurchaseOrderDEF.TileID := FTileID;
        frmProductPurchaseOrderDEF.ProductLineID := FProductLineID;
        frmProductPurchaseOrderDEF.JobID := FJobID;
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

procedure TfrmTileFinalized.cdsTileJobsBeforePost(DataSet: TDataSet);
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

procedure TfrmTileFinalized.cdsTileJobsCalcFields(DataSet: TDataSet);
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

procedure TfrmTileFinalized.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsTileJobs.State in [dsEdit, dsInsert] then cdsTileJobs.Post;
  if cdsTileJobs.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsTileJobs.ApplyUpdates(0);
  end
  else
  begin
    cdsTileJobs.CancelUpdates;
  end;
end;

procedure TfrmTileFinalized.FormShow(Sender: TObject);
begin
  cdsTileJobs.Close;
  datTileJobs.Parameters.ParamByName('TileID').Value := FTileID;
  cdsTileJobs.Open;
  LockDown(FIsAdmin, FAllowTile);

  qryPOSummary.Close;
  qryPOSummary.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOSummary.Open;

  qryPOInfo.Close;
  qryPOInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOInfo.Open;

  tbButtons.SetFocus;
end;

procedure TfrmTileFinalized.LockDown(const aIsAdmin, aAllowTile: Boolean);
begin
  edtProductAmount.Enabled :=
    aIsAdmin or
      (FAllowTile and cdsTileJobs.FieldByName('ProductAmount').IsNull);

//  edtSalesTaxAmount.Enabled :=
//      aIsAdmin or
//        (FAllowTile and cdsTileJobs.FieldByName('SalesTaxAmount').IsNull);
//
//  edtFreightAmount.Enabled :=
//      aIsAdmin or
//        (FAllowTile and cdsTileJobs.FieldByName('FreightAmount').IsNull);

  edtInstallAmount.Enabled :=
      aIsAdmin or
        (FAllowTile and cdsTileJobs.FieldByName('InstallAmount').IsNull);

  edtOrderDate.Enabled :=
      aIsAdmin or
        (FAllowTile and cdsTileJobs.FieldByName('Ordered_Date').IsNull);

  edtRequestDate.Enabled :=
      aIsAdmin or
        (FAllowTile and cdsTileJobs.FieldByName('Order_Requested_Date').IsNull);

  edtAvailableDate.Enabled :=
      aIsAdmin or
        (FAllowTile and cdsTileJobs.FieldByName('Order_Available_Date').IsNull);
end;

procedure TfrmTileFinalized.SetIsAdmin(const Value: Boolean);
begin
  FIsAdmin := Value;
end;

end.
