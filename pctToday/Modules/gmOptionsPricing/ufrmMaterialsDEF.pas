unit ufrmMaterialsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, ComCtrls, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, cxCheckBox,
  cxDBEdit, cxHyperLinkEdit, cxMaskEdit, cxDropDownEdit, StdCtrls,
  cxContainer, cxTextEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMemo, cxLookAndFeels,
  cxLookAndFeelPainters, cxCurrencyEdit, System.Actions, Vcl.ActnList,
  Data.Win.ADODB, dxUIAClasses, cxImageComboBox;

type
  TfrmMaterialsDEF = class(TForm)
    cpProductInfo: TJvCaptionPanel;
    lblManufacturer: TLabel;
    lblPartNum: TLabel;
    edSKU: TcxDBTextEdit;
    lblName: TLabel;
    lblUoM: TLabel;
    edUoM: TcxDBTextEdit;
    lblDescription: TLabel;
    edDescription: TcxDBTextEdit;
    lblPrimaryVendor: TLabel;
    lblSecondaryVendor: TLabel;
    Label8: TLabel;
    hlLink: TcxDBHyperLinkEdit;
    cbSpecialOrder: TcxDBCheckBox;
    cbManufacturer: TcxDBLookupComboBox;
    cbProductType: TcxDBLookupComboBox;
    cbPrimaryVendor: TcxDBLookupComboBox;
    cbSecondaryVendor: TcxDBLookupComboBox;
    mSpecialInstructions: TcxDBMemo;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edPrice: TcxDBCurrencyEdit;
    edProduct: TcxDBLookupComboBox;
    Label4: TLabel;
    cxDBCheckBox1: TcxDBCheckBox;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnClear: TToolButton;
    ToolButton2: TToolButton;
    lbDiscontinued: TLabel;
    datMaterials: TADODataSet;
    dsMaterials: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    ToolButton3: TToolButton;
    cmdAddProductType: TADOCommand;
    Label5: TLabel;
    cbMaterialClassID: TcxDBLookupComboBox;
    cbStockItem: TcxDBImageComboBox;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure datMaterialsAfterPost(DataSet: TDataSet);
    procedure cbProductTypePropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
  private
    FMaterialID: integer;
    procedure SetMaterialID(const Value: integer);
    procedure AddProductType(const aProductType: String);
    { Private declarations }
  public
    { Public declarations }
    property MaterialID: integer read FMaterialID write SetMaterialID;
  end;

var
  frmMaterialsDEF: TfrmMaterialsDEF;

implementation

uses udmOptionsPricing;

{$R *.dfm}

procedure TfrmMaterialsDEF.FormShow(Sender: TObject);
begin
  inherited;
  datMaterials.Close;
  datMaterials.Parameters.ParamByName('MaterialID').Value := FMaterialID;
  datMaterials.Open;

  lbDiscontinued.Visible := datMaterials.FieldByName('Discontinued').AsBoolean;

  dmOptionsPricing.qryManufacturer.Open;
  dmOptionsPricing.qryPrimaryVendor.Open;
  dmOptionsPricing.qrySecondaryVendor.Open;
  dmOptionsPricing.qryProductType.Open;
  dmOptionsPricing.qryProduct.Open;
  dmOptionsPricing.qryMaterialClasses.Open;

end;

procedure TfrmMaterialsDEF.SetMaterialID(const Value: integer);
begin
  FMaterialID := Value;
end;

procedure TfrmMaterialsDEF.acCancelExecute(Sender: TObject);
begin
  datMaterials.Cancel;
end;

procedure TfrmMaterialsDEF.acNewExecute(Sender: TObject);
begin
  if datMaterials.State in [dsEdit, dsInsert] then datMaterials.Post;
  datMaterials.Insert;
  cbManufacturer.SetFocus;
end;

procedure TfrmMaterialsDEF.acSaveExecute(Sender: TObject);
begin
  if datMaterials.State in [dsEdit, dsInsert] then datMaterials.Post;
end;

procedure TfrmMaterialsDEF.AddProductType(const aProductType: String);
begin
  cmdAddProductType.Parameters.ParamByName('Name').Value := aProductType;
  cmdAddProductType.Execute;
  dmOptionsPricing.qryProductType.Close;
  dmOptionsPricing.qryProductType.Open;
end;

procedure TfrmMaterialsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datMaterials.Active and (datMaterials.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmMaterialsDEF.cbProductTypePropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  AddProductType(AText);
end;

procedure TfrmMaterialsDEF.datMaterialsAfterPost(DataSet: TDataSet);
begin
  lbDiscontinued.Visible := datMaterials.FieldByName('Discontinued').AsBoolean;
end;

end.
