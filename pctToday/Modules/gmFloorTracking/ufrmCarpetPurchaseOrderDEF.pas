unit ufrmCarpetPurchaseOrderDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, cxMemo, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, dxCore,
  cxDateUtils, Data.DB, Data.Win.ADODB, cxCalendar, cxCurrencyEdit, dxmdaset,
  cxLabel, cxDBLabel, cxImageComboBox, cxCheckBox, System.UITypes;

type
  TControlProc = reference to procedure (const AControl: TControl);

type
  TfrmCarpetPurchaseOrderDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    pnlPOInfo: TJvCaptionPanel;
    Label7: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    qryVendors: TADODataSet;
    dsVendors: TDataSource;
    memPO: TdxMemData;
    memPOPONum: TIntegerField;
    memPOVendor: TStringField;
    memPOOrderReference: TStringField;
    memPOAmount: TCurrencyField;
    memPOCostDate: TDateTimeField;
    memPODescription: TStringField;
    memPOProductLine: TStringField;
    memPOJobID: TIntegerField;
    memPOInstallPO: TBooleanField;
    qryNextPONum: TADODataSet;
    edtPONum: TcxDBTextEdit;
    dsPO: TDataSource;
    edtVendor: TcxDBLookupComboBox;
    edtOrderRef: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    edtAmount: TcxDBCurrencyEdit;
    mDescription: TcxDBMemo;
    cmdInsert: TADOCommand;
    qryPO: TADODataSet;
    cmdUpdate: TADOCommand;
    edtInstallPO: TcxDBImageComboBox;
    Label4: TLabel;
    ToolButton1: TToolButton;
    btnCancelPO: TToolButton;
    pnlCancelPO: TJvCaptionPanel;
    Label3: TLabel;
    edtCancelReason: TcxDBMemo;
    datCancelPO: TADODataSet;
    dsCancelPO: TDataSource;
    Label5: TLabel;
    Label6: TLabel;
    edtCancelledDate: TcxDBDateEdit;
    edtCancelledBy: TcxDBTextEdit;
    pnlCostApproval: TJvCaptionPanel;
    Label16: TLabel;
    Label23: TLabel;
    edtApprovedDate: TcxDBDateEdit;
    edtApprovedBy: TcxDBTextEdit;
    pnlAccrualApproval: TJvCaptionPanel;
    Label8: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    edtShipDate: TcxDBDateEdit;
    edtAccrualDate: TcxDBDateEdit;
    edtCostBy: TcxDBTextEdit;
    dsPOInfo: TDataSource;
    GroupBox1: TGroupBox;
    Label20: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    edtCompleteBy: TcxDBTextEdit;
    edtCompleteDate: TcxDBDateEdit;
    edtComplete: TcxCheckBox;
    memPOCompleteBy: TStringField;
    memPOCompleteDate: TDateTimeField;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure lkVendorPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure memPONewRecord(DataSet: TDataSet);
    procedure edtVendorPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure qryPOAfterOpen(DataSet: TDataSet);
    procedure btnCancelPOClick(Sender: TObject);
    procedure datCancelPOBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCompleteClick(Sender: TObject);
  private
    { Private declarations }
    FCarpetID: integer;
    FJobID: integer;
    FPONum: integer;
    FUserID: String;
    FCheckComplete: boolean;
    procedure AddVendor(const aVendor: String);
    function GetNextPONumber(): integer;
    procedure InsertPO;
    procedure LoadPOInfo(const aPONum: integer);
    procedure SetCarpetID(const Value: integer);
    procedure SetJobID(const Value: integer);
    procedure SetPONum(const Value: integer);
    procedure UpdatePO;
    procedure SetUserID(const Value: String);
    procedure ModifyControl(const AControl: TControl;
      const ARef: TControlProc);
    function AllowComplete: boolean;
  public
    { Public declarations }
    property CarpetID: integer read FCarpetID write SetCarpetID;
    property JobID: integer read FJobID write SetJobID;
    property PONum: integer read FPONum write SetPONum;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmCarpetPurchaseOrderDEF: TfrmCarpetPurchaseOrderDEF;

