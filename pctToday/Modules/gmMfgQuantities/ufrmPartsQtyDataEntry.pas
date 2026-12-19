unit ufrmPartsQtyDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCurrencyEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxPC, cxDBEdit, cxContainer, cxLabel,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxDBLookupComboBox, cxMemo,
  DBClient, Provider, ADODB, ActnList, PCTCollapseAll, PCTExpandAll, PCTPrint,
  ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxCheckBox, cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls,
  Grids, DBGrids, dxmdaset, Buttons, Math, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, cxDBEditRepository, dxScrollbarAnnotations,
  dxPScxDBEditorLnks, dxPSTextLnk, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon,
  frxClass, frxDBSet, frxExportBaseDialog, frxExportPDF, frCoreClasses,
  dxUIAClasses, cxButtons, cxGridCustomPopupMenu, cxGridPopupMenu;

type
  TfrmPartsQtyDataEntry = class(TForm)
    pnlTop: TPanel;
    pcQty: TcxPageControl;
    tsQuantities: TcxTabSheet;
    tsTasks: TcxTabSheet;
    grdTasks: TcxGrid;
    tvTasks: TcxGridDBTableView;
    lvTasks: TcxGridLevel;
    pnlLeft: TPanel;
    pcConstruction: TcxPageControl;       
    tsFrameless: TcxTabSheet;
    tsFramed: TcxTabSheet;
    tsCloset: TcxTabSheet;
    qryJobData: TADODataSet;
    dsJobData: TDataSource;
    qrySHParts: TADODataSet;
    dsSHParts: TDataSource;
    datSHPartsQty: TADODataSet;
    datSHTasksQty: TADODataSet;
    dspSHTasksQty: TDataSetProvider;
    cdsSHTasksQty: TClientDataSet;
    dsSHPartsQty: TDataSource;
    dsSHTasksQty: TDataSource;
    qrySHTasksQty: TADODataSet;
    dsSHPartsTasksQty: TDataSource;
    qryCIParts: TADODataSet;
    dsCIParts: TDataSource;
    datCIPartsQty: TADODataSet;
    datCITasksQty: TADODataSet;
    dspCITasksQty: TDataSetProvider;
    cdsCITasksQty: TClientDataSet;
    dsCIPartsQty: TDataSource;
    dsCITasksQty: TDataSource;
    qryPartsTasks: TADODataSet;
    dsPartsTasks: TDataSource;
    qryCITasksQty: TADODataSet;
    dsCIPartsTasksQty: TDataSource;
    Splitter1: TSplitter;
    tbPCT: TToolBar;
    ToolButton1: TToolButton;
    btnPrintTasks: TPCTPrint;
    sepPrint: TToolButton;
    PCTExpandAll1: TPCTExpandAll;
    PCTCollapseAll1: TPCTCollapseAll;
    sepBridge: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    datTasks: TADODataSet;
    dsTasks: TDataSource;
    pnlFrameless: TJvCaptionPanel;
    pnlLoggedIn: TPanel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    lblTotalLF_Frameless: TLabel;
    lblNumOfLoosePanels: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    lblTotalCabs: TLabel;
    Label19: TLabel;
    Label4: TLabel;
    Label11: TLabel;
    Label10: TLabel;
    Label2: TLabel;
    Label9: TLabel;
    Label1: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label22: TLabel;
    Label34: TLabel;
    lblWallFillers: TLabel;
    Label28: TLabel;
    Label27: TLabel;
    Label30: TLabel;
    Label29: TLabel;
    lblTotalDoors: TLabel;
    datCTPartsQty: TADODataSet;
    dsCTPartsQty: TDataSource;
    datCTTasksQty: TADODataSet;
    dspCTTasksQty: TDataSetProvider;
    cdsCTTasksQty: TClientDataSet;
    dsCTTasksQty: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    lblFinalDate: TLabel;
    lblFinalAmount: TLabel;
    lblFinalLF: TLabel;
    Label36: TLabel;
    lblJobnum: TcxLabel;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edFinalizedAmount: TcxDBCurrencyEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edFinalizedLF: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edConstructionType: TcxDBTextEdit;
    lblClosedbyMfg: TcxLabel;
    cxLabel2: TcxLabel;
    btnBridge: TToolButton;
    edFinalizedDate: TcxDBTextEdit;
    edMfgStartDate: TcxDBTextEdit;
    edClosedByMfg: TcxDBTextEdit;
    edJobNum: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    pnlFramed: TJvCaptionPanel;
    Label39: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label60: TLabel;
    Label61: TLabel;
    Label62: TLabel;
    Label63: TLabel;
    Label67: TLabel;
    pnlCloset: TJvCaptionPanel;
    lblClosetDoorsDrawersSheets: TcxLabel;
    lblClosetTotalSheet: TcxLabel;
    lblClosetEdgeBandLF: TcxLabel;
    lblClosetSharedPartitions: TcxLabel;
    lblClosetPartitions: TcxLabel;
    lblClosetNumOfCabs: TcxLabel;
    lblClosetShoeShelves: TcxLabel;
    lblClosetTotalCNC: TcxLabel;
    lblClosetDrawerBoxes: TcxLabel;
    lblClosetDovetailDrawerBoxes: TcxLabel;
    lblClosetFixedShelves: TcxLabel;
    lblClosetBackPanels: TcxLabel;
    lblClosetFillers: TcxLabel;
    lblClosetPoles: TcxLabel;
    lblClosetDoorsBuyout: TcxLabel;
    lblClosetDFBuyout: TcxLabel;
    lblClosetTotalDDBuyout: TcxLabel;
    lblShakerDoorsInHouse: TcxLabel;
    lblShakerDFInHouse: TcxLabel;
    lblTotalShakerInHouse: TcxLabel;
    lblAresDoors: TcxLabel;
    lblAresDF: TcxLabel;
    edClosetDoorsDrawerSheet: TcxTextEdit;
    edClosetTotalSheetCALC: TcxTextEdit;
    edClosetEdgeBandLF: TcxTextEdit;
    edClosetPartitions: TcxTextEdit;
    edClosetSharedPartitions: TcxTextEdit;
    edClosetNumofCabs: TcxTextEdit;
    edClosetShoeShelves: TcxTextEdit;
    edClosetTotalCNC_Calc: TcxTextEdit;
    edClosetDrawerBoxes: TcxTextEdit;
    edClosetDovetailDrawers: TcxTextEdit;
    edClosetFixedShelves: TcxTextEdit;
    edClosetBackPanels: TcxTextEdit;
    edClosetFillers: TcxTextEdit;
    edClosetPoles: TcxTextEdit;
    edClosetDoorsBuyOut: TcxTextEdit;
    edClosetDFBuyOut: TcxTextEdit;
    edClosetTotalDDBuyOut_Calc: TcxTextEdit;
    edShakerDoorsInHouse: TcxTextEdit;
    edShakerDFInHouse: TcxTextEdit;
    edTotalShakerInHouse_Calc: TcxTextEdit;
    edClosetAresDF: TcxTextEdit;
    edClosetTotalAres_Calc: TcxTextEdit;
    edClosetAresDoors: TcxTextEdit;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    edLoggedInBy: TcxDBTextEdit;
    edLastUpdatedBy: TcxDBTextEdit;
    edLastUpdatedDate: TcxDBTextEdit;
    edLoggedInDate: TcxDBTextEdit;
    Bevel1: TBevel;
    dspSHParts: TDataSetProvider;
    cdsSHParts: TClientDataSet;
    dspCIParts: TDataSetProvider;
    cdsCIParts: TClientDataSet;
    qryCTParts: TADODataSet;
    dspCTParts: TDataSetProvider;
    cdsCTParts: TClientDataSet;
    datFPartsQty: TADODataSet;
    dspFPartsQty: TDataSetProvider;
    cdsFPartsQty: TClientDataSet;
    dsFPartsQty: TDataSource;
    datFTasksQty: TADODataSet;
    dsFTasksQty: TDataSource;
    cdsJobFinishes: TClientDataSet;
    dsJobFinishes: TDataSource;
    qryJobFinishes: TADODataSet;
    dspJobFinishes: TDataSetProvider;
    tvTasksTotalBaselineMins: TcxGridDBColumn;
    Label54: TLabel;
    memFinishes: TdxMemData;
    dsmemFinishes: TDataSource;
    edTotalEdgeband_Calc: TcxTextEdit;
    edTotalBoxEdgeBand_Calc: TcxTextEdit;
    Label24: TLabel;
    qryFParts: TADODataSet;
    dspFParts: TDataSetProvider;
    cdsFParts: TClientDataSet;
    qryFinishes: TADODataSet;
    dspFinishes: TDataSetProvider;
    cdsFinishes: TClientDataSet;
    dsFinishes: TDataSource;
    cbPreFinished_F: TcxDBCheckBox;
    edTotalLF_Frameless: TcxTextEdit;
    edNumOfLoosePanels_F: TcxTextEdit;
    edNumofCabsYellow_F: TcxTextEdit;
    edNumofCabsGrey_F: TcxTextEdit;
    edNumofCabs_F_Calc: TcxTextEdit;
    edSheetCount2_FCALC: TcxTextEdit;
    edSheetCount_FCALC: TcxTextEdit;
    edSheetCountShelves_F_Calc: TcxTextEdit;
    edNonDovetailDrawers_F: TcxTextEdit;
    edDovetailDrawers_F: TcxTextEdit;
    edDrawerBoxes_F_Calc: TcxTextEdit;
    edShelves_F: TcxTextEdit;
    edFaceFrames_F: TcxTextEdit;
    edEdgeYellow_F_Calc: TcxTextEdit;
    edEdgeGrey_F_Calc: TcxTextEdit;
    edTKPlatforms_F: TcxTextEdit;
    edAppliedSlabs_F: TcxTextEdit;
    edWallFillers_F: TcxTextEdit;
    edDoors_F: TcxTextEdit;
    edDrawerFaces_F: TcxTextEdit;
    edDoorsInHouse_F: TcxTextEdit;
    edDrawerFacesInHouse_F: TcxTextEdit;
    edTotalDoorsFrameless_Calc: TcxTextEdit;
    edTotalJobLF: TcxTextEdit;
    edNumofCabs: TcxTextEdit;
    edSheetCount2CALC: TcxTextEdit;
    edNonDovetailDrawers: TcxTextEdit;
    edDovetailDrawers: TcxTextEdit;
    edDrawerBoxes_Calc: TcxTextEdit;
    cbPreFinished: TcxDBCheckBox;
    edShelves: TcxTextEdit;
    edFaceFrames: TcxTextEdit;
    edDoors: TcxTextEdit;
    edDrawerFaces: TcxTextEdit;
    edDoorsInHouse: TcxTextEdit;
    edDrawerFacesInHouse: TcxTextEdit;
    edInHouseDoorsDrawers_Calc: TcxTextEdit;
    edInHouseDoorsDrawersShelves_Calc: TcxTextEdit;
    cxLabel3: TLabel;
    cxLabel4: TLabel;
    cxLabel5: TLabel;
    dspFTasksQty: TDataSetProvider;
    cdsFTasksQty: TClientDataSet;
    memTasks: TdxMemData;
    ToolButton2: TToolButton;
    pnlRight: TPanel;
    pnlFinishes: TPanel;
    pnlSection2: TJvCaptionPanel;
    grdJobFinishes: TcxGrid;
    tvJobFinishes: TcxGridDBTableView;
    tvJobFinishesJobID: TcxGridDBColumn;
    tvJobFinishesFinishesID: TcxGridDBColumn;
    tvJobFinishesWoodType: TcxGridDBColumn;
    tvJobFinishesFinishType: TcxGridDBColumn;
    tvJobFinishesFinishColor: TcxGridDBColumn;
    tvJobFinishesCustomJobFootage: TcxGridDBColumn;
    tvJobFinishesCabs: TcxGridDBColumn;
    tvJobFinishesCabsYellow: TcxGridDBColumn;
    tvJobFinishesLoosePanels: TcxGridDBColumn;
    tvJobFinishesDoors: TcxGridDBColumn;
    tvJobFinishesDrawerFaces: TcxGridDBColumn;
    tvJobFinishesPullOuts: TcxGridDBColumn;
    tvJobFinishesAppliedSlabs: TcxGridDBColumn;
    tvJobFinishesMoldings: TcxGridDBColumn;
    tvJobFinishesMiscCarts: TcxGridDBColumn;
    lvJobFinishes: TcxGridLevel;
    Splitter2: TSplitter;
    Splitter4: TSplitter;
    qryMTParts: TADODataSet;
    dspMTParts: TDataSetProvider;
    cdsMTParts: TClientDataSet;
    dsMTParts: TDataSource;
    datMTPartsQty: TADODataSet;
    dsMTPartsQty: TDataSource;
    datMTTasksQty: TADODataSet;
    dspMTTasksQty: TDataSetProvider;
    cdsMTTasksQty: TClientDataSet;
    dsMTTasksQty: TDataSource;
    qryMTTasksQty: TADODataSet;
    dsMTPartsTasksQty: TDataSource;
    qryPParts: TADODataSet;
    dspPParts: TDataSetProvider;
    cdsPParts: TClientDataSet;
    dsPParts: TDataSource;
    qryPTasksQty: TADODataSet;
    dsPPartsTasksQty: TDataSource;
    datPPartsQty: TADODataSet;
    dsPPartsQty: TDataSource;
    datPTasksQty: TADODataSet;
    dspPTasksQty: TDataSetProvider;
    cdsPTasksQty: TClientDataSet;
    dsPTasksQty: TDataSource;
    edFinalPostBy: TcxDBTextEdit;
    Label56: TLabel;
    Label57: TLabel;
    edFinalPostDate: TcxDBTextEdit;
    spClearSaveEstimated: TADOStoredProc;
    pnlSection3and4: TPanel;
    Splitter3: TSplitter;
    pnlPanels: TJvCaptionPanel;
    btnPostP: TSpeedButton;
    grdPPartsQty: TcxGrid;
    tvPPartsQty: TcxGridDBTableView;
    tvPPartsQtyPartsQtyID: TcxGridDBColumn;
    tvPPartsQtyJobID: TcxGridDBColumn;
    tvPPartsQtyPartID: TcxGridDBColumn;
    tvPPartsQtyTotalPartQty: TcxGridDBColumn;
    tvPPartsQtyComments: TcxGridDBColumn;
    lvPPartsQty: TcxGridLevel;
    pnlCustom: TJvCaptionPanel;
    btnPostCI: TSpeedButton;
    pnlSections4and5: TPanel;
    Splitter5: TSplitter;
    pnlMiscTaskHours: TJvCaptionPanel;
    btnPostMT: TSpeedButton;
    grdMTPartsQty: TcxGrid;
    tvMTPartsQty: TcxGridDBTableView;
    tvMTPartsQtyPartsQtyID: TcxGridDBColumn;
    tvMTPartsQtyJobID: TcxGridDBColumn;
    tvMTPartsQtyPartID: TcxGridDBColumn;
    tvMTPartsQtyTotalPartQty: TcxGridDBColumn;
    tvMTPartsQtyComments: TcxGridDBColumn;
    lvMTPartsQty: TcxGridLevel;
    pnlSpecialHardware: TJvCaptionPanel;
    btnPostSH: TSpeedButton;
    grdSHPartsQty: TcxGrid;
    tvSHPartsQty: TcxGridDBTableView;
    tvSHPartsQtyPartsQtyID: TcxGridDBColumn;
    tvSHPartsQtyJobID: TcxGridDBColumn;
    tvSHPartsQtyPartID: TcxGridDBColumn;
    tvSHPartsQtyTotalPartQty: TcxGridDBColumn;
    tvSHPartsQtyComments: TcxGridDBColumn;
    lvSHPartsQty: TcxGridLevel;
    qryPPartsValid: TADODataSet;
    dsPPartsValid: TDataSource;
    pnlStage: TPanel;
    stStage: TStaticText;
    tsDesignProject: TcxTabSheet;
    Label3: TLabel;
    edNailing_Frameless: TcxTextEdit;
    Label5: TLabel;
    edSanding_Frameless: TcxTextEdit;
    edNailing_Framed: TcxTextEdit;
    edSanding_Framed: TcxTextEdit;
    Label8: TLabel;
    Label16: TLabel;
    qryHasCompleteTasks: TADODataSet;
    grdCIPartsQty: TcxGrid;
    tvCIPartsQty: TcxGridDBTableView;
    tvCIPartsQtyPartsQtyID: TcxGridDBColumn;
    tvCIPartsQtyJobID: TcxGridDBColumn;
    tvCIPartsQtyPartID: TcxGridDBColumn;
    tvCIPartsQtyTotalPartQty: TcxGridDBColumn;
    tvCIPartsQtyComments: TcxGridDBColumn;
    lvCIPartsQty: TcxGridLevel;
    pcWoodOptions: TcxPageControl;
    tsWOAll: TcxTabSheet;
    btnPartsEstAct: TToolButton;
    ToolButton4: TToolButton;
    btnPostTasks: TToolButton;
    ToolButton5: TToolButton;
    tvJobFinishesDBColumn112AppliedSlabs: TcxGridDBColumn;
    tvJobFinishesDBColumn34AppliedSlabs: TcxGridDBColumn;
    cxLabel6: TcxLabel;
    edtTotalLFCloset: TcxTextEdit;
    tvTasksJobID: TcxGridDBColumn;
    tvTasksPartID: TcxGridDBColumn;
    tvTasksLaborID: TcxGridDBColumn;
    tvTasksTotalTaskQty: TcxGridDBColumn;
    tvTasksRemainingTaskQty: TcxGridDBColumn;
    tvTasksPercentComplete: TcxGridDBColumn;
    tvTasksCompletedTaskQty: TcxGridDBColumn;
    tvTasksPart: TcxGridDBColumn;
    tvTasksPartType: TcxGridDBColumn;
    tvTasksSort_Dept: TcxGridDBColumn;
    tvTasksWorkStation: TcxGridDBColumn;
    tvTasksTask_Type: TcxGridDBColumn;
    tvTasksWorkCell: TcxGridDBColumn;
    tvTasksTask_Group: TcxGridDBColumn;
    tvTasksDepartment: TcxGridDBColumn;
    tvTasksTotalBaselineHours: TcxGridDBColumn;
    btnCheckSum: TToolButton;
    ToolButton6: TToolButton;
    tsChangeLog: TcxTabSheet;
    tvChangeLog: TcxGridDBTableView;
    lvChangeLog: TcxGridLevel;
    grdChangeLog: TcxGrid;
    datChangeLog: TADODataSet;
    dsChangeLog: TDataSource;
    tvChangeLogID: TcxGridDBColumn;
    tvChangeLogJobID: TcxGridDBColumn;
    tvChangeLogDepartment: TcxGridDBColumn;
    tvChangeLogWorkcell: TcxGridDBColumn;
    tvChangeLogTask: TcxGridDBColumn;
    tvChangeLogDescription: TcxGridDBColumn;
    tvChangeLogOldValue: TcxGridDBColumn;
    tvChangeLogNewValue: TcxGridDBColumn;
    tvChangeLogDifference: TcxGridDBColumn;
    tvChangeLogLoggedInBy: TcxGridDBColumn;
    tvChangeLogLoggedInDate: TcxGridDBColumn;
    tvChangeLogStaticLaborRate: TcxGridDBColumn;
    tvChangeLogTaskCompleteDate: TcxGridDBColumn;
    tvChangeLogProdBaseline: TcxGridDBColumn;
    tvChangeLogProdBaselineHrs: TcxGridDBColumn;
    tvChangeLogLaborID: TcxGridDBColumn;
    tvChangeLogManufID: TcxGridDBColumn;
    tvChangeLogSchedule: TcxGridDBColumn;
    tvChangeLogWorkstation: TcxGridDBColumn;
    btnPrintCheckList: TToolButton;
    tvTasksFinishType: TcxGridDBColumn;
    pmPrintPartsCheckList: TPopupMenu;
    PrintPartsCheckList1: TMenuItem;
    Label6: TLabel;
    edtCabStockPart: TcxTextEdit;
    tvTasksSchedule: TcxGridDBColumn;
    ADOCommand1: TADOCommand;
    edSheetSqFoot: TcxTextEdit;
    cxLabel7: TcxLabel;
    edSheetSqFootYellow: TcxTextEdit;
    Label7: TLabel;
    edSheetSqFtYellow: TcxTextEdit;
    Label17: TLabel;
    edSheetSqFootGray: TcxTextEdit;
    Label18: TLabel;
    cxEditRepository1: TcxEditRepository;
    cxEditRepository1LookupComboBoxItem1: TcxEditRepositoryLookupComboBoxItem;
    tsClosetNew: TcxTabSheet;
    pnlClosetNew: TJvCaptionPanel;
    Label23: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label35: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label40: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label49: TLabel;
    Label53: TLabel;
    Label55: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    Label64: TLabel;
    Label65: TLabel;
    Label66: TLabel;
    Label68: TLabel;
    Label69: TLabel;
    Label70: TLabel;
    Label71: TLabel;
    Label72: TLabel;
    Label74: TLabel;
    Label75: TLabel;
    cbPreFinished_Cn: TcxDBCheckBox;
    edTotalLF_ClosetNew: TcxTextEdit;
    edNumofCabsYellow_CN: TcxTextEdit;
    edNumofCabsGrey_CN: TcxTextEdit;
    edNumofCabs_CN_Calc: TcxTextEdit;
    edSheetCount2_CNCALC: TcxTextEdit;
    edSheetCount_CNCALC: TcxTextEdit;
    edSheetCountShelves_CN_Calc: TcxTextEdit;
    edNonDovetailDrawers_CN: TcxTextEdit;
    edDovetailDrawers_CN: TcxTextEdit;
    edDrawerBoxes_CN_Calc: TcxTextEdit;
    edShelves_CN: TcxTextEdit;
    edFaceFrames_CN: TcxTextEdit;
    edEdgeYellow_CN_Calc: TcxTextEdit;
    edEdgeGrey_CN_Calc: TcxTextEdit;
    edTKPlatforms_CN: TcxTextEdit;
    edAppliedSlabs_CN: TcxTextEdit;
    edWallFillers_CN: TcxTextEdit;
    edDoors_CN: TcxTextEdit;
    edDrawerFaces_CN: TcxTextEdit;
    edDoorsInHouse_CN: TcxTextEdit;
    edDrawerFacesInHouse_CN: TcxTextEdit;
    edTotalDoorsFrameless_CalcCN: TcxTextEdit;
    edNailing_ClosetNew: TcxTextEdit;
    edSanding_ClosetNew: TcxTextEdit;
    edSheetSqFtYellowCN: TcxTextEdit;
    edSheetSqFootGrayCN: TcxTextEdit;
    Label31: TLabel;
    Label73: TLabel;
    Label82: TLabel;
    Label83: TLabel;
    Label84: TLabel;
    cxTextEdit1: TcxTextEdit;
    cxTextEdit2: TcxTextEdit;
    cxTextEdit3: TcxTextEdit;
    cxTextEdit4: TcxTextEdit;
    cxTextEdit5: TcxTextEdit;
    tvTasksAdjTask: TcxGridDBColumn;
    tvTasksActualCumulativeTaskExclEng: TcxGridDBColumn;
    tvTasksStartRange: TcxGridDBColumn;
    tvTasksJobSchedule_Adj: TcxGridDBColumn;
    frxRptPartsCheckList: TfrxReport;
    frxDBPartsCheckList: TfrxDBDataset;
    qryPartsCheckList: TADODataSet;
    dsPartsCheckList: TDataSource;
    frxPDFExport1: TfrxPDFExport;
    tvTasksComments: TcxGridDBColumn;
    tsWorkOrder: TcxTabSheet;
    pnlWorkOrder: TJvCaptionPanel;
    tvTasksManufID: TcxGridDBColumn;
    Label76: TLabel;
    edNumofCabs_WO_Calc: TcxTextEdit;
    Label77: TLabel;
    edSheetCount2_WOCALC: TcxTextEdit;
    Label78: TLabel;
    edDrawerBoxes_WO_Calc: TcxTextEdit;
    Label79: TLabel;
    edSheetCountShelves_WO_Calc: TcxTextEdit;
    Label80: TLabel;
    edEdgeYellow_WO_Calc: TcxTextEdit;
    Label81: TLabel;
    edEdgeGrey_WO_Calc: TcxTextEdit;
    Label86: TLabel;
    edTotalDoorsWO_Calc: TcxTextEdit;
    Label85: TLabel;
    edNumOfLoosePanels_WO: TcxTextEdit;
    Label87: TLabel;
    edNumofCabsYellow_WO: TcxTextEdit;
    Label88: TLabel;
    edNumofCabsGrey_WO: TcxTextEdit;
    Label91: TLabel;
    edSheetCount_WOCALC: TcxTextEdit;
    Label92: TLabel;
    edNonDovetailDrawers_WO: TcxTextEdit;
    Label93: TLabel;
    edDovetailDrawers_WO: TcxTextEdit;
    Label96: TLabel;
    edFaceFrames_WO: TcxTextEdit;
    Label99: TLabel;
    edTKPlatforms_WO: TcxTextEdit;
    Label89: TLabel;
    edAppliedSlabs_WO: TcxTextEdit;
    Label101: TLabel;
    edWallFillers_WO: TcxTextEdit;
    Label102: TLabel;
    edDoors_WO: TcxTextEdit;
    Label103: TLabel;
    edDrawerFaces_WO: TcxTextEdit;
    Label104: TLabel;
    edDoorsInHouse_WO: TcxTextEdit;
    Label105: TLabel;
    edDrawerFacesInHouse_WO: TcxTextEdit;
    Label108: TLabel;
    edNailing_WO: TcxTextEdit;
    Label109: TLabel;
    edSanding_WO: TcxTextEdit;
    Label90: TLabel;
    edShelves_WO: TcxTextEdit;
    Label94: TLabel;
    edtWONumber: TcxDBCurrencyEdit;
    tvTasksConstructionType: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    btnImport: TButton;
    cbFinalPost: TcxCheckBox;
    cbClearEstimate: TcxCheckBox;
    cbEstimate: TcxCheckBox;
    btnPrint: TButton;
    qryHasCabVision: TADODataSet;
    qryCabinetVision: TADODataSet;
    updCabinetVisionParts: TADOCommand;
    tsFramedFrameless: TcxTabSheet;
    pnlFramedQtys: TJvCaptionPanel;
    pnlFramelessQtys: TJvCaptionPanel;
    Label95: TLabel;
    Label97: TLabel;
    Label100: TLabel;
    Label106: TLabel;
    Label107: TLabel;
    Label110: TLabel;
    Label98: TLabel;
    Label111: TLabel;
    Label112: TLabel;
    Label113: TLabel;
    Label114: TLabel;
    Label115: TLabel;
    Label116: TLabel;
    Label117: TLabel;
    Label118: TLabel;
    Label119: TLabel;
    Label120: TLabel;
    Label121: TLabel;
    Label122: TLabel;
    Label123: TLabel;
    Label124: TLabel;
    Label125: TLabel;
    pnlShared: TJvCaptionPanel;
    Label126: TLabel;
    Label127: TLabel;
    Label128: TLabel;
    Label129: TLabel;
    Label130: TLabel;
    Label131: TLabel;
    Label132: TLabel;
    Label133: TLabel;
    Label134: TLabel;
    Label135: TLabel;
    Label136: TLabel;
    Label137: TLabel;
    Label138: TLabel;
    edTotalLF_FramedFrameless: TcxTextEdit;
    edNumofCabsFrameless_FramedFrameless_Calc: TcxTextEdit;
    edSheetCountGray_FramedFrameless_Calc: TcxTextEdit;
    edSheetSqFootGray_FramedFrameless: TcxTextEdit;
    edEdgeGrey_FramedFrameless_Calc: TcxTextEdit;
    edTKPlatforms_FramedFrameless: TcxTextEdit;
    edNumofCabsGrey_FramedFrameless: TcxTextEdit;
    edNumofCabsYellow_FramedFrameless: TcxTextEdit;
    edNumOfLoosePanels_FramedFrameless: TcxTextEdit;
    edAppliedSlabs_FramedFramless: TcxTextEdit;
    edWallFillers_FramedFrameless: TcxTextEdit;
    edNailing_Frameless_FramedFrameless: TcxTextEdit;
    edFaceFrames_Frameless_FramedFrameless: TcxTextEdit;
    edShelvesFrameless_FramedFrameless: TcxTextEdit;
    edSheetCountShelves_FramedFrameless_Calc: TcxTextEdit;
    edtCabStockPart_FramedFrameless: TcxTextEdit;
    edTotalJobLF_FramedFrameless: TcxTextEdit;
    edNumofCabsFramed_FramedFrameless: TcxTextEdit;
    edShelvesFramed_FramedFrameless: TcxTextEdit;
    edFaceFrames_Framed_FramedFrameless: TcxTextEdit;
    edInHouseDoorsDrawers_FramedFrameless_Calc: TcxTextEdit;
    edInHouseDoorsDrawersShelves_FrameFrameless_Calc: TcxTextEdit;
    edNailing_Framed_FramedFrameless: TcxTextEdit;
    edSheetCountYellow_FramedFrameless_CALC: TcxTextEdit;
    edSheetSqFtYellow_FramedFrameless: TcxTextEdit;
    edEdgeYellow_FramedFrameless_Calc: TcxTextEdit;
    edSanding_FrmaedFrameless: TcxTextEdit;
    cbPreFinished_FramedFrameless: TcxDBCheckBox;
    edNonDovetailDrawers_FramedFrameless: TcxTextEdit;
    edDovetailDrawers_FramedFrameless: TcxTextEdit;
    edDrawerFaces_FramedFrameless: TcxTextEdit;
    edDrawerFacesInHouse_FramedFrameless: TcxTextEdit;
    edDrawerBoxes_FramedFrameless_Calc: TcxTextEdit;
    edDoors_FramedFrameless: TcxTextEdit;
    edDoorsInHouse_FramedFrameless: TcxTextEdit;
    edTotalDoors_FramedFrameless_Calc: TcxTextEdit;
    tvTasksTaskCompleteDate: TcxGridDBColumn;
    procedure tvSHPartsQtyColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvSHPartsQtyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCIPartsQtyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure EditValueChange(Sender: TObject);
    procedure EnterPartID(Sender: TObject);
    procedure edTotalLF_FramelessKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cdsSHPartsQtyAfterScroll(DataSet: TDataSet);
    procedure btnBridgeClick(Sender: TObject);
    procedure edNumofCabsYellow_FExit(Sender: TObject);
    procedure edShelves_FExit(Sender: TObject);
    procedure edNonDovetailDrawers_FExit(Sender: TObject);
    procedure edBrentwoodPanels_FExit(Sender: TObject);
    procedure edDoorsInHouse_FExit(Sender: TObject);
    procedure edDrawerFacesInHouse_FExit(Sender: TObject);
    procedure edAppliedSlabs_FExit(Sender: TObject);
    procedure edBPN_FFB_FExit(Sender: TObject);
    procedure edNonDovetailDrawersExit(Sender: TObject);
    procedure edCorbelsExit(Sender: TObject);
    procedure edBrentwoodPanelsExit(Sender: TObject);
    procedure edClosetBox3QSheetExit(Sender: TObject);
    procedure edClosetPartitionsExit(Sender: TObject);
    procedure edClosetDoorsBuyOutExit(Sender: TObject);
    procedure edClosetAresDoorsExit(Sender: TObject);
    procedure edShakerDoorsInHouseExit(Sender: TObject);
    procedure datJobInfoNewRecord(DataSet: TDataSet);
    procedure tvJobFinishesMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvTasksTotalBaselineMinsGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure edInHouseDoorsDrawers_CalcExit(Sender: TObject);
    procedure edShelvesExit(Sender: TObject);
    procedure cdsJobFinishesAfterOpen(DataSet: TDataSet);
    procedure datFPartsQtyAfterOpen(DataSet: TDataSet);
    procedure pcQtyChange(Sender: TObject);
    procedure edClosetEdgeBandLFExit(Sender: TObject);
    procedure lblTotalCabsDblClick(Sender: TObject);
    procedure datSHPartsQtyBeforePost(DataSet: TDataSet);
    procedure datCIPartsQtyBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datCTPartsQtyAfterOpen(DataSet: TDataSet);
    procedure datCTPartsQtyAfterPost(DataSet: TDataSet);
    procedure datCTPartsQtyNewRecord(DataSet: TDataSet);
    procedure btnPostSHClick(Sender: TObject);
    procedure btnPostCIClick(Sender: TObject);
    procedure datMTPartsQtyAfterOpen(DataSet: TDataSet);
    procedure datPPartsQtyAfterOpen(DataSet: TDataSet);
    procedure datMTPartsQtyBeforePost(DataSet: TDataSet);
    procedure qryPPartsBeforePost(DataSet: TDataSet);
    procedure btnPostMTClick(Sender: TObject);
    procedure btnPostPClick(Sender: TObject);
    procedure datSHPartsQtyAfterOpen(DataSet: TDataSet);
    procedure datCIPartsQtyAfterOpen(DataSet: TDataSet);
    procedure cdsCTTasksQtyNewRecord(DataSet: TDataSet);
    procedure cdsCTTasksQtyBeforePost(DataSet: TDataSet);
    procedure tvTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FinalPost(Sender: TObject);
    procedure EstimatePost(Sender: TObject);
    procedure ClearPost(Sender: TObject);
    procedure datMTPartsQtyNewRecord(DataSet: TDataSet);
    procedure pcWoodOptionsClick(Sender: TObject);
    procedure btnJobFinishesClick(Sender: TObject);
    procedure btnPartsEstActClick(Sender: TObject);
    procedure btnPostTasksClick(Sender: TObject);
    procedure tvTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnCheckSumClick(Sender: TObject);
    procedure datTasksBeforePost(DataSet: TDataSet);
    procedure tvTasksPercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnPrintCheckListClick(Sender: TObject);
    procedure PrintPartsCheckList1Click(Sender: TObject);
    procedure edSheetSqFootYellowPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure edSheetSqFootPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure edSheetSqFtYellowPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure edSheetSqFootGrayPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure cxEditRepository1LookupComboBoxItem1PropertiesCloseUp(
      Sender: TObject);
    procedure edNumofCabsYellow_CNExit(Sender: TObject);
    procedure edSheetSqFtYellowCNPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edNonDovetailDrawers_CNExit(Sender: TObject);
    procedure edShelves_CNExit(Sender: TObject);
    procedure edAppliedSlabs_CNExit(Sender: TObject);
    procedure edDoorsInHouse_CNExit(Sender: TObject);
    procedure edDrawerFacesInHouse_CNExit(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure edNumofCabsYellow_WOExit(Sender: TObject);
    procedure edNonDovetailDrawers_WOExit(Sender: TObject);
    procedure edDoorsInHouse_WOExit(Sender: TObject);
    procedure edDrawerFacesInHouse_WOExit(Sender: TObject);
    procedure edAppliedSlabs_WOExit(Sender: TObject);
    procedure edShelves_WOExit(Sender: TObject);
    procedure btnImportClick(Sender: TObject);
    procedure tvJobFinishesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edNumofCabsGrey_FramedFramelessExit(Sender: TObject);
    procedure edAppliedSlabs_FramedFramlessExit(Sender: TObject);
    procedure edShelvesFrameless_FramedFramelessExit(Sender: TObject);
    procedure edShelvesFramed_FramedFramelessExit(Sender: TObject);
    procedure edSheetSqFtYellow_FramedFramelessPropertiesValidate(
      Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
    procedure edNonDovetailDrawers_FramedFramelessExit(Sender: TObject);
    procedure edDovetailDrawers_FramedFramelessExit(Sender: TObject);
    procedure edDrawerFacesInHouse_FramedFramelessExit(Sender: TObject);
    procedure edDoors_FramedFramelessExit(Sender: TObject);
    procedure edSheetSqFootGray_FramedFramelessPropertiesValidate(
      Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
    procedure edNumofCabsYellow_FramedFramelessExit(Sender: TObject);
  private
    FJobID: Integer;
    FConstructionTypeID: integer;
    FPartID, FPartTypeID: integer;
    FInsertedLaborIDs, FModifiedLaborIDs: TStringList;
    FStage: String;
    bHasCompletedTasks, bHasShipped, bHasCabVision: boolean;
    { Private declarations }
    procedure AddToMemTasks;
    procedure DoEdgeBandYellowCalc;
    procedure DoEdgeBandYellowCalcWO;
    procedure DoEdgeBandYellowCalcCN;
    procedure DoEdgeBandYellowCalcFramedFrameless;
    procedure EstimateCompletePost;
    procedure EstimateInCompletePost;
    procedure ClearEstimatePost;
    procedure ActualCompletePost;
    procedure ActualInCompletePost;
    procedure GetConstructionType;
    procedure OpenDataSets;
    procedure PostChanges;
    procedure PostTasks(const aQuiet: boolean);
    procedure SaveValue(const aPartID: integer; const aQty: String);
    procedure PrintPartsCheckList(const aJobID, aPartTypeID: integer; const aHideForm: Boolean);
    procedure UpdateFinishTasks;
    procedure UpdateTasks(datParts, datTasks: TADODataSet;
      cdsTasks: TClientDataSet);
    procedure UpdateLastLoggin(const aJobID: integer);
    procedure UpdateLastUpdated(const aJobID: integer);
    procedure UpdateTaskCreated(const aJobID: integer);
    procedure UpdatePartCreated(const aJobID: integer);
    procedure UpdateFinishesView;
    procedure ShowBridge(const aPartID: integer);
    procedure SyncCTPartsToTextEdits;
    procedure SetJobID(const Value: Integer);
    procedure SetPartFocus(const aPartID: integer);
    procedure SetStage(const Value: String);
    procedure SetupStage;
    procedure StyleEdits(const aEnabled: boolean);
    procedure FilterWoodOptions(const aFilter: String);
    function HasCabinetVision(const aJobID: integer): boolean;
  public
    { Public declarations }
    property JobID: Integer read FJobID write SetJobID;
    property Stage: String read FStage write SetStage;
  end;

var
  frmPartsQtyDataEntry: TfrmPartsQtyDataEntry;

implementation

uses uGasBinder, udmPartsQtyDataEntry, ufrmBridge, ufrmPartsTasksBridge,
  ufrmFinishesQty, ufrmJobTasks, ufrmJobFinishes, ufrmPartsEstAct,
  ufrmCheckSumReport, ufrmPartsCheckList;

{$R *.dfm}

procedure TfrmPartsQtyDataEntry.ActualInCompletePost;
begin
  Screen.Cursor := crSQLWait;
  try
    datJobInfo.Edit;
    datJobInfo.FieldByName('FinalTaskPostBy').AsString := 'Incomplete';
    datJobInfo.FieldByName('FinalTaskPostDate').AsDateTime := Now();
    datJobInfo.Post;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPartsQtyDataEntry.AddToMemTasks;
var
  PartsQtyID, LaborID: integer;

  procedure LoopThruDataSet(const cds: TClientDataSet);
  begin
    cds.DisableControls;
    cds.First;
    while not cds.eof do
    begin
      PartsQtyID := cds.FieldByName('PartsQtyID').AsInteger;
      LaborID := cds.FieldByName('Task_ID').AsInteger;

      if not(memTasks.Locate('PartsQtyID;Task_ID',VarArrayOf([PartsQtyID,LaborID]),[])) then
      begin
        if FInsertedLaborIDs.IndexOf(IntToStr(LaborID)) > -1 then // Only New Tasks
        begin
          memTasks.Insert;
          memTasks.FieldByName('JobID').AsInteger := cds.FieldByName('JobID').AsInteger;
          memTasks.FieldByName('TotalQty').AsFloat := cds.FieldByName('TotalQty').AsFloat;
          memTasks.FieldByName('PartsQtyID').AsInteger := cds.FieldByName('PartsQtyID').AsInteger;
          memTasks.FieldByName('PartID').AsInteger := cds.FieldByName('PartID').AsInteger;
          memTasks.FieldByName('Task_ID').AsInteger := cds.FieldByName('Task_ID').AsInteger;
          memTasks.FieldByName('Department').AsString := cds.FieldByName('Department').AsString;
          memTasks.Post;
        end;
      end;
      cds.Next;
    end;
    cds.First;
    cds.EnableControls;
  end;

begin
  memTasks.Close;

  if memTasks.Fields.Count = 1 then
  begin
    memTasks.CreateFieldsFromDataSet(cdsCTTasksQty);
    with memTasks.FieldDefs.AddFieldDef do
    begin
      Name := 'State';
      DataType := ftString;
      Size := 3;
      CreateField(memTasks);
    end;
  end;

  memTasks.Open;

  LoopThruDataSet(cdsCTTasksQty);
  LoopThruDataSet(cdsCITasksQty);
  LoopThruDataSet(cdsSHTasksQty);
  LoopThruDataSet(cdsFTasksQty);
  LoopThruDataSet(cdsMTTasksQty);
  LoopThruDataSet(cdsPTasksQty);
end;

procedure TfrmPartsQtyDataEntry.btnBridgeClick(Sender: TObject);
begin
  //inherited;
  try
    if frmPartsTasksBridge = nil then Application.CreateForm(TfrmPartsTasksBridge, frmPartsTasksBridge);
    with frmPartsTasksBridge do
    begin
      frmPartsTasksBridge.ShowModal;
    end;
  finally
    FreeAndNil(frmPartsTasksBridge);
  end;
end;

procedure TfrmPartsQtyDataEntry.btnCheckSumClick(Sender: TObject);
begin
  //inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmCheckSumReport = nil then
      Application.CreateForm(TfrmCheckSumReport, frmCheckSumReport);
    with frmCheckSumReport do
    begin
      frmCheckSumReport.Show;
    end;
  finally
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPartsQtyDataEntry.btnImportClick(Sender: TObject);
var
  iTotal, iYellow, iGrey : Integer;
begin
  Screen.Cursor := crSQLWait;
  qryCabinetVision.Close;
  qryCabinetVision.Parameters.ParamByName('JobID').Value := FJobID;
  qryCabinetVision.Open;
  if qryCabinetVision.RecordCount = 1 then
  begin
    edNumOfLoosePanels_F.Text := qryCabinetVision.FieldByName('NumberofLoosePanels').AsString;
    edNumofCabsYellow_F.Text := qryCabinetVision.FieldByName('NumberofCabinetsYellow').AsString;
    edNumofCabsGrey_F.Text := qryCabinetVision.FieldByName('NumberofCabinetsGray').AsString;
    edWallFillers_F.Text := qryCabinetVision.FieldByName('NumberofWallFillers').AsString;
    edSheetSqFtYellow.Text := qryCabinetVision.FieldByName('SheetSqFtYellow').AsString;
    edSheetCount2_FCALC.Text := qryCabinetVision.FieldByName('SheetCountYellow').AsString;
    edSheetSqFootGray.Text := qryCabinetVision.FieldByName('SheetSqFtGrey').AsString;
    edSheetCount_FCALC.Text := qryCabinetVision.FieldByName('SheetCountGrey').AsString;
    edSheetCountShelves_F_Calc.Text := qryCabinetVision.FieldByName('SheetCountShelves').AsString;
    edShelves_F.Text := qryCabinetVision.FieldByName('Shelves').AsString;
    edDovetailDrawers_F.Text := qryCabinetVision.FieldByName('DovetailBoxesBuyOut').AsString;
    edNonDovetailDrawers_F.Text := qryCabinetVision.FieldByName('DrawerBoxesInHouse').AsString;
    edFaceFrames_F.Text := qryCabinetVision.FieldByName('FaceFrames').AsString;
    edNailing_Frameless.Text := qryCabinetVision.FieldByName('NailingHours').AsString;
    edSanding_Frameless.Text := qryCabinetVision.FieldByName('SandingHours').AsString;
    edEdgeYellow_F_Calc.Text := qryCabinetVision.FieldByName('EdgebandYellow').AsString;
    edEdgeGrey_F_Calc.Text := qryCabinetVision.FieldByName('EdgebandGrey').AsString;
    edTKPlatforms_F.Text := qryCabinetVision.FieldByName('TKPlatforms').AsString;
    edDoors_F.Text := qryCabinetVision.FieldByName('DoorsBuyOut').AsString;
    edDrawerFaces_F.Text := qryCabinetVision.FieldByName('DrawerFacesBuyOut').AsString;
    edDoorsInHouse_F.Text := qryCabinetVision.FieldByName('DoorsInHouse').AsString;
    edDrawerFacesInHouse_F.Text := qryCabinetVision.FieldByName('DrawerFacesInHouse').AsString;
    edAppliedSlabs_F.Text := qryCabinetVision.FieldByName('AppliedSlabs').AsString;

    updCabinetVisionParts.Parameters.ParamByName('JobID').Value := FJobID;
    updCabinetVisionParts.Parameters.ParamByName('Qty').Value := qryCabinetVision.FieldByName('EdgebandAfterNailing').AsString;
    updCabinetVisionParts.Parameters.ParamByName('PartID').Value := 1350;
    updCabinetVisionParts.Execute;

    updCabinetVisionParts.Parameters.ParamByName('JobID').Value := FJobID;
    updCabinetVisionParts.Parameters.ParamByName('Qty').Value := qryCabinetVision.FieldByName('CutSubTops').AsString;
    updCabinetVisionParts.Parameters.ParamByName('PartID').Value := 1140;
    updCabinetVisionParts.Execute;

    if edNumofCabsYellow_F.Text = '' then iYellow := 0 else iYellow := StrToInt(edNumofCabsYellow_F.Text);
    if edNumofCabsGrey_F.Text = '' then iGrey := 0 else iGrey := StrToInt(edNumofCabsGrey_F.Text);
    iTotal := iYellow + iGrey;
    edNumofCabs_F_Calc.Text := IntToStr(iTotal);
    edTotalLF_Frameless.Text := FloatToStr(qryJobData.FieldByName('LF_Size_Final').AsFloat);
    edtCabStockPart.Text := '0';
  end;
  qryCabinetVision.Close;

  datCIPartsQty.Close;
  datCIPartsQty.Parameters.ParamByName('JobID').Value := FJobID;
  datCIPartsQty.Open;

  datMTPartsQty.Close;
  datMTPartsQty.Parameters.ParamByName('JobID').Value := FJobID;
  datMTPartsQty.Open;

  Screen.Cursor := crDefault;
end;

procedure TfrmPartsQtyDataEntry.btnJobFinishesClick(Sender: TObject);
begin
  //inherited;

  try
    if frmJobFinishes = nil then Application.CreateForm(TfrmJobFinishes, frmJobFinishes);
    with frmJobFinishes do
    begin
      frmJobFinishes.JobID := FJobID;
      frmJobFinishes.ShowModal;
    end;
  finally
    FreeAndNil(frmJobFinishes);
  end;
end;

procedure TfrmPartsQtyDataEntry.cdsCTTasksQtyBeforePost(DataSet: TDataSet);
begin
  //inherited;
  DataSet.FieldByName('ChangeLog').AsInteger := 1;
end;

procedure TfrmPartsQtyDataEntry.cdsCTTasksQtyNewRecord(DataSet: TDataSet);
begin
  //inherited;
  DataSet.FieldByName('ChangeLog').AsInteger := 1;
end;

procedure TfrmPartsQtyDataEntry.cdsJobFinishesAfterOpen(DataSet: TDataSet);
begin
  //inherited;
  memFinishes.Close;
  memFinishes.LoadFromDataSet(cdsJobFinishes);
  memFinishes.Open;
end;

procedure TfrmPartsQtyDataEntry.cdsSHPartsQtyAfterScroll(DataSet: TDataSet);
begin
  //inherited;
  FPartID := DataSet.FieldByName('PartID').AsInteger;
end;

procedure TfrmPartsQtyDataEntry.ClearEstimatePost;
var
  FClear: boolean;
begin
  FClear := False;
  Screen.Cursor := crSQLWait;
  try
    if cbClearEstimate.Checked then
    begin
//      if (MessageDlg('Clear Estimated Quantities?', mtConfirmation, [mbYes, mbNo], 0) in [mrYes, mrNone]) then
      FClear := True;

      datJobInfo.Edit;
      datJobInfo.FieldByName('ClearEstimateBy').AsString := gasBinder.UserID;
      datJobInfo.FieldByName('ClearEstimateDate').AsDateTime := Now();
      datJobInfo.Post;

      spClearSaveEstimated.Parameters.ParamByName('@JOBID').Value := FJobID;
      spClearSaveEstimated.Parameters.ParamByName('@CLEAR').Value := FClear;
      spClearSaveEstimated.ExecProc;

      PostTasks(True);

      OpenDataSets;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPartsQtyDataEntry.ClearPost(Sender: TObject);
var
  bClear: boolean;
begin
  cbClearEstimate.OnClick := nil;

  bClear := cbClearEstimate.Checked;

  if bClear then
  begin
    if (MessageDlg('Clear Estimated.  Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      ClearEstimatePost;
      cbClearEstimate.Enabled := False;
    end
    else
      bClear := False;
  end;

  cbEstimate.Enabled := not(bClear);
  cbClearEstimate.Checked := bClear;
  cbClearEstimate.OnClick := ClearPost;
end;

procedure TfrmPartsQtyDataEntry.cxEditRepository1LookupComboBoxItem1PropertiesCloseUp(
  Sender: TObject);
begin
  TcxLookupComboBoxProperties(cxEditRepository1.Items[0].Properties).ListSource := dsPParts;
end;

procedure TfrmPartsQtyDataEntry.datCIPartsQtyAfterOpen(DataSet: TDataSet);
begin
  DataSet.FieldByName('PartTypeID').ProviderFlags := [];
  DataSet.FieldByName('Category').ProviderFlags := [];
end;

procedure TfrmPartsQtyDataEntry.datCIPartsQtyBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('TotalPartQty').AsString = ''  then
  begin
    MessageDlg('Blanks are not allowed in the Qty value.', mtError, [mbOK], 0);
    Abort;
  end;

  if cdsCIParts.Locate('PartID',DataSet.FieldByName('PartID').AsInteger,[]) then
  begin
    if (cdsCIParts.FieldByName('MaxValue').AsFloat <> 0) and
       (DataSet.FieldByName('TotalPartQty').AsFloat > cdsCIParts.FieldByName('MaxValue').AsFloat) then
    begin
      if (MessageDlg('You entered '+FloatToStr(DataSet.FieldByName('TotalPartQty').AsFloat)+'.  Continue? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
        Abort;
    end;
  end;
end;

procedure TfrmPartsQtyDataEntry.datCTPartsQtyAfterOpen(DataSet: TDataSet);
begin
  //inherited;
  SyncCTPartsToTextEdits;
end;

procedure TfrmPartsQtyDataEntry.datCTPartsQtyAfterPost(DataSet: TDataSet);
begin
  //inherited;
  UpdatePartCreated(FJobID);
end;

procedure TfrmPartsQtyDataEntry.datCTPartsQtyNewRecord(DataSet: TDataSet);
begin
  //inherited;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmPartsQtyDataEntry.datFPartsQtyAfterOpen(DataSet: TDataSet);
begin
  //inherited;
  datFPartsQty.FieldByName('Part').ProviderFlags := [];
  datFPartsQty.FieldByName('IsPaintCan').ProviderFlags := [];
end;

procedure TfrmPartsQtyDataEntry.datJobInfoNewRecord(DataSet: TDataSet);
begin
  //inherited;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmPartsQtyDataEntry.datMTPartsQtyAfterOpen(DataSet: TDataSet);
begin
  //inherited;
  DataSet.FieldByName('PartTypeID').ProviderFlags := [];
  DataSet.FieldByName('Category').ProviderFlags := [];
end;

procedure TfrmPartsQtyDataEntry.datMTPartsQtyBeforePost(DataSet: TDataSet);
begin
  //inherited;
  if DataSet.FieldByName('TotalPartQty').AsString = ''  then
  begin
    MessageDlg('Blanks are not allowed in the Qty value.', mtError, [mbOK], 0);
    Abort;
  end;

  if cdsMTParts.Locate('PartID',DataSet.FieldByName('PartID').AsInteger,[]) then
  begin
    if (cdsMTParts.FieldByName('MaxValue').AsFloat <> 0) and
       (DataSet.FieldByName('TotalPartQty').AsFloat > cdsMTParts.FieldByName('MaxValue').AsFloat) then
    begin
      if (MessageDlg('You entered '+FloatToStr(DataSet.FieldByName('TotalPartQty').AsFloat)+'.  Continue? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
        Abort;
    end;
  end;

end;

procedure TfrmPartsQtyDataEntry.datMTPartsQtyNewRecord(DataSet: TDataSet);
begin
  //inherited;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
//  case cdsMTParts.FieldByName('PartID').AsInteger of
//    919: DataSet.FieldByName('Comments').AsString := 'Time 9 sheets per hour based off 32 sqft sheets';
//    920: DataSet.FieldByName('Comments').AsString := 'Time 9 sheets per hour based off 32 sqft sheets';
//    921: DataSet.FieldByName('Comments').AsString := 'Time 9 sheets per hour based off 32 sqft sheets';
//    922: DataSet.FieldByName('Comments').AsString := 'Time 9 sheets per hour based off 32 sqft sheets';
//  end;

//  case cdsMTParts.FieldByName('PartID').AsInteger of
//    923: DataSet.FieldByName('Comments').AsString := 'Time 60 Edges per hour Minimum .2 hr';
//    924: DataSet.FieldByName('Comments').AsString := 'Time 60 Edges per hour Minimum .2 hr';
//    925: DataSet.FieldByName('Comments').AsString := 'Time 60 Edges per hour Minimum .2 hr';
//    926: DataSet.FieldByName('Comments').AsString := 'Time 60 Edges per hour Minimum .2 hr';
//  end;

//  case cdsMTParts.FieldByName('PartID').AsInteger of
//    927: DataSet.FieldByName('Comments').AsString := 'Time 45 parts per hour';
//    928: DataSet.FieldByName('Comments').AsString := 'Time 45 parts per hour';
//    929: DataSet.FieldByName('Comments').AsString := 'Time 45 parts per hour';
//    930: DataSet.FieldByName('Comments').AsString := 'Time 45 parts per hour';
//    931: DataSet.FieldByName('Comments').AsString := 'Time 45 parts per hour';
//    932: DataSet.FieldByName('Comments').AsString := 'Time 45 parts per hour';
//    933: DataSet.FieldByName('Comments').AsString := 'Time 45 parts per hour';
//    934: DataSet.FieldByName('Comments').AsString := 'Time 45 parts per hour';
//  end;

//  case cdsMTParts.FieldByName('PartID').AsInteger of
//    935: DataSet.FieldByName('Comments').AsString := 'Time 60 Edges per hour Minimum .2 hr';
//    936: DataSet.FieldByName('Comments').AsString := 'Time 60 Edges per hour Minimum .2 hr';
//    937: DataSet.FieldByName('Comments').AsString := 'Time 60 Edges per hour Minimum .2 hr';
//    938: DataSet.FieldByName('Comments').AsString := 'Time 60 Edges per hour Minimum .2 hr';
//  end;
end;

procedure TfrmPartsQtyDataEntry.datPPartsQtyAfterOpen(DataSet: TDataSet);
begin
  //inherited;
  DataSet.FieldByName('PartTypeID').ProviderFlags := [];
  DataSet.FieldByName('Category').ProviderFlags := [];
end;

procedure TfrmPartsQtyDataEntry.datSHPartsQtyAfterOpen(DataSet: TDataSet);
begin
  //inherited;
  DataSet.FieldByName('PartTypeID').ProviderFlags := [];
  DataSet.FieldByName('Category').ProviderFlags := [];
end;

procedure TfrmPartsQtyDataEntry.datSHPartsQtyBeforePost(DataSet: TDataSet);
begin
  //inherited;
  if DataSet.FieldByName('TotalPartQty').AsString = ''  then
  begin
    MessageDlg('Blanks are not allowed in the Qty value.', mtError, [mbOK], 0);
    Abort;
  end;

  if cdsSHParts.Locate('PartID',DataSet.FieldByName('PartID').AsInteger,[]) then
  begin
    if (cdsSHParts.FieldByName('MaxValue').AsFloat <> 0) and
       (DataSet.FieldByName('TotalPartQty').AsFloat > cdsSHParts.FieldByName('MaxValue').AsFloat) then
    begin
      if (MessageDlg('You entered '+FloatToStr(DataSet.FieldByName('TotalPartQty').AsFloat)+'.  Continue? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
        Abort;
    end;
  end;
end;

procedure TfrmPartsQtyDataEntry.datTasksBeforePost(DataSet: TDataSet);
begin
  inherited;
  if DataSet.FieldByName('CompletedTaskQty').AsFloat <> 0 then
  begin
    DataSet.FieldByName('PercentComplete').AsFloat :=
      RoundTo((DataSet.FieldByName('CompletedTaskQty').AsFloat / DataSet.FieldByName('TotalTaskQty').AsFloat),-2);
  end
  else
  begin
    DataSet.FieldByName('PercentComplete').AsFloat := 0;
    DataSet.FieldByName('TaskCompleteDate').Clear;
  end;

  if DataSet.FieldByName('TotalTaskQty').AsFloat <> 0 then
  begin
    DataSet.FieldByName('PercentComplete').AsFloat :=
      RoundTo((DataSet.FieldByName('CompletedTaskQty').AsFloat / DataSet.FieldByName('TotalTaskQty').AsFloat),-2);
  end
end;

procedure TfrmPartsQtyDataEntry.DoEdgeBandYellowCalc;
var
  iYellow, iDoorInHouse, iDrawerFacesInHouse, iAppliedSlabs, iTotal : Integer;
begin
  if edNumofCabsYellow_F.Text = '' then iYellow := 0 else iYellow := StrToInt(edNumofCabsYellow_F.Text);
  if edDoorsInHouse_F.Text = '' then iDoorInHouse := 0 else iDoorInHouse := StrToInt(edDoorsInHouse_F.Text);
  if edDrawerFacesInHouse_F.Text = '' then iDrawerFacesInHouse := 0 else iDrawerFacesInHouse := StrToInt(edDrawerFacesInHouse_F.Text);
  if edAppliedSlabs_F.Text = '' then iAppliedSlabs := 0 else iAppliedSlabs := StrToInt(edAppliedSlabs_F.Text);

  iTotal :=
    (iYellow * 6) + (iDoorInHouse * 4) + (iDrawerFacesInHouse * 4) + (iAppliedSlabs * 3);

  edEdgeYellow_F_Calc.Text := IntToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.DoEdgeBandYellowCalcCN;
var
  iYellow, iDoorInHouse, iDrawerFacesInHouse, iAppliedSlabs, iTotal : Integer;
begin
  if edNumofCabsYellow_CN.Text = '' then iYellow := 0 else iYellow := StrToInt(edNumofCabsYellow_CN.Text);
  if edDoorsInHouse_CN.Text = '' then iDoorInHouse := 0 else iDoorInHouse := StrToInt(edDoorsInHouse_CN.Text);
  if edDrawerFacesInHouse_CN.Text = '' then iDrawerFacesInHouse := 0 else iDrawerFacesInHouse := StrToInt(edDrawerFacesInHouse_CN.Text);
  if edAppliedSlabs_CN.Text = '' then iAppliedSlabs := 0 else iAppliedSlabs := StrToInt(edAppliedSlabs_CN.Text);

  iTotal :=
    (iYellow * 6) + (iDoorInHouse * 4) + (iDrawerFacesInHouse * 4) + (iAppliedSlabs * 3);

  edEdgeYellow_CN_Calc.Text := IntToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.DoEdgeBandYellowCalcFramedFrameless;
var
  iYellow, iDoorInHouse, iDrawerFacesInHouse, iAppliedSlabs, iTotal : Integer;
begin
  if edNumofCabsYellow_FramedFrameless.Text = '' then iYellow := 0 else iYellow := StrToInt(edNumofCabsYellow_FramedFrameless.Text);
  if edDoorsInHouse_FramedFrameless.Text = '' then iDoorInHouse := 0 else iDoorInHouse := StrToInt(edDoorsInHouse_FramedFrameless.Text);
  if edDrawerFacesInHouse_FramedFrameless.Text = '' then iDrawerFacesInHouse := 0 else iDrawerFacesInHouse := StrToInt(edDrawerFacesInHouse_FramedFrameless.Text);
  if edAppliedSlabs_FramedFramless.Text = '' then iAppliedSlabs := 0 else iAppliedSlabs := StrToInt(edAppliedSlabs_FramedFramless.Text);

  iTotal :=
    (iYellow * 6) + (iDoorInHouse * 4) + (iDrawerFacesInHouse * 4) + (iAppliedSlabs * 3);

  edEdgeYellow_FramedFrameless_Calc.Text := IntToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.DoEdgeBandYellowCalcWO;
var
  iYellow, iDoorInHouse, iDrawerFacesInHouse, iAppliedSlabs, iTotal : Integer;
begin
  if edNumofCabsYellow_WO.Text = '' then iYellow := 0 else iYellow := StrToInt(edNumofCabsYellow_WO.Text);
  if edDoorsInHouse_WO.Text = '' then iDoorInHouse := 0 else iDoorInHouse := StrToInt(edDoorsInHouse_WO.Text);
  if edDrawerFacesInHouse_WO.Text = '' then iDrawerFacesInHouse := 0 else iDrawerFacesInHouse := StrToInt(edDrawerFacesInHouse_WO.Text);
  if edAppliedSlabs_WO.Text = '' then iAppliedSlabs := 0 else iAppliedSlabs := StrToInt(edAppliedSlabs_WO.Text);

  iTotal :=
    (iYellow * 6) + (iDoorInHouse * 4) + (iDrawerFacesInHouse * 4) + (iAppliedSlabs * 3);

  edEdgeYellow_WO_Calc.Text := IntToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edAppliedSlabs_CNExit(Sender: TObject);
begin
  DoEdgeBandYellowCalcCN;
end;

procedure TfrmPartsQtyDataEntry.edAppliedSlabs_FExit(Sender: TObject);
begin
  //inherited;
  DoEdgeBandYellowCalc;
end;

procedure TfrmPartsQtyDataEntry.edAppliedSlabs_FramedFramlessExit(
  Sender: TObject);
begin
  DoEdgeBandYellowCalcFramedFrameless;
end;

procedure TfrmPartsQtyDataEntry.edAppliedSlabs_WOExit(Sender: TObject);
begin
  DoEdgeBandYellowCalcWO;
end;

procedure TfrmPartsQtyDataEntry.edBPN_FFB_FExit(Sender: TObject);
begin
  //inherited;
  DoEdgeBandYellowCalc;
end;

procedure TfrmPartsQtyDataEntry.edBrentwoodPanelsExit(Sender: TObject);
var
  iRaised, iQuarter, iTotal : Integer;
begin
  //inherited;
//  if edBrentwoodPanels.Text = '' then iRaised := 0 else iRaised := StrToInt(edBrentwoodPanels.Text);
//  if edAMPanels.Text = '' then iQuarter := 0 else iQuarter := StrToInt(edAMPanels.Text);
//  iTotal := iRaised + iQuarter;
//  edPanelAppliedMolding.Text := IntToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edBrentwoodPanels_FExit(Sender: TObject);
var
  iRaised, iQuarter, iTotal : Integer;
begin
  //inherited;
//  if edBrentwoodPanels_F.Text = '' then iRaised := 0 else iRaised := StrToInt(edBrentwoodPanels_F.Text);
//  if edAMPanels_F.Text = '' then iQuarter := 0 else iQuarter := StrToInt(edAMPanels_F.Text);
//  iTotal := iRaised + iQuarter;
//  edPanelAppliedMolding_F.Text := IntToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edClosetAresDoorsExit(Sender: TObject);
var
  iTotal, iTotal2, iDoors, iDrawers, iTotalShaker : integer;
begin
  //inherited;
  if edClosetAresDoors.Text = '' then iDoors := 0 else iDoors := StrToInt(edClosetAresDoors.Text);
  if edClosetAresDF.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edClosetAresDF.Text);
  iTotal := iDoors + iDrawers;
  edClosetTotalAres_Calc.Text := IntToStr(iTotal);

  if edTotalShakerInHouse_Calc.Text = '' then iTotalShaker := 0 else iTotalShaker := StrToInt(edTotalShakerInHouse_Calc.Text);

  iTotal2 := (iTotal*4) + (iTotalShaker*10);
  edTotalEdgeband_Calc.Text := IntToStr(iTotal2)
end;

procedure TfrmPartsQtyDataEntry.edClosetBox3QSheetExit(Sender: TObject);
var
  iTotal, iSheetQ3, iSheetQ1, iDoorsDrawers : real;
begin
  //inherited;
//  if edClosetBox3QSheet.Text = '' then iSheetQ3 := 0 else iSheetQ3 := StrToInt(edClosetBox3QSheet.Text);
//  if edClosetBox1QSheet.Text = '' then iSheetQ1 := 0 else iSheetQ1 := StrToInt(edClosetBox1QSheet.Text);
//  if edClosetDoorsDrawerSheet.Text = '' then iDoorsDrawers := 0 else iDoorsDrawers := StrToInt(edClosetDoorsDrawerSheet.Text);
//  iTotal := (iSheetQ3/32) + (iSheetQ1/32) + (iDoorsDrawers/32);
//  edClosetTotalSheet_Calc.Text := FloatToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edClosetDoorsBuyOutExit(Sender: TObject);
var
  iTotal, iCloset, iShared : integer;
begin
  //inherited;
  if edClosetDoorsBuyOut.Text = '' then iCloset := 0 else iCloset := StrToInt(edClosetDoorsBuyOut.Text);
  if edClosetDFBuyOut.Text = '' then iShared := 0 else iShared := StrToInt(edClosetDFBuyOut.Text);
  iTotal := iCloset + iShared;
  edClosetTotalDDBuyOut_Calc.Text := IntToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edClosetEdgeBandLFExit(Sender: TObject);
var
  iTotal, iBoxEdgeband: real;
begin
  //inherited;
  if edClosetEdgeBandLF.Text = '' then iBoxEdgeband := 0 else iBoxEdgeband := StrToFloat(edClosetEdgeBandLF.Text);
  iTotal := (iBoxEdgeband * 0.4);

  edTotalBoxEdgeBand_Calc.Text := FloatToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edClosetPartitionsExit(Sender: TObject);
var
  iTotal, iCloset, iShared, iCabs, iShoeShelves : real;
begin
  //inherited;
  if edClosetPartitions.Text = '' then iCloset := 0 else iCloset := StrToInt(edClosetPartitions.Text);
  if edClosetSharedPartitions.Text = '' then iShared := 0 else iShared := StrToInt(edClosetSharedPartitions.Text);
  //if edClosetNumofCabs.Text = '' then iCabs := 0 else iCabs := StrToInt(edClosetNumofCabs.Text);
//  if edClosetShoeShelves.Text = '' then iShoeShelves := 0 else iShoeShelves := StrToInt(edClosetShoeShelves.Text);
  iTotal := (iCloset) + iShared ;
  edClosetTotalCNC_Calc.Text := FloatToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edCorbelsExit(Sender: TObject);
var
  iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iTotal2, iCorbels, iPullouts, iShelves : Integer;
begin
  //inherited;

  if edDoors.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors.Text);
  if edDoorsInHouse.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse.Text);
  if edDrawerFaces.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces.Text);
  if edDrawerFacesInHouse.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse.Text);
//  if edPulloutShelves.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves.Text);
//  if edCorbels.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels.Text);

  iTotal := iDoors + iDrawers + iPullouts + iDoorsInHouse + iDrawersInHouse + iCorbels;
  iTotal2:= iDoorsInHouse + iDrawersInHouse;

//  edDoorAndDrawerFaces.Text := IntToStr(iTotal);
  edInHouseDoorsDrawers_Calc.Text:= IntToStr(iTotal2);


  if edShelves.Text = '' then iShelves := 0 else iShelves := StrToInt(edShelves.Text);
  iTotal :=  (iTotal2 * 4) + iShelves;

  edInHouseDoorsDrawersShelves_Calc.Text := FloatToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edDoorsInHouse_CNExit(Sender: TObject);
var
  iDoorsBuyOut, iDoorsInHouse, iTotal : Integer;
begin
  if edDoors_CN.Text = '' then iDoorsBuyOut := 0 else iDoorsBuyOut := StrToInt(edDoors_CN.Text);
  if edDoorsInHouse_CN.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse_CN.Text);
  iTotal := iDoorsBuyOut + iDoorsInHouse;
  edTotalDoorsFrameless_CalcCN.Text := IntToStr(iTotal);
  DoEdgeBandYellowCalcCN;
end;

procedure TfrmPartsQtyDataEntry.edDoorsInHouse_FExit(Sender: TObject);
var
  iDoorsBuyOut, iDoorsInHouse, iTotal : Integer;
begin
  //inherited;
  if edDoors_F.Text = '' then iDoorsBuyOut := 0 else iDoorsBuyOut := StrToInt(edDoors_F.Text);
  if edDoorsInHouse_F.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse_F.Text);
  iTotal := iDoorsBuyOut + iDoorsInHouse;
  edTotalDoorsFrameless_Calc.Text := IntToStr(iTotal);
  DoEdgeBandYellowCalc;
end;

procedure TfrmPartsQtyDataEntry.edDoorsInHouse_WOExit(Sender: TObject);
var
  iDoorsBuyOut, iDoorsInHouse, iTotal : Integer;
begin
  //inherited;
  if edDoors_WO.Text = '' then iDoorsBuyOut := 0 else iDoorsBuyOut := StrToInt(edDoors_WO.Text);
  if edDoorsInHouse_WO.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse_WO.Text);
  iTotal := iDoorsBuyOut + iDoorsInHouse;
  edTotalDoorsWO_Calc.Text := IntToStr(iTotal);
  DoEdgeBandYellowCalcWO;
end;

procedure TfrmPartsQtyDataEntry.edDoors_FramedFramelessExit(Sender: TObject);
var
  iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iTotal2, iCorbels, iPullouts, iShelves : Integer;
begin
  //inherited;

  if edDoors_FramedFrameless.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors_FramedFrameless.Text);
  if edDoorsInHouse_FramedFrameless.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse_FramedFrameless.Text);
  if edDrawerFaces_FramedFrameless.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces_FramedFrameless.Text);
  if edDrawerFacesInHouse_FramedFrameless.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse_FramedFrameless.Text);
