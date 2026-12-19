unit ufrmTaskParts;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, ADODB, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmTaskPartsForm = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btnClose: TButton;
    qryTaskParts: TADODataSet;
    dsTaskParts: TDataSource;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvPart: TcxGridDBColumn;
    tvPartType: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    FLaborID: Integer;
    procedure SetLaborID(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    property LaborID: Integer read FLaborID write SetLaborID;
  end;

var
  frmTaskPartsForm: TfrmTaskPartsForm;

implementation

uses udmMfgQuantities;

{$R *.dfm}

{ TfrmTaskPartsForm }

procedure TfrmTaskPartsForm.FormShow(Sender: TObject);
begin
  qryTaskParts.Close;
  qryTaskParts.Parameters.ParamByName('LaborID').Value := FLaborID;
  qryTaskParts.Open;
end;

procedure TfrmTaskPartsForm.SetLaborID(const Value: Integer);
begin
  FLaborID := Value;
end;

end.
