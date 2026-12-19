unit ufrmProductWorkOrderDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, cxMemo, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, dxCore,
  cxDateUtils, Data.DB, Data.Win.ADODB, cxCalendar, cxCurrencyEdit, dxmdaset,
  cxLabel, cxDBLabel, cxImageComboBox, cxCheckBox, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxHyperLinkEdit, Vcl.Menus, System.UITypes, dxBarBuiltInMenu, cxPC,
  cxSpinEdit, cxTimeEdit, Vcl.ExtDlgs, frxClass, frxDBSet, winapi.ShellAPI,
  System.StrUtils, dxShellDialogs, dxUIAClasses, frCoreClasses;

type
  TfrmProductWorkOrderDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    datWorkOrder: TADODataSet;
    dsWorkOrder: TDataSource;
    ToolButton1: TToolButton;
    qryType: TADODataSet;
    dsType: TDataSource;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    qryAssignedTo: TADODataSet;
    dsAssignedTo: TDataSource;
    dsFollowUps: TDataSource;
    qryActionTaken: TADODataSet;
    dsActionTaken: TDataSource;
    qryJobContacts: TADODataSet;
    dsJobContacts: TDataSource;
    updJobRole: TADOCommand;
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
    pnlJobInfo: TJvCaptionPanel;
    Label8: TLabel;
    Label17: TLabel;
    Label3: TLabel;
    Label11: TLabel;
    Label18: TLabel;
    Label15: TLabel;
    Label5: TLabel;
    Label16: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label19: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtSalesInitials: TcxDBTextEdit;
    edtPDSSalesRep: TcxDBTextEdit;
    edtOwner: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtBuyer: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtStage: TcxDBTextEdit;
    edtStageAmount: TcxDBCurrencyEdit;
    edtStageDate: TcxDBDateEdit;
    mProductDescription: TcxDBMemo;
    qryProductInfo: TADODataSet;
    dsProductInfo: TDataSource;
    pnlProductLine: TPanel;
    datFollowUps: TADODataSet;
    qryMethodOfContactJobs: TADODataSet;
    dsMethodOfContactJobs: TDataSource;
    qryProductLines: TADODataSet;
    dsProductLines: TDataSource;
    btnViewRework: TButton;
    qryReworkCount: TADODataSet;
    btnCost: TButton;
    dsWOPOs: TDataSource;
    qryWOPOs: TADODataSet;
    btnPO: TButton;
    qryGetMiscChargeAmount: TADODataSet;
    dsGetMiscChargeAmount: TDataSource;
    Label32: TLabel;
    edtpdPlan: TcxDBTextEdit;
    Label33: TLabel;
    edtElevation: TcxDBTextEdit;
    Label35: TLabel;
    edtLayout: TcxDBTextEdit;
    pnlLeft: TPanel;
    pnlJobContacts: TJvCaptionPanel;
    grdJobContacts: TcxGrid;
    tvJobContacts: TcxGridDBTableView;
    tvJobContactsJobID: TcxGridDBColumn;
    tvJobContactsID: TcxGridDBColumn;
    tvJobContactsRoleType: TcxGridDBColumn;
    tvJobContactsFirst_Name: TcxGridDBColumn;
    tvJobContactsLast_Name: TcxGridDBColumn;
    tvJobContactsTitle: TcxGridDBColumn;
    tvJobContactsPhone: TcxGridDBColumn;
    tvJobContactsCell: TcxGridDBColumn;
    tvJobContactsEmail: TcxGridDBColumn;
    tvJobContactsName: TcxGridDBColumn;
    tvJobContactsSort: TcxGridDBColumn;
    lvJobContacts: TcxGridLevel;
    pnlPO: TJvCaptionPanel;
    grdPOs: TcxGrid;
    tvPOs: TcxGridDBTableView;
    tvPOsPO_Num: TcxGridDBColumn;
    tvPOsPONumMain: TcxGridDBColumn;
    tvPOsSplitNumber: TcxGridDBColumn;
    tvPOsSplitCount: TcxGridDBColumn;
    tvPOsPOType: TcxGridDBColumn;
    tvPOsVendor: TcxGridDBColumn;
    tvPOsAmount: TcxGridDBColumn;
    tvPOsDescription: TcxGridDBColumn;
    lvPOs: TcxGridLevel;
    pnlFollowUp: TJvCaptionPanel;
    ScrollBox1: TScrollBox;
    pnlLogin: TJvCaptionPanel;
    pnlProcessed: TJvCaptionPanel;
    pnlReceived: TJvCaptionPanel;
    pnlInstallStart: TJvCaptionPanel;
    pnlComplete: TJvCaptionPanel;
    Label2: TLabel;
    edtLoginDate: TcxDBDateEdit;
    Label1: TLabel;
    edtLoginBy: TcxDBTextEdit;
    Label27: TLabel;
    edtReadyToScheduleDate: TcxDBDateEdit;
    Label20: TLabel;
    edtReadyToScheduleBy: TcxDBTextEdit;
    Label28: TLabel;
    edtStartDate: TcxDBDateEdit;
    Label23: TLabel;
    edtStartBy: TcxDBTextEdit;
    Label29: TLabel;
    edtCompleteDate: TcxDBDateEdit;
    Label24: TLabel;
    edtCompleteBy: TcxDBTextEdit;
    gbProcessInfoMC: TGroupBox;
    Label12: TLabel;
    Label14: TLabel;
    edtTotalMiscCharge: TcxDBCurrencyEdit;
    edtMiscChargeSent: TcxDBDateEdit;
    gbProcessInfo: TGroupBox;
    Label34: TLabel;
    Label31: TLabel;
    edtCostsCompleteDate: TcxDBDateEdit;
    edtCostsCompleteBy: TcxDBTextEdit;
    Label26: TLabel;
    edtProcessedDate: TcxDBDateEdit;
    Label13: TLabel;
    edtProcessedBy: TcxDBTextEdit;
    pnlWOInfo: TJvCaptionPanel;
    Label10: TLabel;
    Label4: TLabel;
    Label9: TLabel;
    lbCancelBy: TLabel;
    edtID: TcxDBTextEdit;
    edtType: TcxDBLookupComboBox;
    edtDescription: TcxDBMemo;
    edtCancelledBy: TcxDBTextEdit;
    edtCancelledDate: TcxDBDateEdit;
    btnCancelWO: TButton;
    Label36: TLabel;
    edtAddress: TcxDBTextEdit;
    tvPOsEstimatedArrivalDate: TcxGridDBColumn;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    edtTechnician: TcxDBTextEdit;
    edtStopNumber: TcxDBCurrencyEdit;
    edtAppointmentDate: TcxDBDateEdit;
    edtAppointmentTime: TcxDBTimeEdit;
    edtScheduledBy: TcxDBTextEdit;
    edtScheduledDate: TcxDBDateEdit;
    Button1: TButton;
    Label43: TLabel;
    edtImagePath: TcxDBHyperLinkEdit;
    pmImage: TPopupMenu;
    AddImage1: TMenuItem;
    ClearImage1: TMenuItem;
    OpenPictureDialog1: TOpenPictureDialog;
    frxWorkOrderPrint: TfrxReport;
    frxWorkOrder: TfrxDBDataset;
    qryPrintWorkorder: TADODataSet;
    dsPrintWorkorder: TDataSource;
    btnJobFolderLink: TButton;
    qryPrintPOs: TADODataSet;
    dsPrintPOs: TDataSource;
    frxPurchaseOrders: TfrxDBDataset;
    qryPOCount: TADODataSet;
    Label25: TLabel;
    edtBuilderPOReceiveDate: TcxDBDateEdit;
    Label30: TLabel;
    edtBuilderPOReceiveBy: TcxDBTextEdit;
    mPaymentNotes: TcxDBMemo;
    Label44: TLabel;
    Label45: TLabel;
    edtBuilderPOLink: TcxDBHyperLinkEdit;
    pmBuildPO: TPopupMenu;
    AddLink1: TMenuItem;
    ClearLink1: TMenuItem;
    qryJobDocs: TADODataSet;
    dxOpenFileDialog1: TdxOpenFileDialog;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsID: TcxGridDBColumn;
    tvFollowUpsWONum: TcxGridDBColumn;
    tvFollowUpsLoggedDate: TcxGridDBColumn;
    tvFollowUpsLoggedBy: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpsFollowUpNotes: TcxGridDBColumn;
    tvFollowUpsActionTakenID: TcxGridDBColumn;
    tvFollowUpsNextFollowUp: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datWorkOrderNewRecord(DataSet: TDataSet);
    procedure datFollowUpsNewRecord(DataSet: TDataSet);
    procedure datFollowUpsBeforePost(DataSet: TDataSet);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datWorkOrderAfterPost(DataSet: TDataSet);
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
    procedure edtTypePropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure edtProcessedDatePropertiesCloseUp(Sender: TObject);
    procedure edtReadyToScheduleDatePropertiesCloseUp(Sender: TObject);
    procedure edtStartDatePropertiesCloseUp(Sender: TObject);
    procedure edtCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtCancelledDatePropertiesCloseUp(Sender: TObject);
    procedure btnCancelWOClick(Sender: TObject);
    procedure btnViewReworkClick(Sender: TObject);
    procedure btnCostClick(Sender: TObject);
    procedure edtTypePropertiesCloseUp(Sender: TObject);
    procedure btnPOClick(Sender: TObject);
    procedure edtCostsCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtTechnicianPropertiesChange(Sender: TObject);
    procedure ClearImage1Click(Sender: TObject);
    procedure AddImage1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure edtBuilderPOReceiveDatePropertiesCloseUp(Sender: TObject);
    procedure qryProductInfoAfterOpen(DataSet: TDataSet);
    procedure AddLink1Click(Sender: TObject);
    procedure ClearLink1Click(Sender: TObject);
    procedure datWorkOrderAfterOpen(DataSet: TDataSet);
    procedure edtAppointmentDatePropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
    FProductID: integer;
    FUserID: String;
    FWOID: integer;
    FJobID: integer;
    FCabinets, FSolidSurface, FTile, FWood, FCarpet, FWindow, FAppliance, FDesign: boolean;
    FProductLineID: integer;
    FOperations: boolean;
    FAccountManager: boolean;
    procedure GetJobInfo(const aJobID: integer);
    procedure GetJobContacts(const aJobID: integer);
    procedure GetProductInfo(const aJobID, aProductLineID: integer);
    procedure GetWorkOrder(const aWONum: integer);
    procedure GetFollowUps(const aWONum: integer);
    procedure GetMiscChargeAmount(const aWOID: integer);
    procedure GetWOPOs(const aWOID: integer);
    procedure UpdateJobRole(const aRole: String; const aJobID: integer);
    function ReworkCount(const aJobID: integer): integer;
    function GetJobWorkOrderFolder(const aJobNum: String): String;
    procedure CopyFile(SourceName, TargetName : String);
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: String read FUserID write FUserID;
    property WOID: integer read FWOID write FWOID;
    property JobID: integer read FJobID write FJobID;
    property Operations: boolean read FOperations write FOperations;
    property AccountManager: boolean read FAccountManager write FAccountManager;
  end;

