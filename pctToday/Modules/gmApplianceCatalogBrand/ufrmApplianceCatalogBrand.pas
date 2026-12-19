unit ufrmApplianceCatalogBrand;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxUIAClasses;

type
  TfrmApplianceCatalogBrand = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvBrand: TcxGridDBTableView;
    lvBrand: TcxGridLevel;
    grdBrand: TcxGrid;
    dsBrand: TDataSource;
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
    qryBrand: TFDQuery;
    tvBrandID: TcxGridDBColumn;
    tvBrandBrand: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvBrandDblClick(Sender: TObject);
    procedure tvBrandEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvBrandCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);

  private
    { Private declarations }
    procedure GetApplicationData;
  public
    { Public declarations }
  end;

var
  frmApplianceCatalogBrand: TfrmApplianceCatalogBrand;

implementation

uses uGasBinder, udmApplianceCatalogBrand, ufrmApplianceCatalogBrandDEF,
    uGridOperations;

{$R *.dfm}

procedure TfrmApplianceCatalogBrand.btnNewClick(Sender: TObject);
var
  frmApplianceCatalogBrandDEF : TfrmApplianceCatalogBrandDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmApplianceCatalogBrandDEF := TfrmApplianceCatalogBrandDEF.Create(self);
  try
    frmApplianceCatalogBrandDEF.ID := 0;
    frmApplianceCatalogBrandDEF.UserID := gasBinder.UserID;
    frmApplianceCatalogBrandDEF.ShowModal;
  finally
    frmApplianceCatalogBrandDEF.Release;
    GetApplicationData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceCatalogBrand.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmApplianceCatalogBrand.FormShow(Sender: TObject);
begin
  inherited;

  SaveGridToRegistry(tvBrand);
  GetApplicationData;
end;

procedure TfrmApplianceCatalogBrand.GetApplicationData;
begin
  qryBrand.Close;
  qryBrand.Open;
end;

procedure TfrmApplianceCatalogBrand.tvBrandCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmApplianceCatalogBrand.tvBrandDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmApplianceCatalogBrandDEF : TfrmApplianceCatalogBrandDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvBrand.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvBrand.DataController.GetValue(iRecordID, tvBrandID.Index));

  frmApplianceCatalogBrandDEF := TfrmApplianceCatalogBrandDEF.Create(self);
  try
    frmApplianceCatalogBrandDEF.ID := StrToIntDef(sID,0);
    frmApplianceCatalogBrandDEF.UserID := gasBinder.UserID;
    frmApplianceCatalogBrandDEF.ShowModal;
  finally
    frmApplianceCatalogBrandDEF.Release;
    GetApplicationData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceCatalogBrand.tvBrandEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


