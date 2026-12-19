unit ufrmBuilderBillingProfiles;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, cxMemo, cxButtons;

type
  TfrmBuilderBillingProfiles = class(TPCTSecureForm)
    tvProfiles: TcxGridDBTableView;
    lvProfiles: TcxGridLevel;
    grdProfiles: TcxGrid;
    dsProfiles: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryProfiles: TFDQuery;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    MenuItem1: TMenuItem;
    Clear1: TMenuItem;
    imgSortGlyphs: TcxImageList;
    tvProfilesID: TcxGridDBColumn;
    tvProfilesBuilderID: TcxGridDBColumn;
    tvProfilesProfileName: TcxGridDBColumn;
    tvProfilesSoftware: TcxGridDBColumn;
    tvProfilesSoftwareUsername: TcxGridDBColumn;
    tvProfilesSoftwarePassword: TcxGridDBColumn;
    tvProfilesOCIPRequired: TcxGridDBColumn;
    tvProfilesOCIPMethod: TcxGridDBColumn;
    tvProfilesRetention: TcxGridDBColumn;
    tvProfilesRetentionAction: TcxGridDBColumn;
    tvProfilesRetentionNotes: TcxGridDBColumn;
    tvProfilesPrelienNeeded: TcxGridDBColumn;
    tvProfilesPrelienAction: TcxGridDBColumn;
    tvProfilesPreLienNotes: TcxGridDBColumn;
    tvProfilesBillingCutOffType: TcxGridDBColumn;
    tvProfilesBillingCutOffValue1: TcxGridDBColumn;
    tvProfilesBillingCutOffValue2: TcxGridDBColumn;
    tvProfilesPaymentCutOffType: TcxGridDBColumn;
    tvProfilesPaymentCutOffValue1: TcxGridDBColumn;
    tvProfilesPaymentCutOffValue2: TcxGridDBColumn;
    tvProfilesPaymentAction: TcxGridDBColumn;
    tvProfilesPaymentCycleNotes: TcxGridDBColumn;
    tvProfilesBuilder: TcxGridDBColumn;
    tvProfilesProjectsAssigned: TcxGridDBColumn;
    tvProfilesTotalCycleTime: TcxGridDBColumn;
    OCIPMethods1: TMenuItem;
    RetentionActions1: TMenuItem;
    PrelienActions1: TMenuItem;
    PaymentInfoActions1: TMenuItem;
    btnAddNew: TcxButton;
    BillingInfoActions1: TMenuItem;
    tvProfilesLoggedBy: TcxGridDBColumn;
    tvProfilesLoggedDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvProfilesDblClick(Sender: TObject);
    procedure tvProfilesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProfilesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvProfilesDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvProfilesCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvProfilesMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure OCIPMethods1Click(Sender: TObject);
    procedure RetentionActions1Click(Sender: TObject);
    procedure PrelienActions1Click(Sender: TObject);
    procedure PaymentInfoActions1Click(Sender: TObject);
    procedure btnAddNewClick(Sender: TObject);
    procedure BillingInfoActions1Click(Sender: TObject);
    procedure tvProfilesCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    HitColumn: Integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

  const
    cGroupByWeek    = 1;
    cGroupByMonth   = 2;
    cGroupByQuarter = 3;
    cGroupByYear    = 4;

var
  frmBuilderBillingProfiles: TfrmBuilderBillingProfiles;

implementation

uses uGasBinder, ufrmBuilderBillingProfilesDEF, uGridOperations, udmBuilderBillingProfiles,
  ufrmOCIPMethodsDEF, ufrmPaymentInfoActionsDEF, ufrmPrelienActionsDEF, ufrmRetentionActionsDEF,
  ufrmBillingInfoActionsDEF, ufrmProjectProfiles;

{$R *.dfm}

procedure TfrmBuilderBillingProfiles.BillingInfoActions1Click(Sender: TObject);
var
  frmBillingInfoActionsDEF: TfrmBillingInfoActionsDEF;
begin
  inherited;
  frmBillingInfoActionsDEF := TfrmBillingInfoActionsDEF.Create(Self);
  try
    frmBillingInfoActionsDEF.ShowModal;
  finally
    frmBillingInfoActionsDEF.Release;
  end;
end;

procedure TfrmBuilderBillingProfiles.btnAddNewClick(Sender: TObject);
var
  frmBuilderBillingProfilesDEF : TfrmBuilderBillingProfilesDEF;
begin
  inherited;
  frmBuilderBillingProfilesDEF := TfrmBuilderBillingProfilesDEF.Create(self);
  try
    frmBuilderBillingProfilesDEF.ID := 0;
    frmBuilderBillingProfilesDEF.UserID := gasBinder.UserID;
    frmBuilderBillingProfilesDEF.ShowModal;
  finally
    frmBuilderBillingProfilesDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmBuilderBillingProfiles.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdProfiles, False, True, True, 'xls');
  end;
end;

procedure TfrmBuilderBillingProfiles.btnNewClick(Sender: TObject);
var
  frmBuilderBillingProfilesDEF : TfrmBuilderBillingProfilesDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmBuilderBillingProfilesDEF := TfrmBuilderBillingProfilesDEF.Create(self);
  try
    frmBuilderBillingProfilesDEF.ID := 0;
    frmBuilderBillingProfilesDEF.UserID := gasBinder.UserID;
    frmBuilderBillingProfilesDEF.ShowModal;
  finally
    frmBuilderBillingProfilesDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmBuilderBillingProfiles.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdProfiles.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

