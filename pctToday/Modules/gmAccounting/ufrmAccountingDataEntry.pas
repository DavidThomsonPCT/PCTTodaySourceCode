unit ufrmAccountingDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxGraphics, cxDropDownEdit, cxMaskEdit, cxCalendar, cxDBEdit, cxCurrencyEdit,
  cxTextEdit, cxControls, cxContainer, cxEdit, cxLabel, StdCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxMemo, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Mask, JvExMask, JvToolEdit, JvMaskEdit,
  JvCheckedMaskEdit, JvDatePickerEdit, JvDBDatePickerEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Data.Win.ADODB, System.Actions, Vcl.ActnList,
  Vcl.Buttons, System.StrUtils, dxUIAClasses, cxCheckBox, cxButtons,
  udmAccounting;

type
  TfrmAccountingDataEntry = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    tvFollowUp: TcxGridDBTableView;
    lvFollowUp: TcxGridLevel;
    grdFollowUp: TcxGrid;
    tvFollowUpdatelogged: TcxGridDBColumn;
    tvFollowUpuserlogged: TcxGridDBColumn;
    tvFollowUpContact: TcxGridDBColumn;
    tvFollowUpwhy: TcxGridDBColumn;
    tvFollowUpchangeto: TcxGridDBColumn;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    datAppliance: TADODataSet;
    dsProductLine: TDataSource;
    datCounterTop: TADODataSet;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    datCabinets: TADODataSet;
    dsCabinets: TDataSource;
    datFollowUp: TADODataSet;
    dsFollowUp: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datContractor: TADODataSet;
    dsContractor: TDataSource;
    pnlProductLine: TJvCaptionPanel;
    Label8: TLabel;
    Label9: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label14: TLabel;
    edtPLDepositReceived: TcxDBDateEdit;
    edtPLDepsoitAmount: TcxDBCurrencyEdit;
    edtPLDepositInvoiced: TcxDBDateEdit;
    edtPLDeliveryInstallComments: TcxDBMemo;
    edtPLPreBillSent: TcxDBDateEdit;
    edtPLFinalInvoice: TcxDBDateEdit;
    edtPLClosedByPayment: TcxDBDateEdit;
    plCabinets: TJvCaptionPanel;
    Label2: TLabel;
    Label6: TLabel;
    Label1: TLabel;
    lblDepositReceived: TLabel;
    Label7: TLabel;
    lblPreLienSent: TLabel;
    lblPreBillSent: TLabel;
    lblFinalInvoice: TLabel;
    lblClosedByPayment: TLabel;
    Label5: TLabel;
    lblComments: TLabel;
    edDesignDepositReceived: TcxDBDateEdit;
    edDesignDepositAmount: TcxDBCurrencyEdit;
    edDepositInvoiced: TcxDBDateEdit;
    edDepositReceived: TcxDBDateEdit;
    edDepositAmount: TcxDBCurrencyEdit;
    edPreLienSent: TcxDBDateEdit;
    edPreBillSent: TcxDBDateEdit;
    edFinalInvoice: TcxDBDateEdit;
    edClosedByPayment: TcxDBDateEdit;
    memComments: TcxDBMemo;
    pnlProductLines: TJvCaptionPanel;
    lblSalesDate: TLabel;
    lblSalesAmount: TLabel;
    lblSalesLF: TLabel;
    lblFinalDate: TLabel;
    lblFinalAmount: TLabel;
    lblFinalLF: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    edSalesDate: TcxDBDateEdit;
    edSalesAmount: TcxDBCurrencyEdit;
    edSalesLF: TcxDBTextEdit;
    edFinalizedDate: TcxDBDateEdit;
    edFinalizedAmount: TcxDBCurrencyEdit;
    edFinalizedLF: TcxDBTextEdit;
    edInstalled: TcxDBDateEdit;
    cbBillingTerms: TcxDBComboBox;
    btnContacts: TToolButton;
    lbApplianceCredit: TLabel;
    edAppDiscountAmount: TcxDBCurrencyEdit;
    lbContractAmount: TLabel;
    edContractAmount: TcxDBCurrencyEdit;
    cxLabel23: TcxLabel;
    edClosedByPaymentUser: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edtPLClosedByPaymentUser: TcxDBTextEdit;
    datTile: TADODataSet;
    datDesign: TADODataSet;
    datWindow: TADODataSet;
    lbPreLien: TLabel;
    edtPLPreLien: TcxDBDateEdit;
    datWood: TADODataSet;
    datCarpet: TADODataSet;
    qryJobSchedule: TADODataSet;
    dsJobSchedule: TDataSource;
    updTerms: TADOCommand;
    edtShipped: TcxDBDateEdit;
    Label15: TLabel;
    tvPayments: TcxGridDBTableView;
    lvPayments: TcxGridLevel;
    grdPayments: TcxGrid;
    qryPayments: TADODataSet;
    dsPayments: TDataSource;
    tvPaymentsJobNum: TcxGridDBColumn;
    tvPaymentsPart: TcxGridDBColumn;
    tvPaymentsProductLine: TcxGridDBColumn;
    tvPaymentsReceived: TcxGridDBColumn;
    tvPaymentsAmount: TcxGridDBColumn;
    tvPaymentsApplication: TcxGridDBColumn;
    Label3: TLabel;
    qryBalance: TADODataSet;
    edttrCKatDel: TcxDBCurrencyEdit;
    edtCOD: TcxDBCurrencyEdit;
    Label4: TLabel;
    mCabComments: TcxDBMemo;
    Label16: TLabel;
    mPLComments: TcxDBMemo;
    tvPaymentsMethod: TcxGridDBColumn;
    qryFinalizedProductLine: TADODataSet;
    dsFinalizedProductLine: TDataSource;
    Label17: TLabel;
    edtFinalizedAmount: TcxDBCurrencyEdit;
    Label18: TLabel;
    edtRemainingBalance: TcxDBCurrencyEdit;
    pmFinalized: TPopupMenu;
    ShowFinalizedDetails1: TMenuItem;
    Label19: TLabel;
    Label20: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    edClosedByPaymentDate: TcxDBDateEdit;
    edtPLClosedByPaymentDate: TcxDBDateEdit;
    qryFinalizedProject: TADODataSet;
    dsFinalizedProject: TDataSource;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxDBCurrencyEdit6: TcxDBCurrencyEdit;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    pnlToolBar: TPanel;
    ckRetention: TcxDBCheckBox;
    btnPayments: TcxButton;
    spViewProductLines: TADOStoredProc;
    dsProductLineSummary: TDataSource;
    grdPLSummary: TcxGrid;
    tvPLSummary: TcxGridDBTableView;
    tvPLSummaryJobID: TcxGridDBColumn;
    tvPLSummaryProductLineID: TcxGridDBColumn;
    tvPLSummaryProductLine: TcxGridDBColumn;
    tvPLSummarySortOrder: TcxGridDBColumn;
    tvPLSummaryProductSalesRep: TcxGridDBColumn;
    tvPLSummaryStageDate: TcxGridDBColumn;
    tvPLSummaryStageAmount: TcxGridDBColumn;
    tvPLSummaryStage: TcxGridDBColumn;
    tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn;
    lvPLSummary: TcxGridLevel;
    btnJobInput: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure tvFollowUpColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvFollowUpEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edPreLienSentKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure datFollowUpNewRecord(DataSet: TDataSet);
    procedure datFollowUpBeforePost(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure btnContactsClick(Sender: TObject);
    procedure datCabinetsBeforePost(DataSet: TDataSet);
    procedure datApplianceBeforePost(DataSet: TDataSet);
    procedure datCounterTopBeforePost(DataSet: TDataSet);
    procedure datCabinetsAfterOpen(DataSet: TDataSet);
    procedure datApplianceAfterOpen(DataSet: TDataSet);
    procedure datTileBeforePost(DataSet: TDataSet);
    procedure datDesignBeforePost(DataSet: TDataSet);
    procedure datWindowBeforePost(DataSet: TDataSet);
    procedure tvPaymentsProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPaymentsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ShowFinalizedDetails1Click(Sender: TObject);
    procedure btnPaymentsClick(Sender: TObject);
    procedure tvPLSummaryProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure cbBillingTermsEnter(Sender: TObject);
    procedure btnJobInputClick(Sender: TObject);
  private
    FJobID: integer;
    cabinetsExpand, applianceExpand, counterTopExpand : boolean;
    floorExpand, designExpand, windowExpand: boolean;
    FProductLineID: integer;
    FProductID: integer;
    FUserID: String;
    FdmAccounting: TdmAccounting;
    procedure GetAppliance(const aJobID: integer);
    procedure GetCabinets(const aJobID, aProductLineID: integer);
    procedure GetContractor(const aContractorID, aProductLineID: integer);
    procedure GetCounterTop(const aJobID: integer);
    procedure GetTile(const aJobID: integer);
    procedure GetWood(const aJobID: integer);
    procedure GetCarpet(const aJobID: integer);
    procedure GetDesign(const aJobID: integer);
    procedure GetWindow(const aJobID: integer);
    procedure GetFollowUp(const aJobID: integer);
    procedure GetJobInfo(const aJobID, aProductLineID: integer);
    procedure GetJobPayments(const aProductID, aProductLineID: integer);
    procedure GetJobSchedule(const aJobID, aProjectID, aProductLineID: integer);
    procedure GetFinalized(const aJobNum, aProductLineID: integer; const aPart: string);
    procedure GetProductLineSummary(const aJobID: Integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ProductID: integer read FProductID write FProductID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: String read FUserID write FUserID;
    property dmAccounting: TdmAccounting read FdmAccounting write FdmAccounting;
  end;

var
  frmAccountingDataEntry: TfrmAccountingDataEntry;

implementation

uses uGASBinder, ufrmAccounting, ufrmBillingTermsChangeLog,
  ufrmAccountingContacts, ufrmFinalizedDetails, ufrmCustomerPaymentSummary,
  ufrmProductLines;

{$R *.dfm}

procedure TfrmAccountingDataEntry.acCancelExecute(Sender: TObject);
begin
  if datCabinets.State in dsEditModes then datCabinets.Cancel;
  if datAppliance.State in dsEditModes then datAppliance.Cancel;
  if datCounterTop.State in dsEditModes then datCounterTop.Cancel;
  if datTile.State in dsEditModes then datTile.Cancel;
  if datWood.State in dsEditModes then datWood.Cancel;
  if datCarpet.State in dsEditModes then datCarpet.Cancel;
  if datDesign.State in dsEditModes then datDesign.Cancel;
  if datWindow.State in dsEditModes then datWindow.Cancel;
  if datFollowUp.State in dsEditModes then datFollowUp.Cancel;
  if datContractor.State in dsEditModes then datContractor.Post;
end;

procedure TfrmAccountingDataEntry.acSaveExecute(Sender: TObject);
begin
  if datCabinets.State in dsEditModes then datCabinets.Post;
  if datAppliance.State in dsEditModes then datAppliance.Post;
  if datCounterTop.State in dsEditModes then datCounterTop.Post;
  if datTile.State in dsEditModes then datTile.Post;
  if datWood.State in dsEditModes then datWood.Post;
  if datCarpet.State in dsEditModes then datCarpet.Post;
  if datDesign.State in dsEditModes then datDesign.Post;
  if datWindow.State in dsEditModes then datWindow.Post;
  if datFollowUp.State in dsEditModes then datFollowUp.Post;
  if datContractor.State in dsEditModes then datContractor.Post;
end;

procedure TfrmAccountingDataEntry.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datCabinets.Active and (datCabinets.State in dsEditModes)) or
     (datAppliance.Active and (datAppliance.State in dsEditModes)) or
      (datCounterTop.Active and (datCounterTop.State in dsEditModes)) or
       (datTile.Active and (datCounterTop.State in dsEditModes)) or
        (datWood.Active and (datWood.State in dsEditModes)) or
         (datCarpet.Active and (datCarpet.State in dsEditModes)) or
          (datDesign.Active and (datDesign.State in dsEditModes)) or
           (datWindow.Active and (datWindow.State in dsEditModes)) or
            (datFollowUp.Active and (datFollowUp.State in dsEditModes)) or
             (datContractor.Active and (datContractor.State in dsEditModes));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAccountingDataEntry.btnContactsClick(Sender: TObject);
var
  frmContacts: TfrmAccountingContacts;
begin
  Screen.Cursor := crSQLWait;
  try
    frmContacts := TfrmAccountingContacts.Create(Self);
    frmContacts.JobID := FJobID;
    frmContacts.ShowModal;
  finally
    frmContacts.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmAccountingDataEntry.btnJobInputClick(Sender: TObject);
var
  iRecordID: integer;
  frmProductLines: TfrmProductLines;
begin
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := FJobID;
    frmProductLines.UserID := FUserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;

end;

procedure TfrmAccountingDataEntry.btnPaymentsClick(Sender: TObject);
var
  frmCustomerPaymentSummary : TfrmCustomerPaymentSummary;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  frmCustomerPaymentSummary := TfrmCustomerPaymentSummary.Create(self);
  try
    frmCustomerPaymentSummary.JobNum := StrToIntDef(edJobnum.Text,0);
    frmCustomerPaymentSummary.UserID := gasBinder.UserID;
    frmCustomerPaymentSummary.ShowModal;
  finally
    frmCustomerPaymentSummary.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmAccountingDataEntry.cbBillingTermsEnter(Sender: TObject);
var
  frmBillingTermsChangeLog: TfrmBillingTermsChangeLog;
begin
  if (datCabinets.State in dsEditModes) or
      (datAppliance.State in dsEditModes) or
       (datCounterTop.State in dsEditModes) or
        (datTile.State in dsEditModes) or
         (datWood.State in dsEditModes) or
          (datCarpet.State in dsEditModes) or
           (datDesign.State in dsEditModes) or
            (datWindow.State in dsEditModes) or
             (datFollowUp.State in dsEditModes) then
  begin
    MessageDlg('Please post any changes before changing the Terms.', mtWarning, [mbOK], 0);
    exit;
  end;

  Screen.Cursor := crSQLWait;
  frmBillingTermsChangeLog := TfrmBillingTermsChangeLog.Create(self);
  try
    frmBillingTermsChangeLog.ContractorID := qryJobInfo.FieldByName('ContractorID').AsInteger;
    frmBillingTermsChangeLog.ProductLine := datContractor.FieldByName('ProductLine').AsString;
    frmBillingTermsChangeLog.UserID := gasBinder.UserID;
    frmBillingTermsChangeLog.ShowModal;
  finally
    frmBillingTermsChangeLog.Release;
  end;

  GetJobInfo(FJobID, FProductLineID);
  GetJobSchedule(FJobID, qryJobInfo.FieldByName('ProjectID').AsInteger, FProductLineID);
  GetCabinets(FJobID, FProductLineID);

  if FProductLineID = 2 then GetAppliance(FJobID);
  if FProductLineID = 3 then GetCounterTop(FJobID);
  if FProductLineID = 5 then GetTile(FJobID);
  if FProductLineID = 6 then GetWood(FJobID);
  if FProductLineID = 7 then GetCarpet(FJobID);
  if FProductLineID = 9 then GetDesign(FJobID);
  if FProductLineID = 8 then GetWindow(FJobID);
  GetFollowUp(FJobID);

  ckRetention.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountingDataEntry.datApplianceAfterOpen(DataSet: TDataSet);
begin
  edClosedByPayment.Enabled := DataSet.FieldByName('Closed_by_Payment').IsNull;
end;

procedure TfrmAccountingDataEntry.datApplianceBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('Closed_by_Payment').IsNull) then
  begin
    DataSet.FieldByName('ClosedByPaymentUser').AsString := gasBinder.UserID;
    DataSet.FieldByName('ClosedByPaymentDate').AsDateTime := Now;
  end;