implementation

{$R *.dfm}

uses udmFloorTracking;

procedure TfrmCarpetPurchaseOrderDEF.acCancelExecute(Sender: TObject);
begin
  datCancelPO.Cancel;
  memPO.Close;

  memPO.Close;
  memPO.Open;
  btnCancelPO.Enabled := FPONum > 0;

  if FPONum > 0 then
  begin
    LoadPOInfo(FPONum);
  end;

  qryVendors.Close;
  qryVendors.Open;
end;

procedure TfrmCarpetPurchaseOrderDEF.acSaveExecute(Sender: TObject);
begin
  if datCancelPO.State in [dsEdit, dsInsert] then datCancelPO.Post;

  if memPO.State in [dsEdit, dsInsert] then memPO.Post;

  if FPONum = 0 then
  begin
    InsertPO;
  end
  else
  begin
    UpdatePO;
  end;
  memPO.Close;
  Close;
end;

procedure TfrmCarpetPurchaseOrderDEF.AddVendor(const aVendor: String);
var
  cmd: TADOCommand;
begin
  try
    cmd := TADOCommand.Create(Self);
    cmd.Connection := dmFloorTracking.conMPCS;
    cmd.CommandText := '';
    cmd.CommandText :=
      'DECLARE @VENDORNAME VARCHAR(100) = '+QuotedStr(aVendor) + ' '+
      'DECLARE @FOUND INT '+
      ''+
      'SELECT @FOUND = COUNT(CompanyName) '+
      'FROM Vendor V '+
      '  INNER JOIN VendorProductLines VP ON VP.VendorID = V.VendorID AND VP.ProductLineID = 7 '+
      'WHERE CompanyName = @VENDORNAME '+
      ''+
      'IF @FOUND = 0 '+
      'BEGIN '+
      '  INSERT INTO Vendor(CompanyName) VALUES (@VENDORNAME) '+
      '  INSERT INTO VendorProductLines VALUES(@@IDENTITY, 7) '+
      'END';
    cmd.Execute;

  finally
    cmd.Free;
    qryVendors.Close;
    qryVendors.Open;
  end;
end;

procedure TfrmCarpetPurchaseOrderDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (memPO.Active and (memPO.State in [dsEdit, dsInsert])) or
      (datCancelPO.Active and (datCancelPO.State in [dsEdit, dsInsert]));

  acCancel.Enabled :=
    (memPO.Active and (memPO.State in [dsEdit, dsInsert])) or
      (datCancelPO.Active and (datCancelPO.State in [dsEdit, dsInsert]));
end;

function TfrmCarpetPurchaseOrderDEF.AllowComplete: boolean;
begin
  Result := True;
  if not(edtComplete.Checked) then exit;

  if Length(edtVendor.Text) = 0 then
  begin
    Result := False;
    MessageDlg('Please enter a Vendor.', mtError, [mbOK], 0);
    edtComplete.Checked := False;
    edtVendor.SetFocus;
    exit;
  end;

  if Length(edtOrderRef.Text) = 0 then
  begin
    Result := False;
    MessageDlg('Please enter an OrderRef, (Or "No Order Ref") if there are none.', mtError, [mbOK], 0);
    edtComplete.Checked := False;
    edtOrderRef.SetFocus;
    exit;
  end;

  if Length(edtInstallPO.Text) = 0 then
  begin
    Result := False;
    MessageDlg('Please Select a PO Type.', mtError, [mbOK], 0);
    edtComplete.Checked := False;
    edtInstallPO.SetFocus;
    exit;
  end;

  if edtAmount.Value = 0 then
  begin
    Result := False;
    MessageDlg('Please enter an Amount', mtError, [mbOK], 0);
    edtComplete.Checked := False;
    edtAmount.SetFocus;
    exit;
  end;
