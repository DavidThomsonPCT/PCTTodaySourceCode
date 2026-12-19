unit ufrmCustomFinishesProcessing;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxGraphics, ComCtrls, cxDropDownEdit, cxCalendar,
  cxDBEdit, cxMemo, cxMaskEdit, StdCtrls, DBCtrls, JvDBCheckBox,
  JvExStdCtrls, JvRadioButton, cxControls, cxContainer, cxEdit, cxTextEdit,
  ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, ToolWin, Menus,
  JvMenus, JvComponentBase, JvSystemPopup, JvExControls, JvGradient,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxHyperLinkEdit, cxLabel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  Buttons, ADODB, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxCheckBox, ActnList, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  System.Actions, cxDBExtLookupComboBox, frxClass, frxDBSet,
  frxExportBaseDialog, frxExportPDF, dxScrollbarAnnotations, cxCurrencyEdit,
  System.UITypes, dxUIAClasses, frCoreClasses, cxButtons;

type
  TfrmCustomFinishesProcessing = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    qryCCMain: TADOQuery;
    dsCCMain: TDataSource;
    dsDoorStyle: TDataSource;
    qryDoorStyle: TADOQuery;
    cmdFinishes: TADOCommand;
    qryContact: TADOQuery;
    dsContact: TDataSource;
    qryApproval: TADOQuery;
    dsApproval: TDataSource;
    dsPCJobData: TDataSource;
    qryPCJobData: TADOQuery;
    dsSampleJob: TDataSource;
    qrySampleJob: TADOQuery;
    qryWoodType: TADOQuery;
    dsWoodType: TDataSource;
    qryCustomColor: TADOQuery;
    dsCustomColor: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    btnCancelFinish: TToolButton;
    qryLookupContact: TADOQuery;
    dsLookupContact: TDataSource;
    pnlRight: TPanel;
    btnAdmin: TToolButton;
    qrySearch: TADOQuery;
    dsSearch: TDataSource;
    ToolButton2: TToolButton;
    btnPrint: TToolButton;
    frxPDFExport1: TfrxPDFExport;
    btnAddImages: TToolButton;
    ToolButton3: TToolButton;
    Label35: TLabel;
    pnlFinalize: TJvCaptionPanel;
    lblFinalized: TLabel;
    lblCancelledDate: TLabel;
    dbFinalizedDate: TcxDBDateEdit;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    edEBColor: TcxDBTextEdit;
    edEBProductCode: TcxDBTextEdit;
    edEBSupplier: TcxDBTextEdit;
    dbCancelledDate: TcxDBDateEdit;
    pnlCustomerApproval: TJvCaptionPanel;
    Label10: TLabel;
    Label14: TLabel;
    Label31: TLabel;
    Label15: TLabel;
    Label27: TLabel;
    Label26: TLabel;
    Label18: TLabel;
    Label8: TLabel;
    cbPrimaryContact: TcxDBLookupComboBox;
    dbSentApproval: TcxDBDateEdit;
    cbSampleSentVia: TcxDBComboBox;
    dbCustomerApproved: TcxDBDateEdit;
    cxGrid1: TcxGrid;
    gvContractor: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    edConstructionStyle: TcxDBComboBox;
    lcDoorStyle: TcxDBLookupComboBox;
    edSubmittedBy: TcxDBTextEdit;
    dbSubmittedDate: TcxDBDateEdit;
    GroupBox5: TGroupBox;
    Label19: TLabel;
    lblCustExpected: TLabel;
    lblPart: TcxLabel;
    edJobNum: TcxDBTextEdit;
    edJobName: TcxDBTextEdit;
    edCustExpected: TcxDBDateEdit;
    edContractor: TcxDBTextEdit;
    cbPart: TcxDBTextEdit;
    cbSalesInitial2: TcxDBTextEdit;
    pnlLeft: TPanel;
    pnlRequestInfo: TJvCaptionPanel;
    GroupBox4: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    lblMatchCC: TLabel;
    Label9: TLabel;
    Label34: TLabel;
    lblApprovePreDevelop: TLabel;
    edColorDescription: TcxDBMemo;
    lcWoodTypeNew: TcxDBLookupComboBox;
    cbSampleType: TcxDBComboBox;
    lcCustomColor: TcxDBLookupComboBox;
    cbFinishType: TcxDBComboBox;
    cbSheen: TcxDBComboBox;
    cbFinishCategory: TcxDBComboBox;
    dbApprovedDate: TcxDBDateEdit;
    gbDistressing: TGroupBox;
    cbDistressingWH: TcxDBCheckBox;
    cbDistressingGouge: TcxDBCheckBox;
    cbDistressingDent: TcxDBCheckBox;
    cbDistressingRub: TcxDBCheckBox;
    cbDistressingKO: TcxDBCheckBox;
    cbDistressingCracks: TcxDBCheckBox;
    cbDistressingHoned: TcxDBCheckBox;
    cbDistressingWB: TcxDBCheckBox;
    gbGlazingType: TDBRadioGroup;
    gbGlazingColor: TDBRadioGroup;
    BitBtn2: TBitBtn;
    edRoomNums: TcxDBTextEdit;
    Label12: TLabel;
    edRoomNames: TcxDBTextEdit;
    Label16: TLabel;
    GroupBox2: TGroupBox;
    Label38: TLabel;
    dbPrelimApproved: TcxDBDateEdit;
    btnSample: TBitBtn;
    cbSampleDescription: TcxDBComboBox;
    Label11: TLabel;
    dbMfgSprayOutBoard: TcxDBDateEdit;
    Label13: TLabel;
    dbCancelledFinish: TcxDBDateEdit;
    lblCancelledFinish: TLabel;
    rgSpecialProcess: TDBRadioGroup;
    edCCNum: TcxDBCurrencyEdit;
    lblApproval: TLabel;
    dbApproval: TcxDBDateEdit;
    Label20: TLabel;
    cxDBHyperLinkEdit1: TcxDBHyperLinkEdit;
    GroupBox3: TGroupBox;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    edSetupPrice: TcxDBTextEdit;
    edDeposit: TcxDBTextEdit;
    edLFPrice: TcxDBTextEdit;
    Label24: TLabel;
    lcCutTypeID: TcxDBLookupComboBox;
    qryCutType: TADOQuery;
    dsCutType: TDataSource;
    qry999Jobs: TADODataSet;
    ds999Jobs: TDataSource;
    cbSampleJobID: TcxDBLookupComboBox;
    Label17: TLabel;
    Label25: TLabel;
    Label28: TLabel;
    edtMfgStart: TcxDBDateEdit;
    edtCommittedDeliveryDate: TcxDBDateEdit;
    qry999JobInfo: TADODataSet;
    ds999JobInfo: TDataSource;
    pnlFollowUpInfo: TJvCaptionPanel;
    datFollowUps: TADODataSet;
    dsFollowUps: TDataSource;
    grdFollowUp: TcxGrid;
    tvFollowUp: TcxGridDBTableView;
    tvFollowUpLoggedInDate: TcxGridDBColumn;
    tvFollowUpLoggedInBy: TcxGridDBColumn;
    tvFollowUpContact: TcxGridDBColumn;
    tvFollowUpFollowUpNotes: TcxGridDBColumn;
    tvFollowUpFollowUpDate: TcxGridDBColumn;
    lvFollowUp: TcxGridLevel;
    pnlLeftRight: TPanel;
    Label29: TLabel;
    edtCustomer_Expected_Delivery: TcxDBDateEdit;
    edtCustomMaterialName: TcxDBTextEdit;
    Label30: TLabel;
    pnlToolBar: TPanel;
    btnLabels: TcxButton;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    qryStainLabel: TADODataSet;
    frxStainLabel: TfrxReport;
    frxDBStainLabel: TfrxDBDataset;
    qryPaintLabel: TADODataSet;
    frxDBPaintLabel: TfrxDBDataset;
    frxPaintLabel: TfrxReport;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure LoadData;
    procedure BitBtn1Click(Sender: TObject);
    procedure LockDownFinish;
    procedure acSaveExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure UnLockFinish;
    procedure UpdatePanels;
    procedure cbPrimaryContactPropertiesEditValueChanged(Sender: TObject);
    procedure cbPrimaryContactPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure btnAdminClick(Sender: TObject);
    procedure btnCancelFinishClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure lcCustomColorPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure btnPrintClick(Sender: TObject);
    procedure btnAddImagesClick(Sender: TObject);
    procedure btnSampleClick(Sender: TObject);
    procedure cbSampleTypePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cbSampleDescriptionPropertiesEditValueChanged(Sender: TObject);
    procedure rgSpecialProcessChange(Sender: TObject);
    procedure cbSampleTypePropertiesChange(Sender: TObject);
    procedure cbSampleJobIDPropertiesChange(Sender: TObject);
    procedure datFollowUpsNewRecord(DataSet: TDataSet);
    procedure tvFollowUpColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFollowUpEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure lcWoodTypeNewPropertiesChange(Sender: TObject);
    procedure cbFinishTypePropertiesChange(Sender: TObject);
    procedure btnLabelsClick(Sender: TObject);
  private
    { Private declarations }
    bFirstLoad : boolean;
    iNewCC_ID : integer;
  public
    { Public declarations }
     sJobID, sCCID, sCAID : String;
     iContactID, iCurrentCCNum : integer;
     sStainPaintLabel: String;
  end;

