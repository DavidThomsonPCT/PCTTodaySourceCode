unit ufrmMeasureSquareProductsDEF;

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
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxCurrencyEdit, cxCalc, cxSpinEdit, cxImageComboBox, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmMeasureSquareProductsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsProduct: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlProducts: TJvCaptionPanel;
    datProduct: TFDQuery;
    qryProductLine: TFDQuery;
    dsProductLine: TDataSource;
    qryVendor: TFDQuery;
    dsVendor: TDataSource;
    qryManufacturer: TFDQuery;
    dsManufacturer: TDataSource;
    qryMaterialType: TFDQuery;
    dsMaterialType: TDataSource;
    qryType: TFDQuery;
    dsType: TDataSource;
    qryUOM: TFDQuery;
    dsUOM: TDataSource;
    qryCalcMethod: TFDQuery;
    dsCalcMethod: TDataSource;
    qryShape: TFDQuery;
    dsShape: TDataSource;
    qryTrade: TFDQuery;
    dsTrade: TDataSource;
    datCost: TFDQuery;
    dsCost: TDataSource;
    pnlCost: TJvCaptionPanel;
    tvCost: TcxGridDBTableView;
    lvCost: TcxGridLevel;
    grdCost: TcxGrid;
    tvCostID: TcxGridDBColumn;
    tvCostProductID: TcxGridDBColumn;
    tvCostSalesPrice: TcxGridDBColumn;
    tvCostCostPrice: TcxGridDBColumn;
    tvCostBoxSalesPrice: TcxGridDBColumn;
    tvCostBoxCostPrice: TcxGridDBColumn;
    tvCostCostExpiration: TcxGridDBColumn;
    tvCostLoggedBy: TcxGridDBColumn;
    tvCostLoggedDate: TcxGridDBColumn;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtSKU: TcxDBTextEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    edtVendorSKU: TcxDBTextEdit;
    Label21: TLabel;
    Label27: TLabel;
    edtLoggedBy: TcxDBTextEdit;
    Label28: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    cbProductLineID: TcxDBLookupComboBox;
    cbMeasureSquareTypeID: TcxDBLookupComboBox;
    cbMaterialTypeID: TcxDBLookupComboBox;
    cbUOMID: TcxDBLookupComboBox;
    cbCalcMethodID: TcxDBLookupComboBox;
    cbVendorID: TcxDBLookupComboBox;
    cbShapeID: TcxDBLookupComboBox;
    edtWasteAddon: TcxDBCurrencyEdit;
    edtWidth: TcxDBCurrencyEdit;
    edtLength: TcxDBCurrencyEdit;
    edtHeight: TcxDBCurrencyEdit;
    edtPieceLength: TcxDBCurrencyEdit;
    edtThickness: TcxDBCurrencyEdit;
    mDescription: TcxDBMemo;
    cbManufacturerID: TcxDBLookupComboBox;
    cbSellByBox: TcxDBImageComboBox;
    cbIsAddon: TcxDBImageComboBox;
    Label1: TLabel;
    edtUnitsPerBox: TcxDBCurrencyEdit;
    Label29: TLabel;
    gbCarpet: TGroupBox;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    edtHorizontalRepeat: TcxDBCurrencyEdit;
    edtHorizontalDrop: TcxDBCurrencyEdit;
    edtVerticalRepeat: TcxDBCurrencyEdit;
    edtVerticalDrop: TcxDBCurrencyEdit;
    gbLocation: TGroupBox;
    qryRoom: TFDQuery;
    qryWall: TFDQuery;
    qrySection: TFDQuery;
    qrySlot: TFDQuery;
    dsRoom: TDataSource;
    dsWall: TDataSource;
    dsSection: TDataSource;
    dsSlot: TDataSource;
    Label26: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    cbShowroomRoomID: TcxDBLookupComboBox;
    cbShowroomWallID: TcxDBLookupComboBox;
    cbShowroomSectionID: TcxDBLookupComboBox;
    cbShowroomSlotID: TcxDBLookupComboBox;
    gbWood: TGroupBox;
    Label33: TLabel;
    edtMaxLength: TcxDBCurrencyEdit;
    Label34: TLabel;
    edtMinLength: TcxDBCurrencyEdit;
    lbClosedDate: TLabel;
    edtClosedDate: TcxDBDateEdit;
    lbClosedBy: TLabel;
    edtClosedBy: TcxDBTextEdit;
    btnClose: TButton;
    Label8: TLabel;
    cbTradeID: TcxDBLookupComboBox;
    Label35: TLabel;
    edtPath: TcxDBTextEdit;
    qryGetColor: TFDQuery;
    edtColor: TcxTextEdit;
    edtProductColor: TcxDBTextEdit;
    qryPath: TFDQuery;
    Label36: TLabel;
    cbShowroomDesignationID: TcxDBLookupComboBox;
    Label37: TLabel;
    edtFinish: TcxDBTextEdit;
    Label38: TLabel;
    edtPriceGroup: TcxDBTextEdit;
    qryDesignation: TFDQuery;
    dsDesignation: TDataSource;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datProductNewRecord(DataSet: TDataSet);
    procedure datCostNewRecord(DataSet: TDataSet);
    procedure cbProductLineIDPropertiesChange(Sender: TObject);
    procedure tvCostCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvCostEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnCloseClick(Sender: TObject);
    procedure datProductAfterOpen(DataSet: TDataSet);
    procedure cbMeasureSquareTypeIDPropertiesChange(Sender: TObject);
    procedure datProductAfterPost(DataSet: TDataSet);
    procedure datProductBeforePost(DataSet: TDataSet);
  private
    FProductID: integer;
    FUserID: String;
    procedure GetProduct(const aID: integer);
    procedure OpenLookups;
    function GetColor(const aProductline: String): String;
    function TColorToHex(const aColor: TColor): String;
    function TColorToRGB(const aColor: TColor): String;
    function GetPath(const aProductID: integer): String;
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmMeasureSquareProductsDEF: TfrmMeasureSquareProductsDEF;

