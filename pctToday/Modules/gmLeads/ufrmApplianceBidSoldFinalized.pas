unit ufrmApplianceBidSoldFinalized;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit, cxMaskEdit,
  cxCalendar, cxTextEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxLabel, Data.DB, Data.Win.ADODB, Datasnap.DBClient,
  Datasnap.Provider, System.UITypes, dxUIAClasses;

type
  TfrmApplianceBidSoldFinalized = class(TForm)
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
    Label1: TcxLabel;
    edtAppSoldRevision: TcxDBCurrencyEdit;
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
    dsApplianceJobs: TDataSource;
    qryAppPriceSchedule: TADODataSet;
    dsAppPriceSchedule: TDataSource;
    qryAppCurrentPriceSchedule: TADODataSet;
    qryJobInfo: TADODataSet;
    qryAllowProductLines: TADODataSet;
    datApplianceJobs: TADODataSet;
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
    Label9: TLabel;
    edtContractLessDiscount: TcxDBCurrencyEdit;
    ToolButton4: TToolButton;
    btnSilver: TToolButton;
    cxLabel1: TcxLabel;
    edtAppBidRevision: TcxDBCurrencyEdit;
    Label8: TLabel;
    edtBidDueDate: TcxDBDateEdit;
    qrySetAccess: TADODataSet;
    datApplianceJobsApp_Job_ID: TAutoIncField;
    datApplianceJobsID: TIntegerField;
    datApplianceJobsJobID: TIntegerField;
    datApplianceJobsLoggedIn_By: TWideStringField;
    datApplianceJobsLoggedIn_Date: TDateTimeField;
    datApplianceJobsOriginalBid_Date: TDateTimeField;
    datApplianceJobsOrginalBid_Amount: TBCDField;
    datApplianceJobsRequested_By: TWideStringField;
    datApplianceJobsRequested_Date: TDateTimeField;
    datApplianceJobsComplete_By: TWideStringField;
    datApplianceJobsComplete_Date: TDateTimeField;
    datApplianceJobsBidDue_Date: TDateTimeField;
    datApplianceJobsBidSent_By: TWideStringField;
    datApplianceJobsBidSent_Date: TDateTimeField;
    datApplianceJobsBidSent_Amount: TBCDField;
    datApplianceJobsBid_By: TWideStringField;
    datApplianceJobsBid_Date: TDateTimeField;
    datApplianceJobsBid_Amount: TBCDField;
    datApplianceJobsBid_Revision: TIntegerField;
    datApplianceJobsSold_By: TWideStringField;
    datApplianceJobsSold_Date: TDateTimeField;
    datApplianceJobsSold_Amount: TBCDField;
    datApplianceJobsSold_Revision: TIntegerField;
    datApplianceJobsFinalized_By: TWideStringField;
    datApplianceJobsFinalized_Date: TDateTimeField;
    datApplianceJobsFinalized_Amount: TBCDField;
    datApplianceJobsDeposit_Invoiced: TDateTimeField;
    datApplianceJobsDeposit_Received: TDateTimeField;
    datApplianceJobsDeposit_Amount: TBCDField;
    datApplianceJobsOrder_Number: TWideStringField;
    datApplianceJobsOrdered_Date: TDateTimeField;
    datApplianceJobsOrderConfirmed_Date: TDateTimeField;
    datApplianceJobsOrderComplete_Date: TDateTimeField;
    datApplianceJobsOrderComplete_By: TWideStringField;
    datApplianceJobsOrderPO_Num: TIntegerField;
    datApplianceJobsOrderPO_Amount: TBCDField;
    datApplianceJobsMaterials_Scheduled_Date: TDateTimeField;
    datApplianceJobsMaterials_Received_Date: TDateTimeField;
    datApplianceJobsMaterials_Received_By: TWideStringField;
    datApplianceJobsInstallQuote_Sent: TDateTimeField;
    datApplianceJobsInstallQuote_Received: TDateTimeField;
    datApplianceJobsInstallPO_Num: TIntegerField;
    datApplianceJobsInstallPO_Amount: TBCDField;
    datApplianceJobsSiteInspection_Scheduled: TDateTimeField;
    datApplianceJobsSiteInspection_Complete: TDateTimeField;
    datApplianceJobsSiteIssues_Count: TIntegerField;
    datApplianceJobsSiteIssues_Sent: TDateTimeField;
    datApplianceJobsSiteIssues_Complete: TDateTimeField;
    datApplianceJobsDeliveryInstall_Scheduled: TDateTimeField;
    datApplianceJobsDeliveryInstall_Complete: TDateTimeField;
    datApplianceJobsDeliveryInstall_By: TWideStringField;
    datApplianceJobsDeliveryInstall_Comments: TStringField;
    datApplianceJobsInstallStart_Date: TDateTimeField;
    datApplianceJobsInstallStart_By: TWideStringField;
    datApplianceJobsInstallInspected_Scheduled: TDateTimeField;
    datApplianceJobsInstallInspected_Complete: TDateTimeField;
    datApplianceJobsInstallInspected_By: TWideStringField;
    datApplianceJobsSentToContractor: TDateTimeField;
    datApplianceJobsReceivedByContractor: TDateTimeField;
    datApplianceJobsLostBid_Date: TDateTimeField;
    datApplianceJobsLostBid_Reason: TWideStringField;
    datApplianceJobsLostBid_Detail: TWideStringField;
    datApplianceJobsLostBid_AwardedTo: TWideStringField;
    datApplianceJobsLostBid_Comments: TWideStringField;
    datApplianceJobsReviewPM_Date: TDateTimeField;
    datApplianceJobsPaySent_Date: TDateTimeField;
    datApplianceJobsPaySent_Closed: TDateTimeField;
    datApplianceJobsPayReceived_Date: TDateTimeField;
    datApplianceJobsPayReceived_Closed: TDateTimeField;
    datApplianceJobsTargetGreenFolder_Complete: TDateTimeField;
    datApplianceJobsTargetDelivery_Date: TDateTimeField;
    datApplianceJobsTarget_Finalized_Amount: TBCDField;
    datApplianceJobsTarget_Final_LF: TIntegerField;
    datApplianceJobsGreenFolder_Complete: TDateTimeField;
    datApplianceJobsLostSale_Date: TDateTimeField;
    datApplianceJobsLostSale_Reason: TWideStringField;
    datApplianceJobsLostSale_Detail: TWideStringField;
    datApplianceJobsLostSale_AwardedTo: TWideStringField;
    datApplianceJobsLostSale_Comments: TWideStringField;
    datApplianceJobsStage: TStringField;
    datApplianceJobsClosed_Date: TDateTimeField;
    datApplianceJobsClosed_By: TWideStringField;
    datApplianceJobsPreBill_Sent: TDateTimeField;
    datApplianceJobsFinal_Invoice: TDateTimeField;
    datApplianceJobsClosed_By_Payment: TDateTimeField;
    datApplianceJobsClosedByPaymentUser: TWideStringField;
    datApplianceJobsClosedByPaymentDate: TDateTimeField;
    datApplianceJobsDiscountAmount: TBCDField;
    datApplianceJobsSalesTaxAmount: TBCDField;
    datApplianceJobsMaterials_Delivered: TDateTimeField;
    datApplianceJobsFreightAmount: TBCDField;
    datApplianceJobsInstallAmount: TBCDField;
    datApplianceJobsProductAmount: TBCDField;
    datApplianceJobsOrder_Requested_Date: TDateTimeField;
    datApplianceJobsOrder_Available_Date: TDateTimeField;
    datApplianceJobsRebate_Sent: TDateTimeField;
    datApplianceJobsRebate_Comment: TWideStringField;
    datApplianceJobsSpiff_Sent: TDateTimeField;
    datApplianceJobsSpiff_Amount: TBCDField;
    datApplianceJobsSpiff_Received: TDateTimeField;
    datApplianceJobsSpiff_Comment: TWideStringField;
    datApplianceJobsClosed_By_Rebate: TDateTimeField;
    datApplianceJobsPriceScheduleID: TIntegerField;
    datApplianceJobsDescription: TMemoField;
    datApplianceJobsSalesRep: TWideStringField;
    datApplianceJobsSalesProbability: TStringField;
    datApplianceJobsBillingContactID: TIntegerField;
    datApplianceJobsWeeksFromCabDelvToAppDelv: TBCDField;
    datApplianceJobsAccountManagerID: TIntegerField;
    datApplianceJobsClosedBidDetailID: TIntegerField;
    datApplianceJobsClosedSaleDetailID: TIntegerField;
    datApplianceJobsCompetitorID: TIntegerField;
    datApplianceJobsServicesProvidedID: TIntegerField;
    datApplianceJobsInHouseLabor: TBooleanField;
    datApplianceJobsInHouseBy: TWideStringField;
    datApplianceJobsInHouseDate: TDateTimeField;
    datApplianceJobsJobReviewDate: TDateTimeField;
    datApplianceJobsJobReviewBy: TWideStringField;
    datApplianceJobsJobReviewComments: TMemoField;
    datApplianceJobsMarginPOComplete: TFloatField;
    datApplianceJobsCOD: TBCDField;
    datApplianceJobsContractDiff: TCurrencyField;
    datApplianceJobsContractLessDiscount: TCurrencyField;
    datApplianceJobsCalcTotalContract: TCurrencyField;
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datApplianceNewRecord(DataSet: TDataSet);
    procedure datApplianceBeforePost(DataSet: TDataSet);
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
    procedure btnSilverClick(Sender: TObject);
    procedure datApplianceJobsBeforePost(DataSet: TDataSet);
    procedure datApplianceJobsCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    FJobID: integer;
    FUserID: string;
    HasApplianceBid: boolean;
    FAllowAppliance: boolean;
    FIsAdmin: boolean;
    FShowFinalized: boolean;
    FShowSold: boolean;
    FShowBid: boolean;
    function DateBackDated(const aDate: TDateTime): Boolean;
    function CurrentAppPriceScheduleID() : integer;
    procedure ApplianceLockdown;
    procedure GetApplianceData;
    procedure SetAccess;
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
  frmApplianceBidSoldFinalized: TfrmApplianceBidSoldFinalized;

