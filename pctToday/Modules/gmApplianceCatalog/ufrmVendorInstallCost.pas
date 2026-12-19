unit ufrmVendorInstallCost;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, Vcl.ComCtrls,
  PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxCurrencyEdit, cxTextEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, Vcl.StdCtrls;

type
  TfrmVendorInstallCost = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapse: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnNew: TToolButton;
    grdInstallCost: TcxGrid;
    tvInstallCost: TcxGridDBTableView;
    lvInstallCost: TcxGridLevel;
    qryInstallCost: TFDQuery;
    dsInstallCost: TDataSource;
    tvInstallCostVendorID: TcxGridDBColumn;
    tvInstallCostCompanyName: TcxGridDBColumn;
    tvInstallCostBrandID: TcxGridDBColumn;
    tvInstallCostBrand: TcxGridDBColumn;
    tvInstallCostTypeID: TcxGridDBColumn;
    tvInstallCostApplianceType: TcxGridDBColumn;
    tvInstallCostSize: TcxGridDBColumn;
    tvInstallCostCost: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnGridEntry: TButton;
    procedure FormShow(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tvInstallCostDblClick(Sender: TObject);
    procedure tvInstallCostEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvInstallCostCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnGridEntryClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmVendorInstallCost: TfrmVendorInstallCost;

implementation

{$R *.dfm}

uses udmApplianceCatalog, ufrmVendorInstallCostDEF, ufrmInstallCostGridEntry;

procedure TfrmVendorInstallCost.btnGridEntryClick(Sender: TObject);
var
  frmInstallCostGridEntry: TfrmInstallCostGridEntry;
begin
  frmInstallCostGridEntry := TfrmInstallCostGridEntry.Create(Self);
  try
    frmInstallCostGridEntry.ShowModal;
  finally
    frmInstallCostGridEntry.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmVendorInstallCost.btnNewClick(Sender: TObject);
var
  frmVendorInstallCostDEF : TfrmVendorInstallCostDEF;
begin
  Screen.Cursor := crSQLWait;
  frmVendorInstallCostDEF := TfrmVendorInstallCostDEF.Create(Self);
  try
    frmVendorInstallCostDEF.VendorID := 0;
    frmVendorInstallCostDEF.BrandID := 0;
    frmVendorInstallCostDEF.TypeID := 0;
    frmVendorInstallCostDEF.Size := 0.0;
    frmVendorInstallCostDEF.ShowModal;
  finally
    frmVendorInstallCostDEF.Release;
    btnRefreshGrid.Click;
  end;
 Screen.Cursor := crDefault;
end;

procedure TfrmVendorInstallCost.FormShow(Sender: TObject);
begin
  qryInstallCost.Close;
  qryInstallCost.Open();
end;

procedure TfrmVendorInstallCost.tvInstallCostCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmVendorInstallCost.tvInstallCostDblClick(Sender: TObject);
var
  frmVendorInstallCostDEF : TfrmVendorInstallCostDEF;
  iRecordID, iVendorID, iBrandID, iTypeID : integer;
  rSize: real;
  sID: String;
begin
  if tvInstallCost.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvInstallCost.Controller.SelectedRecords[0].RecordIndex;
  iVendorID := StrToIntDef(VarToStr(tvInstallCost.DataController.GetValue(iRecordID, tvInstallCostVendorID.Index)),0);
  iBrandID := StrToIntDef(VarToStr(tvInstallCost.DataController.GetValue(iRecordID, tvInstallCostBrandID.Index)),0);
  itypeID := StrToIntDef(VarToStr(tvInstallCost.DataController.GetValue(iRecordID, tvInstallCostTypeID.Index)),0);
  rSize := StrToFloatDef(VarToStr(tvInstallCost.DataController.GetValue(iRecordID, tvInstallCostSize.Index)),0.0);

  frmVendorInstallCostDEF := TfrmVendorInstallCostDEF.Create(Self);
  try
    frmVendorInstallCostDEF.VendorID := iVendorID;
    frmVendorInstallCostDEF.BrandID := iBrandID;
    frmVendorInstallCostDEF.TypeID := iTypeID;
    frmVendorInstallCostDEF.Size := rSize;
    frmVendorInstallCostDEF.ShowModal;
  finally
    frmVendorInstallCostDEF.Release;
  end;
 Screen.Cursor := crDefault;

end;

procedure TfrmVendorInstallCost.tvInstallCostEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
