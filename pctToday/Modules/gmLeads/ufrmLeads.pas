unit ufrmLeads;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxPSCore, cxPC, cxControls, ComCtrls, ImgList, ToolWin,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, DB, uAssocExec,
  dxPScxCommon, ADODB, DateUtils, StrUtils, StdCtrls, cxGraphics,
  cxCustomData, cxVariants, cxCalendar, ExtCtrls, Menus, JvMenus,
  cxGridCustomPopupMenu, cxGridPopupMenu, JvComponent, JvComputerInfoEx,
  uPCTSecureForm, cxStyles, cxFilter, cxData, IniFiles,
  cxDataStorage, cxEdit, cxDBData, cxTextEdit, cxCurrencyEdit, cxDropDownEdit,
  cxCheckBox, cxDBLookupComboBox, cxHyperLinkEdit, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, PCTRefreshButton, PCTResetGrid, cxCalc, dxSkinsCore,
  dxSkinscxPCPainter, JvComponentBase, JvSystemPopup,
  cxFilterControlDialog, cxDateUtils, cxGridBandedTableView, ActnList, ExtActns,
  JvCreateProcess, uGridOperations, cxMemo, cxContainer,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, IOUtils,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  System.Actions, dxPScxDBEditorLnks, dxPSTextLnk, dxPScxExtDBEditorLnks,
  cxImageList, dxScrollbarAnnotations, ShellAPI, cxImageComboBox,
  cxEditRepositoryItems, cxButtonEdit, System.Types, Vcl.Buttons,
  dxCore, cxMaskEdit, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxSpellCheckerCore, dxSpellChecker, System.UITypes, dxPSImgLnk, dxUIAClasses;

