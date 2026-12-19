unit ufrmScoreCardWorkorderList;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, upctsecureform, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ToolWin, dxSkinsCore, cxGraphics, cxDropDownEdit, cxDBEdit,
  cxMemo, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxCalendar,
  StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCheckBox, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxDBLookupComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxLookAndFeelPainters, cxButtons, cxCurrencyEdit, cxHyperLinkEdit,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPSContainerLnk, ADODB, cxLookAndFeels, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPSLbxLnk, System.UITypes, System.StrUtils, dxPScxExtDBEditorLnks,
  dxPSPrVwAdv, dxPSPrVwRibbon, dxUIAClasses;

type
  TfrmScoreCardWorkorderList = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    pnlScheduling: TJvCaptionPanel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    edPlannedInstallDate: TcxDBDateEdit;
    edDriver: TcxDBTextEdit;
    edShipped: TcxDBDateEdit;
    edSiteReady: TcxDBDateEdit;
    edCommittedDelivery: TcxDBDateEdit;
    edCommCabInst: TcxDBDateEdit;
    edInstallCrew: TcxDBComboBox;
    edRegion: TcxDBTextEdit;
    edMfgStart: TcxDBDateEdit;
    edJobName: TcxDBTextEdit;
    edJobLocation: TcxDBTextEdit;
    edLFSizeFinal: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edJobnum: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    pnlDelivery: TJvCaptionPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    edDelComplete: TcxDBDateEdit;
    edDelScore: TcxDBComboBox;
    edDelReason: TcxDBMemo;
    pnlWorkorders: TJvCaptionPanel;
    grdWorkorders: TcxGrid;
    tvWorkorders: TcxGridDBTableView;
    lvWorkorders: TcxGridLevel;
    tvWorkordersWONum: TcxGridDBColumn;
    tvWorkordersType: TcxGridDBColumn;
    tvWorkordersReceived: TcxGridDBColumn;
    tvWorkordersEngineered: TcxGridDBColumn;
    tvWorkordersManufactured: TcxGridDBColumn;
    tvWorkordersFinished: TcxGridDBColumn;
    tvWorkordersCompleted: TcxGridDBColumn;
    tvWorkordersCrew_Delivery: TcxGridDBColumn;
    tvWorkordersCrew_Install: TcxGridDBColumn;
    tvWorkordersCrew_Tech: TcxGridDBColumn;
    tvWorkordersWO_Commit_Delivery: TcxGridDBColumn;
    tvWorkordersWO_Commit_Install: TcxGridDBColumn;
    tvWorkordersWO_Delivery_Complete: TcxGridDBColumn;
    tvWorkordersWO_Install_Complete: TcxGridDBColumn;
    tvWorkordersWO_LoggedInBy: TcxGridDBColumn;
    tvWorkordersWO_LoggedInDate: TcxGridDBColumn;
    tvWorkordersMissing_Items: TcxGridDBColumn;
    tvWorkordersMissing_Comments: TcxGridDBColumn;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    btnAddDelivery: TcxButton;
    Label2: TLabel;
    edDelLoggedIn: TcxDBDateEdit;
    Label1: TLabel;
    edDelLoggedBy: TcxDBTextEdit;
    pnlInstall: TJvCaptionPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label29: TLabel;
    edInstallScorecardDate: TcxDBDateEdit;
    edInstSCore: TcxDBComboBox;
    edInstReason: TcxDBMemo;
    edInstLoggedIn: TcxDBDateEdit;
    edInstLoggedBy: TcxDBTextEdit;
    pnlPunch: TJvCaptionPanel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    edPunchComplete: TcxDBDateEdit;
    edPunchScore: TcxDBComboBox;
    edPunchReason: TcxDBMemo;
    edPunchLoggedIn: TcxDBDateEdit;
    edPunchLoggedBy: TcxDBTextEdit;
    pnlReWork: TJvCaptionPanel;
    grdRework: TcxGrid;
    tvRework: TcxGridDBTableView;
    lvRework: TcxGridLevel;
    tvReworkErrorID: TcxGridDBColumn;
    tvReworkWonum: TcxGridDBColumn;
    tvReworkMainDept: TcxGridDBColumn;
    tvReworkSubDept: TcxGridDBColumn;
    tvReworkMainItem: TcxGridDBColumn;
    tvReworkMainError: TcxGridDBColumn;
    tvReworkErrorCost: TcxGridDBColumn;
    tvReworkErrorComments: TcxGridDBColumn;
    tvReworkActionTaken: TcxGridDBColumn;
    tvReworkLoginDate: TcxGridDBColumn;
    tvReworkLoginBy: TcxGridDBColumn;
    tvReworkErrorEntryCompleteDate: TcxGridDBColumn;
    tvReworkErrorDocLink: TcxGridDBColumn;
    tvReworkErrorCompleteDate: TcxGridDBColumn;
    tvReworkReviewCompleteDate: TcxGridDBColumn;
    tvReworkAwarnessCompleteDate: TcxGridDBColumn;
    btnAddInstall: TcxButton;
    btnAddPunch: TcxButton;
    edDelMissingComments: TcxDBMemo;
    Label35: TLabel;
    Label36: TLabel;
    edInstMissingComments: TcxDBMemo;
    Label37: TLabel;
    edPunchMissingComments: TcxDBMemo;
    brnMTO: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    btnDoors: TToolButton;
    ToolButton5: TToolButton;
    pmEmailInstalled: TPopupMenu;
    ViewRecipients1: TMenuItem;
    qryEmailList: TADODataSet;
    cmdSendEmail: TADOCommand;
    pnlScorecard: TPanel;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    btnErrors: TcxButton;
    cmdInsertWorkOrder: TADOCommand;
    cmdUpdateScorecard: TADOCommand;
    tvWorkordersID: TcxGridDBColumn;
    cmdJobPunchInst: TADOCommand;
    qryFindError: TADODataSet;
    cbDelSales: TcxDBCheckBox;
    cbDelMfg: TcxDBCheckBox;
    cbDelOS: TcxDBCheckBox;
    cbInstSales: TcxDBCheckBox;
    cbInstMfg: TcxDBCheckBox;
    cbInstOS: TcxDBCheckBox;
    cbInstVendor: TcxDBCheckBox;
    cbPunchSales: TcxDBCheckBox;
    cbPunchMfg: TcxDBCheckBox;
    cbPunchOS: TcxDBCheckBox;
    cbPunchCust: TcxDBCheckBox;
    cbPunchVendor: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure tvWorkordersDblClick(Sender: TObject);
    procedure tvReworkErrorDocLinkGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvReworkDblClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnAddDeliveryClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure cbDelSalesClick(Sender: TObject);
    procedure cbDelMfgClick(Sender: TObject);
    procedure cbDelOSClick(Sender: TObject);
    procedure tvReworkEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure brnMTOClick(Sender: TObject);
    procedure btnAddInstallClick(Sender: TObject);
    procedure btnDoorsClick(Sender: TObject);
    procedure btnAddPunchClick(Sender: TObject);
    procedure edDelScorePropertiesCloseUp(Sender: TObject);
    procedure edInstSCorePropertiesCloseUp(Sender: TObject);
    procedure edPunchScorePropertiesCloseUp(Sender: TObject);
    procedure cbInstSalesClick(Sender: TObject);
    procedure cbInstMfgClick(Sender: TObject);
    procedure cbInstOSClick(Sender: TObject);
    procedure cbPunchSalesClick(Sender: TObject);
    procedure cbPunchMfgClick(Sender: TObject);
    procedure cbPunchOSClick(Sender: TObject);
    procedure edDelReasonPropertiesEditValueChanged(Sender: TObject);
    procedure edDelScorePropertiesEditValueChanged(Sender: TObject);
    procedure edInstSCorePropertiesEditValueChanged(Sender: TObject);
    procedure edPunchScorePropertiesEditValueChanged(Sender: TObject);
    procedure btnErrorsClick(Sender: TObject);
    procedure edPunchCompletePropertiesCloseUp(Sender: TObject);
    procedure cbPunchCustPropertiesEditValueChanged(Sender: TObject);
    procedure ViewRecipients1Click(Sender: TObject);
    procedure tvWorkordersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cbInstVendorClick(Sender: TObject);
    procedure cbPunchVendorClick(Sender: TObject);
  private
    FBarCodePrinter: String;
    FWorkOrderPrinter: String;
    FMainDept: String;
    function GetInstalledRecipients(const aJobID: integer): TStringList;
    procedure SendInternalInstallEmail(const aInstalled: String);
    procedure SetBarCodePrinter(const Value: String);
    procedure SetWorkOrderPrinter(const Value: String);
    function GetNextWONumber(): integer;
    procedure CreateWorkOrder(const aClass, aType: String; const aTarget: TDateTime);
    { Private declarations }
  public
    { Public declarations }
    sJobID, sWoNum , sJobNum, sPart, sCaller : String;
    bScoreDel, bScoreInst, bScorePunch, bDelSales, bDelMfg, bDelOS : Boolean;
    bInstSales, bInstMfg, bInstOS, bPunchSales, bPunchMfg, bPunchOS : Boolean;
    bInstVendor, bPunchVendor: boolean;
    iDelCount : Integer;
    property WorkOrderPrinter: String read FWorkOrderPrinter write SetWorkOrderPrinter;
    property BarCodePrinter: String read FBarCodePrinter write SetBarCodePrinter;
  end;

