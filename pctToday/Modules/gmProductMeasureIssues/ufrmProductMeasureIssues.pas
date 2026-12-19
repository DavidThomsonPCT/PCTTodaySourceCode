unit ufrmProductMeasureIssues;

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
  TfrmProductMeasureIssues = class(TPCTSecureForm)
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
    grdMeasureIssues: TcxGrid;
    tvMeasureIssues: TcxGridDBTableView;
    lvMeasureIssues: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvMeasureIssuesJobID: TcxGridDBColumn;
    tvMeasureIssuesProductMeasureIssuesAnsw: TcxGridDBColumn;
    tvMeasureIssuesJobNum: TcxGridDBColumn;
    tvMeasureIssuesPart: TcxGridDBColumn;
    tvMeasureIssuesContractor: TcxGridDBColumn;
    tvMeasureIssuesJob_Name: TcxGridDBColumn;
    tvMeasureIssuesJob_Location: TcxGridDBColumn;
    tvMeasureIssuesSales_Initial: TcxGridDBColumn;
    tvMeasureIssuesGreen_Folder_Completed: TcxGridDBColumn;
    tvMeasureIssuesSales_Issues_Completed: TcxGridDBColumn;
    tvMeasureIssuesImplement_Sales_Issues: TcxGridDBColumn;
    tvMeasureIssuesSalesEngineeringReview: TcxGridDBColumn;
    tvMeasureIssuesTotal_ProductMeasureIssues: TcxGridDBColumn;
    tvMeasureIssuesPending_ProductMeasureIssues: TcxGridDBColumn;
    dsMeasureIssues: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryMeasureIssues: TFDQuery;
    tvMeasureIssuesProductLine: TcxGridDBColumn;
    tvMeasureIssuesProductLineID: TcxGridDBColumn;
    tvMeasureIssuesProductID: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvMeasureIssuesDblClick(Sender: TObject);
    procedure tvMeasureIssuesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvMeasureIssuesProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID : String;
  end;

var
  frmProductMeasureIssues: TfrmProductMeasureIssues;

implementation

uses udmProductMeasureIssues, ufrmProductMeasureIssuesDEF, ugasBinder;

{$R *.dfm}

procedure TfrmProductMeasureIssues.FormCreate(Sender: TObject);
begin
  FormRev := '1.0d';
  inherited;
end;

procedure TfrmProductMeasureIssues.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  Screen.Cursor := crSQLWait;
  qryMeasureIssues.Close;
  qryMeasureIssues.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductMeasureIssues.tvMeasureIssuesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductMeasureIssues.tvMeasureIssuesDblClick(Sender: TObject);
var
  iRecordID, iJobID, iProductID, iProductLineID : Integer;
  frmProductMeasureIssuesDEF: TfrmProductMeasureIssuesDEF;
begin
  inherited;
  if tvMeasureIssues.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvMeasureIssues.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrToIntDef(VarToStr(tvMeasureIssues.DataController.GetValue(iRecordID, tvMeasureIssuesJobID.Index)),0);
  iProductID := StrToIntDef(VarToStr(tvMeasureIssues.DataController.GetValue(iRecordID, tvMeasureIssuesProductID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(tvMeasureIssues.DataController.GetValue(iRecordID, tvMeasureIssuesProductLineID.Index)),0);
  frmProductMeasureIssuesDEF := TfrmProductMeasureIssuesDEF.Create(Self);
  try
    frmProductMeasureIssuesDEF.JobID := iJobID;
    frmProductMeasureIssuesDEF.ProductID := iProductID;
    frmProductMeasureIssuesDEF.ProductLineID := iProductLineID;
    frmProductMeasureIssuesDEF.UserID := gasBinder.UserID;
    frmProductMeasureIssuesDEF.ShowModal;
  finally
    frmProductMeasureIssuesDEF.Release;
    PCTRefreshButton1.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductMeasureIssues.tvMeasureIssuesProductLineStylesGetContentStyle(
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
