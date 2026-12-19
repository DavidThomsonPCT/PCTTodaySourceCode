unit ufrmSelectVendor;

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
  TfrmSelectVendor = class(TForm)
    pnlVendor: TJvCaptionPanel;
    Panel1: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    cxLabel1: TcxLabel;
    qryVendors: TFDQuery;
    dsVendors: TDataSource;
    datVendorFinishes: TFDQuery;
    dsVendorFinishes: TDataSource;
    cbVendorID: TcxDBLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure datVendorFinishesNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSelectVendor: TfrmSelectVendor;

implementation

{$R *.dfm}

uses udmTLProducts;

procedure TfrmSelectVendor.btnCancelClick(Sender: TObject);
begin
  datVendorFinishes.Cancel;
end;

procedure TfrmSelectVendor.btnOKClick(Sender: TObject);
begin
  if datVendorFinishes.State in [dsEdit, dsInsert] then datVendorFinishes.Post;
end;

procedure TfrmSelectVendor.datVendorFinishesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('FinishID').AsInteger := 0;
end;

procedure TfrmSelectVendor.FormShow(Sender: TObject);
begin
  qryVendors.Close;
  qryVendors.Open();

  datVendorFinishes.Close;
  datVendorFinishes.Open();
end;

end.