type
  TfrmLeads = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    lvLeads: TcxGridLevel;
    grdLeads: TcxGrid;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvCustomers: TcxGridDBTableView;
    tvCustomersName: TcxGridDBColumn;
    tvCustomersOwner: TcxGridDBColumn;
    tvCustomersOffice_Location: TcxGridDBColumn;
    tvCustomersSales_Person: TcxGridDBColumn;
    tvCustomersNext_Follow_Up: TcxGridDBColumn;
    tvCustomersLeadTimeRank: TcxGridDBColumn;
    tvCustomersLast_Years_Volume: TcxGridDBColumn;
    tvCustomersStatus: TcxGridDBColumn;
    tvCustomers2011_Finalized_Sales: TcxGridDBColumn;
    tvCustomersLoggedInBy: TcxGridDBColumn;
    tvCustomersLogInDate: TcxGridDBColumn;
    tvCustomersLastChangedBy: TcxGridDBColumn;
    tvCustomersLastChangeDate: TcxGridDBColumn;
    tvCustomersNotesToAdmin: TcxGridDBColumn;
    tvCustomersLicenseNumber: TcxGridDBColumn;
    tvCustomersLead_Provider: TcxGridDBColumn;
    tvCustomersLead_Category: TcxGridDBColumn;
    tvCustomersLead_Source: TcxGridDBColumn;
    tvCustomersBilling_Terms: TcxGridDBColumn;
    tvCustomersStatusDetail: TcxGridDBColumn;
    tvCustomersID: TcxGridDBColumn;
    tvCustomersCustomer_Type: TcxGridDBColumn;
    tvCustomersJob_Site_Signs_Approved: TcxGridDBColumn;
    tvCustomersLast_12_Mo_Finalized_Sales: TcxGridDBColumn;
    tvCustomersLast3yrsFinalizedSales: TcxGridDBColumn;
    tvCustomersActive_Bid_Amount: TcxGridDBColumn;
    tvCustomersActive_Sales_Amount: TcxGridDBColumn;
    tvCustomersLead_Type: TcxGridDBColumn;
    tvCustomersFirstFinalizedSalesDate: TcxGridDBColumn;
    tvCustomersTotalBidAmount: TcxGridDBColumn;
    tvCustomersTotalSalesAmount: TcxGridDBColumn;
    tvCustomersProject_Coord: TcxGridDBColumn;
    tvCustomersTotal_Finalized_Sales: TcxGridDBColumn;
    tvCustomersStatus_Note: TcxGridDBColumn;
    tvCustomersArea_Region: TcxGridDBColumn;
    tvCustomersStage_Last_Change_DT: TcxGridDBColumn;
    tvCustomersLastAssignedDate: TcxGridDBColumn;
    tvCustomersPriority: TcxGridDBColumn;
    tvCustomersPermit_Count: TcxGridDBColumn;
    tvCustomersPermit_Sum: TcxGridDBColumn;
    tvCustomersStreet_Number: TcxGridDBColumn;
    tvCustomersStreet_Name: TcxGridDBColumn;
    tvCustomersAddress2: TcxGridDBColumn;
    tvCustomersState: TcxGridDBColumn;
    tvCustomersZip: TcxGridDBColumn;
    tvCustomersPhone: TcxGridDBColumn;
    tvCustomersCurrent_Years_Volume: TcxGridDBColumn;
    tvCustomers2010_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2009_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2008_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2007_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2006_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2005_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2004_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2003_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2002_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2001_Finalized_Sales: TcxGridDBColumn;
    tvCustomersRegion: TcxGridDBColumn;
    tvCustomers2013_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2012_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2014_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2015_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2016_Finalized_Sales: TcxGridDBColumn;
    tvCustomersSales_Person_Last_Assigned: TcxGridDBColumn;
    tvCustomersBusinessProfile: TcxGridDBColumn;
    tvCustomers2017_Finalized_Sales: TcxGridDBColumn;
    tvCustomersLast_Posted_Status: TcxGridDBColumn;
    tvCustomersLast_Posted_Stage: TcxGridDBColumn;
    tvCustomersLast_Edit_Date: TcxGridDBColumn;
    tvCustomers2018_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2019_Finalized_Sales: TcxGridDBColumn;
    tvCustomersTotal_Lost_Bid: TcxGridDBColumn;
    tvCustomersLast_Status_Comment: TcxGridDBColumn;
    tvCustomersLast_Status_Date: TcxGridDBColumn;
    tvCustomersPrimary_Const_Type: TcxGridDBColumn;
    tvCustomersAreas: TcxGridDBColumn;
    tvCustomersProjectValues: TcxGridDBColumn;
    tvCustomersProjectsPerYear: TcxGridDBColumn;
    tvCustomersUsesDesigner: TcxGridDBColumn;
    tvCustomersCompanyFit: TcxGridDBColumn;
    tvCustomersBuyingProfile_Comments: TcxGridDBColumn;
    tvCustomersPrimaryContactID: TcxGridDBColumn;
    tvCustomersSubmit_Proposal_To: TcxGridDBColumn;
    tvCustomersPrevious_Cabinet_Suppliers: TcxGridDBColumn;
    tvCustomersYearsInBusiness: TcxGridDBColumn;
    tvCustomersShowroomVisit: TcxGridDBColumn;
    tvCustomersAvgCabCost: TcxGridDBColumn;
    tvCustomersUsesCabs: TcxGridDBColumn;
    tvCustomersUsesSelections: TcxGridDBColumn;
    tvCustomersUsesCounters: TcxGridDBColumn;
    tvCustomersUsesFlooring: TcxGridDBColumn;
    tvCustomersUsesAppliances: TcxGridDBColumn;
    tvCustomersUsesWindowCovers: TcxGridDBColumn;
    tvCustomersServiceComments: TcxGridDBColumn;
    tvCustomersPermitRanking1: TcxGridDBColumn;
    tvCustomersPermitRanking2: TcxGridDBColumn;
    tvCustomersPermitRanking3: TcxGridDBColumn;
    tvCustomersPermitRanking4: TcxGridDBColumn;
    tvCustomersPermitRankingTotal: TcxGridDBColumn;
    tvCustomersPDSTargetCustomer: TcxGridDBColumn;
    tvCustomersPrivateTourDate: TcxGridDBColumn;
    tvCustomersLastFollowupComment: TcxGridDBColumn;
    tvCustomers2020_Finalized_Sales: TcxGridDBColumn;
    tvCustomersBusinessFolderLink: TcxGridDBColumn;
    tvCustomersDocsAvailable: TcxGridDBColumn;
    tvCustomers2021_Finalized_Sales: TcxGridDBColumn;
    tvCustomersMeetingCount: TcxGridDBColumn;
    tvCustomersLast_24_Mo_Finalized_Sales: TcxGridDBColumn;
    tvCustomersProposedSalesRep: TcxGridDBColumn;
    tvCustomersComment: TcxGridDBColumn;
    tvCustomersLeadTime: TcxGridDBColumn;
    tvCustomersHasSpecialLeadTime: TcxGridDBColumn;
    tvCustomersDaysFromLastFollowUp: TcxGridDBColumn;
    tvCustomersSchDaysBetweenFollowUp: TcxGridDBColumn;
    tvCustomersActionTaken: TcxGridDBColumn;
    tvCustomersDaysCount: TcxGridDBColumn;
    tvCustomersSchDaysCount: TcxGridDBColumn;
    tvCustomersUserName: TcxGridDBColumn;
    tvCustomersAccountManager: TcxGridDBColumn;
    tvCustomersMargin: TcxGridDBColumn;
    tvCustomersSalesRatio: TcxGridDBColumn;
    tvCustomersSalesRework: TcxGridDBColumn;
    tvCustomersRevPerDEhours: TcxGridDBColumn;
    tvCustomersTotalLostBidAmount3Yrs: TcxGridDBColumn;
    tvCustomersTotalShippedAmount3Yrs: TcxGridDBColumn;
    tvCustomersTotalReworkAmount3Yrs: TcxGridDBColumn;
    tvCustomersTotalJobDEHours: TcxGridDBColumn;
    tvCustomersCabinetCost: TcxGridDBColumn;
    tvCustomersComputerCost: TcxGridDBColumn;
    tvCustomers2022_Finalized_Sales: TcxGridDBColumn;
    tvCustomersPurposeID: TcxGridDBColumn;
    tvCustomersContractorStage: TcxGridDBColumn;
    tvCustomersContractorStatus: TcxGridDBColumn;
    tvCustomersBusinessType: TcxGridDBColumn;
    tvCustomersOpenClosed: TcxGridDBColumn;
    tvCustomersTimeInOpenClosed: TcxGridDBColumn;
    tvCustomersTimeInStage: TcxGridDBColumn;
    tvCustomersTimeInStatus: TcxGridDBColumn;
    tvTrades: TcxGridDBTableView;
    tvTradesName: TcxGridDBColumn;
    tvTradesOwner: TcxGridDBColumn;
    tvTradesOffice_Location: TcxGridDBColumn;
    tvTradesSales_Person: TcxGridDBColumn;
    tvTradesNext_Follow_Up: TcxGridDBColumn;
    tvTradesRanking: TcxGridDBColumn;
    tvTradesLast_Years_Volume: TcxGridDBColumn;
    tvTradesStatus: TcxGridDBColumn;
    tvTrades2009_Finalized_Sales: TcxGridDBColumn;
    tvTradesLoggedInBy: TcxGridDBColumn;
    tvTradesLogInDate: TcxGridDBColumn;
    tvTradesLastChangedBy: TcxGridDBColumn;
    tvTradesLastChangeDate: TcxGridDBColumn;
    tvTradesNotesToAdmin: TcxGridDBColumn;
    tvTradesLicenseNumber: TcxGridDBColumn;
    tvTradesLead_Provider: TcxGridDBColumn;
    tvTradesLead_Category: TcxGridDBColumn;
    tvTradesLead_Source: TcxGridDBColumn;
    tvTradesBilling_Terms: TcxGridDBColumn;
    tvTradesStatusDetail: TcxGridDBColumn;
    tvTradesID: TcxGridDBColumn;
    tvTradesCustomer_Type: TcxGridDBColumn;
    tvTradesJob_Site_Signs_Approved: TcxGridDBColumn;
    tvTradesLast_12_Mo_Finalized_Sales: TcxGridDBColumn;
    tvTradesLast_24_mo_Finalized_Sales: TcxGridDBColumn;
    tvTradesActive_Bid_Amount: TcxGridDBColumn;
    tvTradesActive_Sales_Amount: TcxGridDBColumn;
    tvTradesLead_Type: TcxGridDBColumn;
    tvTradesFirstFinalizedSalesDate: TcxGridDBColumn;
    tvTradesTotalBidAmount: TcxGridDBColumn;
    tvTradesTotalSalesAmount: TcxGridDBColumn;
    tvTradesProject_Coord: TcxGridDBColumn;
    tvTradesTotal_Finalized_Sales: TcxGridDBColumn;
    tvTradesStatus_Note: TcxGridDBColumn;
    tvTradesArea_Region: TcxGridDBColumn;
    tvTradesStage_Last_Change_DT: TcxGridDBColumn;
    tvTradesLastAssignedDate: TcxGridDBColumn;
    tvTradesPriority: TcxGridDBColumn;
    tvTradesPermit_Count: TcxGridDBColumn;
    tvTradesPermit_Sum: TcxGridDBColumn;
    tvTradesStreet_Number: TcxGridDBColumn;
    tvTradesStreet_Name: TcxGridDBColumn;
    tvTradesAddress2: TcxGridDBColumn;
    tvTradesState: TcxGridDBColumn;
    tvTradesZip: TcxGridDBColumn;
    tvTradesPhone: TcxGridDBColumn;
    tvTradesCurrent_Years_Volume: TcxGridDBColumn;
    tvTradesDBColumn2008_Finalized_Sales: TcxGridDBColumn;
    tvTradesDBColumn2007_Finalized_Sales: TcxGridDBColumn;
    tvTradesDBColumn2006_Finalized_Sales: TcxGridDBColumn;
    tvTradesDBColumn2005_Finalized_Sales: TcxGridDBColumn;
    tvTradesDBColumn2004_Finalized_Sales: TcxGridDBColumn;
    tvTradesDBColumn2003_Finalized_Sales: TcxGridDBColumn;
    tvTradesDBColumn2002_Finalized_Sales: TcxGridDBColumn;
    tvTradesDBColumn2001_Finalized_Sales: TcxGridDBColumn;
    tvTradesDBColumn2000_Finalized_Sales: TcxGridDBColumn;
    tvTradesDBColumn1999_Finalized_Sales: TcxGridDBColumn;
    tvTradesRegion: TcxGridDBColumn;
    tvTradesDBColumn2011_Finalized_Sales: TcxGridDBColumn;
    tvTradesDBColumn2010_Finalized_Sales: TcxGridDBColumn;
    tvTradesDBColumn2012_Finalized_Sales: TcxGridDBColumn;
    tvTradesDBColumn2013_Finalized_Sales: TcxGridDBColumn;
    tvTradesDBColumn2014_Finalized_Sales: TcxGridDBColumn;
    tvTradesSales_Person_Last_Assigned: TcxGridDBColumn;
    tvTradesBusinessProfile: TcxGridDBColumn;
    tvTradesDBColumn2015_Finalized_Sales: TcxGridDBColumn;
    tvTradesLast_Posted_Status: TcxGridDBColumn;
    tvTradesLast_Posted_Stage: TcxGridDBColumn;
    tvTradesLast_Edit_Date: TcxGridDBColumn;
    tvTradesDBColumn2016_Finalized_Sales: TcxGridDBColumn;
    tvTradesDBColumn2017_Finalized_Sales: TcxGridDBColumn;
    tvTradesTotal_Lost_Bid: TcxGridDBColumn;
    tvTradesLast_Status_Comment: TcxGridDBColumn;
    tvTradesLast_Status_Date: TcxGridDBColumn;
    tvTradesPrimary_Const_Type: TcxGridDBColumn;
    tvTradesAreas: TcxGridDBColumn;
    tvTradesProjectValues: TcxGridDBColumn;
    tvTradesProjectsPerYear: TcxGridDBColumn;
    tvTradesUsesDesigner: TcxGridDBColumn;
    tvTradesCompanyFit: TcxGridDBColumn;
    tvTradesBuyingProfile_Comments: TcxGridDBColumn;
    tvTradesPrimaryContactID: TcxGridDBColumn;
    tvTradesSubmit_Proposal_To: TcxGridDBColumn;
    tvTradesPrevious_Cabinet_Suppliers: TcxGridDBColumn;
    tvTradesYearsInBusiness: TcxGridDBColumn;
    tvTradesShowroomVisit: TcxGridDBColumn;
    tvTradesAvgCabCost: TcxGridDBColumn;
    tvTradesUsesCabs: TcxGridDBColumn;
    tvTradesUsesSelections: TcxGridDBColumn;
    tvTradesUsesCounters: TcxGridDBColumn;
    tvTradesUsesFlooring: TcxGridDBColumn;
    tvTradesUsesAppliances: TcxGridDBColumn;
    tvTradesUsesWindowCovers: TcxGridDBColumn;
    tvTradesServiceComments: TcxGridDBColumn;
    tvTradesPermitRanking1: TcxGridDBColumn;
    tvTradesPermitRanking2: TcxGridDBColumn;
    tvTradesPermitRanking3: TcxGridDBColumn;
    tvTradesPermitRanking4: TcxGridDBColumn;
    tvTradesPermitRankingTotal: TcxGridDBColumn;
    tvTradesPDSTargetCustomer: TcxGridDBColumn;
    tvTradesPrivateTourDate: TcxGridDBColumn;
    tvTradesLastFollowupComment: TcxGridDBColumn;
    tvTradesDBColumn2018_Finalized_Sales: TcxGridDBColumn;
    tvTradesBusinessFolderLink: TcxGridDBColumn;
    tvDesigners: TcxGridDBTableView;
    tvDesignersName: TcxGridDBColumn;
    tvDesignersOwner: TcxGridDBColumn;
    tvDesignersOffice_Location: TcxGridDBColumn;
    tvDesignersSales_Person: TcxGridDBColumn;
    tvDesignersNext_Follow_Up: TcxGridDBColumn;
    tvDesignersLeadTimeRank: TcxGridDBColumn;
    tvDesignersLast_Years_Volume: TcxGridDBColumn;
    tvDesignersStatus: TcxGridDBColumn;
    tvDesigners2009_Finalized_Sales: TcxGridDBColumn;
    tvDesignersLoggedInBy: TcxGridDBColumn;
    tvDesignersLogInDate: TcxGridDBColumn;
    tvDesignersLastChangedBy: TcxGridDBColumn;
    tvDesignersLastChangeDate: TcxGridDBColumn;
    tvDesignersNotesToAdmin: TcxGridDBColumn;
    tvDesignersLicenseNumber: TcxGridDBColumn;
    tvDesignersLead_Provider: TcxGridDBColumn;
    tvDesignersLead_Category: TcxGridDBColumn;
    tvDesignersLead_Source: TcxGridDBColumn;
    tvDesignersBilling_Terms: TcxGridDBColumn;
    tvDesignersStatusDetail: TcxGridDBColumn;
    tvDesignersID: TcxGridDBColumn;
    tvDesignersCustomer_Type: TcxGridDBColumn;
    tvDesignersJob_Site_Signs_Approved: TcxGridDBColumn;
    tvDesignersLast_12_Mo_Finalized_Sales: TcxGridDBColumn;
    tvDesignersLast3yrsFinalizedSales: TcxGridDBColumn;
    tvDesignersActive_Bid_Amount: TcxGridDBColumn;
    tvDesignersActive_Sales_Amount: TcxGridDBColumn;
    tvDesignersLead_Type: TcxGridDBColumn;
    tvDesignersFirstFinalizedSalesDate: TcxGridDBColumn;
    tvDesignersTotalBidAmount: TcxGridDBColumn;
    tvDesignersTotalSalesAmount: TcxGridDBColumn;
    tvDesignersProject_Coord: TcxGridDBColumn;
    tvDesignersTotal_Finalized_Sales: TcxGridDBColumn;
    tvDesignersStatus_Note: TcxGridDBColumn;
    tvDesignersArea_Region: TcxGridDBColumn;
    tvDesignersStage_Last_Change_DT: TcxGridDBColumn;
    tvDesignersLastAssignedDate: TcxGridDBColumn;
    tvDesignersPriority: TcxGridDBColumn;
    tvDesignersPermit_Count: TcxGridDBColumn;
    tvDesignersPermit_Sum: TcxGridDBColumn;
    tvDesignersStreet_Number: TcxGridDBColumn;
    tvDesignersStreet_Name: TcxGridDBColumn;
    tvDesignersAddress2: TcxGridDBColumn;
    tvDesignersState: TcxGridDBColumn;
    tvDesignersZip: TcxGridDBColumn;
    tvDesignersPhone: TcxGridDBColumn;
    tvDesignersCurrent_Years_Volume: TcxGridDBColumn;
    tvDesigners2008_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2007_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2006_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2005_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2004_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2003_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2002_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2001_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2000_Finalized_Sales: TcxGridDBColumn;
    tvDesigners1999_Finalized_Sales: TcxGridDBColumn;
    tvDesignersRegion: TcxGridDBColumn;
    tvDesigners2011_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2010_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2012_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2013_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2014_Finalized_Sales: TcxGridDBColumn;
    tvDesignersSales_Person_Last_Assigned: TcxGridDBColumn;
    tvDesignersBusinessProfile: TcxGridDBColumn;
    tvDesigners2015_Finalized_Sales: TcxGridDBColumn;
    tvDesignersLast_Posted_Status: TcxGridDBColumn;
    tvDesignersLast_Posted_Stage: TcxGridDBColumn;
    tvDesignersLast_Edit_Date: TcxGridDBColumn;
    tvDesigners2016_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2017_Finalized_Sales: TcxGridDBColumn;
    tvDesignersTotal_Lost_Bid: TcxGridDBColumn;
    tvDesignersLast_Status_Comment: TcxGridDBColumn;
    tvDesignersLast_Status_Date: TcxGridDBColumn;
    tvDesignersPrimary_Const_Type: TcxGridDBColumn;
    tvDesignersAreas: TcxGridDBColumn;
    tvDesignersProjectValues: TcxGridDBColumn;
    tvDesignersProjectsPerYear: TcxGridDBColumn;
    tvDesignersUsesDesigner: TcxGridDBColumn;
    tvDesignersCompanyFit: TcxGridDBColumn;
    tvDesignersBuyingProfile_Comments: TcxGridDBColumn;
    tvDesignersPrimaryContactID: TcxGridDBColumn;
    tvDesignersSubmit_Proposal_To: TcxGridDBColumn;
    tvDesignersPrevious_Cabinet_Suppliers: TcxGridDBColumn;
    tvDesignersYearsInBusiness: TcxGridDBColumn;
    tvDesignersShowroomVisit: TcxGridDBColumn;
    tvDesignersAvgCabCost: TcxGridDBColumn;
    tvDesignersUsesCabs: TcxGridDBColumn;
    tvDesignersUsesSelections: TcxGridDBColumn;
    tvDesignersUsesCounters: TcxGridDBColumn;
    tvDesignersUsesFlooring: TcxGridDBColumn;
    tvDesignersUsesAppliances: TcxGridDBColumn;
    tvDesignersUsesWindowCovers: TcxGridDBColumn;
    tvDesignersServiceComments: TcxGridDBColumn;
    tvDesignersPermitRanking1: TcxGridDBColumn;
    tvDesignersPermitRanking2: TcxGridDBColumn;
    tvDesignersPermitRanking3: TcxGridDBColumn;
    tvDesignersPermitRanking4: TcxGridDBColumn;
    tvDesignersPermitRankingTotal: TcxGridDBColumn;
    tvDesignersPDSTargetCustomer: TcxGridDBColumn;
    tvDesignersPrivateTourDate: TcxGridDBColumn;
    tvDesignersLastFollowupComment: TcxGridDBColumn;
    tvDesigners2018_Finalized_Sales: TcxGridDBColumn;
    tvDesignersBusinessFolderLink: TcxGridDBColumn;
    tvDesignersDocsAvailable: TcxGridDBColumn;
    tvDesigners2019_Finalized_Sales: TcxGridDBColumn;
    tvDesignersMeetingCount: TcxGridDBColumn;
    tvDesignersLast_24_Mo_Finalized_Sales: TcxGridDBColumn;
    tvDesignersProposedSalesRep: TcxGridDBColumn;
    tvDesignersComment: TcxGridDBColumn;
    tvDesignersLeadTime: TcxGridDBColumn;
    tvDesignersHasSpecialLeadTime: TcxGridDBColumn;
    tvDesignersDaysFromLastFollowUp: TcxGridDBColumn;
    tvDesignersSchDaysBetweenFollowUp: TcxGridDBColumn;
    tvDesignersActionTaken: TcxGridDBColumn;
    tvDesignersDaysCount: TcxGridDBColumn;
    tvDesignersSchDaysCount: TcxGridDBColumn;
    tvDesignersUserName: TcxGridDBColumn;
    tvDesignersAccountManager: TcxGridDBColumn;
    tvDesignersMargin: TcxGridDBColumn;
    tvDesignersSalesRatio: TcxGridDBColumn;
    tvDesignersSalesRework: TcxGridDBColumn;
    tvDesignersRevPerDEhours: TcxGridDBColumn;
    tvDesignersTotalLostBidAmount3Yrs: TcxGridDBColumn;
    tvDesignersTotalShippedAmount3Yrs: TcxGridDBColumn;
    tvDesignersTotalReworkAmount3Yrs: TcxGridDBColumn;
    tvDesignersTotalJobDEHours: TcxGridDBColumn;
    tvDesignersCabinetCost: TcxGridDBColumn;
    tvDesignersComputerCost: TcxGridDBColumn;
    tvDesigners2020_Finalized_Sales: TcxGridDBColumn;
    tvDesignersPurposeID: TcxGridDBColumn;
    tvDesignersContractorStage: TcxGridDBColumn;
    tvDesignersContractorStatus: TcxGridDBColumn;
    tvDesignersBusinessType: TcxGridDBColumn;
    tvDesignersOpenClosed: TcxGridDBColumn;
    tvDesignersTimeInOpenClosed: TcxGridDBColumn;
    tvDesignersTimeInStage: TcxGridDBColumn;
    tvDesignersTimeInStatus: TcxGridDBColumn;
    tvArchitects: TcxGridDBTableView;
    tvArchitectsName: TcxGridDBColumn;
    tvArchitectsOwner: TcxGridDBColumn;
    tvArchitectsOffice_Location: TcxGridDBColumn;
    tvArchitectsSales_Person: TcxGridDBColumn;
    tvArchitectsNext_Follow_Up: TcxGridDBColumn;
    tvArchitectsLeadTimeRank: TcxGridDBColumn;
    tvArchitectsLast_Years_Volume: TcxGridDBColumn;
    tvArchitectsStatus: TcxGridDBColumn;
    tvArchitects2009_Finalized_Sales: TcxGridDBColumn;
    tvArchitectsLoggedInBy: TcxGridDBColumn;
    tvArchitectsLogInDate: TcxGridDBColumn;
    tvArchitectsLastChangedBy: TcxGridDBColumn;
    tvArchitectsLastChangeDate: TcxGridDBColumn;
    tvArchitectsNotesToAdmin: TcxGridDBColumn;
    tvArchitectsLicenseNumber: TcxGridDBColumn;
    tvArchitectsLead_Provider: TcxGridDBColumn;
    tvArchitectsLead_Category: TcxGridDBColumn;
    tvArchitectsLead_Source: TcxGridDBColumn;
    tvArchitectsBilling_Terms: TcxGridDBColumn;
    tvArchitectsStatusDetail: TcxGridDBColumn;
    tvArchitectsID: TcxGridDBColumn;
    tvArchitectsCustomer_Type: TcxGridDBColumn;
    tvArchitectsJob_Site_Signs_Approved: TcxGridDBColumn;
    tvArchitectsLast_12_Mo_Finalized_Sales: TcxGridDBColumn;
    tvArchitectsLast3yrsFinalizedSales: TcxGridDBColumn;
    tvArchitectsActive_Bid_Amount: TcxGridDBColumn;
    tvArchitectsActive_Sales_Amount: TcxGridDBColumn;
    tvArchitectsLead_Type: TcxGridDBColumn;
    tvArchitectsFirstFinalizedSalesDate: TcxGridDBColumn;
    tvArchitectsTotalBidAmount: TcxGridDBColumn;
    tvArchitectsTotalSalesAmount: TcxGridDBColumn;
    tvArchitectsProject_Coord: TcxGridDBColumn;
    tvArchitectsTotal_Finalized_Sales: TcxGridDBColumn;
    tvArchitectsStatus_Note: TcxGridDBColumn;
    tvArchitectsArea_Region: TcxGridDBColumn;
    tvArchitectsStage_Last_Change_DT: TcxGridDBColumn;
    tvArchitectsLastAssignedDate: TcxGridDBColumn;
    tvArchitectsPriority: TcxGridDBColumn;
    tvArchitectsPermit_Count: TcxGridDBColumn;
    tvArchitectsPermit_Sum: TcxGridDBColumn;
    tvArchitectsStreet_Number: TcxGridDBColumn;
    tvArchitectsStreet_Name: TcxGridDBColumn;
    tvArchitectsAddress2: TcxGridDBColumn;
    tvArchitectsState: TcxGridDBColumn;
    tvArchitectsZip: TcxGridDBColumn;
    tvArchitectsPhone: TcxGridDBColumn;
    tvArchitectsCurrent_Years_Volume: TcxGridDBColumn;
    tvArchitects2008_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2007_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2006_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2005_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2004_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2003_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2002_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2001_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2000_Finalized_Sales: TcxGridDBColumn;
    tvArchitects1999_Finalized_Sales: TcxGridDBColumn;
    tvArchitectsRegion: TcxGridDBColumn;
    tvArchitects2011_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2010_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2012_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2013_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2014_Finalized_Sales: TcxGridDBColumn;
    tvArchitectsSales_Person_Last_Assigned: TcxGridDBColumn;
    tvArchitectsBusinessProfile: TcxGridDBColumn;
    tvArchitects2015_Finalized_Sales: TcxGridDBColumn;
    tvArchitectsLast_Posted_Status: TcxGridDBColumn;
    tvArchitectsLast_Posted_Stage: TcxGridDBColumn;
    tvArchitectsLast_Edit_Date: TcxGridDBColumn;
    tvArchitects2016_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2017_Finalized_Sales: TcxGridDBColumn;
    tvArchitectsTotal_Lost_Bid: TcxGridDBColumn;
    tvArchitectsLast_Status_Comment: TcxGridDBColumn;
    tvArchitectsLast_Status_Date: TcxGridDBColumn;
    tvArchitectsPrimary_Const_Type: TcxGridDBColumn;
    tvArchitectsAreas: TcxGridDBColumn;
    tvArchitectsProjectValues: TcxGridDBColumn;
    tvArchitectsProjectsPerYear: TcxGridDBColumn;
    tvArchitectsUsesDesigner: TcxGridDBColumn;
    tvArchitectsCompanyFit: TcxGridDBColumn;
    tvArchitectsBuyingProfile_Comments: TcxGridDBColumn;
    tvArchitectsPrimaryContactID: TcxGridDBColumn;
    tvArchitectsSubmit_Proposal_To: TcxGridDBColumn;
    tvArchitectsPrevious_Cabinet_Suppliers: TcxGridDBColumn;
    tvArchitectsYearsInBusiness: TcxGridDBColumn;
    tvArchitectsShowroomVisit: TcxGridDBColumn;
    tvArchitectsAvgCabCost: TcxGridDBColumn;
    tvArchitectsUsesCabs: TcxGridDBColumn;
    tvArchitectsUsesSelections: TcxGridDBColumn;
    tvArchitectsUsesCounters: TcxGridDBColumn;
    tvArchitectsUsesFlooring: TcxGridDBColumn;
    tvArchitectsUsesAppliances: TcxGridDBColumn;
    tvArchitectsUsesWindowCovers: TcxGridDBColumn;
    tvArchitectsServiceComments: TcxGridDBColumn;
    tvArchitectsPermitRanking1: TcxGridDBColumn;
    tvArchitectsPermitRanking2: TcxGridDBColumn;
    tvArchitectsPermitRanking3: TcxGridDBColumn;
    tvArchitectsPermitRanking4: TcxGridDBColumn;
    tvArchitectsPermitRankingTotal: TcxGridDBColumn;
    tvArchitectsPDSTargetCustomer: TcxGridDBColumn;
    tvArchitectsPrivateTourDate: TcxGridDBColumn;
    tvArchitectsLastFollowupComment: TcxGridDBColumn;
    tvArchitects2018_Finalized_Sales: TcxGridDBColumn;
    tvArchitectsBusinessFolderLink: TcxGridDBColumn;
    tvArchitectsDocsAvailable: TcxGridDBColumn;
    tvArchitects2019_Finalized_Sales: TcxGridDBColumn;
    tvArchitectsMeetingCount: TcxGridDBColumn;
    tvArchitectsLast_24_Mo_Finalized_Sales: TcxGridDBColumn;
    tvArchitectsProposedSalesRep: TcxGridDBColumn;
    tvArchitectsComment: TcxGridDBColumn;
    tvArchitectsLeadTime: TcxGridDBColumn;
    tvArchitectsHasSpecialLeadTime: TcxGridDBColumn;
    tvArchitectsDaysFromLastFollowUp: TcxGridDBColumn;
    tvArchitectsSchDaysBetweenFollowUp: TcxGridDBColumn;
    tvArchitectsActionTaken: TcxGridDBColumn;
    tvArchitectsDaysCount: TcxGridDBColumn;
    tvArchitectsSchDaysCount: TcxGridDBColumn;
    tvArchitectsUserName: TcxGridDBColumn;
    tvArchitectsAccountManager: TcxGridDBColumn;
    tvArchitectsMargin: TcxGridDBColumn;
    tvArchitectsSalesRatio: TcxGridDBColumn;
    tvArchitectsSalesRework: TcxGridDBColumn;
    tvArchitectsRevPerDEhours: TcxGridDBColumn;
    tvArchitectsTotalLostBidAmount3Yrs: TcxGridDBColumn;
    tvArchitectsTotalShippedAmount3Yrs: TcxGridDBColumn;
    tvArchitectsTotalReworkAmount3Yrs: TcxGridDBColumn;
    tvArchitectsTotalJobDEHours: TcxGridDBColumn;
    tvArchitectsCabinetCost: TcxGridDBColumn;
    tvArchitectsComputerCost: TcxGridDBColumn;
    tvArchitects2022_Finalized_Sales: TcxGridDBColumn;
    tvArchitectsPurposeID: TcxGridDBColumn;
    tvArchitectsContractorStage: TcxGridDBColumn;
    tvArchitectsContractorStatus: TcxGridDBColumn;
    tvArchitectsBusinessType: TcxGridDBColumn;
    tvArchitectsOpenClosed: TcxGridDBColumn;
    tvArchitectsTimeInOpenClosed: TcxGridDBColumn;
    tvArchitectsTimeInStage: TcxGridDBColumn;
    tvArchitectsTimeInStatus: TcxGridDBColumn;

    lblLoadingGrid: TLabel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    JvMainMenu1: TJvMainMenu;
    mitmReports: TMenuItem;
    mitmRptSalesReports: TMenuItem;
    mitmRptBidReport: TMenuItem;
    mitmRptSalesReport: TMenuItem;
    mitmRptFinalizedSalesReport: TMenuItem;
    imgApplication: TImage;
    tvCompetitors: TcxGridDBTableView;
    tvCompetitorsCompanyName: TcxGridDBColumn;
    tvCompetitorsCity: TcxGridDBColumn;
    tvCompetitorsWebSiteURL: TcxGridDBColumn;
    tvCompetitorsYearlyRevenue: TcxGridDBColumn;
    tvCompetitorsNumberOfEmployees: TcxGridDBColumn;
    tvCompetitorsPlantSquareFootage: TcxGridDBColumn;
    tvCompetitorsCabinetSource: TcxGridDBColumn;
    tvCompetitorsPriceComparison: TcxGridDBColumn;
    tvCompetitorsQualityComparison: TcxGridDBColumn;
    tvCompetitorsID: TcxGridDBColumn;
    mitmRptLostBidReport: TMenuItem;
    JvSystemPopup1: TJvSystemPopup;
    popSystem: TJvPopupMenu;
    About1: TMenuItem;
    mitmRptOffice: TMenuItem;
    mitmRptNewJobRecords: TMenuItem;
    mitmRptOutSideServices: TMenuItem;
    mitmRptCustomerSurveys: TMenuItem;
    mitmRptCustomerService: TMenuItem;
    mitmrptBidsFollowupReport: TMenuItem;
    tvSoldLog: TcxGridDBTableView;
    tvSoldLogJobnum: TcxGridDBColumn;
    tvSoldLogPart: TcxGridDBColumn;
    tvSoldLogContractor: TcxGridDBColumn;
    tvSoldLogOwner: TcxGridDBColumn;
    tvSoldLogJob_Location: TcxGridDBColumn;
    tvSoldLogJob_Name: TcxGridDBColumn;
    tvSoldLogGreen_Folder_Completed: TcxGridDBColumn;
    tvSoldLogFinalized_Sales: TcxGridDBColumn;
    tvSoldLogFinalized_Sales_Amount: TcxGridDBColumn;
    tvSoldLogLF_Size: TcxGridDBColumn;
    tvSoldLogTarget_Finalized_DT: TcxGridDBColumn;
    tvSoldLogTarget_Finalized_Amount: TcxGridDBColumn;
    tvSoldLogTarget_Final_LF: TcxGridDBColumn;
    tvSoldLogNumber_of_Units: TcxGridDBColumn;
    tvSoldLogSales_Initial: TcxGridDBColumn;
    tvSoldLogctJobID: TcxGridDBColumn;
    tvSoldLogForecast_Last_Change_By: TcxGridDBColumn;
    tvSoldLogSite_Ready_Date: TcxGridDBColumn;
    tvSoldLogDeposit_Invoiced: TcxGridDBColumn;
    tvSoldLogDeposit_Received: TcxGridDBColumn;
    tvSoldLogDesign_Deposit_Received: TcxGridDBColumn;
    tvSoldLogApproved_Sales: TcxGridDBColumn;
    tvSoldLogTarget_GrnFldr_Complete_DT: TcxGridDBColumn;
    tvSoldLogwhy: TcxGridDBColumn;
    tvSoldLogdatelogged: TcxGridDBColumn;
    tvSoldLogMfg_Start: TcxGridDBColumn;
    tvSoldLogCommitted_Delivery_Qualifier: TcxGridDBColumn;
    tvSoldLogJobFolderLink: TcxGridDBColumn;
    tvSoldLogRecordType: TcxGridDBColumn;
    tvSoldLogApp_Job_ID: TcxGridDBColumn;
    tvSoldLogJobStage: TcxGridDBColumn;
    mitmrptNewJobLeadsReport: TMenuItem;
    ContractorFollowupsReport1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    TaskTrackingReport1: TMenuItem;
    DeliverySchedule1: TMenuItem;
    ShippedReport1: TMenuItem;
    SalesOverviewReport1: TMenuItem;
    CustomDesignEngineerTasks1: TMenuItem;
    ProductionDesignEngineerTasks1: TMenuItem;
    tvSoldLogCustomer_Expected_Delivery: TcxGridDBColumn;
    popBidLogPopup: TPopupMenu;
    OpenTaskTracking: TMenuItem;
    OpenCustomApps: TMenuItem;
    OpenSalesIssues: TMenuItem;
    SalesForecast1: TMenuItem;
    GreenFolderComplete1: TMenuItem;
    InstallScorecard1: TMenuItem;
    tvCompetitorsCompanyStatus: TcxGridDBColumn;
    tvCabDelivery: TcxGridDBTableView;
    tvCabDeliveryID: TcxGridDBColumn;
    tvCabDeliveryJobNum: TcxGridDBColumn;
    tvCabDeliveryPart: TcxGridDBColumn;
    tvCabDeliverySales_Class: TcxGridDBColumn;
    tvCabDeliveryContractor: TcxGridDBColumn;
    tvCabDeliveryJob_Name: TcxGridDBColumn;
    tvCabDeliveryJob_Location: TcxGridDBColumn;
    tvCabDeliverySales_Initial: TcxGridDBColumn;
    tvCabDeliveryApproved_Sales: TcxGridDBColumn;
    tvCabDeliverySite_Ready_Date: TcxGridDBColumn;
    tvCabDeliveryloggedin: TcxGridDBColumn;
    tvCabDeliverybidsubmitted: TcxGridDBColumn;
    tvCabDeliverynextfollowupdate: TcxGridDBColumn;
    tvCabDeliverybidresult: TcxGridDBColumn;
    tvCabDeliverybidamount: TcxGridDBColumn;
    tvCabDeliverybidlogtype: TcxGridDBColumn;
    tvCabDeliveryNumber_Of_Units: TcxGridDBColumn;
    tvCabDeliverybidresultdate: TcxGridDBColumn;
    tvCabDeliveryawardedto: TcxGridDBColumn;
    tvCabDeliveryawardreason: TcxGridDBColumn;
    tvCabDeliveryteam: TcxGridDBColumn;
    tvCabDeliveryLead_Category: TcxGridDBColumn;
    tvCabDeliveryLead_Source: TcxGridDBColumn;
    tvCabDeliveryLead_Provider: TcxGridDBColumn;
    tvCabDeliveryLost_Sales_Date: TcxGridDBColumn;
    tvCabDeliveryFinalized_Sales: TcxGridDBColumn;
    tvCabDeliveryLoggedInBy: TcxGridDBColumn;
    tvCabDeliveryClose_Detail_ID: TcxGridDBColumn;
    tvCabDeliveryGreenFolderLink: TcxGridDBColumn;
    tvCabDeliveryCommitted_Delivery_Date: TcxGridDBColumn;
    tvCabDeliveryStreet_Num: TcxGridDBColumn;
    tvCabDeliveryStreet_Name: TcxGridDBColumn;
    tvCabDeliverySuitePOBox: TcxGridDBColumn;
    tvCabDeliveryState: TcxGridDBColumn;
    tvCabDeliveryZip: TcxGridDBColumn;
    tvCabDeliveryTotalTimeOnJob: TcxGridDBColumn;
    tvCabDeliveryTotalTimeOnJobEng: TcxGridDBColumn;
    tvCabDeliveryJobStage: TcxGridDBColumn;
    tvCabDeliveryLF_SIZE: TcxGridDBColumn;
    tvCabDeliverySales_Amount: TcxGridDBColumn;
    tvCabDeliveryFinalized_Sales_Amount: TcxGridDBColumn;
    tvCabDeliveryLF_Size_Final: TcxGridDBColumn;
    tvCabDeliveryDepartment: TcxGridDBColumn;
    tvCabDeliveryGreen_Folder_Completed: TcxGridDBColumn;
    tvCabDeliveryDeposit_Received: TcxGridDBColumn;
    tvCabDeliveryDeposit_Invoiced: TcxGridDBColumn;
    tvCabDeliveryEst_Date: TcxGridDBColumn;
    tvCabDeliveryEst_LowAmount: TcxGridDBColumn;
    tvCabDeliveryEst_LF: TcxGridDBColumn;
    tvCabDeliveryEst_HighAmount: TcxGridDBColumn;
    tvCabDeliveryQualifying_Close_Date: TcxGridDBColumn;
    tvCabDeliveryCustomer_Expected_Delivery: TcxGridDBColumn;
    tvCabDeliveryDesign_Deposit_Received: TcxGridDBColumn;
    tvCabDeliveryDesignAgreementDate: TcxGridDBColumn;
    tvCabDeliveryDesignAgreementAmount: TcxGridDBColumn;
    tvCabDeliveryNew_Sales_Initial: TcxGridDBColumn;
    tvCabDeliveryMfg_Start: TcxGridDBColumn;
    tvCabDeliveryPlanned_Install_Date: TcxGridDBColumn;
    tvCabDeliveryLast_FollowedUp_On: TcxGridDBColumn;
    tvCabDeliveryDelComments: TcxGridDBColumn;
    tvCabDeliveryDaysBetween_CommitSite: TcxGridDBColumn;
    tvCabDeliveryLFbid: TcxGridDBColumn;
    tvCabDeliveryShipped: TcxGridDBColumn;
    tvCabDeliveryServices: TcxGridDBColumn;
    tvCabDeliveryDaysFromLastFollowUp: TcxGridDBColumn;
    tvCabDeliveryCommittedDeliveryWeeks: TcxGridDBColumn;
    tvCabDeliveryDelivery_Comments: TcxGridDBColumn;
    tvCabDeliveryCommitted_Delivery_Qualifier: TcxGridDBColumn;
    tvCabDeliveryRecordType: TcxGridDBColumn;
    tvCabDeliveryApp_Job_ID: TcxGridDBColumn;
    tvSoldLogProcess: TcxGridDBColumn;
    tvSoldLogTarget_Sales_DT: TcxGridDBColumn;
    tvSoldLogCommitted_Delivery_Date: TcxGridDBColumn;
    tvSoldLognextfollowupdate: TcxGridDBColumn;
    tvSoldLogDate: TcxGridDBColumn;
    tvSoldLogSalesClass: TcxGridDBColumn;
    tvCompetitorsLinkToBids: TcxGridDBColumn;
    tvSoldLogSales_Amount: TcxGridDBColumn;
    pmPeriod: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    ContractorStatusStageHistory1: TMenuItem;
    tvSoldLogServices: TcxGridDBColumn;
    tvSoldLogPlannedInstall: TcxGridDBColumn;
    tvSoldLogGFC_Missing_Comments: TcxGridDBColumn;
    tvSoldLogdesign_Deposit_amount: TcxGridDBColumn;
    tvSoldLogDeposit_amount: TcxGridDBColumn;
    SalesFollowupReport1: TMenuItem;
    tvSoldLogTotalDesEngTime: TcxGridDBColumn;
    imgLstSortGlyphs: TcxImageList;
    cxLookAndFeelController1: TcxLookAndFeelController;
    ApplianceOverview1: TMenuItem;
    cxEditRepository1: TcxEditRepository;
    cxEditRepository1ImageComboBoxItem1: TcxEditRepositoryImageComboBoxItem;
    updateJobStage: TADOCommand;
    tvAppDelivery: TcxGridDBTableView;
    tvAppDeliveryID: TcxGridDBColumn;
    tvAppDeliveryJobNum: TcxGridDBColumn;
    tvAppDeliveryPart: TcxGridDBColumn;
    tvAppDeliverySales_Class: TcxGridDBColumn;
    tvAppDeliveryContractor: TcxGridDBColumn;
    tvAppDeliveryJob_Name: TcxGridDBColumn;
    tvAppDeliveryJob_Location: TcxGridDBColumn;
    tvAppDeliverySales_Initial: TcxGridDBColumn;
    tvAppDeliveryApproved_Sales: TcxGridDBColumn;
    tvAppDeliveryloggedin: TcxGridDBColumn;
    tvAppDeliverybidsubmitted: TcxGridDBColumn;
    tvAppDeliverynextfollowupdate: TcxGridDBColumn;
    tvAppDeliverybidresult: TcxGridDBColumn;
    tvAppDeliverybidamount: TcxGridDBColumn;
    tvAppDeliverybidlogtype: TcxGridDBColumn;
    tvAppDeliveryNumber_Of_Units: TcxGridDBColumn;
    tvAppDeliverybidresultdate: TcxGridDBColumn;
    tvAppDeliveryawardedto: TcxGridDBColumn;
    tvAppDeliveryawardreason: TcxGridDBColumn;
    tvAppDeliveryteam: TcxGridDBColumn;
    tvAppDeliveryLead_Category: TcxGridDBColumn;
    tvAppDeliveryLead_Source: TcxGridDBColumn;
    tvAppDeliveryLead_Provider: TcxGridDBColumn;
    tvAppDeliveryLost_Sales_Date: TcxGridDBColumn;
    tvAppDeliveryFinalized_Date: TcxGridDBColumn;
    tvAppDeliveryLoggedInBy: TcxGridDBColumn;
    tvAppDeliveryClose_Detail_ID: TcxGridDBColumn;
    tvAppDeliveryGreenFolderLink: TcxGridDBColumn;
    tvAppDeliveryCommitted_Delivery_Date: TcxGridDBColumn;
    tvAppDeliveryStreet_Num: TcxGridDBColumn;
    tvAppDeliveryStreet_Name: TcxGridDBColumn;
    tvAppDeliverySuitePOBox: TcxGridDBColumn;
    tvAppDeliveryState: TcxGridDBColumn;
    tvAppDeliveryZip: TcxGridDBColumn;
    tvAppDeliveryTotalTimeOnJob: TcxGridDBColumn;
    tvAppDeliveryTotalTimeOnJobEng: TcxGridDBColumn;
    tvAppDeliveryJobStage: TcxGridDBColumn;
    tvAppDeliveryLF_SIZE: TcxGridDBColumn;
    tvAppDeliverySales_Amount: TcxGridDBColumn;
    tvAppDeliveryFinalized_Amount: TcxGridDBColumn;
    tvAppDeliveryDepartment: TcxGridDBColumn;
    tvAppDeliveryGreen_Folder_Completed: TcxGridDBColumn;
    tvAppDeliveryDeposit_Received: TcxGridDBColumn;
    tvAppDeliveryDeposit_Invoiced: TcxGridDBColumn;
    tvAppDeliveryEst_Date: TcxGridDBColumn;
    tvAppDeliveryEst_LowAmount: TcxGridDBColumn;
    tvAppDeliveryEst_LF: TcxGridDBColumn;
    tvAppDeliveryEst_HighAmount: TcxGridDBColumn;
    tvAppDeliveryQualifying_Close_Date: TcxGridDBColumn;
    tvAppDeliveryCustomer_Expected_Delivery: TcxGridDBColumn;
    tvAppDeliveryDesign_Deposit_Received: TcxGridDBColumn;
    tvAppDeliveryDesignAgreementDate: TcxGridDBColumn;
    tvAppDeliveryDesignAgreementAmount: TcxGridDBColumn;
    tvAppDeliveryNew_Sales_Initial: TcxGridDBColumn;
    tvAppDeliveryMfg_Start: TcxGridDBColumn;
    tvAppDeliveryPlanned_Install_Date: TcxGridDBColumn;
    tvAppDeliveryLast_FollowedUp_On: TcxGridDBColumn;
    tvAppDeliveryDelComments: TcxGridDBColumn;
    tvAppDeliveryLFbid: TcxGridDBColumn;
    tvAppDeliveryShipped: TcxGridDBColumn;
    tvAppDeliveryCommittedDeliveryWeeks: TcxGridDBColumn;
    tvAppDeliveryDelivery_Comments: TcxGridDBColumn;
    tvAppDeliveryRecordType: TcxGridDBColumn;
    tvAppDeliveryApp_Job_ID: TcxGridDBColumn;
    tvSoldLogPreLimAppliances: TcxGridDBColumn;
    tvSoldLogAppliancesApproved: TcxGridDBColumn;
    tvSoldLogSinkSpecsApproved: TcxGridDBColumn;
    tvSoldLogCounterTopApproved: TcxGridDBColumn;
    tvAppDeliveryGreenFolder_Complete: TcxGridDBColumn;
    tvAppDeliveryOrdered_Date: TcxGridDBColumn;
    tvAppDeliverySiteInspection_Complete: TcxGridDBColumn;
    tvAppDeliveryDeliveryInstall_Scheduled: TcxGridDBColumn;
    tvAppDeliveryInstallInspected_Complete: TcxGridDBColumn;
    tvAppDeliveryFinalized_Sales: TcxGridDBColumn;
    cxImageList: TcxImageList;
    tvBidLog: TcxGridDBTableView;
    tvBidLogID: TcxGridDBColumn;
    tvBidLogJobNum: TcxGridDBColumn;
    tvBidLogPart: TcxGridDBColumn;
    tvBidLogContractor: TcxGridDBColumn;
    tvBidLogJob_Name: TcxGridDBColumn;
    tvBidLogJob_Location: TcxGridDBColumn;
    tvBidLogSales_Initial: TcxGridDBColumn;
    tvBidLogApproved_Sales: TcxGridDBColumn;
    tvBidLogSite_Ready_Date: TcxGridDBColumn;
    tvBidLogloggedin: TcxGridDBColumn;
    tvBidLogCabinetJobStageLF: TcxGridDBColumn;
    tvBidLogCabinetJobStageDate: TcxGridDBColumn;
    tvBidLognextfollowupdate: TcxGridDBColumn;
    tvBidLogbidresult: TcxGridDBColumn;
    tvBidLogCabinetJobStageAmount: TcxGridDBColumn;
    tvBidLogbidlogtype: TcxGridDBColumn;
    tvBidLogbidresultdate: TcxGridDBColumn;
    tvBidLogCompetitorName: TcxGridDBColumn;
    tvBidLogawardreason: TcxGridDBColumn;
    tvBidLogLead_Category: TcxGridDBColumn;
    tvBidLogLead_Source: TcxGridDBColumn;
    tvBidLogLead_Provider: TcxGridDBColumn;
    tvBidLogLost_Sales_Date: TcxGridDBColumn;
    tvBidLogFinalized_Sales: TcxGridDBColumn;
    tvBidLogLoggedInBy: TcxGridDBColumn;
    tvBidLogClose_Detail_ID: TcxGridDBColumn;
    tvBidLogStreet_Num: TcxGridDBColumn;
    tvBidLogStreet_Name: TcxGridDBColumn;
    tvBidLogSuitePOBox: TcxGridDBColumn;
    tvBidLogState: TcxGridDBColumn;
    tvBidLogZip: TcxGridDBColumn;
    tvBidLogTotalTimeOnJob: TcxGridDBColumn;
    tvBidLogTotalTimeOnJobEng: TcxGridDBColumn;
    tvBidLogLF_SIZE: TcxGridDBColumn;
    tvBidLogSales_Amount: TcxGridDBColumn;
    tvBidLogFinalized_Sales_Amount: TcxGridDBColumn;
    tvBidLogLF_Size_Final: TcxGridDBColumn;
    tvBidLogGreen_Folder_Completed: TcxGridDBColumn;
    tvBidLogDeposit_Invoiced: TcxGridDBColumn;
    tvBidLogJobStage: TcxGridDBColumn;
    tvBidLogDeposit_Received: TcxGridDBColumn;
    tvBidLogCustomer_Expected_Delivery: TcxGridDBColumn;
    tvBidLogDesign_Deposit_Received: TcxGridDBColumn;
    tvBidLogDesignAgreementDate: TcxGridDBColumn;
    tvBidLogDesignAgreementAmount: TcxGridDBColumn;
    tvBidLogCommitted_Delivery_Date: TcxGridDBColumn;
    tvBidLogNew_Sales_Initial: TcxGridDBColumn;
    tvBidLogMfg_Start: TcxGridDBColumn;
    tvBidLogPlanned_Install_Date: TcxGridDBColumn;
    tvBidLogCloset_Bid: TcxGridDBColumn;
    tvBidLogCloset_Bid_Amount: TcxGridDBColumn;
    tvBidLogCustomerJobStatus: TcxGridDBColumn;
    tvBidLogLastFollowupNote: TcxGridDBColumn;
    tvBidLogJobFolderLink: TcxGridDBColumn;
    spUpdateContractorSalesSummaryValues: TADOStoredProc;
    tvBidLogArchitectID: TcxGridDBColumn;
    tvBidLogDesignerID: TcxGridDBColumn;
    tvSoldLogApplianceLogginDate: TcxGridDBColumn;
    tvSoldLogReasonForNoApplianceBid: TcxGridDBColumn;
    tvSoldLogRequestApplianceBid: TcxGridDBColumn;
    tvSoldLogApplianceRequestDate: TcxGridDBColumn;
    tvSoldLogApplianceBidDate: TcxGridDBColumn;
    tvSoldLogApplianceBidAmount: TcxGridDBColumn;
    tvSoldLogApplianceStage: TcxGridDBColumn;
    tvSoldLogApplianceActionNeeded: TcxGridDBColumn;
    tvSoldLogApplicationCurrentPrice: TcxGridDBColumn;
    tvSoldLogApplicationCurrentDate: TcxGridDBColumn;
    SalesActivityReport1: TMenuItem;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    Separator1: TToolButton;
    btnPrintGrid: TToolButton;
    btnPrintPreview: TToolButton;
    btnConfigureReport: TToolButton;
    btnPageSetup: TToolButton;
    Separator2: TToolButton;
    btnCollapseGrid: TToolButton;
    btnExpandGrid: TToolButton;
    Separator3: TToolButton;
    btnNewRecord: TToolButton;
    btnNewAppliance: TToolButton;
    btnLoadRecords: TToolButton;
    btnLoadAllActive: TToolButton;
    btnExport: TToolButton;
    btnPolicyChangelog: TToolButton;
    ToolButton2: TToolButton;
    tvSoldLogJobSiteClosed: TcxGridDBColumn;
    tvAppDeliveryJobSiteShutdown: TcxGridDBColumn;
    tvSoldLogClosureLoggedInDate: TcxGridDBColumn;
    tvSoldLogClosureLoggedInBy: TcxGridDBColumn;
    tvSoldLogClosurePriority: TcxGridDBColumn;
    tvSoldLogClosureComments: TcxGridDBColumn;
    tvAppDeliveryClosureLoggedInDate: TcxGridDBColumn;
    tvAppDeliveryClosureLoggedInBy: TcxGridDBColumn;
    tvAppDeliveryClosurePriority: TcxGridDBColumn;
    tvAppDeliveryClosureComments: TcxGridDBColumn;
    tvSoldLogRequestCounterTopBid: TcxGridDBColumn;
    tvSoldLogReasonForNoCounterTopBid: TcxGridDBColumn;
    tvSoldLogNoCounterTopBidReason: TcxGridDBColumn;
    tvBidLogRequestCounterTopBid: TcxGridDBColumn;
    tvBidLogReasonForNoCounterTopBid: TcxGridDBColumn;
    tvBidLogApplianceActionNeeded: TcxGridDBColumn;
    tvBidLogCounterTopStage: TcxGridDBColumn;
    tvBidLogCounterTopLogginDate: TcxGridDBColumn;
    tvBidLogCounterTopBidAmount: TcxGridDBColumn;
    tvBidLogCounterTopActionNeeded: TcxGridDBColumn;
    tvBidLogCounterTopBidDate: TcxGridDBColumn;
    tvBidLogNoApplianceBidReason: TcxGridDBColumn;
    tvBidLogNoCounterTopBidReason: TcxGridDBColumn;
    tvBidLogCurrentAppliancePrice: TcxGridDBColumn;
    tvBidLogCurrentApplianceDate: TcxGridDBColumn;
    tvBidLogCurrentCounterTopPrice: TcxGridDBColumn;
    tvBidLogCurrentCounterTopDate: TcxGridDBColumn;
    tvBidLogApplianceFinalizedDate: TcxGridDBColumn;
    tvBidLogApplianceFinalizedAmount: TcxGridDBColumn;
    tvBidLogApplianceSoldDate: TcxGridDBColumn;
    tvBidLogApplianceSoldAmount: TcxGridDBColumn;
    tvBidLogApplianceLostBidDate: TcxGridDBColumn;
    tvBidLogApplianceLostSalesDate: TcxGridDBColumn;
    tvBidLogCounterTopFinalizedDate: TcxGridDBColumn;
    tvBidLogCounterTopFinalizedAmount: TcxGridDBColumn;
    tvBidLogCounterTopSoldDate: TcxGridDBColumn;
    tvBidLogCounterTopSoldAmount: TcxGridDBColumn;
    tvBidLogCounterTopLostBidDate: TcxGridDBColumn;
    tvBidLogCounterTopLostSalesDate: TcxGridDBColumn;
    tvBidLogPCTContractorRep: TcxGridDBColumn;
    tvBidLogLinkedCount: TcxGridDBColumn;
    tvSoldLogCounterTopActionNeeded: TcxGridDBColumn;
    tvSoldLogCounterTopCurrentPrice: TcxGridDBColumn;
    tvSoldLogCounterTopCurrentDate: TcxGridDBColumn;
    tvAppDeliveryApplianceStage: TcxGridDBColumn;
    tvBidLogFirstMeeting: TcxGridDBColumn;
    tvBidLogMeetingCount: TcxGridDBColumn;
    tvBidLogConJobRepMatch: TcxGridDBColumn;
    CustomerSalesReworkReport1: TMenuItem;
    Modules1: TMenuItem;
    tvTradesDBColumn2019_Finalized_Sales: TcxGridDBColumn;
    tvSoldLogCabLeadWeeks: TcxGridDBColumn;
    NoBidReasons1: TMenuItem;
    tvBidLogNewJobFolderStructure: TcxGridDBColumn;
    cmdInsert: TADOCommand;
    btnNewStructure: TButton;
    ProductLineAssignSalesRep1: TMenuItem;
    tvBidLogJobDescription: TcxGridDBColumn;
    PickfromLists1: TMenuItem;
    ApplianceProvider1: TMenuItem;
    AppliancesandBrands1: TMenuItem;
    tvBidLogHasProductLines: TcxGridDBColumn;
    PriceSchedule1: TMenuItem;
    tvBidLogAppSalesRep: TcxGridDBColumn;
    tvBidLogSSSalesRep: TcxGridDBColumn;
    tvBidLogSalesProbability: TcxGridDBColumn;
    tvBidLogJobPriceSchedule: TcxGridDBColumn;
    JobStatus1: TMenuItem;
    tvBidLogCabLeadWeeks: TcxGridDBColumn;
    tvBidLogLeadWeeks: TcxGridDBColumn;
    tvSoldLogLeadWeeks: TcxGridDBColumn;
    ContractorLeadTimeRanking1: TMenuItem;
    tvBidLogLeadTimeRank: TcxGridDBColumn;
    tvSoldLogLeadTimeRank: TcxGridDBColumn;
    dxSpellChecker1: TdxSpellChecker;
    tvBidLogProposedSalesRep: TcxGridDBColumn;
    tvBidLogComment: TcxGridDBColumn;
    N1: TMenuItem;
    ProposedSalesRep1: TMenuItem;
    tvBidLogContractorID: TcxGridDBColumn;
    tmrUpdateData: TTimer;
    pnlOrderDate: TPanel;
    Label1: TLabel;
    lbDoorOrderDate: TLabel;
    pnlCommittedDeliveryDate: TPanel;
    Label2: TLabel;
    lbTodaysCommittedDeliveryDate: TLabel;
    qryDoorOrderDate: TADODataSet;
    qryTodaysCommittedDeliveryDate: TADODataSet;
    tvSoldLogFinalFieldMeasure: TcxGridDBColumn;
    tvSoldLogSalesFieldMeasure: TcxGridDBColumn;
    tvSoldLogFlooringApproved: TcxGridDBColumn;
    tvBidLogLeadType: TcxGridDBColumn;
    popFollowUps: TPopupMenu;
    ContractorFollowUpHistory1: TMenuItem;
    tvBidLogActionTaken: TcxGridDBColumn;
    tvBidLogSchDaysBetweenFollowUp: TcxGridDBColumn;
    N2: TMenuItem;
    JobFollowUpHistory1: TMenuItem;
    tvBidLogLFbid: TcxGridDBColumn;
    tvBidLogCabinetBidDate: TcxGridDBColumn;
    tvBidLogCabinetBidAmount: TcxGridDBColumn;
    tvBidLogPossibleMatches: TcxGridDBColumn;
    N3: TMenuItem;
    ShowPossibleDups1: TMenuItem;
    qryMethodOfContactBusiness: TADODataSet;
    dsMethodOfContactBusiness: TDataSource;
    qryMethodOfContactJobs: TADODataSet;
    dsMethodOfContactJobs: TDataSource;
    qryFollowupPurpose: TADODataSet;
    dsFollowupPurpose: TDataSource;
    tvBidLogDatePermitIssued: TcxGridDBColumn;
    PermitInfo1: TMenuItem;
    tvBidLogPermitID: TcxGridDBColumn;
    btnJobSearchAdd: TButton;
    tvBidLogBusinessType: TcxGridDBColumn;
    tvBidLogLeadCompleteDate: TcxGridDBColumn;
    tvBidLogBidDueDate: TcxGridDBColumn;
    KPI1: TMenuItem;
    qryAllowKPI: TADODataSet;
    ApplianceActivityReport1: TMenuItem;
    tvBidLogApplianceDaysInStage: TcxGridDBColumn;
    tvBidLogCabinetDaysInStage: TcxGridDBColumn;
    tvBidLogCabinetJobMargin: TcxGridDBColumn;
    tvSoldLogApplianceDaysInStage: TcxGridDBColumn;
    tvCabDeliveryScheduledTemplateDate: TcxGridDBColumn;
    tvMiscCharges: TcxGridDBTableView;
    qryMiscCharges: TADODataSet;
    dsMiscCharges: TDataSource;
    tvMiscChargesID: TcxGridDBColumn;
    tvMiscChargeswonum: TcxGridDBColumn;
    tvMiscChargeswoJobID: TcxGridDBColumn;
    tvMiscChargesJobNum: TcxGridDBColumn;
    tvMiscChargesPart: TcxGridDBColumn;
    tvMiscChargesContractorID: TcxGridDBColumn;
    tvMiscChargesContractor: TcxGridDBColumn;
    tvMiscChargesJob_Name: TcxGridDBColumn;
    tvMiscChargesJob_Location: TcxGridDBColumn;
    tvMiscChargesSales_Initial: TcxGridDBColumn;
    tvMiscChargeswologgedin: TcxGridDBColumn;
    tvMiscChargeswoFinalizedAmount: TcxGridDBColumn;
    tvMiscChargesMiscChargeBillMethod: TcxGridDBColumn;
    tvMiscChargeswoclass: TcxGridDBColumn;
    tvMiscChargesStage: TcxGridDBColumn;
    tvMiscChargeswoLinktoMiscCharges: TcxGridDBColumn;
    tvMiscChargeswoLinkToApproval: TcxGridDBColumn;
    tvMiscChargespd_LinkToBuilderPO: TcxGridDBColumn;
    tvMiscChargeswoInvoiceDate: TcxGridDBColumn;
    tvMiscChargeswoPaymentReceived: TcxGridDBColumn;
    tvMiscChargesFollowUpComments: TcxGridDBColumn;
    tvMiscChargesFollowUpDate: TcxGridDBColumn;
    gbMiscChargeSearch: TGroupBox;
    Label3: TLabel;
    edtJobNum: TcxCurrencyEdit;
    qryFindWONum: TADODataSet;
    tvMiscChargesJobScoredLoggedDate: TcxGridDBColumn;
    tvBidLogApplianceCompleteDate: TcxGridDBColumn;
    tvBidLogCounterTopCompleteDate: TcxGridDBColumn;
    tvBidLogApplianceRequestDate: TcxGridDBColumn;
    tvBidLogCounterTopRequestDate: TcxGridDBColumn;
    tvCabDeliveryDaysBetweenGFCCommittedDelivery: TcxGridDBColumn;
    tvMiscChargeswoapptdate: TcxGridDBColumn;
    tvMiscChargeswoappt_completedate: TcxGridDBColumn;
    tvMiscChargesStage_1_Complete_DT: TcxGridDBColumn;
    tvMiscChargesMiscChargeStage: TcxGridDBColumn;
    btnRFA: TButton;
    pmGroups: TPopupMenu;
    ExpandFirstGrouping1: TMenuItem;
    tvMiscChargesWOComments: TcxGridDBColumn;
    tvCustomers2023_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2023_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2023_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2021_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2024_Finalized_Sales: TcxGridDBColumn;
    tvArchitects2020_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2021_Finalized_Sales: TcxGridDBColumn;
    tvDesigners2022_Finalized_Sales: TcxGridDBColumn;
    NewLeadreport1: TMenuItem;
    NewCustomerReport1: TMenuItem;
    RepChangelogReport1: TMenuItem;
    tvCustomersOwnerCell: TcxGridDBColumn;
    tvCustomersOwnerName: TcxGridDBColumn;
    argetGFCDateChangelogReport1: TMenuItem;
    tvDesigners2024_Finalized_Sales: TcxGridDBColumn;
    tvCustomers2024_Finalized_Sales: TcxGridDBColumn;
    JobSalesRepChangelogReport1: TMenuItem;
    CustomerExpectedCabinetDeliveryChangelogReport1: TMenuItem;
    procedure btnPrintPreviewClick(Sender: TObject);
    procedure btnCollapseGridClick(Sender: TObject);
    procedure btnExpandGridClick(Sender: TObject);
    procedure btnConfigureReportClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure btnPrintGridClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure grdLeadsDBTableViewTradePartnersKeyUp(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure btnCheckContractorsClick(Sender: TObject);
    procedure ExpandAll1Click(Sender: TObject);
    procedure CollapseAll1Click(Sender: TObject);
    procedure OpenContactListClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
    procedure Print1Click(Sender: TObject);
    procedure PrintPreview1Click(Sender: TObject);
    procedure PageSetup1Click(Sender: TObject);
    procedure CollapseAll2Click(Sender: TObject);
    procedure ExpandAll2Click(Sender: TObject);
    procedure ContractorGrid1Click(Sender: TObject);
    procedure radePartners1Click(Sender: TObject);
    procedure BidReport1Click(Sender: TObject);
    procedure SalesReport1Click(Sender: TObject);
    procedure FinalizedSalesReport1Click(Sender: TObject);
    procedure btnNewRecordClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvCompetitorsDblClick(Sender: TObject);
    procedure tvCompetitorsKeyUp(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure grdLeadsDBTableViewTradePartnersKeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure mitmViewCompetitorGridClick(Sender: TObject);
    procedure mitmRptLostBidReportClick(Sender: TObject);
    procedure mitmRptNewJobRecordsClick(Sender: TObject);
    procedure mitmRptCustomerSurveysClick(Sender: TObject);
    procedure mitmRptCustomerServiceClick(Sender: TObject);
    procedure mitmrptBidsFollowupReportClick(Sender: TObject);
    procedure tvSoldLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure mitmrptNewJobLeadsReportClick(Sender: TObject);
    procedure gvBidLogGreenFolderLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnLoadRecordsClick(Sender: TObject);
    function GetAddressURL(ACellViewInfo: TcxGridTableDataCellViewInfo): String;
    procedure ContractorFollowupsReport1Click(Sender: TObject);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure ExecuteApp(sAppName, sPath: String);
    function RemoveLastPart(var s: string): string;
    procedure DeliverySchedule1Click(Sender: TObject);
    procedure SalesOverviewReport1Click(Sender: TObject);
    procedure CustomDesignEngineerTasks1Click(Sender: TObject);
    procedure ProductionDesignEngineerTasks1Click(Sender: TObject);
    procedure OpenTaskTrackingClick(Sender: TObject);
    procedure OpenCustomAppsClick(Sender: TObject);
    procedure OpenSalesIssuesClick(Sender: TObject);
    procedure SalesForecast1Click(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure GreenFolderComplete1Click(Sender: TObject);
    procedure ShippedReport1Click(Sender: TObject);
    procedure InstallScorecard1Click(Sender: TObject);
    procedure tvCompetitorsEditing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure tvCabDeliveryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCabDeliverySite_Ready_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnPolicyChangelogClick(Sender: TObject);
    procedure tvCompetitorsLinkToBidsGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure ContractorStatusStageHistory1Click(Sender: TObject);
    procedure SalesFollowupReport1Click(Sender: TObject);
    procedure btnResetGridClick(Sender: TObject);
    procedure tvCustomersPermitRanking1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvCustomersActive_Bid_AmountGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvTradesCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvTradesDblClick(Sender: TObject);
    procedure tvDesignersCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvDesignersDblClick(Sender: TObject);
    procedure tvArchitectsCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvArchitectsDblClick(Sender: TObject);
    procedure tvArchitectsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ApplianceOverview1Click(Sender: TObject);
    procedure tvCustomersCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvAppDeliveryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvAppDeliveryDblClick(Sender: TObject);
    procedure tvCabDeliveryDblClick(Sender: TObject);
    procedure btnLoadAllActiveClick(Sender: TObject);
    procedure tvBidLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvAppDeliverynextfollowupdateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvAppDeliveryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvOldBidLogRecordTypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSoldLogDblClick(Sender: TObject);
    procedure tvSoldLogTarget_Finalized_DTStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSoldLogTarget_Sales_DTStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure SalesActivityReport1Click(Sender: TObject);
    procedure tvBidLogJobSiteClosedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBidLogCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvBidLogChangelogActionNeededStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBidLogCustomerJobStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBidLogCounterTopActionNeededStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBidLogSales_InitialStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBidLogLinkedCountStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBidLogTileActionNeededStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure CustomerSalesReworkReport1Click(Sender: TObject);
    procedure tvSoldLogCustomer_Expected_DeliveryStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure NoBidReasons1Click(Sender: TObject);
    procedure btnNewStructureClick(Sender: TObject);
    procedure ProductLineAssignSalesRep1Click(Sender: TObject);
    procedure ApplianceProvider1Click(Sender: TObject);
    procedure AppliancesandBrands1Click(Sender: TObject);
    procedure tvArchitectsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure PriceSchedule1Click(Sender: TObject);
    procedure tvBidLogMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure JobStatus1Click(Sender: TObject);
    procedure tvBidLogCabLeadWeeksStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ContractorLeadTimeRanking1Click(Sender: TObject);
    procedure ProposedSalesRep1Click(Sender: TObject);
    procedure tmrUpdateDataTimer(Sender: TObject);
    procedure tvCustomersLeadTimeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ContractorFollowUpHistory1Click(Sender: TObject);
    procedure JobFollowUpHistory1Click(Sender: TObject);
    procedure ShowPossibleDups1Click(Sender: TObject);
    procedure tvBidLogDatePermitIssuedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure popBidLogPopupPopup(Sender: TObject);
    procedure PermitInfo1Click(Sender: TObject);
    procedure tvCustomersDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure btnJobSearchAddClick(Sender: TObject);
    procedure tvCustomersTimeInOpenClosedGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvArchitectsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvArchitectsDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure KPI1Click(Sender: TObject);
    procedure ApplianceActivityReport1Click(Sender: TObject);
    procedure tvMiscChargesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMiscChargesMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvMiscChargesDblClick(Sender: TObject);
    procedure btnRFAClick(Sender: TObject);
    procedure ExpandFirstGrouping1Click(Sender: TObject);
    procedure NewLeadreport1Click(Sender: TObject);
    procedure NewCustomerReport1Click(Sender: TObject);
    procedure RepChangelogReport1Click(Sender: TObject);
    procedure argetGFCDateChangelogReport1Click(Sender: TObject);
    procedure JobSalesRepChangelogReport1Click(Sender: TObject);
    procedure CustomerExpectedCabinetDeliveryChangelogReport1Click(
      Sender: TObject);
  private
    { Private declarations }
    HitColumn: Integer;
    sCaption:   String;
    sAppServer: String;
    sSalesInit: String;
    sReportFor: String;
    sToday: String;
    dtStartDate, dtStartWeek, dtEndWeek: TDateTime;
    bFirstComp, bFirstLoadBidlog3, bFirstLoadBidlog2, bFirstLoadWeekly: boolean;
    bFirstLoadCabDelivery, bFirstLoadAppDelivery : boolean;
    bFirstLoadCustomers, bFirstLoadDesigner, bFirstLoadArchitect : Boolean;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure LaunchReports(const sFile: string);
    function GetJobNum(const aDirname: string): string;
    function GetParentDir(const aDirname: string): string;
    procedure UpdateNewJobFolder(const aDirectory: string);
    procedure GetDoorOrderDate;
    procedure GetTodaysCommittedDelvDate;
    function AllowKPI(const aUserID: String): boolean;
    function MiscChargeSearch(const aJobNum: integer): integer; overload;
    procedure GetWOList(const aJobNum: integer);
  public
    { Public declarations }
    iFocusedContractorRecord,
    iFocusedTradePartnerRecord,
    iFocusedJobLeadRecord,
    iTopContractorRecord,
    iTopTradePartnerRecord,
    iTopJobLeadRecord: Integer;
    bOpenForcastForm: Boolean;
    SelectedID: Variant;
    sJobNum, sPart, sDate, sJobID, sCaller, SelectedContractor, sReady, sStart, sDelivery, sInstall : String;
    sSales_Initial : String;
    FWorkOrderPrinter: String;
    FBarCodePrinter: String;
    function GetUsersSalesInitials: String;
    function VarNullToString(varValue: Variant):String;
  end;

var
  frmLeads: TfrmLeads;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

const
  tabSales     = 0;  // forecast sales gridview
  // grouping constants
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

implementation

uses
  ufrmLeadsDataEntry, uStrSimilar, uHandleQuotes, cxGridExportLink,
  ufrmTPDataEntry, ufrmNJLDataEntry, ufrmCheckContractors, ufrmPolicyChangeLog,
  ufrmAbout, uGasBinder, ufrmSearchResultsForm, ufrmCompetitorDataEntry,
  uVersioning, uExecuteApp, pctUserClass, ufrmShippedReport, udmGASBinder,
  ufrmSiteReadyChangeLog, ufrmSalesDEF, ufrmSalesForecast, udmContacts,
  ufrmContactDEF, ufrmProgress, ufrmTaskTracking, ufrmBidReport,
  ufrmSalesReport, ufrmMissingGFCComments, ufrmSalesOverview, ufrmLinkedJobs,
  ufrmBidFollowUpReport, ufrmActiveBids, ufrmActiveSales, ufrmPossibleJobDuplicates,
  ufrmLostCabinetBidsReport, ufrmNewJobLeadsReport,ufrmSalesIssuesForm, ufrmDateChange,
  ufrmContStatus, ufrmJobStatus, ufrmProposedTransfer, ufrmProductLines, ufrmCustomerAllFollowUps,
  ufrmJobFollowUpHistory, ufrmBusinessSearch, ufrmPermitMaintenance, ufrmJobSearch,
  udmLeads, ufrmJobWOList, ufrmWorkOrderDEF, ufrmRequestForAction, ufrmWOBillingDEF;

{$R *.dfm}

//{$DEFINE DEBUG}

procedure TfrmLeads.FormCreate(Sender: TObject);
begin
  FormRev := '4.4o';
  Caption := 'Customer and Sales Management ';
  inherited;
  TdxVisualRefinements.Reset;

  sCaption         := Caption;
  WindowState      := wsMaximized;
  bOpenForcastForm := False;
  sAppServer       := gasBinder.sAppServerName;

  //used for running standalone report apps
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';

  iFocusedContractorRecord   := 0;
  iFocusedTradePartnerRecord := 0;
  iFocusedJobLeadRecord      := 0;
  iTopContractorRecord       := 0;
  iTopTradePartnerRecord     := 0;
  iTopJobLeadRecord          := 0;

  bFirstLoadCustomers := True;
  bFirstLoadDesigner := True;
  bFirstLoadArchitect := True;
  bFirstComp := True;
  bFirstLoadBidlog3 := True;
  bFirstLoadBidlog2 := True;
  bFirstLoadWeekly := True;
  bFirstLoadCabDelivery := True;
  bFirstLoadAppDelivery := True;

  mitmrptBidsFollowupReport.Visible := True;

  sToday := DateToStr(Now);
end;

procedure TfrmLeads.FormShow(Sender: TObject);
var
  I: Integer;
  iniFile : TIniFile;
  iniFileName : String;
begin
  inherited;

  GetDoorOrderDate;
  GetTodaysCommittedDelvDate;

  dmLeads.qryContractorStatusDetail.Open;
  dmLeads.qryProjCoord.Open;
  dmLeads.tblStatusDetail.Active := True;
  dmLeads.qryLeadCloseReasons.Open;
  dmLeads.qryBidCloseDetail.Open;
  dmLeads.qryBusiness.Open;
  dmLeads.qryContactLookup.Close;
  dmLeads.qryContactLookup.Open;

  qryMethodOfContactBusiness.Close;
  qryMethodOfContactBusiness.Open;

  qryMethodOfContactJobs.Close;
  qryMethodOfContactJobs.Open;

  qryFollowupPurpose.Close;
  qryFollowupPurpose.Open;

//  btnNewRecord.Visible := True;
  sSales_Initial := dmLeads.GetUsersSalesInitials;

  dtStartDate := Date;
  dtStartWeek := StartOfTheWeek(Date);
  dtEndWeek   := dtStartWeek + 7;
  while DayOfTheWeek(dtStartDate) <> daySunday do
    dtStartDate := dtStartDate -1;

  with dmLeads.qryReport do
  begin
    sql.Clear;
    sql.Add('Select * from SalesReps where UserID = ''' + gasBinder.UserID + '''');
    Open;
    sSalesInit := FieldByName('SalesRep').AsString;
    sReportFor := FieldByName('Name').AsString + ' (' + sSalesInit + ')';

//    if sSalesInit = '' then
//      sSalesInit := gasBinder.UserID
//    else
//      Self.Caption := Self.Caption + ' for ' + FieldByName('Name').AsString + ' ('
//                    + sSalesInit + ')';
    sql.Clear;
    Close;
  end;

  pctSecureStatusBar.Visible := True;

  for I := 0 to tvCustomers.ColumnCount - 1 do
  begin
    tvCustomers.Columns[I].Visible := False;
  end;

  tvCustomersName.Visible := True;
  tvCustomersSales_Person.Visible := True;
  tvCustomersNext_Follow_Up.Visible := True;
  tvCustomersActive_Bid_Amount.Visible := True;
  tvCustomersActive_Sales_Amount.Visible := True;
  tvCustomersLast3yrsFinalizedSales.Visible := True;
  tvCustomersLastFollowupComment.Visible := True;
  tvCustomersBusinessFolderLink.Visible := True;
  tvCustomersDocsAvailable.Visible := True;
  tvCustomersPurposeID.Visible := True;
  tvCustomersDaysFromLastFollowUp.Visible := True;
  tvCustomersSchDaysBetweenFollowUp.Visible := True;
  tvCustomersLeadTimeRank.Visible := True;
  tvCustomersMargin.Visible := True;
  tvCustomersSalesRatio.Visible := True;
  tvCustomersSalesRework.Visible := True;
  tvCustomersRevPerDEhours.Visible := True;

  tvCustomersProposedSalesRep.Visible := False; //AllowProposedRep(gasBinder.UserID);
  tvCustomersProposedSalesRep.VisibleForCustomization := False; //tvCustomersProposedSalesRep.Visible;

  tvCustomersComment.Visible := False; //tvCustomersProposedSalesRep.Visible;
  tvCustomersComment.VisibleForCustomization := False; //tvCustomersProposedSalesRep.Visible;

  tvBidLogProposedSalesRep.Visible := False; //tvCustomersProposedSalesRep.Visible;
  tvBidLogProposedSalesRep.VisibleForCustomization := False; //tvCustomersProposedSalesRep.Visible;

  tvBidLogComment.Visible := False; //tvCustomersProposedSalesRep.Visible;
  tvBidLogComment.VisibleForCustomization := False; //tvCustomersProposedSalesRep.Visible;

  ProposedSalesRep1.Visible := False; //tvCustomersProposedSalesRep.Visible;

  for I := 0 to tvTrades.ColumnCount - 1 do
  begin
    tvTrades.Columns[I].Visible := False;
  end;

  tvTradesName.Visible := True;
  tvTradesSales_Person.Visible := True;
  tvTradesNext_Follow_Up.Visible := True;
  tvTradesPermitRankingTotal.Visible := True;

  tvTradesPermitRanking1.Visible := True;
  tvTradesPermitRanking2.Visible := True;
  tvTradesPermitRanking3.Visible := True;
  tvTradesPermitRanking4.Visible := True;
  tvTradesPermitRankingTotal.Visible := True;

  tvTradesActive_Bid_Amount.Visible := True;
  tvTradesActive_Sales_Amount.Visible := True;
  tvTradesLast_24_mo_Finalized_Sales.Visible := True;

  tvTradesLastFollowupComment.Visible := True;
  tvTradesBusinessFolderLink.Visible := True;

  cxTabControl1.TabIndex := 0;

  KPI1.Enabled := AllowKPI(gasBinder.UserID);

  iniFileName := ExtractFilePath(Application.ExeName) + ExtractFileName(Application.ExeName);
  iniFileName := ChangeFileExt(iniFileName, '.ini');
  if FileExists(iniFileName) then
  begin
    iniFile := TiniFile.Create(iniFileName);
    FWorkOrderPrinter := iniFile.ReadString('Printers','WorkOrder','Error');
    FBarCodePrinter := iniFile.ReadString('Printers','BarCode','Error');
    iniFile.Free;
  end;

  tvMiscCharges.DataController.Filter.BeginUpdate;
  try
    tvMiscCharges.DataController.Filter.Root.Clear;
    tvMiscCharges.DataController.Filter.Root.AddItem
          (tvMiscChargesMiscChargeStage, foNotEqual, '5- Complete - Paid' ,'5- Complete - Paid');
    tvMiscCharges.DataController.Filter.Root.AddItem
          (tvMiscChargesMiscChargeStage, foNotEqual, '6- Cancelled' ,'6- Cancelled');

//    tvMiscCharges.DataController.Filter.Root.AddItem
//          (tvMiscChargesJobScoredLoggedDate, foEqual, NULL ,'Blank');
//    tvMiscCharges.DataController.Filter.Root.AddItem
//          (tvMiscChargeswoPaymentReceived, foEqual, NULL ,'Blank');
  finally
    tvMiscCharges.DataController.Filter.Active := True;
    tvMiscCharges.DataController.Filter.EndUpdate;
  end;
  SaveGridToRegistry(tvMiscCharges);

end;

procedure TfrmLeads.btnPrintPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Preview(true, nil);
end;

procedure TfrmLeads.btnCollapseGridClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(lvLeads.GridView).ViewData.Collapse(true);
end;

procedure TfrmLeads.btnExpandGridClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(lvLeads.GridView).ViewData.Expand(true);
end;

procedure TfrmLeads.btnConfigureReportClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.DesignReport(nil);
end;

procedure TfrmLeads.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;

procedure TfrmLeads.btnPolicyChangelogClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSqlWait;

  if frmPolicyChangeLog = nil then frmPolicyChangeLog := TfrmPolicyChangeLog.Create(Self);
  frmPolicyChangeLog.ShowModal;
  FreeandNil(frmPolicyChangeLog);
end;

procedure TfrmLeads.btnPrintGridClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Print(True,nil,nil);
end;

procedure TfrmLeads.btnResetGridClick(Sender: TObject);
var
  i : integer;
begin
  inherited;
  if cxtabcontrol1.Tabindex = 0 then
  begin
    for I := 0 to (grdLeads.ActiveView as TcxGridDBTableView).ColumnCount - 1 do
    begin
       if (grdLeads.ActiveView as TcxGridDBTableView).Columns[i].HeaderGlyph <> Nil then
       begin
         (grdLeads.ActiveView as TcxGridDBTableView).Columns[i].HeaderGlyph := Nil;
         (grdLeads.ActiveView as TcxGridDBTableView).Columns[i].tag := 0;
       end;
       Next;
    end;
  end;
end;

procedure TfrmLeads.btnRFAClick(Sender: TObject);
var
  frmRequestForAction: TfrmRequestForAction;
begin
  inherited;
  frmRequestForAction := TfrmRequestForAction.Create(Self);
  try
    frmRequestForAction.WOID:= -2;
    frmRequestForAction.UserID:= gasBinder.UserID;
    frmRequestForAction.ShowModal;
  finally
    frmRequestForAction.Release;
  end;
end;

procedure TfrmLeads.btnJobSearchAddClick(Sender: TObject);
var
  frmJobSearch : TfrmJobSearch;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmJobSearch := TfrmJobSearch.Create(self);
  try
    frmJobSearch.UserID := gasBinder.UserID;
    frmJobSearch.NewJobLead := False;
    frmJobSearch.Sales := True;
    frmJobSearch.IsAdmin := (((pctuser.GroupID = 1) and (pctuser.DeptID = 1)) or (pctuser.SecLvl = 111));
    frmJobSearch.ShowModal;
  finally
    frmJobSearch.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.cxTabControl1Change(Sender: TObject);
var
  TotalTime: Integer;
  StartTime: TDateTime;
  sUserName: String;
  fci, DeliveryFilter: TcxFilterCriteriaItemList;
  ContractorFilter: TcxFilterCriteriaItemList;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  StartTime := Now;
  Self.ShowStatusMsg('Loading Grid...');

//  btnNewRecord.Enabled := False;

  btnLoadRecords.Down := False;
  btnLoadAllActive.Down := False;

  dmLeads.qryFinalizedSales.Close;
  sUserName := GASBinder.UserID;
//  btnNewAppliance.Enabled := False;

  btnNewStructure.Visible := False;

  pnlOrderDate.Visible := False;
  pnlCommittedDeliveryDate.Visible := False;

  btnJobSearchAdd.Visible := (cxTabControl1.TabIndex = 0) or (cxTabControl1.TabIndex = 4);
  gbMiscChargeSearch.Visible := False;
  btnRFA.Visible := False;

  with cxTabControl1 do
  begin
    {$region 'Customer - Tab 0'}
    if TabIndex = 0 then
    begin
//      if ((pctuserclass.pctUser.GroupID = 1) or
//           (pctuserclass.pctUser.SecLvl = 111)) then
//        btnNewRecord.Enabled := True
//      else
//        btnNewRecord.Enabled := False;

      btnExport.Visible := True;
      btnLoadRecords.Visible  := True;
      btnLoadRecords.Enabled  := False;
      btnLoadAllActive.Visible  := True;
      btnLoadAllActive.Enabled  := False;

      lvLeads.GridView:=tvCustomers;

      if bFirstLoadCustomers = True then
      begin
        tvCustomers.Controller.FocusedRowIndex := iFocusedContractorRecord;
        tvCustomers.Controller.TopRowIndex     := iTopContractorRecord;

        with tvCustomers.DataController.Filter do
        begin
          BeginUpdate;
          Clear;
          if sSales_Initial <> '' then
            tvCustomers.DataController.Filter.AddItem(Root,tvCustomersSales_Person, foEqual, sSales_Initial,sSales_Initial);

          tvCustomers.DataController.Filter.AddItem(Root,tvCustomersOpenClosed, foNotLike, '%Closed%', 'Closed');
          Active := True;
          EndUpdate;
        end;
      end;

      dmLeads.qryCustomerGrid.DisableControls;
      with dmLeads.qryCustomerGrid do
      begin
        Close;
        sql.Clear;
        sql.Add
        (
        'SELECT '+
        '  C.* '+
        '  ,DATEDIFF(dd, C.EntryDate, C.NextFollowUp) AS SchDaysBetweenFollowUp '+
        '  ,CASE WHEN DATEDIFF(dd, C.EntryDate, C.NextFollowUp) IS NULL THEN 0 ELSE 1 END AS BetweenCount '+
        '  ,BFL.DocsAvailable '+
        '  ,ABS(DATEDIFF(dd, C.EntryDate, LF2.PreviousEntryDate)) AS DaysFromLastFollowUp '+
        '    ,CASE WHEN DATEDIFF(dd, C.EntryDate, LF2.PreviousEntryDate) IS NULL THEN 0 ELSE 1 END AS DaysCount '+
//        '  ,CELL.Name AS OwnerName '+
        'FROM vContractorView C '+
        '  LEFT OUTER JOIN ( '+
        '      SELECT BusinessName, COUNT(*) AS DocsAvailable '+
        '      FROM BusinessFolderLink '+
        '      GROUP BY BusinessName) BFL ON BFL.BusinessName = C.Name '+
        '  LEFT OUTER JOIN ( '+
        '      SELECT LF1.ID '+
        '        ,LAG(UserName,1) OVER (ORDER BY ContractorID, ID) PreviousUserName '+
        '        ,LAG(LF1.EntryDate, 1) OVER (PARTITION BY LF1.ContractorID,LF1.UserName ORDER BY LF1.ContractorID,LF1.ID) AS PreviousEntryDate '+
        '      FROM Leads_FollowUP LF1) LF2 ON LF2.ID = C.LastFollowUpID '
//        '  LEFT OUTER JOIN  vContractorOwnerName CELL ON CELL.ContractorID  = C.ID '
        );
        Open;
        dmLeads.qryCustomerGrid.EnableControls;
      end;    // with

      ExpandViewGroups(tvCustomers, 0);
      if bFirstLoadCustomers = True then SaveGridtoRegistry(tvCustomers);
      bFirstLoadCustomers := False;
    end
    {$endregion}
    else
    {$region 'Designers - Tab 1'}
    if TabIndex = 1 then
    begin
      lvLeads.GridView := tvDesigners;
      btnExport.Visible := True;
      btnLoadRecords.Enabled  := False;
      btnLoadAllActive.Enabled := False;

      if bFirstLoadDesigner = True then
      begin
        tvDesigners.Controller.FocusedRowIndex := iFocusedContractorRecord;
        tvDesigners.Controller.TopRowIndex     := iTopContractorRecord;

        with tvDesigners.DataController.Filter do
        begin
          BeginUpdate;
          Clear;
          if sSales_Initial <> '' then
            tvDesigners.DataController.Filter.AddItem(Root,tvDesignersSales_Person, foEqual, sSales_Initial,sSales_Initial);
          tvDesigners.DataController.Filter.AddItem(Root,tvDesignersCustomer_Type, foEqual, 'Designer', 'Designer');
          Active := True;
          EndUpdate;
        end;

        SaveGridtoRegistry(tvDesigners);
        bFirstLoadDesigner := False;
      end;

      dmLeads.qryDesignerView.Close;
      dmLeads.qryDesignerView.Open;

      ExpandViewGroups(tvDesigners, 0);
     end
    {$endregion}
    else
    {$region 'Architects - Tab 2'}
    if TabIndex = 2 then
    begin
      btnExport.Visible := True;
      btnLoadRecords.Enabled  := False;
      btnLoadAllActive.Enabled := False;

      lvLeads.GridView := tvArchitects;
      if bFirstLoadArchitect = True then
      begin
        tvArchitects.Controller.FocusedRowIndex := iFocusedContractorRecord;
        tvArchitects.Controller.TopRowIndex     := iTopContractorRecord;

        with tvArchitects.DataController.Filter do
        begin
          BeginUpdate;
          Clear;
          if sSales_Initial <> '' then
            tvArchitects.DataController.Filter.AddItem(Root,tvArchitectsSales_Person, foEqual, sSales_Initial,sSales_Initial);
          tvArchitects.DataController.Filter.AddItem(Root,tvArchitectsCustomer_Type, foEqual, 'Architect', 'Architect');
          Active := True;
          EndUpdate;
        end;
        SaveGridtoRegistry(tvArchitects);
        bFirstLoadArchitect := False;
      end;

      dmLeads.qryArchitectView.Close;
      dmLeads.qryArchitectView.Open;

      ExpandViewGroups(tvArchitects, 0);
     end
    {$endregion}
    else
    {$region 'Competitors - Tab 3'}
    if TabIndex = 3 then
    begin
      //show competitors log...
      btnLoadRecords.Enabled := False;
      btnLoadAllActive.Enabled  := False;

//      if ((pctuserclass.pctUser.GroupID = 1) OR (pctuserclass.pctUser.SecLvl = 111)) then
//        btnNewRecord.Enabled := True
//      else
//        btnNewRecord.Enabled := False;

      lvLeads.GridView:= tvCompetitors;

      if bFirstComp = True then
      begin
        with tvCompetitors.DataController.Filter do
        begin
          Root.Clear;
          Root.BoolOperatorKind := fboAND;
          Root.AddItem(tvCompetitorsCompanyStatus, foNotEqual, 'Closed', 'Closed');
          Active := True;
        end;
      SaveGridtoRegistry(tvCompetitors);
      bFirstComp := False;
      end;

      with dmLeads.tblCompetitors do
      begin
        Close;
        Open;
      end;
    end
    {$endregion}
    else
    {$region 'Bid Log - Tab 4'}
    if TabIndex = 4 then
    begin
      btnNewStructure.Visible := True;
      btnLoadRecords.Enabled := True;
      btnLoadAllActive.Enabled := True;
//      btnNewAppliance.Enabled := True;

//      if ((pctuserclass.pctUser.GroupID = 1) OR (pctuserclass.pctUser.SecLvl = 111)) then
//        btnNewRecord.Enabled := True
//      else
//        btnNewRecord.Enabled := False;

        lvLeads.GridView:= tvBidLog;

      if bFirstLoadBidlog3 = True then      //Create fitlers on first run and save to registry
      begin
        with tvBidLog.DataController.Filter do
        begin
          Clear;
          Root.Clear;
          fci := Root.AddItemList(fboAND);
          fci.AddItem(tvBidLogSales_Initial,foNotEqual, 'PD', 'PD');
          if (Length(sSalesInit) > 0) and (sSalesInit <> 'PT') then
          begin
            fci := Root.AddItemList(fboAND);
            fci.AddItem(tvBidLogSales_Initial,foEqual, sSalesInit, sSalesInit);
          end;

          fci := tvBidLog.DataController.Filter.Root.AddItemList(fboOr);
          fci.AddItem(tvBidLogJobStage, foEqual, '00 - Leads', '00 - Leads');
          fci.AddItem(tvBidLogJobStage, foEqual, '01 - Qualified', '01 - Qualified');
          fci.AddItem(tvBidLogJobStage, foEqual, '02 - Bid', '02 - Bid');
//          fci.AddItem(tvBidLogJobStage, foEqual, '03 - Sold', '03 - Sold');
//          fci.AddItem(tvBidLogJobStage, foEqual, '04 - Sales Engineering', '04 - Sales Engineering');
//          fci.AddItem(tvBidLogJobStage, foEqual, '05 - Manufacturing', '05 - Manufacturing');
//          fci.AddItem(tvBidLogJobStage, foEqual, '06 - Storage', '06 - Storage');
          Active := True;
          SaveGridToRegistry(tvBidLog);
          bFirstLoadBidlog3 := False;
        end;
      end;

      with dmLeads.qryBidLogCabinetsandAppliances do
      begin
        Close;
        sql.Clear;
        Sql.Add(
          'SELECT CPL.* '+
          '  ,CAST(CASE WHEN N.JobNum IS NOT NULL THEN 1 ELSE 0 END AS BIT) AS NewJobFolderStructure '+
          '  ,ROUND(CAST(DATEDIFF(DD, GETDATE(),CPL.Customer_Expected_Delivery) AS FLOAT)/ 7,1,1) AS CustExpDelvWks '+
          '	 ,CAST(DATEDIFF(DD, CPL.Target_GrnFldr_Complete_DT,CPL.Customer_Expected_Delivery) AS FLOAT)/ 7 AS LeadWeeks '+
          '  ,((SELECT COUNT(*) '+
          '    FROM PCJobData JDI '+
          '    INNER JOIN customteamlog CTLI ON CTLI.jobnum = JDI.ID '+
          '    WHERE JDI.Part IN ('''',''A'') '+
          '    AND JDI.ID <> CPL.JobID '+
          '    AND JDI.Sales_Initial NOT IN (''IT'',''PD'',''PT'') '+
          '    AND JDI.Job_Location = CPL.Job_Location '+
          '    AND CTLI.Street_Num = CPL.Street_Num '+
          '    AND LEFT(CTLI.Street_Name,1) = LEFT(CPL.Street_Name,1)) '+
          '   - ISNULL((SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END '+
          '    FROM LinkedJobs '+
          '    WHERE LinkID IN ( '+
          '        SELECT LinkID '+
          '        FROM LinkedJobs '+
          '        WHERE JobID = CPL.JobID)),0) '+
          '    - ISNULL((SELECT COUNT(*) FROM mpcs.dbo.NotLinked NL WHERE NL.JobID = CPL.JobID),0) '+
          '    ) AS PossibleMatches '+
          '	 ,P.DatePermitIssued '+
          'FROM vBidLogProductLines CPL '+
          '  LEFT OUTER JOIN JobNewFolder N ON N.JobNum = CPL.JobNumPart '+
          '  LEFT OUTER JOIN Job_Lead_Time JLT ON JLT.JobID = CPL.ID '+
          '	 LEFT OUTER JOIN JobLeads.dbo.Permits P ON P.ID = CPL.PermitID '+
//          '  CROSS JOIN (SELECT TOP 1 LeadTime FROM Cabinet_Lead_Time ORDER BY ID DESC) LT '+
          'WHERE CPL.CabinetStage IN '+
          '   (''00 - Leads'', '+
          '    ''01 - Qualified'', '+
          '    ''02 - Bid'', '+
          '    ''03 - Sold'', '+
          '    ''04 - Sales Engineering'', '+
          '    ''05 - Manufacturing'', '+
          '    ''06 - Storage'' ) '
          );
        Open;
      end;
      btnExpandGrid.Click;
    end
    {$endregion}
    else
    {$region 'Sold Log - Tab 5'}
    if TabIndex = 5 then
    begin
      btnExport.Visible := True;
      tvSoldLogTarget_Sales_DT.Visible := False;
      tvSoldLogFinalized_Sales.Visible := False;
      tvSoldLogFinalized_Sales_Amount.Visible := False;
      tvSoldLogGreen_Folder_Completed.Visible := False;
      tvSoldLogPlannedInstall.Visible := False;
      tvSoldLogTarget_Finalized_DT.Visible := False;
      tvSoldLogDeposit_amount.Visible := False;
      tvSoldLogDesign_Deposit_Received.Visible := False;
      tvSoldLogDeposit_Invoiced.Visible := False;
      tvSoldLogCustomer_Expected_Delivery.Visible := True;
      tvSoldLogDeposit_Received.Visible := False;
      btnLoadRecords.Enabled := False;
      btnLoadAllActive.Enabled := False;
//      btnNewRecord.Enabled   := False;

      lvLeads.GridView := tvSoldLog;
      dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Weekly Sales Forecast For: '+ sReportFor;

      if bFirstLoadWeekly then
      begin
        if Length(sSalesInit) > 0 then
        begin
          with tvSoldLog.DataController.Filter do
          begin
            Root.Clear;
            Root.BoolOperatorKind := fboAND;
            Root.AddItem(tvSoldLogSales_Initial, foEqual, sSalesInit, sSalesInit);
            Active := True;
          end;
        end;
        SaveGridtoRegistry(tvSoldLog);
        bFirstLoadWeekly := False;
      end;
        // query for data
      with dmLeads.qryReport do
      begin
        Close;
        Sql.Clear;
        sql.Add
          (
          'SELECT WSF.* '+
          '  ,ChangeLog_JobSiteClosures.LoggedInDate AS ClosureLoggedInDate '+
          '  ,ChangeLog_JobSiteClosures.LoggedInBy AS ClosureLoggedInBy '+
          '  ,ChangeLog_JobSiteClosures.JobSiteClosed '+
          '  ,ChangeLog_JobSiteClosures.Priority AS ClosurePriority '+
          '  ,ChangeLog_JobSiteClosures.Comments AS ClosureComments '+
        	'  ,ROUND(CAST(DATEDIFF(DD, GETDATE(),WSF.Customer_Expected_Delivery) AS FLOAT)/ 7,1,1) AS CustExpDelvWks '+
          '	 ,CAST(DATEDIFF(DD, WSF.Target_GrnFldr_Complete_DT,WSF.Customer_Expected_Delivery) AS FLOAT)/ 7 AS LeadWeeks '+
          'FROM vWeeklySalesForecastProductLines WSF'+
          '  LEFT OUTER JOIN ( '+
          '    SELECT ID '+
          '      ,JobID '+
          '      ,LoggedInDate '+
          '      ,LoggedInBy '+
          '      ,JobSiteClosed '+
          '      ,Comments '+
          '      ,Priority '+
          '    FROM dbo.ChangeLog_JobSiteClosures AS MI '+
          '    WHERE ( '+
          '        ID = ( '+
          '          SELECT MAX(ID) AS MaxID '+
          '          FROM dbo.ChangeLog_JobSiteClosures AS M '+
          '          WHERE (JobID = MI.JobID) '+
          '          ) '+
          '        ) '+
          '    ) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = WSF.ID '+
          '   LEFT OUTER JOIN Job_Lead_Time JLT ON JLT.JobID = WSF.ID '+
//          '   CROSS JOIN (SELECT TOP 1 LeadTime FROM Cabinet_Lead_Time ORDER BY ID DESC) LT '+
          'WHERE JobStage IN (''03 - Sold'',''04 - Sales Engineering'') '
          );
        Open;
      end;
    end
    {$endregion}
    else
    {$region 'Cabinet Delivery - Tab 6'}
    if TabIndex = 6 then
    begin
      btnExport.Visible := True;
      btnLoadRecords.Enabled := True;
      btnLoadAllActive.Enabled := True;
      tvCabDeliveryFinalized_Sales.Visible := True;
      lvLeads.GridView:= tvCabDelivery;
      pnlOrderDate.Visible := True;
      pnlCommittedDeliveryDate.Visible := True;

      with dmLeads.qryCabinetDelivery do
      begin
        Close;
        Sql.Clear;
        {$region 'Cabinet Delivery SQL'}
        Sql.Add(
          'SELECT '+
          '  JD.Approved_Sales '+
          '  ,CTL.awardedto '+
          '  ,CTL.awardreason '+
          '  ,CTL.bidamount '+
          '  ,CTL.bidlogtype '+
          '  ,CTL.bidresult '+
          '  ,CTL.bidresultdate '+
          '  ,CTL.bidsubmitted '+
          '  ,CTL.Close_Detail_ID '+
          '  ,JD.Committed_Delivery_Date '+
          '  ,JD.Committed_Delivery_Qualifier '+
          '  ,CASE '+
          '    WHEN JD.Committed_Delivery_Date >= getdate() '+
          '      THEN ( '+
          '          SELECT floor(COUNT(CalendarDays) / 5) '+
          '          FROM dbo.Calendar '+
          '          WHERE (OfficeWorkdays LIKE ''workday'') '+
          '            AND weekdays NOT LIKE ''Saturday'' '+
          '            AND ( '+
          '              CalendarDays BETWEEN GETDATE() '+
          '                AND JD.Committed_Delivery_Date '+
          '              ) '+
          '         ) '+
          '   WHEN JD.Committed_Delivery_Date < getdate() '+
          '     THEN - ( '+
          '         SELECT floor(COUNT(CalendarDays) / 5) AS Expr1 '+
          '         FROM dbo.Calendar '+
          '         WHERE (OfficeWorkdays LIKE ''workday'') '+
          '           AND weekdays NOT LIKE ''Saturday'' '+
          '           AND ( '+
          '             CalendarDays BETWEEN JD.Committed_Delivery_Date '+
          '                AND GETDATE() '+
          '              ) '+
          '         ) '+
          '    END AS CommittedDeliveryWeeks '+
          '  ,C.Name AS Contractor '+
          '  ,JD.Customer_Expected_Delivery '+
          '  ,JD.DaysBetween_CommitSite '+
          '  ,( '+
          '  SELECT FLOOR(COUNT(CalendarDays)) AS Expr1 '+
          '  FROM dbo.Calendar '+
          '  WHERE (OfficeWorkdays LIKE ''workday'') '+
          '    AND (WeekDays NOT LIKE ''Saturday'') '+
          '    AND ( '+
          '      CalendarDays BETWEEN lastchange.LogInDate '+
          '        AND GETDATE() '+
          '      ) '+
          '  ) AS DaysFromLastFollowUp '+
          '  ,lastchange.Comment AS DelComments '+
          '  ,Delivery_Comments '+
          '  ,Department '+
          '  ,Deposit_Invoiced '+
          '  ,Deposit_Received '+
          '  ,Design_Deposit_Received '+
          '  ,DesignAgreementAmount '+
          '  ,DesignAgreementDate '+
          '  ,Est_Date '+
          '  ,Est_HighAmount '+
          '  ,Est_LF '+
          '  ,Est_LowAmount '+
          '  ,Finalized_Sales '+
          '  ,Finalized_Sales_Amount '+
          '  ,Green_Folder_Completed '+
          '  ,GreenFolderLink '+
          '  ,JD.ID '+
          '  ,Job_Location '+
          '  ,Job_Name '+
          '  ,JD.JobNum '+
          '  ,CabinetJobStage AS JobStage '+
          '  ,Last_FollowedUp_On '+
          '  ,Lead_Category '+
          '  ,Lead_Provider '+
          '  ,Lead_Source '+
          '  ,LF_SIZE '+
          '  ,LF_Size_Final '+
          '  ,LFbid '+
          '  ,loggedin '+
          '  ,LoggedInBy '+
          '  ,Lost_Sales_Date '+
          '  ,Mfg_Start '+
          '  ,New_Sales_Initial '+
          '  ,lastchange.NextFollowUp AS NextFollowupDelivery '+
          '  ,Number_Of_Units '+
          '  ,Part '+
          '  ,Planned_Install_Date '+
          '  ,Qualifying_Close_Date '+
          '  ,''Cabinets'' AS RecordType '+
          '  ,Sales_Amount '+
          '  ,Sales_Class '+
          '  ,Sales_Initial '+
          '  ,Services '+
          '  ,Shipped '+
          '  ,Site_Ready_Date '+
          '  ,State '+
          '  ,CTL.Street_Name '+
          '  ,CTL.Street_Num '+
          '  ,SuitePOBox '+
          '  ,team '+
          '  ,TotalTimeOnJob '+
          '  ,TotalTimeOnJobEng '+
          '  ,Zip '+
          '  ,NULL AS App_Job_ID '+
          '  ,(SELECT CT.ScheduledTemplateDate FROM CounterTop_Jobs CT WHERE CT.JobID = JD.ID) AS ScheduledTemplateDate '+
          '  ,(SELECT COUNT(ID) AS Expr1 FROM dbo.Calendar AS Calendar_2 WHERE (CalendarDays BETWEEN Green_Folder_Completed AND Committed_Delivery_Date) AND (OfficeWorkdays = ''WorkDay'')) AS DaysBetweenGFCCommittedDelivery '+
          'FROM PCJobData JD '+
          '  INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID '+
          '  INNER JOIN vCabinetStagewithIdx CS ON CS.ID = JD.ID '+
          '  LEFT OUTER JOIN (SELECT ID, Name FROM Contractor) C ON C.ID = JD.ContractorID '+
          'LEFT OUTER JOIN ( '+
          '  SELECT JobID '+
          '    ,NextFollowUp '+
          '    ,LogInDate '+
          '    ,Comment '+
          '  FROM dbo.ChangeLog_Master AS CM1 '+
          '  WHERE ( '+
          '      LogInDate = ( '+
          '        SELECT MAX(LogInDate) AS logindate '+
          '        FROM dbo.ChangeLog_Master AS CM2 '+
          '        WHERE (CM1.JobID = JobID) '+
          '          AND (NextFollowUp IS NOT NULL) '+
          '        GROUP BY JobID '+
          '        ) '+
          '      ) '+
          '  ) AS lastchange ON JD.ID = lastchange.JobID '+
          'WHERE Sales_Class <> ''CC'' AND '+
          '  Lost_Sales_Date IS NULL AND '+
          '  BidResultDate IS NULL AND '+
          '  Qualifying_Close_Date IS NULL AND '+
          '  (Green_Folder_Completed IS NOT NULL) AND '+
          '  (Shipped IS NULL) AND '+
          ' Sales_Initial NOT LIKE ''PD'' AND '+
          ' (CabinetJobStage IN (''04 - Sales Engineering'',''05 - Manufacturing'',''06 - Storage'')) '
        );

//        Sql.Add(
//          'SELECT '+
//          '	Approved_Sales '+
//          '	,awardedto '+
//          '	,awardreason '+
//          '	,bidamount '+
//          '	,bidlogtype '+
//          '	,bidresult '+
//          '	,bidresultdate '+
//          '	,bidsubmitted '+
//          '	,Close_Detail_ID '+
//          '	,Committed_Delivery_Date '+
//          '	,Committed_Delivery_Qualifier '+
//          '	,CommittedDeliveryWeeks '+
//          '	,Contractor '+
//          '	,Customer_Expected_Delivery '+
//          '	,DaysBetween_CommitSite '+
//          '	,DaysFromLastFollowUp '+
//          '	,DelComments '+
//          '	,Delivery_Comments '+
//          '	,Department '+
//          '	,Deposit_Invoiced '+
//          '	,Deposit_Received '+
//          '	,Design_Deposit_Received '+
//          '	,DesignAgreementAmount '+
//          '	,DesignAgreementDate '+
//          '	,Est_Date '+
//          '	,Est_HighAmount '+
//          '	,Est_LF '+
//          '	,Est_LowAmount '+
//          '	,Finalized_Sales '+
//          '	,Finalized_Sales_Amount '+
//          '	,Green_Folder_Completed '+
//          '	,GreenFolderLink '+
//          '	,BidLog.ID '+
//          '	,Job_Location '+
//          '	,Job_Name '+
//          '	,JobNum '+
//          '	,CabinetJobStage AS JobStage '+
//          '	,Last_FollowedUp_On '+
//          '	,Lead_Category '+
//          '	,Lead_Provider '+
//          '	,Lead_Source '+
//          '	,LF_SIZE '+
//          '	,LF_Size_Final '+
//          '	,LFbid '+
//          '	,loggedin '+
//          '	,BidLog.LoggedInBy '+
//          '	,Lost_Sales_Date '+
//          '	,Mfg_Start '+
//          '	,New_Sales_Initial '+
//          '	,NextFollowupDelivery '+
//          '	,Number_Of_Units '+
//          '	,Part '+
//          '	,Planned_Install_Date '+
//          '	,Qualifying_Close_Date '+
//          '	,''Cabinets'' AS RecordType '+
//          '	,Sales_Amount '+
//          '	,Sales_Class '+
//          '	,Sales_Initial '+
//          '	,Services '+
//          '	,Shipped '+
//          '	,Site_Ready_Date '+
//          '	,State '+
//          '	,Street_Name '+
//          '	,Street_Num '+
//          '	,SuitePOBox '+
//          '	,team '+
//          '	,TotalTimeOnJob '+
//          '	,TotalTimeOnJobEng '+
//          '	,Zip '+
//          ' ,NULL AS App_Job_ID '+
//          '	,(SELECT CT.ScheduledTemplateDate FROM CounterTop_Jobs CT WHERE CT.JobID = BidLog.ID) AS ScheduledTemplateDate '+
//          '	,(SELECT COUNT(ID) AS Expr1 FROM dbo.Calendar AS Calendar_2 WHERE (CalendarDays BETWEEN Green_Folder_Completed AND Committed_Delivery_Date) AND (OfficeWorkdays = ''WorkDay'')) AS DaysBetweenGFCCommittedDelivery '+
//          'FROM BidLog '+
//          'INNER JOIN vCabinetStagewithIdx ON vCabinetStagewithIdx.ID = BidLog.ID '+
//          'WHERE Sales_Class <> ''CC'' AND '+
//          '	Lost_Sales_Date IS NULL AND '+
//          '	BidResultDate IS NULL AND '+
//          '	Qualifying_Close_Date IS NULL AND '+
//          '	(Green_Folder_Completed IS NOT NULL) AND '+
//          '	(Shipped IS NULL) AND '+
//          ' Sales_Initial NOT LIKE ''PD'' AND '+
//          ' (CabinetJobStage IN (''04 - Sales Engineering'',''05 - Manufacturing'',''06 - Storage'')) '
//          );
        {$endregion}
        Open;
      end;

      if bFirstLoadCabDelivery = True then
      begin
        SaveGridToRegistry(tvCabDelivery);
        bFirstLoadCabDelivery := False;
      end;

      tvCabDelivery.DataController.Filter.BeginUpdate;
      try
        tvCabDelivery.DataController.Filter.Root.Clear;
        tvCabDelivery.DataController.Filter.Root.AddItem
              (tvCabDeliverySales_Initial, foNotEqual, 'CS','CS');
        tvCabDelivery.DataController.Filter.Root.AddItem
              (tvCabDeliverySales_Initial, foNotEqual, 'PT','PT');
      finally
        tvCabDelivery.DataController.Filter.Active := True;
        tvCabDelivery.DataController.Filter.EndUpdate;
      end;

    end
    {$endregion}
    else
    {$region 'Misc Charge - Tab 7'}
    if cxTabControl1.TabIndex = 7 then
    begin
//      gbMiscChargeSearch.Visible := True;
      btnJobSearchAdd.Visible := False;
      lvLeads.GridView := tvMiscCharges;
      qryMiscCharges.Close;
      qryMiscCharges.Open;
      btnRFA.Visible := True;
    end;
    {$endregion}
  end;

  Screen.Cursor := crDefault;
  TotalTime:= SecondsBetween(StartTime, Now);
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
  Toolbar1.SetFocus;
end;

procedure TfrmLeads.tvCustomersActive_Bid_AmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '$0' then AText := '';
end;

procedure TfrmLeads.tvCustomersCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID, iContractorID : Integer;
  sFolderName, sContractor : String;
  frmProposedTransfer: TfrmProposedTransfer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if ACellViewInfo.Item.Name = 'tvCustomersBusinessFolderLink' then
  begin
    iRecordID := tvCustomers.Controller.SelectedRecords[0].RecordIndex;
    sFolderName := VarToStr(tvCustomers.DataController.GetValue(iRecordID, tvCustomersBusinessFolderLink.Index));
    if (Length(sFolderName) > 0) and (DirectoryExists(sFolderName)) then
    begin
      ShellExecute(Application.Handle, 'open', 'explorer.exe',
          PChar('/open,"' + sFolderName+'"'), nil, SW_NORMAL);
    end;
  end
  else
  if (ACellViewInfo.Item.Name = 'tvCustomersProposedSalesRep') or
      (ACellViewInfo.Item.Name = 'tvCustomersComment') then
  begin
    iRecordID:= tvCustomers.Controller.SelectedRecords[0].RecordIndex;
    iContractorID := tvCustomers.DataController.GetValue(iRecordID, tvCustomersID.Index);
    frmProposedTransfer := TfrmProposedTransfer.Create(Self);
    try
      frmProposedTransfer.ContractorID := iContractorID;
      frmProposedTransfer.UserID := gasBinder.UserID;
      frmProposedTransfer.ShowModal;
    finally
      frmProposedTransfer.Release;
//      btnRefresh.Click;
    end;
  end
  else
  begin
    if tvCustomers.Controller.SelectedRecordCount < 1 then exit;

    iRecordID:= tvCustomers.Controller.SelectedRecords[0].RecordIndex;
    SelectedContractor:= tvCustomers.DataController.GetValue(iRecordID, tvCustomersName.Index);
    iContractorID := tvCustomers.DataController.GetValue(iRecordID, tvCustomersID.Index);
    sContractor := tvCustomers.DataController.GetValue(iRecordID, tvCustomersName.Index);
    try
      if frmLeadsDataEntry = nil then
        Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

      frmLeadsDataEntry.SelectedContractor := self.SelectedContractor;
      frmLeadsDataEntry.iContractorID := iContractorID;
      frmLeadsDataEntry.sContractor := sContractor;
      frmLeadsDataEntry.ProductLine := 'Cabinets';
      frmLeadsDataEntry.AsBusiness := 'Contractor';
      frmLeadsDataEntry.ShowModal;
    finally
      FreeAndNil(frmLeadsDataEntry);
      cxTabControl1Change(self);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.tvCustomersDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  procedure CalcFooterSummary;
  var
    VLostBid, VShipped, VReWork, VDEhours, VComputerCost, VCabinetCost, VFinalSales, AResult: Variant;
    ColMargin, ColSalesRatio, ColSalesRework, ColRevPerDEhours, ColLast3YrsFinalSales: TcxGridColumn;
    ColLostBidAmount3Yrs, ColShippedAmount3Yrs, ColReworkAmount3Yrs, ColJobDEHours, ColComputerCost, ColCabinetCost: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    // year to date view
    if lvLeads.GridView = tvCustomers then
    begin
      ColMargin := tvCustomersMargin;
      ColSalesRatio := tvCustomersSalesRatio;
      ColSalesRework := tvCustomersSalesRework;
      ColRevPerDEhours := tvCustomersRevPerDEhours;
      ColLast3YrsFinalSales := tvCustomersLast3yrsFinalizedSales;

      ColLostBidAmount3Yrs := tvCustomersTotalLostBidAmount3Yrs;
      ColShippedAmount3Yrs := tvCustomersTotalShippedAmount3Yrs;
      ColReworkAmount3Yrs := tvCustomersTotalReworkAmount3Yrs;
      ColJobDEHours := tvCustomersTotalJobDEHours;
      ColCabinetCost := tvCustomersCabinetCost;
      ColComputerCost := tvCustomersComputerCost;
    end;

    ASummary := lvLeads.GridView.DataController.Summary;

    VLostBid := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColLostBidAmount3Yrs)];
    VShipped := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColShippedAmount3Yrs)];
    VReWork  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColReworkAmount3Yrs)];
    VDEhours := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColJobDEHours)];
    VCabinetCost := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabinetCost)];
    VComputerCost := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColComputerCost)];
    VFinalSales := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColLast3YrsFinalSales)];

    //margin
    if not(VarIsNull(VCabinetCost))and not(VarIsNull(VComputerCost)) then
    begin
      AResult := 0;
      if (VComputerCost > 0) then AResult := (VCabinetCost / VComputerCost);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColMargin)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColMargin)] := strToFloat('0.00');

    //Sales Ratio
    if not(VarIsNull(VFinalSales)) and not(VarIsNull(VLostBid)) then
    begin
      AResult := 0;
      if ((VFinalSales + VLostBid) > 0) then AResult := ((VFinalSales / (VFinalSales + VLostBid)) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSalesRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSalesRatio)] := strToFloat('0.00');

    //Rework Ratio
    if not(VarIsNull(VShipped)) and not(VarIsnull(VReWork))then
    begin
      AResult := 0;
      if (VShipped > 0) then AResult := (VReWork / VShipped) * 100.00;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSalesRework)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSalesRework)] := strToFloat('0.00');

    //Rev Per DE Hrs
    if not(VarIsNull(VFinalSales)) and not(VarIsNull(VDEhours)) then
    begin
      AResult := 0;
      if (VDEhours > 0) then AResult := (VFinalSales / VDEhours);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColRevPerDEhours)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColRevPerDEhours)] := strToFloat('0.00');

  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvLeads.GridView = tvCustomers then Result := tvCustomers.DataController.Groups;
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      VLostBid, VShipped, VReWork, VDEhours, VComputerCost, VCabinetCost, VFinalSales, AResult: Variant;
      ColMargin, ColSalesRatio, ColSalesRework, ColRevPerDEhours, ColLast3YrsFinalSales: TcxGridColumn;
      ColLostBidAmount3Yrs, ColShippedAmount3Yrs, ColReworkAmount3Yrs, ColJobDEHours, ColComputerCost, ColCabinetCost: TcxGridColumn;
      ASummaryItems: TcxDataSummaryItems;
    begin
      // year to date view
      if lvleads.GridView = tvCustomers then
      begin
        ColMargin := tvCustomersMargin;
        ColSalesRatio := tvCustomersSalesRatio;
        ColSalesRework := tvCustomersSalesRework;
        ColRevPerDEhours := tvCustomersRevPerDEhours;
        ColLast3YrsFinalSales := tvCustomersLast3yrsFinalizedSales;

        ColLostBidAmount3Yrs := tvCustomersTotalLostBidAmount3Yrs;
        ColShippedAmount3Yrs := tvCustomersTotalShippedAmount3Yrs;
        ColReworkAmount3Yrs := tvCustomersTotalReworkAmount3Yrs;
        ColJobDEHours := tvCustomersTotalJobDEHours;
        ColCabinetCost := tvCustomersCabinetCost;
        ColComputerCost := tvCustomersComputerCost;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      VLostBid := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColLostBidAmount3Yrs)];
      VShipped := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColShippedAmount3Yrs)];
      VReWork  := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColReworkAmount3Yrs)];
      VDEhours := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColJobDEHours)];
      VCabinetCost := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColCabinetCost)];
      VComputerCost := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColComputerCost)];
      VFinalSales := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColLast3YrsFinalSales)];
      AResult := 0;

      //margin
      if not(VarIsNull(VCabinetCost)) and not(VarIsNull(VComputerCost))then
      begin
        AResult := 0;
        if (VComputerCost > 0) then AResult := (VCabinetCost / VComputerCost);
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColMargin)] := AResult;
      end;

      //Sales Ratio
      if not(VarIsNull(VShipped)) and not(VarIsNull(VLostBid)) and not(VarIsNull(VFinalSales)) then
      begin
        AResult := 0;
        if ((VFinalSales + VLostBid) > 0) then AResult := ((VFinalSales / (VFinalSales + VLostBid)) * 100);
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColSalesRatio)] := AResult;
      end;

      //Rework Ratio
      if not(VarIsNull(VShipped)) and not(VarIsNull(VReWork)) then
      begin
        AResult := 0;
        if (VShipped > 0) then AResult := (VReWork / VShipped) * 100.00;
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColSalesRework)] := AResult;
      end;

      //Rev Per DE Hrs
      if not(VarIsNull(VDEhours)) and not(VarIsNull(VFinalSales)) then
      begin
        AResult := 0;
        if (VDEhours > 0) then AResult := (VFinalSales / VDEhours);
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColRevPerDEhours)] := AResult;
      end;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmLeads.tvCustomersLeadTimeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Special: TcxCustomGridTableItem;
  sSpecial: String;
