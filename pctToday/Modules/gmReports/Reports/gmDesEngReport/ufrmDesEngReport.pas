unit ufrmDesEngReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ToolWin, ComCtrls, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxPC, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxTextEdit, cxCalendar, cxContainer,
  cxLabel, cxMaskEdit, cxDropDownEdit, DateUtils, cxVariants, cxDateUtils,
  StdCtrls, cxCurrencyEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, cxHyperLinkEdit,
  dxUIAClasses;

type
  TfrmDesEngReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    lblDateRange: TcxLabel;
    ToolButton4: TToolButton;
    btnDateRange: TToolButton;
    ToolButton6: TToolButton;
    btnExport: TToolButton;
    SaveDialog1: TSaveDialog;
    cxGrid: TcxGrid;
    gvYearToDate: TcxGridDBTableView;
    gvYearToDateJobID: TcxGridDBColumn;
    gvYearToDateTimeID: TcxGridDBColumn;
    gvYearToDateScheduleID: TcxGridDBColumn;
    gvYearToDateJobNum: TcxGridDBColumn;
    gvYearToDatePart: TcxGridDBColumn;
    gvYearToDateContractor: TcxGridDBColumn;
    gvYearToDateJob_Name: TcxGridDBColumn;
    gvYearToDateJob_Location: TcxGridDBColumn;
    gvYearToDateSales_Initial: TcxGridDBColumn;
    gvYearToDateDepartment: TcxGridDBColumn;
    gvYearToDateTaskName: TcxGridDBColumn;
    gvYearToDateTimeOnTask: TcxGridDBColumn;
    gvYearToDateRequest_Comments: TcxGridDBColumn;
    gvYearToDateLoggedInDate: TcxGridDBColumn;
    gvYearToDateLoggedInBy: TcxGridDBColumn;
    gvYearToDateComments: TcxGridDBColumn;
    gvYearToDatebidresultdate: TcxGridDBColumn;
    gvYearToDatebidresult: TcxGridDBColumn;
    gvYearToDateTask_Cancelled_Date: TcxGridDBColumn;
    gvYearToDateCloseReason: TcxGridDBColumn;
    gvYearToDateRework_Hours: TcxGridDBColumn;
    gvYearToDateRework_Comments: TcxGridDBColumn;
    Level1: TcxGridLevel;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvYearToDateGroupName: TcxGridDBColumn;
    gvYearToDateLF_Size_Final: TcxGridDBColumn;
    gvYearToDateFinalized_Sales_Amount: TcxGridDBColumn;
    gvYearToDateFinalized_Sales: TcxGridDBColumn;
    gvYearToDateLF_SIZE: TcxGridDBColumn;
    gvYearToDateSales_Amount: TcxGridDBColumn;
    gvYearToDateApproved_Sales: TcxGridDBColumn;
    gvYearToDatebidamount: TcxGridDBColumn;
    gvYearToDateLF_SIZE2: TcxGridDBColumn;
    gvYearToDateEst_TimeOnTask: TcxGridDBColumn;
    gvYearToDateJobFolderLink: TcxGridDBColumn;
    gvYearToDatePercentComplete: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvLastWeekCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvLastWeekCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure gvLastWeekDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure PCTResetGrid1Click(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure LoadData;
    procedure LoadFilters;
    procedure gvYearToDateDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    function VarNullToZero(varValue: Variant):String;
    procedure gvYearToDateEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    sCaller : string;
    vSum, vTotal : Real;
  end;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmDesEngReport: TfrmDesEngReport;

implementation
uses udmDesEngReport, pctUserClass, StrUtils, ufrmDateRange, uGridOperations,
     cxGridExportLink, udmGasBinder, ufrmAbout;

{$R *.dfm}


procedure TfrmDesEngReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.1j';
  inherited;
  TdxVisualRefinements.Reset;
//  //check if it is already open
//  if frmDesEngReport <> nil then begin
//    FreeAndNil(frmDesEngReport);
//    Application.CreateForm(TfrmDesEngReport, frmDesEngReport);
//  end;
  WindowState := wsMaximized;
end;

procedure TfrmDesEngReport.FormShow(Sender: TObject);
var I: Integer;
begin
  inherited;

//  for I := 0 to ComponentCount - 1 do
//    if Components[I] is TcxGridDBTableView then
//      SaveGridToRegistry(TcxGridDBTableView(Components[I]));

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
//  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
//  cbDepartmentTask.ItemIndex := 0;
//  cbGroup.ItemIndex := 0;
//  //what grid are we coming from?!?
//  if dmGasBinder.GetAppParamValue('grid') = 'custom' then begin
//     cbDepartmentTask.ItemIndex  := 1;
//     cbGroup.ItemIndex           := 0;
//     Caption := 'Task Tracking Report for Sales Associates';
//  end;
//  if dmGasBinder.GetAppParamValue('grid') = 'des_eng' then begin
//     cbDepartmentTask.ItemIndex  := 0;
//     cbGroup.ItemIndex           := 1;
//     Caption := 'Task Tracking Report for Design Engineers';
//  end;
//  if dmGasBinder.GetAppParamValue('grid') = 'sales_eng' then begin
//     cbDepartmentTask.ItemIndex  := 0;
//     cbGroup.ItemIndex           := 3;
//     Caption := 'Task Tracking Report for Sales Engineers';
//  end;
  //if dmGasBinder.GetAppParamValue('grid') = 'custom' then begin
//        gvYearToDateLoggedInDate.GroupIndex := 0;
//        gvYearToDateSales_Initial.groupIndex := 1;
//     end;
//     if dmGasBinder.GetAppParamValue('grid') = 'des_eng' then begin
//        gvYearToDateLoggedInDate.GroupIndex := 0;
//        gvYearToDateLoggedInBy.groupIndex := 1;
//     end;
//     if dmGasBinder.GetAppParamValue('grid') = 'sales_eng' then begin
//        gvYearToDateLoggedInDate.GroupIndex := 0;
//        gvYearToDateLoggedInBy.groupIndex := 1;
//     end;
//
//      if dmGasBinder.GetAppParamValue('grid') = '' then begin
//        gvYearToDateLoggedInDate.GroupIndex := 0;
//     end;

  cxTabControl1Change(self);
  LoadFilters;
//  SaveGridToRegistry(gvCurrentWeek);
//  SaveGridToRegistry(gvLastWeek);
  SaveGridToRegistry(gvYeartoDate);
  Toolbar1.Setfocus;
end;



procedure TfrmDesEngReport.gvLastWeekCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
    if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;


procedure TfrmDesEngReport.btnDateRangeClick(Sender: TObject);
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

procedure TfrmDesEngReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, cxGrid, False, True, True, 'xls');
  end;
