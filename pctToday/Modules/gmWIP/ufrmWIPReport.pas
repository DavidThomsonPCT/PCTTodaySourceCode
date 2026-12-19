unit ufrmWIPReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, uPCTSecureForm, PCTPrint, PCTResetGrid, PCTRefreshButton,
  ComCtrls, ToolWin, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit,
  cxCurrencyEdit, cxCalendar, ImgList, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPScxCommon, cxPC, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  System.ImageList;

type
  TfrmWIPReport = class(TPCTSecureForm)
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
    popChangeSortingFormat: TPopupMenu;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    imgLstSortGlyphs: TImageList;
    cxGrid1: TcxGrid;
    gvWIPReportTotalWIP: TcxGridDBTableView;
    gvWIPReportTotalWIPID: TcxGridDBColumn;
    gvWIPReportTotalWIPJobNum: TcxGridDBColumn;
    gvWIPReportTotalWIPPart: TcxGridDBColumn;
    gvWIPReportTotalWIPPercentDate: TcxGridDBColumn;
    gvWIPReportTotalWIPCurrentPercent: TcxGridDBColumn;
    gvWIPReportTotalWIPCurrentAmount: TcxGridDBColumn;
    gvWIPReportTotalWIPAddedPercent: TcxGridDBColumn;
    gvWIPReportTotalWIPAddedAmount: TcxGridDBColumn;
    gvWIPReportTotalWIPLoggedInDate: TcxGridDBColumn;
    gvWIPReportTotalWIPLoggedInBy: TcxGridDBColumn;
    Level1: TcxGridLevel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvWIPReportTotalWIPFinalized_Sales: TcxGridDBColumn;
    gvWIPReportTotalWIPFinalized_Sales_Amount: TcxGridDBColumn;
    gvWIPReportTotalWIPShipped: TcxGridDBColumn;
    cxTabControl1: TcxTabControl;
    gvWIPReportMfgRev: TcxGridDBTableView;
    gvWIPReportMfgRevID: TcxGridDBColumn;
    gvWIPReportMfgRevJobnum: TcxGridDBColumn;
    gvWIPReportMfgRevPart: TcxGridDBColumn;
    gvWIPReportMfgRevLoggedInDate: TcxGridDBColumn;
    gvWIPReportMfgRevLoggedInBy: TcxGridDBColumn;
    gvWIPReportMfgRevPercentDate: TcxGridDBColumn;
    gvWIPReportMfgRevCurrentPercent: TcxGridDBColumn;
    gvWIPReportMfgRevCurrentAmount: TcxGridDBColumn;
    gvWIPReportMfgRevAddedPercent: TcxGridDBColumn;
    gvWIPReportMfgRevAddedAmount: TcxGridDBColumn;
    gvWIPReportMfgRevFinalized_Sales: TcxGridDBColumn;
    gvWIPReportMfgRevFinalized_Sales_Amount: TcxGridDBColumn;
    gvWIPReportMfgRevShipped: TcxGridDBColumn;
    gvWIPReportTotalWIPContractor: TcxGridDBColumn;
    gvWIPReportTotalWIPJob_Name: TcxGridDBColumn;
    gvWIPReportMfgRevContractor: TcxGridDBColumn;
    gvWIPReportMfgRevJob_Name: TcxGridDBColumn;
    gvWIPReportTotalWIPLF_Size_Final: TcxGridDBColumn;
    gvWIPReportMfgRevLF_Size_Final: TcxGridDBColumn;
    gvWIPReportTotalWIPCurrentLF: TcxGridDBColumn;
    gvWIPReportTotalWIPAddedLF: TcxGridDBColumn;
    gvWIPReportMfgRevCurrentLF: TcxGridDBColumn;
    gvWIPReportMfgRevAddedLF: TcxGridDBColumn;
    gvWIPReportTotalWIPWIP_LF: TcxGridDBColumn;
    gvWIPReportMfgRevWIP_LF: TcxGridDBColumn;
    btnExport: TToolButton;
    ToolButton6: TToolButton;
    SaveDialog1: TSaveDialog;
    gvWIPReportMfgRevMfg_Start: TcxGridDBColumn;
    gvWIPReportTotalWIPMfg_Start: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure gvWIPReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
   procedure gvWIPReportTotalWIPCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
   procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure gvWIPReportTotalWIPCurrentPercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvWIPReportTotalWIPCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure gvWIPReportMfgRevDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure btnExportClick(Sender: TObject);
  private
    { Private declarations }
    HitColumn: Integer;
  public
    { Public declarations }
  end;

var
  frmWIPReport: TfrmWIPReport;

implementation
uses udmWIP, ufrmWIPDataEntry, ufrmWIP, uGridOperations, uVersioning, uGridComparisons, cxGridExportLink;

{$R *.dfm}


