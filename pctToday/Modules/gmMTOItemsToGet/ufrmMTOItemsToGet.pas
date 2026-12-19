unit ufrmMTOItemsToGet;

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
  System.Types, dxUIAClasses;

type
  TfrmMTOItemsToGet = class(TPCTSecureForm)
    tvItems: TcxGridDBTableView;
    lvItems: TcxGridLevel;
    grdItems: TcxGrid;
    tvItemsID: TcxGridDBColumn;
    tvItemsJobNum: TcxGridDBColumn;
    tvItemsPart: TcxGridDBColumn;
    tvItemsCommitted_Delivery_Date: TcxGridDBColumn;
    tvItemsMTONum: TcxGridDBColumn;
    tvItemsBarCode: TcxGridDBColumn;
    tvItemsPartNum: TcxGridDBColumn;
    tvItemsPartDescription: TcxGridDBColumn;
    tvItemsQty: TcxGridDBColumn;
    tvItemsUOM: TcxGridDBColumn;
    tvItemsReceived_Date: TcxGridDBColumn;
    tvItemsLocationCode: TcxGridDBColumn;
    tvItemsLastScannedLocation: TcxGridDBColumn;
    tvItemsLastScanQty: TcxGridDBColumn;
    tvItemsWONum: TcxGridDBColumn;
    tvItemsComments: TcxGridDBColumn;
    tvItemsLastScanDate: TcxGridDBColumn;
    tvItemsMfgStart: TcxGridDBColumn;
    tvItemsFAS_Total_PercentComplete: TcxGridDBColumn;
    tvItemsFAS_HighLight: TcxGridDBColumn;
    dsItems: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryItems: TFDQuery;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    MenuItem1: TMenuItem;
    Clear1: TMenuItem;
    imgSortGlyphs: TcxImageList;
    cxGridPopupMenu1: TcxGridPopupMenu;
    qryCalendar: TFDQuery;
    styRepository: TcxStyleRepository;
    styRed: TcxStyle;
    styYellow: TcxStyle;
    styOrange: TcxStyle;
    styGrey: TcxStyle;
    styBlue: TcxStyle;
    btnDailyListFinal: TButton;
    btnDailyListStorage: TButton;
    qryExceptions: TFDQuery;
    dsExceptions: TDataSource;
    lvExceptions: TcxGridLevel;
    tvExceptions: TcxGridDBTableView;
    tvExceptionsID: TcxGridDBColumn;
    tvExceptionsJobNum: TcxGridDBColumn;
    tvExceptionsPart: TcxGridDBColumn;
    tvExceptionsCommitted_Delivery_Date: TcxGridDBColumn;
    tvExceptionsMTONum: TcxGridDBColumn;
    tvExceptionsBarCode: TcxGridDBColumn;
    tvExceptionsPartNum: TcxGridDBColumn;
    tvExceptionsPartDescription: TcxGridDBColumn;
    tvExceptionsQty: TcxGridDBColumn;
    tvExceptionsUOM: TcxGridDBColumn;
    tvExceptionsReceived_Date: TcxGridDBColumn;
    tvExceptionsLocationCode: TcxGridDBColumn;
    tvExceptionsReceivedLocationCode: TcxGridDBColumn;
    tvExceptionsReceivedQty: TcxGridDBColumn;
    tvExceptionsGetLocationCode: TcxGridDBColumn;
    tvExceptionsGetQty: TcxGridDBColumn;
    tvExceptionsWONum: TcxGridDBColumn;
    tvExceptionsComments: TcxGridDBColumn;
    tvExceptionsReceivedDateTime: TcxGridDBColumn;
    tvExceptionsGetDateTime: TcxGridDBColumn;
    tvExceptionsMfgStart: TcxGridDBColumn;
    tvExceptionsFAS_Total_PercentComplete: TcxGridDBColumn;
    tvExceptionsFAS_HighLight: TcxGridDBColumn;
    tvItemsItemID: TcxGridDBColumn;
    updLocationComments: TFDCommand;
    tvItemsLastScanBy: TcxGridDBColumn;
    pmHistory: TPopupMenu;
    ScanHistory1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvItemsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvItemsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvMTOItemsToGetDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvItemsCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvItemsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvItemsCommitted_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvItemsFAS_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnDailyListFinalClick(Sender: TObject);
    procedure btnDailyListStorageClick(Sender: TObject);
    procedure grdItemsActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvExceptionsFAS_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvExceptionsCommitted_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvItemsCommentsPropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvItemsCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure ScanHistory1Click(Sender: TObject);
  private
    HitColumn: Integer;
    sLocationCode, sItemID: String;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure GetData;
    procedure UpdateLocationComments(const aComments: String);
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
  frmMTOItemsToGet: TfrmMTOItemsToGet;

