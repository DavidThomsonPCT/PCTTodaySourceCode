unit ufrmCabinetStorageReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxPC, cxContainer, cxLabel, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  ToolWin, cxTextEdit, cxCalendar, uGridOperations, DateUtils, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, cxGridCustomPopupMenu, cxGridPopupMenu,
  dxPSCore, dxPScxCommon, cxGridExportLink, cxDateUtils, cxVariants,
  StrUtils, JvCreateProcess, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPSLbxLnk, dxPScxEditorProducers, dxPScxExtEditorProducers, dxDateRanges,
  dxBarBuiltInMenu, dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxCurrencyEdit, dxUIAClasses, System.ImageList, Vcl.ImgList, cxImageList,
  System.Types;

type
  TfrmCabinetStorageReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    ToolButton5: TToolButton;
    lblDateRange: TcxLabel;
    cxTabControl1: TcxTabControl;
    grdReport: TcxGrid;
    tvReport: TcxGridDBTableView;
    lvReport: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    dsReport: TDataSource;
    qryReport: TFDQuery;
    tvReportJobID: TcxGridDBColumn;
    tvReportJobNum: TcxGridDBColumn;
    tvReportPart: TcxGridDBColumn;
    tvReportContractor: TcxGridDBColumn;
    tvReportJob_Name: TcxGridDBColumn;
    tvReportSales_Initial: TcxGridDBColumn;
    tvReportLF_Size_Final: TcxGridDBColumn;
    tvReportConstruction_Type: TcxGridDBColumn;
    tvReportStorageDate: TcxGridDBColumn;
    imgLstSortGlyphs: TcxImageList;
    pmPeriod: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    N3: TMenuItem;
    Clear1: TMenuItem;
    tvReportDaysInStorage: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure tvReportCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure tvReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnDateRangeClick(Sender: TObject);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReportMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    HitColumn: integer;
    { Private declarations }
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
  end;

var
  frmCabinetStorageReport: TfrmCabinetStorageReport;

const
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation

uses udmCabinetStorageReport, udmGASBinder, ufrmDateRange;

{$R *.dfm}

procedure TfrmCabinetStorageReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    frmDateRange.Top:= btnDateRange.Top + 20; //page header height = 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then begin //will set yearbeginning and yearending variables.
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);

    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
  end;  // try/finally
end;

procedure TfrmCabinetStorageReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmCabinetStorageReport.Clear1Click(Sender: TObject);
begin
  inherited;
  cxTabControl1.TabIndex := 0;
end;

