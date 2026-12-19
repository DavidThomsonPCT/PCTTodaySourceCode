unit ufrmEarliestForecast;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTExpandAll,
  PCTCollapseAll, ImgList, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, ToolWin, DB, ADODB, cxStyles, dxSkinsCore,
  DateUtils, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxVariants, cxGridTableView,
  cxGridDBTableView, cxGrid, cxPropertiesStore, cxTextEdit, cxCalendar, strUtils,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxCurrencyEdit, cxMemo, cxGridCustomPopupMenu, cxGridPopupMenu, cxContainer,
  cxLabel, cxPC, cxDBLookupComboBox, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  dxScrollbarAnnotations, cxImageList, cxDateUtils, System.Types,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.StdCtrls, cxButtons,
  Vcl.AppEvnts, System.UITypes, dxCore, cxMaskEdit, cxDropDownEdit, dxUIAClasses;

type
  TfrmEarliestForecast = class(TForm)
    PCTResetGrid1: TPCTResetGrid;
    Images: TImageList;
    qryGrid: TADOQuery;
    dsGrid: TDataSource;
    tvSalesDelivery: TcxGridDBTableView;
    lvSalesDelivery: TcxGridLevel;
    grdSalesDelivery: TcxGrid;
    tvSalesDeliveryjobnum: TcxGridDBColumn;
    tvSalesDeliverypart: TcxGridDBColumn;
    tvSalesDeliverycontractor: TcxGridDBColumn;
    tvSalesDeliveryjob_name: TcxGridDBColumn;
    tvSalesDeliveryjob_location: TcxGridDBColumn;
    tvSalesDeliveryplanned_install_date: TcxGridDBColumn;
    tvSalesDeliveryInstallCrew: TcxGridDBColumn;
    tvSalesDeliverylf_size_final: TcxGridDBColumn;
    tvSalesDeliveryDriver: TcxGridDBColumn;
    tvSalesDeliverycomments: TcxGridDBColumn;
    tvSalesDeliverydelivery_comments: TcxGridDBColumn;
    tvSalesDeliveryInstallComments: TcxGridDBColumn;
    tvSalesDeliveryProjectSuper: TcxGridDBColumn;
    tvSalesDeliveryOfficePhone: TcxGridDBColumn;
    tvSalesDeliveryCellPhone: TcxGridDBColumn;
    tvSalesDeliverysales_Initial: TcxGridDBColumn;
    tvSalesDeliveryRegion: TcxGridDBColumn;
    tvSalesDeliveryFinish_type: TcxGridDBColumn;
    tvSalesDeliveryShipped: TcxGridDBColumn;
    tvSalesDeliveryFinalized_Sales: TcxGridDBColumn;
    tvSalesDeliveryFinalized_Sales_Amount: TcxGridDBColumn;
    tvSalesDeliveryCommittedDeliveryDateWeek: TcxGridDBColumn;
    tvSalesDeliverySite_Ready_Date: TcxGridDBColumn;
    tvSalesDeliveryWood_Type_Final: TcxGridDBColumn;
    tvSalesDeliveryInstalled: TcxGridDBColumn;
    tvSalesDeliverySales_Class: TcxGridDBColumn;
    tvSalesDeliveryJobID: TcxGridDBColumn;
    tvSalesDeliveryID: TcxGridDBColumn;
    tvSalesDeliveryPreBill_Sent: TcxGridDBColumn;
    tvSalesDeliveryJobSiteComments: TcxGridDBColumn;
    tvSalesDeliveryStreet_Num: TcxGridDBColumn;
    tvSalesDeliveryStreet_Name: TcxGridDBColumn;
    tvSalesDeliverySuitePOBox: TcxGridDBColumn;
    tvSalesDeliveryMfg_Start: TcxGridDBColumn;
    tvSalesDeliveryMfg_Days: TcxGridDBColumn;
    tvSalesDeliveryMfg_Complete: TcxGridDBColumn;
    tvSalesDeliveryMfgStage: TcxGridDBColumn;
    tvSalesDeliveryConstruction_Type: TcxGridDBColumn;
    tvSalesDeliveryMiles_From_Shop: TcxGridDBColumn;
    tvSalesDeliveryMasterSchedule_Comment: TcxGridDBColumn;
    tvSalesDeliverypd_DaysStartCommit: TcxGridDBColumn;
    tvSalesDeliveryCommitted_Delivery_Qualifier: TcxGridDBColumn;
    tvSalesDeliveryShipped_Complete: TcxGridDBColumn;
    tvSalesDeliveryMissing_Items: TcxGridDBColumn;
    tvSalesDeliveryMissing_Comments: TcxGridDBColumn;
    tvSalesDeliveryClosed_by_Delivery: TcxGridDBColumn;
    tvSalesDeliveryDelivery_Complete: TcxGridDBColumn;
    tvSalesDeliveryDelivery_Missing_Comments: TcxGridDBColumn;
    tvSalesDeliveryDelivery_Missing_LoggedInBy: TcxGridDBColumn;
    tvSalesDeliveryDelivery_Missing_LoggedInDate: TcxGridDBColumn;
    tvSalesDeliveryClosed_by_Mfg: TcxGridDBColumn;
    tvSalesDeliveryCommitted_CabInstall: TcxGridDBColumn;
    tvSalesDeliveryCustomAmount: TcxGridDBColumn;
    tvSalesDeliveryPDAmount: TcxGridDBColumn;
    tvSalesDeliveryCustomLF: TcxGridDBColumn;
    tvSalesDeliveryPDlf: TcxGridDBColumn;
    tvSalesDeliveryDaysBetween_CommitSite: TcxGridDBColumn;
    tvSalesDeliveryPreSched_Notes: TcxGridDBColumn;
    tvSalesDeliveryPreSched_High: TcxGridDBColumn;
    tvSalesDeliveryGreen_Folder_Completed: TcxGridDBColumn;
    tvSalesDeliveryDaysBetween_GF_CDD: TcxGridDBColumn;
    tvSalesDeliveryConfirmed_FSA: TcxGridDBColumn;
    tvSalesDeliveryConfirmed_LF: TcxGridDBColumn;
    tvSalesDeliveryReschedule_FSA: TcxGridDBColumn;
    tvSalesDeliveryReschedule_LF: TcxGridDBColumn;
    tvSalesDeliveryCommitted_Delivery_Original: TcxGridDBColumn;
    tvSalesDeliveryCommitted_DaysBetween: TcxGridDBColumn;
    tvSalesDeliveryMfg7DaysOut: TcxGridDBColumn;
    tvSalesDeliveryCommittedDeliveryDateDay: TcxGridDBColumn;
    tvSalesDeliveryEarlyAvailDayCount: TcxGridDBColumn;
    tvSalesDeliveryTotalTaskTime: TcxGridDBColumn;
    tvSalesDeliveryStorageToCommit: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    dsReinstate: TDataSource;
    qryReinstate: TADOQuery;
    dsDelivery: TDataSource;
    qryDelivery: TADOQuery;
    dsJobInfo: TDataSource;
    qryJobInfo: TADOQuery;
    dsSiteReady: TDataSource;
    dsCommittedDel: TDataSource;
    qrySiteReady: TADOQuery;
    dsStatusList: TDataSource;
    cxStyleRepository2: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    styRequiredField: TcxStyle;
    qryCommittedDel: TADOQuery;
    qrySearch1: TADOQuery;
    ADOCommand1: TADOCommand;
    qryOriginalCommit: TADOQuery;
    dsOriginalCommit: TDataSource;
    qryMainReason: TADOQuery;
    dsMainReason: TDataSource;
    qrySubReason: TADOQuery;
    dsSubReason: TDataSource;
    dsworkordernote: TDataSource;
    qryworkordernote: TADOQuery;
    SaveDialog1: TSaveDialog;
    cxStyle3: TcxStyle;
    cxGrayText: TcxStyle;
    cxStyle4: TcxStyle;
    dsMasterHistory: TDataSource;
    qryMasterHistory: TADOQuery;
    cxStyle5: TcxStyle;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxStyle6: TcxStyle;
    cxRed: TcxStyle;
    cxGreen: TcxStyle;
    cxClear: TcxStyle;
    dsDelStatus: TDataSource;
    qryDelStatus: TADOQuery;
    spProductionDaysBetween: TADOStoredProc;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    qryStatusList: TADOQuery;
    styYellow: TcxStyle;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid2: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton5: TToolButton;
    btnExport: TToolButton;
    ToolButton9: TToolButton;
    btnDateRange: TToolButton;
    ToolButton6: TToolButton;
    qryPullUpCount: TADODataSet;
    Label1: TLabel;
    edtBalanceDate: TcxDateEdit;
    lblDateRange: TcxLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvSalesDeliveryCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvSalesDeliveryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSalesDeliveryCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure btnExportClick(Sender: TObject);
    procedure gvDeliveryFinal_Total_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnDateRangeClick(Sender: TObject);
    procedure CalculateDates;
    function WeekOfYear(ADate : TDateTime) : word;
    procedure gvDeliveryForecastCommitted_Delivery_QualifierPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvSalesDeliveryDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvSalesDeliveryMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure tvSalesDeliverySite_Ready_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesDeliveryEarlyAvailDayCountStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesDeliveryMfg7DaysOutStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesDeliveryCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure edtBalanceDatePropertiesChange(Sender: TObject);
    procedure PCTResetGrid2Click(Sender: TObject);
    procedure edtBalanceDatePropertiesCloseUp(Sender: TObject);
    procedure edtBalanceDateKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    HitColumn: Integer;
    FStartDate: String;
  public
    { Public declarations }
