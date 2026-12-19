unit ufrmTaskList;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, ComCtrls, JvExControls, JvGradient,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Vcl.AppEvnts,
  udmMixedConstruction, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxScrollbarAnnotations, cxCurrencyEdit;

type
  TfrmTaskList = class(TForm)
    tvBridge: TcxGridDBTableView;
    lvBridge: TcxGridLevel;
    grdBridge: TcxGrid;
    dsTaskList: TDataSource;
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
    qryTaskList: TFDQuery;
    tvBridgeBaselineUnitsPerHour: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvBridgeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FPartID: Integer;
    FdmMixedConstruction: TdmMixedConstruction;
    { Private declarations }
  public
    { Public declarations }
    property PartID: Integer read FPartID write FPartID;
    property dmMixedConstruction: TdmMixedConstruction read FdmMixedConstruction write FdmMixedConstruction;
  end;

var
  frmTaskList: TfrmTaskList;

implementation

{$R *.dfm}

{ TPCTSecureForm1 }

procedure TfrmTaskList.FormShow(Sender: TObject);
begin
  inherited;
  qryTaskList.Close;
  qryTaskList.ParamByName('PartID').Asinteger := FPartID;
  qryTaskList.Open;
  Self.Caption := Self.Caption + ' PartID: '+IntToStr(FPartID);
end;

procedure TfrmTaskList.tvBridgeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
