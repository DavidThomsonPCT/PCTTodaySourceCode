unit ufrmMTOLocationMoveEmpty;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, Vcl.StdCtrls,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxLabel,
  cxCheckBox, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxCurrencyEdit, cxCalendar, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxDBEdit;

type
  TForm1 = class(TForm)
    pnlLocationScan: TJvCaptionPanel;
    Label20: TLabel;
    edtLocationCode: TcxTextEdit;
    lblItemFound: TcxLabel;
    cbHistory: TcxCheckBox;
    qryScanHistory: TFDQuery;
    dsScanHistory: TDataSource;
    pnlHistory: TJvCaptionPanel;
    grdHistory: TcxGrid;
    tvHistory: TcxGridDBTableView;
    tvHistoryID: TcxGridDBColumn;
    tvHistoryMTOOrderID: TcxGridDBColumn;
    tvHistoryLocationCode: TcxGridDBColumn;
    tvHistoryPutScanDate: TcxGridDBColumn;
    tvHistoryPutScanBy: TcxGridDBColumn;
    tvHistoryPutScanQty: TcxGridDBColumn;
    tvHistoryGetScanDate: TcxGridDBColumn;
    tvHistoryGetScanBy: TcxGridDBColumn;
    tvHistoryGetScanQty: TcxGridDBColumn;
    tvHistoryComments: TcxGridDBColumn;
    lvHistory: TcxGridLevel;
    qryItemInfo: TFDQuery;
    dsItemInfo: TDataSource;
    qryItemLocationInfo: TFDQuery;
    dsItemLocationInfo: TDataSource;
    pnltemInfo: TJvCaptionPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    edtPartNum: TcxDBTextEdit;
    edtPartDescription: TcxDBTextEdit;
    edtQty: TcxDBTextEdit;
    edtUOM: TcxDBTextEdit;
    edtManuf: TcxDBTextEdit;
    edtWONum: TcxDBTextEdit;
    edtRoomCabNo: TcxDBTextEdit;
    edtQuantityReceiced: TcxDBTextEdit;
    pnlMultiLocation: TJvCaptionPanel;
    grdLocation: TcxGrid;
    tvLocation: TcxGridDBTableView;
    tvLocationID: TcxGridDBColumn;
    tvLocationOrderID: TcxGridDBColumn;
    tvLocationLocationCode: TcxGridDBColumn;
    tvLocationPutScanDate: TcxGridDBColumn;
    tvLocationPutScanBy: TcxGridDBColumn;
    tvLocationPutScanQty: TcxGridDBColumn;
    tvLocationLocationQty: TcxGridDBColumn;
    tvLocationComments: TcxGridDBColumn;
    lvLocation: TcxGridLevel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

end.
