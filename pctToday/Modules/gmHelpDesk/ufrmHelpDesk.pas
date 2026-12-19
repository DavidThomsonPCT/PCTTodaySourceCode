unit ufrmHelpDesk;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, ToolWin, cxTextEdit, cxCalendar,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxMaskEdit, cxMemo,
  cxPC, cxCurrencyEdit, cxTimeEdit, cxHyperLinkEdit, cxCheckBox, JvXPCore,
  JvXPButtons, StdCtrls, AppEvnts, cxContainer, cxRichEdit, Registry,
  MidasLib, StrUtils, cxBlobEdit, DateUtils, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk, dxPSLbxLnk,
  dxDateRanges, System.UITypes, ShellAPI, cxButtonEdit, dxScrollbarAnnotations,
  System.Notification, dxPSPrVwAdv, dxPSPrVwRibbon, dxBarBuiltInMenu,
  dxSpellCheckerCore, dxSpellChecker, cxLabel, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet;

type
  TfrmHelpDesk = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    JvMainMenu1: TJvMainMenu;
    mitmReports: TMenuItem;
    menuEmployee: TMenuItem;
    TrayIcon1: TTrayIcon;
    ApplicationEvents1: TApplicationEvents;
    pnlTop: TPanel;
    ToolBar1: TToolBar;
    ToolButton4: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton3: TToolButton;
    btnAddNewRecord: TToolButton;
    ToolButton5: TToolButton;
    btnLoadRecords: TToolButton;
    ToolButton6: TToolButton;
    gbSearch: TGroupBox;
    edtGlobalSearch: TEdit;
    btnGlobalClear: TJvXPToolButton;
    pnlMain: TPanel;
    grdHelpdesk: TcxGrid;
    tvHelpdesk: TcxGridDBTableView;
    tvHelpdeskID: TcxGridDBColumn;
    tvHelpdeskRequestedBy: TcxGridDBColumn;
    tvHelpdeskLoggedInBy: TcxGridDBColumn;
    tvHelpdeskRequestedDate: TcxGridDBColumn;
    tvHelpdeskDescription: TcxGridDBColumn;
    tvHelpdeskType: TcxGridDBColumn;
    tvHelpdeskCategory: TcxGridDBColumn;
    tvHelpdeskRating: TcxGridDBColumn;
    tvHelpdeskAssignedTo: TcxGridDBColumn;
    tvHelpdeskAssignedDate: TcxGridDBColumn;
    tvHelpdeskProcessBy: TcxGridDBColumn;
    tvHelpdeskProcessDate: TcxGridDBColumn;
    tvHelpdeskNextFollowUp: TcxGridDBColumn;
    tvHelpdeskResolution: TcxGridDBColumn;
    tvHelpdeskCloseDate: TcxGridDBColumn;
    tvHelpdeskClosedBy: TcxGridDBColumn;
    tvHelpdeskDays_OpenClosed: TcxGridDBColumn;
    tvHelpdeskStage: TcxGridDBColumn;
    tvHelpdeskReturnTrip: TcxGridDBColumn;
    tvHelpdeskTimeSpent: TcxGridDBColumn;
    tvHelpdeskLinkToFiles: TcxGridDBColumn;
    tvHelpdeskProject: TcxGridDBColumn;
    tvMoveForm: TcxGridDBTableView;
    tvMoveFormID: TcxGridDBColumn;
    tvMoveFormRequestedBy: TcxGridDBColumn;
    tvMoveFormMoveDate: TcxGridDBColumn;
    tvMoveFormFirstName: TcxGridDBColumn;
    tvMoveFormLastName: TcxGridDBColumn;
    tvMoveFormDepartment: TcxGridDBColumn;
    tvMoveFormTitle: TcxGridDBColumn;
    tvMoveFormMoveTo: TcxGridDBColumn;
    tvMoveFormMoveFrom: TcxGridDBColumn;
    tvMoveFormDeskPhone: TcxGridDBColumn;
    tvMoveFormMobilePhone: TcxGridDBColumn;
    tvMoveFormiPad: TcxGridDBColumn;
    tvMoveFormAndroidTablet: TcxGridDBColumn;
    tvMoveFormCompReq_Standard: TcxGridDBColumn;
    tvMoveFormCompReq_Eng: TcxGridDBColumn;
    tvMoveFormCompApp_Standard: TcxGridDBColumn;
    tvMoveFormCompApp_Adobe: TcxGridDBColumn;
    tvMoveFormCompApp_Cabware: TcxGridDBColumn;
    tvMoveFormCompApp_Acc: TcxGridDBColumn;
    tvMoveFormCompApp_Notes: TcxGridDBColumn;
    tvMoveFormPCTUID: TcxGridDBColumn;
    tvMoveFormPCTUID_Tech: TcxGridDBColumn;
    tvMoveFormPCTUID_DT: TcxGridDBColumn;
    tvMoveFormMoveComp: TcxGridDBColumn;
    tvMoveFormMoveComp_Tech: TcxGridDBColumn;
    tvMoveFormMoveComp_DT: TcxGridDBColumn;
    tvMoveFormUID: TcxGridDBColumn;
    tvMoveFormUID_Pas: TcxGridDBColumn;
    tvMoveFormUID_Tech: TcxGridDBColumn;
    tvMoveFormUID_DT: TcxGridDBColumn;
    tvMoveFormTeleNum: TcxGridDBColumn;
    tvMoveFormTeleNum_Tech: TcxGridDBColumn;
    tvMoveFormTeleNum_DT: TcxGridDBColumn;
    tvMoveFormEmail: TcxGridDBColumn;
    tvMoveFormEmail_Tech: TcxGridDBColumn;
    tvMoveFormEmail_DT: TcxGridDBColumn;
    tvMoveFormMobileNum: TcxGridDBColumn;
    tvMoveFormMobileNum_Tech: TcxGridDBColumn;
    tvMoveFormMobileNum_DT: TcxGridDBColumn;
    tvMoveFormFaxNum: TcxGridDBColumn;
    tvMoveFormFaxNum_Tech: TcxGridDBColumn;
    tvMoveFormFaxNum_DT: TcxGridDBColumn;
    tvMoveFormSysIDTag: TcxGridDBColumn;
    tvMoveFormSysMonitorNum: TcxGridDBColumn;
    tvMoveFormSys_Tech: TcxGridDBColumn;
    tvMoveFormSys_DT: TcxGridDBColumn;
    tvMoveFormTerm_DT: TcxGridDBColumn;
    tvMoveFormStage: TcxGridDBColumn;
    tvMoveFormStage_DT: TcxGridDBColumn;
    tvMoveFormAssignedTo: TcxGridDBColumn;
    tvDeviceRequest: TcxGridDBTableView;
    tvDeviceRequestID: TcxGridDBColumn;
    tvDeviceRequestReqDT: TcxGridDBColumn;
    tvDeviceRequestRequestedBy: TcxGridDBColumn;
    tvDeviceRequestRequest: TcxGridDBColumn;
    tvDeviceRequestDept: TcxGridDBColumn;
    tvDeviceRequestPhone_Num: TcxGridDBColumn;
    tvDeviceRequestIMEI_Num: TcxGridDBColumn;
    tvDeviceRequestEmail: TcxGridDBColumn;
    tvDeviceRequestDropBox: TcxGridDBColumn;
    tvDeviceRequestComet_Tracker: TcxGridDBColumn;
    tvDeviceRequestMobile_Plan: TcxGridDBColumn;
    tvDeviceRequestEmpPayDeduct: TcxGridDBColumn;
    tvDeviceRequestPhoneModelNum: TcxGridDBColumn;
    tvDeviceRequestPhoneCost: TcxGridDBColumn;
    tvDeviceRequestCostPerMonth: TcxGridDBColumn;
    tvDeviceRequestActivation_Tech: TcxGridDBColumn;
    tvDeviceRequestActivation_DT: TcxGridDBColumn;
    tvDeviceRequestEmail_Tech: TcxGridDBColumn;
    tvDeviceRequestEmail_DT: TcxGridDBColumn;
    tvDeviceRequestDropBox_Tech: TcxGridDBColumn;
    tvDeviceRequestDropBox_DT: TcxGridDBColumn;
    tvDeviceRequestComet_Tech: TcxGridDBColumn;
    tvDeviceRequestComet_DT: TcxGridDBColumn;
    tvDeviceRequestClosedDT: TcxGridDBColumn;
    tvDeviceRequestReqStage: TcxGridDBColumn;
    tvProject: TcxGridDBTableView;
    tvProjectID: TcxGridDBColumn;
    tvProjectRequestedBy: TcxGridDBColumn;
    tvProjectLoggedInBy: TcxGridDBColumn;
    tvProjectRequestedDate: TcxGridDBColumn;
    tvProjectDescription: TcxGridDBColumn;
    tvProjectType: TcxGridDBColumn;
    tvProjectCategory: TcxGridDBColumn;
    tvProjectRating: TcxGridDBColumn;
    tvProjectAssignedTo: TcxGridDBColumn;
    tvProjectAssignedDate: TcxGridDBColumn;
    tvProjectProcessBy: TcxGridDBColumn;
    tvProjectProcessDate: TcxGridDBColumn;
    tvProjectNextFollowUp: TcxGridDBColumn;
    tvProjectResolution: TcxGridDBColumn;
    tvProjectCloseDate: TcxGridDBColumn;
    tvProjectClosedBy: TcxGridDBColumn;
    tvProjectDays_OpenClosed: TcxGridDBColumn;
    tvProjectNewStage: TcxGridDBColumn;
    tvProjectReturnTrip: TcxGridDBColumn;
    tvProjectTimeSpent: TcxGridDBColumn;
    tvProjectLinkToFiles: TcxGridDBColumn;
    tvProjectProject: TcxGridDBColumn;
    lvHelpdesk: TcxGridLevel;
    tvMTO: TcxGridDBTableView;
    dsITMTO: TDataSource;
    tvMTOJobID: TcxGridDBColumn;
    tvMTOID: TcxGridDBColumn;
    tvMTOMTO_Started_By: TcxGridDBColumn;
    tvMTOMTO_Started_Date: TcxGridDBColumn;
    tvMTOMTO_Complete_By: TcxGridDBColumn;
    tvMTOMTO_Complete_Date: TcxGridDBColumn;
    tvMTOApproveMgr: TcxGridDBColumn;
    tvMTOMTO_Checked_By: TcxGridDBColumn;
    tvMTOMTO_Checked_Date: TcxGridDBColumn;
    tvMTOOrder_By: TcxGridDBColumn;
    tvMTOOrder_Date: TcxGridDBColumn;
    tvMTOReceived_By: TcxGridDBColumn;
    tvMTOReceived_Date: TcxGridDBColumn;
    tvMTOLinkToMTO: TcxGridDBColumn;
    tvMTOMTO_Notes: TcxGridDBColumn;
    tvMTOPartNum: TcxGridDBColumn;
    tvMTOPartDescription: TcxGridDBColumn;
    tvMTOManuf: TcxGridDBColumn;
    tvMTODist: TcxGridDBColumn;
    tvMTONotes: TcxGridDBColumn;
    tvMTOPONum: TcxGridDBColumn;
    tvMTOLink: TcxGridDBColumn;
    tvMTOCancelledDate: TcxGridDBColumn;
    btnMTO: TToolButton;
    N1: TMenuItem;
    tvHelpdeskEmail: TcxGridDBColumn;
    pmAcknowledged: TPopupMenu;
    Acknowledged1: TMenuItem;
    tvHelpdeskAssignedAcknowledged: TcxGridDBColumn;
    Requests1: TMenuItem;
    btnITDocs: TToolButton;
    ToolButton8: TToolButton;
    gbMTO: TGroupBox;
    edtMTOSearch: TEdit;
    btnMTOClear: TJvXPToolButton;
    cbITOnly: TCheckBox;
    tvMoveFormRequestedDT: TcxGridDBColumn;
    NotificationCenter1: TNotificationCenter;
    Timer1: TTimer;
    btnChecklists: TToolButton;
    tvHelpdeskFollowUpComments: TcxGridDBColumn;
    lvMTO: TcxGridLevel;
    lvDeviceRequest: TcxGridLevel;
    lvProject: TcxGridLevel;
    lvMove: TcxGridLevel;
    dsHelpdesk: TDataSource;
    dsMoveForm: TDataSource;
    tvMoveFormTargetMoveDate: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pmEmail: TPopupMenu;
    Email1: TMenuItem;
    cxStyleRepository1: TcxStyleRepository;
    styGreen: TcxStyle;
    styYellow: TcxStyle;
    styRed: TcxStyle;
    tvMoveFormDayToGo: TcxGridDBColumn;
    ToolButton9: TToolButton;
    btnITAssetsV2: TToolButton;
    dsNewHire: TDataSource;
    lvNewHire: TcxGridLevel;
    tvNewHire: TcxGridDBTableView;
    tvNewHireID: TcxGridDBColumn;
    tvNewHireRequestedBy: TcxGridDBColumn;
    tvNewHireMoveDate: TcxGridDBColumn;
    tvNewHireFirstName: TcxGridDBColumn;
    tvNewHireLastName: TcxGridDBColumn;
    tvNewHireDepartment: TcxGridDBColumn;
    tvNewHireTitle: TcxGridDBColumn;
    tvNewHireMoveTo: TcxGridDBColumn;
    tvNewHireMoveFrom: TcxGridDBColumn;
    tvNewHireDeskPhone: TcxGridDBColumn;
    tvNewHireMobilePhone: TcxGridDBColumn;
    tvNewHireiPad: TcxGridDBColumn;
    tvNewHireAndroidTablet: TcxGridDBColumn;
    tvNewHireCompReq_Standard: TcxGridDBColumn;
    tvNewHireCompReq_Eng: TcxGridDBColumn;
    tvNewHireCompApp_Standard: TcxGridDBColumn;
    tvNewHireCompApp_Adobe: TcxGridDBColumn;
    tvNewHireCompApp_Cabware: TcxGridDBColumn;
    tvNewHireCompApp_Acc: TcxGridDBColumn;
    tvNewHireCompApp_Notes: TcxGridDBColumn;
    tvNewHirePCTUID: TcxGridDBColumn;
    tvNewHirePCTUID_Tech: TcxGridDBColumn;
    tvNewHirePCTUID_DT: TcxGridDBColumn;
    tvNewHireMoveComp: TcxGridDBColumn;
    tvNewHireMoveComp_Tech: TcxGridDBColumn;
    tvNewHireMoveComp_DT: TcxGridDBColumn;
    tvNewHireUID: TcxGridDBColumn;
    tvNewHireUID_Pas: TcxGridDBColumn;
    tvNewHireUID_Tech: TcxGridDBColumn;
    tvNewHireUID_DT: TcxGridDBColumn;
    tvNewHireTeleNum: TcxGridDBColumn;
    tvNewHireTeleNum_Tech: TcxGridDBColumn;
    tvNewHireTeleNum_DT: TcxGridDBColumn;
    tvNewHireEmail: TcxGridDBColumn;
    tvNewHireEmail_Tech: TcxGridDBColumn;
    tvNewHireEmail_DT: TcxGridDBColumn;
    tvNewHireMobileNum: TcxGridDBColumn;
    tvNewHireMobileNum_Tech: TcxGridDBColumn;
    tvNewHireMobileNum_DT: TcxGridDBColumn;
    tvNewHireFaxNum: TcxGridDBColumn;
    tvNewHireFaxNum_Tech: TcxGridDBColumn;
    tvNewHireFaxNum_DT: TcxGridDBColumn;
    tvNewHireSysIDTag: TcxGridDBColumn;
    tvNewHireSysMonitorNum: TcxGridDBColumn;
    tvNewHireSys_Tech: TcxGridDBColumn;
    tvNewHireSys_DT: TcxGridDBColumn;
    tvNewHireTerm_DT: TcxGridDBColumn;
    tvNewHireStage: TcxGridDBColumn;
    tvNewHireStage_DT: TcxGridDBColumn;
    tvNewHireAssignedTo: TcxGridDBColumn;
    tvNewHireRequestedDT: TcxGridDBColumn;
    tvNewHireTargetMoveDate: TcxGridDBColumn;
    tvNewHireDayToGo: TcxGridDBColumn;
    tvNewHireITNotes: TcxGridDBColumn;
    Modules1: TMenuItem;
    Modules2: TMenuItem;
    IssueTypeAssignments1: TMenuItem;
    tvHelpdeskIssueType: TcxGridDBColumn;
    KPICategory1: TMenuItem;
    tvHelpdeskKPICategory: TcxGridDBColumn;
    pnlKPI: TPanel;
    lblDateRange: TcxLabel;
    btnDateRange: TButton;
    mKPI: TcxMemo;
    MainCategory1: TMenuItem;
    pmGroups: TPopupMenu;
    ExpandFirstGrouping1: TMenuItem;
    qryITMTO: TFDQuery;
    qryUserName: TFDQuery;
    qryKPI: TFDQuery;
    qryUnAssigned: TFDQuery;
    qryNewHire: TFDQuery;
    qryMoveForm: TFDQuery;
    qryHelpdeskAll: TFDQuery;
    qryHelpdeskCurrent: TFDQuery;
    qryGlobalSearch: TFDQuery;
    updAcknowledged: TFDCommand;
    updHelpdesk: TFDCommand;
    qryDeviceRequests: TFDQuery;
    dsDeviceRequests: TDataSource;
    qryProjects: TFDQuery;
    dsProjects: TDataSource;
    qryToBeAcknowledged: TFDQuery;
    dsToBeAcknowledged: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvHelpdeskDblClick(Sender: TObject);
    procedure btnAddNewRecordClick(Sender: TObject);
    procedure btnLoadRecordsClick(Sender: TObject);
    procedure tvHelpdeskCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnRefreshGridClick(Sender: TObject);
    procedure tvMoveFormDblClick(Sender: TObject);
    procedure tvDeviceRequestDblClick(Sender: TObject);
    procedure menuEmployeeClick(Sender: TObject);
    procedure tvHelpdeskEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure GetDaysBetween;
    procedure tvProjectCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvProjectDblClick(Sender: TObject);
    procedure tvProjectEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edtGlobalSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnGlobalClearClick(Sender: TObject);
    procedure TrayIcon1Click(Sender: TObject);
    procedure ApplicationEvents1Minimize(Sender: TObject);
    procedure tvMTOCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvMTOLinkToMTOGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvHelpdeskEmailPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tvMoveFormEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure Acknowledged1Click(Sender: TObject);
    procedure pmAcknowledgedPopup(Sender: TObject);
    procedure Requests1Click(Sender: TObject);
    procedure btnITDocsClick(Sender: TObject);
    procedure btnMTOClearClick(Sender: TObject);
    procedure edtMTOSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbITOnlyClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure btnChecklistsClick(Sender: TObject);
    procedure grdHelpdeskActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure Email1Click(Sender: TObject);
    procedure tvMoveFormTargetMoveDateStylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnITAssetsV2Click(Sender: TObject);
    procedure btnMTOClick(Sender: TObject);
    procedure tvNewHireDblClick(Sender: TObject);
    procedure Modules2Click(Sender: TObject);
    procedure KPICategory1Click(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure IssueTypeAssignments1Click(Sender: TObject);
    procedure MainCategory1Click(Sender: TObject);
    procedure ExpandFirstGrouping1Click(Sender: TObject);
    procedure tvMTOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMTODblClick(Sender: TObject);

  private
    { Private declarations }
    iRecordCount: Integer;
    function DefaultUser(const aUserID: String): String;
    function GetFirstName(const aUserID: string): String;
    procedure GlobalSearch(const aSearchText: String);
    procedure MTOSearch(const aSearchText: String);
    procedure ShowSuccessBalloon(const Mess: string);
    procedure RegisterFileType(FileExt: String; FileTypeDescription: String;
      ICONResourceFileFullPath: String; ApplicationFullPath: String;
      OnlyForCurrentUser: Boolean = true);
    function ToBeAcknowledged(): Boolean;
    procedure SendNotifications;
    procedure LaunchReports(const sFile: string);
    procedure GetKPI(const aStartDate, aEndDate: TDateTime);
  public
    { Public declarations }
    sID, sAction: String;
    BFlash: Boolean;
    StartDate, EndDate: TDateTime;
  end;

var
  frmHelpDesk: TfrmHelpDesk;

implementation

uses
  udmHelpDesk, uGridOperations, ufrmHelpDeskDEF, ufrmHelpDeskReport, uGasBinder,
  ufrmHelpDeskDeviceReq, ufrmHelpDeskMove, ufrmMTOItems, ComObj, ufrmRequests,
  ufrmITCheckList, uExecuteApp, ufrmHelpDeskNew, ufrmIssueTypes, ufrmKPICategories,
  ufrmDateRange, ufrmIssueTypeAssignments,ufrmMainCategory;

const
  olMailItem = 0;

{$R *.dfm}

procedure TfrmHelpDesk.Acknowledged1Click(Sender: TObject);
var
  iRecordID: Integer;
  sID: String;
begin
  inherited;
  iRecordID := tvHelpdesk.Controller.SelectedRecords[0].RecordIndex;
  sID := tvHelpdesk.DataController.GetValue(iRecordID, tvHelpdeskID.Index);
  updAcknowledged.ParamByName('ID').AsInteger := StrToIntDef(sID,0);
  updAcknowledged.Execute;
end;

procedure TfrmHelpDesk.ApplicationEvents1Minimize(Sender: TObject);
begin
  inherited;
  if not(gasBinder.UserID = 'DonH') then
  begin
    ShowWindow(Application.Handle, SW_HIDE);
    TrayIcon1.Visible := true;
    TrayIcon1.BalloonTitle := 'HelpDesk Monitor';
    TrayIcon1.BalloonHint := 'Monitoring Helpdesk Tickets';
    TrayIcon1.BalloonFlags := bfInfo;
    TrayIcon1.ShowBalloonHint;
    TrayIcon1.IconIndex := 17;
  end;
end;

procedure TfrmHelpDesk.btnAddNewRecordClick(Sender: TObject);
var
  frmHelpDeskDEF: TfrmHelpDeskDEF;
  frmHelpDeskMove: TfrmHelpDeskMove;
  frmHelpDeskNew: TfrmHelpDeskNew;
  frmHelpDeskDeviceReq: TfrmHelpDeskDeviceReq;
begin
  inherited;

  if grdHelpdesk.ActiveLevel = lvHelpdesk then
  begin
    frmHelpDeskDEF := TfrmHelpDeskDEF.Create(Self);
    try
      frmHelpDeskDEF.HelpdeskID := 0;
      frmHelpDeskDEF.UserID := gasBinder.UserID;
      frmHelpDeskDEF.ShowModal;
    finally
      frmHelpDeskDEF.Release;
    end
  end;

  if grdHelpdesk.ActiveLevel = lvMove then
  begin
    frmHelpDeskMove := TfrmHelpDeskMove.Create(Self);
    try
      frmHelpDeskMove.MoveID := 0;
      frmHelpDeskMove.UserID := gasBinder.UserID;
      frmHelpDeskMove.ShowModal;
    finally
      frmHelpDeskMove.Release;
    end
  end;

  if grdHelpdesk.ActiveLevel = lvNewHire then
  begin
    frmHelpDeskNew := TfrmHelpDeskNew.Create(Self);
    try
      frmHelpDeskNew.MoveID := 0;
      frmHelpDeskNew.UserID := gasBinder.UserID;
      frmHelpDeskNew.ShowModal;
    finally
      frmHelpDeskNew.Release;
    end
  end;

  if grdHelpdesk.ActiveLevel = lvDeviceRequest then
  begin
    frmHelpDeskDeviceReq := TfrmHelpDeskDeviceReq.Create(Self);
    try
      frmHelpDeskDeviceReq.Caller := 'Device Request';
      frmHelpDeskDeviceReq.DeviceRequestID := 0;
      frmHelpDeskDeviceReq.ShowModal;
    finally
      frmHelpDeskDeviceReq.Release;
    end
  end;

  btnRefreshGrid.Click;
end;

procedure TfrmHelpDesk.btnChecklistsClick(Sender: TObject);
var
  frmITCheckList: TfrmITCheckList;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmITCheckList := TfrmITCheckList.Create(Self);
  try
    frmITCheckList.ShowModal;
  finally
    frmITCheckList.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmHelpDesk.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  try
    frmDateRange := TfrmDateRange.Create(Self);

    frmDateRange.Top:= btnDateRange.Top + 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin
      StartDate := frmDateRange.dtStartDate;
      EndDate    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(StartDate) + #10#13 + 'End Date: ' + DateToStr(EndDate);
      GetKPI(StartDate,EndDate);
    end;
  finally
    FreeAndNil(frmDateRange);
  end;
end;

procedure TfrmHelpDesk.btnLoadRecordsClick(Sender: TObject);
begin
  inherited;

  if btnLoadRecords.Down then
  begin
    if not(qryHelpdeskAll.Active) then
      qryHelpdeskAll.Open;
    dsHelpdesk.DataSet := qryHelpdeskAll;
    btnLoadRecords.Hint := 'Load Open Help Desk Tickets';
  end
  else
  begin
    btnLoadRecords.Hint := 'Load All Help Desk Tickets';
    dsHelpdesk.DataSet := qryHelpdeskCurrent;
  end;
end;

procedure TfrmHelpDesk.btnMTOClearClick(Sender: TObject);
begin
  inherited;
  edtMTOSearch.Clear;
  dsHelpdesk.DataSet := qryHelpdeskCurrent;
end;

procedure TfrmHelpDesk.btnMTOClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmMTO.exe');
end;

procedure TfrmHelpDesk.cbITOnlyClick(Sender: TObject);
begin
  inherited;
  MTOSearch(edtMTOSearch.Text);
end;

function TfrmHelpDesk.DefaultUser(const aUserID: String): String;
begin
  Result := '';
  qryUserName.Close;
  qryUserName.ParamByName('UserID').AsString := gasBinder.UserID;
  qryUserName.Open;
  if qryUserName.RecordCount = 1 then
  begin
    Result := qryUserName.Fields[0].AsString;
  end;
  qryUserName.Close;
end;

procedure TfrmHelpDesk.edtGlobalSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    grdHelpdesk.ActiveLevel := lvHelpdesk;
    if (Length(edtGlobalSearch.Text) > 0) then
    begin
      GlobalSearch(edtGlobalSearch.Text);
    end
    else
    begin
      dsHelpdesk.DataSet := qryHelpdeskCurrent;
    end;
  end;
end;

procedure TfrmHelpDesk.edtMTOSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    grdHelpdesk.ActiveLevel := lvMTO;
    if (Length(edtMTOSearch.Text) > 0) then
    begin
      MTOSearch(edtMTOSearch.Text);
    end
    else
    begin
      dsHelpdesk.DataSet := qryHelpdeskCurrent;
    end;
  end;
end;

procedure TfrmHelpDesk.Email1Click(Sender: TObject);
var
  Outlook: OLEVariant;
  MailItem: Variant;
  iRecordID: Integer;
  Recipient, Body: string;
begin
  inherited;
  iRecordID := tvMoveForm.Controller.SelectedRecords[0].RecordIndex;
  Recipient := tvMoveForm.DataController.GetValue(iRecordID,
    tvMoveFormRequestedBy.Index);

  try
    Screen.Cursor := crHourGlass;
    try
      Outlook := GetActiveOleObject('Outlook.Application');
    except
      Outlook := CreateOleObject('Outlook.Application');
    end;
    MailItem := Outlook.CreateItem(olMailItem);
    MailItem.Recipients.Add(Recipient);
    MailItem.Subject := 'Move Request Received';
    Body := 'Your Move Request has been received and is being assigned.' +
      Char(13) + Char(13) + 'Regards,' + Char(13) +
      GetFirstName(gasBinder.UserID);
    MailItem.Body := Body;
    try
      MailItem.Display;
    except
      on E: Exception do
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmHelpDesk.ExpandFirstGrouping1Click(Sender: TObject);
var
  I: Integer;
  tvView: TcxGridDBTableView;
begin
  inherited;
  tvView := TcxGridDBTableView(grdHelpdesk.ActiveView);
  tvView.ViewData.Collapse(True);
  for I := tvView.ViewData.RowCount -1 downto 0 do
    if (not tvView.ViewData.Rows[I].IsData ) and (tvView.ViewData.Rows[I].AsGroupRow.GroupedColumn.GroupIndex = 0) then
      tvView.ViewData.Rows[I].Expand(False);
end;

procedure TfrmHelpDesk.FormCreate(Sender: TObject);
var
  sProgramName: string;
begin
  FormRev := '2.4l';
  inherited;
  TdxVisualRefinements.Reset;
  sProgramName := Application.ExeName;
  RegisterFileType('pctHelp', 'PCT Helpdesk Tickets', sProgramName,sProgramName, true);
  BFlash := False;
end;

procedure TfrmHelpDesk.FormShow(Sender: TObject);
var
  sUserName: string;
  hdFilter, mtoFilter: TcxFilterCriteriaItemList;
  threeMonths : TDateTime;
begin
  inherited;
  StartDate := StartOfTheWeek(Now);
  EndDate := EndOfTheWeek(Now);
  lblDateRange.Caption:= 'Start Date: ' + DateToStr(StartDate) + #10#13 + 'End Date: ' + DateToStr(EndDate);
  GetKPI(StartDate,EndDate);
  GetDaysBetween;

  threeMonths := Date - 90;
  threeMonths := StartOfTheMonth(threeMonths);

  sUserName := DefaultUser(gasBinder.UserID);

  if gasBinder.UserID = 'DavidT' then
  begin
    with tvHelpdesk.DataController.Filter do
    begin
      Clear;
      hdFilter := Root.AddItemList(fboOR);
      hdFilter.AddItem(tvHelpdeskAssignedTo, foEqual, sUserName, sUserName);
      hdFilter.AddItem(tvHelpdeskStage, foEqual, '1 - Requests',
        '1 - Requests');
      Active := true;
    end;
  end;

  with tvMoveForm.DataController.Filter do
  begin
    Root.Clear;
    Root.BoolOperatorKind := fboAnd;
    Root.AddItem(tvMoveFormStage, foNotEqual, '3 - Complete', '3 - Complete');
    Active := true;
  end;

  with tvNewHire.DataController.Filter do
  begin
    Root.Clear;
    Root.BoolOperatorKind := fboAnd;
    Root.AddItem(tvNewHireStage, foNotEqual, '3 - Complete', '3 - Complete');
    Active := true;
  end;

  with tvMTO.DataController.Filter do
  begin
    Root.Clear;
    mtoFilter := Root.AddItemList(fboAnd);
    mtoFilter.AddItem(tvMTOCancelledDate, foEqual, NULL, 'Not Cancelled');
    mtoFilter := mtoFilter.AddItemList(fboOR);
    mtoFilter.AddItem(tvMTOMTO_Started_Date, foGreaterEqual, threeMonths,
      DateToStr(threeMonths));
    mtoFilter.AddItem(tvMTOMTO_Started_Date, foEqual, NULL, 'NULL');
    Active := true;
  end;

  with tvProject.DataController.Filter do
  begin
    Root.Clear;
    Root.BoolOperatorKind := fboAnd;
    Root.AddItem(tvProjectNewStage, foNotEqual, '4 - Closed', '4 - Closed');
    Active := true;
  end;

  ToolBar1.SetFocus;
  btnExpandAll.Click;

  SaveGridToRegistry(tvHelpdesk);
  SaveGridToRegistry(tvMoveForm);
  SaveGridToRegistry(tvDeviceRequest);
  SaveGridToRegistry(tvProject);
  SaveGridToRegistry(tvProject);

  qryHelpdeskCurrent.Close;
  qryHelpdeskCurrent.Open;
  tvHelpdesk.DataController.Groups.FullExpand;
end;

procedure TfrmHelpDesk.GetDaysBetween;
begin
  updHelpdesk.Execute();
end;

function TfrmHelpDesk.GetFirstName(const aUserID: string): String;
begin
  Result := '';
  qryUserName.Close;
  qryUserName.ParamByName('UserID').AsString := gasBinder.UserID;
  qryUserName.Open;
  if qryUserName.RecordCount = 1 then
  begin
    Result := qryUserName.Fields[1].AsString;
  end;
  qryUserName.Close;
end;

procedure TfrmHelpDesk.GetKPI(const aStartDate, aEndDate: TDateTime);
begin
  qryKPI.Close;
  qryKPI.ParamByName('StartDate').AsDateTime := aStartDate;
  qryKPI.ParamByName('EndDate').AsDateTime := aEndDate;
  qryKPI.Open;
  mKPI.Lines.Clear;
  mKPI.Lines.Append('Tickets Requested: '+ IntToStr(qryKPI.FieldByName('RequestedCount').AsInteger));
  mKPI.Lines.Append('Tickets Closed: '+ IntToStr(qryKPI.FieldByName('ClosedCount').AsInteger));

  mKPI.SetFocus;
  mKPI.SelStart:= 0;
  mKPI.InnerControl.Perform(EM_SCROLLCARET, 0,0);

  qryKPI.Close;
end;

procedure TfrmHelpDesk.GlobalSearch(const aSearchText: String);
begin
  Screen.Cursor := crHourGlass;
  qryGlobalSearch.Close;
  try
    qryGlobalSearch.ParamByName('Search').AsString := aSearchText;
    qryGlobalSearch.Open;
  finally
    dsHelpdesk.DataSet := qryGlobalSearch;
    Screen.Cursor := crDefault;
  end;
  btnExpandAll.Click;
end;

procedure TfrmHelpDesk.tvDeviceRequestDblClick(Sender: TObject);
var
  frmHelpDeskDeviceReq: TfrmHelpDeskDeviceReq;
  iRecordID: Integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvDeviceRequest.Controller.SelectedRecords[0].RecordIndex;
  frmHelpDeskDeviceReq := TfrmHelpDeskDeviceReq.Create(Self);
  try
    frmHelpDeskDeviceReq.DeviceRequestID := tvDeviceRequest.DataController.GetValue(iRecordID, tvDeviceRequestID.Index);
    frmHelpDeskDeviceReq.Caller := 'Help Desk Mobile';
    frmHelpDeskDeviceReq.ShowModal;
  finally
    frmHelpDeskDeviceReq.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmHelpDesk.tvHelpdeskCustomDrawColumnHeader
  (Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmHelpDesk.tvHelpdeskDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmHelpDeskDEF : TfrmHelpDeskDEF;
begin
  inherited;
  if tvHelpdesk.Controller.SelectedRecordCount < 1 then exit;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvHelpdesk.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tvHelpdesk.DataController.GetValue(iRecordID, tvHelpdeskID.Index));
      frmHelpDeskDEF := TfrmHelpDeskDEF.Create(Self);
      try
        frmHelpDeskDEF.HelpdeskID := StrToIntDef(sID,0);
        frmHelpDeskDEF.UserID := gasBinder.UserID;
        frmHelpDeskDEF.ShowModal;
      finally
        frmHelpDeskDEF.Release;
        btnRefreshGrid.Click;
      end;
    end;
  end;
end;

procedure TfrmHelpDesk.tvHelpdeskEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (AItem = tvHelpdeskLinkToFiles) or (AItem = tvHelpdeskEmail) then
    AAllow := true
  else
    AAllow := False;
end;

procedure TfrmHelpDesk.tvHelpdeskEmailPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  Outlook: OLEVariant;
  MailItem: Variant;
  iRecordID: Integer;
  Recipient, Body: string;
begin
  inherited;
  iRecordID := tvHelpdesk.Controller.SelectedRecords[0].RecordIndex;
  Recipient := tvHelpdesk.DataController.GetValue(iRecordID,
    tvHelpdeskRequestedBy.Index);

  try
    Screen.Cursor := crHourGlass;
    try
      Outlook := GetActiveOleObject('Outlook.Application');
    except
      Outlook := CreateOleObject('Outlook.Application');
    end;
    MailItem := Outlook.CreateItem(olMailItem);
    MailItem.Recipients.Add(Recipient);
    MailItem.Subject := 'Helpdesk Request Received';
    Body := 'Your Helpdesk Request has been received and is being assigned.' +
      Char(13) + Char(13) + 'Regards,' + Char(13) +
      GetFirstName(gasBinder.UserID);
    MailItem.Body := Body;
    try
      MailItem.Display;
    except
      on E: Exception do
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmHelpDesk.tvMTOCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmHelpDesk.tvMTODblClick(Sender: TObject);
var
  frmMTOItems: TfrmMTOItems;
  iRecordID: Integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvMTO.Controller.SelectedRecords[0].RecordIndex;
  frmMTOItems := TfrmMTOItems.Create(Self);
  try
    frmMTOItems.MTOID := StrToIntDef(VarToStr(tvMTO.DataController.GetValue(iRecordID,tvMTOID.Index)),0);
    frmMTOItems.JobID := StrToIntDef(VarToStr(tvMTO.DataController.GetValue(iRecordID,tvMTOJobID.Index)),0);
    frmMTOItems.Caller := 'IT';
    frmMTOItems.ShowModal;
  finally
    frmMTOItems.Release;
    qryITMTO.Close;
    qryITMTO.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmHelpDesk.tvMTOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvMTOMTO_Notes) or (AItem = tvMTONotes) then AAllow := True;
