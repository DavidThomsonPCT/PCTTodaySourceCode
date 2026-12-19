unit ufrmMiscCharges;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.ImageList, Vcl.ImgList,
  cxImageList, cxVariants, System.DateUtils, cxDateUtils, dxPScxDBEditorLnks,
  dxPSTextLnk, System.Types, cxGridExportLink, JvCreateProcess;

type
  TfrmMiscCharges = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvMiscCharges: TcxGridDBTableView;
    lvMiscCharges: TcxGridLevel;
    grdMiscCharges: TcxGrid;
    dsMiscCharges: TDataSource;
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
    qryMiscCharges: TFDQuery;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    SaveDialog1: TSaveDialog;
    tvMiscChargesID: TcxGridDBColumn;
    tvMiscChargesRequestID: TcxGridDBColumn;
    tvMiscChargesJobID: TcxGridDBColumn;
    tvMiscChargesWOID: TcxGridDBColumn;
    tvMiscChargesAmount: TcxGridDBColumn;
    tvMiscChargesRevisionNumber: TcxGridDBColumn;
    tvMiscChargesMiscChargeSendDate: TcxGridDBColumn;
    tvMiscChargesMiscChargeSendBy: TcxGridDBColumn;
    tvMiscChargesMiscChargeAttachment: TcxGridDBColumn;
    tvMiscChargesNotes: TcxGridDBColumn;
    tvMiscChargesPriceApprovedDate: TcxGridDBColumn;
    tvMiscChargesPriceApprovedBy: TcxGridDBColumn;
    tvMiscChargesPriceApprovedMethod: TcxGridDBColumn;
    tvMiscChargesPriceApprovedAttachment: TcxGridDBColumn;
    tvMiscChargesPaymentReferenceNumber: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvMiscChargesDblClick(Sender: TObject);
    procedure tvMiscChargesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMiscChargesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExportClick(Sender: TObject);
  private
    HitColumn: Integer;
    sSQL: String;
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMiscCharges: TfrmMiscCharges;

const
  // grouping constants
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

implementation

uses uGasBinder, udmMiscCharges, ufrmMiscChargesDEF, uGridOperations;

{$R *.dfm}

procedure TfrmMiscCharges.btnExportClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdMiscCharges, False, True, True, 'xls');
  end;
end;

procedure TfrmMiscCharges.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
  TdxVisualRefinements.Reset;
  sSQL := qryMiscCharges.SQL.Text;
end;

procedure TfrmMiscCharges.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvMiscCharges);
  GetData;
end;

procedure TfrmMiscCharges.GetData;
begin
  qryMiscCharges.Close;
  qryMiscCharges.Open();
end;

procedure TfrmMiscCharges.tvMiscChargesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMiscCharges.tvMiscChargesDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sID, sJobID: String;
  frmMiscChargesDEF: TfrmMiscChargesDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  iRecordID := tvMiscCharges.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvMiscCharges.DataController.GetValue(iRecordID, tvMiscChargesID.Index));
  sJobID := VarToStr(tvMiscCharges.DataController.GetValue(iRecordID, tvMiscChargesJobID.Index));
  frmMiscChargesDEF := TfrmMiscChargesDEF.Create(Self);
  try
    frmMiscChargesDEF.ID := StrToIntDef(sID,0);
    frmMiscChargesDEF.UserID := gasBinder.UserID;
    frmMiscChargesDEF.ShowModal;
  finally
    frmMiscChargesDEF.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMiscCharges.tvMiscChargesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


