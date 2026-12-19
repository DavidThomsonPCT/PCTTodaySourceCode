unit ufrmLinkedJobs;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, Data.DB, cxDBData,
  Data.Win.ADODB, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ComCtrls, Vcl.ToolWin, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.ExtCtrls, cxTextEdit, PCTResetGrid, PCTRefreshButton, PCTExpandAll,
  PCTCollapseAll, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, PCTPageSetup,
  PCTPrintPreview, PCTPrint, dxPSCore, dxPScxCommon;

type
  TfrmLinkedJobs = class(TForm)
    pnlToolBar: TPanel;
    pnlMain: TJvCaptionPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    ToolButton9: TToolButton;
    tvJobLink: TcxGridDBTableView;
    lvJobLink: TcxGridLevel;
    cxJobLink: TcxGrid;
    qryJobs: TADODataSet;
    dsJobs: TDataSource;
    tvJobLinkJobID: TcxGridDBColumn;
    tvJobLinkJobNum: TcxGridDBColumn;
    tvJobLinkPart: TcxGridDBColumn;
    tvJobLinkJob_Name: TcxGridDBColumn;
    tvJobLinkContractorID: TcxGridDBColumn;
    tvJobLinkContractorName: TcxGridDBColumn;
    tvJobLinkRole_Buyer: TcxGridDBColumn;
    tvJobLinkBuyerName: TcxGridDBColumn;
    tvJobLinkRole_Contractor: TcxGridDBColumn;
    tvJobLinkContractorRoleName: TcxGridDBColumn;
    tvJobLinkRole_CustomerService: TcxGridDBColumn;
    tvJobLinkCusSerName: TcxGridDBColumn;
    tvJobLinkRole_Designer: TcxGridDBColumn;
    tvJobLinkDesignerName: TcxGridDBColumn;
    tvJobLinkRole_JobSuper: TcxGridDBColumn;
    tvJobLinkJobSuperName: TcxGridDBColumn;
    tvJobLinkRole_Other: TcxGridDBColumn;
    tvJobLinkOtherName: TcxGridDBColumn;
    tvJobLinkRole_Owner: TcxGridDBColumn;
    tvJobLinkOwnerName: TcxGridDBColumn;
    tvJobLinkSales_Initial: TcxGridDBColumn;
    tvJobLinkJobNumPart: TcxGridDBColumn;
    bntCollapse: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    procedure FormShow(Sender: TObject);
    procedure tvJobLinkCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FJobID: integer;
    FContactID: integer;
    FContactName: String;
    procedure SetJobID(const Value: integer);
    procedure SetContactID(const Value: integer);
    procedure SetContactName(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property ContactID: integer read FContactID write SetContactID;
    property ContactName: String read FContactName write SetContactName;
  end;

var
  frmLinkedJobs: TfrmLinkedJobs;

implementation

{$R *.dfm}

uses udmContactMgr;

{ TfrmLinkedJobs }

procedure TfrmLinkedJobs.FormShow(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;
  pnlMain.Caption := 'Jobs Linked to - '+ FContactName;
  try
    qryJobs.Close;
    qryJobs.Parameters.ParamByName('JobID').Value := FJobID;
    qryJobs.Parameters.ParamByName('ContactID').Value := FContactID;
    qryJobs.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmLinkedJobs.SetContactID(const Value: integer);
begin
  FContactID := Value;
end;

procedure TfrmLinkedJobs.SetContactName(const Value: String);
begin
  FContactName := Value;
end;

procedure TfrmLinkedJobs.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmLinkedJobs.tvJobLinkCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
