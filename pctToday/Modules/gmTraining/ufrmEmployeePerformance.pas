unit ufrmEmployeePerformance;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxControls,
  cxContainer, cxEdit, cxLabel, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ToolWin, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxSkinscxPCPainter, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxTextEdit, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxPC, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers;

type
  TfrmEmployeePerformance = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    cxGrid: TcxGrid;
    gvEmployeePerformance: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    gvEmployeePerformanceID: TcxGridDBColumn;
    gvEmployeePerformanceEmployeeID: TcxGridDBColumn;
    gvEmployeePerformanceLogInDate: TcxGridDBColumn;
    gvEmployeePerformanceLoggedInBy: TcxGridDBColumn;
    gvEmployeePerformancePerformanceDate: TcxGridDBColumn;
    gvEmployeePerformanceMainCategory: TcxGridDBColumn;
    gvEmployeePerformanceSubCategory: TcxGridDBColumn;
    gvEmployeePerformanceComments: TcxGridDBColumn;
    gvEmployeePerformanceLegalLastName: TcxGridDBColumn;
    gvEmployeePerformanceContactName: TcxGridDBColumn;
    gvEmployeePerformanceSubDept: TcxGridDBColumn;
    gvEmployeePerformancePosition: TcxGridDBColumn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEmployeePerformance: TfrmEmployeePerformance;

implementation
uses udmTrainingMain;

{$R *.dfm}

end.
