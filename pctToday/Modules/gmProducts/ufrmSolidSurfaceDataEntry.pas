unit ufrmSolidSurfaceDataEntry;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Data.Win.ADODB, cxDBEdit,
  Vcl.StdCtrls, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, dxmdaset, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxImageComboBox, Vcl.Grids, Vcl.DBGrids,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxVariants, cxDataUtils, cxCustomListBox, cxCheckListBox,
  cxDBCheckListBox, cxGroupBox, cxCheckGroup, cxCurrencyEdit, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Datasnap.DBClient, Datasnap.Provider;

type
  TfrmSolidSurfaceDataEntry = class(TForm)
    JvCaptionPanel3: TJvCaptionPanel;
    dsProduct: TDataSource;
    dsVendor: TDataSource;
    qryVendor: TADODataSet;
    qryProductType: TADODataSet;
    dsProductType: TDataSource;
    qryProductName: TADODataSet;
    dsProductName: TDataSource;
    dsSKU: TDataSource;
    tvSKU: TcxGridDBTableView;
    lvSKU: TcxGridLevel;
    grdSKU: TcxGrid;
    tvSKURecId: TcxGridDBColumn;
    tvSKUProductNameID: TcxGridDBColumn;
    tvSKUProductID: TcxGridDBColumn;
    tvSKUThickness: TcxGridDBColumn;
    tvSKULength: TcxGridDBColumn;
    tvSKUWidth: TcxGridDBColumn;
    tvSKUSQFT: TcxGridDBColumn;
    tvSKUSQFTCost: TcxGridDBColumn;
    tvSKUSlabCost: TcxGridDBColumn;
    tvSKUFinishTypeID: TcxGridDBColumn;
    qrySKUProductname: TADODataSet;
    cmdInsertProductName: TADOCommand;
    qryVendorGroup: TADODataSet;
    dsVendorGroup: TDataSource;
    tvSKUVendorGroupID: TcxGridDBColumn;
    cmdInsertVendorGroup: TADOCommand;
    mLengthWidth: TdxMemData;
    dsLengthWidth: TDataSource;
    qrySKUFinish: TADODataSet;
    dsSKUFinish: TDataSource;
    mLengthWidthLength: TIntegerField;
    mLengthWidthWidth: TIntegerField;
    tvSKUBookMatch: TcxGridDBColumn;
    qryManufacturer: TADODataSet;
    dsManufacturer: TDataSource;
    qryCollections: TADODataSet;
    dsCollections: TDataSource;
    qryGroups: TADODataSet;
    dsGroups: TDataSource;
    pnlToolTop: TPanel;
    pnlProduct: TPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    Label1: TLabel;
    Label16: TLabel;
    Label18: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    edtVendor: TcxDBLookupComboBox;
    edtProductType: TcxDBLookupComboBox;
    edtProductName: TcxDBLookupComboBox;
    edtManufacturer: TcxDBLookupComboBox;
    edtCollections: TcxDBLookupComboBox;
    edtGroups: TcxDBLookupComboBox;
    pnlFinishes: TJvCaptionPanel;
    cgFinishes: TcxCheckGroup;
    pnlSizes: TJvCaptionPanel;
    grdSize: TDBGrid;
    btnCreateProducts: TButton;
    cgThickness: TcxCheckGroup;
    cmdCreateDBSKU: TADOCommand;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    qryProduct: TADODataSet;
    edtBookMatch: TcxComboBox;
    qrySKU: TADODataSet;
    dspSKU: TDataSetProvider;
    cdsSKU: TClientDataSet;
    cdsSKUProductNameID: TIntegerField;
    cdsSKUProductID: TAutoIncField;
    cdsSKUThickness: TBCDField;
    cdsSKULength: TBCDField;
    cdsSKUWidth: TBCDField;
    cdsSKUSQFTCost: TBCDField;
    cdsSKUSlabCost: TBCDField;
    cdsSKUFinishTypeID: TIntegerField;
    cdsSKUVendorGroupID: TIntegerField;
    cdsSKUBookMatch: TStringField;
    cdsSKUSQFT: TFloatField;
    cdsSKUVendorID: TIntegerField;
    mProduct: TdxMemData;
    mProductManufacturerID: TIntegerField;
    mProductCollectionID: TIntegerField;
    mProductGroupID: TIntegerField;
    mProductProductTypeID: TIntegerField;
    mProductProductNameID: TIntegerField;
    mProductBookMatch: TBooleanField;
    mProductVendorID: TIntegerField;
    qrySKUProductNameID: TIntegerField;
    qrySKUProductID: TAutoIncField;
    qrySKUThickness: TBCDField;
    qrySKULength: TBCDField;
    qrySKUWidth: TBCDField;
    qrySKUSQFTCost: TBCDField;
    qrySKUSlabCost: TBCDField;
    qrySKUFinishTypeID: TIntegerField;
    qrySKUVendorGroupID: TIntegerField;
    qrySKUVendorID: TIntegerField;
    qrySKUBookMatch: TStringField;
    procedure FormShow(Sender: TObject);
    procedure edtProductTypePropertiesChange(Sender: TObject);
    procedure mSKUNewRecord(DataSet: TDataSet);
    procedure tvSKUProductNameIDPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure mSKUAfterPost(DataSet: TDataSet);
    procedure edtVendorPropertiesChange(Sender: TObject);
    procedure tvSKUVendorGroupIDPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure edtProductNamePropertiesChange(Sender: TObject);
    procedure btnCreateProductsClick(Sender: TObject);
    procedure edtBookMatchPropertiesChange(Sender: TObject);
    procedure edtManufacturerPropertiesChange(Sender: TObject);
    procedure edtCollectionsPropertiesChange(Sender: TObject);
    procedure edtGroupsPropertiesChange(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure cdsSKUCalcFields(DataSet: TDataSet);
    procedure qryProductAfterOpen(DataSet: TDataSet);
    procedure acNewExecute(Sender: TObject);
  private
    { Private declarations }
    FVendorID, FProductTypeID, FProductNameID, FManufacturerID: integer;
    FCollectionID, FGroupID: integer;
    FBookMatch: String;
    defThickness: real;
    defLength, defWidth, defVendorGroupID: integer;
    FUserID: string;
    procedure ClearFinishes;
    procedure ClearThickness;
    procedure CreateMemSKU;
    procedure CreateDBSKU;
    procedure LoadCollections(const aManufacturerID: integer);
    procedure LoadGroups(const aManufacturerID: integer);
    procedure LoadProductName(const aProductTypeID: integer);
    procedure LoadVendorGroup(const aVendorID: integer);
    procedure GetFinishes();
    procedure GetThickness();
    procedure GetLengthWidth(const aProductTypeID, aProductNameID: integer);
    procedure GetSKU(const aProductTypeID, aProductNameID, aVendorID : integer);
    procedure OpenLookupDataSets;
    procedure SetProductData;
    procedure SetProductTypeID(const Value: integer);
    procedure SetProductNameID(const Value: integer);
    procedure SetUserID(const Value: string);
  public
    { Public declarations }
    property ProductTypeID: integer read FProductTypeID write SetProductTypeID;
    property ProductNameID: integer read FProductNameID write SetProductNameID;
    property UserID: string read FUserID write SetUserID;
  end;

var
  frmSolidSurfaceDataEntry: TfrmSolidSurfaceDataEntry;

implementation

{$R *.dfm}

uses udmProducts;

procedure TfrmSolidSurfaceDataEntry.acCancelExecute(Sender: TObject);
var
  I: integer;
begin
  if cdsSKU.State in [dsEdit, dsInsert] then cdsSKU.Post;
  if cdsSKU.ChangeCount > 0 then cdsSKU.CancelUpdates;

  edtBookMatch.ItemIndex := 0;
end;

procedure TfrmSolidSurfaceDataEntry.acNewExecute(Sender: TObject);
begin
  if cdsSKU.State in [dsEdit, dsInsert] then cdsSKU.Post;
  if cdsSKU.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made but not saved.'+#13+#10+'Do you want to Save the changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      acSaveExecute(nil);
    end;
  end;

  FProductNameID := -1;
  FProductTypeID := -1;
  FVendorID := -1;

  qryProduct.Close;
  qryProduct.Parameters.ParamByName('ProductNameID').Value := FProductNameID;
  qryProduct.Parameters.ParamByName('ProductTypeID').Value := FProductTypeID;
  qryProduct.Open;

  cdsSKU.Close;

  ClearFinishes;
  ClearThickness;
  mLengthWidth.Close;
end;

procedure TfrmSolidSurfaceDataEntry.acSaveExecute(Sender: TObject);
begin
  if mLengthWidth.State in [dsEdit, dsInsert] then mLengthWidth.Post;
  if cdsSKU.State in [dsEdit, dsInsert] then cdsSKU.Post;

  CreateDBSKU;

  ClearFinishes;
  ClearThickness;

  GetSKU(FProductTypeID, FProductNameID, FVendorID);
end;

procedure TfrmSolidSurfaceDataEntry.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acCancel.Enabled :=
    ((cdsSKU.Active) and ((cdsSKU.ChangeCount > 0) or (cdsSKU.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
    ((cdsSKU.Active) and ((cdsSKU.ChangeCount > 0) or (cdsSKU.State in [dsEdit, dsInsert])));

  acNew.Enabled :=
      ((cdsSKU.Active) and ((cdsSKU.ChangeCount = 0) and (cdsSKU.State in [dsBrowse])));
end;

procedure TfrmSolidSurfaceDataEntry.btnCreateProductsClick(Sender: TObject);
begin
  CreateMemSKU;
end;

procedure TfrmSolidSurfaceDataEntry.cdsSKUCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('SQFT').AsFloat :=
    (DataSet.FieldByName('Length').AsInteger * DataSet.FieldByName('Width').AsInteger) / 144;
end;

procedure TfrmSolidSurfaceDataEntry.ClearFinishes;
var
  I : integer;
begin
  for I := 0 to cgFinishes.Properties.Items.Count - 1 do
  begin
    cgFinishes.States[I] := cbsUnChecked;
  end;
end;

procedure TfrmSolidSurfaceDataEntry.ClearThickness;
var
  I: integer;
begin
  for I := 0 to cgThickness.Properties.Items.Count - 1 do
  begin
    cgThickness.States[I] := cbsUnChecked;
  end;
end;

procedure TfrmSolidSurfaceDataEntry.CreateDBSKU;
begin
  Screen.Cursor := crSQLWait;
  cdsSKU.DisableControls;
  cdsSKU.First;
  while not cdsSKU.eof do
  begin
    cmdCreateDBSKU.Parameters.ParamByName('ProductTypeID').Value := FProductTypeID;
    cmdCreateDBSKU.Parameters.ParamByName('ProductNameID').Value := cdsSKU.FieldByName('ProductNameID').AsInteger;
    cmdCreateDBSKU.Parameters.ParamByName('ProductID').Value := cdsSKU.FieldByName('ProductID').AsInteger;
    cmdCreateDBSKU.Parameters.ParamByName('Thickness').Value := cdsSKU.FieldByName('Thickness').AsFloat;
    cmdCreateDBSKU.Parameters.ParamByName('Length').Value := cdsSKU.FieldByName('Length').AsInteger;
    cmdCreateDBSKU.Parameters.ParamByName('Width').Value := cdsSKU.FieldByName('Width').AsInteger;
    cmdCreateDBSKU.Parameters.ParamByName('BookMatch').Value := cdsSKU.FieldByName('BookMatch').AsString;
    cmdCreateDBSKU.Parameters.ParamByName('FinishTypeID').Value := cdsSKU.FieldByName('FinishTypeID').AsInteger;
    cmdCreateDBSKU.Parameters.ParamByName('VendorID').Value := FVendorID;
    cmdCreateDBSKU.Parameters.ParamByName('SQFTCost').Value := cdsSKU.FieldByName('SQFTCost').AsCurrency;
    cmdCreateDBSKU.Parameters.ParamByName('SLABCost').Value := cdsSKU.FieldByName('SLABCost').AsCurrency;
    cmdCreateDBSKU.Parameters.ParamByName('VendorGroupID').Value := cdsSKU.FieldByName('VendorGroupID').AsInteger;
    cmdCreateDBSKU.Parameters.ParamByName('ManufacturerID').Value := FManufacturerID;
    cmdCreateDBSKU.Parameters.ParamByName('CollectionID').Value := FCollectionID;
    cmdCreateDBSKU.Parameters.ParamByName('GroupID').Value := FGroupID;
    cmdCreateDBSKU.Execute;
    cdsSKU.Next;
  end;

  GetSKU(FProductTypeID, FProductNameID, FVendorID);
  cdsSKU.EnableControls;
  Screen.Cursor := crDefault;
end;

procedure TfrmSolidSurfaceDataEntry.CreateMemSKU;
var
  I, J, FFinishTypeID: Integer;
  FThickness: real;
begin
  for I := 0 to cgFinishes.Properties.Items.Count - 1 do
  begin
    if cgFinishes.States[I] = cbsChecked then
    begin
      FFinishTypeID := cgFinishes.Properties.Items[I].Tag;
      for J := 0 to cgThickness.Properties.Items.Count - 1 do
      begin
        if cgThickness.States[J] = cbsChecked then
        begin
          FThickness := cgThickness.Properties.Items[J].Tag;
          mLengthWidth.First;
          while not mLengthWidth.eof do
          begin
            if not(cdsSKU.Locate(
              'ProductNameID;FinishTypeID;Thickness;Length;Width',
              VarArrayOf(
                [FProductNameID,
                 FFinishTypeID,
                 FThickness,
                 mLengthWidth.FieldByName('Length').AsInteger,
                 mLengthWidth.FieldByName('Width').AsInteger]),[])) then
            begin
              cdsSKU.Insert;
              cdsSKU.FieldByName('ProductNameID').AsInteger := FProductNameID;
              cdsSKU.FieldByName('Thickness').AsFloat := FThickness;
              cdsSKU.FieldByName('Length').AsInteger := mLengthWidth.FieldByName('Length').AsInteger;
              cdsSKU.FieldByName('Width').AsInteger := mLengthWidth.FieldByName('Width').AsInteger;
              cdsSKU.FieldByName('FinishTypeID').AsInteger := FFinishTypeID;
              cdsSKU.FieldByName('BookMatch').AsString := FBookMatch;
              cdsSKU.Post;
            end;
            mLengthWidth.Next
          end;
        end;
        mLengthWidth.First;
      end;
    end;
  end;
end;

procedure TfrmSolidSurfaceDataEntry.edtBookMatchPropertiesChange(
  Sender: TObject);
begin
  FBookMatch := VarToStr(TcxComboBox(Sender).Text);
end;

procedure TfrmSolidSurfaceDataEntry.edtCollectionsPropertiesChange(
  Sender: TObject);
begin
  FCollectionID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),-1);
end;

procedure TfrmSolidSurfaceDataEntry.edtGroupsPropertiesChange(Sender: TObject);
begin
  FGroupID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),-1);