end;

procedure TfrmAccountingDataEntry.datCabinetsAfterOpen(DataSet: TDataSet);
begin
  edClosedByPayment.Enabled := DataSet.FieldByName('Closed_by_Payment').IsNull;
end;

procedure TfrmAccountingDataEntry.datCabinetsBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('Closed_by_Payment').IsNull) then
  begin
    DataSet.FieldByName('ClosedByPaymentUser').AsString := gasBinder.UserID;
    DataSet.FieldByName('ClosedByPaymentDate').AsDateTime := Now;
  end;
end;

procedure TfrmAccountingDataEntry.datCounterTopBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('Closed_by_Payment').IsNull) then
  begin
    DataSet.FieldByName('ClosedByPaymentUser').AsString := gasBinder.UserID;
    DataSet.FieldByName('ClosedByPaymentDate').AsDateTime := Now;
  end;
end;

procedure TfrmAccountingDataEntry.datDesignBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('Closed_by_Payment').IsNull) then
  begin
    DataSet.FieldByName('ClosedByPaymentUser').AsString := gasBinder.UserID;
    DataSet.FieldByName('ClosedByPaymentDate').AsDateTime := Now;
  end;
end;

procedure TfrmAccountingDataEntry.datTileBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('Closed_by_Payment').IsNull) then
  begin
    DataSet.FieldByName('ClosedByPaymentUser').AsString := gasBinder.UserID;
    DataSet.FieldByName('ClosedByPaymentDate').AsDateTime := Now;
  end;
