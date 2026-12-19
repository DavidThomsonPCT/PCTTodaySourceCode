unit ufrmPOSplitDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCurrencyEdit, cxDBEdit, cxTextEdit, cxLabel,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.StdCtrls, cxMemo, cxCalendar, System.StrUtils, System.UITypes;

type
  TfrmPOSplitDEF = class(TForm)
    datPOSplit1: TFDQuery;
    datOriginalPO: TFDQuery;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    pnlProductLine: TPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlOrignalPO: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edtOrgPONum: TcxDBTextEdit;
    dsPOSplit1: TDataSource;
    dsOriginalPO: TDataSource;
    edtOriginalAmount: TcxDBCurrencyEdit;
    pnlSplit1: TJvCaptionPanel;
    edtAmount1: TcxDBCurrencyEdit;
    cxLabel3: TcxLabel;
    qrySplitReasons: TFDQuery;
    dsSplitReasons: TDataSource;
    cbSplitReasonID1: TcxDBLookupComboBox;
    cxLabel4: TcxLabel;
    edtSplitBy: TcxDBTextEdit;
    edtSplitDate: TcxDBDateEdit;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    mOrgDescription: TcxDBMemo;
    mDescription1: TcxDBMemo;
    cxLabel9: TcxLabel;
    edtDateIssued: TcxDBDateEdit;
    cxLabel10: TcxLabel;
    edtIssuedBy: TcxDBTextEdit;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxLabel11: TcxLabel;
    qrySplitCount: TFDQuery;
    qryNextSplitNumber: TFDQuery;
    datPOSplitNew: TFDQuery;
    dsPOSplitNew: TDataSource;
    pnlSplit2: TJvCaptionPanel;
    edtAmount2: TcxDBCurrencyEdit;
    cbSplitReasonID2: TcxDBLookupComboBox;
    cxLabel13: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    cxLabel14: TcxLabel;
    cxLabel15: TcxLabel;
    cxLabel16: TcxLabel;
    mDescription2: TcxDBMemo;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    cxLabel17: TcxLabel;
    datPOSplit2: TFDQuery;
    dsPOSplit2: TDataSource;
    pnlSplitNew: TJvCaptionPanel;
    edtAmountNew: TcxDBCurrencyEdit;
    cbSplitReasonIDNew: TcxDBLookupComboBox;
    cxLabel19: TcxLabel;
    edtSplitByNew: TcxDBTextEdit;
    edtSplitDateNew: TcxDBDateEdit;
    cxLabel20: TcxLabel;
    cxLabel21: TcxLabel;
    cxLabel22: TcxLabel;
    mDescriptionNew: TcxDBMemo;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxLabel23: TcxLabel;
    cxLabel24: TcxLabel;
    edtPOType: TcxDBTextEdit;
    cxLabel25: TcxLabel;
    edtOrgAmount: TcxDBCurrencyEdit;
    datPOSplit3: TFDQuery;
    dsPOSplit3: TDataSource;
    datPOSplit4: TFDQuery;
    dsPOSplit4: TDataSource;
    datPOSplit5: TFDQuery;
    dsPOSplit5: TDataSource;
    pnlSplit3: TJvCaptionPanel;
    edtAmount3: TcxDBCurrencyEdit;
    cbSplitReasonID3: TcxDBLookupComboBox;
    cxLabel27: TcxLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBDateEdit3: TcxDBDateEdit;
    cxLabel28: TcxLabel;
    cxLabel29: TcxLabel;
    cxLabel30: TcxLabel;
    mDescription3: TcxDBMemo;
    cxDBCurrencyEdit7: TcxDBCurrencyEdit;
    cxLabel31: TcxLabel;
    pnlSplit4: TJvCaptionPanel;
    edtAmount4: TcxDBCurrencyEdit;
    cbSplitReasonID4: TcxDBLookupComboBox;
    cxLabel33: TcxLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBDateEdit4: TcxDBDateEdit;
    cxLabel34: TcxLabel;
    cxLabel35: TcxLabel;
    cxLabel36: TcxLabel;
    mDescription4: TcxDBMemo;
    cxDBCurrencyEdit9: TcxDBCurrencyEdit;
    cxLabel37: TcxLabel;
    pnlSplit5: TJvCaptionPanel;
    edtAmount5: TcxDBCurrencyEdit;
    cbSplitReasonID5: TcxDBLookupComboBox;
    cxLabel12: TcxLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBDateEdit5: TcxDBDateEdit;
    cxLabel26: TcxLabel;
    cxLabel32: TcxLabel;
    cxLabel38: TcxLabel;
    mDescription5: TcxDBMemo;
    cxDBCurrencyEdit11: TcxDBCurrencyEdit;
    cxLabel39: TcxLabel;
    cxLabel18: TcxLabel;
    cxLabel40: TcxLabel;
    cxLabel41: TcxLabel;
    cxLabel42: TcxLabel;
    cxLabel43: TcxLabel;
    acNew: TAction;
    Button1: TButton;
    updOriginalAmount: TFDCommand;
    cxLabel44: TcxLabel;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    procedure FormShow(Sender: TObject);
    procedure datPOSplitNewNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure edtOrgAmountExit(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure cbSplitReasonIDNewPropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datPOSplitNewBeforePost(DataSet: TDataSet);
    procedure edtAmountNewPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
    FPONum: integer;
    FJobID: integer;
    FUserID: string;
    FProductLineID: integer;
    FCabinets, FSolidSurface, FTile, FWood, FCarpet, FWindow, FAppliance, FDesign: boolean;
    FReturn: boolean;
    FSplitCount: integer;
    function GetSplitCount(const aPONum: integer): integer;
    function GetNextSplitNumber(const aPONum: integer): integer;
    procedure ShowPanels(const aPONum: integer);
    procedure NewPanel(const aPONum: integer);
    function TotalAmount(): real;
    function MatchTotals(): boolean;
    procedure SaveOriginalAmount(const aPONum: integer);
  public
    { Public declarations }
    property PONum: integer read FPONum write FPONum;
    property JobID: integer read FJobID write FJobID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmPOSplitDEF: TfrmPOSplitDEF;

implementation

{$R *.dfm}

uses udmOperations, ugasBinder;

procedure TfrmPOSplitDEF.acCancelExecute(Sender: TObject);
begin
  datOriginalPO.Cancel;
  datPOSplitNew.Cancel;
  datPOSplit1.Cancel;
  datPOSplit2.Cancel;
  datPOSplit3.Cancel;
  datPOSplit4.Cancel;
  datPOSplit5.Cancel;

  pnlSplitNew.Visible := False;
  Self.Height := self.Height - 95;
end;

procedure TfrmPOSplitDEF.acNewExecute(Sender: TObject);
begin
  NewPanel(FPONum);
end;

procedure TfrmPOSplitDEF.acSaveExecute(Sender: TObject);
begin
  if datOriginalPO.State in [dsEdit, dsInsert] then datOriginalPO.Post;
  if datPOSplitNew.State in [dsEdit, dsInsert] then datPOSplitNew.Post;
  if datPOSplit1.State in [dsEdit, dsInsert] then datPOSplit1.Post;
  if datPOSplit2.State in [dsEdit, dsInsert] then datPOSplit2.Post;
  if datPOSplit3.State in [dsEdit, dsInsert] then datPOSplit3.Post;
  if datPOSplit4.State in [dsEdit, dsInsert] then datPOSplit4.Post;
  if datPOSplit5.State in [dsEdit, dsInsert] then datPOSplit5.Post;

  pnlSplitNew.Visible := False;
  ShowPanels(FPONum);
end;

procedure TfrmPOSplitDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    (datOriginalPO.Active and (datOriginalPO.State in [dsEdit, dsInsert])) or
    (datPOSplitNew.Active and (datPOSplitNew.State in [dsEdit, dsInsert])) or
    (datPOSplit1.Active and (datPOSplit1.State in [dsEdit, dsInsert])) or
    (datPOSplit2.Active and (datPOSplit2.State in [dsEdit, dsInsert])) or
    (datPOSplit3.Active and (datPOSplit3.State in [dsEdit, dsInsert])) or
    (datPOSplit4.Active and (datPOSplit4.State in [dsEdit, dsInsert])) or
    (datPOSplit5.Active and (datPOSplit5.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPOSplitDEF.cbSplitReasonIDNewPropertiesChange(Sender: TObject);
begin
  FReturn := ContainsText(cbSplitReasonIDNew.Text,'Return');
  if FReturn then
  begin
    datPOSplitNew.FieldByName('CompleteDate').Clear;
    datPOSplitNew.FieldByName('CompleteBy').Clear;
    datPOSplitNew.FieldByName('SentToVendorDate').Clear;
    datPOSplitNew.FieldByName('SentToVendorBy').Clear;
    datPOSplitNew.FieldByName('AckByVendorDate').Clear;
    datPOSplitNew.FieldByName('AckByVendorBy').Clear;
    datPOSplitNew.FieldByName('MaterialReceivedDate').Clear;
    datPOSplitNew.FieldByName('MaterialReceivedBy').Clear;
    datPOSplitNew.FieldByName('MaterialDeliveredDate').Clear;
    datPOSplitNew.FieldByName('MaterialDeliveredBy').Clear;
    datPOSplitNew.FieldByName('InstallStartDate').Clear;
    datPOSplitNew.FieldByName('InstallStartBy').Clear;
    datPOSplitNew.FieldByName('InstallCompleteDate').Clear;
    datPOSplitNew.FieldByName('InstallCompleteBy').Clear;
    datPOSplitNew.FieldByName('InvoiceReceivedDate').Clear;
    datPOSplitNew.FieldByName('InvoiceReceivedBy').Clear;
    datPOSplitNew.FieldByName('Location').Clear;
    datPOSplitNew.FieldByName('PaidDate').Clear;
    datPOSplitNew.FieldByName('PaidBy').Clear;
  end;
end;

procedure TfrmPOSplitDEF.datPOSplitNewBeforePost(DataSet: TDataSet);
begin
  if FReturn then exit;

  if not(MatchTotals) then
  begin
    MessageDlg('Split Total does not match Original Total.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('Amount').AsFloat = 0 then
  begin
    MessageDlg('The PO amount cannot be $0.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Description').AsString) = 0 then
  begin
    MessageDlg('Please enter a Comment', mtError, [mbOK], 0);
    Abort;
  end;

//  if (DataSet.FieldByName('SplitReasonID').AsInteger = 1) and not(DataSet.FieldByName('CompleteDate').IsNull) then
//  begin
//    MessageDlg('Cannot Create multiple Deliveries for Complete Job', mtError, [mbOK], 0);
//    Abort;
//  end;

  if (DataSet.FieldByName('SplitReasonID').AsInteger = 1) and not(DataSet.FieldByName('CostDate').IsNull) then
  begin
    MessageDlg('Cannot Create Multiple Deliveries for Complete Job', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPOSplitDEF.datPOSplitNewNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PONumMain').AsInteger := FPONum;
  DataSet.FieldByName('SplitNumber').AsInteger := GetNextSplitNumber(FPONum);
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('SplitBy').AsString := FUserID;
  DataSet.FieldByName('SplitDate').AsDateTime := Now;
  DataSet.FieldByName('ProductLineID').AsInteger := datOriginalPO.FieldByName('ProductLineID').AsInteger;
  DataSet.FieldByName('VendorID').AsInteger := datOriginalPO.FieldByName('VendorID').AsInteger;
  DataSet.FieldByName('InstallPO').AsBoolean := datOriginalPO.FieldByName('InstallPO').AsBoolean;
	DataSet.FieldByName('Date_Issued').AsDateTime := datOriginalPO.FieldByName('Date_Issued').AsDateTime;
	DataSet.FieldByName('Issued_By').AsString := datOriginalPO.FieldByName('Issued_By').AsString;
  DataSet.FieldByName('SentToVendorDate').AsDateTime := datOriginalPO.FieldByName('SentToVendorDate').AsDateTime;
  DataSet.FieldByName('SentToVendorBy').AsString := datOriginalPO.FieldByName('SentToVendorBy').AsString;
  DataSet.FieldByName('AckByVendorDate').AsDateTime := datOriginalPO.FieldByName('AckByVendorDate').AsDateTime;
  DataSet.FieldByName('AckByVendorBy').AsString := datOriginalPO.FieldByName('AckByVendorBy').AsString;
  DataSet.FieldByName('CompleteDate').AsDateTime := datOriginalPO.FieldByName('CompleteDate').AsDateTime;
  DataSet.FieldByName('CompleteBy').AsString := datOriginalPO.FieldByName('CompleteBy').AsString;
end;

procedure TfrmPOSplitDEF.edtAmountNewPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Amount: real;
begin
  if not(FReturn) then exit;

  Amount := DisplayValue;
  if Amount > 0  then
  begin
    MessageDlg('Returns must have a negative amount.', mtError, [mbOK], 0);
    Error := True;
  end;
end;

procedure TfrmPOSplitDEF.edtOrgAmountExit(Sender: TObject);
begin
  MatchTotals;
end;

procedure TfrmPOSplitDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datOriginalPO.State in [dsEdit, dsInsert]) or
      (datPOSplitNew.State in [dsEdit, dsInsert]) or
       (datPOSplit1.State in [dsEdit, dsInsert]) or
        (datPOSplit2.State in [dsEdit, dsInsert]) or
         (datPOSplit3.State in [dsEdit, dsInsert]) or
          (datPOSplit4.State in [dsEdit, dsInsert]) or
           (datPOSplit5.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datOriginalPO.State in [dsEdit, dsInsert] then datOriginalPO.Post;
      if datPOSplitNew.State in [dsEdit, dsInsert] then datPOSplitNew.Post;
      if datPOSplit1.State in [dsEdit, dsInsert] then datPOSplit1.Post;
      if datPOSplit2.State in [dsEdit, dsInsert] then datPOSplit2.Post;
      if datPOSplit3.State in [dsEdit, dsInsert] then datPOSplit3.Post;
      if datPOSplit4.State in [dsEdit, dsInsert] then datPOSplit4.Post;
      if datPOSplit5.State in [dsEdit, dsInsert] then datPOSplit5.Post;
    end;
  end;
end;

procedure TfrmPOSplitDEF.FormShow(Sender: TObject);
begin
  Self.Height := 41 + 95;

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

  SaveOriginalAmount(FPONum);

  datOriginalPO.Close;
  datOriginalPO.ParamByName('PONum').AsInteger := FPONum;
  datOriginalPO.Open();

  qrySplitReasons.Close;
  qrySplitReasons.ParamByName('MaterialLabor').AsString := datOriginalPO.FieldByName('POType').AsString;
  qrySplitReasons.Open();

  ShowPanels(FPONum);

  MatchTotals;
end;

function TfrmPOSplitDEF.GetNextSplitNumber(const aPONum: integer): integer;
begin
  Result := 0;
  qryNextSplitNumber.Close;
  qryNextSplitNumber.ParamByName('PONum').AsInteger := aPONum;
  qryNextSplitNumber.Open();
  if qryNextSplitNumber.RecordCount = 1 then
  begin
    Result := qryNextSplitNumber.FieldByName('NextSplit').AsInteger;
  end;
  qryNextSplitNumber.Close;
end;

function TfrmPOSplitDEF.GetSplitCount(const aPONum: integer): integer;
begin
  Result := 0;
  qrySplitCount.Close;
  qrySplitCount.ParamByName('PONum').AsInteger := aPONum;
  qrySplitCount.Open();
  if qrySplitCount.RecordCount = 1 then
  begin
    Result := qrySplitCount.FieldByName('SplitCount').AsInteger;
  end;
  qrySplitCount.Close;
end;

function TfrmPOSplitDEF.MatchTotals(): boolean;
begin
  Result := True;
  if FReturn then exit;

  if datOriginalPO.FieldByName('OriginalAmount').AsFloat <> TotalAmount() then
  begin
    edtOriginalAmount.StyleDisabled.Color := clRed;
    Result := False;
  end
  else
  begin
    edtOriginalAmount.StyleDisabled.Color := clMoneyGreen;
    Result := True;
  end;
end;

procedure TfrmPOSplitDEF.NewPanel(const aPONum: integer);
begin
  pnlSplitNew.Visible := True;
  datPOSplitNew.Close;
  datPOSplitNew.ParamByName('PONum').AsInteger := FPONum;
  datPOSplitNew.ParamByName('SplitNumber').AsInteger := 0;
  datPOSplitNew.Open();
  datPOSplitNew.Insert;

  Self.Height := Self.Height + 95;
end;

procedure TfrmPOSplitDEF.SaveOriginalAmount(const aPONum: integer);
begin
  updOriginalAmount.ParamByName('PONum').AsInteger := aPONum;
  updOriginalAmount.Execute();
end;

procedure TfrmPOSplitDEF.ShowPanels(const aPONUm: integer);
var
  i: Integer;
begin
  pnlSplit1.Visible := False;
  pnlSplit2.Visible := False;
  pnlSplit3.Visible := False;
  pnlSplit4.Visible := False;
  pnlSplit5.Visible := False;

  pnlSplit1.Align := alNone;
  pnlSplit2.Align := alNone;
  pnlSplit3.Align := alNone;
  pnlSplit4.Align := alNone;
  pnlSplit5.Align := alNone;

  FSplitCount := GetSplitCount(FPONum);

  for i := 1 to FSplitCount do
  begin
    if i = 2 then
    begin
      pnlSplit1.Visible := True;
      pnlSplit1.Align := alTop;
      datPOSplit1.Close;
      datPOSplit1.ParamByName('PONum').AsInteger := FPONum;
      datPOSplit1.ParamByName('SplitNumber').AsInteger := i;
      datPOSplit1.Open();
    end
    else
    if i = 3 then
    begin
      pnlSplit2.Visible := True;
      pnlSplit2.Align := alTop;
      datPOSplit2.Close;
      datPOSplit2.ParamByName('PONum').AsInteger := FPONum;
      datPOSplit2.ParamByName('SplitNumber').AsInteger := i;
      datPOSplit2.Open();
    end
    else
    if i = 4 then
    begin
      pnlSplit3.Visible := True;
      pnlSplit3.Align := alTop;
      datPOSplit3.Close;
      datPOSplit3.ParamByName('PONum').AsInteger := FPONum;
      datPOSplit3.ParamByName('SplitNumber').AsInteger := i;
      datPOSplit3.Open();
    end
    else
    if i = 5 then
    begin
      pnlSplit4.Visible := True;
      pnlSplit4.Align := alTop;
      datPOSplit4.Close;
      datPOSplit4.ParamByName('PONum').AsInteger := FPONum;
      datPOSplit4.ParamByName('SplitNumber').AsInteger := i;
      datPOSplit4.Open();
    end
    else
    if i = 6 then
    begin
      pnlSplit5.Visible := True;
      pnlSplit5.Align := alTop;
      datPOSplit5.Close;
      datPOSplit5.ParamByName('PONum').AsInteger := FPONum;
      datPOSplit5.ParamByName('SplitNumber').AsInteger := i;
      datPOSplit5.Open();
    end;
  end;
  Self.Height := (95 * (FSplitCount+1));
end;

function TfrmPOSplitDEF.TotalAmount: real;
begin
  Result := 0;

  if (datOriginalPO.Active) and (datOriginalPO.FieldByName('Amount').AsCurrency > 0) then
    Result := Result + datOriginalPO.FieldByName('Amount').AsCurrency;

  if (datPOSPlit1.Active) and (datPOSplit1.FieldByName('Amount').AsCurrency > 0) then
    Result := Result + datPOSplit1.FieldByName('Amount').AsCurrency;

  if (datPOSPlit2.Active) and (datPOSplit2.FieldByName('Amount').AsCurrency > 0) then
    Result := Result + datPOSplit2.FieldByName('Amount').AsCurrency;

  if (datPOSPlit3.Active) and (datPOSplit3.FieldByName('Amount').AsCurrency > 0) then
    Result := Result + datPOSplit3.FieldByName('Amount').AsCurrency;

  if (datPOSPlit4.Active) and (datPOSplit4.FieldByName('Amount').AsCurrency > 0) then
    Result := Result + datPOSplit4.FieldByName('Amount').AsCurrency;

  if (datPOSPlit5.Active) and (datPOSplit5.FieldByName('Amount').AsCurrency > 0) then
    Result := Result + datPOSplit5.FieldByName('Amount').AsCurrency;

  if (datPOSPlitNew.Active) and (datPOSplitNew.FieldByName('Amount').AsCurrency > 0) then
    Result := Result + datPOSplitNew.FieldByName('Amount').AsCurrency;

  cxLabel2.Hint := FormatCurr('$,0.00',Result);
end;

end.