var
  frmProductWorkOrderDEF: TfrmProductWorkOrderDEF;

implementation

{$R *.dfm}

uses udmProductLines, ufrmJobContactList, ugasBinder, ufrmCancelWO,
  ufrmProductReWorks, ufrmProductCostingDEF, ufrmProductPurchaseOrders;

procedure TfrmProductWorkOrderDEF.acCancelExecute(Sender: TObject);
begin
  datWorkOrder.Cancel;
  GetWorkOrder(FWOID);
  GetWOPOs(FWOID);
  GetMiscChargeAmount(FWOID);

  datFollowUps.Cancel;
  GetFollowUps(FWOID);
end;

procedure TfrmProductWorkOrderDEF.acSaveExecute(Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;
  if datFollowUps.State in [dsEdit, dsInsert] then datFollowUps.Post;
end;

procedure TfrmProductWorkOrderDEF.AddImage1Click(Sender: TObject);
begin
  if OpenPictureDialog1.Execute() then
  begin
    if FileExists(OpenPictureDialog1.FileName) then
    begin
      if not(datWorkOrder.State in [dsEdit, dsInsert]) then datWorkOrder.Edit;
      datWorkOrder.FieldByName('BuilderPOLink').AsString := GetJobWorkOrderFolder(edtJobNum.Text)+ExtractFileName(OpenPictureDialog1.FileName);
      CopyFile(OpenPictureDialog1.FileName,GetJobWorkOrderFolder(edtJobNum.Text)+ExtractFileName(OpenPictureDialog1.FileName));
      datWorkOrder.Post;
    end;
  end;
end;

procedure TfrmProductWorkOrderDEF.AddLink1Click(Sender: TObject);
begin
  if dxOpenFileDialog1.Execute() then
  begin
    if FileExists(dxOpenFileDialog1.FileName) then
    begin
      if not(datWorkOrder.State in [dsEdit, dsInsert]) then datWorkOrder.Edit;
      datWorkOrder.FieldByName('BuilderPOLink').AsString := GetJobWorkOrderFolder(edtJobNum.Text)+ExtractFileName(dxOpenFileDialog1.FileName);
      CopyFile(dxOpenFileDialog1.FileName,GetJobWorkOrderFolder(edtJobNum.Text)+ExtractFileName(dxOpenFileDialog1.FileName));
      datWorkOrder.Post;
    end;
  end;
end;

procedure TfrmProductWorkOrderDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
      (datWorkOrder.Active and (datWorkOrder.State in [dsEdit, dsInsert])) or
      (datFollowUps.Active and (datFollowUps.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
  btnViewRework.Enabled := not(acSave.Enabled) and (datWorkOrder.RecordCount <> 0);
end;

procedure TfrmProductWorkOrderDEF.btnCancelWOClick(Sender: TObject);
var
  frmCancelWO: TfrmCancelWO;
begin
  qryPOCount.Close;
  qryPOCount.Parameters.ParamByName('WOID').Value := FWOID;
  qryPOCount.Open;
  if (qryPOCount.RecordCount = 1) and (qryPOCount.FieldByName('POCount').AsInteger > 0) then
  begin
    MessageDlg('Cannot cancel a Work Order with open Purchase Orders.', mtWarning, [mbOK], 0);
  end
  else
  begin
    frmCancelWO := TfrmCancelWO.Create(self);
    try
      frmCancelWO.WOID := FWOID;
      frmCancelWO.UserID := FUserID;
      frmCancelWO.IsAdmin := True; //btnAdmin.Down;
      frmCancelWO.ShowModal;
    finally
      frmCancelWO.Release;
    end;

    GetJobInfo(FJobID);
    GetJobContacts(FJobID);
    GetWorkOrder(FWOID);
    GetProductInfo(FJobID, FProductLineID);
    GetFollowUps(FWOID);
    GetWOPOs(FWOID);
    GetMiscChargeAmount(FWOID);
  end;
end;

procedure TfrmProductWorkOrderDEF.btnCostClick(Sender: TObject);
var
  frmProductCostingDEF: TfrmProductCostingDEF;
begin
  Screen.Cursor := crSQLWait;
  if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;
  if datFollowUps.State in [dsEdit, dsInsert] then datFollowUps.Post;
  frmProductCostingDEF := TfrmProductCostingDEF.Create(Self);
  try
    frmProductCostingDEF.JobID := FJobID;
    frmProductCostingDEF.UserID := FUserID;
    frmProductCostingDEF.ProductLineID := FProductLineID;
    frmProductCostingDEF.WOID := FWOID;
    frmProductCostingDEF.ShowModal;
  finally
    frmProductCostingDEF.Release;
  end;
  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
  GetMiscChargeAmount(FWOID);
  GetWorkOrder(FWOID);
  GetProductInfo(FJobID, FProductLineID);
  GetFollowUps(FWOID);
  GetWOPOs(FWOID);
  Screen.Cursor := crDefault;
end;

procedure TfrmProductWorkOrderDEF.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmProductWorkOrderDEF.btnPOClick(Sender: TObject);
var
  frmProductPurchaseOrders : TfrmProductPurchaseOrders;
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;

  Screen.Cursor := crSQLWait;
  frmProductPurchaseOrders := TfrmProductPurchaseOrders.Create(self);
  try
    frmProductPurchaseOrders.JobID := FJobID;
    frmProductPurchaseOrders.WOID := FWOID;
    frmProductPurchaseOrders.ProductLineID := FProductLineID;
    frmProductPurchaseOrders.UserID := gasBinder.UserID;;
    frmProductPurchaseOrders.Operations := True;
    frmProductPurchaseOrders.ShowModal;
  finally
    frmProductPurchaseOrders.Release;
  end;

  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
  GetWorkOrder(FWOID);
  GetProductInfo(FJobID, FProductLineID);
  GetFollowUps(FWOID);
  GetWOPOs(FWOID);
  GetMiscChargeAmount(FWOID);

  Screen.Cursor := crDefault;
end;

procedure TfrmProductWorkOrderDEF.btnViewReworkClick(Sender: TObject);
var
  frmProductReworks: TfrmProductReworks;
begin
  Screen.Cursor := crSQLWait;

  if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;
  if datFollowUps.State in [dsEdit, dsInsert] then datFollowUps.Post;

  frmProductReworks := TfrmProductReworks.Create(Self);
  try
    frmProductReworks.WOID := FWOID;
    frmProductReworks.ProductLineID := FProductLineID;
    frmProductReworks.JobID := FJobID;
    frmProductReworks.UserID := FUserID;
    frmProductReworks.ShowModal;
  finally
    frmProductReworks.Release;
  end;
  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
  GetMiscChargeAmount(FWOID);
  GetWorkOrder(FWOID);
  GetProductInfo(FJobID, FProductLineID);
  GetFollowUps(FWOID);
  GetWOPOs(FWOID);
  Screen.Cursor := crDefault;
end;

procedure TfrmProductWorkOrderDEF.Button1Click(Sender: TObject);
begin
  qryPrintWorkorder.Close;
  qryPrintWorkorder.Parameters.ParamByName('WOID').Value := FWOID;
  qryPrintWorkorder.Open;

  qryPrintPOs.Close;
  qryPrintPOs.Parameters.ParamByName('WOID').Value := FWOID;
  qryPrintPOs.Open;

  if frxWorkOrderPrint.PrepareReport then frxWorkOrderPrint.ShowPreparedReport;
  qryPrintWorkorder.Close;
  qryPrintPOs.Close;
end;

procedure TfrmProductWorkOrderDEF.Clear1Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID, sContactID, sRole: String;
begin
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsJobID.Index));
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, FJobID);
  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
