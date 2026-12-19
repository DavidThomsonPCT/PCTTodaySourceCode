unit ufrmBidSoldBreakdown;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, cxTextEdit,
  cxCurrencyEdit, Data.DB, Datasnap.DBClient, Datasnap.Provider, Data.Win.ADODB,
  Vcl.StdCtrls, System.Actions, Vcl.ActnList, System.UITypes, cxLabel, cxDBLabel,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, dxUIAClasses;

type
  TfrmBidSoldBreakdown = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    btnAdmin: TToolButton;
    datBidBreakdown: TADODataSet;
    dspBidBreakdown: TDataSetProvider;
    cdsBidBreakdown: TClientDataSet;
    dsBidBreakdown: TDataSource;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    cdsBidBreakdownJobID: TIntegerField;
    cdsBidBreakdownJobMargin: TBCDField;
    cdsBidBreakdownLF: TBCDField;
    cdsBidBreakdownCabinets: TBCDField;
    cdsBidBreakdownFeatures: TBCDField;
    cdsBidBreakdownHandling: TBCDField;
    cdsBidBreakdownFactoryFinish: TBCDField;
    cdsBidBreakdownLoggedBy: TStringField;
    cdsBidBreakdownLoggedDate: TDateTimeField;
    cdsBidBreakdownLFCabinets: TCurrencyField;
    cdsBidBreakdownLFFeatures: TCurrencyField;
    cdsBidBreakdownLFHandling: TCurrencyField;
    cdsBidBreakdownLFFactoryFinish: TCurrencyField;
    cdsBidBreakdowncalcTotalAmount: TCurrencyField;
    cdsBidBreakdownTotalCost: TCurrencyField;
    updBidCustomTeamLog: TADOCommand;
    cdsBidBreakdownTotalAmount: TBCDField;
    pnlBidPanel: TPanel;
    pnlBidInfo1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label17: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    edtBidJobMargin: TcxDBCurrencyEdit;
    edtBidLF: TcxDBCurrencyEdit;
    edtBidRevision: TcxDBCurrencyEdit;
    edtBidLoggedBy: TcxDBTextEdit;
    edtBidLoggedDate: TcxDBDateEdit;
    pnlBidInfo2: TJvCaptionPanel;
    Label3: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label16: TLabel;
    edtBidCabinets: TcxDBCurrencyEdit;
    edtBidLFCabintes: TcxDBCurrencyEdit;
    edtBidFeatures: TcxDBCurrencyEdit;
    edtBidLFFeature: TcxDBCurrencyEdit;
    edtBidHandling: TcxDBCurrencyEdit;
    edtBidLFHandling: TcxDBCurrencyEdit;
    edtBidFactoryFinish: TcxDBCurrencyEdit;
    edtBidLFFactoryFinish: TcxDBCurrencyEdit;
    Panel3: TPanel;
    Label8: TLabel;
    edtBidTotalCost: TcxDBCurrencyEdit;
    edtBidTotalAmount: TcxDBCurrencyEdit;
    datSoldBreakdown: TADODataSet;
    dspSoldBreakdown: TDataSetProvider;
    cdsSoldBreakdown: TClientDataSet;
    IntegerField1: TIntegerField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    BCDField3: TBCDField;
    BCDField4: TBCDField;
    BCDField5: TBCDField;
    BCDField6: TBCDField;
    StringField1: TStringField;
    DateTimeField1: TDateTimeField;
    CurrencyField1: TCurrencyField;
    CurrencyField2: TCurrencyField;
    CurrencyField3: TCurrencyField;
    CurrencyField4: TCurrencyField;
    CurrencyField5: TCurrencyField;
    CurrencyField6: TCurrencyField;
    BCDField7: TBCDField;
    dsSoldBreakdown: TDataSource;
    updSoldCustomTeamLog: TADOCommand;
    pnlSoldPanel: TPanel;
    pnlSoldInfo1: TJvCaptionPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label13: TLabel;
    edtSoldJobMargin: TcxDBCurrencyEdit;
    edtSoldLF: TcxDBCurrencyEdit;
    edtSoldRevision: TcxDBCurrencyEdit;
    edtSoldLoggedBy: TcxDBTextEdit;
    edtSoldLoggedDate: TcxDBDateEdit;
    pnlSoldInfo2: TJvCaptionPanel;
    Label14: TLabel;
    Label15: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    edtSoldCabinets: TcxDBCurrencyEdit;
    edtSoldLFCabinets: TcxDBCurrencyEdit;
    edtSoldFeatures: TcxDBCurrencyEdit;
    edtSoldLFFeatures: TcxDBCurrencyEdit;
    edtSoldHandling: TcxDBCurrencyEdit;
    edtSoldLFHandling: TcxDBCurrencyEdit;
    edtSoldFactoryFinish: TcxDBCurrencyEdit;
    edtSoldLFFactoryFinish: TcxDBCurrencyEdit;
    Panel2: TPanel;
    Label20: TLabel;
    edtSoldTotalCost: TcxDBCurrencyEdit;
    edtSoldTotalAmount: TcxDBCurrencyEdit;
    cdsBidBreakdownRevision: TIntegerField;
    cdsSoldBreakdownRevision: TIntegerField;
    Label21: TLabel;
    cbbidlogtype: TcxDBComboBox;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cdsBidBreakdownNewRecord(DataSet: TDataSet);
    procedure cdsBidBreakdownCalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtBidCabinetsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cdsBidBreakdownAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure edtBidLFKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtBidJobMarginKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtBidFeaturesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtBidHandlingKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtBidFactoryFinishKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnAdminClick(Sender: TObject);
    procedure edtSoldJobMarginKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtSoldLFKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtSoldRevisionKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtSoldCabinetsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtSoldFeaturesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtSoldHandlingKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtSoldFactoryFinishKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtBidTotalAmountPropertiesChange(Sender: TObject);
    procedure edtSoldTotalAmountPropertiesChange(Sender: TObject);
    procedure cdsSoldBreakdownAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure cdsBidBreakdownBeforePost(DataSet: TDataSet);
  private
    FJobID: Integer;
    FUserID: String;
    FIsAdmin: boolean;
    FJobClosed: boolean;
    FBidSold: String;
    procedure BidLockdown(const aNo: boolean);
    procedure SoldLockdown(const aNo: boolean);
    { Private declarations }
  public
    { Public declarations }
    property JobID: Integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property IsAdmin: boolean read FIsAdmin write FIsAdmin;
    property BidSold: String read FBidSold write FBidSold;
  end;

