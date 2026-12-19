unit ufrmProductTypes;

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
  TfrmProductTypes = class(TForm)
    pnlToolbar: TPanel;
    pnlProduct: TJvCaptionPanel;
    pnlTypes: TJvCaptionPanel;
    datProductType: TADODataSet;
    dsProductType: TDataSource;
    Label1: TLabel;
    edtPCTSKU: TcxDBTextEdit;
    Label2: TLabel;
    edtPCTProductDesc: TcxDBTextEdit;
    tvType: TcxGridDBTableView;
    lvType: TcxGridLevel;
    grdType: TcxGrid;
    tvTypeTypeID: TcxGridDBColumn;
    qryProductTypes: TADODataSet;
    dsProductTypes: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    cdsProductType: TClientDataSet;
    dspProductType: TDataSetProvider;
    qryProduct: TADODataSet;
    dsProduct: TDataSource;
    tvTypeProductID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure cdsProductTypeNewRecord(DataSet: TDataSet);
  private
    FProductID: integer;
    procedure SetProductID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write SetProductID;
  end;

var
  frmProductTypes: TfrmProductTypes;

implementation

{$R *.dfm}

uses udmProducts;

{ TfrmProductTypes }

procedure TfrmProductTypes.acCancelExecute(Sender: TObject);
begin
  if cdsProductType.State in [dsEdit, dsInsert] then cdsProductType.Post;
  if cdsProductType.ChangeCount > 0 then cdsProductType.CancelUpdates;
end;

procedure TfrmProductTypes.acSaveExecute(Sender: TObject);
begin
  if cdsProductType.State in [dsEdit, dsInsert] then cdsProductType.Post;
  if cdsProductType.ChangeCount > 0 then cdsProductType.ApplyUpdates(0);
end;

procedure TfrmProductTypes.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((cdsProductType.Active) and
        ((cdsProductType.ChangeCount > 0) or (cdsProductType.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
      ((cdsProductType.Active) and
        ((cdsProductType.ChangeCount > 0) or (cdsProductType.State in [dsEdit, dsInsert])));
end;

procedure TfrmProductTypes.cdsProductTypeNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmProductTypes.FormShow(Sender: TObject);
begin
  qryProductTypes.Close;
  qryProductTypes.Open;

  qryProduct.Close;
  qryProduct.Parameters.ParamByName('ProductID').Value := FProductID;
  qryProduct.Open;

  cdsProductType.Close;
  datProductType.Parameters.ParamByName('ProductID').Value := FProductID;
  cdsProductType.Open;
end;

procedure TfrmProductTypes.SetProductID(const Value: integer);
begin
  FProductID := Value;
end;

end.
