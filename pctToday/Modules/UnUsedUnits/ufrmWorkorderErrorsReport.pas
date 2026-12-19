unit ufrmWorkorderErrorsReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxPSCore, dxPScxCommon, ImgList, DB, ADODB, cxDateUtils,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxPC, ComCtrls, ToolWin,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, DateUtils, cxCustomData,
  cxVariants, cxCalendar, cxGraphics, cxContainer,  cxEdit, cxLabel, 
  dxPScxGrid6Lnk, cxStyles, dxSkinsCore, dxSkinsDefaultPainters, 
  dxSkinscxPCPainter, cxFilter, cxData, cxDataStorage, cxDBData, cxCurrencyEdit, 
  cxCalc, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, 
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, ugasBinder, 
  upctSecureForm, cxTextEdit, cxGridExportLink, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, uGridOperations,
  cxMemo, cxDBLookupComboBox, cxHyperLinkEdit, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinSilver, dxSkinStardust,
  dxSkinSummer2008, dxSkinValentine, dxSkinXmas2008Blue, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSpringTime;

type
  TfrmWorkorderErrorsReport = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    imgLstButtonGlyphs: TImageList;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnResetFilters: TToolButton;
    ToolButton4: TToolButton;
    btnPrint: TToolButton;
    btnPreview: TToolButton;
    btnConfigureReport: TToolButton;
    btnPageSetup: TToolButton;
    ToolButton9: TToolButton;
    btnCollapseAll: TToolButton;
    btnExpandAll: TToolButton;
    ToolButton2: TToolButton;
    btnDateRange: TToolButton;
    btnExport: TToolButton;
    ToolButton3: TToolButton;
    lblDateRange: TcxLabel;
    cxTabControl1: TcxTabControl;
    grdReport: TcxGrid;
    Level1: TcxGridLevel;
    grdReportCurrentWeek: TcxGridDBTableView;
    grdReportYearToDate: TcxGridDBTableView;
    grdReportYearToDateID: TcxGridDBColumn;
    grdReportYearToDatewonum: TcxGridDBColumn;
    grdReportYearToDatewoClass: TcxGridDBColumn;
    grdReportYearToDateErrorCode: TcxGridDBColumn;
    grdReportYearToDateErrorDept: TcxGridDBColumn;
    grdReportYearToDateSubCategory: TcxGridDBColumn;
    grdReportYearToDateProblemCode: TcxGridDBColumn;
    grdReportYearToDateErrorCost: TcxGridDBColumn;
    grdReportYearToDateLinkToPDF: TcxGridDBColumn;
    grdReportYearToDateComments: TcxGridDBColumn;
    grdReportYearToDateLoginDate: TcxGridDBColumn;
    grdReportYearToDateLoginBy: TcxGridDBColumn;
    grdReportYearToDateLastChangeDate: TcxGridDBColumn;
    grdReportYearToDateLastChangeBy: TcxGridDBColumn;
    SaveDialog1: TSaveDialog;
    grdReportCurrentWeekID: TcxGridDBColumn;
    grdReportCurrentWeekwonum: TcxGridDBColumn;
    grdReportCurrentWeekwoClass: TcxGridDBColumn;
    grdReportCurrentWeekErrorCode: TcxGridDBColumn;
    grdReportCurrentWeekErrorDept: TcxGridDBColumn;
    grdReportCurrentWeekSubCategory: TcxGridDBColumn;
    grdReportCurrentWeekProblemCode: TcxGridDBColumn;
    grdReportCurrentWeekErrorCost: TcxGridDBColumn;
    grdReportCurrentWeekLinkToPDF: TcxGridDBColumn;
    grdReportCurrentWeekComments: TcxGridDBColumn;
    grdReportCurrentWeekLoginDate: TcxGridDBColumn;
    grdReportCurrentWeekLoginBy: TcxGridDBColumn;
    grdReportCurrentWeekLastChangeDate: TcxGridDBColumn;
    grdReportCurrentWeekLastChangeBy: TcxGridDBColumn;
    grdReportYearToDateWorkorderDate: TcxGridDBColumn;
    grdReportCurrentWeekWorkorderDate: TcxGridDBColumn;
    grdReportLastWeek: TcxGridDBTableView;
    grdReportLastWeekID: TcxGridDBColumn;
    grdReportLastWeekLoginDate: TcxGridDBColumn;
    grdReportLastWeekLoginBy: TcxGridDBColumn;
    grdReportLastWeekwonum: TcxGridDBColumn;
    grdReportLastWeekErrorCode: TcxGridDBColumn;
    grdReportLastWeekErrorDept: TcxGridDBColumn;
    grdReportLastWeekSubCategory: TcxGridDBColumn;
    grdReportLastWeekProblemCode: TcxGridDBColumn;
    grdReportLastWeekErrorCost: TcxGridDBColumn;
    grdReportLastWeekLinkToPDF: TcxGridDBColumn;
    grdReportLastWeekComments: TcxGridDBColumn;
    grdReportLastWeekLastChangeDate: TcxGridDBColumn;
    grdReportLastWeekLastChangeBy: TcxGridDBColumn;
    grdReportLastWeekWorkorderDate: TcxGridDBColumn;
    grdReportCurrentWeekcontractor: TcxGridDBColumn;
    grdReportCurrentWeekjobnum: TcxGridDBColumn;
    grdReportCurrentWeekpart: TcxGridDBColumn;
    grdReportCurrentWeekwoCity: TcxGridDBColumn;
    grdReportCurrentWeeksales_initial: TcxGridDBColumn;
    grdReportCurrentWeekwoCreatedby: TcxGridDBColumn;
    grdReportCurrentWeekwoBy: TcxGridDBColumn;
    grdReportCurrentWeekwoRegion: TcxGridDBColumn;
    grdReportLastWeekcontractor: TcxGridDBColumn;
    grdReportLastWeekjobnum: TcxGridDBColumn;
    grdReportLastWeekpart: TcxGridDBColumn;
    grdReportLastWeekwoCity: TcxGridDBColumn;
    grdReportLastWeeksales_initial: TcxGridDBColumn;
    grdReportLastWeekwoCreatedby: TcxGridDBColumn;
    grdReportLastWeekwoBy: TcxGridDBColumn;
    grdReportYearToDatecontractor: TcxGridDBColumn;
    grdReportYearToDatejobnum: TcxGridDBColumn;
    grdReportYearToDatepart: TcxGridDBColumn;
    grdReportYearToDatewoCity: TcxGridDBColumn;
    grdReportYearToDatesales_initial: TcxGridDBColumn;
    grdReportYearToDatewoCreatedby: TcxGridDBColumn;
    grdReportYearToDatewoBy: TcxGridDBColumn;
    grdReportYearToDatewoRegion: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure DataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure grdReportYearToDateCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure CustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure grdReportYearToDateDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnConfigureReportClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure grdReportYearToDateDblClick(Sender: TObject);
    procedure btnExpandAllClick(Sender: TObject);
    procedure btnCollapseAllClick(Sender: TObject);
    procedure grdReportYearToDateLinkToPDFGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure grdReportYearToDateLinkToPDFPropertiesStartClick(Sender: TObject);
    procedure grdReportYearToDateEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure grdReportLastWeekLinkToPDFGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    { Private declarations }
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;    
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
  cGroupByDepartment  = 6;

