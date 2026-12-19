unit ufrmScanHistory;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.StdCtrls, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxCurrencyEdit, cxCalendar, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxLabel;

type
  TfrmScanHistory = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    qryItemInfo: TFDQuery;
    qryHistory: TFDQuery;
    dsItemInfo: TDataSource;
    dsHistory: TDataSource;
    Label6: TLabel;
    edtPartNum: TcxDBTextEdit;
    edtPartDescription: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edtItemID: TcxDBTextEdit;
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
    procedure FormShow(Sender: TObject);
    procedure tvHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvHistoryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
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

uses udmMTOItemsToGet;

procedure TfrmScanHistory.FormShow(Sender: TObject);
begin
  qryItemInfo.Close;
  qryItemInfo.ParamByName('ItemID').Asinteger := FItemID;
  qryItemInfo.Open();

  qryHistory.Close;
  qryHistory.ParamByName('ItemID').Asinteger := FItemID;
  qryHistory.Open();
end;

procedure TfrmScanHistory.tvHistoryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmScanHistory.tvHistoryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
