unit ufrmMTOItems;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxLabel, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.Menus, Vcl.StdCtrls,
  cxButtons, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxStyles, cxDBData, cxCurrencyEdit, cxButtonEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, StrUtils, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, System.UITypes,
  udmPurchasingItems;

type
  TfrmMTOItems = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    cxLabel1: TcxLabel;
    edtJobNum: TcxTextEdit;
    edtPart: TcxTextEdit;
    cxLabel2: TcxLabel;
    btnGetJob: TcxButton;
    edtJobName: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    JvCaptionPanel2: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    JvCaptionPanel4: TJvCaptionPanel;
    qryMainCategories: TFDQuery;
    dsMainCategories: TDataSource;
    qrySubCategories: TFDQuery;
    dsSubCategories: TDataSource;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    edtPartNumber: TcxTextEdit;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    edtPartDescription: TcxTextEdit;
    tvParts: TcxGridDBTableView;
    lvParts: TcxGridLevel;
    grdParts: TcxGrid;
    qryParts: TFDQuery;
    dsParts: TDataSource;
    tvPartsCVID: TcxGridDBColumn;
    tvPartsMainCategory: TcxGridDBColumn;
    tvPartsSubCategory: TcxGridDBColumn;
    tvPartsPartNumber: TcxGridDBColumn;
    tvPartsPartName: TcxGridDBColumn;
    tvPartsPartDescription: TcxGridDBColumn;
    tvPartsUOM: TcxGridDBColumn;
    tvPartsVendorSKU: TcxGridDBColumn;
    tvPartsVendorItemDescription: TcxGridDBColumn;
    tvPartsAdd: TcxGridDBColumn;
    cbMainCategory: TcxLookupComboBox;
    cbSubCategory: TcxLookupComboBox;
    datCVMTOItems: TFDQuery;
    dsCVMTOItems: TDataSource;
    tvMTOItems: TcxGridDBTableView;
    lvMTOItems: TcxGridLevel;
    grdMTOItems: TcxGrid;
    tvMTOItemsCVID: TcxGridDBColumn;
    tvMTOItemsPartNumber: TcxGridDBColumn;
    tvMTOItemsPartDescription: TcxGridDBColumn;
    tvMTOItemsQty: TcxGridDBColumn;
    tvMTOItemsUnit: TcxGridDBColumn;
    tvMTOItemsSource: TcxGridDBColumn;
    datCVMTOItemsCVID: TFMTBCDField;
    datCVMTOItemsPartNumber: TWideStringField;
    datCVMTOItemsPartDescription: TWideStringField;
    datCVMTOItemsQty: TFloatField;
    datCVMTOItemsUnit: TWideStringField;
    datCVMTOItemsSource: TStringField;
    procedure btnGetJobClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbMainCategoryPropertiesCloseUp(Sender: TObject);
    procedure edtPartNumberKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvPartsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPartsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPartsDblClick(Sender: TObject);
    procedure tvMTOItemsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvMTOItemsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPartsColumn1PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    FdmPurchasingItems: TdmPurchasingItems;
    function BuildPartFilter(const sMainCategory, sSubCategory,sPartNumber, sPartDescription: string): string;
    procedure FilterParts(const aMainCategory, aSubCategory, aPartNumber, aPartDescription: String);
    procedure AddItem();
    { Private declarations }
  public
    { Public declarations }
    property dmPurchasingItems: TdmPurchasingItems read FdmPurchasingItems write FdmPurchasingItems;
  end;

var
  frmMTOItems: TfrmMTOItems;

implementation

{$R *.dfm}

procedure TfrmMTOItems.AddItem;
var
  iRecordID : integer;
