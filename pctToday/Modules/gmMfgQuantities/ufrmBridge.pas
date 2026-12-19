unit ufrmBridge;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, ADODB, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, ComCtrls, JvExControls, JvGradient,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Vcl.AppEvnts;

type
  TfrmBridge = class(TForm)
    tvBridge: TcxGridDBTableView;
    lvBridge: TcxGridLevel;
    grdBridge: TcxGrid;
    qryBridge: TADODataSet;
    dsBridge: TDataSource;
    tvBridgePartsTasksID: TcxGridDBColumn;
    tvBridgePartID: TcxGridDBColumn;
    tvBridgeConstructionTypeID: TcxGridDBColumn;
    tvBridgeLaborID: TcxGridDBColumn;
    tvBridgeMultiplier: TcxGridDBColumn;
    tvBridgeConstructionType: TcxGridDBColumn;
    tvBridgePart: TcxGridDBColumn;
    tvBridgeSort_Dept: TcxGridDBColumn;
    tvBridgeDepartment: TcxGridDBColumn;
    tvBridgeWorkCell: TcxGridDBColumn;
    tvBridgeWorkstation: TcxGridDBColumn;
    tvBridgeTask_Type: TcxGridDBColumn;
    tvBridgePartsTasksActive: TcxGridDBColumn;
    tvBridgePartActive: TcxGridDBColumn;
    tvBridgeTaskActive: TcxGridDBColumn;
    tvBridgeCritical: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    FPartID: Integer;
    procedure SetPartID(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
  property PartID: Integer read FPartID write SetPartID;
  end;

var
  frmBridge: TfrmBridge;

implementation

uses udmPartsQtyDataEntry;

{$R *.dfm}

{ TPCTSecureForm1 }

procedure TfrmBridge.FormShow(Sender: TObject);
begin
  inherited;
  qryBridge.Close;
  qryBridge.Parameters.ParamByName('PartID').Value := FPartID;
  qryBridge.Open;
  Self.Caption := Self.Caption + ' PartID: '+IntToStr(FPartID);
end;

procedure TfrmBridge.SetPartID(const Value: Integer);
begin
  FPartID := Value;
end;

end.
