unit ufrmMTOInventoryAudit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTExpandAll, PCTCollapseAll,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxCurrencyEdit, cxTextEdit, cxCalendar, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, PCTPrint, PCTResetGrid, PCTRefreshButton,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridExportLink;

type
  TfrmMTOInventoryAudit = class(TForm)
    Panel1: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    ToolButton1: TToolButton;
    btnCollapse: TPCTCollapseAll;
    ToolButton2: TToolButton;
    btnExpand: TPCTExpandAll;
    ToolButton3: TToolButton;
    tvAudit: TcxGridDBTableView;
    lvAudit: TcxGridLevel;
    grdAudit: TcxGrid;
    qryAudit: TFDQuery;
    dsAudit: TDataSource;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    PCTPrint1: TPCTPrint;
    ToolButton4: TToolButton;
    tvAuditItemID: TcxGridDBColumn;
    tvAuditPartNum: TcxGridDBColumn;
    tvAuditPartDescription: TcxGridDBColumn;
    tvAuditLocationCode: TcxGridDBColumn;
    tvAuditOrderedQty: TcxGridDBColumn;
    tvAuditPutQty: TcxGridDBColumn;
    tvAuditGetQty: TcxGridDBColumn;
    tvAuditRemainingQty: TcxGridDBColumn;
    tvAuditJobID: TcxGridDBColumn;
    tvAuditJobNum: TcxGridDBColumn;
    tvAuditPart: TcxGridDBColumn;
    tvAuditMfg_Start: TcxGridDBColumn;
    tvAuditShipped: TcxGridDBColumn;
    tvAuditClosed_by_Mfg: TcxGridDBColumn;
    tvAuditOrder_Date: TcxGridDBColumn;
    tvAuditMTONumber: TcxGridDBColumn;
    tvAuditWONumber: TcxGridDBColumn;
    tvAuditManuf: TcxGridDBColumn;
    tvAuditDist: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    procedure tvAuditCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvAuditEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvAuditDblClick(Sender: TObject);
    procedure ToolButton4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMTOInventoryAudit: TfrmMTOInventoryAudit;

implementation

{$R *.dfm}

uses udmMTO, ufrmMTOScanAudit;

procedure TfrmMTOInventoryAudit.FormShow(Sender: TObject);
begin
  qryAudit.Close;
  qryAudit.Open();
end;

procedure TfrmMTOInventoryAudit.ToolButton4Click(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdAudit, False, True, True, 'xls');
  end;
end;

procedure TfrmMTOInventoryAudit.tvAuditCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmMTOInventoryAudit.tvAuditDblClick(Sender: TObject);
var
  frmMTOScanAudit: TfrmMTOScanAudit;
  iRecordID: Integer;
  sItemID: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvAudit.Controller.SelectedRecords[0].RecordIndex;
  sItemID := VarToStr(tvAudit.DataController.GetValue(iRecordID, tvAuditItemID.Index));

  frmMTOScanAudit := TfrmMTOScanAudit.Create(Self);
  try
    frmMTOScanAudit.ItemID := StrToIntDef(sItemID,0);
    frmMTOScanAudit.ShowModal;
  finally
    frmMTOScanAudit.Release;
  end;

  Screen.Cursor := crDefault;
  PCTRefreshButton1.Click;
end;

procedure TfrmMTOInventoryAudit.tvAuditEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
