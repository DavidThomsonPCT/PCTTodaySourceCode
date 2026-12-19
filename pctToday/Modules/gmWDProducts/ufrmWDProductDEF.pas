unit ufrmWDProductDEF;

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
  TfrmWDProductDEF = class(TForm)
    datProduct: TFDQuery;
    qryVendors: TFDQuery;
    dsVendors: TDataSource;
    dsProduct: TDataSource;
    qrySpecies: TFDQuery;
    dsSpecies: TDataSource;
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
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edtProductName: TcxDBTextEdit;
    cbVendorID: TcxDBLookupComboBox;
    cbSpeciesID: TcxDBLookupComboBox;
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
    tvSKUWidth: TcxGridDBColumn;
    tvSKUThickness: TcxGridDBColumn;
    tvSKUWasteFactor: TcxGridDBColumn;
    tvSKUComments: TcxGridDBColumn;
    tvSKUDiscontinued: TcxGridDBColumn;
    lvSKU: TcxGridLevel;
    qrySKUFinishes: TFDQuery;
    dsSKUFinishes: TDataSource;
    btnCreateSKUs: TButton;
    Label10: TLabel;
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
    tvFinishesFinishAttribute: TcxGridDBColumn;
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
    qrySKUColors: TFDQuery;
    dsSKUColors: TDataSource;
    Label4: TLabel;
    cbCollectionID: TcxDBLookupComboBox;
    qryCollections: TFDQuery;
    dsCollections: TDataSource;
    tvSizesMinLength: TcxGridDBColumn;
    tvSizesMaxLength: TcxGridDBColumn;
    tvSizesSizing: TcxGridDBColumn;
    tvSKUSizing: TcxGridDBColumn;
    tvSKUMinLength: TcxGridDBColumn;
    tvSKUMaxLength: TcxGridDBColumn;
    qrySpeciesMFGProcess: TFDQuery;
    dsSpeciesMFGProcess: TDataSource;
    edtMFGProcess: TcxDBTextEdit;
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
    procedure cbSpeciesIDPropertiesChange(Sender: TObject);
    procedure datProductNewRecord(DataSet: TDataSet);
  private
    FProductID, FVendorID, FWallOnlyID: integer;
    FUserID, FProductCatalogPath: String;
    FIsAdmin: boolean;
    procedure GetProduct(const aProductID: integer);
    procedure GetSizes(const aProductID: integer);
    procedure GetFinishes(const aProductID: integer);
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
  frmWDProductDEF: TfrmWDProductDEF;

implementation

{$R *.dfm}

uses udmWDProducts, ufrmWDCreateSKUs, ShellAPI,
    ugasBinder, ufrmWDSKUDEF, ufrmWDProductChoices, ufrmVendorDEF,
    ufrmWDProductDiscontinue;

procedure TfrmWDProductDEF.acCancelExecute(Sender: TObject);
begin
  datProduct.Cancel;
end;

procedure TfrmWDProductDEF.acCreateSKUsExecute(Sender: TObject);
var
  frmWDCreateSKUs : TfrmWDCreateSKUs;
begin
  frmWDCreateSKUs := TfrmWDCreateSKUs.Create(Self);
  try
    frmWDCreateSKUs.ProductID := FProductID;
    frmWDCreateSKUs.UserID := FUserID;
    frmWDCreateSKUs.ShowModal;
  finally
    frmWDCreateSKUs.Release;
    GetSKUs(FProductID);
  end;
end;

procedure TfrmWDProductDEF.acNewExecute(Sender: TObject);
begin
  if datProduct.State in [dsEdit, dsInsert] then datProduct.Post;
  FProductID := 0;
  GetProduct(FProductID);
end;

procedure TfrmWDProductDEF.acSaveExecute(Sender: TObject);
begin
  if datProduct.State in [dsEdit, dsInsert] then datProduct.Post;
end;

procedure TfrmWDProductDEF.acVendorExecute(Sender: TObject);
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