begin
  inherited;
  Special := (Sender as TcxGridDBTableView).GetColumnByFieldName('HasSpecialLeadTime');

  sSpecial := VarToStr(ARecord.Values[Special.Index]);

  if sSpecial = '1' then aStyle := dmLeads.styYellow;
end;

procedure TfrmLeads.tvCustomersPermitRanking1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '0' then AText := '';
end;

procedure TfrmLeads.tvCustomersTimeInOpenClosedGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if Length(AText) > 0 then AText := AText + ' Yrs';
end;

function TfrmLeads.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmLeads.grdLeadsDBTableViewTradePartnersKeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
end;

procedure TfrmLeads.btnCheckContractorsClick(Sender: TObject);
begin
  inherited;
  try
    Screen.Cursor:= crSQLWait;
    if frmContractorCheck = nil then
      Application.CreateForm(TfrmContractorCheck, frmContractorCheck);

    Screen.Cursor:= crDefault;
    frmContractorCheck.ShowModal;
  finally
    FreeAndNil(frmContractorCheck);
    Screen.Cursor:= crDefault;
  end;
end;

procedure TfrmLeads.ExpandAll1Click(Sender: TObject);
begin
  inherited;
  btnExpandGrid.Click;
end;

procedure TfrmLeads.CollapseAll1Click(Sender: TObject);
begin
  inherited;
  btnCollapseGrid.Click;
