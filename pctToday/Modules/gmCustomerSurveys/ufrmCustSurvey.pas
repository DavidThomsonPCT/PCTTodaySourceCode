unit ufrmCustSurvey;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureGridForm, cxStyles, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore,
  dxPScxCommon, ImgList, Menus, JvMenus, JvComponentBase, System.UITypes,
  JvSystemPopup, cxClasses, cxGridLevel, cxControls, cxGrid, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  ComCtrls, PCTRefreshButton, ToolWin, JvExControls, JvGradient, udmADOMPCS,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxGridCustomView, cxGridDBTableView, cxCalc,
  cxCalendar, cxCurrencyEdit, cxHyperLinkEdit, cxDBLookupComboBox, dxSkinsCore,
  dxSkinscxPCPainter, ExtCtrls, cxTextEdit, cxLookAndFeels, cxGridExportLink,
  cxLookAndFeelPainters, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxBarBuiltInMenu, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, System.ImageList, Vcl.AppEvnts, Data.Win.ADODB,
  cxDateUtils, cxVariants, System.DateUtils, System.Types;

type
  TfrmCustSurvey = class(TPCTSecureGridForm)
    gvSurveys: TcxGridDBBandedTableView;
    gvSurveysJobNum: TcxGridDBBandedColumn;
    gvSurveysPart: TcxGridDBBandedColumn;
    gvSurveysSales_Class: TcxGridDBBandedColumn;
    gvSurveysContractor: TcxGridDBBandedColumn;
    gvSurveysJob_Name: TcxGridDBBandedColumn;
    gvSurveysJob_Location: TcxGridDBBandedColumn;
    gvSurveysSales_Initial: TcxGridDBBandedColumn;
    gvSurveysFinalized_Sales_Amount: TcxGridDBBandedColumn;
    gvSurveysLF_Size_Final: TcxGridDBBandedColumn;
    gvSurveysInstall: TcxGridDBBandedColumn;
    gvSurveysCommitted_Delivery_Date: TcxGridDBBandedColumn;
    gvSurveysSite_Ready_Date: TcxGridDBBandedColumn;
    gvSurveysFinalized_Sales: TcxGridDBBandedColumn;
    gvSurveysShipped: TcxGridDBBandedColumn;
    gvSurveysInstall_Complete: TcxGridDBBandedColumn;
    gvSurveysFormLink: TcxGridDBBandedColumn;
    gvSurveysScore: TcxGridDBBandedColumn;
    gvSurveysJobID: TcxGridDBBandedColumn;
    gvSurveysSurveyID: TcxGridDBBandedColumn;
    gvSurveysID: TcxGridDBBandedColumn;
    Separator3: TToolButton;
    gvSurveysCloseDetail: TcxGridDBBandedColumn;
    gvSurveysCurrentStage: TcxGridDBBandedColumn;
    gvSurveysNextFollowUpDate: TcxGridDBBandedColumn;
    gvSurveysMailedDate: TcxGridDBBandedColumn;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    gvSurveysSurveyFileLink: TcxGridDBBandedColumn;
    btnExportToExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qrySurveys: TADODataSet;
    dsSurveys: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryStages: TADODataSet;
    dsStages: TDataSource;
    pmPeriod: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    dsCloseDetail: TDataSource;
    qryCloseDetail: TADODataSet;
    styRed: TcxStyle;
    styGreen: TcxStyle;
    qryIsAdmin: TADODataSet;
    procedure FormCreate(Sender: TObject);
    procedure PCTSecureGridDBBandedTableViewSurveysPercent_Complete_of_JobGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvSurveysCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure btnShowCommittedDeliveryDTClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvSurveysFormLinkGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure gvSurveysEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnExportToExcelClick(Sender: TObject);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure gvSurveysDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure gvSurveysCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure gvSurveysMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure gvSurveysNextFollowUpDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvSurveysDblClick(Sender: TObject);
  private
    { Private declarations }
    HitColumn: Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function IsAdmin(const aUserID: String): boolean;
  public
    { Public declarations }
  end;

var
  frmCustSurvey: TfrmCustSurvey;

const
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

implementation

uses
   udmCustomerSurveys, ufrmAbout, uGridOperations, uVersioning,
   uAssocExec, ugasBinder, ufrmCustomerSurveyDEF;

{$R *.dfm}


procedure TfrmCustSurvey.FormCreate(Sender: TObject);
begin
  FormRev := '3.0b';
//  inherited;

  WindowState:= wsMaximized;
end;

procedure TfrmCustSurvey.FormShow(Sender: TObject);
var
  fci1 : TcxFilterCriteriaItemList;
begin
  inherited;
  qryStages.Close;
  qryStages.Open;

  qrySurveys.Close;
  qrySurveys.Open;

  qryCloseDetail.Close;
  qryCloseDetail.Open;

  dmCustomerSurveys.tblCustomerSurveyStages.Open;
  dmCustomerSurveys.tblStages.Open;
  dmCustomerSurveys.qryCloseDetail.Open;

  with gvSurveys.DataController.Filter do
  begin
    BeginUpdate;
    try
      Active := False;
      Root.Clear;
      fci1 := Root.AddItemList(fboOR);
      fci1.AddItem(gvSurveysInstall_Complete, foLessEqual, Date-14, 'Two Weeks Ago');
      fci1.AddItem(gvSurveysMailedDate, foNotEqual, NULL, 'Blank');
      fci1 := Root.AddItemList(fboAND);
      fci1.AddItem(gvSurveysCurrentStage, foNotEqual, 4, 'Closed');
    finally
      Active := True;
      EndUpdate;
    end;
  end;
  SaveGridtoRegistry(gvSurveys);