end;

procedure TfrmHelpDesk.tvMTOLinkToMTOGetDisplayText
  (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

procedure TfrmHelpDesk.tvNewHireDblClick(Sender: TObject);
var
  iRecordID: Integer;
  frmHelpDeskNew: TfrmHelpDeskNew;
begin
  inherited;
  iRecordID := tvNewHire.Controller.SelectedRecords[0].RecordIndex;

  frmHelpDeskNew := TfrmHelpDeskNew.Create(Self);
  try
    frmHelpDeskNew.UserID := gasBinder.UserID;
    frmHelpDeskNew.MoveID := tvNewHire.DataController.GetValue(iRecordID,tvNewHireID.Index);
    frmHelpDeskNew.ShowModal;
  finally
    frmHelpDeskNew.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmHelpDesk.tvMoveFormDblClick(Sender: TObject);
var
  iRecordID: Integer;
  frmHelpDeskMove: TfrmHelpDeskMove;
begin
  inherited;
  iRecordID := tvMoveForm.Controller.SelectedRecords[0].RecordIndex;

   frmHelpDeskMove := TfrmHelpDeskMove.Create(Self);
  try
    frmHelpDeskMove.UserID := gasBinder.UserID;
    frmHelpDeskMove.MoveID := tvMoveForm.DataController.GetValue(iRecordID,tvMoveFormID.Index);
    frmHelpDeskMove.ShowModal;
  finally
    frmHelpDeskMove.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmHelpDesk.tvMoveFormEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmHelpDesk.tvMoveFormTargetMoveDateStylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  DaysToGo: TcxCustomGridTableItem;
  sDays: String;
  iDays: Integer;
begin
  inherited;
  DaysToGo := (Sender as TcxGridDBTableView).GetColumnByFieldName('DaysToGo');
  sDays := VarToStr(ARecord.Values[DaysToGo.Index]);

  if Length(sDays) <> 0 then
  begin
    iDays := StrToIntDef(sDays, -1);
    if iDays <= 0 then
      AStyle := styRed
    else if iDays <= 3 then
      AStyle := styYellow
    else if iDays > 3 then
      AStyle := styGreen;
  end;
end;

procedure TfrmHelpDesk.grdHelpdeskActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  btnLoadRecords.Enabled := False;

{$REGION 'Helpdesk'}
  if ALevel = lvHelpdesk then
  begin
    gbSearch.Visible := true;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Help Desk Tickets';
    btnLoadRecords.Enabled := true;

    if btnLoadRecords.Down then
    begin
      qryHelpdeskCurrent.Close;
      if not(qryHelpdeskAll.Active) then
      begin
        qryHelpdeskAll.Open;
      end;
    end
    else
    begin
      qryHelpdeskAll.Close;
      if not(qryHelpdeskCurrent.Active) then
      begin
        qryHelpdeskCurrent.Open;
      end;
    end;
    tvHelpdesk.DataController.Groups.FullExpand;
  end;
{$ENDREGION}

{$REGION 'Move'}
  if ALevel = lvMove then
  begin
    dxComponentPrinter1Link1.ReportTitle.Text := 'Move Form Requests';

    if not(qryMoveForm.Active) then
      qryMoveForm.Open;

    tvMoveForm.DataController.Groups.FullExpand;
  end;
{$ENDREGION}

{$REGION 'New'}
  if ALevel = lvNewHire then
  begin
    dxComponentPrinter1Link1.ReportTitle.Text := 'New Hire Form Requests';

    if not(qryNewHire.Active) then
      qryNewHire.Open;

    tvNewHire.DataController.Groups.FullExpand;
  end;
{$ENDREGION}

{$REGION 'Device Request'}
  if ALevel = lvDeviceRequest then
  begin
    dxComponentPrinter1Link1.ReportTitle.Text := 'Mobile Device Requests';

    qryDeviceRequests.Close;
    qryDeviceRequests.Open();
    tvDeviceRequest.DataController.Groups.FullExpand;
  end;
{$ENDREGION}

{$REGION 'Project'}
  if ALevel = lvProject then
  begin
    dxComponentPrinter1Link1.ReportTitle.Text := 'Projects';
    qryProjects.Close;
    qryProjects.Open();
    tvProject.DataController.Groups.FullExpand;
  end;
{$ENDREGION}

{$REGION 'TMO'}
  if ALevel = lvMTO then
  begin
    btnMTO.Visible := true;
    gbMTO.Visible := true;

    dxComponentPrinter1Link1.ReportTitle.Text := 'IT MTO';

    MTOSearch('');
    tvMTO.DataController.Groups.FullExpand;
  end;
{$ENDREGION}

end;

procedure TfrmHelpDesk.IssueTypeAssignments1Click(Sender: TObject);
var
  frmIssueTypeAssignments: TfrmIssueTypeAssignments;
begin
  inherited;
  frmIssueTypeAssignments := TfrmIssueTypeAssignments.Create(Self);
  try
    frmIssueTypeAssignments.ShowModal;
  finally
    frmIssueTypeAssignments.Release;
  end;
end;

procedure TfrmHelpDesk.KPICategory1Click(Sender: TObject);
var
  frmKPICategories: TfrmKPICategories;
begin
  inherited;
  frmKPICategories := TfrmKPICategories.Create(Self);
  try
    frmKPICategories.ShowModal;
  finally
    frmKPICategories.Release;
  end;
end;

procedure TfrmHelpDesk.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmHelpDesk.MainCategory1Click(Sender: TObject);
var
  frmMainCategory: TfrmMainCategory;
begin
  inherited;
  frmMainCategory := TfrmMainCategory.Create(Self);
  try
    frmMainCategory.ShowModal;
  finally
    frmMainCategory.Release;
  end;
end;

procedure TfrmHelpDesk.tvProjectCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmHelpDesk.tvProjectDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  if tvProject.Controller.SelectedRecordCount < 1 then exit;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvProject.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tvProject.DataController.GetValue(iRecordID, tvProjectID.Index));
      frmHelpDeskDEF := TfrmHelpDeskDEF.Create(Self);
      try
        frmHelpDeskDEF.HelpdeskID := StrToIntDef(sID,0);
        frmHelpDeskDEF.UserID := gasBinder.UserID;
        frmHelpDeskDEF.ShowModal;
      finally
        frmHelpDeskDEF.Free;
        btnRefreshGrid.Click;
      end;
    end;
  end;