end;

procedure TfrmSolidSurfaceDataEntry.edtManufacturerPropertiesChange(
  Sender: TObject);
begin
  FManufacturerID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),-1);
  LoadCollections(FManufacturerID);
  LoadGroups(FManufacturerID);
end;

procedure TfrmSolidSurfaceDataEntry.edtProductNamePropertiesChange(
  Sender: TObject);
begin
  FProductNameID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),-1);
  GetSKU(FProductTypeID, FProductNameID, FVendorID);
end;

procedure TfrmSolidSurfaceDataEntry.edtProductTypePropertiesChange(Sender: TObject);
begin
  FProductTypeID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),-1);
  LoadProductName(FProductTypeID);
end;

procedure TfrmSolidSurfaceDataEntry.edtVendorPropertiesChange(Sender: TObject);
begin
  FVendorID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),-1);
  LoadVendorGroup(FVendorID);
  GetSKU(FProductTypeID, FProductNameID, FVendorID);
end;

procedure TfrmSolidSurfaceDataEntry.FormShow(Sender: TObject);
begin
  edtBookMatch.ItemIndex := 0;
  OpenLookupDatasets;

  GetFinishes();
  GetThickness();

  if FProductNameID <> -1 then
    SetProductData
  else
  begin
    cdsSKU.Close;
    qryProduct.Close;
    qryProduct.Parameters.ParamByName('ProductNameID').Value := -1;
    qryProduct.Parameters.ParamByName('ProductTypeID').Value := -1;
    qryProduct.Open;
  end;
