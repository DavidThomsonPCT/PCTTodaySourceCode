unit ufrmMockUpJobs;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxCalendar, dxPSCore,
  dxPScxCommon, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  Data.Win.ADODB, cxGridLevel, cxGridCustomView, cxGrid, cxClasses, cxGridExportLink,
  dxUIAClasses, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmMockUpJobs = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnExportExcel: TToolButton;
    ToolButton5: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    btnNewMockUp: TToolButton;
    tvMockUpJobs: TcxGridDBTableView;
    lvMockUpJobs: TcxGridLevel;
    grdMockUpJobs: TcxGrid;
    qryMockUpJobs: TADODataSet;
    dsMockUpJobs: TDataSource;
    tvMockUpJobsID: TcxGridDBColumn;
    tvMockUpJobsJobNum: TcxGridDBColumn;
    tvMockUpJobsPart: TcxGridDBColumn;
    tvMockUpJobsSite_Ready_Date: TcxGridDBColumn;
    tvMockUpJobsMfg_Start: TcxGridDBColumn;
    tvMockUpJobsCommitted_Delivery_Date: TcxGridDBColumn;
    tvMockUpJobsPlanned_Install_Date: TcxGridDBColumn;
    tvMockUpJobsClosed_by_Mfg: TcxGridDBColumn;
    tvMockUpJobsPartsCount: TcxGridDBColumn;
    tvMockUpJobsTasksCount: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    tvMockUpJobsJobName: TcxGridDBColumn;
    tvMockUpJobsCreatedDate: TcxGridDBColumn;
    tvMockUpJobsTotalPartQty: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnExportExcelClick(Sender: TObject);
    procedure tvMockUpJobsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvMockUpJobsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnNewMockUpClick(Sender: TObject);
    procedure tvMockUpJobsDblClick(Sender: TObject);
  private
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property UserID: string read FUserID write FUserID;
  end;

var
  frmMockUpJobs: TfrmMockUpJobs;

implementation

{$R *.dfm}

uses udmMfgQuantities, uGridOperations, ufrmMockUpJobDEF;

procedure TfrmMockUpJobs.btnExportExcelClick(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdMockUpJobs, False, True, True, 'xls');
  end;
end;

procedure TfrmMockUpJobs.btnNewMockUpClick(Sender: TObject);
var
  frmMockUpJobDEF: TfrmMockUpJobDEF;
begin
  Screen.Cursor := crSQLWait;
  frmMockUpJobDEF := TfrmMockUpJobDEF.Create(Self);
  try
    frmMockUpJobDEF.UserID := FUserID;
    frmMockUpJobDEF.ShowModal;
  finally
    frmMockUpJobDEF.Release;
    Application.ProcessMessages;
    qryMockUpJobs.Close;
    qryMockUpJobs.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMockUpJobs.FormShow(Sender: TObject);
begin
  tvMockUpJobs.DataController.Filter.BeginUpdate;
  try
    tvMockUpJobs.DataController.Filter.Root.Clear;
    tvMockUpJobs.DataController.Filter.Root.AddItem(tvMockUpJobsClosed_by_Mfg, foEqual, NULL, 'not Closed By Mfg');
  finally
    tvMockUpJobs.DataController.Filter.Active := True;
    tvMockUpJobs.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvMockUpJobs);

  Screen.Cursor := crSQLWait;
  qryMockUpJobs.Close;
  qryMockUpJobs.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmMockUpJobs.tvMockUpJobsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmMockUpJobs.tvMockUpJobsDblClick(Sender: TObject);
var
  frmMockUpJobDEF: TfrmMockUpJobDEF;
  iRecordID: integer;
  sJobID: string;
begin
  if tvMockUpJobs.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvMockUpJobs.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvMockUpJobs.DataController.GetValue(iRecordID, tvMockUpJobsID.Index);

  Screen.Cursor := crSQLWait;
  frmMockUpJobDEF := TfrmMockUpJobDEF.Create(Self);
  try
    frmMockUpJobDEF.JobID := StrToIntDef(sJobID,0);
    frmMockUpJobDEF.UserID := FUserID;
    frmMockUpJobDEF.ShowModal;
  finally
    frmMockUpJobDEF.Release;
    Application.ProcessMessages;
    qryMockUpJobs.Close;
    qryMockUpJobs.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMockUpJobs.tvMockUpJobsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := false;
end;

end.
