unit ufrmPODetail;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit, System.StrUtils,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Data.Win.ADODB;

type
  TfrmPODetail = class(TForm)
    qryPODetail: TADODataSet;
    dsPODetail: TDataSource;
    tvPODetail: TcxGridDBTableView;
    lvPODetail: TcxGridLevel;
    grdPODetail: TcxGrid;
    tvPODetailJobID: TcxGridDBColumn;
    tvPODetailPO_NUM: TcxGridDBColumn;
    tvPODetailJobNumPart: TcxGridDBColumn;
    tvPODetailDate_Issued: TcxGridDBColumn;
    tvPODetailShippedDate: TcxGridDBColumn;
    tvPODetailCostDate: TcxGridDBColumn;
    tvPODetailCostPeriod: TcxGridDBColumn;
    tvPODetailShippedPeriod: TcxGridDBColumn;
    tvPODetailAmount: TcxGridDBColumn;
    tvPODetailPOType: TcxGridDBColumn;
    tvPODetailAccruedPeriod: TcxGridDBColumn;
    tvPODetailProductLine: TcxGridDBColumn;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styAccountManager: TcxStyle;
    styAdmin: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styTile: TcxStyle;
    tvPODetailInstalledPeriod: TcxGridDBColumn;
    tvPODetailInstallCompleted: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvPODetailProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPODetailEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FJobID: Integer;
    procedure SetJobID(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: Integer read FJobID write SetJobID;
  end;

var
  frmPODetail: TfrmPODetail;

implementation

{$R *.dfm}

uses udmFloorPLReport;

{ TfrmPODetail }

procedure TfrmPODetail.FormShow(Sender: TObject);
begin
  qryPODetail.Close;
  qryPODetail.Parameters.ParamByName('JobID').Value := FJobID;
  qryPODetail.Open;
end;

procedure TfrmPODetail.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;

procedure TfrmPODetail.tvPODetailEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmPODetail.tvPODetailProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := styFloor;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := styWindow;
end;

end.