var
  frmCustomFinishesProcessing: TfrmCustomFinishesProcessing;

implementation

{$R *.dfm}
uses udmCustomFinishes, ufrmSampleRequest, ugasbinder, ufrmCustomFinishesImages,
    ufrmSampleProcessing;

procedure TfrmCustomFinishesProcessing.acCancelExecute(Sender: TObject);
begin
  qryCCMain.Cancel;
  qryApproval.Cancel;
  datFollowUps.Cancel;

  cbSampleType.Enabled := True;
  cbSheen.Enabled := True;
  cbFinishType.Enabled := True;
  cbFinishCategory.Enabled := True;
  lcCutTypeID.Enabled := True;
end;

procedure TfrmCustomFinishesProcessing.acSaveExecute(Sender: TObject);
begin
  if iNewCC_ID > 0  then sCCID := IntToStr(iNewCC_ID);

  with qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM CC_Main ');
    Sql.Add('WHERE PCT_CC_Num = '+IntToStr(qryCCMain.FieldByName('PCT_CC_Num').AsInteger)+' AND CC_ID <> '''+sCCID+'''  ');
    Open;
    if recordcount > 0  then
    begin
      MessageDlg('A finish with this custom color # already exists. Please select another to create.', mtError, [mbOK], 0);
      Abort;
    end
    else
    begin
     if qryCCMain.State in [dsEdit] then qryCCMain.Post;
     if qryApproval.State in [dsEdit] then qryApproval.Post;
     if datFollowUps.State in [dsEdit, dsinsert] then datFollowUps.Post;
     UpdatePanels;
     if btnAdmin.Down = True then btnAdmin.Down := False;
    end;
  end;
end;

procedure TfrmCustomFinishesProcessing.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((qryCCMain.Active and (qryCCMain.State in [dsEdit, dsInsert])) or
      (qryApproval.Active and (qryApproval.State in [dsEdit, dsInsert])) or
       (datFollowUps.Active and (datFollowUps.State in [dsEdit, dsInsert])));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCustomFinishesProcessing.BitBtn1Click(Sender: TObject);
begin
  if edCCNum.Text = '' then
  begin
    MessageDlg('Please assign Custom Color # before creating sample.', mtError, [mbOK], 0);
    Abort;
  end;

  Screen.Cursor := crHourGlass;

  try
    if frmSampleRequest = nil then Application.CreateForm(TfrmSampleRequest, frmSampleRequest);

    with frmSampleRequest do
    begin
      if self.qryApproval.FieldByName('SampleJobID').AsString <> '' then iJobID :=  self.qryApproval.FieldByName('SampleJobID').AsInteger;
      if iJobID = 0 then sCaller := 'INSERT' else sCaller := 'EDIT';
      iCCID := self.qryCCMain.FieldByName('CC_ID').AsInteger;
      iCAID := self.qryApproval.FieldByName('CA_ID').AsInteger;
      if self.qryApproval.FieldByName('DoorStyle').AsString <> '' then sDoorStyle := self.qryApproval.FieldByName('DoorStyle').AsString;
      sJobNum := self.qryPCJobData.FieldByName('Jobnum').AsString;
      if self.qryPCJobData.FieldByName('Part').AsString <> '' then sPart := self.qryPCJobData.FieldByName('Part').AsString;
      frmSampleRequest.ShowModal;
    end;
  finally
    if frmSampleRequest.iNewJobID <> 0 then
    begin
      self.qryApproval.Edit;
      self.qryApproval.FieldValues['SampleJobID'] := IntToStr(frmSampleRequest.iNewJobID);
      self.qryApproval.Post;
    end;

    FreeAndNil(frmSampleRequest);
    LoadData;
    Screen.Cursor := crDefault;
  end
end;

procedure TfrmCustomFinishesProcessing.BitBtn2Click(Sender: TObject);
var
  sCCSeries : string;
begin
  if cbFinishType.Text = '' then
  begin
    MessageDlg('Please select finish type.', mtError, [mbOK], 0);
    Abort;
  end;

  if cbFinishType.Text = 'Paint' then sCCSeries := '4%'
  else
  if cbFinishType.Text = 'Stain' then sCCSeries := '1%'
  else
  if cbFinishType.Text = 'Custom Material' then sCCSeries := '8%';

  with qrysearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Top(1) PCT_CC_Num + 1 as NextCC FROM CC_Main ');
    Sql.Add('WHERE PCT_CC_Num LIKE '''+sCCSeries+''' Order By PCT_CC_Num Desc ');
    Open;
    if qrySearch.RecordCount = 0 then
    begin
      qryCCMain.Edit;
      qryCCMain.FieldByName('PCT_CC_Num').Value := 8000;
    end
    else
    begin
      qryCCMain.Edit;
      qryCCMain.FieldByName('PCT_CC_Num').Value := FieldByName('NextCC').AsString;
    end;
  end;
end;

procedure TfrmCustomFinishesProcessing.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datFollowUps.State in [dsEdit, dsinsert]) or
      (qryCCMain.State in [dsEdit, dsInsert]) or
       (qryApproval.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if iNewCC_ID > 0  then sCCID := IntToStr(iNewCC_ID);

      with qrySearch do
      begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * FROM CC_Main ');
        Sql.Add('WHERE PCT_CC_Num = '+IntToStr(qryCCMain.FieldByName('PCT_CC_Num').AsInteger)+' AND CC_ID <> '''+sCCID+'''  ');
        Open;
        if recordcount > 0  then
        begin
          MessageDlg('A finish with this custom color # already exists. Please select another to create.', mtError, [mbOK], 0);
          Abort;
        end
        else
        begin
         if qryCCMain.State in [dsEdit] then qryCCMain.Post;
         if qryApproval.State in [dsEdit] then qryApproval.Post;
         if datFollowUps.State in [dsEdit, dsinsert] then datFollowUps.Post;
         UpdatePanels;
         if btnAdmin.Down = True then btnAdmin.Down := False;
        end;
      end;
    end
    else
    begin
      qryCCMain.Cancel;
      qryApproval.Cancel;
      datFollowUps.Cancel;
    end;
  end;
end;

procedure TfrmCustomFinishesProcessing.FormCreate(Sender: TObject);
begin
  bFirstLoad := True;
end;

procedure TfrmCustomFinishesProcessing.FormShow(Sender: TObject);
begin
  LoadData;
  UpdatePanels;
  if edCCNum.Text <> '' then edCCNum.Enabled := False; //added to prevent accidentally changing assigned CC#;

  bFirstLoad := False;
end;

procedure TfrmCustomFinishesProcessing.lcCustomColorPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  iRecord : integer;
begin
  if bFirstLoad = False then
  begin
    iRecord := lcCustomColor.Properties.Grid.DataController.FocusedRecordIndex;
    iNewCC_ID :=  lcCustomColor.Properties.Grid.DataController.GetValue(iRecord,1);    //get CC_ID for custom color # selected

    with qryCCMain do
    begin
      Close;
      Parameters.ParamByName('sCCID').Value := iNewCC_ID; //reload data using new CC_ID
      Open;
    end;

    with qryApproval do
    begin
      edit;
      FieldByName('CC_ID').Value := iNewCC_ID;  //update approval record to new CC_ID
    end;
  end;
end;

procedure TfrmCustomFinishesProcessing.lcWoodTypeNewPropertiesChange(
  Sender: TObject);
begin
  edtCustomMaterialName.Enabled := lcWoodTypeNew.Text = 'Custom';
  qryCutType.Close;
  qryCutType.Parameters.ParamByName('WoodType').Value := lcWoodTypeNew.Text;
  qryCutType.Open;
end;

procedure TfrmCustomFinishesProcessing.LoadData;
var
  sContact : string;
begin
  qry999Jobs.Close;
  qry999Jobs.Open;

  with qryPCJobData do
  begin
    Close;
    Parameters.ParamByName('sJobID').Value := sJobID;
    Open;
  end;
  with qryCCMain do
  begin
    Close;
    Parameters.ParamByName('sCCID').Value := sCCID;
    Open;
  end;

  qryLookupContact.Close;
  qryLookupContact.Parameters.ParamByName('JobID').Value := sJobID;
  qryLookupContact.Open;

  with qryApproval do
  begin
    Close;
    Parameters.ParamByName('sCAID').Value := sCAID;
    Open;
    if FieldbyName('PCT_CC_Num').AsString <> '' then LockDownFinish;
    if FieldbyName('PrimaryContact').AsString <> '' then  sContact :=  'Role_'+qryApproval.FieldbyName('PrimaryContact').AsString;
    if FieldbyName('SampleJobID').AsString <> '' then
    begin
      qrySampleJob.Close;
      qrySampleJob.Parameters.ParamByName('sSampleJobID').Value := qryApproval.FieldbyName('SampleJobID').AsString;
      qrySampleJob.Open;
    end;
  end;

  qryWoodType.Close;
  qryWoodType.Open;

  qryDoorStyle.Close;
  qryDoorStyle.Open;

  qryCustomColor.Close;
  qryCustomColor.Open;

  qryCutType.Close;
  qryCutType.Open;

  if (sContact <> '') and (Length(qryPCJobData.FieldByName(sContact).AsString) > 0 ) then
  begin
    qryContact.Close;
    qryContact.Parameters.ParamByName('sPrimaryContact').Value := qryPCJobData.FieldByName(sContact).AsString;
    qryContact.Open;
  end;

  datFollowUps.Close;
//  datFollowUps.Parameters.ParamByName('CCID').Value := sCCID;
  datFollowUps.Parameters.ParamByName('JobID').Value := sJobID;
  datFollowUps.Parameters.ParamByName('PCTCCNum').Value := qryCCMain.FieldBynAme('PCT_CC_Num').Asinteger;
  datFollowUps.Open;
end;

procedure TfrmCustomFinishesProcessing.btnAddImagesClick(Sender: TObject);
var
  frmCustomFinishesImages: TfrmCustomFinishesImages;
begin
  frmCustomFinishesImages := TfrmCustomFinishesImages.Create(Self);
  try
    frmCustomFinishesImages.CAID := StrToInt(sCAID);
    frmCustomFinishesImages.JobNum := qryPCJobData.FieldByName('JobNum').AsInteger;
    frmCustomFinishesImages.UserID := gasBinder.UserID;
    frmCustomFinishesImages.ShowModal;
  finally
    frmCustomFinishesImages.Release;
  end;
end;

procedure TfrmCustomFinishesProcessing.btnAdminClick(Sender: TObject);
begin
  if btnAdmin.Down = True then
  begin
    pnlRequestInfo.CaptionColor := clActiveCaption;
    pnlFinalize.CaptionColor := clActiveCaption;

    pnlRequestInfo.Enabled := True;
    pnlCustomerApproval.Enabled := True;
    pnlFinalize.Enabled := True;
    edCCNum.Enabled := True;
  end
  else
    UpdatePanels;
end;

procedure TfrmCustomFinishesProcessing.btnCancelFinishClick(Sender: TObject);
var
  sCCNum : string;
begin
  sCCNum := qryCCMain.FieldByName('PCT_CC_Num').AsString;
  if dbApprovedDate.Text = '' then
  begin
    case MessageDlg('Are you sure you want to cancel custom finish #'+sCCNum+'?', mtWarning, [mbOK, mbCancel], 0) of
      mrOk:
      begin
        qryCCMain.Edit;
        dbCancelledFinish.Date := Now ;
        qryCCMain.Post;
        UpdatePanels;
      end;
      mrCancel: exit ;
    end;
  end
  else
  begin
    case MessageDlg('Are you sure you want to cancel customer approval?', mtWarning, [mbOK, mbCancel], 0) of
      mrOk:
      begin
        qryApproval.Edit;
        dbCancelledDate.Date := Now;
        qryApproval.Post;
        UpdatePanels;
      end;
      mrCancel: exit ;
    end;
  end;
end;

procedure TfrmCustomFinishesProcessing.btnLabelsClick(Sender: TObject);
begin
  if sStainPaintLabel = 'Stain' then
  begin
    qryStainLabel.Close;
    qryStainLabel.Parameters.ParambyName('CCID').Value := sCCID;
    qryStainLabel.Open;
    if frxStainLabel.PrepareReport then frxStainLabel.ShowPreparedReport;
    qryStainLabel.Close;
  end
  else
  if sStainPaintLabel = 'Paint' then
  begin
    qryPaintLabel.Close;
    qryPaintLabel.Parameters.ParambyName('CCID').Value := sCCID;
    qryPaintLabel.Open;
    if frxPaintLabel.PrepareReport then frxPaintLabel.ShowPreparedReport;
    qryPaintLabel.Close;
  end;
end;

procedure TfrmCustomFinishesProcessing.btnPrintClick(Sender: TObject);
var
  sJobNumPart : string;
begin
  with dmCustomFinishes.qrycustomfinishes do
  begin
    Close;
    Parameters.ParambyName('CCID').Value := sCCID;
    Parameters.ParambyName('JobID').Value := sJobID;
    Parameters.ParambyName('CAID').Value := sCAID;
    Open;
  end;

  if  cbSampleDescription.Text = 'Door' then
  begin
    if sJobNumPart <> '' then
      dmCustomFinishes.frxCustomFinishDoorReq.Variables['SampleJobNum'] := sJobNumPart
    else
      dmCustomFinishes.frxCustomFinishDoorReq.Variables['SampleJobNum'] := '0';

    if dmCustomFinishes.frxCustomFinishDoorReq.PrepareReport then dmCustomFinishes.frxCustomFinishDoorReq.ShowPreparedReport
  end
  else
    if dmCustomFinishes.frxCustomFinishes.PrepareReport then dmCustomFinishes.frxCustomFinishes.ShowPreparedReport
end;

procedure TfrmCustomFinishesProcessing.btnSampleClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmSampleProcessing = nil then Application.CreateForm(TfrmSampleProcessing, frmSampleProcessing);

    frmSampleProcessing.sJobID := self.sJobID;
    frmSampleProcessing.sSampleJobID := qryCCMain.FieldByName('SampleJobID').AsString ;
    frmSampleProcessing.sCCID := qryCCMain.FieldByName('CC_ID').AsString ;

    frmSampleProcessing.ShowModal;
  finally
    FreeAndNil(frmSampleProcessing);
  end;
  LoadData;
  Screen.Cursor := crDefault;
end;

procedure TfrmCustomFinishesProcessing.cbFinishTypePropertiesChange(
  Sender: TObject);
begin
  gbGlazingType.Visible := not(cbFinishType.Text = 'Custom Material');
  gbGlazingColor.Visible := not(cbFinishType.Text = 'Custom Material');
  gbDistressing.Visible := not(cbFinishType.Text = 'Custom Material');
  rgSpecialProcess.Visible := not(cbFinishType.Text = 'Custom Material');
  if (qryApproval.Active) and (cbFinishType.Text = 'Custom Material') then
  begin
    if not(qryApproval.State in [dsEdit, dsinsert]) then qryApproval.Edit;
    qryApproval.FieldByName('DoorStyle').AsString := 'Sample Board';
  end;

  sStainPaintLabel := '';
  if cbFinishType.Text = 'Stain' then sStainPaintLabel := 'Stain'
  else
  if cbFinishType.Text = 'Paint' then sStainPaintLabel := 'Paint';
  btnLabels.Enabled := Length(sStainPaintLabel) > 0;
end;

procedure TfrmCustomFinishesProcessing.cbPrimaryContactPropertiesEditValueChanged(
  Sender: TObject);
var
  iRecord : integer;
begin
  if cbPrimaryContact.Text <> '' then
  begin
    iRecord := cbPrimaryContact.Properties.Grid.DataController.FocusedRecordIndex;
    iContactID :=  cbPrimaryContact.Properties.Grid.DataController.GetValue(iRecord,1);
    qryContact.Close;
    qryContact.Parameters.ParamByName('sPrimaryContact').Value := cbPrimaryContact.Properties.Grid.DataController.GetValue(iRecord,1);
    qryContact.Open;

    qryApproval.FieldByName('ContactID').AsString := IntToStr(iContactID);
  end;
end;

procedure TfrmCustomFinishesProcessing.cbPrimaryContactPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  iRecord : integer;
  sTest : string;
begin
  if cbPrimaryContact.Text <> '' then
  begin
    iRecord := cbPrimaryContact.Properties.Grid.DataController.FocusedRecordIndex;
    iContactID :=  cbPrimaryContact.Properties.Grid.DataController.GetValue(iRecord,1);
    stest :=  cbPrimaryContact.Properties.Grid.DataController.GetValue(iRecord,0);
    qryContact.Close;
    qryContact.Parameters.ParamByName('sPrimaryContact').Value := cbPrimaryContact.Properties.Grid.DataController.GetValue(iRecord,1);
    qryContact.Open;

    qryApproval.FieldByName('ContactID').AsString := IntToStr(iContactID);
  end;
end;

procedure TfrmCustomFinishesProcessing.cbSampleDescriptionPropertiesEditValueChanged(
  Sender: TObject);
begin
  if cbSampleDescription.Text = 'Door' then
  begin
    dbMfgSprayOutBoard.DataBinding.DataField := 'DoorSpray_Date';
    dbPrelimApproved.DataBinding.DataField := 'DoorSpray_Approved';
  end;

  if cbSampleDescription.Text = 'Board' then
  begin
    dbMfgSprayOutBoard.DataBinding.DataField := 'SprayOut_Date';
    dbPrelimApproved.DataBinding.DataField := 'SprayOut_Approved';
  end;

end;

procedure TfrmCustomFinishesProcessing.cbSampleJobIDPropertiesChange(
  Sender: TObject);
var
  iSampleJobID: integer;
begin
  iSampleJobID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
  qry999JobInfo.Close;
  qry999JobInfo.Parameters.ParamByName('JobID').Value := iSampleJobID;
  qry999JobInfo.Open;
end;

procedure TfrmCustomFinishesProcessing.cbSampleTypePropertiesChange(
  Sender: TObject);
begin
  cbSampleType.Enabled := True;
  cbSheen.Enabled := True;
  cbFinishType.Enabled := True;
  cbFinishCategory.Enabled := True;
  lcCutTypeID.Enabled := True;
  lcDoorStyle.Enabled := True;

  if cbSampleType.Text = 'Predeveloped Color' then
  begin
    cbSampleType.Enabled := False;
    cbSheen.Enabled := False;
    cbFinishType.Enabled := False;
    cbFinishCategory.Enabled := False;
    lcCutTypeID.Enabled := False;
    lcDoorStyle.Enabled := False;
  end;

  lcCustomColor.Visible := not(cbSampleType.Text = 'New Finish/Material');
  lblMatchCC.Visible := not(cbSampleType.Text = 'New Finish/Material');
end;

procedure TfrmCustomFinishesProcessing.cbSampleTypePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  if (cbSampleType.Text = 'Predeveloped Color') then
  begin
    if (qryCCMain.FieldByName('PCT_CC_Num').AsString <> '') and (bFirstLoad = False)  then
    begin
      case MessageDlg('This finish already has a custom color # assigned, are you sure you want to clear it and assign an existing custom color #?', mtWarning, [mbOK, mbCancel], 0) of
        mrOk:
        begin
//
          lcCustomColor.Visible := True;
          lblMatchCC.Visible := True;
          lcCustomColor.SetFocus;
        end;
        mrCancel:
        begin
          cbSampleType.Undo;
          cbSampleType.Enabled := True;
          cbSheen.Enabled := True;
          cbFinishType.Enabled := True;
          cbFinishCategory.Enabled := True;
          lcCutTypeID.Enabled := True;
          abort;
        end;
      end;
    end;
    LockDownFinish;
    cbSampleType.Enabled := False;
  end;
  if (cbSampleType.Text = 'New Finish') then
  begin
   UnLockFinish;
  end;
end;

procedure TfrmCustomFinishesProcessing.datFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := StrToIntDef(sJobID,0);
  DataSet.FieldByName('PCTCCNum').AsInteger := qryCCMain.FieldBynAme('PCT_CC_Num').Asinteger;
  DataSet.FieldByName('CCID').AsInteger := StrToIntDef(sCCID,0);
  DataSet.FieldByName('LoggedInBy').AsString := gasBinder.UserID;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
end;

procedure TfrmCustomFinishesProcessing.rgSpecialProcessChange(Sender: TObject);
begin
  if rgSpecialProcess.Value = 'True' then
    edCCNum.Properties.DisplayFormat := '0-P'
  else
    edCCNum.Properties.DisplayFormat := '0';
end;

procedure TfrmCustomFinishesProcessing.tvFollowUpColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmCustomFinishesProcessing.tvFollowUpCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomFinishesProcessing.tvFollowUpEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvFollowUpLoggedInDate) or (AItem = tvFollowUpLoggedInBy) then AAllow := False;
end;

procedure TfrmCustomFinishesProcessing.tvFollowUpEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmCustomFinishesProcessing.LockDownFinish;
begin
  // inherited;
  //lock down finish fields for pre-existing custom color (don't want edited)
  edColorDescription.Enabled := False;
  cbFinishType.Enabled := False;
  lcWoodTypeNew.Enabled := False;

  BitBtn2.Visible := False;
  edCCNum.Visible := False;
  edCCNum.DataBinding.DataField.Empty;
  lblMatchCC.Visible := True;
  lcCustomColor.Visible := True;
  rgSpecialProcess.Visible := False;

  gbGlazingType.Enabled := False;
  gbGlazingColor.Enabled := False;

  cbDistressingWH.Enabled := False;
  cbDistressingGouge.Enabled := False;
  cbDistressingKO.Enabled := False;
  cbDistressingDent.Enabled := False;
  cbDistressingRub.Enabled := False;
  cbDistressingCracks.Enabled := False;
  cbDistressingHoned.Enabled := False;
  cbDistressingWB.Enabled := False;

  lblApproval.Visible := False;
  dbApproval.Visible := False;

  dbApprovedDate.Visible := True;
  lblApprovePreDevelop.Visible := True;
end;

procedure TfrmCustomFinishesProcessing.UnLockFinish;
begin
  // inherited;
  //allow changes to new finish record
  edColorDescription.Enabled := True;
  cbFinishType.Enabled := True;
  lcWoodTypeNew.Enabled := True;

  BitBtn2.Visible := True;
  edCCNum.Visible := True;
  edCCNum.DataBinding.DataField := 'PCT_CC_Num';
  lblMatchCC.Visible := False;
  lcCustomColor.Visible := False;
  rgSpecialProcess.Visible := True;

  gbGlazingType.Enabled := True;
  gbGlazingColor.Enabled := True;

  cbDistressingWH.Enabled := True;
  cbDistressingGouge.Enabled := True;
  cbDistressingKO.Enabled := True;
  cbDistressingDent.Enabled := True;
  cbDistressingRub.Enabled := True;
  cbDistressingCracks.Enabled := True;
  cbDistressingHoned.Enabled := True;
  cbDistressingWB.Enabled := True;

  lblApproval.Visible := True;
  dbApproval.Visible := True;

  dbApprovedDate.Visible := False;
  lblApprovePreDevelop.Visible := False;
end;

procedure TfrmCustomFinishesProcessing.UpdatePanels;
begin
  // inherited;
  if cbSampleType.Text = 'Predeveloped Color' then LockDownFinish;
  if cbSampleType.Text = 'New Finish' then UnLockFinish;

  if dbCancelledFinish.Text <> '' then
  begin
    dbCancelledFinish.Visible := True;
    lblCancelledFinish.Visible := True;
    lblFinalized.Visible := False;
    exit;
  end
  else
  begin
    dbCancelledFinish.Visible := False;
    lblCancelledFinish.Visible := False;
    lblFinalized.Visible := True;
    exit;
  end;

  if dbCancelledDate.Text <> '' then
  begin
    dbCancelledDate.Visible := True;
    lblCancelledDate.Visible := True;
    lblFinalized.Visible := False;
    exit;
  end
  else
  begin
    dbCancelledDate.Visible := False;
    lblCancelledDate.Visible := False;
    lblFinalized.Visible := True;
    exit;
  end;
end;

end.
