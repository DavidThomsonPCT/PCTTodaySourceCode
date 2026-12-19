unit ufrmWindowBidSoldFinalized;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit, cxMaskEdit,
  cxCalendar, cxTextEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxLabel, Data.DB, Data.Win.ADODB, Datasnap.DBClient,
  Datasnap.Provider, System.UITypes;

type
  TfrmWindowBidSoldFinalized = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    btnGold: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlAppBid: TJvCaptionPanel;
    Label33: TLabel;
    Label26: TLabel;
    Label29: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label141: TLabel;
    edtAppRequestedBy: TcxDBTextEdit;
    edtAppRequestedDate: TcxDBDateEdit;
    edtAppCompleteDate: TcxDBDateEdit;
    edtAppCompleteBy: TcxDBTextEdit;
    edtAppBidSentBy: TcxDBTextEdit;
    edtAppBidSentDate: TcxDBDateEdit;
    edtAppBidSentAmount: TcxDBCurrencyEdit;
    edtAppPriceScheduleID: TcxDBLookupComboBox;
    edtAppSalesProbability: TcxDBComboBox;
    pnlAppSold: TJvCaptionPanel;
    Label85: TcxLabel;
    edtAppSoldBy: TcxDBTextEdit;
    Label86: TcxLabel;
    edtAppSoldDate: TcxDBDateEdit;
    Label70: TcxLabel;
    edtAppSoldAmount: TcxDBCurrencyEdit;
    pnlAppFinal: TJvCaptionPanel;
    edtAppFinalizedBy: TcxDBTextEdit;
    edtAppFinalizedDate: TcxDBDateEdit;
    edtAppFinalizedAmount: TcxDBCurrencyEdit;
    Label95: TcxLabel;
    Label96: TcxLabel;
    Label90: TcxLabel;
    dsWindowJobs: TDataSource;
    qryAppPriceSchedule: TADODataSet;
    dsAppPriceSchedule: TDataSource;
    qryAppCurrentPriceSchedule: TADODataSet;
    qryJobInfo: TADODataSet;
    qryAllowProductLines: TADODataSet;
    datWindowJobs: TADODataSet;
    dspWindowJobs: TDataSetProvider;
    cdsWindowJobs: TClientDataSet;
    cdsWindowJobsCalcTotalContract: TCurrencyField;
    cdsWindowJobsContractLessDiscount: TCurrencyField;
    cdsWindowJobsContractDiff: TCurrencyField;
    qryBillingContact: TADODataSet;
    dsBillingContact: TDataSource;
    Label15: TLabel;
    edtBillingContactID: TcxDBLookupComboBox;
    Label2: TLabel;
    edtProductAmount: TcxDBCurrencyEdit;
    Label3: TLabel;
    edtSalesTaxAmount: TcxDBCurrencyEdit;
    Label4: TLabel;
    edtFreightAmount: TcxDBCurrencyEdit;
    Label5: TLabel;
    edtInstallAmount: TcxDBCurrencyEdit;
    Label6: TLabel;
    edtTotalContract: TcxDBCurrencyEdit;
    edtDifference: TcxDBCurrencyEdit;
    Label7: TLabel;
    edtDiscountAmount: TcxDBCurrencyEdit;
    ToolButton4: TToolButton;
    btnSilver: TToolButton;
    cdsWindowJobsID: TAutoIncField;
    cdsWindowJobsJobID: TIntegerField;
    cdsWindowJobsRequested_By: TWideStringField;
    cdsWindowJobsRequested_Date: TDateTimeField;
    cdsWindowJobsComplete_By: TWideStringField;
    cdsWindowJobsComplete_Date: TDateTimeField;
    cdsWindowJobsBidSent_By: TWideStringField;
    cdsWindowJobsBidSent_Date: TDateTimeField;
    cdsWindowJobsSalesProbability: TStringField;
    cdsWindowJobsBidSent_Amount: TBCDField;
    cdsWindowJobsPriceScheduleID: TIntegerField;
    cdsWindowJobsSold_By: TWideStringField;
    cdsWindowJobsSold_Date: TDateTimeField;
    cdsWindowJobsBid_Revision: TIntegerField;
    cdsWindowJobsSold_Amount: TBCDField;
    cdsWindowJobsBillingContactID: TIntegerField;
    cdsWindowJobsFinalized_By: TWideStringField;
    cdsWindowJobsFinalized_Date: TDateTimeField;
    cdsWindowJobsSold_Revision: TIntegerField;
    cdsWindowJobsFinalized_Amount: TBCDField;
    cdsWindowJobsProductAmount: TBCDField;
    cdsWindowJobsSalesTaxAmount: TBCDField;
    cdsWindowJobsFreightAmount: TBCDField;
    cdsWindowJobsInstallAmount: TBCDField;
    cdsWindowJobsDesignFees: TBCDField;
    cdsWindowJobsDiscountAmount: TBCDField;
    Label1: TcxLabel;
    edtAppBidRevision: TcxDBCurrencyEdit;
    cxLabel1: TcxLabel;
    edtAppSoldRevision: TcxDBCurrencyEdit;
    Label8: TLabel;
    cdsWindowJobsBidDue_Date: TDateTimeField;
    edtBidDueDate: TcxDBDateEdit;
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datWindowNewRecord(DataSet: TDataSet);
    procedure datWindowBeforePost(DataSet: TDataSet);
    procedure edtAppRequestedDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtAppRequestedDatePropertiesCloseUp(Sender: TObject);
    procedure edtAppCompleteDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtAppCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtAppBidSentDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtAppBidSentDatePropertiesCloseUp(Sender: TObject);
    procedure btnGoldClick(Sender: TObject);
    procedure edtAppSoldDatePropertiesCloseUp(Sender: TObject);
    procedure edtAppFinalizedDatePropertiesCloseUp(Sender: TObject);
    procedure cdsWindowJobsBeforePost(DataSet: TDataSet);
    procedure cdsWindowJobsCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    FJobID: integer;
    FUserID: string;
    HasWindowBid: boolean;
    FAllowWindow: boolean;
    FIsAdmin: boolean;
    FShowFinalized: boolean;
    FShowSold: boolean;
    FShowBid: boolean;
    function DateBackDated(const aDate: TDateTime): Boolean;
    function CurrentAppPriceScheduleID() : integer;
    procedure WindowLockdown;
    procedure GetWindowData;
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
    property IsAdmin: boolean read FIsAdmin write FIsAdmin;
    property ShowBid: boolean read FShowBid write FShowBid;
    property ShowSold: boolean read FShowSold write FShowSold;
    property ShowFinalized: boolean read FShowFinalized write FShowFinalized;
  end;

