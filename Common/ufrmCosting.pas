unit ufrmCosting;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, cxTextEdit,
  cxCurrencyEdit, cxDBEdit, cxControls, cxContainer, cxEdit, cxLabel, StdCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, DB, uGasBinder, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Data.Win.ADODB, System.UITypes,
  System.Actions, Vcl.ActnList, Vcl.AppEvnts;

type
  TfrmCosting = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    pnlMfg: TJvCaptionPanel;
    pnlSales: TJvCaptionPanel;
    pnlOS: TJvCaptionPanel;
    Panel1: TPanel;
    lblOldCost: TLabel;
    lblPreviousCost: TLabel;
    lblSlsAdminCost: TcxLabel;
    edSlsAdminCost: TcxDBCurrencyEdit;
    lblSlsMaterialCost: TcxLabel;
    edSlsMaterialCost: TcxDBCurrencyEdit;
    lblSlsSubTotal: TcxLabel;
    edSlsSubTotal: TcxDBCurrencyEdit;
    lblMfgAdminCost: TcxLabel;
    edMfgAdminCost: TcxDBCurrencyEdit;
    lblMfgMaterialCost: TcxLabel;
    edMfgMaterialCost: TcxDBCurrencyEdit;
    lblMfgShopLaborCost: TcxLabel;
    edMfgLaborCost: TcxDBCurrencyEdit;
    lblMfgFinishCost: TcxLabel;
    edMfgFinishCost: TcxDBCurrencyEdit;
    lblMfgSubTotal: TcxLabel;
    edMfgSubTotal: TcxDBCurrencyEdit;
    lblOSAdminCost: TcxLabel;
    edOSAdminCost: TcxDBCurrencyEdit;
    lblOSMaterialCost: TcxLabel;
    edOSMaterialCost: TcxDBCurrencyEdit;
    lblOSShopLaborCost: TcxLabel;
    edOSLaborCost: TcxDBCurrencyEdit;
    lblOSFinishCost: TcxLabel;
    edOSFinishCost: TcxDBCurrencyEdit;
    lblOSDeliveryCost: TcxLabel;
    edOSDeliveryCost: TcxDBCurrencyEdit;
    lblOSInstallCost: TcxLabel;
    edOSInstallCost: TcxDBCurrencyEdit;
    lblOSSubTotal: TcxLabel;
    edOSSubTotal: TcxDBCurrencyEdit;
    Panel2: TPanel;
    lblErrorTotal: TcxLabel;
    edErrorTotal: TcxDBCurrencyEdit;
    lblDollar: TLabel;
    btnCostPost: TToolButton;
    btnCostCancel: TToolButton;
    ToolButton1: TToolButton;
    btnUnlockCosting: TToolButton;
    qryCanEdit: TADODataSet;
    datErrorCosting: TADODataSet;
    dsErrorCosting: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    updErrorCost: TADOCommand;
    qryJobInfo: TADODataSet;
    procedure edSlsAdminCostExit(Sender: TObject);
    procedure edMfgAdminCostExit(Sender: TObject);
    procedure edOSAdminCostExit(Sender: TObject);
    procedure edSlsSubTotalEditing(Sender: TObject; var CanEdit: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnUnlockCostingClick(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datErrorCostingBeforePost(DataSet: TDataSet);
    procedure datErrorCostingNewRecord(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datErrorCostingAfterOpen(DataSet: TDataSet);
    procedure datErrorCostingAfterPost(DataSet: TDataSet);
  private
    FErrorID: integer;
    FJobNum: integer;
    FPart: String;
    FTotalCost: Currency;
    procedure SetErrorID(const Value: integer);
    function CanEdit(const aErrorID: integer): boolean;
    procedure GetCompanyError(const aErrorID: integer);
    procedure SetJobNum(const Value: integer);
    procedure SetPart(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ErrorID: integer read FErrorID write SetErrorID;
    property JobNum: integer read FJobNum write SetJobNum;
    property Part: String read FPart write SetPart;
    property TotalCost: Currency read FTotalCost write FTotalCost;
  end;

var
  frmCosting: TfrmCosting;

implementation

uses udmErrors;

{$R *.dfm}

procedure TfrmCosting.acCancelExecute(Sender: TObject);
begin
  inherited;
  datErrorCosting.Cancel;
end;

procedure TfrmCosting.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datErrorCosting.State in [dsEdit, dsInsert] then datErrorCosting.Post;

  updErrorCost.Parameters.ParamByName('ErrorID').Value := datErrorCosting.FieldByName('ErrorID').AsInteger;
  updErrorCost.Parameters.ParamByName('ErrorCost').Value := datErrorCosting.FieldByName('ErrorTotal').AsCurrency;
  updErrorCost.Execute;
end;

procedure TfrmCosting.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    datErrorCosting.Active and (datErrorCosting.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCosting.btnUnlockCostingClick(Sender: TObject);
begin
  inherited;

  edSlsAdminCost.Enabled      := True;
  edSlsMaterialCost.Enabled   := True;
  edMfgAdminCost.Enabled      := True;
  edMfgMaterialCost.Enabled   := True;
  edMfgLaborCost.Enabled      := True;
  edMfgFinishCost.Enabled     := True;
  edOSAdminCost.Enabled       := True;
  edOSMaterialCost.Enabled    := True;
  edOSLaborCost.Enabled       := True;
  edOSFinishCost.Enabled      := True;
  edOSDeliveryCost.Enabled    := True;
  edOSInstallCost.Enabled     := True;
end;

function TfrmCosting.CanEdit(const aErrorID: integer): boolean;
begin
  Result := False;
  qryCanEdit.Close;
  qryCanEdit.Parameters.ParamByName('ErrorID').Value := aErrorID;
  qryCanEdit.Open;
  Result := (qryCanEdit.RecordCount = 1) and not(qryCanEdit.FieldByName('IsComplete').AsBoolean);
  qryCanEdit.Close;
end;

procedure TfrmCosting.datErrorCostingAfterOpen(DataSet: TDataSet);
begin
  inherited;
  FTotalCost := datErrorCosting.FieldByName('ErrorTotal').AsCurrency;
end;

procedure TfrmCosting.datErrorCostingAfterPost(DataSet: TDataSet);
begin
  inherited;
  FTotalCost := datErrorCosting.FieldByName('ErrorTotal').AsCurrency;
end;

procedure TfrmCosting.datErrorCostingBeforePost(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('LastUpdateBy').AsString := gasBinder.UserID;
  DataSet.FieldByName('LastUpdate').AsDateTime := Now;

  DataSet.FieldByName('SlsSubTot').AsCurrency :=
    DataSet.FieldByName('SlsAdmin').AsCurrency +
      DataSet.FieldByName('SlsMaterials').AsCurrency;

  DataSet.FieldByName('MfgSubTot').AsCurrency :=
    DataSet.FieldByName('MfgAdmin').AsCurrency +
      DataSet.FieldByName('MfgMaterials').AsCurrency +
        DataSet.FieldByName('MfgLabor').AsCurrency +
          DataSet.FieldByName('MfgFinish').AsCurrency;

  DataSet.FieldByName('OSSubTot').AsCurrency :=
    DataSet.FieldByName('OSAdmin').AsCurrency +
      DataSet.FieldByName('OSMaterials').AsCurrency +
        DataSet.FieldByName('OSLabor').AsCurrency +
          DataSet.FieldByName('OSFinish').AsCurrency +
            DataSet.FieldByName('OSDelivery').AsCurrency +
              DataSet.FieldByName('OSInstall').AsCurrency;

  DataSet.FieldByName('ErrorTotal').AsCurrency :=
    DataSet.FieldByName('SlsSubTot').AsCurrency +
      DataSet.FieldByName('MfgSubTot').AsCurrency +
        DataSet.FieldByName('OSSubTot').AsCurrency
end;

procedure TfrmCosting.datErrorCostingNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('ErrorID').AsInteger := FErrorID;
  DataSet.FieldByName('Jobnum').AsString := IntToStr(FJobNum);
  DataSet.FieldByName('Part').AsString  := FPart;
end;

procedure TfrmCosting.edMfgAdminCostExit(Sender: TObject);
begin
  inherited;
  edMfgSubTotal.Value :=
    edMfgAdminCost.Value + edMfgMaterialCost.Value +
     edMfgLaborCost.Value + edMfgFinishCost.Value;

  edErrorTotal.Value  := edSlsSubTotal.Value + edMfgSubTotal.Value + edOSSubTotal.Value;
end;

procedure TfrmCosting.edOSAdminCostExit(Sender: TObject);
begin
  inherited;
  edOSSubTotal.Value :=
    edOSAdminCost.Value + edOSMaterialCost.Value +
     edOSLaborCost.Value  + edOSFinishCost.Value +
      edOSDeliveryCost.Value + edOSInstallCost.Value;

  edErrorTotal.Value  := edSlsSubTotal.Value + edMfgSubTotal.Value + edOSSubTotal.Value;
end;

procedure TfrmCosting.edSlsAdminCostExit(Sender: TObject);
begin
  inherited;
  edSlsSubTotal.Value := edSlsAdminCost.Value + edSlsMaterialCost.Value;
  edErrorTotal.Value  := edSlsSubTotal.Value  + edMfgSubTotal.Value + edOSSubTotal.Value;
end;

procedure TfrmCosting.edSlsSubTotalEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

procedure TfrmCosting.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datErrorCosting.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      acSaveExecute(Self)
    else
      acCancelExecute(Self);
  end;
end;

procedure TfrmCosting.FormCreate(Sender: TObject);
begin
  FormRev := '1.0d';
  inherited;
end;

procedure TfrmCosting.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  pnlSales.Caption := 'Sales (ErrorID:'+IntToStr(FErrorID)+')';
  //lock down all fields
  edSlsAdminCost.Enabled      := False;
  edSlsMaterialCost.Enabled   := False;
  edMfgAdminCost.Enabled      := False;
  edMfgMaterialCost.Enabled   := False;
  edMfgLaborCost.Enabled      := False;
  edMfgFinishCost.Enabled     := False;
  edOSAdminCost.Enabled       := False;
  edOSMaterialCost.Enabled    := False;
  edOSLaborCost.Enabled       := False;
  edOSFinishCost.Enabled      := False;
  edOSDeliveryCost.Enabled    := False;
  edOSInstallCost.Enabled     := False;

  GetCompanyError(FErrorID);

  if CanEdit(FErrorID) then
  begin
    lblPreviousCost.Caption := dmErrors.qryErrorDataEntry.FieldByName('ErrorCost').AsString;

  //SHOW Costing Button
    btnUnlockCosting.Visible := False;
    with dmErrors.qrySearchGB do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT AllowErrorCost FROM Users WHERE UserID = '''+gasBinder.UserID+''' ');
      Open;
      if FieldValues['AllowErrorCost'] = True then btnUnlockCosting.Visible := True;
    end;
  end
  else
  begin
    ToolBar1.Enabled := False;
    pnlSales.Enabled := False;
    pnlMfg.Enabled := False;
    pnlOS.Enabled := False;
    MessageDlg('This error has been completed.'+#13+#10+'The cost cannot be edited.', mtConfirmation, [mbOK], 0);
  end;
end;

procedure TfrmCosting.GetCompanyError(const aErrorID: integer);
begin
  datErrorCosting.Close;
  datErrorCosting.Parameters.ParamByName('ErrorID').Value := FErrorID;
  datErrorCosting.Open;
end;

procedure TfrmCosting.SetErrorID(const Value: integer);
begin
  FErrorID := Value;
end;

procedure TfrmCosting.SetJobNum(const Value: integer);
begin
  FJobNum := Value;
end;

procedure TfrmCosting.SetPart(const Value: String);
begin
  FPart := Value;
end;

end.
