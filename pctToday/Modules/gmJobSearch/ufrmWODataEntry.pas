unit ufrmWODataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxGraphics, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxCalendar,
  cxDropDownEdit, cxTextEdit, cxHyperLinkEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxRichEdit, cxDBRichEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxMemo, cxDBEdit, StdCtrls, ComCtrls,
  ToolWin, cxMaskEdit, cxContainer, cxLabel, ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, JvExControls, JvGradient, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, PCTPrint, dxPSCore, dxPSContainerLnk, PCTPageSetup,
  PCTPrintPreview, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxExtDBEditorLnks, dxPScxEditorProducers,
  dxPScxExtEditorProducers;

type
  TfrmWODataEntry = class(TPCTSecureForm)
    JvCaptionPanel1: TJvCaptionPanel;
    lblWoNumber: TcxLabel;
    edWoNumber: TcxDBTextEdit;
    lblJobNumber: TcxLabel;
    edJobNumber: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblJobClass: TcxLabel;
    edJobClass: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblBuyer: TcxLabel;
    edBuyer: TcxDBTextEdit;
    lblOwner: TcxLabel;
    edOwner: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    lblStreetAddress: TcxLabel;
    edStreetName: TcxDBTextEdit;
    lblLotNumber: TcxLabel;
    edLotNumber: TcxDBTextEdit;
    edStreetNum: TcxDBTextEdit;
    lblStreetNum: TcxLabel;
    edJobLocation: TcxDBComboBox;
    JvCaptionPanel8: TJvCaptionPanel;
    lblOneComplete: TLabel;
    lblOneBy: TLabel;
    lblDiscussed: TLabel;
    lblAgreed: TLabel;
    lblCustApproved: TLabel;
    lblJobDelay: TLabel;
    lblRequestCause: TLabel;
    lblCreateDate: TcxLabel;
    edLoggedIn: TcxDBDateEdit;
    lblCreatedBy: TcxLabel;
    edCreatedBy: TcxDBTextEdit;
    lblWorkorderClass: TcxLabel;
    cbWorkorderClass: TcxDBComboBox;
    lblInstalled: TcxLabel;
    cbInstalled: TcxDBComboBox;
    lblReinstateDate: TcxLabel;
    edReinstateDate: TcxDBDateEdit;
    lblWhoRequested: TcxLabel;
    edWhoRequested: TcxDBTextEdit;
    lblProblemArises: TcxLabel;
    edProblemArises: TcxDBDateEdit;
    lblRequestTurnedIn: TcxLabel;
    edRequestTurnedIn: TcxDBDateEdit;
    cxLabel4: TcxLabel;
    edworkorderCancelDate: TcxDBDateEdit;
    edStage1CompleteBy: TcxDBTextEdit;
    dbStage1Complete: TcxDBDateEdit;
    dbSolutionDiscussed: TcxDBDateEdit;
    dbSolutionAgreed: TcxDBDateEdit;
    dbCustomerApproved: TcxDBDateEdit;
    cbCauseJobDelay: TcxDBComboBox;
    cbRequestCause: TcxDBComboBox;
    edCustomerRequestComplete: TcxDBDateEdit;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    memCustomerRequestComments: TcxDBMemo;
    JvCaptionPanel2: TJvCaptionPanel;
    Label5: TLabel;
    Label6: TLabel;
    memComments: TcxDBMemo;
    edWorkorderWritten: TcxDBDateEdit;
    lblWorkorderWritten: TcxLabel;
    lblReturendToSales: TcxLabel;
    edReturnedToSales: TcxDBDateEdit;
    lblRecvdFromSales: TcxLabel;
    edRecvdFromSales: TcxDBDateEdit;
    edRecvdFromCSEng: TcxDBDateEdit;
    cxLabel5: TcxLabel;
    edTurnedIntoCSEng: TcxDBDateEdit;
    cxLabel7: TcxLabel;
    cbRegion: TcxDBComboBox;
    lblRegion: TcxLabel;
    cxLabel2: TcxLabel;
    edTargetedShopComplete: TcxDBDateEdit;
    grdParts: TcxGrid;
    gvParts: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    Level2: TcxGridLevel;
    memDescription: TcxDBRichEdit;
    cxLabel1: TcxLabel;
    dbStage2Complete: TcxDBDateEdit;
    edStage2CompleteBy: TcxDBTextEdit;
    lblComments: TcxLabel;
    lblContactName: TcxLabel;
    edContactName: TcxDBTextEdit;
    lblContactPhone: TcxLabel;
    edOfficePhone: TcxDBTextEdit;
    lblContactType: TcxLabel;
    cbContact1Type: TcxDBLookupComboBox;
    JvCaptionPanel3: TJvCaptionPanel;
    Label7: TLabel;
    Label8: TLabel;
    lblWoReceived: TcxLabel;
    edWoReceived: TcxDBDateEdit;
    lblPartsReceived: TcxLabel;
    edPartsReceived: TcxDBDateEdit;
    lblBinNumber: TcxLabel;
    edBinNumber: TcxDBTextEdit;
    lblTurnedintoSanding: TcxLabel;
    edTurnedIntoSanding: TcxDBDateEdit;
    lblRecvdfromSanding: TcxLabel;
    edRecvdfromSanding: TcxDBDateEdit;
    lblTurnedIntoPaintDept: TcxLabel;
    edTurnedintoPaintDept: TcxDBDateEdit;
    lblRecvdfromPaintDept: TcxLabel;
    edRecvdfromPaintDept: TcxDBDateEdit;
    cxLabel12: TcxLabel;
    edTurnedintoStainDept: TcxDBDateEdit;
    cxLabel13: TcxLabel;
    edRecvdfromStainDept: TcxDBDateEdit;
    lblActualShopComplete: TcxLabel;
    edActualShopComplete: TcxDBDateEdit;
    dbStage3Complete: TcxDBDateEdit;
    edStage3CompleteBy: TcxDBTextEdit;
    JvCaptionPanel5: TJvCaptionPanel;
    Label9: TLabel;
    Label10: TLabel;
    lblScheduledBy: TcxLabel;
    edScheduledBy: TcxDBLookupComboBox;
    lblConfirmedWith: TcxLabel;
    edConfirmedWith: TcxDBTextEdit;
    lblApptDate: TcxLabel;
    edApptDate: TcxDBDateEdit;
    lblTechnician: TcxLabel;
    edTechnician: TcxDBTextEdit;
    lblShippedDate: TcxLabel;
    edShippedDate: TcxDBDateEdit;
    edWorkorderScheduled: TcxDBDateEdit;
    cxLabel6: TcxLabel;
    edStage4CompleteBy: TcxDBTextEdit;
    dbStage4Complete: TcxDBDateEdit;
    lblStopNum: TcxLabel;
    edStopNum: TcxDBTextEdit;
    lblAppointmentTime: TcxLabel;
    edAppointmentTime: TcxDBTextEdit;
    lblArrivalTime: TcxLabel;
    edArrivalTime: TcxDBTextEdit;
    JvCaptionPanel4: TJvCaptionPanel;
    Label11: TLabel;
    Label12: TLabel;
    edStage5CompleteBy: TcxDBTextEdit;
    dbStage5Complete: TcxDBDateEdit;
    JvCaptionPanel10: TJvCaptionPanel;
    Label13: TLabel;
    Label14: TLabel;
    edDocsImagesComplete: TcxDBDateEdit;
    cxLabel3: TcxLabel;
    dbStage6Complete: TcxDBDateEdit;
    edStage6CompleteBy: TcxDBTextEdit;
    dbWOErrorsComplete: TcxDBDateEdit;
    lblWOErrorsComplete: TcxLabel;
    JvCaptionPanel9: TJvCaptionPanel;
    grdFollowUp: TcxGrid;
    grdFollowUpDBTableView1: TcxGridDBTableView;
    grdFollowUpDBTableView1datelogged: TcxGridDBColumn;
    grdFollowUpDBTableView1userlogged: TcxGridDBColumn;
    grdFollowUpDBTableView1Contact: TcxGridDBColumn;
    grdFollowUpDBTableView1why: TcxGridDBColumn;
    grdFollowUpDBTableView1changeto: TcxGridDBColumn;
    grdFollowUpLevel1: TcxGridLevel;
    JvCaptionPanel7: TJvCaptionPanel;
    grdContacts: TcxGrid;
    grdContactsDBTableView1: TcxGridDBTableView;
    grdContactsDBTableView1First_Name: TcxGridDBColumn;
    grdContactsDBTableView1Last_Name: TcxGridDBColumn;
    grdContactsDBTableView1Title: TcxGridDBColumn;
    grdContactsDBTableView1Phone: TcxGridDBColumn;
    grdContactsDBTableView1Cell: TcxGridDBColumn;
    grdContactsDBTableView1Fax: TcxGridDBColumn;
    grdContactsDBTableView1Email: TcxGridDBColumn;
    grdContactsDBTableView1Contact_Type: TcxGridDBColumn;
    grdContactsLevel3: TcxGridLevel;
    tbButtons: TToolBar;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    PCTPrint1: TPCTPrint;
    ToolButton1: TToolButton;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sWONum, sJobID : String;
  end;

var
  frmWODataEntry: TfrmWODataEntry;

implementation
uses udmJobSearch;

{$R *.dfm}

procedure TfrmWODataEntry.FormCreate(Sender: TObject);
begin
  FormRev := '0.0e';
  inherited;

end;

procedure TfrmWODataEntry.FormShow(Sender: TObject);
begin
  inherited;
  with dmJobSearch.qryWOform do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Workorder_View WHERE wonum = ''' + sWOnum + '''');
    Open;
    end;    // with

  with dmJobSearch.qryWOContact do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM ContactsView WHERE (Company_Name = ''' +(edContractor.Text) + '''');
    sql.Add('AND Contact_Type = ''' +  'Contractor'') OR (Job_Number = ' +  sJobID + ' AND ' + 'Contact_Type = ''Job'')');
    Open;
  end;

  with dmJobSearch.qryWOFollowup do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Changelog_Workorder WHERE woNum = ''' + sWONum + ''' ORDER BY LogInDate DESC');
    Open;
  end;
end;

end.
