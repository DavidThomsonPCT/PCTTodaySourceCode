unit ufrmRequestCauses;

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
  TfrmRequestCauses = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    tvRequestCauses: TcxGridDBTableView;
    lvRequestCauses: TcxGridLevel;
    grdRequestCauses: TcxGrid;
    qryRequestCauses: TADODataSet;
    dsRequestCauses: TDataSource;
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
    dxComponentPrinter1: TdxComponentPrinter;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvRequestCausesID: TcxGridDBColumn;
    tvRequestCausesDescription: TcxGridDBColumn;
    tvRequestCausesUsedCount: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure tvRequestCausesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvRequestCausesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvRequestCausesDblClick(Sender: TObject);
    procedure btnAddNewClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRequestCauses: TfrmRequestCauses;

implementation

uses uGasBinder, udmRequestCauses, ufrmRequestCausesDEF;

{$R *.dfm}

procedure TfrmRequestCauses.btnAddNewClick(Sender: TObject);
var
  frmRequestCausesDEF: TfrmRequestCausesDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if tvRequestCauses.Controller.SelectedRowCount > 0 then
  begin
    frmRequestCausesDEF := TfrmRequestCausesDEF.Create(Self);
    try
      frmRequestCausesDEF.ID := -1;
      frmRequestCausesDEF.ShowModal;
    finally
      frmRequestCausesDEF.Release;
    end;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;

end;

procedure TfrmRequestCauses.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmRequestCauses.FormShow(Sender: TObject);
begin
  inherited;
  qryRequestCauses.Close;
  qryRequestCauses.Open;

  SaveGridToRegistry(tvRequestCauses);
end;

procedure TfrmRequestCauses.tvRequestCausesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmRequestCauses.tvRequestCausesDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sProductLine : String;
  sID : String;
  frmRequestCausesDEF: TfrmRequestCausesDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if tvRequestCauses.Controller.SelectedRowCount > 0 then
  begin
    iRecordID := tvRequestCauses.Controller.SelectedRecords[0].RecordIndex;
    sID :=  tvRequestCauses.DataController.GetValue(iRecordID, tvRequestCausesID.Index);
    frmRequestCausesDEF := TfrmRequestCausesDEF.Create(Self);
    try
      frmRequestCausesDEF.ID := StrToIntDef(sID,-1);
      frmRequestCausesDEF.ShowModal;
    finally
      frmRequestCausesDEF.Release;
    end;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmRequestCauses.tvRequestCausesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.

