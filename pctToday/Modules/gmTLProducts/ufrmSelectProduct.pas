unit ufrmSelectProduct;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLabel, Vcl.StdCtrls, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.Grids, Vcl.DBGrids, JvExControls, JvLabel, JvDBControls,
  dxUIAClasses;

type
  TfrmSelectProduct = class(TForm)
    pnlProduct: TJvCaptionPanel;
    Panel1: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    cxLabel1: TcxLabel;
    qryProducts: TFDQuery;
    dsProducts: TDataSource;
    datProductFinishes: TFDQuery;
    dsProductFinishes: TDataSource;
    cbProductID: TcxDBLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure datProductFinishesNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSelectProduct: TfrmSelectProduct;

implementation

{$R *.dfm}

uses udmTLProducts;

procedure TfrmSelectProduct.btnCancelClick(Sender: TObject);
begin
  datProductFinishes.Cancel;
end;

procedure TfrmSelectProduct.btnOKClick(Sender: TObject);
begin
  if datProductFinishes.State in [dsEdit, dsInsert] then datProductFinishes.Post;
end;

procedure TfrmSelectProduct.datProductFinishesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('FinishID').AsInteger := 0;
end;

procedure TfrmSelectProduct.FormShow(Sender: TObject);
begin
  qryProducts.Close;
  qryProducts.Open();

  datProductFinishes.Close;
  datProductFinishes.Open();
end;

end.
