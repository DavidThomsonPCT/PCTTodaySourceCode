unit ufrmSalesIssues;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ToolWin, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit, cxCalendar,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk, dxPSLbxLnk,
  dxScrollbarAnnotations, dxPScxExtDBEditorLnks, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, Data.Win.ADODB;

type
  TfrmSalesIssues = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    grdSalesIssues: TcxGrid;
    tvSalesIssues: TcxGridDBTableView;
    lvSalesIssues: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvSalesIssuesJobID: TcxGridDBColumn;
    tvSalesIssuesSalesIssuesAnsw: TcxGridDBColumn;
    tvSalesIssuesJobNum: TcxGridDBColumn;
    tvSalesIssuesPart: TcxGridDBColumn;
    tvSalesIssuesContractor: TcxGridDBColumn;
    tvSalesIssuesJob_Name: TcxGridDBColumn;
    tvSalesIssuesJob_Location: TcxGridDBColumn;
    tvSalesIssuesSales_Initial: TcxGridDBColumn;
    tvSalesIssuesGreen_Folder_Completed: TcxGridDBColumn;
    tvSalesIssuesSales_Issues_Completed: TcxGridDBColumn;
    tvSalesIssuesImplement_Sales_Issues: TcxGridDBColumn;
    tvSalesIssuesSalesEngineeringReview: TcxGridDBColumn;
    tvSalesIssuesTotal_SalesIssues: TcxGridDBColumn;
    tvSalesIssuesPending_SalesIssues: TcxGridDBColumn;
    qrySalesIssues: TADODataSet;
    dsSalesIssues: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvSalesIssuesDblClick(Sender: TObject);
    procedure tvSalesIssuesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID : String;
  end;

var
  frmSalesIssues: TfrmSalesIssues;

implementation

uses udmSalesIssues, ufrmSalesIssuesForm, ugasBinder;

{$R *.dfm}

procedure TfrmSalesIssues.FormCreate(Sender: TObject);
begin
  FormRev := '1.0n';
  inherited;
end;

procedure TfrmSalesIssues.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  Screen.Cursor := crSQLWait;
  qrySalesIssues.Close;
  qrySalesIssues.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmSalesIssues.tvSalesIssuesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSalesIssues.tvSalesIssuesDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmSalesIssuesForm: TfrmSalesIssuesForm;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvSalesIssues.Controller.SelectedRecords[0].RecordIndex;
  frmSalesIssuesForm := TfrmSalesIssuesForm.Create(Self);
  try
    frmSalesIssuesForm.JobID :=
      StrToIntDef(VarToStr(tvSalesIssues.DataController.GetValue(iRecordID, tvSalesIssuesJobID.Index)),0);
    frmSalesIssuesForm.ShowModal;
  finally
    frmSalesIssuesForm.Release;
    PCTRefreshButton1.Click;
  end;
  Screen.Cursor := crDefault;
end;

end.
