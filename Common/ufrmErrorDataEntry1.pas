unit ufrmErrorDataEntry1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, dxSkinsCore,
  cxGraphics, StdCtrls, cxCurrencyEdit, cxMaskEdit, System.IOUtils,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLabel,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMemo, cxDBEdit, DB, DateUtils,
  cxCheckBox, cxDBLabel, JvExExtCtrls, JvExtComponent, JvPanel,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxHyperLinkEdit, cxCalendar,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPSContainerLnk, JvCaptionPanel, strUtils, dxPrnDlg, cxBlobEdit,
  cxLookAndFeelPainters, cxButtons, cxButtonEdit, ADODB, cxLookAndFeels,
  cxNavigator, dxDateRanges, System.UITypes, ShellAPI,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPSImgLnk, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses, JvLabel,
  JvDBControls;

type
  TfrmErrorDataEntry1 = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    pnlStages: TPanel;
    pnlJobInfo: TJvCaptionPanel;
    lblContractor: TcxLabel;
    lblJobnum: TcxLabel;
    lblSalesRep: TcxLabel;
    lblJobName: TcxLabel;
    lblJobLocation: TcxLabel;
    lblPart: TcxLabel;
    pnlStage1: TJvCaptionPanel;
    lblMainDept: TcxLabel;
    edMainDept: TcxDBLookupComboBox;
    lblMainItem: TcxLabel;
    edMainItem: TcxDBLookupComboBox;
    lblSpecificItem: TcxLabel;
    edSpecificItem: TcxDBLookupComboBox;
    lblDataEntryCompleteDate: TcxLabel;
    memComments: TcxDBMemo;
    memActionTake: TcxDBMemo;
    lblErrorComments: TcxLabel;
    lblActionTaken: TcxLabel;
    lblDataEntryCompleteBy: TcxLabel;
    edErrorEntryCompleteBy: TcxDBTextEdit;
    pnlStage2: TJvCaptionPanel;
    pnlSubDept: TPanel;
    lblSubDept: TcxLabel;
    edSubDept: TcxDBLookupComboBox;
    lblSubDeptAssignDate: TcxLabel;
    pnlStage3: TJvCaptionPanel;
    pnlSubDeptReview: TPanel;
    lblCauseIdentBy: TcxLabel;
    edSubDeptReviewCompleteBy: TcxDBTextEdit;
    lblCauseAssignDate: TcxLabel;
    edReviewCompleteDate: TcxDBDateEdit;
    memStory: TcxDBMemo;
    lblTheStory: TPanel;
    edSubDeptAssignedDate: TcxDBTextEdit;
    edErrorEntryCompleteDate: TcxDBDateEdit;
    edCabinetNum: TcxDBTextEdit;
    edRoomNum: TcxDBTextEdit;
    lblRoomNum: TcxLabel;
    lblCabinetNum: TcxLabel;
    lblTotalCost: TcxLabel;
    edTotalCost: TcxDBCurrencyEdit;
    lblVendorName: TcxLabel;
    pnlReviews: TPanel;
    pnlStage4: TJvCaptionPanel;
    pnlReviewComments: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvReviewItems: TcxGridDBTableView;
    gvReviewItemsID: TcxGridDBColumn;
    gvReviewItemsErrorID: TcxGridDBColumn;
    gvReviewItemsReviewDate: TcxGridDBColumn;
    gvReviewItemsReviewedBy: TcxGridDBColumn;
    gvReviewItemsReviewComments: TcxGridDBColumn;
    gvReviewItemsLastChangeDate: TcxGridDBColumn;
    gvReviewItemsLastChangeBy: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cbEmployeeName: TcxDBLookupComboBox;
    lblEmployeeName: TcxLabel;
    lblEmployeePosition: TcxLabel;
    lblTeamSuggestion: TcxLabel;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    memTeamSuggestion: TcxDBMemo;
    cbEmployeePosition: TcxDBLookupComboBox;
    cbVendorName: TcxDBLookupComboBox;
    pnlResponsibleDepts: TJvCaptionPanel;
    gbSDRSales: TGroupBox;
    ckCustomSales: TcxDBCheckBox;
    ckCustomSalesEng: TcxDBCheckBox;
    ckProductionSalesEng: TcxDBCheckBox;
    ckProductionSales: TcxDBCheckBox;
    gbSDRMfg: TGroupBox;
    ckDoorDepartment: TcxDBCheckBox;
    ckDoorSanding: TcxDBCheckBox;
    ckCustomDepartment: TcxDBCheckBox;
    ckPaintDepartment: TcxDBCheckBox;
    ckMolding: TcxDBCheckBox;
    ckMilling: TcxDBCheckBox;
    ckFaceframe: TcxDBCheckBox;
    ckSafety: TcxDBCheckBox;
    ckNailing: TcxDBCheckBox;
    ckLineSanding: TcxDBCheckBox;
    ckStainDepartment: TcxDBCheckBox;
    ckFinalAssembly: TcxDBCheckBox;
    gbSDROutsideServices: TGroupBox;
    ckDelivery: TcxDBCheckBox;
    ckInstall: TcxDBCheckBox;
    ckCSOffice: TcxDBCheckBox;
    ckWorkOrder: TcxDBCheckBox;
    pnlSecDeptsComplete: TPanel;
    lblSRDCompleteBy: TcxLabel;
    edSRDCompleteBy: TcxDBTextEdit;
    lblSRDCompleteDate: TcxLabel;
    edSRDCompleteDate: TcxDBDateEdit;
    ckManufacturingEngineering: TcxDBCheckBox;
    ckQA: TcxDBCheckBox;
    ckStorage: TcxDBCheckBox;
    ckVendor: TcxDBCheckBox;
    pnlLegend: TPanel;
    ckLegendGreen: TcxCheckBox;
    ckLegendYellow: TcxCheckBox;
    ckLegendRed: TcxCheckBox;
    lblLegend: TcxLabel;
    ckMaintenance: TcxDBCheckBox;
    ckQAStation1: TcxDBCheckBox;
    ckQAStation2: TcxDBCheckBox;
    ckQAStation3: TcxDBCheckBox;
    ckVendorCS: TcxDBCheckBox;
    ckSalesEng: TcxDBCheckBox;
    edUOM: TcxDBComboBox;
    edQty: TcxDBCurrencyEdit;
    lblQty: TcxLabel;
    pnlCloseRecord: TJvCaptionPanel;
    lblDateClosed: TcxLabel;
    edDateClosed: TcxDBDateEdit;
    lblClosedBy: TcxLabel;
    edClosedBy: TcxDBTextEdit;
    lblCloseReason: TcxLabel;
    memCloseReason: TcxDBMemo;
    lblSpecificError: TcxLabel;
    cbTaskName: TcxDBLookupComboBox;
    btnReassign: TButton;
    pnlReassign: TJvCaptionPanel;
    cxGrid2: TcxGrid;
    gvReassign: TcxGridDBTableView;
    gvReassignID: TcxGridDBColumn;
    gvReassignErrorID: TcxGridDBColumn;
    gvReassignRequestedBy: TcxGridDBColumn;
    gvReassignRequestedDate: TcxGridDBColumn;
    gvReassignReassignFrom: TcxGridDBColumn;
    gvReassignReassignTo: TcxGridDBColumn;
    gvReassignReason: TcxGridDBColumn;
    cxGrid2Level1: TcxGridLevel;
    ToolBar1: TToolBar;
    ToolButton3: TToolButton;
    btnPostReassign: TToolButton;
    btnCancelReassign: TToolButton;
    ToolButton4: TToolButton;
    btnUpdateMainDept: TToolButton;
    ToolButton1: TToolButton;
    cbPunchlist: TcxDBCheckBox;
    lblAwarenessCompleteBy: TcxLabel;
    edAwarenessAcceptedBy: TcxDBTextEdit;
    lblAwarenessCompleteDate: TcxLabel;
    edAwarenessCompleteDate: TcxDBDateEdit;
    lblMainError: TcxLabel;
    edMainError: TcxDBLookupComboBox;
    pnlStage5CL: TJvCaptionPanel;
    gvPolicyChangeLog: TcxGridDBTableView;
    cxGrid3Level1: TcxGridLevel;
    cxGrid3: TcxGrid;
    gvPolicyChangeLogErrorID: TcxGridDBColumn;
    gvPolicyChangeLogLoggedInDate: TcxGridDBColumn;
    gvPolicyChangeLogLoggedInBy: TcxGridDBColumn;
    gvPolicyChangeLogContact: TcxGridDBColumn;
    gvPolicyChangeLogMain_Dept: TcxGridDBColumn;
    gvPolicyChangeLogSub_Dept: TcxGridDBColumn;
    gvPolicyChangeLogPolicy_Title: TcxGridDBColumn;
    gvPolicyChangeLogPolicy_Desc: TcxGridDBColumn;
    gvPolicyChangeLogPolicy_Link: TcxGridDBColumn;
    gvPolicyChangeLogPolicyImp_Date: TcxGridDBColumn;
    gvPolicyChangeLogPolicyImp_By: TcxGridDBColumn;
    gvPolicyChangeLogPolicy_FollowUpDate: TcxGridDBColumn;
    gvPolicyChangeLogPolicyID: TcxGridDBColumn;
    cmdVerifyErrorDocuments: TADOCommand;
    spSendSQLEmail: TADOStoredProc;
    edSubDeptAssignedBy: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    Label1: TLabel;
    Label2: TLabel;
    cxDBLabel1: TcxDBLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cmdSplitError: TADOCommand;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    pnlToolBar: TPanel;
    tbButtons: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    Separator2: TToolButton;
    btnUploadDocuments: TToolButton;
    btnPrint: TToolButton;
    btnGoldenKey: TToolButton;
    btnDeleteRecord: TToolButton;
    btnCost: TToolButton;
    ToolButton5: TToolButton;
    btnSplit: TToolButton;
    ToolButton2: TToolButton;
    btnInputForm: TButton;
    edJobNum: TcxTextEdit;
    edPart: TcxDBComboBox;
    edSalesRep: TcxTextEdit;
    edContractor: TcxTextEdit;
    edJobname: TcxTextEdit;
    edJobLocation: TcxTextEdit;
    edtWONum: TcxTextEdit;
    edtErrorID: TcxTextEdit;
    GroupBox1: TGroupBox;
    lblJobPictures: TcxLabel;
    lblWorkorderDocs: TcxLabel;
    lblErrorDocs: TcxLabel;
    lblRFAlink: TcxLabel;
    hlErrorLink: TcxDBHyperLinkEdit;
    hlRFAlink: TcxDBHyperLinkEdit;
    btnNoWOLink: TcxButton;
    hlWorkorderLink: TcxDBHyperLinkEdit;
    hlJobPictures: TcxHyperLinkEdit;
    btnWorkOrders: TButton;
    qryJobWOCount: TADODataSet;
    qryErrorDepartments: TADODataSet;
    dsErrorDepartments: TDataSource;
    cbErrorEntry: TcxCheckBox;
    cbReview: TcxCheckBox;
    cbAwareness: TcxCheckBox;
    cxLabel4: TcxLabel;
    edOrderProcessPM: TcxTextEdit;
    qryPlanRooms: TADODataSet;
    dsPlanRooms: TDataSource;
    edRoomName: TcxDBTextEdit;
    spUpdateErrorDocLink: TADOStoredProc;
    qryNotifyEmails: TADODataSet;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure EditValueChanged(Sender: TObject);
    procedure edSpecificItemPropertiesInitPopup(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnUploadDocumentsClick(Sender: TObject);
    procedure edRptdBySubDeptPropertiesInitPopup(Sender: TObject);
    procedure edSubDeptPropertiesInitPopup(Sender: TObject);
    procedure edCauseOfErrorPropertiesInitPopup(Sender: TObject);
    procedure edSpecificErrorPropertiesInitPopup(Sender: TObject);
    procedure edMainErrorPropertiesInitPopup(Sender: TObject);
    procedure hlErrorLinkPropertiesStartClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure gvReviewItemsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edErrorEntryCompleteDate1Exit(Sender: TObject);
    procedure edReviewCompleteDateExit(Sender: TObject);
    procedure edAwarenessCompleteDateExit(Sender: TObject);
    procedure edReviewCompleteDateEditing(Sender: TObject;
      var CanEdit: Boolean);
    procedure StageOneIsLocked(Sender: TObject; var CanEdit: Boolean);
    procedure StageTwoIsLocked(Sender: TObject; var CanEdit: Boolean);
    procedure StageThreeIsLocked(Sender: TObject; var CanEdit: Boolean);
    procedure NoEditsAtAll(Sender: TObject; var CanEdit: Boolean);
    procedure edAwarnessCompleteDatePropertiesChange(Sender: TObject);
    procedure cbEmployeeNamePropertiesInitPopup(Sender: TObject);
    procedure edPartEditing(Sender: TObject; var CanEdit: Boolean);
    procedure edPartPropertiesCloseUp(Sender: TObject);
    procedure hlGreenFolderPropertiesStartClick(Sender: TObject);
    procedure edAwarenessCompleteDateEditing(Sender: TObject;
      var CanEdit: Boolean);
    procedure StageFourIsLocked(Sender: TObject; var CanEdit: Boolean);
    procedure pnlResponsibleDeptsButtonClick(Sender: TObject;
      Button: TJvCapBtnStyle);
    procedure pnlResponsibleDeptsResize(Sender: TObject);
    procedure SecResponsibleDeptsIsLocked(Sender: TObject;
      var CanEdit: Boolean);
    procedure edResponsibleDeptsCompleteClick(Sender: TObject);
    procedure ckCustomSalesClick(Sender: TObject);
    procedure edResponsibleDeptsCompletePropertiesInitPopup(Sender: TObject);
    procedure btnCloseRecordClick(Sender: TObject);
    procedure pnlCloseRecordButtonClick(Sender: TObject;
      Button: TJvCapBtnStyle);
    procedure btnDeleteRecordClick(Sender: TObject);
    procedure btnNoWOLinkClick(Sender: TObject);
    procedure cbDepartmentPropertiesEditValueChanged(Sender: TObject);
    procedure cbTaskNameEnter(Sender: TObject);
    procedure btnReassignClick(Sender: TObject);
    procedure gvReassignKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvReassignCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvReassignColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvReassignEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvReassignEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnPostReassignClick(Sender: TObject);
    procedure btnCancelReassignClick(Sender: TObject);
    procedure btnUpdateMainDeptClick(Sender: TObject);
    procedure edReassignMainDeptPropertiesEditValueChanged(Sender: TObject);
    procedure btnCostClick(Sender: TObject);
    procedure cbTaskEnter(Sender: TObject);
    procedure gvPolicyChangeLogMain_DeptPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvPolicyChangeLogSub_DeptPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvPolicyChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvPolicyChangeLogCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure gvPolicyChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvPolicyChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvPolicyChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvPolicyChangeLogPolicy_LinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure edSpecificErrorPropertiesPopup(Sender: TObject);
    procedure edPartEnter(Sender: TObject);
    procedure cbErrorEntryClick(Sender: TObject);
    procedure cbReviewClick(Sender: TObject);
    procedure cbAwarenessClick(Sender: TObject);
    procedure btnSplitClick(Sender: TObject);
    procedure btnGoldenKeyClick(Sender: TObject);
    procedure btnInputFormClick(Sender: TObject);
    procedure edPartExit(Sender: TObject);
    procedure hlRFAlinkEnter(Sender: TObject);
    procedure lblErrorDocsMouseEnter(Sender: TObject);
    procedure lblRFAlinkMouseEnter(Sender: TObject);
    procedure lblWorkorderDocsMouseEnter(Sender: TObject);
    procedure hlJobPicturesPropertiesStartClick(Sender: TObject);
    procedure cbEmployeeNamePropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure btnWorkOrdersClick(Sender: TObject);
    procedure edSubDeptEditing(Sender: TObject; var CanEdit: Boolean);

  private
    { Private declarations }
    sCaption, sPartNum: String;
    sOldCauseID: String;
    bCostPanelShown, bLoadingData: Boolean;
    sSubDept, sRptDept: String;
    procedure OpenLookupResources;
    procedure LoadJobInfo;
    procedure LoadJobInfo2;
    function GetJobPicturesHyperlinkPrefix(sJobnum: String): String;
    procedure LockDownPanels;
    procedure UnLockPanels;
    procedure UnLockEditObjects;
    procedure LockEditObjects;
    function VarNullToString(varValue: Variant):String;
    procedure SendEmail;
    procedure GetTasks;
    function GetErrorLink(const aPath, aErrorID: String): String;
    procedure UpdateErrorLink(const aPath, aErrorID: String);
    procedure SendEmailNotification;
  public
    { Public declarations }
    bDataChanged, bReassign, bAdmin: Boolean;
    sJobnum, sPart, sContractor, sSalesRep, sJobName, sJobLocation, sJobID: String;
    sWONum, sWODate, sWORegion: Variant;
    sCaller, sDataEntryMode, sErrorID, spcJobDataID, sPreviousCost, sStage, sPrePaid: String;
    sAllowEKey, sMDept, sSDept, sPolicyID, sFilePath, sJobNumFull,sAllowReassign : String;
    sOrderProcessPM: String;
    procedure SendSQLEmail(sRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
  end;

var
  frmErrorDataEntry1: TfrmErrorDataEntry1;

implementation

uses
  udmErrors, ufrmUploadDocs, ugasBinder, pctUserClass,
  uVersioning, udmGasBinder, ufrmJobErrorsList,
  ufrmDocumentViewer, uAssocExec, ufrmCosting, ufrmStories, ufrmProductLines,
  ufrmLinkCEtoWO;

{$R *.dfm}


procedure TfrmErrorDataEntry1.FormCreate(Sender: TObject);
begin
  FormRev := '3.6s';
  inherited;
end;

procedure TfrmErrorDataEntry1.FormShow(Sender: TObject);
var
  bAllow, bReassign : Boolean;
begin
  inherited;
  bAllow := False;
  bReassign := False;
  bLoadingData := True;

  OpenLookupResources;

  bCostPanelShown := False;
  pnlCloseRecord.SendToBack;
  pnlCloseRecord.Visible := False;
  btnDeleteRecord.Visible := False;
  pnlReassign.Visible := False;
  pnlReassign.Left := 0;
  pnlReassign.Top := 0;
  pnlStage1.BringToFront;
  btnGoldenKey.Visible := True;

  if sCaller <> 'SCORECARD' then
  begin
    sPartNum := self.sPart;
  end;

  if sDataEntryMode = 'INSERT' then
  begin
    sCaption     := 'Data Entry (New Ticket)';
    Self.Caption := sCaption;
    // resize the form
    Self.WindowState  := wsNormal;
    pnlStage3.Visible := False;
    pnlStage4.Visible := False;
    pnlReviewComments.Align := alNone;

    with dmErrors.qryErrorDataEntry do
    begin
      sql.Clear;
      Sql.Add('SELECT * ');
      Sql.Add('FROM CompanyErrors ');
      Sql.Add('where ErrorID = ''0''');
      Open;
      Insert;
      sOldCauseID := '';
    end;

    with dmErrors do
    begin
      // basic data
      qryErrorDataEntry.FieldValues['Jobnum']        := sJobnum;
      qryErrorDataEntry.FieldValues['Part']          := sPart;
      qryErrorDataEntry.FieldValues['PCJobDataID']   := sPCJobDataID;
      qryErrordataEntry.FieldValues['LoginDate']     := Now;
      qryErrordataEntry.FieldValues['LoginBy']       := gasBinder.UserID;
      qryErrordataEntry.FieldValues['ErrorCost']     := '0.00';

      // if called from Customer Service (workorder)
      if (UpperCase(sCaller) = 'GBWORKORDERGRID.FRMWODATAENTRY') then
      begin
        qryErrordataEntry.FieldValues['WoNum']         := VarNullToString(Self.sWONum);
        qryErrordataEntry.FieldValues['woRegion']      := VarNullToString(Self.sWORegion);
        qryErrordataEntry.FieldValues['RptdByDept']    := '3'; // outside services
        qryErrordataEntry.FieldValues['RptdBySubDept'] := '24'; // cust svc office
        qryErrordataEntry.FieldValues['ErrorDocLink']  := GetErrorLink(GetJobPicturesHyperlinkPrefix(sJobnum), sErrorID);
        edPart.Properties.Items.Clear;
        edPart.Properties.Items.Add(sPart);
//        TbButtons.SetFocus;
//        Self.Height := 553;
//        Self.Width  := 636;
        Self.Height := 60 +
          pnlToolBar.Height + pnlJobINfo.Height + pnlStage1.Height + pnlStage2.Height;
        Self.Width := 10 + pnlJobInfo.Width;
      end

      // if called from Process Improvement let user select part number
      else
      begin
        // load up part combo list
        with dmErrors.qryGetPart do
        begin
          Close;
          sql.Clear;
          sql.Add(
            'SELECT Jobnum '+
            '  ,Part '+
            '  ,Contractor '+
            '  ,Sales_Initial '+
            '  ,Job_Name '+
            '  ,Job_Location '+
            '  ,pd_PCTPM '+
            'FROM PCJobData '+
            'WHERE JobNum = ''' + sJobnum+'''');
          Open;
          First;
          while NOT dmErrors.qryGetPart.EOF do
          begin
            edPart.Properties.Items.Add(FieldValues['Part']);
            Next;
          end;
        end;
        edPart.Style.Color := clWhite;
//        edPart.SetFocus;
        edPart.Properties.ReadOnly := False;
        qryErrordataEntry.FieldValues['LoginDate'] := Now;
//        Self.Height := 532;
//        Self.Width  := 636;
        Self.Height := 60 +
          pnlToolBar.Height + pnlJobINfo.Height + pnlStage1.Height + pnlStage2.Height;
        Self.Width := 10 + pnlJobInfo.Width;
      end;
    end;
    dmErrors.qryErrorReviews.Close;  // not visible in insert
    btnUploadDocuments.Enabled := False;  // disable upload when inserting
  end  // end insert record

  // edit existing record
  else
  begin
    sCaption := 'Data Entry (Ticket #' + sErrorID + ')';
    Self.Caption := sCaption;
    edPart.Style.Color   := clBtnFace;
    edPart.Enabled := False;

    // open dataset
    with dmErrors.qryErrorDataEntry do
    begin
      UpdateErrorLink(GetJobPicturesHyperlinkPrefix(sJobnum), sErrorID);
      sql.Clear;
      Sql.Add('SELECT * ');
      Sql.Add('FROM CompanyErrors');
      Sql.Add('where ErrorID = ' + sErrorID);
      Open;
      // if necessary, clear out CauseOfError field
      if NOT VarIsNull(FieldValues['CauseOfError']) then
        sOldCauseID := FieldValues['CauseOfError']
      else
        sOldCauseID := '';

      dmErrors.qryErrorDataEntry.Edit;
    end;

    pctSecureStatusBar.Panels[1].Text := 'Editing Ticket #' + sErrorID;
    pctSecureStatusBar.Refresh;
    btnUploadDocuments.Enabled := True;

    with dmErrors.qryErrorReviews do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from ErrorReviews where ErrorID=' + sErrorID);
      sql.Add('Order By ReviewDate DESC');
      Open;
    end;

    with dmErrors.qryDept do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from DesEngDepartments');
      Open;
    end;

    GetTasks;
//    with dmErrors.qryTask do begin
//      Close;
//      sql.Clear;
//      sql.Add('SELECT * FROM DesEngTasks');
//      Open;
//    end;

    with dmErrors.qryReassign do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM CompanyErrorsReassign WHERE ErrorID=' + sErrorID);
      sql.Add('ORDER BY RequestedDate DESC');
      Open;
    end;

    LoadJobInfo;
//    tbButtons.SetFocus;
  end; // end edit record

  edJobnum.Text := Self.sJobnum;
  edtErrorID.Text := sErrorID;
  edtWONum.Text := sWONum;

  if sCaller <> 'GMERRORREPORTING' then edPart.Text := Self.sPart;

  edContractor.Text  := Self.sContractor;
  edSalesRep.Text    := Self.sSalesRep;
  edJobName.Text     := Self.sJobName;
  edJobLocation.Text := Self.sJobLocation;
  edOrderProcessPM.Text := Self.sOrderProcessPM;

  if UpperCase(sCaller) <> 'GMERRORREPORTING' then
    if hlWorkorderLink.Text <> '' then
       hlWorkorderLink.Width := 225;

  // set stage captions colors
  with dmErrors.qryErrorDataEntry do
  begin
    if VarIsNull(FieldValues['ErrorEntryCompleteDate']) OR (DateTimeToStr(FieldValues['ErrorEntryCompleteDate']) = '') then
      pnlStage1.CaptionColor := clRed;
    if VarIsNull(FieldValues['SubDeptCompleteDate']) OR (DateTimeToStr(FieldValues['SubDeptCompleteDate']) = '') then
      pnlStage2.CaptionColor := clRed;
    if VarIsNull(FieldValues['ReviewCompleteDate']) OR (DateTimeToStr(FieldValues['ReviewCompleteDate']) = '') then
      pnlStage3.CaptionColor := clRed;
    if VarIsNull(FieldValues['SolutionsAcceptedDate']) OR (DateTimeToStr(FieldValues['SolutionsAcceptedDate']) = '') then
      pnlStage4.CaptionColor := clRed;
  end;

  LockDownPanels;
  Screen.Cursor     := crDefault;  // set to hourglass in calling app.
  bDataChanged      := False;

  btnPost.Enabled   := sDataEntryMode = 'INSERT';
  btnCancel.Enabled := sDataEntryMode = 'INSERT';

  //set static panel positions
  pnlCloseRecord.Left        := 162;
  pnlCloseRecord.Top         := 59;
  pnlResponsibleDepts.Left   := 4;
  pnlResponsibleDepts.Top    := 186;

//  // set focus to next 1st available edit object
//  if pnlStage1.Locked = False then tbButtons.SetFocus
//  else
//  if pnlStage2.Locked = False then edSubDept.SetFocus
//  else
//  if pnlStage3.Locked = False then memStory.SetFocus
//  else
//  if pnlStage4.Locked = False then memTeamSuggestion.SetFocus
//  else
//    edJobnum.SetFocus; // default no edit.

  //set to readonly if coming from Common Causes Grid
  if sCaller = 'COMMONCAUSES' then
  begin
    pnlStage1.Enabled := False;
    pnlStage2.Enabled := False;
    pnlStage3.Enabled := False;
    pnlStage4.Enabled := False;
    pnlReviewComments.Enabled := False;
    Caption := 'Data Entry (Ticket #' + sErrorID + ') - VIEW ONLY';
  end;

  with dmErrors.qryAllowErrorKey do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Users ');
    Sql.Add('WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllowEKey := VarNullToString(FieldValues['AllowErrorKey']);
    sAllowReassign := VarNullToString(FieldValues['ReassignErrors']);
    if sAllowEKey = 'True' then bAllow := True;
    //if sAllowReassign = 'True' then
    bReassign := True;
  end;

  if bReassign then
  begin
    btnUpdateMainDept.Visible := True;
    ToolButton1.Visible := True;
  end
  else
  begin
    btnUpdateMainDept.Visible := False;
    ToolButton1.Visible := False;
  end;

  if bAllow then btnGoldenKey.Enabled := True else btnGoldenKey.Enabled := False;

  // Get (Stage 5) Documentation Info:
    with dmErrors.qryPolicy do
    begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * ');
      Sql.Add('FROM ChangeLog_Policy ');
      Sql.Add('WHERE ErrorID LIKE '''+sErrorID+''' ');
      Open;
      First;
    while not Eof do
    begin
      sPolicyID := VarNullToString(FieldValues['PolicyID']);

      sFilePath := 'P:\Process Improvement\Docs\' +sPolicyID+'.pdf';
      if FileExists(sFilePath) then
      begin
        sFilePath := 'P:\Process Improvement\Docs\' + sPolicyID+ '.pdf';
        with dmErrors.ADOCommand1 do begin
          CommandText := 'UPDATE ChangeLog_Policy SET Policy_Link = '''+sFilePath+''' WHERE (ErrorID LIKE '''+sErrorID+''') ';
          Execute;
        end;
      end;
      Next;
    end;
  end;

  dmErrors.qryPolicy.Close;
  dmErrors.qryPolicy.Open;

    //Open Lookup DataSets
  dmErrors.qryMDept.Open;
  dmErrors.qrySDept.Open;

  hlJobPictures.Text := GetJobPicturesHyperlinkPrefix(sJobnum);// set the job pictures hyperlink properties
  hlErrorLink.Hint := dmErrors.qryErrorJobList.FieldByName('ErrorDocLink').AsString;
  hlWorkorderLink.Hint := dmErrors.qryErrorJobList.FieldByName('WorkorderDocLink').AsString;
  hlRFAlink.Hint := dmErrors.qryErrorJobList.FieldByName('woLinktoRFA').AsString;

  qryJobWOCount.Close;
  qryJobWOCount.Parameters.ParamByName('JobID').Value := spcJobDataID;
  qryJobWoCount.Open;
  btnWorkOrders.Caption :='View WO''s (0)';
  if qryJobWoCount.RecordCount = 1 then
    btnWorkOrders.Caption :='View WO''s ('+qryJobWoCount.FieldByName('WOCount').AsString+')';
  qryJobWoCount.Close;

//  qryPlanRooms.Close;
//  qryPlanRooms.Parameters.ParamByName('ErrorID').Value := sErrorID;
//  qryPlanRooms.Open;

  bLoadingData := False;

  tbButtons.SetFocus;
end;


// lockdown panels
procedure TfrmErrorDataEntry1.LockDownPanels;
begin
  pnlStage1.Locked := False;
  pnlStage2.Locked := False;
  pnlStage3.Locked := False;
  pnlResponsibleDepts.Locked := False;

//  if edErrorEntryCompleteDate.Text <> '' then pnlStage1.Locked := True;
//  if edReviewCompleteDate.Text <> '' then pnlStage2.Locked := True;
//  if edAwarenessCompleteDate.Text <> '' then pnlStage3.Locked := True;

  LockEditObjects;

  cbErrorEntry.Checked := not(dmErrors.qryErrorDataEntry.FieldByName('ErrorEntryCompleteDate').IsNull);
//  cbErrorEntry.Enabled := dmErrors.qryErrorDataEntry.FieldByName('ErrorEntryCompleteDate').IsNull;

  cbReview.Checked := not(dmErrors.qryErrorDataEntry.FieldByName('ReviewCompleteDate').IsNull);
//  cbReview.Enabled := dmErrors.qryErrorDataEntry.FieldByName('ReviewCompleteDate').IsNull;

  cbAwareness.Checked := not(dmErrors.qryErrorDataEntry.FieldByName('AwarnessCompleteDate').IsNull);
//  cbAwareness.Enabled := dmErrors.qryErrorDataEntry.FieldByName('AwarnessCompleteDate').IsNull;

  pnlStage1.Locked := cbErrorEntry.Checked;
  pnlStage2.Locked := not(dmErrors.qryErrorDataEntry.FieldByName('SubDeptCompleteDate').IsNull);
  pnlStage3.Locked := cbReview.Checked;
  pnlStage4.Locked := cbAwareness.Checked;
end;

function TfrmErrorDataEntry1.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

// unlock panels
procedure TfrmErrorDataEntry1.UnLockPanels;
begin
  if edSubDept.Text = '' then
  begin
    pnlStage1.Locked := False;
  end;
  if edReviewCompleteDate.Text = '' then pnlStage2.Locked := False;
  if edAwarenessCompleteDate.Text = '' then pnlStage3.Locked := False;
  pnlJobInfo.Locked := False;
  UnLockEditObjects;
end;

procedure TfrmErrorDataEntry1.UpdateErrorLink(const aPath, aErrorID: String);
var
  sPath: String;
begin
  sPath := aPath+'\Company Errors\'+aErrorID+'\';
  spUpdateErrorDocLink.Parameters.ParamByName('@ERRORID').Value := aErrorID;
  spUpdateErrorDocLink.Parameters.ParamByName('@SOURCEPATH').Value := sPath;
  spUpdateErrorDocLink.ExecProc;
end;

function TfrmErrorDataEntry1.GetErrorLink(const aPath, aErrorID: String): String;
var
  sPath: String;
begin
  Result := '';
  sPath := aPath+'\Company Errors\'+aErrorID+'\';
  var HasFiles := Length(TDirectory.GetFiles(sPath)) > 0;
  if HasFiles then Result := sPath
end;

// unlock all lockable edit objects
procedure TfrmErrorDataEntry1.UnLockEditObjects;
var
  i: Integer;
begin
  // show stage 1 edits in white
  for I := 0 to pnlStage1.ControlCount - 1 do
    if pnlStage1.Controls[i] is TcxCustomTextEdit then
      TcxCustomTextEdit(pnlStage1.Controls[i]).Style.Color := clWhite;

  edErrorEntryCompleteBy.Style.Color := clBtnFace;

  // show stage 2 edits in white
  edSubDept.Style.Color := clWhite;

  // show stage 3 edits in white
  for I := 0 to pnlStage3.ControlCount - 1 do
    if pnlStage3.Controls[i] is TcxCustomTextEdit then
      TcxCustomTextEdit(pnlStage3.Controls[i]).Style.Color := clWhite;
  edSubDeptReviewCompleteBy.Style.Color := clBtnFace;

  // show stage 4 edits in white
  for I := 0 to pnlStage4.ControlCount - 1 do
    if pnlStage4.Controls[i] is TcxCustomTextEdit then
      TcxCustomTextEdit(pnlStage4.Controls[i]).Style.Color := clWhite;
  edAwarenessAcceptedBy.Style.Color := clBtnFace;

  // unlock pnlResponsibleDepts
  edSRDCompleteDate.Style.Color := clWhite;

  edPart.Properties.ReadOnly := False;
  edPart.Style.Color := clWhite;
  edPart.Enabled := True;

  edMainDept.Style.Color := clBtnFace;
end;


// lock all lockable edit objects
procedure TfrmErrorDataEntry1.LockEditObjects;
var
  i:integer;
begin
  if (UpperCase(sCaller) <> 'GMERRORREPORTING') then
  begin
    edTotalCost.Style.Color := clBtnFace;
    edTotalCost.StyleFocused.Color := clBtnFace;
    edTotalCost.StyleHot.Color := clBtnFace;
  end;

  if (pctUser.UserID = 'Mitchell') then
  begin
    btnUpdateMainDept.Visible := True;
    ToolButton1.Visible := True;
  end;

  // lock stage 1 edits
  if pnlStage1.Locked = True then
  begin
    for I := 0 to pnlStage1.ControlCount - 1 do
      if pnlStage1.Controls[i] is TcxCustomTextEdit then
        TcxCustomTextEdit(pnlStage1.Controls[i]).Style.Color := clBtnFace;
  end;

  // lock stage 2 edits
  if pnlStage2.Locked = True then edSubDept.Style.Color := clBtnFace;

  // lock stage 3 edits
  if pnlStage3.Locked = True then
    for I := 0 to pnlStage3.ControlCount - 1 do
      if pnlStage3.Controls[i] is TcxCustomTextEdit then
        TcxCustomTextEdit(pnlStage3.Controls[i]).Style.Color := clBtnFace;

  // lock pnlResponsibleDepts
  edSRDCompleteDate.Style.Color := clBtnFace;
  edPart.Enabled := False;
end;


function TfrmErrorDataEntry1.GetJobPicturesHyperlinkPrefix(sJobnum: String): String;
var
  stTopFolder: String;
  intJobnum: Integer;
begin
  // validate
  if (sJobnum = '') AND (edJobnum.Text = '') then
  begin
    Result := '';
    Abort;
  end;
  // get jobnum if entered by user
  if (sJobnum = '') AND (edJobnum.Text <> '') then sJobnum := edJobnum.Text;
  // breakout part
  if Pos('-', sJobNum) = 0 then intJobNum:= StrToInt(sJobNum)
  else
    intJobNum:= StrToInt(LeftStr(sJobNum, (Pos('-', sJobNum)-1)));
  // locate the array to use.
  stTopFolder := dmErrors.sServerArray_A;
  stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
  stTopFolder := stTopFolder + '\' + InttoStr(intJobnum);
  // if destination folder does not exist in old array, then reset to new array
  if not DirectoryExists(stTopFolder) then
  begin
    stTopFolder := dmErrors.sServerArray_B;
    stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
    stTopFolder := stTopFolder + '\' + InttoStr(intJobnum);
    if DirectoryExists(stTopFolder) then
      Result := stTopFolder
    else
    begin
      Result := '';
    end;
  end
  else
    Result := stTopFolder;
end;

procedure TfrmErrorDataEntry1.GetTasks;
var
  sDepartment, sSubDepartment : String;
begin
  inherited;
  sDepartment     := edMainDept.Text;
  sSubDepartment  := edSubDept.Text;

  {$region 'Manufacturing Tasks'}
  if sDepartment = 'Manufacturing' then
  begin
    with dmErrors.qryTask do
    begin
      Close;
      sql.Clear;
//      sql.Add('Select DISTINCT(Task_Group) AS TaskName from Manuf_Reference_Labor where Department = ''' + sSubDepartment + ''' ORDER BY TaskName' );
      sql.Add('SELECT ProcessStep AS TaskName FROM ErrorsProcessSteps WHERE SubDept = ''' + sSubDepartment + ''' ORDER BY ProcessStep' );

      Open;
      First;
      while not Eof do
      begin
        cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
        Next;
      end;    // while
    end;
  end;
  {$endregion}

  {$region 'Custom Sales Tasks}
  if sDepartment = 'Custom Sales' then
  begin
    with dmErrors.qryTask do
    begin
      Close;
      sql.Clear;
      sql.Add('Select DISTINCT(Name) AS TaskName from DesEngTasks where Dept = ''' + sSubDepartment + ''' ORDER BY TaskName' );
      Open;
      First;
      while not Eof do
      begin
        cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
        Next;
      end;    // while
    end;
  end;
  {$endregion}

  {$region 'Outside Services Tasks}
  if sDepartment = 'Outside Services' then
  begin
      with dmErrors.qryTask do
      begin
        Close;
        sql.Clear;
        sql.Add('Select DISTINCT(Task) AS TaskName from OSTasks where Department = ''' + sSubDepartment + ''' ORDER BY TaskName' );
        Open;
        First;
        while not Eof do begin
          cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
          Next;
        end;    // while
     end;
  end;
  {$endregion}

  {$region 'Sales / Giveway'}
  if edSubDept.Text = 'Giveaway' then
  begin
      cbTaskName.Properties.Items.Clear;
      with dmErrors.qryTask do
      begin
        Close;
        sql.Clear;
        sql.Add('Select ProcessStep as TaskName from ErrorsProcessSteps where SubDept = ''Giveaway'' ' );
        Open;
        First;
        while not Eof do
        begin
          cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
          Next;
        end;    // while
     end;
  end;
  {$endregion}

  {$region 'Production Sales'}
  if sDepartment = 'Production Sales' then
  begin
    with dmErrors.qryTask do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT D.ID,D.Department,T.Description As TaskName ');
      sql.Add('FROM TimeDepartments D ');
      sql.Add(' INNER JOIN TimeTasks T ON T.DepartmentID = D.ID WHERE Department = ''' + sSubDepartment + ''' ORDER BY TaskName' );
      Open;
      if RecordCount > 0 then
      begin
        First;
        while not Eof do
        begin
          cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
          Next;
        end;    // while
      end
      else
      begin
        Close;
        sql.Clear;
        sql.Add('Select DISTINCT(Name) AS TaskName from DesEngTasks where Dept = ''' + sSubDepartment + ''' ORDER BY TaskName' );
        Open;
        First;
        while not Eof do
        begin
          cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
          Next;
        end;
      end;
    end;
  end;
  {$endregion}
end;

// do not allow review grid edits
procedure TfrmErrorDataEntry1.gvPolicyChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmErrorDataEntry1.gvPolicyChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmErrorDataEntry1.gvPolicyChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if (gvPolicyChangeLog.Controller.FocusedRowIndex = -1) then
  begin
   if ((AItem <> gvPolicyChangeLogPolicyID) AND
        (AItem <> gvPolicyChangeLogErrorID) AND
         (AItem <> gvPolicyChangeLogLoggedInDate) AND
          (AItem <> gvPolicyChangeLogLoggedInBy) AND
            (AItem <> gvPolicyChangeLogPolicy_Link)) then AAllow := True else AAllow := False;
  end;

  if (gvPolicyChangeLog.Controller.FocusedRowIndex > -1) then
  begin
    if ((AItem = gvPolicyChangeLogPolicy_FollowUpDate) OR
         (AItem = gvPolicyChangeLogPolicy_Link)) then AAllow := True else AAllow := False;
  end;

  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  AAllow := True;
end;

procedure TfrmErrorDataEntry1.gvPolicyChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_Down) or (key = VK_Up) then
    Abort;
end;

procedure TfrmErrorDataEntry1.gvPolicyChangeLogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvPolicyChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmErrorDataEntry1.gvPolicyChangeLogMain_DeptPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sMDept := DisplayValue;
end;

procedure TfrmErrorDataEntry1.gvPolicyChangeLogPolicy_LinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFileName(AText);
end;

procedure TfrmErrorDataEntry1.gvPolicyChangeLogSub_DeptPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sSDept := DisplayValue;
  with dmErrors.qrySDept do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM ErrorSubDepartments ');
    Sql.Add('WHERE Description = '''+sSDept+''' ');
    Open;
  end;
end;

procedure TfrmErrorDataEntry1.gvReassignCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmErrorDataEntry1.gvReassignColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmErrorDataEntry1.gvReassignEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if btnUpdateMainDept.Down then
  begin
    if (AItem = gvReassignRequestedBy) and
       (AItem = gvReassignRequestedDate) then
      AAllow := False
    else
      AAllow := True;
  end
  else
  begin
    if (gvReassign.Controller.FocusedRowIndex = -1) AND
        (AItem <> gvReassignRequestedBy) AND
         (AItem <> gvReassignRequestedDate) then
      AAllow := True
    else
      AAllow := False;
  end;
end;

procedure TfrmErrorDataEntry1.gvReassignEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmErrorDataEntry1.gvReassignKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if gvReassign.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmErrorDataEntry1.gvReviewItemsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (gvReviewItems.Controller.SelectedRecordCount = 0) AND
     (gvReviewItems.Controller.FocusedColumn = gvReviewItemsReviewComments) then
  begin
    AAllow := True;
    gvReviewItems.OptionsView.DataRowHeight := 75;
  end;
end;


// close form gracefully
procedure TfrmErrorDataEntry1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;

//  if bDataChanged then begin
  if btnPost.Enabled = True then begin
    if (MessageDlg('Your data has changed. Would you like to '+#13+#10+
       'save before leaving the data entry session?',
       mtConfirmation, [mbYes, mbNo], 0) in [mrYes]) then
         btnPostClick(Self);
  end;

  if dmErrors.qryErrorDataEntry.State <> dsBrowse then
    dmErrors.qryErrorDataEntry.Cancel;

  with dmErrors do
  begin
    qryRptBySubDept.SQL.clear;
    qryRptBySubDept.SQL.Add('Select * from ErrorSubDepartments');
    qryRptBySubDept.Open;
  end;

  Action := caFree;
end;

procedure TfrmErrorDataEntry1.hlErrorLinkPropertiesStartClick(Sender: TObject);
var
  frmDocumentViewer: TfrmDocumentViewer;
begin
  if hlErrorLink.Text = '' then Abort;
  frmDocumentViewer:= TfrmDocumentViewer.Create(Self);
  try
    frmDocumentViewer.DefaultFolder := hlErrorLink.DataBinding.DataSource.DataSet.FieldValues['ErrorDocLink'];
    frmDocumentViewer.ShowModal;
  finally
    frmDocumentViewer.Release;
  end;
end;

// show green folder doc's
procedure TfrmErrorDataEntry1.hlGreenFolderPropertiesStartClick(
  Sender: TObject);
var
  AE: TAssocExec;
begin
  inherited;
  AE := TAssocExec.Create(Self);
  if FileExists(TcxDBHyperLinkEdit(Sender).Text) then
  begin
    AE.Filename := TcxDBHyperLinkEdit(Sender).Text; //DataController.dataset.FieldValues['WorkorderDocLink'];
    AE.Execute;
  end
  else
    MessageDlg('The referenced file does not exist ', mtError, [mbOK], 0);
end;

procedure TfrmErrorDataEntry1.hlJobPicturesPropertiesStartClick(
  Sender: TObject);
var
  frmDocumentViewer: TfrmDocumentViewer;
begin
  inherited;
  if hlJobPictures.Text = '' then  // have to have a value !!
    Abort;

  frmDocumentViewer:= TfrmDocumentViewer.Create(Self);
  try
    frmDocumentViewer.JobNum := StrToIntDef(Self.sJobnum,0);
    frmDocumentViewer.DefaultFolder := hlJobPictures.Text;
    frmDocumentViewer.ShowModal;
  finally
    frmDocumentViewer.Release;
  end;

//  frmDocViewer := TfrmDocViewer.Create(Self);
//  with frmDocViewer do
//  begin
//    sSender := 'frmErrorDataEntry1';
//    sJobnum := Self.sJobnum;
//    sFolderToView := hlJobPictures.Text;
//    Show;
//  end;
end;

// show error pictures
procedure TfrmErrorDataEntry1.hlRFAlinkEnter(Sender: TObject);
begin
  inherited;
  hlRFALink.Hint := hlRFALink.Text;
end;

procedure TfrmErrorDataEntry1.lblErrorDocsMouseEnter(Sender: TObject);
begin
  inherited;
  pctSecureStatusBar.Panels[1].Text := hlErrorLink.Text;
end;

procedure TfrmErrorDataEntry1.lblRFAlinkMouseEnter(Sender: TObject);
begin
  inherited;
  pctSecureStatusBar.Panels[1].Text := hlRFAlink.Text;
end;

procedure TfrmErrorDataEntry1.lblWorkorderDocsMouseEnter(Sender: TObject);
begin
  inherited;
  pctSecureStatusBar.Panels[1].Text := hlWorkorderLink.Text;
end;

procedure TfrmErrorDataEntry1.NoEditsAtAll(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

// cancel edits
procedure TfrmErrorDataEntry1.btnCancelClick(Sender: TObject);
begin
  inherited;

  bDataChanged := False;
  // cancel edits and re-enter edit mode (all inserts already done.)
  with dmErrors do
  begin
    qryErrorDataEntry.Cancel;
    qryErrorDataEntry.Edit;
    qryErrorReviews.Cancel;          // error reviews
    qrySecResponsibleDepts.Cancel;  // secondary responsible depts
    qryErrorCosting.Cancel;        // error costing worksheet
    qryPolicy.Cancel;
  end;
  gvReviewItems.OptionsView.DataRowHeight := 0;
  LockDownPanels;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmErrorDataEntry1.pnlCloseRecordButtonClick(Sender: TObject;
  Button: TJvCapBtnStyle);
begin
  inherited;
  if Button = capClose then
  begin
    // validate that a reason for close/delete was entered.
    if (edDateClosed.Text <> '') AND (memCloseReason.Text = '') then
    begin
      MessageDlg('You must enter a reason '+#13+#10+'before saving this record', mtInformation, [mbOK], 0);
//    memCloseReason.SetFocus;
      Abort;
    end;
    // if closing record...
    pnlCloseRecord.Visible := False;
    pnlCloseRecord.SendToBack;
  end;
end;


// bring up the close panel for record closing.
procedure TfrmErrorDataEntry1.btnCancelReassignClick(Sender: TObject);
begin
  inherited;
  dmErrors.qryReassign.Cancel;
  pnlReassign.Visible := False;
end;

procedure TfrmErrorDataEntry1.btnCloseRecordClick(Sender: TObject);
begin
  inherited;
  pnlCloseRecord.Caption := 'Close this Record';
  lblDateClosed.Caption := 'Date Closed';
  edDateClosed.DataBinding.DataField := 'CloseDate';
  lblClosedBy.Caption := 'Closed By';
  edClosedBy.DataBinding.DataField := 'CloseBy';
  lblCloseReason.Caption := 'Reason Closed:';
  memCloseReason.DataBinding.DataField := 'CloseComments';

  pnlCloseRecord.BringToFront;
  pnlCloseRecord.Visible := True;
end;

procedure TfrmErrorDataEntry1.btnDeleteRecordClick(Sender: TObject);
begin
  inherited;
  pnlCloseRecord.Caption := 'Delete this Record';
  lblDateClosed.Caption := 'Date Deleted';
  lblClosedBy.Caption := 'Deleted By';
  lblCloseReason.Caption := 'Reason Deleted:';

  pnlCloseRecord.BringToFront;
  pnlCloseRecord.Visible := True;
end;

procedure TfrmErrorDataEntry1.btnGoldenKeyClick(Sender: TObject);
begin
  inherited;

  if btnGoldenKey.Down then
  begin
    btnDeleteRecord.Visible := True;
    UnLockPanels;
    Self.Caption := sCaption + '   *** ADMIN MODE ***';
  end
  else
  begin
    btnDeleteRecord.Visible := False;
    LockDownPanels;
    Self.Caption := sCaption;
  end;
end;

// show help system
procedure TfrmErrorDataEntry1.btnInputFormClick(Sender: TObject);
var
  frmProductLines: TfrmProductLines;
begin
  inherited;
  try
    frmProductLines := TfrmProductLines.Create(Self);
    frmProductLines.JobID := StrToIntDef(spcJobDataID,-1);
    frmProductLines.UserID := gasBinder.UserID;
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

procedure TfrmErrorDataEntry1.btnNoWOLinkClick(Sender: TObject);
begin
  inherited;
  if UpperCase(sCaller) <> 'GMERRORREPORTING' then
  begin
    if hlWorkorderLink.Text = '' then
    begin
      hlWorkorderLink.Text := 'N/A';
      dmErrors.ADOCommand1.CommandText :=
        'UPDATE workorder SET woLinkToPDF = ''N/A'' WHERE wonum =' + sWONum;
    end
    else
    begin
      hlWorkorderLink.Text := '';
      dmErrors.ADOCommand1.CommandText :=
        'UPATE workorder SET woLinkToPDF = NULL WHERE wonum =' + sWONum;
    end;
    with dmErrors do
    begin
      dmErrors.ADOCommand1.Execute;
      hlWorkorderLink.Refresh;
    end;
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;
end;

procedure TfrmErrorDataEntry1.btnPostClick(Sender: TObject);
begin
  inherited;

  // can we post?
  if (dmErrors.qryErrorDataEntry.State = dsBrowse) then exit; //Self.Close;

  // if Close/Delete panel is visible, then close it before posting.
  if pnlCloseRecord.Visible = True then
    pnlCloseRecordButtonClick(Self, capClose);

  // standard data
  with dmErrors do
  begin
    qryErrordataEntry.FieldValues['LastChangeDate'] := Now;
    qryErrordataEntry.FieldValues['LastChangeBy']   := gasBinder.UserID;
    qryErrordataEntry.FieldValues['WOnum'] := edtWONum.Text;
    qryErrorDataEntry.Post;  // post record
    sErrorID := qryErrorDataEntry.FieldValues['ErrorID'];   // in case its an insert
  end;
  edtErrorID.Text := sErrorID;

  // unlock Total Cost field AFTER POST
  if (UpperCase(sCaller) <> 'GMERRORREPORTING') then
  begin
    edTotalCost.Enabled := True;
    edTotalCost.Style.Color := clWhite;
  end;

  // post any reviews...
  if (gvReviewItems.DataController.Dataset.State = dsInsert) or
      (gvReviewItems.DataController.Dataset.State = dsEdit) then
    gvReviewItems.DataController.Dataset.Post;

  gvReviewItems.OptionsView.DataRowHeight := 0;

  btnUploadDocuments.Enabled := True;
  bDataChanged               := False;
  dmErrors.qryErrorDataEntry.Edit;  //return to edit mode

  // post the Responsible Depts (user had to enter to create record on new error)
  // dataset is inactive if user has not entered the dataentry panel
  if (dmErrors.qrySecResponsibleDepts.State = dsInsert) or
      (dmErrors.qrySecResponsibleDepts.State = dsEdit) then
  begin
    dmErrors.qrySecResponsibleDepts.FieldValues['ErrorID']      := sErrorID;
    dmErrors.qrySecResponsibleDepts.FieldValues['LastEditBy']   := gasBinder.UserID;
    dmErrors.qrySecResponsibleDepts.FieldValues['LastEditDate'] := Now;
    dmErrors.qrySecResponsibleDepts.Post;
    dmErrors.qrySecResponsibleDepts.Edit;  // return to edit mode
  end;

  // if just inserted a record, flip to edit mode
  // in case user wants document upload
  if sDataEntryMode = 'INSERT' then
  begin
    sDataEntryMode := 'EDIT';
    Self.sErrorID := dmErrors.qryErrorDataEntry.FieldValues['ErrorID'];
  end;

  with dmErrors.qryPolicy do
  begin
    if (State = dsInsert) or (State = dsEdit) then
    begin
      with dmErrors.qryPolicy do
      begin
        Edit;
        Post;
      end;
    end;
  end;

  btnGoldenKey.Down := False;
  pctSecureStatusBar.Panels[1].Text := 'Editing Error#' + sErrorID;
  pctSecureStatusBar.Refresh;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
  pnlStage2.Locked := not(dmErrors.qryErrorDataEntry.FieldByName('SubDeptCompleteDate').IsNull);
end;

// print form on two pages
procedure TfrmErrorDataEntry1.btnPrintClick(Sender: TObject);
var
  WinState: TWindowState;
begin
  inherited;
  WinState         := Self.WindowState;
  Self.WindowState := wsNormal;

  dxComponentPrinter1Link1.ReportTitle.Text := 'Process Improvement Ticket #' + Self.sErrorID;
  dxComponentPrinter1Link1.PrinterPage.ScaleMode := smAdjust;

  // print left side of form (error info)
  pnlReviews.Align   := alNone;
  pnlReviews.Visible := False;
  pnlReviews.Enabled := False;
  btnInputForm.Visible := False;
  Self.Width  := pnlJobInfo.Width; // 648;

  dxComponentPrinter1.Print(True, nil, nil);

  // print right side of form (reviews)
  pnlStages.Visible  := False;
  pnlStages.Enabled  := False;
  pnlStages.Align    := alNone;
  pnlReviews.Align   := alLeft;
  pnlReviews.Visible := True;
  pnlReviews.Enabled := True;
  Self.Width  := pnlStage4.Width; // 644;
  dxComponentPrinter1.Print(True, nil, nil);

  // return to form
  Self.Width  := 1213;
  pnlStages.Align    := alLeft;
  pnlStages.Visible  := True;
  pnlStages.Enabled := True;
  pnlReviews.Align   := alClient;
  pnlReviews.Visible := True;
  btnInputForm.Visible := True;

  Self.WindowState := WinState;
  edJobNum.Visible := True;
end;

procedure TfrmErrorDataEntry1.btnReassignClick(Sender: TObject);
begin
  inherited;
  pnlReassign.Visible := True;
  btnPostReassign.Enabled := False;
  btnCancelReassign.Enabled := True;
end;

procedure TfrmErrorDataEntry1.btnSplitClick(Sender: TObject);
begin
  inherited;
  if btnPost.Enabled then
    MessageDlg('Please Post or Cancel changes.', mtWarning, [mbOK], 0)
  else
  begin
    if (MessageDlg('Are you sure you want to Split/Copy this error?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      cmdSplitError.Parameters.ParamByName('ErrorID').Value := sErrorID;
      cmdSplitError.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
      cmdSplitError.Execute;
      MessageDlg('Split/Copy complete.', mtInformation, [mbOK], 0);
    end;
  end;
end;

// upload any error documents
procedure TfrmErrorDataEntry1.btnUpdateMainDeptClick(Sender: TObject);
var sSQL : String;
begin
  inherited;
//  edReassignMainDept.Visible := True;
  pnlStage1.Locked    := False;
  edMainDept.Enabled  := True;
  //REASSIGN DEPT
  with dmErrors.ADOCommand1 do
  begin
//    CommandText := 'UPDATE CompanyErrors SET Reassigned = NULL , ErrorStage = '' 1 - Incomplete Error Data Entry (Day 1)'' WHERE ErrorID = '''+sErrorID+''' ';
    CommandText := 'UPDATE CompanyErrors SET Reassigned = NULL , ErrorStage = '' 0 - Reassign'' WHERE ErrorID = '''+sErrorID+''' ';
    Execute;
//    sSql := 'INSERT INTO CompanyErrorsReassign (ErrorID, RequestedBy, RequestedDate, Reason) ';
//    sSql := sSql + ' VALUES('''+sErrorID+''', '''+gasbinder.UserID+''', '''+DateTimeToStr(Now)+''', ''Reviewed and Reassigned'')';
//    CommandText := sSql;
//    Execute;
  end;
  btnUpdateMainDept.Enabled := False;
end;

procedure TfrmErrorDataEntry1.btnUploadDocumentsClick(Sender: TObject);
begin
  inherited;

  // record must exist to save folder link
  if dmErrors.qryErrorDataEntry.State = dsInsert then
  begin
    MessageBox(0, 'You must save this record before '+#13+#10+
                  'assigning related documents', 'Save Record First',
                  MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_TASKMODAL);
    Exit;
  end;
  // ok error record exists so allow upload
  frmUploadJobDocs := TfrmUploadJobDocs.Create(Self);
  with frmUploadJobDocs do
  begin
    Caption := 'Upload Error Documents for Job #' + Self.sJobnum;
//    frmUploadJobDocs.sJobnum := Self.sJobnum;
//    frmUploadJobDocs.sCaller := Self.sCaller;  // error reporting.
    sCaller := 'GMERRORREPORTING';
    frmUploadJobDocs.sJobnum := Self.sJobnum;
    ShowModal;
  end;

  FreeAndNil(frmUploadJobDocs);

  //Check for Files

  cmdVerifyErrorDocuments.Parameters.ParamByName('ErrorID').Value := sErrorID;
  cmdVerifyErrorDocuments.Execute;

  with dmErrors.qryErrorDataEntry do
  begin
    Close;
    sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM CompanyErrors');
    Sql.Add('where ErrorID = ''' + sErrorID + ''' ');
    Open;
  end;

  dmErrors.qryErrorDataEntry.Open;
  dmErrors.qryErrorDataEntry.Edit;
end;

procedure TfrmErrorDataEntry1.btnWorkOrdersClick(Sender: TObject);
var
  frmLinkCEtoWO: TfrmLinkCEtoWO;
begin
  inherited;
  frmLinkCEtoWO := TfrmLinkCEtoWO.Create(Self);
  try
    frmLinkCEtoWO.JobID := StrTointDef(spcJobDataID,0);
    frmLinkCEtoWO.ErrorID := StrToIntDef(sErrorID,0);
    frmLinkCEtoWO.ShowModal;
  finally
    if not(frmLinkCEtoWO.Cancelled) then
      edtWoNum.Text := IntToStr(frmLinkCEtoWO.WONum);
    frmLinkCEtoWO.Release;
  end;

end;

procedure TfrmErrorDataEntry1.cbAwarenessClick(Sender: TObject);
begin
  inherited;
  if bLoadingData then exit;
  if cbAwareness.Checked then
  begin
    if not(dmErrors.qryErrorDataEntry.State in [dsEdit, dsInsert]) then dmErrors.qryErrorDataEntry.Edit;
    dmErrors.qryErrorDataEntry.FieldByName('AwarnessCompleteDate').AsDateTime := Now;
    dmErrors.qryErrorDataEntry.FieldByName('AwarenessCompleteby').AsString := gasBinder.UserID;
  end
  else
  begin
    if not(dmErrors.qryErrorDataEntry.State in [dsEdit, dsInsert]) then dmErrors.qryErrorDataEntry.Edit;
    dmErrors.qryErrorDataEntry.FieldByName('AwarnessCompleteDate').Clear;
    dmErrors.qryErrorDataEntry.FieldByName('AwarenessCompleteby').Clear;
  end;
  pnlStage4.Locked := cbAwareness.Checked;
end;

procedure TfrmErrorDataEntry1.cbDepartmentPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmErrorDataEntry1.cbEmployeeNamePropertiesInitPopup(
  Sender: TObject);
begin
  inherited;
  with dmErrors do begin
    qryEmployees.Close;
    qryEmployees.sql.Clear;
    qryEmployees.sql.Add('Select * from employees where Active = 1 order by name');
    qryEmployees.Open;
  end;
  cbEmployeeName.Refresh;
end;

procedure TfrmErrorDataEntry1.cbEmployeeNamePropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  inherited;
  if not(dmErrors.qryEmployees.State in [dsInsert]) then dmErrors.qryEmployees.Insert;
  dmErrors.qryEmployees.FieldByName('Name').AsString := AText;
  dmErrors.qryEmployees.FieldByName('Active').AsBoolean := TRue;
  dmErrors.qryEmployees.Post;
end;

procedure TfrmErrorDataEntry1.cbErrorEntryClick(Sender: TObject);
begin
  inherited;
  if bLoadingData then exit;

  if Length(edMainDept.Text) = 0 then
  begin
    MessageDlg('Please select a Main Department.', mtError, [mbOK], 0);
  end
  else
  begin
    if cbErrorEntry.Checked then
    begin
      if not(dmErrors.qryErrorDataEntry.State in [dsEdit, dsInsert]) then dmErrors.qryErrorDataEntry.Edit;
      dmErrors.qryErrorDataEntry.FieldByName('ErrorEntryCompleteDate').AsDateTime := Now;
      dmErrors.qryErrorDataEntry.FieldByName('ErrorEntryCompletedBy').AsString := gasBinder.UserID;

      if edMainDept.Text = 'Custom Sales' then SendEmailNotification;
    end
    else
    begin
      if not(dmErrors.qryErrorDataEntry.State in [dsEdit, dsInsert]) then dmErrors.qryErrorDataEntry.Edit;
      dmErrors.qryErrorDataEntry.FieldByName('ErrorEntryCompleteDate').Clear;
      dmErrors.qryErrorDataEntry.FieldByName('ErrorEntryCompletedBy').Clear;
    end;
  end;
  pnlStage1.Locked := cbErrorEntry.Checked;
end;

procedure TfrmErrorDataEntry1.cbReviewClick(Sender: TObject);
begin
  inherited;
  if bLoadingData then exit;
  if cbReview.Checked then
  begin
    if not(dmErrors.qryErrorDataEntry.State in [dsEdit, dsInsert]) then dmErrors.qryErrorDataEntry.Edit;
    dmErrors.qryErrorDataEntry.FieldByName('ReviewCompleteDate').AsDateTime := Now;
    dmErrors.qryErrorDataEntry.FieldByName('ReviewCompletedBy').AsString := gasBinder.UserID;
  end
  else
  begin
    if not(dmErrors.qryErrorDataEntry.State in [dsEdit, dsInsert]) then dmErrors.qryErrorDataEntry.Edit;
    dmErrors.qryErrorDataEntry.FieldByName('ReviewCompleteDate').Clear;
    dmErrors.qryErrorDataEntry.FieldByName('ReviewCompletedBy').Clear;
  end;
  pnlStage3.Locked := cbReview.Checked;
end;

procedure TfrmErrorDataEntry1.cbTaskNameEnter(Sender: TObject);
var
  sDepartment, sSubDepartment : String;
begin
  inherited;
  sDepartment     := edMainDept.Text;
  sSubDepartment  := edSubDept.Text;

  //cannot enter Task if Sub Dept field is blank
  if ((sSubDepartment = null) or (sSubDepartment = '''')) then
  begin
     MessageDlg('You must pick a Sub-Department prior to assigning a Task.', mtError, [mbOK], 0);
     exit;
  end
  else
  begin
    cbTaskName.Properties.Items.Clear;
  end;

  {$region 'Manufacturing Tasks'}
  if sDepartment = 'Manufacturing' then
  begin
    GetTasks;
//    with dmErrors.qryTask do
//    begin
//      Close;
//      sql.Clear;
//      sql.Add('Select DISTINCT(Task_Group) AS TaskName from Manuf_Reference_Labor where Department = ''' + sSubDepartment + ''' ORDER BY TaskName' );
//      Open;
//      First;
//      while not Eof do
//      begin
//        cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
//        Next;
//      end;    // while
//    end;
  end;
  {$endregion}

  {$region 'Custom Sales Tasks}
  if sDepartment = 'Custom Sales' then
  begin
    with dmErrors.qryTask do
    begin
      Close;
      sql.Clear;
      sql.Add('Select DISTINCT(Name) AS TaskName from DesEngTasks where Dept = ''' + sSubDepartment + ''' ORDER BY TaskName' );
      Open;
      First;
      while not Eof do
      begin
        cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
        Next;
      end;    // while
    end;
  end;
  {$endregion}

  {$region 'Outside Services Tasks}
  if sDepartment = 'Outside Services' then
  begin
      with dmErrors.qryTask do
      begin
        Close;
        sql.Clear;
        sql.Add('Select DISTINCT(Task) AS TaskName from OSTasks where Department = ''' + sSubDepartment + ''' ORDER BY TaskName' );
        Open;
        First;
        while not Eof do begin
          cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
          Next;
        end;    // while
     end;
  end;
  {$endregion}

  {$region 'Sales / Giveway'}
  if edSubDept.Text = 'Giveaway' then
  begin
      cbTaskName.Properties.Items.Clear;
      with dmErrors.qryTask do
      begin
        Close;
        sql.Clear;
        sql.Add('Select ProcessStep as TaskName from ErrorsProcessSteps where SubDept = ''Giveaway'' ' );
        Open;
        First;
        while not Eof do
        begin
          cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
          Next;
        end;    // while
     end;
  end;
  {$endregion}

  {$region 'Production Sales'}
  if sDepartment = 'Production Sales' then
  begin
    with dmErrors.qryTask do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT D.ID,D.Department,T.Description As TaskName ');
      sql.Add('FROM TimeDepartments D ');
      sql.Add(' INNER JOIN TimeTasks T ON T.DepartmentID = D.ID WHERE Department = ''' + sSubDepartment + ''' ORDER BY TaskName' );
      Open;
      if RecordCount > 0 then
      begin
        First;
        while not Eof do
        begin
          cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
          Next;
        end;    // while
      end
      else
      begin
        Close;
        sql.Clear;
        sql.Add('Select DISTINCT(Name) AS TaskName from DesEngTasks where Dept = ''' + sSubDepartment + ''' ORDER BY TaskName' );
        Open;
        First;
        while not Eof do
        begin
          cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
          Next;
        end;
      end;
    end;
  end;
  {$endregion}
end;

// show proper glyph when user clicks on a secondary responsible department
procedure TfrmErrorDataEntry1.ckCustomSalesClick(Sender: TObject);
begin
  inherited;
  // do not operate on subDept or RptByDept
  if (Copy(TcxDBCheckBox(Sender).Name, 3, Length(TcxDBCheckBox(Sender).Name)) = sSubDept) OR
     (Copy(TcxDBCheckBox(Sender).Name, 3, Length(TcxDBCheckBox(Sender).Name)) = sRptDept) then
  exit;
  // all other depts, flip clicked state
  if TcxDBCheckBox(Sender).Checked then begin
    TcxDBCheckBox(Sender).State := cbsChecked;
    TcxDBCheckBox(Sender).Properties.Glyph := ckLegendYellow.Properties.Glyph
  end
  else begin
    TcxDBCheckBox(Sender).Properties.Glyph := nil;
    TcxDBCheckBox(Sender).State := cbsUnChecked;
  end;
  // show record was updated
  dmErrors.qrySecResponsibleDepts.FieldValues['LastEditDate'] := Now;
  dmErrors.qrySecResponsibleDepts.FieldValues['LastEditBy']   := gasBinder.UserID;
end;

procedure TfrmErrorDataEntry1.cbTaskEnter(Sender: TObject);
var sDepartment, sSubDepartment : String;
begin
  inherited;
  sDepartment     := edMainDept.Text;
  sSubDepartment  := edSubDept.Text;

  //cannot enter Task if Sub Dept field is blank
  if ((sSubDepartment = null) or (sSubDepartment = '''')) then begin
     MessageDlg('You must pick a Sub-Department prior to assigning a Task.', mtError, [mbOK], 0);
     exit;
    end
      else begin cbTaskName.Properties.Items.Clear;
     end;

  {$region 'Manaufacturing Tasks'}
  if sDepartment = 'Manufacturing' then
  begin
      with dmErrors.qryTask do
      begin
        Close;
        sql.Clear;
        sql.Add('Select DISTINCT(Task_Group) AS TaskName from Manuf_Reference_Labor where Department = ''' + sSubDepartment + ''' ORDER BY TaskName' );
        Open;
        First;
        while not Eof do
        begin
          cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
          Next;
        end;    // while
     end;
  end;
  {$endregion}

  {$region 'Custom Sales Tasks'}
  if sDepartment = 'Custom Sales' then
  begin
    with dmErrors.qryTask do
    begin
      Close;
      sql.Clear;
      sql.Add('Select DISTINCT(Name) AS TaskName from DesEngTasks where Dept = ''' + sSubDepartment + ''' ORDER BY TaskName' );
      Open;
      First;
      while not Eof do
      begin
        cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
        Next;
      end;    // while
     end;
  end;
  {$endregion}

  {$region 'Outside Servies Tasks'}
  if sDepartment = 'Outside Services' then
  begin
    // populate for Mfg Tasks
    with dmErrors.qryTask do
    begin
      Close;
      sql.Clear;
      sql.Add('Select DISTINCT(Task) AS TaskName from OSTasks where Department = ''' + sSubDepartment + ''' ORDER BY TaskName' );
      Open;
      First;
      while not Eof do
      begin
        cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
        Next;
      end;    // while
    end;
  end;
  {$endregion}

  {$region 'Giveaway Tasks'}
  if edSubDept.Text = 'Giveaway' then
  begin
    //clear list
    cbTaskName.Properties.Items.Clear;
    with dmErrors.qryTask do
    begin
      Close;
      sql.Clear;
      sql.Add('Select ProcessStep from ErrorsProcessSteps where SubDept = ''Giveaway'' ' );
      Open;
      First;
      while not Eof do
      begin
        cbTaskName.Properties.Items.Add(FieldByName('ProcessStep').AsString);
        Next;
      end;    // while
     end;
  end;
  {$endregion}

  {$region 'Production Sales'}
  if sDepartment = 'Production Sales' then
  begin
    with dmErrors.qryTask do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT D.ID,D.Department,T.Description As TaskName ');
      sql.Add('FROM TimeDepartments D ');
      sql.Add(' INNER JOIN TimeTasks T ON T.DepartmentID = D.ID WHERE Department = ''' + sSubDepartment + ''' ORDER BY TaskName' );
      Open;
      First;
      while not Eof do
      begin
        cbTaskName.Properties.Items.Add(FieldByName('TaskName').AsString);
        Next;
      end;    // while
    end;
  end;
  {$endregion}
end;

// generate list of causes for a sub-department
procedure TfrmErrorDataEntry1.edCauseOfErrorPropertiesInitPopup(
  Sender: TObject);
var mItem: Variant;
begin
  inherited;
  // get the sub department lookup value / category ID
  mItem := dmErrors.qryErrorDataEntry.FieldValues['SubDept'];
  if VarIsNull(mItem) then begin
    MessageDlg('You must select a sub-department before '+#13+#10
              +'     selecting a common cause.', mtInformation, [mbOK], 0);
    abort;
  end;
  with dmErrors.qryErrorCause do begin
    Close;
    sql.clear;
    sql.add('SELECT * from ErrorCauses');
    sql.add('where SubDeptID =''' + IntToStr(mItem) + '''');
    sql.Add('order by title');
    Open;
  end;
end;

// show the entry panel
procedure TfrmErrorDataEntry1.edReassignMainDeptPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  bReassign := True;
end;

procedure TfrmErrorDataEntry1.edResponsibleDeptsCompleteClick(Sender: TObject);
begin
  inherited;
end;

// do not pop up the drop-dwon... instead its hooked to panel
procedure TfrmErrorDataEntry1.edResponsibleDeptsCompletePropertiesInitPopup(
  Sender: TObject);
begin
  inherited;
  Abort;
end;

procedure TfrmErrorDataEntry1.edReviewCompleteDateEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;

  if edSubDept.Text = '' then
  begin
    MessageDlg('You must complete Stage 2 before'+#13+#10+
               '  you can complete the review', mtError, [mbOK], 0);
    edSubDept.SetFocus;
    edAwarenessCompleteDate.Text := '';
    CanEdit := False;
  end;
end;

// if stage 1 is complete, then change caption color
procedure TfrmErrorDataEntry1.edErrorEntryCompleteDate1Exit(Sender: TObject);
begin
  inherited;
  if edErrorEntryCompleteDate.Text <> '' then begin
    pnlStage1.CaptionColor := $00B37800;
    LockDownPanels;
  end
  else begin
    pnlStage1.CaptionColor := clRed;
  end;
end;

// if stage 3 is complete, then change caption color
procedure TfrmErrorDataEntry1.edReviewCompleteDateExit(Sender: TObject);
begin
  inherited;
  if edAwarenessCompleteDate.Text <> '' then begin
    pnlStage3.CaptionColor := $00B37800;
    LockDownPanels;
  end
  else
    pnlStage3.CaptionColor := clRed;
end;


// if stage 4 is complete, then change caption color
procedure TfrmErrorDataEntry1.edAwarenessCompleteDateEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  if edReviewCompleteDate.Text = '' then begin
    MessageDlg('You must complete Stage 3 before'+#13+#10+
               '  you can complete the review', mtError, [mbOK], 0);
    edSubDept.SetFocus;
    edAwarenessCompleteDate.Text := '';
    CanEdit := False;
  end;
end;

// show caption colors immediately
procedure TfrmErrorDataEntry1.edAwarenessCompleteDateExit(Sender: TObject);
begin
  inherited;
  if edAwarenessCompleteDate.Text <> '' then
    pnlStage3.CaptionColor := $00B37800
  else
    pnlStage3.CaptionColor := clRed;

end;

// show caption colors immediately
procedure TfrmErrorDataEntry1.edAwarnessCompleteDatePropertiesChange(
  Sender: TObject);
begin
  inherited;
  if edAwarenessCompleteDate.Text <> '' then
    pnlStage3.CaptionColor := $00B37800
  else
    pnlStage3.CaptionColor := clRed;
end;

// validate complete by and dates for stage locking
procedure TfrmErrorDataEntry1.EditValueChanged(Sender: TObject);
begin
  inherited;
  if (dmErrors.qryErrorDataEntry.State = dsEdit) OR (dmErrors.qryErrorDataEntry.State = dsInsert) then
  begin
    //log appropriate dataset state
    with dmErrors.qryErrorDataEntry do

    // if the complete date was changed, then reflect the user.
    if TcxDBDateEdit(Sender).Name = 'edErrorEntryCompleteDate' then
    begin
      if edErrorEntryCompleteDate.Text <> '' then
        edErrorEntryCompleteBy.Text := gasBinder.UserID
      else
        edErrorEntryCompleteBy.Text := '';
    end
    else
    if TcxDBLookupComboBox(Sender).Name = 'edSubDept' then
    begin
      if edSubDept.Text <> '' then
      begin
        edSubDeptAssignedDate.Text := DateTimeToStr(Now);
        edSubDeptAssignedBy.Text := gasBinder.UserID;
        pnlStage1.Locked := True;
      end
      else
      begin
        edSubDeptAssignedDate.Text := '';
        edSubDeptAssignedBy.Text := '';
        pnlStage1.Locked := False;
      end;
    end

    else
    if TcxDBDateEdit(Sender).Name = 'edMainDept' then
    begin
      if edSubDept.Text <> '' then
          edSubDept.Clear;
    end
    else
    if TcxDBDateEdit(Sender).Name = 'edMainItem' then
    begin
      if edSpecificItem.Text <> '' then
          edSpecificItem.Clear;
    end
    else
    if TcxDBDateEdit(Sender).Name = 'edMainError' then
    begin
      if cbTaskName.Text <> '' then
          cbTaskName.Clear;
    end
    else
    if TcxDBDateEdit(Sender).Name = 'edSRDCompleteDate' then
    begin
      if edSRDCompleteDate.Text <> '' then
        edSRDCompleteBy.Text := gasBinder.UserID
      else
        edSRDCompleteBy.Text := '';
    end
    else
    if TcxDBDateEdit(Sender).Name = 'edDateClosed' then
    begin
      if edDateClosed.Text <> '' then
        edClosedBy.Text := gasBinder.UserID
      else
        edClosedBy.Text := '';
    end;

    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
    bDataChanged      := True;
  end;
end;

// generate the main error list.
procedure TfrmErrorDataEntry1.edMainErrorPropertiesInitPopup(Sender: TObject);
var
  mItem: Variant;
begin
  inherited;
  // get the sub department lookup value / category ID
  mItem := dmErrors.qryErrorDataEntry.FieldValues['MainDept'];
  if VarIsNull(mItem) then begin
    MessageDlg('You must select a Department before '+#13+#10
              +'      selecting a Main Error.', mtInformation, [mbOK], 0);
    abort;
  end;

  with dmErrors.qryDEMainError do
  begin
    sql.Clear;
    sql.add('Select * from ErrorsMain');
    sql.Add('where MainDeptID = ''' + IntToStr(mItem) + '''');
    sql.add('order by description');
    Open;
  end;
end;


// part changed on insert new record... grab job info.
procedure TfrmErrorDataEntry1.edPartEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := True;
end;

procedure TfrmErrorDataEntry1.edPartEnter(Sender: TObject);
begin
  inherited;

  if edJobNum.Text = '' then
  begin
    MessageDlg('Please enter a Job #.', mtWarning, [mbOK], 0);
    edJobNum.SetFocus;
    exit;
  end;

  edPart.Properties.Items.Clear;
  with dmErrors.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT Part FROM PCJobData WHERE JobNum = ''' + edJobNum.Text + ''' ORDER BY Part' );
    Open;
    First;
    while not Eof do
    begin
      edPart.Properties.Items.Add(FieldByName('Part').AsString);
      Next;
    end;    // while
  end;
end;

procedure TfrmErrorDataEntry1.edPartExit(Sender: TObject);
begin
  inherited;

end;

// on add new error... part changed in data entry
procedure TfrmErrorDataEntry1.edPartPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  LoadJobInfo2;
//  edMainDept.SetFocus;
end;

procedure TfrmErrorDataEntry1.LoadJobInfo2;
begin
  with dmErrors.qryJobInfo do
  begin
    sql.clear;
    sql.Add(
      'SELECT ID, JobNum, Part, Contractor, Sales_Initial, Job_Name, Job_Location, pd_PCTPM '+
      'FROM PCJobData '+
      'WHERE JobNum = ' + sJobNum +
      ' AND Part = '+ QuotedStr(edPart.Text));
    Open;
    sPCJobDataID := FieldValues['ID'];
    sJobnum      := FieldValues['Jobnum'];
    sPart        := FieldValues['Part'];
    sContractor  := FieldValues['Contractor'];
    sSalesRep    := FieldValues['Sales_Initial'];
    sJobName     := FieldValues['job_name'];
    sJobLocation := VarNullToString(FieldValues['job_location']);
    sOrderProcessPM := VarNullToString(FieldValues['pd_PCTPM']);
    Close;
  end;

  edJobnum.Text := sJobnum;
  edPart.Text   := sPart;
  edContractor.Text  := sContractor;
  edSalesRep.Text    := sSalesRep;
  edJobName.Text     := sJobName;
  edJobLocation.Text := sJobLocation;
  edOrderProcessPM.Text := sOrderProcessPM;

  with dmErrors.ADOCommand1 do
  begin
    CommandText := 'UPDATE CompanyErrors SET pcJobDataID = '''+sPCJobDataID+''' WHERE ErrorID = '''+sErrorID+''' ';
    Execute;
  end;
end;

// load job/partno info
procedure TfrmErrorDataEntry1.LoadJobInfo;
begin
  with dmErrors.qryJobInfo do
  begin
    sql.clear;
//    sql.Add('SELECT JD.ID, JD.JobNum, JD.Part, C.Name AS Contractor, JD.Sales_Initial, JD.Job_Name, JD.Job_Location');
//    sql.Add('FROM PCJobData JD INNER JOIN Contractor C ON C.ID = JD.ContractorID WHERE JD.JobNum = ' + sJobNum);
//    if sPart <> '' then
//      sql.Add(' AND JD.Part = ''' + sPart +''''); //edPart.Text +'''');

    sql.Add('SELECT JD.ID, JD.JobNum, JD.Part, C.Name AS Contractor, JD.Sales_Initial, JD.Job_Name, JD.Job_Location, pd_PCTPM');
    sql.Add('FROM PCJobData JD INNER JOIN Contractor C ON C.ID = JD.ContractorID WHERE JD.ID = ' + spcJobDataID);

    Open;

    sJobnum      := FieldValues['Jobnum'];
    sPart        := FieldValues['Part'];  //edPart.Text;
    sContractor  := FieldValues['Contractor'];
    sSalesRep    := FieldValues['Sales_Initial'];
    sJobName     := FieldValues['job_name'];
    sJobLocation := VarNullToString(FieldValues['job_location']);
    sOrderProcessPM := VarNullToString(FieldValues['pd_PCTPM']);
    Close;
  end;

  edJobnum.Text := sJobnum;
  edPart.Text   := sPart;
  edContractor.Text  := sContractor;
  edSalesRep.Text    := sSalesRep;
  edJobName.Text     := sJobName;
  edJobLocation.Text := sJobLocation;
  edOrderProcessPM.Text := sOrderProcessPM;
end;

procedure TfrmErrorDataEntry1.edRptdBySubDeptPropertiesInitPopup(
  Sender: TObject);
var mItem: Variant;
begin
  inherited;
  // get the sub department lookup value / category ID
  mItem := dmErrors.qryErrorDataEntry.FieldValues['RptdByDept'];
  if VarIsNull(mItem) then
  begin
    MessageDlg('You must select a Department before '+#13+#10
              +'      selecting a Sub-Dept.', mtInformation, [mbOK], 0);
    abort;
  end;

  with dmErrors.qryRptBySubDept do
  begin
    sql.Clear;
    sql.add('Select * from ErrorSubDepartments');
    sql.Add('where DeptID = ''' + IntToStr(mItem) + '''');
    sql.add('order by description');
    Open;
  end;
end;

// generate specific error list
procedure TfrmErrorDataEntry1.edSpecificErrorPropertiesInitPopup(
  Sender: TObject);
var
  mItem: Variant;
begin
  inherited;
  // get the sub department lookup value / category ID
  mItem := dmErrors.qryErrorDataEntry.FieldValues['SubDept'];
  if VarIsNull(mItem) then
  begin
    MessageDlg('You must select a Sub Department before '+#13+#10
              +'     selecting a Specific Error.', mtInformation, [mbOK], 0);
    abort;
  end;

  with dmErrors.qryDESpecificError do
  begin
    Close;
    sql.clear;
    sql.add('SELECT Description from ErrorsSpecific');
    sql.add('where SubDeptID =''' + IntToStr(mItem) + '''');
    sql.Add('order by Description');
    Open;
  end;
end;

procedure TfrmErrorDataEntry1.edSpecificErrorPropertiesPopup(Sender: TObject);
var
  mItem: Variant;
begin
  inherited;
  // get the sub department lookup value / category ID
  mItem := dmErrors.qryErrorDataEntry.FieldValues['SubDept'];
  if VarIsNull(mItem) then begin
    MessageDlg('You must select a Sub Department before '+#13+#10
              +'     selecting a Specific Error.', mtInformation, [mbOK], 0);
    abort;
  end;

  with dmErrors.qryDESpecificError do
  begin
    Close;
    sql.clear;
    sql.add('SELECT Description from ErrorsSpecific');
    sql.add('where SubDeptID =''' + IntToStr(mItem) + '''');
    sql.Add('order by Description');
    Open;
    end;
end;

// generate specific item list
procedure TfrmErrorDataEntry1.edSpecificItemPropertiesInitPopup(
  Sender: TObject);
var
  mItem: Variant;
begin
  inherited;
  // get the sub department lookup value / category ID
  mItem := dmErrors.qryErrorDataEntry.FieldValues['MainItem'];
  if VarIsNull(mItem) then
  begin
    MessageDlg('You must select a Main Item before '+#13+#10
              +'    selecting a Specific Item.', mtInformation, [mbOK], 0);
    abort;
  end;

  with dmErrors.qryDESpecificItem do
  begin
    Close;
    sql.clear;
    sql.add('SELECT * from ErrorSpecificItem');
    sql.add('where ItemID =''' + IntToStr(mItem) + '''');
    sql.Add('order by description');
    Open;
  end;
end;

// generate sub-dept list
procedure TfrmErrorDataEntry1.edSubDeptEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := True;
  if cbReview.Checked then
  begin
    CanEdit := False;
    MessageDlg('Stage 3 - Error Review is Complete.'+#13+#10+'Cannot modify Sub Dept.', mtInformation, [mbOK], 0);
    Exit;
  end;
end;

procedure TfrmErrorDataEntry1.edSubDeptPropertiesInitPopup(Sender: TObject);
var
  mItem: Variant;
begin
  inherited;
  // get the sub department lookup value / category ID
  mItem := dmErrors.qryErrorDataEntry.FieldValues['MainDept'];
  if VarIsNull(mItem) then
  begin
    MessageDlg('You must select a Main Department before '+#13+#10
              +'    selecting a Specific Item.', mtInformation, [mbOK], 0);
    abort;
  end;

  with dmErrors.qryDESubDept do
  begin
    Close;
    sql.clear;
    sql.add('SELECT * from ErrorSubDepartments');
    sql.add('where DeptID =''' + IntToStr(mItem) + '''');
    sql.Add('order by description');
    Open;
  end;
end;

procedure TfrmErrorDataEntry1.OpenLookupResources;
var
  cWONum: string;
begin
  qryErrorDepartments.Close;
  qryErrorDepartments.Open;

  with dmErrors do
  begin
    with qryWORegions do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from WORegions');
      Open;
    end;

    with qryErrorReviews do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from ErrorReviews');
      Open;
    end;

    with qryCityRegions do
    begin
      Close;
      sql.Clear;
      sql.Add('select ID, City from Cities');
      Open;
    end;

    with qryDEErrorItems do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from ErrorItems');
      Open;
    end;

    with qryDESpecificItem do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from ErrorSpecificItem');
      Open;
    end;

    with qryDEMainError do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from ErrorsMain');
      Open;
    end;

    with qryDESubDept do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from ErrorSubDepartments');
      Open;
    end;

    with qryDESpecificError do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from ErrorsSpecific');
      Open;
    end;

    with qryErrorCause do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from ErrorCauses');
      Open;
    end;

    tblRptByDept.Open;

    with qryRptBySubDept do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from ErrorSubDepartments');
      Open;
    end;

    with qryVendors do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from Vendors');
      Open;
    end;

    with qryVendorCommonCause do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from ErrorVendorCommonCauses');
      Open;
    end;

    with qryEmployees do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from Employees order by name');
      Open;
    end;

    with qryEmplPositions do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from EmployeePositions order by name');
      Open;
    end;

    with qrySecResponsibleDepts do
    begin
      Close;
      sql.Clear;
      sql.Add('Select * from SecResponsibleDepts where ErrorID =' + sErrorID);
      Open;
    end;

    if (sWONum = '0') or (Length(sWonum) = 0) then
      cWONum := '-1'
    else
      cWoNum := sWONum;

    with qryErrorJobList do
    begin
      Close;
      sql.Clear;
      sql.Add('select  * from CompanyErrorsViewNEW where woNum = ' + cWONum);
      Open;
    end;

//    with qryErrorJobList do
//    begin
//      Close;
//      sql.Clear;
//      sql.Add('select  * from CompanyErrorsViewNEW where jobnum = ' + sJobNum);
//      Open;
//    end;

  end;
end;

// close sec responsible depts.
procedure TfrmErrorDataEntry1.pnlResponsibleDeptsButtonClick(Sender: TObject;
  Button: TJvCapBtnStyle);
begin
  inherited;
  if Button = capClose then
  begin
    pnlResponsibleDepts.Visible := False;
    pnlResponsibleDepts.SendToBack;
  end;
end;

// no resizing on sec responsible depts panel
procedure TfrmErrorDataEntry1.pnlResponsibleDeptsResize(Sender: TObject);
begin
  inherited;
  Abort;  // no resizing
end;

// check for stage lock and validate required fields in stage
procedure TfrmErrorDataEntry1.StageOneIsLocked(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := True;
  // do not allow new error from workorder side to interact with total cost worksheet or value


  if (TComponent(Sender).Name = edTotalCost.Name) and
      (UpperCase(sCaller) <> 'GMERRORREPORTING') then
  begin
    CanEdit := False;
    Exit;
  end;

  if (TComponent(Sender).Name = edMainDept.Name) and ((gasBinder.UserID <> 'Mitchell') and (gasBinder.UserID <> 'AMcNeil')) and (cbErrorEntry.Checked) then
  begin
    MessageDlg('Main Dept. is locked for edits.'+#13+#10+'Please see Mitchell Tayor for changes', mtInformation, [mbOK], 0);
    CanEdit := False;
    Exit;
  end
  else

  // if locked... no edits
  if ((pnlStage1.Locked = True) and (not btnGoldenKey.Down)) then
  begin
    MessageDlg('         This stage is locked for edits.'+#13+#10+'Please see your manager for data changes', mtInformation, [mbOK], 0);
    CanEdit := False;
    Exit;
  end;
end;

// check for stage lock and validate required fields in stage
procedure TfrmErrorDataEntry1.StageTwoIsLocked(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := True;
  if (pnlStage2.Locked = True) and (NOT btnGoldenKey.Down) then
  begin
    CanEdit := False;
    MessageDlg('         This stage is locked for edits.'+#13+#10+'Please see your manager for data changes', mtInformation, [mbOK], 0);
    Exit;
  end;

//  if edErrorEntryCompleteDate.Text = '' then
//  begin
//    CanEdit := False;
//    MessageDlg('You must complete the error entry date'+#13+#10+'    before selecting a sub-department.', mtInformation, [mbOK], 0);
//  end;
end;

procedure TfrmErrorDataEntry1.btnPostReassignClick(Sender: TObject);
begin
  inherited;
  //CHECK REQUIRED FIELDS
  with dmErrors.qryReassign do
  begin
    if (State = dsInsert) or (State = dsEdit) then
    begin
    with gvReassign.DataController do
    begin
      if VarToStr(GetValue(-1, gvReassignReassignFrom.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Reassign From (Dept)'' field before posting.', mtError, [mbOK],0);
        exit;
      end
      else
      if VarToStr(GetValue(-1, gvReassignReassignTo.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Reassign To (Dept)'' field before posting.', mtError, [mbOK],0);
        exit;
      end
      else
      if VarToStr(GetValue(-1, gvReassignReason.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Reason for Reassignment'' field before posting.', mtError, [mbOK],0);
        exit;
        end;
      end;
    end;
    //POST
    Edit;
    FieldValues['ErrorID']      := sErrorID;
    FieldValues['RequestedBy']  := gasBinder.UserID;
    FieldValues['RequestedDate']:= Now;
    Post;
  end;
  //SET DATE
  with dmErrors.ADOCommand1 do begin
    CommandText := 'UPDATE CompanyErrors SET Reassigned = '''+DateToStr(Now)+''', MainDept = NULL WHERE ErrorID = '''+sErrorID+''' ';
    Execute;
  end;
  SendEmail;
  btnPostReassign.Enabled := False;
end;

procedure TfrmErrorDataEntry1.SendEmail;
var
  sRecipients: String;
  slBody, slAttachments:TStringList;
  sSubject: String;
begin
  sRecipients   := '';
  slAttachments := TStringList.Create;
  slBody        := TStringList.Create;
  sSubject      := 'Request for Dept Reassignment Error # '''+sErrorID+''' ';

  with dmgasBinder.qrySearch do
  begin
    sql.Clear;
    sql.Add('Select * from Users where (ReassignErrors = 1 ) ');
    Open;
      while not EOF do
      begin
        sRecipients := sRecipients + dmgasBinder.qrySearch.FieldByName('email').AsString +';';
        Next;
      end;
  end;

  // body
  with slBody do
  begin
    Add('<br>');
    Add('Request for Dept Reassignment:<br>');
    Add('<br>');
    Add('    Error # ' + sErrorID+'<br>');
    Add('<br>');
    Add('    Requested By: ' + gasBinder.UserID+'<br>');
    Add('    Requested Date: ' + DateToStr(Now)+'<br>');
    Add('<br>');
    Add('====================================================================');
  end;  // with Body

  // attachments  NONE

  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmErrorDataEntry1.SendEmailNotification;
var
  sRecipients: String;
  slBody, slAttachments:TStringList;
  sSubject: String;
  sJobNumPart: String;
begin
  qryNotifyEmails.Close;
  qryNotifyEmails.Parameters.ParamByName('SalesRep').Value := edSalesRep.Text;
  qryNotifyEmails.Parameters.ParamByName('ErrorBy').Value := edErrorEntryCompleteBy.Text;
  qryNotifyEmails.Open;

  if qryNotifyEmails.RecordCount = 1 then
  begin
    sRecipients   := '';
    slAttachments := TStringList.Create;
    slBody        := TStringList.Create;
    sSubject      := 'New Custom Sales Error # '''+sErrorID+''' ';

    sRecipients := sRecipients + qryNotifyEmails.FieldByName('SalesRepEmail').AsString +';';
//    sRecipients := sRecipients + qryNotifyEmails.FieldByName('ErrorByEmail').AsString;

    // body
    if Length(edPart.Text) > 0 then
      sJobNumPart := edJobNum.Text+'-'+edPart.Text
    else
      sJobNumPart := edJobNum.Text;

    with slBody do
    begin
      Add('<br>');
      Add('Job #: ' +sJobNumPart+'<br>');
      Add('Contractor: ' +edContractor.Text+'<br>');
      Add('Job Name: ' +edJobname.Text+'<br>');
      Add('Error Comments: ' +memComments.Text+'<br>');
      Add('Error Entry Completed By: ' +edErrorEntryCompleteBy.Text+'<br>');
      Add('<br>');
      Add('====================================================================');
    end;  // with Body

    // attachments  NONE

    SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email

    FreeAndNil(slBody);
    FreeAndNil(slAttachments);
  end;
end;

procedure TfrmErrorDataEntry1.SendSQLEmail(sRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmErrorDataEntry1.btnCostClick(Sender: TObject);
var
  frmCosting: TfrmCosting;
begin
  inherited;
  if btnPost.Enabled then
  begin
    MessageDlg('Please save changes before entering Costing Info.', mtInformation, [mbOK], 0);
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  try
    frmCosting := TfrmCosting.Create(Self);
    frmCosting.JobNum := StrToInt(sJobNum);
    frmCosting.Part := sPart;
    frmCosting.ErrorID := StrToIntDef(sErrorID,0);
    frmCosting.ShowModal;
  finally
    frmCosting.Release;
  end;


  with dmErrors.qryErrorDataEntry do
  begin
    sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM CompanyErrors');
    Sql.Add('where ErrorID = ' + sErrorID);
    Open;
    dmErrors.qryErrorDataEntry.Edit;
  end;

  Screen.Cursor := crDefault;
  pnlToolBar.SetFocus;
end;

// check for stage lock and validate required fields in stage
procedure TfrmErrorDataEntry1.StageThreeIsLocked(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;

  // is stage locked?
  CanEdit := True;
  if (pnlStage3.Locked = True) and (NOT btnGoldenKey.Down) then
  begin
    CanEdit := False;
    MessageDlg('         This stage is locked for edits.'+#13+#10+'Please see your manager for data changes', mtInformation, [mbOK], 0);
    Exit;
  end;

  // required fields...
  if edSubDept.Text = '' then
  begin
    CanEdit := False;
    MessageDlg('You must select a sub-department'+#13+#10+'   before completing the review.', mtWarning, [mbOK], 0);
  end;
end;

// check for stage lock and validate required fields in stage
procedure TfrmErrorDataEntry1.SecResponsibleDeptsIsLocked(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  if (Copy(TcxDBCheckBox(Sender).Name, 3, Length(TcxDBCheckBox(Sender).Name)) = sSubDept) or
      (Copy(TcxDBCheckBox(Sender).Name, 3, Length(TcxDBCheckBox(Sender).Name)) = sRptDept) then
    CanEdit := False
  else
  if (edSRDCompleteDate.Text = '') OR (edSRDCompleteDate.Text = NULL)  OR (btnGoldenKey.Down) then
  begin
    CanEdit := True;
    pnlResponsibleDepts.CaptionColor := clRed;
  end
  else
  begin
    MessageDlg('Secondary Departments are locked for editing.', mtInformation, [mbOK], 0);
    CanEdit := False;
    pnlResponsibleDepts.CaptionColor := $00B37800;
  end;
  // show record was updated
  dmErrors.qrySecResponsibleDepts.FieldValues['LastEditDate'] := Now;
  dmErrors.qrySecResponsibleDepts.FieldValues['LastEditBy']   := gasBinder.UserID;
end;

// check for stage lock and validate required fields in stage
procedure TfrmErrorDataEntry1.StageFourIsLocked(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := True;
  if (pnlStage4.Locked = True) and (NOT btnGoldenKey.Down) then
  begin
    CanEdit := False;
    MessageDlg('         This stage is locked for edits.'+#13+#10+'Please see your manager for data changes', mtInformation, [mbOK], 0);
  end;

//  if edReviewCompleteDate.Text = '' then
//  begin
//    MessageDlg(
//      'You must complete Stage 3 before'+#13+#10+'  you can complete the review', mtError, [mbOK], 0);
//    edReviewCompleteDate.SetFocus;
//    edAwarenessCompleteDate.Text := '';
//    CanEdit := False;
//  end;
end;

end.