//  if edPulloutShelves.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves.Text);
//  if edCorbels.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels.Text);

  iTotal := iDoors + iDrawers + iPullouts + iDoorsInHouse + iDrawersInHouse + iCorbels;
  iTotal2:= iDoorsInHouse + iDrawersInHouse;

//  edDoorAndDrawerFaces.Text := IntToStr(iTotal);
  edInHouseDoorsDrawers_FramedFrameless_Calc.Text:= IntToStr(iTotal2);


  if edShelves.Text = '' then iShelves := 0 else iShelves := StrToInt(edShelvesFramed_FramedFrameless.Text);
  iTotal :=  (iTotal2 * 4) + iShelves;

  edInHouseDoorsDrawers_FramedFrameless_Calc.Text := FloatToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edDovetailDrawers_FramedFramelessExit(
  Sender: TObject);
var
  iNonDovetail, iDovetail, iTotal : Integer;
begin
  if (edDovetailDrawers_FramedFrameless.EditingValue <> '') then
  begin
    if (edDovetailDrawers_FramedFrameless.EditingValue > 0) then cbPreFinished_FramedFrameless.Checked := True else cbPreFinished_FramedFrameless.Checked := False;
  end;

  if edNonDovetailDrawers_FramedFrameless.Text = '' then iNonDovetail := 0 else iNonDovetail := StrToInt(edNonDovetailDrawers_FramedFrameless.Text);
  if edDovetailDrawers_FramedFrameless.Text = '' then iDovetail := 0 else iDovetail := StrToInt(edDovetailDrawers_FramedFrameless.Text);
  iTotal := iNonDovetail + iDovetail;
  edDrawerBoxes_FramedFrameless_Calc.Text := IntToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edDrawerFacesInHouse_CNExit(Sender: TObject);
