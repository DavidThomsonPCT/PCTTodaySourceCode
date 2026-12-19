unit ufrmProductWorkOrderProcess;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxDBEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, Vcl.StdCtrls, cxCurrencyEdit, System.UITypes;

type
  TfrmProductWorkOrderProcess = class(TForm)
    pnlWOProcess: TJvCaptionPanel;
    pnlPunchlist: TJvCaptionPanel;
    pnlMiscCharge: TJvCaptionPanel;
    pnlWarranty: TJvCaptionPanel;
    pnlPreScheduled: TJvCaptionPanel;
    datWorkOrder: TADODataSet;
    dsWorkOrder: TDataSource;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlProductLine: TPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlJobInfo: TJvCaptionPanel;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    pnlPO: TJvCaptionPanel;
    qryWOPOs: TADODataSet;
    dsWOPOs: TDataSource;
    tvPOs: TcxGridDBTableView;
    lvPOs: TcxGridLevel;
    grdPOs: TcxGrid;
    Label8: TLabel;
    edtJobNum: TcxDBTextEdit;
    Label17: TLabel;
    edtPart: TcxDBTextEdit;
    Label11: TLabel;
    edtSalesInitials: TcxDBTextEdit;
    Label18: TLabel;
    edtPDSSalesRep: TcxDBTextEdit;
    Label5: TLabel;
    edtJobName: TcxDBTextEdit;
    Label6: TLabel;
    edtJobLocation: TcxDBTextEdit;
    Label7: TLabel;
    edtStage: TcxDBTextEdit;
    Label19: TLabel;
    edtStageAmount: TcxDBCurrencyEdit;
    Label21: TLabel;
    edtStageDate: TcxDBDateEdit;
    Label3: TLabel;
    edtContractor: TcxDBTextEdit;
    Label15: TLabel;
    edtOwner: TcxDBTextEdit;
    pnlComplete: TPanel;
    Label104: TLabel;
    cbProcessed: TCheckBox;
    edtProcessedDate: TcxDBDateEdit;
    Label1: TLabel;
    edtProcessedBy: TcxDBTextEdit;
    Label2: TLabel;
    Label4: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    edtAmount: TcxDBCurrencyEdit;
    edtMiscChargeSent: TcxDBDateEdit;
    edtPaidDate: TcxDBDateEdit;
    edtOrderedDate: TcxDBDateEdit;
    qryProductInfo: TADODataSet;
    dsProductInfo: TDataSource;
    tvPOsPO_Num: TcxGridDBColumn;
    tvPOsPONumMain: TcxGridDBColumn;
    tvPOsSplitNumber: TcxGridDBColumn;
    tvPOsSplitCount: TcxGridDBColumn;
    tvPOsPOType: TcxGridDBColumn;
    tvPOsVendor: TcxGridDBColumn;
    tvPOsAmount: TcxGridDBColumn;
    tvPOsDescription: TcxGridDBColumn;
    btnPO: TButton;
    datWorkOrderID: TAutoIncField;
    datWorkOrderJobID: TIntegerField;
    datWorkOrderProductID: TIntegerField;
    datWorkOrderProductLineID: TIntegerField;
    datWorkOrderTypeID: TIntegerField;
    datWorkOrderAssignedToID: TIntegerField;
    datWorkOrderDescription: TMemoField;
    datWorkOrderComments: TMemoField;
    datWorkOrderBillable: TStringField;
    datWorkOrderAmount: TBCDField;
    datWorkOrderLoginBy: TWideStringField;
    datWorkOrderLoginDate: TDateTimeField;
    datWorkOrderProcessedBy: TWideStringField;
    datWorkOrderProcessedDate: TDateTimeField;
    datWorkOrderReadyToScheduleBy: TWideStringField;
    datWorkOrderReadyToScheduleDate: TDateTimeField;
    datWorkOrderStartBy: TWideStringField;
    datWorkOrderStartDate: TDateTimeField;
    datWorkOrderCompleteBy: TWideStringField;
    datWorkOrderCompleteDate: TDateTimeField;
    datWorkOrderClosedBy: TWideStringField;
    datWorkOrderClosedDate: TDateTimeField;
    datWorkOrderStage: TStringField;
    datWorkOrderStageDate: TDateTimeField;
    datWorkOrderMiscChargeSent: TDateTimeField;
    datWorkOrderPaidDate: TDateTimeField;
    datWorkOrderOrderedDate: TDateTimeField;
    datWorkOrderCancelledBy: TWideStringField;
    datWorkOrderCancelledDate: TDateTimeField;
    datWorkOrderCancelledReasonID: TIntegerField;
    datWorkOrderCancelledReason: TMemoField;
    datWorkOrderLaborCost: TBCDField;
    datWorkOrderMaterialCost: TBCDField;
    datWorkOrderAdminCost: TBCDField;
    datWorkOrderTotalCost: TCurrencyField;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure cbProcessedClick(Sender: TObject);
    procedure btnPOClick(Sender: TObject);
    procedure datWorkOrderCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    FWOID, FJobID: integer;
    FUserID: String;
    FLoadingData: boolean;
    FProductLineID: integer;
    FCabinets, FSolidSurface, FTile, FWood, FCarpet, FWindow, FAppliance, FDesign: boolean;
    procedure GetWO(const aWOID: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetPOs(const aWOID: integer);
    procedure GetProductInfo(const aJobID, aProductLineID: integer);
  public
    { Public declarations }
    property WOID: integer read FWOID write FWOID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProductWorkOrderProcess: TfrmProductWorkOrderProcess;

implementation

{$R *.dfm}

uses udmProductLines, ugasBinder, ufrmProductPurchaseOrders;

procedure TfrmProductWorkOrderProcess.acCancelExecute(Sender: TObject);
begin
  datWorkOrder.Cancel;
end;

procedure TfrmProductWorkOrderProcess.acSaveExecute(Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;
end;

procedure TfrmProductWorkOrderProcess.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datWorkOrder.Active and (datWorkOrder.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductWorkOrderProcess.btnPOClick(Sender: TObject);
var
  frmProductPurchaseOrders : TfrmProductPurchaseOrders;
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;

  Screen.Cursor := crSQLWait;
  frmProductPurchaseOrders := TfrmProductPurchaseOrders.Create(self);
  try
    frmProductPurchaseOrders.JobID := FJobID;
    frmProductPurchaseOrders.WOID := FWOID;
    frmProductPurchaseOrders.ProductLineID := FProductLineID;
    frmProductPurchaseOrders.UserID := gasBinder.UserID;;
    frmProductPurchaseOrders.Operations := True;
    frmProductPurchaseOrders.ShowModal;
  finally
    frmProductPurchaseOrders.Release;
  end;

  GetWO(FWOID);
  GetProductInfo(FJobID, FProductLineID);
  Screen.Cursor := crDefault;
end;

procedure TfrmProductWorkOrderProcess.cbProcessedClick(Sender: TObject);
var
  dtToday, dtCompleteDate: string;
begin
  if FLoadingData then exit;

  if not(datWorkOrder.State in [dsEdit, dsInsert]) then datWorkOrder.Edit;
  if cbProcessed.Checked then
  begin
    datWorkOrder.FieldByName('ProcessedDate').AsDateTime := Now;
    datWorkOrder.FieldByName('ProcessedBy').AsString := FUserID;
    dtToday := FormatDateTime('yyyymmdd',Now);
    dtCompleteDate := FormatDateTime('yyyymmdd',datWorkOrder.FieldByName('ProcessedDate').AsDateTime);

    if dtCompleteDate > dtToday then
    begin
      MessageDlg('You cannot future date the Processed Date.', mtError, [mbOK], 0);
      Abort;
    end;

    if dtCompleteDate < dtToday then
    begin
      MessageDlg('You cannot back date the Processed Date.', mtError, [mbOK], 0);
      Abort;
    end;
  end
  else
  begin
    datWorkOrder.FieldByName('ProcessedDate').Clear;
    datWorkOrder.FieldByName('ProcessedBy').Clear;
  end;
end;

procedure TfrmProductWorkOrderProcess.datWorkOrderCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('TotalCost').AsCurrency :=
    DataSet.FieldByName('LaborCost').AsCurrency +
     DataSet.FieldByName('MaterialCost').AsCurrency +
      DataSet.FieldByName('AdminCost').AsCurrency;
end;

procedure TfrmProductWorkOrderProcess.FormShow(Sender: TObject);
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
    pnlJobInfo.CaptionColor := gasBinder.styCabinets.Color;
    pnlWOProcess.CaptionColor := gasBinder.styCabinets.Color;
  end
  else
  if FAppliance then
  begin
    pnlProductLine.Caption := 'Appliance';
    pnlProductLine.Color := gasBinder.styAppliance.Color;
    pnlJobInfo.CaptionColor := gasBinder.styAppliance.Color;
    pnlWOProcess.CaptionColor := gasBinder.styAppliance.Color;
  end
  else
  if FSolidSurface then
  begin
    pnlProductLine.Caption := 'Solid Surface';
    pnlProductLine.Color := gasBinder.stySolidSurface.Color;
    pnlJobInfo.CaptionColor := gasBinder.stySolidSurface.Color;
    pnlWOProcess.CaptionColor := gasBinder.stySolidSurface.Color;
  end
  else
  if FTile then
  begin
    pnlProductLine.Caption := 'Tile';
    pnlProductLine.Color := gasBinder.styTile.Color;
    pnlJobInfo.CaptionColor := gasBinder.styTile.Color;
    pnlWOProcess.CaptionColor := gasBinder.styTile.Color;
  end
  else
  if FWood then
  begin
    pnlProductLine.Caption := 'Wood';
    pnlProductLine.Color := gasBinder.styWood.Color;
    pnlJobInfo.CaptionColor := gasBinder.styWood.Color;
    pnlWOProcess.CaptionColor := gasBinder.styWood.Color;
  end
  else
  if FCarpet then
  begin
    pnlProductLine.Caption := 'Carpet';
    pnlProductLine.Color := gasBinder.styCarpet.Color;
    pnlJobInfo.CaptionColor := gasBinder.styCarpet.Color;
    pnlWOProcess.CaptionColor := gasBinder.styCarpet.Color;
  end
  else
  if FWindow then
  begin
    pnlProductLine.Caption := 'Window Covering';
    pnlProductLine.Color := gasBinder.styWindow.Color;
    pnlJobInfo.CaptionColor := gasBinder.styWindow.Color;
    pnlWOProcess.CaptionColor := gasBinder.styWindow.Color;
  end
  else
  if FDesign then
  begin
    pnlProductLine.Caption := 'Design Services';
    pnlProductLine.Color := gasBinder.styDesign.Color;
    pnlJobInfo.CaptionColor := gasBinder.styDesign.Color;
    pnlWOProcess.CaptionColor := gasBinder.styDesign.Color;
  end;

  GetWO(FWOID);
  GetProductInfo(FJobID, FProductLineID);

  Self.Height := 68 + pnlToolbar.Height + pnlJobInfo.Height +  pnlPO.Height;

  if pnlPreScheduled.Visible then Self.Height := Self.Height + pnlPreScheduled.Height;
  if pnlPunchlist.Visible then Self.Height := Self.Height + pnlPunchlist.Height;
  if pnlWarranty.Visible then Self.Height := Self.Height + pnlWarranty.Height;
  if pnlMiscCharge.Visible then Self.Height := Self.Height + pnlMiscCharge.Height;
end;

procedure TfrmProductWorkOrderProcess.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
end;

procedure TfrmProductWorkOrderProcess.GetPOs(const aWOID: integer);
begin
  qryWOPOs.Close;
  qryWOPOs.Parameters.ParamByName('WOID').Value := aWOID;
  qryWOPOs.Open;
end;

procedure TfrmProductWorkOrderProcess.GetProductInfo(const aJobID,
  aProductLineID: integer);
begin
  qryProductInfo.Close;
  qryProductInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryProductInfo.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryProductInfo.Open;
end;

procedure TfrmProductWorkOrderProcess.GetWO(const aWOID: integer);
begin
  FLoadingData := True;
  datWorkOrder.Close;
  datWorkOrder.Parameters.ParamByName('WOID').Value := aWOID;
  datWorkOrder.Open;

  cbProcessed.Checked := not(datWorkOrder.FieldByName('ProcessedDate').IsNull);
  FJobID := datWorkOrder.FieldByName('JobID').AsInteger;
  GetJobInfo(FJobID);
  GetPOs(FWOID);

  if datWorkOrder.FieldByName('TypeID').AsInteger = 1 then
  begin
    pnlComplete.Parent := pnlPreScheduled;
    pnlPreScheduled.Height := pnlMiscCharge.Height;
    pnlPreScheduled.Visible := True;
    pnlPunchlist.Visible := False;
    pnlMiscCharge.Visible := False;
    pnlWarranty.Visible := False;
  end
  else
  if datWorkOrder.FieldByName('TypeID').AsInteger = 2 then
  begin
    pnlComplete.Parent := pnlPunchlist;
    pnlPunchlist.Height := pnlMiscCharge.Height;
    pnlPreScheduled.Visible := False;
    pnlPunchlist.Visible := True;
    pnlMiscCharge.Visible := False;
    pnlWarranty.Visible := False;
  end
  else
  if datWorkOrder.FieldByName('TypeID').AsInteger = 3 then
  begin
    pnlComplete.Parent := pnlMiscCharge;
    pnlPunchlist.Visible := False;
    pnlMiscCharge.Visible := True;
    pnlWarranty.Visible := False;
  end
  else
  if datWorkOrder.FieldByName('TypeID').AsInteger = 4 then
  begin
    pnlComplete.Parent := pnlWarranty;
    pnlPreScheduled.Visible := False;
    pnlPunchlist.Visible := False;
    pnlMiscCharge.Visible := False;
    pnlWarranty.Visible := True
  end;

  FLoadingData := False;
end;

end.
