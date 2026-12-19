unit ufrmProcessImprovementTasks;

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
  System.Types, dxUIAClasses, cxButtons;

type
  TfrmProcessImprovementTasks = class(TPCTSecureForm)
    tvTasks: TcxGridDBTableView;
    lvTasks: TcxGridLevel;
    grdTasks: TcxGrid;
    dsTasks: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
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
    qryTasks: TFDQuery;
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
    btnNewMfgTasks: TcxButton;
    btnNewSalesTasks: TcxButton;
    btnNewOSTasks: TcxButton;
    btnNewGiveawayTasks: TcxButton;
    tvTasksTaskType: TcxGridDBColumn;
    tvTasksID: TcxGridDBColumn;
    tvTasksTaskName: TcxGridDBColumn;
    tvTasksDepartment: TcxGridDBColumn;
    tvTasksSubDepartment: TcxGridDBColumn;
    tvTasksActive: TcxGridDBColumn;
    tvTasksUsed: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure btnNewGiveawayTasksClick(Sender: TObject);
    procedure btnNewOSTasksClick(Sender: TObject);
    procedure btnNewSalesTasksClick(Sender: TObject);
    procedure btnNewMfgTasksClick(Sender: TObject);
  private
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProcessImprovementTasks: TfrmProcessImprovementTasks;

implementation

uses uGasBinder, uGridOperations, udmProcessImprovementTasks, ufrmErrorsProcessSteps,
  ufrmOSTasks, ufrmTaskDEF, ufrmLaborReference;

{$R *.dfm}

procedure TfrmProcessImprovementTasks.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdTasks, False, True, True, 'xls');
  end;
end;

procedure TfrmProcessImprovementTasks.btnNewMfgTasksClick(Sender: TObject);
var
  frmLaborReference: TfrmLaborReference;
begin
  inherited;
  frmLaborReference := TfrmLaborReference.Create(Self);
  try
    frmLaborReference.LaborID := 0;
    frmLaborReference.ShowModal;
  finally
    frmLaborReference.Release;
    GetData;
  end;
end;

procedure TfrmProcessImprovementTasks.btnNewSalesTasksClick(Sender: TObject);
var
  frmTaskDEF: TfrmTaskDEF;
begin
  inherited;
  frmTaskDEF := TfrmTaskDEF.Create(Self);
  try
    frmTaskDEF.TaskID := 0;
    frmTaskDEF.UserID := gasBinder.UserID;
    frmTaskDEF.ShowModal;
  finally
    frmTaskDEF.Free;
    GetData;
  end;
end;

procedure TfrmProcessImprovementTasks.btnNewOSTasksClick(Sender: TObject);
var
  frmOSTasks: TfrmOSTasks;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmOSTasks := TfrmOSTasks.Create(Self);
  try
    frmOSTasks.ShowModal;
  finally
    frmOSTasks.Release;
    GetData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProcessImprovementTasks.btnNewGiveawayTasksClick(Sender: TObject);
var
  frmErrorsProcessSteps: TfrmErrorsProcessSteps;
begin
  inherited;
  frmErrorsProcessSteps := TfrmErrorsProcessSteps.Create(Self);
  try
    frmErrorsProcessSteps.ShowModal;
  finally
    frmErrorsProcessSteps.Release;
    GetData;
  end;
end;

procedure TfrmProcessImprovementTasks.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;
end;

procedure TfrmProcessImprovementTasks.FormShow(Sender: TObject);
begin
  inherited;

//  tvProcessImprovementTasks.DataController.Filter.BeginUpdate;
//  try
//    tvProcessImprovementTasks.DataController.Filter.Root.Clear;
//    tvProcessImprovementTasks.DataController.Filter.Root.AddItem(tvProcessImprovementTasksClosedDate, foLike, '', 'blank');
//  finally
//    tvProcessImprovementTasks.DataController.Filter.Active := True;
//    tvProcessImprovementTasks.DataController.Filter.EndUpdate;
//  end;

  SaveGridToRegistry(tvTasks);
  GetData;
end;

procedure TfrmProcessImprovementTasks.GetData;
begin
  qryTasks.Close;
  qryTasks.Open;
end;

procedure TfrmProcessImprovementTasks.tvTasksCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProcessImprovementTasks.tvTasksEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


