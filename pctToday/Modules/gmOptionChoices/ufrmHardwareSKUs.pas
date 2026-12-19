unit ufrmHardwareSKUs;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DB, DBClient,
  Provider, ActnList, ADODB, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxTextEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.UITypes, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxDBLookupComboBox, cxCurrencyEdit, PCTPrint, PCTResetGrid, PCTRefreshButton,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, PCTExpandAll,
  PCTCollapseAll, dxPScxDBEditorLnks, dxPSTextLnk, cxGridBandedTableView,
  cxGridDBBandedTableView;

type
  TfrmHardwareSKUs = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    pnlMain: TPanel;
    lvHardwareSKUs: TcxGridLevel;
    grdHardwareSKUs: TcxGrid;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    HardwareFinishes1: TMenuItem;
    HardwareFinishesGroup1: TMenuItem;
    HardwareStyle1: TMenuItem;
    HardwareSize1: TMenuItem;
    HardwareCentretoCentre1: TMenuItem;
    HardwareStyleSizesCenter1: TMenuItem;
    HardwareApplications1: TMenuItem;
    qrySKUs: TFDQuery;
    dsSKUs: TDataSource;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    PCTPrint1: TPCTPrint;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton3: TToolButton;
    btvHardwareSKUs: TcxGridDBBandedTableView;
    btvHardwareSKUsID: TcxGridDBBandedColumn;
    btvHardwareSKUsHardwareChoiceID: TcxGridDBBandedColumn;
    btvHardwareSKUsHardwareFinishID: TcxGridDBBandedColumn;
    btvHardwareSKUsSKU: TcxGridDBBandedColumn;
    btvHardwareSKUsStandardCustom: TcxGridDBBandedColumn;
    btvHardwareSKUsStyle: TcxGridDBBandedColumn;
    btvHardwareSKUsSize: TcxGridDBBandedColumn;
    btvHardwareSKUsCentertoCenter: TcxGridDBBandedColumn;
    btvHardwareSKUsFinish: TcxGridDBBandedColumn;
    btvHardwareSKUsHardwareApplication: TcxGridDBBandedColumn;
    btvHardwareSKUsGroupFinish: TcxGridDBBandedColumn;
    btvHardwareSKUsSmallLarge: TcxGridDBBandedColumn;
    btvHardwareSKUsCenterID: TcxGridDBBandedColumn;
    btvHardwareSKUsStyleID: TcxGridDBBandedColumn;
    btvHardwareSKUsSizeID: TcxGridDBBandedColumn;
    btvHardwareSKUs1stPartNumber: TcxGridDBBandedColumn;
    btvHardwareSKUs2ndPartNumber: TcxGridDBBandedColumn;
    btvHardwareSKUsVendorProductName: TcxGridDBBandedColumn;
    btvHardwareSKUsVendorHardwareFinish: TcxGridDBBandedColumn;
    btvHardwareSKUsVendorCenterToCenter: TcxGridDBBandedColumn;
    btvHardwareSKUsVendorOverall: TcxGridDBBandedColumn;
    btvHardwareSKUsCost: TcxGridDBBandedColumn;
    btvHardwareSKUsVendor: TcxGridDBBandedColumn;
    procedure FormShow(Sender: TObject);
    procedure HardwareFinishes1Click(Sender: TObject);
    procedure HardwareFinishesGroup1Click(Sender: TObject);
    procedure HardwareStyle1Click(Sender: TObject);
    procedure HardwareSize1Click(Sender: TObject);
    procedure HardwareCentretoCentre1Click(Sender: TObject);
    procedure HardwareStyleSizesCenter1Click(Sender: TObject);
    procedure HardwareApplications1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure btvHardwareSKUsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btvHardwareSKUsDblClick(Sender: TObject);
    procedure btvHardwareSKUsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHardwareSKUs: TfrmHardwareSKUs;

implementation

uses udmOptionChoices, ufrmHardwareSizes, ufrmHardwareFinishes, ufrmHardwareStyles,
  ufrmHardwareApplications, ufrmHardwareStyleSizeCenter, ufrmHardwareCenters,
  ufrmHardwareFinishesGroup, ufrmFinishesGroup, uGridOperations, ufrmHardwareSKUDEF;

{$R *.dfm}

procedure TfrmHardwareSKUs.btvHardwareSKUsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmHardwareSKUs.btvHardwareSKUsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmHardwareSKUDEF: TfrmHardwareSKUDEF;
  sID: String;
