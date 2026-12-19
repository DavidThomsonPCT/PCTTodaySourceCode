unit ufrmSalesReps;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxTextEdit,
  cxImageComboBox, cxCurrencyEdit, cxDBLookupComboBox, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, Data.Win.ADODB, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, PCTResetGrid, PCTRefreshButton, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, System.UITypes, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, Vcl.StdCtrls, dxUIAClasses;

type
  TfrmSalesReps = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    tvSalesReps: TcxGridDBTableView;
    lvSalesReps: TcxGridLevel;
    grdSalesReps: TcxGrid;
    qrySalesReps: TADODataSet;
    dsSalesReps: TDataSource;
    tvSalesRepsSalesRep: TcxGridDBColumn;
    tvSalesRepsName: TcxGridDBColumn;
    tvSalesRepsActive: TcxGridDBColumn;
    tvSalesRepsLastJob: TcxGridDBColumn;
    tvSalesRepsTeam: TcxGridDBColumn;
    tvSalesRepsUserID: TcxGridDBColumn;
    tvSalesRepsRegion: TcxGridDBColumn;
    tvSalesRepsDesignEng: TcxGridDBColumn;
    tvSalesRepsCustomerRep: TcxGridDBColumn;
    tvSalesRepsIsSalesPerson: TcxGridDBColumn;
    tvSalesRepsIsPDS: TcxGridDBColumn;
    tvSalesRepsIsCab: TcxGridDBColumn;
    tvSalesRepsIsApp: TcxGridDBColumn;
    tvSalesRepsIsCF: TcxGridDBColumn;
    qryUsers: TADODataSet;
    dsUsers: TDataSource;
    qryRegion: TADODataSet;
    dsRegion: TDataSource;
    qryCustomerRep: TADODataSet;
    dsCustomerRep: TDataSource;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPrintSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapse: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnNew: TToolButton;
    ToolButton5: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvSalesRepsIsDS: TcxGridDBColumn;
    tvSalesRepsIsWC: TcxGridDBColumn;
    tvSalesRepsApplianceCount: TcxGridDBColumn;
    tvSalesRepsSolidSurfaceCount: TcxGridDBColumn;
    tvSalesRepsTileCount: TcxGridDBColumn;
    tvSalesRepsDesignCount: TcxGridDBColumn;
    tvSalesRepsWindowCount: TcxGridDBColumn;
    tvSalesRepsWoodCount: TcxGridDBColumn;
    tvSalesRepsCarpetCount: TcxGridDBColumn;
    tvSalesRepsIsSS: TcxGridDBColumn;
    tvSalesRepsIsFL: TcxGridDBColumn;
    tvSalesRepsApplianceRep: TcxGridDBColumn;
    tvSalesRepsCounterTopRep: TcxGridDBColumn;
    tvSalesRepsTileRep: TcxGridDBColumn;
    tvSalesRepsWoodRep: TcxGridDBColumn;
    tvSalesRepsCarpetRep: TcxGridDBColumn;
    tvSalesRepsWindowRep: TcxGridDBColumn;
    tvSalesRepsDesignRep: TcxGridDBColumn;
    tvSalesRepsFloorRep: TcxGridDBColumn;
    Button1: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvSalesRepsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvSalesRepsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSalesRepsDblClick(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSalesReps: TfrmSalesReps;

implementation

uses uGasBinder, udmSalesReps, uGridOperations, ufrmSalesRepsDEF, ufrmProductSalesRep;

{$R *.dfm}

procedure TfrmSalesReps.btnNewClick(Sender: TObject);
var
  frmSalesRepsDEF: TfrmSalesRepsDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmSalesRepsDEF := TfrmSalesRepsDEF.Create(self);
    frmSalesRepsDEF.SalesRep := '-1';
    frmSalesRepsDEF.UserID := gasBinder.UserID;
    frmSalesRepsDEF.ShowModal;
  finally
    frmSalesRepsDEF.Release;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmSalesReps.Button1Click(Sender: TObject);
var
  frmProductSalesRep: TfrmProductSalesRep;
begin
  inherited;
  frmProductSalesRep := TfrmProductSalesRep.Create(Self);
  try
    frmProductSalesRep.ShowModal;
  finally
    frmProductSalesRep.Release;
  end;
end;

procedure TfrmSalesReps.FormCreate(Sender: TObject);
begin
  FormRev := '1.0j';
  inherited;
end;

procedure TfrmSalesReps.FormShow(Sender: TObject);
begin
  inherited;
  qrySalesReps.Close;
  qryUsers.Close;
  qryRegion.Close;
  qryCustomerRep.Close;

  qrySalesReps.Open;
  qryUsers.Open;
  qryRegion.Open;
  qryCustomerRep.Open;

 with tvSalesReps.DataController.Filter do
  begin
    BeginUpdate;
    Clear;
    tvSalesReps.DataController.Filter.AddItem(Root,tvSalesRepsActive, foEqual, 'True', 'Yes');
    Active := True;
    EndUpdate;
  end;

  SaveGridToRegistry(tvSalesReps);
end;

procedure TfrmSalesReps.tvSalesRepsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSalesReps.tvSalesRepsDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmSalesRepsDEF: TfrmSalesRepsDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmSalesRepsDEF := TfrmSalesRepsDEF.Create(self);
    iRecordID := tvSalesReps.Controller.SelectedRecords[0].RecordIndex;
    frmSalesRepsDEF.SalesRep := tvSalesReps.DataController.GetValue(iRecordID, tvSalesRepsSalesRep.Index);
    frmSalesRepsDEF.UserID := gasBinder.UserID;
    frmSalesRepsDEF.ShowModal;
  finally
    frmSalesRepsDEF.Release;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmSalesReps.tvSalesRepsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.