end;

procedure TfrmAccountingDataEntry.datFollowUpBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('FollowUpDate').IsNull then
  begin
    MessageDlg('Please Enter a FollowUp Date.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmAccountingDataEntry.datFollowUpNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('Jobnum').AsInteger := qryJobInfo.FieldByName('JobNum').AsInteger;
  DataSet.FieldByName('Part').AsString := qryJobInfo.FieldByName('Part').AsString;
  DataSet.FieldByName('LogInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := gasBinder.UserID;
end;

procedure TfrmAccountingDataEntry.datWindowBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('Closed_by_Payment').IsNull) then
  begin
    DataSet.FieldByName('ClosedByPaymentUser').AsString := gasBinder.UserID;
    DataSet.FieldByName('ClosedByPaymentDate').AsDateTime := Now;
  end;
end;

procedure TfrmAccountingDataEntry.edPreLienSentKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
  begin
    datCabinets.Edit;
    edPreLienSent.DataBinding.Field.Value := StrToDateTime('1/1/1900');
  end;
end;

procedure TfrmAccountingDataEntry.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datCabinets.State in dsEditModes) or
      (datAppliance.State in dsEditModes) or
       (datCounterTop.State in dsEditModes) or
        (datTile.State in dsEditModes) or
         (datWood.State in dsEditModes) or
          (datCarpet.State in dsEditModes) or
           (datDesign.State in dsEditModes) or
            (datWindow.State in dsEditModes) or
             (datFollowUp.State in dsEditModes) or
              (datContractor.State in dsEditModes) then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datCabinets.State in dsEditModes then datCabinets.Post;
      if datAppliance.State in dsEditModes then datAppliance.Post;
      if datCounterTop.State in dsEditModes then datCounterTop.Post;
      if datTile.State in dsEditModes then datTile.Post;
      if datWood.State in dsEditModes then datWood.Post;
      if datCarpet.State in dsEditModes then datCarpet.Post;
      if datDesign.State in dsEditModes then datDesign.Post;
      if datWindow.State in dsEditModes then datWindow.Post;
      if datFollowUp.State in dsEditModes then datFollowUp.Post;
      if datContractor.State in dsEditModes then datContractor.Post;
    end
    else
    begin
      if datCabinets.State in dsEditModes then datCabinets.Cancel;
      if datAppliance.State in dsEditModes then datAppliance.Cancel;
      if datCounterTop.State in dsEditModes then datCounterTop.Cancel;
      if datTile.State in dsEditModes then datTile.Cancel;
      if datWood.State in dsEditModes then datWood.Cancel;
      if datCarpet.State in dsEditModes then datCarpet.Cancel;
      if datDesign.State in dsEditModes then datDesign.Cancel;
      if datWindow.State in dsEditModes then datWindow.Cancel;
      if datFollowUp.State in dsEditModes then datFollowUp.Cancel;
      if datContractor.State in dsEditModes then datContractor.Cancel;
    end;
  end;
