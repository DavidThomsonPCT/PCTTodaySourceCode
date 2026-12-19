unit ufrmOrdersDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxCalendar, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.ExtCtrls, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions,
  Vcl.ActnList, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  Vcl.PlatformDefaultStyleActnCtrls, cxDBLookupComboBox, System.UITypes,
  Vcl.Grids, Vcl.DBGrids, Vcl.Menus, Vcl.StdCtrls, cxButtons, cxLookupEdit,
  cxDBLookupEdit, JvExControls, JvLabel, JvDBControls, cxButtonEdit;

type
  TfrmOrdersDEF = class(TForm)
    ActionManager1: TActionManager;
    ActionToolBar1: TActionToolBar;
    acSave: TAction;
    acCancel: TAction;
    datOrderItems: TFDQuery;
    dsOrderItems: TDataSource;
    Panel1: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    edtID: TcxDBCurrencyEdit;
    datOrders: TFDQuery;
    dsOrders: TDataSource;
    cxLabel2: TcxLabel;
    edtCompleteDate: TcxDBDateEdit;
    cxLabel3: TcxLabel;
    edtCompleteBy: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edtOrderedDate: TcxDBDateEdit;
    cxLabel5: TcxLabel;
    edtOrderedBy: TcxDBTextEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    grdOrders: TcxGrid;
    tvOrders: TcxGridDBTableView;
    lvOrders: TcxGridLevel;
    qryProducts: TFDQuery;
    qrySizes: TFDQuery;
    qryColors: TFDQuery;
    dsProducts: TDataSource;
    dsSizes: TDataSource;
    dsColors: TDataSource;
    tvOrdersID: TcxGridDBColumn;
    tvOrdersOrderID: TcxGridDBColumn;
    tvOrdersSKUID: TcxGridDBColumn;
    tvOrdersOrderedQty: TcxGridDBColumn;
    tvOrdersOrderedBy: TcxGridDBColumn;
    tvOrdersOrderedDate: TcxGridDBColumn;
    tvOrdersProduct: TcxGridDBColumn;
    tvOrdersSize: TcxGridDBColumn;
    tvOrdersColor: TcxGridDBColumn;
    Panel2: TPanel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    edtOrderedQty: TcxCurrencyEdit;
    cxLabel9: TcxLabel;
    cbProducts: TcxLookupComboBox;
    cbSizes: TcxLookupComboBox;
    cbColors: TcxLookupComboBox;
    cxButton1: TcxButton;
    acAdd: TAction;
    qryLookupSKUID: TFDQuery;
    qryAllProducts: TFDQuery;
    dsAllProducts: TDataSource;
    qryAllSizes: TFDQuery;
    dsAllSizes: TDataSource;
    qryAllColors: TFDQuery;
    dsAllColors: TDataSource;
    datOrderItemsID: TFDAutoIncField;
    datOrderItemsOrderID: TIntegerField;
    datOrderItemsSKUID: TIntegerField;
    datOrderItemsOrderedQty: TIntegerField;
    datOrderItemsOrderedBy: TStringField;
    datOrderItemsOrderedDate: TSQLTimeStampField;
    datOrderItemsProductID: TIntegerField;
    datOrderItemsSizeID: TIntegerField;
    datOrderItemsColorID: TIntegerField;
    datOrderItemsProduct: TStringField;
    datOrderItemsSize: TStringField;
    datOrderItemsColor: TStringField;
    tvOrdersProductID: TcxGridDBColumn;
    tvOrdersSizeID: TcxGridDBColumn;
    tvOrdersColorID: TcxGridDBColumn;
    tvOrdersEdit: TcxGridDBColumn;
    tvOrdersDelete: TcxGridDBColumn;
    cxLabel10: TcxLabel;
    edtPrice: TcxCurrencyEdit;
    tvOrdersPrice: TcxGridDBColumn;
    edtCost: TcxDBCurrencyEdit;
    cxLabel11: TcxLabel;
    datOrderItemsPrice: TCurrencyField;
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datOrdersAfterPost(DataSet: TDataSet);
    procedure datOrdersNewRecord(DataSet: TDataSet);
    procedure datOrderItemsNewRecord(DataSet: TDataSet);
    procedure tvOrdersSizeIDPropertiesInitPopup(Sender: TObject);
    procedure tvOrdersProductIDPropertiesChange(Sender: TObject);
    procedure tvOrdersSizeIDPropertiesChange(Sender: TObject);
    procedure tvOrdersColorIDPropertiesInitPopup(Sender: TObject);
    procedure cxLookupComboBox1PropertiesChange(Sender: TObject);
    procedure cxLookupComboBox2PropertiesChange(Sender: TObject);
    procedure cxLookupComboBox3PropertiesChange(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure tvOrdersDblClick(Sender: TObject);
    procedure tvOrdersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvOrdersColumn1PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tvOrdersColumn2PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure datOrdersBeforePost(DataSet: TDataSet);
    procedure edtCompleteDateExit(Sender: TObject);
  private
    FOrderID, FProductID, FSizeID, FColorID: Integer;
    FUserID: String;
    function GetSKUID(aProductID, aSizeID, aColorID: integer): integer;
    procedure SaveItems;
    { Private declarations }
  public
    { Public declarations }
    property OrderID: Integer read FOrderID write FOrderID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmOrdersDEF: TfrmOrdersDEF;

implementation

{$R *.dfm}

uses udmPrecisionMerchandise, ufrmItemEdit;

procedure TfrmOrdersDEF.acAddExecute(Sender: TObject);
begin
  if datOrders.State in dsEditModes then datOrders.Post;
  datOrderItems.Append;
  datOrderItems.FieldByName('Price').AsCurrency := edtPrice.Value;
  datOrderItems.FieldByName('OrderedQty').AsInteger := Round(edtOrderedQty.Value);
  datOrderItems.FieldByName('OrderedBy').AsString := FUserID;
  datOrderItems.FieldByName('OrderedDate').AsDateTime := Now;
  datOrderItems.FieldByName('ProductID').AsInteger := FProductID;
  datOrderItems.FieldByName('SizeID').AsInteger := FSizeID;
  datOrderItems.FieldByName('ColorID').AsInteger := FColorID;
  datOrderItems.FieldByName('SKUID').AsInteger := GetSKUID(FProductID, FSizeID, FColorID);
  datOrderItems.Post;

  cbProducts.ItemIndex := -1;
  cbSizes.ItemIndex := -1;
  cbColors.ItemIndex := -1;
  edtOrderedQty.Clear;
  edtPrice.Clear;
end;

procedure TfrmOrdersDEF.acCancelExecute(Sender: TObject);
begin
  datOrders.Cancel;
  datOrderItems.Cancel;
  datOrderItems.CancelUpdates;

  cbProducts.ItemIndex := -1;
  cbSizes.ItemIndex := -1;
  cbColors.ItemIndex := -1;
  edtOrderedQty.Clear;
  edtPrice.Clear;
end;

procedure TfrmOrdersDEF.acSaveExecute(Sender: TObject);
begin
  if datOrders.State in dsEditModes then datOrders.Post;
  if datOrderItems.State in dsEditModes then datOrderItems.Post;
  SaveItems;
end;

procedure TfrmOrdersDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datOrders.Active and (datOrders.State in dsEditModes)) or
      (datOrderItems.Active and ((datOrderItems.State in dsEditModes) or (datOrderItems.ChangeCount > 0)));

  acCancel.Enabled := acSave.Enabled;

  acAdd.Enabled :=
    not((FProductID = 0) or (FSizeID = 0) or (FColorID = 0) or (edtOrderedQty.Value = 0) or (edtPrice.Value = 0));
