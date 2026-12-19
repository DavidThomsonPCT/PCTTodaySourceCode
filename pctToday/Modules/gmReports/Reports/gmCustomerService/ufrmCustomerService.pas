unit ufrmCustomerService;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxRichEdit, cxHyperLinkEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, ToolWin, cxCalendar, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmCustomerService = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton4: TToolButton;
    ToolButton3: TToolButton;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    cxGrid1: TcxGrid;
    gvCustSvc: TcxGridDBTableView;
    gvCustSvcWoNum: TcxGridDBColumn;
    gvCustSvcJobNum: TcxGridDBColumn;
    gvCustSvcPart: TcxGridDBColumn;
    gvCustSvcwoClass: TcxGridDBColumn;
    gvCustSvcContractor: TcxGridDBColumn;
    gvCustSvcSales_Initial: TcxGridDBColumn;
    gvCustSvcJob_Name: TcxGridDBColumn;
    gvCustSvcStreet_Num: TcxGridDBColumn;
    gvCustSvcStreet_name: TcxGridDBColumn;
    gvCustSvcJob_Location: TcxGridDBColumn;
    gvCustSvcwoLotNum: TcxGridDBColumn;
    gvCustSvcsales_class: TcxGridDBColumn;
    gvCustSvcwoDescription: TcxGridDBColumn;
    gvCustSvcwoNextFollowupDate: TcxGridDBColumn;
    gvCustSvcwoPartsRecv: TcxGridDBColumn;
    gvCustSvcwoShopComplete: TcxGridDBColumn;
    gvCustSvcwoCreatedBy: TcxGridDBColumn;
    gvCustSvcwoApptTime: TcxGridDBColumn;
    gvCustSvcwoBy: TcxGridDBColumn;
    gvCustSvcwoLinkToPDF: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    gvCustSvcTurned_into_Paint_Dept: TcxGridDBColumn;
    gvCustSvcTurned_into_Stain_Dept: TcxGridDBColumn;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvCustSvcID: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvCustSvcCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvCustSvcEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvCustSvcwoLinkToPDFGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCustomerService: TfrmCustomerService;

implementation
uses udmCustomerService, uGridOperations;
{$R *.dfm}

procedure TfrmCustomerService.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
  WindowState := wsMaximized;
end;

//Purpose of this report is to pull all active work orders

procedure TfrmCustomerService.FormShow(Sender: TObject);
begin
  inherited;
  with dmCustomerService.qryCustomerService do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM WorkOrder_View WHERE (wocancel is null) and (Stage <> ''7 - Complete Workorders'') ORDER BY Jobnum');
    Open
  end;
   SaveGridToRegistry(TcxCustomGridTableView(cxGrid1Level1.GridView));
end;


procedure TfrmCustomerService.gvCustSvcCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomerService.gvCustSvcEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if AItem <> gvCustSvcwoLinkToPDF then
    AAllow := False;
end;

procedure TfrmCustomerService.gvCustSvcwoLinkToPDFGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

end.
