unit ufrmScanHistory;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxCalendar, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxDBEdit, cxLabel,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmScanHistory = class(TForm)
    qryHistory: TFDQuery;
    dsHistory: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    tvHistory: TcxGridDBTableView;
    lvHistory: TcxGridLevel;
    grdHistory: TcxGrid;
    tvHistoryID: TcxGridDBColumn;
    tvHistoryLocationCode: TcxGridDBColumn;
    tvHistoryItemID: TcxGridDBColumn;
    tvHistoryQty: TcxGridDBColumn;
    tvHistoryLoggedDate: TcxGridDBColumn;
    tvHistoryLoggedBy: TcxGridDBColumn;
    tvHistoryComments: TcxGridDBColumn;
    tvHistoryPutGetMove: TcxGridDBColumn;
    tvHistoryMaterialID: TcxGridDBColumn;
    tvHistoryScanType: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    FItemID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ItemID: integer read FItemID write FItemID;
  end;

var
  frmScanHistory: TfrmScanHistory;

implementation

{$R *.dfm}

uses udmEdgeBandingItemsToGet;

procedure TfrmScanHistory.FormShow(Sender: TObject);
begin
  qryHistory.Close;
  qryHistory.ParamByName('ItemID').AsInteger := FItemID;
  qryHistory.Open();
end;

end.
