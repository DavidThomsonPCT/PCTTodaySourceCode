unit ufrmMTOScanAudit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxTextEdit, cxCurrencyEdit,
  cxCalendar, cxContainer, cxDBEdit, cxLabel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmMTOScanAudit = class(TForm)
    qryScans: TFDQuery;
    dsScans: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    tvScans: TcxGridDBTableView;
    lvScans: TcxGridLevel;
    grdScans: TcxGrid;
    tvScansLocationCode: TcxGridDBColumn;
    tvScansQty: TcxGridDBColumn;
    tvScansLoggedDate: TcxGridDBColumn;
    tvScansLoggedBy: TcxGridDBColumn;
    tvScansPutGetMove: TcxGridDBColumn;
    tvScansID: TcxGridDBColumn;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edtPartNum: TcxDBTextEdit;
    edtPartDescription: TcxDBTextEdit;
    edtQty: TcxDBCurrencyEdit;
    procedure FormShow(Sender: TObject);
  private
    FItemID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ItemID: integer read FItemID write FItemID;
  end;

var
  frmMTOScanAudit: TfrmMTOScanAudit;

implementation

{$R *.dfm}

uses udmMTO;

procedure TfrmMTOScanAudit.FormShow(Sender: TObject);
begin
  qryScans.Close;
  qryScans.ParamByName('ItemID').AsInteger := FItemID;
  qryScans.Open();
end;

end.