end;

procedure TfrmLeads.ContractorStatusStageHistory1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmContStatus.exe');
end;

function TfrmLeads.GetAddressURL(ACellViewInfo: TcxGridTableDataCellViewInfo): String;
var
  sStAddress, sCity, sStreetNum, sStreetName : String;
  I, iRecordID, iJob_LocationIndex, iStreet_NumIndex, iStreet_NameIndex : Integer;
begin
  sStreetName := ACellViewInfo.DisplayValue;
  if sStreetName = '' then exit;

  iJob_LocationIndex:= -1;
  for I := 0 to TcxGridDBTableView(ACellViewInfo.GridView).ColumnCount - 1 do
  begin
    if UpperCase(TcxGridDBTableView(ACellViewInfo.GridView).Columns[I].DataBinding.FieldName) = 'JOB_LOCATION' then
    begin
      iJob_LocationIndex:= I;
      break;
    end;
  end;

  if iJob_LocationIndex = -1 then
  begin
    Result:= '';
    exit;
  end;

  iStreet_NumIndex:= -1;
  for I := 0 to TcxGridDBTableView(ACellViewInfo.GridView).ColumnCount - 1 do
  begin
    if UpperCase(TcxGridDBTableView(ACellViewInfo.GridView).Columns[I].DataBinding.FieldName) = 'STREET_NUM' then
    begin
      iStreet_NumIndex:= I;
      break;
    end;
  end;

  if iStreet_NumIndex = -1 then
  begin
    Result:= '';
    exit;
  end;

  iStreet_NameIndex:= -1;
  for I := 0 to TcxGridDBTableView(ACellViewInfo.GridView).ColumnCount - 1 do
  begin
    if UpperCase(TcxGridDBTableView(ACellViewInfo.GridView).Columns[I].DataBinding.FieldName) = 'STREET_NAME' then
    begin
      iStreet_NameIndex:= I;
      break;
    end;
  end;

  if iStreet_NameIndex = -1 then
  begin
    Result:= '';
    exit;
  end;

  iRecordID:= ACellViewInfo.GridView.DataController.FocusedRecordIndex;
  sCity:= ACellViewInfo.GridView.DataController.GetDisplayText(iRecordID, iJob_LocationIndex);
  sStreetNum := ACellViewInfo.GridView.DataController.GetDisplayText(iRecordID, iStreet_NumIndex);
  sStreetName := ACellViewInfo.GridView.DataController.GetDisplayText(iRecordID, iStreet_NameIndex);
  sStreetNum := Trim(sStreetNum);
  sStreetName := Trim(sStreetName);
  sCity:= Trim(sCity);
  sStreetNum:= StringReplace(sStreetNum,' ','+',[rfReplaceAll]);
  sStreetNum:= StringReplace(sStreetNum,' ','+',[rfReplaceAll]);
  sStreetNum:= StringReplace(sStreetNum,' ','+',[rfReplaceAll]);
  sStreetName:= StringReplace(sStreetName,' ','+',[rfReplaceAll]);
  sStreetName:= StringReplace(sStreetName,'  ','+',[rfReplaceAll]);
  sStreetName:= StringReplace(sStreetName,'   ','+',[rfReplaceAll]);
  sCity:= StringReplace(sCity,' ','+',[rfReplaceAll]);
  sCity:= StringReplace(sCity,'  ','+',[rfReplaceAll]);
  sCity:= StringReplace(sCity,'   ','+',[rfReplaceAll]);
  sStAddress:= sStreetNum + ' ' + sStreetName + ',';
  sCity:= '+' + sCity + ',';
  Result:= 'http://maps.google.com/maps?oi=map&q=' + sStAddress + sCity + '+CA'
