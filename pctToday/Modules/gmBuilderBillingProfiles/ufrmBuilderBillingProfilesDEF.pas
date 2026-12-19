unit ufrmBuilderBillingProfilesDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLabel, cxImageComboBox,
  cxButtons, PlanRecurrEdit, dxBarBuiltInMenu, cxPC, cxCurrencyEdit,
  cxHyperLinkEdit, Winapi.ShellAPI;

type
  // Accessor class: exposes TcxCustomEdit's protected members in this unit only
  TcxCustomEditAccess = class(TcxCustomEdit);

type
  TFileDropHandler = class(TComponent)
  private
    FEdit: TcxDBHyperLinkEdit;
    FInner: TWinControl;
    FOldWndProc: TWndMethod;
    procedure InnerWndProc(var Msg: TMessage);
    procedure HandleDrop(ADrop: HDROP);
    procedure EnableDrop;
  public
    constructor Create(AEdit: TcxDBHyperLinkEdit); reintroduce;
    destructor Destroy; override;
  end;

type
  TfrmBuilderBillingProfilesDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsProfile: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    datProfile: TFDQuery;
    qryContractors: TFDQuery;
    dsContractors: TDataSource;
    qryBuilderBillingOCIPMethods: TFDQuery;
    dsBuilderBillingOCIPMethods: TDataSource;
    qryBuilderBillingPaymentInfoActions: TFDQuery;
    dsBuilderBillingPaymentInfoActions: TDataSource;
    qryBuilderBillingPrelienActions: TFDQuery;
    dsBuilderBillingPrelienActions: TDataSource;
    qryBuilderBillingRetentionActions: TFDQuery;
    dsBuilderBillingRetentionActions: TDataSource;
    Panel1: TPanel;
    Panel2: TPanel;
    pnlBuilderBillingProfiles: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cbBuilderID: TcxDBLookupComboBox;
    cxLabel2: TcxLabel;
    edtProfileName: TcxDBTextEdit;
    edtSoftware: TcxDBTextEdit;
    edtSoftwareUsername: TcxDBTextEdit;
    edtSoftwarePassword: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cbOCIPProvided: TcxDBImageComboBox;
    cbOCIPMethodID: TcxDBLookupComboBox;
    JvCaptionPanel2: TJvCaptionPanel;
    cxLabel8: TcxLabel;
    cxDBImageComboBox1: TcxDBImageComboBox;
    cxLabel9: TcxLabel;
    cbRetentionActionID: TcxDBLookupComboBox;
    mRetentionNotes: TcxDBMemo;
    cxLabel10: TcxLabel;
    JvCaptionPanel6: TJvCaptionPanel;
    cxLabel11: TcxLabel;
    cbPrelienNeeded: TcxDBImageComboBox;
    cxLabel12: TcxLabel;
    cbPrelienActionID: TcxDBLookupComboBox;
    cxLabel13: TcxLabel;
    mPreLienNotes: TcxDBMemo;
    pnlBillingInfo: TJvCaptionPanel;
    pnlPaymentInfo: TJvCaptionPanel;
    cxLabel14: TcxLabel;
    cxLabel21: TcxLabel;
    cbPaymentActionID: TcxDBLookupComboBox;
    cxLabel22: TcxLabel;
    mPaymentCycleNotes: TcxDBMemo;
    cbBillingCutOffType: TcxDBComboBox;
    cbPaymentCutOffType: TcxDBComboBox;
    cxLabel15: TcxLabel;
    pcBilling: TcxPageControl;
    tsBillDayOfWeek: TcxTabSheet;
    tsBillDayOfMonth: TcxTabSheet;
    tsBillTwiceMonthly: TcxTabSheet;
    tsBillNthDay: TcxTabSheet;
    tsBillDays: TcxTabSheet;
    lbBillingDayOfWeek: TcxLabel;
    cbBillingDayofWeek: TcxDBComboBox;
    lbBillingDayofMonth: TcxLabel;
    cbBillingDayOfMonth: TcxDBComboBox;
    lbBillingTwiceMonthly1: TcxLabel;
    cbBillingTwiceMonthly1: TcxDBComboBox;
    lbBillingTwiceMonthly2: TcxLabel;
    cbBillingTwiceMonthly2: TcxDBComboBox;
    lbBillingOccurances: TcxLabel;
    edtBillingOccurances: TcxDBTextEdit;
    lbBillingOccuranceDayOfWeek: TcxLabel;
    cbBillingOccuranceDayOfWeek: TcxDBComboBox;
    lbBillingDays: TcxLabel;
    edtBillingDays: TcxDBTextEdit;
    pcPayment: TcxPageControl;
    tsPayDayOfWeek: TcxTabSheet;
    tsPayDayOfMonth: TcxTabSheet;
    tsPayTwiceMonthly: TcxTabSheet;
    tsPayNthDay: TcxTabSheet;
    tsPayDays: TcxTabSheet;
    lbPaymentDayOfWeek: TcxLabel;
    cbPaymentDayofWeek: TcxDBComboBox;
    lbPaymentDayofMonth: TcxLabel;
    cbPaymentDayOfMonth: TcxDBComboBox;
    lbPaymentTwiceMonthly1: TcxLabel;
    cbPaymentTwiceMonthly1: TcxDBComboBox;
    lbPaymentTwiceMonthly2: TcxLabel;
    cbPaymentTwiceMonthly2: TcxDBComboBox;
    lbPaymentOccurances: TcxLabel;
    edtPaymentOccurances: TcxDBTextEdit;
    lbPaymentOccuranceDayOfWeek: TcxLabel;
    cbPaymentOccuranceDayOfWeek: TcxDBComboBox;
    lbPaymentDays: TcxLabel;
    edtPaymentDays: TcxDBTextEdit;
    cxLabel16: TcxLabel;
    mOCIPNotes: TcxDBMemo;
    cxLabel17: TcxLabel;
    mBillingNotes: TcxDBMemo;
    cxLabel18: TcxLabel;
    cbBillingActionID: TcxDBLookupComboBox;
    qryBuilderBillingBillingInfoActions: TFDQuery;
    dsBuilderBillingBillingInfoActions: TDataSource;
    cxLabel19: TcxLabel;
    edtLoggedBy: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    cxLabel20: TcxLabel;
    cxLabel23: TcxLabel;
    cbOCIPDeductFromBilling: TcxDBImageComboBox;
    cxLabel24: TcxLabel;
    edtDeductibleAmount: TcxDBCurrencyEdit;
    cxLabel25: TcxLabel;
    edtContractLink: TcxDBHyperLinkEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cbBillingCutOffTypePropertiesChange(Sender: TObject);
    procedure cbPaymentCutOffTypePropertiesChange(Sender: TObject);
    procedure datProfileAfterOpen(DataSet: TDataSet);
    procedure datProfileBeforePost(DataSet: TDataSet);
    procedure mBillingNotesDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmBuilderBillingProfilesDEF: TfrmBuilderBillingProfilesDEF;