var
  frmScoreCardWorkorderList: TfrmScoreCardWorkorderList;

implementation

uses
  udmScorecard, ufrmDeliveryScorecard, ufrmDelScoreForm, udmErrors,
  ufrmErrorDataEntry1, uGasBinder, uHandleQuotes, ufrmDoorOrders,
  ufrmWorkOrderForm, ufrmMTOItems;

{$R *.dfm}

procedure TfrmScoreCardWorkorderList.btnCancelClick(Sender: TObject);
begin
  dmScorecard.qryInstall.Cancel;
  dmScorecard.qryDelScorecard.Cancel;
  dmScorecard.qryInstScorecard.Cancel;
  dmScorecard.qryPunchScorecard.Cancel;
  dmScorecard.qryWorkorders.Cancel;
  dmScorecard.qryRework.Cancel;
end;

procedure TfrmScoreCardWorkorderList.btnDoorsClick(Sender: TObject);
begin
  //MessageDlg('Door order panel coming soon...', mtWarning, [mbOK], 0);
  try
  if not Assigned(frmDoorOrders) then
      frmDoorOrders := TfrmDoorOrders.Create(Self);

    with frmDoorOrders do
    begin
      sJobID  := self.sJobID;
      ShowModal;
    end;
  finally
    FreeandNil(frmDoorOrders);
  end;

end;

procedure TfrmScoreCardWorkorderList.btnErrorsClick(Sender: TObject);
var
  sSql, errWONum : String;
  iRecordID: integer;