//    dtNewDateOut: TDateTime;
//    qryPost: TADOQuery;
//    FieldA, sJobNumFull, sJobID, sStreetNum, sStreetName, sLocation, sReinstateID, sClass : String;
//    sContractor, sReady, sStart, sDelivery, sInstall : string;
//    dtLastChangeDateSR: TDateTime;
//    dtLastChangeDateCD: TDateTime;
//    bLoadAllRecords, bDriver : boolean;
    YearBeginning, YearEnding: TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure GetReportData(const aStartDate: String);
    property StartDate: String read FStartDate write FStartDate;
  end;

const
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

var
  frmEarliestForecast: TfrmEarliestForecast;

implementation

uses udmGasBinder, ugasbinder, uGridOperations, ufrmDateRange,
     uVersioning, cxGridExportLink, ufrmJobInfo, udmDeliveryForecast,
     ufrmPreSchedNotes;

{$R *.dfm}

procedure TfrmEarliestForecast.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
end;

procedure TfrmEarliestForecast.CalculateDates;
begin
  spProductionDaysBetween.ExecProc;
end;

procedure TfrmEarliestForecast.edtBalanceDateKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Screen.Cursor := crSQLWait;
    tvSalesDelivery.DataController.Filter.BeginUpdate;
    if Length(VarToStr(edtBalanceDate.EditingValue)) = 0 then
    begin
      PCTResetGrid2.Click;
    end
    else
    begin
      try
        tvSalesDelivery.DataController.Filter.Root.Clear;
        tvSalesDelivery.DataController.Filter.Root.AddItem(tvSalesDeliveryShipped, foEqual, NULL,'Blank');
        tvSalesDelivery.DataController.Filter.Root.AddItem
          (tvSalesDeliveryCommittedDeliveryDateDay, foGreaterEqual, edtBalanceDate.EditingValue, DateToStr(edtBalanceDate.EditingValue));
        tvSalesDelivery.DataController.Filter.Root.AddItem
          (tvSalesDeliveryMfg7DaysOut, foLessEqual, edtBalanceDate.EditingValue, DateToStr(edtBalanceDate.EditingValue));
      finally
        tvSalesDelivery.DataController.Filter.Active := True;
      end;
    end;
    tvSalesDelivery.DataController.Filter.EndUpdate;
    GetReportData(DateToStr(edtBalanceDate.EditingValue));
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmEarliestForecast.edtBalanceDatePropertiesChange(Sender: TObject);
begin
//  tvSalesDelivery.DataController.Filter.BeginUpdate;
//  if Length(VarToStr(edtBalanceDate.EditingValue)) = 0 then
//  begin
//    PCTResetGrid2.Click;
//  end
//  else
//  begin
//    try
//      tvSalesDelivery.DataController.Filter.Root.Clear;
//      tvSalesDelivery.DataController.Filter.Root.AddItem(tvSalesDeliveryShipped, foEqual, NULL,'Blank');
//      tvSalesDelivery.DataController.Filter.Root.AddItem
//        (tvSalesDeliveryCommittedDeliveryDateDay, foGreaterEqual, edtBalanceDate.EditingValue, DateToStr(edtBalanceDate.EditingValue));
//      tvSalesDelivery.DataController.Filter.Root.AddItem
//        (tvSalesDeliveryMfg7DaysOut, foLessEqual, edtBalanceDate.EditingValue, DateToStr(edtBalanceDate.EditingValue));
//    finally
//      tvSalesDelivery.DataController.Filter.Active := True;
//    end;
//  end;
//  tvSalesDelivery.DataController.Filter.EndUpdate;
end;

