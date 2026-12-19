unit ufrmContractorProfileHistory;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTPrint, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPSContainerLnk, cxClasses, Data.DB,
  Data.Win.ADODB, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxGridCustomView, cxGrid,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, PCTResetGrid, PCTRefreshButton,
  cxCurrencyEdit, cxTextEdit, cxImageComboBox, cxContainer, cxDBEdit,
  Vcl.StdCtrls, cxCalendar, PCTExpandAll, PCTCollapseAll,
  System.StrUtils;

type
  TfrmContractorProfileHistory = class(TForm)
    pnlToolBar: TPanel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    qryContractorInfo: TADODataSet;
    dsContractorInfo: TDataSource;
    qryHistory: TADODataSet;
    dsHistory: TDataSource;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    Separator1: TToolButton;
    btnPrintGrid: TToolButton;
    btnPrintPreview: TToolButton;
    btnPageSetup: TToolButton;
    Separator2: TToolButton;
    Separator3: TToolButton;
    btnExport: TToolButton;
    ToolButton2: TToolButton;
    pnlContractorInfo: TJvCaptionPanel;
    pnlHistory: TJvCaptionPanel;
    tvHistory: TcxGridDBTableView;
    lvHistory: TcxGridLevel;
    grdHistory: TcxGrid;
    tvHistoryID: TcxGridDBColumn;
    tvHistoryContractorID: TcxGridDBColumn;
    tvHistoryPrimaryConstructionType: TcxGridDBColumn;
    tvHistorySubmitProposalTo: TcxGridDBColumn;
    tvHistoryYearsInBusiness: TcxGridDBColumn;
    tvHistoryUsesDesigner: TcxGridDBColumn;
    tvHistoryCompanyFit: TcxGridDBColumn;
    tvHistoryAreas: TcxGridDBColumn;
    tvHistoryProjectValues: TcxGridDBColumn;
    tvHistoryAvgCabCost: TcxGridDBColumn;
    tvHistoryProjectsPerYear: TcxGridDBColumn;
    tvHistoryPreviousCabinetSuppliers: TcxGridDBColumn;
    tvHistoryBuyingProfileComments: TcxGridDBColumn;
    tvHistoryUsesCabs: TcxGridDBColumn;
    tvHistoryUsesAppliances: TcxGridDBColumn;
    tvHistoryUsesCounters: TcxGridDBColumn;
    tvHistoryUsesFlooring: TcxGridDBColumn;
    tvHistoryUsesDesignServies: TcxGridDBColumn;
    tvHistoryUsesWindowCovers: TcxGridDBColumn;
    tvHistoryServiceComments: TcxGridDBColumn;
    tvHistorySpokeTo: TcxGridDBColumn;
    tvHistoryLoggedBy: TcxGridDBColumn;
    tvHistoryLoggedDate: TcxGridDBColumn;
    Label5: TLabel;
    edContractorName: TcxDBTextEdit;
    Label10: TLabel;
    edContactTitle: TcxDBTextEdit;
    Label8: TLabel;
    edAddress: TcxDBTextEdit;
    Label13: TLabel;
    edWebsite: TcxDBTextEdit;
    Label12: TLabel;
    edLicenseNum: TcxDBTextEdit;
    Label15: TLabel;
    edPhone: TcxDBTextEdit;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    cxStyleRepository1: TcxStyleRepository;
    styYellow: TcxStyle;
    procedure FormShow(Sender: TObject);
    procedure tvHistoryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvHistoryStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
  private
    FContractorID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write FContractorID;
  end;

var
  frmContractorProfileHistory: TfrmContractorProfileHistory;

implementation

{$R *.dfm}

uses udmLeads, uGridOperations;

procedure TfrmContractorProfileHistory.FormShow(Sender: TObject);
begin
  qryContractorInfo.Close;
  qryContractorInfo.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryContractorInfo.Open;

  qryHistory.Close;
  qryHistory.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryHistory.Open;

  SaveGridtoRegistry(tvHistory);
  ToolBar1.SetFocus;
end;

procedure TfrmContractorProfileHistory.tvHistoryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContractorProfileHistory.tvHistoryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmContractorProfileHistory.tvHistoryStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  PageCol: integer;
  Page, PriorPage, ColumnName: String;
  temp: Variant;
  i: Integer;
begin
  Page := '';
  PriorPage := '';

  for i := 0 to tvHistory.ColumnCount - 1 do
  begin
    ColumnName := tvHistory.Columns[i].DataBinding.FieldName;
    if ContainsText(ColumnName,'Logged') then exit;

    PageCol := tvHistory.DataController.GetItemByFieldName(ColumnName).Index;

    if (aRecord.RecordIndex > 0) then
    begin
      if (aItem.Index = PageCol) then
      begin
        temp := (Sender AS TcxGridDBTableView).DataController.Values[aRecord.RecordIndex, PageCol];
        if (not VarIsNull(temp)) then Page := temp;

        temp := (Sender AS TcxGridDBTableView).DataController.Values[aRecord.RecordIndex - 1, PageCol];
        if (not VarIsNull(temp)) then PriorPage := temp;

        if (Page <> PriorPage) then aStyle := styYellow;
      end;
    end;
  end;
end;

end.
