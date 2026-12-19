unit ufrmCPMaterialLaborCosts;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, cxCalendar,
  System.UITypes;

type
  TfrmCPMaterialLaborCosts = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlLookups: TJvCaptionPanel;
    tvLookups: TcxGridDBTableView;
    lvLookups: TcxGridLevel;
    grdLookups: TcxGrid;
    datLaborCosts: TFDQuery;
    dsLaborCosts: TDataSource;
    qryMaterials: TFDQuery;
    dsMaterials: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsMaterialTypeID: TcxGridDBColumn;
    tvLookupsBaseCost: TcxGridDBColumn;
    tvLookupsUpgradeCost: TcxGridDBColumn;
    tvLookupsWallCost: TcxGridDBColumn;
    tvLookupsLoggedBy: TcxGridDBColumn;
    tvLookupsLoggedDate: TcxGridDBColumn;
    qryCostExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datLaborCostsBeforePost(DataSet: TDataSet);
    function CostExists(const aMaterialTypeID: integer): boolean;
    procedure datLaborCostsNewRecord(DataSet: TDataSet);
    procedure tvLookupsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUSerID;
  end;

var
  frmCPMaterialLaborCosts: TfrmCPMaterialLaborCosts;

implementation

{$R *.dfm}

uses udmCPProducts;

procedure TfrmCPMaterialLaborCosts.acCancelExecute(Sender: TObject);
begin
  datLaborCosts.Cancel;
end;

procedure TfrmCPMaterialLaborCosts.acSaveExecute(Sender: TObject);
begin
  if datLaborCosts.State in [dsEdit, dsInsert] then datLaborCosts.Post;
end;

procedure TfrmCPMaterialLaborCosts.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datLaborCosts.Active) and (datLaborCosts.State in [dsEdit, dsInsert]));
  acCancel.Enabled :=acSave.Enabled;
end;

function TfrmCPMaterialLaborCosts.CostExists(
  const aMaterialTypeID: integer): boolean;
begin
  Result := False;
  qryCostExists.Close;
  qryCostExists.ParamByName('MaterialTypeID').AsInteger := aMaterialTypeID;
  qryCostExists.Open();
  Result:= (qryCostExists.RecordCount = 1) and (qryCostExists.FieldByName('LaborCost').AsInteger > 0);
  qryCostExists.Close;
end;

procedure TfrmCPMaterialLaborCosts.datLaborCostsBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) and
      (CostExists(DataSet.FieldByName('MaterialTypeID').AsInteger)) then
  begin
    MessageDlg('Labor Cost already exists for the this Material Type.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCPMaterialLaborCosts.datLaborCostsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmCPMaterialLaborCosts.FormShow(Sender: TObject);
begin
  qryMaterials.Close;
  qryMaterials.Open();

  datLaborCosts.Close;
  datLaborCosts.Open();
end;

procedure TfrmCPMaterialLaborCosts.tvLookupsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvLookupsLoggedBy) or (AItem = tvLookupsLoggedDate) then AAllow := False;
end;

end.