implementation

{$R *.dfm}

uses udmProductLines;

procedure TfrmApplianceBidSoldFinalized.acCancelExecute(Sender: TObject);
begin
  if datApplianceJobs.State in [dsEdit, dsInsert] then datApplianceJobs.Cancel;
//  if cdsApplianceJobs.ChangeCount > 0 then cdsApplianceJobs.CancelUpdates;
end;

procedure TfrmApplianceBidSoldFinalized.acSaveExecute(Sender: TObject);
begin
  if datApplianceJobs.State in [dsEdit, dsInsert] then datApplianceJobs.Post;
//  if cdsApplianceJobs.ChangeCount > 0 then cdsApplianceJobs.ApplyUpdates(0);
end;

procedure TfrmApplianceBidSoldFinalized.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datApplianceJobs.Active
    and (datApplianceJobs.State in [dsEdit, dsInsert]);// and (cdsApplianceJobs.RecordCount > 0);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmApplianceBidSoldFinalized.ApplianceLockdown;
begin

  edtAppSalesProbability.Enabled := HasApplianceBid;
  edtAppPriceScheduleID.Enabled := HasApplianceBid;
  edtBillingContactID.Enabled := HasApplianceBid;

  //Bid
  edtAppBidSentAmount.Enabled := True;
//  edtAppRequestedDate.Enabled := edtAppBidSentAmount.Enabled;
//  edtAppCompleteDate.Enabled := edtAppBidSentAmount.Enabled;
//  edtAppBidSentDate.Enabled := edtAppBidSentAmount.Enabled;
  edtAppBidRevision.Enabled := edtAppBidSentAmount.Enabled;

  //Sold
  edtAppSoldAmount.Enabled := (btnSilver.Down) or (btnGold.Down);
  edtAppSoldDate.Enabled := edtAppSoldAmount.Enabled;
  edtAppSoldRevision.Enabled := edtAppSoldAmount.Enabled;

  //Finalized
  edtAppFinalizedAmount.Enabled := (datApplianceJobs.FieldByName('Finalized_Amount').IsNull and btnGold.Down);
  edtAppFinalizedDate.Enabled :=  (datApplianceJobs.FieldByName('Finalized_Amount').IsNull and btnGold.Down);
  edtProductAmount.Enabled :=  (datApplianceJobs.FieldByName('ProductAmount').IsNull and btnGold.Down);
  edtSalesTaxAmount.Enabled :=  (datApplianceJobs.FieldByName('SalesTaxAmount').IsNull and btnGold.Down);
  edtFreightAmount.Enabled :=  (datApplianceJobs.FieldByName('FreightAmount').IsNull and btnGold.Down);
  edtInstallAmount.Enabled :=  (datApplianceJobs.FieldByName('InstallAmount').IsNull and btnGold.Down);
  edtBillingContactID.Enabled :=  (datApplianceJobs.FieldByName('InstallAmount').IsNull and btnGold.Down);