end;

procedure TfrmOrdersDEF.cxLookupComboBox1PropertiesChange(Sender: TObject);
begin
  FProductID := StrToIntDef(VarToStr(TcxLookupComboBox(Sender).EditValue),0);
  qrySizes.Filter := 'ProductID = '+IntToStr(FProductID);
end;

procedure TfrmOrdersDEF.cxLookupComboBox2PropertiesChange(Sender: TObject);
begin
  FSizeID := StrToIntDef(VarToStr(TcxLookupComboBox(Sender).EditValue),0);
  qryColors.Filter := 'ProductID = '+IntToStr(FProductID) + ' AND SizeID = '+IntToStr(FSizeID);
end;

procedure TfrmOrdersDEF.cxLookupComboBox3PropertiesChange(Sender: TObject);
begin
  FColorID := StrToIntDef(VarToStr(TcxLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmOrdersDEF.datOrderItemsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('OrderID').AsInteger := FOrderID;
  DataSet.FieldByName('OrderedDate').AsDateTime := Now;
  DataSet.FieldByName('OrderedBy').AsString := FUserID
end;

procedure TfrmOrdersDEF.datOrdersAfterPost(DataSet: TDataSet);
begin
  FOrderID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmOrdersDEF.datOrdersBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('CompleteBy').IsNull then DataSet.FieldByName('CompleteBy').AsString := FUserID;
end;

procedure TfrmOrdersDEF.datOrdersNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('OrderedDate').AsDateTime := Now;
  DataSet.FieldByName('OrderedBy').AsString := FUserID
end;

procedure TfrmOrdersDEF.edtCompleteDateExit(Sender: TObject);
begin
  if datOrders.State in dsEditModes then
  begin
    if Length(edtCompleteDate.Text) = 0 then
      datOrders.FieldByName('CompleteBy').Clear
    else
      datOrders.FieldByName('CompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmOrdersDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datOrders.State in dsEditModes) or ((datOrderItems.State in dsEditModes) or (datOrderItems.ChangeCount > 0)) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datOrders.State in dsEditModes then datOrders.Post;
      if datOrderItems.State in dsEditModes then datOrderItems.Post;
      SaveItems;
    end
    else
    begin
      datOrders.Cancel;
      datOrderItems.Cancel;
      datOrderItems.CancelUpdates;
    end;
  end;
end;

procedure TfrmOrdersDEF.FormShow(Sender: TObject);
begin
  qryProducts.Close;
  qryProducts.Open();

  qrySizes.Close;
  qrySizes.Open();

  qryColors.Close;
  qryColors.Open();

  qryAllProducts.Close;
  qryAllProducts.Open();
  qryAllSizes.Close;
  qryAllSizes.Open();
  qryAllColors.Close;
  qryAllColors.Open();

  qryLookupSKUID.Close;
  qryLookupSKUID.Open();

  datOrders.Close;
  datOrders.ParamByName('OrderID').AsInteger := FOrderID;
  datOrders.Open();
  if FOrderID = 0 then datOrders.Insert;

  datOrderItems.Close;
  datOrderItems.ParamByName('OrderID').AsInteger := FOrderID;
  datOrderItems.Open();
end;

function TfrmOrdersDEF.GetSKUID(aProductID, aSizeID,
  aColorID: integer): integer;
begin
  Result := -1;
  if qryLookupSKUID.Locate('ProductID;SizeID;ColorID',VarArrayOf([aProductID, aSizeID, aColorID]),[]) then
  begin
    Result := qryLookupSKUID.FieldByName('SKUID').AsInteger;
  end;
end;

procedure TfrmOrdersDEF.SaveItems;
var
  iErrors: integer;
begin
  if datOrderItems.State in [dsEdit, dsInsert] then datOrderItems.Post;
  if datOrderItems.ChangeCount > 0 then
  begin
    dmPrecisionMerchandise.conMerch.StartTransaction;
    iErrors := datOrderItems.ApplyUpdates;
    if iErrors = 0 then
    begin
      datOrderItems.CommitUpdates;
      dmPrecisionMerchandise.conMerch.Commit;
    end
    else
    dmPrecisionMerchandise.conMerch.Rollback;
  end;
end;

procedure TfrmOrdersDEF.tvOrdersColorIDPropertiesInitPopup(Sender: TObject);
begin
  qryColors.Filter := 'ProductID = ' + IntToStr(FProductID)+
    ' AND SizeID ='+ IntToStr(FSizeID);
end;

procedure TfrmOrdersDEF.tvOrdersColumn1PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  iRecordID : integer;
  sItemID: String;
  frmItemEdit: TfrmItemEdit;
begin
  if tvOrders.Controller.SelectedRecordCount < 1 then exit;

  if (datOrders.State in dsEditModes) or ((datOrderItems.State in dsEditModes) or (datOrderItems.ChangeCount > 0)) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datOrders.State in dsEditModes then datOrders.Post;
      if datOrderItems.State in dsEditModes then datOrderItems.Post;
      SaveItems;
    end
    else
    begin
      datOrders.Cancel;
      datOrderItems.Cancel;
      datOrderItems.CancelUpdates;
    end;
    Exit;
  end;


  iRecordID := tvOrders.Controller.SelectedRecords[0].RecordIndex;
  sItemID := VarToStr(tvOrders.DataController.GetValue(iRecordID, tvOrdersID.Index));

  frmItemEdit := TfrmItemEdit.Create(Self);
  try
    frmItemEdit.ItemID := StrToIntDef(sItemID,0);
    frmItemEdit.ShowModal;
  finally
    frmItemEdit.Release;

    datOrders.Close;
    datOrders.ParamByName('OrderID').AsInteger := FOrderID;
    datOrders.Open();

    datOrderItems.Close;
    datOrderItems.ParamByName('OrderID').AsInteger := FOrderID;
    datOrderItems.Open();
  end;
end;

procedure TfrmOrdersDEF.tvOrdersColumn2PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  if (MessageDlg('Are you sure you want to Delete This?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    datOrderItems.Delete;
  end;
end;

procedure TfrmOrdersDEF.tvOrdersDblClick(Sender: TObject);
var
  iRecordID : integer;
  sItemID: String;
  frmItemEdit: TfrmItemEdit;
begin
  if tvOrders.Controller.SelectedRecordCount < 1 then exit;

  if (datOrders.State in dsEditModes) or ((datOrderItems.State in dsEditModes) or (datOrderItems.ChangeCount > 0)) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datOrders.State in dsEditModes then datOrders.Post;
      if datOrderItems.State in dsEditModes then datOrderItems.Post;
      SaveItems;
    end
    else
    begin
      datOrders.Cancel;
      datOrderItems.Cancel;
      datOrderItems.CancelUpdates;
    end;
  end;

  iRecordID := tvOrders.Controller.SelectedRecords[0].RecordIndex;
  sItemID := VarToStr(tvOrders.DataController.GetValue(iRecordID, tvOrdersID.Index));

  frmItemEdit := TfrmItemEdit.Create(Self);
  try
    frmItemEdit.ItemID := StrToIntDef(sItemID,0);
    frmItemEdit.ShowModal;
  finally
    frmItemEdit.Release;

    datOrders.Close;
    datOrders.ParamByName('OrderID').AsInteger := FOrderID;
    datOrders.Open();

    datOrderItems.Close;
    datOrderItems.ParamByName('OrderID').AsInteger := FOrderID;
    datOrderItems.Open();
  end;
end;

procedure TfrmOrdersDEF.tvOrdersEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvOrdersEdit) or (AItem = tvOrdersDelete) then AAllow := True;
end;

procedure TfrmOrdersDEF.tvOrdersProductIDPropertiesChange(Sender: TObject);
begin
  FProductID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmOrdersDEF.tvOrdersSizeIDPropertiesChange(Sender: TObject);
begin
  FSizeID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmOrdersDEF.tvOrdersSizeIDPropertiesInitPopup(Sender: TObject);
begin
  qrySizes.Filter := 'ProductID = ' + IntToStr(FProductID);
end;

end.
