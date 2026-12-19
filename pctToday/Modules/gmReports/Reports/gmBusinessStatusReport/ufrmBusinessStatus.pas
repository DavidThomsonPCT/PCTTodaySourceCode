unit ufrmBusinessStatus;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  Vcl.AppEvnts, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Data.Win.ADODB, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  cxTextEdit, cxCurrencyEdit, cxCalendar, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, cxGridExportLink;

type
  TfrmBusinessStatus = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    tvStatus: TcxGridDBTableView;
    lvStatus: TcxGridLevel;
    grdStatus: TcxGrid;
    qryStatus: TADODataSet;
    dsStatus: TDataSource;
    tvStatusContractorID: TcxGridDBColumn;
    tvStatusName: TcxGridDBColumn;
    tvStatusStreet_Number: TcxGridDBColumn;
    tvStatusStreet_Name: TcxGridDBColumn;
    tvStatusAddress2: TcxGridDBColumn;
    tvStatusCity: TcxGridDBColumn;
    tvStatusState: TcxGridDBColumn;
    tvStatusZip: TcxGridDBColumn;
    tvStatusPhone: TcxGridDBColumn;
    tvStatusOwner: TcxGridDBColumn;
    tvStatusCustomer_Type: TcxGridDBColumn;
    tvStatusLogInDate: TcxGridDBColumn;
    tvStatusLoggedInBy: TcxGridDBColumn;
    tvStatusLicenseNumber: TcxGridDBColumn;
    tvStatusBClassLicense: TcxGridDBColumn;
    tvStatusLicenseActive: TcxGridDBColumn;
    tvStatusActive_Bid_Amount: TcxGridDBColumn;
    tvStatusActive_Sales_Amount: TcxGridDBColumn;
    tvStatusLast_36_Mo_Finalized_Sales: TcxGridDBColumn;
    tvStatusID: TcxGridDBColumn;
    tvStatusExternalID: TcxGridDBColumn;
    tvStatusStatusID: TcxGridDBColumn;
    tvStatusOld_Status: TcxGridDBColumn;
    tvStatusOld_Stage: TcxGridDBColumn;
    tvStatusOld_Rep: TcxGridDBColumn;
    tvStatusNew_Status: TcxGridDBColumn;
    tvStatusNew_Stage: TcxGridDBColumn;
    tvStatusNew_Rep: TcxGridDBColumn;
    tvStatusComments: TcxGridDBColumn;
    tvStatusLast_Edit_Date: TcxGridDBColumn;
    tvStatusLast_Edit_User: TcxGridDBColumn;
    tvStatusPDS_Old_Rep: TcxGridDBColumn;
    tvStatusPDS_New_Rep: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    tvStatusUserID: TcxGridDBColumn;
    tvStatusFax: TcxGridDBColumn;
    tvStatusEmail: TcxGridDBColumn;
    tvStatusSales_Person: TcxGridDBColumn;
    tvStatusSales_Person_Last_Assigned_DT: TcxGridDBColumn;
    tvStatusSales_Person_Last_Assigned: TcxGridDBColumn;
    tvStatusBilling_Terms: TcxGridDBColumn;
    tvStatusAcctStatus: TcxGridDBColumn;
    tvStatusStatusDetail: TcxGridDBColumn;
    tvStatusAcctStage: TcxGridDBColumn;
    tvStatusPrimaryContactID: TcxGridDBColumn;
    tvStatusLastUpdateOn: TcxGridDBColumn;
    tvStatusLastUpdateBy: TcxGridDBColumn;
    tvStatusNext_Follow_Up: TcxGridDBColumn;
    tvStatusRanking: TcxGridDBColumn;
    tvStatusLast_Years_Volume: TcxGridDBColumn;
    tvStatusCurrent_Years_Volume: TcxGridDBColumn;
    tvStatusPercent_New_Construction: TcxGridDBColumn;
    tvStatusPercent_Remodel: TcxGridDBColumn;
    tvStatusDBColumn36MonthAvg: TcxGridDBColumn;
    tvStatusNextYearTotal: TcxGridDBColumn;
    tvStatusNextYearQ1Estimate: TcxGridDBColumn;
    tvStatusNextYearQ2Estimate: TcxGridDBColumn;
    tvStatusNextYearQ3Estimate: TcxGridDBColumn;
    tvStatusNextYearQ4Estimate: TcxGridDBColumn;
    tvStatusNextYearQ5Estimate: TcxGridDBColumn;
    tvStatusNextYearQ6Estimate: TcxGridDBColumn;
    tvStatusDBColumn2024_Sales_Forecast: TcxGridDBColumn;
    tvStatusDBColumn2023_Sales_Forecast: TcxGridDBColumn;
    tvStatusDBColumn2022_Sales_Forecast: TcxGridDBColumn;
    tvStatusDBColumn2021_Sales_Forecast: TcxGridDBColumn;
    tvStatusDBColumn2020_Sales_Forecast: TcxGridDBColumn;
    tvStatusDBColumn2019_Sales_Forecast: TcxGridDBColumn;
    tvStatusDBColumn2018_Sales_Forecast: TcxGridDBColumn;
    tvStatusDBColumn2017_Sales_Forecast: TcxGridDBColumn;
    tvStatusDBColumn2016_Sales_Forecast: TcxGridDBColumn;
    tvStatusDBColumn2015_Sales_Forecast: TcxGridDBColumn;
    tvStatusDBColumn2014_Sales_Forecast: TcxGridDBColumn;
    tvStatusDBColumn2024_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2023_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2022_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2021_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2020_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2019_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2018_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2017_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2016_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2015_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2014_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2013_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2012_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2011_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2010_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2009_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2008_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2007_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2006_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2005_Finalized_Sales: TcxGridDBColumn;
    tvStatusDBColumn2004_Finalized_Sales: TcxGridDBColumn;
    tvStatusLast_12_Mo_Finalized_Sales: TcxGridDBColumn;
    tvStatusLast_24_Mo_Finalized_Sales: TcxGridDBColumn;
    tvStatusNotesToAdmin: TcxGridDBColumn;
    tvStatusLead_Provider: TcxGridDBColumn;
    tvStatusLead_Type: TcxGridDBColumn;
    tvStatusLead_Category: TcxGridDBColumn;
    tvStatusLead_Source: TcxGridDBColumn;
    tvStatusJob_Site_Signs_Approved: TcxGridDBColumn;
    tvStatusFirst_Finalized_Sale_DT: TcxGridDBColumn;
    tvStatusTotal_Bid_Amount: TcxGridDBColumn;
    tvStatusTotal_Sales_Amount: TcxGridDBColumn;
    tvStatusWeb_Site: TcxGridDBColumn;
    tvStatusProject_Coord: TcxGridDBColumn;
    tvStatusTotal_Finalized_Sales: TcxGridDBColumn;
    tvStatusStatus_Note: TcxGridDBColumn;
    tvStatusArea_Region: TcxGridDBColumn;
    tvStatusStage_Last_Change_DT: TcxGridDBColumn;
    tvStatusPriority: TcxGridDBColumn;
    tvStatusPermit_Count: TcxGridDBColumn;
    tvStatusPermit_Sum: TcxGridDBColumn;
    tvStatusTrade: TcxGridDBColumn;
    tvStatusNextYearQ1Forecast: TcxGridDBColumn;
    tvStatusNextYearQ2Forecast: TcxGridDBColumn;
    tvStatusNextYearQ3Forecast: TcxGridDBColumn;
    tvStatusNextYearQ4Forecast: TcxGridDBColumn;
    tvStatusNextYearQ5Forecast: TcxGridDBColumn;
    tvStatusNextYearQ6Forecast: TcxGridDBColumn;
    tvStatusActiveJobs: TcxGridDBColumn;
    tvStatusBusinessProfile: TcxGridDBColumn;
    tvStatusStatusDetailName: TcxGridDBColumn;
    tvStatusDBColumn2011SalesForecastComment: TcxGridDBColumn;
    tvStatusTotal_Lost_Bid: TcxGridDBColumn;
    tvStatusPrimary_Const_Type: TcxGridDBColumn;
    tvStatusAreas: TcxGridDBColumn;
    tvStatusProjectValues: TcxGridDBColumn;
    tvStatusProjectsPerYear: TcxGridDBColumn;
    tvStatusUsesDesigner: TcxGridDBColumn;
    tvStatusCompanyFit: TcxGridDBColumn;
    tvStatusBuyingProfile_Comments: TcxGridDBColumn;
    tvStatusSubmit_Proposal_To: TcxGridDBColumn;
    tvStatusPrevious_Cabinet_Suppliers: TcxGridDBColumn;
    tvStatusYearsInBusiness: TcxGridDBColumn;
    tvStatusShowroomVisit: TcxGridDBColumn;
    tvStatusAvgCabCost: TcxGridDBColumn;
    tvStatusPDSSalesRep: TcxGridDBColumn;
    tvStatusBusinessFolderLink: TcxGridDBColumn;
    tvStatusLeadTimeRank: TcxGridDBColumn;
    tvStatusSpecialLeadTimeRank: TcxGridDBColumn;
    tvStatusAccountManagerID: TcxGridDBColumn;
    tvStatusStatusDetailID: TcxGridDBColumn;
    tvStatusComments_1: TcxGridDBColumn;
    tvStatusMatch: TcxGridDBColumn;
    ToolBar2: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    tvStatusClosedReason: TcxGridDBColumn;
    tvStatusClosedDescription: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure tvStatusCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure tvStatusEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmBusinessStatus: TfrmBusinessStatus;

implementation

uses uGasBinder, udmBusinessStatus;

{$R *.dfm}

procedure TfrmBusinessStatus.btnExcelClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdStatus, False, True, True, 'xls');
  end;
end;

procedure TfrmBusinessStatus.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmBusinessStatus.FormShow(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  qryStatus.Close;
  qryStatus.Open;
  SCreen.Cursor := crDefault;
end;

procedure TfrmBusinessStatus.tvStatusCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmBusinessStatus.tvStatusEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.