end;

procedure TfrmApplianceBidSoldFinalized.btnGoldClick(Sender: TObject);
begin
  ApplianceLockdown;
end;

procedure TfrmApplianceBidSoldFinalized.btnSilverClick(Sender: TObject);
begin
  ApplianceLockdown;
end;

procedure TfrmApplianceBidSoldFinalized.GetApplianceData;
begin
  datApplianceJobs.Close;
  datApplianceJobs.Parameters.ParamByName('JobID').Value := FJobID;
  datApplianceJobs.Open;
  HasApplianceBid := datApplianceJobs.RecordCount = 1;
end;

procedure TfrmApplianceBidSoldFinalized.SetAccess;
begin
  qrySetAccess.Close;
  qrySetAccess.Parameters.ParamByName('UserID').Value := FUserID;
  qrySetAccess.Open;
  if qrySetAccess.RecordCount = 1 then
  begin
    btnSilver.Enabled :=
      (qrySetAccess.FieldByName('AllowAppSilver').AsBoolean) or (qrySetAccess.FieldByName('AllowAppGold').AsBoolean);
    btnGold.Enabled := (qrySetAccess.FieldByName('AllowAppGold').AsBoolean);
  end;
  qrySetAccess.Close;
end;

function TfrmApplianceBidSoldFinalized.CurrentAppPriceScheduleID: integer;
begin
  Result := 0;
  qryAppCurrentPriceSchedule.Close;
  qryAppCurrentPriceSchedule.Open;
  if qryAppCurrentPriceSchedule.RecordCount = 1 then
    Result := qryAppCurrentPriceSchedule.FieldByName('ID').AsInteger;
  qryAppCurrentPriceSchedule.Close;
