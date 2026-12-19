unit ufrmHardwareProductDEF;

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
  System.IOUtils, cxCheckBox, System.TypInfo, System.Rtti, cxImageComboBox,
  dxUIAClasses;

type
  TfrmHardwareProductDEF = class(TForm)
    datProduct: TFDQuery;
    qryVendors: TFDQuery;
    dsVendors: TDataSource;
    dsProduct: TDataSource;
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
    Label6: TLabel;
    Label8: TLabel;
    edtProductName: TcxDBTextEdit;
    cbVendorID: TcxDBLookupComboBox;
    mDescription: TcxDBMemo;
    edtWebSite: TcxDBHyperLinkEdit;
    pnlFinishes: TJvCaptionPanel;
    pnlSizes: TJvCaptionPanel;
    qryProductChoices: TFDQuery;
    dsProductChoices: TDataSource;
    tvSizes: TcxGridDBTableView;
    lvSizes: TcxGridLevel;
    grdSizes: TcxGrid;
    tvSizesID: TcxGridDBColumn;
    tvSizesProductID: TcxGridDBColumn;
    tvSizesCenterToCenter: TcxGridDBColumn;
    tvSizesOverall: TcxGridDBColumn;
    tvSizesHardwareType: TcxGridDBColumn;
    qrySKUs: TFDQuery;
    dsSKU: TDataSource;
    pnlProductSKUs: TJvCaptionPanel;
    grdSKUs: TcxGrid;
    tvSKUs: TcxGridDBTableView;
    lvSKUs: TcxGridLevel;
    btnCreateSKUs: TButton;
    qryProductExists: TFDQuery;
    acCreateSKUs: TAction;
    tvFinishes: TcxGridDBTableView;
    lvFinishes: TcxGridLevel;
    grdFinishes: TcxGrid;
    qryProductFinishes: TFDQuery;
    dsProductFinishes: TDataSource;
    tvFinishesProductID: TcxGridDBColumn;
    tvFinishesFinishID: TcxGridDBColumn;
    tvFinishesHardwareFinish: TcxGridDBColumn;
    btnProductChoices: TButton;
    btnDiscontinueProduct: TButton;
    acVendor: TAction;
    tvSKUsID: TcxGridDBColumn;
    tvSKUsProductID: TcxGridDBColumn;
    tvSKUsVendorID: TcxGridDBColumn;
    tvSKUsProductFinishID: TcxGridDBColumn;
    tvSKUsProductChoiceID: TcxGridDBColumn;
    tvSKUsDiscontinuedDate: TcxGridDBColumn;
    tvSKUsDiscontinuedBy: TcxGridDBColumn;
    tvSKUsDiscontinuedReasonID: TcxGridDBColumn;
    tvSKUsLoggedBy: TcxGridDBColumn;
    tvSKUsLoggedDate: TcxGridDBColumn;
    tvSKUsFinish: TcxGridDBColumn;
    tvSKUsCenterToCenter: TcxGridDBColumn;
    tvSKUsOverAll: TcxGridDBColumn;
    tvSKUsHardwareType: TcxGridDBColumn;
    tvSKUsPartNumber: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datProductAfterPost(DataSet: TDataSet);
    procedure tvFinishesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datProductBeforePost(DataSet: TDataSet);
    procedure acCreateSKUsExecute(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure btnProductChoicesClick(Sender: TObject);
    procedure btnDiscontinueProductClick(Sender: TObject);
    procedure cbVendorIDPropertiesChange(Sender: TObject);
    procedure tvSKUsDblClick(Sender: TObject);
  private
    FProductID, FVendorID: integer;
    FUserID: String;
    procedure GetProduct(const aProductID: integer);
    procedure GetChoices(const aProductID: integer);
    procedure GetFinishes(const aProductID: integer);
    procedure GetSKUs(const aProductID: integer);
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmHardwareProductDEF: TfrmHardwareProductDEF;

implementation

{$R *.dfm}

uses udmHardwareProducts, ufrmProductDiscontinue, ufrmProductChoices, ufrmCreateSKUs,
  ufrmSKUDEF;

procedure TfrmHardwareProductDEF.acCancelExecute(Sender: TObject);
begin
  datProduct.Cancel;
end;

procedure TfrmHardwareProductDEF.acCreateSKUsExecute(Sender: TObject);
var
  frmCreateSKUs : TfrmCreateSKUs;
begin
  frmCreateSKUs := TfrmCreateSKUs.Create(Self);
  try
    frmCreateSKUs.ProductID := FProductID;
    frmCreateSKUs.UserID := FUserID;
    frmCreateSKUs.ShowModal;
  finally
    frmCreateSKUs.Release;
    GetSKUs(FProductID);
  end;
end;

procedure TfrmHardwareProductDEF.acNewExecute(Sender: TObject);
begin
  if datProduct.State in [dsEdit, dsInsert] then datProduct.Post;
  FProductID := 0;
  GetProduct(FProductID);
end;

procedure TfrmHardwareProductDEF.acSaveExecute(Sender: TObject);
begin
  if datProduct.State in [dsEdit, dsInsert] then datProduct.Post;
end;

procedure TfrmHardwareProductDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (datProduct.Active and (datProduct.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
  acCreateSKUs.Enabled :=
    (datProduct.Active and (datProduct.RecordCount > 0) and (datProduct.State in [dsBrowse]));
end;

procedure TfrmHardwareProductDEF.btnClearClick(Sender: TObject);
begin
  if not(datProduct.State in [dsEdit, dsinsert]) then datProduct.Edit;
  datProduct.FieldByName('Brochure').Clear;
end;

procedure TfrmHardwareProductDEF.btnDiscontinueProductClick(Sender: TObject);
var
  frmProductDiscontinue: TfrmProductDiscontinue;
begin
  frmProductDiscontinue := TfrmProductDiscontinue.Create(Self);
  try
    frmProductDiscontinue.ProductID := FProductID;
    frmProductDiscontinue.UserID := FUserID;
    frmProductDiscontinue.ShowModal;
  finally
    frmProductDiscontinue.Release;
  end;
  GetProduct(FProductID);
end;

procedure TfrmHardwareProductDEF.btnProductChoicesClick(Sender: TObject);
var
  frmProductChoices: TfrmProductChoices;
begin
  frmProductChoices := TfrmProductChoices.Create(Self);
  try
    frmProductChoices.ProductID := FProductID;
    frmProductChoices.UserID := FUserID;
    frmProductChoices.ShowModal;
  finally
    frmProductChoices.Release;
    GetFinishes(FProductID);
    GetChoices(FProductID);
  end;
end;

procedure TfrmHardwareProductDEF.cbVendorIDPropertiesChange(Sender: TObject);
begin
  FVendorID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmHardwareProductDEF.datProductAfterPost(DataSet: TDataSet);
begin
  FProductID := DataSet.FieldByName('ID').AsInteger;
  GetFinishes(FProductID);
  GetChoices(FProductID);
end;

procedure TfrmHardwareProductDEF.datProductBeforePost(DataSet: TDataSet);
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

procedure TfrmHardwareProductDEF.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfrmHardwareProductDEF.FormShow(Sender: TObject);
begin
  qryVendors.Close;
  qryVendors.Open();

  GetFinishes(FProductID);
  GetChoices(FProductID);
  GetProduct(FProductID);
  GetSKUs(FProductID);

  ToolBar1.SetFocus;

  tvSKUs.DataController.Filter.BeginUpdate;
  try
    tvSKUs.DataController.Filter.Root.Clear;
    tvSKUs.DataController.Filter.Root.AddItem(tvSKUsDiscontinuedDate, foLike, '', 'blank');
  finally
    tvSKUs.DataController.Filter.Active := True;
    tvSKUs.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmHardwareProductDEF.GetFinishes(const aProductID: integer);
begin
  qryProductFinishes.Close;
  qryProductFinishes.ParamByName('ProductID').AsInteger := aProductID;
  qryProductFinishes.Open();
end;

procedure TfrmHardwareProductDEF.GetProduct(const aProductID: integer);
begin
  datProduct.Close;
  datProduct.ParamByName('ProductID').AsInteger := aProductID;
  datProduct.Open();
end;

procedure TfrmHardwareProductDEF.GetChoices(const aProductID: integer);
begin
  qryProductChoices.Close;
  qryProductChoices.ParamByName('ProductID').AsInteger := aProductID;
  qryProductChoices.Open();
end;

procedure TfrmHardwareProductDEF.GetSKUs(const aProductID: integer);
begin
  qrySKUs.Close;
  qrySKUs.ParamByName('ProductID').AsInteger := aProductID;
  qrySKUs.Open();
end;

procedure TfrmHardwareProductDEF.tvFinishesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmHardwareProductDEF.tvSKUsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sProductID, sSKUID: String;
  frmSKUDEF : TfrmSKUDEF;
begin
  inherited;
  if tvSKUs.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvSKUs.Controller.SelectedRecords[0].RecordIndex;
  sProductID := VarToStr(tvSKUs.DataController.GetValue(iRecordID, tvSKUsProductID.Index));
  sSKUID := VarToStr(tvSKUs.DataController.GetValue(iRecordID, tvSKUsID.Index));

  frmSKUDEF := TfrmSKUDEF.Create(self);
  try
    frmSKUDEF.ProductID := StrToIntDef(sProductID,0);
    frmSKUDEF.SKUID := StrToIntDef(sSKUID,0);
    frmSKUDEF.UserID := FUserID;
    frmSKUDEF.ShowModal;
  finally
    frmSKUDEF.Release;
    GetSKUs(FProductID);
  end;
end;

end.