procedure TfrmWIPReport.gvWIPReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  iCompare: Integer;
begin
  inherited;
  if gvWIPReportTotalWIP.Columns[AItemIndex].Tag = 1 then
    CompareGridDatesByWeek(gvWIPReportTotalWIP, ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare)
  else if gvWIPReportTotalWIP.Columns[AItemIndex].Tag = 2 then
    CompareGridDatesByMonth(gvWIPReportTotalWIP, ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare)
  else if gvWIPReportTotalWIP.Columns[AItemIndex].Tag = 3 then
    CompareGridDatesByYear(gvWIPReportTotalWIP, ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare)
  else
    CompareGridNullToBottom(gvWIPReportTotalWIP, ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare);
    Compare:= iCompare;
end;

procedure TfrmWIPReport.gvWIPReportMfgRevDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  iCompare: Integer;
begin
  inherited;
  if gvWIPReportMfgRev.Columns[AItemIndex].Tag = 1 then
    CompareGridDatesByWeek(gvWIPReportMfgRev, ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare)
  else if gvWIPReportMfgRev.Columns[AItemIndex].Tag = 2 then
    CompareGridDatesByMonth(gvWIPReportMfgRev, ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare)
  else if gvWIPReportMfgRev.Columns[AItemIndex].Tag = 3 then
    CompareGridDatesByYear(gvWIPReportMfgRev, ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare)
  else
    CompareGridNullToBottom(gvWIPReportMfgRev, ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare);
    Compare:= iCompare;
end;

procedure TfrmWIPReport.gvWIPReportTotalWIPCurrentPercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
     if (AText <> NULL) OR (AText <> '') then begin
     AText := FloatToStr(StrToFloatDef(AText,0) * 100);
     AText := AText + '%';
  end;
end;

procedure TfrmWIPReport.gvWIPReportTotalWIPCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then
  ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWIPReport.gvWIPReportTotalWIPCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
begin
  CustomCompareCustomDrawGroupCell(Sender, ACanvas, AViewInfo, ADone);
end;


procedure TfrmWIPReport.FormShow(Sender: TObject);
begin

  with dmWIP.qryWIP do begin
    Close;
    sql.Clear;
    sql.add('SELECT ID, JobNum, Part, Contractor, Job_Name, LoggedInDate, LoggedInBy, PercentDate, CurrentPercent, ');
    sql.add('CurrentAmount, AddedPercent, AddedAmount, AddedLF, CurrentLF, WIP_LF, Finalized_Sales_Amount, LF_Size_Final, Finalized_Sales, Mfg_Start, Shipped ');
    sql.add('FROM WIPView ');
    Open;
  end;
  cxTabControl1Change(self);
  SaveGridToRegistry(gvWIPReportTotalWIP);
  SaveGridToRegistry(gvWIPReportMfgRev);
end;


procedure TfrmWIPReport.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(Level1.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 1;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;

  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
//  imgLstSortGlyphs.GetBitmap(CurrentView.Items[HitColumn].Tag,CurrentView.Columns[HitColumn].HeaderGlyph);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
//  CurrentView.DataController.DataSet.Refresh;
  FreeAndNil(Abmp);
end;

procedure TfrmWIPReport.GroupThisColumnByMonth1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(Level1.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 2;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;

  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
//  imgLstSortGlyphs.GetBitmap(CurrentView.Items[HitColumn].Tag,CurrentView.Columns[HitColumn].HeaderGlyph);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
//  CurrentView.DataController.DataSet.Refresh;
  FreeAndNil(Abmp);
end;

procedure TfrmWIPReport.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(Level1.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 3;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
//  imgLstSortGlyphs.GetBitmap(CurrentView.Items[HitColumn].Tag,CurrentView.Columns[HitColumn].HeaderGlyph);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
//  CurrentView.DataController.DataSet.Refresh;
  FreeAndNil(Abmp);
end;


procedure TfrmWIPReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmWIPReport.cxTabControl1Change(Sender: TObject);
begin
  inherited;
  with cxTabControl1 do begin
    //Total Work In Process View
    if TabIndex = 0 then begin
      Level1.GridView := gvWIPReportTotalWIP;
      gvWIPReportTotalWIP.DataController.Filter.Clear;
      gvWIPReportTotalWIP.DataController.Filter.AddItem(nil,gvWIPReportTotalWIPCurrentPercent,foLess,1,'100%');
      gvWIPReportTotalWIP.DataController.Filter.Active := True;
    end;
    //Manufacturing Revenue View
    if TabIndex = 1 then begin
      Level1.GridView := gvWIPReportMfgRev;
      gvWIPReportTotalWIP.DataController.Filter.Clear;
    end;
  end;

end;

procedure TfrmWIPReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0h';
  inherited;
end;

procedure TfrmWIPReport.FormMouseDown(
  Sender: TObject; Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;

begin
  inherited;
  if (Button = mbRight) And (ssCtrl in Shift) then begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        popChangeSortingFormat.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;

end;
end.