begin
  if tvWorkorders.Controller.SelectedRecordCount < 1 then
  begin
    MessageDlg('Please select a Work Order.', mtInformation, [mbOK], 0);
    exit;
  end;

  iRecordID :=  tvWorkorders.Controller.SelectedRecords[0].RecordIndex;
  errWOnum := VarToStr(tvWorkorders.DataController.GetValue(iRecordID, tvWorkordersWONum.Index));

  if (MessageDlg('Create a Company Error for WO# '+errWONum+'?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    Screen.Cursor := crSQLWait;
    sSql :=
      'INSERT INTO CompanyErrors (pcJobDataID, JobNum, WONum, Part, LoginBy, LoginDate, PunchList) '+
      ' VALUES('''+sJobID+''', '''+
          edJobNum.Text+''', '''+
          errWONum+''', '''+
          edPart.Text+''', '''+
          gasbinder.UserID+''', '''+
          DateTimeToStr(Now)+''', ''1'' )';
    dmScorecard.ADOCommand1.CommandText := sSql;
    dmScorecard.ADOCommand1.Execute;

    dmScorecard.qryRework.Close;
    dmScorecard.qryRework.Open;
    Screen.Cursor := crDefault;
    Toolbar1.SetFocus;
  end;
end;

procedure TfrmScoreCardWorkorderList.btnPostClick(Sender: TObject);
var
  sErrorCount:String;
begin
  Toolbar1.SetFocus;

  //POST TO JOBS and SCORECARD table
  with dmScorecard.qryInstall do
  begin
    Edit;
    Post;
  end;
  with dmScorecard.qryDelScorecard do
  begin
    Edit;
    Post;
  end;
  with dmScorecard.qryInstScorecard do
  begin
    Edit;
    Post;
  end;
  with dmScorecard.qryPunchScorecard do
  begin
    Edit;
    Post;
  end;

  //UPDATE COMPANY SCORECARD %
  if edDelScore.Text = 'Yes' then
  begin
    dmScorecard.ADOCommand1.CommandText :=
      'UPDATE Scorecards '+
      '  SET CompletePercent = 1, '+
      '    Percent_Sales = 1, '+
      '    Percent_Mfg = 1, '+
      '    Percent_OS = 1 '+
      'WHERE KeyID = '''+sJobID+''' and Type = ''Delivery'' ';
    dmScorecard.ADOCommand1.Execute;
  end
  else
  if edDelScore.Text = 'No' then
  begin
    dmScorecard.ADOCommand1.CommandText :=
      'UPDATE Scorecards '+
      '  SET CompletePercent = 0 '+
      'WHERE KeyID = '''+sJobID+''' and Type = ''Delivery'' ';
    dmScorecard.ADOCommand1.Execute;
  end;

  if edInstScore.Text = 'Yes' then
  begin
    dmScorecard.ADOCommand1.CommandText :=
      'UPDATE Scorecards '+
      '  SET CompletePercent = 1, '+
      '    Percent_Sales = 1, '+
      '    Percent_Mfg = 1, '+
      '    Percent_OS = 1, '+
      '    Percent_Vendor = 1 '+
      'WHERE KeyID = '''+sJobID+''' and Type = ''Install'' ';
    dmScorecard.ADOCommand1.Execute;

    dmScorecard.ADOCommand1.CommandText :=
      'UPDATE Scorecards '+
      '  SET Complete = ''Yes'', '+
      '    CompletePercent = 1, '+
      '    Percent_Sales = 1, '+
      '    Percent_Cust = 1, '+
      '    Percent_Mfg = 1, '+
      '    Percent_OS = 1, '+
      '    Percent_Vendor = 1 '+
      'WHERE KeyID = '''+sJobID+''' and Type = ''Punchlist'' ';
    dmScorecard.ADOCommand1.Execute;
  end
  else
  if edInstScore.Text = 'No' then
  begin
    dmScorecard.ADOCommand1.CommandText :=
      'UPDATE Scorecards '+
      '  SET CompletePercent = 0 '+
      'WHERE KeyID = '''+sJobID+''' and Type = ''Install'' ';
    dmScorecard.ADOCommand1.Execute;
  end;

  SendInternalInstallEmail(edInstScore.Text);

  if edPunchScore.Text = 'Yes' then
  begin
    dmScorecard.ADOCommand1.CommandText :=
      'UPDATE Scorecards '+
      '  SET CompletePercent = 1, '+
      '    Percent_Sales = 1, '+
      '    Percent_Mfg = 1, '+
      '    Percent_OS = 1, '+
      '    Percent_Cust = 1, '+
      '    Percent_Vendor = 1 '+
      'WHERE KeyID = '''+sJobID+''' and Type = ''Punchlist'' ';
    dmScorecard.ADOCommand1.Execute;
  end
  else
  if edPunchScore.Text = 'No' then
  begin
    dmScorecard.ADOCommand1.CommandText :=
      'UPDATE Scorecards '+
      '  SET CompletePercent = 0 '+
      'WHERE KeyID = '''+sJobID+''' and Type = ''Punchlist'' ';
    dmScorecard.ADOCommand1.Execute;
  end;

  //UPDATE DEPT SCORECARD %
  if edDelScore.Text = 'No' then
  begin
    //Delivery Checkboxes
    if cbDelSales.Checked = True then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Sales = 0 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Delivery'' ';
      dmScorecard.ADOCommand1.Execute;
    end
    else
    if not cbDelSales.Checked then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Sales = 1 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Delivery'' ';
      dmScorecard.ADOCommand1.Execute;
    end;

    if cbDelMfg.Checked = True then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Mfg = 0 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Delivery'' ';
      dmScorecard.ADOCommand1.Execute;
    end
    else
    if not cbDelMfg.Checked then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Mfg = 1 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Delivery'' ';
      dmScorecard.ADOCommand1.Execute;
    end;

    if cbDelOS.Checked = True then
    begin
      dmScorecard.ADOCommand1.CommandText :=
      'UPDATE Scorecards '+
      '  SET Percent_OS = 0 '+
      'WHERE KeyID = '''+sJobID+''' and Type = ''Delivery'' ';
      dmScorecard.ADOCommand1.Execute;
    end
    else
    if not cbDelOS.Checked then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_OS = 1 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Delivery'' ';
      dmScorecard.ADOCommand1.Execute;
    end;
  end;
  //Install Checkboxes
  if edInstScore.Text = 'No' then
  begin
    if cbInstSales.Checked = True then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Sales = 0 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Install'' ';
      dmScorecard.ADOCommand1.Execute;
    end
    else
    if not cbInstSales.Checked then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Sales = 1 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Install'' ';
      dmScorecard.ADOCommand1.Execute;
    end;

    if cbInstMfg.Checked = True then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Mfg = 0 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Install'' ';
      dmScorecard.ADOCommand1.Execute;
    end
    else
    if not cbInstMfg.Checked then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Mfg = 1 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Install'' ';
      dmScorecard.ADOCommand1.Execute;
    end;

    if cbInstOS.Checked = True then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_OS = 0 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Install'' ';
      dmScorecard.ADOCommand1.Execute;
    end
    else
    if not cbInstOS.Checked then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_OS = 1 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Install'' ';
      dmScorecard.ADOCommand1.Execute;
    end;

    if cbInstVendor.Checked = True then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Vendor = 0 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Install'' ';
      dmScorecard.ADOCommand1.Execute;
    end
    else
    if not cbInstVendor.Checked then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Vendor = 1 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Install'' ';
      dmScorecard.ADOCommand1.Execute;
    end;

  end;
  //Punchlist Checkboxes
  if edPunchScore.Text = 'No' then
  begin
    if cbPunchSales.Checked = True then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Sales = 0 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Punchlist'' ';
      dmScorecard.ADOCommand1.Execute;
    end
    else
    if not cbPunchSales.Checked then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Sales = 1 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Punchlist'' ';
      dmScorecard.ADOCommand1.Execute;
    end;

    if cbPunchMfg.Checked = True then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Mfg = 0 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Punchlist'' ';
      dmScorecard.ADOCommand1.Execute;
    end
    else
    if not cbPunchMfg.Checked then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Mfg = 1 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Punchlist'' ';
      dmScorecard.ADOCommand1.Execute;
    end;

    if cbPunchOS.Checked = True then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_OS = 0 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Punchlist'' ';
      dmScorecard.ADOCommand1.Execute;
    end
    else
    if not cbPunchOS.Checked then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_OS = 1 '+
        'WHERE KeyID = '''+sJobID+''' and Type = ''Punchlist'' ';
      dmScorecard.ADOCommand1.Execute;
    end;

    if cbPunchCust.Checked = True then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Cust = 0 '+
        'WHERE KeyID = '''+sJobID+''' AND Type = ''Punchlist'' ';
      dmScorecard.ADOCommand1.Execute;
    end
    else
    if not cbPunchCust.Checked then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Cust = 1 '+
        'WHERE KeyID = '''+sJobID+''' AND Type = ''Punchlist'' ';
      dmScorecard.ADOCommand1.Execute;
    end;

    if cbPunchVendor.Checked = True then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Vendor = 0 '+
        'WHERE KeyID = '''+sJobID+''' AND Type = ''Punchlist'' ';
      dmScorecard.ADOCommand1.Execute;
    end
    else
    if not cbPunchVendor.Checked then
    begin
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE Scorecards '+
        '  SET Percent_Vendor = 1 '+
        'WHERE KeyID = '''+sJobID+''' AND Type = ''Punchlist'' ';
      dmScorecard.ADOCommand1.Execute;
    end;
  end;

  if ((sCaller = 'Delivery') and (edDelScore.Text = 'No')) then
  begin
    //WORKORDERS
    dmScorecard.qryWorkorders2.Close;
    dmScorecard.qryWorkorders2.Parameters.ParamByName('JobID').Value := sJobID;
    dmScorecard.qryWorkorders2.Open;
    iDelCount := dmScorecard.qryWorkorders2.RecordCount;
    if iDelCount < 1 then  btnAddDelivery.Click;
  end;

  if ((sCaller = 'Install') and (edInstScore.Text = 'No')) then
  begin
    //WORKORDERS
    dmScorecard.qryWorkorders2.Close;
    dmScorecard.qryWorkorders2.Parameters.ParamByName('JobID').Value := sJobID;
    dmScorecard.qryWorkorders2.Open;
    iDelCount := dmScorecard.qryWorkorders2.RecordCount;
    if iDelCount < 1 then  btnAddInstall.Click;
  end;

  if ((sCaller = 'Punchlist') and (edPunchScore.Text = 'No')) then
  begin
    //WORKORDERS
    dmScorecard.qryWorkorders2.Close;
    dmScorecard.qryWorkorders2.Parameters.ParamByName('JobID').Value := sJobID;
    dmScorecard.qryWorkorders2.Open;
    iDelCount := dmScorecard.qryWorkorders2.RecordCount;
    if iDelCount < 1 then  btnAddPunch.Click;
  end;

  bScoreDel   := False;
  bScoreInst  := False;
  bScorePunch := False;

  //POST ERROR COUNT TO TABLE
  with dmScorecard.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT COUNT(ErrorID) AS TotalCount '+
      'FROM CompanyErrors '+
      'WHERE ((pcJobDataID = ''' + sJobID + ''') '+
       ' AND (DateDeleted IS NULL) AND (Punchlist = ''True''))');
    Open;
    sErrorCount := dmScorecard.qrySearch.Fields[0].AsString;
      dmScorecard.ADOCommand1.CommandText :=
        'UPDATE PCJobData '+
        '  SET ErrorCount = '''+sErrorCount+''' '+
        'WHERE ID = '''+sJobID+''' ';
      dmScorecard.ADOCommand1.Execute;
  end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmScoreCardWorkorderList.cbDelMfgClick(Sender: TObject);
var
  sSql : String;
  iRecordID : Integer;
begin
  if tvWorkorders.Controller.SelectedRecordCount = 0 then exit;

  iRecordID := tvWorkorders.Controller.SelectedRecords[0].RecordIndex;
  sWoNum    := VarNullToString(tvWorkorders.DataController.GetValue(iRecordID, tvWorkordersWONum.Index));

  if cbDelMfg.Checked and NOT bDelMfg then
  begin
    sSql :=
      'INSERT INTO CompanyErrors (pcJobDataID, JobNum, Part, WoNum, LoginBy, LoginDate, MainDept, ErrorComments, PunchList ) ' +
      ' VALUES('''+sJobID+''', '''+
        edJobNum.Text+''', '''+
        edPart.Text+''', '''+
        sWoNum+''', '''+
        gasbinder.UserID+''', '''+
        DateTimeToStr(Now)+''', ''2'', '''+
        edDelMissingComments.Text+''', ''1'' )';
    dmScorecard.ADOCommand1.CommandText := sSql;
    dmScorecard.ADOCommand1.Execute;
    MessageDlg('An error record for the Manufacturing Department was created.', mtWarning, [mbOK], 0);
    Toolbar1.SetFocus;
    bDelMfg := True;
    dmScorecard.qryRework.Close;
    dmScorecard.qryRework.Open;
  end;
  btnPost.Click;
end;

procedure TfrmScoreCardWorkorderList.cbDelOSClick(Sender: TObject);
var
  sSql : String;
  iRecordID : Integer;
begin
  if tvWorkorders.Controller.SelectedRecordCount = 0 then exit;

  iRecordID := tvWorkorders.Controller.SelectedRecords[0].RecordIndex;
  sWoNum    := VarNullToString(tvWorkorders.DataController.GetValue(iRecordID, tvWorkordersWONum.Index));

  if cbDelOS.Checked and NOT bDelOS then
  begin
    sSql :=
      'INSERT INTO CompanyErrors (pcJobDataID, JobNum, Part, Wonum, LoginBy, LoginDate, MainDept, ErrorComments, PunchList ) '+
      ' VALUES('''+sJobID+''', '''+
          edJobNum.Text+''', '''+
          edPart.Text+''', '''+
          sWoNum+''', '''+
          gasbinder.UserID+''', '''+
          DateTimeToStr(Now)+''', ''3'', '''+
          edDelMissingComments.Text+''', ''1'' )';
    dmScorecard.ADOCommand1.CommandText := sSql;
    dmScorecard.ADOCommand1.Execute;
    MessageDlg('An error record for the Outside Services Department was created.', mtWarning, [mbOK], 0);
    Toolbar1.SetFocus;
    bDelOS := True;
    dmScorecard.qryRework.Close;
    dmScorecard.qryRework.Open;
  end;
  btnPost.Click;
end;

procedure TfrmScoreCardWorkorderList.cbDelSalesClick(Sender: TObject);
var
  sSql : String;
  iRecordID : Integer;
begin
  if tvWorkorders.Controller.SelectedRecordCount = 0 then exit;

  iRecordID := tvWorkorders.Controller.SelectedRecords[0].RecordIndex;
  sWoNum    := VarNullToString(tvWorkorders.DataController.GetValue(iRecordID, tvWorkordersWONum.Index));

  if cbDelSales.Checked and NOT bDelSales then
  begin
    sSql :=
      'INSERT INTO CompanyErrors (pcJobDataID, JobNum, Part, Wonum, LoginBy, LoginDate, MainDept, ErrorComments, PunchList ) '+
      ' VALUES('''+sJobID+''', '''+
          edJobNum.Text+''', '''+
          edPart.Text+''', '''+
          sWoNum+''', '''+
          gasbinder.UserID+''', '''+
          DateTimeToStr(Now)+''', '+FMainDept+', '''+
          edDelMissingComments.Text+''', ''1'' )';
    dmScorecard.ADOCommand1.CommandText := sSql;
    dmScorecard.ADOCommand1.Execute;
    MessageDlg('An error record for the Sales Department was created.', mtWarning, [mbOK], 0);
    Toolbar1.SetFocus;
    bDelSales := True;
    dmScorecard.qryRework.Close;
    dmScorecard.qryRework.Open;
  end;
  btnPost.Click;
end;

procedure TfrmScoreCardWorkorderList.cbInstMfgClick(Sender: TObject);
var
  sSql : String; iRecordID : Integer;
begin
  if tvWorkorders.Controller.SelectedRecordCount = 0 then exit;

  iRecordID := tvWorkorders.Controller.SelectedRecords[0].RecordIndex;
  sWoNum    := VarNullToString(tvWorkorders.DataController.GetValue(iRecordID, tvWorkordersWONum.Index));

  if cbInstMfg.Checked and NOT bInstMfg then
  begin
    sSql :=
      'INSERT INTO CompanyErrors (pcJobDataID, JobNum, Part, WoNum, LoginBy, LoginDate, MainDept, ErrorComments, PunchList ) '+
      ' VALUES('''+sJobID+''', '''+
          edJobNum.Text+''', '''+
          edPart.Text+''', '''+
          sWoNum+''', '''+
          gasbinder.UserID+''', '''+
          DateTimeToStr(Now)+''', ''2'', '''+
          edInstMissingComments.Text+''', ''1'' )';
    dmScorecard.ADOCommand1.CommandText := sSql;
    dmScorecard.ADOCommand1.Execute;
    MessageDlg('An error record for the Manufacturing Department was created.', mtWarning, [mbOK], 0);
    Toolbar1.SetFocus;
    bInstMfg := True;
    dmScorecard.qryRework.Close;
    dmScorecard.qryRework.Open;
  end;
  btnPost.Click;
end;

procedure TfrmScoreCardWorkorderList.cbInstOSClick(Sender: TObject);
var
  sSql : String; iRecordID : Integer;
begin
  if tvWorkorders.Controller.SelectedRecordCount = 0 then exit;

  iRecordID := tvWorkorders.Controller.SelectedRecords[0].RecordIndex;
  sWoNum    := VarNullToString(tvWorkorders.DataController.GetValue(iRecordID, tvWorkordersWONum.Index));

  if cbInstOS.Checked and NOT bInstOS then
  begin
    sSql :=
      'INSERT INTO CompanyErrors (pcJobDataID, JobNum, Part, Wonum, LoginBy, LoginDate, MainDept, ErrorComments, PunchList ) '+
      ' VALUES('''+sJobID+''', '''+
          edJobNum.Text+''', '''+
          edPart.Text+''', '''+
          sWoNum+''', '''+
          gasbinder.UserID+''', '''+
          DateTimeToStr(Now)+''', ''3'', '''+
          edInstMissingComments.Text+''', ''1'' )';
    dmScorecard.ADOCommand1.CommandText := sSql;
    dmScorecard.ADOCommand1.Execute;
    MessageDlg('An error record for the Outside Services Department was created.', mtWarning, [mbOK], 0);
    Toolbar1.SetFocus;
    bInstOS := True;
    dmScorecard.qryRework.Close;
    dmScorecard.qryRework.Open;
  end;
  btnPost.Click;
end;

procedure TfrmScoreCardWorkorderList.cbInstSalesClick(Sender: TObject);
var
  sSql  : String; iRecordID : Integer;
begin
  if tvWorkorders.Controller.SelectedRecordCount = 0 then exit;

  iRecordID := tvWorkorders.Controller.SelectedRecords[0].RecordIndex;
  sWoNum    := VarNullToString(tvWorkorders.DataController.GetValue(iRecordID, tvWorkordersWONum.Index));

  if cbInstSales.Checked and NOT bInstSales then
  begin
    sSql :=
      'INSERT INTO CompanyErrors (pcJobDataID, JobNum, Part, WoNum, LoginBy, LoginDate, MainDept, ErrorComments, PunchList ) '+
      ' VALUES('''+sJobID+''', '''+
          edJobNum.Text+''', '''+
          edPart.Text+''', '''+
          sWoNum+''', '''+
          gasbinder.UserID+''', '''+
          DateTimeToStr(Now)+''', '+FMainDept+', '''+
          edInstMissingComments.Text+''', ''1'' )';
    dmScorecard.ADOCommand1.CommandText := sSql;
    dmScorecard.ADOCommand1.Execute;
    MessageDlg('An error record for the Sales Department was created.', mtWarning, [mbOK], 0);
    Toolbar1.SetFocus;
    bInstSales := True;
    dmScorecard.qryRework.Close;
    dmScorecard.qryRework.Open;
  end;
  btnPost.Click;
end;

procedure TfrmScoreCardWorkorderList.cbInstVendorClick(Sender: TObject);
var
  sSql : String; iRecordID : Integer;
begin
  if tvWorkorders.Controller.SelectedRecordCount = 0 then exit;

  iRecordID := tvWorkorders.Controller.SelectedRecords[0].RecordIndex;
  sWoNum    := VarNullToString(tvWorkorders.DataController.GetValue(iRecordID, tvWorkordersWONum.Index));

  if cbInstVendor.Checked and NOT bInstVendor then
  begin
    sSql :=
      'INSERT INTO CompanyErrors '+
      ' (pcJobDataID '+
      '  ,JobNum '+
      '  ,Part '+
      '  ,Wonum '+
      '  ,LoginBy '+
      '  ,LoginDate '+
      '  ,MainDept '+
      '  ,SubDept '+
      '  ,ErrorComments '+
      '  ,PunchList '+
      '  ,SubDeptCompleteBy  '+
      '  ,SubDeptCompleteDate) '+
      ' VALUES('''+sJobID+''', '''+
          edJobNum.Text+''', '''+
          edPart.Text+''', '''+
          sWoNum+''', '''+
          gasbinder.UserID+''', '''+
          DateTimeToStr(Now)+''', ''10'', ''91'','''+
          edInstMissingComments.Text+''', ''1'','''+
          gasbinder.UserID+''', '''+
          DateTimeToStr(Now)+ ''''+
      ' )';

    dmScorecard.ADOCommand1.CommandText := sSql;
    dmScorecard.ADOCommand1.Execute;
    MessageDlg('An error record for the Outside Services Department was created.', mtWarning, [mbOK], 0);
    Toolbar1.SetFocus;
    bInstVendor := True;
    dmScorecard.qryRework.Close;
    dmScorecard.qryRework.Open;
  end;
  btnPost.Click;
end;

procedure TfrmScoreCardWorkorderList.cbPunchCustPropertiesEditValueChanged(
  Sender: TObject);
begin
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmScoreCardWorkorderList.cbPunchMfgClick(Sender: TObject);
//var
//  sSql : String;
//  iRecordID : Integer;
begin
//  if tvWorkorders.Controller.SelectedRecordCount = 0 then exit;
//
//  iRecordID := tvWorkorders.Controller.SelectedRecords[0].RecordIndex;
//  sWoNum    := VarNullToString(tvWorkorders.DataController.GetValue(iRecordID, tvWorkordersWONum.Index));
//
//  if cbPunchMfg.Checked and NOT bPunchMfg then
//  begin
//    sSql :=
//      'INSERT INTO CompanyErrors (pcJobDataID, JobNum, Part, Wonum, LoginBy, LoginDate, MainDept, ErrorComments, PunchList ) '+
//      ' VALUES('''+sJobID+''', '''+
//          edJobNum.Text+''', '''+
//          edPart.Text+''', '''+
//          sWoNum+''', '''+
//          gasbinder.UserID+''', '''+
//          DateTimeToStr(Now)+''', ''2'', '''+
//          edPunchMissingComments.Text+''', ''1'' )';
//    dmScorecard.ADOCommand1.CommandText := sSql;
//    dmScorecard.ADOCommand1.Execute;
//    MessageDlg('An error record for the Manufacturing Department was created.', mtWarning, [mbOK], 0);
//    Toolbar1.SetFocus;
//    bPunchMfg := True;
//    dmScorecard.qryRework.Close;
//    dmScorecard.qryRework.Open;
//  end;
//  btnPost.Click;
end;

procedure TfrmScoreCardWorkorderList.cbPunchOSClick(Sender: TObject);
//var
//  sSql : String; iRecordID : Integer;
begin
//  if tvWorkorders.Controller.SelectedRecordCount = 0 then exit;
//
//  iRecordID := tvWorkorders.Controller.SelectedRecords[0].RecordIndex;
//  sWoNum    := VarNullToString(tvWorkorders.DataController.GetValue(iRecordID, tvWorkordersWONum.Index));
//
//  if cbPunchOS.Checked and NOT bPunchOS then
//  begin
//    sSql :=
//      'INSERT INTO CompanyErrors (pcJobDataID, JobNum, Part, WoNum, LoginBy, LoginDate, MainDept, ErrorComments, PunchList ) '+
//      ' VALUES('''+sJobID+''', '''+
//          edJobNum.Text+''', '''+
//          edPart.Text+''', '''+
//          sWoNum+''', '''+
//          gasbinder.UserID+''', '''+
//          DateTimeToStr(Now)+''', ''3'', '''+
//          edPunchMissingComments.Text+''', ''1'' )';
//    dmScorecard.ADOCommand1.CommandText := sSql;
//    dmScorecard.ADOCommand1.Execute;
//    MessageDlg('An error record for the Outside Services Department was created.', mtWarning, [mbOK], 0);
//    Toolbar1.SetFocus;
//    bPunchOS := True;
//    dmScorecard.qryRework.Close;
//    dmScorecard.qryRework.Open;
//  end;
//  btnPost.Click;
end;

procedure TfrmScoreCardWorkorderList.cbPunchSalesClick(Sender: TObject);
//var
//  sSql : String; iRecordID : Integer;
begin
//  if tvWorkorders.Controller.SelectedRecordCount = 0 then exit;
//
//  iRecordID := tvWorkorders.Controller.SelectedRecords[0].RecordIndex;
//  sWoNum    := VarNullToString(tvWorkorders.DataController.GetValue(iRecordID, tvWorkordersWONum.Index));
//
//  if cbPunchSales.Checked and not(bPunchSales) then
//  begin
//    sSql :=
//      'INSERT INTO CompanyErrors (pcJobDataID, JobNum, Part, WoNum, LoginBy, LoginDate, MainDept, ErrorComments, PunchList ) '+
//      ' VALUES('''+sJobID+''', '''+
//          edJobNum.Text+''', '''+
//          edPart.Text+''', '''+
//          sWoNum+''', '''+
//          gasbinder.UserID+''', '''+
//          DateTimeToStr(Now)+''', ''1'', '''+
//          edPunchMissingComments.Text+''', ''1'' )';
//    dmScorecard.ADOCommand1.CommandText := sSql;
//    dmScorecard.ADOCommand1.Execute;
//    MessageDlg('An error record for the Sales Department was created.', mtWarning, [mbOK], 0);
//    Toolbar1.SetFocus;
//    bPunchSales := True;
//    dmScorecard.qryRework.Close;
//    dmScorecard.qryRework.Open;
//  end;
//  btnPost.Click;
end;

procedure TfrmScoreCardWorkorderList.cbPunchVendorClick(Sender: TObject);
//var
//  sSql : String; iRecordID : Integer;
begin
//  if tvWorkorders.Controller.SelectedRecordCount = 0 then exit;
//
//  iRecordID := tvWorkorders.Controller.SelectedRecords[0].RecordIndex;
//  sWoNum    := VarNullToString(tvWorkorders.DataController.GetValue(iRecordID, tvWorkordersWONum.Index));
//
//  if cbPunchVendor.Checked and NOT bPunchVendor then
//  begin
//    sSql :=
//      'INSERT INTO CompanyErrors (pcJobDataID, JobNum, Part, WoNum, LoginBy, LoginDate, MainDept, SubDept, ErrorComments, PunchList ) '+
//      ' VALUES('''+sJobID+''', '''+
//          edJobNum.Text+''', '''+
//          edPart.Text+''', '''+
//          sWoNum+''', '''+
//          gasbinder.UserID+''', '''+
//          DateTimeToStr(Now)+''', ''10'',  ''91'','''+
//          edPunchMissingComments.Text+''', ''1'' )';
//    dmScorecard.ADOCommand1.CommandText := sSql;
//    dmScorecard.ADOCommand1.Execute;
//    MessageDlg('An error record for the Outside Services Department was created.', mtWarning, [mbOK], 0);
//    Toolbar1.SetFocus;
//    bPunchVendor := True;
//    dmScorecard.qryRework.Close;
//    dmScorecard.qryRework.Open;
//  end;
//  btnPost.Click;
end;

procedure TfrmScoreCardWorkorderList.CreateWorkOrder(const aClass, aType: String; const aTarget: TDateTime);
var
  frmWorkOrderForm : TfrmWorkOrderForm;
begin
  Screen.Cursor := crSQLWait;

  sWONum := IntToStr(GetNextWONumber());
  cmdInsertWorkOrder.Parameters.ParamByName('WONum').Value := sWONum;
  cmdInsertWorkOrder.Parameters.ParamByName('JobNum').Value := sJobNum;
  cmdInsertWorkOrder.Parameters.ParamByName('Part').Value := sPart;
  cmdInsertWorkOrder.Parameters.ParamByName('JobID').Value := sJobID;
  cmdInsertWorkOrder.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
  cmdInsertWorkOrder.Parameters.ParamByName('Class').Value := aClass;
  if aTarget <> 0 then
    cmdInsertWorkOrder.Parameters.ParamByName('Target').Value := aTarget;
  cmdInsertWorkOrder.Execute;

  frmWorkOrderForm := TfrmWorkOrderForm.Create(Self);
  try
    frmWorkOrderForm.JobID := StrToIntDef(sJobID,-1);
    frmWorkOrderForm.WoNum := sWONum;
    frmWorkOrderForm.ShowModal;
  finally
    frmWorkOrderForm.Release;
  end;

//  cmdUpdateScorecard.Parameters.ParamByName('JobID').Value := sJobID;
//  cmdUpdateScorecard.Parameters.ParamByName('Type').Value := aType;
//  cmdUpdateScorecard.Execute;

  dmScorecard.qryWorkorders2.Close;
  dmScorecard.qryWorkorders2.Open;

  dmScorecard.qryDelScorecard.Close;
  dmScorecard.qryDelScorecard.Open;
  dmScorecard.qryInstScorecard.Close;
  dmScorecard.qryInstScorecard.Open;
  dmScorecard.qryPunchScorecard.Close;
  dmScorecard.qryPunchScorecard.Open;

  dmScorecard.qryInstall.Close;
  dmScorecard.qryInstall.Open;

  Screen.Cursor := crDefault;
end;

function TfrmScoreCardWorkorderList.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmScoreCardWorkorderList.ViewRecipients1Click(Sender: TObject);
var
  sl: TStringList;
  msg : string;
  I: Integer;
begin
  sl := TStringList.Create;
  try
    sl := GetInstalledRecipients(StrToIntDef(Format('%d',[dmScorecard.qryInstall.FieldByName('JobID').AsInteger]),0));
    for I := 0 to sl.Count - 1 do
    begin
      msg := msg + sl.Strings[i]+#13+#10;
    end;
  finally
    sl.Free;
  end;
  MessageDlg('Emailing:'+#13+#10+msg, mtInformation, [mbOK], 0);
end;

procedure TfrmScoreCardWorkorderList.brnMTOClick(Sender: TObject);
var
  frmMTOItems: TfrmMTOItems;
begin
  frmMTOItems := TfrmMTOItems.Create(Self);
  try
    frmMTOItems.JobID := StrToIntDef(sJobID,0);
    frmMTOItems.Caller := 'ScoreCard';
    frmMTOItems.ShowModal;
  finally
    frmMTOItems.Release;
  end;

//  if frmMTOForm = nil then
//    Application.CreateForm(TfrmMTOForm, frmMTOForm);
//  with frmMTOForm do
//  begin
//    sJobID  := self.sJobID;
//    sCaller := 'SCORECARD';
//    ShowModal;
//  end;
//  FreeAndNil(frmMTOForm);
end;

procedure TfrmScoreCardWorkorderList.btnAddDeliveryClick(Sender: TObject);
var
  dtTarget: TDateTime;
begin
  if btnPost.Enabled = True then
  begin
    MessageDlg('Please save your record before creating a workorder.', mtWarning, [mbOK], 0);
    exit;
  end;

  dtTarget := 0;
  //CALCULATE PUNCH LIST COMMITTED DATES BASED ON COMMITTED INSTALL COMPLETE DATE
  with dmScorecard.qrySearch do
  begin
    dmScorecard.qrySearch.Close;
    dmScorecard.qrySearch.sql.Clear;
    dmScorecard.qrySearch.sql.Add(
      'SELECT CalendarDays '+
      'FROM Calendar '+
      'WHERE (WorkorderDays like ''Workday'') AND CalendarDays < '''+edCommCabInst.Text+''' '+
      'ORDER BY CalendarDays' );
    dmScorecard.qrySearch.Open;
    dmScorecard.qrySearch.Last;
    if not(dmScorecard.qrySearch.FieldByName('CalendarDays').IsNull) then
      dtTarget := dmScorecard.qrySearch.FieldByName('CalendarDays').AsDateTime;
  end;

  CreateWorkOrder('Punchlist','Delivery',dtTarget);

end;

procedure TfrmScoreCardWorkorderList.btnAddInstallClick(Sender: TObject);
var
  dtMfgPunch, dtInstPunch: TDateTime;
begin
  if btnPost.Enabled = True then
  begin
    MessageDlg('Please save your record before creating a workorder.', mtWarning, [mbOK], 0);
    exit;
  end;

  //CALCULATE PUNCH LIST COMMITTED DATES BASED ON COMMITTED INSTALL COMPLETE DATE
  dmScorecard.qrySearch.Close;
  dmScorecard.qrySearch.sql.Clear;
  dmScorecard.qrySearch.sql.Add(
    'SELECT TOP 7 CalendarDays '+
    'FROM Calendar '+
    'WHERE (WorkorderDays like ''Workday'') AND CalendarDays >= '''+edCommCabInst.Text+''' ');
  dmScorecard.qrySearch.Open;
  dmScorecard.qrySearch.First;
  dmScorecard.qrySearch.Next;
  dmScorecard.qrySearch.Next;
  dmScorecard.qrySearch.Next;
  dtMfgPunch := dmScorecard.qrySearch.FieldByName('CalendarDays').AsDateTime;
  dmScorecard.qrySearch.Next;
  dmScorecard.qrySearch.Next;
  dtInstPunch := dmScorecard.qrySearch.FieldByName('CalendarDays').AsDateTime;

  cmdJobPunchInst.Parameters.ParamByName('JobID').Value := sJobID;
  cmdJobPunchInst.Parameters.ParamByName('PunchInstDate').Value := dtMfgPunch;
  cmdJobPunchInst.Execute;

  CreateWorkOrder('Punchlist','Install',dtMfgPunch);
end;

procedure TfrmScoreCardWorkorderList.btnAddPunchClick(Sender: TObject);
var
  dtMfgPunch: TDateTime;
begin
  if btnPost.Enabled = True then
  begin
    MessageDlg('Please save your record before creating a workorder.', mtWarning, [mbOK], 0);
    exit;
  end;

  //CALCULATE PUNCH LIST COMMITTED DATES BASED ON COMMITTED INSTALL COMPLETE DATE
  dmScorecard.qrySearch.Close;
  dmScorecard.qrySearch.sql.Clear;
  dmScorecard.qrySearch.sql.Add(
    'SELECT TOP 7 CalendarDays '+
    'FROM Calendar '+
    'WHERE (WorkorderDays like ''Workday'') AND CalendarDays >= '''+edCommCabInst.Text+''' ');
  dmScorecard.qrySearch.Open;
  dmScorecard.qrySearch.First;
  dmScorecard.qrySearch.Next;
  dmScorecard.qrySearch.Next;
  dmScorecard.qrySearch.Next;
  dtMfgPunch := dmScorecard.qrySearch.FieldByName('CalendarDays').AsDateTime;

  CreateWorkOrder('Punchlist','Punchlist',dtMfgPunch);
end;

procedure TfrmScoreCardWorkorderList.edDelReasonPropertiesEditValueChanged(
  Sender: TObject);
begin
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmScoreCardWorkorderList.edDelScorePropertiesCloseUp(Sender: TObject);
begin
  if edDelLoggedIn.Text = '' then edDelLoggedIn.Text  := DateTimeToStr(Now);
  if edDelLoggedBy.Text = '' then edDelLoggedBy.Text    := gasBinder.UserID;

  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmScoreCardWorkorderList.edDelScorePropertiesEditValueChanged(
  Sender: TObject);
begin
  if edDelScore.Text = 'No' then
  begin
    edDelComplete.Enabled   := True;
    edDelReason.Enabled     := True;
    cbDelSales.Enabled      := True;
    cbDelMfg.Enabled        := True;
    cbDelOS.Enabled         := True;
    if bScoreDel = False then bScoreDel := True;
  end;

  if edDelScore.Text = 'Yes' then
  begin
    edDelComplete.Enabled  := True;
    Toolbar1.SetFocus;
  end;

  if Length(edDelScore.Text) = 0 then
  begin
    edInstSCore.Enabled := False;
  end;
end;

procedure TfrmScoreCardWorkorderList.edInstSCorePropertiesCloseUp(Sender: TObject);
var
  sSql1, sSql2 : String;
begin
  if ((edInstScore.Text = 'No') AND (edPunchScore.Text = 'Yes')) then
  begin
    sSql1 :=
      'UPDATE Scorecards '+
      '  SET Complete = NULL, '+
      '    CompletePercent = 0, '+
      '    Percent_Sales = 0, '+
      '    Percent_Mfg = 0, '+
      '    Percent_OS = 0, '+
      '    Percent_Cust = 0 '+
      'WHERE KeyID = ''' + sJobID + ''' AND Type like ''Punchlist'' ';
    dmScorecard.ADOCommand1.CommandText := sSql1;
    dmScorecard.ADOCommand1.Execute;

    sSql2 := 'UPDATE PCJobData SET Punch_Inst_CompleteDate = NULL WHERE ID = '''+sJobID+''' ';
    dmScorecard.ADOCommand1.CommandText := sSql2;
    dmScorecard.ADOCommand1.Execute;
  end;

  if edInstLoggedIn.Text = '' then edInstLoggedIn.Text := DateTimeToStr(Now);
  if edInstLoggedBy.Text = '' then edInstLoggedBy.Text := gasBinder.UserID;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmScoreCardWorkorderList.edInstSCorePropertiesEditValueChanged(
  Sender: TObject);
begin
  if edInstScore.Text = 'No' then
  begin
    edInstallScorecardDate.Enabled   := True;
    edInstReason.Enabled     := True;
    cbInstSales.Enabled      := True;
    cbInstMfg.Enabled        := True;
    cbInstOS.Enabled         := True;
    cbInstVendor.Enabled     := True;
    if bScoreInst = False then bScoreInst := True;
  end;

  if edInstScore.Text = 'Yes' then
  begin
    edInstallScorecardDate.Enabled  := True;
    Toolbar1.SetFocus;
  end;

  if Length(edInstScore.Text) = 0 then
  begin
    edPunchScore.Enabled := False;
  end;
end;

procedure TfrmScoreCardWorkorderList.edPunchCompletePropertiesCloseUp(Sender: TObject);
begin
  if ((edInstallScorecardDate.Text = '') and (edPunchComplete.Text <> '')) then
    edInstallScorecardDate.Text := edPunchComplete.Text;
end;

procedure TfrmScoreCardWorkorderList.edPunchScorePropertiesCloseUp(Sender: TObject);
begin
  if edPunchLoggedIn.Text = '' then edPunchLoggedIn.Text  := DateTimeToStr(Now);
  if edPunchLoggedBy.Text = '' then edPunchLoggedBy.Text  := gasBinder.UserID;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmScoreCardWorkorderList.edPunchScorePropertiesEditValueChanged(
  Sender: TObject);
begin
  if edPunchScore.Text = 'No' then
  begin
    edPunchComplete.Enabled := True;
    edPunchReason.Enabled   := True;
    cbPunchSales.Enabled    := True;
    cbPunchCust.Enabled     := True;
    cbPunchMfg.Enabled      := True;
    cbPunchOS.Enabled       := True;
    cbPunchVendor.Enabled   := True;
    if bScorePunch = False then bScorePunch := True;
  end;

  if edPunchScore.Text = 'Yes' then
  begin
    edPunchComplete.Enabled  := True;
    Toolbar1.SetFocus;
  end;
end;

procedure TfrmScoreCardWorkorderList.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  Screen.Cursor := crSQLWait;

  frmScoreCardWorkorderList.Caption := 'Scorecard for Job #'+sJobNum+'-'+sPart+' ';
  dxComponentPrinter1Link1.ReportTitle.Text := 'Scorecard for Job #'+sJobNum+'-'+sPart+' ';

  //SCORECARD TABLES
  with dmScorecard.qryDelScorecard do
  begin
    Close;
    sql.Clear;
    sql.add(
      'SELECT * '+
      'FROM Scorecards '+
      'WHERE KeyID = ''' + sJobID + ''' AND Type like ''Delivery'' ');
    Open;
  end;

  with dmScorecard.qryInstScorecard do
  begin
    Close;
    sql.Clear;
    sql.add(
      'SELECT * '+
      'FROM Scorecards '+
      'WHERE KeyID = ''' + sJobID + ''' AND Type like ''Install'' ');
    Open;
  end;

  with dmScorecard.qryPunchScorecard do
  begin
    Close;
    sql.Clear;
    sql.add(
      'SELECT * '+
      'FROM Scorecards '+
      'WHERE KeyID = ''' + sJobID + ''' AND Type like ''Punchlist'' ');
    Open;
  end;

  //JOB INFO
  with dmScorecard.qryInstall do
  begin
    Close;
    sql.Clear;
    sql.add(
      'SELECT * '+
      'FROM DelInstView '+
      'WHERE JobID = ''' + sJobID + ''' ');
    Open;
  end;

  //WORKORDERS
  dmScorecard.qryWorkorders2.Close;
  dmScorecard.qryWorkorders2.Parameters.ParamByName('JobID').Value := sJobID;
  dmScorecard.qryWorkorders2.Open;
  dmScorecard.qryWorkorders2.Last;

  //COMPANY ERRORS
  with dmScorecard.qryRework do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT * '+
      'FROM CompanyErrorsViewNEW '+
      'WHERE pcJobDataID = '''+sJobID+''' '+
      'ORDER BY LoginDate ');
    Open;
  end;

  edDelScore.Enabled  := True;
  edDelComplete.Enabled  := True;
  edDelMissingComments.Enabled  := True;
  edDelReason.Enabled  := True;
  btnAddDelivery.Enabled  := True;

  edInstSCore.Enabled  := True;
  edInstallScorecardDate.Enabled  := True;
  edInstMissingComments.Enabled  := True;
  edInstReason.Enabled  := True;
  btnAddInstall.Enabled  := True;

  edPunchScore.Enabled  := True;
  edPunchComplete.Enabled  := True;
  edPunchMissingComments.Enabled  := True;
  edPunchReason.Enabled  := True;
  btnAddPunch.Enabled  := True;

  if sCaller = 'Delivery' then
  begin
    edDelScore.Enabled  := True;
    pnlDelivery.CaptionColor  := clActiveCaption;

    edInstSCore.Enabled := False;
    edInstallScorecardDate.Enabled := False;
    edInstMissingComments.Enabled := False;
    edInstReason.Enabled := False;
    btnAddInstall.Enabled := False;

    edPunchSCore.Enabled := False;
    edPunchComplete.Enabled := False;
    edPunchMissingComments.Enabled := False;
    edPunchReason.Enabled := False;
    btnAddPunch.Enabled := False;
  end;

  if sCaller = 'Install' then
  begin
    edInstScore.Enabled := True;
    pnlInstall.CaptionColor := clActiveCaption;

    edDelSCore.Enabled := False;
    edDelComplete.Enabled := False;
    edDelMissingComments.Enabled := False;
    edDelReason.Enabled := False;
    btnAddDelivery.Enabled := False;

    edPunchSCore.Enabled := False;
    edPunchComplete.Enabled := False;
    edPunchMissingComments.Enabled := False;
    edPunchReason.Enabled := False;
    btnAddPunch.Enabled := False;
  end;

  if sCaller = 'Punchlist' then
  begin
    edPunchScore.Enabled := True;
    pnlPunch.CaptionColor := clActiveCaption;

    edDelSCore.Enabled := False;
    edDelComplete.Enabled := False;
    edDelMissingComments.Enabled := False;
    edDelReason.Enabled := False;
    edDelLoggedIn.Enabled := False;
    edDelLoggedBy.Enabled := False;
    btnAddDelivery.Enabled := False;

    edInstSCore.Enabled := False;
    edInstallScorecardDate.Enabled := False;
    edInstMissingComments.Enabled := False;
    edInstReason.Enabled := False;
    btnAddInstall.Enabled := False;
  end;

  if Length(Trim(edDelScore.Text)) = 0 then
  begin
    edInstSCore.Enabled := False;
    edInstallScorecardDate.Enabled := False;
    edInstMissingComments.Enabled := False;
    edInstReason.Enabled := False;
    btnAddInstall.Enabled := False;

    edPunchScore.Enabled := False;
    edPunchComplete.Enabled := False;
    edPunchMissingComments.Enabled := False;
    edPunchReason.Enabled := False;
    btnAddPunch.Enabled := False;
  end;

  if Length(Trim(edInstSCore.Text)) = 0 then
  begin
    edPunchScore.Enabled := False;
    edPunchComplete.Enabled := False;
    edPunchMissingComments.Enabled := False;
    edPunchReason.Enabled := False;
  end;


  if edDelScore.Text = '' then bScoreDel   := False;
  if edInstScore.Text = '' then bScoreInst  := False;
  if edPunchScore.Text = '' then bScorePunch := False;

//check status of Checkboxes for company error creation
  if cbDelSales.Checked  then bDelSales := True else bDelSales := False;
  if cbDelMfg.Checked    then bDelMfg := True else bDelMfg := False;
  if cbDelOS.Checked     then bDelOS := True else bDelOS := False;

  if cbInstSales.Checked  then bInstSales := True else bInstSales := False;
  if cbInstMfg.Checked    then bInstMfg := True else bInstMfg := False;
  if cbInstOS.Checked     then bInstOS := True else bInstOS := False;
  if cbInstVendor.Checked then bInstVendor := True else bInstVendor := False;

  if cbPunchSales.Checked  then bPunchSales := True else bPunchSales := False;
  if cbPunchMfg.Checked    then bPunchMfg := True else bPunchMfg := False;
  if cbPunchOS.Checked     then bPunchOS := True else bPunchOS := False;
  if cbPunchVendor.Checked then bPunchVendor := True else bPunchVendor := False;

  if edSalesRep.Text = 'PD' then
  begin
    cbDelSales.Caption := 'Prod. Sales';
    cbInstSales.Caption := 'Prod. Sales';
    cbPunchSales.Caption := 'Prod. Sales';
    FMainDept := '15';
  end
  else
  begin
    cbDelSales.Caption := 'Custom Sales';
    cbInstSales.Caption := 'Custom Sales';
    cbPunchSales.Caption := 'Custom Sales';
    FMainDept := '1';
  end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;

  Screen.Cursor := crDefault;
end;


function TfrmScoreCardWorkorderList.GetInstalledRecipients(
  const aJobID: integer): TStringList;
begin
  Result := TStringList.Create;
  Result.Clear;
  qryEmailList.Close;
  qryEmailList.Parameters.ParamByName('JobID').Value := aJobID;
  qryEmailList.Open;
  qryEmailList.First;
  while not(qryEmailList.eof) do
  begin
    Result.Append(qryEmailList.FieldByName('eMail').AsString);
    qryEmailList.Next
  end;
  qryEmailList.Close;
end;

function TfrmScoreCardWorkorderList.GetNextWONumber: integer;
var
  sp: TADOStoredProc;
begin
  Result := -1;         // Assume Error

  sp := TADOStoredProc.Create(nil);
  with sp do
  begin
    try
      Connection := dmScorecard.dbMPCS;
      ProcedureName := 'spGetNextWONumber';
      with Parameters.AddParameter do
      begin
        Name := '@RETURN_VALUE';
        Direction := pdReturnValue;
        DataType := ftInteger;
        Value := 0;
      end;

      try
        ExecProc;
        // The procedure returns a -1 if an error occurs.
        Result := Parameters.ParamByName('@RETURN_VALUE').Value;
      except
        on E: Exception do
        begin
          raise Exception.Create('Cannot generate new WO# '+
            ' Error: ' + E.Message);
          Result := -1;
        end;
      end;
    finally
      sp.Free;
    end;
  end;
end;

procedure TfrmScoreCardWorkorderList.tvReworkDblClick(Sender: TObject);
var
  sErrorID2, sWONum2  : String;
  iRecordID : Integer;
  frmErrorDataEntry1 : TfrmErrorDataEntry1;
begin
  if tvRework.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvRework.Controller.SelectedRecords[0].RecordIndex;
  sErrorID2  := tvRework.DataController.GetValue(iRecordID, tvReworkErrorID.Index);
  sWoNum2  := tvRework.DataController.GetValue(iRecordID, tvReworkWonum.Index);
  frmErrorDataEntry1 := TfrmErrorDataEntry1.Create(Self);
  try
    frmErrorDataEntry1.sJobID  := self.sJobID;
    frmErrorDataEntry1.spcJobDataID := self.sJobID;
    frmErrorDataEntry1.sJobNum := edJobNum.Text;
    frmErrorDataEntry1.sPart   := edPart.Text;
    frmErrorDataEntry1.sErrorID:= sErrorID2;
    frmErrorDataEntry1.sWONum := sWoNum2;
    frmErrorDataEntry1.sJobNum := self.sJobNum;
    frmErrorDataEntry1.sPart   := self.sPart;
    frmErrorDataEntry1.sCaller := 'SCORECARD';
    frmErrorDataEntry1.ShowModal;
  finally
    frmErrorDataEntry1.Release;
    dmScorecard.qryRework.Close;
    dmScorecard.qryRework.Open;
  end;
end;

procedure TfrmScoreCardWorkorderList.tvReworkEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if AItem = tvReworkErrorDocLink then AAllow := True else AAllow := False;
end;

procedure TfrmScoreCardWorkorderList.tvReworkErrorDocLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := ExtractFileName(AText);
end;

procedure TfrmScoreCardWorkorderList.tvWorkordersDblClick(Sender: TObject);
var
  lstParts : TStringList;
  sQty, sParts2, sParts, sPartsList, sSQL : String;
  i : Integer;
begin
  if TcxGridDBTableView(lvWorkorders.GridView).Controller.SelectedRecordCount < 1 then
    exit;

  sWoNum  := TcxGridDBTableView(lvWorkorders.GridView).DataController.dataset.FieldValues['WONum'];

  if Length(sWoNum) = 4 then
  begin
    if not Assigned(frmDelScoreForm) then frmDelScoreForm := TfrmDelScoreForm.Create(Self);

    with frmDelScoreForm do
    begin
      sJobID  := self.sJobID;
      sJobNum := edJobNum.Text;
      sPart   := edPart.Text;
      sWoNum  := TcxGridDBTableView(lvWorkorders.GridView).DataController.dataset.FieldValues['WONum'];
      sCaller := TcxGridDBTableView(lvWorkorders.GridView).DataController.dataset.FieldValues['Type'];
      ShowModal;
    end;

    //finally
    FreeandNil(frmDelScoreForm);

    if sCaller = 'Delivery' then
    begin
    //CONCANTONATE WORKORDER MISSING FIELDS
     lstParts := TStringList.Create; //create Parts List
       //SEARCH FOR PARTS FOR WONUM
       with dmScorecard.qrySearch do
       begin
         Close;
         Sql.Clear;
         Sql.Add(
          'SELECT * '+
          'FROM WORKORDERS '+
          'WHERE JobID = '''+sJobID+''' AND Type = ''Delivery'' ');
         Open;
         First;
         while not dmScorecard.qrySearch.Eof do
         begin
           sQty     := VarNullToString(dmScorecard.qrySearch.FieldValues['Missing_Items']);
           sParts2  := VarNullToString(dmScorecard.qrySearch.FieldValues['Missing_Comments']);
           sParts    := sParts2;
           lstParts.Add(sParts);
           Next;
         end;
       //combine results from search into String List
       sPartsList := '';
       if lstParts.Count <> 0 then
       begin
         for i := 0 to lstParts.Count - 1 do
         begin
           if i = 0 then
             sPartsList := lstParts[i]
             else
             sPartsList := sPartsList + ', ' + lstParts[i];
           end;
         //UPDATE SCORECARD Missing Items and Missing Description TO SHOW ON MAIN GRID
         sSql :=
          'UPDATE Scorecards '+
          '   SET Missing_Comments = '''+
                HandleQuotes(sPartsList)+''', Missing_Items = '''+
                IntToStr(lstParts.Count)+''' '+
          'WHERE KeyID = '''+sJobID+''' AND Type = ''Delivery'' ';
         dmScorecard.ADOCommand1.CommandText := sSql;
         dmScorecard.ADOCommand1.Execute;
         end; //if lstParts.Count....
         FreeAndNil(lstParts);
       end;
    end;

    if sCaller = 'Install' then
    begin
      //CONCANTONATE WORKORDER MISSING FIELDS
      lstParts := TStringList.Create; //create Parts List
      //SEARCH FOR PARTS FOR WONUM
      with dmScorecard.qrySearch do
      begin
        Close;
        Sql.Clear;
        Sql.Add(
          'SELECT * '+
          'FROM WORKORDERS '+
          'WHERE JobID = '''+sJobID+''' AND Type = ''Install'' ');
        Open;
        First;
        while not dmScorecard.qrySearch.Eof do
        begin
          sQty := VarNullToString(dmScorecard.qrySearch.FieldValues['Missing_Items']);
          sParts2 := VarNullToString(dmScorecard.qrySearch.FieldValues['Missing_Comments']);
          sParts := sParts2;
          lstParts.Add(sParts);
          Next;
        end;
        //combine results from search into String List
        sPartsList := '';
        if lstParts.Count <> 0 then
        begin
          for i := 0 to lstParts.Count - 1 do
          begin
            if i = 0 then
              sPartsList := lstParts[i]
            else
              sPartsList := sPartsList + ', ' + lstParts[i];
          end;
          //UPDATE SCORECARD Missing Items and Missing Description TO SHOW ON MAIN GRID
          sSql :=
            'UPDATE Scorecards '+
            '   SET Missing_Comments = '''+
                  HandleQuotes(sPartsList)+''', Missing_Items = '''+
                  IntToStr(lstParts.Count)+''' '+
            'WHERE KeyID = '''+sJobID+''' AND Type = ''Install'' ';
          dmScorecard.ADOCommand1.CommandText := sSql;
          dmScorecard.ADOCommand1.Execute;
        end; //if lstParts.Count....
        FreeAndNil(lstParts);
       end;
    end;
    dmScorecard.qryDelScorecard.Close;
    dmScorecard.qryDelScorecard.Open;
  end
  else
  begin
    frmWorkOrderForm := TfrmWorkOrderForm.Create(Self);
    try
      frmWorkOrderForm.JobID := StrToIntDef(Self.sJobID,-1);
      frmWorkOrderForm.WoNum := Self.sWoNum;
      frmWorkOrderForm.ShowModal;
    finally
      frmWorkOrderForm.Release;
    end;
  end;
  dmScorecard.qryWorkorders2.Close;
  dmScorecard.qryWorkorders2.Open;
end;

procedure TfrmScoreCardWorkorderList.tvWorkordersEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmScoreCardWorkorderList.SendInternalInstallEmail(const aInstalled: String);
var
  SalesInitials: String;
  sRecipients: String;
begin
  SalesInitials := dmScorecard.qryInstall.FieldByName('Sales_Initial').AsString;

  qryEmailList.Open;
  qryEmailList.First;
  while not(qryEmailList.Eof) do
  begin
    sRecipients := sRecipients + qryEmailList.FieldByName('eMail').AsString+ ',';
    qryEmailList.Next;
  end;
  qryEmailList.Close;
end;

procedure TfrmScoreCardWorkorderList.SetBarCodePrinter(const Value: String);
begin
  FBarCodePrinter := Value;
end;

procedure TfrmScoreCardWorkorderList.SetWorkOrderPrinter(const Value: String);
begin
  FWorkOrderPrinter := Value;
end;

end.
