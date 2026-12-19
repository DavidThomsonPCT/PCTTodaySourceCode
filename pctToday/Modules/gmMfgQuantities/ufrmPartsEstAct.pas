unit ufrmPartsEstAct;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxCurrencyEdit, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  ADODB, cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls,
  Menus, JvMenus, JvComponentBase, JvSystemPopup, ComCtrls, JvExControls,
  JvGradient, cxTextEdit, PCTExpandAll, PCTCollapseAll, ToolWin, PCTResetGrid,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmPartsEstAct = class(TPCTSecureForm)
    pnlGrid: TPanel;
    tvPartsEstAct: TcxGridDBTableView;
    lvPartsEstAct: TcxGridLevel;
    grdPartsEstAct: TcxGrid;
    qryPartsEstAct: TADODataSet;
    dsPartsEstAct: TDataSource;
    tvPartsEstActJobID: TcxGridDBColumn;
    tvPartsEstActPartID: TcxGridDBColumn;
    tvPartsEstActPart: TcxGridDBColumn;
    tvPartsEstActEstimate: TcxGridDBColumn;
    tvPartsEstActActual: TcxGridDBColumn;
    tvPartsEstActDifference: TcxGridDBColumn;
    tvPartsEstActFinishesID: TcxGridDBColumn;
    tvPartsEstActWoodType: TcxGridDBColumn;
    tvPartsEstActFinishType: TcxGridDBColumn;
    tvPartsEstActFinishColor: TcxGridDBColumn;
    tvPartsEstActPartType: TcxGridDBColumn;
    lvTasksEstAct: TcxGridLevel;
    tvTasksEstAct: TcxGridDBTableView;
    qryTasksEstAct: TADODataSet;
    dsTasksEstAct: TDataSource;
    tvTasksEstActPartsQtyID: TcxGridDBColumn;
    tvTasksEstActJobID: TcxGridDBColumn;
    tvTasksEstActPartID: TcxGridDBColumn;
    tvTasksEstActTotalPartQty: TcxGridDBColumn;
    tvTasksEstActFinishesID: TcxGridDBColumn;
    tvTasksEstActTask_ID: TcxGridDBColumn;
    tvTasksEstActActualQty: TcxGridDBColumn;
    tvTasksEstActEstimateQty: TcxGridDBColumn;
    tvTasksEstActSort_Dept: TcxGridDBColumn;
    tvTasksEstActBaseline_UnitsPerHour: TcxGridDBColumn;
    tvTasksEstActTask_Type: TcxGridDBColumn;
    tvTasksEstActEstimate_Mfg_Hours_Total: TcxGridDBColumn;
    tvTasksEstActActual_Mfg_Hours_Total: TcxGridDBColumn;
    tvTasksEstActPartType: TcxGridDBColumn;
    tvTasksEstActPart: TcxGridDBColumn;
    tvTasksEstActDifferenceQty: TcxGridDBColumn;
    tvTasksEstActMfgHoursDifference: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    tvPartsEstActComments: TcxGridDBColumn;
    btnResetGrid: TPCTResetGrid;
    PCTResetGrid2: TPCTResetGrid;
    ToolButton3: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure tvPartsEstActCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    FJobID: Integer;
    procedure SetJobID(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: Integer read FJobID write SetJobID;
  end;

var
  frmPartsEstAct: TfrmPartsEstAct;

implementation

uses udmPartsQtyDataEntry, uGridOperations;

{$R *.dfm}

procedure TfrmPartsEstAct.FormCreate(Sender: TObject);
begin
  FormRev := '1.0e';
  inherited;

end;

procedure TfrmPartsEstAct.FormShow(Sender: TObject);
begin
  inherited;

  grdPartsEstAct.ActiveLevel := lvTasksEstAct;

  qryPartsEstAct.Close;
  qryPartsEstAct.Parameters.ParamByName('JobID').Value := FJobID;
  qryPartsEstAct.Open;

  qryTasksEstAct.Close;
  qryTasksEstAct.Parameters.ParamByName('JobID').Value := FJobID;
  qryTasksEstAct.Open;

  tvPartsEstAct.DataController.Filter.BeginUpdate;
  try
    tvPartsEstAct.DataController.Filter.Root.Clear;
    tvPartsEstAct.DataController.Filter.Root.AddItem
          (tvPartsEstActDifference, foNotEqual, '0.0','0.0');
  finally
    tvPartsEstAct.DataController.Filter.Active := True;
    tvPartsEstAct.DataController.Filter.EndUpdate;
  end;

  tvTasksEstAct.DataController.Filter.BeginUpdate;
  try
    tvTasksEstAct.DataController.Filter.Root.Clear;
    tvTasksEstAct.DataController.Filter.Root.AddItem
          (tvTasksEstActMfgHoursDifference, foNotEqual, '0.0','0.0');
  finally
    tvTasksEstAct.DataController.Filter.Active := True;
    tvTasksEstAct.DataController.Filter.EndUpdate;
  end;

  tvPartsEstAct.DataController.Groups.FullExpand;
  tvTasksEstAct.DataController.Groups.FullExpand;

  SaveGridToRegistry(tvPartsEstAct);
  SaveGridToRegistry(tvTasksEstAct);
end;

procedure TfrmPartsEstAct.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;

procedure TfrmPartsEstAct.tvPartsEstActCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