end;

procedure TfrmDesEngReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime; tStart, tStop : TTime;
  i: Integer;
  j: Integer;
  sSQL, sGroup, sDept: String;
begin
  inherited;
//  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;
    gvYearToDateLF_SIZE.Visible := True;
  
  if ((dmGasBinder.GetAppParamValue('grid') = 'custom') OR (dmGasBinder.GetAppParamValue('grid') = 'eng') OR
     (dmGasBinder.GetAppParamValue('grid') = 'company') OR (dmGasBinder.GetAppParamValue('grid') = 'production')) then
  begin
    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0)  then
    begin  // Date Range
      btnDateRange.Enabled:= True;
      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        gvYearToDateLoggedInDate.Tag := 0;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDate;
      end
      // last week
      else
      if cxTabControl1.TabIndex = 1 then
      begin
        gvYearToDateLoggedInDate.Tag := 0;
        gvYearToDateSales_Initial.GroupIndex  := 1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDate;
      end
      // group by week
      else
      if cxTabControl1.TabIndex = 2 then
      begin
        gvYearToDateLoggedInDate.Tag := cGroupByWeek;
        gvYearToDateSales_Initial.GroupIndex  := 1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      // group by month
      else if cxTabControl1.TabIndex = 3 then begin
        gvYearToDateLoggedInDate.Tag := cGroupByMonth;
        gvYearToDateSales_Initial.GroupIndex  := 1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then begin
        gvYearToDateLoggedInDate.Tag := cGroupByQuarter;
        gvYearToDateSales_Initial.GroupIndex  := 1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      // group by year
      else if cxTabControl1.TabIndex = 5 then begin
        gvYearToDateLoggedInDate.Tag := cGroupByYear;
        gvYearToDateSales_Initial.GroupIndex  := 1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      //group by Sales Rep
      else if cxTabControl1.TabIndex = 6 then begin
        gvYearToDateSales_Initial.GroupIndex  := 0;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := -1;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      //group by Task
      else if cxTabControl1.TabIndex = 7 then begin
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := 0;
        gvYearToDateLoggedInDate.GroupIndex := -1;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end;
    end;
    end  //checking for sending grid

    else if
     ((dmGasBinder.GetAppParamValue('grid') = 'logged_designeng') OR (dmGasBinder.GetAppParamValue('grid') = 'logged_saleseng'))
      then begin
    // Sold - YTD   set grouping based on tab
      if (cxTabControl1.TabIndex >= 0)  then begin  // Date Range
      btnDateRange.Enabled:= True;
      // current week
      if cxTabControl1.TabIndex = 0 then begin
        gvYearToDateLoggedInDate.Tag := 0;
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := 1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDate;
      end
      // last week
      else if cxTabControl1.TabIndex = 1 then begin
        gvYearToDateLoggedInDate.Tag := 0;
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := 1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDate;
      end
      // group by week
      else if cxTabControl1.TabIndex = 2 then begin
        gvYearToDateLoggedInDate.Tag := cGroupByWeek;
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := 1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      // group by month
      else if cxTabControl1.TabIndex = 3 then begin
        gvYearToDateLoggedInDate.Tag := cGroupByMonth;
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := 1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then begin
        gvYearToDateLoggedInDate.Tag := cGroupByQuarter;
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := 1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      // group by year
      else if cxTabControl1.TabIndex = 5 then begin
        gvYearToDateLoggedInDate.Tag := cGroupByYear;
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := 1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      //group by Sales Rep
      else if cxTabControl1.TabIndex = 6 then begin
        gvYearToDateSales_Initial.GroupIndex  := 0;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := -1;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      //group by Task
      else if cxTabControl1.TabIndex = 7 then begin
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := 0;
        gvYearToDateLoggedInDate.GroupIndex := -1;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end;
    end;
   end  //checking for sending grid

   else begin
       // Sold - YTD   set grouping based on tab
      if (cxTabControl1.TabIndex >= 0)  then begin  // Date Range
      btnDateRange.Enabled:= True;
      // current week
      if cxTabControl1.TabIndex = 0 then begin
        gvYearToDateLoggedInDate.Tag := 0;
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDate;
      end
      // last week
      else if cxTabControl1.TabIndex = 1 then begin
        gvYearToDateLoggedInDate.Tag := 0;
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDate;
      end
      // group by week
      else if cxTabControl1.TabIndex = 2 then begin
        gvYearToDateLoggedInDate.Tag := cGroupByWeek;
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      // group by month
      else if cxTabControl1.TabIndex = 3 then begin
        gvYearToDateLoggedInDate.Tag := cGroupByMonth;
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then begin
        gvYearToDateLoggedInDate.Tag := cGroupByQuarter;
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      // group by year
      else if cxTabControl1.TabIndex = 5 then begin
        gvYearToDateLoggedInDate.Tag := cGroupByYear;
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := 0;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      //group by Sales Rep
      else if cxTabControl1.TabIndex = 6 then begin
        gvYearToDateSales_Initial.GroupIndex  := 0;
        gvYearToDateTaskName.GroupIndex := -1;
        gvYearToDateLoggedInDate.GroupIndex := -1;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end
      //group by Task
      else if cxTabControl1.TabIndex = 7 then begin
        gvYearToDateSales_Initial.GroupIndex  := -1;
        gvYearToDateTaskName.GroupIndex := 0;
        gvYearToDateLoggedInDate.GroupIndex := -1;
        gvYearToDateLoggedInBy.GroupIndex := -1;
        gvYearToDate.DateTimeHandling.Grouping := dtgByDateAndTime;
      end;
   end;
  end;
  LoadData;
  //LoadFilters;
  Screen.Cursor:= crArrow;
