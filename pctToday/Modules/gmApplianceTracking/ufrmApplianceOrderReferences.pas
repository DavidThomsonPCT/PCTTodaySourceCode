unit ufrmApplianceOrderReferences;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.DB, Data.Win.ADODB, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmApplianceOrderReferences = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    dsOrderRefs: TDataSource;
    tvRefs: TcxGridDBTableView;
    lvRefs: TcxGridLevel;
    grdRefs: TcxGrid;
    tvRefsJobID: TcxGridDBColumn;
    tvRefsPO_Num: TcxGridDBColumn;
    tvRefsOrderReference: TcxGridDBColumn;
    tvRefsAmount: TcxGridDBColumn;
    tvRefsPOType: TcxGridDBColumn;
    tvRefsApprovedBy: TcxGridDBColumn;
    tvRefsApprovedDate: TcxGridDBColumn;
    tvRefsCancelledBy: TcxGridDBColumn;
    tvRefsCancelledDate: TcxGridDBColumn;
    qryOrderRefs: TFDQuery;
    procedure FormShow(Sender: TObject);
  private
    FJobID: integer;
    procedure SetJobID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmApplianceOrderReferences: TfrmApplianceOrderReferences;

implementation

{$R *.dfm}

uses udmApplianceTracking;

{ TfrmApplianceOrderReferences }

procedure TfrmApplianceOrderReferences.FormShow(Sender: TObject);
begin
  qryOrderRefs.Close;
  qryOrderRefs.ParamByName('JobID').Value := FJobID;
  qryOrderRefs.Open;
end;

procedure TfrmApplianceOrderReferences.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

end.
