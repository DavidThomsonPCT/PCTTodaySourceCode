unit ufrmPurchaseOrderEDIT;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.Win.ADODB, Data.DB,
  System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, cxCheckBox,
  cxDropDownEdit, cxTextEdit, cxCurrencyEdit, cxDBEdit, cxMemo, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit, Vcl.StdCtrls, cxLabel,
  cxDBLabel, cxImageComboBox, cxCalendar, System.UITypes, System.TypInfo,
  System.Rtti, ShellAPI, System.StrUtils;

type
  TfrmPurchaseOrderEDIT = class(TForm)
    pnlPOInfo: TJvCaptionPanel;
    pnlJobInfo: TJvCaptionPanel;
    Label7: TLabel;
    Label10: TLabel;
    edtPONumber: TcxDBTextEdit;
    Label1: TLabel;
    edtJobNum: TcxTextEdit;
    Label2: TLabel;
    cbPart: TcxComboBox;
    Label3: TLabel;
    edtContractor: TcxDBTextEdit;
    Label4: TLabel;
    edtJobName: TcxDBTextEdit;
    Label5: TLabel;
    edtJobLocation: TcxDBTextEdit;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    datPurchaseOrder: TADODataSet;
    dsPurchaseOrder: TDataSource;
    qryJobNum: TADODataSet;
    qryPart: TADODataSet;
    qryJobID: TADODataSet;
    edtVendor: TcxDBLookupComboBox;
    Label6: TLabel;
    Label15: TLabel;
    edtPOType: TcxDBComboBox;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    pnlPaid: TJvCaptionPanel;
    Label21: TLabel;
    Label22: TLabel;
    edtDateIssued: TcxDBDateEdit;
    edtIssuedBy: TcxDBTextEdit;
    pnlProductInfo: TJvCaptionPanel;
    lbCommitted: TLabel;
    edtCommittedDeliveryDate: TcxDBDateEdit;
    lbShipped: TLabel;
    edtShipped: TcxDBDateEdit;
    dsProductInfo: TDataSource;
    qryProductInfo: TADODataSet;
    Label11: TLabel;
    edtOrderRef: TcxDBTextEdit;
    Label12: TLabel;
    edtAmount: TcxDBCurrencyEdit;
    Label14: TLabel;
    edtInstall: TcxDBImageComboBox;
    btnAdjustment: TButton;
    Label16: TLabel;
    edtPaidDate: TcxDBDateEdit;
    Label23: TLabel;
    edtPaidBy: TcxDBTextEdit;
    pnlAccrualApproval: TJvCaptionPanel;
    Label9: TLabel;
    edtAccrualDate: TcxDBDateEdit;
    Label13: TLabel;
    edtCostBy: TcxDBTextEdit;
    btnUseShippedDate: TButton;
    Label8: TLabel;
    edtDescription: TcxDBMemo;
    pnlCancelled: TJvCaptionPanel;
    edtCancelledBy: TcxDBTextEdit;
    edtCancelledDate: TcxDBDateEdit;
    edtCancelledReason: TcxDBMemo;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    btnJobFolderLink: TButton;
    qryProductLine: TADODataSet;
    dsProductLine: TDataSource;
    cbProductLineID: TcxDBLookupComboBox;
    pnlProductLine: TPanel;
    btnUseInstallDate: TButton;
    Label20: TLabel;
    edtInstallInspectedComplete: TcxDBDateEdit;
    Label24: TLabel;
    edtSplitNumber: TcxDBCurrencyEdit;
    edtPONumMain: TcxDBTextEdit;
    btnUsePaidDate: TButton;
    qryPaidDate: TADODataSet;
    Label25: TLabel;
    edDepartment: TcxDBTextEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtJobNumExit(Sender: TObject);
    procedure cbPartPropertiesCloseUp(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datPurchaseOrderBeforePost(DataSet: TDataSet);
    procedure cxDBLookupComboBox1PropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure btnAdminClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAdjustmentClick(Sender: TObject);
    procedure edtAccrualDatePropertiesCloseUp(Sender: TObject);
    procedure btnUseShippedDateClick(Sender: TObject);
    procedure qryProductInfoAfterOpen(DataSet: TDataSet);
    procedure edtCancelledDatePropertiesCloseUp(Sender: TObject);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure edtProductLineIDPropertiesChange(Sender: TObject);
    procedure btnUseInstallDateClick(Sender: TObject);
    procedure datPurchaseOrderAfterOpen(DataSet: TDataSet);
    procedure btnUsePaidDateClick(Sender: TObject);
    procedure edtPaidDatePropertiesCloseUp(Sender: TObject);
  private
    FPONum, FJobID: integer;
    FUserID: string;
    FProductLine: String;
    FProductLineID: integer;
    FCabinets, FSolidSurface, FTile, FWood, FCarpet, FWindow, FAppliance, FDesign: boolean;
    FMiscCharge: boolean;
    procedure AddVendor(const aVendorName: String);
    procedure DoTheJobNumThing(const aJobNum: String);
    procedure FillParts(const aJobNum: integer);
    function GetJobID(const aJobNum: integer; const aPart: String): integer;
    procedure GetJobInfo(const aJobID: integer);
    procedure GetPOInfo(const aPONum: integer);
    procedure GetProductInfo(const aJobID: integer; const aProductLine: String);
    procedure POLockdown(const aEnable: boolean);
    procedure JobLockdown(const aEnable: boolean);
    procedure ProductLockdown(const aEnable: boolean);
    procedure SetStyleDisabed;
    function GetProductLineID(const aProductLine: String): integer;
    { Private declarations }
  public
    { Public declarations }
    property PONum: integer read FPONum write FPONum;
    property UserID: string read FUserID write FUserID;
    property ProductLine: String read FProductLine write FProductLine;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property MiscCharge: boolean read FMiscCharge write FMiscCharge;
  end;

var
  frmPurchaseOrderEDIT: TfrmPurchaseOrderEDIT;

implementation

{$R *.dfm}

uses udmPurchaseOrders, ufrmPurchaseOrderADJ, ugasBinder;

{ TForm1 }

procedure TfrmPurchaseOrderEDIT.acCancelExecute(Sender: TObject);
begin
  if datPurchaseOrder.State in [dsEdit, dsInsert] then
  begin
    datPurchaseOrder.Cancel;
    if not(datPurchaseOrder.FieldByName('JobID').IsNull) then
    begin
      FJobID := datPurchaseOrder.FieldByName('JobID').AsInteger;
      GetJobInfo(FJobID);
    end
    else
    begin
      edtJobNum.Clear;
      cbPart.Properties.Items.Clear;
      cbPart.Enabled := False;
      qryJobInfo.Close;
    end;
  end;
end;

procedure TfrmPurchaseOrderEDIT.acSaveExecute(Sender: TObject);
begin
  if datPurchaseOrder.State in [dsEdit, dsInsert] then datPurchaseOrder.Post;
end;

procedure TfrmPurchaseOrderEDIT.AddVendor(const aVendorName: String);
var
  cmd: TADOCommand;
begin
  try
    cmd := TADOCommand.Create(Self);
    cmd.Connection := dmPurchaseOrders.conMPCS;
    cmd.CommandText := 'INSERT INTO _MTO_Vendor (Name) VALUES (' +
      QuotedStr(aVendorName) + ')';
    cmd.Execute;

    cmd.CommandText := '';
    cmd.CommandText := 'WITH vendors AS ' + '	(SELECT  DISTINCT ' +
      '		Dist AS VendorName ' + 'FROM MTO_Orders MO ' +
      '		INNER JOIN MTO M ON M.ID = MO.MTO_ID ' +
      'WHERE MO.Parts_CancelledDate IS NULL ' +
      '		AND M.MTO_Cancelled_Date IS NULL ' +
      '		AND ISNULL(M.No_Orders,0) = 0 ' + '		AND Dist IS NOT NULL ' +
      '		AND LEN(Dist) <> 0 ' +
      '		AND (SELECT VendorNo FROM _MTO_Sage_Vendor WHERE VendorName = Dist) IS NULL '
      + '	) ' + ' ' + 'MERGE _MTO_Vendor su ' +
      'USING vendors sa ON su.[Name] = sa.VendorName ' +
      'WHEN NOT MATCHED BY TARGET THEN ' + '	INSERT ([Name]) ' +
      '	VALUES (sa.VendorName); ';
    cmd.Execute;
  finally
    cmd.Free;
    dmPurchaseOrders.qrySageMTOVendors.Close;
    dmPurchaseOrders.qrySageMTOVendors.Open;
  end;
end;

procedure TfrmPurchaseOrderEDIT.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datPurchaseOrder.Active and (datPurchaseOrder.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPurchaseOrderEDIT.btnAdminClick(Sender: TObject);
begin
  POLockdown(btnAdmin.Down);
  JobLockdown(btnAdmin.Down);
  ProductLockdown(btnAdmin.Down);
end;

procedure TfrmPurchaseOrderEDIT.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmPurchaseOrderEDIT.btnUseInstallDateClick(Sender: TObject);
begin
  if not(datPurchaseOrder.State in [dsEdit, dsInsert]) then
  begin
    datPurchaseOrder.Edit;
  end;

  if not(qryProductInfo.FieldByName('InstallInspected_Complete').IsNull) then
  begin
    datPurchaseOrder.FieldByName('CostDate').AsDateTime :=
        qryProductInfo.FieldByName('InstallInspected_Complete').AsDateTime;
    datPurchaseOrder.FieldByName('CostBy').AsString := FUserID;
  end
  else
  begin
    MessageDlg('No Install Complete Date.', mtError, [mbOK], 0);
  end;
end;

procedure TfrmPurchaseOrderEDIT.btnUsePaidDateClick(Sender: TObject);
begin
  if not(datPurchaseOrder.State in [dsEdit, dsInsert]) then
  begin
    datPurchaseOrder.Edit;
  end;

  qryPaidDate.Close;
  qryPaidDate.Parameters.ParamByName('JobID').Value := FJobID;
  qryPaidDate.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
  qryPaidDate.Open;

  if (qryPaidDate.RecordCount = 1) and (not(qryPaidDate.FieldByName('PaidDate').IsNull)) then
  begin
    datPurchaseOrder.FieldByName('CostDate').AsDateTime :=
        qryProductInfo.FieldByName('PaidDate').AsDateTime;
    datPurchaseOrder.FieldByName('CostBy').AsString := FUserID;
  end
  else
  begin
    MessageDlg('No Paid Date.', mtError, [mbOK], 0);
  end;
  qryPaidDate.Close;
end;

procedure TfrmPurchaseOrderEDIT.btnUseShippedDateClick(Sender: TObject);
begin
  if not(datPurchaseOrder.State in [dsEdit, dsInsert]) then
  begin
    datPurchaseOrder.Edit;
  end;
  if not(qryProductInfo.FieldByName('DeliveryInstall_Complete').IsNull) then
  begin
    datPurchaseOrder.FieldByName('CostDate').AsDateTime :=
        qryProductInfo.FieldByName('DeliveryInstall_Complete').AsDateTime;
    datPurchaseOrder.FieldByName('CostBy').AsString := FUserID;
  end
  else
  begin
    MessageDlg('No Shipped Date.', mtError, [mbOK], 0);
  end;
end;

procedure TfrmPurchaseOrderEDIT.btnAdjustmentClick(Sender: TObject);
var
  frmPurchaseOrderAdj: TfrmPurchaseOrderAdj;
begin
  frmPurchaseOrderAdj := TfrmPurchaseOrderAdj.Create(self);
  try
    frmPurchaseOrderAdj.JobID := FJobID;
    frmPurchaseOrderAdj.PONum := FPONum;
    frmPurchaseOrderAdj.UserID := FUserID;
    frmPurchaseOrderAdj.AdjustmentPONum := -1;
    frmPurchaseOrderAdj.ShowModal;
  finally
    frmPurchaseOrderAdj.Release;
    GetPOInfo(FPONum);
  end;
end;

procedure TfrmPurchaseOrderEDIT.cbPartPropertiesCloseUp(Sender: TObject);
begin
  FJobID := GetJobID(StrToIntDef(edtJobNum.Text,0), cbPart.Text);

  GetJobInfo(FJobID);
  if FJobID <> 0 then
  begin
    if not(datPurchaseOrder.State in [dsEdit]) then datPurchaseOrder.Edit;
  end;
end;

procedure TfrmPurchaseOrderEDIT.cxDBLookupComboBox1PropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
//  if Length(Trim(AText)) > 0 then AddVendor(AText);
end;

procedure TfrmPurchaseOrderEDIT.datPurchaseOrderAfterOpen(DataSet: TDataSet);
begin
  if DataSet.FieldByName('SplitNumber').IsNull then
  begin
    edtPONumber.Visible := True;
    edtPONumMain.Visible := False;
    edtSplitNumber.Visible := False;
  end
  else
  begin
    edtPONumber.Visible := False;
    edtPONumMain.Visible := True;
    edtSplitNumber.Visible := True;
  end;
end;

procedure TfrmPurchaseOrderEDIT.datPurchaseOrderBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  if (DataSet.FieldByName('ProductLine').AsString = 'Appliance') or
        (DataSet.FieldByName('ProductLine').AsString = 'Solid Surface') then
  begin
    if DataSet.FieldByName('JobID').AsInteger = 0 then
    begin
      MessageDlg('Please enter a valid Job Number', mtError, [mbOK], 0);
      edtJobNum.SetFocus;
      Abort;
    end;
  end;

  if Length(edtCancelledDate.Text) = 0 then DataSet.FieldByName('CancelledDate').Clear;
  DataSet.FieldByName('ProductLine').Value := FProductLine;
  DataSet.FieldByName('ProductLineID').Value := FProductLineID;
end;

procedure TfrmPurchaseOrderEDIT.DoTheJobNumThing(const aJobNum: String);
begin
  if Length(aJobNum) = 0 then
  begin
    FJobID := 0;
    cbPart.Properties.Items.Clear;
    cbPart.Text := '';
    qryJobInfo.Close;
    if not(datPurchaseOrder.State in [dsEdit, dsInsert]) then datPurchaseOrder.Edit;
    datPurchaseOrder.FieldByName('JobID').AsInteger := FJobID;
  end
  else
  begin
    qryJobNum.Close;
    qryJobNum.Parameters.ParamByName('JobNum').Value := StrToIntDef(edtJobNum.Text,0);
    qryJobNum.Open;

    if qryJobNum.RecordCount = 0 then
    begin
      MessageDlg('Job Number doesn''t exist.', mtWarning, [mbOK], 0);
      edtJobNum.SetFocus;
    end
    else
    begin
      FillParts(StrToIntDef(aJobNum,0));
    end;
  end;
end;

procedure TfrmPurchaseOrderEDIT.edtAccrualDatePropertiesCloseUp(
  Sender: TObject);
var
  sDate: String;
begin
  sDate := DateToStr(edtAccrualDate.Date);
  if not(datPurchaseOrder.State in [dsEdit]) then datPurchaseOrder.Edit;
  if sDate <> '0/0/0000' then
    datPurchaseOrder.FieldByName('CostBy').AsString := FUserID
  else
    datPurchaseOrder.FieldByName('CostBy').Clear;
end;

procedure TfrmPurchaseOrderEDIT.edtCancelledDatePropertiesCloseUp(
  Sender: TObject);
var
  sDate: String;
begin
  sDate := DateToStr(edtCancelledDate.Date);
  if not(datPurchaseOrder.State in [dsEdit]) then datPurchaseOrder.Edit;
  if sDate <> '0/0/0000' then
    datPurchaseOrder.FieldByName('CancelledBy').AsString := FUserID
  else
    datPurchaseOrder.FieldByName('CancelledBy').Clear;
end;

procedure TfrmPurchaseOrderEDIT.edtJobNumExit(Sender: TObject);
begin
  DoTheJobNumThing(edtJobNum.Text);
end;

procedure TfrmPurchaseOrderEDIT.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_RETURN) then
  begin
    DoTheJobNumThing(edtJobNum.Text);
  end;
end;

procedure TfrmPurchaseOrderEDIT.edtPaidDatePropertiesCloseUp(Sender: TObject);
begin
  if dsPurchaseOrder.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtPaidDate.Text) = 0 then
      datPurchaseOrder.FieldByName('PaidBy').Clear
    else
      datPurchaseOrder.FieldByName('PaidBy').AsString := FUserID;
  end;