begin
  DoEdgeBandYellowCalcCN;
end;

procedure TfrmPartsQtyDataEntry.edDrawerFacesInHouse_FExit(Sender: TObject);
begin
  //inherited;
  DoEdgeBandYellowCalc;
end;

procedure TfrmPartsQtyDataEntry.edDrawerFacesInHouse_FramedFramelessExit(
  Sender: TObject);
begin
  DoEdgeBandYellowCalcFramedFrameless;
end;

procedure TfrmPartsQtyDataEntry.edDrawerFacesInHouse_WOExit(Sender: TObject);
begin
  DoEdgeBandYellowCalcWO;
end;

procedure TfrmPartsQtyDataEntry.edInHouseDoorsDrawers_CalcExit(Sender: TObject);
var
  iDoors, iDrawers, iTotal : Integer;
begin
  //inherited;
  if edDoors_F.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors_F.Text);
  if edDoorsInHouse_F.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDoorsInHouse_F.Text);
  iTotal := iDoors + iDrawers;
  edTotalDoorsFrameless_Calc.Text := IntToStr(iTotal);
  DoEdgeBandYellowCalc;
end;

procedure TfrmPartsQtyDataEntry.ActualCompletePost;
begin
  Screen.Cursor := crSQLWait;
  try
    if cbFinalPost.Checked then
    begin
      datJobInfo.Edit;
      datJobInfo.FieldByName('FinalTaskPostBy').AsString := gasBinder.UserID;
      datJobInfo.FieldByName('FinalTaskPostDate').AsDateTime := Now();
      datJobInfo.Post;
    end;
  finally
    SetupStage;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPartsQtyDataEntry.FilterWoodOptions(const aFilter: String);
