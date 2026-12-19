unit ufrmNoBidReasons;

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
  dxPSCore, dxPScxCommon, uGridOperations, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, dxUIAClasses;

type
  TfrmNoBidReasons = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    tvNoBidReasons: TcxGridDBTableView;
    lvNoBidReasons: TcxGridLevel;
    grdNoBidReasons: TcxGrid;
    qryNoBidReasons: TADODataSet;
    dsNoBidReasons: TDataSource;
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
    tvNoBidReasonsProductLine: TcxGridDBColumn;
    tvNoBidReasonsID: TcxGridDBColumn;
    tvNoBidReasonsNoBidReason: TcxGridDBColumn;
    tvNoBidReasonsActive: TcxGridDBColumn;
    tvNoBidReasonsUniqueKey: TcxGridDBColumn;
    tvNoBidReasonsUsedCount: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1Link1: TdxGridReportLink;
    procedure FormCreate(Sender: TObject);
    procedure tvNoBidReasonsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvNoBidReasonsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvNoBidReasonsDblClick(Sender: TObject);
    procedure btnAddNewClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmNoBidReasons: TfrmNoBidReasons;

implementation

uses uGasBinder, udmNoBidReasons, ufrmNoBidReasonsDEF;

{$R *.dfm}

procedure TfrmNoBidReasons.btnAddNewClick(Sender: TObject);
var
  frmNoBidReasonsDEF: TfrmNoBidReasonsDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if tvNoBidReasons.Controller.SelectedRowCount > 0 then
  begin
    frmNoBidReasonsDEF := TfrmNoBidReasonsDEF.Create(Self);
    try
      frmNoBidReasonsDEF.ProductLine := '';
      frmNoBidReasonsDEF.ID := -1;
      frmNoBidReasonsDEF.ShowModal;
    finally
      frmNoBidReasonsDEF.Release;
    end;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;

end;

procedure TfrmNoBidReasons.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;
end;

procedure TfrmNoBidReasons.FormShow(Sender: TObject);
begin
  inherited;
  qryNoBidReasons.Close;
  qryNoBidReasons.Open;

  SaveGridToRegistry(tvNoBidReasons);
end;

procedure TfrmNoBidReasons.tvNoBidReasonsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmNoBidReasons.tvNoBidReasonsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sProductLine : String;
  sID : String;
  frmNoBidReasonsDEF: TfrmNoBidReasonsDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if tvNoBidReasons.Controller.SelectedRowCount > 0 then
  begin
    iRecordID := tvNoBidReasons.Controller.SelectedRecords[0].RecordIndex;
    sProductLine := tvNoBidReasons.DataController.GetValue(iRecordID, tvNoBidReasonsProductLine.Index);
    sID :=  tvNoBidReasons.DataController.GetValue(iRecordID, tvNoBidReasonsID.Index);
    frmNoBidReasonsDEF := TfrmNoBidReasonsDEF.Create(Self);
    try
      frmNoBidReasonsDEF.ProductLine := Copy(sProductLine,5,Length(sProductLine)-4);
      frmNoBidReasonsDEF.ID := StrToIntDef(sID,-1);
      frmNoBidReasonsDEF.ShowModal;
    finally
      frmNoBidReasonsDEF.Release;
    end;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmNoBidReasons.tvNoBidReasonsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.