end;

procedure TfrmSolidSurfaceDataEntry.GetFinishes();
var
  ado: TADODataSet;
begin
  Screen.Cursor := crSQLWait;
  try
    cgFinishes.Properties.Items.Clear;
    ado := TADODataSet.Create(nil);
    ado.Connection := dmProducts.conProducts;
    ado.CommandText :=
      'SELECT DISTINCT PF.FinishTypeID, PF.FinishType '+
      'FROM ProductFinish PF  '+
      'ORDER BY PF.FinishType ';
    ado.Open;
    ado.First;
    while not ado.eof do
    begin
      with cgFinishes.Properties.Items.Add do
      begin
        Caption := ado.FieldByName('FinishType').AsString;
        Tag := ado.FieldByName('FinishTypeID').AsInteger;
      end;
      ado.Next;
    end;
  finally
    ado.Free;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSolidSurfaceDataEntry.GetLengthWidth(const aProductTypeID,
  aProductNameID: integer);
var
  ado: TADODataSet;
begin
  Screen.Cursor := crSQLWait;
  try
    mLengthWidth.Close;
    mLengthWidth.Open;
    ado := TADODataSet.Create(nil);
    ado.Connection := dmProducts.conProducts;
    ado.CommandText :=
      'SELECT DISTINCT Length, Width '+
      'FROM Product '+
      'WHERE ProductTypeID = '+IntToStr(aProductTypeID)+' AND ProductNameID = '+IntToStr(aProductNameID)+' '+
      'ORDER BY Length, Width ';
    ado.Open;
    ado.First;
    while not ado.eof do
    begin
      mLengthWidth.Insert;
      mLengthWidth.FieldByName('Length').AsInteger := ado.FieldByName('Length').AsInteger;
      mLengthWidth.FieldByName('Width').AsInteger := ado.FieldByName('Width').AsInteger;
      mLengthWidth.Post;
      ado.Next;
    end;
  finally
    ado.Free;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSolidSurfaceDataEntry.GetSKU(const aProductTypeID,
  aProductNameID, aVendorID: integer);