end;


procedure TfrmDesEngReport.LoadData;
var
  WeekBeginning, WeekEnding: TDateTime; tStart, tStop : TTime;
  i: Integer;
  j: Integer;
  sSQL, sGroup, sDept: String;
  AItemList: TcxFilterCriteriaItemList;
begin
inherited;
      Level1.GridView:= gvYearToDate;
      with dmDesEngReport.qryDesEngReport do begin
        Close;
        SQL.Clear;

        sSQL :=
                'SELECT JobID, TimeID, LoggedInDate, LoggedInBy, Comments, TimeOnTask, ' +
                'Department, TaskName, TaskNum, TaskID, JobNum, JobFolderLink, bidresult, bidresultdate, ' +
                'Part, Contractor, Job_Name, Sales_Initial, Job_Location, ScheduleID, ' +
                'Request_Comments, Name, Task_Cancelled_Date, CloseReason, CancelReason, LF_Size, Sales_Amount, Approved_Sales, ' +
                'Rework_Hours, Rework_Comments, GroupName, Finalized_Sales, Finalized_Sales_amount, LF_Size_Final, bidamount, est_timeontask, ' +
                'PercentComplete '+
                'FROM DesEngSchedReport ' ;

        // current week
        if (cxtabControl1.TabIndex = 0) then begin
          WeekBeginning := DateOf(Now);
          WeekEnding    := (DateOf(Now));
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSql := sSql + ' WHERE (LoggedInDate > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (LoggedInDate <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //  last week
        else if  (cxtabControl1.TabIndex = 1) then begin
          WeekBeginning := DateOf(Now - 7);
          WeekEnding    := DateOf(Now - 7);
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSql := sSql + ' WHERE (LoggedInDate > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (LoggedInDate <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //other views
        else begin
          sSql := sSql + ' WHERE (LoggedInDate > ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (LoggedInDate <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        end;
        sSql := sSql + 'ORDER BY LoggedInDate';
        Sql.Add(sSql);
        Open;
      end;    // with
    //add filter when opening from production
   if sCaller = 'Production' then
   begin

     with gvYearToDate.DataController.Filter do begin
       BeginUpdate;
     try
      Root.Clear;
      AItemList := Root.AddItemList(fboAnd);
      AItemList.AddItem(gvYearToDateDepartment, foLike, 'Production Sales', 'Production Sales');
    finally
      EndUpdate;
      DataController.Filter.Active := True;
      end;
    end;
   end;