end;

procedure TfrmLeads.btnLoadAllActiveClick(Sender: TObject);
var
  TotalTime: Integer;
  StartTime: TDateTime;
begin
  inherited;
  Screen.Cursor := crSqlWait;
  btnLoadRecords.Down := False;
  StartTime := Now;
  Self.ShowStatusMsg('Loading Grid...');
  if btnLoadAllActive.Down = False then
  begin
    cxTabControl1Change(self);
  end
  else
  begin
    btnLoadAllActive.Hint := 'Load Active Records Only';
    Screen.Cursor := crSqlWait;

    {$region 'Tab 4 Bid Log'}
    if cxTabControl1.TabIndex = 4 then
    begin
      with dmLeads.qryBidLogCabinetsandAppliances do
      begin
        Close;
        sql.Clear;
        SQL.Add
        (
          'SELECT CPL.* '+
          '  ,CAST(CASE WHEN N.JobNum IS NOT NULL THEN 1 ELSE 0 END AS BIT) AS NewJobFolderStructure '+
          '	 ,P.DatePermitIssued '+
          'FROM vBidLogProductLines_All CPL '+
          '  LEFT OUTER JOIN JobNewFolder N ON N.JobNum = CPL.JobNumPart '+
          '	 LEFT OUTER JOIN JobLeads.dbo.Permits P ON P.ID = CPL.PermitID '+
         ' WHERE CPL.CabinetStage NOT LIKE (''%Lost%'')'
        );
        Open;
      end;
    end;
    {$endregion}

    {$region 'Tab 6 Cabinet Delivery'}
    if cxTabControl1.TabIndex = 6 then
    begin
      with dmLeads.qryCabinetDelivery do
      begin
        Close;
        Sql.Clear;
        {$region 'Cabinet Delivery SQL'}
        Sql.Add(
          'SELECT '+
          '	Approved_Sales '+
          '	,awardedto '+
          '	,awardreason '+
          '	,bidamount '+
          '	,bidlogtype '+
          '	,bidresult '+
          '	,bidresultdate '+
          '	,bidsubmitted '+
          '	,Close_Detail_ID '+
          '	,Committed_Delivery_Date '+
          '	,Committed_Delivery_Qualifier '+
          '	,CommittedDeliveryWeeks '+
          '	,Contractor '+
          '	,Customer_Expected_Delivery '+
          '	,DaysBetween_CommitSite '+
          '	,DaysFromLastFollowUp '+
          '	,DelComments '+
          '	,Delivery_Comments '+
          '	,Department '+
          '	,Deposit_Invoiced '+
          '	,Deposit_Received '+
          '	,Design_Deposit_Received '+
          '	,DesignAgreementAmount '+
          '	,DesignAgreementDate '+
          '	,Est_Date '+
          '	,Est_HighAmount '+
          '	,Est_LF '+
          '	,Est_LowAmount '+
          '	,Finalized_Sales '+
          '	,Finalized_Sales_Amount '+
          '	,Green_Folder_Completed '+
          '	,GreenFolderLink '+
          '	,BidLog.ID '+
          '	,Job_Location '+
          '	,Job_Name '+
          '	,JobNum '+
          '	,JobStage '+
          '	,Last_FollowedUp_On '+
          '	,Lead_Category '+
          '	,Lead_Provider '+
          '	,Lead_Source '+
          '	,LF_SIZE '+
          '	,LF_Size_Final '+
          '	,LFbid '+
          '	,loggedin '+
          '	,BidLog.LoggedInBy '+
          '	,Lost_Sales_Date '+
          '	,Mfg_Start '+
          '	,New_Sales_Initial '+
          '	,NextFollowupDelivery '+
          '	,Number_Of_Units '+
          '	,Part '+
          '	,Planned_Install_Date '+
          '	,Qualifying_Close_Date '+
          '	,''Cabinets'' AS RecordType '+
          '	,Sales_Amount '+
          '	,Sales_Class '+
          '	,Sales_Initial '+
          '	,Services '+
          '	,Shipped '+
          '	,Site_Ready_Date '+
          '	,State '+
          '	,Street_Name '+
          '	,Street_Num '+
          '	,SuitePOBox '+
          '	,team '+
          '	,TotalTimeOnJob '+
          '	,TotalTimeOnJobEng '+
          '	,Zip '+
          ' ,NULL AS App_Job_ID '+
          ' ,ChangeLog_JobSiteClosures.LoggedInDate AS ClosureLoggedInDate '+
          ' ,ChangeLog_JobSiteClosures.LoggedInBy AS ClosureLoggedInBy '+
          ' ,ChangeLog_JobSiteClosures.JobSiteClosed '+
          ' ,ChangeLog_JobSiteClosures.Priority AS ClosurePriority '+
          ' ,ChangeLog_JobSiteClosures.Comments AS ClosureComments '+
          'FROM BidLog '+
          'LEFT OUTER JOIN ( '+
          '  SELECT ID '+
          '    ,JobID '+
          '    ,LoggedInDate '+
          '    ,LoggedInBy '+
          '    ,JobSiteClosed '+
          '    ,Comments '+
          '    ,Priority '+
          '  FROM dbo.ChangeLog_JobSiteClosures AS MI '+
          '  WHERE ( '+
          '      ID = ( '+
          '        SELECT MAX(ID) AS MaxID '+
          '        FROM dbo.ChangeLog_JobSiteClosures AS M '+
          '        WHERE (JobID = MI.JobID) '+
          '        ) '+
          '      ) '+
          '  ) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = BidLog.ID '
          );
        {$endregion}
        Open;
      end;
    end;
    {$endregion}

    {$region 'Tab 7 Appliance Delivery'}
    if cxTabControl1.TabIndex = 7 then
    begin
      with dmLeads.qryApplianceDelivery do
      begin
        Close;
        Sql.Clear;
        {$region 'Appliance Delivery SQL'}
        Sql.Add(
            'SELECT '+
            '   dbo.vAppliance_Delivery.* '+
            '  ,ChangeLog_JobSiteClosures.LoggedInDate AS ClosureLoggedInDate '+
            '  ,ChangeLog_JobSiteClosures.LoggedInBy AS ClosureLoggedInBy '+
            '  ,ChangeLog_JobSiteClosures.JobSiteClosed '+
            '  ,ChangeLog_JobSiteClosures.Priority AS ClosurePriority '+
            '  ,ChangeLog_JobSiteClosures.Comments AS ClosureComments '+
            'FROM dbo.vAppliance_Delivery '+
            'LEFT OUTER JOIN ( '+
            '  SELECT ID '+
            '    ,JobID '+
            '    ,LoggedInDate '+
            '    ,LoggedInBy '+
            '    ,JobSiteClosed '+
            '    ,Comments '+
            '    ,Priority '+
            '  FROM dbo.ChangeLog_JobSiteClosures AS MI '+
            '  WHERE ( '+
            '      ID = ( '+
            '        SELECT MAX(ID) AS MaxID '+
            '        FROM dbo.ChangeLog_JobSiteClosures AS M '+
            '        WHERE (JobID = MI.JobID) '+
            '        ) '+
            '      ) '+
            '  ) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = dbo.vAppliance_Delivery.ID '
          );
        {$endregion}
        Open;
      end;
    end;
    {$endregion}

    {$region 'Tab 8 Old Bid Log'}
    if cxTabControl1.TabIndex = 8 then
    begin
      with dmLeads.qryBidLog2 do
      begin
        Close;
        sql.Clear;
        SQL.Add
        (
          {$region 'The SQL is here'}
          'SELECT '+
          '	 BL.ID '+
          '	,BL.jobnum '+
          '	,BL.Part '+
          '	,BL.Contractor '+
          '	,BL.job_name '+
          '	,BL.suitepobox '+
          '	,BL.street_num '+
          '	,BL.street_name '+
          '	,BL.Job_location '+
          '	,BL.team '+
          '	,BL.sales_initial '+
          '	,BL.new_sales_initial '+
          '	,BL.site_ready_date '+
          '	,BL.Committed_Delivery_Date '+
          '	,BL.nextfollowupdatebid '+
          '	,BL.customerjobstatus '+
          '	,BL.lead_category '+
          '	,BL.lead_provider '+
          '	,BL.lead_source '+
          '	,BL.DesignAgreementDate '+
          '	,BL.DesignAgreementAmount '+
          '	,BL.number_of_units '+
          '	,BL.bidlogtype '+
          '	,BL.lfbid '+
          '	,BL.bidsubmitted '+
          '	,BL.bidamount '+
          '	,BL.comments '+
          '	,BL.Mfg_Start '+
          '	,BL.Planned_Install_date '+
          '	,BL.loggedin '+
          '	,BL.loggedinby '+
          '	,BL.greenfolderlink '+
          '	,BL.bidresultdate '+
          '	,BL.bidresult '+
          '	,BL.close_detail_id '+
          '	,BL.Design_Deposit_Received '+
          '	,BL.Deposit_Received '+
          '	,BL.Deposit_Invoiced '+
          '	,BL.awardedto '+
          '	,BL.awardreason '+
          '	,BL.TotalTimeOnJob '+
          '	,BL.TotalTimeOnJobEng '+
          '	,BL.JobStage '+
          '	,BL.Green_Folder_Completed '+
          '	,BL.Closet_Bid '+
          '	,BL.Closet_Bid_Amount '+
          '	,BL.approved_sales '+
          '	,BL.sales_amount '+
          '	,BL.lf_size '+
          '	,BL.lost_sales_date '+
          '	,BL.finalized_Sales '+
          '	,BL.Finalized_Sales_amount '+
          '	,BL.lf_size_final '+
          '	,BL.department '+
          '	,BL.Est_Date '+
          '	,BL.Est_LowAmount '+
          '	,BL.Est_HighAmount '+
          '	,BL.Est_LF '+
          '	,BL.QualifyingStageComplete '+
          '	,BL.Customer_Expected_Delivery '+
          '	,BL.Shipped '+
          '	,BL.services '+
          '	,BL.lastfollowupnote '+
          '	,BL.JobFolderLink '+
          '	,''Cabinets'' AS RecordType '+
          '	,BL.ID As JobID '+
          '	,AJ.Stage AS ApplianceStage '+
          '	,AJ.LoggedIn_Date AS ApplianceLogginDate '+
          '	,AJ.BidSent_Date AS ApplianceBidDate '+
          '	,AJ.BidSent_Amount AS ApplianceBidAmount '+
          '	,BL.RequestApplianceBid '+
          '	,BL.ReasonForNoApplianceBid '+
          '	,AJ.Requested_Date AS ApplianceBidRequestDate '+
          '	,AJ.Requested_By AS ApplianceBidRequestBy '+
          '	,AJ.Bid_Date AS ApplianceBidCompleteDate '+
          '	,AJ.Bid_By As ApplianceBidCompleteBy '+
          'FROM BidLog BL '+
          '	LEFT OUTER JOIN vAppliance_Process AJ ON AJ.JobID = BL.ID '+
          'WHERE BL.Sales_Initial NOT LIKE ''PD'' '+
          '	AND BL.JobStage NOT LIKE (''%Lost%'') '+
          'UNION ALL '+
          'SELECT  '+
          '	 NJL.ID '+
          '	,NJL.jobnum '+
          '	,NJL.Part '+
          '	,NJL.Contractor '+
          '	,NJL.job_name '+
          '	,NJL.suitepobox '+
          '	,NJL.street_num '+
          '	,NJL.street_name '+
          '	,NJL.Job_location '+
          '	,NJL.team '+
          '	,NJL.sales_initial '+
          '	,NJL.new_sales_initial '+
          '	,NJL.site_ready_date '+
          '	,NJL.Committed_Delivery_Date '+
          '	,NJL.nextfollowupdate '+
          '	,NJL.customerjobstatus '+
          '	,NJL.lead_category '+
          '	,NJL.lead_provider '+
          '	,NJL.lead_source '+
          '	,NJL.DesignAgreementDate '+
          '	,NJL.DesignAgreementAmount '+
          '	,NJL.number_of_units '+
          '	,NJL.bidlogtype '+
          '	,NJL.lfbid '+
          '	,NJL.bidsubmitted '+
          '	,NJL.bidamount '+
          '	,NJL.comments '+
          '	,NJL.Mfg_Start '+
          '	,NJL.Planned_Install_date '+
          '	,NJL.loggedin '+
          '	,NJL.loggedinby '+
          '	,NJL.greenfolderlink '+
          '	,NJL.bidresultdate '+
          '	,NJL.bidresult '+
          '	,NJL.close_detail_id '+
          '	,NJL.Design_Deposit_Received '+
          '	,NJL.Deposit_Received '+
          '	,NJL.Deposit_Invoiced '+
          '	,NJL.awardedto '+
          '	,NJL.awardreason '+
          '	,NJL.TotalTimeOnJob '+
          '	,NJL.TotalTimeOnJobEng '+
          '	,NJL.JobStage '+
          '	,NJL.Green_Folder_Completed '+
          '	,NJL.Closet_Bid '+
          '	,NJL.Closet_Bid_Amount '+
          '	,NJL.approved_sales '+
          '	,NJL.sales_amount '+
          '	,NJL.lf_size '+
          '	,NJL.lost_sales_date '+
          '	,NJL.finalized_Sales '+
          '	,NJL.Finalized_Sales_amount '+
          '	,NJL.lf_size_final '+
          '	,NJL.department '+
          '	,NJL.Est_Date '+
          '	,NJL.Est_LowAmount '+
          '	,NJL.Est_HighAmount '+
          '	,NJL.Est_LF '+
          '	,NJL.QualifyingStageComplete '+
          '	,NJL.Customer_Expected_Delivery '+
          '	,NJL.Shipped '+
          '	,NJL.services '+
          '	,'''' AS lastfollowupnote '+
          '	,'''' AS JobFolderLink '+
          '	,''Cabinets'' AS RecordType '+
          '	,NJL.JobID '+
          '	,AJ.Stage AS ApplianceStage '+
          '	,AJ.LoggedIn_Date AS ApplianceLogginDate '+
          '	,AJ.BidSent_Date AS ApplianceBidDate '+
          '	,AJ.BidSent_Amount AS ApplianceBidAmount '+
          '	,NJL.RequestApplianceBid '+
          '	,NJL.ReasonForNoApplianceBid '+
          '	,AJ.Requested_Date AS ApplianceBidRequestDate '+
          '	,AJ.Requested_By AS ApplianceBidRequestBy '+
          '	,AJ.Bid_Date AS ApplianceBidCompleteDate '+
          '	,AJ.Bid_By As ApplianceBidCompleteBy '+
          'FROM NewJobLeadsView NJL '+
          '	LEFT OUTER JOIN vAppliance_Process AJ ON AJ.JobID = NJL.JobID '+
          'WHERE bidresultdate IS NULL '+
          '	AND NJL.Qualifying_Close_Date IS NULL '+
          '	AND NJL.Sales_Initial NOT LIKE ''PD'' '+
          '	AND NJL.JobStage NOT LIKE (''%Lost%'') '+
          'UNION ALL '+
          'SELECT '+
          '	 AJ.App_Job_ID AS ID '+
          '	,AJ.JobNum '+
          '	,AJ.Part '+
          '	,AJ.Contractor '+
          '	,AJ.Job_Name '+
          '	,NULL AS suitepobox '+
          '	,NULL AS street_num '+
          '	,NULL AS street_name '+
          '	,AJ.Job_Location '+
          '	,NULL AS team '+
          '	,AJ.Sales_Initial '+
          '	,NULL AS new_sales_initial '+
          '	,NULL AS site_ready_date '+
          '	,NULL AS Committed_Delivery_Date '+
          '	,AJ.NextFollowup '+
          '	,AJ.CustomerJobStatus '+
          '	,NULL AS lead_category '+
          '	,NULL AS lead_provider '+
          '	,NULL AS lead_source '+
          '	,NULL AS DesignAgreementDate '+
          '	,NULL AS DesignAgreementAmount '+
          '	,NULL AS number_of_units '+
          '	,AJ.bidlogtype '+
          '	,NULL AS lfbid '+
          '	,AJ.BidSent_Date '+
          '	,AJ.BidSent_Amount '+
          '	,NULL AS comments '+
          '	,NULL AS Mfg_Start '+
          '	,NULL AS Planned_Install_date '+
          '	,AJ.LoggedIn_Date '+
          '	,AJ.LoggedIn_By '+
          '	,NULL AS greenfolderlink '+
          '	,AJ.Bid_Date '+
          '	,NULL AS bidresult '+
          '	,NULL AS close_detail_id '+
          '	,NULL AS Design_Deposit_Received '+
          '	,NULL AS Deposit_Received '+
          '	,NULL AS Deposit_Invoiced '+
          '	,NULL AS awardedto '+
          '	,NULL AS awardreason '+
          '	,NULL AS TotalTimeOnJob '+
          '	,NULL AS TotalTimeOnJobEng '+
          '	,AJ.Stage AS ApplianceStage '+
          '	,NULL AS Green_Folder_Completed '+
          '	,NULL AS Closet_Bid '+
          '	,NULL AS Closet_Bid_Amount '+
          '	,NULL AS approved_sales '+
          '	,NULL AS sales_amount '+
          '	,NULL AS lf_size '+
          '	,NULL AS lost_sales_date '+
          '	,AJ.Finalized_Date '+
          '	,AJ.Finalized_Amount '+
          '	,NULL AS lf_size_final '+
          '	,NULL AS department '+
          '	,NULL AS Est_Date '+
          '	,NULL AS Est_LowAmount '+
          '	,NULL AS Est_HighAmount '+
          '	,NULL AS Est_LF '+
          '	,NULL AS QualifyingStageComplete '+
          '	,NULL AS Customer_Expected_Delivery '+
          '	,NULL AS Shipped '+
          '	,NULL AS services '+
          '	,AJ.Comments '+
          '	,AJ.JobFolderLink '+
          '	,''Appliances'' AS RecordType '+
          '	,AJ.JobID '+
          '	,Aj.JobStage '+
          '	,AJ.LoggedIn_Date AS ApplianceLogginDate '+
          '	,AJ.BidSent_Date AS ApplianceBidDate '+
          '	,AJ.BidSent_Amount AS ApplianceBidAmount '+
          '	,AJ.RequestApplianceBid '+
          '	,AJ.ReasonForNoApplianceBid '+
          '	,AJ.Requested_Date AS ApplianceBidRequestDate '+
          '	,AJ.Requested_By AS ApplianceBidRequestBy '+
          '	,AJ.Bid_Date AS ApplianceBidCompleteDate '+
          '	,AJ.Bid_By As ApplianceBidCompleteBy '+
         'FROM vAppliance_Process AJ '+
          'WHERE AJ.LostBid_Date IS NULL AND AJ.Sold_Date IS NULL '+
          '	AND AJ.Stage NOT LIKE (''%Lost%'') '+
          'ORDER BY Site_Ready_Date ASC ');
          {$endregion}
        Open;
      end;
    end;
    {$endregion}

  end;
  TotalTime:= SecondsBetween(StartTime, Now);
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.btnLoadRecordsClick(Sender: TObject);
var
  TotalTime: Integer;
  StartTime: TDateTime;