end;

procedure TfrmHelpDesk.tvProjectEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvProjectLinkToFiles then
    AAllow := true;
end;

procedure TfrmHelpDesk.btnGlobalClearClick(Sender: TObject);
begin
  inherited;
  edtGlobalSearch.Clear;
  dsHelpdesk.DataSet := qryHelpdeskCurrent;
end;

procedure TfrmHelpDesk.btnITAssetsV2Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmITAssetsV2.exe');
end;

procedure TfrmHelpDesk.menuEmployeeClick(Sender: TObject);
var
  frmHelpDeskReport: TfrmHelpDeskReport;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmHelpDeskReport := TfrmHelpDeskReport.Create(Self);
  try
    frmHelpDeskReport.ShowModal;
  finally
    frmHelpDeskReport.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmHelpDesk.Modules2Click(Sender: TObject);
var
  frmIssueTypes : TfrmIssueTypes;
begin
  inherited;
  frmIssueTypes := TfrmIssueTypes.Create(Self);
  try
    frmIssueTypes.ShowModal;
  finally
    frmIssueTypes.Release;
  end;
end;

procedure TfrmHelpDesk.MTOSearch(const aSearchText: String);
var
  sITOnly: String;
begin
  Screen.Cursor := crSQLWait;
  if cbITOnly.Checked then
    sITOnly := 'Y'
  else
    sITOnly := 'N';

  qryITMTO.Close;
  qryITMTO.ParamByName('SEARCH').AsString := aSearchText;
  qryITMTO.ParamByName('ITOnly').AsString := sITOnly;
  qryITMTO.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmHelpDesk.btnRefreshGridClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    ShowStatusMsg('Last Grid Refresh at ' + FormatDateTime('H:MM AM/PM',
      Time) + ' ');
    if (tvHelpdesk.DataController.RecordCount > iRecordCount) and
      (iRecordCount <> 0) then
    begin
      FlashWindow(frmHelpDesk.Handle, true);
      ShowSuccessBalloon('New Helpdesk Request');
    end;
    iRecordCount := (tvHelpdesk.DataController.RecordCount);

    if ToBeAcknowledged then
    begin
      // FlashWindow(frmHelpDesk.Handle, True);
      // ShowSuccessBalloon('Please Acknowledge Assigned');
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmHelpDesk.pmAcknowledgedPopup(Sender: TObject);
var
  iRecordID: Integer;
  sAssignedTo: String;