begin
  if Length(aFilter) = 0 then
  begin
    cdsCIParts.Filtered := False;
    datCIPartsQty.Filtered := False;
  end
  else
  begin
    cdsCIParts.Filter := 'Category = '+QuotedStr(aFilter);
    cdsCIParts.Filtered := True;
    datCIPartsQty.Filter := 'Category = '+QuotedStr(aFilter);
    datCIPartsQty.Filtered := True;
  end;
end;

procedure TfrmPartsQtyDataEntry.FinalPost(Sender: TObject);
var
  bFinal: boolean;
begin
  cbFinalPost.OnClick := nil;

  bFinal := cbFinalPost.Checked;

  begin
    if bFinal then
    begin
      if (MessageDlg('Final Entry Complete.  Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      begin
        ActualCompletePost;
        bFinal := True;
      end
      else
        bFinal := False;
    end
    else
    begin
      if (MessageDlg('Edit Final Entry.  Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      begin
        ActualInCompletePost;
        bFinal := False
      end
      else
        bFinal := True;
    end;
  end;

  pcConstruction.Enabled := not(bFinal);
  StyleEdits(pcConstruction.Enabled);
//pnlRight.Enabled := not(bFinal);
//  grdJobFinishes.Enabled := not(bFinal);
  tvJobFinishes.OptionsView.NewItemRow := not(bFinal);

  tvCIPartsQty.OptionsData.Editing := not(bFinal);
  tvPPartsQty.OptionsData.Editing := not(bFinal);
  tvSHPartsQty.OptionsData.Editing := not(bFinal);
  tvMTPartsQty.OptionsData.Editing := not(bFinal);
  btnImport.Enabled := not(bFinal) and bHasCabVision;

  cbFinalPost.Checked := bFinal;
//  pnlFinal.Repaint;
  cbFinalPost.OnClick := FinalPost;
end;

procedure TfrmPartsQtyDataEntry.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  //inherited;
  if datJobInfo.State in [dsInsert, dsEdit] then datJobInfo.Post;
  if btnPostTasks.Enabled then PostTasks(False);
  FreeandNil(FInsertedLaborIDs);
  FreeandNil(FModifiedLaborIDs);
end;

procedure TfrmPartsQtyDataEntry.FormShow(Sender: TObject);
var
  I: Integer;
begin
  //inherited;
  btnBridge.Visible := ((gasBinder.UserID = 'DavidT') or (gasBinder.UserID = 'Mitchell') or (gasBinder.UserID = 'Paul'));

  tsChangeLog.TabVisible :=
    ((gasBinder.UserID = 'DavidT') or (gasBinder.UserID = 'Mitchell') or (gasBinder.UserID = 'Paul') or (gasBinder.UserID = 'MichaelT'));

  stStage.Caption := 'Stage: '+FStage;

  pcQty.ActivePageIndex := 0;

  OpenDataSets;
//  AppLog.msg := 'Open Data Sets';
  lblJobnum.Hint := 'Job ID: '+IntToStr(FJobID);
  lblJobnum.ShowHint := True;

  UpdateLastLoggin(FJobID);
  // Assign Procedure to TcxTextEdit OnEditValueChanged event.
  for I := 0 to ComponentCount - 1 do
  begin
    if ((components[i] is TcxTextEdit)) and (TcxTextEdit(components[i]).Tag <> 0) then
    begin
      TcxTextEdit(components[i]).Properties.OnEditValueChanged := EditValueChange;
      TcxTextEdit(components[i]).OnEnter := EnterPartID;
    end;
  end;
  tvPPartsQtyPartID.RepositoryItem := cxEditRepository1.Items[0];
end;

procedure TfrmPartsQtyDataEntry.GetConstructionType;
begin
  FConstructionTypeID := 1;   //Framed

  if AnsiContainsText(qryJobData.FieldbyName('Construction_Type').AsString,'Frameless') then
    FConstructionTypeID := 2; //Euro

  if AnsiContainsText(qryJobData.FieldbyName('Construction_Type').AsString,'Closet') then
    FConstructionTypeID := 3; //Closet

  if AnsiContainsText(qryJobData.FieldbyName('Construction_Type').AsString,'Design Project') then
    FConstructionTypeID := 4; //Design Project

  if AnsiContainsText(qryJobData.FieldbyName('Construction_Type').AsString,'Closet New') then
    FConstructionTypeID := 5; //Closet New

  if AnsiContainsText(qryJobData.FieldbyName('Construction_Type').AsString,'Work') then
    FConstructionTypeID := 6; //Work Orders

  if AnsiContainsText(qryJobData.FieldbyName('Construction_Type').AsString,'Framed')  and
      AnsiContainsText(qryJobData.FieldbyName('Construction_Type').AsString,'Frameless') then
    FConstructionTypeID := 7; //Framed / Frameless

  tsFramed.TabVisible := False;
  tsFrameless.TabVisible := False;
  tsCloset.TabVisible := False;
  tsClosetNew.TabVisible := False;
  tsDesignProject.TabVisible := False;
  tsWorkOrder.TabVisible := False;
  tsFramedFrameless.TabVisible := False;

  tvJobFinishesCabsYellow.Visible := False;
  tvJobFinishesAppliedSlabs.Visible := False;
  tvJobFinishesCabs.Visible := False;
  tvJobFinishesCustomJobFootage.Visible := False;
  tvJobFinishesLoosePanels.Visible := False;

  // Only Show if Euro/Frameless
  tvJobFinishesDBColumn112AppliedSlabs.Visible := FConstructionTypeID = 2;
  tvJobFinishesDBColumn34AppliedSlabs.Visible := FConstructionTypeID = 2;

  case FConstructionTypeID of
    1: begin                              //Framed
      tsFramed.TabVisible := True;
      pcConstruction.ActivePage := tsFramed;
      pnlLoggedIn.Parent := pnlFramed;
      FPartTypeID := 5;
      tvJobFinishesCustomJobFootage.Visible := True;
      tvJobFinishesCabs.Visible := True;
    end;

    2: begin                              //Euro
      tsFrameless.TabVisible := True;
      pcConstruction.ActivePage := tsFrameless;
      pnlLoggedIn.Parent := pnlFrameless;
      FPartTypeID := 6;
      tvJobFinishesCustomJobFootage.Visible := True;
      tvJobFinishesCabsYellow.Visible := True;
      tvJobFinishesLoosePanels.Visible := True;
      tvJobFinishesAppliedSlabs.Visible := True;
    end;

    3: begin                              //Closet
      tsCloset.TabVisible := True;
      pcConstruction.ActivePage := tsCloset;
      pnlLoggedIn.Parent := pnlCloset;
      FPartTypeID := 4;
      tvJobFinishesCabsYellow.Visible := True;
    end;

    4: begin                              //Design Project
      tsDesignProject.TabVisible := True;
      pcConstruction.ActivePage := tsDesignProject;
      pnlLoggedIn.Parent := tsDesignProject;
      FPartTypeID := 11;
      tvJobFinishesDoors.Visible := False;
      tvJobFinishesDrawerFaces.Visible := False;
      tvJobFinishesPullOuts.Visible := False;
      tvJobFinishesAppliedSlabs.Visible := False;
      tvJobFinishesMoldings.Visible := False;
    end;

    5: begin                              //Closet New
      tsClosetNew.TabVisible := True;
      pcConstruction.ActivePage := tsClosetNew;
      pnlLoggedIn.Parent := pnlClosetNew;
      FPartTypeID := 4;
      tvJobFinishesCabsYellow.Visible := True;
    end;

    6: begin                              //Work order
      tsWorkOrder.TabVisible := True;
      pcConstruction.ActivePage := tsWorkOrder;
      pnlLoggedIn.Parent := pnlWorkOrder;
      FPartTypeID := 12;
      tvJobFinishesCabsYellow.Visible := True;
    end;

    7: begin                              //Framed Frameless
      tsFramedFrameless.TabVisible := True;
      pcConstruction.ActivePage := tsFramedFrameless;
      pnlLoggedIn.Parent := pnlShared;
      FPartTypeID := 13;
      tvJobFinishesCustomJobFootage.Visible := True;
      tvJobFinishesCabs.Visible := True;
      tvJobFinishesCabsYellow.Visible := True;
      tvJobFinishesLoosePanels.Visible := True;
      tvJobFinishesAppliedSlabs.Visible := True;
    end;
  end;

  pcConstruction.HideTabs := True;
end;

function TfrmPartsQtyDataEntry.HasCabinetVision(const aJobID: integer): boolean;
begin
  Screen.Cursor := crSQLWait;
  Result := False;
  qryHasCabVision.Close;
  qryHasCabVision.Parameters.ParamByName('JobID').Value := aJobID;
  qryHasCabVision.Open;
  Result := (qryHasCabVision.RecordCount = 1) and (qryHasCabVision.FieldByName('ImportAvailable').AsInteger > 0);
  qryHasCabVision.Close;
  Screen.Cursor := crDefault;
end;

procedure TfrmPartsQtyDataEntry.lblTotalCabsDblClick(Sender: TObject);
begin
  //inherited;
  FPartID := TLabel(Sender).Tag;
  ShowBridge(FPartID);
end;

procedure TfrmPartsQtyDataEntry.EditValueChange(Sender: TObject);
var
  rQty: real;
begin

  rQty := StrToFloatDef(TcxTextEdit(Sender).Text,0);

  if cdsCTParts.Locate('PartID',TcxTextEdit(Sender).Tag,[]) then
  begin
    if (cdsCTParts.FieldByName('MaxValue').AsFloat <> 0) and
       (rQty > cdsCTParts.FieldByName('MaxValue').AsFloat) then
    begin
      if (MessageDlg('You entered '+TcxTextEdit(Sender).Text+'.  Continue? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
      begin
        SetPartFocus(TcxTextEdit(Sender).Tag);
        Exit;
      end;
    end;
  end;

  SaveValue(TcxTextEdit(Sender).Tag,TcxTextEdit(Sender).Text);
end;

procedure TfrmPartsQtyDataEntry.edNonDovetailDrawersExit(Sender: TObject);
var iNonDovetail, iDovetail, iTotal : Integer;
begin
  //inherited;
  if (edDovetailDrawers.EditingValue <> '') then
  begin
    if (edDovetailDrawers.EditingValue > 0) then cbPreFinished.Checked := True
    else cbPreFinished.Checked := False;
  end;
  if edNonDovetailDrawers.Text = '' then iNonDovetail := 0 else iNonDovetail := StrToInt(edNonDovetailDrawers.Text);
  if edDovetailDrawers.Text = '' then iDovetail := 0 else iDovetail := StrToInt(edDovetailDrawers.Text);
  iTotal := iNonDovetail + iDovetail;
  edDrawerBoxes_Calc.Text := IntToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edNonDovetailDrawers_CNExit(Sender: TObject);
var
  iNonDovetail, iDovetail, iTotal : Integer;
begin
  if (edDovetailDrawers_CN.EditingValue <> '') then begin
  if (edDovetailDrawers_CN.EditingValue > 0) then cbPreFinished_CN.Checked := True else cbPreFinished_CN.Checked := False;
  end;

  if edNonDovetailDrawers_CN.Text = '' then iNonDovetail := 0 else iNonDovetail := StrToInt(edNonDovetailDrawers_CN.Text);
  if edDovetailDrawers_CN.Text = '' then iDovetail := 0 else iDovetail := StrToInt(edDovetailDrawers_CN.Text);
  iTotal := iNonDovetail + iDovetail;
  edDrawerBoxes_CN_Calc.Text := IntToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edNonDovetailDrawers_FExit(Sender: TObject);
var
  iNonDovetail, iDovetail, iTotal : Integer;
begin
  if (edDovetailDrawers_F.EditingValue <> '') then
  begin
    if (edDovetailDrawers_F.EditingValue > 0) then cbPreFinished_F.Checked := True else cbPreFinished_F.Checked := False;
  end;

  if edNonDovetailDrawers_F.Text = '' then iNonDovetail := 0 else iNonDovetail := StrToInt(edNonDovetailDrawers_F.Text);
  if edDovetailDrawers_F.Text = '' then iDovetail := 0 else iDovetail := StrToInt(edDovetailDrawers_F.Text);
  iTotal := iNonDovetail + iDovetail;
  edDrawerBoxes_F_Calc.Text := IntToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edNonDovetailDrawers_FramedFramelessExit(
  Sender: TObject);
var
  iNonDovetail, iDovetail, iTotal : Integer;
begin
  if (edNonDovetailDrawers_FramedFrameless.EditingValue <> '') then
  begin
    if (edNonDovetailDrawers_FramedFrameless.EditingValue > 0) then cbPreFinished_F.Checked := True else cbPreFinished_FramedFrameless.Checked := False;
  end;

  if edNonDovetailDrawers_FramedFrameless.Text = '' then iNonDovetail := 0 else iNonDovetail := StrToInt(edNonDovetailDrawers_FramedFrameless.Text);
  if edDovetailDrawers_FramedFrameless.Text = '' then iDovetail := 0 else iDovetail := StrToInt(edDovetailDrawers_FramedFrameless.Text);
  iTotal := iNonDovetail + iDovetail;
  edDrawerBoxes_FramedFrameless_Calc.Text := IntToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edNonDovetailDrawers_WOExit(Sender: TObject);
var
  iNonDovetail, iDovetail, iTotal : Integer;
begin
//  if (edDovetailDrawers_WO.EditingValue <> '') then
//  begin
//    if (edDovetailDrawers_WO.EditingValue > 0) then cbPreFinished_WO.Checked := True else cbPreFinished_WO.Checked := False;
//  end;
//
  if edNonDovetailDrawers_WO.Text = '' then iNonDovetail := 0 else iNonDovetail := StrToInt(edNonDovetailDrawers_WO.Text);
  if edDovetailDrawers_WO.Text = '' then iDovetail := 0 else iDovetail := StrToInt(edDovetailDrawers_WO.Text);
  iTotal := iNonDovetail + iDovetail;
  edDrawerBoxes_WO_Calc.Text := IntToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edNumofCabsGrey_FramedFramelessExit(
  Sender: TObject);
var
  iTotal, iYellow, iGrey : Integer;
begin
  //inherited;
  if edNumofCabsYellow_FramedFrameless.Text = '' then iYellow := 0 else iYellow := StrToInt(edNumofCabsYellow_FramedFrameless.Text);
  if edNumofCabsGrey_FramedFrameless.Text = '' then iGrey := 0 else iGrey := StrToInt(edNumofCabsGrey_FramedFrameless.Text);
  iTotal := iYellow + iGrey;
  edNumofCabsFrameless_FramedFrameless_Calc.Text := IntToStr(iTotal);

  edEdgeGrey_FramedFrameless_Calc.Text := IntToStr(iGrey * 6);

  DoEdgeBandYellowCalcFramedFrameless;
end;

procedure TfrmPartsQtyDataEntry.edNumofCabsYellow_CNExit(Sender: TObject);
var
  iTotal, iYellow, iGrey : Integer;
begin
  //inherited;
  if edNumofCabsYellow_CN.Text = '' then iYellow := 0 else iYellow := StrToInt(edNumofCabsYellow_CN.Text);
  if edNumofCabsGrey_CN.Text = '' then iGrey := 0 else iGrey := StrToInt(edNumofCabsGrey_CN.Text);
  iTotal := iYellow + iGrey;
  edNumofCabs_CN_Calc.Text := IntToStr(iTotal);

  edEdgeGrey_CN_Calc.Text := IntToStr(iGrey * 6);

  DoEdgeBandYellowCalcCN;
end;

procedure TfrmPartsQtyDataEntry.edNumofCabsYellow_FExit(Sender: TObject);
var
  iTotal, iYellow, iGrey : Integer;
begin
  //inherited;
  if edNumofCabsYellow_F.Text = '' then iYellow := 0 else iYellow := StrToInt(edNumofCabsYellow_F.Text);
  if edNumofCabsGrey_F.Text = '' then iGrey := 0 else iGrey := StrToInt(edNumofCabsGrey_F.Text);
  iTotal := iYellow + iGrey;
  edNumofCabs_F_Calc.Text := IntToStr(iTotal);

  edEdgeGrey_F_Calc.Text := IntToStr(iGrey * 6);

  DoEdgeBandYellowCalc;
end;

procedure TfrmPartsQtyDataEntry.edNumofCabsYellow_FramedFramelessExit(
  Sender: TObject);
var
  iTotal, iYellow, iGrey : Integer;
begin
  //inherited;
  if edNumofCabsYellow_FramedFrameless.Text = '' then iYellow := 0 else iYellow := StrToInt(edNumofCabsYellow_FramedFrameless.Text);
  if edNumofCabsGrey_FramedFrameless.Text = '' then iGrey := 0 else iGrey := StrToInt(edNumofCabsGrey_FramedFrameless.Text);
  iTotal := iYellow + iGrey;
  edNumofCabsFrameless_FramedFrameless_Calc.Text := IntToStr(iTotal);

  edEdgeGrey_FramedFrameless_Calc.Text := IntToStr(iGrey * 6);

  DoEdgeBandYellowCalcFramedFrameless;
end;

procedure TfrmPartsQtyDataEntry.edNumofCabsYellow_WOExit(Sender: TObject);
var
  iTotal, iYellow, iGrey : Integer;
begin
  //inherited;
  if edNumofCabsYellow_WO.Text = '' then iYellow := 0 else iYellow := StrToInt(edNumofCabsYellow_WO.Text);
  if edNumofCabsGrey_WO.Text = '' then iGrey := 0 else iGrey := StrToInt(edNumofCabsGrey_WO.Text);
  iTotal := iYellow + iGrey;
  edNumofCabs_WO_Calc.Text := IntToStr(iTotal);

  edEdgeGrey_WO_Calc.Text := IntToStr(iGrey * 6);

  DoEdgeBandYellowCalcWO;
end;

procedure TfrmPartsQtyDataEntry.edShakerDoorsInHouseExit(Sender: TObject);
var
  iTotal, iTotal2, iDoors, iDFInHouse, iTotalAres : Integer;
begin
  //inherited;
  if edShakerDoorsInHouse.Text = '' then iDoors := 0 else iDoors := StrToInt(edShakerDoorsInHouse.Text);
  if edShakerDFInHouse.Text = '' then iDFInHouse := 0 else iDFInHouse := StrToInt(edShakerDFInHouse.Text);
  iTotal := iDoors + iDFInHouse;
  edTotalShakerInHouse_Calc.Text := IntToStr(iTotal);

  if edClosetTotalAres_Calc.Text = '' then iTotalAres := 0 else iTotalAres := StrToInt(edClosetTotalAres_Calc.Text);
  iTotal2 := (iTotal*10) + (iTotalAres*4);
  edTotalEdgeband_Calc.Text := IntToStr(iTotal2)
end;

procedure TfrmPartsQtyDataEntry.edSheetSqFootGrayPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  if edSheetSqFootGray.Text <> '' then edSheetCount_FCALC.Text := FloatToStr(StrToFloat(edSheetSqFootGray.Text)/32) else edSheetCount_FCALC.Text :='0';
end;

procedure TfrmPartsQtyDataEntry.edSheetSqFootGray_FramedFramelessPropertiesValidate(
  Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption;
  var Error: Boolean);
begin
  if edSheetSqFootGray_FramedFrameless.Text <> '' then edSheetCountGray_FramedFrameless_Calc.Text := FloatToStr(StrToFloat(edSheetSqFootGray_FramedFrameless.Text)/32) else edSheetCount_FCALC.Text :='0';
end;

procedure TfrmPartsQtyDataEntry.edSheetSqFootPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
   if edSheetSqFoot.Text <> '' then edClosetTotalSheetCALC.Text := FloatToStr(StrToFloat(edSheetSqFoot.Text)/32) else edClosetTotalSheetCALC.Text := '0';
end;

procedure TfrmPartsQtyDataEntry.edSheetSqFootYellowPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
   if edSheetSqFootYellow.Text <> '' then edSheetCount2CALC.Text := FloatToStr(StrToFloat(edSheetSqFootYellow.Text)/32) else edSheetCount2CALC.Text := '0';
end;

procedure TfrmPartsQtyDataEntry.edSheetSqFtYellowCNPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
   if edSheetSqFtYellowCN.Text <> '' then
    edSheetCount2_CNCALC.Text := FloatToStr(StrToFloat(edSheetSqFtYellowCN.Text)/32) else edSheetCount2_CNCALC.Text := '0';
end;

procedure TfrmPartsQtyDataEntry.edSheetSqFtYellowPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
   if edSheetSqFtYellow.Text <> '' then edSheetCount2_FCALC.Text := FloatToStr(StrToFloat(edSheetSqFtYellow.Text)/32) else edSheetCount2_FCALC.Text := '0';
end;

procedure TfrmPartsQtyDataEntry.edSheetSqFtYellow_FramedFramelessPropertiesValidate(
  Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption;
  var Error: Boolean);
begin
   if edSheetSqFtYellow_FramedFrameless.Text <> '' then
    edSheetCountYellow_FramedFrameless_CALC.Text := FloatToStr(StrToFloat(edSheetSqFtYellow_FramedFrameless.Text)/32)
   else edSheetCountYellow_FramedFrameless_CALC.Text := '0';
end;

procedure TfrmPartsQtyDataEntry.edShelvesExit(Sender: TObject);
var
  iTotal: real;
  iShelves, iTotalDoorsDrawers: integer;
begin
  //inherited;
  if edShelves.Text = '' then iShelves := 0 else iShelves := StrToInt(edShelves.Text);
  if edInHouseDoorsDrawers_Calc.Text = '' then iTotalDoorsDrawers := 0 else iTotalDoorsDrawers := StrToInt(edInHouseDoorsDrawers_Calc.Text);
  iTotal :=  (iTotalDoorsDrawers * 4) + iShelves;
  edInHouseDoorsDrawersShelves_Calc.Text := FloatToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edShelves_CNExit(Sender: TObject);
var
  iTotal: real;
  iShelves: integer;
begin
  //inherited;
  if edShelves_CN.Text = '' then iShelves := 0 else iShelves := StrToInt(edShelves_CN.Text);
  iTotal := iShelves / 8;
  edSheetCountShelves_CN_Calc.Text := FloatToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edShelves_FExit(Sender: TObject);
var
  iTotal: real;
  iShelves: integer;
begin
  //inherited;
  if edShelves_F.Text = '' then iShelves := 0 else iShelves := StrToInt(edShelves_F.Text);
  iTotal := iShelves / 8;
  edSheetCountShelves_F_Calc.Text := FloatToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edShelvesFramed_FramedFramelessExit(
  Sender: TObject);
var
  iTotal: real;
  iShelves, iTotalDoorsDrawers: integer;
begin
  //inherited;
  if edShelvesFramed_FramedFrameless.Text = '' then iShelves := 0 else iShelves := StrToInt(edShelvesFramed_FramedFrameless.Text);
  if edInHouseDoorsDrawers_FramedFrameless_Calc.Text = '' then
    iTotalDoorsDrawers := 0 else iTotalDoorsDrawers := StrToInt(edInHouseDoorsDrawers_FramedFrameless_Calc.Text);
  iTotal :=  (iTotalDoorsDrawers * 4) + iShelves;
  edInHouseDoorsDrawersShelves_FrameFrameless_Calc.Text := FloatToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edShelvesFrameless_FramedFramelessExit(Sender: TObject);
var
  iTotal: real;
  iShelves: integer;
begin
  //inherited;
  if edShelvesFrameless_FramedFrameless.Text = '' then iShelves := 0 else iShelves := StrToInt(edShelvesFrameless_FramedFrameless.Text);
  iTotal := iShelves / 8;
  edSheetCountShelves_FramedFrameless_Calc.Text := FloatToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edShelves_WOExit(Sender: TObject);
var
  iTotal: real;
  iShelves: integer;
begin
  //inherited;
  if edShelves_WO.Text = '' then iShelves := 0 else iShelves := StrToInt(edShelves_WO.Text);
  iTotal := iShelves / 8;
  edSheetCountShelves_WO_Calc.Text := FloatToStr(iTotal);
end;

procedure TfrmPartsQtyDataEntry.edTotalLF_FramelessKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  //inherited;
  if Key = VK_Return then key := VK_Tab;
end;

procedure TfrmPartsQtyDataEntry.EnterPartID(Sender: TObject);
begin
  FPartID := TcxTextEdit(Sender).Tag;
end;

procedure TfrmPartsQtyDataEntry.EstimatePost(Sender: TObject);
var
  bEstimate: boolean;
begin
  cbEstimate.OnClick := nil;
  bEstimate := cbEstimate.Checked;

  if bEstimate then
  begin
    if (MessageDlg('Estimate Complete.  Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      EstimateCompletePost;
      bEstimate := True;
    end
    else
      bEstimate := False;
  end
  else
  begin
    if (not(cbFinalPost.Checked)) and (not(cbClearEstimate.Checked)) then
    begin
      if (MessageDlg('Edit Estimate.  Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      begin
        EstimateInCompletePost;
        bEstimate := False;
      end
      else
      begin
        bEstimate := True;
      end;
    end;
  end;

  cbClearEstimate.Enabled := bEstimate = True;

  pcConstruction.Enabled := not(bEstimate);
  StyleEdits(pcConstruction.Enabled);
//pnlRight.Enabled := not(bEstimate);
//  grdJobFinishes.Enabled := not(bEstimate);
  tvJobFinishes.OptionsView.NewItemRow := not(bEstimate);

  tvCIPartsQty.OptionsData.Editing := not(bEstimate);
  tvPPartsQty.OptionsData.Editing := not(bEstimate);
  tvSHPartsQty.OptionsData.Editing := not(bEstimate);
  tvMTPartsQty.OptionsData.Editing := not(bEstimate);

  cbEstimate.Checked := bEstimate;
//  pnlEstimate.Repaint;

  cbEstimate.OnClick := EstimatePost;
end;

procedure TfrmPartsQtyDataEntry.EstimateCompletePost;
begin
  Screen.Cursor := crSQLWait;
  try
    if cbEstimate.Checked then
    begin
      datJobInfo.Edit;
      datJobInfo.FieldByName('EstimateCompleteBy').AsString := gasBinder.UserID;
      datJobInfo.FieldByName('EstimateCompleteDate').AsDateTime := Now();
      datJobInfo.Post;
    end;

    if (not(cbClearEstimate.Checked) and not(cbFinalPost.Checked)) then
    begin
      pcConstruction.Enabled := True;
      StyleEdits(pcConstruction.Enabled);
//    pnlRight.Enabled := True;
//    grdJobFinishes.Enabled := True;
      tvJobFinishes.OptionsView.NewItemRow := True;
      tvCIPartsQty.OptionsData.Editing := True;
      tvPPartsQty.OptionsData.Editing := True;
      tvSHPartsQty.OptionsData.Editing := True;
      tvMTPartsQty.OptionsData.Editing := True;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPartsQtyDataEntry.EstimateInCompletePost;
begin
  Screen.Cursor := crSQLWait;
  try
    datJobInfo.Edit;
    datJobInfo.FieldByName('EstimateCompleteBy').AsString := 'Incomplete';
    datJobInfo.FieldByName('EstimateCompleteDate').AsDateTime := Now();
    datJobInfo.Post;

    if (not(cbClearEstimate.Checked) and not(cbFinalPost.Checked)) then
    begin
      pcConstruction.Enabled := True;
      StyleEdits(pcConstruction.Enabled);
//      pnlRight.Enabled := True;
//      grdJobFinishes.Enabled := True;
      tvJobFinishes.OptionsView.NewItemRow := True;
      tvCIPartsQty.OptionsData.Editing := True;
      tvPPartsQty.OptionsData.Editing := True;
      tvSHPartsQty.OptionsData.Editing := True;
      tvMTPartsQty.OptionsData.Editing := True;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPartsQtyDataEntry.OpenDataSets;
begin
  {$region 'Open Datasets' }

  qryJobData.Close;
  qryJobData.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobData.Open;
  if qryJobData.RecordCount = 1 then
   bHasShipped := qryJobData.FieldByName('HasShipped').AsBoolean;

  pnlSection2.Caption := '(2) Finish Quantities';
  if Length(qryJobData.FieldByName('Finish_Type').AsString) > 0 then
    pnlSection2.Caption := pnlSection2.Caption + '      - Finish Type: ' + qryJobData.FieldByName('Finish_Type').AsString;

  if Length(qryJobData.FieldByName('Wood_Type_Final').AsString) > 0 then
    pnlSection2.Caption := pnlSection2.Caption + '      - Wood Type: ' + qryJobData.FieldByName('Wood_Type_Final').AsString;

  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datJobInfo.Open;
  if datJobInfo.RecordCount = 0 then
  begin
    datJobInfo.Insert;
    datJobInfo.Post;
    datJobInfo.Close;
    datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
    datJobInfo.Open;
  end;

  bHasCompletedTasks := False;
  qryHasCompleteTasks.Close;
  qryHasCompleteTasks.Parameters.ParamByName('JobID').Value := FJobID;
  qryHasCompleteTasks.Open;
  if qryHasCompleteTasks.RecordCount = 1 then
   bHasCompletedTasks := qryHasCompleteTasks.FieldByName('HasCompletedTasks').AsBoolean;
  qryHasCompleteTasks.Close;

  SetupStage;

  GetConstructionType;

  {$region 'Custom Items'}
  cdsCIParts.Close;
  qryCIParts.Parameters.ParamByName('ConstructionTypeID').Value := FConstructionTypeID;
  cdsCIParts.Open;

  datCIPartsQty.Close;
  datCIPartsQty.Parameters.ParamByName('JobID').Value := FJobID;
  datCIPartsQty.Open;

  qryCITasksQty.Close;
  qryCITasksQty.Parameters.ParamByName('JobID').Value := FJobID;
  qryCITasksQty.Open;
  {$endregion}

  {$region 'Special Hardware'}
  cdsSHParts.Close;
  qrySHParts.Parameters.ParamByName('ConstructionTypeID').Value := FConstructionTypeID;
  cdsSHParts.Open;

  datSHPartsQty.Close;
  datSHPartsQty.Parameters.ParamByName('JobID').Value := FJobID;
  datSHPartsQty.Open;

  qrySHTasksQty.Close;
  qrySHTasksQty.Parameters.ParamByName('JobID').Value := FJobID;
  qrySHTasksQty.Open;
  {$endregion}

  {$region 'Construction Part'}
  cdsCTParts.Close;
  qryCTParts.Parameters.ParamByName('ConstructionTypeID').Value := FConstructionTypeID;
  cdsCTParts.Open;

  datCTPartsQty.Close;
  datCTPartsQty.Parameters.ParamByName('ConstructionTypeID').Value := FConstructionTypeID;
  datCTPartsQty.Parameters.ParamByName('PartTypeID').Value := FPartTypeID;
  datCTPartsQty.Parameters.ParamByName('JobID').Value := FJobID;
  datCTPartsQty.Open;

 
  if datCTPartsQty.Locate('Part','Fixed Part Qty',[loPartialKey]) <> True then
  begin
    if FConstructionTypeID = 1 then
    begin
      ADOCommand1.CommandText := 'INSERT INTO _MfgPartsQty (JobID, PartID, TotalPartQty) VALUES ('+IntToStr(FJobID)+', ''1127'', ''1'')';
      ADOCommand1.Execute;
    end;

    if FConstructionTypeID = 2 then
    begin
      ADOCommand1.CommandText := 'INSERT INTO _MfgPartsQty (JobID, PartID, TotalPartQty) VALUES ('+IntToStr(FJobID)+', ''1128'', ''1'')';
      ADOCommand1.Execute;
    end;

    if FConstructionTypeID = 7 then
    begin
      ADOCommand1.CommandText := 'INSERT INTO _MfgPartsQty (JobID, PartID, TotalPartQty) VALUES ('+IntToStr(FJobID)+', ''2099'', ''1'')';
      ADOCommand1.Execute;
    end;
  end;

  cdsCTTasksQty.Close;
  datCTTasksQty.Parameters.ParamByName('JobID').Value := FJobID;
  cdsCTTasksQty.Open;
  {$endregion}

  {$region 'Finishes'}
  cdsFParts.Close;
  qryFParts.Parameters.ParamByName('ConstructionTypeID').Value := FConstructionTypeID;
  cdsFParts.Open;

  cdsFPartsQty.Close;
  datFPartsQty.Parameters.ParamByName('JobID').Value := FJobID;
  cdsFPartsQty.Open;

  cdsFTasksQty.Close;
  datFTasksQty.Parameters.ParamByName('JobID').Value := FJobID;
  cdsFTasksQty.Open;

  cdsJobFinishes.Close;
  qryJobFinishes.Parameters.ParamByName('JobID').Value := FJobID;
  cdsJobFinishes.Open;

  cdsFinishes.Close;
  cdsFinishes.Open;
  {$endregion}

  {$region 'Misc Tasks'}
  cdsMTParts.Close;
  qryMTParts.Parameters.ParamByName('ConstructionTypeID').Value := FConstructionTypeID;
  cdsMTParts.Open;

  datMTPartsQty.Close;
  datMTPartsQty.Parameters.ParamByName('JobID').Value := FJobID;
  datMTPartsQty.Open;

  qryMTTasksQty.Close;
  qryMTTasksQty.Parameters.ParamByName('JobID').Value := FJobID;
  qryMTTasksQty.Open;
  {$endregion}

  {$region 'Panels'}
  cdsPParts.Close;
  qryPParts.Parameters.ParamByName('ConstructionTypeID').Value := FConstructionTypeID;
  cdsPParts.Open;

  datPPartsQty.Close;
  datPPartsQty.Parameters.ParamByName('JobID').Value := FJobID;
  datPPartsQty.Open;

  qryPTasksQty.Close;
  qryPTasksQty.Parameters.ParamByName('JobID').Value := FJobID;
  qryPTasksQty.Open;

  qryPPartsValid.Close;
  qryPPartsValid.Parameters.ParamByName('ConstructionTypeID').Value := FConstructionTypeID;
  qryPPartsValid.Open;
  {$endregion}

  datTasks.Close;
  datTasks.Parameters.ParamByName('JobID').Value := FJobID;
  datTasks.Open;

  datChangeLog.Close;
  datChangeLog.Open;

  qryPartsTasks.Close;
  qryPartsTasks.Open;

  {$endregion}
end;

procedure TfrmPartsQtyDataEntry.pcQtyChange(Sender: TObject);
begin
  //inherited;

  btnPostTasks.Enabled    := (pcQty.ActivePageIndex = 0) and not(bHasShipped);
  btnPrintTasks.Enabled   := pcQty.ActivePageIndex = 1;
  sepPrint.Enabled        := pcQty.ActivePageIndex = 1;
  sepBridge.Enabled       := pcQty.ActivePageIndex = 1;
  PCTExpandAll1.Enabled   := pcQty.ActivePageIndex = 1;
  PCTCollapseAll1.Enabled := pcQty.ActivePageIndex = 1;
end;

procedure TfrmPartsQtyDataEntry.pcWoodOptionsClick(Sender: TObject);
begin
  //inherited;
  case pcWoodOptions.ActivePageIndex of
  0: FilterWoodOptions('');
  1: FilterWoodOptions('Wood Stuff');
  2: FilterWoodOptions('Wine Stuff');
  end;
end;

procedure TfrmPartsQtyDataEntry.PostChanges;
begin
  tbPCT.SetFocus;
  if datCTPartsQty.State IN [dsEdit, dsInsert] then datCTPartsQty.Post;
  if datSHPartsQty.State IN [dsEdit, dsInsert] then datSHPartsQty.Post;
  if datCIPartsQty.State IN [dsEdit, dsInsert] then datCIPartsQty.Post;
  if datFPartsQty.State  IN [dsEdit, dsInsert] then datFPartsQty.Post;
  if datMTPartsQty.State IN [dsEdit, dsInsert] then datMTPartsQty.Post;
  if datPPartsQty.State  IN [dsEdit, dsInsert] then datPPartsQty.Post;
//  AppLog.msg := 'Parts datasets posted';
end;

procedure TfrmPartsQtyDataEntry.PostTasks(const aQuiet: boolean);
var
  frmJobTasks : TfrmJobTasks;
begin
//  AppLog.msg := 'Begin Post Tasks';
  if FInsertedLaborIDs = nil then
  begin
    FInsertedLaborIDs := TStringList.Create;
//    AppLog.msg := 'FInsertedLaborIDs created';
    FInsertedLaborIDs.Sorted := True;
    FInsertedLaborIDs.Duplicates := dupIgnore;
  end;
  if FModifiedLaborIDs = nil then
  begin
    FModifiedLaborIDs := TStringList.Create;
//    AppLog.msg := 'FModifiedLaborID created';
    FModifiedLaborIDs.Sorted := True;
    FModifiedLaborIDs.Duplicates := dupIgnore;
  end;

  PostChanges;

//  UpdateSpecialHardwareTasks;
//  UpdateCustomTasks;
//  UpdateConstructionTasks;
  UpdateFinishTasks;

  UpdateTasks(datSHPartsQty,datSHTasksQty,cdsSHTasksQty);  // Special
  UpdateTasks(datCIPartsQty,datCITasksQty,cdsCITasksQty);  // Wood
  UpdateTasks(datCTPartsQty,datCTTasksQty,cdsCTTasksQty);  //
  UpdateTasks(datMTPartsQty,datMTTasksQty,cdsMTTasksQty);  // Misc
  UpdateTasks(datPPartsQty, datPTasksQty, cdsPTasksQty);   // Panels

  //  UpdateTasks(datFPartsQty, datFTasksQty, cdsFTasksQty);

//  if (cdsCTTasksQty.ChangeCount + cdsSHTasksQty.ChangeCount
//    + cdsCITasksQty.ChangeCount + cdsFTasksQty.ChangeCount
//      + cdsMTTasksQty.ChangeCount + cdsPTasksQty.ChangeCount) > 0 then


  // Update Tasks for PartsQty's modified, i.e. no JobTasks window
  if FModifiedLaborIDs.Count > 0 then
  begin
    if cdsSHTasksQty.ChangeCount > 0 then cdsSHTasksQty.ApplyUpdates(0);
    if cdsCITasksQty.ChangeCount > 0 then cdsCITasksQty.ApplyUpdates(0);
    if cdsCTTasksQty.ChangeCount > 0 then cdsCTTasksQty.ApplyUpdates(0);
    if cdsFTasksQty.ChangeCount  > 0 then cdsFTasksQty.ApplyUpdates(0);
    if cdsMTTasksQty.ChangeCount > 0 then cdsMTTasksQty.ApplyUpdates(0);
    if cdsPTasksQty.ChangeCount  > 0 then cdsPTasksQty.ApplyUpdates(0);
  end;

  //  if (FInsertedLaborIDs.Count > 0) or (FModifiedLaborIDs.Count > 0) then  // If Insert and Modified tasks are to displayed
  if (FInsertedLaborIDs.Count > 0)  then
  begin
    AddTomemTasks;

    try
      if aQuiet then
      begin
        if cdsSHTasksQty.ChangeCount > 0 then cdsSHTasksQty.ApplyUpdates(0);
        if cdsCITasksQty.ChangeCount > 0 then cdsCITasksQty.ApplyUpdates(0);
        if cdsCTTasksQty.ChangeCount > 0 then cdsCTTasksQty.ApplyUpdates(0);
        if cdsFTasksQty.ChangeCount  > 0 then cdsFTasksQty.ApplyUpdates(0);
        if cdsMTTasksQty.ChangeCount > 0 then cdsMTTasksQty.ApplyUpdates(0);
        if cdsPTasksQty.ChangeCount  > 0 then cdsPTasksQty.ApplyUpdates(0);
        UpdateTaskCreated(FJobID);
      end
      else
      begin
        frmJobTasks := TfrmJobTasks.Create(self);
        try
          with frmJobTasks do
          begin
            frmJobTasks.JobID := FJobID;
            frmJobTasks.memTasks := Self.memTasks;
            frmJobTasks.NewIDs := FInsertedLaborIDS;
            frmJobTasks.ModIDs := FModifiedLaborIDS;
            if frmJobTasks.ShowModal = mrYes then
            begin
              if cdsSHTasksQty.ChangeCount > 0 then cdsSHTasksQty.ApplyUpdates(0);
              if cdsCITasksQty.ChangeCount > 0 then cdsCITasksQty.ApplyUpdates(0);
              if cdsCTTasksQty.ChangeCount > 0 then cdsCTTasksQty.ApplyUpdates(0);
              if cdsFTasksQty.ChangeCount  > 0 then cdsFTasksQty.ApplyUpdates(0);
              if cdsMTTasksQty.ChangeCount > 0 then cdsMTTasksQty.ApplyUpdates(0);
              if cdsPTasksQty.ChangeCount  > 0 then cdsPTasksQty.ApplyUpdates(0);
              UpdateTaskCreated(FJobID);
            end
            else
            begin
              cdsSHTasksQty.CancelUpdates;
              cdsCITasksQty.CancelUpdates;
              cdsCTTasksQty.CancelUpdates;
              cdsFTasksQty.CancelUpdates;
              cdsMTTasksQty.CancelUpdates;
              cdsPTasksQty.CancelUpdates;
            end;
          end;
        finally
          frmJobTasks.Free;      //Source of access violation errors? Answer: No.
        end;
      end;
    finally
    end;

    FInsertedLaborIDs.Clear;
    FModifiedLaborIDs.Clear;
  end;
end;

procedure TfrmPartsQtyDataEntry.PrintPartsCheckList(const aJobID,
  aPartTypeID: integer; const aHideForm: Boolean);
begin
  Screen.Cursor := crSQLWait;
  try
    if frmPartsCheckList = nil then Application.CreateForm(TfrmPartsCheckList, frmPartsCheckList);
    with frmPartsCheckList do
    begin
      frmPartsCheckList.JobID := aJobID;
      frmPartsCheckList.PartTypeID := aPartTypeID;
      frmPartsCheckList.NoForm := aHideForm;
      frmPartsCheckList.ShowModal;
    end;
  finally
    FreeAndNil(frmPartsCheckList);
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmPartsQtyDataEntry.PrintPartsCheckList1Click(Sender: TObject);
begin
  //inherited;
  //Section 1
  if pmPrintPartsCheckList.PopupComponent.Name = 'pnlFramed' then
    PrintPartsCheckList(FJobID, 5, True);

  if pmPrintPartsCheckList.PopupComponent.Name = 'pnlFrameless' then
    PrintPartsCheckList(FJobID, 6, True);

  if pmPrintPartsCheckList.PopupComponent.Name = 'pnlCloset' then
    PrintPartsCheckList(FJobID, 4, True);

  if pmPrintPartsCheckList.PopupComponent.Name = 'tsDesignProject' then
    PrintPartsCheckList(FJobID, 11, True);

  //Section 2
  if pmPrintPartsCheckList.PopupComponent.Name = 'pnlSection2' then
    PrintPartsCheckList(FJobID, 8, True);

  //Section 3
  if pmPrintPartsCheckList.PopupComponent.Name = 'pnlCustom' then
    PrintPartsCheckList(FJobID, 1, True);

  //Section 4
  if pmPrintPartsCheckList.PopupComponent.Name = 'pnlPanels' then
    PrintPartsCheckList(FJobID, 10, True);

  //Section 5
  if pmPrintPartsCheckList.PopupComponent.Name = 'pnlSpecialHardware' then
    PrintPartsCheckList(FJobID, 2, True);

  //Section 6
  if pmPrintPartsCheckList.PopupComponent.Name = 'pnlMiscTaskHours' then
    PrintPartsCheckList(FJobID, 9, True);
end;

procedure TfrmPartsQtyDataEntry.qryPPartsBeforePost(DataSet: TDataSet);
begin
  //inherited;
  if DataSet.FieldByName('TotalPartQty').AsString = ''  then
  begin
    MessageDlg('Blanks are not allowed in the Qty value.', mtError, [mbOK], 0);
    Abort;
  end;

  if cdsPParts.Locate('PartID',DataSet.FieldByName('PartID').AsInteger,[]) then
  begin
    if (cdsPParts.FieldByName('MaxValue').AsFloat <> 0) and
       (DataSet.FieldByName('TotalPartQty').AsFloat > cdsPParts.FieldByName('MaxValue').AsFloat) then
    begin
      if (MessageDlg('You entered '+FloatToStr(DataSet.FieldByName('TotalPartQty').AsFloat)+'.  Continue? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
        Abort;
    end;
  end;
end;

procedure TfrmPartsQtyDataEntry.SaveValue(const aPartID: integer;
  const aQty: String);
var
  iQty : real;
begin
  iQty := StrToFloatDef(aQty,-1);
  if iQty = -1 then exit;

  if datCTPartsQty.Locate('PartID',aPartID,[]) then
  begin
    datCTPartsQty.Edit;
    datCTPartsQty.FieldByName('TotalPartQty').AsFloat := iQty;
  end
  else
  begin
    datCTPartsQty.Insert;
    datCTPartsQty.FieldByName('PartID').AsInteger := aPartID;
    datCTPartsQty.FieldByName('TotalPartQty').AsFloat := iQty;
  end;
  datCTPartsQty.Post;
end;

procedure TfrmPartsQtyDataEntry.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;

procedure TfrmPartsQtyDataEntry.SetPartFocus(const aPartID: integer);
var
  I: Integer;
begin
  //inherited;
  for I := 0 to ComponentCount - 1 do
  begin
    if (components[i] is TcxTextEdit) then
    begin
      if TcxTextEdit(components[i]).Tag <> 0 then
      begin
        if TcxTextEdit(components[i]).Tag = aPartID then
        begin
          TcxTextEdit(components[i]).SetFocus;
          break;
        end;
      end;
    end;
  end;
end;

procedure TfrmPartsQtyDataEntry.SetStage(const Value: String);
begin
  FStage := Value;
end;

procedure TfrmPartsQtyDataEntry.SetupStage;
var
  bEstimate, bClear, bFinal: boolean;
begin
  cbEstimate.OnClick := nil;
  cbClearEstimate.OnClick := nil;
  cbFinalPost.OnClick := nil;

  bEstimate := (Length(datJobInfo.FieldByName('EstimateCompleteBy').AsString) > 0) and (datJobInfo.FieldByName('EstimateCompleteBy').AsString <> 'Incomplete');
  bClear    := Length(datJobInfo.FieldByName('ClearEstimateBy').AsString) > 0;
  bFinal    := (Length(datJobInfo.FieldByName('FinalTaskPostBy').AsString) > 0) and (datJobInfo.FieldByName('FinalTaskPostBy').AsString <> 'Incomplete');

  cbEstimate.Enabled := True;
  cbClearEstimate.Enabled := False;
  cbFinalPost.Enabled := False;

  cbFinalPost.Checked := bFinal;
  cbClearEstimate.Checked := bClear;
  cbEstimate.Checked := bEstimate;
  bHasCabVision := HasCabinetVision(FJobID);
  btnImport.Enabled := not(bFinal) and bHasCabVision;

  if bFinal then
  begin
    cbEstimate.Enabled := False;
    cbClearEstimate.Enabled := False;
    cbFinalPost.Enabled := True;
    pcConstruction.Enabled := False;
//    pnlRight.Enabled := False;
//    grdJobFinishes.Enabled := False;
    tvJobFinishes.OptionsView.NewItemRow := False;
    tvCIPartsQty.OptionsData.Editing := False;
    tvPPartsQty.OptionsData.Editing := False;
    tvSHPartsQty.OptionsData.Editing := False;
    tvMTPartsQty.OptionsData.Editing := False;
  end
  else
    if bClear then
    begin
      cbEstimate.Enabled := False;
      cbClearEstimate.Enabled := False;
      cbFinalPost.Enabled := True;
      pcConstruction.Enabled := True;
//      pnlRight.Enabled := True;
//      grdJobFinishes.Enabled := True;
      tvJobFinishes.OptionsView.NewItemRow := True;
      tvCIPartsQty.OptionsData.Editing := True;
      tvPPartsQty.OptionsData.Editing := True;
      tvSHPartsQty.OptionsData.Editing := True;
      tvMTPartsQty.OptionsData.Editing := True;
    end
  else
    if bEstimate then
    begin
      cbEstimate.Enabled := True;
      cbClearEstimate.Enabled := True;
      cbFinalPost.Enabled := False;
      pcConstruction.Enabled := False;
//      pnlRight.Enabled := False;
//      grdJobFinishes.Enabled := False;
      tvJobFinishes.OptionsView.NewItemRow := False;
      tvCIPartsQty.OptionsData.Editing := False;
      tvPPartsQty.OptionsData.Editing := False;
      tvSHPartsQty.OptionsData.Editing := False;
      tvMTPartsQty.OptionsData.Editing := False;
    end;

  btnPostTasks.Enabled := Not(bHasShipped);

  StyleEdits(pcConstruction.Enabled);
  cbEstimate.OnClick := EstimatePost;
  cbClearEstimate.OnClick := ClearPost;
  cbFinalPost.OnClick := FinalPost;
end;

procedure TfrmPartsQtyDataEntry.ShowBridge(const aPartID: integer);
begin
  try
    if frmBridge = nil then Application.CreateForm(TfrmBridge, frmBridge);
    with frmBridge do
    begin
      frmBridge.PartID := aPartID;
      frmBridge.ShowModal;
    end;
  finally
    FreeAndNil(frmBridge);
  end;
end;

procedure TfrmPartsQtyDataEntry.StyleEdits(const aEnabled: boolean);
var
  I: integer;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    if (components[i] is TcxTextEdit) then
    begin
      if Pos('CALC',UpperCase(TcxTextEdit(components[i]).Name)) = 0 then
        TcxTextEdit(components[i]).Enabled := aEnabled;
    end;
  end;
end;


procedure TfrmPartsQtyDataEntry.btnPostPClick(Sender: TObject);
begin
  //inherited;
  if datPPartsQty.State in [dsEdit,dsInsert] then datPPartsQty.Post;
end;

procedure TfrmPartsQtyDataEntry.btnPartsEstActClick(Sender: TObject);
begin
  //inherited;
  try
    if frmPartsEstAct = nil then Application.CreateForm(TfrmPartsEstAct, frmPartsEstAct);
    with frmPartsEstAct do
    begin
      frmPartsEstAct.JobID := FJobID;
      frmPartsEstAct.ShowModal;
    end;
  finally
    FreeAndNil(frmPartsEstAct);
  end;
end;

procedure TfrmPartsQtyDataEntry.btnPostCIClick(Sender: TObject);
begin
  //inherited;
  if datCIPartsQty.State in [dsEdit,dsInsert] then datCIPartsQty.Post;
end;

procedure TfrmPartsQtyDataEntry.btnPostMTClick(Sender: TObject);
begin
  //inherited;
  if datMTPartsQty.State in [dsEdit,dsInsert] then datMTPartsQty.Post;
end;

procedure TfrmPartsQtyDataEntry.btnPostSHClick(Sender: TObject);
begin
  //inherited;
  if datSHPartsQty.State in [dsEdit,dsInsert] then datSHPartsQty.Post;
end;

procedure TfrmPartsQtyDataEntry.btnPostTasksClick(Sender: TObject);
begin
  //inherited;
  if datJobInfo.State in [dsInsert, dsEdit] then datJobInfo.Post;
  PostTasks(False);
  OpenDataSets;
end;

procedure TfrmPartsQtyDataEntry.btnPrintCheckListClick(Sender: TObject);
begin
  //inherited;
  PrintPartsCheckList(FJobID, -1, True);
end;

procedure TfrmPartsQtyDataEntry.btnPrintClick(Sender: TObject);
begin
  qryPartsCheckList.Close;
  qryPartsCheckList.Parameters.ParamByName('JobID').Value := FJobID;
  qryPartsCheckList.Open;
  if frxRptPartsCheckList.PrepareReport then frxRptPartsCheckList.ShowPreparedReport;
  qryPartsCheckList.Close;
end;

procedure TfrmPartsQtyDataEntry.SyncCTPartsToTextEdits;
var
  I: Integer;
begin
  //inherited;
  for I := 0 to ComponentCount - 1 do
  begin
    if (components[i] is TcxTextEdit) then
    begin
      if TcxTextEdit(components[i]).Tag <> 0 then
      begin
        if datCTPartsQty.Locate('PartID',TcxTextEdit(components[i]).Tag,[]) then
        begin
          TcxTextEdit(components[i]).Text := datCTPartsQty.FieldByName('TotalPartQty').AsString;
        end
        else
          TcxTextEdit(components[i]).Text := '';
      end;
    end;
  end;
end;

procedure TfrmPartsQtyDataEntry.tvChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  //inherited;
  AAllow := False;
  if (AItem = tvChangeLogTaskCompleteDate) then AAllow := True;
end;

procedure TfrmPartsQtyDataEntry.tvCIPartsQtyEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  //inherited;

  if (sender.Controller.FocusedRecordIndex = -1) then
    AAllow := True
  else
    if (sender.Controller.FocusedRecordIndex > -1) and
        ((AItem = tvCIPartsQtyTotalPartQty) or (AItem = tvCIPartsQtyComments)) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmPartsQtyDataEntry.tvJobFinishesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := tvJobFinishes.OptionsView.NewItemRow;
end;

procedure TfrmPartsQtyDataEntry.tvJobFinishesMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  iRecordID : Integer;
  iFinishesID: integer;
begin
  //inherited;
//  if datJobInfo.FieldByName('HasJobEntryTasks').AsBoolean then exit;

  if tvJobFinishes.Controller.FocusedRowIndex = -1 then
    iFinishesID := -1
  else
  begin
    iRecordID  := tvJobFinishes.Controller.SelectedRecords[0].RecordIndex;
    iFinishesID := tvJobFinishes.DataController.GetValue(iRecordID, tvJobFinishesFinishesID.Index);
  end;

  frmFinishesQty := TfrmFinishesQty.Create(Self);
  try
    frmFinishesQty.JobID := FJobID;
    frmFinishesQty.FinishesID := iFinishesID;
    frmFinishesQty.ConstructionTypeID := FConstructionTypeID;
    frmFinishesQty.cdsPartsQty := Self.cdsFPartsQty;
    frmFinishesQty.ShowModal;
  finally
    frmFinishesQty.Free;
  end;

  cdsFPartsQty.ApplyUpdates(0);

  cdsFPartsQty.Refresh;

  cdsJobFinishes.Close;
  qryJobFinishes.Parameters.ParamByName('JobID').Value := FJobID;
  cdsJobFinishes.Open;
end;

procedure TfrmPartsQtyDataEntry.tvSHPartsQtyColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  //inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmPartsQtyDataEntry.tvSHPartsQtyEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  //inherited;

  if (sender.Controller.FocusedRecordIndex = -1) then
    AAllow := True
  else
    if (sender.Controller.FocusedRecordIndex > -1) and
        ((AItem = tvSHPartsQtyTotalPartQty) or ((AItem = tvSHPartsQtyComments))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmPartsQtyDataEntry.tvTasksCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  //inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPartsQtyDataEntry.tvTasksEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  //inherited;
  AAllow := False;
  if ((AItem = tvTasksTotalTaskQty) or
       (AItem = tvTasksCompletedTaskQty) or
        (AItem = tvTasksAdjTask) or
         (AItem = tvTasksTaskCompleteDate)) then
    AAllow := True;
end;

procedure TfrmPartsQtyDataEntry.tvTasksPercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  rPercentage: real;
begin
  //inherited;
  rPercentage := StrToFloatDef(AText,0);
  rPercentage := rPercentage * 100;
  AText := Format('%.0n',[rPercentage])+'%';
end;

procedure TfrmPartsQtyDataEntry.tvTasksTotalBaselineMinsGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  //inherited;
  if AText <> '' then AText := AText + ' Mins';
end;

//procedure TfrmPartsQtyDataEntry.UpdateConstructionTasks;
//var
//  PartsQtyID: integer;
//  JobID: integer;
//  LaborID: integer;
//  PartID: integer;
//begin
//  // for each PartsQty, get PartsTasks,
//  datCTPartsQty.DisableControls;
//
//  datCTPartsQty.First;
//  while not datCTPartsQty.eof do
//  begin
//    qryPartsTasks.Close;
//    qryPartsTasks.Parameters.ParamByName('PartID').Value := datCTPartsQty.FieldByName('PartID').AsInteger;
//    qryPartsTasks.Open;
//    qryPartsTasks.First;
//    while not qryPartsTasks.eof do
//    begin
//      PartsQtyID := datCTPartsQty.FieldByName('PartsQtyID').AsInteger;
//      JobID      := datCTPartsQty.FieldByName('JobID').AsInteger;
//      LaborID    := qryPartsTasks.FieldByName('LaborID').AsInteger;
//      PartID     := datCTPartsQty.FieldByName('PartID').AsInteger;
//
//      if cdsCTTasksQty.Locate('PartsQtyID;JobID;Task_ID',VarArrayOf([PartsQtyID,JobID,LaborID]),[]) then
//      begin
//        if cdsCTTasksQty.FieldByName('TotalQty').AsFloat <> datCTPartsQty.FieldByName('TotalPartQty').AsFloat then
//        begin
//          FModifiedLaborIDs.Append(IntToStr(LaborID));
//          cdsCTTasksQty.Edit;
//          cdsCTTasksQty.FieldByName('TotalQty').AsFloat := datCTPartsQty.FieldByName('TotalPartQty').AsFloat;
//          cdsCTTasksQty.Post;
//        end;
//      end
//      else
//      if //(not(datJobInfo.FieldByName('HasJobEntryTasks').AsBoolean)) and
//        (datCTPartsQty.FieldByName('TotalPartQty').AsFloat > 0) then
//      begin
//        cdsCTTasksQty.Insert;
//        cdsCTTasksQty.FieldByName('JobID').AsInteger      := JobID;
//        cdsCTTasksQty.FieldByName('TotalQty').AsFloat     := datCTPartsQty.FieldByName('TotalPartQty').AsFloat;
//        cdsCTTasksQty.FieldByName('PartsQtyID').AsInteger := PartsQtyID;
//        cdsCTTasksQty.FieldByName('PartID').AsInteger     := PartID;
//        cdsCTTasksQty.FieldByName('Task_ID').AsInteger    := LaborID;
//        cdsCTTasksQty.Post;
//        FInsertedLaborIDs.Append(IntToStr(LaborID));
//      end;
//      qryPartsTasks.Next;
//    end;
//    datCTPartsQty.Next;
//  end;
//  if cdsCTTasksQty.State in [dsEdit, dsInsert] then cdsCTTasksQty.Post;
//
//  datCTPartsQty.First;
//  datCTPartsQty.EnableControls;
//end;

//procedure TfrmPartsQtyDataEntry.UpdateCustomTasks;
//var
//  PartsQtyID: integer;
//  JobID: integer;
//  LaborID: integer;
//  PartID: integer;
//begin
//  // for each PartsQty, get PartsTasks,
//  cdsCITasksQty.Close;
//  datCITasksQty.Parameters.ParamByName('JobID').Value := FJobID;
//  cdsCITasksQty.Open;
//
//  datCIPartsQty.DisableControls;
//  datCIPartsQty.First;
//  while not datCIPartsQty.eof do
//  begin
//    qryPartsTasks.Close;
//    qryPartsTasks.Parameters.ParamByName('PartID').Value := datCIPartsQty.FieldByName('PartID').AsInteger;
//    qryPartsTasks.Open;
//    qryPartsTasks.First;
//    while not qryPartsTasks.eof do
//    begin
//      PartsQtyID := datCIPartsQty.FieldByName('PartsQtyID').AsInteger;
//      JobID := datCIPartsQty.FieldByName('JobID').AsInteger;
//      LaborID := qryPartsTasks.FieldByName('LaborID').AsInteger;
//      PartID := datCIPartsQty.FieldByName('PartID').AsInteger;
//
//      if cdsCITasksQty.Locate('PartsQtyID;JobID;Task_ID',VarArrayOf([PartsQtyID,JobID,LaborID]),[]) then
//      begin
//        if cdsCITasksQty.FieldByName('TotalQty').AsFloat <> datCIPartsQty.FieldByName('TotalPartQty').AsFloat then
//        begin
//          FModifiedLaborIDs.Append(IntToStr(LaborID));
//          cdsCITasksQty.Edit;
//          cdsCITasksQty.FieldByName('TotalQty').AsFloat := datCIPartsQty.FieldByName('TotalPartQty').AsFloat;
//          cdsCITasksQty.Post;
//        end;
//      end
//      else
//      if //(not(datJobInfo.FieldByName('HasJobEntryTasks').AsBoolean)) and
//        (datCIPartsQty.FieldByName('TotalPartQty').AsFloat > 0) then
//      begin
//        cdsCITasksQty.Insert;
//        cdsCITasksQty.FieldByName('JobID').AsInteger := JobID;
//        cdsCITasksQty.FieldByName('TotalQty').AsFloat := datCIPartsQty.FieldByName('TotalPartQty').AsFloat;
//        cdsCITasksQty.FieldByName('PartsQtyID').AsInteger := PartsQtyID;
//        cdsCITasksQty.FieldByName('PartID').AsInteger := PartID;
//        cdsCITasksQty.FieldByName('Task_ID').AsInteger := LaborID;
//        cdsCITasksQty.Post;
//        FInsertedLaborIDs.Append(IntToStr(LaborID));
//      end;
//      qryPartsTasks.Next;
//    end;
//    datCIPartsQty.Next;
//  end;
//
//  if cdsCITasksQty.State in [dsEdit, dsInsert] then cdsCITasksQty.Post;
//
//  datCIPartsQty.First;
//  datCIPartsQty.EnableControls;
//end;

procedure TfrmPartsQtyDataEntry.UpdateFinishesView;
var
  Part: String;
begin
  cdsFPartsQty.DisableControls;
  try
    cdsFPartsQty.First;
    while not cdsFPartsQty.eof do
    begin
      if memFinishes.Locate('FinishesID',cdsFPartsQty.FieldByName('FinishesID').AsInteger,[]) then
      begin
        if cdsFParts.Locate('PartID',cdsFPartsQty.FieldByName('PartID').AsInteger,[]) then
        begin
          Part := cdsFParts.FieldByName('Part').AsString;

          if Part = '# of Cabs' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('Cabs').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = '# of Cabs Yellow' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('CabsYellow').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = '3/4 Applied Slabs <= 60' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('AppliedSlabs1').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Custom Job Footage' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('CustomJobFootage').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Cabinet LF' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('Cabinet LF').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Doors' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('Doors').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Drawer Faces' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('DrawerFaces').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Loose Panels' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('LoosePanels').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Pullouts Front & BPN, FFB' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('Pullouts&BPNFFB').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Moldings' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('Moldings').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Misc Carts' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('MiscCarts').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = '1 1/2 Applied Slabs' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('AppliedSlabs2').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = '3/4 Applied Slabs > 60' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('AppliedSlabs3').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
        end;
      end
      else
      begin
        cdsFinishes.Locate('FinishesID',cdsFPartsQty.FieldByName('FinishesID').AsInteger,[]);

        memFinishes.Insert;
        memFinishes.FieldByName('FinishesID').AsInteger := cdsFPartsQty.FieldByName('FinishesID').AsInteger;
        memFinishes.FieldByName('WoodType').AsString := cdsFinishes.FieldByName('WoodType').AsString;
        memFinishes.FieldByName('FinishType').AsString := cdsFinishes.FieldByName('FinishType').AsString;
        memFinishes.FieldByName('FinishColor').AsString := cdsFinishes.FieldByName('FinishColor').AsString;
        memFinishes.Post;

        if cdsFParts.Locate('PartID',cdsFPartsQty.FieldByName('PartID').AsInteger,[]) then
        begin
          Part := cdsFParts.FieldByName('Part').AsString;
          if Part = '# of Cabs' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('Cabs').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = '# of Cabs Yellow' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('CabsYellow').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = '3/4 Applied Slabs <= 60' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('AppliedSlabs1').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Custom Job Footage' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('CustomJobFootage').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Cabinet LF' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('Cabinet LF').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Doors' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('Doors').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Drawer Faces' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('DrawerFaces').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Loose Panels' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('LoosePanels').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Pullouts Front & BPN, FFB' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('Pullouts&BPNFFB').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Moldings' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('Moldings').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = 'Misc Carts' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('MiscCarts').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = '1 1/2 Applied Slabs' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('AppliedSlabs2').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
          if Part = '3/4 Applied Slabs > 60' then
          begin
            memFinishes.Edit;
            memFinishes.FieldByName('AppliedSlabs3').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
            memFinishes.Post;
          end;
        end;
      end;
      cdsFPartsQty.Next;
    end;
  finally
    tvJobFinishes.DataController.DataSource := dsmemFinishes;
    cdsFPartsQty.ApplyUpdates(0);
    cdsFPartsQty.Refresh;
    cdsFPartsQty.First;
    cdsFPartsQty.EnableControls;
  end;
end;

procedure TfrmPartsQtyDataEntry.UpdateFinishTasks;
var
  PartsQtyID: integer;
  JobID: integer;
  LaborID: integer;
  PartID: integer;
  Department: String;
begin
  // for each PartsQty, get PartsTasks,
  cdsFTasksQty.Close;
  datFTasksQty.Parameters.ParamByName('JobID').Value := FJobID;
  cdsFTasksQty.Open;

  cdsFPartsQty.EnableControls;
  cdsFPartsQty.First;
  while not cdsFPartsQty.eof do
  begin
    qryPartsTasks.Close;
    qryPartsTasks.Parameters.ParamByName('PartID').Value := cdsFPartsQty.FieldByName('PartID').AsInteger;
    qryPartsTasks.Open;
    qryPartsTasks.First;
    while not qryPartsTasks.eof do
    begin
      PartsQtyID := cdsFPartsQty.FieldByName('PartsQtyID').AsInteger;
      JobID := cdsFPartsQty.FieldByName('JobID').AsInteger;
      LaborID := qryPartsTasks.FieldByName('LaborID').AsInteger;
      PartID := cdsFPartsQty.FieldByName('PartID').AsInteger;
      Department := qryPartsTasks.FieldByName('Department').AsString;

      if cdsFTasksQty.Locate('PartsQtyID;JobID;Task_ID',VarArrayOf([PartsQtyID,JobID,LaborID]),[]) then
      begin
        if cdsFTasksQty.FieldByName('TotalQty').AsFloat <> cdsFPartsQty.FieldByName('TotalPartQty').AsFloat then
        begin
          FModifiedLaborIDs.Append(IntToStr(LaborID));
          cdsFTasksQty.Edit;
          cdsFTasksQty.FieldByName('TotalQty').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
          cdsFTasksQty.FieldByName('Department').AsString  := Department;
          cdsFTasksQty.Post;
        end;
      end
      else
      if //(not(datJobInfo.FieldByName('HasJobEntryTasks').AsBoolean)) and
        (cdsFPartsQty.FieldByName('TotalPartQty').AsFloat > 0) then
      begin
        cdsFTasksQty.Insert;
        cdsFTasksQty.FieldByName('JobID').AsInteger := JobID;
        cdsFTasksQty.FieldByName('TotalQty').AsFloat := cdsFPartsQty.FieldByName('TotalPartQty').AsFloat;
        cdsFTasksQty.FieldByName('PartsQtyID').AsInteger := PartsQtyID;
        cdsFTasksQty.FieldByName('PartID').AsInteger := PartID;
        cdsFTasksQty.FieldByName('Task_ID').AsInteger := LaborID;
        cdsFTasksQty.FieldByName('Schedule').AsString := 'Unscheduled';
        cdsFTasksQty.FieldByName('Department').AsString := Department;
        cdsFTasksQty.Post;
        FInsertedLaborIDs.Append(IntToStr(LaborID));
      end;
      qryPartsTasks.Next;
    end;
    cdsFPartsQty.Next;
  end;

  cdsFPartsQty.First;
  cdsFPartsQty.EnableControls;

  if cdsFTasksQty.State in [dsEdit, dsInsert] then cdsFTasksQty.Post;
end;

procedure TfrmPartsQtyDataEntry.UpdateLastLoggin(const aJobID: integer);
begin
  if datJobInfo.Locate('JobID',aJobID,[]) then
  begin
    datJobInfo.Edit;
    datJobInfo.FieldByName('LoggedInBy').AsString := gasBinder.UserID;
    datJobInfo.FieldByName('LoggedInDate').AsDateTime := Now;
    datJobInfo.Post;
  end;
end;

procedure TfrmPartsQtyDataEntry.UpdateLastUpdated(const aJobID: integer);
begin
  if datJobInfo.Locate('JobID',aJobID,[]) then
  begin
    datJobInfo.Edit;
    datJobInfo.FieldByName('LastUpdatedBy').AsString := gasBinder.UserID;
    datJobInfo.FieldByName('LastUpdatedDate').AsDateTime := Now;

    if not(cbEstimate.Checked) then
    begin
      datJobInfo.FieldByName('EstimateCompleteBy').AsString := 'Incomplete';
    end;
    datJobInfo.Post;
  end;
end;

procedure TfrmPartsQtyDataEntry.UpdatePartCreated(const aJobID: integer);
begin
  if datJobInfo.Locate('JobID',aJobID,[]) then
  begin
    datJobInfo.Edit;
    datJobInfo.FieldByName('HasJobEntryParts').AsBoolean := True;
    datJobInfo.Post;
  end;
  UpdateLastUpdated(aJobID);  
end;

//procedure TfrmPartsQtyDataEntry.UpdateSpecialHardwareTasks;
//var
//  PartsQtyID: integer;
//  JobID: integer;
//  LaborID: integer;
//  PartID: integer;
//begin
//  // for each PartsQty, get PartsTasks,
//  datSHPartsQty.DisableControls;
//  cdsSHTasksQty.Close;
//  datSHTasksQty.Parameters.ParamByName('JobID').Value := FJobID;
//  cdsSHTasksQty.Open;
//
//  datSHPartsQty.First;
//  while not datSHPartsQty.eof do
//  begin
//    qryPartsTasks.Close;
//    qryPartsTasks.Parameters.ParamByName('PartID').Value := datSHPartsQty.FieldByName('PartID').AsInteger;
//    qryPartsTasks.Open;
//    qryPartsTasks.First;
//    while not qryPartsTasks.eof do
//    begin
//      PartsQtyID := datSHPartsQty.FieldByName('PartsQtyID').AsInteger;
//      JobID := datSHPartsQty.FieldByName('JobID').AsInteger;
//      LaborID := qryPartsTasks.FieldByName('LaborID').AsInteger;
//      PartID := datSHPartsQty.FieldByName('PartID').AsInteger;
//
//      if cdsSHTasksQty.Locate('PartsQtyID;JobID;Task_ID',VarArrayOf([PartsQtyID,JobID,LaborID]),[]) then
//      begin
//        if cdsSHTasksQty.FieldByName('TotalQty').AsFloat <> datSHPartsQty.FieldByName('TotalPartQty').AsFloat then
//        begin
//        FModifiedLaborIDs.Append(IntToStr(LaborID));
//        cdsSHTasksQty.Edit;
//        cdsSHTasksQty.FieldByName('TotalQty').AsFloat := datSHPartsQty.FieldByName('TotalPartQty').AsFloat;
//        cdsSHTasksQty.Post;
//        end;
//      end
//      else
//      if //(not(datJobInfo.FieldByName('HasJobEntryTasks').AsBoolean)) and
//        (datSHPartsQty.FieldByName('TotalPartQty').AsFloat > 0) then
//      begin
//        cdsSHTasksQty.Insert;
//        cdsSHTasksQty.FieldByName('JobID').AsInteger := JobID;
//        cdsSHTasksQty.FieldByName('TotalQty').AsFloat := datSHPartsQty.FieldByName('TotalPartQty').AsFloat;
//        cdsSHTasksQty.FieldByName('PartsQtyID').AsInteger := PartsQtyID;
//        cdsSHTasksQty.FieldByName('PartID').AsInteger := PartID;
//        cdsSHTasksQty.FieldByName('Task_ID').AsInteger := LaborID;
//        cdsSHTasksQty.Post;
//        FInsertedLaborIDs.Append(IntToStr(LaborID));
//      end;
//      qryPartsTasks.Next;
//    end;
//    datSHPartsQty.Next;
//  end;
//
//  if cdsSHTasksQty.State in [dsEdit, dsInsert] then cdsSHTasksQty.Post;
//
//  datSHPartsQty.EnableControls;
//  datSHPartsQty.First;
//end;

procedure TfrmPartsQtyDataEntry.UpdateTaskCreated(const aJobID: integer);
begin
  if datJobInfo.Locate('JobID',aJobID,[]) then
  begin
    datJobInfo.Edit;
    datJobInfo.FieldByName('HasJobEntryTasks').AsBoolean := True;
    datJobInfo.Post;
  end;
end;

procedure TfrmPartsQtyDataEntry.UpdateTasks(datParts, datTasks: TADODataSet;
  cdsTasks: TClientDataSet);
var
  PartsQtyID: integer;
  JobID: integer;
  LaborID: integer;
  PartID: integer;
  Department: String;
begin
  // for each PartsQty, get PartsTasks,

  datParts.DisableControls;
  cdsTasks.Close;
  datTasks.Parameters.ParamByName('JobID').Value := FJobID;
  cdsTasks.Open;

  datParts.First;
  while not datParts.eof do
  begin
    qryPartsTasks.Close;
    qryPartsTasks.Parameters.ParamByName('PartID').Value := datParts.FieldByName('PartID').AsInteger;
    qryPartsTasks.Open;
    qryPartsTasks.First;
    while not qryPartsTasks.eof do
    begin
      PartsQtyID := datParts.FieldByName('PartsQtyID').AsInteger;
      JobID      := datParts.FieldByName('JobID').AsInteger;
      LaborID    := qryPartsTasks.FieldByName('LaborID').AsInteger;
      PartID     := datParts.FieldByName('PartID').AsInteger;
      Department := qryPartsTasks.FieldByName('Department').AsString;

      if cdsTasks.Locate('PartsQtyID;JobID;Task_ID',VarArrayOf([PartsQtyID,JobID,LaborID]),[]) then
      begin
        if cdsTasks.FieldByName('TotalQty').AsFloat <> datParts.FieldByName('TotalPartQty').AsFloat then
        begin
          FModifiedLaborIDs.Append(IntToStr(LaborID));
          cdsTasks.Edit;
          cdsTasks.FieldByName('TotalQty').AsFloat := datParts.FieldByName('TotalPartQty').AsFloat;
          cdsTasks.FieldByName('Department').AsString  := Department;
          cdsTasks.Post;
        end;
      end
      else
      if //(not(datJobInfo.FieldByName('HasJobEntryTasks').AsBoolean)) and
        (datParts.FieldByName('TotalPartQty').AsFloat > 0) then
      begin
        cdsTasks.Insert;
        cdsTasks.FieldByName('JobID').AsInteger      := JobID;
        cdsTasks.FieldByName('TotalQty').AsFloat     := datParts.FieldByName('TotalPartQty').AsFloat;
        cdsTasks.FieldByName('PartsQtyID').AsInteger := PartsQtyID;
        cdsTasks.FieldByName('PartID').AsInteger     := PartID;
        cdsTasks.FieldByName('Task_ID').AsInteger    := LaborID;
        cdsTasks.FieldByName('Schedule').AsString    := 'Unscheduled';
        cdsTasks.FieldByName('Department').AsString  := Department;
        cdsTasks.Post;
        FInsertedLaborIDs.Append(IntToStr(LaborID));
      end;
      qryPartsTasks.Next;
    end;
    datParts.Next;
  end;
  if cdsTasks.State in [dsEdit, dsInsert] then cdsTasks.Post;

  datParts.First;
  datParts.EnableControls;
end;

end.