end;

procedure TfrmAccountingDataEntry.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  GetJobInfo(FJobID,FProductLineID);
  GetJobSchedule(FJobID, qryJobInfo.FieldByName('ProjectID').AsInteger, FProductLineID);
  GetCabinets(FJobID,FProductLineID);
  GetJobPayments(FProductID, FProductLineID);
  GetFinalized(qryJobInfo.FieldByName('JobNum').AsInteger, FProductLineID, qryJobInfo.FieldByName('Part').AsString);
  GetProductLineSummary(FJobID);

  if FProductLineID = 2 then GetAppliance(FJobID);
  if FProductLineID = 3 then GetCounterTop(FJobID);
  if FProductLineID = 5 then GetTile(FJobID);
  if FProductLineID = 6 then GetWood(FJobID);
  if FProductLineID = 7 then GetCarpet(FJobID);
  if FProductLineID = 9 then GetDesign(FJobID);
  if FProductLineID = 8 then GetWindow(FJobID);
  GetFollowUp(FJobID);

  plCabinets.Visible := False;
  pnlProductLine.Visible := False;
  lblSalesLF.Visible := False;
  lblFinalLF.Visible := False;

  lbApplianceCredit.Visible := False;
  edAppDiscountAmount.Visible := False;
  lbContractAmount.Visible := False;
  edContractAmount.Visible := False;

  lbPreLien.Visible := False;
  edtPLPreLien.Visible := False;

  if FProductLineID = 1 then
  begin
    grdPayments.Parent := plCabinets;
