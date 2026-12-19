unit ufrmSalesForecast;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, ToolWin, ComCtrls, ExtCtrls,
  Menus, JvMenus, JvComponentBase, JvSystemPopup, JvExControls, JvGradient,
  cxTextEdit, cxCurrencyEdit, cxCalendar, cxVariants, DateUtils,
  PCTPrintPreview, PCTPrint, PCTCollapseAll, PCTExpandAll, PCTResetGrid,
  PCTRefreshButton, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPScxCommon, cxMemo, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxExtDBEditorLnks, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmSalesForecast = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    gvSalesForecast: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTExpandAll1: TPCTExpandAll;
    PCTCollapseAll1: TPCTCollapseAll;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvSalesForecastID: TcxGridDBColumn;
    gvSalesForecastContractor: TcxGridDBColumn;
    gvSalesForecastStart_Date: TcxGridDBColumn;
    gvSalesForecastQuarter: TcxGridDBColumn;
    gvSalesForecastAmount: TcxGridDBColumn;
    gvSalesForecastComments: TcxGridDBColumn;
    gvSalesForecastlast_edit_date: TcxGridDBColumn;
    gvSalesForecastlast_edit_by: TcxGridDBColumn;
    gvSalesForecastSales_Person: TcxGridDBColumn;
    procedure gvSalesForecastDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure gvSalesForecastCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvSalesForecastCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure ToolButton4Click(Sender: TObject);
    procedure gvSalesForecastCustomDrawFooterCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSalesForecast: TfrmSalesForecast;

const
  cRangeByWeek    = 1;

implementation
uses udmLeads, ufrmLeads, cxGridExportLink;

{$R *.dfm}

procedure TfrmSalesForecast.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;

end;

procedure TfrmSalesForecast.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmLeads.qryForcast do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM  Leads_ForcastLog_View ORDER BY Start_Date');
    Open;
  end;

//  with gvSalesForecast.DataController.Filter do begin
//    Root.Clear;
//    Root.BoolOperatorKind := fboAND;
//    Root.AddItem(gvSalesForecastCustomer_Expected_Delivery, foGreaterEqual, Today, 'Today');
//    Active := True;
//    end;

end;

procedure TfrmSalesForecast.gvSalesForecastCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSalesForecast.gvSalesForecastCustomDrawFooterCell(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
var
  ASummaryIndex, AIndex, ADataGroupIndex: Integer;
  AValue: Variant;
begin
  inherited;
//  if AViewInfo.Container is TcxGridRowFooterViewInfo then
//  begin
//    AIndex := TcxGridRowFooterViewInfo(AViewInfo.Container).GridRecord.Index;
//    ADataGroupIndex := Sender.DataController.Groups.DataGroupIndexByRowIndex[AIndex];
//  end;
//  begin
//  ASummaryIndex := TcxGridFooterCellViewInfo(AViewInfo).SummaryItem.Index;
//  if AViewInfo.Container is TcxGridRowFooterViewInfo then
//    AValue := Sender.DataController.Summary.GroupSummaryValues[ADataGroupIndex, ASummaryIndex]
//  else
//    AValue := Sender.DataController.Summary.FooterSummaryValues[ASummaryIndex];
//  ACanvas.Brush.Color := AViewInfo.Params.Color;
//  ACanvas.FillRect(AViewInfo.Bounds);
//  AViewInfo.LookAndFeelPainter.DrawFooterCellBorder(ACanvas, AViewInfo.Bounds);
//  ACanvas.Font.Assign(AViewInfo.Params.Font);
//  ACanvas.Font.Color := AViewInfo.Params.TextColor;
//  if ((AValue > 350000) AND (AValue < 2000000)) then
//    ACanvas.Font.Color := clRed;
//  ACanvas.Brush.Style := bsClear;
//  ACanvas.DrawTexT(AViewInfo.TextForPainting, AViewInfo.TextAreaBounds, DT_LEFT, True);
//  ADone := True;
//  end;
end;

procedure TfrmSalesForecast.gvSalesForecastCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word; 
begin
  inherited;
  for I := 0 to TcxGridDBTableView(cxGrid1Level1.GridView).ItemCount - 1 do begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
  end;
end;

procedure TfrmSalesForecast.gvSalesForecastDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);      
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    // default compare
    else if VarType(V1) = varNull then begin
      if VarType(V2) = varNull then
        Compare := 0
      else
        Compare := 1
      end else
      if VarType(V2) = varNull then
        Compare := -1
      else
        Compare := VarCompare(V1, V2);
end;

procedure TfrmSalesForecast.ToolButton4Click(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
    end;
end;

end.
