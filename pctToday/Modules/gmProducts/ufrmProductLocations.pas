unit ufrmProductLocations;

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
  TfrmProductLocations = class(TForm)
    pnlToolbar: TPanel;
    pnlProduct: TJvCaptionPanel;
    pnlSuppliers: TJvCaptionPanel;
    datProductLocations: TADODataSet;
    dsProductLocations: TDataSource;
    Label1: TLabel;
    edtProductID: TcxDBTextEdit;
    Label2: TLabel;
    edtProductDesc: TcxDBTextEdit;
    tvVendor: TcxGridDBTableView;
    lvVendor: TcxGridLevel;
    grdVendor: TcxGrid;
    qryLocation: TADODataSet;
    dsLocation: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    cdsProductLocations: TClientDataSet;
    dspProductLocations: TDataSetProvider;
    qryProduct: TADODataSet;
    dsProduct: TDataSource;
    tvVendorProductID: TcxGridDBColumn;
    tvVendorProductLocationID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure cdsProductLocationsNewRecord(DataSet: TDataSet);
  private
    FProductID: integer;
    procedure SetProductID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write SetProductID;
  end;

var
  frmProductLocations: TfrmProductLocations;

implementation

{$R *.dfm}

uses udmProducts;

{ TfrmProductSuppliers }

procedure TfrmProductLocations.acCancelExecute(Sender: TObject);
begin
  if cdsProductLocations.State in [dsEdit, dsInsert] then cdsProductLocations.Post;
  if cdsProductLocations.ChangeCount > 0 then cdsProductLocations.CancelUpdates;
end;

procedure TfrmProductLocations.acSaveExecute(Sender: TObject);
begin
  if cdsProductLocations.State in [dsEdit, dsInsert] then cdsProductLocations.Post;
  if cdsProductLocations.ChangeCount > 0 then cdsProductLocations.ApplyUpdates(0);
end;

procedure TfrmProductLocations.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((cdsProductLocations.Active) and
        ((cdsProductLocations.ChangeCount > 0) or (cdsProductLocations.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
      ((cdsProductLocations.Active) and
        ((cdsProductLocations.ChangeCount > 0) or (cdsProductLocations.State in [dsEdit, dsInsert])));
end;

procedure TfrmProductLocations.cdsProductLocationsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmProductLocations.FormShow(Sender: TObject);
begin
  qryLocation.Close;
  qryLocation.Open;

  qryProduct.Close;
  qryProduct.Parameters.ParamByName('ProductID').Value := FProductID;
  qryProduct.Open;

  cdsProductLocations.Close;
  datProductLocations.Parameters.ParamByName('ProductID').Value := FProductID;
  cdsProductLocations.Open;
end;

procedure TfrmProductLocations.SetProductID(const Value: integer);
begin
  FProductID := Value;
end;

end.
