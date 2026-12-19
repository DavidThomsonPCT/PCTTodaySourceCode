unit ufrmApplianceProvider;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit, cxCurrencyEdit,
  cxImageComboBox, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, PCTRefreshButton, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, uGridOperations, cxHyperLinkEdit, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmApplianceProvider = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    tvApplianceProvider: TcxGridDBTableView;
    lvApplianceProvider: TcxGridLevel;
    grdApplianceProvider: TcxGrid;
    qryApplianceProvider: TADODataSet;
    dsApplianceProvider: TDataSource;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnGridReset: TPCTResetGrid;
    ToolButton2: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPrintSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnAddNew: TToolButton;
    ToolButton5: TToolButton;
    tvApplianceProviderID: TcxGridDBColumn;
    tvApplianceProviderName: TcxGridDBColumn;
    tvApplianceProviderUsedCount: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvApplianceProviderWebSite: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure tvApplianceProviderEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvApplianceProviderCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvApplianceProviderDblClick(Sender: TObject);
    procedure btnAddNewClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmApplianceProvider: TfrmApplianceProvider;

implementation

uses uGasBinder, udmApplianceProvider, ufrmApplianceProviderDEF;

{$R *.dfm}

procedure TfrmApplianceProvider.btnAddNewClick(Sender: TObject);
var
  frmApplianceProviderDEF: TfrmApplianceProviderDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if tvApplianceProvider.Controller.SelectedRowCount > 0 then
  begin
    frmApplianceProviderDEF := TfrmApplianceProviderDEF.Create(Self);
    try
      frmApplianceProviderDEF.ID := -1;
      frmApplianceProviderDEF.ShowModal;
    finally
      frmApplianceProviderDEF.Release;
    end;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;

end;

procedure TfrmApplianceProvider.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmApplianceProvider.FormShow(Sender: TObject);
begin
  inherited;
  qryApplianceProvider.Close;
  qryApplianceProvider.Open;

  SaveGridToRegistry(tvApplianceProvider);
end;

procedure TfrmApplianceProvider.tvApplianceProviderCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmApplianceProvider.tvApplianceProviderDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sID : String;
  frmApplianceProviderDEF: TfrmApplianceProviderDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if tvApplianceProvider.Controller.SelectedRowCount > 0 then
  begin
    iRecordID := tvApplianceProvider.Controller.SelectedRecords[0].RecordIndex;
    sID :=  tvApplianceProvider.DataController.GetValue(iRecordID, tvApplianceProviderID.Index);
    frmApplianceProviderDEF := TfrmApplianceProviderDEF.Create(Self);
    try
      frmApplianceProviderDEF.ID := StrToIntDef(sID,-1);
      frmApplianceProviderDEF.ShowModal;
    finally
      frmApplianceProviderDEF.Release;
    end;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceProvider.tvApplianceProviderEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvApplianceProviderWebSite then AAllow := True;
end;

end.