procedure TfrmWDProductDEF.alDBUpdate(Action: TBasicAction;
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

procedure TfrmWDProductDEF.btnClearClick(Sender: TObject);
begin
  if not(datProduct.State in [dsEdit, dsinsert]) then datProduct.Edit;
  datProduct.FieldByName('Brochure').Clear;
end;

procedure TfrmWDProductDEF.btnDiscontinueProductClick(Sender: TObject);
var
  frmWDProductDiscontinue: TfrmWDProductDiscontinue;
begin
  frmWDProductDiscontinue := TfrmWDProductDiscontinue.Create(Self);
  try
    frmWDProductDiscontinue.ProductID := FProductID;
    frmWDProductDiscontinue.UserID := FUserID;
    frmWDProductDiscontinue.ShowModal;
  finally
    frmWDProductDiscontinue.Release;
  end;
  GetProduct(FProductID);
end;

procedure TfrmWDProductDEF.btnProductChoicesClick(Sender: TObject);
var
  frmWDProductChoices: TfrmWDProductChoices;
begin
  frmWDProductChoices := TfrmWDProductChoices.Create(Self);
  try
    frmWDProductChoices.ProductID := FProductID;
    frmWDProductChoices.UserID := FUserID;
    frmWDProductChoices.ShowModal;
  finally
    frmWDProductChoices.Release;
    GetFinishes(FProductID);
    GetSizes(FProductID);
  end;
end;

procedure TfrmWDProductDEF.cbWallOnlyIDPropertiesChange(Sender: TObject);
begin
  FWallOnlyID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmWDProductDEF.cbSpeciesIDPropertiesChange(Sender: TObject);
var
  iID: integer;
begin
  iID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
  qrySpeciesMFGProcess.Close;
  qrySpeciesMFGProcess.ParamByName('SpeciesID').AsInteger:= iID;
  qrySpeciesMFGProcess.Open();
end;

procedure TfrmWDProductDEF.cbVendorIDPropertiesChange(Sender: TObject);
begin
  FVendorID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmWDProductDEF.datProductAfterOpen(DataSet: TDataSet);
begin
  cbVendorID.Enabled := DataSet.FieldByName('VendorID').IsNull;
  pnlDiscontinued.Visible := not(DataSet.FieldByName('Discontinued').IsNull);
end;

procedure TfrmWDProductDEF.datProductAfterPost(DataSet: TDataSet);
begin
  FProductID := DataSet.FieldByName('ID').AsInteger;
  GetSizes(FProductID);
end;

procedure TfrmWDProductDEF.datProductBeforePost(DataSet: TDataSet);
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
end;

procedure TfrmWDProductDEF.datProductNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmWDProductDEF.SetAdminSales(const aIsAdmin: boolean);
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
      if (components[i] is TcxDBComboBox) then TcxDBComboBox(components[i]).Enabled := False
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

procedure TfrmWDProductDEF.SetStyleDisabled;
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

procedure TfrmWDProductDEF.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfrmWDProductDEF.FormCreate(Sender: TObject);
begin
  DragAcceptFiles(Handle, True);
  SetStyleDisabled;
end;

procedure TfrmWDProductDEF.FormDestroy(Sender: TObject);
begin
  DragAcceptFiles(Handle, False);
end;

procedure TfrmWDProductDEF.FormShow(Sender: TObject);
begin
  FProductCatalogPath := gasBinder.ProductCatalogs;
  qryVendors.Close;
  qryVendors.Open();
  qrySpecies.Close;
  qrySpecies.Open();
  qryCollections.Close;
  qryCollections.Open();
  qryPricingGroup.Close;
  qryPricingGroup.Open();

  GetFinishes(FProductID);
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

procedure TfrmWDProductDEF.GetFinishes(const aProductID: integer);
begin
  qryProductFinishes.Close;
  qryProductFinishes.ParamByName('ProductID').AsInteger := aProductID;
  qryProductFinishes.Open();

//  qrySKUFinishes.Close;
//  qrySKUFinishes.Open();
end;

procedure TfrmWDProductDEF.GetProduct(const aProductID: integer);
begin
  qrySizes.Close;
  qrySKUs.Close;

  datProduct.Close;
  datProduct.ParamByName('ProductID').AsInteger := aProductID;
  datProduct.Open();
  if datProduct.RecordCount = 1 then GetSizes(aProductID);
  if datProduct.RecordCount = 1 then GetSKUs(aProductID);
end;

procedure TfrmWDProductDEF.GetSizes(const aProductID: integer);
begin
  qrySizes.Close;
  qrySizes.ParamByName('ProductID').AsInteger := aProductID;
  qrySizes.Open();
end;

procedure TfrmWDProductDEF.GetSKUs(const aProductID: integer);
begin
  qrySKUs.Close;
  qrySKUs.ParamByName('ProductID').AsInteger := aProductID;
  qrySKUs.Open();
end;

function TfrmWDProductDEF.HasStyleDisabledProp(AControl: TcxControl): Boolean;
var
  Ctx: TRttiContext;
  Prop: TRttiProperty;
begin
  Prop := Ctx.GetType(aControl.ClassType).GetProperty('StyleDisabled');
  Result := (Prop <> nil) and (Prop.Visibility in [mvPublic, mvPublished]);
end;

procedure TfrmWDProductDEF.tvFinishesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmWDProductDEF.tvSKUDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sID: String;
  frmWDSKUDEF: TfrmWDSKUDEF;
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
      frmWDSKUDEF := TfrmWDSKUDEF.Create(Self);
      try
        frmWDSKUDEF.SKUID := StrToIntDef(sID,0);
        frmWDSKUDEF.UserID := gasBinder.UserID;
        frmWDSKUDEF.ShowModal;
      finally
        frmWDSKUDEF.Release;
        GetSKUs(FProductID);
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWDProductDEF.WMDropFiles(var Msg: TMessage);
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
