unit ufrmCustomSalesGoalReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCurrencyEdit, cxHyperLinkEdit, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, ToolWin, PCTResetGrid, PCTRefreshButton, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, cxGridExportLink, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, System.DateUtils,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGridBandedTableView, cxGridDBBandedTableView, Vcl.StdCtrls, System.StrUtils,
  JvCreateProcess, dxPSContainerLnk, cxPC, dxUIAClasses;

type
  TfrmCustomerSurvey = class(TPCTSecureForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    qryCurrentYearOverall: TFDQuery;
    qryLastYearOverall: TFDQuery;
    qryTwoYearsOverall: TFDQuery;
    dsCurrentYearOverall: TDataSource;
    dsLastYearOverall: TDataSource;
    dsTwoYearsOverall: TDataSource;
    qryAppliancesOverall: TFDQuery;
    dsAppliancesOverall: TDataSource;
    qryCounterFloorOverall: TFDQuery;
    dsCounterFloorOverall: TDataSource;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    ProductLineKPI1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    dxComponentPrinter1Link2: TdxCustomContainerReportLink;
    Calendar1: TMenuItem;
    cxPageControl1: TcxPageControl;
    tsFinalized: TcxTabSheet;
    tsOverall: TcxTabSheet;
    pnlCounterFloorOverall: TJvCaptionPanel;
    lbCounterFloor: TLabel;
    grdCounterFloorOverall: TcxGrid;
    btvCounterFloorOverall: TcxGridDBBandedTableView;
    cxGridDBBandedColumn85: TcxGridDBBandedColumn;
    cxGridDBBandedColumn86: TcxGridDBBandedColumn;
    cxGridDBBandedColumn87: TcxGridDBBandedColumn;
    cxGridDBBandedColumn88: TcxGridDBBandedColumn;
    cxGridDBBandedColumn89: TcxGridDBBandedColumn;
    cxGridDBBandedColumn90: TcxGridDBBandedColumn;
    cxGridDBBandedColumn91: TcxGridDBBandedColumn;
    cxGridDBBandedColumn92: TcxGridDBBandedColumn;
    cxGridDBBandedColumn93: TcxGridDBBandedColumn;
    cxGridDBBandedColumn94: TcxGridDBBandedColumn;
    cxGridDBBandedColumn95: TcxGridDBBandedColumn;
    cxGridDBBandedColumn96: TcxGridDBBandedColumn;
    cxGridDBBandedColumn97: TcxGridDBBandedColumn;
    cxGridDBBandedColumn98: TcxGridDBBandedColumn;
    cxGridDBBandedColumn99: TcxGridDBBandedColumn;
    cxGridDBBandedColumn100: TcxGridDBBandedColumn;
    cxGridDBBandedColumn101: TcxGridDBBandedColumn;
    cxGridDBBandedColumn102: TcxGridDBBandedColumn;
    cxGridDBBandedColumn103: TcxGridDBBandedColumn;
    cxGridDBBandedColumn104: TcxGridDBBandedColumn;
    cxGridDBBandedColumn105: TcxGridDBBandedColumn;
    cxGridDBBandedColumn106: TcxGridDBBandedColumn;
    cxGridDBBandedColumn107: TcxGridDBBandedColumn;
    cxGridDBBandedColumn108: TcxGridDBBandedColumn;
    cxGridDBBandedColumn109: TcxGridDBBandedColumn;
    cxGridDBBandedColumn110: TcxGridDBBandedColumn;
    cxGridDBBandedColumn111: TcxGridDBBandedColumn;
    cxGridDBBandedColumn112: TcxGridDBBandedColumn;
    lvCounterFloorOverall: TcxGridLevel;
    pnlAppliancesOverall: TJvCaptionPanel;
    lbAppliancesCurrentYear: TLabel;
    grdAppliancesOverall: TcxGrid;
    btvAppliancesOverall: TcxGridDBBandedTableView;
    cxGridDBBandedColumn57: TcxGridDBBandedColumn;
    cxGridDBBandedColumn58: TcxGridDBBandedColumn;
    cxGridDBBandedColumn59: TcxGridDBBandedColumn;
    cxGridDBBandedColumn60: TcxGridDBBandedColumn;
    cxGridDBBandedColumn61: TcxGridDBBandedColumn;
    cxGridDBBandedColumn62: TcxGridDBBandedColumn;
    cxGridDBBandedColumn63: TcxGridDBBandedColumn;
    cxGridDBBandedColumn64: TcxGridDBBandedColumn;
    cxGridDBBandedColumn65: TcxGridDBBandedColumn;
    cxGridDBBandedColumn66: TcxGridDBBandedColumn;
    cxGridDBBandedColumn67: TcxGridDBBandedColumn;
    cxGridDBBandedColumn68: TcxGridDBBandedColumn;
    cxGridDBBandedColumn69: TcxGridDBBandedColumn;
    cxGridDBBandedColumn70: TcxGridDBBandedColumn;
    cxGridDBBandedColumn71: TcxGridDBBandedColumn;
    cxGridDBBandedColumn72: TcxGridDBBandedColumn;
    cxGridDBBandedColumn73: TcxGridDBBandedColumn;
    cxGridDBBandedColumn74: TcxGridDBBandedColumn;
    cxGridDBBandedColumn75: TcxGridDBBandedColumn;
    cxGridDBBandedColumn76: TcxGridDBBandedColumn;
    cxGridDBBandedColumn77: TcxGridDBBandedColumn;
    cxGridDBBandedColumn78: TcxGridDBBandedColumn;
    cxGridDBBandedColumn79: TcxGridDBBandedColumn;
    cxGridDBBandedColumn80: TcxGridDBBandedColumn;
    cxGridDBBandedColumn81: TcxGridDBBandedColumn;
    cxGridDBBandedColumn82: TcxGridDBBandedColumn;
    cxGridDBBandedColumn83: TcxGridDBBandedColumn;
    cxGridDBBandedColumn84: TcxGridDBBandedColumn;
    lvAppliancesOverall: TcxGridLevel;
    pnlCabinetsOverall: TJvCaptionPanel;
    lbCurrentYear: TLabel;
    lbLastYear: TLabel;
    lbTwoYears: TLabel;
    grdCurrentOverall: TcxGrid;
    btvCurrentOverall: TcxGridDBBandedTableView;
    btvCurrentOverallLoginYear: TcxGridDBBandedColumn;
    btvCurrentOverallBidSoldFinal: TcxGridDBBandedColumn;
    btvCurrentOverallJan: TcxGridDBBandedColumn;
    btvCurrentOverallJanGoal: TcxGridDBBandedColumn;
    btvCurrentOverallFeb: TcxGridDBBandedColumn;
    btvCurrentOverallFebGoal: TcxGridDBBandedColumn;
    btvCurrentOverallMar: TcxGridDBBandedColumn;
    btvCurrentOverallMarGoal: TcxGridDBBandedColumn;
    btvCurrentOverallApr: TcxGridDBBandedColumn;
    btvCurrentOverallAprGoal: TcxGridDBBandedColumn;
    btvCurrentOverallMay: TcxGridDBBandedColumn;
    btvCurrentOverallMayGoal: TcxGridDBBandedColumn;
    btvCurrentOverallJun: TcxGridDBBandedColumn;
    btvCurrentOverallJunGoal: TcxGridDBBandedColumn;
    btvCurrentOverallJul: TcxGridDBBandedColumn;
    btvCurrentOverallJulGoal: TcxGridDBBandedColumn;
    btvCurrentOverallAug: TcxGridDBBandedColumn;
    btvCurrentOverallAugGoal: TcxGridDBBandedColumn;
    btvCurrentOverallSep: TcxGridDBBandedColumn;
    btvCurrentOverallSepGoal: TcxGridDBBandedColumn;
    btvCurrentOverallOct: TcxGridDBBandedColumn;
    btvCurrentOverallOctGoal: TcxGridDBBandedColumn;
    btvCurrentOverallNov: TcxGridDBBandedColumn;
    btvCurrentOverallNovGoal: TcxGridDBBandedColumn;
    btvCurrentOverallDec: TcxGridDBBandedColumn;
    btvCurrentOverallDesGoal: TcxGridDBBandedColumn;
    btvCurrentOverallTotalAmount: TcxGridDBBandedColumn;
    btvCurrentOverallTotalGoal: TcxGridDBBandedColumn;
    lvCurrentOverall: TcxGridLevel;
    grdLastOverall: TcxGrid;
    btvLastOverall: TcxGridDBBandedTableView;
    cxGridDBBandedColumn1: TcxGridDBBandedColumn;
    cxGridDBBandedColumn2: TcxGridDBBandedColumn;
    cxGridDBBandedColumn3: TcxGridDBBandedColumn;
    cxGridDBBandedColumn4: TcxGridDBBandedColumn;
    cxGridDBBandedColumn5: TcxGridDBBandedColumn;
    cxGridDBBandedColumn6: TcxGridDBBandedColumn;
    cxGridDBBandedColumn7: TcxGridDBBandedColumn;
    cxGridDBBandedColumn8: TcxGridDBBandedColumn;
    cxGridDBBandedColumn9: TcxGridDBBandedColumn;
    cxGridDBBandedColumn10: TcxGridDBBandedColumn;
    cxGridDBBandedColumn11: TcxGridDBBandedColumn;
    cxGridDBBandedColumn12: TcxGridDBBandedColumn;
    cxGridDBBandedColumn13: TcxGridDBBandedColumn;
    cxGridDBBandedColumn14: TcxGridDBBandedColumn;
    cxGridDBBandedColumn15: TcxGridDBBandedColumn;
    cxGridDBBandedColumn16: TcxGridDBBandedColumn;
    cxGridDBBandedColumn17: TcxGridDBBandedColumn;
    cxGridDBBandedColumn18: TcxGridDBBandedColumn;
    cxGridDBBandedColumn19: TcxGridDBBandedColumn;
    cxGridDBBandedColumn20: TcxGridDBBandedColumn;
    cxGridDBBandedColumn21: TcxGridDBBandedColumn;
    cxGridDBBandedColumn22: TcxGridDBBandedColumn;
    cxGridDBBandedColumn23: TcxGridDBBandedColumn;
    cxGridDBBandedColumn24: TcxGridDBBandedColumn;
    cxGridDBBandedColumn25: TcxGridDBBandedColumn;
    cxGridDBBandedColumn26: TcxGridDBBandedColumn;
    cxGridDBBandedColumn27: TcxGridDBBandedColumn;
    cxGridDBBandedColumn28: TcxGridDBBandedColumn;
    lvLastOverall: TcxGridLevel;
    grdTwoYearsOverall: TcxGrid;
    btvTwoYearsOverall: TcxGridDBBandedTableView;
    cxGridDBBandedColumn29: TcxGridDBBandedColumn;
    cxGridDBBandedColumn30: TcxGridDBBandedColumn;
    cxGridDBBandedColumn31: TcxGridDBBandedColumn;
    cxGridDBBandedColumn32: TcxGridDBBandedColumn;
    cxGridDBBandedColumn33: TcxGridDBBandedColumn;
    cxGridDBBandedColumn34: TcxGridDBBandedColumn;
    cxGridDBBandedColumn35: TcxGridDBBandedColumn;
    cxGridDBBandedColumn36: TcxGridDBBandedColumn;
    cxGridDBBandedColumn37: TcxGridDBBandedColumn;
    cxGridDBBandedColumn38: TcxGridDBBandedColumn;
    cxGridDBBandedColumn39: TcxGridDBBandedColumn;
    cxGridDBBandedColumn40: TcxGridDBBandedColumn;
    cxGridDBBandedColumn41: TcxGridDBBandedColumn;
    cxGridDBBandedColumn42: TcxGridDBBandedColumn;
    cxGridDBBandedColumn43: TcxGridDBBandedColumn;
    cxGridDBBandedColumn44: TcxGridDBBandedColumn;
    cxGridDBBandedColumn45: TcxGridDBBandedColumn;
    cxGridDBBandedColumn46: TcxGridDBBandedColumn;
    cxGridDBBandedColumn47: TcxGridDBBandedColumn;
    cxGridDBBandedColumn48: TcxGridDBBandedColumn;
    cxGridDBBandedColumn49: TcxGridDBBandedColumn;
    cxGridDBBandedColumn50: TcxGridDBBandedColumn;
    cxGridDBBandedColumn51: TcxGridDBBandedColumn;
    cxGridDBBandedColumn52: TcxGridDBBandedColumn;
    cxGridDBBandedColumn53: TcxGridDBBandedColumn;
    cxGridDBBandedColumn54: TcxGridDBBandedColumn;
    cxGridDBBandedColumn55: TcxGridDBBandedColumn;
    cxGridDBBandedColumn56: TcxGridDBBandedColumn;
    lvTwoYearsOverall: TcxGridLevel;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    qryCurrentYearFinalized: TFDQuery;
    dsCurrentYearFinalized: TDataSource;
    lbCurrentYearFinalized: TLabel;
    tvCurrentFinalized: TcxGridDBTableView;
    lvCurrentFinalized: TcxGridLevel;
    grdCurrentFinalized: TcxGrid;
    tvCurrentFinalizedLoginYear: TcxGridDBColumn;
    tvCurrentFinalizedBidSoldFinal: TcxGridDBColumn;
    tvCurrentFinalizedJan: TcxGridDBColumn;
    tvCurrentFinalizedFeb: TcxGridDBColumn;
    tvCurrentFinalizedMar: TcxGridDBColumn;
    tvCurrentFinalizedApr: TcxGridDBColumn;
    tvCurrentFinalizedMay: TcxGridDBColumn;
    tvCurrentFinalizedJun: TcxGridDBColumn;
    tvCurrentFinalizedJul: TcxGridDBColumn;
    tvCurrentFinalizedAug: TcxGridDBColumn;
    tvCurrentFinalizedSep: TcxGridDBColumn;
    tvCurrentFinalizedOct: TcxGridDBColumn;
    tvCurrentFinalizedNov: TcxGridDBColumn;
    tvCurrentFinalizedDec: TcxGridDBColumn;
    tvCurrentFinalizedTotalAmount: TcxGridDBColumn;
    qryLastYearFinalized: TFDQuery;
    dsLastYearFinalized: TDataSource;
    lbLastYearFinalized: TLabel;
    grdLastYearFinalized: TcxGrid;
    tvLastYearFinalized: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    lvLastYearFinalized: TcxGridLevel;
    qryTwoYearsFinalized: TFDQuery;
    dsTwoYearsFinalized: TDataSource;
    grdTwoYearsFinalized: TcxGrid;
    tvTwoYearsFinalized: TcxGridDBTableView;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    cxGridDBColumn19: TcxGridDBColumn;
    cxGridDBColumn20: TcxGridDBColumn;
    cxGridDBColumn21: TcxGridDBColumn;
    cxGridDBColumn22: TcxGridDBColumn;
    cxGridDBColumn23: TcxGridDBColumn;
    cxGridDBColumn24: TcxGridDBColumn;
    cxGridDBColumn25: TcxGridDBColumn;
    cxGridDBColumn26: TcxGridDBColumn;
    cxGridDBColumn27: TcxGridDBColumn;
    cxGridDBColumn28: TcxGridDBColumn;
    cxGridDBColumn29: TcxGridDBColumn;
    cxGridDBColumn30: TcxGridDBColumn;
    lvTwoYearsFinalized: TcxGridLevel;
    lbTwoYearsFinalized: TLabel;
    qryAppliancesFinalized: TFDQuery;
    dsAppliancesFinalized: TDataSource;
    grdAppliancesFinalized: TcxGrid;
    tvAppliancesFinalized: TcxGridDBTableView;
    cxGridDBColumn31: TcxGridDBColumn;
    cxGridDBColumn32: TcxGridDBColumn;
    cxGridDBColumn33: TcxGridDBColumn;
    cxGridDBColumn34: TcxGridDBColumn;
    cxGridDBColumn35: TcxGridDBColumn;
    cxGridDBColumn36: TcxGridDBColumn;
    cxGridDBColumn37: TcxGridDBColumn;
    cxGridDBColumn38: TcxGridDBColumn;
    cxGridDBColumn39: TcxGridDBColumn;
    cxGridDBColumn40: TcxGridDBColumn;
    cxGridDBColumn41: TcxGridDBColumn;
    cxGridDBColumn42: TcxGridDBColumn;
    cxGridDBColumn43: TcxGridDBColumn;
    cxGridDBColumn44: TcxGridDBColumn;
    cxGridDBColumn45: TcxGridDBColumn;
    lvAppliancesFinalized: TcxGridLevel;
    lbAppliancesCurrentYearFinalized: TLabel;
    lbCounterFloorFinalized: TLabel;
    qryCounterFloorFinalized: TFDQuery;
    dsCounterFloorFinalized: TDataSource;
    grdCounterFloorFinalized: TcxGrid;
    tvCounterFloorFinalized: TcxGridDBTableView;
    cxGridDBColumn46: TcxGridDBColumn;
    cxGridDBColumn47: TcxGridDBColumn;
    cxGridDBColumn48: TcxGridDBColumn;
    cxGridDBColumn49: TcxGridDBColumn;
    cxGridDBColumn50: TcxGridDBColumn;
    cxGridDBColumn51: TcxGridDBColumn;
    cxGridDBColumn52: TcxGridDBColumn;
    cxGridDBColumn53: TcxGridDBColumn;
    cxGridDBColumn54: TcxGridDBColumn;
    cxGridDBColumn55: TcxGridDBColumn;
    cxGridDBColumn56: TcxGridDBColumn;
    cxGridDBColumn57: TcxGridDBColumn;
    cxGridDBColumn58: TcxGridDBColumn;
    cxGridDBColumn59: TcxGridDBColumn;
    cxGridDBColumn60: TcxGridDBColumn;
    lvCounterFloorFinalized: TcxGridLevel;
    lbAppliancesLastYear: TLabel;
    grdAppliancesLastYear: TcxGrid;
    btvAppliancesLastYear: TcxGridDBBandedTableView;
    cxGridDBBandedColumn113: TcxGridDBBandedColumn;
    cxGridDBBandedColumn114: TcxGridDBBandedColumn;
    cxGridDBBandedColumn115: TcxGridDBBandedColumn;
    cxGridDBBandedColumn116: TcxGridDBBandedColumn;
    cxGridDBBandedColumn117: TcxGridDBBandedColumn;
    cxGridDBBandedColumn118: TcxGridDBBandedColumn;
    cxGridDBBandedColumn119: TcxGridDBBandedColumn;
    cxGridDBBandedColumn120: TcxGridDBBandedColumn;
    cxGridDBBandedColumn121: TcxGridDBBandedColumn;
    cxGridDBBandedColumn122: TcxGridDBBandedColumn;
    cxGridDBBandedColumn123: TcxGridDBBandedColumn;
    cxGridDBBandedColumn124: TcxGridDBBandedColumn;
    cxGridDBBandedColumn125: TcxGridDBBandedColumn;
    cxGridDBBandedColumn126: TcxGridDBBandedColumn;
    cxGridDBBandedColumn127: TcxGridDBBandedColumn;
    cxGridDBBandedColumn128: TcxGridDBBandedColumn;
    cxGridDBBandedColumn129: TcxGridDBBandedColumn;
    cxGridDBBandedColumn130: TcxGridDBBandedColumn;
    cxGridDBBandedColumn131: TcxGridDBBandedColumn;
    cxGridDBBandedColumn132: TcxGridDBBandedColumn;
    cxGridDBBandedColumn133: TcxGridDBBandedColumn;
    cxGridDBBandedColumn134: TcxGridDBBandedColumn;
    cxGridDBBandedColumn135: TcxGridDBBandedColumn;
    cxGridDBBandedColumn136: TcxGridDBBandedColumn;
    cxGridDBBandedColumn137: TcxGridDBBandedColumn;
    cxGridDBBandedColumn138: TcxGridDBBandedColumn;
    cxGridDBBandedColumn139: TcxGridDBBandedColumn;
    cxGridDBBandedColumn140: TcxGridDBBandedColumn;
    lvAppliancesLastYear: TcxGridLevel;
    qryAppliancesFinalizedLastYear: TFDQuery;
    dsAppliancesFinalizedLastYear: TDataSource;
    qryAppliancesOverallLastYear: TFDQuery;
    dsAppliancesOverallLastYear: TDataSource;
    lbAppliancesLastYearFinalized: TLabel;
    grdAppliancesFinalizedLastYear: TcxGrid;
    tvAppliancesFinalizedLastYear: TcxGridDBTableView;
    cxGridDBColumn61: TcxGridDBColumn;
    cxGridDBColumn62: TcxGridDBColumn;
    cxGridDBColumn63: TcxGridDBColumn;
    cxGridDBColumn64: TcxGridDBColumn;
    cxGridDBColumn65: TcxGridDBColumn;
    cxGridDBColumn66: TcxGridDBColumn;
    cxGridDBColumn67: TcxGridDBColumn;
    cxGridDBColumn68: TcxGridDBColumn;
    cxGridDBColumn69: TcxGridDBColumn;
    cxGridDBColumn70: TcxGridDBColumn;
    cxGridDBColumn71: TcxGridDBColumn;
    cxGridDBColumn72: TcxGridDBColumn;
    cxGridDBColumn73: TcxGridDBColumn;
    cxGridDBColumn74: TcxGridDBColumn;
    cxGridDBColumn75: TcxGridDBColumn;
    lvAppliancesFinalizedLastYear: TcxGridLevel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvSurveysCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvSurveysEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ProductLineKPI1Click(Sender: TObject);
    procedure btvCurrentOverallEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure Calendar1Click(Sender: TObject);
  private
    { Private declarations }
    procedure ExecuteApp(sAppName, sPath: String);
    procedure LaunchReports(const sFile: string);
  public
    { Public declarations }
  end;

var
  frmCustomerSurvey: TfrmCustomerSurvey;

implementation

uses udmCustomSalesGoalReport, uGridOperations, ufrmProgress, ugasBinder,
  ufrmCalendarDays;

{$R *.dfm}

procedure TfrmCustomerSurvey.btvCurrentOverallEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmCustomerSurvey.Calendar1Click(Sender: TObject);
var
  frmCalendarDays: TfrmCalendarDays;
begin
  inherited;
  frmCalendarDays := TfrmCalendarDays.Create(Self);
  try
    frmCalendarDays.ShowModal;
  finally
    frmCalendarDays.Release;
  end;
end;

procedure TfrmCustomerSurvey.ExecuteApp(sAppName, sPath: String);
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

procedure TfrmCustomerSurvey.FormCreate(Sender: TObject);
begin
  FormRev := '1.0o';
  inherited;
end;

procedure TfrmCustomerSurvey.FormShow(Sender: TObject);
var
  FCurrentYear, FLastYear, FTwoYears: integer;
begin
  inherited;
  FCurrentYear := YearOf(Now);
  FLastYear := FCurrentYear - 1;
  FTwoYears := FCurrentYear - 2;

  lbCurrentYear.Caption := IntToStr(FCurrentYear);
  lbLastYear.Caption := IntToStr(FLastYear);
  lbTwoYears.Caption := IntToStr(FTwoYears);
  lbAppliancesCurrentYear.Caption := IntToStr(FCurrentYear);
  lbAppliancesLastYear.Caption := IntToStr(FLastYear);
  lbCounterFloor.Caption := IntToStr(FCurrentYear);

  lbCurrentYearFinalized.Caption := IntToStr(FCurrentYear);
  lbLastYearFinalized.Caption := IntToStr(FLastYear);
  lbTwoYearsFinalized.Caption := IntToStr(FTwoYears);
  lbAppliancesCurrentYearFinalized.Caption := IntToStr(FCurrentYear);
  lbAppliancesLastYearFinalized.Caption := IntToStr(FLastYear);
  lbCounterFloorFinalized.Caption := IntToStr(FCurrentYear);

  qryCurrentYearOverall.Close;
  qryCurrentYearOverall.ParamByName('Year').AsInteger := FCurrentYear;
  qryCurrentYearOverall.Open;

  qryLastYearOverall.Close;
  qryLastYearOverall.ParamByName('Year').AsInteger := FLastYear;
  qryLastYearOverall.Open;

  qryTwoYearsOverall.Close;
  qryTwoYearsOverall.ParamByName('Year').AsInteger := FTwoYears;
  qryTwoYearsOverall.Open;

  qryAppliancesOverall.Close;
  qryAppliancesOverall.ParamByName('Year').AsInteger := FCurrentYear;
  qryAppliancesOverall.Open;

  qryAppliancesOverallLastYear.Close;
  qryAppliancesOverallLastYear.ParamByName('Year').AsInteger := FLastYear;
  qryAppliancesOverallLastYEar.Open;

  qryCounterFloorOverall.Close;
  qryCounterFloorOverall.ParamByName('Year').AsInteger := FCurrentYear;
  qryCounterFloorOverall.Open;

  qryCurrentYearFinalized.Close;
  qryCurrentYearFinalized.ParamByName('Year').AsInteger := FCurrentYear;
  qryCurrentYearFinalized.Open;

  qryLastYearFinalized.Close;
  qryLastYearFinalized.ParamByName('Year').AsInteger := FLastYear;
  qryLastYearFinalized.Open;

  qryTwoYearsFinalized.Close;
  qryTwoYearsFinalized.ParamByName('Year').AsInteger := FTwoYears;
  qryTwoYearsFinalized.Open;

  qryAppliancesFinalized.Close;
  qryAppliancesFinalized.ParamByName('Year').AsInteger := FCurrentYear;
  qryAppliancesFinalized.Open;

  qryAppliancesFinalizedLastYear.Close;
  qryAppliancesFinalizedLastYear.ParamByName('Year').AsInteger := FLastYear;
  qryAppliancesFinalizedLastYear.Open;

  qryCounterFloorFinalized.Close;
  qryCounterFloorFinalized.ParamByName('Year').AsInteger := FCurrentYear;
  qryCounterFloorFinalized.Open;

  cxPageControl1.ActivePage := tsFinalized;
end;

procedure TfrmCustomerSurvey.gvSurveysCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomerSurvey.gvSurveysEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmCustomerSurvey.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmCustomerSurvey.ProductLineKPI1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductLinesKPI.exe');
end;

end.