begin
  inherited;
  Screen.Cursor := crSqlWait;
  btnLoadAllActive.Down := False;
  StartTime := Now;
  Self.ShowStatusMsg('Loading Grid...');
  if btnLoadRecords.Down = False then
  begin
    btnLoadRecords.Hint := 'Load All Records';
    cxTabControl1Change(self);
  end
  else
  begin
    btnLoadRecords.Hint := 'Load All Records Only';
    Screen.Cursor := crSqlWait;

    {$region 'Tab 4 Bid Log'}
    if cxTabControl1.TabIndex = 4 then
    begin
      with dmLeads.qryBidLogCabinetsandAppliances do
      begin
        Close;
        sql.Clear;
        Sql.Add(
         'SELECT CPL.* '+
         '   ,CAST(CASE WHEN N.JobNum IS NOT NULL THEN 1 ELSE 0 END AS BIT) AS NewJobFolderStructure '+
         'FROM vBidLogProductLines_All CPL '+
         '   LEFT OUTER JOIN JobNewFolder N ON N.JobNum = CPL.JobNumPart '
         );
        Open;
      end;
    end;
    {$endregion}

    {$region 'Tab 6 Cabinet Delivery'}
    if cxTabControl1.TabIndex = 6 then
    begin
      with dmLeads.qryCabinetDelivery do
      begin
        Close;
        Sql.Clear;
        {$region 'Cabinet Delivery SQL'}
        Sql.Add(
           'SELECT '+
          '	Approved_Sales '+
          '	,awardedto '+
          '	,awardreason '+
          '	,bidamount '+
          '	,bidlogtype '+
          '	,bidresult '+
          '	,bidresultdate '+
          '	,bidsubmitted '+
          '	,Close_Detail_ID '+
          '	,Committed_Delivery_Date '+
          '	,Committed_Delivery_Qualifier '+
          '	,CommittedDeliveryWeeks '+
          '	,Contractor '+
          '	,Customer_Expected_Delivery '+
          '	,DaysBetween_CommitSite '+
          '	,DaysFromLastFollowUp '+
          '	,DelComments '+
          '	,Delivery_Comments '+
          '	,Department '+
          '	,Deposit_Invoiced '+
          '	,Deposit_Received '+
          '	,Design_Deposit_Received '+
          '	,DesignAgreementAmount '+
          '	,DesignAgreementDate '+
          '	,Est_Date '+
          '	,Est_HighAmount '+
          '	,Est_LF '+
          '	,Est_LowAmount '+
          '	,Finalized_Sales '+
          '	,Finalized_Sales_Amount '+
          '	,Green_Folder_Completed '+
          '	,GreenFolderLink '+
          '	,BidLog.ID '+
          '	,Job_Location '+
          '	,Job_Name '+
          '	,JobNum '+
          '	,JobStage '+
          '	,Last_FollowedUp_On '+
          '	,Lead_Category '+
          '	,Lead_Provider '+
          '	,Lead_Source '+
          '	,LF_SIZE '+
          '	,LF_Size_Final '+
          '	,LFbid '+
          '	,loggedin '+
          '	,BidLog.LoggedInBy '+
          '	,Lost_Sales_Date '+
          '	,Mfg_Start '+
          '	,New_Sales_Initial '+
          '	,NextFollowupDelivery '+
          '	,Number_Of_Units '+
          '	,Part '+
          '	,Planned_Install_Date '+
          '	,Qualifying_Close_Date '+
          '	,''Cabinets'' AS RecordType '+
          '	,Sales_Amount '+
          '	,Sales_Class '+
          '	,Sales_Initial '+
          '	,Services '+
          '	,Shipped '+
          '	,Site_Ready_Date '+
          '	,State '+
          '	,Street_Name '+
          '	,Street_Num '+
          '	,SuitePOBox '+
          '	,team '+
          '	,TotalTimeOnJob '+
          '	,TotalTimeOnJobEng '+
          '	,Zip '+
          ' ,NULL AS App_Job_ID '+
         	' ,ChangeLog_JobSiteClosures.LoggedInDate AS ClosureLoggedInDate '+
         	' ,ChangeLog_JobSiteClosures.LoggedInBy AS ClosureLoggedInBy '+
         	' ,ChangeLog_JobSiteClosures.JobSiteClosed '+
         	' ,ChangeLog_JobSiteClosures.Priority AS ClosurePriority '+
         	' ,ChangeLog_JobSiteClosures.Comments AS ClosureComments '+
          'FROM BidLog '+
          'LEFT OUTER JOIN ( '+
          '  SELECT ID '+
          '    ,JobID '+
          '    ,LoggedInDate '+
          '    ,LoggedInBy '+
          '    ,JobSiteClosed '+
          '    ,Comments '+
          '    ,Priority '+
          '  FROM dbo.ChangeLog_JobSiteClosures AS MI '+
          '  WHERE ( '+
          '      ID = ( '+
          '        SELECT MAX(ID) AS MaxID '+
          '        FROM dbo.ChangeLog_JobSiteClosures AS M '+
          '        WHERE (JobID = MI.JobID) '+
          '        ) '+
          '      ) '+
          '  ) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = BidLog.ID '
          );
        {$endregion}
        Open;
      end;
    end;
    {$endregion}

    {$region 'Tab 7 Appliance Delivery'}
    if cxTabControl1.TabIndex = 7 then
    begin
      with dmLeads.qryApplianceDelivery do
      begin
        Close;
        Sql.Clear;
        {$region 'Appliance Delivery SQL'}
        Sql.Add(
            'SELECT '+
            '   dbo.vAppliance_Delivery.* '+
           	' ,ChangeLog_JobSiteClosures.LoggedInDate AS ClosureLoggedInDate '+
           	' ,ChangeLog_JobSiteClosures.LoggedInBy AS ClosureLoggedInBy '+
           	' ,ChangeLog_JobSiteClosures.JobSiteClosed '+
           	' ,ChangeLog_JobSiteClosures.Priority AS ClosurePriority '+
           	' ,ChangeLog_JobSiteClosures.Comments AS ClosureComments '+
            'FROM dbo.vAppliance_Delivery '+
            'LEFT OUTER JOIN ( '+
            '  SELECT ID '+
            '    ,JobID '+
            '    ,LoggedInDate '+
            '    ,LoggedInBy '+
            '    ,JobSiteClosed '+
            '    ,Comments '+
            '    ,Priority '+
            '  FROM dbo.ChangeLog_JobSiteClosures AS MI '+
            '  WHERE ( '+
            '      ID = ( '+
            '        SELECT MAX(ID) AS MaxID '+
            '        FROM dbo.ChangeLog_JobSiteClosures AS M '+
            '        WHERE (JobID = MI.JobID) '+
            '        ) '+
            '      ) '+
            '  ) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = dbo.vAppliance_Delivery.ID '
          );
        {$endregion}
        Open;
      end;
    end;
    {$endregion}

    {$region 'Tab 8 Old Bid Log'}
    if cxTabControl1.TabIndex = 8 then
    begin
      with dmLeads.qryBidLog2 do
      begin
        Close;
        sql.Clear;
        SQL.Add
        (
          {$region 'The SQL is here'}
          'SELECT '+
          '	 BL.ID '+
          '	,BL.jobnum '+
          '	,BL.Part '+
          '	,BL.Contractor '+
          '	,BL.job_name '+
          '	,BL.suitepobox '+
          '	,BL.street_num '+
          '	,BL.street_name '+
          '	,BL.Job_location '+
          '	,BL.team '+
          '	,BL.sales_initial '+
          '	,BL.new_sales_initial '+
          '	,BL.site_ready_date '+
          '	,BL.Committed_Delivery_Date '+
          '	,BL.nextfollowupdatebid '+
          '	,BL.customerjobstatus '+
          '	,BL.lead_category '+
          '	,BL.lead_provider '+
          '	,BL.lead_source '+
          '	,BL.DesignAgreementDate '+
          '	,BL.DesignAgreementAmount '+
          '	,BL.number_of_units '+
          '	,BL.bidlogtype '+
          '	,BL.lfbid '+
          '	,BL.bidsubmitted '+
          '	,BL.bidamount '+
          '	,BL.comments '+
          '	,BL.Mfg_Start '+
          '	,BL.Planned_Install_date '+
          '	,BL.loggedin '+
          '	,BL.loggedinby '+
          '	,BL.greenfolderlink '+
          '	,BL.bidresultdate '+
          '	,BL.bidresult '+
          '	,BL.close_detail_id '+
          '	,BL.Design_Deposit_Received '+
          '	,BL.Deposit_Received '+
          '	,BL.Deposit_Invoiced '+
          '	,BL.awardedto '+
          '	,BL.awardreason '+
          '	,BL.TotalTimeOnJob '+
          '	,BL.TotalTimeOnJobEng '+
          '	,BL.JobStage '+
          '	,BL.Green_Folder_Completed '+
          '	,BL.Closet_Bid '+
          '	,BL.Closet_Bid_Amount '+
          '	,BL.approved_sales '+
          '	,BL.sales_amount '+
          '	,BL.lf_size '+
          '	,BL.lost_sales_date '+
          '	,BL.finalized_Sales '+
          '	,BL.Finalized_Sales_amount '+
          '	,BL.lf_size_final '+
          '	,BL.department '+
          '	,BL.Est_Date '+
          '	,BL.Est_LowAmount '+
          '	,BL.Est_HighAmount '+
          '	,BL.Est_LF '+
          '	,BL.QualifyingStageComplete '+
          '	,BL.Customer_Expected_Delivery '+
          '	,BL.Shipped '+
          '	,BL.services '+
          '	,BL.lastfollowupnote '+
          '	,BL.JobFolderLink '+
          '	,''Cabinets'' AS RecordType '+
          '	,BL.ID As JobID '+
          '	,AJ.Stage AS ApplianceStage '+
          '	,AJ.LoggedIn_Date AS ApplianceLogginDate '+
          '	,AJ.BidSent_Date AS ApplianceBidDate '+
          '	,AJ.BidSent_Amount AS ApplianceBidAmount '+
          '	,BL.RequestApplianceBid '+
          '	,BL.ReasonForNoApplianceBid '+
          '	,AJ.Requested_Date AS ApplianceBidRequestDate '+
          '	,AJ.Requested_By AS ApplianceBidRequestBy '+
          '	,AJ.Bid_Date AS ApplianceBidCompleteDate '+
          '	,AJ.Bid_By As ApplianceBidCompleteBy '+
          'FROM BidLog BL '+
          '	LEFT OUTER JOIN vAppliance_Process AJ ON AJ.JobID = BL.ID '+
          'WHERE BL.Sales_Initial NOT LIKE ''PD'' '+
          'UNION ALL '+
          'SELECT  '+
          '	 NJL.ID '+
          '	,NJL.jobnum '+
          '	,NJL.Part '+
          '	,NJL.Contractor '+
          '	,NJL.job_name '+
          '	,NJL.suitepobox '+
          '	,NJL.street_num '+
          '	,NJL.street_name '+
          '	,NJL.Job_location '+
          '	,NJL.team '+
          '	,NJL.sales_initial '+
          '	,NJL.new_sales_initial '+
          '	,NJL.site_ready_date '+
          '	,NJL.Committed_Delivery_Date '+
          '	,NJL.nextfollowupdate '+
          '	,NJL.customerjobstatus '+
          '	,NJL.lead_category '+
          '	,NJL.lead_provider '+
          '	,NJL.lead_source '+
          '	,NJL.DesignAgreementDate '+
          '	,NJL.DesignAgreementAmount '+
          '	,NJL.number_of_units '+
          '	,NJL.bidlogtype '+
          '	,NJL.lfbid '+
          '	,NJL.bidsubmitted '+
          '	,NJL.bidamount '+
          '	,NJL.comments '+
          '	,NJL.Mfg_Start '+
          '	,NJL.Planned_Install_date '+
          '	,NJL.loggedin '+
          '	,NJL.loggedinby '+
          '	,NJL.greenfolderlink '+
          '	,NJL.bidresultdate '+
          '	,NJL.bidresult '+
          '	,NJL.close_detail_id '+
          '	,NJL.Design_Deposit_Received '+
          '	,NJL.Deposit_Received '+
          '	,NJL.Deposit_Invoiced '+
          '	,NJL.awardedto '+
          '	,NJL.awardreason '+
          '	,NJL.TotalTimeOnJob '+
          '	,NJL.TotalTimeOnJobEng '+
          '	,NJL.JobStage '+
          '	,NJL.Green_Folder_Completed '+
          '	,NJL.Closet_Bid '+
          '	,NJL.Closet_Bid_Amount '+
          '	,NJL.approved_sales '+
          '	,NJL.sales_amount '+
          '	,NJL.lf_size '+
          '	,NJL.lost_sales_date '+
          '	,NJL.finalized_Sales '+
          '	,NJL.Finalized_Sales_amount '+
          '	,NJL.lf_size_final '+
          '	,NJL.department '+
          '	,NJL.Est_Date '+
          '	,NJL.Est_LowAmount '+
          '	,NJL.Est_HighAmount '+
          '	,NJL.Est_LF '+
          '	,NJL.QualifyingStageComplete '+
          '	,NJL.Customer_Expected_Delivery '+
          '	,NJL.Shipped '+
          '	,NJL.services '+
          '	,'''' AS lastfollowupnote '+
          '	,'''' AS JobFolderLink '+
          '	,''Cabinets'' AS RecordType '+
          '	,NJL.JobID '+
          '	,AJ.Stage AS ApplianceStage '+
          '	,AJ.LoggedIn_Date AS ApplianceLogginDate '+
          '	,AJ.BidSent_Date AS ApplianceBidDate '+
          '	,AJ.BidSent_Amount AS ApplianceBidAmount '+
          '	,NJL.RequestApplianceBid '+
          '	,NJL.ReasonForNoApplianceBid '+
          '	,AJ.Requested_Date AS ApplianceBidRequestDate '+
          '	,AJ.Requested_By AS ApplianceBidRequestBy '+
          '	,AJ.Bid_Date AS ApplianceBidCompleteDate '+
          '	,AJ.Bid_By As ApplianceBidCompleteBy '+
          'FROM NewJobLeadsView NJL '+
          '	LEFT OUTER JOIN vAppliance_Process AJ ON AJ.JobID = NJL.JobID '+
          'WHERE bidresultdate IS NULL '+
          '	AND NJL.Qualifying_Close_Date IS NULL '+
          '	AND NJL.Sales_Initial NOT LIKE ''PD'' '+
          'UNION ALL '+
          'SELECT '+
          '	 AJ.App_Job_ID AS ID '+
          '	,AJ.JobNum '+
          '	,AJ.Part '+
          '	,AJ.Contractor '+
          '	,AJ.Job_Name '+
          '	,NULL AS suitepobox '+
          '	,NULL AS street_num '+
          '	,NULL AS street_name '+
          '	,AJ.Job_Location '+
          '	,NULL AS team '+
          '	,AJ.Sales_Initial '+
          '	,NULL AS new_sales_initial '+
          '	,NULL AS site_ready_date '+
          '	,NULL AS Committed_Delivery_Date '+
          '	,AJ.NextFollowup '+
          '	,AJ.CustomerJobStatus '+
          '	,NULL AS lead_category '+
          '	,NULL AS lead_provider '+
          '	,NULL AS lead_source '+
          '	,NULL AS DesignAgreementDate '+
          '	,NULL AS DesignAgreementAmount '+
          '	,NULL AS number_of_units '+
          '	,AJ.bidlogtype '+
          '	,NULL AS lfbid '+
          '	,AJ.BidSent_Date '+
          '	,AJ.BidSent_Amount '+
          '	,NULL AS comments '+
          '	,NULL AS Mfg_Start '+
          '	,NULL AS Planned_Install_date '+
          '	,AJ.LoggedIn_Date '+
          '	,AJ.LoggedIn_By '+
          '	,NULL AS greenfolderlink '+
          '	,AJ.Bid_Date '+
          '	,NULL AS bidresult '+
          '	,NULL AS close_detail_id '+
          '	,NULL AS Design_Deposit_Received '+
          '	,NULL AS Deposit_Received '+
          '	,NULL AS Deposit_Invoiced '+
          '	,NULL AS awardedto '+
          '	,NULL AS awardreason '+
          '	,NULL AS TotalTimeOnJob '+
          '	,NULL AS TotalTimeOnJobEng '+
          '	,AJ.Stage AS ApplianceStage '+
          '	,NULL AS Green_Folder_Completed '+
          '	,NULL AS Closet_Bid '+
          '	,NULL AS Closet_Bid_Amount '+
          '	,NULL AS approved_sales '+
          '	,NULL AS sales_amount '+
          '	,NULL AS lf_size '+
          '	,NULL AS lost_sales_date '+
          '	,AJ.Finalized_Date '+
          '	,AJ.Finalized_Amount '+
          '	,NULL AS lf_size_final '+
          '	,NULL AS department '+
          '	,NULL AS Est_Date '+
          '	,NULL AS Est_LowAmount '+
          '	,NULL AS Est_HighAmount '+
          '	,NULL AS Est_LF '+
          '	,NULL AS QualifyingStageComplete '+
          '	,NULL AS Customer_Expected_Delivery '+
          '	,NULL AS Shipped '+
          '	,NULL AS services '+
          '	,AJ.Comments '+
          '	,AJ.JobFolderLink '+
          '	,''Appliances'' AS RecordType '+
          '	,AJ.JobID '+
          '	,Aj.JobStage '+
          '	,AJ.LoggedIn_Date AS ApplianceLogginDate '+
          '	,AJ.BidSent_Date AS ApplianceBidDate '+
          '	,AJ.BidSent_Amount AS ApplianceBidAmount '+
          '	,AJ.RequestApplianceBid '+
          '	,AJ.ReasonForNoApplianceBid '+
          '	,AJ.Requested_Date AS ApplianceBidRequestDate '+
          '	,AJ.Requested_By AS ApplianceBidRequestBy '+
          '	,AJ.Bid_Date AS ApplianceBidCompleteDate '+
          '	,AJ.Bid_By As ApplianceBidCompleteBy '+
          'FROM vAppliance_Process AJ '+
          'WHERE AJ.LostBid_Date IS NULL AND AJ.Sold_Date IS NULL '+
          'ORDER BY Site_Ready_Date ASC ');
          {$endregion}
        Open;
      end;
    end;
    {$endregion}

  end;
  TotalTime:= SecondsBetween(StartTime, Now);
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.DeliverySchedule1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmDeliverySchedule_Sales.exe');
end;

procedure TfrmLeads.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  iFindID: integer;
  iID, iJobID: integer;
begin
  inherited;
  if Key = VK_RETURN then
  begin
    iFindID := Round((Sender AS TcxCurrencyEdit).Value);
    begin
      if ContainsText((Sender AS TcxCurrencyEdit).Name,'Job') then
      begin
        iId := MiscChargeSearch(iFindID);
        if iID <> -1 then
          GetWOList(iID)
        else
          MessageDlg('No WO found.', mtConfirmation, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TfrmLeads.OpenContactListClick(Sender: TObject);
var
  sExec: String;
begin
  inherited;
  sExec:= '\\' + gasBinder.sAppServerName + '\PCTI$\APPLICATIONS\Leads_MailingList.exe';
  WinExec(PAnsiChar(sExec), SW_SHOWNORMAL);
end;

procedure TfrmLeads.OpenCustomAppsClick(Sender: TObject);
var
  iRecordID : Integer;
  tmpJobID: string;
begin
  inherited;

  if grdLeads.ActiveView = tvBidLog then
  begin
    if tvBidLog.Controller.SelectedRecordCount < 1 then exit;
    iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;
    tmpJobID := VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogID.Index));
  end;

  if grdLeads.ActiveView = tvSoldLog then
  begin
    if tvSoldLog.Controller.SelectedRecordCount < 1 then exit;
    iRecordID := tvSoldLog.Controller.SelectedRecords[0].RecordIndex;
    tmpJobID := VarToStr(tvSoldLog.DataController.GetValue(iRecordID, tvSoldLogctJobID.Index));
  end;

  Screen.Cursor := crSQLWait;
  try
    if frmSearchResultsForm = nil then
      Application.CreateForm(TfrmSearchResultsForm, frmSearchResultsForm);

    frmSearchResultsForm.JobID   := StrToIntDef(tmpJobID,0);
    frmSearchResultsForm.sAction  := 'VIEW';
    frmSearchResultsForm.ShowModal;
  finally
    FreeAndNil(frmSearchResultsForm);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmLeads.OpenSalesIssuesClick(Sender: TObject);
var
  iRecordID : Integer;
  tmpJobID: string;
begin
  inherited;
  if grdLeads.ActiveView = tvBidLog then
  begin
    if tvBidLog.Controller.SelectedRecordCount < 1 then exit;
    iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;
    tmpJobID := VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogID.Index));
  end;

  if grdLeads.ActiveView = tvSoldLog then
  begin
    if tvSoldLog.Controller.SelectedRecordCount < 1 then exit;
    iRecordID := tvSoldLog.Controller.SelectedRecords[0].RecordIndex;
    tmpJobID := VarToStr(tvSoldLog.DataController.GetValue(iRecordID, tvSoldLogctJobID.Index));
  end;


  Screen.Cursor := crSQLWait;
  try
    if frmSalesIssuesForm = nil then
      Application.CreateForm(TfrmSalesIssuesForm, frmSalesIssuesForm);

    with frmSalesIssuesForm do
    begin
      frmSalesIssuesForm.JobID := StrToIntDef(tmpJobID,-1);
      frmSalesIssuesForm.Show;
    end;
  finally
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.OpenTaskTrackingClick(Sender: TObject);
var
  iRecordID : Integer;
  FJobID, FJobNum, FPart: String;