begin
  inherited;
  if tvParts.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvParts.Controller.SelectedRecords[0].RecordIndex;

  if datCVMTOItems.State in dsEditModes then datCVMTOItems.Post;

  datCVMTOItems.Insert;
  datCVMTOItems.FieldByName('CVID').AsInteger := -1;
  datCVMTOItems.FieldByName('PartNumber').AsString := VarToStr(tvParts.DataController.GetValue(iRecordID, tvPartsPartNumber.Index));
  datCVMTOItems.FieldByName('PartDescription').AsString := VarToStr(tvParts.DataController.GetValue(iRecordID, tvPartsPartDescription.Index));
  datCVMTOItems.FieldByName('Unit').AsString := VarToStr(tvParts.DataController.GetValue(iRecordID, tvPartsUOM.Index));
  datCVMTOItems.FieldByName('Source').AsString := 'Itm';
  datCVMTOItems.Post;
end;

procedure TfrmMTOItems.btnGetJobClick(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobNum').AsString := edtJobNum.Text;
  qryJobInfo.ParamByName('Part').AsString := edtPart.Text;
  qryJobInfo.Open();

  if qryJobInfo.RecordCount = 0 then
  begin
    MessageDlg('Job not found.', mtError, [mbOK], 0);
    qryJobInfo.Close;
  end
  else
  begin
    datCVMTOItems.Close;
    datCVMTOItems.ParamByName('JobNum').AsString := edtJobNum.Text;
    datCVMTOItems.ParamByName('Part').AsString := edtPart.Text;
    datCVMTOItems.Open();
  end;
end;

function TfrmMTOItems.BuildPartFilter(const sMainCategory, sSubCategory,
  sPartNumber, sPartDescription: string): string;
const
  ALL_ITEM = '* All *';

  function IsAllOrEmpty(const AValue: string): Boolean;
  begin
    Result := (Trim(AValue) = '') or SameText(Trim(AValue), ALL_ITEM);
  end;

  procedure AddCond(const AField, AValue: string; ALike: Boolean = False);
  var
    V: string;
  begin
    V := Trim(AValue);
    if V = '' then
      Exit;
    if Result <> '' then
      Result := Result + ' AND ';
    if ALike then
      Result := Result + AField + ' LIKE ' + QuotedStr('%' + V + '%')
    else
      Result := Result + AField + ' = ' + QuotedStr(V);
  end;

begin
  Result := '';
  if not IsAllOrEmpty(sMainCategory) then
    AddCond('MainCategory', sMainCategory);
  if not IsAllOrEmpty(sSubCategory) then
    AddCond('SubCategory', sSubCategory);
  AddCond('PartNumber',      sPartNumber,      True);
  AddCond('PartDescription', sPartDescription, True);
end;

procedure TfrmMTOItems.cbMainCategoryPropertiesCloseUp(Sender: TObject);
begin
  FilterParts(cbMainCategory.Text, cbSubCategory.Text, edtPartNumber.Text, edtPartDescription.Text);
end;

procedure TfrmMTOItems.edtPartNumberKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    FilterParts(cbMainCategory.Text, cbSubCategory.Text, edtPartNumber.Text, edtPartDescription.Text);
end;

procedure TfrmMTOItems.FilterParts(const aMainCategory, aSubCategory,
  aPartNumber, aPartDescription: String);
begin
  qryParts.Filtered := False;
  qryParts.Filter   :=
    BuildPartFilter(aMainCategory, aSubCategory, aPartNumber, aPartDescription);
  qryParts.Filtered := qryParts.Filter <> '';
end;

procedure TfrmMTOItems.FormShow(Sender: TObject);
begin
  qryMainCategories.Close;
  qryMainCategories.Open();

  qrySubCategories.Close;
  qrySubCategories.Open();

  qryParts.Close;
  qryParts.Open();
end;

procedure TfrmMTOItems.tvMTOItemsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmMTOItems.tvMTOItemsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if AItem = tvMTOItemsQty then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmMTOItems.tvPartsColumn1PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  AddItem;
end;

procedure TfrmMTOItems.tvPartsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmMTOItems.tvPartsDblClick(Sender: TObject);
begin
  inherited;
  AddItem;
end;

procedure TfrmMTOItems.tvPartsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvPartsAdd then AAllow := True;
end;

end.
