unit ufrmImport;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin,
  dxmdaset, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.StdCtrls, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client,System.UITypes, cxCurrencyEdit,
  System.StrUtils, cxTextEdit;

type
  TfrmImport = class(TForm)
    pnlMain: TJvCaptionPanel;
    pnlImportText: TPanel;
    pnlButton: TPanel;
    pnlGrid: TPanel;
    mImport: TMemo;
    grdImport: TcxGrid;
    tvImport: TcxGridDBTableView;
    lvImport: TcxGridLevel;
    memImport: TdxMemData;
    dsmemImport: TDataSource;
    pnlToolbar: TPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datProductItems: TFDQuery;
    memImportVendor: TStringField;
    memImportManufacturer: TStringField;
    memImportProductNameSku: TStringField;
    memImportDescription: TStringField;
    memImportColor: TStringField;
    memImportMeasureSquareType: TStringField;
    memImportMaterialType: TStringField;
    memImportUnitofMeasure: TStringField;
    memImportTrade: TStringField;
    memImportSalesPrice: TStringField;
    memImportCostPrice: TStringField;
    memImportCalculationMethod: TStringField;
    memImportShape: TStringField;
    memImportWasteAddon: TStringField;
    memImportWidth: TStringField;
    memImportLength: TStringField;
    memImportHeight: TStringField;
    memImportThickness: TStringField;
    memImportPieceLength: TStringField;
    memImportSellByBox: TStringField;
    memImportUnitsPerBox: TStringField;
    memImportBoxSalesPrice: TStringField;
    memImportBoxCostPrice: TStringField;
    memImportMinPlankLength: TStringField;
    memImportMaxPlankLength: TStringField;
    memImportHorizontalRepeat: TStringField;
    memImportHorizontalDrop: TStringField;
    memImportVerticalRepeat: TStringField;
    memImportVerticalDrop: TStringField;
    memImportPriceExpirationDate: TStringField;
    tvImportRecId: TcxGridDBColumn;
    tvImportVendor: TcxGridDBColumn;
    tvImportManufacturer: TcxGridDBColumn;
    tvImportProductNameSku: TcxGridDBColumn;
    tvImportDescription: TcxGridDBColumn;
    tvImportColor: TcxGridDBColumn;
    tvImportMeasureSquareType: TcxGridDBColumn;
    tvImportMaterialType: TcxGridDBColumn;
    tvImportUnitofMeasure: TcxGridDBColumn;
    tvImportTrade: TcxGridDBColumn;
    tvImportSalesPrice: TcxGridDBColumn;
    tvImportCostPrice: TcxGridDBColumn;
    tvImportCalculationMethod: TcxGridDBColumn;
    tvImportShape: TcxGridDBColumn;
    tvImportWasteAddon: TcxGridDBColumn;
    tvImportWidth: TcxGridDBColumn;
    tvImportLength: TcxGridDBColumn;
    tvImportHeight: TcxGridDBColumn;
    tvImportThickness: TcxGridDBColumn;
    tvImportPieceLength: TcxGridDBColumn;
    tvImportSoldByBox: TcxGridDBColumn;
    tvImportUnitsPerBox: TcxGridDBColumn;
    tvImportBoxSalesPrice: TcxGridDBColumn;
    tvImportBoxCostPrice: TcxGridDBColumn;
    tvImportMinPlankLength: TcxGridDBColumn;
    tvImportMaxPlankLength: TcxGridDBColumn;
    tvImportHorizontalRepeat: TcxGridDBColumn;
    tvImportHorizontalDrop: TcxGridDBColumn;
    tvImportVerticalRepeat: TcxGridDBColumn;
    tvImportVerticalDrop: TcxGridDBColumn;
    tvImportPriceExpirationDate: TcxGridDBColumn;
    qryMaterialType: TFDQuery;
    dsMaterialType: TDataSource;
    qryTrade: TFDQuery;
    dsTrade: TDataSource;
    qryUOM: TFDQuery;
    dsUOM: TDataSource;
    qryCalcMethod: TFDQuery;
    dsCalcMethod: TDataSource;
    qryShape: TFDQuery;
    dsShape: TDataSource;
    qryVendor: TFDQuery;
    dsVendor: TDataSource;
    qryManufacturer: TFDQuery;
    dsManufacturer: TDataSource;
    qryType: TFDQuery;
    dsType: TDataSource;
    memImportiTypeID: TIntegerField;
    memImportiMaterialTypeID: TIntegerField;
    memImportiTradeID: TIntegerField;
    tvImportiTypeID: TcxGridDBColumn;
    tvImportiMaterialTypeID: TcxGridDBColumn;
    tvImportiTradeID: TcxGridDBColumn;
    memImportiUOMID: TIntegerField;
    memImportiCalcMethodID: TIntegerField;
    memImportiShapeID: TIntegerField;
    memImportiVendorID: TIntegerField;
    memImportiManufacturerID: TIntegerField;
    tvImportiUOMID: TcxGridDBColumn;
    tvImportiCalcMethodID: TcxGridDBColumn;
    tvImportiShapeID: TcxGridDBColumn;
    tvImportiVendorID: TcxGridDBColumn;
    tvImportiManufacturerID: TcxGridDBColumn;
    qrySKU: TFDQuery;
    dsSKU: TDataSource;
    memImportiSKU: TIntegerField;
    tvImportiSKU: TcxGridDBColumn;
    acImport: TAction;
    memImportcSalesPrice: TCurrencyField;
    memImportcCostPrice: TCurrencyField;
    memImportcBoxSalesPrice: TCurrencyField;
    memImportcBoxCostPrice: TCurrencyField;
    tvImportcSalesPrice: TcxGridDBColumn;
    tvImportcCostPrice: TcxGridDBColumn;
    tvImportcBoxSalesPrice: TcxGridDBColumn;
    tvImportcBoxCostPrice: TcxGridDBColumn;
    memImportfWasteAddon: TFloatField;
    memImportfWidth: TFloatField;
    memImportfLength: TFloatField;
    memImportfHeight: TFloatField;
    memImportfPieceLength: TFloatField;
    memImportfThickness: TFloatField;
    memImportfUnitsPerBox: TFloatField;
    memImportfHorizontalRepeat: TFloatField;
    memImportfHorizontalDrop: TFloatField;
    memImportfVerticalRepeat: TFloatField;
    memImportfVerticalDrop: TFloatField;
    memImportfMinLength: TFloatField;
    memImportfMaxLength: TFloatField;
    memImportbSellByBox: TBooleanField;
    tvImportfWasteAddon: TcxGridDBColumn;
    tvImportfWidth: TcxGridDBColumn;
    tvImportfLength: TcxGridDBColumn;
    tvImportfHeight: TcxGridDBColumn;
    tvImportfPieceLength: TcxGridDBColumn;
    tvImportbSellByBox: TcxGridDBColumn;
    tvImportfThinkness: TcxGridDBColumn;
    tvImportfUnitsPerBox: TcxGridDBColumn;
    tvImportfHorizontalRepeat: TcxGridDBColumn;
    tvImportfHorizontalDrop: TcxGridDBColumn;
    tvImportfVerticalRepeat: TcxGridDBColumn;
    tvImportfVerticalDrop: TcxGridDBColumn;
    tvImportfMinLength: TcxGridDBColumn;
    tvImportfMaxLength: TcxGridDBColumn;
    datProductCost: TFDQuery;
    btnImport: TButton;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure tvImportVendorStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvImportManufacturerStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvImportMeasureSquareTypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvImportUnitofMeasureStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvImportTradeStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure tvImportCalculationMethodStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvImportShapeStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure tvImportMaterialTypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvImportProductNameSkuStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure acImportExecute(Sender: TObject);
    procedure datProductItemsAfterPost(DataSet: TDataSet);
  private
    FCanImport: boolean;
    FUserID: String;
    procedure CreateProductItems;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmImport: TfrmImport;