end;

procedure TfrmCarpetPurchaseOrderDEF.btnCancelPOClick(Sender: TObject);
begin
  if not(pnlCancelPO.Visible) then
  begin
    pnlCancelPO.Visible := True;
    pnlCancelPO.Height := 190;
    Self.ClientHeight := Self.ClientHeight + 190;
  end;

  datCancelPO.Close;
  datCancelPO.Parameters.ParamByName('PONum').Value := FPONum;
  datCancelPO.Open;
  if not(datCancelPO.State in [dsEdit, dsInsert]) then
  begin
    datCancelPO.Edit;
    datCancelPO.FieldByName('CancelledBy').AsString := FUserID;
    datCancelPO.FieldByName('CancelledDate').AsDateTime := Now;
  end;
end;

procedure TfrmCarpetPurchaseOrderDEF.datCancelPOBeforePost(
  DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('CancelledReason').AsString) = 0 then
  begin
    MessageDlg('Please enter a Cancelled Reason.', mtError, [mbOK], 0);
    Abort;
    edtCancelReason.SetFocus;
  end
  else
  begin
    datCancelPO.FieldByName('CancelledBy').AsString := FUserID;
    datCancelPO.FieldByName('CancelledDate').AsDateTime := Now;
  end;
end;

procedure TfrmCarpetPurchaseOrderDEF.edtCompleteClick(Sender: TObject);
begin
  if FCheckComplete and AllowComplete then
  begin
    if not(memPO.State in [dsEdit, dsInsert]) then memPO.Edit;

    if edtComplete.Checked then
    begin
      memPO.FieldByName('CompleteDate').AsDateTime := Now;
      memPO.FieldByName('CompleteBy').AsString := FUserID;
    end
    else
    begin
      memPO.FieldByName('CompleteDate').Clear;
      memPO.FieldByName('CompleteBy').Clear;
    end;
  end;
end;

procedure TfrmCarpetPurchaseOrderDEF.edtVendorPropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  if Length(Trim(AText)) > 0 then AddVendor(AText);
end;

procedure TfrmCarpetPurchaseOrderDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (memPO.State in [dsEdit, dsinsert]) or (datCancelPO.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datCancelPO.State in [dsEdit, dsInsert] then datCancelPO.Post;

      if memPO.State in [dsEdit, dsInsert] then memPO.Post;

      if FPONum = 0 then
      begin
        InsertPO;
      end
      else
      begin
        UpdatePO;
      end;
      memPO.Close;
    end;
  end;
end;

procedure TfrmCarpetPurchaseOrderDEF.FormShow(Sender: TObject);
begin
  FCheckComplete := False;
  Self.ClientHeight := pnlToolbar.Height + pnlPOInfo.Height;
  memPO.Close;
  memPO.Open;

  btnCancelPO.Enabled := FPONum > 0;

  if FPONum > 0 then
  begin
    LoadPOInfo(FPONum);
  end;

  qryVendors.Close;
  qryVendors.Open;
  FCheckComplete := True;
end;

function TfrmCarpetPurchaseOrderDEF.GetNextPONumber: integer;
begin
  Result := -1;
  qryNextPONum.Close;
  qryNextPONum.Open;
  if qryNextPONum.RecordCount = 1 then
    Result := qryNextPONum.Fields[0].AsInteger;
  qryNextPONum.Close;
end;

procedure TfrmCarpetPurchaseOrderDEF.InsertPO;
begin
  if memPO.Active then
  begin
    cmdInsert.Parameters.ParamByName('UserID').Value := FUserID;
    cmdInsert.Parameters.ParamByName('JobID').Value := memPO.FieldByName('JobID').AsInteger;
    cmdInsert.Parameters.ParamByName('Vendor').Value := memPO.FieldByName('Vendor').AsString;
    cmdInsert.Parameters.ParamByName('Description').Value := memPO.FieldByName('Description').AsString;
    cmdInsert.Parameters.ParamByName('ProductLine').Value := memPO.FieldByName('ProductLine').AsString;
    cmdInsert.Parameters.ParamByName('Amount').Value := memPO.FieldByName('Amount').AsCurrency;
    cmdInsert.Parameters.ParamByName('OrderRef').Value := memPO.FieldByName('OrderReference').AsString;
    if not(memPO.FieldByName('CostDate').IsNull) then
      cmdInsert.Parameters.ParamByName('CostDate').Value := memPO.FieldByName('CostDate').AsDateTime;
    cmdInsert.Parameters.ParamByName('InstallPO').Value := memPO.FieldByName('InstallPO').AsBoolean;
      cmdInsert.Parameters.ParamByName('CompleteBy').Value := memPO.FieldByName('CompleteBy').AsString;
    if not(memPO.FieldByName('CompleteDate').IsNull) then
      cmdInsert.Parameters.ParamByName('CompleteDate').Value := memPO.FieldByName('CompleteDate').AsDateTime;
  cmdInsert.Execute;
  end;
end;

procedure TfrmCarpetPurchaseOrderDEF.lkVendorPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  Label1.Caption := VarToStr(TcxLookupComboBox(Sender).EditValue);
end;

procedure TfrmCarpetPurchaseOrderDEF.LoadPOInfo(const aPONum: integer);
begin
  memPO.Close;
  memPO.Open;

  qryPO.Close;
  qryPO.Parameters.ParamByName('PONum').Value := aPONum;
  qryPO.Open;

  memPO.Insert;
  memPO.FieldByName('PONum').AsInteger := qryPO.FieldByName('PO_Num').AsInteger;
  memPO.FieldByName('JobID').AsInteger := qryPO.FieldByName('JobID').AsInteger;
  memPO.FieldByName('Vendor').AsString := qryPO.FieldByName('Vendor').AsString;
  memPO.FieldByName('Description').AsString := qryPO.FieldByName('Description').AsString;
  memPO.FieldByName('ProductLine').AsString := qryPO.FieldByName('ProductLine').AsString;
  memPO.FieldByName('Amount').AsCurrency := qryPO.FieldByName('Amount').AsCurrency;
  memPO.FieldByName('OrderReference').AsString := qryPO.FieldByName('OrderReference').AsString;
  if not(qryPO.FieldByName('CostDate').IsNull) then
    memPO.FieldByName('CostDate').AsDateTime := qryPO.FieldByName('CostDate').AsDateTime;
  memPO.FieldByName('InstallPO').AsBoolean := qryPO.FieldByName('InstallPO').AsBoolean;
  if not(qryPO.FieldByName('CompleteDate').IsNull) then
    memPO.FieldByName('CompleteDate').AsDateTime := qryPO.FieldByName('CompleteDate').AsDateTime;
  memPO.FieldByName('CompleteBy').AsString := qryPO.FieldByName('CompleteBy').AsString;
  memPO.Post;

  edtComplete.Checked := not(qryPO.FieldByName('CompleteDate').IsNull);
end;

procedure TfrmCarpetPurchaseOrderDEF.memPONewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PONum').AsInteger := GetNextPONumber();
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('ProductLine').AsString := 'Carpet';
end;

procedure TfrmCarpetPurchaseOrderDEF.ModifyControl(const AControl: TControl;
  const ARef: TControlProc);
var
  i : Integer;
begin
  if AControl=nil then Exit;
  if AControl is TWinControl then
  begin
    for i := 0 to TWinControl(AControl).ControlCount-1 do
      ModifyControl(TWinControl(AControl).Controls[i], ARef);
  end;
   ARef(AControl);
end;

procedure TfrmCarpetPurchaseOrderDEF.qryPOAfterOpen(DataSet: TDataSet);
begin
  pnlCostApproval.Visible := False;
  pnlAccrualApproval.Visible := False;

  ModifyControl(pnlPOInfo,
    procedure (const AControl: TControl)
    begin
      AControl.Enabled := True;
    end);

  ToolBar1.Enabled := True;

  ModifyControl(pnlCancelPO,
    procedure (const AControl: TControl)
    begin
      AControl.Enabled := True;
    end);

  if not(DataSet.FieldByName('CancelledDate').IsNull) then
  begin
    Self.ClientHeight := Self.ClientHeight + pnlCancelPO.Height;
    pnlCancelPO.Visible := True;

    ModifyControl(pnlCancelPO,
      procedure (const AControl: TControl)
      begin
        AControl.Enabled := False;
      end);

    ToolBar1.Enabled := False;

    ModifyControl(pnlPOInfo,
      procedure (const AControl: TControl)
      begin
        AControl.Enabled := False;
      end);

    datCancelPO.Close;
    datCancelPO.Parameters.ParamByName('PONum').Value := FPONum;
    datCancelPO.Open;
  end
  else
  begin
    if not(DataSet.FieldByName('ApprovedDate').IsNull) then
    begin
      Self.ClientHeight := Self.ClientHeight + pnlCostApproval.Height;
      pnlCostApproval.Visible := True;
      ToolBar1.Enabled := False;
      ModifyControl(pnlPOInfo,
        procedure (const AControl: TControl)
        begin
          AControl.Enabled := False;
        end);
    end;

    if not(DataSet.FieldByName('CostDate').IsNull) then
    begin
      pnlAccrualApproval.Height := 83;
      Self.ClientHeight := Self.ClientHeight + pnlAccrualApproval.Height;
      pnlAccrualApproval.Visible := True;
      ToolBar1.Enabled := False;
      ModifyControl(pnlPOInfo,
        procedure (const AControl: TControl)
        begin
          AControl.Enabled := False;
        end);
    end;
  end;
  edtPONum.Enabled := False;
end;

procedure TfrmCarpetPurchaseOrderDEF.SetCarpetID(const Value: integer);
begin
  FCarpetID := Value;
end;

procedure TfrmCarpetPurchaseOrderDEF.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmCarpetPurchaseOrderDEF.SetPONum(const Value: integer);
begin
  FPONum := Value;
end;

procedure TfrmCarpetPurchaseOrderDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmCarpetPurchaseOrderDEF.UpdatePO;
begin
  if memPO.Active then
  begin
    cmdUpdate.Parameters.ParamByName('PONum').Value := memPO.FieldByName('PONum').AsInteger;
    cmdUpdate.Parameters.ParamByName('Vendor').Value := memPO.FieldByName('Vendor').AsString;
    cmdUpdate.Parameters.ParamByName('OrderRef').Value := memPO.FieldByName('OrderReference').AsString;
    cmdUpdate.Parameters.ParamByName('Amount').Value := memPO.FieldByName('Amount').AsCurrency;
    cmdUpdate.Parameters.ParamByName('InstallPO').Value := memPO.FieldByName('InstallPO').AsBoolean;
    if not(memPO.FieldByName('CostDate').IsNull) then
      cmdUpdate.Parameters.ParamByName('CostDate').Value := memPO.FieldByName('CostDate').AsDateTime;
    cmdUpdate.Parameters.ParamByName('Description').Value := memPO.FieldByName('Description').AsString;
    cmdUpdate.Parameters.ParamByName('UserID').Value := FUserID;
    cmdUpdate.Parameters.ParamByName('CompleteBy').Value := memPO.FieldByName('CompleteBy').AsString;
    if not(memPO.FieldByName('CompleteDate').IsNull) then
      cmdUpdate.Parameters.ParamByName('CompleteDate').Value := memPO.FieldByName('CompleteDate').AsDateTime;
    cmdUpdate.Execute;
  end;
end;

end.