end;

procedure TfrmDesEngReport.LoadFilters;
begin
  inherited;

  if dmGasBinder.GetAppParamValue('grid') = 'custom' then
    // set filter
    with gvYearToDate.DataController.Filter do begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    AddItem(Root,gvYearToDateDepartment, foEqual, 'Custom Design Engineering', 'Custom Design Engineering');
    Active := True;
    end;

  if dmGasBinder.GetAppParamValue('grid') = 'eng' then
    // set filter
    with gvYearToDate.DataController.Filter do begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    AddItem(Root,gvYearToDateDepartment, foEqual, 'Sales Engineering', 'Sales Engineering');
    Active := True;
    end;

  if dmGasBinder.GetAppParamValue('grid') = 'company' then
    // set filter
    with gvYearToDate.DataController.Filter do begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    AddItem(Root,gvYearToDateDepartment, foEqual, 'Company', 'Company');
    Active := True;
    end;

  if dmGasBinder.GetAppParamValue('grid') = 'production' then
    // set filter
    with gvYearToDate.DataController.Filter do begin
    Clear;
    Root.BoolOperatorKind := fboOR;
    AddItem(Root,gvYearToDateDepartment, foEqual, 'Production Sales', 'Production Sales');
    AddItem(Root,gvYearToDateDepartment, foEqual, 'Production PM', 'Production PM');
    AddItem(Root,gvYearToDateDepartment, foEqual, 'Production Merchandising', 'Production Merchandising');
    Active := True;
    end;

  if dmGasBinder.GetAppParamValue('grid') = 'logged_designeng' then
    // set filter
    with gvYearToDate.DataController.Filter do begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    AddItem(Root,gvYearToDateGroupName, foEqual, 'Custom Design Engineering', 'Custom Design Engineering');
    Active := True;
    end;

  if dmGasBinder.GetAppParamValue('grid') = 'logged_saleseng' then
    // set filter
    with gvYearToDate.DataController.Filter do begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    AddItem(Root,gvYearToDateGroupName, foEqual, 'Sales Engineering', 'Sales Engineering');
    Active := True;
    end;