//    qryBalance.Close;
//    qryBalance.Parameters.ParamByName('ProductID').Value := FJobID;
//    qryBalance.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
//    qryBalance.Open;
//    if qryBalance.RecordCount = 1 then
//      edtCabBalance.Value := qryBalance.FieldByName('Balance').AsCurrency;
//    qryBalance.Close;
  end
  else
  begin
    grdPayments.Parent := pnlProductLine;
//    qryBalance.Close;
//    qryBalance.Parameters.ParamByName('ProductID').Value := FProductID;
//    qryBalance.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
//    qryBalance.Open;
//    if qryBalance.RecordCount = 1 then
//      edtPLBalance.Value := qryBalance.FieldByName('Balance').AsCurrency;
//    qryBalance.Close;
  end;

  if FProductLineID = 1 then
  begin
    pnlProductLines.Caption := 'Cabinet Information';
    pnlProductLines.CaptionColor := dmAccounting.styCabinets.Color;

    edSalesDate.DataBinding.DataSource := dsCabinets;
    edSalesDate.DataBinding.DataField := 'Approved_Sales';

    edSalesAmount.DataBinding.DataSource := dsCabinets;
    edSalesAmount.DataBinding.DataField := 'Sales_Amount';

    lblSalesLF.Visible := True;
    edSalesLF.Visible := True;
    edSalesLF.DataBinding.DataSource := dsCabinets;
    edSalesLF.DataBinding.DataField := 'LF_SIZE';

    edFinalizedDate.DataBinding.DataSource := dsCabinets;
    edFinalizedDate.DataBinding.DataField := 'Finalized_Sales';

    edFinalizedAmount.DataBinding.DataSource := dsCabinets;
    edFinalizedAmount.DataBinding.DataField := 'Finalized_Sales_Amount';

    lblFinalLF.Visible := True;
    edFinalizedLF.Visible := True;
    edFinalizedLF.DataBinding.DataSource := dsCabinets;
    edFinalizedLF.DataBinding.DataField := 'LF_Size_Final';

    edInstalled.DataBinding.DataSource := dsCabinets;
    edInstalled.DataBinding.DataField := 'Planned_Install_Date';
    Label40.Caption := 'Planned Install Date';

    edtShipped.DataBinding.DataSource := dsCabinets;
    edtShipped.DataBinding.DataField := 'Shipped';

    plCabinets.Visible := True;
  end;

  if FProductLineID = 2 then
  begin
    dsProductLine.DataSet := datAppliance;
    pnlProductLines.Caption := 'Appliance Information';
    pnlProductLines.CaptionColor := dmAccounting.styAppliances.Color;

    edSalesDate.DataBinding.DataSource := dsProductLine;
    edSalesDate.DataBinding.DataField := 'Sold_Date';

    edSalesAmount.DataBinding.DataSource := dsProductLine;
    edSalesAmount.DataBinding.DataField := 'Sold_Amount';

    edSalesLF.Visible := False;

    edFinalizedDate.DataBinding.DataSource := dsProductLine;
    edFinalizedDate.DataBinding.DataField := 'Finalized_Date';

    edFinalizedAmount.DataBinding.DataSource := dsProductLine;
    edFinalizedAmount.DataBinding.DataField := 'Finalized_Amount';

    edFinalizedLF.Visible := False;

    edInstalled.DataBinding.DataSource := dsProductLine;
    edInstalled.DataBinding.DataField := 'InstallInspected_Complete';
    Label40.Caption := 'Install Date';

