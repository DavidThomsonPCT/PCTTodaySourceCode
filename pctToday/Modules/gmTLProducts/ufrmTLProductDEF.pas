unit ufrmTLProductDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxHyperLinkEdit, cxDBEdit, cxMemo,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxTextEdit, Vcl.StdCtrls, cxGroupBox, cxCheckGroup, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, Datasnap.DBClient,
  Datasnap.Provider, cxCalendar, System.UITypes, cxCustomListBox, cxListBox,
  System.IOUtils, cxCheckBox, System.TypInfo, System.Rtti, dxUIAClasses;

type
  TfrmTLProductDEF = class(TForm)
    datProduct: TFDQuery;
    qryVendors: TFDQuery;
    dsVendors: TDataSource;
    dsProduct: TDataSource;
    qryMaterialTypes: TFDQuery;
    dsMaterialTypes: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlTop: TPanel;
    pnlProductInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edtProductName: TcxDBTextEdit;
    cbVendorID: TcxDBLookupComboBox;
    cbMaterialTypeID: TcxDBLookupComboBox;
    mDescription: TcxDBMemo;
    edtBrochure: TcxDBHyperLinkEdit;
    edtWebSite: TcxDBHyperLinkEdit;
    pnlFinishes: TJvCaptionPanel;
    pnlSizes: TJvCaptionPanel;
    qrySizes: TFDQuery;
    dsSizes: TDataSource;
    tvSizes: TcxGridDBTableView;
    lvSizes: TcxGridLevel;
    grdSizes: TcxGrid;
    tvSizesID: TcxGridDBColumn;
    tvSizesProductID: TcxGridDBColumn;
    tvSizesLength: TcxGridDBColumn;
    tvSizesWidth: TcxGridDBColumn;
    tvSizesThickness: TcxGridDBColumn;
    qrySKUs: TFDQuery;
    dsSKU: TDataSource;
    pnlProductSKUs: TJvCaptionPanel;
    grdSKU: TcxGrid;
    tvSKU: TcxGridDBTableView;
    tvSKUID: TcxGridDBColumn;
    tvSKUProductID: TcxGridDBColumn;
    tvSKUVendorID: TcxGridDBColumn;
    tvSKUFinish: TcxGridDBColumn;
    tvSKUWallOnly: TcxGridDBColumn;
    tvSKULength: TcxGridDBColumn;
    tvSKUWidth: TcxGridDBColumn;
    tvSKUThickness: TcxGridDBColumn;
    tvSKUWasteFactor: TcxGridDBColumn;
    tvSKUComments: TcxGridDBColumn;
    tvSKUDiscontinued: TcxGridDBColumn;
    lvSKU: TcxGridLevel;
    btnCreateSKUs: TButton;
    Label10: TLabel;
    edtMFGProcess: TcxDBTextEdit;
    Label11: TLabel;
    cbPricingGroupID: TcxDBLookupComboBox;
    qryPricingGroup: TFDQuery;
    dsPricingGroup: TDataSource;
    qryProductExists: TFDQuery;
    acCreateSKUs: TAction;
    btnClear: TButton;
    tvFinishes: TcxGridDBTableView;
    lvFinishes: TcxGridLevel;
    grdFinishes: TcxGrid;
    qryProductFinishes: TFDQuery;
    dsProductFinishes: TDataSource;
    tvFinishesProductID: TcxGridDBColumn;
    tvFinishesFinishID: TcxGridDBColumn;
    tvFinishesFinish: TcxGridDBColumn;
    btnProductChoices: TButton;
    tvSKULocationCount: TcxGridDBColumn;
    btnVendor: TButton;
    btnDiscontinueProduct: TButton;
    qryDiscontinued: TFDQuery;
    dsDiscontinued: TDataSource;
    pnlDiscontinued: TJvCaptionPanel;
    lbDis1: TLabel;
    edtDiscontinued: TcxDBDateEdit;
    lbDis2: TLabel;
    edtDiscontinuedBy: TcxDBTextEdit;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    lbDis3: TLabel;
    acVendor: TAction;
    tvSKUSlabCost: TcxGridDBColumn;
    tvSKUSQFTCost: TcxGridDBColumn;
    tvSKUEffectiveDate: TcxGridDBColumn;
    qryProductColors: TFDQuery;
    dsProductColors: TDataSource;
    tvSKUColor: TcxGridDBColumn;
    pnlColors: TJvCaptionPanel;
    grdColors: TcxGrid;
    tvColors: TcxGridDBTableView;
    lvColors: TcxGridLevel;
    tvColorsProductID: TcxGridDBColumn;
    tvColorsColorID: TcxGridDBColumn;
    tvColorsColor: TcxGridDBColumn;
    dsWallOnly: TDataSource;
    qryWallOnly: TFDQuery;
    cbWallOnlyID: TcxDBLookupComboBox;
    qryShapes: TFDQuery;
    dsShapes: TDataSource;
    tvSizesShapeID: TcxGridDBColumn;
    tvSKUShape: TcxGridDBColumn;
    tvColorsColorType: TcxGridDBColumn;
    tvSKUColorType: TcxGridDBColumn;
    tvSizesMosaic: TcxGridDBColumn;
    tvSKUMosaic: TcxGridDBColumn;
    tvSizesShapeDescription: TcxGridDBColumn;
    tvSKUShapeDescription: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure cbVendorIDPropertiesChange(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datProductAfterPost(DataSet: TDataSet);
    procedure cbWallOnlyIDPropertiesChange(Sender: TObject);
    procedure tvFinishesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datProductBeforePost(DataSet: TDataSet);
    procedure acCreateSKUsExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure tvSKUDblClick(Sender: TObject);
    procedure btnProductChoicesClick(Sender: TObject);
    procedure datProductAfterOpen(DataSet: TDataSet);
    procedure btnDiscontinueProductClick(Sender: TObject);
    procedure acVendorExecute(Sender: TObject);
    procedure datProductNewRecord(DataSet: TDataSet);
  private
    FProductID, FVendorID, FWallOnlyID: integer;
    FUserID, FProductCatalogPath: String;
    FIsAdmin: boolean;
    procedure GetProduct(const aProductID: integer);
    procedure GetSizes(const aProductID: integer);
    procedure GetFinishes(const aProductID: integer);
    procedure GetColors(const aProductID: integer);
    procedure GetSKUs(const aProductID: integer);
    procedure SetAdminSales(const aIsAdmin: boolean);
    procedure SetStyleDisabled;
    function HasStyleDisabledProp(AControl: TcxControl): Boolean;
    { Private declarations }
  protected
    procedure WMDropFiles(var Msg: TMessage); message WM_DROPFILES;
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property UserID: String read FUserID write FUserID;
    property IsAdmin: boolean read FIsAdmin write FIsAdmin;
  end;

var
  frmTLProductDEF: TfrmTLProductDEF;

implementation

{$R *.dfm}

uses udmTLProducts, ufrmTLCreateSKUs, ShellAPI,
    ugasBinder, ufrmTLSKUDEF, ufrmTLProductChoices, ufrmVendorDEF,
    ufrmTLProductDiscontinue;

procedure TfrmTLProductDEF.acCancelExecute(Sender: TObject);
begin
  datProduct.Cancel;
end;

procedure TfrmTLProductDEF.acCreateSKUsExecute(Sender: TObject);
var
  frmTLCreateSKUs : TfrmTLCreateSKUs;
begin
  frmTLCreateSKUs := TfrmTLCreateSKUs.Create(Self);
  try
    frmTLCreateSKUs.ProductID := FProductID;
    frmTLCreateSKUs.UserID := FUserID;
    frmTLCreateSKUs.ShowModal;
  finally
    frmTLCreateSKUs.Release;
    GetSKUs(FProductID);
  end;
end;

procedure TfrmTLProductDEF.acNewExecute(Sender: TObject);
begin
  if datProduct.State in [dsEdit, dsInsert] then datProduct.Post;
  FProductID := 0;
  GetProduct(FProductID);
end;

procedure TfrmTLProductDEF.acSaveExecute(Sender: TObject);
begin
  if datProduct.State in [dsEdit, dsInsert] then datProduct.Post;
end;

procedure TfrmTLProductDEF.acVendorExecute(Sender: TObject);
var
  frmVendorDEF: TfrmVendorDEF;
begin
  frmVendorDEF := TfrmVendorDEF.Create(self);
  try
    frmVendorDEF.VendorID := FVendorID;
    frmVendorDEF.UserID := FUserID;
    frmVendorDEF.ShowModal;
  finally
    frmVendorDEF.Release;
  end;
end;

procedure TfrmTLProductDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datProduct.Active and (datProduct.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
  acCreateSKUs.Enabled :=
    (datProduct.Active and (datProduct.RecordCount > 0) and (datProduct.State in [dsBrowse]));
  acVendor.Enabled := acCreateSKUs.Enabled;
end;

procedure TfrmTLProductDEF.btnClearClick(Sender: TObject);
begin
  if not(datProduct.State in [dsEdit, dsinsert]) then datProduct.Edit;
  datProduct.FieldByName('Brochure').Clear;
end;

procedure TfrmTLProductDEF.btnDiscontinueProductClick(Sender: TObject);
var
  frmTLProductDiscontinue: TfrmTLProductDiscontinue;
begin
  frmTLProductDiscontinue := TfrmTLProductDiscontinue.Create(Self);
  try
    frmTLProductDiscontinue.ProductID := FProductID;
    frmTLProductDiscontinue.UserID := FUserID;
    frmTLProductDiscontinue.ShowModal;
  finally
    frmTLProductDiscontinue.Release;
  end;
  GetProduct(FProductID);
end;

procedure TfrmTLProductDEF.btnProductChoicesClick(Sender: TObject);
var
  frmTLProductChoices: TfrmTLProductChoices;
begin
  frmTLProductChoices := TfrmTLProductChoices.Create(Self);
  try
    frmTLProductChoices.ProductID := FProductID;
    frmTLProductChoices.UserID := FUserID;
    frmTLProductChoices.ShowModal;
  finally
    frmTLProductChoices.Release;
    GetFinishes(FProductID);
    GetColors(FProductID);
    GetSizes(FProductID);
  end;
end;

procedure TfrmTLProductDEF.cbWallOnlyIDPropertiesChange(Sender: TObject);
begin
  FWallOnlyID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmTLProductDEF.cbVendorIDPropertiesChange(Sender: TObject);
begin
  FVendorID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmTLProductDEF.datProductAfterOpen(DataSet: TDataSet);
begin
  cbVendorID.Enabled := DataSet.FieldByName('VendorID').IsNull;
  pnlDiscontinued.Visible := not(DataSet.FieldByName('Discontinued').IsNull);
end;

procedure TfrmTLProductDEF.datProductAfterPost(DataSet: TDataSet);
begin
  FProductID := DataSet.FieldByName('ID').AsInteger;
  GetSizes(FProductID);
end;

procedure TfrmTLProductDEF.datProductBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('ID').AsInteger > 0 then exit;

  qryProductExists.Close;
  qryProductExists.ParamByName('VendorID').AsInteger := DataSet.FieldByName('VendorID').AsInteger;
  qryProductExists.ParamByName('ProductName').AsString := DataSet.FieldByName('ProductName').AsString;
  qryProductExists.Open();
  if (qryProductExists.RecordCount = 1) and
        (qryProductExists.FieldByName('Found').AsInteger > 0) then
  begin
    MessageDlg('Product already exists.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('MaterialTypeID').IsNull then
  begin
    MessageDlg('Please Select a Material Type.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmTLProductDEF.datProductNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmTLProductDEF.SetAdminSales(const aIsAdmin: boolean);
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    if ((components[i]).Tag = 1) and not(FIsAdmin) then
    begin
      if (components[i] is TcxDBTextEdit) then TcxDBTextEdit(components[i]).Enabled := False
      else
      if (components[i] is TcxDBLookupComboBox) then TcxDBLookupComboBox(components[i]).Enabled := False
      else
      if (components[i] is TcxDBMemo) then TcxDBMemo(components[i]).Enabled := False
      else
      if (components[i] is TButton) then TButton(components[i]).Visible := False
      else
      if (components[i] is TToolButton) then TToolButton(components[i]).Visible := False
      else
      if (components[i] is TcxDBHyperLinkEdit) then TcxDBHyperLinkEdit(components[i]).Properties.ReadOnly := True;
    end;
  end;

  tvSKUSQFTCost.Visible := aIsAdmin;
  tvSKUSQFTCost.VisibleForCustomization := aIsAdmin;
  tvSKUEffectiveDate.Visible := aIsAdmin;
  tvSKUEffectiveDate.VisibleForCustomization := aIsAdmin;
end;

procedure TfrmTLProductDEF.SetStyleDisabled;
var
  I: Integer;
  Ctrl: TcxControl;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    if (components[i] is TcxControl) then
    begin
      Ctrl := (components[i] as TcxControl);
      if HasStyleDisabledProp(Ctrl) then
      begin
        (Ctrl as TcxCustomEdit).StyleDisabled.Color := clBtnFace;
        (Ctrl as TcxCustomEdit).StyleDisabled.TextColor := clWindowText;
      end;
    end;
  end;
end;

procedure TfrmTLProductDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datProduct.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datProduct.State in [dsEdit, dsInsert] then datProduct.Post;
    end
    else
    begin
      datProduct.Cancel;
    end;
  end;
end;

procedure TfrmTLProductDEF.FormCreate(Sender: TObject);
begin
  DragAcceptFiles(Handle, True);
  SetStyleDisabled;
end;

procedure TfrmTLProductDEF.FormDestroy(Sender: TObject);
begin
  DragAcceptFiles(Handle, False);
end;

procedure TfrmTLProductDEF.FormShow(Sender: TObject);
begin
  FProductCatalogPath := gasBinder.ProductCatalogs;
  qryVendors.Close;
  qryVendors.Open();
  qryMaterialTypes.Close;
  qryMaterialTypes.Open();
  qryWallOnly.Close;
  qryWallOnly.Open();
  qryPricingGroup.Close;
  qryPricingGroup.Open();
  qryShapes.Close;
  qryShapes.Open();

  GetFinishes(FProductID);
  GetColors(FProductID);
  GetProduct(FProductID);

  ToolBar1.SetFocus;

  SetAdminSales(FIsAdmin);

  tvSKU.DataController.Filter.BeginUpdate;
  try
    tvSKU.DataController.Filter.Root.Clear;
    tvSKU.DataController.Filter.Root.AddItem(tvSKUDiscontinued, foEqual, NULL,'Blank');
  finally
    tvSKU.DataController.Filter.Active := True;
    tvSKU.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmTLProductDEF.GetFinishes(const aProductID: integer);
begin
  qryProductFinishes.Close;
  qryProductFinishes.ParamByName('ProductID').AsInteger := aProductID;
  qryProductFinishes.Open();
end;

procedure TfrmTLProductDEF.GetProduct(const aProductID: integer);
begin
  qrySizes.Close;
  qrySKUs.Close;

  datProduct.Close;
  datProduct.ParamByName('ProductID').AsInteger := aProductID;
  datProduct.Open();
  if datProduct.RecordCount = 1 then GetSizes(aProductID);
  if datProduct.RecordCount = 1 then GetSKUs(aProductID);
end;

procedure TfrmTLProductDEF.GetColors(const aProductID: integer);
begin
  qryProductColors.Close;
  qryProductColors.ParamByName('ProductID').AsInteger := aProductID;
  qryProductColors.Open();
end;

procedure TfrmTLProductDEF.GetSizes(const aProductID: integer);
begin
  qrySizes.Close;
  qrySizes.ParamByName('ProductID').AsInteger := aProductID;
  qrySizes.Open();
end;

procedure TfrmTLProductDEF.GetSKUs(const aProductID: integer);
begin
  qrySKUs.Close;
  qrySKUs.ParamByName('ProductID').AsInteger := aProductID;
  qrySKUs.Open();
end;

function TfrmTLProductDEF.HasStyleDisabledProp(AControl: TcxControl): Boolean;
var
  Ctx: TRttiContext;
  Prop: TRttiProperty;
begin
  Prop := Ctx.GetType(aControl.ClassType).GetProperty('StyleDisabled');
  Result := (Prop <> nil) and (Prop.Visibility in [mvPublic, mvPublished]);
end;

procedure TfrmTLProductDEF.tvFinishesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmTLProductDEF.tvSKUDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sID: String;
  frmTLSKUDEF: TfrmTLSKUDEF;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  if not(FIsAdmin) then exit;

  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvSKU.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tvSKU.DataController.GetValue(iRecordID, tvSKUID.Index));
      frmTLSKUDEF := TfrmTLSKUDEF.Create(Self);
      try
        frmTLSKUDEF.SKUID := StrToIntDef(sID,0);
        frmTLSKUDEF.UserID := gasBinder.UserID;
        frmTLSKUDEF.ShowModal;
      finally
        frmTLSKUDEF.Release;
        GetSKUs(FProductID);
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTLProductDEF.WMDropFiles(var Msg: TMessage);
var
  hDrop: THandle;
  I, FileCount, NameLen: Integer;
  S, FileName: string;
//  ctrl: TWinControl;
begin
  hDrop:= Msg.wParam;
  FileCount:= DragQueryFile (hDrop , $FFFFFFFF, nil, 0);

  for I:= 0 to FileCount - 1 do
  begin
    NameLen:= DragQueryFile(hDrop, I, nil, 0) + 1;
    SetLength(S, NameLen);
    DragQueryFile(hDrop, I, Pointer(S), NameLen);

//    ctrl := FindVCLWindow(Mouse.CursorPos);
    FileName := Trim(ExtractFileName(s));

    if datProduct.State in [dsEdit,dsinsert] then datProduct.Post;
    if not(datProduct.State in [dsEdit,dsinsert]) then datProduct.Edit;
    datProduct.FieldByName('Brochure').AsString := FProductCatalogPath+FileName;
    if not(TDirectory.Exists(FProductCatalogPath)) then TDirectory.CreateDirectory(FProductCatalogPath);

    if FileExists(FProductCatalogPath+FileName) then
    begin
      MessageDlg('File already exists.', mtError, [mbOK], 0);
    end
    else
      TFile.Copy(Trim(s),FProductCatalogPath+FileName)
  end;

  DragFinish(hDrop);
end;

end.