end;

procedure TfrmApplianceBidSoldFinalized.datApplianceBeforePost(
  DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('BidSent_Date').IsNull) then
  begin
    if DataSet.FieldByName('OriginalBid_Date').IsNull then
      DataSet.FieldByName('OriginalBid_Date').AsDateTime :=
        DataSet.FieldByName('BidSent_Date').AsDateTime;
  end;
end;

procedure TfrmApplianceBidSoldFinalized.datApplianceJobsBeforePost(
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

procedure TfrmApplianceBidSoldFinalized.datApplianceJobsCalcFields(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('CalcTotalContract').AsCurrency :=
  	DataSet.FieldByName('ProductAmount').AsCurrency +
	    DataSet.FieldByName('SalesTaxAmount').AsCurrency +
      	DataSet.FieldByName('FreightAmount').AsCurrency +
        	DataSet.FieldByName('InstallAmount').AsCurrency;

  DataSet.FieldByName('ContractLessDiscount').AsCurrency :=
  	(DataSet.FieldByName('ProductAmount').AsCurrency +
	    DataSet.FieldByName('SalesTaxAmount').AsCurrency +
      	DataSet.FieldByName('FreightAmount').AsCurrency +
        	DataSet.FieldByName('InstallAmount').AsCurrency) -
            DataSet.FieldByName('DiscountAmount').AsCurrency;

  DataSet.FieldByName('ContractDiff').AsCurrency :=
    DataSet.FieldByName('Finalized_Amount').AsCurrency - DataSet.FieldByName('CalcTotalContract').AsCurrency;

  if DataSet.FieldByName('CalcTotalContract').AsCurrency <> DataSet.FieldByName('Finalized_Amount').AsCurrency then
    edtTotalContract.StyleDisabled.Color := clRed
  else
    edtTotalContract.StyleDisabled.Color := clBtnFace;
end;

procedure TfrmApplianceBidSoldFinalized.datApplianceNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedIn_By').AsString := FUserID;
  DataSet.FieldByName('LoggedIn_Date').AsDateTime := Now;
  DataSet.FieldByName('AccountManagerID').AsInteger := qryJobInfo.FieldByName('AccountManagerID').AsInteger;
end;

function TfrmApplianceBidSoldFinalized.DateBackDated(
  const aDate: TDateTime): Boolean;
begin
  Result := aDate < Date;
end;

procedure TfrmApplianceBidSoldFinalized.edtAppBidSentDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datApplianceJobs.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppBidSentDate.Text) = 0 then
      datApplianceJobs.FieldByName('BidSent_By').Clear
    else
      datApplianceJobs.FieldByName('BidSent_By').AsString := FUserID;

    if datApplianceJobs.FieldByName('PriceScheduleID').IsNull then
    begin
      datApplianceJobs.FieldByName('PriceScheduleID').AsInteger := CurrentAppPriceScheduleID();
    end;
  end;
end;

procedure TfrmApplianceBidSoldFinalized.edtAppBidSentDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  tmpDate: TDateTime;
begin
//  if IsAdmin then exit;
//
//  if Length(VarToStr(DisplayValue)) > 0 then
//  begin
//    tmpDate := VarToDateTime(DisplayValue);
//    if Length(VarToStr(DisplayValue)) > 0 then
//    begin
//      if DateBackDated(tmpDate) then
//      begin
//        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
//        edtAppBidSentDate.SetFocus;
//      end;
//    end;
//  end;
end;

procedure TfrmApplianceBidSoldFinalized.edtAppCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datApplianceJobs.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppCompleteDate.Text) = 0 then
      datApplianceJobs.FieldByName('Complete_By').Clear
    else
      datApplianceJobs.FieldByName('Complete_By').AsString := FUserID;
  end;