end;

procedure TfrmProductWorkOrderDEF.ClearImage1Click(Sender: TObject);
begin
  if not(datWorkOrder.State in [dsEdit, dsInsert]) then datWorkOrder.Edit;
  datWorkOrder.FieldByName('ImagePath').Clear;
end;

procedure TfrmProductWorkOrderDEF.ClearLink1Click(Sender: TObject);
begin
  if not(datWorkOrder.State in [dsEdit, dsInsert]) then datWorkOrder.Edit;
  datWorkOrder.FieldByName('BuilderPOLink').Clear;
end;

procedure TfrmProductWorkOrderDEF.CopyFile(SourceName, TargetName: String);
var
  Stream1, Stream2 : TFileStream;
begin
  Stream1 := TFileStream.Create(SourceName, fmOpenRead);
  try
    Stream2 := TFileStream.Create(TargetName, fmOpenWrite or fmCreate);
      try
        Stream2.CopyFrom(Stream1, Stream1.Size);
      finally
        Stream2.Free;
      end;
  finally
    Stream1.Free;
  end;
end;

procedure TfrmProductWorkOrderDEF.datWorkOrderAfterOpen(DataSet: TDataSet);
begin
  edtCompleteDate.Enabled :=
    not((DataSet.FieldByName('TypeID').AsInteger = 3) and
      (qryGetMiscChargeAmount.FieldByName('TotalMiscCharge').AsCurrency = 0));
