unit ufrmCustomerSalesReworkReport;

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
  Vcl.ImgList, cxImageList, cxBlobEdit, cxMemo, cxCheckBox, dxPSImgLnk,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmCustomerSalesReworkReport = class(TPCTSecureForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdRework: TcxGrid;
    tvRework: TcxGridDBTableView;
    lvRework: TcxGridLevel;
    tvReworkID: TcxGridDBColumn;
    tvReworkwonum: TcxGridDBColumn;
    tvReworkMainDepartment: TcxGridDBColumn;
    tvReworkMainItem: TcxGridDBColumn;
    tvReworkSpecificItem: TcxGridDBColumn;
    tvReworkMainError: TcxGridDBColumn;
    tvReworkErrorCost: TcxGridDBColumn;
    tvReworkErrorDocLink: TcxGridDBColumn;
    tvReworkLoginDate: TcxGridDBColumn;
    tvReworkLoginBy: TcxGridDBColumn;
    tvReworkLastChangeDate: TcxGridDBColumn;
    tvReworkLastChangeBy: TcxGridDBColumn;
    tvReworkjobnum: TcxGridDBColumn;
    tvReworkpart: TcxGridDBColumn;
    tvReworkRptdByDept: TcxGridDBColumn;
    tvReworkRptdBySubDept: TcxGridDBColumn;
    tvReworkContractor: TcxGridDBColumn;
    tvReworkSales_Initial: TcxGridDBColumn;
    tvReworkJob_Location: TcxGridDBColumn;
    tvReworkJob_Name: TcxGridDBColumn;
    tvReworkworkorderDocLink: TcxGridDBColumn;
    tvReworkGreenFolderDocLink: TcxGridDBColumn;
    tvReworkReviewCompleteDate: TcxGridDBColumn;
    tvReworkErrorEntryCompleteDate: TcxGridDBColumn;
    tvReworkSubDept: TcxGridDBColumn;
    tvReworkJobsDocLink: TcxGridDBColumn;
    tvReworkpcJobDataID: TcxGridDBColumn;
    tvReworkStage: TcxGridDBColumn;
    tvReworkErrorEntryCompletedBy: TcxGridDBColumn;
    tvReworkSubDeptCompleteDate: TcxGridDBColumn;
    tvReworkReviewCompletedBy: TcxGridDBColumn;
    tvReworkErrorCompleteDate: TcxGridDBColumn;
    tvReworkErrorCompletedBy: TcxGridDBColumn;
    tvReworkVendorName: TcxGridDBColumn;
    tvReworkVendorCommonCause: TcxGridDBColumn;
    tvReworkAwarenessCompleteby: TcxGridDBColumn;
    tvReworkAwarnessCompleteDate: TcxGridDBColumn;
    tvReworkwoRegion: TcxGridDBColumn;
    tvReworkDepartment: TcxGridDBColumn;
    tvReworkErrorComments: TcxGridDBColumn;
    tvReworkFinalized_Sales: TcxGridDBColumn;
    tvReworkFinalized_Sales_Amount: TcxGridDBColumn;
    tvReworkActionTaken: TcxGridDBColumn;
    tvReworkTheStoryComments: TcxGridDBColumn;
    tvReworkMfg_Start: TcxGridDBColumn;
    tvReworkOwner: TcxGridDBColumn;
    tvReworkSlsAdmin: TcxGridDBColumn;
    tvReworkSlsMaterials: TcxGridDBColumn;
    tvReworkSlsSubTot: TcxGridDBColumn;
    tvReworkMfgAdmin: TcxGridDBColumn;
    tvReworkMfgMaterials: TcxGridDBColumn;
    tvReworkMfgLabor: TcxGridDBColumn;
    tvReworkMfgFinish: TcxGridDBColumn;
    tvReworkMfgSubTot: TcxGridDBColumn;
    tvReworkOSAdmin: TcxGridDBColumn;
    tvReworkOSMaterials: TcxGridDBColumn;
    tvReworkOSLabor: TcxGridDBColumn;
    tvReworkOSFinish: TcxGridDBColumn;
    tvReworkOSDelivery: TcxGridDBColumn;
    tvReworkOSInstall: TcxGridDBColumn;
    tvReworkOSSubTot: TcxGridDBColumn;
    tvReworkErrorTotal: TcxGridDBColumn;
    tvReworkLastUpDate: TcxGridDBColumn;
    tvReworkLastUpDateBy: TcxGridDBColumn;
    tvReworkCommitted_Delivery_Date: TcxGridDBColumn;
    tvReworkwoclass: TcxGridDBColumn;
    tvReworkManager: TcxGridDBColumn;
    tvReworkPunchList: TcxGridDBColumn;
    tvReworkFinish_Type: TcxGridDBColumn;
    tvReworkAwareness: TcxGridDBColumn;
    tvReworkEmployeeID: TcxGridDBColumn;
    tvReworkTeamReview: TcxGridDBColumn;
    tvReworkReassigned: TcxGridDBColumn;
    tvReworkTaskName: TcxGridDBColumn;
    tvReworkInstallCrew: TcxGridDBColumn;
    tvReworkInstallComments: TcxGridDBColumn;
    tvReworkLoginErrorEntryDays: TcxGridDBColumn;
    tvReworkErrorEntrySubDeptDays: TcxGridDBColumn;
    tvReworkSubDeptReviewDays: TcxGridDBColumn;
    tvReworkReviewAwarenessDays: TcxGridDBColumn;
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
    popApplianceShipped: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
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
    procedure tvReworkCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvReworkCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvReworkEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReworkDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvReworkMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure tvReworkDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvReworkMarginStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvReworkIDStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure tvReworkErrorDocLinkGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvReworkDblClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
  private
    { Private declarations }
    HitColumn: Integer;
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
  frmCustomerSalesReworkReport: TfrmCustomerSalesReworkReport;

implementation

uses
  udmCustomerSalesReworkReport, StrUtils, ufrmDateRange, uGridOperations,
  uAssocExec, pctUserClass, uGasBinder, ufrmProgress, udmGasBinder;
  //ufrmErrorDataEntry1;

{$R *.dfm}

// implement a date range
procedure TfrmCustomerSalesReworkReport.btnDateRangeClick(Sender: TObject);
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

procedure TfrmCustomerSalesReworkReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdRework, False, True, True, 'xls');
  end;