var
  frmWorkorderErrorsReport: TfrmWorkorderErrorsReport;

implementation
uses ufrmWorkorder,  ufrmDateRange, udmADOMPCS, uAssocExec,
     udmErrors, ufrmJobErrorsList, ufrmWoDataEntry;

{$R *.dfm}


// create form
procedure TfrmWorkorderErrorsReport.FormCreate(Sender: TObject);
begin
  FormRev := '0.9b';
  inherited;
  
  WindowState := wsMaximized;
  if dmErrors = nil then
    dmErrors := TdmErrors.Create(Self);
end;

// show form
procedure TfrmWorkorderErrorsReport.FormShow(Sender: TObject);
begin
  inherited;
  AppLog.Msg := 'ENTER frmWorkorderErrorsReport.FormShow()';

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 
                          'End Date: 12/31/' + IntToStr(YearOf(Now));

  // open lookup tables
  with dmErrors do begin
//    tblErrDeptCode.Filtered := False;
//    tblErrDeptCode.Open;
//    tblErrDeptCategory.Filtered := False;
//    tblErrDeptCategory.Open;
//    tblErrorCategories.Filtered := False;
//    tblErrorCategories.Open;
//    tblERrorCodes.Filtered := False;
//    tblErrorCodes.Open;
//    tblErrorCodeview.Filtered := False;
//    tblErrorCodeView.Open;
    with qryWORegions do begin
      sql.Clear;
      sql.Add('Select * from WORegions');
      qryWORegions.Open;
    end;
  end;  
                            
  cxTabControl1Change(Self);
