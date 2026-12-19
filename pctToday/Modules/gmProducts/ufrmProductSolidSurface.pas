unit ufrmProductSolidSurface;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Data.DB, Data.Win.ADODB,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxDBEdit, Vcl.StdCtrls, cxCheckBox, cxMaskEdit, cxSpinEdit, cxTextEdit,
  cxCurrencyEdit, cxMemo, System.Actions, Vcl.ActnList, cxHyperLinkEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxCalendar, System.UITypes, cxImageComboBox, cxLabel, cxDBLabel,
  Vcl.Buttons;

type
  TfrmProductSolidSurface = class(TForm)
    pnlToolBar: TPanel;
    pnlProduct: TJvCaptionPanel;
    datProduct: TADODataSet;
    dsProduct: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton3: TToolButton;
    btnNew: TToolButton;
    qryVendorList: TADODataSet;
    qryProductPriceGroup: TADODataSet;
    dsProductPriceGroup: TDataSource;
    qryFinish: TADODataSet;
    dsFinish: TDataSource;
    qryProductManufacturer: TADODataSet;
    dsProductManufacturer: TDataSource;
    qryProductType: TADODataSet;
    dsProductType: TDataSource;
    btnAssignVendor: TButton;
    qryVendorCount: TADODataSet;
    gbProductInfo: TGroupBox;
    Label20: TLabel;
    edtManufacturer: TcxDBLookupComboBox;
    Label21: TLabel;
    edtMfgSKU: TcxDBTextEdit;
    Label22: TLabel;
    Label4: TLabel;
    edtMfgProcess: TcxDBComboBox;
    Label16: TLabel;
    edtProductType: TcxDBLookupComboBox;
    Label2: TLabel;
    edtManufacturerProductName: TcxDBTextEdit;
    Label3: TLabel;
    edtFinish: TcxDBLookupComboBox;
    Label18: TLabel;
    edtBookMatch: TcxDBImageComboBox;
    GroupBox1: TGroupBox;
    Label14: TLabel;
    lbProductID: TcxDBLabel;
    Label17: TLabel;
    edtProductSizeType: TcxDBComboBox;
    Label6: TLabel;
    edtWidth: TcxDBCurrencyEdit;
    Label5: TLabel;
    edtLength: TcxDBCurrencyEdit;
    Label7: TLabel;
    edtThickness: TcxDBCurrencyEdit;
    edtComments: TcxDBMemo;
    Label11: TLabel;
    GroupBox2: TGroupBox;
    Label19: TLabel;
    edtPriceGroup: TcxDBLookupComboBox;
    Label9: TLabel;
    lbVendorCount: TLabel;
    Label12: TLabel;
    lbVendorList: TLabel;
    Label10: TLabel;
    edtDiscontinued: TcxDBDateEdit;
    qryLocationList: TADODataSet;
    qryLocationCount: TADODataSet;
    Label1: TLabel;
    lbLocationCount: TLabel;
    Label23: TLabel;
    lbLocationList: TLabel;
    btnAssignLocation: TButton;
    qryProductName: TADODataSet;
    dsProductName: TDataSource;
    edtProductName: TcxDBLookupComboBox;
    Label8: TLabel;
    Label13: TLabel;
    hlBrochure: TcxDBHyperLinkEdit;
    hlWebSite: TcxDBHyperLinkEdit;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datProductNewRecord(DataSet: TDataSet);
    procedure datProductAfterPost(DataSet: TDataSet);
    procedure datProductColorsCostsNewRecord(DataSet: TDataSet);
    procedure btnAssignVendorClick(Sender: TObject);
    procedure btnAssignLocationClick(Sender: TObject);
    procedure edtManufacturerKeyPress(Sender: TObject; var Key: Char);

  private
    FProductID: integer;
    FUserID: String;
    { Private declarations }
    procedure GetProduct(const aProductID: integer);
    function GetVendorList(const aProductID: integer): String;
    function GetVendorCount(const aProductID: integer): String;
    function GetLocationList(const aProductID: integer): String;
    function GetLocationCount(const aProductID: integer): String;
    procedure OpenLookupDataSets;
    procedure SetProductID(const Value: integer);
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    property ProductID: integer read FProductID write SetProductID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmProductSolidSurface: TfrmProductSolidSurface;

implementation

uses
  uGasBinder, udmProducts, ufrmProductVendors, ufrmProductManufacturers,
  ufrmProductTypes, ufrmProductLocations;

{$R *.dfm}

procedure TfrmProductSolidSurface.acCancelExecute(Sender: TObject);
begin
  datProduct.Cancel;
  GetProduct(FProductID);
end;

procedure TfrmProductSolidSurface.acNewExecute(Sender: TObject);
begin
  if datProduct.State in [dsEdit, dsInsert] then datProduct.Post;
  GetProduct(-1);
  datProduct.Append;
  edtManufacturer.SetFocus;
end;

procedure TfrmProductSolidSurface.acSaveExecute(Sender: TObject);
begin
  if datProduct.State in [dsEdit, dsInsert] then datProduct.Post;
  datProduct.Refresh;
end;

procedure TfrmProductSolidSurface.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((datProduct.Active) and (datProduct.State in [dsEdit, dsInsert]));

  acSave.Enabled :=
      ((datProduct.Active) and (datProduct.State in [dsEdit, dsInsert]));

  acNew.Enabled :=
      ((datProduct.Active) and not(datProduct.State in [dsEdit, dsInsert]));
end;

