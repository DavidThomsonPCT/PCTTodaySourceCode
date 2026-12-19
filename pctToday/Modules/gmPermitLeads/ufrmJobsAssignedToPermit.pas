unit ufrmJobsAssignedToPermit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, Data.Win.ADODB, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ExtCtrls, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls, Vcl.ToolWin, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxCurrencyEdit, cxTextEdit,
  cxCalendar, dxPSCore, dxPScxCommon, dxPScxDBEditorLnks, dxPSTextLnk,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxContainer, cxDBEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, dxUIAClasses;

type
  TfrmJobsAssignedToPermit = class(TForm)
    pnlToolBar: TPanel;
    tvJobs: TcxGridDBTableView;
    lvJobs: TcxGridLevel;
    grdJobs: TcxGrid;
    qryJobs: TADODataSet;
    dsJobs: TDataSource;
    ToolBar2: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetFilters: TPCTResetGrid;
    btnPrint: TPCTPrint;
    Separator1: TToolButton;
    btnPrintPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    tvJobsJobID: TcxGridDBColumn;
    tvJobsJobNum: TcxGridDBColumn;
    tvJobsPart: TcxGridDBColumn;
    tvJobsJob_Name: TcxGridDBColumn;
    tvJobsJob_Location: TcxGridDBColumn;
    tvJobsStreet_Num: TcxGridDBColumn;
    tvJobsStreet_Name: TcxGridDBColumn;
    tvJobsLoggedIn: TcxGridDBColumn;
    tvJobsbidtype: TcxGridDBColumn;
    tvJobsbidamount: TcxGridDBColumn;
    tvJobsContractor: TcxGridDBColumn;
    tvJobsOwner: TcxGridDBColumn;
    tvJobsPermitID: TcxGridDBColumn;
    tvJobsSales_Initial: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    qryPermitInfo: TADODataSet;
    dsPermitInfo: TDataSource;
    tvJobsCabinetJobStage: TcxGridDBColumn;
    tvJobsArchitect: TcxGridDBColumn;
    tvJobsDesigner: TcxGridDBColumn;
    JvCaptionPanel1: TJvCaptionPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    edtPermitStatus: TcxDBTextEdit;
    edtSiteStreetNumber: TcxDBTextEdit;
    edtSiteStreetName: TcxDBTextEdit;
    edtSiteCity: TcxDBTextEdit;
    edtReportDate: TcxDBDateEdit;
    Label1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    Label4: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    procedure FormShow(Sender: TObject);
    procedure tvJobsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FPermitID: integer;
    procedure SetPermitID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property PermitID: integer read FPermitID write SetPermitID;
  end;

var
  frmJobsAssignedToPermit: TfrmJobsAssignedToPermit;

implementation

{$R *.dfm}

uses udmJobLeads;

procedure TfrmJobsAssignedToPermit.FormShow(Sender: TObject);
begin
  qryJobs.Close;
  qryJobs.Parameters.ParamByName('PermitID').Value := FPermitID;
  qryJobs.Open;

  qryPermitInfo.Close;
  qryPermitInfo.Parameters.ParamByName('PermitID').Value := FPermitID;
  qryPermitInfo.Open;
end;

procedure TfrmJobsAssignedToPermit.SetPermitID(const Value: integer);
begin
  FPermitID := Value;
end;

procedure TfrmJobsAssignedToPermit.tvJobsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmJobsAssignedToPermit.tvJobsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