var
  frmWindowBidSoldFinalized: TfrmWindowBidSoldFinalized;

implementation

{$R *.dfm}

uses udmProductLines;

procedure TfrmWindowBidSoldFinalized.acCancelExecute(Sender: TObject);
begin
  if cdsWindowJobs.State in [dsEdit, dsInsert] then cdsWindowJobs.Cancel;
  if cdsWindowJobs.ChangeCount > 0 then cdsWindowJobs.CancelUpdates;
end;

procedure TfrmWindowBidSoldFinalized.acSaveExecute(Sender: TObject);
begin
  if cdsWindowJobs.State in [dsEdit, dsInsert] then cdsWindowJobs.Post;
  if cdsWindowJobs.ChangeCount > 0 then cdsWindowJobs.ApplyUpdates(0);
end;

procedure TfrmWindowBidSoldFinalized.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := cdsWindowJobs.Active
    and (cdsWindowJobs.State in [dsEdit, dsInsert]) and (cdsWindowJobs.RecordCount > 0);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmWindowBidSoldFinalized.WindowLockdown;
begin
  edtAppSalesProbability.Enabled := HasWindowBid;
  edtAppPriceScheduleID.Enabled := HasWindowBid;
  edtBillingContactID.Enabled := HasWindowBid;

  //Bid
  edtAppBidSentAmount.Enabled :=
      HasWindowBid and (cdsWindowJobs.FieldByName('BidSent_Amount').IsNull or btnGold.Down);
