unit ufrmPOSummary;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTExpandAll, PCTCollapseAll, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Data.Win.ADODB, dxPSCore,
  dxPScxCommon, cxCurrencyEdit, cxTextEdit, cxCalendar, System.StrUtils,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxContainer, cxDBEdit, cxLabel,
  dxPScxDBEditorLnks, dxPSTextLnk, cxImageComboBox, cxHyperLinkEdit,
  System.ImageList, Vcl.ImgList, cxImageList, Vcl.Menus, System.DateUtils,
  cxDateUtils, cxVariants, System.Types;

type
  TfrmPOSummary = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPrintSetup: TPCTPageSetup;
    ToolButton5: TToolButton;
    tvPOSummary: TcxGridDBTableView;
    lvPOSummary: TcxGridLevel;
    grdPOSummary: TcxGrid;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    qryPOSummary: TADODataSet;
    dsPOSummary: TDataSource;

    tvPOSummaryPONum: TcxGridDBColumn;
    tvPOSummaryDate_Issued: TcxGridDBColumn;
    tvPOSummaryIssued_By: TcxGridDBColumn;
    tvPOSummaryJobID: TcxGridDBColumn;
    tvPOSummaryDepartment: TcxGridDBColumn;
    tvPOSummaryVendor: TcxGridDBColumn;
    tvPOSummaryDescription: TcxGridDBColumn;
    tvPOSummaryJobNum: TcxGridDBColumn;
    tvPOSummaryShippedDate: TcxGridDBColumn;
    tvPOSummaryProductLine: TcxGridDBColumn;
    tvPOSummaryAmount: TcxGridDBColumn;
    tvPOSummaryJob_Name: TcxGridDBColumn;
    tvPOSummaryJob_Location: TcxGridDBColumn;
    tvPOSummaryPCTJobRep: TcxGridDBColumn;
    tvPOSummaryPDSJobRep: TcxGridDBColumn;
    tvPOSummaryContractor: TcxGridDBColumn;
    tvPOSummaryJobFolderLink: TcxGridDBColumn;
    tvPOSummaryActionNeeded: TcxGridDBColumn;
    tvPOSummaryInstallPO: TcxGridDBColumn;
    tvPOSummaryPOCategory: TcxGridDBColumn;
    tvPOSummaryPOStage: TcxGridDBColumn;
    tvPOSummaryCancelledDate: TcxGridDBColumn;
    tvPOSummaryCancelledBy: TcxGridDBColumn;
    tvPOSummaryCancelledReason: TcxGridDBColumn;
    tvPOSummaryPart: TcxGridDBColumn;
    tvPOSummaryProductLineID: TcxGridDBColumn;
    tvPOSummarySentToVendorDate: TcxGridDBColumn;
    tvPOSummarySentToVendorBy: TcxGridDBColumn;
    tvPOSummaryAckByVendorDate: TcxGridDBColumn;
    tvPOSummaryAckByVendorBy: TcxGridDBColumn;
    tvPOSummaryCompleteDate: TcxGridDBColumn;
    tvPOSummaryCompleteBy: TcxGridDBColumn;
    tvPOSummaryMaterialReceivedDate: TcxGridDBColumn;
    tvPOSummaryMaterialReceivedBy: TcxGridDBColumn;
    tvPOSummaryMaterialDeliveredDate: TcxGridDBColumn;
    tvPOSummaryMaterialDeliveredBy: TcxGridDBColumn;
    tvPOSummaryInvoiceReceivedDate: TcxGridDBColumn;
    tvPOSummaryInvoiceReceivedBy: TcxGridDBColumn;
    tvPOSummaryPaidDate: TcxGridDBColumn;
    tvPOSummaryPaidBy: TcxGridDBColumn;
    tvPOSummaryVendorID: TcxGridDBColumn;
    tvPOSummaryProductLineVendor: TcxGridDBColumn;
    tvPOSummaryNextFollowUp: TcxGridDBColumn;
    tvPOSummaryNextFollowUpComments: TcxGridDBColumn;
    tvPOSummaryProductStage: TcxGridDBColumn;
    tvPOSummaryProductStageDate: TcxGridDBColumn;
    tvPOSummaryAccruedDate: TcxGridDBColumn;
    tvPOSummarySplitNumber: TcxGridDBColumn;
    tvPOSummarySplitCount: TcxGridDBColumn;
    tvPOSummaryPONumMain: TcxGridDBColumn;
    tvPOSummaryInstallCompleted: TcxGridDBColumn;
    tvPOSummaryPOStageDate: TcxGridDBColumn;
    tvPOSummaryMaterialDeliveryDate: TcxGridDBColumn;
    tvPOSummaryDaysInStage: TcxGridDBColumn;
    tvPOSummaryPOClass: TcxGridDBColumn;
    tvPOSummaryWOID: TcxGridDBColumn;
    tvPOSummaryLatePOReason: TcxGridDBColumn;
    tvPOSummaryLatePOBy: TcxGridDBColumn;
    tvPOSummaryLatePODate: TcxGridDBColumn;
    tvPOSummaryJobInHouseLabor: TcxGridDBColumn;
    tvPOSummaryPOInhouseVendor: TcxGridDBColumn;
    tvPOSummaryWorkOrderType: TcxGridDBColumn;
    tvPOSummaryCostDate: TcxGridDBColumn;
    tvPOSummaryJobPOOrderComplete: TcxGridDBColumn;
    pnlVendorInfo: TJvCaptionPanel;
    qryVendorInfo: TADODataSet;
    dsVendorInfo: TDataSource;
    cxLabel1: TcxLabel;
    edtCompanyName: TcxDBTextEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    tvPOSummaryActive: TcxGridDBColumn;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    procedure tvPOSummaryProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure FormShow(Sender: TObject);
    procedure tvPOSummaryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPOSummaryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPOSummaryDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvPOSummaryCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvPOSummaryMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
  private
    HitColumn: Integer;
    FVendorID: integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    { Private declarations }
  public
    { Public declarations }
    property VendorID: integer read FVendorID write FVendorID;
  end;

