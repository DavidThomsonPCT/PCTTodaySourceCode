unit ufrmPCOCategories;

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
  TfrmPCOCategories = class(TPCTSecureForm)
    tvPCOCategories: TcxGridDBTableView;
    lvPCOCategories: TcxGridLevel;
    grdPCOCategories: TcxGrid;
    dsPCOCategories: TDataSource;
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
    qryPCOCategories: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvPCOCategoriesID: TcxGridDBColumn;
    tvPCOCategoriesName: TcxGridDBColumn;
    tvPCOCategoriesSequence: TcxGridDBColumn;
    tvPCOCategoriesLoggedDate: TcxGridDBColumn;
    tvPCOCategoriesLoggedBy: TcxGridDBColumn;
    ToolButton4: TToolButton;
    btnNew: TToolButton;
    tvPCOCategoriesTaskCount: TcxGridDBColumn;
    tvPCOCategoriesDescription: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvPCOCategoriesDblClick(Sender: TObject);
    procedure tvPCOCategoriesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPCOCategoriesCustomDrawColumnHeader(Sender: TcxGridTableView;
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
  frmPCOCategories: TfrmPCOCategories;

implementation

uses udmPCOCategories, uGasBinder, ufrmPCOCategoriesDEF, uGridOperations;

{$R *.dfm}

procedure TfrmPCOCategories.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdPCOCategories, False, True, True, 'xls');
  end;
end;

procedure TfrmPCOCategories.btnNewClick(Sender: TObject);
var
  frmPCOCategoriesDEF : TfrmPCOCategoriesDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmPCOCategoriesDEF := TfrmPCOCategoriesDEF.Create(self);
  try
    frmPCOCategoriesDEF.CategoryID := 0;
    frmPCOCategoriesDEF.UserID := gasBinder.UserID;
    frmPCOCategoriesDEF.ShowModal;
  finally
    frmPCOCategoriesDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPCOCategories.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmPCOCategories.FormShow(Sender: TObject);
begin
  inherited;

  SaveGridToRegistry(tvPCOCategories);
  GetData;
end;

procedure TfrmPCOCategories.GetData;
begin
  qryPCOCategories.Close;
  qryPCOCategories.Open;
end;

procedure TfrmPCOCategories.tvPCOCategoriesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPCOCategories.tvPCOCategoriesDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmPCOCategoriesDEF : TfrmPCOCategoriesDEF;
begin
  inherited;
  if tvPCOCategories.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvPCOCategories.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvPCOCategories.DataController.GetValue(iRecordID, tvPCOCategoriesID.Index));

  frmPCOCategoriesDEF := TfrmPCOCategoriesDEF.Create(self);
  try
    frmPCOCategoriesDEF.CategoryID := StrToIntDef(sID,0);
    frmPCOCategoriesDEF.UserID := gasBinder.UserID;
    frmPCOCategoriesDEF.ShowModal;
  finally
    frmPCOCategoriesDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPCOCategories.tvPCOCategoriesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


