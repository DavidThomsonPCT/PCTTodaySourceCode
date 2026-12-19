unit ufrmPurchaseOrderDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxGroupBox, cxCheckGroup,
  Vcl.StdCtrls, cxMaskEdit, cxDropDownEdit, cxTextEdit, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin,
  cxCheckBox, cxDBEdit, Data.DB, Data.Win.ADODB, System.Actions, Vcl.ActnList,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit, cxMemo,
  cxImageComboBox, cxCalendar, System.UITypes, System.StrUtils;

type
  TfrmPurchaseOrderDEF = class(TForm)
    pnlJobInfo: TJvCaptionPanel;
    pnlPOInfo: TJvCaptionPanel;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    edtContractor: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    qryJobNum: TADODataSet;
    qryPart: TADODataSet;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datPurchaseOrder: TADODataSet;
    dsPurchaseOrder: TDataSource;
    qryJobID: TADODataSet;
    Label7: TLabel;
    Label10: TLabel;
    edtPONumber: TcxDBTextEdit;
    Label1: TLabel;
    edtJobNum: TcxTextEdit;
    Label2: TLabel;
    cbPart: TcxComboBox;
    edtVendor: TcxDBLookupComboBox;
    qryProductLines: TADODataSet;
    dsProductLines: TDataSource;
    Label6: TLabel;
    pnlProductInfo: TJvCaptionPanel;
    edtOrderRef: TcxDBTextEdit;
    edtAmount: TcxDBCurrencyEdit;
    Label11: TLabel;
    Label12: TLabel;
    edtInstall: TcxDBImageComboBox;
    pnlPOType: TJvCaptionPanel;
    Label15: TLabel;
    edtPOType: TcxDBComboBox;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    Label14: TLabel;
    qryProductInfo: TADODataSet;
    dsProductInfo: TDataSource;
    Label8: TLabel;
    edtShipDate: TcxDBDateEdit;
    Label9: TLabel;
    edtDescription: TcxDBMemo;
    edDepartment: TcxDBTextEdit;
    pnlProductLine: TPanel;
    Label16: TLabel;
    edtProductLine: TcxTextEdit;
    cbProductLineID: TcxDBLookupComboBox;
    qryFlooring: TADODataSet;
    Label13: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbPartPropertiesCloseUp(Sender: TObject);
    procedure edtJobNumExit(Sender: TObject);
    procedure edtJobNumEnter(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datPurchaseOrderNewRecord(DataSet: TDataSet);
    procedure datPurchaseOrderBeforePost(DataSet: TDataSet);
    procedure cbProductLineIDPropertiesChange(Sender: TObject);
  private
    FJobID: integer;
    FUserID: String;
    FProductLine: String;
    FProductLineID: integer;
    FCabinets, FSolidSurface, FFloor, FTile, FWood, FCarpet, FWindow, FAppliance, FDesign: boolean;
    procedure AddVendor(const aVendorName: String);
    procedure DoTheJobNumThing(const aJobNum: String);
    procedure FillParts(const aJobNum: integer);
    function GetJobID(const aJobNum: integer; const aPart: String): integer;
    procedure GetProductInfo(const aJobID: integer; const aProductLine: String);
    procedure GetJobInfo(const aJobID: integer);
    function GetProductLineID(const aProductLine: String): integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property ProductLine: String read FProductLine write FProductLine;
    property ProductLineID: integer read FProductLineID write FProductLineID;
  end;

var
  frmPurchaseOrderDEF: TfrmPurchaseOrderDEF;

implementation

{$R *.dfm}

uses udmPurchaseOrders, ugasBinder;

procedure TfrmPurchaseOrderDEF.acCancelExecute(Sender: TObject);
begin
  if datPurchaseOrder.State in [dsEdit, dsInsert] then datPurchaseOrder.Cancel;
  FJobID := 0;
  qryJobInfo.Close;
end;

procedure TfrmPurchaseOrderDEF.acSaveExecute(Sender: TObject);
begin
  if datPurchaseOrder.State in [dsEdit, dsInsert] then datPurchaseOrder.Post;

  FJobID := 0;
  ToolBar1.SetFocus;

  edtPOType.Enabled := False;
  edtJobNum.Enabled := False;
  cbPart.Enabled := False;
  edDepartment.Enabled := False;
  cbProductLineID.Enabled := False;
  edtVendor.Enabled := False;
  edtDescription.Enabled := False;
  edtOrderRef.Enabled := False;
  edtAmount.Enabled := False;
  edtInstall.Enabled := False;
end;

procedure TfrmPurchaseOrderDEF.AddVendor(const aVendorName: String);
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

procedure TfrmPurchaseOrderDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datPurchaseOrder.Active and (datPurchaseOrder.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPurchaseOrderDEF.cbPartPropertiesCloseUp(Sender: TObject);
begin
  FJobID := GetJobID(StrToIntDef(edtJobNum.Text,0), cbPart.Text);
  GetJobInfo(FJobID);
end;

procedure TfrmPurchaseOrderDEF.cbProductLineIDPropertiesChange(Sender: TObject);
begin
  dmPurchaseOrders.qryVendors.Close;
  dmPurchaseOrders.qryVendors.Parameters.ParamByName('ProductLineID').Value := GetProductLineID(cbProductLineID.Text);
  dmPurchaseOrders.qryVendors.Open;
end;

procedure TfrmPurchaseOrderDEF.datPurchaseOrderBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  if (DataSet.FieldByName('POType').AsString = 'MTO') then
  begin
    if (DataSet.FieldByName('JobID').IsNull) or (DataSet.FieldByName('JobID').AsInteger = 0) then
    begin
      MessageDlg('Please enter a valid Job Number', mtError, [mbOK], 0);
      edtJobNum.SetFocus;
      Abort;
    end;
  end;

  if (DataSet.FieldByName('ProductLine').AsString = 'Appliance') or
        (DataSet.FieldByName('ProductLine').AsString = 'Solid Surface') then
  begin
    if (DataSet.FieldByName('JobID').IsNull) or (DataSet.FieldByName('JobID').AsInteger = 0) then
    begin
      MessageDlg('Please enter a valid Job Number', mtError, [mbOK], 0);
      edtJobNum.SetFocus;
      Abort;
    end;

    if dmPurchaseOrders.ApplianceCount(DataSet.FieldByName('JobID').AsInteger) = 0 then
    begin
      MessageDlg('No Appliance record for this Job Number', mtError, [mbOK], 0);
      edtJobNum.SetFocus;
      Abort;
    end;
  end;

  DataSet.FieldByName('ProductLine').Value := FProductLine;
  DataSet.FieldByName('ProductLineID').Value := FProductLineID;
end;

procedure TfrmPurchaseOrderDEF.datPurchaseOrderNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Date_Issued').AsDateTime := Now;
  DataSet.FieldByName('Issued_By').AsString := FUserID;
  DataSet.FieldByName('SplitNumber').AsInteger := 1;
end;

procedure TfrmPurchaseOrderDEF.DoTheJobNumThing(const aJobNum: String);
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

procedure TfrmPurchaseOrderDEF.edtJobNumEnter(Sender: TObject);
begin
  FJobID := 0;
  edtJobNum.Clear;
  cbPart.Properties.Items.Clear;
  cbPart.ItemIndex := -1;
  qryJobInfo.Close;
end;

procedure TfrmPurchaseOrderDEF.edtJobNumExit(Sender: TObject);
begin
  DoTheJobNumThing(edtJobNum.Text);
end;

procedure TfrmPurchaseOrderDEF.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
  begin
    DoTheJobNumThing(edtJobNum.Text);
  end;
end;

procedure TfrmPurchaseOrderDEF.FillParts(const aJobNum: integer);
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

  cbPart.ItemIndex := 0;
  cbPart.Enabled := qryPart.RecordCount <> 0;
  if qryPart.RecordCount = 1 then
  begin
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

procedure TfrmPurchaseOrderDEF.FormClose(Sender: TObject;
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

procedure TfrmPurchaseOrderDEF.FormShow(Sender: TObject);
begin
  FCabinets := FProductLineID = 1;
  FAppliance := FProductLineID = 2;
  FSolidSurface := FProductLineID = 3;
  FFloor := FProductLineID = 4;
  FTile := FProductLineID = 5;
  FWood := FProductLineID = 6;
  FCarpet := FProductLineID = 7;
  FWindow := FProductLineID = 8;
  FDesign := FProductLineID = 9;

  cbProductLineID.Visible := False;
  edtProductLine.Visible := True;
  edtProductLine.Text := FProductLine;

  dmPurchaseOrders.qryVendors.Close;
  dmPurchaseOrders.qryVendors.Parameters.ParamByName('ProductLineID').Value := GetProductLineID(FProductLine);
  dmPurchaseOrders.qryVendors.Open;

  if FCabinets then
  begin
    pnlProductLine.Caption := 'Cabinets';
    pnlProductLine.Color := gasBinder.styCabinets.Color;
    dsProductLines.DataSet := qryProductLines;
    qryProductLines.Close;
    qryProductLines.Open;
    cbProductLineID.Visible := True;
    edtProductLine.Visible := False;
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
  if FFloor then
  begin
    pnlProductLine.Caption := 'Flooring';
    pnlProductLine.Color := gasBinder.styFlooring.Color;
    dsProductLines.DataSet := qryFlooring;
    qryFlooring.Close;
    qryFlooring.Open;
    cbProductLineID.Visible := True;
    edtProductLine.Visible := False;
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

  datPurchaseOrder.Close;
  datPurchaseOrder.Open;
end;

function TfrmPurchaseOrderDEF.GetJobID(const aJobNum: integer;
  const aPart: String): integer;
begin
  Result := -1;
  qryJobID.Close;
  qryJobID.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryJobID.Parameters.ParamByName('Part').Value := aPart;
  qryJobID.Open;
  if qryJobID.RecordCount = 1 then Result := qryJobID.FieldByName('ID').AsInteger;
  qryJobID.Close;
end;

procedure TfrmPurchaseOrderDEF.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
  if qryJobInfo.RecordCount = 1 then
  begin
    FJobID := qryJobInfo.FieldByName('ID').AsInteger;
  end;
end;

procedure TfrmPurchaseOrderDEF.GetProductInfo(const aJobID: integer;
  const aProductLine: String);
begin
  qryProductInfo.Close;
  qryProductInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryProductInfo.Parameters.ParamByName('ProductLine').Value := aProductLine;
  qryProductInfo.Open;
end;

function TfrmPurchaseOrderDEF.GetProductLineID(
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

end.