//    edScheduledInstall.DataBinding.DataSource := dsProductLine;
//    edScheduledInstall.DataBinding.DataField := 'InstallCompleteDate';

    edtShipped.DataBinding.DataSource := dsProductLine;
    edtShipped.DataBinding.DataField := 'DeliveryInstall_Complete';

    pnlProductLine.Visible := True;
    pnlProductLine.CaptionColor := dmAccounting.styAppliances.Color;
  end;

  if FProductLineID = 3 then
  begin
    dsProductLine.DataSet := datCounterTop;
    pnlProductLines.Caption := 'Solid Surface Information';
    pnlProductLines.CaptionColor := dmAccounting.stySolidSurface.Color;

    edSalesDate.DataBinding.DataSource := dsProductLine;
    edSalesDate.DataBinding.DataField := 'Sold_Date';

    edSalesAmount.DataBinding.DataSource := dsProductLine;
    edSalesAmount.DataBinding.DataField := 'Sold_Amount';

    edSalesLF.Visible := False;

    edFinalizedDate.DataBinding.DataSource := dsProductLine;
    edFinalizedDate.DataBinding.DataField := 'Finalized_Date';

    edFinalizedAmount.DataBinding.DataSource := dsProductLine;
    edFinalizedAmount.DataBinding.DataField := 'Finalized_Amount';

    edFinalizedLF.Visible := False;

    edInstalled.DataBinding.DataSource := dsProductLine;
    edInstalled.DataBinding.DataField := 'InstallInspected_Complete';
    Label40.Caption := 'Install Date';

//    edScheduledInstall.DataBinding.DataSource := dsProductLine;
//    edScheduledInstall.DataBinding.DataField := 'InstallCompleteDate';

    edtShipped.DataBinding.DataSource := dsProductLine;
    edtShipped.DataBinding.DataField := 'DeliveryInstall_Complete';

    pnlProductLine.Visible := True;
    pnlProductLine.CaptionColor := dmAccounting.stySolidSurface.Color;

    lbPreLien.Visible := True;
    edtPLPreLien.Visible := True;
  end;

  if FProductLineID = 5 then
  begin
    dsProductLine.DataSet := datTile;
    pnlProductLines.Caption := 'Tile Information';
    pnlProductLines.CaptionColor := dmAccounting.styFloor.Color;

    edSalesDate.DataBinding.DataSource := dsProductLine;
    edSalesDate.DataBinding.DataField := 'Sold_Date';

    edSalesAmount.DataBinding.DataSource := dsProductLine;
    edSalesAmount.DataBinding.DataField := 'Sold_Amount';

    edSalesLF.Visible := False;

    edFinalizedDate.DataBinding.DataSource := dsProductLine;
    edFinalizedDate.DataBinding.DataField := 'Finalized_Date';

    edFinalizedAmount.DataBinding.DataSource := dsProductLine;
    edFinalizedAmount.DataBinding.DataField := 'Finalized_Amount';

    edFinalizedLF.Visible := False;

    edInstalled.DataBinding.DataSource := dsProductLine;
    edInstalled.DataBinding.DataField := 'InstallInspected_Complete';
    Label40.Caption := 'Install Date';

//    edScheduledInstall.DataBinding.DataSource := dsProductLine;
//    edScheduledInstall.DataBinding.DataField := 'InstallCompleteDate';

    edtShipped.DataBinding.DataSource := dsProductLine;
    edtShipped.DataBinding.DataField := 'DeliveryInstall_Complete';

    pnlProductLine.Visible := True;
    pnlProductLine.CaptionColor := dmAccounting.styTile.Color;

    lbPreLien.Visible := True;
    edtPLPreLien.Visible := True;
  end;

  if FProductLineID = 6 then
  begin
    dsProductLine.DataSet := datWood;
    pnlProductLines.Caption := 'Wood Information';
    pnlProductLines.CaptionColor := dmAccounting.styFloor.Color;

    edSalesDate.DataBinding.DataSource := dsProductLine;
    edSalesDate.DataBinding.DataField := 'Sold_Date';

    edSalesAmount.DataBinding.DataSource := dsProductLine;
    edSalesAmount.DataBinding.DataField := 'Sold_Amount';

    edSalesLF.Visible := False;

    edFinalizedDate.DataBinding.DataSource := dsProductLine;
    edFinalizedDate.DataBinding.DataField := 'Finalized_Date';

    edFinalizedAmount.DataBinding.DataSource := dsProductLine;
    edFinalizedAmount.DataBinding.DataField := 'Finalized_Amount';

    edFinalizedLF.Visible := False;

    edInstalled.DataBinding.DataSource := dsProductLine;
    edInstalled.DataBinding.DataField := 'InstallInspected_Complete';
    Label40.Caption := 'Install Date';

//    edScheduledInstall.DataBinding.DataSource := dsProductLine;
//    edScheduledInstall.DataBinding.DataField := 'InstallCompleteDate';

    edtShipped.DataBinding.DataSource := dsProductLine;
    edtShipped.DataBinding.DataField := 'DeliveryInstall_Complete';

    pnlProductLine.Visible := True;
    pnlProductLine.CaptionColor := dmAccounting.styWood.Color;

    lbPreLien.Visible := True;
    edtPLPreLien.Visible := True;
  end;

  if FProductLineID = 7 then
  begin
    dsProductLine.DataSet := datCarpet;
    pnlProductLines.Caption := 'Carpet Information';
    pnlProductLines.CaptionColor := dmAccounting.styFloor.Color;

    edSalesDate.DataBinding.DataSource := dsProductLine;
    edSalesDate.DataBinding.DataField := 'Sold_Date';

    edSalesAmount.DataBinding.DataSource := dsProductLine;
    edSalesAmount.DataBinding.DataField := 'Sold_Amount';

    edSalesLF.Visible := False;

    edFinalizedDate.DataBinding.DataSource := dsProductLine;
    edFinalizedDate.DataBinding.DataField := 'Finalized_Date';

    edFinalizedAmount.DataBinding.DataSource := dsProductLine;
    edFinalizedAmount.DataBinding.DataField := 'Finalized_Amount';

    edFinalizedLF.Visible := False;

    edInstalled.DataBinding.DataSource := dsProductLine;
    edInstalled.DataBinding.DataField := 'InstallInspected_Complete';
    Label40.Caption := 'Install Date';

