unit ufrmMTOOrderMaterials;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, ToolWin,
  cxStyles, cxCustomData, cxGraphics, cxFilter, System.UITypes,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGrid, DBClient, Provider, cxTextEdit,
  cxCurrencyEdit, ActnList, StdCtrls, cxContainer, cxLabel, cxDBLabel,
  cxButtonEdit, Midaslib, cxCheckBox, PCTCollapseAll, PCTExpandAll, cxMemo,
  JvXPCore, JvXPButtons, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  System.Actions, dxScrollbarAnnotations, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmMTOOrderMaterials = class(TForm)
    dsItems: TDataSource;
    tvItems: TcxGridDBTableView;
    lvItems: TcxGridLevel;
    grdItems: TcxGrid;
    tvItemsItemID: TcxGridDBColumn;
    tvItemsSKU: TcxGridDBColumn;
    tvItemsDescription: TcxGridDBColumn;
    tvItemsItemCategoryID: TcxGridDBColumn;
    tvItemsProductID: TcxGridDBColumn;
    tvItemsCatalogID: TcxGridDBColumn;
    tvItemsQuantity: TcxGridDBColumn;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    tvItemsProduct: TcxGridDBColumn;
    tvItemsUOM: TcxGridDBColumn;
    tvItemsVendor: TcxGridDBColumn;
    tvItemsManufacturer: TcxGridDBColumn;
    tvItemsSpecialOrder: TcxGridDBColumn;
    tvItemsStockItem: TcxGridDBColumn;
    tvItemsProductType: TcxGridDBColumn;
    Panel1: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    btnExpand: TPCTExpandAll;
    btnCollapse: TPCTCollapseAll;
    tvItemsSpecialInstructions: TcxGridDBColumn;
    ToolButton3: TToolButton;
    gbSearch: TGroupBox;
    edtQuickSearch: TEdit;
    JvXPToolButton1: TJvXPToolButton;
    tvItemsMaterialName: TcxGridDBColumn;
    tvItemsPCTDescription: TcxGridDBColumn;
    cbPreOrderComplete: TCheckBox;
    tvItemsPrice: TcxGridDBColumn;
    datItems: TFDQuery;
    datMTOOrders: TFDQuery;
    datItemsMaterialID: TFDAutoIncField;
    datItemsSKU: TStringField;
    datItemsMaterialName: TWideStringField;
    datItemsDescription: TStringField;
    datItemsUOM: TStringField;
    datItemsPrimaryVendorID: TIntegerField;
    datItemsSecondaryVendorID: TIntegerField;
    datItemsProductID: TIntegerField;
    datItemsProductTypeID: TIntegerField;
    datItemsMaterialCategoryID: TIntegerField;
    datItemsSpecialOrder: TBooleanField;
    datItemsStockItem: TBooleanField;
    datItemsLink: TStringField;
    datItemsManufacturerID: TIntegerField;
    datItemsSpecialInstructions: TMemoField;
    datItemsPCTDescription: TStringField;
    datItemsPrice: TCurrencyField;
    datItemsDiscontinued: TBooleanField;
    datItemsProduct: TStringField;
    datItemsVendor: TStringField;
    datItemsManufacturer: TStringField;
    datItemsProductType: TStringField;
    datItemsQuantity: TIntegerField;
    tvItemsMaterialClass: TcxGridDBColumn;
    datItemsMaterialClassID: TIntegerField;
    datItemsMaterialClass: TStringField;
    datItemsStockQty: TFMTBCDField;
    datItemsAllocatedQty: TFMTBCDField;
    tvItemsStockQty: TcxGridDBColumn;
    tvItemsAllocatedQty: TcxGridDBColumn;
    btnAddMaterials: TButton;
    acAdd: TAction;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure tvItemsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvItemsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure JvXPToolButton1Click(Sender: TObject);
    procedure edtQuickSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acAddExecute(Sender: TObject);

  private
    FProductID: integer;
    FMTOID: Integer;
    FUserID: String;
    procedure CreateMTOItems;
    procedure QuickSearch(aPart: String);
    procedure SetMTOID(const Value: Integer);
    procedure SetProductID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property MTOID: Integer read FMTOID write SetMTOID;
    property ProductID: integer read FProductID write SetProductID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmMTOOrderMaterials: TfrmMTOOrderMaterials;

implementation

uses udmMTO, ufrmMaterialsDEF;

{$R *.dfm}

procedure TfrmMTOOrderMaterials.acAddExecute(Sender: TObject);
var
  frmMaterialsDEF: TfrmMaterialsDEF;
begin
  frmMaterialsDEF := TfrmMaterialsDEF.Create(Self);
  try
    frmMaterialsDEF.ShowModal;
  finally
    frmMaterialsDEF.Release;
    datItems.Close;
    datItems.Open;
  end;
end;

