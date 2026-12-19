unit ufrmWorkOrderJobs;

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
  TfrmWorkOrderJobs = class(TForm)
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
    btnNewWorkOrder: TToolButton;
    tvWOJobs: TcxGridDBTableView;
    lvWOJobs: TcxGridLevel;
    grdWOJobs: TcxGrid;
    qryWOJobs: TADODataSet;
    dsWOJobs: TDataSource;
    tvWOJobsID: TcxGridDBColumn;
    tvWOJobsJobNum: TcxGridDBColumn;
    tvWOJobsPart: TcxGridDBColumn;
    tvWOJobsSite_Ready_Date: TcxGridDBColumn;
    tvWOJobsMfg_Start: TcxGridDBColumn;
    tvWOJobsCommitted_Delivery_Date: TcxGridDBColumn;
    tvWOJobsPlanned_Install_Date: TcxGridDBColumn;
    tvWOJobsClosed_by_Mfg: TcxGridDBColumn;
    tvWOJobsPartsCount: TcxGridDBColumn;
    tvWOJobsTasksCount: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    tvWOJobsJobName: TcxGridDBColumn;
    tvWOJobsCreatedDate: TcxGridDBColumn;
    tvWOJobsWONumber: TcxGridDBColumn;
    tvWOJobsTotalPartQty: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnExportExcelClick(Sender: TObject);
    procedure tvWOJobsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvWOJobsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnNewWorkOrderClick(Sender: TObject);
    procedure tvWOJobsDblClick(Sender: TObject);
  private
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property UserID: string read FUserID write FUserID;
  end;

var
  frmWorkOrderJobs: TfrmWorkOrderJobs;

implementation

{$R *.dfm}

uses udmMfgQuantities, uGridOperations, ufrmWorkOrderJobDEF;

procedure TfrmWorkOrderJobs.btnExportExcelClick(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdWOJobs, False, True, True, 'xls');
  end;
end;

procedure TfrmWorkOrderJobs.btnNewWorkOrderClick(Sender: TObject);
var
  frmWorkOrderJobDEF: TfrmWorkOrderJobDEF;
begin
  Screen.Cursor := crSQLWait;
  frmWorkOrderJobDEF := TfrmWorkOrderJobDEF.Create(Self);
  try
    frmWorkOrderJobDEF.UserID := FUserID;
    frmWorkOrderJobDEF.ShowModal;
  finally
    frmWorkOrderJobDEF.Release;
    Application.ProcessMessages;
    qryWOJobs.Close;
    qryWOJobs.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkOrderJobs.FormShow(Sender: TObject);
begin
  tvWOJobs.DataController.Filter.BeginUpdate;
  try
    tvWOJobs.DataController.Filter.Root.Clear;
    tvWOJobs.DataController.Filter.Root.AddItem(tvWOJobsClosed_by_Mfg, foEqual, NULL, 'not Closed By Mfg');
  finally
    tvWOJobs.DataController.Filter.Active := True;
    tvWOJobs.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvWOJobs);

  Screen.Cursor := crSQLWait;
  qryWOJobs.Close;
  qryWOJobs.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkOrderJobs.tvWOJobsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmWorkOrderJobs.tvWOJobsDblClick(Sender: TObject);
var
  frmWorkOrderJobDEF: TfrmWorkOrderJobDEF;
  iRecordID: integer;
  sJobID: string;
begin
  if tvWOJobs.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvWOJobs.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvWOJobs.DataController.GetValue(iRecordID, tvWOJobsID.Index);

  Screen.Cursor := crSQLWait;
  frmWorkOrderJobDEF := TfrmWorkOrderJobDEF.Create(Self);
  try
    frmWorkOrderJobDEF.JobID := StrToIntDef(sJobID,0);
    frmWorkOrderJobDEF.UserID := FUserID;
    frmWorkOrderJobDEF.ShowModal;
  finally
    frmWorkOrderJobDEF.Release;
    Application.ProcessMessages;
    qryWOJobs.Close;
    qryWOJobs.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkOrderJobs.tvWOJobsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := false;
end;

end.