begin
  if btvHardwareSKUs.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := btvHardwareSKUs.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(btvHardwareSKUs.DataController.GetValue(iRecordID, btvHardwareSKUsID.Index));

  frmHardwareSKUDEF := TfrmHardwareSKUDEF.Create(Self);
  try
    frmHardwareSKUDEF.ID := StrToIntDef(sID,0);
    frmHardwareSKUDEF.ShowModal;
  finally
    frmHardwareSKUDEF.Release;
    qrySKUS.Close;
    qrySKUS.Open();
    btvHardwareSKUs.DataController.Search.Locate(btvHardwareSKUsID.Index, sID);
  end;
end;

procedure TfrmHardwareSKUs.btvHardwareSKUsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmHardwareSKUs.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmHardwareSKUs.FormShow(Sender: TObject);
begin
  qrySKUs.Close;
  qrySKUs.Open();

  SaveGridtoRegistry(btvHardwareSKUs);
end;

procedure TfrmHardwareSKUs.HardwareApplications1Click(Sender: TObject);
var
  frmHardwareApplications: TfrmHardwareApplications;
begin
  inherited;
  frmHardwareApplications := TfrmHardwareApplications.Create(Self);
  try
    frmHardwareApplications.ShowModal;
  finally
    frmHardwareApplications.Release;
  end;
end;

procedure TfrmHardwareSKUs.HardwareCentretoCentre1Click(Sender: TObject);
var
  frmHardwareCenters: TfrmHardwareCenters;
begin
  inherited;
  frmHardwareCenters := TfrmHardwareCenters.Create(Self);
  try
    frmHardwareCenters.ShowModal;
  finally
    frmHardwareCenters.Release;
  end;
end;

procedure TfrmHardwareSKUs.HardwareFinishes1Click(Sender: TObject);
var
  frmHardwareFinishes: TfrmHardwareFinishes;
begin
  inherited;
  frmHardwareFinishes := TfrmHardwareFinishes.Create(Self);
  try
    frmHardwareFinishes.ShowModal;
  finally
    frmHardwareFinishes.Release;
  end;
end;

procedure TfrmHardwareSKUs.HardwareFinishesGroup1Click(Sender: TObject);
var
  frmHardwareFinishesGroup: TfrmHardwareFinishesGroup;
begin
  inherited;
  frmHardwareFinishesGroup := TfrmHardwareFinishesGroup.Create(Self);
  try
    frmHardwareFinishesGroup.ShowModal;
  finally
    frmHardwareFinishesGroup.Release;
  end;
end;

procedure TfrmHardwareSKUs.HardwareSize1Click(Sender: TObject);
var
  frmHardwareSizes: TfrmHardwareSizes;
begin
  inherited;
  frmHardwareSizes := TfrmHardwareSizes.Create(Self);
  try
    frmHardwareSizes.ShowModal;
  finally
    frmHardwareSizes.Release;
  end;
end;

procedure TfrmHardwareSKUs.HardwareStyle1Click(Sender: TObject);
var
  frmHardwareStyles: TfrmHardwareStyles;
begin
  inherited;
  frmHardwareStyles := TfrmHardwareStyles.Create(Self);
  try
    frmHardwareStyles.ShowModal;
  finally
    frmHardwareStyles.Release;
  end;
end;

procedure TfrmHardwareSKUs.HardwareStyleSizesCenter1Click(Sender: TObject);
var
  frmHardwareStyleSizeCenter: TfrmHardwareStyleSizeCenter;
begin
  inherited;
  frmHardwareStyleSizeCenter := TfrmHardwareStyleSizeCenter.Create(Self);
  try
    frmHardwareStyleSizeCenter.ShowModal;
  finally
    frmHardwareStyleSizeCenter.Release;
  end;
end;

procedure TfrmHardwareSKUs.ToolButton2Click(Sender: TObject);
var
  frmHardwareSKUDEF: TfrmHardwareSKUDEF;
begin
  frmHardwareSKUDEF := TfrmHardwareSKUDEF.Create(Self);
  try
    frmHardwareSKUDEF.ID := 0;
    frmHardwareSKUDEF.ShowModal;
  finally
    frmHardwareSKUDEF.Release;
    qrySKUS.Close;
    qrySKUS.Open();
  end;
end;

end.
