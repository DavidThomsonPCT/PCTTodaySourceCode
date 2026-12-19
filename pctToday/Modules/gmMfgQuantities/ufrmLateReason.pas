unit ufrmLateReason;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxCurrencyEdit, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  ADODB, cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls,
  Menus, JvMenus, JvComponentBase, JvSystemPopup, ComCtrls, JvExControls,
  JvGradient, cxTextEdit, PCTExpandAll, PCTCollapseAll, ToolWin, PCTResetGrid,
  DBClient, Provider, cxCalendar, cxMemo, cxDropDownEdit, ActnList,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations;

type
  TfrmLateReason = class(TForm)
    pnlGrid: TPanel;
    datLateReason: TADODataSet;
    dsLateReason: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnResetGrid: TPCTResetGrid;
    PCTResetGrid2: TPCTResetGrid;
    ToolButton3: TToolButton;
    grdLateReason: TcxGrid;
    tvLateReason: TcxGridDBTableView;
    lvLateReason: TcxGridLevel;
    dspLateReason: TDataSetProvider;
    cdsLateReason: TClientDataSet;
    tvLateReasonJobID: TcxGridDBColumn;
    tvLateReasonTask_ID: TcxGridDBColumn;
    tvLateReasonTotalQty: TcxGridDBColumn;
    tvLateReasonRemainingQty: TcxGridDBColumn;
    tvLateReasonPercentComplete: TcxGridDBColumn;
    tvLateReasonGroup_Comments: TcxGridDBColumn;
    tvLateReasonSort_Dept: TcxGridDBColumn;
    tvLateReasonDepartment: TcxGridDBColumn;
    tvLateReasonTask_Type: TcxGridDBColumn;
    tvLateReasonJobNum: TcxGridDBColumn;
    tvLateReasonPart: TcxGridDBColumn;
    tvLateReasonMfg_Start: TcxGridDBColumn;
    tvLateReasonConstruction_Type: TcxGridDBColumn;
    tvLateReasonOrders: TcxGridDBColumn;
    tvLateReasonTaskTime: TcxGridDBColumn;
    tvLateReasonBaseline: TcxGridDBColumn;
    tvLateReasonActualBaseline: TcxGridDBColumn;
    tvLateReasonJobComments: TcxGridDBColumn;
    tvLateReasonLateReason: TcxGridDBColumn;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    tvLateReasonManufID: TcxGridDBColumn;
    qryLateReason: TADODataSet;
    tvLateReasonPreviousLateReason: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvLateReasonCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvLateReasonLateReasonPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tvLateReasonEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
    FDepartment: string;
    procedure SetDepartment(const Value: string);
    function GetPreviousLateReason(const aManufID: integer): String;
  public
    { Public declarations }
    property Department: string read FDepartment write SetDepartment;
  end;

var
  frmLateReason: TfrmLateReason;

implementation

uses uGridOperations, udmMfgQuantities;

{$R *.dfm}

procedure TfrmLateReason.acCancelExecute(Sender: TObject);
begin
  cdsLateReason.CancelUpdates;
end;

procedure TfrmLateReason.acSaveExecute(Sender: TObject);
begin
  if cdsLateReason.State in [dsEdit, dsInsert] then cdsLateReason.Post;
  if cdsLateReason.ChangeCount > 0 then cdsLateReason.ApplyUpdates(0);
  cdsLateReason.Refresh;
end;

procedure TfrmLateReason.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  if (cdsLateReason.Active)  then
  begin
    acCancel.Enabled :=
      ((cdsLateReason.ChangeCount > 0) or (cdsLateReason.State in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((cdsLateReason.ChangeCount > 0) or (cdsLateReason.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmLateReason.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  ToolBar1.SetFocus;
end;

procedure TfrmLateReason.FormShow(Sender: TObject);
begin
  if Length(Department) > 0 then
      Self.Caption := Self.Caption + ' - '+Department+' ' + ' Late Reasons';

  cdsLateReason.Close;
  cdsLateReason.Open;

  tvLateReason.DataController.Filter.BeginUpdate;
  try
    tvLateReason.DataController.Filter.Root.Clear;
    tvLateReason.DataController.Filter.Root.AddItem
          (tvLateReasonDepartment, foEqual, FDepartment, FDepartment);
  finally
    tvLateReason.DataController.Filter.Active := True;
    tvLateReason.DataController.Filter.EndUpdate;
  end;

  tvLateReason.DataController.Groups.FullExpand;
  tvLateReason.DataController.Groups.FullExpand;

  SaveGridToRegistry(tvLateReason);
  SaveGridToRegistry(tvLateReason);
end;

function TfrmLateReason.GetPreviousLateReason(const aManufID: integer): String;
begin
  Result  := '';
  qryLateReason.Close;
  qryLateReason.Parameters.ParamByName('ManufID').Value := aManufID;
  qryLateReason.Open;
  if qryLateReason.RecordCount = 1 then
    Result := qryLateReason.FieldByName('LateReason').AsString;
  qryLateReason.Close;
end;

procedure TfrmLateReason.SetDepartment(const Value: string);
begin
  FDepartment := Value;
end;

procedure TfrmLateReason.tvLateReasonCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLateReason.tvLateReasonEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvLateReasonLateReason) then AAllow := True;
end;

procedure TfrmLateReason.tvLateReasonLateReasonPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  sManufID, sSQL : String;
begin
  sManufID := tvLateReason.DataController.GetValue(tvLateReason.Controller.SelectedRecords[0].RecordIndex, tvLateReasonManufID.Index);

  if Length(Trim(DisplayValue)) > 0 then
  begin
    sSQL :=
      'DECLARE @MANUFID INT = '+sManufID+
      'DECLARE @LATEREASON VARCHAR(1000) = '+ QuotedStr(DisplayValue) +
      ' '+
      ';WITH tblLateReason AS ( '+
      '	SELECT MTQ.ManufID, LR.LateReason '+
      '	FROM Manuf_Task_Quantities MTQ '+
      '		LEFT OUTER JOIN _MfgLateReason LR ON LR.ManufID = MTQ.ManufID '+
      '	WHERE MTQ.ManufID = @MANUFID '+
      '	) '+
      ' '+
      'MERGE _MfgLateReason su '+
      'USING tblLateReason sa ON su.ManufID = sa.ManufID '+
      ' '+
      'WHEN MATCHED THEN '+
      '	UPDATE SET su.LateReason = @LATEREASON '+
      ' '+
      'WHEN NOT MATCHED BY TARGET THEN '+
      '	INSERT (ManufID, LateReason) VALUES (@MANUFID, @LATEREASON); ';

      dmMfgQuantities.ADOCommand1.CommandText := sSql;
      dmMfgQuantities.ADOCommand1.Execute;
  end;
end;

end.
