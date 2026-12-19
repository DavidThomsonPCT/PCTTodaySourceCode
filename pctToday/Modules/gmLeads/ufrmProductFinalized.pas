unit ufrmProductFinalized;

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
  TfrmProductFinalized = class(TForm)
    datTile: TADODataSet;
    dsProduct: TDataSource;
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
    cdsProduct: TClientDataSet;
    dspProduct: TDataSetProvider;
    cdsProductID: TAutoIncField;
    cdsProductJobID: TIntegerField;
    cdsProductFinalized_Amount: TBCDField;
    cdsProductInstallAmount: TBCDField;
    cdsProductDiscountAmount: TBCDField;
    cdsProductCalcTotalContract: TCurrencyField;
    cdsProductContractLessDiscount: TCurrencyField;
    cdsProductProductAmount: TBCDField;
    cdsProductContractDiff: TCurrencyField;
    pnlMain: TPanel;
    cdsProductOrder_Number: TWideStringField;
    cdsProductOrdered_Date: TDateTimeField;
    cdsProductOrder_Requested_Date: TDateTimeField;
    cdsProductOrder_Available_Date: TDateTimeField;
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
    pnlProduct: TPanel;
    datWood: TADODataSet;
    datCarpet: TADODataSet;
    datDesign: TADODataSet;
    datCounterTop: TADODataSet;
    datWindow: TADODataSet;
    datAppliance: TADODataSet;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cdsProductCalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsProductBeforePost(DataSet: TDataSet);
    procedure btnViewPOClick(Sender: TObject);
  private
    FID: integer;
    FJobID: integer;
    FUserID: String;
    FAllowProduct: Boolean;
    FIsAdmin: Boolean;
    FProductLineID: integer;
    FSolidSurface, FTile, FWood, FCarpet, FWindow, FAppliance, FDesign: boolean;
    procedure LockDown(const aIsAdmin, aAllowProduct: Boolean);
    procedure SetIsAdmin(const Value: Boolean);
    procedure GetPOSummary;
    procedure GetProduct(const aID: integer);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property AllowProduct: Boolean read FAllowProduct write FAllowProduct;
    property IsAdmin: Boolean read FIsAdmin write SetIsAdmin;
    property ProductLineID: integer read FProductLineID write FProductLineID;
  end;

var
  frmProductFinalized: TfrmProductFinalized;

implementation

{$R *.dfm}

uses udmFloorTracking, ufrmProductPurchaseOrders, ufrmProductPurchaseOrderDEF,
  ugasBinder;

procedure TfrmProductFinalized.acCancelExecute(Sender: TObject);
begin
  if cdsProduct.State in [dsEdit, dsInsert] then cdsProduct.Cancel;
  if cdsProduct.ChangeCount > 0 then cdsProduct.CancelUpdates;
end;

procedure TfrmProductFinalized.acSaveExecute(Sender: TObject);
begin
  if cdsProduct.State in [dsEdit, dsInsert] then cdsProduct.Post;
  if cdsProduct.ChangeCount > 0 then cdsProduct.ApplyUpdates(0);
end;

procedure TfrmProductFinalized.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := cdsProduct.Active
    and (cdsProduct.State in [dsEdit, dsInsert]) and (cdsProduct.RecordCount > 0);

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductFinalized.btnViewPOClick(Sender: TObject);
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
//        frmProductPurchaseOrderDEF.TileID := FID;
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
    GetPOSummary;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductFinalized.cdsProductBeforePost(DataSet: TDataSet);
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

procedure TfrmProductFinalized.cdsProductCalcFields(DataSet: TDataSet);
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

procedure TfrmProductFinalized.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsProduct.State in [dsEdit, dsInsert] then cdsProduct.Post;
  if cdsProduct.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsProduct.ApplyUpdates(0);
  end
  else
  begin
    cdsProduct.CancelUpdates;
  end;
end;

