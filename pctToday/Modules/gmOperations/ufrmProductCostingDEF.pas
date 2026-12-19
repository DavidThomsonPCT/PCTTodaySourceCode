unit ufrmProductCostingDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxCurrencyEdit, cxDBEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions, Vcl.ActnList,
  System.UITypes;

type
  TfrmProductCostingDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    qryPOInfo: TFDQuery;
    dsPOInfo: TDataSource;
    datCosting: TFDQuery;
    datCostingID: TFDAutoIncField;
    datCostingWOID: TIntegerField;
    datCostingOnSiteLaborCost: TCurrencyField;
    datCostingOnSiteMaterialCost: TCurrencyField;
    datCostingAdminCost: TCurrencyField;
    datCostingDeliveryCost: TCurrencyField;
    datCostingOffSiteLaborCost: TCurrencyField;
    datCostingOffSiteMaterial: TCurrencyField;
    datCostingMarkup: TCurrencyField;
    datCostingMargin: TFloatField;
    datCostingLoginBy: TWideStringField;
    datCostingLoginDate: TSQLTimeStampField;
    datCostingTotalCost: TCurrencyField;
    datCostingGrandTotalCost: TCurrencyField;
    datCostingMiscChargeTotal: TCurrencyField;
    datCostingcalcMargin: TFloatField;
    dsCosting: TDataSource;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    pnlProductLine: TPanel;
    pnlPOCost: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtPOLaborAmountSub: TcxDBCurrencyEdit;
    edtPOMaterialAmount: TcxDBCurrencyEdit;
    edtPOLaborAmountIn: TcxDBCurrencyEdit;
    edtPOTotalAmount: TcxDBCurrencyEdit;
    pnlProductCOst: TJvCaptionPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    edtOnSiteLaborCost: TcxDBCurrencyEdit;
    edtOnSiteMaterialCost: TcxDBCurrencyEdit;
    edtAdminCost: TcxDBCurrencyEdit;
    edtDeliveryCost: TcxDBCurrencyEdit;
    edtOffSiteLaborCost: TcxDBCurrencyEdit;
    edtTotalCost: TcxDBCurrencyEdit;
    edtOffSiteMaterial: TcxDBCurrencyEdit;
    JvCaptionPanel1: TJvCaptionPanel;
    Label10: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    edtMarkup: TcxDBCurrencyEdit;
    edtGrandTotalCost: TcxDBCurrencyEdit;
    edtMargin: TcxDBCurrencyEdit;
    edtMiscChargeTotal: TcxDBCurrencyEdit;
    lbPOIncluded: TLabel;
    qryWorkorder: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datCostingCalcFields(DataSet: TDataSet);
    procedure datCostingNewRecord(DataSet: TDataSet);
    procedure datCostingBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    FCabinets, FSolidSurface, FTile, FWood, FCarpet, FWindow, FAppliance, FDesign: boolean;
    FProductLineID: integer;
    FJobID: integer;
    FWOID: integer;
    FUserID: string;
    FUsePOAmount: boolean;
    procedure GetCostData(const aWOID: integer);
    procedure GetPOInfo(const aJobID, aWOID, aProductLineID: integer);
    procedure GetWOInfo(const aWOID: integer);
  public
    { Public declarations }
    property WOID: integer read FWOID write FWOID;
    property JobID: integer read FJobID write FJobID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmProductCostingDEF: TfrmProductCostingDEF;

implementation

{$R *.dfm}

uses udmOperations, ugasBinder;

{ TfrmProductCostingDEF }

procedure TfrmProductCostingDEF.acCancelExecute(Sender: TObject);
begin
  datCosting.Cancel;
  GetWOInfo(FWOID);
  GetPOInfo(FJobID, FWOID, FProductLineID);
  GetCostData(FWOID);
end;

procedure TfrmProductCostingDEF.acSaveExecute(Sender: TObject);
begin
  if datCosting.State in [dsEdit, dsInsert] then datCosting.Post;
  GetWOInfo(FWOID);
  GetPOInfo(FJobID, FWOID,  FProductLineID);
  GetCostData(FWOID);
end;