end;

procedure TfrmApplianceBidSoldFinalized.edtAppCompleteDatePropertiesValidate(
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

procedure TfrmApplianceBidSoldFinalized.edtAppFinalizedDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datApplianceJobs.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppFinalizedDate.Text) = 0 then
      datApplianceJobs.FieldByName('Finalized_By').Clear
    else
      datApplianceJobs.FieldByName('Finalized_By').AsString := FUserID;
  end;
end;

procedure TfrmApplianceBidSoldFinalized.edtAppRequestedDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datApplianceJobs.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppRequestedDate.Text) = 0 then
      datApplianceJobs.FieldByName('Requested_By').Clear
    else
      datApplianceJobs.FieldByName('Requested_By').AsString := FUserID;
  end;
end;

procedure TfrmApplianceBidSoldFinalized.edtAppRequestedDatePropertiesValidate(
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

procedure TfrmApplianceBidSoldFinalized.edtAppSoldDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datApplianceJobs.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppSoldDate.Text) = 0 then
      datApplianceJobs.FieldByName('Sold_By').Clear
    else
      datApplianceJobs.FieldByName('Sold_By').AsString := FUserID;
  end;
end;

procedure TfrmApplianceBidSoldFinalized.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datApplianceJobs.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datApplianceJobs.Post
    else
      datApplianceJobs.Cancel;
  end;

//  if cdsApplianceJobs.State in [dsEdit, dsInsert] then cdsApplianceJobs.Post;
//  if cdsApplianceJobs.ChangeCount > 0 then
//  begin
//    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
//      cdsApplianceJobs.ApplyUpdates(0)
//    else
//      cdsApplianceJobs.CancelUpdates;
//  end;
end;

procedure TfrmApplianceBidSoldFinalized.FormShow(Sender: TObject);
begin
  qryAllowProductLines.Close;
  qryAllowProductLines.Parameters.ParamByName('UserID').Value := FUserID;
  qryAllowProductLines.Open;
  if qryAllowProductLines.RecordCount = 1 then
    FAllowAppliance := qryAllowProductLines.FieldByName('AllowAppliance').AsBoolean;
  qryAllowProductLines.Close;

  qryAppPriceSchedule.Close;
  qryAppPriceSchedule.Open;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryBillingContact.Close;
  qryBillingContact.Parameters.ParamByName('JobID').Value := FJobID;
  qryBillingContact.Open;

  SetAccess;

  GetApplianceData;
  ApplianceLockdown;
end;

end.
