unit ufrmWOList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, Data.Win.ADODB, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, dxUIAClasses;

type
  TfrmWOList = class(TForm)
    tvWOList: TcxGridDBTableView;
    lvWOList: TcxGridLevel;
    grdWOList: TcxGrid;
    qryWOList: TADODataSet;
    dsWOList: TDataSource;
    tvWOListwoJobID: TcxGridDBColumn;
    tvWOListwonum: TcxGridDBColumn;
    tvWOListwodescription: TcxGridDBColumn;
    tvWOListwocomments: TcxGridDBColumn;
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
  frmWOList: TfrmWOList;

implementation

{$R *.dfm}

uses uDMWorkorder;

procedure TfrmWOList.FormShow(Sender: TObject);
begin
  qryWOList.Close;
  qryWOList.Parameters.ParamByName('JobID').Value := FJobID;
  qryWOList.Open;
end;

procedure TfrmWOList.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;

end.
