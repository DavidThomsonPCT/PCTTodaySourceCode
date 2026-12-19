unit ufrmMfgQuantitiesForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ToolWin, ComCtrls, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, dxSkinsCore, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, StdCtrls, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxCurrencyEdit, cxLabel, DB, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxDBLookupComboBox, dxSkinscxPCPainter, cxMemo,
  JvPanel, Math, cxCheckBox, cxPC, PCTExpandAll, PCTCollapseAll, StrUtils,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, PCTPrint,
  dxPScxCommon, ADODB, DBClient, Provider, MidasLib, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxBarBuiltInMenu, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmMfgQuantitiesForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    btnSuperPost: TToolButton;
    btnGroupSuperPost: TToolButton;
    cxTabControl1: TcxTabControl;
    pnlQuantities: TJvCaptionPanel;
    JvPanel2: TJvPanel;
    pnlJobInfo: TJvCaptionPanel;
    lblFinalDate: TLabel;
    lblFinalAmount: TLabel;
    lblFinalLF: TLabel;
    Label17: TLabel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edFinalizedDate: TcxDBDateEdit;
    edFinalizedAmount: TcxDBCurrencyEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edFinalizedLF: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    edMfgStartDate: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    edConstructionType: TcxDBTextEdit;
    pnlJobQuantities: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    Label19: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label15: TLabel;
    Label29: TLabel;
    Label11: TLabel;
    edCustomJobLF: TcxDBTextEdit;
    edProductionJobLF: TcxDBTextEdit;
    edTotalJobLF: TcxDBTextEdit;
    edRaisedPanels: TcxDBTextEdit;
    edFaceFrames: TcxDBTextEdit;
    edDrawerBoxes: TcxDBTextEdit;
    edPullOutShelves: TcxDBTextEdit;
    edShakerPanels: TcxDBTextEdit;
    edQuarterPanels: TcxDBTextEdit;
    edFluting: TcxDBTextEdit;
    edBeadedOpenings: TcxDBTextEdit;
    edDrawerFaces: TcxDBTextEdit;
    edDoors: TcxDBTextEdit;
    edAppliedPanels: TcxDBTextEdit;
    edShelves: TcxDBTextEdit;
    edDovetailDrawers: TcxDBTextEdit;
    edNonDovetailDrawers: TcxDBTextEdit;
    edDoorandDrawerFaces: TcxDBTextEdit;
    edLoggedInBy: TcxDBTextEdit;
    edLastUpdatedBy: TcxDBTextEdit;
    edLoggedInDate: TcxDBDateEdit;
    edLastUpdatedDate: TcxDBDateEdit;
    edCorbels: TcxDBTextEdit;
    edNumofCabs: TcxDBTextEdit;
    cbPreFinished: TcxDBCheckBox;
    JvPanel1: TJvPanel;
    pnlFinishes: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvFinishingQuantities: TcxGridDBTableView;
    gvFinishingQuantitiesWood: TcxGridDBColumn;
    gvFinishingQuantitiesFinish_Type: TcxGridDBColumn;
    gvFinishingQuantitiesFinish_Color: TcxGridDBColumn;
    gvFinishingQuantitiesCabinets_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesNum_of_Cabs: TcxGridDBColumn;
    gvFinishingQuantitiesGlazed_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesDoors_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesDrawerFaces_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesPullOuts_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesMoldings_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesLooseItems_Towline_TotalQty: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    pnlSpecialHardware: TJvCaptionPanel;
    cxGrid2: TcxGrid;
    gvSpecialHardware: TcxGridDBTableView;
    gvSpecialHardwareID: TcxGridDBColumn;
    gvSpecialHardwareJobID: TcxGridDBColumn;
    gvSpecialHardwareSH_Type: TcxGridDBColumn;
    gvSpecialHardwareTotalQty: TcxGridDBColumn;
    gvSpecialHardwareComments: TcxGridDBColumn;
    cxGrid2Level1: TcxGridLevel;
    pnlCustom: TJvCaptionPanel;
    cxGrid3: TcxGrid;
    gvCustomItems: TcxGridDBTableView;
    gvCustomItemsID: TcxGridDBColumn;
    gvCustomItemsCustomItem: TcxGridDBColumn;
    gvCustomItemsTotalQty: TcxGridDBColumn;
    gvCustomItemsComments: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    pnlTaskHours: TJvCaptionPanel;
    pnlTaskHours1: TJvPanel;
    pnltask: TJvCaptionPanel;
    cxGrid4: TcxGrid;
    gvTaskQty: TcxGridDBTableView;
    gvTaskQtyManufID: TcxGridDBColumn;
    gvTaskQtyManuf_Finish_ID: TcxGridDBColumn;
    gvTaskQtyJobID: TcxGridDBColumn;
    gvTaskQtyDepartment: TcxGridDBColumn;
    gvTaskQtyTask_Group: TcxGridDBColumn;
    gvTaskQtyTask_Type: TcxGridDBColumn;
    gvTaskQtyTotalQty: TcxGridDBColumn;
    gvTaskQtyCompletedQty: TcxGridDBColumn;
    gvTaskQtyPercentComplete: TcxGridDBColumn;
    gvTaskQtyTotalBaselineHours: TcxGridDBColumn;
    gvTaskQtyBaseline_UnitsPerHour: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    gvFinishingQuantitiesJobID: TcxGridDBColumn;
    Label18: TLabel;
    edSheetCount2: TcxDBTextEdit;
    gvCustomItemsSend_Nailing: TcxGridDBColumn;
    pnlFrameless: TJvCaptionPanel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label57: TLabel;
    edFaceFrames_F: TcxDBTextEdit;
    edDrawerBoxes_F: TcxDBTextEdit;
    edPullOutShelves_F: TcxDBTextEdit;
    edSheetCount_F: TcxDBTextEdit;
    edShakerPanels_F: TcxDBTextEdit;
    edQuarterPanels_F: TcxDBTextEdit;
    edFluting_F: TcxDBTextEdit;
    edBeadedOpenings_F: TcxDBTextEdit;
    edAppliedPanels_F: TcxDBTextEdit;
    edShelves_F: TcxDBTextEdit;
    edDovetailDrawers_F: TcxDBTextEdit;
    edNonDovetailDrawers_F: TcxDBTextEdit;
    edLoggedInBy_F: TcxDBTextEdit;
    edLastUpdatedBy_F: TcxDBTextEdit;
    edLoggedInDate_F: TcxDBDateEdit;
    edLastUpdatedDate_F: TcxDBDateEdit;
    edCorbels_F: TcxDBTextEdit;
    edNumofCabs_F: TcxDBTextEdit;
    cbPreFinished_F: TcxDBCheckBox;
    edSheetCount2_F: TcxDBTextEdit;
    Label58: TLabel;
    edNumofCabsYellow_F: TcxDBTextEdit;
    Label59: TLabel;
    edNumofCabsGrey_F: TcxDBTextEdit;
    edTKPlatforms_F: TcxDBTextEdit;
    Label60: TLabel;
    Label33: TLabel;
    edRaisedPanels_F: TcxDBTextEdit;
    Label61: TLabel;
    edSheetCountShelves_F: TcxDBTextEdit;
    Label62: TLabel;
    edEdgeYellow_F: TcxDBTextEdit;
    Label63: TLabel;
    edEdgeGrey_F: TcxDBTextEdit;
    gvTaskQtyWorkCell: TcxGridDBColumn;
    gvTaskQtyLaborID: TcxGridDBColumn;
    gvTaskQtyRemainingQty: TcxGridDBColumn;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    ToolButton4: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    dxComponentPrinter2: TdxComponentPrinter;
    dxComponentPrinter2Link1: TdxGridReportLink;
    PCTPrint2: TPCTPrint;
    PCTExpandAll1: TPCTExpandAll;
    Label8: TLabel;
    Label41: TLabel;
    edDrawerFacesInHouse: TcxDBTextEdit;
    edDoorsInHouse: TcxDBTextEdit;
    Label24: TLabel;
    Label49: TLabel;
    Label64: TLabel;
    Label65: TLabel;
    edAMPanels: TcxDBTextEdit;
    edBrentwoodPanels: TcxDBTextEdit;
    edPanelAppliedMolding: TcxDBTextEdit;
    Label66: TLabel;
    Label67: TLabel;
    edDrawerFaces_F: TcxDBTextEdit;
    edDoors_F: TcxDBTextEdit;
    Label69: TLabel;
    Label70: TLabel;
    edDrawerFacesInHouse_F: TcxDBTextEdit;
    edDoorsInHouse_F: TcxDBTextEdit;
    Label73: TLabel;
    Label74: TLabel;
    Label75: TLabel;
    edAMPanels_F: TcxDBTextEdit;
    edBrentwoodPanels_F: TcxDBTextEdit;
    edPanelAppliedMolding_F: TcxDBTextEdit;
    Label42: TLabel;
    edAppliedSlabs_F: TcxDBTextEdit;
    Label48: TLabel;
    edBPN_FFB_F: TcxDBTextEdit;
    edInHouseDoorsDrawers: TcxDBTextEdit;
    Label20: TLabel;
    gvTaskQtyTotalBaselineMins: TcxGridDBColumn;
    PCTCollapseAll1: TPCTCollapseAll;
    ToolButton5: TToolButton;
    pnlCloset: TJvCaptionPanel;
    lblClosetBox3QSheet: TcxLabel;
    lblClosetBox1QSheet: TcxLabel;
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
    edClosetBox3QSheet: TcxDBTextEdit;
    edClosetBox1QSheet: TcxDBTextEdit;
    edClosetDoorsDrawerSheet: TcxDBTextEdit;
    edClosetTotalSheet: TcxDBTextEdit;
    edClosetEdgeBandLF: TcxDBTextEdit;
    edClosetPartitions: TcxDBTextEdit;
    edClosetSharedPartitions: TcxDBTextEdit;
    edClosetNumofCabs: TcxDBTextEdit;
    edClosetShoeShelves: TcxDBTextEdit;
    edClosetTotalCNC: TcxDBTextEdit;
    edClosetDrawerBoxes: TcxDBTextEdit;
    edClosetDovetailDrawers: TcxDBTextEdit;
    edClosetFixedShelves: TcxDBTextEdit;
    edClosetBackPanels: TcxDBTextEdit;
    edClosetFillers: TcxDBTextEdit;
    edClosetPoles: TcxDBTextEdit;
    edClosetDoorsBuyOut: TcxDBTextEdit;
    edClosetDFBuyOut: TcxDBTextEdit;
    edClosetTotalDDBuyOut: TcxDBTextEdit;
    edClosetLoggedInBy: TcxDBTextEdit;
    lblClosetLoggedInBy: TcxLabel;
    lblClosetLoggedInDate: TcxLabel;
    lblClosetLastUpdateDate: TcxLabel;
    edClosetLastUpdateBy: TcxDBTextEdit;
    lblClosetLastUpdateBy: TcxLabel;
    edClosetLoggedInDate: TcxDBDateEdit;
    edClosetLastUpdateDate: TcxDBDateEdit;
    edShakerDoorsInHouse: TcxDBTextEdit;
    edShakerDFInHouse: TcxDBTextEdit;
    edTotalShakerInHouse: TcxDBTextEdit;
    lblShakerDoorsInHouse: TcxLabel;
    lblShakerDFInHouse: TcxLabel;
    lblTotalShakerInHouse: TcxLabel;
    dsClosetQuantities: TDataSource;
    qryClosetQuantities: TADOQuery;
    edClosetAresDF: TcxDBTextEdit;
    edClosetTotalAres: TcxDBTextEdit;
    lblAresDoors: TcxLabel;
    lblAresDF: TcxLabel;
    cxLabel4: TcxLabel;
    edClosetAresDoors: TcxDBTextEdit;
    edAMPanelsApplied_F: TcxDBTextEdit;
    lblAMPanelsApplied: TcxLabel;
    edToeKickSkirts: TcxDBTextEdit;
    lblToeKickSkirts: TcxLabel;
    lblAMPanelesApplied: TcxLabel;
    edAMPanelsApplied: TcxDBTextEdit;
    edNumOfLoosePanels_F: TcxDBTextEdit;
    lblNumOfLoosePanels: TLabel;
    gvFinishingQuantitiesAppliedSlabs: TcxGridDBColumn;
    gvFinishingQuantitiesLoosePanels: TcxGridDBColumn;
    gvFinishingQuantitiesAddCarts: TcxGridDBColumn;
    gvFinishingQuantitiesNumOfCabsYellow: TcxGridDBColumn;
    lblWallFillers: TLabel;
    edWallFillers_F: TcxDBTextEdit;
    gvCustomItemsDepartment: TcxGridDBColumn;
    edTotalDoorsFrameless: TcxDBTextEdit;
    lblTotalDoors: TLabel;
    edTotalLF_Frameless: TcxDBTextEdit;
    lblTotalLF_Frameless: TLabel;
    edMiscNailingHours_F: TcxDBTextEdit;
    lblMiscHours_F: TLabel;
    gvFinishingQuantitiesFinishAsOne: TcxGridDBColumn;
    gvTaskQtyTask_Code: TcxGridDBColumn;
    edClosedByMfg: TcxDBDateEdit;
    lblClosedbyMfg: TcxLabel;
    pnlCustomPartsTasks: TJvCaptionPanel;
    grdCIPartsQty: TcxGrid;
    tvCIPartsQty: TcxGridDBTableView;
    tvCIPartsQtyPartsQtyID: TcxGridDBColumn;
    tvCIPartsQtyJobID: TcxGridDBColumn;
    tvCIPartsQtyPartID: TcxGridDBColumn;
    tvCIPartsQtyTotalPartQty: TcxGridDBColumn;
    tvCIPartsQtyComments: TcxGridDBColumn;
    tvCITasks: TcxGridDBTableView;
    tvCITasksJobID: TcxGridDBColumn;
    tvCITasksPartID: TcxGridDBColumn;
    tvCITasksLaborID: TcxGridDBColumn;
    tvCITasksDepartment: TcxGridDBColumn;
    tvCITasksWorkCell: TcxGridDBColumn;
    tvCITasksTask_Group: TcxGridDBColumn;
    tvCITasksTask_Type: TcxGridDBColumn;
    tvCITasksTotalTaskQty: TcxGridDBColumn;
    tvCITasksCompletedTaskQty: TcxGridDBColumn;
    tvCITasksRemainingTaskQty: TcxGridDBColumn;
    tvCITasksPercentComplete: TcxGridDBColumn;
    tvCITasksTotalBaselineHours: TcxGridDBColumn;
    tvCITasksPart: TcxGridDBColumn;
    tvCITasksPartType: TcxGridDBColumn;
    tvCITasksSort_Dept: TcxGridDBColumn;
    tvCITasksWorkStation: TcxGridDBColumn;
    lvCIPartsQty: TcxGridLevel;
    lvCITasks: TcxGridLevel;
    qryCustomParts: TADODataSet;
    qryPartsTasks: TADODataSet;
    dsCustomParts: TDataSource;
    dsPartsTasks: TDataSource;
    datCIPartsQty: TADODataSet;
    datCIPartsQtyPartsQtyID: TAutoIncField;
    datCIPartsQtyJobID: TIntegerField;
    datCIPartsQtyPartID: TIntegerField;
    datCIPartsQtyTotalPartQty: TFloatField;
    datCIPartsQtyComments: TMemoField;
    datCIPartsQtyPartTypeID: TIntegerField;
    datCITasksQty: TADODataSet;
    dspCITasksQty: TDataSetProvider;
    dspCIPartsQty: TDataSetProvider;
    cdsCIPartsQty: TClientDataSet;
    cdsCITasksQty: TClientDataSet;
    dsCITasksQty: TDataSource;
    dsCIPartsQty: TDataSource;
    dsCIPartsTasksQty: TDataSource;
    qryCITasksQty: TADODataSet;
    qryHoursCompleted: TADODataSet;
    qrySpecialHardwareParts: TADODataSet;
    dsSpecialHardwareParts: TDataSource;
    datSHPartsQty: TADODataSet;
    datSHPartsQtyPartsQtyID: TAutoIncField;
    datSHPartsQtyJobID: TIntegerField;
    datSHPartsQtyPartID: TIntegerField;
    datSHPartsQtyTotalPartQty: TFloatField;
    datSHPartsQtyComments: TMemoField;
    datSHPartsQtyPartTypeID: TIntegerField;
    datSHTasksQty: TADODataSet;
    dspSHTasksQty: TDataSetProvider;
    dspSHPartsQty: TDataSetProvider;
    cdsSHPartsQty: TClientDataSet;
    cdsSHTasksQty: TClientDataSet;
    dsSHTasksQty: TDataSource;
    dsSHPartsQty: TDataSource;
    pnlSpecialHardwarePartsTasks: TJvCaptionPanel;
    grdSHPartsQty: TcxGrid;
    tvSHPartsQty: TcxGridDBTableView;
    tvSHPartsQtyPartsQtyID: TcxGridDBColumn;
    tvSHPartsQtyJobID: TcxGridDBColumn;
    tvSHPartsQtyPartID: TcxGridDBColumn;
    tvSHPartsQtyTotalPartQty: TcxGridDBColumn;
    tvSHPartsQtyComments: TcxGridDBColumn;
    tvSHTasks: TcxGridDBTableView;
    tvSHTasksJobID: TcxGridDBColumn;
    tvSHTasksPartID: TcxGridDBColumn;
    tvSHTasksLaborID: TcxGridDBColumn;
    tvSHTasksDepartment: TcxGridDBColumn;
    tvSHTasksWorkCell: TcxGridDBColumn;
    tvSHTasksTask_Group: TcxGridDBColumn;
    tvSHTasksTask_Type: TcxGridDBColumn;
    tvSHTasksTotalTaskQty: TcxGridDBColumn;
    tvSHTasksCompletedTaskQty: TcxGridDBColumn;
    tvSHTasksRemainingTaskQty: TcxGridDBColumn;
    tvSHTasksPercentComplete: TcxGridDBColumn;
    tvSHTasksTotalBaselineHours: TcxGridDBColumn;
    tvSHTasksPart: TcxGridDBColumn;
    tvSHTasksPartType: TcxGridDBColumn;
    tvSHTasksSort_Dept: TcxGridDBColumn;
    tvSHTasksWorkStation: TcxGridDBColumn;
    lvSHPartsQty: TcxGridLevel;
    lvSHTasks: TcxGridLevel;
    qrySHTasksQty: TADODataSet;
    dsSHPartsTasksQty: TDataSource;
    datSHPartsQtyMaxValue: TIntegerField;
    datCIPartsQtyMaxValue: TIntegerField;
    dspSpecialHardwareParts: TDataSetProvider;
    cdsSpecialHardwareParts: TClientDataSet;
    dspCustomParts: TDataSetProvider;
    cdsCustomParts: TClientDataSet;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edCustomJobLFPropertiesEditValueChanged(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure edCustomJobLFExit(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure edRaisedPanelsExit(Sender: TObject);
    procedure edDoorsExit(Sender: TObject);
    procedure edPullOutShelvesExit(Sender: TObject);
    procedure edFaceFramesExit(Sender: TObject);
    procedure edBeadedOpeningsExit(Sender: TObject);
    procedure edFlutingExit(Sender: TObject);
    procedure edShakerPanelsExit(Sender: TObject);
    procedure edCorbelsExit(Sender: TObject);
    procedure edProductionJobLFExit(Sender: TObject);
    procedure edQuarterPanelsExit(Sender: TObject);
    procedure edDovetailDrawersExit(Sender: TObject);
    procedure edDrawerFacesExit(Sender: TObject);
    procedure edShelvesExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edCustomJobLFKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edTotalFinishHoursKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvFinishingQuantitiesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvFinishingQuantitiesEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure gvFinishingQuantitiesColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure gvFinishingQuantitiesCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure gvFinishingQuantitiesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvSpecialHardwareKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvSpecialHardwareCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure gvSpecialHardwareColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvCustomItemsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    function VarNullToZero(varValue: Variant):String;
    procedure PostManufQuantities;
    procedure PostManufSHQuantities;
    procedure PostQuantities;
    procedure btnSuperPostClick(Sender: TObject);
    procedure gvFinishingQuantitiesWoodPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishingQuantitiesFinish_TypePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure PostManufFinishTaskQuantities;
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvTaskQtyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvTaskQtyTotalBaselineHoursGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure LoadQuantitiesForm;
    procedure cbMillingPropertiesEditValueChanged(Sender: TObject);
    procedure edSheetCount2Exit(Sender: TObject);
    procedure gvCustomItemsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edNumofCabsYellow_FExit(Sender: TObject);
    procedure edNumofCabsGrey_FExit(Sender: TObject);
    procedure edTKPlatforms_FExit(Sender: TObject);
    procedure edSheetCount2_FExit(Sender: TObject);
    procedure edSheetCount_FExit(Sender: TObject);
    procedure edDovetailDrawers_FExit(Sender: TObject);
    procedure edFaceFrames_FExit(Sender: TObject);
    procedure edBeadedOpenings_FExit(Sender: TObject);
    procedure edFluting_FExit(Sender: TObject);
    procedure edRaisedPanels_FExit(Sender: TObject);
    procedure edQuarterPanels_FExit(Sender: TObject);
    procedure edShakerPanels_FExit(Sender: TObject);
    procedure edCorbels_FExit(Sender: TObject);
    procedure edDoors_FExit(Sender: TObject);
    procedure edDrawerFaces_FExit(Sender: TObject);
    procedure edShelves_FExit(Sender: TObject);
    procedure edPullOutShelves_FExit(Sender: TObject);
    procedure edBrentwoodPanelsExit(Sender: TObject);
    procedure edAMPanelsExit(Sender: TObject);
    procedure edDoorsInHouseExit(Sender: TObject);
    procedure edDrawerFacesInHouseExit(Sender: TObject);
    procedure edBrentwoodPanels_FExit(Sender: TObject);
    procedure edAMPanels_FExit(Sender: TObject);
    procedure edAppliedSlabs_FExit(Sender: TObject);
    procedure edBPN_FFB_FExit(Sender: TObject);
    procedure edDrawerFacesInHouse_FExit(Sender: TObject);
    procedure edNonDovetailDrawersExit(Sender: TObject);
    procedure gvTaskQtyTotalBaselineMinsGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvTaskQtySort_DeptGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure gvSpecialHardwareEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edClosetPartitionsPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure edClosetDoorsBuyOutPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure edClosetBox3QSheetPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);

    procedure UpdateTotalSheetCount;
    procedure UpdateTotalCNC;
    procedure UpdateTotalDDBuyout;
    procedure UpdateTotalAres;
    procedure UpdateShakerInHouse;
    procedure edShakerDoorsInHousePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure edClosetAresDoorPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvCustomItemsDepartmentPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure UpdateEuroTotalDrawers;
    procedure UpdateEuroTotalDoors;
    procedure edDoorsInHouse_FExit(Sender: TObject);
    procedure cdsCIPartsQtyBeforePost(DataSet: TDataSet);
    procedure cdsCIPartsQtyNewRecord(DataSet: TDataSet);
    procedure tvCIPartsQtyColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvCIPartsQtyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCIPartsQtyTotalPartQtyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tvCITasksTotalBaselineHoursGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvSHPartsQtyColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvSHPartsQtyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cdsSHPartsQtyBeforePost(DataSet: TDataSet);
    procedure cdsSHPartsQtyNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    //LaborRates
    sFinishType, sCabinet, sGlazed, sDoors, sDrawerFaces, sFinishShelves, sWoodTopsSmall, sWoodTopsLarge, sMoldings, sWood, sFinishingType, sEdgeBanding, sConstructionType  : string;
    //TotalQty's
    sCabinetTotal, sGlazedTotal, sDoorsTotal, sDrawerFacesTotal, sFinishShelvesTotal, sWoodTopsSmallTotal, sWoodTopsLargeTotal, sMoldingsTotal, sMoldingsOnlyTotal : string;
    bFaceFrame, bMilling, bNailing, bCDR, bFinishing, bFinal : boolean;
    FConstructionTypeID: integer;
    function AddHrs(AText: string): string;
    procedure GetConstructionType;
    procedure OpenPartsTasks;
    procedure UpdateCustomTasks;
    procedure UpdateSpecialHardwareTasks;
  public
    { Public declarations }
    sJobID, sConst, sJobNum, sPart, sJobNumFull : String;
    bInsert, bEdit, bInsertSH, bEditSH : Boolean;
  end;

var
  frmMfgQuantitiesForm: TfrmMfgQuantitiesForm;

implementation
uses udmMfgQuantities, udmManufQuantities, uGasBinder, ufrmMfgQuantities;

{$R *.dfm}

function TfrmMfgQuantitiesForm.AddHrs(AText: string): string;
begin
  Result := '';
  if AText <> '' then
    Result := Format('%2.2f',[StrToFloatDef(AText,0)]) + ' Hrs'
end;

procedure TfrmMfgQuantitiesForm.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmMfgQuantities.qryJobQuantities.Cancel;
  dmMfgQuantities.qryFinishQuantities.Cancel;
//  dmMfgQuantities.qrySpecialHardware.Cancel;
//  dmMfgQuantities.qryCustomItems.Cancel;

  cdsCIPartsQty.CancelUpdates;
  cdsSHPartsQty.CancelUpdates;

  btnPost.Enabled     := False;
  btnCancel.Enabled   := False;
end;

procedure TfrmMfgQuantitiesForm.PostQuantities;
var sQtyID, sQtyName, sQty, sTaskID, sManufID : String;
begin
  inherited;

  with dmMfgQuantities.qryQuantity do begin
    Edit;
    Post;
  end;

  with dmMfgQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Manuf_Job_Quantity WHERE JobID = '''+sJobID+''' ORDER BY QtyID ');
    Open;
    First;
    while not eof do begin
      sQtyID    := FieldValues['QtyID'];
      sQtyName  := FieldValues['QtyName'];
      sQty      := FieldValues['QtyValue'];
      with dmMfgQuantities.qrySearch2 do begin
        Close;
        sql.Clear;
        sql.Add('SELECT * FROM Manuf_Reference_Link WHERE QtyID = '''+sQtyID+''' ORDER BY TaskID ');
        Open;
        First;
        sManufID := '';
        while not eof do begin
          sTaskID := FieldValues['TaskID'];
          with dmMfgQuantities.qrySearch3 do begin
            Close;
            sql.Clear;
            sql.Add('SELECT * FROM Manuf_Task_Quantities WHERE JobID = '''+sJobID+''' AND Task_ID = '''+sTaskID+''' ');
            Open;
            First;
            while not eof do begin
              sManufID := FieldValues['ManufID'];
              with dmMfgQuantities.qrySearch4 do begin
                Close;
                sql.Clear;
                sql.Add('SELECT * FROM Manuf_Task_Quantities WHERE JobID = '''+sJobID+''' AND TaskID = '''+sTaskID+''' AND ManufID <> '''+sManufID+''' ');
                Open;
                if RecordCount < 1 then begin
                    dmMfgQuantities.adocommand1.CommandText:=('INSERT INTO Manuf_Task_Quantities (JobID,Task_ID,TotalQty,CompletedQty, Schedule) ' +
                                      'VALUES('''+sJobID+''','''+sTaskID+''','''+sQty+''',0,''Unscheduled'')');
                    dmMfgQuantities.adocommand1.Execute;
                    end;
                  end;
                  Next;
                end;
              end;
              Next;
            end;
          end;
          Next;
        end;
      end;
end;

procedure TfrmMfgQuantitiesForm.tvCIPartsQtyColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmMfgQuantitiesForm.tvCIPartsQtyEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;

  btnPost.Enabled   := True;
  btnCancel.Enabled := True;

  if (sender.Controller.FocusedRecordIndex = -1) then
    AAllow := True
  else
    if (sender.Controller.FocusedRecordIndex > -1) and
        ((AItem = tvCIPartsQtyTotalPartQty) or (AItem = tvCIPartsQtyComments)) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmMfgQuantitiesForm.tvCIPartsQtyTotalPartQtyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  Error := False;
  with TcxCurrencyEdit(Sender).Properties, TcxCurrencyEdit(Sender) do
  begin
    if DisplayValue = '0' then
    begin
      if (MessageDlg('Are you sure you want 0 this Qty?', mtConfirmation, [mbYes,mbNo], 0) = mrNo) then
        DisplayValue := VarToStr(EditValue);
        PostMessage(Self.Handle, WM_SetFocus, 0,0);
    end;
  end;
end;

procedure TfrmMfgQuantitiesForm.tvCITasksTotalBaselineHoursGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AddHrs(AText);
end;

procedure TfrmMfgQuantitiesForm.tvSHPartsQtyColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmMfgQuantitiesForm.tvSHPartsQtyEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;

  btnPost.Enabled   := True;
  btnCancel.Enabled := True;

  if (sender.Controller.FocusedRecordIndex = -1) then
    AAllow := True
  else
    if (sender.Controller.FocusedRecordIndex > -1) and
        ((AItem = tvSHPartsQtyTotalPartQty) or ((AItem = tvSHPartsQtyComments))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmMfgQuantitiesForm.PostManufQuantities;
var sTaskID, sTaskTotalQty, sJobQtyName, sSql, sCompletedQty, sPercentComplete, sDepartment, sDeptSQL : string;
fCabs, fShelves, fSum : INteger;
begin
   inherited;

  //Post Manuf_Job_Quantities
  with dmManufQuantities.qryManufJobQuantities do begin
   Close;
   Sql.Clear;
   Sql.Add('SELECT * FROM Manuf_Job_Quantities WHERE JobID LIKE '''+sJobID+''' ');
   Open;
   Edit;
   FieldValues['JobID']       := sJobID;
   //FRAMED QUANTITIES
   if edCustomJobLF.Text <> '' then FieldValues['Custom_LF'] := edCustomJobLF.Text;
   if edProductionJobLF.Text <> '' then FieldValues['Production_LF'] := edProductionJobLF.Text;
   if edTotalJobLF.Text <> '' then FieldValues['Total_LF'] := edTotalJobLF.Text;
   if edRaisedPanels.Text <> '' then FieldValues['RaisedPanels'] := edRaisedPanels.Text;
   if edSheetCount2.Text <> '' then FieldValues['SheetCountYellow'] := edSheetCount2.Text;
   if edPullOutShelves.Text <> '' then FieldValues['PullOutShelves'] := edPullOutShelves.Text;
   if edDrawerBoxes.Text <> '' then FieldValues['DrawerBoxes'] := edDrawerBoxes.Text;
   if edDovetailDrawers.Text <> '' then FieldValues['DovetailDrawers'] := edDovetailDrawers.Text;
   if edNonDovetailDrawers.Text <> '' then FieldValues['NonDovetailDrawers'] := edNonDovetailDrawers.Text;
   if edFaceFrames.Text <> '' then FieldValues['FaceFrames'] := edFaceFrames.Text;
   if edBeadedOpenings.Text <> '' then FieldValues['BeadedOpenings'] := edBeadedOpenings.Text;
   if edFluting.Text <> '' then FieldValues['Fluting'] := edFluting.Text;
   if edQuarterPanels.Text <> '' then FieldValues['QuarterPanels'] := edQuarterPanels.Text;
   if edShakerPanels.Text <> '' then FieldValues['ShakerPanel'] := edShakerPanels.Text;
   if edAppliedPanels.Text <> '' then FieldValues['AppliedPanels'] := edAppliedPanels.Text;
   if edCorbels.Text <> '' then FieldValues['Corbels'] := edCorbels.Text;
   if edDoors.Text <> '' then FieldValues['Doors'] := edDoors.Text;
   if edDrawerFaces.Text <> '' then FieldValues['DrawerFaces'] := edDrawerFaces.Text;
   if edDoorsInHouse.Text <> '' then FieldValues['Doors_InHouse'] := edDoorsInHouse.Text;
   if edDrawerFacesInHouse.Text <> '' then FieldValues['DrawerFaces_InHouse'] := edDrawerFacesInHouse.Text;
   if edDoorandDrawerFaces.Text <> '' then FieldValues['DoorAndDrawerFaces'] := edDoorandDrawerFaces.Text;
   if edShelves.Text <> '' then FieldValues['Shelves'] := edShelves.Text;
   if edBrentwoodPanels.Text <> '' then FieldValues['BrentwoodPanels'] := edBrentwoodPanels.Text;
   if edAMPanels.Text <> '' then FieldValues['AMPanels'] := edAMPanels.Text;
   if edPanelAppliedMolding.Text <> '' then FieldValues['PanelAppliedMolding'] := edPanelAppliedMolding.Text;
   if edNumofCabs.Text <> '' then FieldValues['Num_of_Cabs'] := edNumofCabs.Text;
   if edLoggedInBy.Text <> '' then FieldValues['LoggedInBy'] := edLoggedInBy.Text;
   if edLoggedInDate.Text <> '' then FieldValues['LoggedInDate'] := edLoggedInDate.Text;
   if edLastUpdatedBy.Text <> '' then FieldValues['LastUpdatedBy'] := edLastUpdatedBy.Text;
   if edLastUpdatedDate.Text <> '' then FieldValues['LastUpdatedDate'] := edLastUpdatedDate.Text;
   //FRAMELESS QUANTITIES
   if edRaisedPanels_F.Text <> '' then FieldValues['RaisedPanels'] := edRaisedPanels_F.Text;
   if edSheetCount_F.Text <> '' then FieldValues['SheetCountGrey'] := edSheetCount_F.Text;
   if edSheetCount2_F.Text <> '' then FieldValues['SheetCountYellow'] := edSheetCount2_F.Text;
   if edPullOutShelves_F.Text <> '' then FieldValues['PullOutShelves'] := edPullOutShelves_F.Text;
//   if edDrawerBoxes_F.Text <> '' then FieldValues['DrawerBoxes'] := edDrawerBoxes_F.Text;
   if edDovetailDrawers_F.Text <> '' then FieldValues['DovetailDrawers'] := edDovetailDrawers_F.Text;
   if edNonDovetailDrawers_F.Text <> '' then FieldValues['NonDovetailDrawers'] := edNonDovetailDrawers_F.Text;
//   if edFaceFrames_F.Text <> '' then FieldValues['FaceFrames'] := edFaceFrames_F.Text;
   if edFaceFrames_F.Text <> '' then FieldValues['FramelessFaceFrames'] := edFaceFrames_F.Text;
   if edBeadedOpenings_F.Text <> '' then FieldValues['BeadedOpenings'] := edBeadedOpenings_F.Text;
   if edFluting_F.Text <> '' then FieldValues['Fluting'] := edFluting_F.Text;
   if edQuarterPanels_F.Text <> '' then FieldValues['QuarterPanels'] := edQuarterPanels_F.Text;
   if edShakerPanels_F.Text <> '' then FieldValues['ShakerPanel'] := edShakerPanels_F.Text;
   if edAppliedPanels_F.Text <> '' then FieldValues['AppliedPanels'] := edAppliedPanels_F.Text;
   if edCorbels_F.Text <> '' then FieldValues['Corbels'] := edCorbels_F.Text;
   if edDoors_F.Text <> '' then FieldValues['Doors'] := edDoors_F.Text;
   if edDrawerFaces_F.Text <> '' then FieldValues['DrawerFaces'] := edDrawerFaces_F.Text;
   if edShelves_F.Text <> '' then FieldValues['Shelves_Frameless'] := edShelves_F.Text;
   if edBrentwoodPanels_F.Text <> '' then FieldValues['BrentwoodPanels'] := edBrentwoodPanels_F.Text;
   if edAMPanels_F.Text <> '' then FieldValues['AMPanels'] := edAMPanels_F.Text;
   if edPanelAppliedMolding_F.Text <> '' then FieldValues['PanelAppliedMolding'] := edPanelAppliedMolding_F.Text;
   if edAppliedSlabs_F.Text <> '' then FieldValues['AppliedSlabs'] := edAppliedSlabs_F.Text;
   if edBPN_FFB_F.Text <> '' then FieldValues['BPN_FFB'] := edBPN_FFB_F.Text;
//   if edDoorDrawerSlabs_F.Text <> '' then FieldValues['DoorDrawerSlabBPNFFB'] := edDoorDrawerSlabs_F.Text;
//   if edDoorDrawerCorbels_F.Text <> '' then FieldValues['DoorDrawerSlabBPNFFBCorbels'] := edDoorDrawerCorbels_F.Text;
   if edLoggedInBy_F.Text <> '' then FieldValues['LoggedInBy'] := edLoggedInBy_F.Text;
   if edLoggedInDate_F.Text <> '' then FieldValues['LoggedInDate'] := edLoggedInDate_F.Text;
   if edLastUpdatedBy_F.Text <> '' then FieldValues['LastUpdatedBy'] := edLastUpdatedBy_F.Text;
   if edLastUpdatedDate_F.Text <> '' then FieldValues['LastUpdatedDate'] := edLastUpdatedDate_F.Text;
   if edNumOfCabsYellow_F.Text <> '' then FieldValues['Num_of_cabs_yellow'] := edNumOfCabsYellow_F.Text;
   if edNumOfCabsGrey_F.Text <> '' then FieldValues['Num_of_cabs_grey'] := edNumOfCabsGrey_F.Text;
   if edNumofCabs_F.Text <> '' then FieldValues['Num_of_Cabs_Frameless'] := edNumofCabs_F.Text;
   if edTKPlatforms_F.Text <> '' then FieldValues['TK_Platforms'] := edTKPlatforms_F.Text;
   Post;
  end;

  with dmManufQuantities.qryManufTaskQuantities do begin
   Close;
   Sql.Clear;
   Sql.Add('SELECT Manuf_Task_Quantities.*, Job_Quantity, Department FROM Manuf_Task_Quantities LEFT OUTER JOIN ');
   Sql.Add('Manuf_Reference_Labor ON Manuf_Task_Quantities.Task_ID = Manuf_Reference_Labor.LaborID WHERE JobID = '''+sJobID+''' AND Job_Quantity IS NOT NULL AND PercentComplete IS NULL ');
   Sql.Add(' AND LEN(Job_Quantity) <> 0 ');
   Open;

 //if record exists edit, otherwise skip to insert
    if RecordCount > 0 then begin
      First;
      while not Eof do begin
        sTaskID := FieldByName('Task_ID').AsString;
        sJobQtyName := FieldByName('Job_Quantity').AsString;
        sCompletedQty := FieldByName('CompletedQty').AsString;
        sPercentComplete := FieldByName('PercentComplete').AsString;
        sDepartment := FieldByName('Department').AsString;

        with dmManufQuantities.qryManufJobQuantities do begin
          Close;
          Sql.Clear;
          Sql.Add('SELECT '+sJobQtyName+' AS TaskQty FROM Manuf_Job_Quantities WHERE JobID LIKE '''+sJobID+''' ');
          Open;
          sTaskTotalQty := VarNullToString(FieldValues['TaskQty']);
        end;

        //Update task record with new total qty
        sSql := ' UPDATE Manuf_Task_Quantities SET TotalQty = '''+sTaskTotalQty+''' WHERE JobID = '''+sJobID+''' AND Task_ID = '''+sTaskID+''' ';
        dmManufQuantities.ADOCommand1.CommandText := sSql;
        dmManufQuantities.ADOCommand1.Execute;
        //Update percent completes
        if sCompletedQty > '0' then begin
          if sTaskTotalQty > '0' then sPercentComplete := FloatToStr(StrToFloat(sCompletedQty)/StrToFloat(sTaskTotalQty)) else sPercentComplete := '0';
          sSql := ' UPDATE Manuf_Task_Quantities SET PercentComplete = '''+sPercentComplete+''' WHERE JobID = '''+sJobID+''' AND Task_ID = '''+sTaskID+''' ';
          dmManufQuantities.ADOCommand1.CommandText := sSql;
          dmManufQuantities.ADOCommand1.Execute;
        end;

        Next;
      end;
   end;

 //************ Post Manuf_Task_Quantities INSERT RECORDS **********************************************************
 //Pull list of tasks in Manuf_Reference_Labor that do not already exist (each will become it's own record)
//2/21
  if AnsiContainsText(sConst, 'Frameless') then begin
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Manuf_Reference_Labor WHERE Job_Quantity IS NOT NULL  AND LEN(Job_Quantity) <> 0 AND ISNULL(Active,1) = 1 ');
    Sql.Add(' AND LaborID NOT IN( ');
    Sql.Add('SELECT Task_ID FROM Manuf_Task_Quantities WHERE JobID = '''+sJobID+''') '); // AND Department IN('+sDeptSQL+') ');   1/11/17 BR
    Open;
    First;
    if RecordCount > 0 then begin
   //cycle through the list of task types (from Manuf_Reference_Labor)
      while not Eof do begin
        sTaskID := FieldByName('LaborID').AsString;
        sJobQtyName := FieldByName('Job_Quantity').AsString;

        //Use TaskID to select the Manuf_Job_Quantity that corresponds to the task being posted
        with dmManufQuantities.qryManufJobQuantities do begin
          Close;
          Sql.Clear;
          Sql.Add('SELECT '+sJobQtyName+' AS TaskQty FROM Manuf_Job_Quantities WHERE JobID LIKE '''+sJobID+''' ');
          Open;
          sTaskTotalQty := VarNullToString(FieldValues['TaskQty']);
          if sTaskID = '2' then sTaskTotalQty := edNumOfCabsYellow_F.Text;
         end;
      //do not post if totalqty = 0
         if  (sTaskTotalQty <> '0') and (sTaskTotalQty <> '') then begin

       //Post new record with JobID, Task_ID, TotalQty, CompletedQty
         with dmManufQuantities.ADOCommand1 do begin
           try
             dmManufQuantities.adocommand1.CommandText:=('INSERT INTO Manuf_Task_Quantities (JobID,Task_ID,TotalQty,CompletedQty,Schedule) ' +
               'VALUES('''+sJobID+''','''+sTaskID+''','''+sTaskTotalQty+''',0,''Unscheduled'')');
             Execute;
           except
             Cancel;
           end;
      end;
         end;
      Next;
   end;
 end;
 end;

  //UPDATE TOTAL QTY TO # OF CABS YELLOW IF FRAMELESS
  if edNumOfCabsYellow_F.Text <> '' then begin
  //CUT OFF SAW
  dmManufQuantities.adocommand1.CommandText:=('UPDATE Manuf_Task_Quantities SET TotalQty = '''+edNumOfCabsYellow_F.Text+''' WHERE JobID LIKE '''+sJobID+''' AND Task_ID = ''2'' ');
  dmManufQuantities.adocommand1.Execute;


  end;

  //UPDATE TOTAL QTY TO # OF CABS YELLOW IF FRAMELESS
  if edFaceFrames_F.Text <> '' then begin
  fCabs := edFaceFrames_F.EditingValue;
  end;
  end else begin
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Manuf_Reference_Labor WHERE Job_Quantity IS NOT NULL AND LEN(Job_Quantity) <> 0 AND ISNULL(Active,1) = 1 ');
    Sql.Add(' AND LaborID NOT IN( ');
    Sql.Add('SELECT Task_ID FROM Manuf_Task_Quantities WHERE JobID = '''+sJobID+''') '); 
    Open;
    First;
    if RecordCount > 0 then begin
   //cycle through the list of task types (from Manuf_Reference_Labor)
      while not Eof do begin
        sTaskID := FieldByName('LaborID').AsString;
        sJobQtyName := FieldByName('Job_Quantity').AsString;

        //Use TaskID to select the Manuf_Job_Quantity that corresponds to the task being posted
        with dmManufQuantities.qryManufJobQuantities do begin
          Close;
          Sql.Clear;
          Sql.Add('SELECT '+sJobQtyName+' AS TaskQty FROM Manuf_Job_Quantities WHERE JobID LIKE '''+sJobID+''' ');
          Open;
          sTaskTotalQty := VarNullToString(FieldValues['TaskQty']);
         end;
      //do not post if totalqty = 0
         if  (sTaskTotalQty <> '0') and (sTaskTotalQty <> '') then begin

       //Post new record with JobID, Task_ID, TotalQty, CompletedQty
         with dmManufQuantities.ADOCommand1 do begin
           try
             dmManufQuantities.adocommand1.CommandText:=('INSERT INTO Manuf_Task_Quantities (JobID,Task_ID,TotalQty,CompletedQty, Schedule) ' +
               'VALUES('''+sJobID+''','''+sTaskID+''','''+sTaskTotalQty+''',0,''Unscheduled'')');
             Execute;
           except
             Cancel;
              end;
            end;
            end;
          Next;
        end;
      end;
    end;

  //UPDATE EDGEBANDER YELLOW TOTAL QTY TO TOTAL IN HOUSE
  if edInHouseDoorsDrawers.Text <> '' then begin
  fCabs := StrToInt(edInHouseDoorsDrawers.Text);
  fCabs := (fCabs * 4);
  if edShelves.Text <> '' then begin
    fShelves  := edShelves.EditingValue;
    if edInHouseDoorsDrawers.Text <> '' then fCabs := fShelves + fCabs;
  end;
  //EDGE BANDER YELLOW
  with dmManufQuantities.qrySearch2 do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Manuf_Task_Quantities WHERE JobID = '''+sJobID+''' and Task_ID = ''306'' ');
    Open;
    if dmManufQuantities.qrySearch2.RecordCount < 1 then begin
      dmManufQuantities.adocommand1.CommandText := 'INSERT INTO Manuf_Task_Quantities (JobID,Task_ID,TotalQty,CompletedQty, Schedule) ' +
               'VALUES('''+sJobID+''',''306'','''+VarToStr(fCabs)+''',0,''Unscheduled'')';
      dmManufQuantities.adocommand1.Execute;
    end;
    if dmManufQuantities.qrySearch2.RecordCount > 0 then begin
      dmManufQuantities.adocommand1.CommandText := 'UPDATE Manuf_Task_Quantities SET TotalQty = '''+VarToStr(fCabs)+''' WHERE JobID = '''+sJobID+''' and Task_ID = ''306'' ';
      dmManufQuantities.adocommand1.Execute;
      end;
    end;
  end;
//commented out by MT 4/2/18
  //EDGEBANDER SHELVES TO POST TO (306 instead of 5)
//  if edShelves.Text <> '' then begin
//  fShelves  := edShelves.EditingValue;
//  if edInHouseDoorsDrawers.Text <> '' then fShelves := fShelves + fCabs;
//
//  //EDGE BANDER SHELVES  ADD to 306
//  with dmManufQuantities.qrySearch do begin
//    Close;
//    sql.Clear;
//    sql.Add('SELECT * FROM Manuf_Task_Quantities WHERE JobID = '''+sJobID+''' and Task_ID = ''306'' ');
//    Open;
//    if RecordCount > 0 then begin   //should always have record immediately after post
//      //UPDATE TOTAL QTY IF NEEDED
//      dmManufQuantities.adocommand1.CommandText := 'UPDATE Manuf_Task_Quantities SET TotalQty = '''+VarToStr(fShelves)+''' WHERE JobID = '''+sJobID+''' and Task_ID = ''306'' ';
//      dmManufQuantities.adocommand1.Execute;
//    end else begin
//      dmManufQuantities.adocommand1.CommandText := 'INSERT INTO Manuf_Task_Quantities (JobID,Task_ID,TotalQty,CompletedQty,Schedule) VALUES('''+sJobID+''',''306'','''+VarToStr(fShelves)+''',0,''Unscheduled'')';
//      dmManufQuantities.adocommand1.Execute;
//      end;
//    end;
//    end;
    end;
  end;
end;


procedure TfrmMfgQuantitiesForm.PostManufFinishTaskQuantities;
var sOldTaskID, sNewTaskID, sTaskTotalQty, sTaskCompleteQty, sFinishQtyName, sFinishCompleteName, sSql, sWoodType, sFinishType, sFinishColor,
    sNumCabs, sCabLF, sDoors, sDrawerFaces, sPullouts, sMoldings, sMoldingsOnly, sLooseItems, sManufFinishID, sTaskGroup, sMfgFinishID, sTaskID, sGlazedPCS,
    sCompletedQty, sPercentComplete, sCompletedQtyErrorMsg, sDepartment, sAddCart, sNumCabsYellow,  sAppliedSlabs, sLoosePanels : string;
begin
  inherited;
{************ Post Finishing Job Quantities - Edit *************************************************************}

  with dmManufQuantities.qryManufJobQuantities do begin
   Close;
   Sql.Clear;
   Sql.Add('SELECT * FROM Mfg_Finishing_Quantities WHERE JobID LIKE '''+sJobID+''' AND ((Remake IS NULL) OR (Remake = 0)) ');
   Open;
   First;

   while not Eof do begin
     sMfgFinishID := FieldValues['ID'];
     sWoodType := VarToStr(FieldValues['Wood']);
     sFinishType := VarToStr(FieldValues['Finish_Type']);
     sFinishColor := VarToStr(FieldValues['Finish_Color']);
     with dmManufQuantities.qrySearch do begin
       Close;
       Sql.Clear;
       Sql.Add('SELECT * FROM Manuf_Finish_Quantities_Temp WHERE Mfg_FinishID = '''+sMfgFinishID+''' ');
       Open;
       First;
       if RecordCount > 0 then begin
         while not Eof do begin
           sCabLF := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Cabinets_TotalQty']);
           sGlazedPCS := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Glazed_TotalQty']);
           sNumCabs := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Num_of_Cabs']);
           sDoors  := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Doors_TotalQty']);
           sDrawerFaces := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['DrawerFaces_TotalQty']);
           sPullouts := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['PullOuts_TotalQty']);
           sMoldings := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Moldings_TotalQty']);
           sMoldingsOnly := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Moldings_TotalQty']);
           sLooseItems := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['LooseItems_TotalQty']);
           sMoldings := IntToStr(StrToInt(sMoldings) + StrToInt(sLooseItems)) ;
           sAddCart := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['AddCart']);
           sNumCabsYellow := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Num_Of_Cabs_Yellow']);
           sAppliedSlabs := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Frameless_AppliedSlabs']);
           sLoosePanels := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Frameless_LoosePanels']);
           sSql := ' UPDATE Manuf_Finish_Quantities_Temp SET Cabinet_LF = '''+sCabLF+''', Glazed_PCS = '''+sGlazedPCS+''', Num_of_Cabs = '''+sNumCabs+''', Doors = '''+sDoors+''', ';
           sSql := sSql + 'DrawerFaces = '''+sDrawerFaces+''', Pullouts = '''+sPullouts+''', Moldings = '''+sMoldings+''', MoldingOnly = '''+sMoldingsOnly+''', LooseItems = '''+sLooseItems+''', ';
           sSql := sSql + 'Wood_Type = '''+sWoodType+''', Finish_Type = '''+sFinishType+''', Finish_Color = '''+sFinishColor+''', ';
           sSql := sSql + 'AddCarts = '''+sAddCart+''', Num_of_Cabs_Yellow = '''+sNumCabsYellow+''', AppliedSlabs = '''+sAppliedSlabs+''', LoosePanels = '''+sLoosePanels+''' ';
           sSql := sSql + 'WHERE Mfg_FinishID = '''+sMfgFinishID+''' ';
           dmManufQuantities.ADOCommand1.CommandText := sSql;
           dmManufQuantities.ADOCommand1.Execute;
           Next;
        end;
      end;
    end;
    Next;
    end;
  end;

{************ Post Finishing Job Quantities - Insert *************************************************************}

  with dmManufQuantities.qrySearch do begin
       Close;
       Sql.Clear;
       Sql.Add('SELECT A.* FROM Mfg_Finishing_Quantities AS A LEFT JOIN Manuf_Finish_Quantities_Temp AS B on A.JobID=B.JobID AND A.Wood=B.Wood_Type ');
       Sql.Add('AND A.Finish_Type=B.Finish_Type AND A.Finish_Color=B.Finish_Color WHERE A.JobID  LIKE '''+sJobID+''' AND Manuf_FinishID IS NULL AND ((Remake IS NULL) OR (Remake = 0)) ');
       Open;
       First;
       if RecordCount > 0 then begin
         while not Eof do begin
           sMfgFinishID := FieldValues['ID'];
           sWoodType := VarToStr(FieldValues['Wood']);
           sFinishType := VarToStr(FieldValues['Finish_Type']);
           sFinishColor := VarToStr(FieldValues['Finish_Color']);
           sCabLF := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Cabinets_TotalQty']);
           sGlazedPCS := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Glazed_TotalQty']);
           sNumCabs := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Num_of_Cabs']);
           sDoors  := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Doors_TotalQty']);
           sDrawerFaces := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['DrawerFaces_TotalQty']);
           sPullouts := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['PullOuts_TotalQty']);
           sMoldings := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Moldings_TotalQty']);
           sMoldingsOnly := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Moldings_TotalQty']);
           sLooseItems := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['LooseItems_TotalQty']);
           sMoldings := IntToStr(StrToInt(sMoldings) + StrToInt(sLooseItems)) ;
           sAddCart := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['AddCart']);
           sNumCabsYellow := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Num_Of_Cabs_Yellow']);
           sAppliedSlabs := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Frameless_AppliedSlabs']);
           sLoosePanels := VarNullToZero(dmManufQuantities.qryManufJobQuantities.FieldValues['Frameless_LoosePanels']);
           with dmManufQuantities.ADOCommand1 do begin
             try
               dmManufQuantities.adocommand1.CommandText:=('INSERT INTO Manuf_Finish_Quantities_Temp (JobID,Mfg_FinishID,Wood_Type,Finish_Type,Finish_Color,Cabinet_LF, ' +
               'Num_of_Cabs,Doors,DrawerFaces,Pullouts,Moldings,MoldingOnly, LooseItems, Glazed_PCS, AddCarts, Num_of_Cabs_Yellow, AppliedSlabs, LoosePanels) ' +
               'VALUES('''+sJobID+''','''+sMfgFinishID+''','''+sWoodType+''','''+sFinishType+''','''+sFinishColor+''','''+sCabLF+''', ' +
               ''''+sNumCabs+''','''+sDoors+''','''+sDrawerFaces+''','''+sPullouts+''','''+sMoldings+''','''+sMoldingsOnly+''','''+sLooseItems+''','''+sGlazedPCS+''', '+
               ''''+sAddCart+''', '''+sNumCabsYellow+''', '''+sAppliedSlabs+''', '''+sLoosePanels+''')');
               Execute;
             except
             Cancel;
             end;
           end;
           Next;
         end;
      end;
  end;

{*********** Post Finishing Quantities - Edit Mode ******************************************************}
// Find all current finishing records for job (finishing records are distinguished by having a finish_qty value)
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Manuf_Task_Quantities.*, Finish_Quantity, Task_Code, task_type, department FROM Manuf_Task_Quantities LEFT OUTER JOIN ');
    Sql.Add('Manuf_Reference_Labor ON Manuf_Task_Quantities.Task_ID = Manuf_Reference_Labor.LaborID WHERE JobID = '''+sJobID+''' ');
    Sql.Add('AND Finish_Quantity IS NOT NULL AND ISNULL(Active,1) = 1 AND LEN(Finish_Quantity) <> 0 AND Wood_Type IS NOT NULL AND PercentComplete IS NULL');
    Open;

 //if record exists edit, otherwise skip to insert
    if RecordCount > 0 then begin
      First;
      while not Eof do begin //gather necessary info from record
        //Get the current taskID of the record
        sManufFinishID := FieldByName('Manuf_Finish_ID').AsString;
        sTaskGroup := FieldByName('Task_Type').AsString;
        sOldTaskID := FieldByName('Task_ID').AsString;
        sCompletedQty := FieldByName('CompletedQty').AsString;
        sPercentComplete := FieldByName('PercentComplete').AsString;
        sDepartment := FieldByName('Department').AsString;
        sConstructionType := 'Framed';
        if AnsiContainsText(edConstructionType.Text, 'Frameless') OR AnsiContainsText(edConstructionType.Text, 'Closet') then sConstructionType := 'Frameless';
      //get finish_Type from finish jobs table (since it may have changed)
        with dmManufQuantities.qrySearch2 do begin
          Close;
          Sql.Clear;
          Sql.Add('SELECT Finish_Type FROM Manuf_Finish_Quantities_Temp WHERE Manuf_FinishID LIKE '''+sManufFinishID+''' ');
          Open;
          sFinishType := FieldValues['Finish_Type'];
        end;

        sFinishQtyName := FieldByName('Finish_Quantity').AsString;
        sManufFinishID := FieldByName('Manuf_Finish_ID').AsString;
      //search for the total qty based off the job and finish style
        with dmManufQuantities.qryFinishPost do begin
          Close;
          Sql.Clear;
          Sql.Add('SELECT '+sFinishQtyName+' AS Finish_Task_Qty, Wood_Type, Finish_Type, Finish_Color ');
          Sql.Add('FROM Manuf_Finish_Quantities_Temp WHERE JobID LIKE '''+sJobID+''' AND Manuf_FinishID = '''+sManufFinishID+''' ');
          Open;
          sTaskTotalQty := VarNullToString(FieldValues['Finish_Task_Qty']);  //get total qty
          //sWoodType  := FieldValues['Wood_Type'];
//          sFinishType := FieldValues['Finish_Type'];
          sFinishColor := FieldValues['Finish_Color'];
        end;

        //Update task record with new total qty, and finish fields and taskID if the finish fields were changed
       sSql := ' UPDATE Manuf_Task_Quantities SET TotalQty = '''+sTaskTotalQty+''', Finish_Color = '''+sFinishColor+''' ';
       sSql := sSql + ' WHERE JobID = '''+sJobID+''' AND Manuf_Finish_ID = '''+sManufFinishID+''' AND Task_ID LIKE '''+sOldTaskID+''' ';
        dmManufQuantities.ADOCommand1.CommandText := sSql;
        dmManufQuantities.ADOCommand1.Execute;
       //Update PercentComplete if completed qty already exists
        if (sCompletedQty > '0') and (sTaskTotalQty > '0') then begin

          sPercentComplete := FloatToStr(StrToFloat(sCompletedQty)/StrToFloat(sTaskTotalQty));

          sSql := ' UPDATE Manuf_Task_Quantities SET PercentComplete = '''+sPercentComplete+''' ';
          sSql := sSql + ' WHERE JobID = '''+sJobID+''' AND Manuf_Finish_ID = '''+sManufFinishID+''' AND Task_ID LIKE '''+sNewTaskID+''' ';
          dmManufQuantities.ADOCommand1.CommandText := sSql;
          dmManufQuantities.ADOCommand1.Execute;
        end;

        Next;
      end;
   end;
  end;


{****************** Post Finishing Quantities - Insert Mode ********************************************************}

 //Pull finish records for job
  with dmManufQuantities.qryFinishPost do begin    //change qry name
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Manuf_Finish_Quantities_Temp WHERE JobID LIKE '''+sJobID+''' ');            //WHERE JobID LIKE '''+sJobID+'''
    Open;
    First;
    sConstructionType := 'Framed';
    if AnsiContainsText(edConstructionType.Text, 'Frameless') then sConstructionType := 'Frameless';
  //loop through each finish record, gathering finishing information
    while not Eof do begin
      sManufFinishID := VarToStr(FieldValues['Manuf_FinishID']);
      sWoodType := VarToStr(FieldValues['Wood_Type']);
      sFinishType := VarToStr(FieldValues['Finish_Type']);
      sFinishColor := VarToStr(FieldValues['Finish_Color']);
//      sJobID :=  FieldValues['JobID'];   //  Use for superpost
    //Search for all tasks that do NOT already have a task created (LaborID NOT IN the list of current records)
      with dmManufQuantities.qrySearch do begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * FROM Manuf_Reference_Labor WHERE Finish_Quantity IS NOT NULL AND LEN(Finish_Quantity) <> 0 AND ((Construction_Type LIKE '''+sConstructionType+''') OR (Construction_Type IS NULL)) AND Task_Code = '''+sFinishType+''' AND LaborID NOT IN( ');
        Sql.Add('SELECT Task_ID FROM Manuf_Task_Quantities WHERE JobID = '''+sJobID+''' AND Manuf_Finish_ID = '''+sManufFinishID+''' )  AND ISNULL(Active,1) = 1  ');
        Open;
        First;
        if RecordCount > 0 then begin //if records that need to be inserted exist
          while not Eof do begin
            sTaskID := dmManufQuantities.qrySearch.FieldByName('LaborID').AsString;
            sFinishQtyName := FieldByName('Finish_Quantity').AsString; //find the finish qty field name to pull total qty from
//            sFinishCompleteName := FieldByName('Finish_Complete').AsString;      //remove after super post
            sTaskTotalQty := dmManufQuantities.qryFinishPost.FieldByName(''+sFinishQtyName+'').AsString; //pull total qty
//            sTaskCompleteQty := VarNullToZero(dmManufQuantities.qryFinishPost.FieldByName(''+sFinishCompleteName+'').AsString);   //remove after superpost
            if  (sTaskTotalQty <> '0') and (sTaskTotalQty <> '') and (sManufFinishID <> '') and (sManufFinishID <> NULL) then begin
           //Update Manuf_Task_Quantities to create task record for that task and finishing style
              with dmManufQuantities.ADOCommand1 do begin
                try
                  dmManufQuantities.adocommand1.CommandText:=('INSERT INTO Manuf_Task_Quantities (JobID,Manuf_Finish_ID,Task_ID,Wood_Type,Finish_Type,Finish_Color,TotalQty,CompletedQty,Schedule) ' +
                  'VALUES('''+sJobID+''','''+sManufFinishID+''','''+sTaskID+''','''+sWoodType+''','''+sFinishType+''','''+sFinishColor+''','''+sTaskTotalQty+''',0,''Unscheduled'')');  //replace sTaskCompleteQty with '0'
                  Execute;
                except
                  Cancel;
                end;
              end;
            end;
            Next;
          end;
        end;
      end;
      Next;
    end;
  end;
  //Removed 2/14/18 - no longer allowing finish type to be edited (MT)
  //Search for finishing tasks that should not exist due to editing
//  with dmManufQuantities.qrySearch do begin
//    Close;
//    Sql.Clear;
//    Sql.Add('SELECT * FROM  Manuf_Task_Quantities INNER JOIN Manuf_Reference_Labor ');
//    Sql.Add('ON Manuf_Task_Quantities.Task_ID = Manuf_Reference_Labor.LaborID ');
//    Sql.Add('WHERE Manuf_Finish_ID IS NOT NULL AND Finish_Quantity IS NULL AND ');
//    Sql.Add('JobID = '''+sJobID+''' ');
//    Open;
//    First;
//
//    while not eof do begin
//      sTaskID := FieldValues['Task_ID'];
//      sManufFinishID := FieldValues['Manuf_Finish_ID'];
//     //VERY CAREFULLY delete bad record using JobID, Manuf_Finish_ID, and Task_ID as the unique identifier
//     if (sTaskID <> '') and (sManufFinishID <> '') and (sJobID <> '') then begin
//      sSql := ' DELETE FROM Manuf_Task_Quantities ';
//      sSql := sSql + ' WHERE JobID = '''+sJobID+''' AND Manuf_Finish_ID = '''+sManufFinishID+''' AND Task_ID LIKE '''+sTaskID+''' ';
//      dmManufQuantities.ADOCommand1.CommandText := sSql;
//      dmManufQuantities.ADOCommand1.Execute;
//      Next;
//     end;
//    end;
//  end;
end;


procedure TfrmMfgQuantitiesForm.PostManufSHQuantities;
var sTaskID, sGroupTotalQty, sGroupQtyType, sGroupQtyComments, sSql, sGroupQtyID, sNailing, sCIDepartment : string;
    iRecordID, I : integer;
begin
  inherited;
    {*************************** POST SPECIAL HARDWARE ******************************************************************************************}

  with gvSpecialHardware do begin
    DataController.GotoFirst;
  //Run through each of the Special Hardware rows
    for I := 0 to DataController.RowCount - 1 do begin
   //Find Record Index of selected record
      iRecordID := gvSpecialHardware.Controller.SelectedRecords[0].RecordIndex;
   //Find the task_type of the selected record
      sGroupQtyType := gvSpecialHardware.DataController.GetValue(iRecordID, gvSpecialHardwareSH_Type.Index);
      sGroupQtyID := gvSpecialHardware.DataController.GetValue(iRecordID, gvSpecialHardwareID.Index);
   //Find the TaskID for the task_type of selected record
      with dmManufQuantities.qrySearch do begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT LaborID FROM Manuf_Reference_Labor WHERE Task_Code LIKE ''Special Hardware'' AND ');
        Sql.Add('Task_Type LIKE '''+sGroupQtyType+''' ');
        Open;
        sTaskID := VarNullToString(FieldValues['LaborID']);
      end;
   //Search for existing Manuf_Group_Qty (if it doesn't exist it will create)
      with dmManufQuantities.qryGroupQtyPost do begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * FROM Manuf_Task_Quantities INNER JOIN Manuf_Reference_Labor ON Task_ID = LaborID WHERE JobID = '''+sJobID+''' ');
        Sql.Add(' AND Task_Code LIKE ''Special Hardware'' AND Mfg_GroupID = '''+sGroupQtyID+''' ');
        Open;
        Edit;
        FieldValues['Task_ID'] := sTaskID;
        FieldValues['JobID'] := sJobID;
        FieldValues['TotalQty'] := gvSpecialHardware.DataController.GetValue(iRecordID, gvSpecialHardwareTotalQty.Index);
        FieldValues['Group_Comments'] := gvSpecialHardware.DataController.GetValue(iRecordID, gvSpecialHardwareComments.Index);
        FieldValues['Mfg_GroupID'] := sGroupQtyID;
        Post;
      end;
    //Go to next Special Hardware record
      DataController.GotoNext
    end;
  end;

{*************************** POST CUSTOM ITEMS ******************************************************************************************}
 // if bEdit or bInsert then begin
  with gvCustomItems do begin
    DataController.GotoFirst;
    for I := 0 to DataController.RowCount - 1 do begin
   //Find Record Index of selected record
      iRecordID := gvCustomItems.Controller.SelectedRecords[0].RecordIndex;
      sGroupQtyType := gvCustomItems.DataController.GetValue(iRecordID, gvCustomItemsCustomItem.Index);
      sGroupQtyID := gvCustomItems.DataController.GetValue(iRecordID, gvCustomItemsID.Index);
      sCIDepartment := VarNullToString(gvCustomItems.DataController.GetValue(iRecordID, gvCustomItemsDepartment.Index));
      if sCIDepartment = 'Nailing' then sNailing := 'True' else sNailing := 'False';
      with dmManufQuantities.qrySearch do begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT LaborID FROM Manuf_Reference_Labor WHERE Department LIKE '''+sCIDepartment+''' AND ');
        Sql.Add('Task_Type LIKE ''%'' + '''+sGroupQtyType+''' ');
        Open;
        sTaskID := VarNullToString(FieldValues['LaborID']);
        end;

        with dmManufQuantities.qryGroupQtyPost do begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * FROM Manuf_Task_Quantities INNER JOIN Manuf_Reference_Labor ON Task_ID = LaborID WHERE JobID = '''+sJobID+''' ');
        Sql.Add('AND Department LIKE '''+sCIDepartment+''' AND Mfg_GroupID = '''+sGroupQtyID+'''  ');
        Open;
        Edit;
        FieldValues['TotalQty'] := gvCustomItems.DataController.GetValue(iRecordID, gvCustomItemsTotalQty.Index);
        FieldValues['Group_Comments'] := gvCustomItems.DataController.GetValue(iRecordID, gvCustomItemsComments.Index);
        FieldValues['JobID'] := sJobID;
        FieldValues['Task_ID'] := sTaskID;
        FieldValues['Mfg_GroupID'] := sGroupQtyID;
        FieldValues['Nailing'] := sNailing;
        Post;
      end;
      DataController.GotoNext
    end;
  end;
end;



procedure TfrmMfgQuantitiesForm.btnPostClick(Sender: TObject);
var sSql, sPullOutsTotal, sDDPTotalHours, sPullOuts, sSHRate, sSHType, sCIType, sCIRate, sCITotalHrs, sCITotalQty, sSHTotalHrs, sSHTotalQty, sSumCabinets, sSumGlazed, sSumDoors, sSumDrawers, sSumDDPCleanCompleted, sSumCabinetsComp, sSumGlazedComp, sSumDrawersComp, sSumDoorsComp,
    sSumShelves, sSumSmallTops, sSumLargeTops, sSumMoldings, sSumShelvesComp, sSumSmallTopsComp, sSumLargeTopsComp, sSumMoldingsComp, sSumPullOuts, sSumDDP, sDDPCartQty, sSumMoldingsCompleted, sCIBaseLine, sCITotalActual : string;
    sFinishDDPTotal, sFinishDDPCartQty, sFinishDDPCartValueQty, sFinishLaborType, sDDPLaborRate, sDDPCleanLaborRate, sSumDDPCompleted, sFinishID, sFinishTask, sSumTowlineHrs, sSumCleanHrs, sSumMoldingsTowCompleted : String;
    sFinishCabinetTotal, sFinishCabinetCartQty, sCabinetMaskLaborRate, sSumCabinetMaskHrs, sSumCabinetMask, sSumCabinetsMaskCompleted, sSumCabinetCartQty,sSumMoldingCleanHrs, sSumMoldingTowHrs, sSumMoldingsCleanCompleted : String;
    sLooseItemsTotal, sLooseItemsCartQty, sLooseItemTowlineLaborRate, sLooseItemsQALaborRate, sSumLooseItems, sSumLooseItemsCartQty, sSumLooseItemsTowlineCompleted, sSumLooseItemsQACompleted, sSumLooseItemsTowlineHrs, sSumLooseItemsQAHrs : string;
    sFinishMoldingsCartQty, sDDPMCartQty, sCartLaps, sDDPCartLaps, sMoldingsCartLaps, sCabinetsCartLaps, sLooseItemsCartLaps, sDDPMCartLaps, sMoldingsTowlineLaborRate, sMoldingsQALaborRate, sDDPGlazingTotal, sMoldingGlazingTotal : string;
    sDDPGlazingLaborRate, sMoldingsGlazingLaborRate, sSumDDPGlazing, sSumMoldingsGlazing, sSumDDPGlazingCompleted, sSumMoldingsGlazing_Completed, sSumDDPGlazingHrs, sCabinetsGlazingLaborRate, sCabinetsQALaborRate, sSumMoldingsGlazingHrs : String;
    sSumCabinetTowlineHrs, sSumCabinetsTowlineCompleted, sSumCabinetTowline, sCabinetsTowLaborRate, sCabinetsTowlineTotal, sSumCabinetsQAHrs, sSumCabinetsGlazingHrs, sSumCabinetsQACompleted, sSumCabinetsGlazingCompleted, sSumCabinetsGlazing, sSumCabinetsQA, sCabinetsQATotal, sCabinetsGlazingTotal, sSHBaselineRate : String;
    sSHCompleteQty, sSHCompleteHrs, sCICompletedQty, sCICompletedHrs, sSHBaselineTotal, sDoorDeptTotal, sMoldingsOnlyTotal : string;


    iRecordID, I : Integer;
begin
  inherited;

//  if edClosedByMfg.Date <> -700000 then begin
//   MessageDlg('Unable to post: Job closed by manufacturing.', mtError, [mbCancel], 0);
//   exit;
//  end;

     Toolbar1.Setfocus;

     //Prevent posting blank finish value  //Not working since some columns set to visible false
//    if dmMfgQuantities.qryFinishQuantities.State in [dsInsert] then begin
//      for I := 0 to gvFinishingQuantities.VisibleColumnCount - 1 do begin
//        if gvFinishingQuantities.DataController.GetValue(-1, I) = NULL then begin
//          messagedlg('All Finish quantity fields are required.', mtError, [mbOK], 0);
//          Toolbar1.SetFocus;
//          exit;
//        end;
//      end;
//    end;



{  ****** POST MAIN QUANTITIES TO MfgDeptTask *******************************************************************************************************************************************************  }

     //post quantities to Mfg Quantities Table
     with dmMfgQuantities.qryJobQuantities do begin
          if State = (dsInsert) then begin
               FieldValues['LoggedInDate']:= Now;
               FieldValues['LoggedInBy']  := gasBinder.UserID;
               FieldValues['JobID']       := sJobID;
               Post;
               end
          else begin
               Edit;
               FieldValues['JobID']           := sJobID;
               FieldValues['LastUpdatedDate']:= Now;
               FieldValues['LastUpdatedBy']  := gasBinder.UserID;
               Post;
               end;

   end;

{  ************************************************************************************************************************************************************************************  }


{  ******* POST FINISHING TOTALS AND COMPLETES *********************************************************************************************************************************************************************************  }

  if dmMfgQuantities.qryFinishQuantities.State in [dsInsert] then begin
  sFinishType := gvFinishingQuantities.DataController.GetValue(-1, gvFinishingQuantitiesFinish_Type.Index);

     with dmMfgQuantities.qryFinishQuantities do begin
       Edit;
       FieldValues['JobID']                         := sJobID;
       Post;

       sFinishID            := FieldValues['ID'];

       if sFinishType <> 'Unfinished' then begin
       end

       else begin
         sCabinetsTowlineTotal := '0';
         sFinishCabinetTotal   := '0';
         sCabinetsQATotal      := '0';
         sCabinetsTowlineTotal := '0';
       end;
       //Get Totals for Glazing Tasks
       if (sFinishType = 'Stain/Glaze') or
          (sFinishType = 'Special Stain') or
          (sFinishType = 'Paint/Glaze') or
          (sFinishType = 'Special/Glaze') or
          (sFinishType = 'Special Paint') then begin

          sDDPGlazingTotal := '0';//FloatToStr(StrToFloat(sDoorsTotal) + StrToFloat(sDrawerFacesTotal) + StrToFloat(sPullOutsTotal));
          sMoldingGlazingTotal  := '0'; //sMoldingsTotal;
          sCabinetsGlazingTotal := '0'; //FieldValues['Cabinets_TotalQty'];

          end
       else begin
          sDDPGlazingTotal := '0';
          sMoldingGlazingTotal := '0';
          sCabinetsGlazingTotal := '0';
       end;
     end;

  end; //END INSERT MODE FOR FINISHING

{  ****************************************************************************************************************************************************************************************  }

{  ******* FINISHING - EDIT MODE  **********************************************************************************************************************************************************  }

  if dmMfgQuantities.qryFinishQuantities.State in [dsEdit] then begin
     iRecordID  := gvFinishingQuantities.Controller.SelectedRecords[0].RecordIndex;
     //Select finish type before posting
     sFinishType := gvFinishingQuantities.DataController.GetValue(iRecordID, gvFinishingQuantitiesFinish_Type.Index);

     //POST UPDATES TO FINISH QUANTITIES
     with dmMfgQuantities.qryFinishQuantities do begin
       Edit;
       Post;
       sFinishID            := FieldValues['ID'];
       sCabinetTotal        := VarNullToString(FieldValues['Cabinets_TotalQty']);
       sDoorsTotal          := VarNullToString(FieldValues['Doors_TotalQty']);
       sDrawerFacesTotal    := VarNullToString(FieldValues['DrawerFaces_TotalQty']);
       sMoldingsTotal       := VarNullToString(FieldValues['Moldings_TotalQty']);
       sMoldingsOnlyTotal   := VarNullToString(FieldValues['Moldings_TotalQty']);
       sPullOutsTotal       := VarNullToString(FieldValues['PullOuts_TotalQty']);
       sLooseItemsTotal     := VarNullToString(FieldValues['LooseItems_TotalQty']);
       sMoldingsTotal       := '0';//IntToStr(StrToInt(sMoldingsTotal) + StrToInt(sLooseItemsTotal));

      if sFinishType <> 'Unfinished' then begin
     end
       else begin
       sCabinetsQATotal      := '0';
       sCabinetsTowlineTotal := '0';
       sCabinetsTowlineTotal := '0';
     end;

       //Get Totals for Glazing Tasks
       if (sFinishType = 'Stain/Glaze') or
          (sFinishType = 'Special Stain') or
          (sFinishType = 'Paint/Glaze') or
          (sFinishType = 'Special/Glaze') or
          (sFinishType = 'Special Paint') then begin
          end
       else begin
          sDDPGlazingTotal := '0';
          sMoldingGlazingTotal := '0';
          sCabinetsGlazingTotal := '0';
       end;
     end;
  end; //END FINISHING - EDIT MODE

{  ****************************************************************************************************************************************************************************************  }
{  ****** SPECIAL HARDWARE ****************************************************************************************************************************************************************  }

//  INSERT ONLY
//  if dmMfgQuantities.qrySpecialHardware.State in [dsInsert] then
//  begin

{  ****************************************************************************************************************************************************************************************  }
    //POST NEW SPECIAL HARDWARE QUANTITY RECORD
//     with dmMfgQuantities.qrySpecialHardware do
//     begin
//       Edit;
//       FieldValues['JobID']           := sJobID;
//       FieldValues['Completed']       := '0';
//       FieldValues['PercentComplete'] := '0';
//       Post;
//       sSHType     := FieldValues['SH_Type'];
//     end;
//
//     //Get Labor Rate
//     with dmMfgQuantities.qrySpecialHardwareRate do
//     begin
//       Close;
//       Sql.Clear;
//       Sql.Add('SELECT Top(1) Task_Time_MinsPerUnit, Baseline_UnitsPerHour FROM Manuf_Reference_Labor ');
//       Sql.Add('WHERE Task_Code LIKE ''Special Hardware'' AND Task_Type LIKE ''' + sSHType + ''' ');
//       Open;
//       sSHRate := FieldValues['Task_Time_MinsPerUnit'];
//       sSHBaselineRate := FieldValues['Baseline_UnitsPerHour'];
//     end;
//   end;
//
//{  **** SPECIAL HARDWARE EDIT ************************************************************************************************************************************************************************************  }
//   if dmMfgQuantities.qrySpecialHardware.State in [dsEdit] then
//   begin
//    //POST NEW SPECIAL HARDWARE QUANTITY RECORD
//     with dmMfgQuantities.qrySpecialHardware do
//     begin
//       Edit;
//       Post;
//       sSHType     := FieldValues['SH_Type'];
//     end;
//   end;  //SPECIAL HARDWARE INSERT

{  ******** CUSTOM ITEMS ********************************************************************************************************************************************************************************  }

//     // INSERT ONLY
//  if dmMfgQuantities.qryCustomItems.State in [dsInsert] then
//    begin
//    bInsert := True;
//    //POST NEW CUSTOM ITEMS QUANTITY RECORD
//     with dmMfgQuantities.qryCustomItems do
//     begin
//       Edit;
//       FieldValues['JobID']           := sJobID;
//       FieldValues['Completed']       := '0';
//       FieldValues['PercentComplete'] := '0';
//       Post;
//       sCIType                := FieldValues['CustomItem'];
//     end;
//  end;

{  ****** CUSTOM ITEMS EDIT *********************************************************************************************************************************************************************************  }
//  if dmMfgQuantities.qryCustomItems.State in [dsEdit] then
//  begin
//    //POST NEW CUSTOM ITEMS QUANTITY RECORD
//    with dmMfgQuantities.qryCustomItems do
//    begin
//      Edit;
//      Post;
//      sCIType := FieldValues['CustomItem'];
//    end;
//  end;
{  ****************************************************************************************************************************************************************************************  }

 //Post new record quantities
  PostManufQuantities;
  PostManufSHQuantities;
  PostManufFinishTaskQuantities;

  frmMfgQuantities.PCTRefreshButton1.Click;

  {$region 'Post to _MfgPartsQty Table for Custom Items' }
  if cdsCIPartsQty.State in [dsEdit, dsInsert] then cdsCIPartsQty.Post;
  if cdsCIPartsQty.ChangeCount > 0 then cdsCIPartsQty.ApplyUpdates(0);

  cdsCIPartsQty.Refresh;

  UpdateCustomTasks;

  {$endregion '' }

  {$region 'Post to _MfgPartsQty Table for Special Hardware' }
  if cdsSHPartsQty.State in [dsEdit, dsInsert] then cdsSHPartsQty.Post;
  if cdsSHPartsQty.ChangeCount > 0 then cdsSHPartsQty.ApplyUpdates(0);

  cdsSHPartsQty.Refresh;

  UpdateSpecialHardwareTasks;

  {$endregion '' }

  qryCITasksQty.Close;
  qryCITasksQty.Parameters.ParamByName('JobID').Value := sJobID;
  qryCITasksQty.Open;

  qrySHTasksQty.Close;
  qrySHTasksQty.Parameters.ParamByName('JobID').Value := sJobID;
  qrySHTasksQty.Open;

  btnPost.Enabled     := False;
  btnCancel.Enabled   := False;
end;


procedure TfrmMfgQuantitiesForm.btnSuperPostClick(Sender: TObject);
var sTaskID, sTaskTotalQty, sTaskCompleteQty, sJobQtyName, sSql, sJobIDUpdate : string;
begin
  inherited;

end;

procedure TfrmMfgQuantitiesForm.cbMillingPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmMfgQuantitiesForm.cdsCIPartsQtyBeforePost(DataSet: TDataSet);
begin
  inherited;
  if DataSet.FieldByName('TotalPartQty').AsString = ''  then
  begin
    MessageDlg('Blanks are not allowed in the Qty value.', mtError, [mbOK], 0);
    Abort;
  end;

  if cdsCustomParts.Locate('PartID',DataSet.FieldByName('PartID').AsInteger,[]) then
  begin
    if (cdsCustomParts.FieldByName('MaxValue').AsFloat <> 0) and
       (DataSet.FieldByName('TotalPartQty').AsFloat > cdsCustomParts.FieldByName('MaxValue').AsFloat) then
    begin
      if (MessageDlg('You entered '+FloatToStr(DataSet.FieldByName('TotalPartQty').AsFloat)+'.  Continue? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
        Abort;
    end;
  end;
end;

procedure TfrmMfgQuantitiesForm.cdsCIPartsQtyNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('JobID').AsInteger := StrToInt(sJobID);
end;

procedure TfrmMfgQuantitiesForm.cdsSHPartsQtyBeforePost(DataSet: TDataSet);
begin
  inherited;
  if DataSet.FieldByName('TotalPartQty').AsString = ''  then
  begin
    MessageDlg('Blanks are not allowed in the Qty value.', mtError, [mbOK], 0);
    Abort;
  end;

  if cdsSpecialHardwareParts.Locate('PartID',DataSet.FieldByName('PartID').AsInteger,[]) then
  begin
    if (cdsSpecialHardwareParts.FieldByName('MaxValue').AsFloat <> 0) and
       (DataSet.FieldByName('TotalPartQty').AsFloat > cdsSpecialHardwareParts.FieldByName('MaxValue').AsFloat) then
    begin
      if (MessageDlg('You entered '+FloatToStr(DataSet.FieldByName('TotalPartQty').AsFloat)+'.  Continue? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
        Abort;
    end;
  end;
end;

procedure TfrmMfgQuantitiesForm.cdsSHPartsQtyNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('JobID').AsInteger := StrToInt(sJobID);
end;

procedure TfrmMfgQuantitiesForm.cxTabControl1Change(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourglass;

  if cxTabControl1.TabIndex = 0 then begin
    LoadQuantitiesForm;
    pnlTaskHours.Visible  := False;
    dmManufQuantities.qryTaskQty.Close;
    dmManufQuantities.qryGroupQty.Close;
  end;

  if cxTabControl1.TabIndex = 1 then begin
    with dmManufQuantities.qryTaskQty do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Manuf_Task_Quantities_View WHERE JobID = '''+sJobID+''' ORDER BY Sort_Dept, Sort_Task ');
      Open;
      end;
    pnlTaskHours.Visible  := True;
    btnPost.Enabled   := False;
    btnCancel.Enabled := False;
    btnSuperPost.Visible := False;
    btnGroupSuperPost.Visible := False;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Scheduled Tasks for Job #' + sJobNumFull;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmMfgQuantitiesForm.edAMPanelsExit(Sender: TObject);
var iRaised, iQuarter, iTotal : Integer;
begin
  inherited;
  if (edAMPanels.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edAMPanels.SetFocus;
    exit;
    end;

  if edBrentwoodPanels.Text = '' then iRaised := 0 else iRaised := StrToInt(edBrentwoodPanels.Text);
  if edAMPanels.Text = '' then iQuarter := 0 else iQuarter := StrToInt(edAMPanels.Text);
  iTotal := iRaised + iQuarter;
  edPanelAppliedMolding.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edAMPanels_FExit(Sender: TObject);
var iRaised, iQuarter, iTotal : Integer;
begin
  inherited;

  if (edAMPanels_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edAMPanels_F.SetFocus;
    exit;
    end;

  if edBrentwoodPanels_F.Text = '' then iRaised := 0 else iRaised := StrToInt(edBrentwoodPanels_F.Text);
  if edAMPanels_F.Text = '' then iQuarter := 0 else iQuarter := StrToInt(edAMPanels_F.Text);
  iTotal := iRaised + iQuarter;
  edPanelAppliedMolding_F.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edAppliedSlabs_FExit(Sender: TObject);
var iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iTotal2, iSlabs, iBPN, iCorbels, iPullouts : Integer;
begin
  inherited;
  if (edAppliedSlabs_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edAppliedSlabs_F.SetFocus;
    exit;
    end;
    UpdateEuroTotalDoors;

//  if edDoors_F.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors_F.Text);
//  if edDoorsInHouse_F.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse_F.Text);
//  if edDrawerFaces_F.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces_F.Text);
//  if edDrawerFacesInHouse_F.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse_F.Text);
//  if edAppliedSlabs_F.Text = '' then iSlabs := 0 else iSlabs := StrToInt(edAppliedSlabs_F.Text);
//  if edBPN_FFB_F.Text = '' then iBPN := 0 else iBPN := StrToInt(edBPN_FFB_F.Text);
//  if edCorbels_F.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels_F.Text);
//  if edPulloutShelves_F.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves_F.Text);
//
//  iTotal := iDoors + iDrawers + iSlabs + iDoorsInHouse + iDrawersInHouse + iBPN;
//  iTotal2:= iDoors + iDrawers + iBPN + iDoorsInHouse + iDrawersInHouse + iPullouts + iCorbels;
//  edDoorDrawerSlabs_F.Text    := IntToStr(iTotal);
//  edDoorDrawerCorbels_F.Text  := IntToStr(iTotal2);
end;

procedure TfrmMfgQuantitiesForm.edBeadedOpeningsExit(Sender: TObject);
begin
  inherited;
    if (edBeadedOpenings.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edBeadedOpenings.SetFocus;
    exit;
    end;
end;

procedure TfrmMfgQuantitiesForm.edBeadedOpenings_FExit(Sender: TObject);
begin
  inherited;
    if (edBeadedOpenings_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edBeadedOpenings_F.SetFocus;
    exit;
    end;
end;

procedure TfrmMfgQuantitiesForm.edBPN_FFB_FExit(Sender: TObject);
var iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iTotal2, iSlabs, iBPN, iCorbels, iPullouts : Integer;
begin
  inherited;
  if (edBPN_FFB_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edBPN_FFB_F.SetFocus;
    exit;
    end;

    UpdateEuroTotalDoors;
  //if edDoors_F.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors_F.Text);
//  if edDoorsInHouse_F.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse_F.Text);
//  if edDrawerFaces_F.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces_F.Text);
//  if edDrawerFacesInHouse_F.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse_F.Text);
//  if edAppliedSlabs_F.Text = '' then iSlabs := 0 else iSlabs := StrToInt(edAppliedSlabs_F.Text);
//  if edBPN_FFB_F.Text = '' then iBPN := 0 else iBPN := StrToInt(edBPN_FFB_F.Text);
//  if edCorbels_F.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels_F.Text);
//  if edPulloutShelves_F.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves_F.Text);
//
//  iTotal := iDoors + iDrawers + iSlabs + iDoorsInHouse + iDrawersInHouse + iBPN;
//  iTotal2:= iDoors + iDrawers + iBPN + iDoorsInHouse + iDrawersInHouse + iPullouts + iCorbels;
//  edDoorDrawerSlabs_F.Text    := IntToStr(iTotal);
//  edDoorDrawerCorbels_F.Text  := IntToStr(iTotal2);
end;

procedure TfrmMfgQuantitiesForm.edBrentwoodPanelsExit(Sender: TObject);
var iRaised, iQuarter, iTotal : Integer;
begin
  inherited;
  if (edBrentwoodPanels.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edBrentwoodPanels.SetFocus;
    exit;
    end;

  if edBrentwoodPanels.Text = '' then iRaised := 0 else iRaised := StrToInt(edBrentwoodPanels.Text);
  if edAMPanels.Text = '' then iQuarter := 0 else iQuarter := StrToInt(edAMPanels.Text);
  iTotal := iRaised + iQuarter;
  edPanelAppliedMolding.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edBrentwoodPanels_FExit(Sender: TObject);
var iRaised, iQuarter, iTotal : Integer;
begin
  inherited;
  if (edBrentwoodPanels_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edBrentwoodPanels_F.SetFocus;
    exit;
    end;

  if edBrentwoodPanels_F.Text = '' then iRaised := 0 else iRaised := StrToInt(edBrentwoodPanels_F.Text);
  if edAMPanels_F.Text = '' then iQuarter := 0 else iQuarter := StrToInt(edAMPanels_F.Text);
  iTotal := iRaised + iQuarter;
  edPanelAppliedMolding_F.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.UpdateTotalSheetCount;
begin
  edClosetTotalSheet.Text := FloatToStr((StrToIntDef(edClosetBox3QSheet.Text, 0)/32) + (StrToIntDef(edClosetBox1QSheet.Text,0)/32) + (StrToIntDef(edClosetDoorsDrawerSheet.Text,0)/32));
end;

procedure TfrmMfgQuantitiesForm.edClosetAresDoorPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  UpdateTotalAres;
end;

procedure TfrmMfgQuantitiesForm.UpdateCustomTasks;
var
  PartsQtyID: integer;
  JobID: integer;
  LaborID: integer;
  PartID: integer;
begin
  // for each PartsQty, get PartsTasks,
  cdsCITasksQty.Close;
  datCITasksQty.Parameters.ParamByName('JobID').Value := cdsCIPartsQty.FieldByName('JobID').AsInteger;
  cdsCITasksQty.Open;

  cdsCIPartsQty.First;
  while not cdsCIPartsQty.eof do
  begin
    qryPartsTasks.Close;
    qryPartsTasks.Parameters.ParamByName('PartID').Value := cdsCIPartsQty.FieldByName('PartID').AsInteger;
    qryPartsTasks.Open;
    qryPartsTasks.First;
    while not qryPartsTasks.eof do
    begin
      PartsQtyID := cdsCIPartsQty.FieldByName('PartsQtyID').AsInteger;
      JobID := cdsCIPartsQty.FieldByName('JobID').AsInteger;
      LaborID := qryPartsTasks.FieldByName('LaborID').AsInteger;
      PartID := cdsCIPartsQty.FieldByName('PartID').AsInteger;

      if cdsCITasksQty.Locate('PartsQtyID;JobID;Task_ID',VarArrayOf([PartsQtyID,JobID,LaborID]),[]) then
      begin
        cdsCITasksQty.Edit;
        cdsCITasksQty.FieldByName('TotalQty').AsFloat := cdsCIPartsQty.FieldByName('TotalPartQty').AsFloat;
        cdsCITasksQty.Post;
      end
      else
      begin
        cdsCITasksQty.Insert;
        cdsCITasksQty.FieldByName('JobID').AsInteger := JobID;
        cdsCITasksQty.FieldByName('TotalQty').AsFloat := cdsCIPartsQty.FieldByName('TotalPartQty').AsFloat;
        cdsCITasksQty.FieldByName('PartsQtyID').AsInteger := PartsQtyID;
        cdsCITasksQty.FieldByName('PartID').AsInteger := PartID;
        cdsCITasksQty.FieldByName('Task_ID').AsInteger := LaborID;
        cdsCITasksQty.Post;
      end;
      qryPartsTasks.Next;
    end;
    cdsCIPartsQty.Next;
  end;
  if cdsCITasksQty.State in [dsEdit, dsInsert] then cdsCITasksQty.Post;
  if cdsCITasksQty.ChangeCount > 0 then cdsCITasksQty.ApplyUpdates(0);
end;

procedure TfrmMfgQuantitiesForm.UpdateTotalAres;
begin
  edClosetTotalAres.Text := FloatToStr(StrToIntDef(edClosetAresDoors.Text, 0) + StrToIntDef(edClosetAresDF.Text,0));
end;

procedure TfrmMfgQuantitiesForm.edClosetBox3QSheetPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  UpdateTotalSheetCount;
end;

procedure TfrmMfgQuantitiesForm.UpdateTotalCNC;
begin
 edClosetTotalCNC.Text := FloatToStr((StrToIntDef(edClosetPartitions.Text, 0)/2) + (StrToIntDef(edClosetSharedPartitions.Text,0)) + (StrToIntDef(edClosetNumofCabs.Text,0)) + (StrToIntDef(edClosetShoeShelves.Text,0))/2);
end;

procedure TfrmMfgQuantitiesForm.UpdateTotalDDBuyout;
begin
  edClosetTotalDDBuyOut.Text := FloatToStr(StrToIntDef(edClosetDoorsBuyOut.Text, 0) + StrToIntDef(edClosetDFBuyOut.Text,0));
end;

procedure TfrmMfgQuantitiesForm.UpdateShakerInHouse;
begin
  edTotalShakerInHouse.Text := FloatToStr(StrToIntDef(edShakerDoorsInHouse.Text, 0) + StrToIntDef(edShakerDFInHouse.Text,0));
end;

procedure TfrmMfgQuantitiesForm.UpdateSpecialHardwareTasks;
var
  PartsQtyID: integer;
  JobID: integer;
  LaborID: integer;
  PartID: integer;
begin
  // for each PartsQty, get PartsTasks,
  cdsSHTasksQty.Close;
  datSHTasksQty.Parameters.ParamByName('JobID').Value := cdsSHPartsQty.FieldByName('JobID').AsInteger;
  cdsSHTasksQty.Open;

  cdsSHPartsQty.First;
  while not cdsSHPartsQty.eof do
  begin
    qryPartsTasks.Close;
    qryPartsTasks.Parameters.ParamByName('PartID').Value := cdsSHPartsQty.FieldByName('PartID').AsInteger;
    qryPartsTasks.Open;
    qryPartsTasks.First;
    while not qryPartsTasks.eof do
    begin
      PartsQtyID := cdsSHPartsQty.FieldByName('PartsQtyID').AsInteger;
      JobID := cdsSHPartsQty.FieldByName('JobID').AsInteger;
      LaborID := qryPartsTasks.FieldByName('LaborID').AsInteger;
      PartID := cdsSHPartsQty.FieldByName('PartID').AsInteger;

      if cdsSHTasksQty.Locate('PartsQtyID;JobID;Task_ID',VarArrayOf([PartsQtyID,JobID,LaborID]),[]) then
      begin
        cdsSHTasksQty.Edit;
        cdsSHTasksQty.FieldByName('TotalQty').AsFloat := cdsSHPartsQty.FieldByName('TotalPartQty').AsFloat;
        cdsSHTasksQty.Post;
      end
      else
      begin
        cdsSHTasksQty.Insert;
        cdsSHTasksQty.FieldByName('JobID').AsInteger := JobID;
        cdsSHTasksQty.FieldByName('TotalQty').AsFloat := cdsSHPartsQty.FieldByName('TotalPartQty').AsFloat;
        cdsSHTasksQty.FieldByName('PartsQtyID').AsInteger := PartsQtyID;
        cdsSHTasksQty.FieldByName('PartID').AsInteger := PartID;
        cdsSHTasksQty.FieldByName('Task_ID').AsInteger := LaborID;
        cdsSHTasksQty.Post;
      end;
      qryPartsTasks.Next;
    end;
    cdsSHPartsQty.Next;
  end;
  if cdsSHTasksQty.State in [dsEdit, dsInsert] then cdsSHTasksQty.Post;
  if cdsSHTasksQty.ChangeCount > 0 then cdsSHTasksQty.ApplyUpdates(0);
end;

procedure TfrmMfgQuantitiesForm.edClosetDoorsBuyOutPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  UpdateTotalDDBuyout;
end;

procedure TfrmMfgQuantitiesForm.edClosetPartitionsPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  UpdateTotalCNC;
end;

procedure TfrmMfgQuantitiesForm.edCorbelsExit(Sender: TObject);
var iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iCorbels, iPullouts : Integer;
begin
  inherited;
  if (edCorbels.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edCorbels.SetFocus;
    exit;
    end;

  if edDoors.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors.Text);
  if edDoorsInHouse.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse.Text);
  if edDrawerFaces.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces.Text);
  if edDrawerFacesInHouse.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse.Text);
  if edPulloutShelves.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves.Text);
  if edCorbels.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels.Text);

  iTotal := iDoors + iDrawers + iPullouts + iDoorsInHouse + iDrawersInHouse + iCorbels;
  edDoorAndDrawerFaces.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edCorbels_FExit(Sender: TObject);
var iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iTotal2, iSlabs, iBPN, iCorbels, iPullouts : Integer;
begin
  inherited;
  if (edCorbels_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edCorbels_F.SetFocus;
    exit;
    end;
    UpdateEuroTotalDoors;

//  if edDoors_F.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors_F.Text);
//  if edDoorsInHouse_F.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse_F.Text);
//  if edDrawerFaces_F.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces_F.Text);
//  if edDrawerFacesInHouse_F.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse_F.Text);
//  if edAppliedSlabs_F.Text = '' then iSlabs := 0 else iSlabs := StrToInt(edAppliedSlabs_F.Text);
//  if edBPN_FFB_F.Text = '' then iBPN := 0 else iBPN := StrToInt(edBPN_FFB_F.Text);
//  if edCorbels_F.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels_F.Text);
//  if edPulloutShelves_F.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves_F.Text);
//
//  iTotal := iDoors + iDrawers + iSlabs + iDoorsInHouse + iDrawersInHouse + iBPN;
//  iTotal2:= iDoors + iDrawers + iBPN + iDoorsInHouse + iDrawersInHouse + iPullouts + iCorbels;
//  edDoorDrawerSlabs_F.Text    := IntToStr(iTotal);
//  edDoorDrawerCorbels_F.Text  := IntToStr(iTotal2);
end;

procedure TfrmMfgQuantitiesForm.edCustomJobLFExit(Sender: TObject);
var iTotal, iCustom, iProduction : Integer;
begin
  inherited;
  if (edCustomJobLF.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edCustomJobLF.SetFocus;
    exit;
    end;

  if edCustomJobLF.Text = '' then iCustom := 0 else iCustom := StrToInt(edCustomJobLF.Text);
  if edProductionJobLF.Text = '' then iProduction := 0 else iProduction := StrToInt(edProductionJobLF.Text);
  iTotal := iCustom + iProduction;
  edTotalJobLF.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edCustomJobLFKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_Return then key := VK_Tab;
end;

function TfrmMfgQuantitiesForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmMfgQuantitiesForm.edCustomJobLFPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  end;

procedure TfrmMfgQuantitiesForm.edDoorsExit(Sender: TObject);
var iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iCorbels, iPullouts : Integer;
begin
  inherited;
  if (edDoors.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edDoors.SetFocus;
    exit;
    end;

  if edDoors.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors.Text);
  if edDoorsInHouse.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse.Text);
  if edDrawerFaces.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces.Text);
  if edDrawerFacesInHouse.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse.Text);
  if edPulloutShelves.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves.Text);
  if edCorbels.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels.Text);

  iTotal := iDoors + iDrawers + iPullouts + iDoorsInHouse + iDrawersInHouse + iCorbels;
  edDoorAndDrawerFaces.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edDoorsInHouseExit(Sender: TObject);
var iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iTotal2, iCorbels, iPullouts : Integer;
begin
  inherited;
  if (edDoorsInHouse.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edDoorsInHouse.SetFocus;
    exit;
    end;

  if edDoors.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors.Text);
  if edDoorsInHouse.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse.Text);
  if edDrawerFaces.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces.Text);
  if edDrawerFacesInHouse.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse.Text);
  if edPulloutShelves.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves.Text);
  if edCorbels.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels.Text);

  iTotal := iDoors + iDrawers + iPullouts + iDoorsInHouse + iDrawersInHouse + iCorbels;
  iTotal2:= iDoorsInHouse + iDrawersInHouse;
  edDoorAndDrawerFaces.Text := IntToStr(iTotal);
  edInHouseDoorsDrawers.Text:= IntToStr(iTotal2);
end;

procedure TfrmMfgQuantitiesForm.edDoorsInHouse_FExit(Sender: TObject);
begin
  inherited;
  if (edDoorsInHouse_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edDoorsInHouse_F.SetFocus;
    exit;
    end;
  UpdateEuroTotalDoors;
end;

procedure TfrmMfgQuantitiesForm.UpdateEuroTotalDoors;
var iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iTotal2, iSlabs, iBPN, iCorbels, iPullouts : Integer;
begin

  if edDoors_F.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors_F.Text);
  if edDoorsInHouse_F.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse_F.Text);
  if edDrawerFaces_F.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces_F.Text);
  if edDrawerFacesInHouse_F.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse_F.Text);
  if edAppliedSlabs_F.Text = '' then iSlabs := 0 else iSlabs := StrToInt(edAppliedSlabs_F.Text);
  if edBPN_FFB_F.Text = '' then iBPN := 0 else iBPN := StrToInt(edBPN_FFB_F.Text);
  if edCorbels_F.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels_F.Text);
  if edPulloutShelves_F.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves_F.Text);

  iTotal := iDoors + iDrawers + iSlabs + iDoorsInHouse + iDrawersInHouse + iBPN;
  iTotal2:= iDoors + iDrawers + iBPN + iDoorsInHouse + iDrawersInHouse + iPullouts + iCorbels;
//  edDoorDrawerSlabs_F.Text    := IntToStr(iTotal);
//  edDoorDrawerCorbels_F.Text  := IntToStr(iTotal2);

   edTotalDoorsFrameless.Text := FloatToStr((StrToIntDef(edDoors_F.Text, 0)) + (StrToIntDef(edDoorsInHouse_F.Text,0)));
end;


procedure TfrmMfgQuantitiesForm.edDoors_FExit(Sender: TObject);
var iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iTotal2, iSlabs, iBPN, iCorbels, iPullouts : Integer;
begin
  inherited;
  if (edDoors_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edDoors_F.SetFocus;
    exit;
    end;
  UpdateEuroTotalDoors;
//  if edDoors_F.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors_F.Text);
//  if edDoorsInHouse_F.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse_F.Text);
//  if edDrawerFaces_F.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces_F.Text);
//  if edDrawerFacesInHouse_F.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse_F.Text);
//  if edAppliedSlabs_F.Text = '' then iSlabs := 0 else iSlabs := StrToInt(edAppliedSlabs_F.Text);
//  if edBPN_FFB_F.Text = '' then iBPN := 0 else iBPN := StrToInt(edBPN_FFB_F.Text);
//  if edCorbels_F.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels_F.Text);
//  if edPulloutShelves_F.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves_F.Text);
//
//  iTotal := iDoors + iDrawers + iSlabs + iDoorsInHouse + iDrawersInHouse + iBPN;
//  iTotal2:= iDoors + iDrawers + iBPN + iDoorsInHouse + iDrawersInHouse + iPullouts + iCorbels;
//  edDoorDrawerSlabs_F.Text    := IntToStr(iTotal);
//  edDoorDrawerCorbels_F.Text  := IntToStr(iTotal2);
//
//   edTotalDoorsFrameless.Text := FloatToStr((StrToIntDef(edDoors_F.Text, 0)) + (StrToIntDef(edDoorsInHouse_F.Text,0)));

end;

procedure TfrmMfgQuantitiesForm.edDovetailDrawersExit(Sender: TObject);
var iNonDovetail, iDovetail, iTotal : Integer;
begin
  inherited;
  if (edDovetailDrawers.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edDovetailDrawers.SetFocus;
    exit;
    end;

  if edDovetailDrawers.EditingValue > 0 then cbPreFinished.Checked := True else cbPreFinished.Checked := False;
  if edNonDovetailDrawers.Text = '' then iTotal := 0 else iTotal := StrToInt(edNonDovetailDrawers.Text);
  if edDovetailDrawers.Text = '' then iDovetail := 0 else iDovetail := StrToInt(edDovetailDrawers.Text);
  iNonDovetail := iTotal + iDovetail;
  edDrawerBoxes.Text := IntToStr(iNonDovetail);
end;

procedure TfrmMfgQuantitiesForm.UpdateEuroTotalDrawers;
var iNonDovetail, iDovetail, iTotal : Integer;
begin
if edDovetailDrawers_F.EditingValue > 0 then cbPreFinished_F.Checked := True else cbPreFinished_F.Checked := False;
  if edNonDovetailDrawers_F.Text = '' then iTotal := 0 else iTotal := StrToInt(edNonDovetailDrawers_F.Text);
  if edDovetailDrawers_F.Text = '' then iDovetail := 0 else iDovetail := StrToInt(edDovetailDrawers_F.Text);
  iNonDovetail := iTotal + iDovetail;
  edDrawerBoxes_F.Text := IntToStr(iNonDovetail);

end;



procedure TfrmMfgQuantitiesForm.edDovetailDrawers_FExit(Sender: TObject);
var iNonDovetail, iDovetail, iTotal : Integer;
begin
  inherited;
//  if (edDovetailDrawers_F.Text = '') then begin
//    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
//    edDovetailDrawers.SetFocus;
//    exit;
//    end;
  UpdateEuroTotalDrawers;
//  if edDovetailDrawers_F.EditingValue > 0 then cbPreFinished_F.Checked := True else cbPreFinished_F.Checked := False;
//  if edNonDovetailDrawers_F.Text = '' then iTotal := 0 else iTotal := StrToInt(edNonDovetailDrawers_F.Text);
//  if edDovetailDrawers_F.Text = '' then iDovetail := 0 else iDovetail := StrToInt(edDovetailDrawers_F.Text);
//  iNonDovetail := iTotal + iDovetail;
//  edDrawerBoxes_F.Text := IntToStr(iNonDovetail);
end;

procedure TfrmMfgQuantitiesForm.edDrawerFacesExit(Sender: TObject);
var iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iCorbels, iPullouts : Integer;
begin
  inherited;
  if (edDrawerFaces.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edDrawerFaces.SetFocus;
    exit;
    end;

  if edDoors.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors.Text);
  if edDoorsInHouse.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse.Text);
  if edDrawerFaces.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces.Text);
  if edDrawerFacesInHouse.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse.Text);
  if edPulloutShelves.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves.Text);
  if edCorbels.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels.Text);

  iTotal := iDoors + iDrawers + iPullouts + iDoorsInHouse + iDrawersInHouse + iCorbels;
  edDoorAndDrawerFaces.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edDrawerFacesInHouseExit(Sender: TObject);
var iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iTotal2, iCorbels, iPullouts : Integer;
begin
  inherited;
  if (edDrawerFacesInHouse.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edDrawerFacesInHouse.SetFocus;
    exit;
    end;

  if edDoors.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors.Text);
  if edDoorsInHouse.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse.Text);
  if edDrawerFaces.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces.Text);
  if edDrawerFacesInHouse.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse.Text);
  if edPulloutShelves.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves.Text);
  if edCorbels.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels.Text);

  iTotal := iDoors + iDrawers + iPullouts + iDoorsInHouse + iDrawersInHouse + iCorbels;
  iTotal2:= iDoorsInHouse + iDrawersInHouse;
  edDoorAndDrawerFaces.Text := IntToStr(iTotal);
  edInHouseDoorsDrawers.Text:= IntToStr(iTotal2);
end;

procedure TfrmMfgQuantitiesForm.edDrawerFacesInHouse_FExit(Sender: TObject);
var iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iTotal2, iSlabs, iBPN, iCorbels, iPullouts : Integer;
begin
  inherited;
  if (edDrawerFacesInHouse_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edDrawerFacesInHouse_F.SetFocus;
    exit;
    end;
    UpdateEuroTotalDoors;

//  if edDoors_F.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors_F.Text);
//  if edDoorsInHouse_F.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse_F.Text);
//  if edDrawerFaces_F.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces_F.Text);
//  if edDrawerFacesInHouse_F.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse_F.Text);
//  if edAppliedSlabs_F.Text = '' then iSlabs := 0 else iSlabs := StrToInt(edAppliedSlabs_F.Text);
//  if edBPN_FFB_F.Text = '' then iBPN := 0 else iBPN := StrToInt(edBPN_FFB_F.Text);
//  if edCorbels_F.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels_F.Text);
//  if edPulloutShelves_F.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves_F.Text);
//
//  iTotal := iDoors + iDrawers + iSlabs + iDoorsInHouse + iDrawersInHouse + iBPN;
//  iTotal2:= iDoors + iDrawers + iBPN + iDoorsInHouse + iDrawersInHouse + iPullouts + iCorbels;
//  edDoorDrawerSlabs_F.Text    := IntToStr(iTotal);
//  edDoorDrawerCorbels_F.Text  := IntToStr(iTotal2);
end;

procedure TfrmMfgQuantitiesForm.edDrawerFaces_FExit(Sender: TObject);
var iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iTotal2, iSlabs, iBPN, iCorbels, iPullouts : Integer;
begin
  inherited;
  if (edDrawerFaces_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edDrawerFaces_F.SetFocus;
    exit;
    end;
    UpdateEuroTotalDoors;

//  if edDoors_F.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors_F.Text);
//  if edDoorsInHouse_F.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse_F.Text);
//  if edDrawerFaces_F.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces_F.Text);
//  if edDrawerFacesInHouse_F.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse_F.Text);
//  if edAppliedSlabs_F.Text = '' then iSlabs := 0 else iSlabs := StrToInt(edAppliedSlabs_F.Text);
//  if edBPN_FFB_F.Text = '' then iBPN := 0 else iBPN := StrToInt(edBPN_FFB_F.Text);
//  if edCorbels_F.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels_F.Text);
//  if edPulloutShelves_F.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves_F.Text);
//
//  iTotal := iDoors + iDrawers + iSlabs + iDoorsInHouse + iDrawersInHouse + iBPN;
//  iTotal2:= iDoors + iDrawers + iBPN + iDoorsInHouse + iDrawersInHouse + iPullouts + iCorbels;
//  edDoorDrawerSlabs_F.Text    := IntToStr(iTotal);
//  edDoorDrawerCorbels_F.Text  := IntToStr(iTotal2);
end;

procedure TfrmMfgQuantitiesForm.edFaceFramesExit(Sender: TObject);
begin
  inherited;
    if (edFaceFrames.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edFaceFrames.SetFocus;
    exit;
    end;
end;

procedure TfrmMfgQuantitiesForm.edFaceFrames_FExit(Sender: TObject);
begin
  inherited;
    if (edFaceFrames_F.Text = '') then
    begin
      messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
      edFaceFrames_F.SetFocus;
      exit;
    end;
end;

procedure TfrmMfgQuantitiesForm.edFlutingExit(Sender: TObject);
begin
  inherited;
    if (edFluting.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edFluting.SetFocus;
    exit;
    end;
end;

procedure TfrmMfgQuantitiesForm.edFluting_FExit(Sender: TObject);
begin
  inherited;
    if (edFluting_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edFluting_F.SetFocus;
    exit;
    end;
end;

procedure TfrmMfgQuantitiesForm.edNonDovetailDrawersExit(Sender: TObject);
var iNonDovetail, iDovetail, iTotal : Integer;
begin
  inherited;
  if (edNonDovetailDrawers.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edNonDovetailDrawers.SetFocus;
    exit;
    end;

  if edDovetailDrawers.EditingValue > 0 then cbPreFinished.Checked := True else cbPreFinished.Checked := False;
  if edNonDovetailDrawers.Text = '' then iTotal := 0 else iTotal := StrToInt(edNonDovetailDrawers.Text);
  if edDovetailDrawers.Text = '' then iDovetail := 0 else iDovetail := StrToInt(edDovetailDrawers.Text);
  iNonDovetail := iTotal + iDovetail;
  edDrawerBoxes.Text := IntToStr(iNonDovetail);
end;

procedure TfrmMfgQuantitiesForm.edNumofCabsGrey_FExit(Sender: TObject);
var iTotal, iYellow, iGrey : Integer;
begin
  inherited;
  if edNumofCabsYellow_F.Text = '' then iYellow := 0 else iYellow := StrToInt(edNumofCabsYellow_F.Text);
  if edNumofCabsGrey_F.Text = '' then iGrey := 0 else iGrey := StrToInt(edNumofCabsGrey_F.Text);
  iTotal := iYellow + iGrey;
  edNumofCabs_F.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edNumofCabsYellow_FExit(Sender: TObject);
var iTotal, iYellow, iGrey : Integer;
begin
  inherited;
  if edNumofCabsYellow_F.Text = '' then iYellow := 0 else iYellow := StrToInt(edNumofCabsYellow_F.Text);
  if edNumofCabsGrey_F.Text = '' then iGrey := 0 else iGrey := StrToInt(edNumofCabsGrey_F.Text);
  iTotal := iYellow + iGrey;
  edNumofCabs_F.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edProductionJobLFExit(Sender: TObject);
var iTotal, iCustom, iProduction : Integer;
begin
  inherited;

  if (edProductionJobLF.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edProductionJobLF.SetFocus;
    exit;
    end;
  
  if edCustomJobLF.Text = '' then iCustom := 0 else iCustom := StrToInt(edCustomJobLF.Text);
  if edProductionJobLF.Text = '' then iProduction := 0 else iProduction := StrToInt(edProductionJobLF.Text);
  iTotal := iCustom + iProduction;
  edTotalJobLF.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edPullOutShelvesExit(Sender: TObject);
var iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iCorbels, iPullouts : Integer;
begin
  inherited;

  if (edPulloutShelves.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edPulloutShelves.SetFocus;
    exit;
    end;

  if edDoors.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors.Text);
  if edDoorsInHouse.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse.Text);
  if edDrawerFaces.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces.Text);
  if edDrawerFacesInHouse.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse.Text);
  if edPulloutShelves.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves.Text);
  if edCorbels.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels.Text);

  iTotal := iDoors + iDrawers + iPullouts + iDoorsInHouse + iDrawersInHouse + iCorbels;
  edDoorAndDrawerFaces.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edPullOutShelves_FExit(Sender: TObject);
var iDoors, iDoorsInHouse, iDrawersInHouse, iDrawers, iTotal, iTotal2, iSlabs, iBPN, iCorbels, iPullouts : Integer;
begin
  inherited;

  if (edPulloutShelves_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edPulloutShelves_F.SetFocus;
    exit;
    end;

   UpdateEuroTotalDoors;

//  if edDoors_F.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors_F.Text);
//  if edDoorsInHouse_F.Text = '' then iDoorsInHouse := 0 else iDoorsInHouse := StrToInt(edDoorsInHouse_F.Text);
//  if edDrawerFaces_F.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces_F.Text);
//  if edDrawerFacesInHouse_F.Text = '' then iDrawersInHouse := 0 else iDrawersInHouse := StrToInt(edDrawerFacesInHouse_F.Text);
//  if edAppliedSlabs_F.Text = '' then iSlabs := 0 else iSlabs := StrToInt(edAppliedSlabs_F.Text);
//  if edBPN_FFB_F.Text = '' then iBPN := 0 else iBPN := StrToInt(edBPN_FFB_F.Text);
//  if edCorbels_F.Text = '' then iCorbels := 0 else iCorbels := StrToInt(edCorbels_F.Text);
//  if edPulloutShelves_F.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPulloutShelves_F.Text);
//
//  iTotal := iDoors + iDrawers + iSlabs + iDoorsInHouse + iDrawersInHouse + iBPN;
//  iTotal2:= iDoors + iDrawers + iBPN + iDoorsInHouse + iDrawersInHouse + iPullouts + iCorbels;
//  edDoorDrawerSlabs_F.Text    := IntToStr(iTotal);
//  edDoorDrawerCorbels_F.Text  := IntToStr(iTotal2);
end;

procedure TfrmMfgQuantitiesForm.edQuarterPanelsExit(Sender: TObject);
var iRaised, iQuarter, iTotal : Integer;
begin
  inherited;

  if (edQuarterPanels.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edQuarterPanels.SetFocus;
    exit;
    end;
  if edRaisedPanels.Text = '' then iRaised := 0 else iRaised := StrToInt(edRaisedPanels.Text);
  if edQuarterPanels.Text = '' then iQuarter := 0 else iQuarter := StrToInt(edQuarterPanels.Text);
  iTotal := iRaised + iQuarter;
  edAppliedPanels.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edQuarterPanels_FExit(Sender: TObject);
var iRaised, iQuarter, iTotal : Integer;
begin
  inherited;

  if (edQuarterPanels_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edQuarterPanels_F.SetFocus;
    exit;
    end;

  if edRaisedPanels_F.Text = '' then iRaised := 0 else iRaised := StrToInt(edRaisedPanels_F.Text);
  if edQuarterPanels_F.Text = '' then iQuarter := 0 else iQuarter := StrToInt(edQuarterPanels_F.Text);
  iTotal := iRaised + iQuarter;
  edAppliedPanels_F.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edRaisedPanelsExit(Sender: TObject);
var iRaised, iQuarter, iTotal : Integer;
begin
  inherited;

  if (edRaisedPanels.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edRaisedPanels.SetFocus;
    exit;
    end;
  if edRaisedPanels.Text = '' then iRaised := 0 else iRaised := StrToInt(edRaisedPanels.Text);
  if edQuarterPanels.Text = '' then iQuarter := 0 else iQuarter := StrToInt(edQuarterPanels.Text);
  iTotal := iRaised + iQuarter;
  edAppliedPanels.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edRaisedPanels_FExit(Sender: TObject);
var iRaised, iQuarter, iTotal : Integer;
begin
  inherited;

  if (edRaisedPanels_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edRaisedPanels_F.SetFocus;
    exit;
    end;

  if edRaisedPanels_F.Text = '' then iRaised := 0 else iRaised := StrToInt(edRaisedPanels_F.Text);
  if edQuarterPanels_F.Text = '' then iQuarter := 0 else iQuarter := StrToInt(edQuarterPanels_F.Text);
  iTotal := iRaised + iQuarter;
  edAppliedPanels_F.Text := IntToStr(iTotal);
end;

procedure TfrmMfgQuantitiesForm.edShakerDoorsInHousePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  UpdateShakerInHouse;
end;

procedure TfrmMfgQuantitiesForm.edShakerPanelsExit(Sender: TObject);
begin
  inherited;
    if (edShakerPanels.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edShakerPanels.SetFocus;
    exit;
    end;
end;

procedure TfrmMfgQuantitiesForm.edShakerPanels_FExit(Sender: TObject);
begin
  inherited;
    if (edShakerPanels_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edShakerPanels_F.SetFocus;
    exit;
    end;
end;

procedure TfrmMfgQuantitiesForm.edSheetCount2Exit(Sender: TObject);
begin
  inherited;
    if (edSheetCount2.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edSheetCount2.SetFocus;
    exit;
    end;
end;

procedure TfrmMfgQuantitiesForm.edSheetCount2_FExit(Sender: TObject);
begin
  inherited;
    if (edSheetCount2_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edSheetCount2_F.SetFocus;
    exit;
    end;
end;

procedure TfrmMfgQuantitiesForm.edSheetCount_FExit(Sender: TObject);
begin
  inherited;
    if (edSheetCount_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edSheetCount_F.SetFocus;
    exit;
    end;
end;

procedure TfrmMfgQuantitiesForm.edShelvesExit(Sender: TObject);
var iDoors, iDrawers, iFacesTotal, iShelves, iShelvesTotal : Integer;
begin
  inherited;
  if (edShelves.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edShelves.SetFocus;
    exit;
    end;
end;

procedure TfrmMfgQuantitiesForm.edShelves_FExit(Sender: TObject);
var iDoors, iDrawers, iFacesTotal, iShelves, iShelvesTotal : Integer;
begin
  inherited;
  if (edShelves_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edShelves_F.SetFocus;
    exit;
    end;
end;

procedure TfrmMfgQuantitiesForm.edTKPlatforms_FExit(Sender: TObject);
begin
  inherited;
  if (edTKPlatforms_F.Text = '') then begin
    messagedlg('All quantity fields are required.', mtError, [mbOK], 0);
    edTKPlatforms_F.SetFocus;
    exit;
    end;
end;

procedure TfrmMfgQuantitiesForm.edTotalFinishHoursKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_Return then
  begin
    ToolBar1.SetFocus;
    if btnPost.Enabled then
    begin
      if MessageDlg('Would you like to post this data now?' ,mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        btnPost.Click
    end;
  end;
end;

procedure TfrmMfgQuantitiesForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (btnPost.Enabled) and (dmMfgQuantities.qryJobQuantities.State in [dsEdit, dsInsert]) and (edClosedByMfg.Text = '')  then
  begin
    if MessageDlg('You have new data that has not been posted to the database.'
               + #10 + #13 + 'Do you want to post this data now?',
                mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    btnPost.Click
  else
    btnCancel.Click;
  end;

  FreeAndNil(frmMfgQuantitiesForm);
end;

procedure TfrmMfgQuantitiesForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.6r';
  inherited;
end;

procedure TfrmMfgQuantitiesForm.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  btnSuperPost.Visible := False;
  btnGroupSuperPost.Visible := False;
  cxTabControl1Change(Self);
  UpdateTotalSheetCount;
  UpdateTotalCNC;
  UpdateTotalDDBuyout;
  UpdateTotalAres;
  UpdateShakerInHouse;
  UpdateEuroTotalDrawers;
  UpdateEuroTotalDoors;
  gvCustomItemsSend_Nailing.Visible := False;

  OpenPartsTasks;
end;

procedure TfrmMfgQuantitiesForm.GetConstructionType;
begin
  FConstructionTypeID := 1;   //Framed

  if AnsiContainsText(dmMfgQuantities.qryJobInfo.FieldByName('Construction_Type').AsString,'Frameless') then
    FConstructionTypeID := 2; //Euro

  if AnsiContainsText(dmMfgQuantities.qryJobInfo.FieldbyName('Construction_Type').AsString,'Closet') then
    FConstructionTypeID := 3; //Closet
end;

procedure TfrmMfgQuantitiesForm.LoadQuantitiesForm;
var sPercentJobComplete, sQtyID, sQtyName, sSHConstType : string;
begin
  inherited;

  if (AnsiContainsText(sConst, 'Frameless') OR (AnsiContainsText(sConst, 'Closet')))  then begin

    if (AnsiContainsText(sConst, 'Closet')) then begin
      pnlJobQuantities.Visible  := False;
      pnlFrameless.Visible      := False;
      pnlCloset.Visible         := True;
      gvFinishingQuantitiesGlazed_TotalQty.Visible := False;
      gvFinishingQuantitiesJobID.Visible := False;
      gvFinishingQuantitiesNum_of_Cabs.Visible := False;
      gvFinishingQuantitiesAppliedSlabs.Visible := False;
      gvFinishingQuantitiesLoosePanels.Visible := False;
      gvFinishingQuantitiesLooseItems_Towline_TotalQty.Visible := False;
      gvFinishingQuantitiesCabinets_TotalQty.Visible := False;
      gvFinishingQuantitiesNumOfCabsYellow.Visible := True;
    end;

    if (AnsiContainsText(sConst, 'Frameless')) then begin
      pnlJobQuantities.Visible  := False;
      pnlFrameless.Visible      := True;
      pnlCloset.Visible         := False;
      gvFinishingQuantitiesGlazed_TotalQty.Visible := False;
      gvFinishingQuantitiesJobID.Visible := False;
      gvFinishingQuantitiesNum_of_Cabs.Visible := False;
      gvFinishingQuantitiesAppliedSlabs.Visible := True;
      gvFinishingQuantitiesLoosePanels.Visible := True;
      gvFinishingQuantitiesLooseItems_Towline_TotalQty.Visible := False;
      gvFinishingQuantitiesCabinets_TotalQty.Visible := False;
      gvFinishingQuantitiesNumOfCabsYellow.Visible := True;
    end;
  end else begin
    pnlJobQuantities.Visible  := True;
    pnlFrameless.Visible      := False;
    pnlCloset.Visible         := False;
    gvFinishingQuantitiesGlazed_TotalQty.Visible := False;
    gvFinishingQuantitiesJobID.Visible := False;
    gvFinishingQuantitiesNum_of_Cabs.Visible := True;
    gvFinishingQuantitiesAppliedSlabs.Visible := False;
    gvFinishingQuantitiesLoosePanels.Visible := False;
    gvFinishingQuantitiesLooseItems_Towline_TotalQty.Visible := False;
    gvFinishingQuantitiesCabinets_TotalQty.Visible := True;
    gvFinishingQuantitiesNumOfCabsYellow.Visible := False;
  end;

  with dmMfgQuantities do begin
   with qryJobInfo do begin
     Close;
     Sql.Clear;
     Sql.Add('SELECT ID, JobNum, Part, Sales_Initial, Contractor, Job_Name, Job_Location, Construction_Type,');
     Sql.Add('Finalized_Sales, Finalized_Sales_Amount, LF_Size_Final, Mfg_Start, Percent_Complete_of_Job, closed_by_mfg ');
     Sql.Add('FROM pcJobData WHERE ID = ''' + sJobID + ''' ');
     Open;
     sPercentJobComplete  := VarToStr(FieldValues['Percent_Complete_of_Job']);
     sConstructionType    := VarToStr(FieldValues['Construction_Type']);
     sJobNum              := VarToStr(FieldValues['JobNum']);
     sPart                := VarToStr(FieldValues['Part']);
     end;

    if sPart <> '' then
    sJobNumFull := sJobNum + '-' + sPart
    else
    sJobNumFull:= sJobNum;

   with qryHourTotals do begin
     Close;
     Sql.Clear;
     Sql.Add('SELECT *, ROUND(CDR_CustomItems_Hours_Total2/60,1) AS Custom_Hours FROM MfgDeptTasks ');
     Sql.Add('WHERE JobID = ''' + sJobID + ''' ');
     Open;
     end;

   with qryFinishHours do begin
     Close;
     Sql.Clear;
     Sql.Add('SELECT SUM(Total_Hours_Total)/60 AS Finishing_Total_Hours FROM Mfg_Finishing_Quantities ');
     Sql.Add('WHERE JobID = ''' + sJobID + ''' AND ((Remake IS NULL) OR (Remake = 0)) ');
     Open;
     end;

  with qryJobQuantities do begin
     Close;
     Sql.Clear;
     Sql.Add('SELECT * FROM Manuf_Job_Quantities ');
     Sql.Add('WHERE JobID = ''' + sJobID + ''' ');
     Open;
     end;

  with qryQuantity do begin
     Close;
     Sql.Clear;
     Sql.Add('SELECT * FROM Manuf_Job_Quantity ');
     Sql.Add('WHERE JobID = ''' + sJobID + ''' ');
     Open;
     end;

  with qryTasks do begin
     Close;
     Sql.Clear;
     Sql.Add('SELECT * FROM MfgDeptTasks ');
     Sql.Add('WHERE JobID = ''' + sJobID + ''' ');
     Open;
     end;

  with qryFinishQuantities do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Mfg_Finishing_Quantities ');
    Sql.Add('WHERE JobID = ''' + sJobID + ''' AND ((Remake IS NULL) OR (Remake = 0)) '); 
    Open;
  end;

//  with qrySpecialHardware do begin
//    Close;
//    Sql.Clear;
//    Sql.Add('SELECT * FROM Mfg_SpecialHardware_Quantities ');
//    Sql.Add('WHERE JobID = ''' + sJobID + ''' ');
//    Open;
//  end;

//  with qryCustomItems do begin
//    Close;
//    Sql.Clear;
//    Sql.Add('SELECT * FROM Mfg_Custom_Quantities ');
//    Sql.Add('WHERE JobID = ''' + sJobID + ''' ');
//    Open;
//  end;

  if AnsiContainsText(sConstructionType, 'Frameless') or AnsiContainsText(sConstructionType, 'Closet') then sSHConstType := 'Frameless' else sSHConstType := 'Framed';
  if AnsiContainsText(sConstructionType, 'Design Project') then sSHConstType := '%' ;

  with qrySHLookup do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(Task_Type) FROM Manuf_Reference_Labor ');
    Sql.Add('WHERE task_code LIKE ''Special Hardware'' AND Construction_Type LIKE ''%'+sSHConstType+'%'' ');
    Open;
  end;

  qryQtyType.Close;
  qryWoodLookup.Close;
  qryFinishTypeLookup.Close;
  qryFinishColorLookup.Close;
//  qrySHLookup.Close;
  qryCILookup.Close;

  qryQtyType.Open;
  qryWoodLookup.Open;
  qryFinishTypeLookup.Open;
  qryFinishColorLookup.Open;
 //qrySHLookup.Open;
  qryCILookup.Open;

  end;

  //Do not allow completed jobs to be reposted
   if sPercentJobComplete = '1' then
   begin
     pnlJobQuantities.Enabled := False;
     pnlFinishes.Enabled := False;
     pnlSpecialHardware.Enabled := False;
     pnlCustom.Enabled := False;
     btnPost.Enabled := False;
     btnCancel.Enabled := False;

     pnlCustomPartsTasks.Enabled := False;
     pnlSpecialHardwarePartsTasks.Enabled := False;

     frmMfgQuantitiesForm.Caption := 'Manufacturing Job Quantities Data Entry Form (Closed Job)';
   end;
end;

procedure TfrmMfgQuantitiesForm.OpenPartsTasks;
begin
  GetConstructionType;

  cdsCustomParts.Close;
  qryCustomParts.Parameters.ParamByName('ConstructionTypeID').Value := FConstructionTypeID;
  cdsCustomParts.Open;

  cdsSpecialHardwareParts.Close;
  qrySpecialHardwareParts.Parameters.ParamByName('ConstructionTypeID').Value := FConstructionTypeID;
  cdsSpecialHardwareParts.Open;

  qryPartsTasks.Close;
  qryPartsTasks.Open;

  cdsCIPartsQty.Close;
  datCIPartsQty.Parameters.ParamByName('JobID').Value := sJobID;
  cdsCIPartsQty.Open;

  qryCITasksQty.Close;
  qryCITasksQty.Parameters.ParamByName('JobID').Value := sJobID;
  qryCITasksQty.Open;

  cdsSHPartsQty.Close;
  datSHPartsQty.Parameters.ParamByName('JobID').Value := sJobID;
  cdsSHPartsQty.Open;

  qrySHTasksQty.Close;
  qrySHTasksQty.Parameters.ParamByName('JobID').Value := sJobID;
  qrySHTasksQty.Open;
end;

procedure TfrmMfgQuantitiesForm.gvCustomItemsDepartmentPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
  var sCIDepartment : String;
begin
  inherited;
  sCIDepartment := DisplayValue + '%' ;

  with dmMfgQuantities.qryCILookup do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(Task_Type) FROM Manuf_Reference_Labor ');
    Sql.Add('WHERE Department LIKE ''' + sCIDepartment + ''' AND Task_Code LIKE ''Custom%'' AND ISNULL(Active,1) = 1 ');
    Open;
  end;
end;

procedure TfrmMfgQuantitiesForm.gvCustomItemsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
var I : Integer;  
begin
  inherited;
    if (sender.Controller.FocusedRecordIndex = -1) then begin
    AAllow := True;
    btnPost.Enabled := True;
    btnCancel.Enabled := True;
    end
    else AAllow := False;
    //allow if NO nailing
    if (sender.Controller.FocusedRecordIndex > -1) then begin
    I := gvCustomItems.Controller.SelectedRecords[0].RecordIndex;
    if ((AItem = gvCustomItemsTotalQty) AND (gvCustomItems.DataController.GetValue(I, gvCustomItemsSend_Nailing.Index) <> 'True')) then begin
    AAllow := True;
    btnPost.Enabled := True;
    btnCancel.Enabled := True;
    bEdit := True;
    end
    else AAllow := False;
    end;
end;

procedure TfrmMfgQuantitiesForm.gvCustomItemsKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvSpecialHardware.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmMfgQuantitiesForm.gvFinishingQuantitiesCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
    AAllow:= True;
end;

procedure TfrmMfgQuantitiesForm.gvFinishingQuantitiesColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmMfgQuantitiesForm.gvFinishingQuantitiesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
    AAllow := True;
    if (sender.Controller.FocusedRecordIndex <> -1) and ((AItem = gvFinishingQuantitiesFinish_Type) or (AItem = gvFinishingQuantitiesWood)) then AAllow := False;
    btnPost.Enabled := True;
    btnCancel.Enabled := True;
end;

procedure TfrmMfgQuantitiesForm.gvFinishingQuantitiesEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmMfgQuantitiesForm.gvFinishingQuantitiesFinish_TypePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
    sFinishingType := DisplayValue;
  with dmMfgQuantities.qryFinishColorLookup do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT (Finish_Color) FROM Manuf_Reference_FinishTypes ');
    Sql.Add('WHERE Finish_Type = ''' + sFinishingType + ''' AND Wood_Type = '''+sWood+''' ');
    Open;
  end;
end;

procedure TfrmMfgQuantitiesForm.gvFinishingQuantitiesKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvFinishingQuantities.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmMfgQuantitiesForm.gvFinishingQuantitiesWoodPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
   sWood := DisplayValue;
  with dmMfgQuantities.qryFinishTypeLookup do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(Finish_Type) FROM Manuf_Reference_FinishTypes ');
    Sql.Add('WHERE Wood_Type = ''' + sWood + ''' ');
    Open;
  end;
end;

procedure TfrmMfgQuantitiesForm.gvSpecialHardwareCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert)  then
    AAllow:= False;
end;

procedure TfrmMfgQuantitiesForm.gvSpecialHardwareColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmMfgQuantitiesForm.gvSpecialHardwareEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
    AAllow := True;
    btnPost.Enabled := True;
    btnCancel.Enabled := True;
    bEditSH := True;
end;

procedure TfrmMfgQuantitiesForm.gvSpecialHardwareKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvSpecialHardware.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmMfgQuantitiesForm.gvTaskQtyEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if ((AItem = gvTaskQtyTotalQty) OR (AItem = gvTaskQtyCompletedQty) OR (AItem = gvTaskQtyPercentComplete)) then AAllow := True else AAllow := False;
end;

procedure TfrmMfgQuantitiesForm.gvTaskQtySort_DeptGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if AText = '1' then AText := 'Engineering';
  if AText = '2' then AText := 'Milling';
  if AText = '3' then AText := 'Face Frame';
  if AText = '4' then AText := 'Nailing';
  if AText = '5' then AText := 'Custom & Door Receiving';
  if AText = '6' then AText := 'Finishing';
  if AText = '7' then AText := 'Final Assembly';
  if AText = '8' then AText := 'Molding';
end;

procedure TfrmMfgQuantitiesForm.gvTaskQtyTotalBaselineHoursGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
   if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';
end;

procedure TfrmMfgQuantitiesForm.gvTaskQtyTotalBaselineMinsGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
   if AText <> '' then AText := AText + {+#13+#10+} ' Mins';
end;

function TfrmMfgQuantitiesForm.VarNullToZero(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := '0'
  else
    Result := varValue;
end;
end.

