unit ufrmProductManufacturers;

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
  Datasnap.DBClient, cxCurrencyEdit;

type
  TfrmProductManufacturers = class(TForm)
    pnlToolbar: TPanel;
    pnlProduct: TJvCaptionPanel;
    pnlManufacturers: TJvCaptionPanel;
    datProductManufacturer: TADODataSet;
    dsProductManufacturer: TDataSource;
    Label1: TLabel;
    edtPCTSKU: TcxDBTextEdit;
    Label2: TLabel;
    edtPCTProductDesc: TcxDBTextEdit;
    tvManufacturer: TcxGridDBTableView;
    lvManufacturer: TcxGridLevel;
    grdManufacturer: TcxGrid;
    tvManufacturerManufacturerID: TcxGridDBColumn;
    qryManufacturers: TADODataSet;
    dsManufacturers: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    cdsProductManufacturer: TClientDataSet;
    dspProductManufacturer: TDataSetProvider;
    tvManufacturerOrderOfPreference: TcxGridDBColumn;
    qryProduct: TADODataSet;
    dsProduct: TDataSource;
    tvManufacturerProductID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure cdsProductManufacturerNewRecord(DataSet: TDataSet);
  private
    FProductID: integer;
    procedure SetProductID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write SetProductID;
  end;

var
  frmProductManufacturers: TfrmProductManufacturers;

implementation

{$R *.dfm}

uses udmProducts;

{ TfrmProductManufacturers }

procedure TfrmProductManufacturers.acCancelExecute(Sender: TObject);
begin
  if cdsProductManufacturer.State in [dsEdit, dsInsert] then cdsProductManufacturer.Post;
  if cdsProductManufacturer.ChangeCount > 0 then cdsProductManufacturer.CancelUpdates;
end;

procedure TfrmProductManufacturers.acSaveExecute(Sender: TObject);
begin
  if cdsProductManufacturer.State in [dsEdit, dsInsert] then cdsProductManufacturer.Post;
  if cdsProductManufacturer.ChangeCount > 0 then cdsProductManufacturer.ApplyUpdates(0);
end;

procedure TfrmProductManufacturers.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((cdsProductManufacturer.Active) and
        ((cdsProductManufacturer.ChangeCount > 0) or (cdsProductManufacturer.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
      ((cdsProductManufacturer.Active) and
        ((cdsProductManufacturer.ChangeCount > 0) or (cdsProductManufacturer.State in [dsEdit, dsInsert])));
end;

procedure TfrmProductManufacturers.cdsProductManufacturerNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmProductManufacturers.FormShow(Sender: TObject);
begin
  qryManufacturers.Close;
  qryManufacturers.Open;

  qryProduct.Close;
  qryProduct.Parameters.ParamByName('ProductID').Value := FProductID;
  qryProduct.Open;

  cdsProductManufacturer.Close;
  datProductManufacturer.Parameters.ParamByName('ProductID').Value := FProductID;
  cdsProductManufacturer.Open;
end;

procedure TfrmProductManufacturers.SetProductID(const Value: integer);
begin
  FProductID := Value;
end;

end.