procedure TfrmProductCostingDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datCosting.Active and (datCosting.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductCostingDEF.datCostingBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('Margin').AsFloat := DataSet.FieldByName('calcMargin').AsFloat;
end;

procedure TfrmProductCostingDEF.datCostingCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('TotalCost').AsCurrency :=
    DataSet.FieldByName('OnSiteLaborCost').AsCurrency+
     DataSet.FieldByName('OnSiteMaterialCost').AsCurrency+
      DataSet.FieldByName('AdminCost').AsCurrency+
       DataSet.FieldByName('DeliveryCost').AsCurrency+
        DataSet.FieldByName('OffSiteLaborCost').AsCurrency+
         DataSet.FieldByName('OffSiteMaterial').AsCurrency;

  if FUsePOAmount then
  begin
    DataSet.FieldByName('GrandTotalCost').AsCurrency :=
      DataSet.FieldByName('TotalCost').AsCurrency+
       qryPOInfo.FieldByName('POTotalAmount').AsCurrency;
  end
  else
  begin
    DataSet.FieldByName('GrandTotalCost').AsCurrency :=
      DataSet.FieldByName('TotalCost').AsCurrency;
  end;

  DataSet.FieldByName('MiscChargeTotal').AsCurrency :=
    DataSet.FieldByName('GrandTotalCost').AsCurrency+
     DataSet.FieldByName('Markup').AsCurrency;

  if DataSet.FieldByName('Markup').AsCurrency+DataSet.FieldByName('GrandTotalCost').AsCurrency= 0 then
    DataSet.FieldByName('calcMargin').AsFloat := 0
  else
  begin
    DataSet.FieldByName('calcMargin').AsFloat :=
      (DataSet.FieldByName('Markup').AsCurrency /
       (DataSet.FieldByName('Markup').AsCurrency+DataSet.FieldByName('GrandTotalCost').AsCurrency)) * 100;
  end;
end;

procedure TfrmProductCostingDEF.datCostingNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('WOID').AsInteger := FWOID;
  DataSet.FieldByName('LoginBy').AsString := FUserID;
  DataSet.FieldByName('LoginDate').AsDateTime := Now;
end;

procedure TfrmProductCostingDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCosting.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datCosting.Post
    else
      datCosting.Cancel;
  end;
end;

procedure TfrmProductCostingDEF.FormShow(Sender: TObject);
begin
  FCabinets := FProductLineID = 1;
  FAppliance := FProductLineID = 2;
  FSolidSurface := FProductLineID = 3;
  FTile := FProductLineID = 5;
  FWood := FProductLineID = 6;
  FCarpet := FProductLineID = 7;
  FWindow := FProductLineID = 8;
  FDesign := FProductLineID = 9;

  if FCabinets then
  begin
    pnlProductLine.Caption := 'Cabinets';
    pnlProductLine.Color := gasBinder.styCabinets.Color;
  end
  else
  if FAppliance then
  begin
    pnlProductLine.Caption := 'Appliance';
    pnlProductLine.Color := gasBinder.styAppliance.Color;
  end
  else
  if FSolidSurface then
  begin
    pnlProductLine.Caption := 'Solid Surface';
    pnlProductLine.Color := gasBinder.stySolidSurface.Color;
  end
  else
  if FTile then
  begin
    pnlProductLine.Caption := 'Tile';
    pnlProductLine.Color := gasBinder.styTile.Color;
  end
  else
  if FWood then
  begin
    pnlProductLine.Caption := 'Wood';
    pnlProductLine.Color := gasBinder.styWood.Color;
  end
  else
  if FCarpet then
  begin
    pnlProductLine.Caption := 'Carpet';
    pnlProductLine.Color := gasBinder.styCarpet.Color;
  end
  else
  if FWindow then
  begin
    pnlProductLine.Caption := 'Window Covering';
    pnlProductLine.Color := gasBinder.styWindow.Color;
  end
  else
  if FDesign then
  begin
    pnlProductLine.Caption := 'Design Services';
    pnlProductLine.Color := gasBinder.styDesign.Color;
  end;
  GetWOInfo(FWOID);
  GetPOInfo(FJobID, FWOID, FProductLineID);
  GetCostData(FWOID);
  ToolBar1.SetFocus;
end;

procedure TfrmProductCostingDEF.GetCostData(const aWOID: integer);
begin
  datCosting.Close;
  datCosting.ParamByName('WOID').AsInteger := aWOID;
  datCosting.Open();
end;

procedure TfrmProductCostingDEF.GetPOInfo(const aJobID, aWOID,
  aProductLineID: integer);
begin
  qryPOInfo.Close;
  qryPOInfo.ParamByName('JobID').AsInteger := aJobID;
  qryPOInfo.ParamByName('WOID').AsInteger := aWOID;
  qryPOInfo.ParamByName('ProductLineID').AsInteger := aProductLineID;
  qryPOInfo.Open();
end;

procedure TfrmProductCostingDEF.GetWOInfo(const aWOID: integer);
begin
  FUsePOAmount := false;
  qryWorkOrder.Close;
  qryWorkOrder.ParamByName('WOID').AsInteger := aWOID;
  qryWorkOrder.Open;
  if qryWorkOrder.RecordCount = 1 then
    FUsePOAmount := qryWorkorder.FieldByName('TypeID').AsInteger = 3;
  qryWorkOrder.Close;

  if FUsePOAmount then
    lbPOIncluded.Caption := 'Total PO Cost included'
  else
    lbPOIncluded.Caption := 'Total PO Cost excluded';
end;

end.