end;

procedure TfrmPurchaseOrderEDIT.edtProductLineIDPropertiesChange(
  Sender: TObject);
begin
  dmPurchaseOrders.qryVendors.Close;
  dmPurchaseOrders.qryVendors.Parameters.ParamByName('ProductLineID').Value := GetProductLineID(cbProductLineID.Text);
  dmPurchaseOrders.qryVendors.Open;
end;

procedure TfrmPurchaseOrderEDIT.FillParts(const aJobNum: integer);
begin
  cbPart.Properties.Items.Clear;
  qryPart.Close;
  qryPart.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryPart.Open;
  while not qryPart.eof do
  begin
    cbPart.Properties.Items.Append(qryPart.FieldByName('Part').AsString);
    qryPart.Next;
  end;
  cbPart.Enabled := qryPart.RecordCount <> 0;

  if qryPart.RecordCount = 1 then
  begin
    cbPart.ItemIndex := 0;
    FJobID := GetJobID(aJobNum,cbPart.Text);

    if not(datPurchaseOrder.State in [dsEdit]) then datPurchaseOrder.Edit;
    datPurchaseOrder.FieldByName('JobID').AsInteger := FJobID;
    GetJobInfo(FJobID);
    ToolBar1.SetFocus;
  end
  else
  begin
    cbPart.SetFocus;
  end;
  qryPart.Close;
