unit ufrmWorkLoadPrint;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses;

type
  TfrmWorkLoadPrint = class(TPCTSecureForm)
    dsWorkLoad: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryWorkLoad: TFDQuery;
    MainMenu1: TMainMenu;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    MenuItem1: TMenuItem;
    Clear1: TMenuItem;
    imgSortGlyphs: TcxImageList;
    cxGridPopupMenu1: TcxGridPopupMenu;
    grdWorkLoad: TcxGrid;
    tvWorkLoad: TcxGridDBTableView;
    tvWorkLoadManufID: TcxGridDBColumn;
    tvWorkLoadTask_ID: TcxGridDBColumn;
    tvWorkLoadJobID: TcxGridDBColumn;
    tvWorkLoadJobNum: TcxGridDBColumn;
    tvWorkLoadPart: TcxGridDBColumn;
    tvWorkLoadSales_Class: TcxGridDBColumn;
    tvWorkLoadMfg_Start: TcxGridDBColumn;
    tvWorkLoadOrders: TcxGridDBColumn;
    tvWorkLoadConstruction_Type: TcxGridDBColumn;
    tvWorkLoadWood_Type_Final: TcxGridDBColumn;
    tvWorkLoadFinish_Type: TcxGridDBColumn;
    tvWorkLoadDepartment: TcxGridDBColumn;
    tvWorkLoadSort_Dept: TcxGridDBColumn;
    tvWorkLoadWorkGroup: TcxGridDBColumn;
    tvWorkLoadWorkCell: TcxGridDBColumn;
    tvWorkLoadTask_Group: TcxGridDBColumn;
    tvWorkLoadTask_Type: TcxGridDBColumn;
    tvWorkLoadSort_Task: TcxGridDBColumn;
    tvWorkLoadTask_Time_MinsPerUnit: TcxGridDBColumn;
    tvWorkLoadTask_Time_UnitsPerHour: TcxGridDBColumn;
    tvWorkLoadBaseline_UnitsPerHour: TcxGridDBColumn;
    tvWorkLoadRemainingQty: TcxGridDBColumn;
    tvWorkLoadTotalQty: TcxGridDBColumn;
    tvWorkLoadCompletedQty: TcxGridDBColumn;
    tvWorkLoadOldValue: TcxGridDBColumn;
    tvWorkLoadPercentComplete: TcxGridDBColumn;
    tvWorkLoadTask_Hours_Remaining: TcxGridDBColumn;
    tvWorkLoadJobSchedule: TcxGridDBColumn;
    tvWorkLoadStartRange: TcxGridDBColumn;
    tvWorkLoadAdj_Task: TcxGridDBColumn;
    tvWorkLoadJobSchedule_Adj: TcxGridDBColumn;
    tvWorkLoadWeekDays: TcxGridDBColumn;
    tvWorkLoadCommitted_Delivery_Date: TcxGridDBColumn;
    tvWorkLoadStartRange2: TcxGridDBColumn;
    tvWorkLoadEndRange: TcxGridDBColumn;
    tvWorkLoadBaselineHrs_Remaining: TcxGridDBColumn;
    tvWorkLoadActualBaseline: TcxGridDBColumn;
    tvWorkLoadSchedule: TcxGridDBColumn;
    tvWorkLoadTaskLateDays: TcxGridDBColumn;
    tvWorkLoadBodies: TcxGridDBColumn;
    tvWorkLoadActualBodies: TcxGridDBColumn;
    tvWorkLoadCumulativeTask: TcxGridDBColumn;
    tvWorkLoadActualCumulativeTask: TcxGridDBColumn;
    tvWorkLoadDeptCumulativeTask: TcxGridDBColumn;
    tvWorkLoadActualDeptCumulativeTask: TcxGridDBColumn;
    tvWorkLoadCumulativeTaskExclEng: TcxGridDBColumn;
    tvWorkLoadActualCumulativeTaskExclEng: TcxGridDBColumn;
    tvWorkLoadIsTaskLate: TcxGridDBColumn;
    tvWorkLoadContractor: TcxGridDBColumn;
    tvWorkLoadJob_Name: TcxGridDBColumn;
    tvWorkLoadSales_Initial: TcxGridDBColumn;
    tvWorkLoadProductivityPercent: TcxGridDBColumn;
    tvWorkLoadCalc_Field: TcxGridDBColumn;
    tvWorkLoadPartType: TcxGridDBColumn;
    tvWorkLoadPartID: TcxGridDBColumn;
    tvWorkLoadPartDescription: TcxGridDBColumn;
    tvWorkLoadClosed_by_Mfg: TcxGridDBColumn;
    tvWorkLoadCADTool: TcxGridDBColumn;
    lvWorkLoad: TcxGridLevel;
    dxComponentPrinter1Link1: TdxGridReportLink;
    Button1: TButton;
    Memo1: TMemo;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvWorkLoadPrintEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvWorkLoadPrintCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWorkLoadPrint: TfrmWorkLoadPrint;

implementation

uses uGasBinder, uGridOperations, udmWorkLoadPrint;

{$R *.dfm}

procedure TfrmWorkLoadPrint.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdWorkLoad, False, True, True, 'xls');
  end;
end;

procedure TfrmWorkLoadPrint.Button1Click(Sender: TObject);
begin
  inherited;
  Memo1.Lines := dxPrintDevice.Printers;
  dxPrintDevice.PrinterIndex := 0;
end;

procedure TfrmWorkLoadPrint.FormCreate(Sender: TObject);
begin
  FormRev := '0.0e';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmWorkLoadPrint.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvWorkLoad);
  GetData;

  if ParamStr(3) = 'autoPrint=yes' then
  begin
    AppLog.Msg := DateTimeToStr(Now)+': Printing Work Load - autoPrint=yes';
    dxPrintDevice.PrinterIndex := 0;
    dxComponentPrinter1.Print(False, nil, nil);
    Sleep(2000);
    Close;
  end;
end;

procedure TfrmWorkLoadPrint.GetData;
begin
  qryWorkLoad.Close;
  qryWorkLoad.Open;
end;

procedure TfrmWorkLoadPrint.tvWorkLoadPrintCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWorkLoadPrint.tvWorkLoadPrintEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


