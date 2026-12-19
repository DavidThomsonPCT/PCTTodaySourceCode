unit ufrmJobPurchaseOrders;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxClasses, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls,
  Vcl.ToolWin, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Data.Win.ADODB, cxTextEdit,
  cxCurrencyEdit, cxCalendar, cxContainer, Vcl.StdCtrls, cxDBEdit, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxHyperLinkEdit, Vcl.Menus, ShellAPI, System.StrUtils,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxExtDBEditorLnks;

type
  TfrmJobPurchaseOrders = class(TForm)
    pnlToolBar: TPanel;
    tvPO: TcxGridDBTableView;
    lvPO: TcxGridLevel;
    grdPO: TcxGrid;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetFrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    qryJobPOs: TADODataSet;
    dsCounterTopPOs: TDataSource;
    tvPOJobID: TcxGridDBColumn;
    tvPOPO_Num: TcxGridDBColumn;
    tvPOAmount: TcxGridDBColumn;
    tvPOOrder_Reference: TcxGridDBColumn;
    tvPOCost_Date: TcxGridDBColumn;
    tvPODate_Issued: TcxGridDBColumn;
    tvPOIssued_By: TcxGridDBColumn;
    tvPOVendor: TcxGridDBColumn;
    tvPODescription: TcxGridDBColumn;
    tvPOJobNumPart: TcxGridDBColumn;
    pnlJobInfo: TJvCaptionPanel;
    edtJobNum: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtSalesInitials: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnAddPO: TButton;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    tvPOInstallPO: TcxGridDBColumn;
    tvPOCancelledBy: TcxGridDBColumn;
    tvPOCancelledDate: TcxGridDBColumn;
    tvPOCancelledReason: TcxGridDBColumn;
    tvPOItemCount: TcxGridDBColumn;
    btnJobFolderLink: TButton;
    tvPOProductLine: TcxGridDBColumn;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styTile: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    procedure tvPOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvPOCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnAddPOClick(Sender: TObject);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure tvPOProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FCounterTopID: integer;
    FUserID: String;
    FNewPO: boolean;
    FJobID: Integer;
    FEditPO: boolean;
    FPONum: integer;
    procedure GetJobInfo(const aJobID: integer);
    procedure SetApplinaceID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetNewPO(const Value: boolean);
    procedure SetJobID(const Value: Integer);
    procedure SetEditPO(const Value: boolean);
    procedure SetPONum(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property CounterTopID: integer read FCounterTopID write SetApplinaceID;
    property JobID: Integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
    property NewPO: boolean read FNewPO write SetNewPO;
    property EditPO: boolean read FEditPO write SetEditPO;
    property PONum: integer read FPONum write SetPONum;
  end;

var
  frmJobPurchaseOrders: TfrmJobPurchaseOrders;

implementation

{$R *.dfm}

uses udmLeads, uGridOperations;

procedure TfrmJobPurchaseOrders.btnAddPOClick(Sender: TObject);
begin
  FNewPO := True;
  Close;
end;

procedure TfrmJobPurchaseOrders.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmJobPurchaseOrders.FormShow(Sender: TObject);
begin
  FNewPO := False;
  FEditPO := False;
  GetJobInfo(FJobID);

  qryJobPOs.Close;
  qryJobPOs.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobPOs.Open;

  tvPO.DataController.Filter.BeginUpdate;
  try
    tvPO.DataController.Filter.Root.Clear;
    tvPO.DataController.Filter.Root.AddItem
          (tvPOCancelledDate, foEqual,NULL ,'Not Cancelled');
  finally
    tvPO.DataController.Filter.Active := True;
    tvPO.DataController.Filter.EndUpdate;
  end;
  SaveGridToRegistry(tvPO);
end;

procedure TfrmJobPurchaseOrders.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
end;

procedure TfrmJobPurchaseOrders.SetApplinaceID(const Value: integer);
begin
  FCounterTopID := Value;
end;

procedure TfrmJobPurchaseOrders.SetEditPO(const Value: boolean);
begin
  FEditPO := Value;
end;

procedure TfrmJobPurchaseOrders.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;

procedure TfrmJobPurchaseOrders.SetNewPO(const Value: boolean);
begin
  FNewPO := Value;
end;

procedure TfrmJobPurchaseOrders.SetPONum(const Value: integer);
begin
  FPONum := Value;
end;

procedure TfrmJobPurchaseOrders.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmJobPurchaseOrders.tvPOCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmJobPurchaseOrders.tvPOEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmJobPurchaseOrders.tvPOProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := (ARecord.Values[Aitem.Index]);
  if (ContainsText(ProductLine, 'Design Service')) then aStyle := styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then aStyle := styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then aStyle := styWindow;
end;

end.