end;

procedure TfrmPurchaseOrderEDIT.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datPurchaseOrder.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('You are closing the form without saving.'+#13+#10+'Do you want to save the changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datPurchaseOrder.Post;
    end
    else
    begin
      datPurchaseOrder.Cancel;
    end;
  end;
end;

procedure TfrmPurchaseOrderEDIT.FormShow(Sender: TObject);
begin
  FCabinets := FProductLineID = 1;
  FAppliance := FProductLineID = 2;
  FSolidSurface := FProductLineID = 3;
  FTile := FProductLineID = 5;
  FWood := FProductLineID = 6;
  FCarpet := FProductLineID = 7;
  FWindow := FProductLineID = 8;
  FDesign := FProductLineID = 9;

  btnUseShippedDate.Top := edtAccrualDate.Top;
  btnUseInstallDate.Top := edtAccrualDate.Top;
  btnUsePaidDate.Top := edtAccrualDate.Top;

  btnUseShippedDate.Visible := True;
  btnUseInstallDate.Visible := False;
  btnUsePaidDate.Visible := False;

  if FCabinets then
  begin
    pnlProductLine.Caption := 'Cabinets';
    pnlProductLine.Color := gasBinder.styCabinets.Color;
    btnUseShippedDate.Visible := True;
    btnUseInstallDate.Visible := False;
  end
  else
  if FAppliance then
  begin
    pnlProductLine.Caption := 'Appliance';
    pnlProductLine.Color := gasBinder.styAppliance.Color;
    btnUseShippedDate.Visible := False;
    if FMiscCharge then
      btnUsePaidDate.Visible := True
    else
      btnUseInstallDate.Visible := True;
  end
  else
  if FSolidSurface then
  begin
    pnlProductLine.Caption := 'Solid Surface';
    pnlProductLine.Color := gasBinder.stySolidSurface.Color;
    btnUseShippedDate.Visible := False;
    btnUseInstallDate.Visible := True;
    if FMiscCharge then
      btnUsePaidDate.Visible := True
    else
      btnUseInstallDate.Visible := True;
  end
  else
  if FTile then
  begin
    pnlProductLine.Caption := 'Tile';
    pnlProductLine.Color := gasBinder.styTile.Color;
    btnUseShippedDate.Visible := False;
    btnUseInstallDate.Visible := True;
    if FMiscCharge then
      btnUsePaidDate.Visible := True
    else
      btnUseInstallDate.Visible := True;
  end
  else
  if FWood then
  begin
    pnlProductLine.Caption := 'Wood';
    pnlProductLine.Color := gasBinder.styWood.Color;
    btnUseShippedDate.Visible := False;
    btnUseInstallDate.Visible := True;
    if FMiscCharge then
      btnUsePaidDate.Visible := True
    else
      btnUseInstallDate.Visible := True;
  end
  else
  if FCarpet then
  begin
    pnlProductLine.Caption := 'Carpet';
    pnlProductLine.Color := gasBinder.styCarpet.Color;
    btnUseShippedDate.Visible := False;
    btnUseInstallDate.Visible := True;
    if FMiscCharge then
      btnUsePaidDate.Visible := True
    else
      btnUseInstallDate.Visible := True;
  end
  else
  if FWindow then
  begin
    pnlProductLine.Caption := 'Window Covering';
    pnlProductLine.Color := gasBinder.styWindow.Color;
    btnUseShippedDate.Visible := False;
    btnUseInstallDate.Visible := True;
    if FMiscCharge then
      btnUsePaidDate.Visible := True
    else
      btnUseInstallDate.Visible := True;
  end
  else
  if FDesign then
  begin
    pnlProductLine.Caption := 'Design Services';
    pnlProductLine.Color := gasBinder.styDesign.Color;
    btnUseShippedDate.Visible := False;
    btnUseInstallDate.Visible := True;
    if FMiscCharge then
      btnUsePaidDate.Visible := True
    else
      btnUseInstallDate.Visible := True;
  end
  else
  begin
    pnlProductLine.Visible := False;
  end;

  SetStyleDisabed;

  btnAdmin.Enabled := dmPurchaseOrders.IsAdmin(FUserID);

  POLockdown(btnAdmin.Down);
  JobLockdown(btnAdmin.Down);
  ProductLockdown(btnAdmin.Down);

  dmPurchaseOrders.qryVendors.Close;
  dmPurchaseOrders.qryVendors.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
  dmPurchaseOrders.qryVendors.Open;

  qryProductLine.Close;
  qryProductLine.Open;
  GetPOInfo(FPONum);

  qryJobInfo.Close;
  if (datPurchaseOrder.RecordCount = 1) and not(datPurchaseOrder.FieldByName('JobID').IsNull) then
  begin
    GetJobInfo(datPurchaseOrder.FieldByName('JobID').AsInteger);
    GetProductInfo(datPurchaseOrder.FieldByName('JobID').AsInteger, FProductLine);
  end;

  pnlProductInfo.Caption := FProductLine +' Info';
  lbCommitted.Caption := StringReplace(lbCommitted.Caption,'Product',FProductLine,[]);
  lbShipped.Caption := StringReplace(lbShipped.Caption,'Product',FProductLine,[]);

  if FProductLine = 'Cabinet' then pnlProductInfo.CaptionColor := clSkyBlue;
  if FProductLine = 'Appliance' then pnlProductInfo.CaptionColor := clMoneyGreen;
  if FProductLine = 'Solid Surface' then pnlProductInfo.CaptionColor := clYellow;
  if FProductLine = 'Flooring' then pnlProductInfo.CaptionColor := $200C0FF;
  if FProductLine = 'Design Service' then pnlProductInfo.CaptionColor := $00B8B9E6;
  if FProductLine = 'Window Covering' then pnlProductInfo.CaptionColor := $2097BEC5;

  if FProductLine = 'Solid Surface' then pnlProductInfo.CaptionFont.Color := clBlack;
end;

function TfrmPurchaseOrderEDIT.GetJobID(const aJobNum: integer;
  const aPart: String): integer;
begin
  Result := 0;
  qryJobID.Close;
  qryJobID.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryJobID.Parameters.ParamByName('Part').Value := aPart;
  qryJobID.Open;
  if qryJobID.RecordCount = 1 then Result := qryJobID.FieldByName('ID').AsInteger;
  qryJobID.Close;
end;

procedure TfrmPurchaseOrderEDIT.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
  edtJobNum.Text := qryJobInfo.FieldByName('JobNum').AsString;
  FJobID := qryJobInfo.FieldByName('ID').AsInteger;

  btnJobFolderLink.Enabled := Length(qryJobInfo.FieldByName('JobFolderLink').AsString) > 0;

  cbPart.Properties.Items.Clear;
  cbPart.Properties.Items.Append(qryJobInfo.FieldByName('Part').AsString);
  cbPart.ItemIndex := 0;
  cbPart.Enabled := False;
end;

procedure TfrmPurchaseOrderEDIT.GetPOInfo(const aPONum: integer);
begin
  datPurchaseOrder.Close;
  datPurchaseOrder.Parameters.ParamByName('PONum').Value := aPONum;
  datPurchaseOrder.Open;
end;

procedure TfrmPurchaseOrderEDIT.GetProductInfo(const aJobID: integer;
  const aProductLine: String);
begin
  qryProductInfo.Close;
  qryProductInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryProductInfo.Parameters.ParamByName('ProductLine').Value := aProductLine;
  qryProductInfo.Open;
end;

function TfrmPurchaseOrderEDIT.GetProductLineID(
  const aProductLine: String): integer;
begin
  Result := 0;
  if ContainsText(aProductLine,'Cabinet') then Result := 1
  else
  if ContainsText(aProductLine,'Appliance') then Result := 2
  else
  if ContainsText(aProductLine,'Solid') then Result := 3
  else
  if ContainsText(aProductLine,'Floor') then Result := 4
  else
  if ContainsText(aProductLine,'Tile') then Result := 5
  else
  if ContainsText(aProductLine,'Wood') then Result := 6
  else
  if ContainsText(aProductLine,'Carpet') then Result := 7
  else
  if ContainsText(aProductLine,'Window') then Result := 8
  else
  if ContainsText(aProductLine,'Design') then Result := 9
end;

procedure TfrmPurchaseOrderEDIT.JobLockdown(const aEnable: boolean);
begin
  edtJobNum.Enabled := aEnable;
  cbPart.Enabled := aEnable;

  edtContractor.Enabled := False;
  edtJobName.Enabled := False;
  edtJobLocation.Enabled := False;
end;

procedure TfrmPurchaseOrderEDIT.POLockdown(const aEnable: boolean);
begin
  edtPONumber.Enabled := aEnable;
  edtPOType.Enabled := aEnable;
  cbProductLineID.Enabled := aEnable;
  edtVendor.Enabled := aEnable;
  edtDescription.Enabled := aEnable;
end;

procedure TfrmPurchaseOrderEDIT.ProductLockdown(const aEnable: boolean);
begin
  edtCommittedDeliveryDate.Enabled := False;
  edtShipped.Enabled := False;

  edtOrderRef.Enabled := aEnable;
  edtAmount.Enabled := aEnable;
  edtInstall.Enabled := aEnable;
end;

procedure TfrmPurchaseOrderEDIT.qryProductInfoAfterOpen(DataSet: TDataSet);
begin
  btnUseShippedDate.Enabled := not(DataSet.FieldByName('DeliveryInstall_Complete').IsNull);
  btnUseInstallDate.Enabled := not(DataSet.FieldByName('InstallInspected_Complete').IsNull);
end;

procedure TfrmPurchaseOrderEDIT.SetStyleDisabed;
  function HasStyleDisabledProp(AControl: TcxControl): Boolean;
  var
    Ctx: TRttiContext;
    Prop: TRttiProperty;
  begin
    Prop := Ctx.GetType(aControl.ClassType).GetProperty('StyleDisabled');
    Result := (Prop <> nil) and (Prop.Visibility in [mvPublic, mvPublished]);
  end;

var
  I: Integer;
  Ctrl: TcxControl;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    if (components[i] is TcxControl) then
    begin
      Ctrl := (components[i] as TcxControl);
      if HasStyleDisabledProp(Ctrl) then
      begin
        (Ctrl as TcxCustomEdit).StyleDisabled.Color := clBtnFace;
        (Ctrl as TcxCustomEdit).StyleDisabled.TextColor := clWindowText;
      end;
    end;
  end;
end;

end.