//  edtAppRequestedDate.Enabled := edtAppBidSentAmount.Enabled;
//  edtAppCompleteDate.Enabled := edtAppBidSentAmount.Enabled;
//  edtAppBidSentDate.Enabled := edtAppBidSentAmount.Enabled;
//  edtAppBidRevision.Enabled := edtAppBidSentAmount.Enabled;

  //Sold
  edtAppSoldAmount.Enabled :=
      (cdsWindowJobs.FieldByName('Sold_Amount').IsNull or
       (btnSilver.Down or btnGold.Down)) or
        (not(cdsWindowJobs.FieldByName('Sold_Amount').IsNull) and
          btnGold.Down);
  edtAppSoldDate.Enabled := edtAppSoldAmount.Enabled;
  edtAppSoldRevision.Enabled := edtAppSoldAmount.Enabled;

  //Finalized
  edtAppFinalizedAmount.Enabled := (cdsWindowJobs.FieldByName('Finalized_Amount').IsNull and btnGold.Down);
  edtAppFinalizedDate.Enabled := edtAppFinalizedAmount.Enabled;
  edtProductAmount.Enabled := edtAppFinalizedAmount.Enabled;
  edtSalesTaxAmount.Enabled := edtAppFinalizedAmount.Enabled;
  edtFreightAmount.Enabled := edtAppFinalizedAmount.Enabled;
  edtInstallAmount.Enabled := edtAppFinalizedAmount.Enabled;
  edtDiscountAmount.Enabled := edtAppFinalizedAmount.Enabled;
end;

procedure TfrmWindowBidSoldFinalized.btnGoldClick(Sender: TObject);
begin
  WindowLockdown;
end;

procedure TfrmWindowBidSoldFinalized.cdsWindowJobsBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('CalcTotalContract').AsCurrency <> 0 then
  begin
    if DataSet.FieldByName('CalcTotalContract').AsCurrency <> DataSet.FieldByName('Finalized_Amount').AsCurrency then
    begin
      MessageDlg('Finalized Amount does not match Contract Amount.', mtError, [mbOK], 0);
      Abort;
    end;
  end;
end;

procedure TfrmWindowBidSoldFinalized.cdsWindowJobsCalcFields(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('CalcTotalContract').AsCurrency :=
  	DataSet.FieldByName('ProductAmount').AsCurrency +
	    DataSet.FieldByName('SalesTaxAmount').AsCurrency +
      	DataSet.FieldByName('FreightAmount').AsCurrency +
        	DataSet.FieldByName('InstallAmount').AsCurrency -
            DataSet.FieldByName('DiscountAmount').AsCurrency;

  DataSet.FieldByName('ContractLessDiscount').AsCurrency :=
  	(DataSet.FieldByName('ProductAmount').AsCurrency +
	    DataSet.FieldByName('SalesTaxAmount').AsCurrency +
      	DataSet.FieldByName('FreightAmount').AsCurrency +
        	DataSet.FieldByName('InstallAmount').AsCurrency);

  DataSet.FieldByName('ContractDiff').AsCurrency :=
    DataSet.FieldByName('Finalized_Amount').AsCurrency - DataSet.FieldByName('CalcTotalContract').AsCurrency;

  if DataSet.FieldByName('CalcTotalContract').AsCurrency <> DataSet.FieldByName('Finalized_Amount').AsCurrency then
    edtTotalContract.StyleDisabled.Color := clRed
  else
    edtTotalContract.StyleDisabled.Color := clBtnFace;
end;

procedure TfrmWindowBidSoldFinalized.GetWindowData;
begin
  cdsWindowJobs.Close;
  datWindowJobs.Parameters.ParamByName('JobID').Value := FJobID;
  cdsWindowJobs.Open;
  HasWindowBid := cdsWindowJobs.RecordCount = 1;
end;

function TfrmWindowBidSoldFinalized.CurrentAppPriceScheduleID: integer;
begin
  Result := 0;
  qryAppCurrentPriceSchedule.Close;
  qryAppCurrentPriceSchedule.Open;
  if qryAppCurrentPriceSchedule.RecordCount = 1 then
    Result := qryAppCurrentPriceSchedule.FieldByName('ID').AsInteger;
  qryAppCurrentPriceSchedule.Close;
end;

procedure TfrmWindowBidSoldFinalized.datWindowBeforePost(
  DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('BidSent_Date').IsNull) then
  begin
    if DataSet.FieldByName('OriginalBid_Date').IsNull then
      DataSet.FieldByName('OriginalBid_Date').AsDateTime :=
        DataSet.FieldByName('BidSent_Date').AsDateTime;
  end;
end;

procedure TfrmWindowBidSoldFinalized.datWindowNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedIn_By').AsString := FUserID;
  DataSet.FieldByName('LoggedIn_Date').AsDateTime := Now;
  DataSet.FieldByName('AccountManagerID').AsInteger := qryJobInfo.FieldByName('AccountManagerID').AsInteger;
end;

function TfrmWindowBidSoldFinalized.DateBackDated(
  const aDate: TDateTime): Boolean;
begin
  Result := aDate < Date;
end;

procedure TfrmWindowBidSoldFinalized.edtAppBidSentDatePropertiesCloseUp(
  Sender: TObject);
begin
  if cdsWindowJobs.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppBidSentDate.Text) = 0 then
      cdsWindowJobs.FieldByName('BidSent_By').Clear
    else
      cdsWindowJobs.FieldByName('BidSent_By').AsString := FUserID;

    if cdsWindowJobs.FieldByName('PriceScheduleID').IsNull then
    begin
      cdsWindowJobs.FieldByName('PriceScheduleID').AsInteger := CurrentAppPriceScheduleID();
    end;
  end;