end;

procedure TfrmCustomerSalesReworkReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmCustomerSalesReworkReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvRework.GridView));
  btnRefresh.Click;
end;

procedure TfrmCustomerSalesReworkReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;
  WindowState := wsMaximized;

  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';

  TdxVisualRefinements.Reset;
end;

procedure TfrmCustomerSalesReworkReport.FormShow(Sender: TObject);
begin
  inherited;


  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  tvRework.DataController.Filter.BeginUpdate;
  try
    tvRework.DataController.Filter.Root.Clear;
    tvRework.DataController.Filter.Root.AddItem
          (tvReworkSubDept, foEqual, 'Custom Sales','Custom Sales');
  finally
    tvRework.DataController.Filter.Active := True;
    tvRework.DataController.Filter.EndUpdate;
  end;

  cxTabControl1.TabIndex := 3;

  cxTabControl1Change(self);

  SaveGridToRegistry(tvRework);

end;

 procedure TfrmCustomerSalesReworkReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  sSQL : String;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  Self.ShowStatusMsg('Loading finalized view...');
  dxComponentPrinter1Link1.ReportTitle.Text := 'Finalized Sales';
  lvRework.GridView:= tvRework;

  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);

  // Sold - YTD   set grouping based on tab
  if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 5) then
  begin
    tvReworkErrorEntryCompleteDate.GroupIndex := 0;
  end;

  tvReworkErrorEntryCompleteDate.Tag := 0;
  if cxTabControl1.TabIndex = 2 then tvReworkErrorEntryCompleteDate.Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 3 then tvReworkErrorEntryCompleteDate.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 4 then tvReworkErrorEntryCompleteDate.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 5 then tvReworkErrorEntryCompleteDate.Tag := cGroupByYear;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  sSQL :=
  'SELECT * '+
  'FROM CompanyErrorsViewNEW ';

  with dmCustomerSalesReworkReport.qryRework do
  begin
    Close;
    SQL.Clear;
    if (cxtabControl1.TabIndex = 0) then
    begin
      WeekBeginning := StartOfTheWeek(DateOf(Now));
      WeekEnding    := EndOfTheWeek(DateOf(Now));
      sSql := sSql + ' WHERE MainDept = ''Custom Sales'' AND Sales_Initial <> ''PD'' ';
      sSql := sSql + ' AND ((ErrorEntryCompleteDate >= ''' + DateToStr(WeekBeginning) + ''') ';
      sSql := sSql + ' AND (ErrorEntryCompleteDate <= ''' + DateToStr(WeekEnding) + ''')) ';
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    end
    //  last week
    else
    if  (cxtabControl1.TabIndex = 1) then
    begin
      WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
      WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
      sSql := sSql + ' WHERE MainDept = ''Custom Sales'' AND Sales_Initial <> ''PD'' ';
      sSql := sSql + ' AND ((ErrorEntryCompleteDate >= ''' + DateToStr(WeekBeginning) + ''') ';
      sSql := sSql + ' AND (ErrorEntryCompleteDate <= ''' + DateToStr(WeekEnding) + ''')) ';
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    end
    //other views
    else
    begin
      sSql := sSql + ' WHERE MainDept = ''Custom Sales'' AND Sales_Initial <> ''PD'' ';
      sSql := sSql + ' AND ((ErrorEntryCompleteDate >= ''' + DateToStr(YearBeginning) + ''') ';
      sSql := sSql + ' AND (ErrorEntryCompleteDate <= ''' + DateToStr(YearEnding) + ''')) ';
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
    end;
    Sql.Add(sSql);
    Open;

    PCTCollapseAll1.Click;
    Screen.Cursor:= crDefault;
    Self.ShowStatusMsg(' ');
  end;
end;

// return the quarter a date is in
function TfrmCustomerSalesReworkReport.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmCustomerSalesReworkReport.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvRework.GridView);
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

procedure TfrmCustomerSalesReworkReport.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvRework.GridView);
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

procedure TfrmCustomerSalesReworkReport.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvRework.GridView);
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

procedure TfrmCustomerSalesReworkReport.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvRework.GridView);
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

procedure TfrmCustomerSalesReworkReport.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvRework.GridView);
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

procedure TfrmCustomerSalesReworkReport.mitmAboutClick(Sender: TObject);
begin
  inherited;

end;

// return starting month of quarter
function TfrmCustomerSalesReworkReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

procedure TfrmCustomerSalesReworkReport.tvReworkCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomerSalesReworkReport.tvReworkCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvRework.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvRework.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByWeek}) and
         (TcxGridDBTableView(lvRework.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvRework.GridView).Items[I].Caption, AViewInfo.Text) > 0 {=cRangeByMonth}) and
        (TcxGridDBTableView(lvRework.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else
    if (Pos(TcxGridDBTableView(lvRework.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByQuarter}) and
        (TcxGridDBTableView(lvRework.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvRework.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByYear}) and
        (TcxGridDBTableView(lvRework.GridView).Items[I].Tag = cGroupByYear) then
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

procedure TfrmCustomerSalesReworkReport.tvReworkDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvRework.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvRework.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvRework.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else
    if (TcxGridDBTableView(lvRework.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvRework.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvRework.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else
    if (TcxGridDBTableView(lvRework.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvRework.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvRework.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else
    if (TcxGridDBTableView(lvRework.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvRework.GridView).Items[AItemIndex].Tag = cGroupByYear) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvRework.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmCustomerSalesReworkReport.tvReworkDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  procedure CalcFooterSummary;
  var
    V1, V2, AResult: Variant;
    ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    ASummary := lvRework.GridView.DataController.Summary;

    V1 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabCost)];
    V2 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCompCost)];

    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');

  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvRework.GridView = tvRework then Result := tvRework.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    begin
      // year to date view
      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(colCabCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(colCompCost)];
      AResult := 0;
      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmCustomerSalesReworkReport.tvReworkDblClick(Sender: TObject);
//var
//  vRecIdx, vErrorNo: Variant;
//  sPart, sJobNum, sErrorID : String;
//  frmErrorDataEntry1 : TfrmErrorDataEntry1;
begin
  inherited;
//  if tvRework.Controller.SelectedRecordCount < 1 then
//  begin
//    MessageDlg('Please select a record to edit', mtError, [mbOK], 0);
//    Abort;
//  end;
//
//  Screen.Cursor       := crSQLWait;   // cursor wait
//  frmErrorDataEntry1  := TfrmErrorDataEntry1.Create(Self);
//  try
//    frmErrorDataEntry1.sDataEntryMode := 'EDIT';
//    frmErrorDataEntry1.sJobnum      := TcxGridDBTableView(lvRework.GridView).DataController.dataset.FieldValues['Jobnum'];
//    frmErrorDataEntry1.sPart        := TcxGridDBTableView(lvRework.GridView).DataController.dataset.FieldValues['Part'];
//    frmErrorDataEntry1.sErrorID     := TcxGridDBTableView(lvRework.GridView).DataController.dataset.FieldValues['ErrorID'];
//    frmErrorDataEntry1.sCaller := 'GMERRORREPORTING';
//    frmErrorDataEntry1.sDataEntryMode := 'EDIT';
//    frmErrorDataEntry1.ShowModal;
//  finally
//    frmErrorDataEntry1.Release;
//    Screen.Cursor := crDefault;
//  end;
end;

procedure TfrmCustomerSalesReworkReport.tvReworkEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvReworkErrorDocLink then AAllow := True;
  if AItem = tvReworkworkorderDocLink then AAllow := True;
  if AItem = tvReworkGreenFolderDocLink then AAllow := True;
  if AItem = tvReworkJobsDocLink then AAllow := True;
end;

procedure TfrmCustomerSalesReworkReport.tvReworkErrorDocLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> NULL then AText := ExtractFilename(AText);
end;

procedure TfrmCustomerSalesReworkReport.tvReworkIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOne, sTwo, sThree, sFour, sFive : String;
  sGray, sRed, sOrange, sYellow, sBlue, sToday : String;
begin
  inherited;
  sToday := DateToStr(Now);

  with dmCustomerSalesReworkReport.qry do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays < '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ORDER BY CalendarDays DESC ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
  end;

  if (ARecord.Values[tvReworkStage.Index] = ' 1 - Incomplete Error Data Entry (Day 1)') AND (ARecord.Values[tvReworkLoginDate.Index] <= sOne) then AStyle := dmCustomerSalesReworkReport.styRed;
  if (ARecord.Values[tvReworkStage.Index] = ' 2 - Incomplete Sub-Department Assignments (Day 2)') AND (ARecord.Values[tvReworkLoginDate.Index] <= sTwo) then AStyle := dmCustomerSalesReworkReport.styRed;
  if (ARecord.Values[tvReworkStage.Index] = ' 3 - Incomplete Review and Cause Identification (Day 3)') AND (ARecord.Values[tvReworkLoginDate.Index] <= sThree) then AStyle := dmCustomerSalesReworkReport.styRed;
  if (ARecord.Values[tvReworkStage.Index] = ' 4 - Incomplete Building Awareness (Day 4)') AND (ARecord.Values[tvReworkLoginDate.Index] <= sFour) then AStyle := dmCustomerSalesReworkReport.styRed;
end;

procedure TfrmCustomerSalesReworkReport.tvReworkMarginStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CommentsColumn: TcxCustomGridTableItem;
begin
  inherited;
  CommentsColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Comments');

  if (CommentsColumn <> nil) and
     (Length(VarToStr(ARecord.Values[CommentsColumn.Index])) > 0) then
    aStyle := dmCustomerSalesReworkReport.styBold;
end;

procedure TfrmCustomerSalesReworkReport.tvReworkMouseDown(Sender: TObject;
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
        popApplianceShipped.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

function TfrmCustomerSalesReworkReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

function TfrmCustomerSalesReworkReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