var
  frmPOSummary: TfrmPOSummary;

implementation

{$R *.dfm}

uses udmVendor, ugasBinder, uGridOperations;

const
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

function TfrmPOSummary.EndDateOfQuarter(ADate: TDateTime;
  AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmPOSummary.FormShow(Sender: TObject);
begin
  qryVendorInfo.Close;
  qryVendorInfo.Parameters.ParamByName('VendorID').Value := FVendorID;
  qryVendorInfo.Open;

  qryPOSummary.Close;
  qryPOSummary.Parameters.ParamByName('VendorID').Value := FVendorID;
  qryPOSummary.Open;

  tvPOSummary.DataController.Filter.BeginUpdate;
  try
    tvPOSummary.DataController.Filter.Root.Clear;
    tvPOSummary.DataController.Filter.Root.AddItem(tvPOSummaryActive, foEqual, 'Active', 'Active');
    tvPOSummary.DataController.Filter.Root.AddItem(tvPOSummaryCancelledDate, foEqual, NULL, 'Not Cancelled');
  finally
    tvPOSummary.DataController.Filter.Active := True;
    tvPOSummary.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvPOSummary);
end;

function TfrmPOSummary.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := 0;
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else if (i >= 4) and (i <= 6) then
    iQtr := 2
  else if (i >= 7) and (i <= 9) then
    iQtr := 3
  else if (i >= 10) and (i <= 12) then
    iQtr := 4;

   sQtr := IntToStr(iQtr);
   i := dxGetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;

procedure TfrmPOSummary.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPOSummary.ActiveView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmPOSummary.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPOSummary.ActiveView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmPOSummary.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPOSummary.ActiveView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmPOSummary.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPOSummary.ActiveView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmPOSummary.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPOSummary.ActiveView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

function TfrmPOSummary.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := 0;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
end;

procedure TfrmPOSummary.tvPOSummaryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPOSummary.tvPOSummaryCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvPOSummary.GridView).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(lvPOSummary.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(lvPOSummary.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(lvPOSummary.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(lvPOSummary.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmPOSummary.tvPOSummaryDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(lvPOSummary.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvPOSummary.GridView).Items[AItemIndex].Tag = cGroupByWeek)and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvPOSummary.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(lvPOSummary.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvPOSummary.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvPOSummary.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvPOSummary.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvPOSummary.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvPOSummary.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    T := EndDateOfQuarter(V1, True);
    V := EndDateOfQuarter(V2, True);
    if T = V then
      Compare := 0
    else
    if T < V then
      Compare := -1
    else
    if T > V then
      Compare := 1;
  end
  //group by year
  else if (TcxGridDBTableView(lvPOSummary.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvPOSummary.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvPOSummary.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end

  // default compare
  else if VarType(V1) = varNull then begin
    if VarType(V2) = varNull then
      Compare := 0
    else
      Compare := 1
  end
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmPOSummary.tvPOSummaryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmPOSummary.tvPOSummaryMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight)  then
  begin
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
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end
    end;
  end;
end;

procedure TfrmPOSummary.tvPOSummaryProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := dmVendor.styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

end.