procedure TfrmMTOOrderMaterials.acCancelExecute(Sender: TObject);
begin
  if datItems.State in [dsEdit, dsInsert] then datItems.Post;
  datItems.CancelUpdates;
end;

procedure TfrmMTOOrderMaterials.acSaveExecute(Sender: TObject);
begin
  if datItems.State in [dsEdit, dsInsert] then datItems.Post;

  tvItems.DataController.Filter.BeginUpdate;
  try
    tvItems.DataController.Filter.Root.Clear;
    tvItems.DataController.Filter.Root.AddItem
        (tvItemsQuantity, foNotLike, '','blank');
  finally
    tvItems.DataController.Filter.Active := True;
    tvItems.DataController.Filter.EndUpdate;
  end;

  if (MessageDlg('Are you sure you want to create MTOs for these items?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CreateMTOItems;
  end;
end;

procedure TfrmMTOOrderMaterials.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datItems.Active and ((datItems.State in [dsEdit, dsInsert]) or (datItems.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acAdd.Enabled := not(acSave.Enabled);
end;

procedure TfrmMTOOrderMaterials.CreateMTOItems;
begin
  datMTOOrders.Close;
  datMTOOrders.ParamByName('MTOID').Value := FMTOID;
  datMTOOrders.Open;

  datItems.DisableControls;

  datItems.First;
  while not datItems.eof do
  begin
    if datItems.FieldByName('Quantity').AsInteger > 0 then
    begin
      datMTOOrders.Insert;
      datMTOOrders.FieldByName('MTO_ID').AsInteger := FMTOID;
      datMTOOrders.FieldByName('PartNum').AsString := datItems.FieldByName('SKU').AsString;
      datMTOOrders.FieldByName('PartDescription').AsString := datItems.FieldByName('Description').AsString;
      datMTOOrders.FieldByName('Material').AsString := datItems.FieldByName('ProductType').AsString;
      datMTOOrders.FieldByName('Manuf').AsString := datItems.FieldByName('Manufacturer').AsString;
      datMTOOrders.FieldByName('UOM').AsString := datItems.FieldByName('UOM').AsString;
      datMTOOrders.FieldByName('Qty').AsInteger := datItems.FieldByName('Quantity').AsInteger;
      datMTOOrders.FieldByName('Order_LoggedInDate').AsDateTime := Now;
      datMTOOrders.FieldByName('Order_LoggedInBy').AsString := FUserID;
      datMTOOrders.FieldByName('POPrice').AsCurrency := datItems.FieldByName('Price').AsCurrency;
      datMTOOrders.FieldByName('MaterialClassID').AsInteger := datItems.FieldByName('MaterialClassID').AsInteger;
      datMTOOrders.FieldByName('MaterialID').AsInteger := datItems.FieldByName('MaterialID').AsInteger;

      if datItems.FieldByName('StockItem').AsBoolean then
      begin
        datMTOOrders.FieldByName('Dist').AsString := 'Stock Item';
      end;

      datMTOOrders.Post;
    end;
    datItems.Next;
  end;
  datItems.CancelUpdates;
  datItems.First;
  datItems.EnableControls;
end;

procedure TfrmMTOOrderMaterials.edtQuickSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  QuickSearch(edtQuickSearch.Text);
end;

procedure TfrmMTOOrderMaterials.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datItems.State in [dsEdit, dsInsert] then datItems.Post;
  if datItems.ChangeCount > 0 then
  begin
    if (MessageDlg('Items have Quantities, do you want to keep them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      acSaveExecute(self);
    end;
  end;
end;

procedure TfrmMTOOrderMaterials.FormShow(Sender: TObject);
begin
  datItems.Close;
  datItems.Open;
end;

procedure TfrmMTOOrderMaterials.JvXPToolButton1Click(Sender: TObject);
begin
  edtQuickSearch.Clear;
  QuickSearch(edtQuickSearch.Text);
end;

procedure TfrmMTOOrderMaterials.QuickSearch(aPart: String);
var
  FPart: String;
begin
  datItems.Filtered := False;
  if Length(aPart) <> 0 then
  begin
    FPart := QuotedStr('%'+UpperCase(aPart)+'%');
    datItems.Filter := '(Upper(ProductType) LIKE '+FPart+') or (Upper(SKU) LIKE '+FPart+') or (Upper(Description) LIKE '+FPart+')';
    datItems.Filtered := True;
  end;
end;

procedure TfrmMTOOrderMaterials.SetMTOID(const Value: Integer);
begin
  FMTOID := Value;
end;

procedure TfrmMTOOrderMaterials.SetProductID(const Value: integer);
begin
  FProductID := Value;
end;

procedure TfrmMTOOrderMaterials.tvItemsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
    if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMTOOrderMaterials.tvItemsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if AItem = tvItemsQuantity then AAllow := True else AAllow := False;
end;

end.
