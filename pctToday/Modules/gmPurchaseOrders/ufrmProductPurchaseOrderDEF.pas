unit ufrmProductPurchaseOrderDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit,
  cxCurrencyEdit, cxImageComboBox, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, Vcl.StdCtrls, cxCalendar,
  cxLabel, System.UITypes, cxCheckBox, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, ShellAPI, Datasnap.DBClient,
  Datasnap.Provider, dxBarBuiltInMenu, cxPC;

type
  TfrmProductPurchaseOrderDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    datPurchaseOrder: TADODataSet;
    dsPurchaseOrder: TDataSource;
    qryVendors: TADODataSet;
    dsVendors: TDataSource;
    pnlProductLine: TPanel;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    btnAdmin: TToolButton;
    qryAllowPO: TADODataSet;
    datFollowUp: TADODataSet;
    dsFollowUp: TDataSource;
    dsMethodOfContact: TDataSource;
    qryMethodOfContact: TADODataSet;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    pnlPOInfo: TJvCaptionPanel;
    pnlVendor: TJvCaptionPanel;
    Label10: TLabel;
    edtPONum: TcxDBTextEdit;
    Label7: TLabel;
    edtVendor: TcxDBLookupComboBox;
    Label1: TLabel;
    edtOrderRef: TcxDBTextEdit;
    Label4: TLabel;
    edtInstallPO: TcxDBImageComboBox;
    Label2: TLabel;
    edtAmount: TcxDBCurrencyEdit;
    Label9: TLabel;
    mDescription: TcxDBMemo;
    qryVendorInfo: TADODataSet;
    dsVendorInfo: TDataSource;
    Label24: TLabel;
    edtVendorName: TcxDBTextEdit;
    Label28: TLabel;
    edtVendorCity: TcxDBTextEdit;
    edtVendorState: TcxDBTextEdit;
    edtVendorZip: TcxDBTextEdit;
    Label31: TLabel;
    edtLisence: TcxDBTextEdit;
    datContact: TADODataSet;
    dspContact: TDataSetProvider;
    cdsContact: TClientDataSet;
    dsContact: TDataSource;
    GroupBox3: TGroupBox;
    grdContact: TcxGrid;
    tvContact: TcxGridDBTableView;
    tvContactID: TcxGridDBColumn;
    tvContactVendorID: TcxGridDBColumn;
    tvContactFirst_Name: TcxGridDBColumn;
    tvContactLast_Name: TcxGridDBColumn;
    tvContactTitle: TcxGridDBColumn;
    tvContactPhone: TcxGridDBColumn;
    tvContactCell: TcxGridDBColumn;
    tvContactFax: TcxGridDBColumn;
    tvContactEmail: TcxGridDBColumn;
    lvContact: TcxGridLevel;
    pnlFollowUps: TJvCaptionPanel;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsID: TcxGridDBColumn;
    tvFollowUpsPONum: TcxGridDBColumn;
    tvFollowUpsLoggedInDate: TcxGridDBColumn;
    tvFollowUpsLoggedInBy: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpsComments: TcxGridDBColumn;
    tvFollowUpsActionTakenID: TcxGridDBColumn;
    tvFollowUpsNextFollowUp: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    Label8: TLabel;
    edtJobNum: TcxDBTextEdit;
    Label17: TLabel;
    edtPart: TcxDBTextEdit;
    Label13: TLabel;
    edtContractor: TcxDBTextEdit;
    Label11: TLabel;
    edtSalesInitials: TcxDBTextEdit;
    Label18: TLabel;
    edtPDSSalesRep: TcxDBTextEdit;
    Label15: TLabel;
    edtOwner: TcxDBTextEdit;
    Label12: TLabel;
    edtJobName: TcxDBTextEdit;
    Label16: TLabel;
    edtBuyer: TcxDBTextEdit;
    Label14: TLabel;
    edtJobLocation: TcxDBTextEdit;
    Label19: TLabel;
    Label20: TLabel;
    Label3: TLabel;
    edtDateIssued: TcxDBDateEdit;
    edtIssuedBy: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edtSentToVendorDate: TcxDBDateEdit;
    cxLabel2: TcxLabel;
    edtSentToVendorBy: TcxDBTextEdit;
    edtAckByVendorBy: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edtAckByVendorDate: TcxDBDateEdit;
    cxLabel3: TcxLabel;
    cxLabel13: TcxLabel;
    edtCompleteDate: TcxDBDateEdit;
    cxLabel14: TcxLabel;
    edtCompleteBy: TcxDBTextEdit;
    cxPageControl1: TcxPageControl;
    tsMaterials: TcxTabSheet;
    cxLabel9: TcxLabel;
    edtMaterialReceivedDate: TcxDBDateEdit;
    cxLabel11: TcxLabel;
    edtMaterialDeliveredDate: TcxDBDateEdit;
    cxLabel10: TcxLabel;
    edtMaterialReceivedBy: TcxDBTextEdit;
    cxLabel12: TcxLabel;
    edtMaterialDeliveredBy: TcxDBTextEdit;
    tsLabor: TcxTabSheet;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    edtInstallStartDate: TcxDBDateEdit;
    edtInstallCompleteDate: TcxDBDateEdit;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    edtInstallStartBy: TcxDBTextEdit;
    edtInstallCompleteBy: TcxDBTextEdit;
    cxLabel15: TcxLabel;
    btnJobFolderLink: TButton;
    Label5: TLabel;
    qryProductInfo: TADODataSet;
    dsProductInfo: TDataSource;
    btnInputForm: TButton;
    edtStage: TcxDBTextEdit;
    edtStageAmount: TcxDBCurrencyEdit;
    Label6: TLabel;
    edtStageDate: TcxDBDateEdit;
    Label21: TLabel;
    mProductDescription: TcxDBMemo;
    Label22: TLabel;
    lbCancelDateM: TLabel;
    edtCancelledDateM: TcxDBDateEdit;
    lbCancelByM: TLabel;
    edtCancelledByM: TcxDBTextEdit;
    edtPONumMain: TcxDBTextEdit;
    edtSplitNumber: TcxDBTextEdit;
    Label32: TLabel;
    qrySplitCount: TADODataSet;
    btnCancelPO: TButton;
    edtCancelledByL: TcxDBTextEdit;
    edtCancelledDateL: TcxDBDateEdit;
    lbCancelDateL: TLabel;
    lbCancelByL: TcxLabel;
    btnPOSplits: TButton;
    pnlAccounting: TPanel;
    pnlAccural: TJvCaptionPanel;
    pnlCost: TJvCaptionPanel;
    btnUseInstallDate: TButton;
    Label23: TLabel;
    edtAccrualDate: TcxDBDateEdit;
    Label25: TLabel;
    edtCostBy: TcxDBTextEdit;
    btnViewPayments: TButton;
    Label26: TLabel;
    edtPaidDate: TcxDBDateEdit;
    Label27: TLabel;
    edtPaidBy: TcxDBTextEdit;
    qryPartCount: TADODataSet;
    edtPartCount: TcxTextEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datPurchaseOrderNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure edtSentToVendorDatePropertiesCloseUp(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtAckByVendorDatePropertiesCloseUp(Sender: TObject);
    procedure edtMaterialReceivedDatePropertiesCloseUp(Sender: TObject);
    procedure edtMaterialDeliveredDatePropertiesCloseUp(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datPurchaseOrderBeforePost(DataSet: TDataSet);
    procedure btnAdminClick(Sender: TObject);
    procedure tvFollowUpsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure datFollowUpNewRecord(DataSet: TDataSet);
    procedure datFollowUpBeforePost(DataSet: TDataSet);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure cdsContactBeforePost(DataSet: TDataSet);
    procedure cdsContactNewRecord(DataSet: TDataSet);
    procedure edtInstallStartDatePropertiesCloseUp(Sender: TObject);
    procedure edtInstallCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtInstallPOPropertiesChange(Sender: TObject);
    procedure btnCancelPOClick(Sender: TObject);
    procedure edtVendorPropertiesChange(Sender: TObject);
    procedure edtCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure btnInputFormClick(Sender: TObject);
    procedure btnPOSplitsClick(Sender: TObject);
    procedure edtAccrualDatePropertiesCloseUp(Sender: TObject);
    procedure btnUseInstallDateClick(Sender: TObject);
    procedure edtPaidDatePropertiesCloseUp(Sender: TObject);
    procedure btnViewPaymentsClick(Sender: TObject);
  private
    FJobID, FProductLineID, FPONum, FPONumMain, FVendorID: integer;
    FUserID: string;
    FCabinets, FSolidSurface, FTile, FWood, FCarpet, FWindow, FAppliance, FDesign: boolean;
    FMaterial, FShowInput: boolean;
    FOperations: boolean;
    procedure GetPO(const aPONum: integer);
    procedure GetVendors(const aMaterial: boolean);
    procedure GetFollowUps(const aPONum: integer);
    procedure GetJobInfo(const aJobID: integer);
    function GetProductLine(const aProductLineID: integer): String;
    function AllowPO(const aUserID: String): boolean;
    procedure GetVendor(const aVendorID: integer);
    procedure GetVendorContact(const aVendorID: integer);
    procedure GetProductInfo(const aJobID, aProductLineID: integer);
    { Private declarations }
  public
    { Public declarations }
    property PONum: integer read FPONum write FPONum;
    property PONumMain: integer read FPONumMain write FPONumMain;
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property ShowInput: boolean read FShowInput write FShowInput;
    property Operations: boolean read FOperations write FOperations;
  end;

var
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;

implementation

{$R *.dfm}

uses udmProductLines, ugasBinder, ufrmCancelPO, ufrmProductLines, ufrmPOSplits,
  ufrmPurchaseOrderPayments;

procedure TfrmProductPurchaseOrderDEF.acCancelExecute(Sender: TObject);
begin
  datPurchaseOrder.Cancel;
  if cdsContact.State in [dsEdit, dsInsert] then cdsContact.Post;
  if cdsContact.ChangeCount > 0 then cdsContact.CancelUpdates;
  datFollowUp.Cancel;
  GetPO(FPONum);
end;

procedure TfrmProductPurchaseOrderDEF.acSaveExecute(Sender: TObject);
begin
  if datPurchaseOrder.State in [dsEdit, dsInsert] then datPurchaseOrder.Post;
  if datFollowUp.State in [dsEdit, dsInsert] then datFollowUp.Post;
  if cdsContact.State in [dsEdit, dsInsert] then cdsContact.Post;
  if cdsContact.ChangeCount > 0 then cdsContact.ApplyUpdates(0);
end;

procedure TfrmProductPurchaseOrderDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    (datPurchaseOrder.Active and (datPurchaseOrder.State in [dsEdit, dsInsert])) or
    ((cdsContact.Active) and (((cdsContact.State in [dsEdit, dsInsert]) or (cdsContact.ChangeCount > 0)))) or
    (datFollowUp.Active and (datFollowUp.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmProductPurchaseOrderDEF.AllowPO(const aUserID: String): boolean;
begin
  Result := False;
  qryAllowPO.Close;
  qryAllowPO.Parameters.ParamByName('UserID').Value := aUserID;
  qryAllowPO.Open;
  if qryAllowPO.RecordCount = 1 then
    Result := qryAllowPO.FieldByName('AllowPO').AsBoolean;
  qryAllowPO.Close;
end;

procedure TfrmProductPurchaseOrderDEF.btnAdminClick(Sender: TObject);
begin
  if btnAdmin.Down then
  begin
    edtVendor.Enabled := True;
    edtOrderRef.Enabled := True;
    edtInstallPO.Enabled := True;
    edtAmount.Enabled := True;
    mDescription.Properties.ReadOnly := False;

    edtSentToVendorDate.Enabled := True;
    edtAckByVendorDate.Enabled := True;
    edtCompleteDate.Enabled := True;
    edtMaterialReceivedDate.Enabled := True;
    edtMaterialDeliveredDate.Enabled := True;
    edtInstallStartDate.Enabled := True;
    edtInstallCompleteDate.Enabled := True;
    btnCancelPO.Enabled := btnAdmin.Down;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.btnCancelPOClick(Sender: TObject);
var
  frmCancelPO: TfrmCancelPO;
begin
  if datPurchaseOrder.State in [dsEdit, dsInsert] then datPurchaseOrder.Post;
  if datFollowUp.State in [dsEdit, dsInsert] then datFollowUp.Post;
  if cdsContact.State in [dsEdit, dsInsert] then cdsContact.Post;
  if cdsContact.ChangeCount > 0 then cdsContact.ApplyUpdates(0);

  if ((datPurchaseOrder.FieldByName('InstallPO').IsNull) or
      (datPurchaseOrder.FieldByName('InstallPO').AsBoolean = False)) and
    not(datPurchaseOrder.FieldByName('MaterialReceivedDate').IsNull) then
  begin
    MessageDlg('Received PO''s cannot be Cancelled.', mtError, [mbOK], 0);
    exit;
  end;

  if (datPurchaseOrder.FieldByName('InstallPO').AsBoolean = True) and
       not(datPurchaseOrder.FieldByName('InstallCompleteDate').IsNull) then
  begin
    MessageDlg('Install Complete PO''s cannot be Cancelled.', mtError, [mbOK], 0);
    exit;
  end;

  if not(datPurchaseOrder.FieldByName('CostDate').IsNull) then
  begin
    MessageDlg('Accured PO''s cannot be Cancelled.', mtError, [mbOK], 0);
    exit;
  end;

  frmCancelPO := TfrmCancelPO.Create(self);
  try
    frmCancelPO.PONum := FPONum;
    frmCancelPO.UserID := FUserID;
    frmCancelPO.IsAdmin := btnAdmin.Down;
    frmCancelPO.ShowModal;
  finally
    frmCancelPO.Release;
  end;

  GetVendors(FMaterial);
  GetPO(FPONum);
  GetVendor(FVendorID);
  GetVendorContact(FVendorID);
  GetFollowUps(FPONum);
  GetJobInfo(FJobID);
end;

procedure TfrmProductPurchaseOrderDEF.btnInputFormClick(Sender: TObject);
var
  frmProductLines: TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmProductLines := TfrmProductLines.Create(Self);

  try
    frmProductLines.JobID := qryJobInfo.FieldByName('ID').AsInteger;
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowAppliance := FAppliance;
    frmProductLines.ShowCounterTop := FSolidSurface;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowTile := FTile;
    frmProductLines.ShowWood := FWood;
    frmProductLines.ShowCarpet := FCarpet;
    frmProductLines.ShowDesign := FDesign;
    frmProductLines.ShowWindow := FWindow;
    frmProductLines.AccountManager := False;
    frmProductLines.Operations := True;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductPurchaseOrderDEF.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmProductPurchaseOrderDEF.btnPOSplitsClick(Sender: TObject);
var
  frmPOSplits: TfrmPOSplits;
begin
  frmPOSplits := TfrmPOSplits.Create(self);
  try
    frmPOSplits.PONum := FPONumMain;
    frmPOSplits.JobID := FJobID;
    frmPOSplits.ProductLineID := FProductLineID;
    frmPOSplits.UserID:= FUserID;
    frmPOSplits.ShowModal;
  finally
    frmPOSplits.Release;
    GetPO(FPONum);
  end;
end;

procedure TfrmProductPurchaseOrderDEF.btnUseInstallDateClick(Sender: TObject);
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

procedure TfrmProductPurchaseOrderDEF.btnViewPaymentsClick(Sender: TObject);
var
  frmPurchaseOrderPayments: TfrmPurchaseOrderPayments;
begin
  frmPurchaseOrderPayments := TfrmPurchaseOrderPayments.Create(Self);
  try
    frmPurchaseOrderPayments.PONum := FPONumMain;
    frmPurchaseOrderPayments.ShowModal;
  finally
    frmPurchaseOrderPayments.Release;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.cdsContactBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('First_Name').AsString) = 0 then
  begin
    MessageDlg('Please enter a Contact Name', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.cdsContactNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('VendorID').AsInteger := FVendorID;
  DataSet.FieldByName('Login_Date').AsDateTime := Now;
  DataSet.FieldByName('Login_By').AsString := FUserID;
end;

procedure TfrmProductPurchaseOrderDEF.datFollowUpBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Contact').AsString) = 0 then
  begin
    MessageDlg
      ('Please fill in the ''Contact'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;

  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg
      ('Please fill in the ''Comments'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;

  if DataSet.FieldByName('NextFollowUp').IsNull then
  begin
    MessageDlg
      ('Please fill in the ''Follow-Up Date'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;

  if DataSet.FieldByName('ActionTakenID').IsNull then
  begin
    MessageDlg
      ('Please fill in the ''Contact Method'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.datFollowUpNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PO_Num').AsInteger := FPONum;
  DataSet.FieldByName('LoggedIn_Date').AsDateTime := Now;
  DataSet.FieldByName('LoggedIn_By').AsString := FUserID;
end;

procedure TfrmProductPurchaseOrderDEF.datPurchaseOrderBeforePost(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('Vendor').AsString := edtVendor.Text;
  DataSet.FieldByName('OriginalAmount').AsCurrency := DataSet.FieldByName('Amount').AsCurrency;

  if DataSet.FieldByName('InstallPO').IsNull then
  begin
    MessageDlg('Please select Material or Labor.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('VendorID').IsNull then
  begin
    MessageDlg('Please select a Vendor.', mtError, [mbOK], 0);
    Abort;
  end;

  if not(DataSet.FieldByName('ReworkDate').IsNull) and
      (Length(DataSet.FieldByName('ReworkComments').AsString) = 0) then
  begin
    MessageDlg('Please enter Rework Comments.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.datPurchaseOrderNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('ProductLineID').AsInteger := FProductLineID;
  DataSet.FieldByName('ProductLine').AsString := GetProductLine(FProductLineID);
  DataSet.FieldByName('Date_Issued').AsDateTime := Now;
  DataSet.FieldByName('Issued_By').AsString := FUserID;
  DataSet.FieldByName('SplitNumber').AsInteger := 1;
end;

procedure TfrmProductPurchaseOrderDEF.edtAccrualDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsPurchaseOrder.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAccrualDate.Text) = 0 then
      datPurchaseOrder.FieldByName('CostBy').Clear
    else
      datPurchaseOrder.FieldByName('CostBy').AsString := FUserID;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.edtAckByVendorDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsPurchaseOrder.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAckByVendorDate.Text) = 0 then
      datPurchaseOrder.FieldByName('AckByVendorBy').Clear
    else
      datPurchaseOrder.FieldByName('AckByVendorBy').AsString := FUserID;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.edtCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsPurchaseOrder.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCompleteDate.Text) = 0 then
      datPurchaseOrder.FieldByName('CompleteBy').Clear
    else
      datPurchaseOrder.FieldByName('CompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.edtInstallCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsPurchaseOrder.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtInstallCompleteDate.Text) = 0 then
      datPurchaseOrder.FieldByName('InstallCompleteBy').Clear
    else
      datPurchaseOrder.FieldByName('InstallCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.edtInstallPOPropertiesChange(
  Sender: TObject);
begin
  if edtInstallPO.Text = 'Material' then
  begin
    cxPageControl1.ActivePageIndex := 0;
    FMaterial := True;
  end;

  if edtInstallPO.Text = 'Labor' then
  begin
    cxPageControl1.ActivePageIndex := 1;
    FMaterial := False;
  end;
  GetVendors(FMaterial);
end;

procedure TfrmProductPurchaseOrderDEF.edtInstallStartDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsPurchaseOrder.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtInstallStartDate.Text) = 0 then
      datPurchaseOrder.FieldByName('InstallStartBy').Clear
    else
      datPurchaseOrder.FieldByName('InstallStartBy').AsString := FUserID;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.edtMaterialDeliveredDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsPurchaseOrder.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtMaterialDeliveredDate.Text) = 0 then
      datPurchaseOrder.FieldByName('MaterialDeliveredBy').Clear
    else
      datPurchaseOrder.FieldByName('MaterialDeliveredBy').AsString := FUserID;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.edtMaterialReceivedDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsPurchaseOrder.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtMaterialReceivedDate.Text) = 0 then
      datPurchaseOrder.FieldByName('MaterialReceivedBy').Clear
    else
      datPurchaseOrder.FieldByName('MaterialReceivedBy').AsString := FUserID;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.edtPaidDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsPurchaseOrder.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtPaidDate.Text) = 0 then
      datPurchaseOrder.FieldByName('PaidBy').Clear
    else
      datPurchaseOrder.FieldByName('PaidBy').AsString := FUserID;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.edtSentToVendorDatePropertiesCloseUp(
  Sender: TObject);
begin
  if dsPurchaseOrder.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtSentToVendorDate.Text) = 0 then
      datPurchaseOrder.FieldByName('SentToVendorBy').Clear
    else
      datPurchaseOrder.FieldByName('SentToVendorBy').AsString := FUserID;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.edtVendorPropertiesChange(
  Sender: TObject);
begin
  GetVendor(qryVendors.FieldByName('VendorID').AsInteger);
  GetVendorContact(qryVendors.FieldByName('VendorID').AsInteger);
end;

procedure TfrmProductPurchaseOrderDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datPurchaseOrder.State in [dsEdit, dsInsert]) or
      (datFollowUp.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datPurchaseOrder.State in [dsEdit, dsInsert] then datPurchaseOrder.Post;
      if datFollowUp.State in [dsEdit, dsInsert] then datFollowUp.Post;
    end
    else
    begin
      datPurchaseOrder.Cancel;
      datFollowUp.Cancel;
    end;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.FormShow(Sender: TObject);
begin
  cxPageControl1.HideTabs := True;
  btnInputForm.Visible := ShowInput;
  FCabinets := FProductLineID = 1;
  FAppliance := FProductLineID = 2;
  FSolidSurface := FProductLineID = 3;
  FTile := FProductLineID = 5;
  FWood := FProductLineID = 6;
  FCarpet := FProductLineID = 7;
  FWindow := FProductLineID = 8;
  FDesign := FProductLineID = 9;

  if FOperations then
  begin
    edtAccrualDate.Enabled := False;
    edtPaidDate.Enabled := False;
    btnUseInstallDate.Enabled := False;
  end;

  if FCabinets then
  begin
    pnlProductLine.Caption := 'Cabinets';
    pnlProductLine.Color := gasBinder.styCabinets.Color;
    pnlJobInfo.CaptionColor := gasBinder.styCabinets.Color;
    pnlPOInfo.CaptionColor := gasBinder.styCabinets.Color;
  end
  else
  if FAppliance then
  begin
    pnlProductLine.Caption := 'Appliance';
    pnlProductLine.Color := gasBinder.styAppliance.Color;
    pnlJobInfo.CaptionColor := gasBinder.styAppliance.Color;
    pnlPOInfo.CaptionColor := gasBinder.styAppliance.Color;
  end
  else
  if FSolidSurface then
  begin
    pnlProductLine.Caption := 'Solid Surface';
    pnlProductLine.Color := gasBinder.stySolidSurface.Color;
    pnlJobInfo.CaptionColor := gasBinder.stySolidSurface.Color;
    pnlPOInfo.CaptionColor := gasBinder.stySolidSurface.Color;
  end
  else
  if FTile then
  begin
    pnlProductLine.Caption := 'Tile';
    pnlProductLine.Color := gasBinder.styTile.Color;
    pnlJobInfo.CaptionColor := gasBinder.styTile.Color;
    pnlPOInfo.CaptionColor := gasBinder.styTile.Color;
  end
  else
  if FWood then
  begin
    pnlProductLine.Caption := 'Wood';
    pnlProductLine.Color := gasBinder.styWood.Color;
    pnlJobInfo.CaptionColor := gasBinder.styWood.Color;
    pnlPOInfo.CaptionColor := gasBinder.styWood.Color;
  end
  else
  if FCarpet then
  begin
    pnlProductLine.Caption := 'Carpet';
    pnlProductLine.Color := gasBinder.styCarpet.Color;
    pnlJobInfo.CaptionColor := gasBinder.styCarpet.Color;
    pnlPOInfo.CaptionColor := gasBinder.styCarpet.Color;
  end
  else
  if FWindow then
  begin
    pnlProductLine.Caption := 'Window Covering';
    pnlProductLine.Color := gasBinder.styWindow.Color;
    pnlJobInfo.CaptionColor := gasBinder.styWindow.Color;
    pnlPOInfo.CaptionColor := gasBinder.styWindow.Color;
  end
  else
  if FDesign then
  begin
    pnlProductLine.Caption := 'Design Services';
    pnlProductLine.Color := gasBinder.styDesign.Color;
    pnlJobInfo.CaptionColor := gasBinder.styDesign.Color;
    pnlPOInfo.CaptionColor := gasBinder.styDesign.Color;
  end;

  qryMethodOfContact.Close;
  qryMethodOfContact.Open;

//  GetVendors(FMaterial);
  GetPO(FPONum);
  GetVendor(FVendorID);
  GetVendorContact(FVendorID);
  GetFollowUps(FPONum);
  GetJobInfo(FJobID);
  GetProductInfo(JobID, FProductLineID);
  btnAdmin.Enabled := AllowPO(FUserID);
end;

procedure TfrmProductPurchaseOrderDEF.GetFollowUps(const aPONum: integer);
begin
  datFollowUp.Close;
  datFollowUp.Parameters.ParamByName('PONum').Value := aPONum;
  datFollowUp.Open;
end;

procedure TfrmProductPurchaseOrderDEF.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
  btnJobFolderLink.Enabled := Length(qryJobInfo.FieldByName('JobFolderLink').AsString) > 0;
end;

procedure TfrmProductPurchaseOrderDEF.GetPO(const aPONum: integer);
begin
  datPurchaseOrder.Close;
  datPurchaseOrder.Parameters.ParamByName('PONum').Value := aPONum;
  datPurchaseOrder.Open;
  if datPurchaseOrder.RecordCount = 1 then ToolBar1.SetFocus;

  FVendorID := datPurchaseOrder.FieldByName('VendorID').AsInteger;

  edtVendor.Enabled := datPurchaseOrder.FieldByName('VendorID').IsNull;
  edtOrderRef.Enabled := datPurchaseOrder.FieldByName('OrderReference').IsNull;
  edtInstallPO.Enabled := datPurchaseOrder.FieldByName('InstallPO').IsNull;
  edtAmount.Enabled := datPurchaseOrder.FieldByName('Amount').IsNull;
  mDescription.Properties.ReadOnly := not(datPurchaseOrder.FieldByName('Description').IsNull);

  edtSentToVendorDate.Enabled := datPurchaseOrder.FieldByName('SentToVendorDate').IsNull;
  edtAckByVendorDate.Enabled := datPurchaseOrder.FieldByName('AckByVendorDate').IsNull;
  edtCompleteDate.Enabled := datPurchaseOrder.FieldByName('CompleteDate').IsNull;
  edtMaterialReceivedDate.Enabled := datPurchaseOrder.FieldByName('MaterialReceivedDate').IsNull;
  edtMaterialDeliveredDate.Enabled := datPurchaseOrder.FieldByName('MaterialDeliveredDate').IsNull;
  edtInstallStartDate.Enabled := datPurchaseOrder.FieldByName('InstallStartDate').IsNull;
  edtInstallCompleteDate.Enabled := datPurchaseOrder.FieldByName('InstallCompleteDate').IsNull;

  if datPurchaseOrder.FieldByName('CancelledDate').IsNull then
  begin
    lbCancelDateM.Visible := False;
    lbCancelByM.Visible := False;
    edtCancelledDateM.Visible := False;
    edtCancelledByM.Visible := False;
    lbCancelDateL.Visible := False;
    lbCancelByL.Visible := False;
    edtCancelledDateL.Visible := False;
    edtCancelledByL.Visible := False;
  end
  else
  begin
    lbCancelDateM.Visible := True;
    lbCancelByM.Visible := True;
    edtCancelledDateM.Visible := True;
    edtCancelledByM.Visible := True;
    lbCancelDateL.Visible := True;
    lbCancelByL.Visible := True;
    edtCancelledDateL.Visible := True;
    edtCancelledByL.Visible := True;
  end;

  if (datPurchaseOrder.FieldByName('SplitNumber').AsInteger = 1) or (datPurchaseOrder.FieldByName('SplitNumber').IsNull) then
  begin
    edtPONumMain.Visible := False;
    edtPONum.Visible := True;
  end
  else
  begin
    edtPONumMain.Visible := True;
    edtPONum.Visible := False;
  end;

  qrySplitCount.Close;
  qrySplitCount.Parameters.ParamByName('PONum').Value := aPONum;
  qrySplitCount.Open;
  if qrySplitCount.RecordCount = 1 then
    btnPOSplits.Caption := 'View/Add Splits ('+ qrySplitCount.FieldByName('SplitCount').AsString+')';
  qrySplitCount.Close;

  qryPartCount.Close;
  qryPartCount.Parameters.ParamByName('PONum').Value := aPONum;
  qryPartCount.Open;
  if qryPartCount.RecordCount = 1 then
  begin
    edtPartCount.Text := qryPartCount.FieldByName('SplitCount').AsString;
  end;
  qryPartCount.Close;

  if not(datPurchaseOrder.FieldByName('CancelledDate').IsNull) then
  begin
    edtInstallPO.Enabled := False;
    edtVendor.Enabled := False;
    edtOrderRef.Enabled := False;
    edtAmount.Enabled := False;
    mDescription.Enabled := False;
    edtSentToVendorDate.Enabled := False;
    edtAckByVendorDate.Enabled := False;
    edtCompleteDate.Enabled := False;
    edtInstallStartDate.Enabled := False;
    edtInstallCompleteDate.Enabled := False;
    btnUseInstallDate.Enabled := False;
    edtAccrualDate.Enabled := False;
    edtPaidDate.Enabled := False;
    btnPOSplits.Enabled := False;
    btnCancelPO.Enabled := False;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.GetProductInfo(const aJobID,
  aProductLineID: integer);
begin
  qryProductInfo.Close;
  qryProductInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryProductInfo.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryProductInfo.Open;
end;

function TfrmProductPurchaseOrderDEF.GetProductLine(const aProductLineID: integer): String;
begin
  Result := '';
  if aProductLineID = 1 then Result := 'Cabinets'
  else
  if aProductLineID = 2 then Result := 'Appliance'
  else
  if aProductLineID = 3 then Result := 'Solid Surface'
  else
  if aProductLineID = 4 then Result := 'Flooring'
  else
  if aProductLineID = 5 then Result := 'Tile'
  else
  if aProductLineID = 6 then Result := 'Wood'
  else
  if aProductLineID = 7 then Result := 'Carpet'
  else
  if aProductLineID = 8 then Result := 'Window Covering'
  else
  if aProductLineID = 9 then Result := 'Design Services';
end;

procedure TfrmProductPurchaseOrderDEF.GetVendor(const aVendorID: integer);
begin
  qryVendorInfo.Close;
  qryVendorInfo.Parameters.ParamByName('VendorID').Value := aVendorID;
  qryVendorInfo.Open;
end;

procedure TfrmProductPurchaseOrderDEF.GetVendorContact(
  const aVendorID: integer);
begin
  cdsContact.Close;
  datContact.Parameters.ParamByName('VendorID').Value := aVendorID;
  cdsContact.Open;
end;

procedure TfrmProductPurchaseOrderDEF.GetVendors(const aMaterial: boolean);
begin
  qryVendors.Close;
  qryVendors.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
  qryVendors.Parameters.ParamByName('Material').Value := aMaterial;
  qryVendors.Open;
end;

procedure TfrmProductPurchaseOrderDEF.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmProductPurchaseOrderDEF.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then abort;
end;

procedure TfrmProductPurchaseOrderDEF.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductPurchaseOrderDEF.tvFollowUpsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  begin
    if ((tvFollowUps.Controller.FocusedRowIndex = -1) and
         (AItem <> tvFollowUpsLoggedInDate) and
          (AItem <> tvFollowUpsID) and
           (AItem <> tvFollowUpsPONum) and
            (AItem <> tvFollowUpsLoggedInBy)) then
      AAllow := True
    else
      AAllow := False;
  end;
end;

procedure TfrmProductPurchaseOrderDEF.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_DOWN) or (Key = VK_UP) then abort;
end;

end.
