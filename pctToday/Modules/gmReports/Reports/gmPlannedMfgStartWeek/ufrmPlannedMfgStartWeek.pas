unit ufrmPlannedMfgStartWeek;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxDateUtils, cxGridExportLink, cxVariants, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxTextEdit, cxDBLookupComboBox,
  cxCalendar, cxCurrencyEdit, cxDropDownEdit, cxMemo, cxHyperLinkEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, cxClasses, System.ImageList, Vcl.ImgList,
  cxImageList, Data.Win.ADODB, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, System.DateUtils,
  Vcl.AppEvnts;

type
  TfrmPlannedMfgStartWeek = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton1: TToolButton;
    btnExport: TToolButton;
    qryFinalize: TADODataSet;
    dsFinalize: TDataSource;
    imgLstSortGlyphs: TcxImageList;
    SaveDialog1: TSaveDialog;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styYellow: TcxStyle;
    styOrange: TcxStyle;
    styBlack: TcxStyle;
    styLime: TcxStyle;
    styAqua: TcxStyle;
    styClosed: TcxStyle;
    styOpen: TcxStyle;
    styRed: TcxStyle;
    styGreen: TcxStyle;
    grdFinalize: TcxGrid;
    tvFinalize: TcxGridDBTableView;
    tvFinalizeID: TcxGridDBColumn;
    tvFinalizeJobNum: TcxGridDBColumn;
    tvFinalizePart: TcxGridDBColumn;
    tvFinalizeOwner: TcxGridDBColumn;
    tvFinalizepd_Release: TcxGridDBColumn;
    tvFinalizeLot_Num: TcxGridDBColumn;
    tvFinalizepd_pctPM: TcxGridDBColumn;
    tvFinalizepd_pctDES: TcxGridDBColumn;
    tvFinalizepd_PreEng: TcxGridDBColumn;
    tvFinalizepd_BuildSequence: TcxGridDBColumn;
    tvFinalizeContractor: TcxGridDBColumn;
    tvFinalizepd_Plan: TcxGridDBColumn;
    tvFinalizeElevation: TcxGridDBColumn;
    tvFinalizeJobName: TcxGridDBColumn;
    tvFinalizeStreet_Num: TcxGridDBColumn;
    tvFinalizeStreetName: TcxGridDBColumn;
    tvFinalizeSuitePOBox: TcxGridDBColumn;
    tvFinalizeCity: TcxGridDBColumn;
    tvFinalizeState: TcxGridDBColumn;
    tvFinalizeZip: TcxGridDBColumn;
    tvFinalizepd_SelectionsStage: TcxGridDBColumn;
    tvFinalizepd_CabinetSelections: TcxGridDBColumn;
    tvFinalizepd_BuyerNotification: TcxGridDBColumn;
    tvFinalizepd_SelectionsAuth: TcxGridDBColumn;
    tvFinalizeScheduled_For_Measure: TcxGridDBColumn;
    tvFinalizeFinal_Field_Measure: TcxGridDBColumn;
    tvFinalizepd_FieldManager: TcxGridDBColumn;
    tvFinalizeSite_Issues_Sent: TcxGridDBColumn;
    tvFinalizeContract_Complete: TcxGridDBColumn;
    tvFinalizepd_SentPODocs: TcxGridDBColumn;
    tvFinalizepd_PODueDate: TcxGridDBColumn;
    tvFinalizepd_POApproval: TcxGridDBColumn;
    tvFinalizeGreen_Folder_Completed: TcxGridDBColumn;
    tvFinalizeDaysBetween_GF_CDD: TcxGridDBColumn;
    tvFinalizeFinalized_Sales: TcxGridDBColumn;
    tvFinalizeFinalized_Sales_Amount: TcxGridDBColumn;
    tvFinalizeLF_Size_Final: TcxGridDBColumn;
    tvFinalizeMfg_Start: TcxGridDBColumn;
    tvFinalizepd_DaysStartCommit: TcxGridDBColumn;
    tvFinalizeCommitted_Delivery_Date: TcxGridDBColumn;
    tvFinalizepd_PlannedFinalized: TcxGridDBColumn;
    tvFinalizepd_WeeksTillComm: TcxGridDBColumn;
    tvFinalizePlanned_Install_Date: TcxGridDBColumn;
    tvFinalizeSite_Ready_Date: TcxGridDBColumn;
    tvFinalizePlannedMfgStart: TcxGridDBColumn;
    tvFinalizeSiteComDelvWks: TcxGridDBColumn;
    tvFinalizepd_Comments: TcxGridDBColumn;
    tvFinalizepd_SelectorRev: TcxGridDBColumn;
    tvFinalizepd_PricingRev: TcxGridDBColumn;
    tvFinalizepd_DrawingsRev: TcxGridDBColumn;
    tvFinalizepd_JobContact: TcxGridDBColumn;
    tvFinalizepd_CustomerPricingComments: TcxGridDBColumn;
    tvFinalizeServices: TcxGridDBColumn;
    tvFinalizeJobFolderLink: TcxGridDBColumn;
    lvFinalize: TcxGridLevel;
    pmPeriod: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure tvFinalizeDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvFinalizeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFinalizeCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvFinalizeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFinalizeMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure btnExportClick(Sender: TObject);
    procedure tvFinalizeGreen_Folder_CompletedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvFinalizeMfg_StartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvFinalizeSite_Ready_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure FormShow(Sender: TObject);
    procedure btnResetGridClick(Sender: TObject);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);

  private
    { Private declarations }
    HitColumn: Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
  public
    { Public declarations }
  end;

var
  frmPlannedMfgStartWeek: TfrmPlannedMfgStartWeek;