function TfrmBuilderBillingProfiles.EndDateOfQuarter(ADate: TDateTime;
  AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmBuilderBillingProfiles.FormCreate(Sender: TObject);
begin
  FormRev := '1.0k';
  inherited;
end;

procedure TfrmBuilderBillingProfiles.FormShow(Sender: TObject);
begin
  inherited;

//  tvProfiles.DataController.Filter.BeginUpdate;
//  try
//    tvProfiles.DataController.Filter.Root.Clear;
//    tvProfiles.DataController.Filter.Root.AddItem(tvProfilesClosedDate, foLike, '', 'blank');
//  finally
//    tvProfiles.DataController.Filter.Active := True;
//    tvProfiles.DataController.Filter.EndUpdate;
//  end;

  SaveGridToRegistry(tvProfiles);
  GetData;
end;

procedure TfrmBuilderBillingProfiles.GetData;
begin
  qryProfiles.Close;
  qryProfiles.Open;
end;

function TfrmBuilderBillingProfiles.GetDateQuarterValue(ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  sQtr := '';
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

procedure TfrmBuilderBillingProfiles.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdProfiles.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBuilderBillingProfiles.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdProfiles.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBuilderBillingProfiles.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdProfiles.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBuilderBillingProfiles.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdProfiles.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBuilderBillingProfiles.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdProfiles.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBuilderBillingProfiles.OCIPMethods1Click(Sender: TObject);
var
  frmOCIPMethodsDEF: TfrmOCIPMethodsDEF;
begin
  inherited;
  frmOCIPMethodsDEF := TfrmOCIPMethodsDEF.Create(Self);
  try
    frmOCIPMethodsDEF.ShowModal;
  finally
    frmOCIPMethodsDEF.Release;
  end;
end;

procedure TfrmBuilderBillingProfiles.PaymentInfoActions1Click(Sender: TObject);
var
  frmPaymentInfoActionsDEF: TfrmPaymentInfoActionsDEF;
begin
  inherited;
  frmPaymentInfoActionsDEF := TfrmPaymentInfoActionsDEF.Create(Self);
  try
    frmPaymentInfoActionsDEF.ShowModal;
  finally
    frmPaymentInfoActionsDEF.Release;
  end;
end;

procedure TfrmBuilderBillingProfiles.PrelienActions1Click(Sender: TObject);
var
  frmPrelienActionsDEF: TfrmPrelienActionsDEF;
begin
  inherited;
  frmPrelienActionsDEF := TfrmPrelienActionsDEF.Create(Self);
  try
    frmPrelienActionsDEF.ShowModal;
  finally
    frmPrelienActionsDEF.Release;
  end;
end;

procedure TfrmBuilderBillingProfiles.RetentionActions1Click(Sender: TObject);
var
  frmRetentionActionsDEF: TfrmRetentionActionsDEF;
begin
  inherited;
  frmRetentionActionsDEF := TfrmRetentionActionsDEF.Create(Self);
  try
    frmRetentionActionsDEF.ShowModal;
  finally
    frmRetentionActionsDEF.Release;
  end;
end;

function TfrmBuilderBillingProfiles.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
  if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
  if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
  if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

procedure TfrmBuilderBillingProfiles.tvProfilesCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmProjectProfiles: TfrmProjectProfiles;
begin
  inherited;
  if tvProfiles.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvProfiles.Controller.SelectedRecords[0].RecordIndex;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if AColumn.DataBinding.FieldName = 'ProjectsAssigned' then
    begin
      var sProjectsAssigned := tvProfiles.DataController.GetValue(iRecordID, tvProfilesProjectsAssigned.Index);
      if sProjectsAssigned = '0' then exit;

      var sBuilderID := tvProfiles.DataController.GetValue(iRecordID, tvProfilesBuilderID.Index);
      frmProjectProfiles := TfrmProjectProfiles.Create(Self);
      try
        frmProjectProfiles.BuilderID := StrToIntDef(sBuilderID,0);
        frmProjectProfiles.ShowModal;
      finally
        frmProjectProfiles.Free;
      end;
    end;
  end;
end;

procedure TfrmBuilderBillingProfiles.tvProfilesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmBuilderBillingProfiles.tvProfilesCustomDrawGroupCell(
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

procedure TfrmBuilderBillingProfiles.tvProfilesDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
//  if not(lvActiveEmployees.Visible) then exit;

  if (TcxGridDBTableView(grdProfiles.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdProfiles.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdProfiles.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdProfiles.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdProfiles.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdProfiles.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdProfiles.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdProfiles.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdProfiles.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdProfiles.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdProfiles.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdProfiles.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmBuilderBillingProfiles.tvProfilesDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmBuilderBillingProfilesDEF : TfrmBuilderBillingProfilesDEF;
begin
  inherited;
  if tvProfiles.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvProfiles.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvProfiles.DataController.GetValue(iRecordID, tvProfilesID.Index));

  frmBuilderBillingProfilesDEF := TfrmBuilderBillingProfilesDEF.Create(self);
  try
    frmBuilderBillingProfilesDEF.ID := StrToIntDef(sID,0);
    frmBuilderBillingProfilesDEF.UserID := gasBinder.UserID;
    frmBuilderBillingProfilesDEF.ShowModal;
  finally
    frmBuilderBillingProfilesDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmBuilderBillingProfiles.tvProfilesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmBuilderBillingProfiles.tvProfilesMouseDown(Sender: TObject;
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
      end;
    end
  end;
end;

end.