var
  frmBidSoldBreakdown: TfrmBidSoldBreakdown;

implementation

{$R *.dfm}

uses udmProductLines;

procedure TfrmBidSoldBreakdown.acCancelExecute(Sender: TObject);
begin
  datJobInfo.Cancel;
  if cdsBidBreakdown.State in [dsEdit, dsInsert] then cdsBidBreakdown.Post;
  if cdsBidBreakdown.ChangeCount > 0 then cdsBidBreakdown.CancelUpdates;

  if cdsSoldBreakdown.State in [dsEdit, dsInsert] then cdsSoldBreakdown.Post;
  if cdsSoldBreakdown.ChangeCount > 0 then cdsSoldBreakdown.CancelUpdates;
end;

procedure TfrmBidSoldBreakdown.acSaveExecute(Sender: TObject);
begin
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  if FBidSold = 'Bid' then
  begin
    if edtBidTotalAmount.Value <> cdsBidBreakdown.FieldByName('calcTotalAmount').AsCurrency then
    begin
      MessageDlg('Total Amount is incorrect.', mtError, [mbOK], 0);
      edtBidTotalAmount.SetFocus;
    end
    else
    begin
      if cdsBidBreakdown.State in [dsEdit, dsInsert] then cdsBidBreakdown.Post;
      if cdsBidBreakdown.ChangeCount > 0 then cdsBidBreakdown.ApplyUpdates(0);
    end;
  end;

  if FBidSold = 'Sold' then
  begin
    if edtSoldTotalAmount.Value <> cdsSoldBreakdown.FieldByName('calcTotalAmount').AsCurrency then
    begin
      MessageDlg('Total Amount is incorrect.', mtError, [mbOK], 0);
      edtSoldTotalAmount.SetFocus;
    end
    else
    begin
      if cdsSoldBreakdown.State in [dsEdit, dsInsert] then cdsSoldBreakdown.Post;
      if cdsSoldBreakdown.ChangeCount > 0 then cdsSoldBreakdown.ApplyUpdates(0);
    end;
  end;
end;

procedure TfrmBidSoldBreakdown.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    (datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert]))or
    ((cdsBidBreakdown.Active) and
      ((cdsBidBreakdown.State in [dsEdit, dsInsert]) or (cdsBidBreakdown.ChangeCount > 0))) or
    ((cdsSoldBreakdown.Active) and
      ((cdsSoldBreakdown.State in [dsEdit, dsInsert]) or (cdsSoldBreakdown.ChangeCount > 0)));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmBidSoldBreakdown.btnAdminClick(Sender: TObject);
begin
  if FJobClosed then
    MessageDlg('This Job is Closed.', mtWarning, [mbOK], 0)
  else
  begin
    BidLockdown(btnAdmin.Down);
    SoldLockdown(btnAdmin.Down);
  end;
end;