begin
  inherited;
  iRecordID := tvHelpdesk.Controller.SelectedRecords[0].RecordIndex;
  sAssignedTo := VarToStr(tvHelpdesk.DataController.GetValue(iRecordID,
    tvHelpdeskAssignedTo.Index));
  Acknowledged1.Enabled := sAssignedTo = DefaultUser(gasBinder.UserID);
end;

procedure TfrmHelpDesk.RegisterFileType(FileExt, FileTypeDescription,
  ICONResourceFileFullPath, ApplicationFullPath: String;
  OnlyForCurrentUser: Boolean);
var
  R: TRegistry;
begin
  R := TRegistry.Create;
  try
    if OnlyForCurrentUser then
      R.RootKey := HKEY_CURRENT_USER
    else
      R.RootKey := HKEY_LOCAL_MACHINE;

    // The following code doesn’t raise exceptions if the
    // registry key cannot be created or opened for sake of
    // simplicity. Your production code should check all the IFs

    if R.OpenKey('\Software\Classes\.' + FileExt, true) then
    begin
      R.WriteString('', FileExt + 'File');
      if R.OpenKey('\Software\Classes\' + FileExt + 'File', true) then
      begin
        R.WriteString('', FileTypeDescription);
        if R.OpenKey('\Software\Classes\' + FileExt + 'File\DefaultIcon', true)
        then
        begin
          R.WriteString('', ICONResourceFileFullPath);
          if R.OpenKey('\Software\Classes\' + FileExt +
            'File\shell\open\command', true) then
            R.WriteString('', ApplicationFullPath + ' "key=pctToday" "user=' +
              gasBinder.UserID + '" "%1"');
        end;
      end;
    end;
  finally
    R.Free;
  end;
end;

procedure TfrmHelpDesk.Requests1Click(Sender: TObject);
begin
  inherited;
  try
    if frmRequests = nil then
      frmRequests := TfrmRequests.Create(Self);
    frmRequests.UserID := gasBinder.UserID;
    frmRequests.ShowModal;
  finally
    frmRequests.Free;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmHelpDesk.SendNotifications;
var
  MyNotification: TNotification;
begin

{$IFDEF MSWINDOWS}
  if not TOSVersion.Check(6, 2) then // Windows 8
  begin
    exit;
  end;
{$ENDIF MSWINDOWS}
  qryUnAssigned.Close;
  qryUnAssigned.Open;
  if qryUnAssigned.FieldByName('UnAssigned').AsInteger > 0 then
  begin
    MyNotification := NotificationCenter1.CreateNotification;
    try

      MyNotification.Name := 'Helpdesk Notification';
      MyNotification.Title := 'Unassigned Helpdesk Tickets';
      MyNotification.AlertBody := 'There are ' +
        IntToStr(qryUnAssigned.FieldByName('UnAssigned').AsInteger) +
        ' unassigned Helpdesk Tickets';
      NotificationCenter1.PresentNotification(MyNotification);
    finally
      MyNotification.Free;
    end;
  end;
end;

procedure TfrmHelpDesk.ShowSuccessBalloon(const Mess: string);
begin
  if TrayIcon1.Visible then
  begin
    if Mess = 'New Helpdesk Request' then
      TrayIcon1.IconIndex := 18
    else
      TrayIcon1.IconIndex := 17;

    TrayIcon1.BalloonFlags := bfInfo;
    TrayIcon1.BalloonTitle := Mess;
    TrayIcon1.BalloonHint := 'Click Icon to Open';
    TrayIcon1.ShowBalloonHint;
  end;
  TrayIcon1.Refresh;
  // Application.ProcessMessages;
end;

procedure TfrmHelpDesk.Timer1Timer(Sender: TObject);
begin
  inherited;
  SendNotifications;
end;

function TfrmHelpDesk.ToBeAcknowledged: Boolean;
begin
  Result := False;
  qryToBeAcknowledged.Close;
  qryToBeAcknowledged.ParamByName('UserID').AsString := gasBinder.UserID;
  qryToBeAcknowledged.Open();
  if (qryToBeAcknowledged.RecordCount = 1) and
    (qryToBeAcknowledged.FieldByName('ToBeAcknowledged').AsInteger > 0) then
  begin
    Result := true;
  end;
  qryToBeAcknowledged.Close;
end;

procedure TfrmHelpDesk.btnITDocsClick(Sender: TObject);
begin
  inherited;
  ShellExecute(Application.Handle, nil, 'explorer.exe',
    PChar('\\Pct-fs1\it$\Documents'), nil, SW_NORMAL);
end;

procedure TfrmHelpDesk.TrayIcon1Click(Sender: TObject);
begin
  inherited;
  TrayIcon1.Visible := False;
  WindowState := wsNormal;
  SetWindowPos(Handle, HWND_TOPMOST, 0, 0, 0, 0, SWP_NOSIZE or SWP_NOMOVE);
  SetWindowPos(Handle, HWND_NOTOPMOST, 0, 0, 0, 0, SWP_NOSIZE or SWP_NOMOVE);
  ShowWindow(Application.Handle, SW_SHOWNORMAL);
end;

end.