end;


procedure TfrmDesEngReport.gvLastWeekCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
  sTaskNum : String;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Level1.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;

 end;    // for
end;


procedure TfrmDesEngReport.gvLastWeekDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

  //group by week
  if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare := VarCompare(StartDateOfQuarter(V1), StartDateOfQuarter(V2));

  end
  //group by year
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(AYear, AYear2); //AYear - AYear2;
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

function TfrmDesEngReport.VarNullToZero(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := '0'
  else
    Result := varValue;
end;


procedure TfrmDesEngReport.gvYearToDateDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
var colSalesLF : TcxGridColumn;  
  // calc footer summaries
  procedure CalcFooterSummary;
  var V1, V2, V3, V4, AResult, BResult: Variant;
    ColSalesLF, ColSalesLF2, ColFinalLF, ColTime, ColUser : TcxGridColumn;
    ASummary : TcxDataSummary;
  begin

    // year to date view
    ColSalesLF  := gvYearToDateLF_SIZE;
    ColSalesLF2 := gvYearToDateLF_SIZE2;
    ColTime     := gvYearToDateTimeOnTask;
    ColUser     := gvYearToDateLoggedInBy;

    ASummary := Level1.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColSalesLF)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColSalesLF2)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTime)];
    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColUser)];

    //Sales LF / Total Task Time Calculation
    if (NOT VarIsNull(V4)) AND (NOT VarIsNull(V2)) then begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V4 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColUser)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColUser)] := strToFloat('0.0');


//    //Footer Total of Group Totals
//    Level1.GridView.DataController.Summary.FooterSummaryValues[Level1.GridView.DataController.Summary.FooterSummaryItems.IndexOfItemLink(gvYearToDateLF_SIZE)] := 5;
end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if Level1.GridView = gvYearToDate then
        Result := gvYearToDate.DataController.Groups
        end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, V4, AResult, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColSalesLF, ColSalesLF2, ColFinalLF, ColTime, ColUser : TcxGridColumn;
    begin
      // year to date view
      if Level1.GridView = gvYearToDate then begin
        ColSalesLF  := gvYearToDateLF_SIZE2;
        ColTime     := gvYearToDateTimeOnTask;
        ColUser     := gvYearToDateLoggedInBy;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //LF/TaskTime
      V1    := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColSalesLF)];
      vSum  := StrToInt(VarNullToZero(V1));
      V2    := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTime)];
      if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then begin
      AResult := 0;
      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColUser)] := AResult;
      end else
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColUser)] := strToFloat('0.0');

    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer; ColSalesLF : TcxGridColumn;
    begin