begin
  inherited;

  Screen.Cursor := crSQLWait;

  if grdLeads.ActiveView = tvBidLog then
  begin
    if tvBidLog.Controller.SelectedRecordCount < 1 then exit;

    iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;
    FJobID := VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogID.Index));
    FJobNum := VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogJobNum.Index));
    FPart := VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogPart.Index));
  end
  else
  if grdLeads.ActiveView = tvSoldLog then
  begin
    if tvSoldLog.Controller.SelectedRecordCount < 1 then exit;

    iRecordID := tvSoldLog.Controller.SelectedRecords[0].RecordIndex;
    FJobID := VarToStr(tvSoldLog.DataController.GetValue(iRecordID, tvSoldLogctJobID.Index));
    FJobNum := VarToStr(tvSoldLog.DataController.GetValue(iRecordID, tvSoldLogJobNum.Index));
    FPart := VarToStr(tvSoldLog.DataController.GetValue(iRecordID, tvSoldLogPart.Index));
  end;

  if Length(Trim(FJobNum)) = 0 then
  begin
    MessageDlg('The selected record does not have a Job Number.', mtConfirmation, [mbOK], 0);
  end
  else
  begin
    try
      if frmTaskTracking = nil then
        Application.CreateForm(TfrmTaskTracking, frmTaskTracking);

      frmTaskTracking.DepartmentID := 7; //Custom Design Engineer
      frmTaskTracking.JobID := StrToInt(FJobID);
//      frmTaskTracking.sCaller := 'Bidlog';
//      frmTaskTracking.sJobnum := FJobNum;
//      frmTaskTracking.sPart := FPart;
      frmTaskTracking.ShowModal;
    finally
      FreeAndNil(frmTaskTracking);
    end;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.Exit1Click(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmLeads.PriceSchedule1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmJobPriceSchedule.exe');
end;

procedure TfrmLeads.Print1Click(Sender: TObject);
begin
  inherited;
  btnPrintGrid.Click;
end;

procedure TfrmLeads.PrintPreview1Click(Sender: TObject);
begin
  inherited;
  btnPrintPreview.Click;
end;

procedure TfrmLeads.ProductionDesignEngineerTasks1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmDesEngReport.exe');
end;

procedure TfrmLeads.ProductLineAssignSalesRep1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmSalesReps.exe');
end;

procedure TfrmLeads.ProposedSalesRep1Click(Sender: TObject);
var
  iRecordID, iContractorID : Integer;
begin
  inherited;
  iRecordID:= tvBidLog.Controller.SelectedRecords[0].RecordIndex;
  iContractorID := StrToINtDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogContractorID.Index)),0);
  if iContractorID <> 0 then
  begin
    frmProposedTransfer := TfrmProposedTransfer.Create(Self);
    try
      frmProposedTransfer.ContractorID := iContractorID;
      frmProposedTransfer.UserID := gasBinder.UserID;
      frmProposedTransfer.ShowModal;
    finally
      frmProposedTransfer.Release;
  //      btnRefresh.Click;
    end;
  end
  else
    MessageDlg('No Contractor ID.', mtError, [mbOK], 0);
end;

procedure TfrmLeads.PageSetup1Click(Sender: TObject);
begin
  inherited;
  btnPageSetup.Click;
end;

procedure TfrmLeads.PermitInfo1Click(Sender: TObject);
var
  FBookMark : TBookmark;
  iRecordID: integer;
  frmPermitMaint : TfrmPermitMaint;
begin
  inherited;
  if tvBidLog.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;

  Screen.Cursor := crSQLWait;
  FBookMark := TcxGridDBTableView(grdLeads.ActiveView).DataController.DataSet.BookMark;
  frmPermitMaint := TfrmPermitMaint.Create(Self);
  try
    frmPermitMaint.ContractorName := VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogContractor.Index));
    frmPermitMaint.ContractorID := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogContractorID.Index)),0);
    frmPermitMaint.PermitID := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogPermitID.Index)), 0);
    frmPermitMaint.UserID := gasBinder.UserID;
    frmPermitMaint.ShowModal;
  finally
    frmPermitMaint.Release;
  end;
  TcxGridDBTableView(grdLeads.ActiveView).DataController.DataSet.BookMark := FBookMark;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.popBidLogPopupPopup(Sender: TObject);
var
  iRecordID, iPermitID, iLinkedCount: Integer;
begin
  inherited;

  if tvBidLog.Controller.SelectedRecordCount < 1 then
  begin
    ShowPossibleDups1.Enabled := False;
    PermitInfo1.Enabled := False;
    exit;
  end;

  iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;
  iPermitID := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogPermitID.Index)),0);
  iLinkedCount := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogLinkedCount.Index)),0);

  PermitInfo1.Enabled := iPermitID > 0;
  ShowPossibleDups1.Enabled := iLinkedCount > 0;
end;

procedure TfrmLeads.CollapseAll2Click(Sender: TObject);
begin
  inherited;
  btnCollapseGrid.Click;
end;

procedure TfrmLeads.ExpandAll2Click(Sender: TObject);
begin
  inherited;
  btnExpandGrid.Click;
end;

procedure TfrmLeads.ExpandFirstGrouping1Click(Sender: TObject);
var
  I: Integer;
  tvView: TcxGridDBTableView;
begin
  inherited;
  tvView := TcxGridDBTableView(grdLeads.ActiveView);
  tvView.ViewData.Collapse(True);
  for I := tvView.ViewData.RowCount -1 downto 0 do
    if (not tvView.ViewData.Rows[I].IsData ) and (tvView.ViewData.Rows[I].AsGroupRow.GroupedColumn.GroupIndex = 0) then
      tvView.ViewData.Rows[I].Expand(False);
end;

procedure TfrmLeads.ContractorFollowUpHistory1Click(Sender: TObject);
var
  frmCustomerAllFollowUps:TfrmCustomerAllFollowUps;
  iRecordID : integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  iRecordID := tvCustomers.Controller.SelectedRecords[0].RecordIndex;

  frmCustomerAllFollowUps := TfrmCustomerAllFollowUps.Create(Self);
  try
    frmCustomerAllFollowUps.ContractorID :=
      StrToIntDef(VarToStr(tvCustomers.DataController.GetValue(iRecordID, tvCustomersID.Index)),0);
    frmCustomerAllFollowUps.UserID := gasBinder.UserID;
    frmCustomerAllFollowUps.Team := 'Cab';
    frmCustomerAllFollowUps.ShowModal;
  finally
    frmCustomerAllFollowUps.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.ContractorFollowupsReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmCustomerFollowups.exe');
end;

procedure TfrmLeads.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1, sCurrDir: String;
begin
  try
    AppLog.Msg := '  Enter Execute App: [' + sAppName+', '+ sPath + ']';

    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
      frmProgress.Update;
      AppLog.Msg := 'Executing: ' + sAppName;
    end;
    Application.ProcessMessages;

    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
    ShowStatusMsg(sCurrDir);
    if (not FileExists(sAppName1)) then
    begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName);
      AppLog.Msg := '  Update required for ' + ExtractFileName(sAppName1);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with jvCreateProcess do
    begin
      frmProgress.Update;
      Application.ProcessMessages;
      AppLog.Msg := '  Executing: ['+ sCommandLine + ']';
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
    AppLog.Msg := '  EXIT ExecuteApp';
  end;
end;

function TfrmLeads.RemoveLastPart(var s: string): string;
begin
  repeat
    delete(s, length(s),1)
  until (s[length(s)]='\') or (s='');
  result := s;
end;

procedure TfrmLeads.RepChangelogReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmRepChangelogReport.exe');
end;

procedure TfrmLeads.GetLatestAppVersion(sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
  AppLog.Msg := '    Enter GetLatestAppVersion: [' + sSentAppName + ']';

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
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then
    begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end
    else
    begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;

  sCommandLine :=
    SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName +
      ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
      ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;

  AppLog.Msg := 'CommandLine = ' + sCommandLine;
  Applog.Msg := 'Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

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

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
end;

function TfrmLeads.GetParentDir(const aDirname: string): string;
var
  sl : TStringList;
begin
  Result := '';
  sl := TStringList.Create;
  try
    sl.StrictDelimiter := True;
    sl.Delimiter := '\';
    sl.DelimitedText := aDirname;
    Result := (sl[sl.Count-2])+'\';
  finally
    sl.Free;
  end;
end;

procedure TfrmLeads.GetTodaysCommittedDelvDate;
begin
  lbTodaysCommittedDeliveryDate.Caption := '';
  qryTodaysCommittedDeliveryDate.Close;
  qryTodaysCommittedDeliveryDate.Open;
  lbTodaysCommittedDeliveryDate.Caption :=
    FormatDateTime('MM/DD/YY',qryTodaysCommittedDeliveryDate.FieldByName('TodaysCommittedDeliveryDate').AsDateTime);
  qryTodaysCommittedDeliveryDate.Close;
end;

procedure TfrmLeads.ContractorGrid1Click(Sender: TObject);
var
  I: Integer;
begin
  inherited;
  for I := 0 to cxTabControl1.Tabs.Count - 1 do
  begin
    if cxTabControl1.Tabs[I].Caption = 'Customers' then
    begin
      if cxTabControl1.Tabs[I].Visible then
      begin
        cxTabControl1.TabIndex:= I;
        exit;
      end;
    end;
  end;
  MessageDlg('Tab not found, please report this to IT', mtError, [mbOK],0);
end;

procedure TfrmLeads.ContractorLeadTimeRanking1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmContractorLeadTime.exe');
end;

procedure TfrmLeads.radePartners1Click(Sender: TObject);
var
  I: Integer;
begin
  inherited;
  for I := 0 to cxTabControl1.Tabs.Count - 1 do
  begin
    if cxTabControl1.Tabs[I].Caption = 'Trade Partners' then
    begin
      if cxTabControl1.Tabs[I].Visible then
      begin
        cxTabControl1.TabIndex:= I;
        exit;
      end;
    end;
  end;
  MessageDlg('Tab not found, please report this to IT', mtError, [mbOK],0);
end;

procedure TfrmLeads.mitmRptNewJobRecordsClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmNewJobRecordsReport.exe');
end;

procedure TfrmLeads.BidReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmBidReport.exe');
end;

procedure TfrmLeads.SalesActivityReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmSalesActivityReport.exe');
end;

procedure TfrmLeads.SalesFollowupReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmSalesFollowupReport.exe');
end;

procedure TfrmLeads.SalesForecast1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    if frmSalesForecast = nil then
      Application.CreateForm(TfrmSalesForecast, frmSalesForecast);

    with frmSalesForecast do
    begin
      frmSalesForecast.ShowModal;
    end;
  finally
    FreeandNil(frmSalesForecast);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.SalesOverviewReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmSalesOverview.exe');
end;

procedure TfrmLeads.SalesReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmSalesReport.exe');
end;

procedure TfrmLeads.ShippedReport1Click(Sender: TObject);
begin
  inherited;
  screen.Cursor := crHourglass;
  if frmShippedReport = nil then Application.CreateForm(TfrmShippedReport, frmShippedReport);

  frmShippedReport.sCaller := 'DELIVERY';
  frmShippedReport.Show;
  screen.Cursor := crDefault;
end;

procedure TfrmLeads.ShowPossibleDups1Click(Sender: TObject);
var
  frmLinkedJobs : TfrmLinkedJobs;
  iRecordID : integer;
  FBookMark : TBookmark;
  sThisJobID: String;
begin
  inherited;
  if tvBidLog.Controller.SelectedRecordCount <> 1 then exit;
  Screen.Cursor := crSQLWait;

  FBookMark := TcxGridDBTableView(grdLeads.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;
  sThisJobID := VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogID.Index));

  frmLinkedJobs := TfrmLinkedJobs.Create(self);
  try
    frmLinkedJobs.JobID := StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogID.Index)),0);
    frmLinkedJobs.ShowModal;
  finally
    frmLinkedJobs.Release;
  end;

  btnRefreshGrid.Click;
  TcxGridDBTableView(grdLeads.ActiveView).DataController.DataSet.BookMark := FBookMark;

  if (tvBidLog.DataController.Search.Locate(tvBidLogID.Index, sThisJobID)) then
  begin
    if not(tvBidLog.Controller.FocusedRow.IsData) then
    begin
      tvBidLog.Controller.FocusedRow.Expand(false);
      tvBidLog.Controller.GoToNext(False);
    end
    else
    begin
      tvBidLog.Controller.GoToNext(true);
      tvBidLog.Controller.FocusedRow.Expand(false);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.FinalizedSalesReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmFinalizedSales.exe');
end;

function TfrmLeads.AllowKPI(const aUserID: String): boolean;
begin
  Result := false;
  qryAllowKpi.Close;
  qryAllowKpi.Parameters.ParamByName('UserID').Value := aUserID;
  qryAllowKpi.Open;
  if qryAllowKPI.RecordCount = 1 then
    Result := qryAllowKPI.FieldByName('AllowKPI').AsBoolean;
  qryAllowKpi.Close;
end;

procedure TfrmLeads.ApplianceProvider1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmApplianceProvider.exe');
end;

procedure TfrmLeads.ApplianceActivityReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmApplianceActivityReport.exe');
end;

procedure TfrmLeads.ApplianceOverview1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmApplianceOverViewReport.exe');
end;

procedure TfrmLeads.AppliancesandBrands1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmApplianceBrands.exe');
end;

procedure TfrmLeads.argetGFCDateChangelogReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmTargetGFCDateChangelogReport.exe');
end;

procedure TfrmLeads.btnExportClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  with dmLeads.SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then ExportGridToExcel(dmLeads.SaveDialog1.FileName, grdLeads, False, True, True, 'xls');
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.mitmRptLostBidReportClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmLostCabinetBidsReport.exe');
end;

procedure TfrmLeads.mitmrptNewJobLeadsReportClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmNewJobLeadsReport.exe');
end;

procedure TfrmLeads.mitmrptBidsFollowupReportClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmBidFollowupReport.exe');
end;

procedure TfrmLeads.mitmRptCustomerServiceClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmCustomerService.exe');
end;

procedure TfrmLeads.mitmRptCustomerSurveysClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmCustomerSurvey.exe');
end;

procedure TfrmLeads.btnNewRecordClick(Sender: TObject);
var
  frmBusinessSearch: TfrmBusinessSearch;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if not(((pctuser.GroupID = 1) and (pctuser.DeptID = 1)) or (pctuser.SecLvl = 111)) then
  begin
    MessageDlg('Please see Admin to add a new record.', mtInformation, [mbOK], 0);
    Exit;
  end;

  with cxTabControl1 do
  begin
    if (Tabs[TabIndex].Caption = 'Contractor') or
        (Tabs[TabIndex].Caption = 'Designers') or
          (Tabs[TabIndex].Caption = 'Architects')then
    begin
//      try
//        if frmLeadsDataEntry = nil then
//          Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);
//
//        with frmLeadsDataEntry do
//        begin
//          //if WindowState = wsMinimized then WindowState:= wsMaximized;
//          edCompanyName.Clear;
//          sEditMode := 'INSERT';
//          ProductLine := 'Cabinets';
//          iContractorID := -1;
//          AsBusiness := 'Contractor';
//          ShowModal;
//        end;
//      finally
//        FreeAndNil(frmLeadsDataEntry);
//      end;
        frmBusinessSearch := TfrmBusinessSearch.Create(Self);
        try
          frmBusinessSearch.UserID := gasBinder.UserID;
          frmBusinessSearch.ShowModal;
        finally
          frmBusinessSearch.Release;
        end;
        btnRefreshGrid.Click;
    end
    else
    if (Tabs[TabIndex].Caption = 'Old Bid Log') or (Tabs[TabIndex].Caption = 'Bid Log') then
    begin
      try
        if frmNJLDataEntry = nil then Application.CreateForm(TfrmNJLDataEntry, frmNJLDataEntry);

        with frmNJLDataEntry do
        begin
          //if WindowState = wsMinimized then WindowState:= wsMaximized;
//          btnNewRecord.Click;
          ShowModal;
        end;
      finally
        FreeAndNil(frmNJLDataEntry);
      end;
    end
    else
    if Tabs[TabIndex].Caption = 'Competitors' then
    begin
      with dmLeads.qryCompetitors do
      begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT * FROM Competitors WHERE ID IS NULL');
        Open;
        Insert;
      end;
      dmLeads.qryCompAnalytics.Close;
      dmLeads.qryLostJobs.Close;

      try
        if frmCompetitorDataEntry = nil then
          Application.CreateForm(TfrmCompetitorDataEntry, frmCompetitorDataEntry);

        frmCompetitorDataEntry.ShowModal;
      finally
        FreeAndNil(frmCompetitorDataEntry);
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.btnNewStructureClick(Sender: TObject);
var
  I: integer;
  sFolder: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    if (MessageDlg('This may a couple of minutes to complete.'+#13+#10+'More records in the grid, the longer it''ll take.'+#13+#10+'Continue?', mtWarning, [mbOK, mbCancel], 0) = mrOk) then
    begin
      with tvBidLog.DataController do
      begin
        for I := 0 to FilteredRecordCount - 1 do
        begin
          if (Length(DisplayTexts[FilteredRecordIndex[I], tvBidLogJobFolderLink.Index]) > 0) then
          begin
            sFolder := DisplayTexts[FilteredRecordIndex[I], tvBidLogJobFolderLink.Index];
            if Length(sFolder) > 0 then UpdateNewJobFolder(sFolder);
          end;
        end;
      end;
    end;
  finally
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmLeads.CustomDesignEngineerTasks1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmDesEngReport.exe');
end;

procedure TfrmLeads.CustomerExpectedCabinetDeliveryChangelogReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmExpectedDeliveryChangelogReport.exe');
end;

procedure TfrmLeads.CustomerSalesReworkReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmCustomerSalesReworkReport.exe');
end;

procedure TfrmLeads.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  dmLeads.qryContractorStatusDetail.Close;
  dmLeads.tblStatusDetail.Close;
  AppLog.Msg:= 'Now Destroying dxComponentPrinter1...';
  FreeAndNil(dxComponentPrinter1);
  AppLog.Msg:= 'dxComponentPrinter1 Destroyed.';
end;

procedure TfrmLeads.tvArchitectsCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID, iContractorID : Integer;
  sFolderName, sContractor : String;
  frmProposedTransfer: TfrmProposedTransfer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if ACellViewInfo.Item.Name = 'tvArchitectsBusinessFolderLink' then
  begin
    iRecordID := tvArchitects.Controller.SelectedRecords[0].RecordIndex;
    sFolderName := VarToStr(tvArchitects.DataController.GetValue(iRecordID, tvArchitectsBusinessFolderLink.Index));
    if (Length(sFolderName) > 0) and (DirectoryExists(sFolderName)) then
    begin
      ShellExecute(Application.Handle, 'open', 'explorer.exe',
          PChar('/open,"' + sFolderName+'"'), nil, SW_NORMAL);
    end;
  end
  else
  if (ACellViewInfo.Item.Name = 'tvArchitectsProposedSalesRep') or
      (ACellViewInfo.Item.Name = 'tvArchitectsComment') then
  begin
    iRecordID:= tvArchitects.Controller.SelectedRecords[0].RecordIndex;
    iContractorID := tvArchitects.DataController.GetValue(iRecordID, tvArchitectsID.Index);
    frmProposedTransfer := TfrmProposedTransfer.Create(Self);
    try
      frmProposedTransfer.ContractorID := iContractorID;
      frmProposedTransfer.UserID := gasBinder.UserID;
      frmProposedTransfer.ShowModal;
    finally
      frmProposedTransfer.Release;
//      btnRefresh.Click;
    end;
  end
  else
  begin
    if tvArchitects.Controller.SelectedRecordCount < 1 then exit;

    iRecordID:= tvArchitects.Controller.SelectedRecords[0].RecordIndex;
    SelectedContractor:= tvArchitects.DataController.GetValue(iRecordID, tvArchitectsName.Index);
    iContractorID := tvArchitects.DataController.GetValue(iRecordID, tvArchitectsID.Index);
    sContractor := tvArchitects.DataController.GetValue(iRecordID, tvArchitectsName.Index);
    try
      if frmLeadsDataEntry = nil then
        Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

      frmLeadsDataEntry.SelectedContractor := self.SelectedContractor;
      frmLeadsDataEntry.iContractorID := iContractorID;
      frmLeadsDataEntry.sContractor := sContractor;
      frmLeadsDataEntry.ProductLine := 'Cabinets';
      frmLeadsDataEntry.AsBusiness := 'Architect';
      frmLeadsDataEntry.ShowModal;
    finally
      FreeAndNil(frmLeadsDataEntry);
      cxTabControl1Change(self);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.tvArchitectsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmLeads.tvArchitectsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(grdLeads.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdLeads.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdLeads.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdLeads.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdLeads.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdLeads.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdLeads.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdLeads.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdLeads.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    T := EndDateOfQuarter(V1, True);
    V := EndDateOfQuarter(V2, True);

    if T = V then
      Compare := 0
    else
    if T < V then
      Compare := -1
    else
    if T > V then
      Compare := 1;
  end
  //group by year
  else
  if (TcxGridDBTableView(grdLeads.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdLeads.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdLeads.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end

  // default compare
  else
  if VarType(V1) = varNull then
  begin
    if VarType(V2) = varNull then
      Compare := 0
    else
      Compare := -1
  end
  else
    if VarType(V2) = varNull then
      Compare := 1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmLeads.tvArchitectsDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  procedure CalcFooterSummary;
  var
    VLostBid, VShipped, VReWork, VDEhours, VComputerCost, VCabinetCost, VFinalSales, AResult: Variant;
    ColMargin, ColSalesRatio, ColSalesRework, ColRevPerDEhours, ColLast3YrsFinalSales: TcxGridColumn;
    ColLostBidAmount3Yrs, ColShippedAmount3Yrs, ColReworkAmount3Yrs, ColJobDEHours, ColComputerCost, ColCabinetCost: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    // year to date view
    if lvLeads.GridView = tvArchitects then
    begin
      ColMargin := tvArchitectsMargin;
      ColSalesRatio := tvArchitectsSalesRatio;
      ColSalesRework := tvArchitectsSalesRework;
      ColRevPerDEhours := tvArchitectsRevPerDEhours;
      ColLast3YrsFinalSales := tvArchitectsLast3yrsFinalizedSales;

      ColLostBidAmount3Yrs := tvArchitectsTotalLostBidAmount3Yrs;
      ColShippedAmount3Yrs := tvArchitectsTotalShippedAmount3Yrs;
      ColReworkAmount3Yrs := tvArchitectsTotalReworkAmount3Yrs;
      ColJobDEHours := tvArchitectsTotalJobDEHours;
      ColCabinetCost := tvArchitectsCabinetCost;
      ColComputerCost := tvArchitectsComputerCost;
    end;

    ASummary := lvLeads.GridView.DataController.Summary;

    VLostBid := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColLostBidAmount3Yrs)];
    VShipped := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColShippedAmount3Yrs)];
    VReWork  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColReworkAmount3Yrs)];
    VDEhours := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColJobDEHours)];
    VCabinetCost := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabinetCost)];
    VComputerCost := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColComputerCost)];
    VFinalSales := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColLast3YrsFinalSales)];

    //margin
    if not(VarIsNull(VCabinetCost))and not(VarIsNull(VComputerCost)) then
    begin
      AResult := 0;
      if (VComputerCost > 0) then AResult := (VCabinetCost / VComputerCost);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColMargin)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColMargin)] := strToFloat('0.00');

    //Sales Ratio
    if not(VarIsNull(VFinalSales)) and not(VarIsNull(VLostBid)) then
    begin
      AResult := 0;
      if ((VFinalSales + VLostBid) > 0) then AResult := ((VFinalSales / (VFinalSales + VLostBid)) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSalesRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSalesRatio)] := strToFloat('0.00');

    //Rework Ratio
    if not(VarIsNull(VShipped)) and not(VarIsnull(VReWork))then
    begin
      AResult := 0;
      if (VShipped > 0) then AResult := (VReWork / VShipped) * 100.00;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSalesRework)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSalesRework)] := strToFloat('0.00');

    //Rev Per DE Hrs
    if not(VarIsNull(VFinalSales)) and not(VarIsNull(VDEhours)) then
    begin
      AResult := 0;
      if (VDEhours > 0) then AResult := (VFinalSales / VDEhours);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColRevPerDEhours)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColRevPerDEhours)] := strToFloat('0.00');

  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvLeads.GridView = tvArchitects then Result := tvArchitects.DataController.Groups;
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      VLostBid, VShipped, VReWork, VDEhours, VComputerCost, VCabinetCost, VFinalSales, AResult: Variant;
      ColMargin, ColSalesRatio, ColSalesRework, ColRevPerDEhours, ColLast3YrsFinalSales: TcxGridColumn;
      ColLostBidAmount3Yrs, ColShippedAmount3Yrs, ColReworkAmount3Yrs, ColJobDEHours, ColComputerCost, ColCabinetCost: TcxGridColumn;
      ASummaryItems: TcxDataSummaryItems;
    begin
      // year to date view
      if lvleads.GridView = tvArchitects then
      begin
        ColMargin := tvArchitectsMargin;
        ColSalesRatio := tvArchitectsSalesRatio;
        ColSalesRework := tvArchitectsSalesRework;
        ColRevPerDEhours := tvArchitectsRevPerDEhours;
        ColLast3YrsFinalSales := tvArchitectsLast3yrsFinalizedSales;

        ColLostBidAmount3Yrs := tvArchitectsTotalLostBidAmount3Yrs;
        ColShippedAmount3Yrs := tvArchitectsTotalShippedAmount3Yrs;
        ColReworkAmount3Yrs := tvArchitectsTotalReworkAmount3Yrs;
        ColJobDEHours := tvArchitectsTotalJobDEHours;
        ColCabinetCost := tvArchitectsCabinetCost;
        ColComputerCost := tvArchitectsComputerCost;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      VLostBid := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColLostBidAmount3Yrs)];
      VShipped := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColShippedAmount3Yrs)];
      VReWork  := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColReworkAmount3Yrs)];
      VDEhours := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColJobDEHours)];
      VCabinetCost := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColCabinetCost)];
      VComputerCost := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColComputerCost)];
      VFinalSales := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColLast3YrsFinalSales)];
      AResult := 0;

      //margin
      if not(VarIsNull(VCabinetCost)) and not(VarIsNull(VComputerCost))then
      begin
        AResult := 0;
        if (VComputerCost > 0) then AResult := (VCabinetCost / VComputerCost);
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColMargin)] := AResult;
      end;

      //Sales Ratio
      if not(VarIsNull(VShipped)) and not(VarIsNull(VLostBid)) and not(VarIsNull(VFinalSales)) then
      begin
        AResult := 0;
        if ((VFinalSales + VLostBid) > 0) then AResult := ((VFinalSales / (VFinalSales + VLostBid)) * 100);
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColSalesRatio)] := AResult;
      end;

      //Rework Ratio
      if not(VarIsNull(VShipped)) and not(VarIsNull(VReWork)) then
      begin
        AResult := 0;
        if (VShipped > 0) then AResult := (VReWork / VShipped) * 100.00;
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColSalesRework)] := AResult;
      end;

      //Rev Per DE Hrs
      if not(VarIsNull(VDEhours)) and not(VarIsNull(VFinalSales)) then
      begin
        AResult := 0;
        if (VDEhours > 0) then AResult := (VFinalSales / VDEhours);
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColRevPerDEhours)] := AResult;
      end;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmLeads.tvArchitectsDblClick(Sender: TObject);