var
  I: integer;
begin
  Screen.Cursor := crSQLWait;
  try
    cdsSKU.Close;
    qrySKU.Parameters.ParamByName('ProductTypeID').Value := aProductTypeID;
    qrySKU.Parameters.ParamByName('ProductNameID').Value := aProductNameID;
    qrySKU.Parameters.ParamByName('VendorID').Value := aVendorID;
    cdsSKU.Open;
    cdsSKU.First;
    while not cdsSKU.eof do
    begin
      for I := 0 to cgFinishes.Properties.Items.Count - 1 do
      begin
        if cgFinishes.Properties.Items[I].Tag = cdsSKU.FieldByName('FinishTypeID').AsInteger then
          cgFinishes.States[I] := cbsChecked;
      end;

      for I := 0 to cgThickness.Properties.Items.Count - 1 do
      begin
        if cgThickness.Properties.Items[I].Tag = Round(cdsSKU.FieldByName('Thickness').AsFloat) then
          cgThickness.States[I] := cbsChecked;
      end;
      cgThickness.Properties.Columns := cgThickness.Properties.Items.Count;

      cdsSKU.Next;
    end;
    cdsSKU.First;
    GetLengthWidth(aProductTypeID, aProductNameID)
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmSolidSurfaceDataEntry.GetThickness();
begin
  Screen.Cursor := crSQLWait;
  cgThickness.Properties.Items.Clear;
  with cgThickness.Properties.Items.Add do
  begin
    Caption := '2 cm';
    Tag := 2;
  end;
  with cgThickness.Properties.Items.Add do
  begin
    Caption := '3 cm';
    Tag := 3;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmSolidSurfaceDataEntry.LoadCollections(
  const aManufacturerID: integer);