end;

// handle user tab change 
procedure TfrmWorkorderErrorsReport.cxTabControl1Change(Sender: TObject);
var WeekBeginning, WeekEnding: TDateTime;
    i: Integer;
    j: Integer;
    sSQLString: String;
begin
  AppLog.Msg := 'ENTER frmWorkorderErrorsReport.cxTabControl1Change()';
  inherited;
  AppLog.Msg := '  EXIT inherit pctSecureForm';
  btnDateRange.Enabled := False;

  // current week view
  if cxTabControl1.TabIndex = 0 then begin
    AppLog.Msg := ' ENTER cxTabControl1.TabIndex = 1 CurrentWeekGridView'; 
    WeekBeginning := (DateOf(Now));  // date in this week
    WeekEnding    := (DateOf(Now));  //       "
    i:= 0; j:= 0; 
    //move forward to sunday
    while DayOfTheWeek(WeekEnding + i ) <> 7 do inc(i);       
    //move backward to last sunday.   
    while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);               
  
    // execute query
    with dmErrors.qryWOErrors do begin
      Close;
      SQL.Clear;        
      sSQLString :=  'SELECT * from CompanyErrorsView' +
                     ' WHERE ((LoginDate > = ''' + DateToStr(WeekBeginning -j) + ''') ' +
                     ' AND (LoginDate <= ''' + DateToStr(WeekEnding + i )  + ''')) ';

//        'SELECT     CompanyErrors.ErrorID, CompanyErrors.LoginDate, CompanyErrors.LoginBy, CompanyErrors.wonum, CompanyErrors.woClass, ' +
//                      'CompanyErrors.ErrorCode, CompanyErrors.ErrorDept, CompanyErrors.SubCategory, CompanyErrors.ProblemCode, CompanyErrors.ErrorCost, ' +
//                      'CompanyErrors.LinkToPDF, CompanyErrors.Comments, CompanyErrors.LastChangeDate, CompanyErrors.LastChangeBy, ' +
//                      'workorder_view.wologgedin AS WorkorderDate, workorder_view.contractor,workorder_view.jobnum, workorder_view.part, workorder_view.woCity, ' +
//                      'workorder_view.sales_initial, workorder_view.woCreatedby, workorder_view.woBy, workorder_view.woRegion ' +
//        'FROM   CompanyErrors INNER JOIN ' +
//        '       workorder_view ON CompanyErrors.wonum = workorder_view.wonum         ' +
//        ' WHERE ((Workorder_view.woLoggedIn >= ''' + DateToStr(WeekBeginning -j) + ''') ' +
//        ' AND    (Workorder_view.woLoggedIn <= ''' + DateToStr(WeekEnding + i )  + ''')) ';
      SQL.Add(sSQLString);
      Open;  
    end;
    // custom settings
    grdReportCurrentWeekWorkorderDate.Tag := 0;
//    grdReportCurrentWeekWorkorderDate.GroupIndex := -1;
//    grdReportCurrentWeekErrorCost.SortIndex      := 0;
//    grdReportCurrentWeekErrorCost.SortOrder      := soDescending;
    // display grid
    Level1.GridView := grdReportCurrentWeek;
    SaveGridToRegistry(grdReportCurrentWeek);
    btnCollapseAll.Click;
    AppLog.Msg := ' EXIT cxTabControl1.TabIndex = 1 CurrentWeekGridView'; 
  end // end current week view
  
  // Last Week view
  else if cxTabControl1.TabIndex = 1 then begin
    AppLog.Msg := ' ENTER cxTabControl1.TabIndex = 1 LastWeekGridView';    
    WeekBeginning := (DateOf(Now - 7));   // somewhere in last week.
    WeekEnding    := (DateOf(Now - 7));   //           "
    i:= 0; j:= 0;
    //move forward to sunday  
    while DayOfTheWeek(WeekEnding + i ) <> 7 do inc(i); //move forward to sunday
    //move backward to last sunday.   
    while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j); //move backward to sunday.
      
    // execute query
    with dmErrors.qryWOErrors do begin
      Close;
      SQL.Clear;
      sSQLString :=  'SELECT * from CompanyErrorsView' +
                     ' WHERE ((LoginDate > = ''' + DateToStr(WeekBeginning -j) + ''') ' +
                     ' AND (LoginDate <= ''' + DateToStr(WeekEnding + i )  + ''')) ';
//      sSQLString := 
//        'SELECT     CompanyErrors.ErrorID, CompanyErrors.LoginDate, CompanyErrors.LoginBy, CompanyErrors.wonum, CompanyErrors.woClass, ' +
//                      'CompanyErrors.ErrorCode, CompanyErrors.ErrorDept, CompanyErrors.SubCategory, CompanyErrors.ProblemCode, CompanyErrors.ErrorCost, ' +
//                      'CompanyErrors.LinkToPDF, CompanyErrors.Comments, CompanyErrors.LastChangeDate, CompanyErrors.LastChangeBy, ' +
//                      'workorder_view.wologgedin AS WorkorderDate, workorder_view.contractor,workorder_view.jobnum, workorder_view.part, workorder_view.woCity, ' +
//                      'workorder_view.sales_initial, workorder_view.woCreatedby, workorder_view.woBy, workorder_view.woRegion ' +
//        ' FROM   CompanyErrors INNER JOIN ' +
//        '       workorder_view ON CompanyErrors.wonum = workorder_view.wonum         ' +
//        ' WHERE ((Workorder_view.woLoggedIn >= ''' + DateToStr(WeekBeginning -j) + ''') ' +
//        ' AND    (Workorder_view.woLoggedIn <= ''' + DateToStr(WeekEnding + i )  + ''')) ';
      SQL.Add(sSQLString);
      Open;  
    end;
    // custom settings
    grdReportLastWeekWorkorderDate.Tag := 0;
//    grdReportLastWeekWorkorderDate.GroupIndex := -1;
//    grdReportLastWeekErrorCost.SortIndex      := 0;
//    grdReportLastWeekErrorCost.SortOrder      := soDescending;    
    // display grid
    Level1.GridView := grdReportLastWeek;
    SaveGridToRegistry(grdReportLastWeek);
    btnCollapseAll.Click;
    AppLog.Msg := ' EXIT cxTabControl1.TabIndex = 1 LastWeekGridView';  
  end // end last week view
    
  // year to date by week,month,quarter,year
  else if (cxTabControl1.TabIndex >= 2) or (cxTabControl1.TabIndex <= 5) then begin
    AppLog.Msg := ' ENTER cxTabControl1.TabIndex = 1 DateRange By Group';
    btnDateRange.Enabled := True;
    // defaults
    grdReportYearToDateWorkorderDate.GroupIndex := 0;
    grdReportYearToDateErrorDept.GroupIndex     := 1;
    grdReportYearToDateSubCategory.GroupIndex   := -1;
    grdReportYearToDateErrorCost.SortIndex      := 0;
    grdReportYearToDateErrorCost.SortOrder      := soDescending;    

    // custom report settings    
    if cxTabControl1.TabIndex = 2 then      // group by week 
      grdReportYearToDateWorkorderDate.Tag := cGroupByWeek                                          
    else if cxTabControl1.TabIndex = 3 then // group by month
      grdReportYearToDateWorkorderDate.Tag := cGroupByMonth    
    else if cxTabControl1.TabIndex = 4 then // group by quarter 
      grdReportYearToDateWorkorderDate.Tag := cGroupByQuarter   
    else if cxTabControl1.TabIndex = 5 then // group by quarteryear 
      grdReportYearToDateWorkorderDate.Tag := cGroupByYear
    else if cxTabControl1.TabIndex = 6 then begin // group by market  
      grdReportYearToDateErrorDept.Tag := cGroupByDepartment;
      grdReportYearToDateWorkorderDate.GroupIndex := -1;
      grdReportYearToDateErrorDept.GroupIndex     := 0;
      grdReportYearToDateSubCategory.GroupIndex   := 1;
      grdReportYearToDateErrorCost.SortIndex      := 0;
      grdReportYearToDateErrorCost.SortOrder      := soDescending;         
    end;

    // execute query
    with dmErrors.qryWOErrors do begin
      Close;
      SQL.Clear;
      sSQLString :=  'SELECT * from CompanyErrorsView' +
                     ' WHERE ((LoginDate > = ''' + DateToStr(YearBeginning -j) + ''') ' +
                     ' AND (LoginDate <= ''' + DateToStr(YearEnding + i )  + ''')) ';
//      sSQLString :=
//        'SELECT     CompanyErrors.ID, CompanyErrors.LoginDate, CompanyErrors.LoginBy, CompanyErrors.wonum, CompanyErrors.woClass, ' +
//                      'CompanyErrors.ErrorCode, CompanyErrors.ErrorDept, CompanyErrors.SubCategory, CompanyErrors.ProblemCode, CompanyErrors.ErrorCost, ' +
//                      'CompanyErrors.LinkToPDF, CompanyErrors.Comments, CompanyErrors.LastChangeDate, CompanyErrors.LastChangeBy, ' +
//                      'workorder_view.wologgedin AS WorkorderDate, workorder_view.contractor,workorder_view.jobnum, workorder_view.part, workorder_view.woCity, ' +
//                      'workorder_view.sales_initial, workorder_view.woCreatedby, workorder_view.woBy, workorder_view.woRegion ' +
//        'FROM         CompanyErrors INNER JOIN '+
//                      'workorder_view ON CompanyErrors.wonum = workorder_view.wonum ' +
//        ' WHERE ((Workorder_view.woLoggedIn >= ''' + DateToStr(YearBeginning) + ''') ' +
//        ' AND    (Workorder_view.woLoggedIn <= ''' + DateToStr(YearEnding)  + ''')) ';
      SQL.Add(sSQLString);
      Open;  
    end;
   
    // display grid
    Level1.GridView := grdReportYearToDate;
    SaveGridToRegistry(grdReportYearToDate);
    btnCollapseAll.Click;    
  end;
 
  AppLog.Msg := 'EXIT frmWorkorderErrorsReport.cxTabControl1Change()';   
end; // end cxTabControl1Change

// close form
procedure TfrmWorkorderErrorsReport.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // kill the form
  dmErrors.DoDisConnect;
  FreeAndNil(dmErrors);
  
  Action := caFree;
end;

// export gridview to excel file
procedure TfrmWorkorderErrorsReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;
// btn expand grid view
procedure TfrmWorkorderErrorsReport.btnExpandAllClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(Level1.GridView).ViewData.Expand(true);
end;
// btn collapse grid view
procedure TfrmWorkorderErrorsReport.btnCollapseAllClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(level1.GridView).ViewData.Collapse(true);
end;
// configure report
procedure TfrmWorkorderErrorsReport.btnConfigureReportClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.ShowCustomizeDlg;
end;
// printer page setup
procedure TfrmWorkorderErrorsReport.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;
// preview grid
procedure TfrmWorkorderErrorsReport.btnPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Preview(True,nil);
end;
// print grid
procedure TfrmWorkorderErrorsReport.btnPrintClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Print(True, nil, nil);
end;
// btn refresh gridview
procedure TfrmWorkorderErrorsReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(Self);
end;

// btn reset filter click
procedure TfrmWorkorderErrorsReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(Level1.GridView));
  btnRefresh.Click;
end;

// custom draw the column header...
procedure TfrmWorkorderErrorsReport.CustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

// draw group cell text caption based on report
// grouping: "wk ending", "mo ending", etc.
procedure TfrmWorkorderErrorsReport.grdReportLastWeekLinkToPDFGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> NULL then
    AText := ExtractFilename(AText);
end;

procedure TfrmWorkorderErrorsReport.grdReportYearToDateCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Level1.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(Level1.GridView).Items[I].Tag = {1}cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and 
        (TcxGridDBTableView(Level1.GridView).Items[I].Tag = {2}cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and 
      (TcxGridDBTableView(Level1.GridView).Items[I].Tag = {3}cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and 
      (TcxGridDBTableView(Level1.GridView).Items[I].Tag = {3}cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end      
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end;          
  end;    // for

end;

// custom compare for gridview grouping
procedure TfrmWorkorderErrorsReport.DataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByWeek){2} and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end 
  //group by month
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByMonth{3}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByQuarter{4}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByYear{5}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

procedure TfrmWorkorderErrorsReport.grdReportYearToDateDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  // calc footer summaries
  procedure CalcFooterSummary;
  var V1, V2, AResult: Variant;
    ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    // current week view
    if Level1.GridView = grdReportCurrentWeek then begin
//      ColCabCost  := grdReportcurrentWeekCabinetCost;
//      ColCompCost := grdReportCurrentWeekComputerCost;
//      ColFactor   := grdReportCurrentWeekFactor;
    end ;
    // last week view
//    else if Level1.GridView = grdReportLastWeek then begin
//      ColCabCost  := grdReportLastWeekCabinetCost;
//      ColCompCost := grdReportLastWeekComputerCost;
//      ColFactor   := grdReportLastWeekFactor;
//    end
    // year to date view
//    else if Level1.GridView = grdReportYearToDate then begin
//      ColCabCost  := grdReportYearToDateCabinetCost;
//      ColCompCost := grdReportYearToDateComputerCost;
//      ColFactor   := grdReportYearToDateFactor;
//    end
    // by quarter view
//    else if Level1.GridView = grdReportByQuarter then begin
//      ColCabCost  := grdReportByQuarterCabinetCost;
//      ColCompCost := grdReportByQuarterComputerCost;
//      ColFactor   := grdReportByQuarterFactor;
//    end;  

    ASummary := Level1.GridView.DataController.Summary;
        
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
      if Level1.GridView = grdReportCurrentWeek then
        Result := grdReportCurrentWeek.Datacontroller.Groups
      else if Level1.GridView = grdReportLastWeek then
        Result := grdReportLastWeek.DataController.Groups
      else if Level1.GridView = grdReportYearToDate then
        Result := grdReportYearToDate.DataController.Groups;
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    begin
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
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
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

// show  WO dataentry form
procedure TfrmWorkorderErrorsReport.grdReportYearToDateDblClick(
  Sender: TObject);
var sWONum: ShortString;
    bShowWOForm: Boolean;
    iIDNo: Variant;
begin
  inherited;
//  with grdreportFocusedView as TcxGridDBBandedTableView do begin
  with Level1.gridview do begin
    if TcxGridDBTableView(Level1.GridView).Controller.SelectedRecordCount = 0 then
      exit;
  end;

  try
    Application.CreateForm(TfrmJobErrorsList, frmJobErrorsList);

    frmJobErrorsList.sJobnum := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['Jobnum'];
    if not VarIsNull(TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['Part']) then
      frmJobErrorsList.sPart  := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['Part']
    else frmJobErrorsList.sPart := '';
    if not VarIsNull(TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['WOnum']) then
      frmJobErrorsList.sWoNum  := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['WOnum'];
    if not VarIsNull(TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['Contractor']) then
      frmJobErrorsList.sContractor := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['Contractor'];
    if not VarIsNull(TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['Sales_Initial']) then
      frmJobErrorsList.sSalesRep := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['Sales_Initial'];
    if not VarIsNull(TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['Job_Location']) then
      frmJobErrorsList.sJobLocation := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['Job_Location'];
    if not VarIsNull(TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['ErrorID']) then
      frmJobErrorsList.sErrorID := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['ErrorID'];
    if not VarIsNull(TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['ErrorJobID']) then
      frmJobErrorsList.spcJobDataID := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['ErrorJobID'];
    Screen.Cursor := crSQLWait;
    frmJobErrorsList.sCaller := 'gbWorkorderGrid.frmWorkorderErrorsReport';


    Level1.GridView.DataController.Search.Locate(grdReportYearToDateID.Index, IntToStr(iIDNo));

    bShowWOForm := False;
    frmJobErrorsList.ShowModal
  finally
  	// free resources
    FreeAndNil(frmJobErrorsList);

  end;  // try/finally

end;

procedure TfrmWorkorderErrorsReport.grdReportYearToDateEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;

  if (AItem.index <> grdReportCurrentWeekLinkToPDF.Index) AND
     (AItem.index <> grdReportLastWeekLinkToPDF.Index)    AND
     (AItem.index <> grdReportYearToDateLinkToPDF.Index)  then
    AAllow := False;
end;

procedure TfrmWorkorderErrorsReport.grdReportYearToDateLinkToPDFGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if AText <> NULL then
    AText := ExtractFilename(AText);
end;

procedure TfrmWorkorderErrorsReport.grdReportYearToDateLinkToPDFPropertiesStartClick(
  Sender: TObject);
var AssocExec: TAssocExec;  
begin
  inherited;
  if VarIsNull(TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['LinkToPDF']) then
    exit;

  AssocExec := TAssocExec.Create(Self);  
  with AssocExec do begin
    AssocExec.FileName := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['LinkToPDF'];
    AssocExec.Execute;
  end;
  FreeAndNil(AssocExec);  
end;

// change date range
procedure TfrmWorkorderErrorsReport.btnDateRangeClick(Sender: TObject);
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
  end; 
end;

// show about box
procedure TfrmWorkorderErrorsReport.mitmAboutClick(Sender: TObject);
begin
  inherited;
//  frmWorkorderGrid.mitmAboutClick(Self);
end;

// return the quarter a date is in
function TfrmWorkorderErrorsReport.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
    i, iQtr: integer;
begin
//   i := GetDateElement(Adate, deMonth) div 4 + 1;
  i := GetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else if (i >= 4) and (i <= 6) then
    iQtr := 2
  else if (i >= 7) and (i <= 9) then
    iQtr := 3
  else if (i >= 10) and (i <= 12) then
    iQtr := 4;
    
   sQtr := IntToStr(iQtr);
   i := GetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;
// return starting month of quarter
function TfrmWorkorderErrorsReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var iMonth: Integer;
begin
  iMonth := GetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
  {Result := GetDateElement(ADate, deMonth) div 4 * 3 + 1;}
end;
// return a dates starting quarter date
function TfrmWorkorderErrorsReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(GetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end; 
// return a dates ending quarter date
function TfrmWorkorderErrorsReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := GetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;  



end.  // end unit