const
  // grouping constants
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

implementation

uses uGasBinder, udmPlannedMfgStartWeek, uGridOperations;

{$R *.dfm}

procedure TfrmPlannedMfgStartWeek.btnExportClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
    ExportGridToExcel(SaveDialog1.FileName, grdFinalize, False, True, True, 'xls');
end;

procedure TfrmPlannedMfgStartWeek.btnResetGridClick(Sender: TObject);
var
  I :integer;
begin
  inherited;
  for I := 0 to (grdFinalize.ActiveView as TcxGridDBTableView).ColumnCount - 1 do
  begin
    if (grdFinalize.ActiveView as TcxGridDBTableView).Columns[i].HeaderGlyph <> Nil then
    begin
      (grdFinalize.ActiveView as TcxGridDBTableView).Columns[i].HeaderGlyph := Nil;
      (grdFinalize.ActiveView as TcxGridDBTableView).Columns[i].tag := 0;
    end;
    Next;
  end;
end;

function TfrmPlannedMfgStartWeek.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmPlannedMfgStartWeek.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmPlannedMfgStartWeek.FormShow(Sender: TObject);
begin
  inherited;
  with tvFinalize.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    Root.AddItem(tvFinalizeFinalized_Sales, foEqual, NULL, 'Blank');
    Root.AddItem(tvFinalizePlannedMfgStart, foNotEqual, NULL, 'Blank');
    Active := True;
  end;
  SaveGridToRegistry(tvFinalize);

  qryFinalize.Close;
  qryFinalize.Open;
end;

function TfrmPlannedMfgStartWeek.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := -1;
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

procedure TfrmPlannedMfgStartWeek.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdFinalize.ActiveLevel.GridView);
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

procedure TfrmPlannedMfgStartWeek.GroupThisColumnByDay1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdFinalize.ActiveLevel.GridView);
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

procedure TfrmPlannedMfgStartWeek.GroupThisColumnByMonth1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdFinalize.ActiveLevel.GridView);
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

procedure TfrmPlannedMfgStartWeek.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdFinalize.ActiveLevel.GridView);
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

procedure TfrmPlannedMfgStartWeek.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdFinalize.ActiveLevel.GridView);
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

function TfrmPlannedMfgStartWeek.StartDateOfQuarter(
  ADate: TDateTime): TDateTime;
begin
  Result :=
    EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

function TfrmPlannedMfgStartWeek.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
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

procedure TfrmPlannedMfgStartWeek.tvFinalizeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPlannedMfgStartWeek.tvFinalizeCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmPlannedMfgStartWeek.tvFinalizeDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(grdFinalize.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdFinalize.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdFinalize.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdFinalize.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdFinalize.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdFinalize.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdFinalize.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdFinalize.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdFinalize.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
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
  else
  if (TcxGridDBTableView(grdFinalize.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdFinalize.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdFinalize.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  end
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);

end;

procedure TfrmPlannedMfgStartWeek.tvFinalizeEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmPlannedMfgStartWeek.tvFinalizeGreen_Folder_CompletedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sGFC, sDel, sCom, sResult, sToday, sGreen_Black, sGreen_Red,
  sGreen_Orange, sGreen_Yellow, sGreen_LtGreen, sGreen_Green, sDays : String;
begin
  inherited;
  //get variables for Green Folder Complete Highlights
  sToday    := DateTimeToStr(Now);
  sDel      := VarToStr(ARecord.Values[tvFinalizeCommitted_Delivery_Date.Index]);
  sCom      := VarToStr(ARecord.Values[tvFinalizepd_WeeksTillComm.Index]);
  sGFC      := VarToStr(ARecord.Values[tvFinalizeGreen_Folder_Completed.Index]);
  sDays     := VarToStr(ARecord.Values[tvFinalizeDaysBetween_GF_CDD.Index]);

  if ((sCom <> '') AND (sGFC = '')) then
  begin
    if (sDays = '23')   then AStyle := styLime;
    if (sDays = '22')   then AStyle := styAqua;
    if (sDays = '21')   then AStyle := styYellow;
    if (sDays = '20')   then AStyle := styOrange;
    if (sDays = '19')   then AStyle := styRed;
    if (sDays < '19')   then AStyle := styBlack;
  end;
end;

procedure TfrmPlannedMfgStartWeek.tvFinalizeMfg_StartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sComm, sStart, sResult : String;
  iDiff : Integer;
  dComm, dStart, dResult : TDateTime;
begin
  inherited;
  sComm := VarToStr(ARecord.Values[tvFinalizeCommitted_Delivery_Date.Index]);
  sStart:= VarToStr(ARecord.Values[tvFinalizeMfg_Start.Index]);

  if ((sComm <> '') AND (sStart <> '')) then
  begin
    dComm := StrToDate(sComm);
    dStart:= StrToDate(sStart);
    if DaysBetween(dComm, dStart) < 7 then AStyle := styRed;
  end;
end;

procedure TfrmPlannedMfgStartWeek.tvFinalizeMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight) then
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

procedure TfrmPlannedMfgStartWeek.tvFinalizeSite_Ready_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sComm, sSite, sResult : String;
  iDiff : Integer;
  dComm, dSite, dResult : TDateTime;
begin
  inherited;
  sComm     := VarToStr(ARecord.Values[tvFinalizeCommitted_Delivery_Date.Index]);
  sSite     := VarToStr(ARecord.Values[tvFinalizeSite_Ready_Date.Index]);

  if ((sComm <> '') and (sSite <> '')) then
  begin
    dComm  := StrToDate(sComm);
    dSite  := StrToDate(sSite);
    if dSite > dComm then AStyle := styRed;
  end;
end;

end.