end;

procedure TfrmProductWorkOrderDEF.datWorkOrderAfterPost(DataSet: TDataSet);
begin
  FWOID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmProductWorkOrderDEF.datWorkOrderNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
  DataSet.FieldByName('ProductLineID').AsInteger := FProductLineID;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoginDate').AsDateTime := Now;
  DataSet.FieldByName('LoginBy').AsString := FUserID;
  DataSet.FieldByName('TypeID').AsInteger := 5; // Undetermined
end;

procedure TfrmProductWorkOrderDEF.datFollowUpsBeforePost(
  DataSet: TDataSet);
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
      ('Please fill in the ''Follow-Up Comments'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;

  if DataSet.FieldByName('FollowUpDate').IsNull then
  begin
    MessageDlg
      ('Please fill in the ''Follow-up Date'' field before posting a new follow-up record.',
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

procedure TfrmProductWorkOrderDEF.datFollowUpsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('WONum').AsInteger := FWOID;
end;

procedure TfrmProductWorkOrderDEF.edtAppointmentDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  if Length(edtAppointmentDate.Text) = 0 then edtAppointmentTime.Clear;

  if datWorkOrder.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppointmentDate.Text) = 0 then
      datWorkOrder.FieldByName('BuilderPOReceivedBy').Clear
    else
      datWorkOrder.FieldByName('BuilderPOReceivedBy').AsString := FUserID;
  end;
end;

procedure TfrmProductWorkOrderDEF.edtBuilderPOReceiveDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then
  begin
    if Length(edtBuilderPOReceiveDate.Text) = 0 then
      datWorkOrder.FieldByName('BuilderPOReceivedBy').Clear
    else
      datWorkOrder.FieldByName('BuilderPOReceivedBy').AsString := FUserID;
  end;
end;

procedure TfrmProductWorkOrderDEF.edtCancelledDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCancelledDate.Text) = 0 then
      datWorkOrder.FieldByName('ClosedBy').Clear
    else
      datWorkOrder.FieldByName('ClosedBy').AsString := FUserID;
  end;