procedure TfrmCabinetStorageReport.cxTabControl1Change(Sender: TObject);
var
  sNow, WeekBeginning, WeekEnding: TDateTime;
  i,j,k: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;

    qryreport.Close;
    CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
    HitColumn := 8;
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
    begin
      // Date Range by Day
      if cxTabControl1.TabIndex = 0 then
      begin
        tvReportStorageDate.Tag := 0;
        tvReport.DateTimeHandling.Grouping := dtgByDate;
        CurrentView.Columns[HitColumn].GroupIndex := 0;
        CurrentView.Items[HitColumn].Tag := 0;
        CurrentView.Columns[HitColumn].HeaderGlyph := nil;

        btnDateRange.Enabled := True;
        YearBeginning := StartOfTheYear(DateOf(Now));
        YearEnding    := EndOfTheYear(DateOf(Now));
        qryReport.ParamByName('StartDate').AsDateTime := YearBeginning;
        qryReport.ParamByName('EndDate').AsDateTime := YearEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end
      else
      // current week
      if cxTabControl1.TabIndex = 1 then
      begin
        tvReportStorageDate.Tag := 0;
        tvReport.DateTimeHandling.Grouping := dtgByDate;
        CurrentView.Columns[HitColumn].GroupIndex := -1;
        CurrentView.Items[HitColumn].Tag := 0;
        CurrentView.Columns[HitColumn].HeaderGlyph := nil;

        WeekBeginning := StartOfTheWeek(DateOf(Now));
        WeekEnding    := EndOfTheWeek(DateOf(Now));
        qryReport.ParamByName('StartDate').AsDateTime := WeekBeginning;
        qryReport.ParamByName('EndDate').AsDateTime := WeekEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      else
      // last week
      if cxTabControl1.TabIndex = 2 then
      begin
        tvReportStorageDate.Tag := 0;
        tvReport.DateTimeHandling.Grouping := dtgByDate;
        CurrentView.Columns[HitColumn].GroupIndex := -1;
        CurrentView.Items[HitColumn].Tag := 0;
        CurrentView.Columns[HitColumn].HeaderGlyph := nil;

        WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
        WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
        qryReport.ParamByName('StartDate').AsDateTime := WeekBeginning;
        qryReport.ParamByName('EndDate').AsDateTime := WeekEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      else
      // group by week
      if cxTabControl1.TabIndex = 3 then
      begin
        tvReportStorageDate.Tag := cGroupByWeek;
        tvReportStorageDate.GroupIndex := 0;
        tvReport.DateTimeHandling.Grouping := dtgByDateAndTime;
        btnDateRange.Enabled := True;

        K := CurrentView.Columns[HitColumn].GroupIndex;
        CurrentView.Columns[HitColumn].GroupIndex := -1;
        CurrentView.Items[HitColumn].Tag := cGroupByWeek;
        CurrentView.Columns[HitColumn].HeaderGlyph := nil;
        ABmp := TBitMap.Create;
        imgLstSortGlyphs.GetBitMap(1,ABmp);
        CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
        CurrentView.Columns[HitColumn].GroupIndex := K;
        CurrentView.ViewData.Collapse(true);
        FreeAndNil(Abmp);
        qryReport.ParamByName('StartDate').AsDateTime := YearBeginning;
        qryReport.ParamByName('EndDate').AsDateTime := YearEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        tvReportStorageDate.Tag := cGroupByMonth;
        tvReportStorageDate.GroupIndex := 0;
        tvReport.DateTimeHandling.Grouping := dtgByDateAndTime;
        btnDateRange.Enabled := True;

        K := CurrentView.Columns[HitColumn].GroupIndex;
        CurrentView.Columns[HitColumn].GroupIndex := -1;
        CurrentView.Items[HitColumn].Tag := cGroupByMonth;
        CurrentView.Columns[HitColumn].HeaderGlyph := nil;
        ABmp := TBitMap.Create;
        imgLstSortGlyphs.GetBitMap(2,ABmp);
        CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
        CurrentView.Columns[HitColumn].GroupIndex := K;
        CurrentView.ViewData.Collapse(true);
        FreeAndNil(Abmp);
        qryReport.ParamByName('StartDate').AsDateTime := YearBeginning;
        qryReport.ParamByName('EndDate').AsDateTime := YearEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        tvReportStorageDate.Tag := cGroupByQuarter;
        tvReportStorageDate.GroupIndex := 0;
        tvReport.DateTimeHandling.Grouping := dtgByDateAndTime;
        btnDateRange.Enabled := True;

        K := CurrentView.Columns[HitColumn].GroupIndex;
        CurrentView.Columns[HitColumn].GroupIndex := -1;
        CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
        CurrentView.Columns[HitColumn].HeaderGlyph := nil;
        ABmp := TBitMap.Create;
        imgLstSortGlyphs.GetBitMap(4,ABmp);
        CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
        CurrentView.Columns[HitColumn].GroupIndex := K;
        CurrentView.ViewData.Collapse(true);
        FreeAndNil(Abmp);
        qryReport.ParamByName('StartDate').AsDateTime := YearBeginning;
        qryReport.ParamByName('EndDate').AsDateTime := YearEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 6 then
      begin
        tvReportStorageDate.Tag := cGroupByYear;
        tvReportStorageDate.GroupIndex := 0;
        tvReport.DateTimeHandling.Grouping := dtgByDateAndTime;
        btnDateRange.Enabled := True;

        K := CurrentView.Columns[HitColumn].GroupIndex;
        CurrentView.Columns[HitColumn].GroupIndex := -1;
        CurrentView.Items[HitColumn].Tag := cGroupByYear;
        CurrentView.Columns[HitColumn].HeaderGlyph := nil;
        ABmp := TBitMap.Create;
        imgLstSortGlyphs.GetBitMap(3,ABmp);
        CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
        CurrentView.Columns[HitColumn].GroupIndex := K;
        CurrentView.ViewData.Collapse(true);
        FreeAndNil(Abmp);
        qryReport.ParamByName('StartDate').AsDateTime := YearBeginning;
        qryReport.ParamByName('EndDate').AsDateTime := YearEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;

      qryReport.Open();
      PCTCollapseAll1.Click;
    end;
  finally
    Screen.Cursor:= crDefault;
    Self.ShowStatusMsg(' ');
  end;
end;

procedure TfrmCabinetStorageReport.FormCreate(Sender: TObject);
begin
  Formrev := '1.0i';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmCabinetStorageReport.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvReport);

  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

procedure TfrmCabinetStorageReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCabinetStorageReport.tvReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvReport.GridView).ItemCount - 1 do begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;    // for
end;

procedure TfrmCabinetStorageReport.tvReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

    //group by week
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end

  //group by month
  else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end

  // group records by quarter
  else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
     Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(V2, True));
  end

  //group by year
  else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByYear{5}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := Varcompare(AYear,AYear2);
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

procedure TfrmCabinetStorageReport.tvReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmCabinetStorageReport.tvReportMouseDown(Sender: TObject;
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

function TfrmCabinetStorageReport.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
    i, iQtr: integer;
begin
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

procedure TfrmCabinetStorageReport.GroupByQuarter1Click(Sender: TObject);
begin
  inherited;
  cxTabControl1.TabIndex := 4;
end;

procedure TfrmCabinetStorageReport.GroupThisColumnByDay1Click(Sender: TObject);
begin
  inherited;
  cxTabControl1.TabIndex := 0;
end;

procedure TfrmCabinetStorageReport.GroupThisColumnByMonth1Click(
  Sender: TObject);
begin
  inherited;
  cxTabControl1.TabIndex := 3;
end;

procedure TfrmCabinetStorageReport.GroupThisColumnByWeek1Click(Sender: TObject);
begin
  inherited;
  cxTabControl1.TabIndex := 2;
end;

procedure TfrmCabinetStorageReport.GroupThisColumnByYear1Click(Sender: TObject);
begin
  inherited;
  cxTabControl1.TabIndex := 5;
end;

function TfrmCabinetStorageReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var iMonth: Integer;
begin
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

function TfrmCabinetStorageReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

function TfrmCabinetStorageReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

end.