implementation

uses udmBuilderBillingProfiles, ufrmBiggerNotes;

{$R *.dfm}

procedure TfrmBuilderBillingProfilesDEF.acCancelExecute(Sender: TObject);
begin
  datProfile.Cancel;
end;

procedure TfrmBuilderBillingProfilesDEF.acNewExecute(Sender: TObject);
begin
  if datProfile.State in [dsEdit, dsInsert] then datProfile.Post;
  datProfile.Insert;
  cbBuilderID.SetFocus;
end;

procedure TfrmBuilderBillingProfilesDEF.acSaveExecute(Sender: TObject);
begin
  if datProfile.State in [dsEdit, dsInsert] then datProfile.Post;
end;

procedure TfrmBuilderBillingProfilesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datProfile.Active and (datProfile.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmBuilderBillingProfilesDEF.cbBillingCutOffTypePropertiesChange(
  Sender: TObject);
begin
  if TcxDBComboBox(Sender).ItemIndex = -1 then exit;

  pcBilling.ActivePageIndex := TcxDBComboBox(Sender).ItemIndex;
  if not(datProfile.State in dsEditModes) then datProfile.edit;
  datProfile.FieldByName('BillingCutOffValue1').Clear;
  datProfile.FieldByName('BillingCutOffValue2').Clear;
end;

procedure TfrmBuilderBillingProfilesDEF.cbPaymentCutOffTypePropertiesChange(
  Sender: TObject);
begin
  if TcxDBComboBox(Sender).ItemIndex = -1 then exit;

  pcPayment.ActivePageIndex := TcxDBComboBox(Sender).ItemIndex;
  if not(datProfile.State in dsEditModes) then datProfile.edit;
  datProfile.FieldByName('PaymentCutOffValue1').Clear;
  datProfile.FieldByName('PaymentCutOffValue2').Clear;

end;

procedure TfrmBuilderBillingProfilesDEF.datProfileAfterOpen(DataSet: TDataSet);
begin
  if DataSet.FieldByName('BillingCutOffType').AsString = 'Day of Week' then
    pcBilling.ActivePageIndex := 0
  else
  if DataSet.FieldByName('BillingCutOffType').AsString = 'Day of Month' then
    pcBilling.ActivePageIndex := 1
  else
  if DataSet.FieldByName('BillingCutOffType').AsString = 'Twice Monthly' then
    pcBilling.ActivePageIndex := 2
  else
  if DataSet.FieldByName('BillingCutOffType').AsString = 'nth Day of Week' then
    pcBilling.ActivePageIndex := 3
  else
  if DataSet.FieldByName('BillingCutOffType').AsString = 'Days' then
    pcBilling.ActivePageIndex := 4;

  if DataSet.FieldByName('PaymentCutOffType').AsString = 'Day of Week' then
    pcPayment.ActivePageIndex := 0
  else
  if DataSet.FieldByName('PaymentCutOffType').AsString = 'Day of Month' then
    pcPayment.ActivePageIndex := 1
  else
  if DataSet.FieldByName('PaymentCutOffType').AsString = 'Twice Monthly' then
    pcPayment.ActivePageIndex := 2
  else
  if DataSet.FieldByName('PaymentCutOffType').AsString = 'nth Day of Week' then
    pcPayment.ActivePageIndex := 3
  else
  if DataSet.FieldByName('PaymentCutOffType').AsString = 'Days' then
    pcPayment.ActivePageIndex := 4;
end;

procedure TfrmBuilderBillingProfilesDEF.datProfileBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;


procedure TfrmBuilderBillingProfilesDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProfile.State in dsEditModes then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datProfile.Post
    else
      datProfile.Cancel;
  end;
end;

procedure TfrmBuilderBillingProfilesDEF.FormCreate(Sender: TObject);
begin
  // Stop the hyperlink editor from adding "http://" in front of a file path
  edtContractLink.Properties.Prefix := '';
  TFileDropHandler.Create(edtContractLink);
end;

procedure TfrmBuilderBillingProfilesDEF.FormShow(Sender: TObject);
begin
  pcBilling.HideTabs := True;
  pcPayment.HideTabs := True;

  qryContractors.Close;
  qryContractors.Open();

  qryBuilderBillingOCIPMethods.Close;
  qryBuilderBillingOCIPMethods.Open();

  qryBuilderBillingRetentionActions.Close;
  qryBuilderBillingRetentionActions.Open();

  qryBuilderBillingPrelienActions.Close;
  qryBuilderBillingPrelienActions.Open();

  qryBuilderBillingBillingInfoActions.Close;
  qryBuilderBillingBillingInfoActions.Open();

  qryBuilderBillingPaymentInfoActions.Close;
  qryBuilderBillingPaymentInfoActions.Open();

  datProfile.Close;
  datProfile.ParamByName('ID').AsInteger := FID;
  datProfile.Open;

  if FID = 0 then
  begin
    cbBillingCutOffType.ItemIndex := -1;
//    datProfile.Insert;
  end;
end;

procedure TfrmBuilderBillingProfilesDEF.mBillingNotesDblClick(Sender: TObject);
var
  frmBiggerNotes: TfrmBiggerNotes;
begin
  if datProfile.State in dsEditModes then datProfile.Post;

//  datProfile.Close;

  frmBiggerNotes := TfrmBiggerNotes.Create(Self);
  try
    frmBiggerNotes.ID := FID;
    frmBiggerNotes.UserID := FUserID;
    frmBiggerNotes.ColumnName := TcxDBMemo(Sender).DataBinding.DataField;
    frmBiggerNotes.ShowModal;
  finally
    frmBiggerNotes.Release;
  end;
  datProfile.Refresh;
//  datProfile.Close;
//  datProfile.ParamByName('ID').AsInteger := FID;
//  datProfile.Open;
end;

{ TFileDropHandler }

constructor TFileDropHandler.Create(AEdit: TcxDBHyperLinkEdit);
begin
  inherited Create(AEdit);           // freed automatically with the edit
  FEdit := AEdit;
  FInner := TcxCustomEditAccess(AEdit).InnerEdit.Control;
  FOldWndProc := FInner.WindowProc;
  FInner.WindowProc := InnerWndProc;
  EnableDrop;
end;

destructor TFileDropHandler.Destroy;
begin
  // Only unhook if the edit is NOT being torn down (inner control may already be gone)
  if (Owner <> nil) and not (csDestroying in Owner.ComponentState) and (FInner <> nil) then
    FInner.WindowProc := FOldWndProc;
  inherited;
end;

procedure TFileDropHandler.EnableDrop;
begin
  if FInner.HandleAllocated then
    DragAcceptFiles(FInner.Handle, True);
end;

procedure TFileDropHandler.HandleDrop(ADrop: HDROP);
var
  Len: UINT;
  FileName: string;
  Field: TField;
  DS: TDataSet;
begin
  try
    if DragQueryFile(ADrop, $FFFFFFFF, nil, 0) = 0 then Exit;

    Len := DragQueryFile(ADrop, 0, nil, 0);       // first file only
    SetLength(FileName, Len);
    DragQueryFile(ADrop, 0, PChar(FileName), Len + 1);
  finally
    DragFinish(ADrop);
  end;

  if FEdit.Properties.ReadOnly then Exit;

  Field := FEdit.DataBinding.Field;
  if (Field = nil) or not Field.CanModify then Exit;

  DS := Field.DataSet;
  if not (DS.State in dsEditModes) then
    DS.Edit;

  Field.AsString := FileName;   // the edit refreshes from the field
  FEdit.SetFocus;
end;

procedure TFileDropHandler.InnerWndProc(var Msg: TMessage);
begin
  case Msg.Msg of
    WM_DROPFILES:
      begin
        HandleDrop(HDROP(Msg.WParam));
        Msg.Result := 0;
        Exit;
      end;
  end;

  FOldWndProc(Msg);

  // VCL/DevExpress can recreate the window handle; re-register when that happens
  if Msg.Msg = WM_CREATE then
    EnableDrop;
end;

end.
