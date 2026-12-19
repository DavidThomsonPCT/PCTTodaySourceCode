unit ufrmPCOTasks;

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
  TfrmPCOTasks = class(TPCTSecureForm)
    tvPCOTasks: TcxGridDBTableView;
    lvPCOTasks: TcxGridLevel;
    grdPCOTasks: TcxGrid;
    dsPCOTasks: TDataSource;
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
    qryPCOTasks: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvPCOTasksID: TcxGridDBColumn;
    tvPCOTasksPCOCategoryID: TcxGridDBColumn;
    tvPCOTasksDescription: TcxGridDBColumn;
    tvPCOTasksLoggedDate: TcxGridDBColumn;
    tvPCOTasksLoggedBy: TcxGridDBColumn;
    tvPCOTasksPCOCategory: TcxGridDBColumn;
    ToolButton4: TToolButton;
    btnNew: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvPCOTasksDblClick(Sender: TObject);
    procedure tvPCOTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPCOTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
  private
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPCOTasks: TfrmPCOTasks;

implementation

uses uGasBinder, ufrmPCOTasksDEF, uGridOperations, udmPCOTasks;

{$R *.dfm}

procedure TfrmPCOTasks.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdPCOTasks, False, True, True, 'xls');
  end;
end;

procedure TfrmPCOTasks.btnNewClick(Sender: TObject);
var
  frmPCOTasksDEF : TfrmPCOTasksDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmPCOTasksDEF := TfrmPCOTasksDEF.Create(self);
  try
    frmPCOTasksDEF.TaskID := 0;
    frmPCOTasksDEF.UserID := gasBinder.UserID;
    frmPCOTasksDEF.ShowModal;
  finally
    frmPCOTasksDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPCOTasks.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmPCOTasks.FormShow(Sender: TObject);
begin
  inherited;

  SaveGridToRegistry(tvPCOTasks);
  GetData;
end;

procedure TfrmPCOTasks.GetData;
begin
  qryPCOTasks.Close;
  qryPCOTasks.Open;
end;

procedure TfrmPCOTasks.tvPCOTasksCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPCOTasks.tvPCOTasksDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmPCOTasksDEF : TfrmPCOTasksDEF;
begin
  inherited;
  if tvPCOTasks.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvPCOTasks.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvPCOTasks.DataController.GetValue(iRecordID, tvPCOTasksID.Index));

  frmPCOTasksDEF := TfrmPCOTasksDEF.Create(self);
  try
    frmPCOTasksDEF.TaskID := StrToIntDef(sID,0);
    frmPCOTasksDEF.UserID := gasBinder.UserID;
    frmPCOTasksDEF.ShowModal;
  finally
    frmPCOTasksDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPCOTasks.tvPCOTasksEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