implementation

uses udmMeasureSquareProducts, ufrmCloseProduct;

{$R *.dfm}

procedure TfrmMeasureSquareProductsDEF.acCancelExecute(Sender: TObject);
begin
  datProduct.Cancel;
  datCost.Cancel;
  GetProduct(FProductID);
end;

procedure TfrmMeasureSquareProductsDEF.acNewExecute(Sender: TObject);
begin
  if datProduct.State in [dsEdit, dsInsert] then datProduct.Post;
  if datCost.State in [dsEdit, dsInsert] then datCost.Post;
  FProductID := 0;
  GetProduct(FProductID);
end;

procedure TfrmMeasureSquareProductsDEF.acSaveExecute(Sender: TObject);
begin
  if datProduct.State in [dsEdit, dsInsert] then datProduct.Post;
  if datCost.State in [dsEdit, dsInsert] then datCost.Post;
  GetProduct(FProductID);
end;

procedure TfrmMeasureSquareProductsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datProduct.Active and (datProduct.State in [dsEdit, dsInsert])) or
     (datCost.Active and (datCost.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmMeasureSquareProductsDEF.btnCloseClick(Sender: TObject);
var
  frmCloseProduct: TfrmCloseProduct;
begin
  if datProduct.State in [dsEdit, dsInsert] then datProduct.Post;
  if datCost.State in [dsEdit, dsInsert] then datCost.Post;
  frmCloseProduct := TfrmCloseProduct.Create(Self);
  try
    frmCloseProduct.ID := FProductID;
    frmCLoseProduct.UserID := FUserID;
    frmCloseProduct.ShowModal;
  finally
    frmCloseProduct.Release;
    GetProduct(FProductID);
  end;
end;

procedure TfrmMeasureSquareProductsDEF.cbMeasureSquareTypeIDPropertiesChange(
  Sender: TObject);
begin
  if datProduct.State in [dsEdit, dsinsert] then datProduct.FieldByName('MaterialTypeID').Clear;
end;

procedure TfrmMeasureSquareProductsDEF.cbProductLineIDPropertiesChange(
  Sender: TObject);
begin
  gbCarpet.Visible := cbProductLineID.Text = 'Carpet';
  gbWood.Visible := cbProductLineID.Text = 'Wood';
  edtColor.StyleDisabled.Color := StringToColor(GetColor(cbProductLineID.Text));
end;

function TfrmMeasureSquareProductsDEF.TColorToHex(const aColor: TColor): String;
begin
  Result :=
    { red value }
    IntToHex( GetRValue(aColor), 2 ) +
    { green value }
    IntToHex( GetGValue(aColor), 2 ) +
    { blue value }
    IntToHex( GetBValue(aColor), 2 );
end;

function TfrmMeasureSquareProductsDEF.TColorToRGB(const aColor: TColor): String;
var
  RGB: Longint;
begin
  RGB := ColorToRGB(aColor);
  Result :=
    IntToStr(GetRValue(RGB)) + '|' +
    IntToStr(GetGValue(RGB)) + '|' +
    IntToStr(GetBValue(RGB));
end;

procedure TfrmMeasureSquareProductsDEF.datCostNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmMeasureSquareProductsDEF.datProductAfterOpen(DataSet: TDataSet);
begin
  if DataSet.FieldByName('ClosedDate').IsNull then
  begin
    lbClosedDate.Visible := False;
    edtClosedDate.Visible := False;
    lbClosedBy.Visible := False;
    edtClosedBy.Visible := False;
  end
  else
  begin
    lbClosedDate.Visible := True;
    edtClosedDate.Visible := True;
    lbClosedBy.Visible := True;
    edtClosedBy.Visible := True;
  end;
end;

procedure TfrmMeasureSquareProductsDEF.datProductAfterPost(DataSet: TDataSet);
begin
  FProductID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmMeasureSquareProductsDEF.datProductBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('Color').AsString := GetColor(cbProductLineID.Text);
end;

procedure TfrmMeasureSquareProductsDEF.datProductNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmMeasureSquareProductsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datProduct.State in [dsEdit, dsinsert]) or (datCost.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datProduct.State in [dsEdit, dsinsert] then datProduct.Post;
      if datCost.State in [dsEdit, dsinsert] then datCost.Post;
    end
    else
    begin
      datProduct.Cancel;
      datCost.Cancel;
    end;
  end;
end;

procedure TfrmMeasureSquareProductsDEF.FormShow(Sender: TObject);
begin
  OpenLookups;
  GetProduct(FProductID);
end;

function TfrmMeasureSquareProductsDEF.GetColor(
  const aProductline: String): String;
begin
  Result := '$FFFFFF';
  qryGetColor.Close;
  qryGetColor.ParamByName('ProductLine').AsString := aProductLine;
  qryGetColor.Open();
  if qryGetColor.RecordCount = 1 then
  begin
    Result := qryGetColor.FieldByName('HexColor').AsString;
  end;
  qryGetColor.Close;
end;

function TfrmMeasureSquareProductsDEF.GetPath(const aProductID: integer): String;
begin
  Result := '';
  qryPath.Close;
  qryPath.ParamByName('ProductID').AsInteger := aProductID;
  qryPath.Open();
  if (qryPath.RecordCount = 1) and
       (Length(qryPath.FieldByName('Path').AsString) > 0) then
    Result := qryPath.FieldByName('Path').AsString;
  qryPath.Close;
end;

procedure TfrmMeasureSquareProductsDEF.GetProduct(const aID: integer);
var
  sPath: String;
begin
  datProduct.Close;
  datCost.Close;
  datProduct.ParamByName('ProductID').AsInteger := FProductID;
  datProduct.Open;

  if datProduct.RecordCount = 1 then
  begin
    datCost.ParamByName('ProductID').AsInteger := FProductID;
    datCost.Open;
    if Length(datProduct.FieldByName('Path').AsString) = 0 then
    begin
      sPath := GetPath(FProductID);
      if Length(sPath) > 0 then
      begin
        datProduct.Edit;
        datProduct.FieldByName('Path').AsString := sPath;
        datProduct.Post;
      end;
    end;
  end;
end;

procedure TfrmMeasureSquareProductsDEF.OpenLookups;
var
  i: Integer;
begin
  for i := 0 to ComponentCount-1 do
  begin
    if (components[i] is TFDQuery) then
    begin
      if TFDQuery(components[i]).Active = False then
        TFDQuery(components[i]).Active := True;
    end;
  end;
end;

procedure TfrmMeasureSquareProductsDEF.tvCostCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmMeasureSquareProductsDEF.tvCostEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if datProduct.State in [dsEdit,dsInsert] then datProduct.Post;
  AAllow := False;
  if (AItem = tvCostSalesPrice) or
      (AItem = tvCostCostPrice) or
       (AItem = tvCostBoxSalesPrice) or
        (AItem = tvCostBoxCostPrice) or
          (AItem = tvCostCostExpiration) then
    AAllow := True;
end;

end.





