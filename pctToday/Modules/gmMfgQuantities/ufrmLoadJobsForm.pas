unit ufrmLoadJobsForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxMaskEdit, cxDropDownEdit, cxDBEdit,
  cxContainer, cxLabel, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  ToolWin, cxMemo, PCTPrint, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPScxCommon, cxHyperLinkEdit, Vcl.Clipbrd,
  cxLookAndFeelPainters, cxGroupBox, cxRadioGroup, cxCheckBox, cxLookAndFeels,
  cxNavigator, dxDateRanges, System.UITypes, System.StrUtils,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Data.Win.ADODB,
  dxScrollbarAnnotations, cxCurrencyEdit, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxUIAClasses, cxButtons, Datasnap.DBClient, Datasnap.Provider;

type
  TfrmLoadJobsForm = class(TForm)
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    cxGrid3: TcxGrid;
    gvMasterChangeLog: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    gvMasterChangeLogJobID: TcxGridDBColumn;
    gvMasterChangeLogLogInDate: TcxGridDBColumn;
    gvMasterChangeLogLoggedInBy: TcxGridDBColumn;
    gvMasterChangeLogContact: TcxGridDBColumn;
    gvMasterChangeLogComment: TcxGridDBColumn;
    gvMasterChangeLogCommittedDelivery: TcxGridDBColumn;
    gvMasterChangeLogSiteReady: TcxGridDBColumn;
    gvMasterChangeLogMfgStart: TcxGridDBColumn;
    gvMasterChangeLogPlannedInstall: TcxGridDBColumn;
    gvMasterChangeLogID: TcxGridDBColumn;
    gvMasterChangeLogCommit7: TcxGridDBColumn;
    gvMasterChangeLogSite7: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    Label2: TLabel;
    edOrder: TcxDBTextEdit;
    Label15: TLabel;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    mComments: TcxDBMemo;
    Label9: TLabel;
    cxLabel3: TcxLabel;
    edEngStart: TcxDBDateEdit;
    gvMasterChangeLogServices: TcxGridDBColumn;
    gvMasterChangeLogNextFollowUp: TcxGridDBColumn;
    gvMasterChangeLogDeliveryStatus: TcxGridDBColumn;
    qryHighlightDates: TADODataSet;
    dsHighlightDates: TDataSource;
    qryJobContacts: TADODataSet;
    dsJobContacts: TDataSource;
    pnlContacts: TJvCaptionPanel;
    grdJobContacts: TcxGrid;
    tvJobContacts: TcxGridDBTableView;
    tvJobContactsJobID: TcxGridDBColumn;
    tvJobContactsID: TcxGridDBColumn;
    tvJobContactsRoleType: TcxGridDBColumn;
    tvJobContactsFirst_Name: TcxGridDBColumn;
    tvJobContactsLast_Name: TcxGridDBColumn;
    tvJobContactsPhone: TcxGridDBColumn;
    tvJobContactsCell: TcxGridDBColumn;
    tvJobContactsEmail: TcxGridDBColumn;
    tvJobContactsName: TcxGridDBColumn;
    tvJobContactsTitle: TcxGridDBColumn;
    tvJobContactsSort: TcxGridDBColumn;
    lvJobContacts: TcxGridLevel;
    edtHoursPerJob: TcxDBCurrencyEdit;
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
    updJobRole: TADOCommand;
    qryBillingContacts: TADODataSet;
    dsBillingContacts: TDataSource;
    pnlBillingContact: TJvCaptionPanel;
    grdBillContact: TcxGrid;
    tvBillContact: TcxGridDBTableView;
    tvBillContactID: TcxGridDBColumn;
    tvBillContactRoleType: TcxGridDBColumn;
    tvBillContactFirstName: TcxGridDBColumn;
    tvBillContactLastName: TcxGridDBColumn;
    tvBillContactPhone: TcxGridDBColumn;
    tvBillContactCell: TcxGridDBColumn;
    tvBillContactEmail: TcxGridDBColumn;
    tvBillContactName: TcxGridDBColumn;
    tvBillContactTitle: TcxGridDBColumn;
    lvBillContact: TcxGridLevel;
    pmClearBillContact: TPopupMenu;
    MenuItem1: TMenuItem;
    updBillingContact: TADOCommand;
    Panel1: TPanel;
    gbCommentType: TcxRadioGroup;
    cbSiteReadyCalc: TcxCheckBox;
    cbMfgStartCalc: TcxCheckBox;
    Label1: TLabel;
    edtJobOnHold: TcxDBCurrencyEdit;
    spSendSQLEmail: TADOStoredProc;
    cxLabel1: TcxLabel;
    edtSalesInitial: TcxDBTextEdit;
    qryOldNewSendMail: TADODataSet;
    qryGFCSendMail: TADODataSet;
    lblstreetnum: TLabel;
    edStreetNum: TcxDBTextEdit;
    lblstreetname: TLabel;
    edStreetName: TcxDBTextEdit;
    lblsuitepobox: TLabel;
    edSuitePOBox: TcxDBTextEdit;
    lblcity: TLabel;
    edCity: TcxDBTextEdit;
    lblstate: TLabel;
    edState: TcxDBTextEdit;
    lblzip: TLabel;
    edZip: TcxDBTextEdit;
    lblSiteComments: TLabel;
    memSiteComments: TcxDBMemo;
    lblBuyer: TLabel;
    edBuyer: TcxDBTextEdit;
    lblJobOwner: TLabel;
    edOwner: TcxDBTextEdit;
    Label3: TLabel;
    edtScheduledTemplateDate: TcxDBDateEdit;
    qryCounterTop: TADODataSet;
    dsCounterTop: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton5: TToolButton;
    Label4: TLabel;
    btnJobName: TcxButton;
    btnProject: TcxButton;
    btnAddress: TcxButton;
    edtFullAddress: TcxDBTextEdit;
    btnJobNum: TcxButton;
    btnDelEmail: TcxButton;
    dspJobContacts: TDataSetProvider;
    cdsJobContacts: TClientDataSet;
    cdsJobContactsJobID: TBCDField;
    cdsJobContactsID: TIntegerField;
    cdsJobContactsFirst_Name: TWideStringField;
    cdsJobContactsLast_Name: TWideStringField;
    cdsJobContactsPhone: TWideStringField;
    cdsJobContactsCell: TWideStringField;
    cdsJobContactsEmail: TWideStringField;
    cdsJobContactsName: TWideStringField;
    cdsJobContactsTitle: TWideStringField;
    cdsJobContactsRoleType: TStringField;
    cdsJobContactsSort: TIntegerField;
    cdsJobContactsDelEmail: TBooleanField;
    tvJobContactsDelEmail: TcxGridDBColumn;
    insChangelog: TADOCommand;
    procedure FormShow(Sender: TObject);
    procedure gvMasterChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnPostClick(Sender: TObject);
    procedure gvMasterChangeLogCommittedDeliveryGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogSiteReadyGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogMfgStartGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogPlannedInstallGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvMasterChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvMasterChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvMasterChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvMasterChangeLogLogInDateGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogLoggedInByGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogSiteReadyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogMfgStartPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogCommittedDeliveryPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMasterChangeLogPlannedInstallPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    function VarNullToString(varValue: Variant):String ;
    procedure UpdateDates;
    procedure edLotNumPropertiesEditValueChanged(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edOrderPropertiesEditValueChanged(Sender: TObject);
    procedure gvMasterChangeLogMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure edEngStartPropertiesGetDayState(Sender: TObject; ADate: TDateTime;
      AState: TCustomDrawState; AFont: TFont; var ABackgroundColor: TColor);
    procedure gvMasterChangeLogServicesGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogDeliveryStatusPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
    procedure cbSiteReadyCalcClick(Sender: TObject);
    procedure cbMfgStartCalcClick(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure btnJobNameClick(Sender: TObject);
    procedure btnProjectClick(Sender: TObject);
    procedure btnAddressClick(Sender: TObject);
    procedure btnJobNumClick(Sender: TObject);
    procedure btnDelEmailClick(Sender: TObject);

  private
    { Private declarations }
    procedure GetJobContacts(const aJobID: integer);
    procedure GetBillingContacts(const aJobID: integer);
    procedure UpdateJobRole(const aRole: String; const aJobID: integer);
    procedure UpdateBillingContact(const aJobID: integer);
    procedure SendSQLEmail(sRecipients: String; slBody,
      slAttachments: TStringList; sSubject: String);
  public
    { Public declarations }
    sJobID, sReady, sStart, sDelivery, sInstall, sJobNumFull, sNewDelivery : String;
    sNewInstall, sNewStart, sNewReady, sSelNeeded, sMfg, sCDD, sCount, sID : String;
    sServices, sDeliveryStatus, sNewDeliveryStatus : String;
    sSelComp, sPOComp, sSignedDraw, sSentFM, sFinalFM, sNewSelComp : String;
    sNewPOComp, sNewSignedDraw, sNewSentFM, sNewFinalFM, sFollowup : String;
    sProject, sContractor, sStage : String;
  end;

var
  frmLoadJobsForm: TfrmLoadJobsForm;

implementation

uses ufrmMfgQuantities, udmMfgQuantities, uGasBinder, ufrmJobContactList,
  udmGasBinder, ufrmShowEmailInfo, ufrmPartsQtyDataEntry, ufrmEmailDeliveryNotification;

{$R *.dfm}

procedure TfrmLoadJobsForm.btnAddressClick(Sender: TObject);
begin
  ClipBoard.AsText := edtFullAddress.Text;
end;

procedure TfrmLoadJobsForm.btnCancelClick(Sender: TObject);
begin
  dmMfgQuantities.qryShopHours.Cancel;
  dmMfgQuantities.qryMasterHistory.Cancel;

  gvMasterChangeLog.OptionsView.DataRowHeight := 0;

  sNewReady    := '';
  sNewStart    := '';
  sNewDelivery := '';
  sNewInstall  := '';

  btnPost.Enabled  := False;
  btnCancel.Enabled :=  False;
end;

procedure TfrmLoadJobsForm.btnPostClick(Sender: TObject);
var
  sSQL: String;
begin
  Toolbar1.SetFocus;

  gvMasterChangeLog.OptionsView.DataRowHeight := 0;

  with dmMfgQuantities.qryShopHours do
  begin
    Edit;
    Post;
  end;

  //CHECK REQUIRED FIELDS
  with dmMfgQuantities.qryMasterHistory do
  begin
    if (State = dsInsert) or (State = dsEdit) then
    begin
      with gvMasterChangeLog.DataController do
      begin
        if VarToStr(GetValue(-1, gvMasterChangeLogComment.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Comments'' field before posting a date change record.', mtError, [mbOK],0);
          exit;
        end
        else
        if VarToStr(GetValue(-1, gvMasterChangeLogContact.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Contact'' field before posting a date change record.', mtError, [mbOK],0);
          exit;
        end
        else
        if VarToStr(GetValue(-1, gvMasterChangeLogDeliveryStatus.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Delivery Status'' field before posting a record.', mtError, [mbOK],0);
          exit;
        end;

        with dmMfgQuantities.qryMasterHistory do
        begin
          Edit;
          FieldValues['LogInDate']      := Now;
          FieldValues['LoggedInBy']     := gasBinder.UserID;
          FieldValues['JobID']          := sJobID;
          FieldValues['Contact']        := gvMasterChangeLogContact.DataBinding.Field.Value;
          FieldValues['Comment']        := gvMasterChangeLogComment.DataBinding.Field.Value;
          if ((sNewDelivery = '') and (sDelivery <> '')) then
          begin
            FieldValues['CommittedDelivery'] := sDelivery;
            sNewDelivery := sDelivery;
          end
          else
          if (sNewDelivery <> '') then
          begin
            FieldValues['CommittedDelivery'] := sNewDelivery;
            sDelivery := sNewDelivery;
          end;
          if ((sNewReady = '') AND (sReady <> '')) then
          begin
            FieldValues['SiteReady'] := sReady;
            sNewReady := sReady;
          end
          else
          if (sNewReady <> '') then
          begin
            FieldValues['SiteReady'] := sNewReady;
            sReady := sNewReady;
          end;
          if ((sNewStart = '') AND (sStart <> '')) then
          begin
            FieldValues['MfgStart'] := sStart;
            sNewStart := sStart;
          end
          else
          if (sNewStart <> '') then
          begin
            FieldValues['MfgStart'] := sNewStart;
            sStart := sNewStart;
          end;
          if ((sNewInstall = '') AND (sInstall <> '')) then
          begin
            FieldValues['PlannedInstall'] := sInstall;
            sNewInstall := sInstall;
          end
          else
          if (sNewInstall <> '') then
          begin
            FieldValues['PlannedInstall'] := sNewInstall;
            sInstall := sNewInstall;
          end;
          Post;
        end;    // with

        //POST MAIN GRID INFO
        with dmMfgQuantities.qryShopHours do
        begin
          Edit;
          if ((sNewDelivery = '') AND (sDelivery <> '')) then
          begin
            FieldValues['Committed_Delivery_Date'] := sDelivery;
            sNewDelivery := sDelivery;
          end
          else
          if (sNewDelivery <> '') then
          begin
            FieldValues['Committed_Delivery_Date'] := sNewDelivery;
            sDelivery := sNewDelivery;
          end;
          if ((sNewReady = '') AND (sReady <> '')) then
          begin
            FieldValues['Site_Ready_Date'] := sReady;
            sNewReady := sReady;
          end
          else
          if (sNewReady <> '') then
          begin
            FieldValues['Site_Ready_Date'] := sNewReady;
            sReady := sNewReady;
          end;
          if ((sNewStart = '') AND (sStart <> '')) then
          begin
            FieldValues['Mfg_Start'] := sStart;
            sNewStart := sStart;
          end
          else
          if (sNewStart <> '') then
          begin
            sSQL := 'UPDATE PCJobData SET Eng_Start = '''+sNewStart+''' WHERE ID = '''+sJobID+''' AND Eng_Start IS NULL ';
            dmMfgQuantities.ADOCommand1.CommandText := sSQL;
            dmMfgQuantities.ADOCommand1.Execute;
            sSQL := 'UPDATE PCJobData SET Eng_Start = '''+sNewStart+''' WHERE ID = '''+sJobID+''' AND Eng_Start = Mfg_Start ';
            dmMfgQuantities.ADOCommand1.CommandText := sSQL;
            dmMfgQuantities.ADOCommand1.Execute;
            FieldValues['Mfg_Start'] := sNewStart;
            sStart := sNewStart;
          end;
          if ((sNewInstall = '') AND (sInstall <> '')) then
          begin
            FieldValues['Planned_Install_Date'] := sInstall;
            sNewInstall := sInstall;
          end
          else
          if (sNewInstall <> '') then
          begin
            FieldValues['Planned_Install_Date'] := sNewInstall;
            sInstall := sNewInstall;
          end;
          FieldValues['Committed_Delivery_Qualifier'] := dmMfgQuantities.qryMasterHistory.FieldValues['DeliveryStatus'];
          Post;
        end;

        with dmMfgQuantities.qrySearch2 do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT (COUNT(ID)) AS Count FROM Calendar WHERE CalendarDays >= '''+sStart+''' AND CalendarDays < '''+sDelivery+''' AND OfficeWorkdays like ''Workday'' ');
          Open;
          sCount := FieldValues['Count'];
          with dmMfgQuantities.ADOCommand1 do
          begin
            CommandText := 'UPDATE PCJobData SET pd_DaysStartCommit = '''+sCount+''' WHERE ID = '''+sJobID+''' ';
            Execute;
          end;
        end;

        with dmMfgQuantities.qryMasterHistory do
        begin
          Close;
          Open;
        end;
      end;
    end;
  end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  Toolbar1.SetFocus;
end;

procedure TfrmLoadJobsForm.btnProjectClick(Sender: TObject);
begin
  ClipBoard.AsText := edOwner.Text;
end;

procedure TfrmLoadJobsForm.btnDelEmailClick(Sender: TObject);
var
  sRecipients: String;
  frmEmailDeliveryNotification : TfrmEmailDeliveryNotification;
begin
  inherited;
  if cdsJobContacts.State in dsEditModes then cdsJobContacts.Post;
  cdsJobContacts.DisableControls;
  cdsJobContacts.First;
  while not cdsJobContacts.eof do
  begin
    if cdsJobContacts.FieldByName('DelEmail').AsBoolean then
    begin
      if Length(cdsJobContacts.FieldByName('Email').AsString) > 0 then
        sRecipients := sRecipients + cdsJobContacts.FieldByName('Email').AsString;
    end;
    cdsJobContacts.Next;
  end;
  cdsJobContacts.First;
  cdsJobContacts.EnableControls;

  frmEmailDeliveryNotification := TfrmEmailDeliveryNotification.Create(self);
  try
    frmEmailDeliveryNotification.JobID := StrToIntDef(sJobID,0);
    frmEmailDeliveryNotification.Recipients := sRecipients;
    frmEmailDeliveryNotification.UserID := gasBinder.UserID;
    frmEmailDeliveryNotification.ShowModal;
  finally
    frmEmailDeliveryNotification.Release;
  end;

  insChangelog.Parameters.ParamByName('JobID').Value := sJobID;
  insChangelog.Execute;
end;

procedure TfrmLoadJobsForm.btnJobNameClick(Sender: TObject);
begin
  ClipBoard.AsText := edJobName.Text;
end;

procedure TfrmLoadJobsForm.btnJobNumClick(Sender: TObject);
begin
  if Length(edPart.Text) = 0 then
    ClipBoard.AsText := edJobnum.Text
  else
    ClipBoard.AsText := edJobnum.Text+'-'+ edPart.Text;
end;

procedure TfrmLoadJobsForm.cbMfgStartCalcClick(Sender: TObject);
begin
  if cbSiteReadyCalc.Checked then
  begin
    cbSiteReadyCalc.Checked := not(cbMfgStartCalc.Checked);
  end;
end;

procedure TfrmLoadJobsForm.cbSiteReadyCalcClick(Sender: TObject);
begin
  if cbMfgStartCalc.Checked then
  begin
    cbMfgStartCalc.Checked := not(cbSiteReadyCalc.Checked);
  end;
end;

procedure TfrmLoadJobsForm.Clear1Click(Sender: TObject);
var
  iRecordID: integer;
  sRole: String;
begin
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, StrToint(sJobID));
  GetJobContacts(StrToint(sJobID));
end;

function TfrmLoadJobsForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmLoadJobsForm.edEngStartPropertiesGetDayState(Sender: TObject;
  ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
  var ABackgroundColor: TColor);
begin
  qryHighlightDates.DisableControls;
  if qryHighlightDates.Locate('CalendarDays',ADate,[]) then
  begin
    if qryHighlightDates.FieldByName('ColorThis').AsString = 'Red' then
     ABackgroundColor := clRed;
    if qryHighlightDates.FieldByName('ColorThis').AsString = 'Yellow' then
     ABackgroundColor := clYellow;
    if qryHighlightDates.FieldByName('ColorThis').AsString = 'Purple' then
     ABackgroundColor := clLime;
  end;
  qryHighlightDates.EnableControls;
end;

procedure TfrmLoadJobsForm.edLotNumPropertiesEditValueChanged(Sender: TObject);
begin
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmLoadJobsForm.edOrderPropertiesEditValueChanged(Sender: TObject);
begin
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmLoadJobsForm.FormShow(Sender: TObject);
begin
  pnlBillingContact.Height := 50;
  pnlBillingContact.CaptionColor := clSkyBlue;

  Toolbar1.SetFocus;

  with dmMfgQuantities.qryShopHours do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT JD.* '+
      '  ,CTL.Street_Num '+
      '  ,CTL.Street_Name '+
      '  ,CTL.Zip '+
      '  ,CTL.State '+
      ' ,REPLACE(ISNULL(CTL.Street_Num,'''') + CASE WHEN CTL.Street_Num IS NOT NULL THEN '' '' END + '+
      '   ISNULL(CTL.Street_Name,'''') + CASE WHEN CTL.Street_Name IS NOT NULL THEN '' '' END + '+
      '   ISNULL(CTL.SuitePOBox,'''') + CASE WHEN CTL.SuitePOBox IS NOT NULL THEN '' '' END + '+
      '   ISNULL(JD.Job_Location,'''') + CASE WHEN JD.Job_Location IS NOT NULL THEN '' '' END + '+
      '   ISNULL(CTL.State,'''') + CASE WHEN CTL.State IS NOT NULL THEN '' '' END + CASE WHEN CTL.Zip IS NOT NULL THEN '', '' END + '+
      '   ISNULL(CTL.Zip,''''),''  '','' '') AS Full_Address '+
      'FROM PCJobData JD '+
      '  INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID '+
      'WHERE JD.ID = '''+sJobID+''' ');
    Open;
  end;

  GetJobContacts(StrToInt(sJobID));
  GetBillingContacts(StrToInt(sJobID));

  with dmMfgQuantities.qryMasterHistory do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM ChangeLog_Master WHERE JobID = '''+sJobID+''' ORDER By LogInDate DESC ');
    Open;
  end;

  UpdateDates;

  qryHighlightDates.Close;
  qryHighlightDates.Open;

  qryCounterTop.Close;
  qryCounterTop.Parameters.ParamByName('JobID').Value := sJobID;
  qryCounterTop.Open;
end;

procedure TfrmLoadJobsForm.GetBillingContacts(const aJobID: integer);
begin
  qryBillingContacts.Close;
  qryBillingContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryBillingContacts.Open;
  qryBillingContacts.Filtered := True;
end;

procedure TfrmLoadJobsForm.GetJobContacts(const aJobID: integer);
begin
  cdsJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  cdsJobContacts.Open;
end;

procedure TfrmLoadJobsForm.UpdateBillingContact(const aJobID: integer);
begin
  updBillingContact.Parameters.ParamByName('JobID').Value := aJobID;
  updBillingContact.Execute;
end;

procedure TfrmLoadJobsForm.UpdateDates;
var
  sSql1 : String;
begin
  //7 Weeks before Committed Delivery
  sSql1 := ' UPDATE ChangeLog_Master SET Commit7 = CommittedDelivery - 49 ';
  sSql1 := sSql1 + ' WHERE CommittedDelivery is NOT NULL AND (DATEDIFF(DAY,Commit7, CommittedDelivery) <> 49)' ;
  dmMfgQuantities.ADOCommand1.CommandText:= sSql1;
  dmMfgQuantities.ADOCommand1.Execute;

  //7 Weeks before Site Ready
  sSql1 := ' UPDATE ChangeLog_Master SET Site7 = SiteReady - 49 ';
  sSql1 := sSql1 + ' WHERE SiteReady is NOT NULL AND (DATEDIFF(DAY,Site7, SiteReady) <> 49)' ;
  dmMfgQuantities.ADOCommand1.CommandText:= sSql1;
  dmMfgQuantities.ADOCommand1.Execute;
end;

procedure TfrmLoadJobsForm.UpdateJobRole(const aRole: String;
  const aJobID: integer);
var
  SQL : String;
begin
  SQL :=
    'UPDATE PCJobData SET Role_'+StringReplace(aRole,' ','_',[rfReplaceAll])+' = NULL WHERE ID = '+IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogCommittedDeliveryGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  if ((ARecordIndex = -1) AND( AText = '') AND (sDelivery <> '')) then AText := sDelivery;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewDelivery <> '')) then AText := sNewDelivery;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogCommittedDeliveryPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  ChosenItem : Variant;
begin
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
  0: // its a zero based array
    begin
    gvMasterChangeLog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
    gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
    gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
    end;
  1:
    begin
    gvMasterChangeLog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
    gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
    gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
    end;
  2: // its a zero based array
    begin
    gvMasterChangeLog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
    gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
    gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
    end;
  3:
    begin
    gvMasterChangeLog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
    gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
    gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
    end;
  end;
  sNewDelivery := DisplayValue;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogDeliveryStatusPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  sNewDeliveryStatus := DisplayValue;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if ((gvMasterChangeLog.Controller.FocusedRowIndex = -1) AND
       ((AItem <> gvMasterChangeLogLogInDate) AND
         (AItem <> gvMasterChangeLogLoggedInBy) and
          (AItem <> gvMasterChangeLogServices)) and
            (AItem <> gvMasterChangeLogDeliveryStatus)) then
    AAllow := True
  else
    AAllow := False;

  if (AItem = gvMasterChangeLogDeliveryStatus) and (gasbinder.UserID = 'BarryA') then AAllow := True;

  if (gvMasterChangeLog.Controller.SelectedRecordCount = 0) AND
     (AItem = gvMasterChangeLogComment) then
  begin
    AAllow := True;
    gvMasterChangeLog.OptionsView.DataRowHeight := 75;
  end;

end;

procedure TfrmLoadJobsForm.gvMasterChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      ((key = VK_DOWN) or (key = VK_UP)) then Abort;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogPlannedInstallGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  if ((ARecordIndex = -1) AND( AText = '') AND (sInstall <> '')) then AText := sInstall;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewInstall <> '')) then AText := sNewInstall;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogPlannedInstallPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  ChosenItem : Variant;
begin
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1:
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
  sNewInstall := DisplayValue;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if gvMasterChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogLoggedInByGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  if (ARecordIndex = -1) then AText := gasBinder.UserID;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogLogInDateGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  if (ARecordIndex = -1) then AText := DateToStr(Now);
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogServicesGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  if ((ARecordIndex = -1) AND( AText = '') AND (sDeliveryStatus <> '')) then AText := sDeliveryStatus;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogSiteReadyGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  if ((ARecordIndex = -1) AND( AText = '') AND (sReady <> '')) then AText := sReady;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewReady <> '')) then AText := sNewReady;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogSiteReadyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  ChosenItem : Variant;
  sCalcSite, sCalcMfg, sCalcInst : String;
begin
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['SiteReady'] := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact'] := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment'] := 'Placeholder';
      end;
    1:
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['SiteReady'] := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact'] := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment'] := 'Finalized';
      end;
    2: // its a zero based array
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['SiteReady'] := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact'] := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment'] := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['SiteReady'] := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact'] := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment'] := 'Moved out due to Mfg running behind';
      end;
  end;
  sNewReady := DisplayValue;

  //CALCULATE DATES?
  if cbSiteReadyCalc.Checked then
  begin
    //SITE AND DELIVERY = MATCHES
    sCalcSite := DisplayValue;
    //GET PLANNED INSTALL DATE (SITE + 1)
    with dmMfgQuantities.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(1) CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays > '''+sCalcSite+''')) ');
      Open;
      sCalcInst := FieldValues['CalendarDays'];
      end;
    //GET MFG START (SITE - 7)
    with dmMfgQuantities.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(7) CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays < '''+sCalcSite+''')) ORDER BY CalendarDays DESC ');
      Open;
      Last;
      sCalcMfg := FieldValues['CalendarDays'];
    end;

    gvMasterChangeLog.DataController.DataSet.FieldValues['SiteReady'] := DisplayValue;  //SITE
    gvMasterChangeLog.DataController.DataSet.FieldValues['CommittedDelivery'] := DisplayValue; //DELIVERY
    gvMasterChangeLog.DataController.DataSet.FieldValues['PlannedInstall'] := sCalcInst; //INSTALL
    gvMasterChangeLog.DataController.DataSet.FieldValues['MfgStart'] := sCalcMfg; //MFG

    sNewReady   := DisplayValue;
    sNewStart   := sCalcMfg;
    sNewDelivery:= DisplayValue;
    sNewInstall := sCalcInst;
  end;
end;

procedure TfrmLoadJobsForm.MenuItem1Click(Sender: TObject);
begin
  UpdateBillingContact(StrToInt(sJobID));
  GetBillingContacts(StrToInt(sJobID));
end;

procedure TfrmLoadJobsForm.SendSQLEmail(sRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmLoadJobsForm.ToolButton3Click(Sender: TObject);
var
  frmPartsQtyDataEntry: TfrmPartsQtyDataEntry;
begin
  Screen.Cursor := crSQLWait;

  frmPartsQtyDataEntry := TfrmPartsQtyDataEntry.Create(Self);
  try
    frmPartsQtyDataEntry.JobID := StrToIntDef(sJobID,0);
    frmPartsQtyDataEntry.Stage := sStage;
    frmPartsQtyDataEntry.ShowModal;
  finally
    frmPartsQtyDataEntry.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmLoadJobsForm.tvJobContactsDblClick(Sender: TObject);
var
  iRecordID: integer;
  sRole, sContactID: String;
  frmJobContactList : TfrmJobContactList;
  SelectedContactID: integer;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  sContactID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsID.Index));

  frmJobContactList := TfrmJobContactList.Create(self);
  try
    frmJobContactList.JobID := StrToint(sJobID);
    frmJobContactList.Role := sRole;
    frmJobContactList.UserID := gasBinder.UserID;
    frmJobContactList.SelectedContactID := StrToIntDef(sContactID,0);
    frmJobContactList.ShowModal;
  finally
    frmJobContactList.Release;
    Screen.Cursor := crDefault;
    if SelectedContactID <> -1 then
    begin
      GetJobContacts(StrToint(sJobID));
    end;
  end;
end;

procedure TfrmLoadJobsForm.tvJobContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvJobContactsEmail) or (AItem = tvJobContactsDelEmail) then AAllow := True;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogMfgStartGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  if ((ARecordIndex = -1) AND( AText = '') AND (sStart <> '')) then AText := sStart;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewStart <> '')) then AText := sNewStart;
end;

procedure TfrmLoadJobsForm.gvMasterChangeLogMfgStartPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  ChosenItem : Variant;
  SevenDaysAgo, sNewMfgStart: TDateTime;
  sCalcCommit, sCalcInst: String;
begin
  //inherited;
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1:
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
  sNewStart := DisplayValue;

  //CALCULATE DATES?
  if cbMfgStartCalc.Checked then
  begin

    //GET Committed Delivery (Mfg_Start + 7)
    with dmMfgQuantities.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add(
        'SELECT MAX(C.CalendarDays) AS CalendarDays '+
        'FROM '+
        '(SELECT TOP 7 CalendarDays '+
        ' FROM Calendar '+
        ' WHERE OfficeWorkdays = ''Workday'' '+
        '  AND CalendarDays > '+QuotedStr(sNewStart)+') C ');
      Open;
      Last;
      sCalcCommit := FieldValues['CalendarDays'];
    end;

	  //Calc install ate (Committed + 1)
	  with dmMfgQuantities.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add(
        'SELECT TOP(1) CalendarDays '+
        'FROM Calendar '+
        'WHERE ((OfficeWorkDays like ''Workday'') '+
        '  AND (CalendarDays > '''+sCalcCommit+''')) ');
      Open;
      sCalcInst := FieldValues['CalendarDays'];
    end;

    gvMasterChangeLog.DataController.DataSet.FieldValues['CommittedDelivery'] := sCalcCommit; //DELIVERY
    gvMasterChangeLog.DataController.DataSet.FieldValues['PlannedInstall'] := sCalcInst; //INSTALL
    gvMasterChangeLog.DataController.DataSet.FieldValues['MfgStart'] := DisplayValue;

    //    sNewStart := DisplayValue;
    sNewDelivery := sCalcCommit;
    sNewInstall := sCalcInst;
  end;



end;

procedure TfrmLoadJobsForm.gvMasterChangeLogMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if gvMasterChangeLog.Controller.FocusedRowIndex = -1 then
  begin

    frmLoadJobsForm.btnPost.Enabled := True;
    frmLoadJobsForm.btnCancel.Enabled := True;

    with dmMfgQuantities.qryMasterHistory do
    begin
      Edit;
      FieldValues['LogInDate'] := Now;
      FieldValues['LoggedInBy']:= gasBinder.UserID;

      if ((sNewReady = '') AND (sReady <> '')) then FieldValues['SiteReady'] := sReady;
      if (sNewReady <> '') then FieldValues['SiteReady'] := sNewReady;

      if ((sNewStart = '') AND (sStart <> '')) then FieldValues['MfgStart'] := sStart;
      if (sNewStart <> '') then FieldValues['MfgStart'] := sNewStart;

      if ((sNewDelivery = '') AND (sDelivery <> '')) then FieldValues['CommittedDelivery'] := sDelivery;
      if (sNewDelivery <> '') then FieldValues['CommittedDelivery'] := sNewDelivery;

      if ((sNewInstall = '') AND (sInstall <> '')) then FieldValues['PlannedInstall'] := sInstall;
      if (sNewInstall <> '') then FieldValues['PlannedInstall'] := sNewInstall;

      if (sServices <> '') then FieldValues['Services'] := sServices;

      if (sDeliveryStatus <> '') then FieldValues['DeliveryStatus'] := sDeliveryStatus;

      if ((sNewDeliveryStatus = '') AND (sDeliveryStatus <> '')) then FieldValues['DeliveryStatus'] := sDeliveryStatus;
      if (sNewDeliveryStatus <> '') then FieldValues['DeliveryStatus'] := sNewDeliveryStatus;
    end;
  end;
end;

end.

