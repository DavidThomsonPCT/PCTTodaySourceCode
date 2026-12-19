unit ufrmCloseRatio;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxTextEdit, cxCurrencyEdit;

type
  TfrmCloseRatio = class(TForm)
    tvCloseRatio: TcxGridDBTableView;
    lvCloseRatio: TcxGridLevel;
    grdCloseRation: TcxGrid;
    JvCaptionPanel1: TJvCaptionPanel;
    qryCloseRatio: TFDQuery;
    dsCloseRatio: TDataSource;
    tvCloseRatioSales_Initial: TcxGridDBColumn;
    tvCloseRatioTotal: TcxGridDBColumn;
    tvCloseRatioSold: TcxGridDBColumn;
    tvCloseRatioSoldPerc: TcxGridDBColumn;
    tvCloseRatioLost: TcxGridDBColumn;
    tvCloseRatioLostPrec: TcxGridDBColumn;
    tvCloseRatioNotAwarded: TcxGridDBColumn;
    tvCloseRatioNotAwardedPerc: TcxGridDBColumn;
    tvCloseRatioNeverbuilt: TcxGridDBColumn;
    tvCloseRatioNeverBuiltPerc: TcxGridDBColumn;
    procedure tvCloseRatioEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
  private
    FReportDate: TDateTime;
    { Private declarations }
  public
    { Public declarations }
    property ReportDate: TDateTime read FReportDate write FReportDate;
  end;

var
  frmCloseRatio: TfrmCloseRatio;

implementation

{$R *.dfm}

uses udmSalesKPI;

procedure TfrmCloseRatio.FormShow(Sender: TObject);
begin
  JvCaptionPanel1.Caption := StringReplace(JvCaptionPanel1.Caption,'mm/dd/yyyy',FormatDateTime('mm/dd/yyyy', FReportDate),[]);
  qryCloseRatio.Close;
  qryCloseRatio.ParamByName('ReportDate').AsDateTime := FReportDate;
  qryCloseRatio.Open();
end;

procedure TfrmCloseRatio.tvCloseRatioEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
