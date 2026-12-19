unit ufrmFinalizedDetails;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, Data.Win.ADODB, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, dxUIAClasses;

type
  TfrmFinalizedDetails = class(TForm)
    pnlDetails: TJvCaptionPanel;
    tvDetails: TcxGridDBTableView;
    lvDetails: TcxGridLevel;
    grdDetails: TcxGrid;
    qryDetails: TADODataSet;
    dsDetails: TDataSource;
    tvDetailsJobID: TcxGridDBColumn;
    tvDetailsJobNum: TcxGridDBColumn;
    tvDetailsPart: TcxGridDBColumn;
    tvDetailsProductLineID: TcxGridDBColumn;
    tvDetailsFinalizedAmount: TcxGridDBColumn;
    tvDetailsDepositAmount: TcxGridDBColumn;
    tvDetailsDesignDepositAmount: TcxGridDBColumn;
    tvDetailsRemainingBalance: TcxGridDBColumn;
    tvDetailsProductLine: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    FJobNum: integer;
    FPart: string;
    { Private declarations }
  public
    { Public declarations }
    property JobNum: integer read FJobNum write FJobNum;
    property Part: string read FPart write FPart;
  end;

var
  frmFinalizedDetails: TfrmFinalizedDetails;

implementation

{$R *.dfm}

uses udmAccounting;

procedure TfrmFinalizedDetails.FormShow(Sender: TObject);
begin
  qryDetails.Close;
  qryDetails.Parameters.ParamByName('JobNum').Value := FJobNum;
  qryDetails.Parameters.ParamByName('Part').Value := FPart;
  qryDetails.Open;
end;

end.
