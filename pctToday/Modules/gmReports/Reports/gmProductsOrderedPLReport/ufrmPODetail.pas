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
    tvPODetailAmount: TcxGridDBColumn;
    tvPODetailPOType: TcxGridDBColumn;
    tvPODetailInstallCompleted: TcxGridDBColumn;
    tvPODetailAccruedPeriodShipped: TcxGridDBColumn;
    tvPODetailAccruedPeriodInstalled: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    FJobID: Integer;
    FProductLineID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: Integer read FJobID write FJobID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
  end;

var
  frmPODetail: TfrmPODetail;

implementation

{$R *.dfm}

uses udmProductsOrderedPLReport;

{ TfrmPODetail }

procedure TfrmPODetail.FormShow(Sender: TObject);
begin
  qryPODetail.Close;
  qryPODetail.Parameters.ParamByName('JobID').Value := FJobID;
  qryPODetail.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
  qryPODetail.Open;
end;

end.
