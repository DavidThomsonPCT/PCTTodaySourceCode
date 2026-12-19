unit ufrmVendorInstallCostDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxContainer,
  cxLabel, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxCurrencyEdit, cxDBEdit;

type
  TfrmVendorInstallCostDEF = class(TForm)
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
    qryVendors: TFDQuery;
    dsVendors: TDataSource;
    datInstallCost: TFDQuery;
    dsInstallCost: TDataSource;
    pnlVendorInstallCost: TJvCaptionPanel;
    cbVendorID: TcxDBLookupComboBox;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cbBrand: TcxDBLookupComboBox;
    cxLabel3: TcxLabel;
    cbType: TcxDBLookupComboBox;
    cxLabel4: TcxLabel;
    cbSize: TcxDBLookupComboBox;
    edtInstallCost: TcxDBCurrencyEdit;
    qryBrand: TFDQuery;
    dsBrand: TDataSource;
    cxLabel5: TcxLabel;
    qryType: TFDQuery;
    dsType: TDataSource;
    qrySize: TFDQuery;
    dsSize: TDataSource;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FVendorID: integer;
    FBrandID: integer;
    FTypeID: integer;
    FSize: real;
    { Private declarations }
  public
    { Public declarations }
    property VendorID: integer read FVendorID write FVendorID;
    property BrandID: integer read FBrandID write FBrandID;
    property TypeID: integer read FTypeID write FTypeID;
    property Size: real read FSize write FSize;
  end;

var
  frmVendorInstallCostDEF: TfrmVendorInstallCostDEF;

implementation

{$R *.dfm}

uses udmApplianceCatalog;

procedure TfrmVendorInstallCostDEF.acCancelExecute(Sender: TObject);
begin
  datInstallCost.Cancel;
end;

procedure TfrmVendorInstallCostDEF.acNewExecute(Sender: TObject);
begin
  if datInstallCost.State in [dsEdit, dsInsert] then datInstallCost.Post;
  datInstallCost.Insert;
end;

procedure TfrmVendorInstallCostDEF.acSaveExecute(Sender: TObject);
begin
  if datInstallCost.State in [dsEdit, dsInsert] then datInstallCost.Post;
end;

procedure TfrmVendorInstallCostDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datInstallCost.Active and (datInstallCost.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmVendorInstallCostDEF.FormShow(Sender: TObject);
begin
  qryVendors.Close;
  qryVendors.Open();
  qryBrand.Close;
  qryBrand.Open();
  qryType.Close;
  qryType.Open();
  qrySize.Close;
  qrySize.Open();

  datInstallCost.Close;
  datInstallCost.ParamByName('VendorID').AsInteger := FVendorID;
  datInstallCost.ParamByName('BrandID').AsInteger := FBrandID;
  datInstallCost.ParamByName('TypeID').AsInteger := FTypeID;
  datInstallCost.ParamByName('Size').AsFloat := FSize;
  datInstallCost.Open();
end;

end.