procedure TfrmBidSoldBreakdown.cdsBidBreakdownAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  updBidCustomTeamLog.Parameters.ParamByName('JobID').Value := FJobID;
  updBidCustomTeamLog.Parameters.ParamByName('LFBid').Value := cdsBidBreakdown.FieldByName('LF').AsFloat;
  updBidCustomTeamLog.Parameters.ParamByName('BidAmount').Value := cdsBidBreakdown.FieldByName('TotalAmount').AsCurrency;
  updBidCustomTeamLog.Parameters.ParamByName('BidBy').Value := FUserID;
  updBidCustomTeamLog.Parameters.ParamByName('BidDate').Value := cdsBidBreakdown.FieldByName('LoggedDate').AsDateTime;
  updBidCustomTeamLog.Execute;
end;

procedure TfrmBidSoldBreakdown.cdsBidBreakdownBeforePost(DataSet: TDataSet);
begin
  if Length(datJobInfo.FieldByName('bidlogtype').AsString) = 0  then
  begin
    MessageDlg('Please enter a Bid Type.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmBidSoldBreakdown.cdsBidBreakdownCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('LFCabinets').AsCurrency := 0;
  DataSet.FieldByName('LFFeatures').AsCurrency := 0;
  DataSet.FieldByName('LFHandling').AsCurrency := 0;
  DataSet.FieldByName('LFFactoryFinish').AsCurrency := 0;

  if DataSet.FieldByName('LF').AsCurrency > 0 then
  begin
    DataSet.FieldByName('LFCabinets').AsCurrency :=
    DataSet.FieldByName('Cabinets').AsCurrency / DataSet.FieldByName('LF').AsCurrency;

    DataSet.FieldByName('LFFeatures').AsCurrency :=
    DataSet.FieldByName('Features').AsCurrency / DataSet.FieldByName('LF').AsCurrency;

    DataSet.FieldByName('LFHandling').AsCurrency :=
    DataSet.FieldByName('Handling').AsCurrency / DataSet.FieldByName('LF').AsCurrency;

    DataSet.FieldByName('LFFactoryFinish').AsCurrency :=
    DataSet.FieldByName('FactoryFinish').AsCurrency / DataSet.FieldByName('LF').AsCurrency;
  end;

  DataSet.FieldByName('TotalCost').AsCurrency :=
    DataSet.FieldByName('LFCabinets').AsCurrency +
     DataSet.FieldByName('LFFeatures').AsCurrency +
      DataSet.FieldByName('LFHandling').AsCurrency +
       DataSet.FieldByName('LFFactoryFinish').AsCurrency;

  DataSet.FieldByName('calcTotalAmount').AsCurrency :=
    DataSet.FieldByName('Cabinets').AsCurrency +
     DataSet.FieldByName('Features').AsCurrency +
      DataSet.FieldByName('Handling').AsCurrency +
       DataSet.FieldByName('FactoryFinish').AsCurrency;
end;

procedure TfrmBidSoldBreakdown.cdsBidBreakdownNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmBidSoldBreakdown.cdsSoldBreakdownAfterApplyUpdates(
  Sender: TObject; var OwnerData: OleVariant);
begin
  updSoldCustomTeamLog.Parameters.ParamByName('JobID').Value := FJobID;
  updSoldCustomTeamLog.Parameters.ParamByName('LFSold').Value := cdsSoldBreakdown.FieldByName('LF').AsFloat;
  updSoldCustomTeamLog.Parameters.ParamByName('SoldAmount').Value := cdsSoldBreakdown.FieldByName('TotalAmount').AsCurrency;
  updSoldCustomTeamLog.Parameters.ParamByName('SoldBy').Value := FUserID;
  updSoldCustomTeamLog.Parameters.ParamByName('SoldDate').Value := cdsSoldBreakdown.FieldByName('LoggedDate').AsDateTime;
  updSoldCustomTeamLog.Execute;
end;

procedure TfrmBidSoldBreakdown.datJobInfoBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('bidlogtype').AsString) = 0  then
  begin
    MessageDlg('Please enter a Bid Type.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmBidSoldBreakdown.edtBidCabinetsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then edtBidFeatures.SetFocus;
end;

procedure TfrmBidSoldBreakdown.edtBidFactoryFinishKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then edtBidTotalAmount.SetFocus;
end;

procedure TfrmBidSoldBreakdown.edtBidFeaturesKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then edtBidHandling.SetFocus;
end;

procedure TfrmBidSoldBreakdown.edtBidHandlingKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then edtBidFactoryFinish.SetFocus;
end;

procedure TfrmBidSoldBreakdown.edtBidJobMarginKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then edtBidLF.SetFocus;
end;

procedure TfrmBidSoldBreakdown.edtBidLFKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then edtBidCabinets.SetFocus;
end;

procedure TfrmBidSoldBreakdown.edtBidTotalAmountPropertiesChange(
  Sender: TObject);
begin
  if edtBidTotalAmount.Value <> cdsBidBreakdown.FieldByName('calcTotalAmount').AsCurrency then
   edtBidTotalAmount.Style.Color := $00B3B3FF
  else
   edtBidTotalAmount.Style.Color := clWindow;
end;

procedure TfrmBidSoldBreakdown.edtSoldCabinetsKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then edtSoldFeatures.SetFocus;
end;

procedure TfrmBidSoldBreakdown.edtSoldFactoryFinishKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then edtSoldTotalAmount.SetFocus;
end;

procedure TfrmBidSoldBreakdown.edtSoldFeaturesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then edtSoldHandling.SetFocus;
end;

procedure TfrmBidSoldBreakdown.edtSoldHandlingKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then edtSoldFactoryFinish.SetFocus;
end;

procedure TfrmBidSoldBreakdown.edtSoldJobMarginKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then edtSoldLF.SetFocus;
end;

procedure TfrmBidSoldBreakdown.edtSoldLFKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then edtSoldCabinets.SetFocus;
end;

procedure TfrmBidSoldBreakdown.edtSoldRevisionKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then edtSoldCabinets.SetFocus;
end;

procedure TfrmBidSoldBreakdown.edtSoldTotalAmountPropertiesChange(
  Sender: TObject);
begin
  if edtSoldTotalAmount.Value <> cdsSoldBreakdown.FieldByName('calcTotalAmount').AsCurrency then
   edtSoldTotalAmount.Style.Color := $00B3B3FF
  else
   edtSoldTotalAmount.Style.Color := clWindow;
end;

procedure TfrmBidSoldBreakdown.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsBidBreakdown.State in [dsEdit, dsInsert] then cdsBidBreakdown.Post;
  if cdsSoldBreakdown.State in [dsEdit, dsInsert] then cdsSoldBreakdown.Post;

  if (cdsBidBreakdown.ChangeCount > 0) or (cdsSoldBreakdown.ChangeCount > 0) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (cdsBidBreakdown.ChangeCount > 0) then cdsBidBreakdown.ApplyUpdates(0);
      if (cdsSoldBreakdown.ChangeCount > 0) then cdsSoldBreakdown.ApplyUpdates(0);
    end
    else
    begin
      cdsBidBreakdown.CancelUpdates;
      cdsSoldBreakdown.CancelUpdates;
    end;
  end;
end;

procedure TfrmBidSoldBreakdown.FormShow(Sender: TObject);
begin
  Self.Height := 249;

  pnlBidPanel.Visible := False;
  pnlSoldPanel.Visible := False;

  btnAdmin.Enabled := FIsAdmin;

  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datJobInfo.Open;
  FJobClosed := not(datJobInfo.FieldByName('BidResultDate').IsNull);

  if FBidSold = 'Bid' then
  begin
    Self.Caption := 'Bid Breakdown';
    pnlBidPanel.Visible := True;
    cdsBidBreakdown.Close;
    datBidBreakdown.Parameters.ParamByName('JobID').Value := FJobID;
    cdsBidBreakdown.Open;
    BidLockdown(cdsBidBreakdown.RecordCount = 0);
  end;

  if FBidSold = 'Sold' then
  begin
    Self.Caption := 'Sold Breakdown';
    pnlSoldPanel.Visible := True;
    cdsSoldBreakdown.Close;
    datSoldBreakdown.Parameters.ParamByName('JobID').Value := FJobID;
    cdsSoldBreakdown.Open;
    SoldLockdown(cdsSoldBreakdown.RecordCount = 0);
  end;
  ToolBar1.SetFocus;
end;

procedure TfrmBidSoldBreakdown.SoldLockdown(const aNo: boolean);
begin
  edtSoldJobMargin.Enabled := aNo;
  edtSoldLF.Enabled := aNo;
  edtSoldRevision.Enabled := aNo;
  edtSoldCabinets.Enabled := aNo;
  edtSoldFeatures.Enabled := aNo;
  edtSoldHandling.Enabled := aNo;
  edtSoldFactoryFinish.Enabled := aNo;
  edtSoldTotalAmount.Enabled := aNo;
end;

procedure TfrmBidSoldBreakdown.BidLockdown(const aNo: boolean);
begin
  edtBidJobMargin.Enabled := aNo;
  edtBidLF.Enabled := aNo;
  edtBidRevision.Enabled := aNo;
  edtBidCabinets.Enabled := aNo;
  edtBidFeatures.Enabled := aNo;
  edtBidHandling.Enabled := aNo;
  edtBidFactoryFinish.Enabled := aNo;
  edtBidTotalAmount.Enabled := aNo;
end;

end.