implementation

{$R *.dfm}

uses udmMeasureSquareProducts;

procedure TfrmImport.acCancelExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to cancel thethe Import?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    memImport.Close;
    Close;
  end;
end;

procedure TfrmImport.acImportExecute(Sender: TObject);
var
  I, J: Integer;
  sl: TStringList;
  tmpString: String;
begin
  FCanImport := True;
  memImport.Close;
  memImport.Open;
  sl := TStringList.Create;
  sl.Delimiter := CHR(9);
  sl.StrictDelimiter := True;

  for I := 0 to mImport.Lines.Count - 1 do
  begin
    mImport.Lines[I] :=  StringReplace(mImport.Lines[I],'$','',[rfReplaceAll]);
  end;

  for I := 0 to mImport.Lines.Count - 1 do
  begin
    sl.DelimitedText := mImport.Lines[I];
    if Length(Trim(sl.Strings[0])) = 0 then continue;
    memImport.Append;
    for J := 0 to sl.Count - 1 do
    begin
      if Length(Trim(sl.Strings[j])) = 0 then continue;
      memImport.Fields[j+1].AsString := Trim(sl.Strings[j]);
    end;
    memImport.Post;
  end;
  sl.Free;

  if memImport.RecordCount > 0 then
  memImport.First;
  while not memImport.eof do
  begin
    memImport.Edit;

    tmpString := StringReplace(memImport.FieldByName('SalesPrice').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('cSalesPrice').AsCurrency := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('CostPrice').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('cCostPrice').AsCurrency := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('BoxSalesPrice').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('cBoxSalesPrice').AsCurrency := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('BoxCostPrice').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('cBoxCostPrice').AsCurrency := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('WasteAddon').AsString,'%','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('fWasteAddon').AsFloat := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('Width').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('fWidth').AsFloat := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('Length').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('fLength').AsFloat := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('Height').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('fHeight').AsFloat := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('PieceLength').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('fPieceLength').AsFloat := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('Thickness').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('fThickness').AsFloat := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('UnitsPerBox').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('fUnitsPerBox').AsFloat := StrToFloatDef(tmpString ,0.0);

    if ContainsText(memImport.FieldByName('SellByBox').AsString,'Yes') then
      memImport.FieldByName('bSellByBox').AsBoolean := True
    else
      memImport.FieldByName('bSellByBox').AsBoolean := False;

    tmpString := StringReplace(memImport.FieldByName('HorizontalRepeat').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('fHorizontalRepeat').AsFloat := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('HorizontalDrop').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('fHorizontalDrop').AsFloat := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('VerticalRepeat').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('fVerticalRepeat').AsFloat := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('VerticalDrop').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('fVerticalDrop').AsFloat := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('MinPlankLength').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('fMinLength').AsFloat := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(memImport.FieldByName('MaxPlankLength').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    memImport.FieldByName('fMaxLength').AsFloat := StrToFloatDef(tmpString ,0.0);

    memImport.Post;
    memImport.Next;
  end;

  tvImport.Controller.FocusedRowIndex := 0;
end;

procedure TfrmImport.acSaveExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to create Products?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CreateProductItems;
    Close;
  end;
end;

procedure TfrmImport.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    memImport.Active and FCanImport and ((memImport.State in [dsInsert, dsEdit]) or (memImport.RecordCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acImport.Enabled := mImport.Lines.Count > 0;
end;

procedure TfrmImport.CreateProductItems;
begin
  if memImport.State in [dsInsert, dsEdit] then memImport.Post;

  datProductItems.Close;
  datProductItems.Open;

  if not(datProductCost.Active) then datProductCost.Open;

  memImport.DisableControls;

  memImport.First;
  while not memImport.eof do
  begin
    if memImport.FieldByName('iSKU').IsNull then
    begin
      datProductItems.Insert;
      datProductItems.FieldByName('ProductLineID').AsInteger := 3;
      datProductItems.FieldByName('MeasureSquareTypeID').AsInteger := memImport.FieldByName('iTypeID').AsInteger;
      datProductItems.FieldByName('SKU').AsString := memImport.FieldByName('ProductNameSKU').AsString;
      datProductItems.FieldByName('Color').AsString := memImport.FieldByName('Color').AsString;
      datProductItems.FieldByName('MaterialTypeID').AsInteger := memImport.FieldByName('iMaterialTypeID').AsInteger;
      datProductItems.FieldByName('Description').AsString := memImport.FieldByName('Description').AsString;
      datProductItems.FieldByName('TradeID').AsInteger := memImport.FieldByName('iTradeID').AsInteger;
      datProductItems.FieldByName('UOMID').AsInteger := memImport.FieldByName('iUOMID').AsInteger;
      datProductItems.FieldByName('CalcMethodID').AsInteger := memImport.FieldByName('iCalcMethodID').AsInteger;
      datProductItems.FieldByName('ShapeID').AsInteger := memImport.FieldByName('iShapeID').AsInteger;
      datProductItems.FieldByName('WasteAddon').AsFloat := memImport.FieldByName('fWasteAddon').AsFloat;
      datProductItems.FieldByName('Width').AsFloat := memImport.FieldByName('fWidth').AsFloat;
      datProductItems.FieldByName('Length').AsFloat := memImport.FieldByName('fLength').AsFloat;
      datProductItems.FieldByName('Height').AsFloat := memImport.FieldByName('fHeight').AsFloat;
      datProductItems.FieldByName('PieceLength').AsFloat := memImport.FieldByName('fPieceLength').AsFloat;
      datProductItems.FieldByName('Thickness').AsFloat := memImport.FieldByName('fThickness').AsFloat;
      datProductItems.FieldByName('UnitsPerBox').AsFloat := memImport.FieldByName('fUnitsPerBox').AsFloat;
      datProductItems.FieldByName('SellByBox').AsBoolean := memImport.FieldByName('bSellByBox').AsBoolean;
      datProductItems.FieldByName('VendorID').AsInteger := memImport.FieldByName('iVendorID').AsInteger;
      datProductItems.FieldByName('ManufacturerID').AsInteger := memImport.FieldByName('iManufacturerID').AsInteger;
      datProductItems.FieldByName('HorizontalRepeat').AsFloat := memImport.FieldByName('fHorizontalRepeat').AsFloat;
      datProductItems.FieldByName('HorizontalDrop').AsFloat := memImport.FieldByName('fHorizontalDrop').AsFloat;
      datProductItems.FieldByName('VerticalRepeat').AsFloat := memImport.FieldByName('fVerticalRepeat').AsFloat;
      datProductItems.FieldByName('VerticalDrop').AsFloat := memImport.FieldByName('fVerticalDrop').AsFloat;
      datProductItems.FieldByName('MinLength').AsFloat := memImport.FieldByName('fMinLength').AsFloat;
      datProductItems.FieldByName('MaxLength').AsFloat := memImport.FieldByName('fMaxLength').AsFloat;
      datProductItems.Post;
    end
    else
    begin
      datProductCost.Insert;
      datProductCost.FieldByName('ProductID').AsInteger := memImport.FieldByName('iSKU').AsInteger;
      datProductCost.FieldByName('SalesPrice').AsCurrency := memImport.FieldByName('cSalesPrice').AsCurrency;
      datProductCost.FieldByName('CostPrice').AsCurrency := memImport.FieldByName('cCostPrice').AsCurrency;
      datProductCost.FieldByName('BoxSalesPrice').AsCurrency := memImport.FieldByName('cBoxSalesPrice').AsCurrency;
      datProductCost.FieldByName('BoxCostPrice').AsCurrency := memImport.FieldByName('cBoxCostPrice').AsCurrency;
      datProductCost.FieldByName('CostExpiration').AsDateTime := memImport.FieldByName('PriceExpirationDate').AsDateTime;
      datProductCost.FieldByName('LoggedBy').AsString := FUserID;
      datProductCost.FieldByName('LoggedDate').AsDateTime := Now;
      datProductCost.Post;
    end;
    memImport.Next;
  end;
  memImport.First;
  memImport.EnableControls;
  MessageDlg('PO Items created.', mtInformation, [mbOK], 0);
end;

procedure TfrmImport.datProductItemsAfterPost(DataSet: TDataSet);
var
  FProductID: integer;
begin
  FProductID := DataSet.FieldByName('ID').AsInteger;
  datProductCost.Insert;
  datProductCost.FieldByName('ProductID').AsInteger := FProductID;
  datProductCost.FieldByName('SalesPrice').AsCurrency := memImport.FieldByName('cSalesPrice').AsCurrency;
  datProductCost.FieldByName('CostPrice').AsCurrency := memImport.FieldByName('cCostPrice').AsCurrency;
  datProductCost.FieldByName('BoxSalesPrice').AsCurrency := memImport.FieldByName('cBoxSalesPrice').AsCurrency;
  datProductCost.FieldByName('BoxCostPrice').AsCurrency := memImport.FieldByName('cBoxCostPrice').AsCurrency;
  datProductCost.FieldByName('CostExpiration').AsDateTime := memImport.FieldByName('PriceExpirationDate').AsDateTime;
  datProductCost.FieldByName('LoggedBy').AsString := FUserID;
  datProductCost.FieldByName('LoggedDate').AsDateTime := Now;
  datProductCost.Post;
end;

procedure TfrmImport.FormShow(Sender: TObject);
begin
  mImport.Lines.Clear;

  for var i := 0 to ComponentCount-1 do
  begin
    if (components[i] is TFDQuery) and (TFDQuery(components[i]).Tag = 1) then
    begin
      if TFDQuery(components[i]).Active = False then
        TFDQuery(components[i]).Active := True;
    end;
  end;
end;

procedure TfrmImport.tvImportCalculationMethodStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CalcMethodColumn: TcxCustomGridTableItem;
begin
  inherited;
  CalcMethodColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('iCalcMethodID');
  if VarIsNull(ARecord.Values[CalcMethodColumn.Index]) then
  begin
    // FCanImport := False;
    aStyle := dmMeasureSquareProducts.styRed;
  end;
end;

procedure TfrmImport.tvImportManufacturerStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ManufacturerColumn: TcxCustomGridTableItem;
begin
  inherited;
  ManufacturerColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('iManufacturerID');
  if VarIsNull(ARecord.Values[ManufacturerColumn.Index]) then
  begin
    // FCanImport := False;
    aStyle := dmMeasureSquareProducts.styRed;
  end;
end;

procedure TfrmImport.tvImportMaterialTypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  MaterialTypeColumn: TcxCustomGridTableItem;
begin
  inherited;
  MaterialTypeColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('iMaterialTypeID');
  if VarIsNull(ARecord.Values[MaterialTypeColumn.Index]) then
  begin
    // FCanImport := False;
    aStyle := dmMeasureSquareProducts.styRed;
  end;
end;

procedure TfrmImport.tvImportMeasureSquareTypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  TypeColumn: TcxCustomGridTableItem;
begin
  inherited;
  TypeColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('iTypeID');
  if VarIsNull(ARecord.Values[TypeColumn.Index]) then
  begin
    // FCanImport := False;
    aStyle := dmMeasureSquareProducts.styRed;
  end;
end;

procedure TfrmImport.tvImportProductNameSkuStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  SKUColumn: TcxCustomGridTableItem;
begin
  inherited;
  SKUColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('iSKU');
  if not(VarIsNull(ARecord.Values[SKUColumn.Index])) then
  begin
    aStyle := dmMeasureSquareProducts.styUpdate;
  end;
end;

procedure TfrmImport.tvImportShapeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ShapeColumn: TcxCustomGridTableItem;
begin
  inherited;
  ShapeColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('iShapeID');
  if VarIsNull(ARecord.Values[ShapeColumn.Index]) then
  begin
    // FCanImport := False;
    aStyle := dmMeasureSquareProducts.styRed;
  end;
end;

procedure TfrmImport.tvImportTradeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  TradeColumn: TcxCustomGridTableItem;
begin
  inherited;
  TradeColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('iTradeID');
  if VarIsNull(ARecord.Values[TradeColumn.Index]) then
  begin
    // FCanImport := False;
    aStyle := dmMeasureSquareProducts.styRed;
  end;
end;

procedure TfrmImport.tvImportUnitofMeasureStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UOMColumn: TcxCustomGridTableItem;
begin
  inherited;
  UOMColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('iUOMID');
  if VarIsNull(ARecord.Values[UOMColumn.Index]) then
  begin
    // FCanImport := False;
    aStyle := dmMeasureSquareProducts.styRed;
  end;
end;

procedure TfrmImport.tvImportVendorStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  VendorColumn: TcxCustomGridTableItem;
begin
  inherited;
  VendorColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('iVendorID');
  if VarIsNull(ARecord.Values[VendorColumn.Index]) then
  begin
    // FCanImport := False;
    aStyle := dmMeasureSquareProducts.styRed;
  end;
end;

end.