//    edScheduledInstall.DataBinding.DataSource := dsProductLine;
//    edScheduledInstall.DataBinding.DataField := 'InstallCompleteDate';

    edtShipped.DataBinding.DataSource := dsProductLine;
    edtShipped.DataBinding.DataField := 'DeliveryInstall_Complete';

    pnlProductLine.Visible := True;
    pnlProductLine.CaptionColor := dmAccounting.styCarpet.Color;

    lbPreLien.Visible := True;
    edtPLPreLien.Visible := True;
  end;

  if FProductLineID = 9 then
  begin
    dsProductLine.DataSet := datDesign;
    pnlProductLines.Caption := 'Design Service Information';
    pnlProductLines.CaptionColor := dmAccounting.styDesignService.Color;

    edSalesDate.DataBinding.DataSource := dsProductLine;
    edSalesDate.DataBinding.DataField := 'Sold_Date';

    edSalesAmount.DataBinding.DataSource := dsProductLine;
    edSalesAmount.DataBinding.DataField := 'Sold_Amount';

    edSalesLF.Visible := False;

    edFinalizedDate.DataBinding.DataSource := dsProductLine;
    edFinalizedDate.DataBinding.DataField := 'Finalized_Date';

    edFinalizedAmount.DataBinding.DataSource := dsProductLine;
    edFinalizedAmount.DataBinding.DataField := 'Finalized_Amount';

    edFinalizedLF.Visible := False;

    edInstalled.DataBinding.DataSource := dsProductLine;
    edInstalled.DataBinding.DataField := 'InstallInspected_Complete';
    Label40.Caption := 'Install Date';

//    edScheduledInstall.DataBinding.DataSource := dsProductLine;
//    edScheduledInstall.DataBinding.DataField := 'InstallCompleteDate';

    edtShipped.DataBinding.DataSource := dsProductLine;
    edtShipped.DataBinding.DataField := 'DeliveryInstall_Complete';

    pnlProductLine.Visible := True;
    pnlProductLine.CaptionColor := dmAccounting.styDesignService.Color;
  end;

  if FProductLineID = 8 then
  begin
    dsProductLine.DataSet := datWindow;
    pnlProductLines.Caption := 'Window Covering Information';
    pnlProductLines.CaptionColor := dmAccounting.styWindow.Color;

    edSalesDate.DataBinding.DataSource := dsProductLine;
    edSalesDate.DataBinding.DataField := 'Sold_Date';

    edSalesAmount.DataBinding.DataSource := dsProductLine;
    edSalesAmount.DataBinding.DataField := 'Sold_Amount';

    edSalesLF.Visible := False;

    edFinalizedDate.DataBinding.DataSource := dsProductLine;
    edFinalizedDate.DataBinding.DataField := 'Finalized_Date';

    edFinalizedAmount.DataBinding.DataSource := dsProductLine;
    edFinalizedAmount.DataBinding.DataField := 'Finalized_Amount';

    edFinalizedLF.Visible := False;

    edInstalled.DataBinding.DataSource := dsProductLine;
    edInstalled.DataBinding.DataField := 'InstallInspected_Complete';
    Label40.Caption := 'Install Date';

//    edScheduledInstall.DataBinding.DataSource := dsProductLine;
//    edScheduledInstall.DataBinding.DataField := 'InstallCompleteDate';

    edtShipped.DataBinding.DataSource := dsProductLine;
    edtShipped.DataBinding.DataField := 'DeliveryInstall_Complete';

    pnlProductLine.Visible := True;
    pnlProductLine.CaptionColor := dmAccounting.styWindow.Color;
  end;
end;

procedure TfrmAccountingDataEntry.GetAppliance(const aJobID: integer);
begin
  datAppliance.Close;
  datAppliance.Parameters.ParamByName('JobID').Value := aJobID;
  datappliance.Open;
  applianceExpand := datAppliance.RecordCount = 0;
  pnlProductLine.Enabled := datAppliance.RecordCount > 0;
end;

procedure TfrmAccountingDataEntry.GetCabinets(const aJobID, aProductLineID: integer);
begin
  datCabinets.Close;
  datCabinets.Parameters.ParamByName('JobID').Value := aJobID;
  datCabinets.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  datCabinets.Open;

  cabinetsExpand := datCabinets.RecordCount = 0;
  plCabinets.Enabled := datCabinets.RecordCount > 0;
end;

procedure TfrmAccountingDataEntry.GetCarpet(const aJobID: integer);
begin
  datCarpet.Close;
  datCarpet.Parameters.ParamByName('JobID').Value := aJobID;
  datCarpet.Open;

  floorExpand := datCarpet.RecordCount = 0;
  pnlProductLine.Enabled := datCarpet.RecordCount > 0;
