unit ufrmPurchaseOrderPayments;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxCurrencyEdit, cxCalendar, cxTextEdit;

type
  TfrmPurchaseOrderPayments = class(TForm)
    tvPayments: TcxGridDBTableView;
    lvPayments: TcxGridLevel;
    grdPayments: TcxGrid;
    dsPayments: TDataSource;
    qryPayments: TFDQuery;
    tvPaymentsSplitNumber: TcxGridDBColumn;
    tvPaymentsAmount: TcxGridDBColumn;
    tvPaymentsPaidDate: TcxGridDBColumn;
    tvPaymentsPaidBy: TcxGridDBColumn;
    tvPaymentsCancelledDate: TcxGridDBColumn;
    tvPaymentsCancelledBy: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvPaymentsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FPONum: integer;
    { Private declarations }
  public
    { Public declarations }
    property PONum: integer read FPONum write FPONum;
  end;

var
  frmPurchaseOrderPayments: TfrmPurchaseOrderPayments;

implementation

{$R *.dfm}

uses udmOperations;

procedure TfrmPurchaseOrderPayments.FormShow(Sender: TObject);
begin
  qryPayments.Close;
  qryPayments.ParamByName('PoNum').AsInteger := FPONum;
  qryPayments.Open;
end;

procedure TfrmPurchaseOrderPayments.tvPaymentsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