implementation

uses uGasBinder, uGridOperations, udmMTOItemsToGet, ufrmMTOGetItems, ufrmScanHistory;

{$R *.dfm}

procedure TfrmMTOItemsToGet.btnDailyListStorageClick(Sender: TObject);
var
  frmMTOGetItems: TfrmMTOGetItems;
begin
  inherited;
  frmMTOGetItems := TfrmMTOGetItems.Create(Self);
  try
    frmMTOGetItems.Storage := True;
    frmMTOGetItems.ShowModal;
  finally
    frmMTOGetItems.Release;
  end;
end;

procedure TfrmMTOItemsToGet.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdItems, False, True, True, 'xls');
  end;
end;

procedure TfrmMTOItemsToGet.btnDailyListFinalClick(Sender: TObject);
var
  frmMTOGetItems: TfrmMTOGetItems;
begin
  inherited;
  frmMTOGetItems := TfrmMTOGetItems.Create(Self);
  try
    frmMTOGetItems.Final := True;
    frmMTOGetItems.ShowModal;
  finally
    frmMTOGetItems.Release;
  end;
end;

procedure TfrmMTOItemsToGet.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdItems.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

function TfrmMTOItemsToGet.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmMTOItemsToGet.FormCreate(Sender: TObject);
begin
  FormRev := '1.0y';
  inherited;
end;

procedure TfrmMTOItemsToGet.FormShow(Sender: TObject);
begin
  inherited;

  tvItems.DataController.Filter.BeginUpdate;
  try
    tvItems.DataController.Filter.Root.Clear;
    tvItems.DataController.Filter.Root.AddItem
          (tvItemsPartDescription, foNotLike, '%Edgeband%','Edge Banding');
  finally
    tvItems.DataController.Filter.Active := True;
    tvItems.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvItems);
  GetData;
  tvItems.DataController.Groups.FullExpand;
end;

procedure TfrmMTOItemsToGet.GetData;
begin
  qryCalendar.Close;
  qryCalendar.Open;

  qryItems.Close;
  qryItems.Open;
end;

function TfrmMTOItemsToGet.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmMTOItemsToGet.grdItemsActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  if ALevel = lvExceptions then
  begin
    if not(qryExceptions.Active) then
    begin
      qryExceptions.Close;
      qryExceptions.Open();
      tvExceptions.DataController.Groups.FullExpand;
    end;
  end;
end;

procedure TfrmMTOItemsToGet.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdItems.ActiveLevel.GridView);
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

procedure TfrmMTOItemsToGet.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdItems.ActiveLevel.GridView);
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

procedure TfrmMTOItemsToGet.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdItems.ActiveLevel.GridView);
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

procedure TfrmMTOItemsToGet.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdItems.ActiveLevel.GridView);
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

procedure TfrmMTOItemsToGet.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdItems.ActiveLevel.GridView);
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

procedure TfrmMTOItemsToGet.ScanHistory1Click(Sender: TObject);
var
  frmScanHistory: TfrmScanHistory;
  iRecordID : integer;
  sItemID : String;
