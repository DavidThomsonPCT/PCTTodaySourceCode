unit ufrmLocationHistory;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, dxUIAClasses;

type
  TfrmLocationHistory = class(TForm)
    qryAudit: TFDQuery;
    dsAudit: TDataSource;
    qryLocations: TFDQuery;
    dsLocations: TDataSource;
    tvLocations: TcxGridDBTableView;
    lvLocations: TcxGridLevel;
    grdHistory: TcxGrid;
    lvAudit: TcxGridLevel;
    tvAudit: TcxGridDBTableView;
    tvLocationsLocationCode: TcxGridDBColumn;
    tvLocationsLocationQty: TcxGridDBColumn;
    tvLocationsItemID: TcxGridDBColumn;
    tvLocationsBarCode: TcxGridDBColumn;
    tvLocationsJobNumPart: TcxGridDBColumn;
    tvLocationsPartNum: TcxGridDBColumn;
    tvLocationsPartDescription: TcxGridDBColumn;
    tvLocationsOrderedQty: TcxGridDBColumn;
    tvLocationsUOM: TcxGridDBColumn;
    tvLocationsManuf: TcxGridDBColumn;
    tvLocationsRoomCabNo: TcxGridDBColumn;
    tvLocationsWONum: TcxGridDBColumn;
    tvLocationsMfg_Start: TcxGridDBColumn;
    tvLocationsShipped: TcxGridDBColumn;
    tvLocationsJob_Name: TcxGridDBColumn;
    tvLocationsCommitted_Delivery_Date: TcxGridDBColumn;
    tvAuditID: TcxGridDBColumn;
    tvAuditLocationCode: TcxGridDBColumn;
    tvAuditItemID: TcxGridDBColumn;
    tvAuditQty: TcxGridDBColumn;
    tvAuditLoggedDate: TcxGridDBColumn;
    tvAuditLoggedBy: TcxGridDBColumn;
    tvAuditComments: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmLocationHistory: TfrmLocationHistory;

implementation

{$R *.dfm}

uses udmMTOItemScan;

procedure TfrmLocationHistory.FormShow(Sender: TObject);
begin
  qryLocations.Close;
  qryLocations.Open();

  qryAudit.Close;
  qryAudit.Open();
end;

end.
