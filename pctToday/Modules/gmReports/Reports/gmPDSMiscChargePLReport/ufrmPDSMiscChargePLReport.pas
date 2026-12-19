unit ufrmPDSMiscChargePLReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxSkinscxPCPainter, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar, cxCalc, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxPC, dxPSCore, dxPScxCommon,
   cxGridCustomPopupMenu, cxGridPopupMenu, cxContainer, cxLabel,
  ToolWin, cxGridExportLink, DateUtils, cxDateUtils, PCTExpandAll,
  PCTCollapseAll, cxVariants, PCTPageSetup, PCTPrintPreview, PCTPrint,
  JvCreateProcess, cxDBLookupComboBox, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, System.Types,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, cxImageComboBox, cxHyperLinkEdit, System.ImageList,
  Vcl.ImgList, cxImageList, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, Data.Win.ADODB, cxMemo;

type
  TfrmPDSMiscChargePLReport = class(TPCTSecureForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdPDSPL: TcxGrid;
    tvPDSPL: TcxGridDBTableView;
    lvPDSPL: TcxGridLevel;
    popWindowShipped: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    tvPDSPLJobNum: TcxGridDBColumn;
    tvPDSPLPart: TcxGridDBColumn;
    tvPDSPLContractor: TcxGridDBColumn;
    tvPDSPLJob_Name: TcxGridDBColumn;
    tvPDSPLJob_Location: TcxGridDBColumn;
    tvPDSPLPCTJobRep: TcxGridDBColumn;
    tvPDSPLFinalizedAmount: TcxGridDBColumn;
    tvPDSPLMargin: TcxGridDBColumn;
    tvPDSPLProductAmount: TcxGridDBColumn;
    tvPDSPLInstallAmount: TcxGridDBColumn;
    tvPDSPLTotalCost: TcxGridDBColumn;
    tvPDSPLProductPOCost: TcxGridDBColumn;
    tvPDSPLInstallPOCost: TcxGridDBColumn;
    tvPDSPLProductPOCount: TcxGridDBColumn;
    tvPDSPLInstallPOCount: TcxGridDBColumn;
    tvPDSPLGrossProfit: TcxGridDBColumn;
    tvPDSPLJobFolderLink: TcxGridDBColumn;
    tvPDSPLAccruedDate: TcxGridDBColumn;
    tvPDSPLJobID: TcxGridDBColumn;
    tvPDSPLProductID: TcxGridDBColumn;
    tvPDSPLSSJobDescription: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnResetFilters: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    ToolButton3: TToolButton;
    lblDateRange: TcxLabel;
    ToolButton7: TToolButton;
    tvPDSPLSSSalesRep: TcxGridDBColumn;
    Panel1: TPanel;
    tvPDSPLFreightAmout: TcxGridDBColumn;
    tvPDSPLSalesTaxAmount: TcxGridDBColumn;
    tvPDSPLSalesTaxCost: TcxGridDBColumn;
    qryPDSPL: TADODataSet;
    dsPDSPL: TDataSource;
    tvPDSPLProductLine: TcxGridDBColumn;
    tvPDSPLProductLineID: TcxGridDBColumn;
    tvPDSPLKeyField: TcxGridDBColumn;
    tvPDSPLProductLineOrder: TcxGridDBColumn;
    tvPDSPLDiscountAmount: TcxGridDBColumn;
    tvPDSPLPOInstallIn: TcxGridDBColumn;
    tvPDSPLPOInstallCostIn: TcxGridDBColumn;
    tvPDSPLWOID: TcxGridDBColumn;
    tvPDSPLWOCompleteDate: TcxGridDBColumn;
    tvPDSPLMiscChargeTotal: TcxGridDBColumn;
    tvPDSPLOnSiteLaborCost: TcxGridDBColumn;
    tvPDSPLOnSiteMaterialCost: TcxGridDBColumn;
    tvPDSPLDeliveryCost: TcxGridDBColumn;
    tvPDSPLAdminCost: TcxGridDBColumn;
    tvPDSPLOffSiteLaborCost: TcxGridDBColumn;
    tvPDSPLOffSiteMaterial: TcxGridDBColumn;
    tvPDSPLMarginComments: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvPDSPLCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPDSPLCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvPDSPLEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPDSPLMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure PCTPrintPreview1Click(Sender: TObject);
    procedure tvPDSPLCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvPDSPLDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvPDSPLDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvPDSPLProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPDSPLMarginStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
    HitColumn: Integer;
    sSQL: String;
    LOCAL_APP_FOLDER:   String;
    SHARED_APP_FOLDER:  String;
    SHARED_ROOT_FOLDER: String;
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
  end;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmPDSMiscChargePLReport: TfrmPDSMiscChargePLReport;

implementation

uses
  udmPDSMiscChargePLReport, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout,
  uAssocExec, pctUserClass, uGasBinder, ufrmProgress, udmGasBinder,
  ufrmPODetail, ufrmPDSMarginComments;

{$R *.dfm}

// implement a date range
procedure TfrmPDSMiscChargePLReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    frmDateRange.Top:= btnDateRange.Top + 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);
    end;
  finally
    FreeAndNil(frmDateRange);
  end;
