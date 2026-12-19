unit ufrmCabinetPurchaseOrdersDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxStyles, cxDBData, cxLabel, PCTPrintPreview, PCTPrint, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, PCTResetGrid, PCTRefreshButton, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxCurrencyEdit, dxPSCore,
  cxButtons, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations;

type
  TfrmCabinetPurchaseOrdersDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsPOItems: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    datPOItems: TFDQuery;
    ToolButton2: TToolButton;
    datPOHeader: TFDQuery;
    dsPOHeader: TDataSource;
    btnRefresh: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    ToolButton3: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    datPOItemsID: TFDAutoIncField;
    datPOItemsPOHeaderID: TIntegerField;
    datPOItemsPartNumber: TStringField;
    datPOItemsQty: TBCDField;
    datPOItemsCost: TFMTBCDField;
    datPOItemsCreatedBy: TStringField;
    datPOItemsCreatedDate: TSQLTimeStampField;
    datPOItemsQtyEnteredBy: TStringField;
    datPOItemsQtyEnteredDate: TSQLTimeStampField;
    datPOItemsReceivedQty: TBCDField;
    datPOItemsReceivedBy: TStringField;
    datPOItemsReceivedDate: TSQLTimeStampField;
    datPOItemsShippedToCustomerBy: TStringField;
    datPOItemsShippedToCustomerDate: TSQLTimeStampField;
    datPOItemsAccruedBy: TStringField;
    datPOItemsAccruedDate: TSQLTimeStampField;
    datPOItemsPaidBy: TStringField;
    datPOItemsPaidDate: TSQLTimeStampField;
    datPOItemsProductDescription: TStringField;
    datPOItemsProductName: TStringField;
    datPOItemsMaterial: TStringField;
    datPOItemsTotalPrice: TCurrencyField;
    datPOItemsTotalQty: TAggregateField;
    pnlStages: TJvCaptionPanel;
    pnlMain: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    edtVendor: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtPONumber: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtJobNumPart: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edtJobName: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edtMfgStart: TcxDBDateEdit;
    cxLabel6: TcxLabel;
    edtCommittedDeliveryDate: TcxDBDateEdit;
    edtFreightCost: TcxDBCurrencyEdit;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    edtTaxAmount: TcxDBCurrencyEdit;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    edtMaterial: TcxCurrencyEdit;
    edtTotal: TcxCurrencyEdit;
    pnlCabinetPurchaseOrders: TJvCaptionPanel;
    grdItems: TcxGrid;
    tvItems: TcxGridDBTableView;
    tvItemsID: TcxGridDBColumn;
    tvItemsPOHeaderID: TcxGridDBColumn;
    tvItemsPartNumber: TcxGridDBColumn;
    tvItemsQty: TcxGridDBColumn;
    tvItemsQtyEnteredBy: TcxGridDBColumn;
    tvItemsQtyEnteredDate: TcxGridDBColumn;
    tvItemsProductDescription: TcxGridDBColumn;
    tvItemsMaterial: TcxGridDBColumn;
    tvItemsCost: TcxGridDBColumn;
    tvItemsExtCost: TcxGridDBColumn;
    tvItemsReceivedQty: TcxGridDBColumn;
    tvItemsReceivedBy: TcxGridDBColumn;
    tvItemsReceivedDate: TcxGridDBColumn;
    tvItemsShippedToCustomerBy: TcxGridDBColumn;
    tvItemsShippedToCustomerDate: TcxGridDBColumn;
    tvItemsAccruedBy: TcxGridDBColumn;
    tvItemsAccruedDate: TcxGridDBColumn;
    tvItemsPaidBy: TcxGridDBColumn;
    tvItemsPaidDate: TcxGridDBColumn;
    lvItems: TcxGridLevel;
    pnlCreated: TJvCaptionPanel;
    cxLabel11: TcxLabel;
    edtCreatedDate: TcxDBDateEdit;
    cxLabel12: TcxLabel;
    edtCreatedBy: TcxDBTextEdit;
    pnlOrderRequest: TJvCaptionPanel;
    cxLabel13: TcxLabel;
    edtReadyDate: TcxDBDateEdit;
    cxLabel14: TcxLabel;
    edtReadyBy: TcxDBTextEdit;
    pnlSentToVendor: TJvCaptionPanel;
    cxLabel15: TcxLabel;
    edtSentDate: TcxDBDateEdit;
    cxLabel16: TcxLabel;
    edtSentBy: TcxDBTextEdit;
    pnlDeliveryToJob: TJvCaptionPanel;
    cxLabel17: TcxLabel;
    edtDeliveredDate: TcxDBDateEdit;
    cxLabel18: TcxLabel;
    edtDeliveredBy: TcxDBTextEdit;
    pnlMaterialReceived: TJvCaptionPanel;
    cxLabel19: TcxLabel;
    edtExpectedReceivedDate: TcxDBDateEdit;
    cxLabel20: TcxLabel;
    edtExpectedReceivedBy: TcxDBTextEdit;
    cxLabel21: TcxLabel;
    edtReceivedDate: TcxDBDateEdit;
    cxLabel22: TcxLabel;
    edtReceivedBy: TcxDBTextEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    cxLabel23: TcxLabel;
    edtConfirmedDate: TcxDBDateEdit;
    cxLabel24: TcxLabel;
    edtConfirmedBy: TcxDBTextEdit;
    pnlOrderPaid: TJvCaptionPanel;
    cxLabel25: TcxLabel;
    edtPaidDate: TcxDBDateEdit;
    cxLabel26: TcxLabel;
    edtPaidBy: TcxDBTextEdit;
    pnlOrderAccrued: TJvCaptionPanel;
    cxLabel27: TcxLabel;
    edtAccruedDate: TcxDBDateEdit;
    cxLabel28: TcxLabel;
    edtAccruedBy: TcxDBTextEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datPOItemsBeforePost(DataSet: TDataSet);
    procedure datPOItemsCalcFields(DataSet: TDataSet);
    procedure datPOHeaderAfterPost(DataSet: TDataSet);
    procedure datPOItemsAfterPost(DataSet: TDataSet);
    procedure tvItemsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvItemsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edtCreatedDatePropertiesChange(Sender: TObject);
    procedure edtReadyDatePropertiesChange(Sender: TObject);
    procedure edtConfirmedDatePropertiesChange(Sender: TObject);
    procedure edtExpectedReceivedDatePropertiesChange(Sender: TObject);
    procedure edtReceivedDatePropertiesChange(Sender: TObject);
    procedure edtDeliveredDatePropertiesChange(Sender: TObject);
    procedure edtPaidDatePropertiesChange(Sender: TObject);
    procedure edtAccruedDatePropertiesChange(Sender: TObject);
    procedure datPOItemsAfterOpen(DataSet: TDataSet);
    procedure edtSentDatePropertiesChange(Sender: TObject);
  private
    FHeaderID: integer;
    FUserID: String;
    procedure GetTotals;
    { Private declarations }
  public
    { Public declarations }
    property HeaderID: integer read FHeaderID write FHeaderID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCabinetPurchaseOrdersDEF: TfrmCabinetPurchaseOrdersDEF;