var
  RecordID, iContractorID: Integer;
  sContractor : string;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if tvArchitects.Controller.SelectedRecordCount < 1 then exit;

  RecordID:= tvArchitects.Controller.SelectedRecords[0].RecordIndex;
  SelectedContractor:= tvArchitects.DataController.GetValue(RecordID, tvArchitectsName.Index);
  iContractorID := tvArchitects.DataController.GetValue(RecordID, tvArchitectsID.Index);
  sContractor := tvArchitects.DataController.GetValue(RecordID, tvArchitectsName.Index);
  try
    if frmLeadsDataEntry = nil then
      Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

    frmLeadsDataEntry.SelectedContractor := self.SelectedContractor;
    frmLeadsDataEntry.iContractorID := iContractorID;
    frmLeadsDataEntry.sContractor := sContractor;
    frmLeadsDataEntry.ProductLine := 'Cabinets';
    frmLeadsDataEntry.AsBusiness := 'Architect';
    frmLeadsDataEntry.ShowModal;
  finally
    FreeAndNil(frmLeadsDataEntry);
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.tvArchitectsMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight) then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end
    end
    else
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      popFollowUps.Popup(APoint.X,Apoint.Y)
    end
  end;
end;

procedure TfrmLeads.tvBidLogCabLeadWeeksStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  sExpWks, sLeadWks: String;
  fExpWks, fLeadWks, fWksDiff: real;
begin
  inherited;
  sExpWks := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('LeadWeeks');
  sLeadWks := VarToStr(ARecord.Values[Column.Index]);

  if Length(sExpWks) = 0 then exit;

  fExpWks := StrToFloatDef(sExpWks,0);
  fLeadWks := StrToFloatDef(sLeadWks,0);

  fWksDiff := (fExpWks - fLeadWks);

  if (fWksDiff < 0) then AStyle := dmLeads.styRed
  else
  if (fWksDiff >= 0) and (fWksDiff < 1) then AStyle := dmLeads.styOrange
  else
  if (fWksDiff >= 1) and (fWksDiff < 2) then AStyle := dmLeads.styYellow;
end;

procedure TfrmLeads.tvBidLogCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AHitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  iRecordID, iLeadNumber: integer;
  frmProductLines: TfrmProductLines;
  sTempJobID, sTempJobNum: String;
begin
  inherited;

  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
  Screen.Cursor := crSQLWait;

  if AHitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(AHitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;
      sTempJobID := VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogID.Index));
      sTempJobNum := VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogJobNum.Index));
      if Length(sTempJobNum) > 0 then
      begin
        try
          frmProductLines := TfrmProductLines.Create(Self);
          frmProductLines.JobID := StrToIntDef(sTempJobID,0);
          frmProductLines.UserID := gasBinder.UserID;
          frmProductLines.ShowCabinets := True;
          frmProductLines.ShowAppliance := False;
          frmProductLines.ShowCounterTop := False;
          frmProductLines.ShowFloor := False;
          frmProductLines.ShowDesign := False;
          frmProductLines.ShowWindow := False;
          frmProductLines.ShowModal;
        finally
          frmProductLines.Release;
          btnRefreshGrid.Click;
        end;
      end
      else
      begin
        if frmNJLDataEntry = nil then Application.CreateForm(TfrmNJLDataEntry, frmNJLDataEntry);
        iLeadNumber     := tvBidLog.DataController.GetValue(iRecordID, tvBidLogID.Index);
        sReady          := VarNullToString(tvBidLog.DataController.GetValue(iRecordID, tvBidLogSite_Ready_Date.Index));
        sStart          := VarNullToString(tvBidLog.DataController.GetValue(iRecordID, tvBidLogMfg_Start.Index));
        sDelivery       := VarNullToString(tvBidLog.DataController.GetValue(iRecordID, tvBidLogCommitted_Delivery_Date.Index));
        sInstall        := VarNullToString(tvBidLog.DataController.GetValue(iRecordID, tvBidLogPlanned_Install_Date.Index));
        frmNJLDataEntry.ShowForm(iLeadNumber);
        FreeAndNil(frmNJLDataEntry);
        btnRefreshGrid.Click;
        tvBidLog.DataController.Search.Locate(tvBidLogID.Index, IntToStr(iRecordID));
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.tvBidLogChangelogActionNeededStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
   cellValue := VarToStr(ARecord.Values[Aitem.Index]);

  if (ContainsText(cellValue, 'Request')) or
      (ContainsText(cellValue, 'Send')) then aStyle := dmLeads.styRed
  else
    if (ContainsText(cellValue, 'Finalized')) then aStyle := dmLeads.styGreen
  else
    aStyle := dmLeads.styGrey;
end;

procedure TfrmLeads.tvBidLogCounterTopActionNeededStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
   cellValue := VarToStr(ARecord.Values[Aitem.Index]);

  if (ContainsText(cellValue, 'Request')) or
      (ContainsText(cellValue, 'Send')) then aStyle := dmLeads.styRed
  else
    if (ContainsText(cellValue, 'Finalized')) then aStyle := dmLeads.styGreen
  else
    aStyle := dmLeads.styGrey;
end;

procedure TfrmLeads.tvBidLogCustomerJobStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  aStyle := dmLeads.styRed;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Not Awarded') then aStyle := dmLeads.styRed
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := dmLeads.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := dmLeads.styYellow;
end;

procedure TfrmLeads.tvBidLogDatePermitIssuedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if Length(VarToStr(ARecord.Values[Aitem.Index])) <> 0 then AStyle := dmLeads.styGreen;
end;

procedure TfrmLeads.tvBidLogEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (AItem = tvBidLogJobFolderLink) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmLeads.tvBidLogJobSiteClosedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'TRUE') then aStyle := dmLeads.styClosed;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'FALSE') then aStyle := dmLeads.styOpen;
end;

procedure TfrmLeads.tvBidLogLinkedCountStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (Length(VarToStr(ARecord.Values[AItem.Index])) > 0) then aStyle := dmLeads.styRed;
end;

procedure TfrmLeads.tvBidLogMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight) then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end
    end
    else
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      popBidLogPopup.Popup(APoint.X,Apoint.Y)
    end
  end;
end;

procedure TfrmLeads.tvBidLogSales_InitialStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ContractrRep: String;
  JobRep: String;
begin
  inherited;
  JobRep := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('PCTContractorRep');
  ContractrRep := VarToStr(ARecord.Values[Column.Index]);

  if (ContractrRep <> JobRep) then aStyle := dmLeads.styRed;
end;

procedure TfrmLeads.tvBidLogTileActionNeededStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
   cellValue := VarToStr(ARecord.Values[Aitem.Index]);

  if (ContainsText(cellValue, 'Request')) or
      (ContainsText(cellValue, 'Send')) then aStyle := dmLeads.styRed
    else
      if (ContainsText(cellValue, 'Finalized')) then aStyle := dmLeads.styGreen
    else
      aStyle := dmLeads.styGrey;
end;

procedure TfrmLeads.tmrUpdateDataTimer(Sender: TObject);
begin
  inherited;
  if cxTabControl1.TabIndex <> 5 then exit;
  GetDoorOrderDate;
  GetTodaysCommittedDelvDate;
end;

procedure TfrmLeads.tvAppDeliveryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLeads.tvAppDeliveryDblClick(Sender: TObject);
var
  iRecordID : integer;
  sTempJobID, sTempJobNum: String;
  frmProductLines : TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  iRecordID := tvAppDelivery.Controller.SelectedRecords[0].RecordIndex;
  sTempJobID := VarToStr(tvAppDelivery.DataController.GetValue(iRecordID, tvAppDeliveryID.Index));
  sTempJobNum := VarToStr(tvAppDelivery.DataController.GetValue(iRecordID, tvAppDeliveryJobNum.Index));
  if Length(sTempJobNum) > 0 then
  begin
    try
      frmProductLines := TfrmProductLines.Create(Self);
      frmProductLines.JobID := StrToIntDef(sTempJobID,0);
      frmProductLines.UserID := gasBinder.UserID;
      frmProductLines.ShowCabinets := True;
      frmProductLines.ShowAppliance := False;
      frmProductLines.ShowCounterTop := False;
      frmProductLines.ShowFloor := False;
      frmProductLines.ShowWindow := False;
      frmProductLines.ShowDesign := False;
      frmProductLines.ShowModal;
    finally
      frmProductLines.Release;
      cxTabControl1Change(self);
     end;
  end;
  tvAppDelivery.DataController.Search.Locate(tvAppDeliveryID.Index, IntToStr(iRecordID));
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.tvAppDeliveryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if AItem = tvCabDeliveryGreenFolderLink then AAllow := True else AAllow := False;
end;

procedure TfrmLeads.tvAppDeliverynextfollowupdateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] < Date then AStyle := dmLeads.styRed;
  if ARecord.Values[AItem.Index] = Date then AStyle := dmLeads.styGreen;
end;

procedure TfrmLeads.tvCompetitorsDblClick(Sender: TObject);
var
  sCompetitorsID: String;
  iRecord : integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if cxTabControl1.Tabs[cxTabControl1.TabIndex].Caption = 'Competitors' then
  begin
    iRecord:= tvCompetitors.Controller.SelectedRecords[0].RecordIndex;
    sCompetitorsID:= tvCompetitors.DataController.GetValue(iRecord, tvCompetitorsID.Index);
    try
      if frmCompetitorDataEntry = nil then
        Application.CreateForm(TfrmCompetitorDataEntry, frmCompetitorDataEntry);

      frmCompetitorDataEntry.LoadForm(StrToIntDef(sCompetitorsID,0));
      frmCompetitorDataEntry.ShowModal;
    finally
      tvCompetitors.DataController.RefreshExternalData;
    	// free resources
      FreeAndNil(frmCompetitorDataEntry);
    end  // try/finally
  end;
  Screen.Cursor := crDefault;  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.tvCompetitorsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if (AItem = tvCompetitorsWebSiteURL) OR (AItem = tvCompetitorsLinkToBids) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmLeads.mitmViewCompetitorGridClick(Sender: TObject);
var
  I: Integer;
begin
  inherited;
  for I := 0 to cxTabControl1.Tabs.Count - 1 do
  begin
    if cxTabControl1.Tabs[I].Caption = 'Competitors' then
    begin
      if cxTabControl1.Tabs[I].Visible then
      begin
        cxTabControl1.TabIndex:= I;
        exit;
      end;
    end;
  end;
  MessageDlg('Tab not found, please report this to IT', mtError, [mbOK],0);
end;

procedure TfrmLeads.NewCustomerReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmNewCustomerReport.exe');
end;

procedure TfrmLeads.NewLeadreport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmNewLeadReport.exe');
end;

procedure TfrmLeads.NoBidReasons1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmNoBidReasons.exe');
end;

procedure TfrmLeads.tvCompetitorsKeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then tvCompetitorsDblClick(self);
end;

procedure TfrmLeads.tvCompetitorsLinkToBidsGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFileDir(AText);
end;

procedure TfrmLeads.grdLeadsDBTableViewTradePartnersKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_F5 then btnRefreshGrid.Click;
end;

function TfrmLeads.GetUsersSalesInitials: String;
begin
  Result := '';
  with dmLeads.qryExtraQry do
  begin
    sql.Clear;
    sql.Add('Select SalesRep from SalesReps where UserID = '''+gasBinder.UserID+'''');
    Open;
    Result := FieldByName('SalesRep').AsString;
    Close;
  end;
end;

procedure TfrmLeads.GetWOList(const aJobNum: integer);
var
  frmJobWOList: TfrmJobWOList;
begin
  Screen.Cursor := crSQLWait;
  frmJobWOList := TfrmJobWOList.Create(Self);
  try
    frmJobWOList.JobNum := aJobNum;
    frmJobWOList.WorkOrderPrinter := Self.FWorkOrderPrinter;
    frmJobWOList.BarCodePrinter := Self.FBarCodePrinter;
    frmJobWOList.FromProdSchedule := False;
    frmJobWOList.FromCustomSales := True;
    frmJobWOList.ShowModal;
  finally
    frmJobWOList.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmLeads.GreenFolderComplete1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmGFCReport.exe');
end;

procedure TfrmLeads.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLeads.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmLeads.GroupThisColumnByDay1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLeads.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmLeads.GroupThisColumnByMonth1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLeads.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmLeads.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLeads.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmLeads.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLeads.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

// display green folder linked document
procedure TfrmLeads.gvBidLogGreenFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFileName(AText);
end;

procedure TfrmLeads.tvCabDeliveryDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sTempJobID: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  iRecordID := tvCabDelivery.Controller.SelectedRecords[0].RecordIndex;
  sTempJobID := tvCabDelivery.DataController.GetValue(iRecordID, tvCabDeliveryID.Index);

  try
    if frmSalesDEF = nil then Application.CreateForm(TfrmSalesDEF, frmSalesDEF);

    frmSalesDEF.sJobID := sTempJobID;
    frmSalesDEF.sCaller := 'DELLOG';
    frmSalesDEF.ShowModal;
  finally
    FreeAndNil(frmSalesDEF);
  end;

  btnRefreshGrid.Click;
  tvCabDelivery.DataController.Search.Locate(tvCabDeliveryID.Index, IntToStr(iRecordID));
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.tvCabDeliveryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if AItem = tvCabDeliveryGreenFolderLink then AAllow := True else AAllow := False;
end;

procedure TfrmLeads.tvCabDeliverySite_Ready_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sReadyDT, sComDD : String;
  dReadyDT, dComDD : TDateTime;
begin
  inherited;

  sJobID   := VarNullToString(ARecord.Values[tvCabDeliveryID.Index]);
  sReadyDT := VarNullToString(ARecord.Values[tvCabDeliverySite_Ready_Date.Index]);
  sComDD   := VarNullToString(ARecord.Values[tvCabDeliveryCommitted_Delivery_Date.Index]);

  if ((sReadyDT <> '') AND (sComDD <> '')) then
  begin
    dReadyDT := StrToDate(sReadyDT);
    dComDD   := StrToDate(sComDD);
    if dReadyDT > dComDD then AStyle := dmLeads.styRed;
  end;
end;

procedure TfrmLeads.tvDesignersCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID, iContractorID : Integer;
  sFolderName, sContractor : String;
begin
  inherited;
  if tvDesigners.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  if ACellViewInfo.Item.Name = 'tvTradesBusinessFolderLink' then
  begin
    iRecordID := tvDesigners.Controller.SelectedRecords[0].RecordIndex;
    sFolderName := VarToStr(tvDesigners.DataController.GetValue(iRecordID, tvDesignersBusinessFolderLink.Index));
    if (Length(sFolderName) > 0) and (DirectoryExists(sFolderName)) then
    begin
      ShellExecute(Application.Handle, 'open', 'explorer.exe',
          PChar('/open,"' + sFolderName+'"'), nil, SW_NORMAL);
    end;
  end
  else
  begin
    iRecordID:= tvDesigners.Controller.SelectedRecords[0].RecordIndex;
    SelectedContractor:= tvDesigners.DataController.GetValue(iRecordID, tvDesignersName.Index);
    iContractorID := tvDesigners.DataController.GetValue(iRecordID, tvDesignersID.Index);
    sContractor := tvDesigners.DataController.GetValue(iRecordID, tvDesignersName.Index);
    try
      if frmLeadsDataEntry = nil then
        Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

      frmLeadsDataEntry.SelectedContractor := self.SelectedContractor;
      frmLeadsDataEntry.iContractorID := iContractorID;
      frmLeadsDataEntry.sContractor := sContractor;
      frmLeadsDataEntry.ProductLine := 'Cabinets';
      frmLeadsDataEntry.AsBusiness := 'Designer';
      frmLeadsDataEntry.ShowModal;
    finally
      FreeAndNil(frmLeadsDataEntry);
      cxTabControl1Change(self);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.tvDesignersDblClick(Sender: TObject);
var
  RecordID, iContractorID: Integer;
  sContractor : string;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      if tvDesigners.Controller.SelectedRecordCount < 1 then exit;

      RecordID:= tvDesigners.Controller.SelectedRecords[0].RecordIndex;
      SelectedContractor:= tvDesigners.DataController.GetValue(RecordID, tvDesignersName.Index);
      iContractorID := tvDesigners.DataController.GetValue(RecordID, tvDesignersID.Index);
      sContractor := tvDesigners.DataController.GetValue(RecordID, tvDesignersName.Index);
      try
        if frmLeadsDataEntry = nil then
          Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

        frmLeadsDataEntry.SelectedContractor := self.SelectedContractor;
        frmLeadsDataEntry.iContractorID := iContractorID;
        frmLeadsDataEntry.sContractor := sContractor;
        frmLeadsDataEntry.ProductLine := 'Cabinets';
        frmLeadsDataEntry.AsBusiness := 'Designer';
        frmLeadsDataEntry.ShowModal;
      finally
        FreeAndNil(frmLeadsDataEntry);
      end;
    end;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.tvMiscChargesDblClick(Sender: TObject);
var
  iRecordID : Integer;
//  frmWorkOrderDEF: TfrmWorkOrderDEF;
  frmWOBillingDEF: TfrmWOBillingDEF;
  sWONum, sWOID, sJobID: String;
begin
  Screen.Cursor:= crSQLWait;
  if tvMiscCharges.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvMiscCharges.Controller.SelectedRecords[0].RecordIndex;
  iRecordID := tvMiscCharges.Controller.SelectedRecords[0].RecordIndex;
  sWONum := VarToStr(tvMiscCharges.DataController.GetValue(iRecordID, tvMiscChargeswonum.Index));
  sWOID := VarToStr(tvMiscCharges.DataController.GetValue(iRecordID, tvMiscChargesID.Index));
  sJobID := VarToStr(tvMiscCharges.DataController.GetValue(iRecordID, tvMiscChargeswoJobID.Index));

  frmWOBillingDEF := TfrmWOBillingDEF.Create(Self);
  try
    frmWOBillingDEF.WONum := StrToIntDef(sWONum,0);
    frmWOBillingDEF.UserID := gasBinder.UserID;
    frmWOBillingDEF.FromProdSchedule := True;
    frmWOBillingDEF.FromCustomSales := False;
    frmWOBillingDEF.ShowModal;
  finally
    frmWOBillingDEF.Release;
    btnRefreshGrid.Click;
    Screen.Cursor:= crDefault;
  end;
end;

procedure TfrmLeads.tvMiscChargesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvMiscChargeswoLinktoMiscCharges) or
      (AItem = tvMiscChargeswoLinkToApproval) or
       (AItem = tvMiscChargespd_LinkToBuilderPO) then
    AAllow := True;
end;

procedure TfrmLeads.tvMiscChargesMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight) then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end
    end;
  end;
end;

procedure TfrmLeads.tvTradesCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  sFolderName : String;
begin
  inherited;
  if ACellViewInfo.Item.Name <> 'tvTradesBusinessFolderLink' then exit;

  iRecordID := tvTrades.Controller.SelectedRecords[0].RecordIndex;
  sFolderName := VarToStr(tvTrades.DataController.GetValue(iRecordID, tvTradesBusinessFolderLink.Index));
  if (Length(sFolderName) > 0) and (DirectoryExists(sFolderName)) then
  begin
    ShellExecute(Application.Handle, 'open', 'explorer.exe',
        PChar('/open,"' + sFolderName+'"'), nil, SW_NORMAL);
  end;
end;

procedure TfrmLeads.tvTradesDblClick(Sender: TObject);
var
  RecordID, iContractorID: Integer;
  sContractor : string;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if tvTrades.Controller.SelectedRecordCount < 1 then exit;

  RecordID:= tvTrades.Controller.SelectedRecords[0].RecordIndex;
  SelectedContractor:= tvTrades.DataController.GetValue(RecordID, tvTradesName.Index);
  iContractorID := tvTrades.DataController.GetValue(RecordID, tvTradesID.Index);
  sContractor := tvTrades.DataController.GetValue(RecordID, tvTradesName.Index);
  try
    if frmLeadsDataEntry = nil then
      Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

    frmLeadsDataEntry.SelectedContractor := self.SelectedContractor;
    frmLeadsDataEntry.iContractorID := iContractorID;
    frmLeadsDataEntry.sContractor := sContractor;
    frmLeadsDataEntry.ProductLine := 'Cabinets';
    frmLeadsDataEntry.AsBusiness := 'Contractor';
    frmLeadsDataEntry.ShowModal;
  finally
    FreeAndNil(frmLeadsDataEntry);
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.UpdateNewJobFolder(const aDirectory: string);
var
  LList: TStringDynArray;
  I: Integer;
  LSearchOption: TSearchOption;
begin
  LSearchOption := TSearchOption.soAllDirectories;
  LList := TDirectory.GetDirectories(aDirectory, '1 Cabinets', LSearchOption);
  for I := 0 to Length(LList) - 1 do
  begin
    cmdInsert.Parameters.ParamByName('JobNum').Value := GetJobNum(LList[i]);
    cmdInsert.Parameters.ParamByName('FolderPath').Value := LList[i];
    cmdInsert.Execute;
  end;
end;

procedure TfrmLeads.tvOldBidLogRecordTypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] = 'Cabinets' then AStyle := dmLeads.styCabinet;
  if ARecord.Values[AItem.Index] = 'Appliances' then AStyle := dmLeads.styAppliance;
end;

procedure TfrmLeads.tvSoldLogCustomer_Expected_DeliveryStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  LeadDif: TcxCustomGridTableItem;
begin
  inherited;
  LeadDif := (Sender as TcxGridDBTableView).GetColumnByFieldName('LeadDif');
  if (LeadDif <> nil) then
  begin
    if (StrToIntDef(VarToStr(ARecord.Values[LeadDif.Index]),99) < 0) then aStyle := dmLeads.styRed
    else
    if (StrToIntDef(VarToStr(ARecord.Values[LeadDif.Index]),99) < 7) then aStyle := dmLeads.styOrange
    else
    if (StrToIntDef(VarToStr(ARecord.Values[LeadDif.Index]),99) < 14) then aStyle := dmLeads.styYellow;
  end;
end;

// SALES FORECAST custom compare
procedure TfrmLeads.tvSoldLogDblClick(Sender: TObject);
var
  Site: TcxGridSite;
  p: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  iRecordID: integer;
  frmProductLines: TfrmProductLines;
begin
  inherited;

  Site := Sender as TcxGridSite;
  p := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(p);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvSoldLog.Controller.SelectedRecords[0].RecordIndex;
      sJobID := VarToStr(tvSoldLog.DataController.GetValue(iRecordID, tvSoldLogctJobID.Index));
      try
        frmProductLines := TfrmProductLines.Create(Self);
        frmProductLines.JobID := StrToIntDef(sJobID,0);
        frmProductLines.UserID := gasBinder.UserID;
        frmProductLines.ShowCabinets := True;
        frmProductLines.ShowAppliance := False;
        frmProductLines.ShowCounterTop := False;
        frmProductLines.ShowFloor := False;
        frmProductLines.ShowWindow := False;
        frmProductLines.ShowDesign := False;
        frmProductLines.ShowModal;
      finally
        frmProductLines.Release;
        btnRefreshGrid.Click;
      end;
    end;
  end;
end;

procedure TfrmLeads.tvSoldLogEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if AItem <> tvSoldLogJobFolderLink then AAllow := False;
  if AItem = tvSoldLogJobFolderLink then AAllow := True;
end;


// show maintenance form on ENTER key
procedure TfrmLeads.tvSoldLogTarget_Finalized_DTStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sDelivery, sFinal, sFinal2, sSold : String;
  dDelivery, dFinal, dFinal2 : TDateTime;
begin
  inherited;
  sDelivery := VarNullToString(ARecord.Values[tvSoldLogCustomer_Expected_Delivery.Index]);
  sFinal    := VarNullToString(ARecord.Values[tvSoldLogTarget_Finalized_DT.Index]);
  sSold     := VarNullToString(ARecord.Values[tvSoldLogFinalized_Sales.Index]);
  if sSold <> '' then exit;

  if sFinal <> '' then
  begin

  //FIND DATES
    with dmLeads.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP (25) CalendarDays FROM Calendar WHERE (CalendarDays < '''+sDelivery+''') AND (OfficeWorkdays LIKE ''Workday'') ORDER BY CalendarDays DESC ');
      Open;
      Last;
      sFinal2 := FieldValues['CalendarDays'];
    end;

    dDelivery := StrToDate(sDelivery);
    dFinal    := StrToDate(sFinal);
    dFinal2   := StrToDate(sFinal2);
    if dFinal < dFinal2  then AStyle := dmLeads.styRed;
    if dDelivery < dFinal  then AStyle := dmLeads.styRed;
    if sFinal <> sFinal2 then AStyle := dmLeads.cxRedFont;
  end;
end;

procedure TfrmLeads.tvSoldLogTarget_Sales_DTStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sDelivery, sFinal, sFinal2, sSold : String;
  dDelivery, dFinal, dFinal2 : TDateTime;
begin
  inherited;
  sDelivery := VarNullToString(ARecord.Values[tvSoldLogCustomer_Expected_Delivery.Index]);
  sFinal    := VarNullToString(ARecord.Values[tvSoldLogTarget_Sales_DT.Index]);
  sSold     := VarNullToString(ARecord.Values[tvSoldLogApproved_Sales.Index]);
  if sSold <> '' then exit;
  if sFinal <> '' then
  begin
  //FIND DATES
    with dmLeads.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP (35) CalendarDays FROM Calendar WHERE (CalendarDays < '''+sDelivery+''') AND (OfficeWorkdays LIKE ''Workday'') ORDER BY CalendarDays DESC ');
      Open;
      Last;
      sFinal2 := FieldValues['CalendarDays'];
    end;

    dDelivery := StrToDate(sDelivery);
    dFinal    := StrToDate(sFinal);
    dFinal2   := StrToDate(sFinal2);
    if dFinal < dFinal2  then AStyle := dmLeads.styRed;
    if dDelivery < dFinal  then AStyle := dmLeads.styRed;
    if sFinal <> sFinal2 then AStyle := dmLeads.cxRedFont;
  end;
end;

procedure TfrmLeads.InstallScorecard1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourglass;
  if frmShippedReport = nil then Application.CreateForm(TfrmShippedReport, frmShippedReport);
  frmShippedReport.sCaller := 'INSTALLSCORECARD';
  frmShippedReport.Show;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.JobFollowUpHistory1Click(Sender: TObject);
var
  frmJobFollowUpHistory:TfrmJobFollowUpHistory;
  iRecordID : integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  iRecordID := tvBidLog.Controller.SelectedRecords[0].RecordIndex;

  frmJobFollowUpHistory := TfrmJobFollowUpHistory.Create(Self);
  try
    frmJobFollowUpHistory.JobID :=
      StrToIntDef(VarToStr(tvBidLog.DataController.GetValue(iRecordID, tvBidLogID.Index)),0);
    frmJobFollowUpHistory.UserID := gasBinder.UserID;
    frmJobFollowUpHistory.ShowModal;
  finally
    frmJobFollowUpHistory.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLeads.JobSalesRepChangelogReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmJobSalesRepChangelogReport.exe');
end;

procedure TfrmLeads.JobStatus1Click(Sender: TObject);
var
  frmJobStatus: TfrmJobStatus;
begin
  inherited;
  frmJobStatus := TfrmJobStatus.Create(Self);
  try
    frmJobStatus.ShowModal;
  finally
    frmJobStatus.Release;
  end;
end;

procedure TfrmLeads.KPI1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmSalesRepsKPI.exe');
end;

// return the quarter a date is in
function TfrmLeads.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := 0;
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else if (i >= 4) and (i <= 6) then
    iQtr := 2
  else if (i >= 7) and (i <= 9) then
    iQtr := 3
  else if (i >= 10) and (i <= 12) then
    iQtr := 4;

   sQtr := IntToStr(iQtr);
   i := dxGetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;

procedure TfrmLeads.GetDoorOrderDate;
begin
  qryDoorOrderDate.Close;
  qryDoorOrderDate.Open;
  lbDoorOrderDate.Caption :=
    FormatDateTime('MM/DD/YY',qryDoorOrderDate.FieldByName('CalcOrderDoors').AsDateTime);
  qryDoorOrderDate.Close;
end;

function TfrmLeads.GetJobNum(const aDirname: string): string;
var
  endPos: integer;
  sPath: String;
begin
  Result := '';
  sPath := GetParentDir(aDirname);
  endPos := Pos(' ',sPath);
  Result := Copy(sPath, 1, endPos);
end;

function TfrmLeads.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
end;

function TfrmLeads.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmLeads.LaunchReports(const sFile: string);
begin
  inherited;
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

function TfrmLeads.MiscChargeSearch(const aJobNum: integer): integer;
begin
  Result := -1;
  qryFindWONum.Close;
  qryFindWONum.Parameters.ParamByName('ID').Value := aJobNum;
  qryFindWONum.Parameters.ParamByName('LookFor').Value := 'Job';
  qryFindWONum.Open;
  if qryFindWONum.RecordCount > 0 then
    Result := qryFindWONum.FieldByName('ID').AsInteger;
  qryFindWONum.Close;
end;

end.