procedure TfrmProductFinalized.FormShow(Sender: TObject);
begin
  FAppliance := FProductLineID = 2;
  FSolidSurface := FProductLineID = 3;
  FTile := FProductLineID = 5;
  FWood := FProductLineID = 6;
  FCarpet := FProductLineID = 7;
  FWindow := FProductLineID = 8;
  FDesign := FProductLineID = 9;

  if FAppliance then
  begin
    pnlProduct.Caption := 'Appliance';
    pnlProduct.Color := gasBinder.styAppliance.Color;
  end
  else
  if FSolidSurface then
  begin
    pnlProduct.Caption := 'Solid Surface';
    pnlProduct.Color := gasBinder.stySolidSurface.Color;
  end
  else
  if FTile then
  begin
    pnlProduct.Caption := 'Tile';
    pnlProduct.Color := gasBinder.styTile.Color;
  end
  else
  if FWood then
  begin
    pnlProduct.Caption := 'Wood';
    pnlProduct.Color := gasBinder.styWood.Color;
  end
  else
  if FCarpet then
  begin
    pnlProduct.Caption := 'Carpet';
    pnlProduct.Color := gasBinder.styCarpet.Color;
  end
  else
  if FWindow then
  begin
    pnlProduct.Caption := 'Window Covering';
    pnlProduct.Color := gasBinder.styWindow.Color;
  end;
  if FDesign then
  begin
    pnlProduct.Caption := 'Design Services';
    pnlProduct.Color := gasBinder.styDesign.Color;
  end;

  GetProduct(FID);
  LockDown(FIsAdmin, FAllowProduct);

  GetPOSummary;

  qryPOInfo.Close;
  qryPOInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOInfo.Open;

  tbButtons.SetFocus;
end;

procedure TfrmProductFinalized.LockDown(const aIsAdmin, aAllowProduct: Boolean);
begin
  edtProductAmount.Enabled :=
    aIsAdmin or
      (FAllowProduct and cdsProduct.FieldByName('ProductAmount').IsNull);
//  edtSalesTaxAmount.Enabled :=
//      aIsAdmin or
//        (FAllowProduct and cdsTileJobs.FieldByName('SalesTaxAmount').IsNull);
//  edtFreightAmount.Enabled :=
//      aIsAdmin or
//        (FAllowProduct and cdsTileJobs.FieldByName('FreightAmount').IsNull);
  edtInstallAmount.Enabled :=
      aIsAdmin or
        (FAllowProduct and cdsProduct.FieldByName('InstallAmount').IsNull);
  edtOrderDate.Enabled :=
      aIsAdmin or
        (FAllowProduct and cdsProduct.FieldByName('Ordered_Date').IsNull);
  edtRequestDate.Enabled :=
      aIsAdmin or
        (FAllowProduct and cdsProduct.FieldByName('Order_Requested_Date').IsNull);
  edtAvailableDate.Enabled :=
      aIsAdmin or
        (FAllowProduct and cdsProduct.FieldByName('Order_Available_Date').IsNull);
end;

procedure TfrmProductFinalized.SetIsAdmin(const Value: Boolean);
begin
  FIsAdmin := Value;
end;

procedure TfrmProductFinalized.GetPOSummary;
begin
  qryPOSummary.Close;
  qryPOSummary.Parameters.ParamByName('JobID').Value := FJobID;
  qryPOSummary.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
  qryPOSummary.Open;
end;

procedure TfrmProductFinalized.GetProduct(const aID: integer);
begin
  if FAppliance then dspProduct.DataSet := datAppliance;
  if FSolidSurface then dspProduct.DataSet := datCounterTop;
  if FTile then dspProduct.DataSet := datTile;
  if FDesign then dspProduct.DataSet := datDesign;
  if FWood then dspProduct.DataSet := datWood;
  if FCarpet then dspProduct.DataSet := datCarpet;
  if FWindow then dspProduct.DataSet := datWindow;

  cdsProduct.Close;
  if FAppliance then datAppliance.Parameters.ParamByName('ID').Value := FID;
  if FSolidSurface then datCounterTop.Parameters.ParamByName('ID').Value := FID;
  if FTile then datTile.Parameters.ParamByName('ID').Value := FID;
  if FDesign then datDesign.Parameters.ParamByName('ID').Value := FID;
  if FWood then datWood.Parameters.ParamByName('ID').Value := FID;
  if FCarpet then datCarpet.Parameters.ParamByName('ID').Value := FID;
  if FWindow then datWindow.Parameters.ParamByName('ID').Value := FID;
  cdsProduct.Open;
end;

end.
