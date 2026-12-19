unit ufrmPODetail;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit,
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
    procedure FormShow(Sender: TObject);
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

uses udmSolidSurfacePLReport;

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

end.