end;

procedure TfrmProductWorkOrderDEF.edtCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCompleteDate.Text) = 0 then
      datWorkOrder.FieldByName('CompleteBy').Clear
    else
      datWorkOrder.FieldByName('CompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProductWorkOrderDEF.edtCostsCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCostsCompleteDate.Text) = 0 then
      datWorkOrder.FieldByName('CostsCompleteBy').Clear
    else
      datWorkOrder.FieldByName('CostsCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProductWorkOrderDEF.edtProcessedDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then
  begin
    if Length(edtProcessedDate.Text) = 0 then
      datWorkOrder.FieldByName('ProcessedBy').Clear
    else
      datWorkOrder.FieldByName('ProcessedBy').AsString := FUserID;
  end;
end;

procedure TfrmProductWorkOrderDEF.edtReadyToScheduleDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then
  begin
    if Length(edtReadyToScheduleDate.Text) = 0 then
      datWorkOrder.FieldByName('ReadyToScheduleBy').Clear
    else
      datWorkOrder.FieldByName('ReadyToScheduleBy').AsString := FUserID;
  end;
end;

procedure TfrmProductWorkOrderDEF.edtStartDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then
  begin
    if Length(edtSTartDate.Text) = 0 then
      datWorkOrder.FieldByName('StartBy').Clear
    else
      datWorkOrder.FieldByName('StartBy').AsString := FUserID;
  end;
end;

procedure TfrmProductWorkOrderDEF.edtTechnicianPropertiesChange(
  Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then
  begin
    if (Length(edtTechnician.Text) <> 0) or
        (edtStopNumber.Value <> 0) or
         (Length(edtAppointmentDate.Text) <> 0) then
    begin
      datWorkOrder.FieldByName('ScheduledBy').AsString := FUserID;
      datWorkOrder.FieldByName('ScheduledDate').AsDateTime := Now;
    end
    else
    begin
      datWorkOrder.FieldByName('ScheduledBy').Clear;
      datWorkOrder.FieldByName('ScheduledDate').Clear;
    end;
  end;
end;

procedure TfrmProductWorkOrderDEF.edtTypePropertiesCloseUp(Sender: TObject);
begin
  if edtType.Text = 'Misc Charge' then
  begin
    gbProcessInfoMC.Visible := True;
    gbProcessInfo.Visible := False;
    pnlProcessed.Height := 355;
  end
  else
  begin
    gbProcessInfo.Visible := True;
    gbProcessInfoMC.Visible := False;
    pnlProcessed.Height := 140;
  end;
//  btnPO.Enabled := edtType.Text = 'Misc Charge';
end;

procedure TfrmProductWorkOrderDEF.edtTypePropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
var
  cmd: TADOCommand;
begin
  try
    cmd := TADOCommand.Create(Self);
    cmd.Connection := dmProductLines.conMPCS;
    cmd.CommandText := '';
    cmd.CommandText :=
      'DECLARE @TYPE VARCHAR(100) = '+QuotedStr(AText) +
      ' '+
      ';WITH thetype AS (SELECT @TYPE AS [Description]) '+
      '  MERGE ProductWOType su '+
      '      USING thetype sa ON su.[Description] = sa.[Description]'+
      '        WHEN NOT MATCHED BY TARGET THEN INSERT ([Description]) VALUES (sa.[Description]);';

    cmd.Execute;
  finally
    cmd.Free;
    qryType.Close;
    qryType.Open;
  end;
end;

procedure TfrmProductWorkOrderDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datWorkOrder.State in [dsEdit, dsInsert]) or
      (datFollowUps.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;
      if datFollowUps.State in [dsEdit, dsInsert] then datFollowUps.Post;
    end
    else
    begin
      datWorkOrder.Cancel;
      datFollowUps.Cancel;
    end;
  end;
end;

procedure TfrmProductWorkOrderDEF.FormShow(Sender: TObject);
begin
  gbProcessInfo.Left := gbProcessInfoMC.Left;
  gbProcessInfo.Top := gbProcessInfoMC.Top;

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
    pnlJobInfo.CaptionColor := gasBinder.styCabinets.Color;
    pnlWOInfo.CaptionColor := gasBinder.styCabinets.Color;
  end
  else
  if FAppliance then
  begin
    pnlProductLine.Caption := 'Appliance';
    pnlProductLine.Color := gasBinder.styAppliance.Color;
    pnlJobInfo.CaptionColor := gasBinder.styAppliance.Color;
    pnlWOInfo.CaptionColor := gasBinder.styAppliance.Color;
  end
  else
  if FSolidSurface then
  begin
    pnlProductLine.Caption := 'Solid Surface';
    pnlProductLine.Color := gasBinder.stySolidSurface.Color;
    pnlJobInfo.CaptionColor := gasBinder.stySolidSurface.Color;
    pnlWOInfo.CaptionColor := gasBinder.stySolidSurface.Color;
  end
  else
  if FTile then
  begin
    pnlProductLine.Caption := 'Tile';
    pnlProductLine.Color := gasBinder.styTile.Color;
    pnlJobInfo.CaptionColor := gasBinder.styTile.Color;
    pnlWOInfo.CaptionColor := gasBinder.styTile.Color;
  end
  else
  if FWood then
  begin
    pnlProductLine.Caption := 'Wood';
    pnlProductLine.Color := gasBinder.styWood.Color;
    pnlJobInfo.CaptionColor := gasBinder.styWood.Color;
    pnlWOInfo.CaptionColor := gasBinder.styWood.Color;
  end
  else
  if FCarpet then
  begin
    pnlProductLine.Caption := 'Carpet';
    pnlProductLine.Color := gasBinder.styCarpet.Color;
    pnlJobInfo.CaptionColor := gasBinder.styCarpet.Color;
    pnlWOInfo.CaptionColor := gasBinder.styCarpet.Color;
  end
  else
  if FWindow then
  begin
    pnlProductLine.Caption := 'Window Covering';
    pnlProductLine.Color := gasBinder.styWindow.Color;
    pnlJobInfo.CaptionColor := gasBinder.styWindow.Color;
    pnlWOInfo.CaptionColor := gasBinder.styWindow.Color;
  end
  else
  if FDesign then
  begin
    pnlProductLine.Caption := 'Design Services';
    pnlProductLine.Color := gasBinder.styDesign.Color;
    pnlJobInfo.CaptionColor := gasBinder.styDesign.Color;
    pnlWOInfo.CaptionColor := gasBinder.styDesign.Color;
  end;

  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
  GetMiscChargeAmount(FWOID);
  GetWorkOrder(FWOID);
  GetProductInfo(FJobID, FProductLineID);
  GetFollowUps(FWOID);
  GetWOPOs(FWOID);

  qryType.Close;
  qryType.Open;
  qryAssignedTo.Close;
  qryAssignedTo.Open;
  qryActionTaken.Close;
  qryActionTaken.Open;
  qryMethodOfContactJobs.Close;
  qryMethodOfContactJobs.Open;
  qryProductLines.Close;
  qryProductLines.Open;
end;

procedure TfrmProductWorkOrderDEF.GetFollowUps(const aWONum: integer);
begin
  datFollowUps.Close;
  datFollowUps.Parameters.ParamByName('WONum').Value := aWONum;
  datFollowUps.Open;
end;

procedure TfrmProductWorkOrderDEF.GetMiscChargeAmount(const aWOID: integer);
begin
  qryGetMiscChargeAmount.Close;
  qryGetMiscChargeAmount.Parameters.ParamByName('WOID').Value := aWOID;
  qryGetMiscChargeAmount.Open;
end;

procedure TfrmProductWorkOrderDEF.GetJobContacts(const aJobID: integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmProductWorkOrderDEF.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
end;

function TfrmProductWorkOrderDEF.GetJobWorkOrderFolder(
  const aJobNum: String): String;
var
  stTopFolder, sServerArray_A, sServerArray_B: String;
  intJobnum: Integer;
begin
  // validate
  if Length(aJobNum) = 0 then
  begin
    Result := '';
  end
  else
  begin
    if Pos('-', aJobNum) = 0 then
      intJobNum:= StrToInt(aJobNum)
    else
      intJobNum:= StrToInt(LeftStr(aJobNum, (Pos('-', aJobNum)-1)));

    qryJobDocs.Close;
    qryJobDocs.Open;
    if qryJobDocs.RecordCount = 1 then
    begin
      sServerArray_A := qryJobDocs.FieldByName('JobDocsServer1').AsString;
      sServerArray_B := qryJobDocs.FieldByName('JobDocsServer2').AsString;
    end;
    qryJobDocs.Close;

    stTopFolder := sServerArray_A;
    stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
    stTopFolder := stTopFolder + '\' + aJobNum;
    // if destination folder does not exist in old array, then reset to new array
    if not DirectoryExists(stTopFolder) then
    begin
      stTopFolder := sServerArray_B;
      stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
      stTopFolder := stTopFolder + '\' + aJobNum;
      if DirectoryExists(stTopFolder) then
        Result := stTopFolder+'\Work Orders\'
      else
      begin
        Result := '';
      end;
    end
    else
      Result := stTopFolder+'\Work Orders\';
  end;
end;

procedure TfrmProductWorkOrderDEF.GetProductInfo(const aJobID,
  aProductLineID: integer);
begin
  qryProductInfo.Close;
  qryProductInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryProductInfo.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryProductInfo.Open;
end;

procedure TfrmProductWorkOrderDEF.GetWOPOs(const aWOID: integer);
begin
  qryWOPOs.Close;
  qryWOPOs.Parameters.ParamByName('WOID').Value := aWOID;
  qryWOPOs.Open;
end;

procedure TfrmProductWorkOrderDEF.GetWorkOrder(const aWONum: integer);
begin
  datWorkOrder.Close;
  datWorkOrder.Parameters.ParamByName('WONum').Value := aWONum;
  datWorkOrder.Open;

  if datWorkOrder.FieldByName('CancelledDate').IsNull then
  begin
    lbCancelBy.Visible := False;
    edtCancelledDate.Visible := False;
    edtCancelledBy.Visible := False;
  end
  else
  begin
    lbCancelBy.Visible := True;
    edtCancelledDate.Visible := True;
    edtCancelledBy.Visible := True;
  end;


  if datWorkOrder.FieldByName('TypeID').AsInteger = 3 then
  begin
    gbProcessInfoMC.Visible := True;
    gbProcessInfo.Visible := False;
    pnlProcessed.Height := 355;
  end
  else
  begin
    gbProcessInfo.Visible := True;
    gbProcessInfoMC.Visible := False;
    pnlProcessed.Height := 140;
  end;
  btnViewRework.Caption := 'View/Add Process Improvement ('+IntToStr(ReworkCount(FJobID))+')';
end;

procedure TfrmProductWorkOrderDEF.qryProductInfoAfterOpen(DataSet: TDataSet);
begin
  FProductID := DataSet.FieldByName('ProductID').AsInteger;
end;

function TfrmProductWorkOrderDEF.ReworkCount(const aJobID: integer): integer;
begin
  Result := 0;
  qryReworkCount.Close;
  qryReworkCount.Parameters.ParamByName('JobID').Value := aJobID;
  qryReworkCount.Open;
  if qryReworkCount.RecordCount = 1 then
  begin
    Result := qryReworkCount.FieldByName('ReworkCount').AsInteger;
  end;
  qryReworkCount.Close;
end;

procedure TfrmProductWorkOrderDEF.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmProductWorkOrderDEF.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then abort;
end;

procedure TfrmProductWorkOrderDEF.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductWorkOrderDEF.tvFollowUpsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if FWOID = 0 then
  begin
    MessageDlg('Please save the Work Order record before entering Follow Up info.', mtError, [mbOK], 0);
     AAllow := False;
  end
  else
  begin
    if ((tvFollowUps.Controller.FocusedRowIndex = -1) and
         (AItem <> tvFollowUpsLoggedDate) and
          (AItem <> tvFollowUpsLoggedBy)) then
      AAllow := True
    else
      AAllow := False;
  end;
end;

procedure TfrmProductWorkOrderDEF.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_DOWN) or (Key = VK_UP) then abort;
end;

procedure TfrmProductWorkOrderDEF.tvJobContactsDblClick(
  Sender: TObject);
var
  iRecordID : integer;
  sRole, sContact, LOCAL_APP_FOLDER: String;
  frmJobContactList : TfrmJobContactList;
begin
  Screen.Cursor := crHourGlass;
  LOCAL_APP_FOLDER   := '.\modules\';
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  sContact := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsID.Index));

  frmJobContactList := TfrmJobContactList.Create(self);
  try
    frmJobContactList.JobID := FJobID;
    frmJobContactList.Role := sRole;
    frmJobContactList.UserID := FUserID;
    frmJobContactList.SelectedContactID := StrToIntDef(sContact,-1);
    frmJobContactList.ShowModal;
  finally
    frmJobContactList.Release;
  end;

  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
  Screen.Cursor := crDefault;
end;

procedure TfrmProductWorkOrderDEF.tvJobContactsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProductWorkOrderDEF.UpdateJobRole(const aRole: String;
  const aJobID: integer);
var
  SQL : String;
begin
  SQL :=
    'UPDATE PCJobData SET Role_'+StringReplace(aRole,' ','_',[rfReplaceAll])+' = NULL WHERE ID = '+IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

end.
