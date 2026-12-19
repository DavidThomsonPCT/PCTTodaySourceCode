unit ufrmLateChangeCategories;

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
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmLateChangeCategories = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvLateChangeCategories: TcxGridDBTableView;
    lvLateChangeCategories: TcxGridLevel;
    grdLateChangeCategories: TcxGrid;
    dsLateChangeCategories: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton3: TToolButton;
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    qryLateChangeCategories: TFDQuery;
    tvLateChangeCategoriesID: TcxGridDBColumn;
    tvLateChangeCategoriesDescription: TcxGridDBColumn;
    tvLateChangeCategoriesUsed: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvLateChangeCategoriesDblClick(Sender: TObject);
    procedure tvLateChangeCategoriesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvLateChangeCategoriesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);

  private
    { Private declarations }
    procedure GetLateChangeCategories;
  public
    { Public declarations }
  end;

var
  frmLateChangeCategories: TfrmLateChangeCategories;

implementation

uses uGasBinder, udmLateChangeCategories, ufrmLateChangeCategoriesDEF, uGridOperations;

{$R *.dfm}

procedure TfrmLateChangeCategories.btnNewClick(Sender: TObject);
var
  frmLateChangeCategoriesDEF : TfrmLateChangeCategoriesDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmLateChangeCategoriesDEF := TfrmLateChangeCategoriesDEF.Create(self);
  try
    frmLateChangeCategoriesDEF.ID := 0;
    frmLateChangeCategoriesDEF.ShowModal;
  finally
    frmLateChangeCategoriesDEF.Release;
    GetLateChangeCategories;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmLateChangeCategories.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmLateChangeCategories.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvLateChangeCategories);
  GetLateChangeCategories;
end;

procedure TfrmLateChangeCategories.GetLateChangeCategories;
begin
  qryLateChangeCategories.Close;
  qryLateChangeCategories.Open;
end;

procedure TfrmLateChangeCategories.tvLateChangeCategoriesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLateChangeCategories.tvLateChangeCategoriesDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmLateChangeCategoriesDEF : TfrmLateChangeCategoriesDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvLateChangeCategories.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvLateChangeCategories.DataController.GetValue(iRecordID, tvLateChangeCategoriesID.Index));

  frmLateChangeCategoriesDEF := TfrmLateChangeCategoriesDEF.Create(self);
  try
    frmLateChangeCategoriesDEF.ID := StrToIntDef(sID,0);
    frmLateChangeCategoriesDEF.ShowModal;
  finally
    frmLateChangeCategoriesDEF.Release;
    GetLateChangeCategories;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmLateChangeCategories.tvLateChangeCategoriesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


