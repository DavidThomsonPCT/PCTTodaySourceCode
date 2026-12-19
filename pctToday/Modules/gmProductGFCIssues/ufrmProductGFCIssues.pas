unit ufrmProductGFCIssues;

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
  Vcl.AppEvnts, Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.StrUtils, cxCurrencyEdit;

type
  TfrmProductGFCIssues = class(TPCTSecureForm)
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
    grdGFCIssues: TcxGrid;
    tvGFCIssues: TcxGridDBTableView;
    lvGFCIssues: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvGFCIssuesJobID: TcxGridDBColumn;
    tvGFCIssuesProductGFCIssuesAnsw: TcxGridDBColumn;
    tvGFCIssuesJobNum: TcxGridDBColumn;
    tvGFCIssuesPart: TcxGridDBColumn;
    tvGFCIssuesContractor: TcxGridDBColumn;
    tvGFCIssuesJob_Name: TcxGridDBColumn;
    tvGFCIssuesJob_Location: TcxGridDBColumn;
    tvGFCIssuesSales_Initial: TcxGridDBColumn;
    tvGFCIssuesGreen_Folder_Completed: TcxGridDBColumn;
    tvGFCIssuesSales_Issues_Completed: TcxGridDBColumn;
    tvGFCIssuesImplement_Sales_Issues: TcxGridDBColumn;
    tvGFCIssuesSalesEngineeringReview: TcxGridDBColumn;
    tvGFCIssuesTotal_ProductGFCIssues: TcxGridDBColumn;
    tvGFCIssuesPending_ProductGFCIssues: TcxGridDBColumn;
    dsGFCIssues: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryGFCIssues: TFDQuery;
    tvGFCIssuesProductLine: TcxGridDBColumn;
    tvGFCIssuesProductLineID: TcxGridDBColumn;
    tvGFCIssuesProductID: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvGFCIssuesDblClick(Sender: TObject);
    procedure tvGFCIssuesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvGFCIssuesProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID : String;
  end;

var
  frmProductGFCIssues: TfrmProductGFCIssues;

implementation

uses udmProductGFCIssues, ufrmProductGFCIssuesDEF, ugasBinder;

{$R *.dfm}

procedure TfrmProductGFCIssues.FormCreate(Sender: TObject);
begin
  FormRev := '1.0d';
  inherited;
end;

procedure TfrmProductGFCIssues.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  Screen.Cursor := crSQLWait;
  qryGFCIssues.Close;
  qryGFCIssues.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductGFCIssues.tvGFCIssuesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductGFCIssues.tvGFCIssuesDblClick(Sender: TObject);
var
  iRecordID, iJobID, iProductID, iProductLineID : Integer;
  frmProductGFCIssuesDEF: TfrmProductGFCIssuesDEF;
begin
  inherited;
  if tvGFCIssues.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvGFCIssues.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrToIntDef(VarToStr(tvGFCIssues.DataController.GetValue(iRecordID, tvGFCIssuesJobID.Index)),0);
  iProductID := StrToIntDef(VarToStr(tvGFCIssues.DataController.GetValue(iRecordID, tvGFCIssuesProductID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(tvGFCIssues.DataController.GetValue(iRecordID, tvGFCIssuesProductLineID.Index)),0);
  frmProductGFCIssuesDEF := TfrmProductGFCIssuesDEF.Create(Self);
  try
    frmProductGFCIssuesDEF.JobID := iJobID;
    frmProductGFCIssuesDEF.ProductID := iProductID;
    frmProductGFCIssuesDEF.ProductLineID := iProductLineID;
    frmProductGFCIssuesDEF.UserID := gasBinder.UserID;
    frmProductGFCIssuesDEF.ShowModal;
  finally
    frmProductGFCIssuesDEF.Release;
    PCTRefreshButton1.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductGFCIssues.tvGFCIssuesProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
end;

end.