end;

procedure TfrmAccountingDataEntry.GetContractor(const aContractorID, aProductLineID: integer);
begin
  datContractor.Close;
  datContractor.Parameters.ParamByName('ContractorID').Value := aContractorID;
  datContractor.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  datContractor.Open;
end;

procedure TfrmAccountingDataEntry.GetCounterTop(const aJobID: integer);
begin
  datCounterTop.Close;
  datCounterTop.Parameters.ParamByName('JobID').Value := aJobID;
  datCounterTop.Open;

  counterTopExpand := datCounterTop.RecordCount = 0;
  pnlProductLine.Enabled := datCounterTop.RecordCount > 0;
end;

procedure TfrmAccountingDataEntry.GetDesign(const aJobID: integer);
begin
  datDesign.Close;
  datDesign.Parameters.ParamByName('JobID').Value := aJobID;
  datDesign.Open;

  DesignExpand := datDesign.RecordCount = 0;
  pnlProductLine.Enabled := datDesign.RecordCount > 0;
end;

procedure TfrmAccountingDataEntry.GetTile(const aJobID: integer);
begin
  datTile.Close;
  datTile.Parameters.ParamByName('JobID').Value := aJobID;
  datTile.Open;

  floorExpand := datTile.RecordCount = 0;
  pnlProductLine.Enabled := datTile.RecordCount > 0;
end;

procedure TfrmAccountingDataEntry.GetFinalized(const aJobNum, aProductLineID: integer;
  const aPart: string);
begin
  qryFinalizedProductLine.Close;
  qryFinalizedProductLine.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryFinalizedProductLine.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
//  qryFinalizedProductLine.Parameters.ParamByName('Part').Value := aPart;
  qryFinalizedProductLine.Open;

  qryFinalizedProject.Close;
  qryFinalizedProject.Parameters.ParamByName('JobNum').Value := aJobNum;
//  qryFinalizedProject.Parameters.ParamByName('Part').Value := aPart;
  qryFinalizedProject.Open;
end;

procedure TfrmAccountingDataEntry.GetFollowUp(const aJobID: integer);
begin
  datFollowUp.Close;
  datFollowUp.Parameters.ParamByName('JobID').Value := aJobID;
  datFollowUp.Open;
end;

procedure TfrmAccountingDataEntry.GetJobInfo(const aJobID, aProductLineID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryJobInfo.Open;
  if qryJobInfo.RecordCount = 1 then
  begin
    GetContractor(qryJobInfo.FieldByName('ContractorID').AsInteger, aProductLineID);
  end;
end;

procedure TfrmAccountingDataEntry.GetJobPayments(const aProductID,
  aProductLineID: integer);
begin
  qryPayments.Close;
  qryPayments.Parameters.ParamByName('ProductID').Value := aProductID;
  qryPayments.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryPayments.Open;
end;

procedure TfrmAccountingDataEntry.GetJobSchedule(const aJobID, aProjectID,
  aProductLineID: integer);
begin
  qryJobSchedule.Close;
  qryJobSchedule.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobSchedule.Parameters.ParamByName('ProjectID').Value := aProjectID;
  qryJobSchedule.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryJobSchedule.Open;
end;

procedure TfrmAccountingDataEntry.GetProductLineSummary(const aJobID: Integer);
begin
  spViewProductLines.Close;
  spViewProductLines.Parameters.ParamByName('@JobID').Value := aJobID;
  spViewProductLines.Parameters.ParamByName('@HideBlank').Value := 0;
  spViewProductLines.Open;
end;

procedure TfrmAccountingDataEntry.GetWindow(const aJobID: integer);
begin
  datWindow.Close;
  datWindow.Parameters.ParamByName('JobID').Value := aJobID;
  datWindow.Open;

  WindowExpand := datWindow.RecordCount = 0;
  pnlProductLine.Enabled := datWindow.RecordCount > 0;
end;

procedure TfrmAccountingDataEntry.GetWood(const aJobID: integer);
begin
  datWood.Close;
  datWood.Parameters.ParamByName('JobID').Value := aJobID;
  datWood.Open;

  floorExpand := datWood.RecordCount = 0;
  pnlProductLine.Enabled := datWood.RecordCount > 0;
end;

procedure TfrmAccountingDataEntry.ShowFinalizedDetails1Click(Sender: TObject);
var
  frmFinalizedDetails: TfrmFinalizedDetails;
begin
  frmFinalizedDetails :=  TfrmFinalizedDetails.Create(Self);
  try
    frmFinalizedDetails.JobNum := StrToIntDef(edJobNum.Text,0);
    frmFinalizedDetails.Part := edPart.Text;
    frmFinalizedDetails.ShowModal;   
  finally
    frmFinalizedDetails.Release;
  end;
end;

procedure TfrmAccountingDataEntry.tvFollowUpColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmAccountingDataEntry.tvFollowUpEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if sender.Controller.SelectedRecordCount <> 0 then AAllow := False
end;

procedure TfrmAccountingDataEntry.tvFollowUpEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmAccountingDataEntry.tvPaymentsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmAccountingDataEntry.tvPaymentsProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := (ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmAccountingDataEntry.tvPLSummaryProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Floor')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

end.