end;

function TfrmCustSurvey.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmCustSurvey.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(cxGrid.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  dmCustomerSurveys.imgLstSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmCustSurvey.GroupThisColumnByDay1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
//  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(cxGrid.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;

//  ABmp := TBitMap.Create;
//  dmCustomerSurveys.imgLstSortGlyphs.GetBitMap(0,ABmp);
//  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
//  FreeAndNil(Abmp);
end;

procedure TfrmCustSurvey.GroupThisColumnByMonth1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(cxGrid.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  dmCustomerSurveys.imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmCustSurvey.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(cxGrid.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  dmCustomerSurveys.imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmCustSurvey.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(cxGrid.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  dmCustomerSurveys.imgLstSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmCustSurvey.gvSurveysCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustSurvey.gvSurveysCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else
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

procedure TfrmCustSurvey.gvSurveysDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(cxGrid.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(cxGrid.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(cxGrid.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(cxGrid.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(cxGrid.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(cxGrid.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(cxGrid.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(cxGrid.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
      Compare := -1
  end
  else
    if VarType(V2) = varNull then
      Compare := 1
    else
      Compare := VarCompare(V1, V2);

end;

procedure TfrmCustSurvey.gvSurveysDblClick(Sender: TObject);
var
  RecordID: Integer;
  sJobID: String;
//  frmDataEntry: TfrmDataEntry;
  frmCustomerSurveyDEF: TfrmCustomerSurveyDEF;
begin
  inherited;

  if gvSurveys.DataController.FocusedRecordIndex = -1 then
  begin
    MessageDlg('Please select a record.', mtError, [mbOK], 0);
    exit;
  end;

  Screen.Cursor := crSQLWait;
  RecordID := gvSurveys.Controller.SelectedRecords[0].RecordIndex;
  sJobID   := VarToStr(gvSurveys.DataController.GetValue(RecordID, gvSurveysJobID.Index));

  frmCustomerSurveyDEF := TfrmCustomerSurveyDEF.Create(Self);
  try
    frmCustomerSurveyDEF.JobID := StrToIntDef(sJobID,0);
    frmCustomerSurveyDEF.UserID := gasBinder.UserID;
    frmCustomerSurveyDEF.IsAdmin := IsAdmin(gasBinder.UserID);
    frmCustomerSurveyDEF.ShowModal;
  finally
    frmCustomerSurveyDEF.Release;
    btnRefresh.Click;
  end;


  //  frmDataEntry := TfrmDataEntry.Create(Self);
//  try
//    frmDataEntry.JobID := StrToIntDef(sJobID,0);
//    frmDataEntry.UserID := gasBinder.UserID;
//    frmDataEntry.IsAdmin := IsAdmin(gasBinder.UserID);
//    frmDataEntry.ShowModal;
//  finally
//    frmDataEntry.Release;
//    btnRefresh.Click;
//  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmCustSurvey.gvSurveysEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvSurveysFormLink then AAllow := True;
end;

procedure TfrmCustSurvey.gvSurveysFormLinkGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if AText <> '' then AText := ExtractFilename(AText);
end;

procedure TfrmCustSurvey.gvSurveysMouseDown(Sender: TObject;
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

procedure TfrmCustSurvey.gvSurveysNextFollowUpDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] < Date then AStyle := styRed;
  if ARecord.Values[AItem.Index] = Date then AStyle := styGreen;
end;

function TfrmCustSurvey.IsAdmin(const aUserID: String): boolean;
begin
  Result := False;
  qryIsAdmin.Close;
  qryIsAdmin.Parameters.ParamByName('UserID').Value := aUserID;
  qryIsAdmin.Open;

  if qryIsAdmin.RecordCount = 1 then
    Result := qryIsAdmin.FieldByName('AllowSurveys').AsBoolean;
end;

procedure TfrmCustSurvey.PCTSecureGridDBBandedTableViewSurveysPercent_Complete_of_JobGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
var
  Val: Extended;
begin
  inherited;
  if AText = '' then exit;

  Val:= StrToFloat(Atext);
  Val:= Val * 100;
  AText:= FormatFloat('00%', Val);
end;

function TfrmCustSurvey.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

procedure TfrmCustSurvey.btnExportToExcelClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, cxGrid, False, True, True, 'xls');
  end;
end;

procedure TfrmCustSurvey.btnShowCommittedDeliveryDTClick(Sender: TObject);
var
  sJobNum, sOldCommitDelDate,
  sPart: String;
  RecordID: Integer;
begin
  inherited;

  if gvSurveys.Controller.SelectedRecordCount < 1 then
  begin
    MessageDlg('Please select a Record.',MtError, [mbOK], 0);
    exit;
  end;

  RecordID := gvSurveys.Controller.SelectedRecords[0].RecordIndex;
  sJobNum  := gvSurveys.DataController.GetValue(RecordID, gvSurveysJobNum.Index);
  sPart    := gvSurveys.DataController.GetValue(RecordID, gvSurveysPart.Index);
  sOldCommitDelDate := gvSurveys.DataController.GetValue(RecordID, gvSurveysCommitted_Delivery_Date.Index);

end;

function TfrmCustSurvey.EndDateOfQuarter(ADate: TDateTime;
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

end.
