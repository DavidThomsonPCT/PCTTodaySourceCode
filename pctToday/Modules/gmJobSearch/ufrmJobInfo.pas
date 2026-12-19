unit ufrmJobInfo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxGraphics, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxDropDownEdit, cxCalendar, cxDBEdit, cxMaskEdit,
  cxTextEdit, cxControls, cxContainer, cxEdit, cxLabel, StdCtrls, ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, ToolWin, ComCtrls, Menus,
  JvMenus, JvComponentBase, JvSystemPopup, JvExControls, JvGradient, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPSContainerLnk, cxMemo,
  cxCurrencyEdit, PCTPageSetup, PCTPrintPreview, PCTPrint, cxLookAndFeels,
  cxLookAndFeelPainters, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  cxClasses, dxPScxDBEditorLnks, dxPSTextLnk, dxPScxExtDBEditorLnks,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmJobInfo = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    pnlBasicJobInfo: TJvCaptionPanel;
    lblLeadType: TLabel;
    lblJobNum: TcxLabel;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    lblProjectType: TcxLabel;
    cbProjectType: TcxDBComboBox;
    edJobName: TcxDBTextEdit;
    cbContractor: TcxDBComboBox;
    lblStreetAddress: TcxLabel;
    lblJobLocation: TcxLabel;
    lblLead_Provider: TcxLabel;
    lblLead_Category: TcxLabel;
    lblLead_Source: TcxLabel;
    edLead_Provider: TcxDBTextEdit;
    cbJobLocation: TcxDBComboBox;
    edStreetNum: TcxDBTextEdit;
    lblNumberOfUnits: TcxLabel;
    edNumberOfUnits: TcxDBMaskEdit;
    edSalesInitial: TcxDBTextEdit;
    lblSalesInitial: TcxLabel;
    lblSiteReady: TcxLabel;
    edSiteReadyDate: TcxDBDateEdit;
    edFollowUpDate: TcxDBDateEdit;
    lblFollowUpDate: TcxLabel;
    lblLogInDate: TcxLabel;
    edLogInDate: TcxDBDateEdit;
    cbLeadType: TcxDBLookupComboBox;
    cbLeadCategory: TcxDBLookupComboBox;
    cbLeadSource: TcxDBComboBox;
    cxLabel4: TcxLabel;
    edStreetName: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edSuitePOBox: TcxDBTextEdit;
    ScrollBox1: TScrollBox;
    pnlNewBid: TJvCaptionPanel;
    lblBidAmount: TcxLabel;
    edBidAmount: TcxDBCurrencyEdit;
    cbBidLogType: TcxDBComboBox;
    lblBidType: TcxLabel;
    lblBidFootage: TcxLabel;
    edBidFootage: TcxDBMaskEdit;
    lblBidDate: TcxLabel;
    edBidDate: TcxDBDateEdit;
    cbContrJobStatus: TcxDBComboBox;
    lblContrJobStatus: TcxLabel;
    pnlNewSales: TJvCaptionPanel;
    lblBuyer: TcxLabel;
    lblOwner: TcxLabel;
    lblWoodType: TcxLabel;
    edWoodType: TcxDBTextEdit;
    edOwner: TcxDBTextEdit;
    edBuyer: TcxDBTextEdit;
    lblPercentOfFinish: TcxLabel;
    lblSalesAmount: TcxLabel;
    lblInstall: TcxLabel;
    cbInstall: TcxDBComboBox;
    edSoldAmount: TcxDBCurrencyEdit;
    edPercentOfFinish: TcxDBMaskEdit;
    lblSalesFootage: TcxLabel;
    lblSalesDate: TcxLabel;
    lblTeam: TcxLabel;
    edTeam: TcxDBComboBox;
    edSalesDate: TcxDBDateEdit;
    edSoldFootage: TcxDBMaskEdit;
    pnlCompletedSales: TJvCaptionPanel;
    lblCompSalesDate: TcxLabel;
    edCompSalesDate: TcxDBDateEdit;
    pnlFieldMeasure: TJvCaptionPanel;
    lblSalesFieldMeasure: TcxLabel;
    edSalesFieldMeasure: TcxDBDateEdit;
    lblScheduledForMeasure: TcxLabel;
    edScheduledForMeasure: TcxDBDateEdit;
    lblFinalFieldMeasure: TcxLabel;
    edFinalFieldMeasure: TcxDBDateEdit;
    pnlSalesEng: TJvCaptionPanel;
    lblDesignEngineeringDate: TcxLabel;
    edDesignEngineering: TcxDBDateEdit;
    lblConstructionEngineeringDate: TcxLabel;
    edConstructionEngineering: TcxDBDateEdit;
    lblSalesIssuesCompleted: TcxLabel;
    edSalesIssuesCompleted: TcxDBDateEdit;
    edImplementSalesIssues: TcxDBDateEdit;
    lblImplementSalesIssues: TcxLabel;
    pnlFinalizedSales: TJvCaptionPanel;
    lblPaintLF: TLabel;
    lblFinalizedDate: TcxLabel;
    edFinalizedDate: TcxDBDateEdit;
    edFinalizedAmount: TcxDBCurrencyEdit;
    lblFinalizedAmount: TcxLabel;
    lblCommittedDelivery: TcxLabel;
    edCommittedDelivery: TcxDBDateEdit;
    edSiteReadyDate2: TcxDBDateEdit;
    lblSiteReadyDate2: TcxLabel;
    lblProjectSuper: TcxLabel;
    edProjectSupervisor: TcxDBTextEdit;
    edOfficePhone: TcxDBMaskEdit;
    lblOfficePhone: TcxLabel;
    lblCellPhone: TcxLabel;
    edCellPhone: TcxDBMaskEdit;
    lblComments2: TcxLabel;
    memFinalizedSalesComments: TcxDBMemo;
    lblDeposit2: TcxLabel;
    edFinalSalesDeposit: TcxDBDateEdit;
    edFinalSalesCutDate: TcxDBDateEdit;
    lblCutDate2: TcxLabel;
    lblFinalSalesAmount: TcxLabel;
    edFinalSalesAmount: TcxDBCurrencyEdit;
    edWoodTypeFinal: TcxDBTextEdit;
    lblWoodTypeFinal: TcxLabel;
    lblFinalizedFootage: TcxLabel;
    edFinalizedFootage: TcxDBMaskEdit;
    edNoFinish: TcxDBMaskEdit;
    lblNoFinish: TcxLabel;
    lblClearFinish: TcxLabel;
    edClearFinish: TcxDBMaskEdit;
    lblStainFinish: TcxLabel;
    edStainFinish: TcxDBMaskEdit;
    edPercentFinishFinal: TcxDBMaskEdit;
    lblPercentFinishFinal: TcxLabel;
    lblFinishType: TcxLabel;
    edFinishType: TcxDBTextEdit;
    cbInstalled: TcxDBComboBox;
    lblInstalled: TcxLabel;
    lblPlannedShipped: TcxLabel;
    edPlannedShipped: TcxDBDateEdit;
    edPlannedInstall: TcxDBDateEdit;
    lblPlannedInstall: TcxLabel;
    edPaintLF: TcxDBMaskEdit;
    pnlShopEng: TJvCaptionPanel;
    lblShopEngineeringReview: TcxLabel;
    edShopEngineeringReview: TcxDBDateEdit;
    lblShopEngineeringCompleted: TcxLabel;
    edShopEngineeringCompleted: TcxDBDateEdit;
    lblFinalizedEngineering: TcxLabel;
    edFinalizedEngineering: TcxDBDateEdit;
    pnlDoorOrdering: TJvCaptionPanel;
    lblDoorSupplier: TcxLabel;
    edDoorSupplier: TcxDBTextEdit;
    edDoorAndFinishLeadTime: TcxDBTextEdit;
    lblDoorAndFinishLeadTime: TcxLabel;
    lblDoorOrderDate: TcxLabel;
    edDoorOrderDate: TcxDBDateEdit;
    lblConfirmedDoorsDue: TcxLabel;
    edConfirmedDoorsDue: TcxDBDateEdit;
    pnlScheduling: TJvCaptionPanel;
    lblCutDate: TcxLabel;
    edCutDate: TcxDBDateEdit;
    pnlMfg: TJvCaptionPanel;
    lblDoorPercentDelivered: TcxLabel;
    edDoorPercentDelivered: TcxDBMaskEdit;
    lblOrder: TcxLabel;
    edOrder: TcxDBTextEdit;
    edNailedDate: TcxDBDateEdit;
    lblNailedDate: TcxLabel;
    lblFinish: TcxLabel;
    edFinish: TcxDBDateEdit;
    edPercentOfJobComplete: TcxDBMaskEdit;
    lblPercentOfJobComplete: TcxLabel;
    pnlShipping: TJvCaptionPanel;
    lblPlannedShipDate: TcxLabel;
    edPlannedShippedDate: TcxDBDateEdit;
    lblDateShipped: TcxLabel;
    edDateShipped: TcxDBDateEdit;
    memShippingComments: TcxDBMemo;
    lblComments: TcxLabel;
    pnlAccounting: TJvCaptionPanel;
    lblDeposit: TcxLabel;
    edDepositReceived: TcxDBDateEdit;
    lblFinalInvoiceDate: TcxLabel;
    edFinalInvoice: TcxDBDateEdit;
    lblDateShipped2: TcxLabel;
    edDateShipped2: TcxDBDateEdit;
    edClosedByPayment: TcxDBDateEdit;
    lblClosedByPaymentDate: TcxLabel;
    pnlInstall: TJvCaptionPanel;
    lblPlannedInstallDate: TcxLabel;
    edPlannedInstallDate: TcxDBDateEdit;
    lblInstallCompleteDate: TcxLabel;
    edInstallCompleteDate: TcxDBDateEdit;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    cbPart: TcxDBComboBox;
    edJobNum: TcxDBTextEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
  private
    FJobID: Integer;
    procedure SetJobID(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: Integer read FJobID write SetJobID;
  end;

var
  frmJobInfo: TfrmJobInfo;

implementation
uses udmJobSearch, ufrmJobSearch;
{$R *.dfm}

procedure TfrmJobInfo.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;
end;

procedure TfrmJobInfo.FormMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
  inherited;
     with ScrollBox1.VertScrollBar do begin
    Position:= ScrollPos - (WheelDelta div 5);
  end;    // with
  Handled:= True;
end;

procedure TfrmJobInfo.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmJobSearch.qryJobInfo do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM dataentryview WHERE ctjobid = ''' + IntToStr(FJobID) + '''');
    Open;
  end;
end;

procedure TfrmJobInfo.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;

end.
