unit ufrmLinkedJobs;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, PCTPrintPreview, PCTPrint,
  PCTCollapseAll, PCTExpandAll, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton,
  Vcl.ToolWin, Vcl.ExtCtrls, cxTextEdit, Data.Win.ADODB;

type
  TfrmLinkedJobs = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTExpandAll1: TPCTExpandAll;
    PCTCollapseAll1: TPCTCollapseAll;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    ToolButton3: TToolButton;
    tvLinkedJobs: TcxGridDBTableView;
    lvLinkedJobs: TcxGridLevel;
    grdLinkedJobs: TcxGrid;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    qryLinkedJobs: TADODataSet;
    dsLinkedJobs: TDataSource;
    tvLinkedJobsLinkID: TcxGridDBColumn;
    tvLinkedJobsID: TcxGridDBColumn;
    tvLinkedJobsJobNum: TcxGridDBColumn;
    tvLinkedJobsPart: TcxGridDBColumn;
    tvLinkedJobsJobNumPart: TcxGridDBColumn;
    tvLinkedJobsJob_Name: TcxGridDBColumn;
    tvLinkedJobsContractor: TcxGridDBColumn;
    tvLinkedJobsBuyer: TcxGridDBColumn;
    tvLinkedJobsOwner: TcxGridDBColumn;
    tvLinkedJobsSales_Initial: TcxGridDBColumn;
    tvLinkedJobsStreet_Num: TcxGridDBColumn;
    tvLinkedJobsStreet_Name: TcxGridDBColumn;
    tvLinkedJobsJob_Location: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    FJobID: integer;
    procedure SetJobID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmLinkedJobs: TfrmLinkedJobs;

implementation

{$R *.dfm}

uses udmJobSearch;

procedure TfrmLinkedJobs.FormShow(Sender: TObject);
begin
  qryLinkedJobs.Close;
  qryLinkedJobs.Open;
  tvLinkedJobs.DataController.Groups.FullExpand;
  tvLinkedJobs.DataController.LocateByKey(FJobID);
end;

procedure TfrmLinkedJobs.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

end.