end;

procedure TfrmPDSMiscChargePLReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdPDSPL, False, True, True, 'xls');
  end;
end;

procedure TfrmPDSMiscChargePLReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmPDSMiscChargePLReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvPDSPL.GridView));
  btnRefresh.Click;
end;

procedure TfrmPDSMiscChargePLReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0o';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;

  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmPDSMiscChargePLReport.FormShow(Sender: TObject);
begin
  inherited;

  SaveGridToRegistry(tvPDSPL);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  sSQL := qryPDSPL.CommandText;

  cxTabControl1Change(self);
end;

procedure TfrmPDSMiscChargePLReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  sWhere : String;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  Self.ShowStatusMsg('Loading finalized view...');
  dxComponentPrinter1Link1.ReportTitle.Text := 'Products P&L';
  lvPDSPL.GridView:= tvPDSPL;

  btnDateRange.Enabled := True;

  tvPDSPLAccruedDate.GroupIndex := 0;

  tvPDSPLAccruedDate.Tag := 0;
  if cxTabControl1.TabIndex = 0 then tvPDSPLAccruedDate.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 1 then tvPDSPLAccruedDate.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 2 then tvPDSPLAccruedDate.Tag := cGroupByYear;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  qryPDSPL.Close;

  sWhere := '';

  sWhere := ' WHERE ((AccruedDate >= ''' + DateToStr(YearBeginning) + ''') ';
  sWhere := sWhere + ' AND (AccruedDate <= ''' + DateToStr(YearEnding) + ''')) OR AccruedDate IS NULL ';
  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  qryPDSPL.CommandText := sSql+sWhere;
  qryPDSPL.Open;

  PCTCollapseAll1.Click;
  Screen.Cursor:= crDefault;
  Self.ShowStatusMsg(' ');
end;

// return the quarter a date is in
function TfrmPDSMiscChargePLReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := 0;
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then iQtr := 1
  else
  if (i >= 4) and (i <= 6) then iQtr := 2
  else
  if (i >= 7) and (i <= 9) then iQtr := 3
  else
  if (i >= 10) and (i <= 12) then iQtr := 4;

  sQtr := IntToStr(iQtr);
  i := dxGetDateElement(ADate, deYear);
  sYr := IntToStr(i);
  Result := sQtr + ': ' +sYr;
end;

procedure TfrmPDSMiscChargePLReport.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvPDSPL.GridView);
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

procedure TfrmPDSMiscChargePLReport.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvPDSPL.GridView);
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

procedure TfrmPDSMiscChargePLReport.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvPDSPL.GridView);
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

procedure TfrmPDSMiscChargePLReport.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvPDSPL.GridView);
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

procedure TfrmPDSMiscChargePLReport.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvPDSPL.GridView);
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

procedure TfrmPDSMiscChargePLReport.PCTPrintPreview1Click(Sender: TObject);
begin
  inherited;

end;

// return starting month of quarter
function TfrmPDSMiscChargePLReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := 0;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
  if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
  if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
  if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

procedure TfrmPDSMiscChargePLReport.tvPDSPLCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmPDSMarginComments: TfrmPDSMarginComments;
  iRecordID : integer;
  frmPODetail: TfrmPODetail;
  FBookMark : TBookmark;
  sKeyField: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if (AColumn.DataBinding.FieldName = 'Margin') or (AColumn.DataBinding.FieldName = 'Comments') then
    begin
//      iRecordID := tvPDSPL.Controller.SelectedRecords[0].RecordIndex;
//      FBookMark := TcxGridDBTableView(grdPDSPL.ActiveView).DataController.DataSet.BookMark;
//      sKeyField := VarToStr(tvPDSPL.DataController.GetValue(iRecordID, tvPDSPLKeyField.Index));
//
//      frmPDSMarginComments := TfrmPDSMarginComments.Create(Self);
//      try
//        frmPDSMarginComments.ProductID :=
//          StrToIntDef(VarToStr(tvPDSPL.DataController.GetValue(iRecordID, tvPDSPLProductID.Index)),0);
//        frmPDSMarginComments.ProductLineID :=
//          StrToIntDef(VarToStr(tvPDSPL.DataController.GetValue(iRecordID, tvPDSPLProductLineID.Index)),0);
//        frmPDSMarginComments.ShowModal;
//      finally
//        frmPDSMarginComments.Release;
//        btnRefresh.Click;
//
//        TcxGridDBTableView(grdPDSPL.ActiveView).DataController.DataSet.BookMark := FBookMark;
//        TcxGridDBTableView(grdPDSPL.ActiveView).DataController.Search.Locate(tvPDSPLKeyField.Index, sKeyField);
//      end;
    end
    else
    begin
      iRecordID := tvPDSPL.Controller.SelectedRecords[0].RecordIndex;
      try
        frmPODetail := TfrmPODetail.Create(Self);
        frmPODetail.JobID := tvPDSPL.DataController.GetValue(iRecordID, tvPDSPLJobID.Index);
        frmPODetail.ProductLineID := tvPDSPL.DataController.GetValue(iRecordID, tvPDSPLProductLineID.Index);
        frmPODetail.ShowModal;
      finally
        frmPODetail.Release;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPDSMiscChargePLReport.tvPDSPLCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPDSMiscChargePLReport.tvPDSPLCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvPDSPL.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvPDSPL.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByWeek}) and
         (TcxGridDBTableView(lvPDSPL.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvPDSPL.GridView).Items[I].Caption, AViewInfo.Text) > 0 {=cRangeByMonth}) and
        (TcxGridDBTableView(lvPDSPL.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else
    if (Pos(TcxGridDBTableView(lvPDSPL.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByQuarter}) and
        (TcxGridDBTableView(lvPDSPL.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvPDSPL.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByYear}) and
        (TcxGridDBTableView(lvPDSPL.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;    // for
end;

procedure TfrmPDSMiscChargePLReport.tvPDSPLDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvPDSPL.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvPDSPL.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvPDSPL.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else
    if (TcxGridDBTableView(lvPDSPL.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvPDSPL.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvPDSPL.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else
    if (TcxGridDBTableView(lvPDSPL.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvPDSPL.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvPDSPL.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else
    if (TcxGridDBTableView(lvPDSPL.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvPDSPL.GridView).Items[AItemIndex].Tag = cGroupByYear) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvPDSPL.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := AYear - AYear2;
    end
    // default compare
    else
    if VarType(V1) = varNull then
    begin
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

procedure TfrmPDSMiscChargePLReport.tvPDSPLDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  procedure CalcFooterSummary;
  var
    V3, V4, BResult: Variant;
    colMiscCharge, colCost, colMargin: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvPDSPL.GridView = tvPDSPL then
    begin
      colMiscCharge   := tvPDSPLMiscChargeTotal;
      colCost := tvPDSPLTotalCost;
      colMargin := tvPDSPLMargin;
    end;

    ASummary := lvPDSPL.GridView.DataController.Summary;

    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colMiscCharge)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colCost)];

    if (not(VarIsNull(V3))) and (not(VarIsNull(V4))) then
    begin
      BResult := 0;
      if (V3 > 0) then BResult :=  ((V3 - V4) / V3 * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colMargin)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colMargin)] := strToFloat('0.00');
  end;

  // calc group summaries
  procedure CalcGroupSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvPDSPL.GridView = tvPDSPL then Result := tvPDSPL.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V3, V4, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colMiscCharge, colCost, colMargin: TcxGridColumn;
    begin
      // year to date view
      if lvPDSPL.GridView = tvPDSPL then
      begin
        colMiscCharge := tvPDSPLMiscChargeTotal;
        colCost := tvPDSPLTotalCost;
        colMargin := tvPDSPLMargin;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Job Markup
      V3 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colMiscCharge)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colMargin)];
      BResult := 0;
      if (V3 > 0) then BResult :=  ((V3 - V4) / V3 * 100);

      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colMargin)] := BResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then exit;

      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

begin
  CalcFooterSummary;
  CalcGroupSummaries;
end;

procedure TfrmPDSMiscChargePLReport.tvPDSPLEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvPDSPLJobFolderLink then AAllow := True;
end;

procedure TfrmPDSMiscChargePLReport.tvPDSPLMarginStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CommentsColumn: TcxCustomGridTableItem;
begin
  inherited;
  CommentsColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Comments');

  if (CommentsColumn <> nil) and
     (Length(VarToStr(ARecord.Values[CommentsColumn.Index])) > 0) then
    aStyle := dmPDSMiscChargePLReport.styBold;
end;

procedure TfrmPDSMiscChargePLReport.tvPDSPLMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;

  if (Button = mbRight)  then begin   //And (ssCtrl in Shift)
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
        popWindowShipped.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

procedure TfrmPDSMiscChargePLReport.tvPDSPLProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

function TfrmPDSMiscChargePLReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

function TfrmPDSMiscChargePLReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

end.
