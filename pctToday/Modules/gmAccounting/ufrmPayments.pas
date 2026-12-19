unit ufrmPayments;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ToolWin, Vcl.ComCtrls, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option, System.StrUtils,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLabel,
  cxCurrencyEdit, cxDBEdit, cxDBHyperLinkEditDrop, cxCalendar, dxBarBuiltInMenu, cxPC, cxStyles,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.Menus, Vcl.StdCtrls, cxButtons,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxGridCustomPopupMenu, cxGridPopupMenu, Generics.Collections,
  cxHyperLinkEdit, cxMemo, JvComponentBase, JvCreateProcess, System.IOUtils;

type
  TfrmPayments = class(TForm)
    pnlPayment: TJvCaptionPanel;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    qryContractors: TFDQuery;
    dsContractors: TDataSource;
    datPayment: TFDQuery;
    dsPayment: TDataSource;
    qryPaymentTypes: TFDQuery;
    dsPaymentTypes: TDataSource;
    qryPaymentMethods: TFDQuery;
    dsPaymentMethods: TDataSource;
    cxPageControl1: TcxPageControl;
    tsJobSearch: TcxTabSheet;
    tsAllocations: TcxTabSheet;
    qryProjects: TFDQuery;
    dsProjects: TDataSource;
    qryBuilderProjectIDs: TFDQuery;
    dsBuilderProjectIDs: TDataSource;
    qryProductLines: TFDQuery;
    dsProductLines: TDataSource;
    datLotPayments: TFDQuery;
    dsLotPayments: TDataSource;
    qryApplications: TFDQuery;
    dsApplications: TDataSource;
    updPayments: TFDCommand;
    cxGridPopupMenu1: TcxGridPopupMenu;
    pnlPaymentDEF: TPanel;
    cxLabel1: TcxLabel;
    cbContractor: TcxDBLookupComboBox;
    cxLabel2: TcxLabel;
    edtID: TcxDBCurrencyEdit;
    cxLabel3: TcxLabel;
    edtAmount: TcxDBCurrencyEdit;
    cxLabel4: TcxLabel;
    cbPaymentTypeID: TcxDBLookupComboBox;
    cxLabel5: TcxLabel;
    edtReceived: TcxDBDateEdit;
    cxLabel6: TcxLabel;
    cbMethodID: TcxDBLookupComboBox;
    cxLabel7: TcxLabel;
    edtReference: TcxDBTextEdit;
    pnlFilter: TPanel;
    cxLabel8: TcxLabel;
    cbProjectName: TcxLookupComboBox;
    cxLabel9: TcxLabel;
    cbBuilderProjectID: TcxLookupComboBox;
    cxLabel10: TcxLabel;
    edtJobNumber: TcxTextEdit;
    cxLabel11: TcxLabel;
    edtJobName: TcxTextEdit;
    cxLabel12: TcxLabel;
    edtLotNumber: TcxTextEdit;
    cxLabel13: TcxLabel;
    edtPlan: TcxTextEdit;
    cxLabel14: TcxLabel;
    edtStreetNumber: TcxTextEdit;
    cxLabel15: TcxLabel;
    edtStreetName: TcxTextEdit;
    cxLabel16: TcxLabel;
    cbProductLine: TcxLookupComboBox;
    cxLabel17: TcxLabel;
    cbType: TcxComboBox;
    pnlJobSearch: TPanel;
    grdRemit: TcxGrid;
    tvRemit: TcxGridDBTableView;
    tvRemitPaymentID: TcxGridDBColumn;
    tvRemitID: TcxGridDBColumn;
    tvRemitJobID: TcxGridDBColumn;
    tvRemitProductID: TcxGridDBColumn;
    tvRemitContractor: TcxGridDBColumn;
    tvRemitProjectName: TcxGridDBColumn;
    tvRemitOwner: TcxGridDBColumn;
    tvRemitJobNum: TcxGridDBColumn;
    tvRemitPart: TcxGridDBColumn;
    tvRemitLot_Num: TcxGridDBColumn;
    tvRemitPlan: TcxGridDBColumn;
    tvRemitStreet_Num: TcxGridDBColumn;
    tvRemitStreet_Name: TcxGridDBColumn;
    tvRemitJob_Location: TcxGridDBColumn;
    tvRemitTheType: TcxGridDBColumn;
    tvRemitProductLineID: TcxGridDBColumn;
    tvRemitProductLine: TcxGridDBColumn;
    tvRemitSCheduleDeliveryDate: TcxGridDBColumn;
    tvRemitWONum: TcxGridDBColumn;
    tvRemitFinalizedAmount: TcxGridDBColumn;
    tvRemitRemaining: TcxGridDBColumn;
    tvRemitAmount: TcxGridDBColumn;
    tvRemitApplicationID: TcxGridDBColumn;
    lvRemit: TcxGridLevel;
    datAllocations: TFDQuery;
    dsAllocations: TDataSource;
    grdAllocations: TcxGrid;
    tvAllocations: TcxGridDBTableView;
    tvAllocationsPaymentID: TcxGridDBColumn;
    tvAllocationsID: TcxGridDBColumn;
    tvAllocationsJobID: TcxGridDBColumn;
    tvAllocationsProductID: TcxGridDBColumn;
    tvAllocationsContractor: TcxGridDBColumn;
    tvAllocationsProjectName: TcxGridDBColumn;
    tvAllocationsOwner: TcxGridDBColumn;
    tvAllocationsJobNum: TcxGridDBColumn;
    tvAllocationsPart: TcxGridDBColumn;
    tvAllocationsLot_Num: TcxGridDBColumn;
    tvAllocationsPlan: TcxGridDBColumn;
    tvAllocationsStreet_Num: TcxGridDBColumn;
    tvAllocationsStreet_Name: TcxGridDBColumn;
    tvAllocationsJob_Location: TcxGridDBColumn;
    tvAllocationsTheType: TcxGridDBColumn;
    tvAllocationsProductLineID: TcxGridDBColumn;
    tvAllocationsProductLine: TcxGridDBColumn;
    tvAllocationsSCheduleDeliveryDate: TcxGridDBColumn;
    tvAllocationsWONum: TcxGridDBColumn;
    tvAllocationsFinalizedAmount: TcxGridDBColumn;
    tvAllocationsRemaining: TcxGridDBColumn;
    tvAllocationsAmount: TcxGridDBColumn;
    tvAllocationsApplicationID: TcxGridDBColumn;
    lvAllocations: TcxGridLevel;
    mNotes: TcxDBMemo;
    cxLabel18: TcxLabel;
    edtSupportDocument: TcxDBHyperLinkEdit;
    btnClear: TButton;
    cxLabel19: TcxLabel;
    cxLabel20: TcxLabel;
    edtMerchantFees: TcxDBCurrencyEdit;
    btnSearch: TcxButton;
    edtTotalPaidAmount: TcxCurrencyEdit;
    cxLabel21: TcxLabel;
    JvCreateProcess: TJvCreateProcess;
    tvAllocationsJobName: TcxGridDBColumn;
    updDeposit: TFDCommand;
    delCustomerPayments: TFDCommand;
    btnCancelPayment: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure cbContractorPropertiesCloseUp(Sender: TObject);
    procedure tvRemitCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvRemitEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datPaymentNewRecord(DataSet: TDataSet);
    procedure cbProjectNameExit(Sender: TObject);
    procedure tvRemitProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvAllocationsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datPaymentAfterOpen(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnClearClick(Sender: TObject);
    procedure datLotPaymentsNewRecord(DataSet: TDataSet);
    procedure datAllocationsNewRecord(DataSet: TDataSet);
    procedure datPaymentAfterPost(DataSet: TDataSet);
    procedure btnSearchClick(Sender: TObject);
    procedure tvAllocationsDblClick(Sender: TObject);
    procedure datPaymentBeforePost(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure btnCancelPaymentClick(Sender: TObject);
  private
    FPaymentID, FContractorID, FJobCount: integer;
    FUserID: String;
    FIsJobPayment: Boolean;
    FNewPayment: boolean;
    procedure GetProjects(const aContractorID:integer);
    procedure GetBuilderProjectIDs(const aContractorID: integer);
    procedure GetLots;
    procedure GetAllocations;
    procedure ClearJobSearch;
    procedure SaveLotPayments;
    procedure SaveAllocations;
    function CountJobNums(): integer;
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    function SafeFilePart(const S: string): string;
    procedure edtSupportDocumentFileDrop(Sender: TObject; var FileName: string;
      var Accept: Boolean);
    { Private declarations }
  public
    { Public declarations }
    property PaymentID: integer read FPaymentID write FPaymentID;
    property UserID: String read FUserID write FUserID;
    property NewPayment: boolean read FNewPayment write FNewPayment;
  end;

var
  frmPayments: TfrmPayments;
  SHARED_APP_FOLDER:  String;

  const
    CashReceiptsFolder =
      '\\pct-account.pctinternal.net\Accounting Share\AR Shared\Cash Account Tracking\Cash Receipts Journal\';

implementation

{$R *.dfm}

uses udmAccounting, ugasBinder, ufrmProgress, udmGASBinder, ufrmAccountingDataEntry,
  ufrmCancelPayment ;

procedure TfrmPayments.acCancelExecute(Sender: TObject);
begin
  datPayment.Cancel;
  ClearJobSearch;
  datLotPayments.Close;
  datAllocations.Close;
end;

procedure TfrmPayments.acSaveExecute(Sender: TObject);
begin
  if datPayment.State in dsEditModes then datPayment.Post;
  if datLotPayments.State in dsEditModes then datLotPayments.Post;
  if datLotPayments.ChangeCount > 0 then SaveLotPayments;

  if datAllocations.State in dsEditModes then datAllocations.Post;
  if datAllocations.ChangeCount > 0 then SaveAllocations;

  ClearJobSearch;
  GetLots;
  GetAllocations;
end;

procedure TfrmPayments.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datPayment.Active and (datPayment.State in dsEditModes)) or
     (datLotPayments.Active and ((datLotPayments.State in dsEditModes) or (datLotPayments.ChangeCount > 0))) or
      (datAllocations.Active and ((datAllocations.State in dsEditModes) or (datAllocations.ChangeCount > 0)));
  acCancel.Enabled := acSave.Enabled;

  cbProjectName.Enabled := not(acSave.Enabled);
  cbBuilderProjectID.Enabled := not(acSave.Enabled);
  edtJobNumber.Enabled := not(acSave.Enabled);
  edtJobName.Enabled := not(acSave.Enabled);
  edtLotNumber.Enabled := not(acSave.Enabled);
  edtPlan.Enabled := not(acSave.Enabled);
  edtStreetNumber.Enabled := not(acSave.Enabled);
  edtStreetName.Enabled := not(acSave.Enabled);
  cbProductLine.Enabled := not(acSave.Enabled);
  cbType.Enabled := not(acSave.Enabled);

end;

procedure TfrmPayments.btnCancelPaymentClick(Sender: TObject);
var
  frmCancelPayment : TfrmCancelPayment;
begin
  if edtAmount.Value <> 0 then
  begin
    MessageDlg('Total Paid Amount must be 0.', mtError, [mbOK], 0);
    exit;
  end;

  if edtTotalPaidAmount.Value <> 0 then
  begin
    MessageDlg('Amount must be 0.', mtError, [mbOK], 0);
    exit;
  end;

  if datAllocations.RecordCount <> 0 then
  begin
    MessageDlg('Cannot Cancel, Allocations have made made.', mtError, [mbOK], 0);
    exit;
  end;

  Screen.Cursor := crSQLWait;
  frmCancelPayment := TfrmCancelPayment.Create(self);
  try
    frmCancelPayment.PaymentID := FPaymentID;
    frmCancelPayment.UserID := gasBinder.UserID;
    frmCancelPayment.dmAccounting := dmAccounting;
    frmCancelPayment.ShowModal;
  finally
    frmCancelPayment.Release;

    datPayment.Close;
    datPayment.ParamByName('PaymentID').AsInteger := FPaymentID;
    datPayment.Open();
    if datPayment.RecordCount > 0 then
    begin
      FContractorID := datPayment.FieldByName('ContractorID').AsInteger;
      GetProjects(FContractorID);
      GetBuilderProjectIDs(FContractorID);
      GetLots;
      GetAllocations
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPayments.btnClearClick(Sender: TObject);
begin
  if not(datPayment.State in [dsEdit, dsinsert]) then datPayment.Edit;
  datPayment.FieldByName('SupportDocument').Clear;
end;

procedure TfrmPayments.btnSearchClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  ExecuteApp('gmJobSearch.exe'  + ' Key=pctToday'
     + ' User=' + FUserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmPayments.cbContractorPropertiesCloseUp(Sender: TObject);
begin
  FContractorID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
  GetProjects(FContractorID);
  GetBuilderProjectIDs(FContractorID)
end;

procedure TfrmPayments.cbProjectNameExit(Sender: TObject);
begin
  GetLots;
  GetAllocations;
end;

procedure TfrmPayments.ClearJobSearch;
begin
  cbProjectName.ItemIndex := -1;
  cbBuilderProjectID.ItemIndex := -1;
  cbProductLine.ItemIndex := -1;
  cbType.ItemIndex := -1;

  edtJobNumber.Clear;
  edtJobName.Clear;
  edtLotNumber.Clear;
  edtPlan.Clear;
  edtStreetNumber.Clear;
  edtStreetName.Clear;
end;

function TfrmPayments.CountJobNums: integer;
var
  Seen: TDictionary<string, Byte>;
begin
  datLotPayments.DisableControls;
  Seen := TDictionary<string, Byte>.Create;
  try
    datLotPayments.First;
    while not datLotPayments.Eof do
    begin
      Seen.TryAdd(datLotPayments.FieldByName('JobNum').AsString, 0);
      datLotPayments.Next;
    end;
    Result := Seen.Count;
  finally
    Seen.Free;
  end;
  datLotPayments.First;
  datLotPayments.EnableControls;
end;

procedure TfrmPayments.datAllocationsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PaymentID').AsInteger := FPaymentID;
end;

procedure TfrmPayments.datLotPaymentsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PaymentID').AsInteger := FPaymentID;
end;

procedure TfrmPayments.datPaymentAfterOpen(DataSet: TDataSet);
begin
  cxPageControl1.Enabled := DataSet.RecordCount > 0;
  edtTotalPaidAmount.Value :=
    DataSet.FieldByName('Amount').AsCurrency - DataSet.FieldByName('MerchantFees').AsCurrency;
end;

procedure TfrmPayments.datPaymentAfterPost(DataSet: TDataSet);
begin
  FPaymentID := DataSet.FieldByName('ID').AsInteger;
  cxPageControl1.Enabled := DataSet.RecordCount > 0;
  edtTotalPaidAmount.Value :=
    DataSet.FieldByName('Amount').AsCurrency - DataSet.FieldByName('MerchantFees').AsCurrency;
end;

procedure TfrmPayments.datPaymentBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('ContractorID').IsNull then
  begin
    MessageDlg('A Contractor must be Selected.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('Received').IsNull then
  begin
    MessageDlg('Please enter a Payment Received Date.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('MethodID').IsNull then
  begin
    MessageDlg('Please enter a Payment Method.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('MethodID').AsInteger = 2) and
      (DataSet.FieldByName('MerchantFees').IsNull) then
  begin
    MessageDlg('Please enter a Merchant Fee. (Enter 0 is there are no Fees).', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPayments.datPaymentNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmPayments.edtSupportDocumentFileDrop(Sender: TObject;
  var FileName: string; var Accept: Boolean);
var
  DS: TDataSet;
  PaymentID, PaymentMethod, Dest: string;
begin
  Accept := False;
  DS := edtSupportDocument.DataBinding.DataSource.DataSet;

  PaymentID     := DS.FieldByName('ID').AsString;
  PaymentMethod := DS.FieldByName('Method').AsString;
  if (PaymentID = '') or (PaymentMethod = '') then
  begin
    MessageDlg('Save the payment and choose a payment method before attaching a file.',
      mtWarning, [mbOK], 0);
    Exit;
  end;

  Dest := TPath.Combine(CashReceiptsFolder,
    SafeFilePart(PaymentID) + '_' + SafeFilePart(PaymentMethod) + '_' +
    FormatDateTime('mmddyyyy"_"hhnn', Now) + TPath.GetExtension(FileName));

  if TFile.Exists(Dest) then
  begin
    MessageDlg('A file with this name already exists:'#13#10 + Dest,
      mtWarning, [mbOK], 0);
    Exit;
  end;

  try
    TFile.Copy(FileName, Dest, False);
  except
    on E: Exception do
    begin
      MessageDlg('Could not copy the file to the Cash Receipts Journal folder:'#13#10 +
        E.Message, mtError, [mbOK], 0);
      Exit;
    end;
  end;

  FileName := Dest;
  Accept := True;
end;

procedure TfrmPayments.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1, sCurrDir: String;
begin
  try

    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
      frmProgress.Update;
    end;
    Application.ProcessMessages;

    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
    if (not FileExists(sAppName1)) then
    begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with jvCreateProcess do
    begin
      frmProgress.Update;
      Application.ProcessMessages;
      Commandline  := sCommandLine;
      CurrentDirectory := sPath;
      WaitForTerminate := False;
      Run;
      Application.ProcessMessages;
      frmProgress.Update;
    end;

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
  end;
end;

procedure TfrmPayments.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datLotPayments.State in dsEditModes then datLotPayments.Post;
  if datAllocations.State in dsEditModes then datAllocations.Post;

  if (datPayment.State in dsEditModes) or
      (datLotPayments.ChangeCount > 0) or
       (datAllocations.ChangeCount > 0) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datPayment.State in dsEditModes then datPayment.Post;
      if datLotPayments.ChangeCount > 0 then SaveLotPayments;
      if datAllocations.ChangeCount > 0 then SaveAllocations;
    end;
  end
  else
  begin
    if datPayment.State in dsEditModes then datPayment.Cancel;
    if datLotPayments.ChangeCount > 0 then datLotPayments.CancelUpdates;
    if datAllocations.ChangeCount > 0 then datAllocations.CancelUpdates;
  end;
end;

procedure TfrmPayments.FormCreate(Sender: TObject);
begin
  edtSupportDocument.OnFileDrop := edtSupportDocumentFileDrop;
end;

procedure TfrmPayments.FormShow(Sender: TObject);
begin
  FJobCount := 0;

  if FNewPayment then
    cxPageControl1.ActivePage := tsJobSearch
  else
    cxPageControl1.ActivePage := tsAllocations;

  qryContractors.Close;
  qryContractors.Open();

  qryPaymentTypes.Close;
  qryPaymentTypes.Open();

  qryPaymentMethods.Close;
  qryPaymentMethods.Open();

  qryProductLines.Close;
  qryProductLines.Open();

  qryApplications.Close;
  qryApplications.Open();

  datPayment.Close;
  datPayment.ParamByName('PaymentID').AsInteger := FPaymentID;
  datPayment.Open();
  if datPayment.RecordCount > 0 then
  begin
    FContractorID := datPayment.FieldByName('ContractorID').AsInteger;
    GetProjects(FContractorID);
    GetBuilderProjectIDs(FContractorID);
    GetLots;
    GetAllocations
  end;

  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
end;

procedure TfrmPayments.GetAllocations;
begin
  datAllocations.Close;
  datAllocations.ParamByName('PaymentID').AsInteger := FPaymentID;
  datAllocations.Open();
end;

procedure TfrmPayments.GetBuilderProjectIDs(const aContractorID: integer);
begin
  qryBuilderProjectIDs.Close;
  qryBuilderProjectIDs.ParamByName('ContractorID').AsInteger := aContractorID;
  qryBuilderProjectIDs.Open();
end;

procedure TfrmPayments.GetLatestAppVersion(sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
begin

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);
  sWorkingDirectory:=  GetCurrentDir;
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then
  begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  with dmGASBinder.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then
    begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
    end
    else
    begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      exit;
    end;
  end;

  sCommandLine :=
    SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName +
      ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
      ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;

  with JvCreateProcess do
  begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do
    begin
      Sleep(100);
      Application.ProcessMessages;
    end;
    WaitForTerminate:= bWaitForTerminate;
  end;

end;

procedure TfrmPayments.GetLots;
begin
  datLotPayments.Close;
  datLotPayments.ParamByName('PaymentID').AsInteger := FPaymentID;
  datLotPayments.ParamByName('Contractor').AsString := cbContractor.Text;
  datLotPayments.ParamByName('ProjectName').AsString := cbProjectName.Text;
  datLotPayments.ParamByName('BuilderProjectID').AsString := cbBuilderProjectID.text;
  datLotPayments.ParamByName('JobNum').AsString := edtJobNumber.Text;
  datLotPayments.ParamByName('JobName').AsString := edtJobName.Text;
  datLotPayments.ParamByName('LotNumber').AsString := edtLotNumber.Text;
  datLotPayments.ParamByName('Plan').AsString := edtPlan.Text;
  datLotPayments.ParamByName('StreetNumber').AsString := edtStreetNumber.Text;
  datLotPayments.ParamByName('StreetName').AsString := edtStreetName.Text;
  datLotPayments.ParamByName('ProductLine').AsString := cbProductLine.Text;
  datLotPayments.ParamByName('Type').AsString := cbType.Text;
  datLotPayments.Open();
end;

procedure TfrmPayments.GetProjects(const aContractorID: integer);
begin
  qryProjects.Close;
  qryProjects.ParamByName('ContractorID').AsInteger := aContractorID;
  qryProjects.Open();
end;

function TfrmPayments.SafeFilePart(const S: string): string;
var
  C: Char;
begin
  Result := Trim(S);
  for C in TPath.GetInvalidFileNameChars do
    Result := Result.Replace(C, '-');   // e.g. "Credit/Debit" -> "Credit-Debit"
end;

procedure TfrmPayments.SaveAllocations;
begin
  if datAllocations.State in dsEditModes then datAllocations.Post;
  datAllocations.DisableControls;
  datAllocations.FilterChanges := [rtDeleted];

  datAllocations.First;
  while not datAllocations.eof do
  begin
    if datAllocations.UpdateStatus = usDeleted then
    begin
      delCustomerPayments.ParamByName('ID').AsInteger := datAllocations.FieldByName('ID').AsInteger;
      delCustomerPayments.Execute();
    end
    else
    begin
      if not(datAllocations.FieldByName('Amount').IsNull) then
      begin
        updPayments.ParamByName('PaymentsID').AsInteger := datAllocations.FieldByName('ID').AsInteger;
        updPayments.ParamByName('PaymentID').AsInteger := FPaymentID;
        updPayments.ParamByName('ProductLineID').AsInteger := datAllocations.FieldByName('ProductLineID').AsInteger;
        updPayments.ParamByName('ProductID').AsInteger := datAllocations.FieldByName('ProductID').AsInteger;
        updPayments.ParamByName('ApplicationID').AsInteger := datAllocations.FieldByName('ApplicationID').AsInteger;
        updPayments.ParamByName('Amount').AsCurrency := datAllocations.FieldByName('Amount').AsCurrency;
        updPayments.ParamByName('UserID').AsString := FUserID;
        updPayments.Execute();
      end;

      if ((datAllocations.FieldByName('ApplicationID').AsInteger = 1) or
          (datAllocations.FieldByName('ApplicationID').AsInteger = 2)) then
      begin
        updDeposit.ParamByName('ProductID').AsInteger := datAllocations.FieldByName('ProductID').AsInteger;
        updDeposit.ParamByName('ApplicationID').AsInteger := datAllocations.FieldByName('ApplicationID').AsInteger;
        updDeposit.ParamByName('Amount').AsCurrency := datAllocations.FieldByName('Amount').AsCurrency;
        updDeposit.ParamByName('ReceivedDate').AsDateTime := datPayment.FieldByName('Received').AsDateTime;
        updDeposit.ParamByName('ProductLineID').AsInteger := datAllocations.FieldByName('ProductLineID').AsInteger;
        updDeposit.Execute();
      end;
    end;

    datAllocations.Next;
  end;
  datAllocations.First;
  datAllocations.EnableControls;
end;

procedure TfrmPayments.SaveLotPayments;
begin
  if datLotPayments.State in dsEditModes then datLotPayments.Post;
  datLotPayments.DisableControls;
  datLotPayments.First;
  while not datLotPayments.eof do
  begin
    if not(datLotPayments.FieldByName('Amount').IsNull) then
    begin
      updPayments.ParamByName('PaymentsID').AsInteger := datLotPayments.FieldByName('ID').AsInteger;
      updPayments.ParamByName('PaymentID').AsInteger := FPaymentID;
      updPayments.ParamByName('ProductLineID').AsInteger := datLotPayments.FieldByName('ProductLineID').AsInteger;
      updPayments.ParamByName('ProductID').AsInteger := datLotPayments.FieldByName('ProductID').AsInteger;
      updPayments.ParamByName('ApplicationID').AsInteger := datLotPayments.FieldByName('ApplicationID').AsInteger;
      updPayments.ParamByName('Amount').AsCurrency := datLotPayments.FieldByName('Amount').AsCurrency;
      updPayments.ParamByName('UserID').AsString := FUserID;
      updPayments.Execute();
    end;

    if ((datLotPayments.FieldByName('ApplicationID').AsInteger = 1) or
        (datLotPayments.FieldByName('ApplicationID').AsInteger = 2)) then
    begin
      updDeposit.ParamByName('ProductID').AsInteger := datLotPayments.FieldByName('ProductID').AsInteger;
      updDeposit.ParamByName('ApplicationID').AsInteger := datLotPayments.FieldByName('ApplicationID').AsInteger;
      updDeposit.ParamByName('Amount').AsCurrency := datLotPayments.FieldByName('Amount').AsCurrency;
      updDeposit.ParamByName('ReceivedDate').AsDateTime := datPayment.FieldByName('Received').AsDateTime;
      updDeposit.ParamByName('ProductLineID').AsInteger := datLotPayments.FieldByName('ProductLineID').AsInteger;
      updDeposit.Execute();
    end;

    datLotPayments.Next;
  end;
  ClearJobSearch;
  datLotPayments.First;
  datLotPayments.EnableControls;
end;

procedure TfrmPayments.tvAllocationsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sJobID, sProductID, sProductLineID: String;
  frmAccountingDataEntry: TfrmAccountingDataEntry;
begin
  inherited;

  if tvAllocations.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;

  iRecordID := tvAllocations.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvAllocations.DataController.GetValue(iRecordID, tvAllocationsJobID.Index);
  sProductID := tvAllocations.DataController.GetValue(iRecordID, tvAllocationsProductID.Index);
  sProductLineID := tvAllocations.DataController.GetValue(iRecordID, tvAllocationsProductLineID.Index);

  frmAccountingDataEntry := TfrmAccountingDataEntry.Create(self);
  try
    frmAccountingDataEntry.JobID := StrToIntDef(sJobID,-1);
    frmAccountingDataEntry.ProductID := StrToIntDef(sProductID,-1);
    frmAccountingDataEntry.ProductLineID := StrToIntDef(sProductLineID,-1);
    frmAccountingDataEntry.ShowModal;
  finally
    frmAccountingDataEntry.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPayments.tvAllocationsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  View: TcxGridTableView;
  RowIndex: Integer;
begin
  AAllow := False;
  if ((AItem = tvAllocationsAmount) or (AItem = tvAllocationsApplicationID)) then
    AAllow := True;
end;

procedure TfrmPayments.tvRemitCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);

begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmPayments.tvRemitEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  View: TcxGridTableView;
  RowIndex: Integer;
begin
  AAllow := False;
  if ((AItem = tvRemitAmount) or (AItem = tvRemitApplicationID)) then
      AAllow := True;
end;

procedure TfrmPayments.tvRemitProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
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

end.