begin
  inherited;
  if tvItems.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvItems.Controller.SelectedRecords[0].RecordIndex;
  sItemID := VarToStr(tvItems.DataController.GetValue(iRecordID, tvItemsBarCode.Index));


  frmScanHistory := TfrmScanHistory.Create(Self);
  try
    frmScanHistory.ItemID := StrToIntDef(sItemID,0);
    frmScanHistory.ShowModal;
  finally
    frmScanHistory.Release;
  end;
end;

function TfrmMTOItemsToGet.StartMonthOfQuarter(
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

procedure TfrmMTOItemsToGet.tvExceptionsCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOne, sTwo, sThree, sFour, sFive, sSix : String;
  sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  qryCalendar.First;
  sOne   := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sTwo   := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sThree := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sFour  := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sFive  := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sSix    := DateToStr(qryCalendar.FieldValues['CalendarDays']);

  sGray   := sOne;
  sRed    := sTwo;
  sOrange := sThree;
  sYellow := sFour;
  sBlue   := sFive;

  if (ARecord.Values[tvItemsCommitted_Delivery_Date.Index] <= sRed) then AStyle := styRed; //red
end;

procedure TfrmMTOItemsToGet.tvExceptionsFAS_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  inherited;
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('FAS_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMTOItemsToGet.styRed;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMTOItemsToGet.styGreen;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMTOItemsToGet.styYellow;
  end;
end;

procedure TfrmMTOItemsToGet.tvItemsCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : integer;
begin
  inherited;

  iRecordID := tvItems.Controller.SelectedRecords[0].RecordIndex;
  sLocationCode := VarToStr(tvItems.DataController.GetValue(iRecordID, tvItemsLocationCode.Index));
  sItemID := VarToStr(tvItems.DataController.GetValue(iRecordID, tvItemsItemID.Index));
end;

procedure TfrmMTOItemsToGet.tvItemsCommentsPropertiesValidate(Sender: TObject;
  var DisplayValue: TcxEditValue; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  UpdateLocationComments(DisplayValue);
end;

procedure TfrmMTOItemsToGet.tvItemsCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOne, sTwo, sThree, sFour, sFive, sSix : String;
  sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  qryCalendar.First;
  sOne   := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sTwo   := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sThree := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sFour  := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sFive  := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sSix    := DateToStr(qryCalendar.FieldValues['CalendarDays']);

  sGray   := sOne;
  sRed    := sTwo;
  sOrange := sThree;
  sYellow := sFour;
  sBlue   := sFive;

  if (ARecord.Values[tvItemsCommitted_Delivery_Date.Index] <= sRed) then AStyle := styRed; //red
end;

procedure TfrmMTOItemsToGet.tvItemsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMTOItemsToGet.tvItemsCustomDrawGroupCell(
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

procedure TfrmMTOItemsToGet.tvMTOItemsToGetDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
//  if not(lvActiveEmployees.Visible) then exit;

  if (TcxGridDBTableView(grdItems.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdItems.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdItems.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdItems.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdItems.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdItems.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdItems.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdItems.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdItems.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdItems.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdItems.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdItems.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmMTOItemsToGet.UpdateLocationComments(const aComments: String);
begin
  updLocationComments.ParamByName('LocationCode').AsString := sLocationCode;
  updLocationComments.ParamByName('ItemID').AsString := sItemID;
  updLocationComments.ParamByName('Comments').AsString := aComments;
  updLocationComments.Execute();
end;

procedure TfrmMTOItemsToGet.tvItemsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvItemsComments then AAllow := True;
end;

procedure TfrmMTOItemsToGet.tvItemsFAS_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  inherited;
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('FAS_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMTOItemsToGet.styRed;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMTOItemsToGet.styGreen;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMTOItemsToGet.styYellow;
  end;
end;

procedure TfrmMTOItemsToGet.tvItemsMouseDown(Sender: TObject;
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
    end
    else
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      pmHistory.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

end.


