unit ufrmProductVendors;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxDBEdit,
  Vcl.StdCtrls, Data.DB, Data.Win.ADODB, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.ExtCtrls, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxDBLookupComboBox, Vcl.ComCtrls,
  Vcl.ToolWin, System.Actions, Vcl.ActnList, Datasnap.Provider,
  Datasnap.DBClient, cxCurrencyEdit, cxCalendar;

type
  TfrmProductVendors = class(TForm)
    pnlToolbar: TPanel;
    pnlProduct: TJvCaptionPanel;
    pnlSuppliers: TJvCaptionPanel;
    datProductVendor: TADODataSet;
    dsProductVendor: TDataSource;
    Label1: TLabel;
    edtProductID: TcxDBTextEdit;
    Label2: TLabel;
    edtProductDesc: TcxDBTextEdit;
    tvVendor: TcxGridDBTableView;
    lvVendor: TcxGridLevel;
    grdVendor: TcxGrid;
    tvVendorVendorID: TcxGridDBColumn;
    qryVendors: TADODataSet;
    dsVendors: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    cdsProductVendor: TClientDataSet;
    dspProductVendor: TDataSetProvider;
    tvVendorOrderOfPreference: TcxGridDBColumn;
    qryProduct: TADODataSet;
    dsProduct: TDataSource;
    tvVendorProductID: TcxGridDBColumn;
    tvVendorCostEffectiveDate: TcxGridDBColumn;
    tvVendorVendorSKU: TcxGridDBColumn;
    tvVendorVendorDiscontinuedDate: TcxGridDBColumn;
    qryVendorGroup: TADODataSet;
    dsVendorGroup: TDataSource;
    tvVendorVendorGroupID: TcxGridDBColumn;
    ToolButton1: TToolButton;
    btnProductVendor: TToolButton;
    tvVendorID: TcxGridDBColumn;
    tvVendorSlabCost: TcxGridDBColumn;
    tvVendorSQFTCost: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure cdsProductVendorNewRecord(DataSet: TDataSet);
    procedure tvVendorVendorGroupIDPropertiesInitPopup(Sender: TObject);
    procedure tvVendorEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnProductVendorClick(Sender: TObject);
    procedure tvVendorDblClick(Sender: TObject);
  private
    FProductID: integer;
    procedure SetProductID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write SetProductID;
  end;

var
  frmProductVendors: TfrmProductVendors;

implementation

{$R *.dfm}

uses udmProducts, ufrmProductVendorsDEF;

{ TfrmProductSuppliers }

procedure TfrmProductVendors.acCancelExecute(Sender: TObject);
begin
  if cdsProductVendor.State in [dsEdit, dsInsert] then cdsProductVendor.Post;
  if cdsProductVendor.ChangeCount > 0 then cdsProductVendor.CancelUpdates;
end;

procedure TfrmProductVendors.acSaveExecute(Sender: TObject);
begin
  if cdsProductVendor.State in [dsEdit, dsInsert] then cdsProductVendor.Post;
  if cdsProductVendor.ChangeCount > 0 then cdsProductVendor.ApplyUpdates(0);
end;

procedure TfrmProductVendors.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((cdsProductVendor.Active) and
        ((cdsProductVendor.ChangeCount > 0) or (cdsProductVendor.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
      ((cdsProductVendor.Active) and
        ((cdsProductVendor.ChangeCount > 0) or (cdsProductVendor.State in [dsEdit, dsInsert])));
end;

procedure TfrmProductVendors.cdsProductVendorNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmProductVendors.FormShow(Sender: TObject);
begin
  qryVendors.Close;
  qryVendors.Open;

  qryVendorGroup.Close;
  qryVendorGroup.Open;

  qryProduct.Close;
  qryProduct.Parameters.ParamByName('ProductID').Value := FProductID;
  qryProduct.Open;

  cdsProductVendor.Close;
  datProductVendor.Parameters.ParamByName('ProductID').Value := FProductID;
  cdsProductVendor.Open;
end;

procedure TfrmProductVendors.SetProductID(const Value: integer);
begin
  FProductID := Value;
end;

procedure TfrmProductVendors.btnProductVendorClick(Sender: TObject);
var
  frmProductVendorsDEF: TfrmProductVendorsDEF;
begin
  Screen.Cursor := crHourGlass;
  frmProductVendorsDEF := TfrmProductVendorsDEF.Create(Self);
  try
    frmProductVendorsDEF.ProductID := FProductID;
    frmProductVendorsDEF.IsNew := True;
    frmProductVendorsDEF.ShowModal;
  finally
    frmProductVendorsDEF.Release;
    cdsProductVendor.Close;
    datProductVendor.Parameters.ParamByName('ProductID').Value := FProductID;
    cdsProductVendor.Open;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductVendors.tvVendorDblClick(Sender: TObject);
var
  frmProductVendorsDEF: TfrmProductVendorsDEF;
  iRecordID : integer;
  sProductVendorID: string;
begin
  iRecordID := tvVendor.Controller.SelectedRecords[0].RecordIndex;
  sProductVendorID := VarToStr(tvVendor.DataController.GetValue(iRecordID, tvVendorID.Index));

  Screen.Cursor := crHourGlass;
  frmProductVendorsDEF := TfrmProductVendorsDEF.Create(Self);
  try
    frmProductVendorsDEF.ProductID := FProductID;
    frmProductVendorsDEF.ShowModal;
  finally
    frmProductVendorsDEF.Release;
    cdsProductVendor.Close;
    datProductVendor.Parameters.ParamByName('ProductID').Value := FProductID;
    cdsProductVendor.Open;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductVendors.tvVendorEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProductVendors.tvVendorVendorGroupIDPropertiesInitPopup(
  Sender: TObject);
begin
  qryVendorGroup.Close;
  qryVendorGroup.Parameters.ParamByName('VendorID').Value := cdsProductVendor.FieldByName('VendorID').AsInteger;
  qryVendorGroup.Open;
end;

end.