begin
  qryCollections.Close;
  qryCollections.Parameters.ParamByName('ManufacturerID').Value := aManufacturerID;
  qryCollections.Open;
end;

procedure TfrmSolidSurfaceDataEntry.LoadGroups(const aManufacturerID: integer);
begin
  qryGroups.Close;
  qryGroups.Parameters.ParamByName('ManufacturerID').Value := aManufacturerID;
  qryGroups.Open;
end;

procedure TfrmSolidSurfaceDataEntry.LoadProductName(const aProductTypeID: integer);
begin
  qryProductName.Close;
  qryProductName.Parameters.ParamByName('ProductTypeID').Value := aProductTypeID;
  qryProductName.Open;
end;

procedure TfrmSolidSurfaceDataEntry.LoadVendorGroup(const aVendorID: integer);
begin
  qryVendorGroup.Close;
  qryVendorGroup.Parameters.ParamByName('VendorID').Value := aVendorID;
  qryVendorGroup.Open;
end;

procedure TfrmSolidSurfaceDataEntry.mSKUAfterPost(DataSet: TDataSet);
begin
  if (defThickness = 0) and (DataSet.FieldByName('Thickness').AsInteger <> 0) then
    defThickness := DataSet.FieldByName('Thickness').AsInteger;

  if (defLength = 0) and (DataSet.FieldByName('Length').AsInteger <> 0) then
    defLength := DataSet.FieldByName('Length').AsInteger;

  if (defWidth = 0) and (DataSet.FieldByName('Width').AsInteger <> 0) then
    defWidth := DataSet.FieldByName('Width').AsInteger;

  if (defVendorGroupID = 0) and (DataSet.FieldByName('VendorGroupID').AsInteger <> 0) then
    defVendorGroupID := DataSet.FieldByName('VendorGroupID').AsInteger;