procedure TfrmEarliestForecast.edtBalanceDatePropertiesCloseUp(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;
  tvSalesDelivery.DataController.Filter.BeginUpdate;
  if Length(VarToStr(edtBalanceDate.EditingValue)) = 0 then
  begin
    PCTResetGrid2.Click;
  end
  else
  begin
    try
      tvSalesDelivery.DataController.Filter.Root.Clear;
      tvSalesDelivery.DataController.Filter.Root.AddItem(tvSalesDeliveryShipped, foEqual, NULL,'Blank');
      tvSalesDelivery.DataController.Filter.Root.AddItem
        (tvSalesDeliveryCommittedDeliveryDateDay, foGreaterEqual, edtBalanceDate.EditingValue, DateToStr(edtBalanceDate.EditingValue));
      tvSalesDelivery.DataController.Filter.Root.AddItem
        (tvSalesDeliveryMfg7DaysOut, foLessEqual, edtBalanceDate.EditingValue, DateToStr(edtBalanceDate.EditingValue));
    finally
      tvSalesDelivery.DataController.Filter.Active := True;
    end;
  end;
  tvSalesDelivery.DataController.Filter.EndUpdate;
  GetReportData(DateToStr(edtBalanceDate.EditingValue));
  Screen.Cursor := crDefault;
end;

function TfrmEarliestForecast.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmEarliestForecast.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  qryDelStatus.Open;

  Screen.Cursor := crHourglass;
  CalculateDates;

  tvSalesDeliveryCustomAmount.Visible := False;
  tvSalesDeliveryCustomLF.Visible := False;
  tvSalesDeliveryPDAmount.Visible := False;
  tvSalesDeliveryPDlf.Visible := False;
  tvSalesDeliveryConfirmed_FSA.Visible := True;
  tvSalesDeliveryConfirmed_LF.Visible := True;
  tvSalesDeliveryReschedule_FSA.Visible := True;
  tvSalesDeliveryReschedule_LF.Visible := True;

  tvSalesDelivery.DataController.Filter.BeginUpdate;
  try
    tvSalesDelivery.DataController.Filter.Root.Clear;
    tvSalesDelivery.DataController.Filter.Root.AddItem(tvSalesDeliveryShipped, foEqual, NULL,'Blank');
    tvSalesDelivery.DataController.Filter.Root.AddItem(tvSalesDeliveryCommittedDeliveryDateDay, foGreaterEqual, FStartDate, FStartDate);
    tvSalesDelivery.DataController.Filter.Root.AddItem(tvSalesDeliveryMfg7DaysOut, foLessEqual, FStartDate,FStartDate);
  finally
    tvSalesDelivery.DataController.Filter.Active := True;
  end;
  tvSalesDelivery.DataController.Filter.EndUpdate;
  SaveGridToRegistry(tvSalesDelivery);
//  edtBalanceDate.Date := StrToDate(FStartDate);
//  GetReportData(FStartDate);
  tvSalesDelivery.DataController.Groups.FullCollapse;
  Screen.Cursor := crDefault;
end;

function TfrmEarliestForecast.GetDateQuarterValue(ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  sQtr := '';
  iQtr := -1;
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

procedure TfrmEarliestForecast.GetReportData(const aStartDate: String);
begin
  with frmEarliestForecast.qryGrid do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT * '+
      '	,FORMAT(DATEPART(YEAR,Committed_Delivery_Date),''0000'')+'' #''+FORMAT(DATEPART(wk,Committed_Delivery_Date),''00'') + '' Week ending: ''+  '+
      '		CONVERT(VARCHAR(10),DATEADD(wk, 1, DATEADD(DAY, 1-DATEPART(WEEKDAY, Committed_Delivery_Date), DATEDIFF(dd, 0, Committed_Delivery_Date))),101) '+
      '		 AS CommittedDeliveryDateWeek '+
      '	, CONVERT(VARCHAR(10),DATEADD(wk, 1, DATEADD(DAY, 1-DATEPART(WEEKDAY, CASE WHEN Mfg_7_DaysOut > Site_Ready_Date THEN Mfg_7_DaysOut ELSE Site_Ready_Date END), DATEDIFF(dd, 0, CASE WHEN Mfg_7_DaysOut > Site_Ready_Date THEN Mfg_7_DaysOut ELSE Site_Ready_Date END))),101) '+
		       'AS EarliestDelvDateWeek '+
      '	,CASE WHEN Mfg_7_DaysOut > Site_Ready_Date THEN Mfg_7_DaysOut ELSE Site_Ready_Date END AS EarliestDelvDate '+
      '	,(SELECT COUNT(*) - 1 '+
      '	  FROM vWorkDays '+
      '	  WHERE CalendarDays BETWEEN '+
      '		CASE WHEN Mfg_7_DaysOut > Site_Ready_Date THEN Mfg_7_DaysOut '+
      '		  ELSE Site_Ready_Date '+
      '		END AND Committed_Delivery_Date) AS EarlyAvailDayCount '+
      'FROM DelInstView '+
      'WHERE Committed_Delivery_Date >= ''' + aStartDate + ''' ');
    Open;
  end;
end;

procedure TfrmEarliestForecast.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  CurrentView:= TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView);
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

procedure TfrmEarliestForecast.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  CurrentView:= TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView);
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

procedure TfrmEarliestForecast.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  CurrentView:= TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView);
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

procedure TfrmEarliestForecast.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  CurrentView:= TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView);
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

procedure TfrmEarliestForecast.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  CurrentView:= TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView);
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

procedure TfrmEarliestForecast.btnDateRangeClick(Sender: TObject);
begin
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    with frmDateRange do
    begin
      Top:= btnDateRange.Top + 20;
      Left:= btnDateRange.Left + btnDateRange.Width;
    end;

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      GetReportData(DateToStr(YearBeginning));
    end;
  finally
    FreeAndNil(frmDateRange);
  end;
end;

procedure TfrmEarliestForecast.btnExportClick(Sender: TObject);
begin
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdSalesDelivery, False, True, True, 'xls');
  end;
end;

procedure TfrmEarliestForecast.gvDeliveryForecastCommitted_Delivery_QualifierPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  tvSalesDelivery.DataController.DataSet.FieldValues['Committed_Delivery_Qualifier'] := DisplayValue;
  tvSalesDelivery.DataController.DataSet.Post;
  try
    qryGrid.DisableControls;
    qryGrid.Close;
    qryGrid.Open;
  finally
    qryGrid.EnableControls;
  end;
end;

procedure TfrmEarliestForecast.PCTResetGrid2Click(Sender: TObject);
begin
  edtBalanceDate.Clear;
end;

procedure TfrmEarliestForecast.tvSalesDeliveryCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmPreSchedNotes: TfrmPreSchedNotes;
  iRecordID : integer;
  sJobID, sContractor,sReady, sStart, sDelivery,sInstall: String;
begin
  Screen.Cursor := crHourGlass;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
  if AHitTest is TcxGridRecordHitTest then
  begin
    iRecordID   := tvSalesDelivery.Controller.SelectedRecords[0].RecordIndex;
    sJobID      := tvSalesDelivery.DataController.GetValue(iRecordID, tvSalesDeliveryJobID.Index);
    sContractor := tvSalesDelivery.DataController.GetValue(iRecordID, tvSalesDeliverycontractor.Index);
    sReady      := VarToStr(tvSalesDelivery.DataController.GetValue(iRecordID, tvSalesDeliverySite_Ready_Date.Index));
    sStart      := VarToStr(tvSalesDelivery.DataController.GetValue(iRecordID, tvSalesDeliveryMfg_Start.Index));
    sDelivery   := VarToStr(tvSalesDelivery.DataController.GetValue(iRecordID, tvSalesDeliveryCommittedDeliveryDateDay.Index));
    sInstall    := VarToStr(tvSalesDelivery.DataController.GetValue(iRecordID, tvSalesDeliveryplanned_install_date.Index));

    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if (AColumn.DataBinding.FieldName = 'PreSched_Notes') then
    begin
      frmPreSchedNotes := TfrmPreSchedNotes.Create(Self);
      try
        frmPreSchedNotes.JobID := StrToIntDef(sJobID,0);
        frmPreSchedNotes.ShowModal;
      finally
        frmPreSchedNotes.Release;
      end;
    end
    else
    begin
      try
        if frmJobInfo = nil then Application.CreateForm(TfrmJobInfo, frmJobInfo);
        with frmJobInfo do
        begin
          frmJobInfo.JobID      := StrTointDef(sJobID,0);
          frmJobInfo.sContractor := sContractor;
          frmJobInfo.sReady      := sReady;
          frmJobInfo.sStart      := sStart;
          frmJobInfo.sDelivery   := sDelivery;
          frmJobInfo.sInstall    := sInstall;
          frmJobInfo.ShowModal;
          end;
        finally
          FreeAndNil(frmJobInfo);
      end;
    end;
  end;
  qryGrid.Close;
  qryGrid.Open;
  PCTExpandAll1.Click;
  tvSalesDelivery.DataController.GotoFirst;
  Screen.Cursor := crDefault;
end;

procedure TfrmEarliestForecast.tvSalesDeliveryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmEarliestForecast.tvSalesDeliveryCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' +
         DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I]))) + ' Week #' +
          IntToStr(WeekOfYear(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I]))))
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

function TfrmEarliestForecast.WeekOfYear(ADate : TDateTime) : word;
var
  day : word;
  month : word;
  year : word;
  FirstOfYear : TDateTime;
begin
  DecodeDate(ADate, year, month, day);
  FirstOfYear := EncodeDate(year, 1, 1);
  Result := Trunc(ADate - FirstOfYear) div 7 + 1;
end;

procedure TfrmEarliestForecast.tvSalesDeliveryDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
    //group by week
  if (TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdSalesDelivery.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmEarliestForecast.tvSalesDeliveryEarlyAvailDayCountStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  scellValue: String;
  iCellValue: integer;
begin
  scellValue := VarToStr(ARecord.Values[Aitem.Index]);
  iCellValue := StrToINtDef(sCellValue, 0);
  if iCellValue > 0 then aStyle := styYellow;
end;

procedure TfrmEarliestForecast.tvSalesDeliveryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmEarliestForecast.tvSalesDeliveryMfg7DaysOutStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  EarlyColumn: TcxCustomGridTableItem;
  scellValue: String;
  iCellValue: integer;
begin
  EarlyColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('EarlyAvailDayCount');

  scellValue := VarToStr(ARecord.Values[EarlyColumn.Index]);
  iCellValue := StrToINtDef(sCellValue, 0);
  if iCellValue > 0 then aStyle := styYellow;
end;

procedure TfrmEarliestForecast.tvSalesDeliveryMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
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

procedure TfrmEarliestForecast.tvSalesDeliverySite_Ready_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sHigh : String;
begin
  sHigh := VarToStr(ARecord.Values[tvSalesDeliveryPreSched_High.Index]);
  if sHigh = 'Red'    then AStyle := cxRed;
  if sHigh = 'Green'  then AStyle := cxGreen;
  if sHigh = 'Clear'  then AStyle := cxClear;
end;

procedure TfrmEarliestForecast.gvDeliveryFinal_Total_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

function TfrmEarliestForecast.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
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

end.