//      vTotal := 0;
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;                 
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
//        vTotal := vTotal + vSum;
//        Level1.GridView.DataController.Summary.FooterSummaryValues[Level1.GridView.DataController.Summary.FooterSummaryItems.IndexOfItemLink(gvYearToDateLF_SIZE)] := vTotal;
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;


  //// calc group summaries
//  procedure CalcGropSummaries2;
//
//    // get group
//    function Groups2: TcxDataControllerGroups;
//    begin
//      if Level1.GridView = gvYearToDate then
//        Result := gvYearToDate.DataController.Groups
//        end;
//
//    // calc an individual group
//    procedure CalcGroupSummary2(ADataGroupIndex: Integer);
//    var
//      V1, V2, V3, V4, AResult, BResult: Variant;
//      ASummaryItems: TcxDataSummaryItems;
//      ColSalesLF, ColSalesLF2, ColFinalLF, ColTime, ColUser : TcxGridColumn;
//    begin
//      // year to date view
//      ColSalesLF  := gvYearToDateLF_SIZE2;
//      ColUser     := gvYearToDateLoggedInBy;
//      ASummaryItems := Level1.GridView.DataController.Summary.GroupSummaryItems[Groups2.Level[ADataGroupIndex]];
//
//      //LF/TaskTime
//      V1    := Level1.GridView.DataController.Summary.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColSalesLF)];
//      vSum  := StrToInt(VarNullToZero(V1));
//      AResult := V1;
//      if V1 > 0 then begin ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColUser)] := AResult;
//      end else
//      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColUser)] := strToFloat('0.0');
//    end;
//
//    // calc all groups
//    procedure CalcGroupSummariesByDataGroupIndex2(ADataGroupIndex: Integer);
//    var
//      I: Integer; ColSalesLF : TcxGridColumn;
//    begin
////      vTotal := 0;
////      if Groups2.Level[ADataGroupIndex] >= Groups2.GroupingItemCount - 1 then
////        Exit;                 
//      for I := 0 to Groups2.ChildCount[ADataGroupIndex] do begin
//        CalcGroupSummary2(Groups2.ParentDataGroupIndex[ADataGroupIndex]);
////        vTotal := vTotal + vSum;
////        Level1.GridView.DataController.Summary.FooterSummaryValues[Level1.GridView.DataController.Summary.FooterSummaryItems.IndexOfItemLink(gvYearToDateLF_SIZE)] := vTotal;
//        CalcGroupSummariesByDataGroupIndex2(Groups2.ParentDataGroupIndex[ADataGroupIndex]);
//      end;
//    end;
//
//  begin
//    CalcGroupSummariesByDataGroupIndex2(-1);
//  end;  

// perform the summary calculations.
begin
  CalcGropSummaries;
//  CalcGropSummaries2;
  CalcFooterSummary;
end;




procedure TfrmDesEngReport.gvYearToDateEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvYearToDateJobFolderLink then AAllow := True;
end;

procedure TfrmDesEngReport.mitmAboutClick(Sender: TObject);
begin
  inherited;
  with frmAbout do begin

    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('');  //Description
    ShowModal;
  end;
end;

procedure TfrmDesEngReport.PCTResetGrid1Click(Sender: TObject);
begin
  inherited;
  if cxTabControl1.TabIndex = 6 then begin
  gvYearToDateSales_Initial.GroupIndex  := 0;
  gvYearToDateLoggedInDate.GroupIndex := -1;
  end;
  if cxTabControl1.TabIndex = 7 then begin
  gvYearToDateTaskName.GroupIndex := 0;
  gvYearToDateLoggedInDate.GroupIndex := -1;
  end;
end;

function TfrmDesEngReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;



// return a dates ending quarter date
function TfrmDesEngReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

function TfrmDesEngReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
//  Result := GetDateElement(ADate, deMonth) div 4 * 3 + 1;
end;

function TfrmDesEngReport.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
    i, iQtr: integer;
begin
//   i := GetDateElement(Adate, deMonth) div 4 + 1;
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


end.