procedure TfrmProductSolidSurface.btnAssignLocationClick(Sender: TObject);
var
  frmProductLocations: TfrmProductLocations;
begin
  inherited;
  if datProduct.FieldByName('ProductID').AsInteger > 0 then
  begin
    Screen.Cursor := crHourGlass;
    frmProductLocations := TfrmProductLocations.Create(Self);
    try
      frmProductLocations.ProductID := FProductID;
      frmProductLocations.ShowModal;
    finally
      frmProductLocations.Release;
      lbLocationList.Caption := GetLocationList(FProductID);
      lbLocationCount.Caption := GetLocationCount(FProductID);
      Screen.Cursor := crDefault;
    end;
  end
  else
  begin
    MessageDlg('Please save the Product before assigning Suppliers', mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmProductSolidSurface.btnAssignVendorClick(Sender: TObject);
var
  frmProductVendors: TfrmProductVendors;
begin
  inherited;
  if datProduct.FieldByName('ProductID').AsInteger > 0 then
  begin
    Screen.Cursor := crHourGlass;
    frmProductVendors := TfrmProductVendors.Create(Self);
    try
      frmProductVendors.ProductID := FProductID;
      frmProductVendors.ShowModal;
    finally
      frmProductVendors.Release;
      lbVendorList.Caption := GetVendorList(FProductID);
      lbVendorCount.Caption := GetVendorCount(FProductID);
      Screen.Cursor := crDefault;
    end;
  end
  else
  begin
    MessageDlg('Please save the Product before assigning Suppliers', mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmProductSolidSurface.datProductAfterPost(DataSet: TDataSet);
begin
  FProductID := DataSet.FieldByName('ProductID').AsInteger;
end;

procedure TfrmProductSolidSurface.datProductColorsCostsNewRecord(DataSet: TDataSet);
begin
  if datProduct.FieldByName('ProductID').AsInteger > 0 then
  begin
    DataSet.FieldByName('ProductID').AsInteger := FProductID;
  end
  else
  begin
    MessageDlg('Please save the Product before assigning Colors & Costs', mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmProductSolidSurface.datProductNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductLineID').AsInteger := 2;
end;

procedure TfrmProductSolidSurface.edtManufacturerKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    Perform(wm_NextDlgCtl, 0, 0);
  end;
end;

procedure TfrmProductSolidSurface.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProduct.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Change have been made.'+#13+#10+'Do you want to Save them?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      datProduct.Post;
    end
    else
    begin
      datProduct.Cancel;
    end;
  end;
  inherited;
end;

procedure TfrmProductSolidSurface.FormShow(Sender: TObject);
begin
  OpenLookupDataSets;
  GetProduct(FProductID);
end;

function TfrmProductSolidSurface.GetLocationCount(
  const aProductID: integer): String;
begin
  Result := '0';
  qryLocationCount.Close;
  qryLocationCount.Parameters.ParamByName('ProductID').Value := aProductID;
  qryLocationCount.Open;
  if qryLocationCount.RecordCount = 1 then
    Result := IntToStr(qryLocationCount.Fields[0].AsInteger);
  qryLocationCount.Close;
end;

function TfrmProductSolidSurface.GetLocationList(
  const aProductID: integer): String;
begin
  Result := 'None';
  qryLocationList.Close;
  qryLocationList.Parameters.ParamByName('ProductID').Value := aProductID;
  qryLocationList.Open;
  if qryLocationList.RecordCount = 1 then
    Result := qryLocationList.Fields[0].AsString;
  qryLocationList.Close;
end;

procedure TfrmProductSolidSurface.GetProduct(const aProductID: integer);
begin
  datProduct.Close;
  datProduct.Parameters.ParamByName('ProductID').Value := aProductID;
  datProduct.Open;

  lbVendorList.Caption := GetVendorList(aProductID);
  lbVendorCount.Caption := GetVendorCount(aProductID);

  lbLocationList.Caption := GetLocationList(aProductID);
  lbLocationCount.Caption := GetLocationCount(aProductID);
end;

function TfrmProductSolidSurface.GetVendorCount(
  const aProductID: integer): String;
begin
  Result := '0';
  qryVendorCount.Close;
  qryVendorCount.Parameters.ParamByName('ProductID').Value := aProductID;
  qryVendorCount.Open;
  if qryVendorCount.RecordCount = 1 then
    Result := IntToStr(qryVendorCount.Fields[0].AsInteger);
  qryVendorCount.Close;
end;

function TfrmProductSolidSurface.GetVendorList(const aProductID: integer): String;
begin
  Result := 'None';
  qryVendorList.Close;
  qryVendorList.Parameters.ParamByName('ProductID').Value := aProductID;
  qryVendorList.Open;
  if qryVendorList.RecordCount = 1 then
    Result := qryVendorList.Fields[0].AsString;
  qryVendorList.Close;
end;

procedure TfrmProductSolidSurface.OpenLookupDataSets;
begin
  qryProductName.Close;
  qryProductName.Open;

  qryFinish.Close;
  qryFinish.Open;

  qryLocationList.Close;
  qryLocationList.Open;

  qryProductPriceGroup.Close;
  qryProductPriceGroup.Open;

  qryProductManufacturer.Close;
  qryProductManufacturer.Open;

  qryProductType.Close;
  qryProductType.Open;
end;

procedure TfrmProductSolidSurface.SetProductID(const Value: integer);
begin
  FProductID := Value;
end;

procedure TfrmProductSolidSurface.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