end;

procedure TfrmWindowBidSoldFinalized.edtAppBidSentDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
        edtAppBidSentDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmWindowBidSoldFinalized.edtAppCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if cdsWindowJobs.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppCompleteDate.Text) = 0 then
      cdsWindowJobs.FieldByName('Complete_By').Clear
    else
      cdsWindowJobs.FieldByName('Complete_By').AsString := FUserID;
  end;
end;

procedure TfrmWindowBidSoldFinalized.edtAppCompleteDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  inherited;
  if IsAdmin then
    exit;
  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
        edtAppCompleteDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmWindowBidSoldFinalized.edtAppFinalizedDatePropertiesCloseUp(
  Sender: TObject);
begin
  if cdsWindowJobs.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppFinalizedDate.Text) = 0 then
      cdsWindowJobs.FieldByName('Finalized_By').Clear
    else
      cdsWindowJobs.FieldByName('Finalized_By').AsString := FUserID;
  end;
end;

procedure TfrmWindowBidSoldFinalized.edtAppRequestedDatePropertiesCloseUp(
  Sender: TObject);
begin
  if cdsWindowJobs.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppRequestedDate.Text) = 0 then
      cdsWindowJobs.FieldByName('Requested_By').Clear
    else
      cdsWindowJobs.FieldByName('Requested_By').AsString := FUserID;
  end;
end;

procedure TfrmWindowBidSoldFinalized.edtAppRequestedDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  inherited;
  if FIsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
        edtAppRequestedDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmWindowBidSoldFinalized.edtAppSoldDatePropertiesCloseUp(
  Sender: TObject);
begin
  if cdsWindowJobs.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppSoldDate.Text) = 0 then
      cdsWindowJobs.FieldByName('Sold_By').Clear
    else
      cdsWindowJobs.FieldByName('Sold_By').AsString := FUserID;
  end;
end;

procedure TfrmWindowBidSoldFinalized.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsWindowJobs.State in [dsEdit, dsInsert] then cdsWindowJobs.Post;
  if cdsWindowJobs.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsWindowJobs.ApplyUpdates(0)
    else
      cdsWindowJobs.CancelUpdates;
  end;
end;

procedure TfrmWindowBidSoldFinalized.FormShow(Sender: TObject);
begin
  qryAllowProductLines.Close;
  qryAllowProductLines.Parameters.ParamByName('UserID').Value := FUserID;
  qryAllowProductLines.Open;
  if qryAllowProductLines.RecordCount = 1 then
    FAllowWindow := qryAllowProductLines.FieldByName('AllowWindowCovering').AsBoolean;
  qryAllowProductLines.Close;

  qryAppPriceSchedule.Close;
  qryAppPriceSchedule.Open;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryBillingContact.Close;
  qryBillingContact.Parameters.ParamByName('JobID').Value := FJobID;
  qryBillingContact.Open;

  GetWindowData;
  WindowLockdown;
end;

end.
