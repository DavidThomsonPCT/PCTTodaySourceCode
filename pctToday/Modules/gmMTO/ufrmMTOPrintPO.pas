unit ufrmMTOPrintPO;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls, dxmdaset, Vcl.StdCtrls,
  cxTextEdit, dxScrollbarAnnotations, dxUIAClasses;

type
  TfrmMTOPrintPO = class(TForm)
    mPOPrint: TdxMemData;
    mPOPrintPONum: TStringField;
    mPOPrintPrint: TBooleanField;
    dsPOPrint: TDataSource;
    Panel2: TPanel;
    tvPO: TcxGridDBTableView;
    lvPO: TcxGridLevel;
    grdPO: TcxGrid;
    tvPORecId: TcxGridDBColumn;
    tvPOPONum: TcxGridDBColumn;
    tvPOPrint: TcxGridDBColumn;
    Panel1: TPanel;
    Button1: TButton;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    FData: TdxMemData;
    { Public declarations }
    property Data: TdxMemData read FData write FData;
  end;

var
  frmMTOPrintPO: TfrmMTOPrintPO;

implementation

{$R *.dfm}

uses udmMTO;

procedure TfrmMTOPrintPO.FormShow(Sender: TObject);
begin
  dsPOPrint.DataSet := FData;
  FData.Open;
end;

end.