implementation

uses udmCabinetPurchaseOrders;

{$R *.dfm}

procedure TfrmCabinetPurchaseOrdersDEF.acCancelExecute(Sender: TObject);
begin
  datPOHeader.Cancel;
  datPOItems.Cancel;
end;

procedure TfrmCabinetPurchaseOrdersDEF.acSaveExecute(Sender: TObject);
begin
  if datPOHeader.State in dsEditModes then datPOHeader.Post;
  if datPOItems.State in dsEditModes then datPOItems.Post;
end;

procedure TfrmCabinetPurchaseOrdersDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datPOHeader.Active and (datPOHeader.State in [dsEdit, dsInsert])) or
     (datPOItems.Active and (datPOItems.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmCabinetPurchaseOrdersDEF.datPOHeaderAfterPost(DataSet: TDataSet);
begin
  GetTotals;
end;

procedure TfrmCabinetPurchaseOrdersDEF.datPOItemsAfterOpen(DataSet: TDataSet);
begin
  GetTotals;
end;

procedure TfrmCabinetPurchaseOrdersDEF.datPOItemsAfterPost(DataSet: TDataSet);
begin
  GetTotals;
end;

procedure TfrmCabinetPurchaseOrdersDEF.datPOItemsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('QtyEnteredBy').AsString := FUserID;
  DataSet.FieldByName('QtyEnteredDate').AsDateTime := Now;

  if DataSet.FieldByName('ReceivedDate').IsNull then DataSet.FieldByName('ReceivedBy').AsString := FUserID;
  if DataSet.FieldByName('ShippedToCustomerDate').IsNull then DataSet.FieldByName('ShippedToCustomerBy').AsString := FUserID;
  if DataSet.FieldByName('AccruedDate').IsNull then DataSet.FieldByName('AccruedBy').AsString := FUserID;
  if DataSet.FieldByName('PaidDate').IsNull then DataSet.FieldByName('PaidBy').AsString := FUserID;
end;

procedure TfrmCabinetPurchaseOrdersDEF.datPOItemsCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('TotalPrice').AsFloat :=
    DataSet.FieldByName('Qty').AsFloat * DataSet.FieldByName('Cost').AsFloat;
end;

procedure TfrmCabinetPurchaseOrdersDEF.edtAccruedDatePropertiesChange(
  Sender: TObject);
begin
  if datPOHeader.State in dsEditModes then
  begin
    if Length(VarToStr(TcxDBDateEdit(Sender).EditingValue)) <> 0 then
    begin
      edtAccruedBy.Text := FUserID;
    end
    else
    begin
      TcxDBDateEdit(Sender).Clear;
      edtAccruedBy.Clear;
    end;
  end;
end;

procedure TfrmCabinetPurchaseOrdersDEF.edtConfirmedDatePropertiesChange(
  Sender: TObject);
begin
  if datPOHeader.State in dsEditModes then
  begin
    if Length(VarToStr(TcxDBDateEdit(Sender).EditingValue)) <> 0 then
    begin
      edtConfirmedBy.Text := FUserID;
    end
    else
    begin
      TcxDBDateEdit(Sender).Clear;
      edtConfirmedBy.Clear;
    end;
  end;
end;

procedure TfrmCabinetPurchaseOrdersDEF.edtCreatedDatePropertiesChange(
  Sender: TObject);
begin
  if datPOHeader.State in dsEditModes then
  begin
    if Length(VarToStr(TcxDBDateEdit(Sender).EditingValue)) <> 0 then
    begin
      edtCreatedBy.Text := FUserID;
    end
    else
    begin
      TcxDBDateEdit(Sender).Clear;
      edtCreatedBy.Clear;
    end;
  end;
end;

procedure TfrmCabinetPurchaseOrdersDEF.edtDeliveredDatePropertiesChange(
  Sender: TObject);
begin
  if datPOHeader.State in dsEditModes then
  begin
    if Length(VarToStr(TcxDBDateEdit(Sender).EditingValue)) <> 0 then
    begin
      edtDeliveredBy.Text := FUserID;
    end
    else
    begin
      TcxDBDateEdit(Sender).Clear;
      edtDeliveredBy.Clear;
    end;
  end;
end;

procedure TfrmCabinetPurchaseOrdersDEF.edtExpectedReceivedDatePropertiesChange(
  Sender: TObject);
begin
  if datPOHeader.State in dsEditModes then
  begin
    if Length(VarToStr(TcxDBDateEdit(Sender).EditingValue)) <> 0 then
    begin
      edtExpectedReceivedBy.Text := FUserID;
    end
    else
    begin
      TcxDBDateEdit(Sender).Clear;
      edtExpectedReceivedBy.Clear;
    end;
  end;
end;

procedure TfrmCabinetPurchaseOrdersDEF.edtPaidDatePropertiesChange(
  Sender: TObject);
begin
  if datPOHeader.State in dsEditModes then
  begin
    if Length(VarToStr(TcxDBDateEdit(Sender).EditingValue)) <> 0 then
    begin
      edtPaidBy.Text := FUserID;
    end
    else
    begin
      TcxDBDateEdit(Sender).Clear;
      edtPaidBy.Clear;
    end;
  end;
end;

procedure TfrmCabinetPurchaseOrdersDEF.edtReadyDatePropertiesChange(
  Sender: TObject);
begin
  if datPOHeader.State in dsEditModes then
  begin
    if Length(VarToStr(TcxDBDateEdit(Sender).EditingValue)) <> 0 then
    begin
      edtReadyBy.Text := FUserID;
    end
    else
    begin
      TcxDBDateEdit(Sender).Clear;
      edtReadyBy.Clear;
    end;
  end;
end;

procedure TfrmCabinetPurchaseOrdersDEF.edtReceivedDatePropertiesChange(
  Sender: TObject);
begin
  if datPOHeader.State in dsEditModes then
  begin
    if Length(VarToStr(TcxDBDateEdit(Sender).EditingValue)) <> 0 then
    begin
      edtReceivedBy.Text := FUserID;
    end
    else
    begin
      TcxDBDateEdit(Sender).Clear;
      edtReceivedBy.Clear;
    end;
  end;
end;

procedure TfrmCabinetPurchaseOrdersDEF.edtSentDatePropertiesChange(
  Sender: TObject);
begin
  if datPOHeader.State in dsEditModes then
  begin
    if Length(VarToStr(TcxDBDateEdit(Sender).EditingValue)) <> 0 then
    begin
      edtSentBy.Text := FUserID;
    end
    else
    begin
      TcxDBDateEdit(Sender).Clear;
      edtSentBy.Clear;
    end;
  end;
end;

procedure TfrmCabinetPurchaseOrdersDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datPOHeader.State in dsEditModes) or (datPOItems.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datPOHeader.State in dsEditModes) then datPOHeader.Post;
      if (datPOItems.State in dsEditModes) then datPOItems.Post;
    end
    else
    begin
      datPOHeader.Cancel;
      datPOItems.Cancel;
    end;
  end;
end;

procedure TfrmCabinetPurchaseOrdersDEF.FormShow(Sender: TObject);
begin
  datPOHeader.Close;
  datPOHeader.ParamByName('HeaderID').AsInteger := FHeaderID;
  datPOHeader.Open;

  datPOItems.Close;
  datPOItems.ParamByName('HeaderID').AsInteger := FHeaderID;
  datPOItems.Open;
end;

procedure TfrmCabinetPurchaseOrdersDEF.GetTotals;
var
  fMaterial, fTotal: real;
begin
  fTotal := 0;
  fMaterial := StrToFloatDef(VarToStr(datPOItems.Aggregates[0].Value),0);
  fTotal := datPOHeader.FieldByName('FreightCost').AsFloat +
    datPOHeader.FieldByName('TaxAmount').AsFloat + fMaterial;
  edtTotal.Value := fTotal;

  edtMaterial.Value := fMaterial;
end;

procedure TfrmCabinetPurchaseOrdersDEF.tvItemsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmCabinetPurchaseOrdersDEF.tvItemsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if (AItem = tvItemsQty) or
      (AItem = tvItemsReceivedDate) or
       (AItem = tvItemsShippedToCustomerDate) or
        (AItem = tvItemsAccruedDate) or
         (AItem = tvItemsPaidDate) then
    AAllow := True
  else
    AAllow := False;

end;

end.