end;

procedure TfrmSolidSurfaceDataEntry.mSKUNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductNameID').AsInteger := mProduct.FieldByName('ProductNameID').AsInteger;

  if defThickness <> 0 then DataSet.FieldByName('Thickness').AsFloat := defThickness;
  if defLength <> 0 then DataSet.FieldByName('Length').AsInteger := defLength;
  if defWidth  <> 0 then DataSet.FieldByName('Width').AsInteger := defWidth;
  if defVendorGroupID  <> 0 then DataSet.FieldByName('VendorGroupID').AsInteger := defVendorGroupID;
end;

procedure TfrmSolidSurfaceDataEntry.OpenLookupDataSets;
begin
  qryProductType.Close;
  qryProductType.Open;

  qryVendor.Close;
  qryVendor.Open;

  qryManufacturer.Close;
  qryManufacturer.Open;

  qrySKUFinish.Close;
  qrySKUFinish.Open;
end;

procedure TfrmSolidSurfaceDataEntry.qryProductAfterOpen(DataSet: TDataSet);
begin
  mProduct.Close;
  mProduct.Open;
  mProduct.Insert;
	mProduct.FieldByName('ManufacturerID').AsInteger := DataSet.FieldByName('ManufacturerID').AsInteger;
	mProduct.FieldByName('CollectionID').AsInteger := DataSet.FieldByName('CollectionID').AsInteger;
	mProduct.FieldByName('GroupID').AsInteger := DataSet.FieldByName('GroupID').AsInteger;
	mProduct.FieldByName('ProductTypeID').AsInteger := DataSet.FieldByName('ProductTypeID').AsInteger;
	mProduct.FieldByName('ProductNameID').AsInteger := DataSet.FieldByName('ProductNameID').AsInteger;
	mProduct.FieldByName('VendorID').AsInteger := DataSet.FieldByName('VendorID').AsInteger;
  mProduct.Post;
end;

procedure TfrmSolidSurfaceDataEntry.SetProductData;
begin
  qryProduct.Close;
  qryProduct.Parameters.ParamByName('ProductNameID').Value := FProductNameID;
  qryProduct.Parameters.ParamByName('ProductTypeID').Value := FProductTypeID;
  qryProduct.Open;

  FVendorID := qryProduct.FieldByName('VendorID').AsInteger;
  GetSKU(FProductTypeID, FProductNameID, FVendorID);
end;

procedure TfrmSolidSurfaceDataEntry.SetProductNameID(const Value: integer);
begin
  FProductNameID := Value;
end;

procedure TfrmSolidSurfaceDataEntry.SetProductTypeID(const Value: integer);
begin
  FProductTypeID := Value;
end;

procedure TfrmSolidSurfaceDataEntry.SetUserID(const Value: string);
begin
  FUserID := Value;
end;

procedure TfrmSolidSurfaceDataEntry.tvSKUProductNameIDPropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  cmdInsertProductName.Parameters.ParamByName('ProductTypeID').Value := FProductTypeID;
  cmdInsertProductName.Parameters.ParamByName('ProductName').Value := AText;
  cmdInsertProductName.Execute;

  LoadProductName(FProductTypeID);
end;

procedure TfrmSolidSurfaceDataEntry.tvSKUVendorGroupIDPropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  cmdInsertVendorGroup.Parameters.ParamByName('VendorID').Value := FVendorID;
  cmdInsertVendorGroup.Parameters.ParamByName('VendorGroupName').Value := AText;
  cmdInsertVendorGroup.Execute;

  LoadVendorGroup(FVendorID);
end;

end.
