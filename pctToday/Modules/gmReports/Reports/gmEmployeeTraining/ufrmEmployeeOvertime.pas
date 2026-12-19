unit ufrmEmployeeOvertime;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, ToolWin, cxGridChartView,
  cxGridDBChartView, dxSkinscxPCPainter, cxContainer, cxLabel, cxPC,
  cxTextEdit, cxCalendar, JvCreateProcess, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxDateUtils, uGridOperations, cxGridExportLink,
  DateUtils, uGASBinder, cxVariants, StrUtils, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon, cxCurrencyEdit,
  cxMemo, StdCtrls, cxMaskEdit, cxDropDownEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmEmployeeOvertime = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnReset: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    cxTabControl1: TcxTabControl;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    ToolButton6: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    ToolButton9: TToolButton;
    lblDateRange: TcxLabel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    JvCreateProcess: TJvCreateProcess;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton2: TToolButton;
    gvMfgOverHours: TcxGridDBTableView;
    btnSafety: TToolButton;
    gvMfgOverHoursTrainee: TcxGridDBColumn;
    gvMfgOverHoursDate: TcxGridDBColumn;
    gvMfgOverHoursEmpDept: TcxGridDBColumn;
    gvMfgOverHoursOvertime: TcxGridDBColumn;
    gvMfgOverHoursTaskDept: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnExportClick(Sender: TObject);
    procedure btnResetClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure btnDateRangeClick(Sender: TObject);
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvTrainingEngKeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure gvTrainingEngDoorOrdersGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvTrainingFaceFrameCuttingGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvExceptionsDblClick(Sender:TObject);
    procedure gvMfgOverHoursDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure gvMfgOverHoursCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvMfgOverHoursCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure gvMfgOverHoursEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvMfgOverHoursEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvMfgOverHoursHoursGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvMfgOverHoursTaskNameGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
    function GetFiveworkingDaysAgo(): TDateTime;
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    sEmployeeID, sCaller, sSubDept, sTitle, sEmployee, sExceptionsID : String;
    dTraining : TDateTime;
    bAllow, bGoldenKey, bWages : Boolean;
  end;

var
 frmEmployeeOvertime: TfrmEmployeeOvertime;

  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;
  cRangeByMarket  = 5;


implementation
uses udmEmployeeTraining, udmTrainingMain, ufrmTrainingDEF, ufrmDateRange, ufrmAbout, uAssocExec, pctUserClass,
     udmGasBinder, ufrmProgress;

{$R *.dfm}

procedure TfrmEmployeeOvertime.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    with frmDateRange do begin
      Top:= btnDateRange.Top + 20;
      Left:= btnDateRange.Left + btnDateRange.Width;
    end;   
    
    if frmDateRange.ShowModal = mrOK then begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      btnRefresh.Click;
    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
  end;  // try/finally
end;

procedure TfrmEmployeeOvertime.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmEmployeeOvertime.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding, FiveWorkingDaysAgo: TDateTime;
  i: Integer;
  j: Integer;
  sSQL, sSQL2, sCriteria: String;
  fci1, fci2: TcxFilterCriteriaItemList;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 5) then
    begin
      cxGrid1Level1.GridView := gvMfgOverHours;
      gvMfgOverHoursDate.GroupIndex := 0;
      gvMfgOverHoursTrainee.GroupIndex := 2;
      gvMfgOverHoursTaskDept.GroupIndex := 1;
    end;
      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        gvMfgOverHoursDate.Tag := 0;
        gvMfgOverHoursDate.DateTimeGrouping := dtgbyDate;
        btnDateRange.Enabled := False;
      end;
      // last week
      if cxTabControl1.TabIndex = 1 then
      begin
        gvMfgOverHoursDate.Tag := 0;
        gvMfgOverHoursDate.DateTimeGrouping := dtgbyDate;
        btnDateRange.Enabled := False;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        gvMfgOverHoursDate.Tag := cRangebyWeek;
        gvMfgOverHoursDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        PCTCollapseAll1.Click;
        PCTCollapseAll1.Click;
      end
      // group by month
      else if cxTabControl1.TabIndex = 3 then
      begin
        gvMfgOverHoursDate.Tag := cRangebyMonth;
        gvMfgOverHoursDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        PCTCollapseAll1.Click;
        PCTCollapseAll1.Click;
      end
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then
      begin
        gvMfgOverHoursDate.Tag := cRangebyQuarter;
        gvMfgOverHoursDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        PCTCollapseAll1.Click;
        PCTCollapseAll1.Click;
      end
      // group by year
      else if cxTabControl1.TabIndex = 5 then
      begin
        gvMfgOverHoursDate.Tag := cRangebyYear;
        gvMfgOverHoursDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        PCTCollapseAll1.Click;
        PCTCollapseAll1.Click;
      end;

    //QUERIES
    with dmEmployeeTraining.qryOvertime do
    begin
      Close;
      SQL.Clear;
      // actual tracked hours
      // current week
      if (cxtabControl1.TabIndex = 0) then
      begin
      //Set Week variable equal to beginning and ending dates of week
        WeekBeginning := StartOfTheWeek(DateOf(Now));
        WeekEnding    := EndOfTheWeek(DateOf(Now));
        sCriteria     := ' WHERE (TrainingDate >= ''' + DateToStr(WeekBeginning) + ''') AND (TrainingDate <= ''' + DateToStr(WeekEnding)    + ''') ';
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //  last week
      else if  (cxtabControl1.TabIndex = 1) then
      begin
        //Set Week variable equal to beginning and ending dates of week
        WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
        WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
        sCriteria     := ' WHERE (TrainingDate >= ''' + DateToStr(WeekBeginning) + ''') AND (TrainingDate <= ''' + DateToStr(WeekEnding)    + ''') ';
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      // other views
      else
      begin
        sCriteria     := ' WHERE (TrainingDate >= ''' + DateToStr(YearBeginning) + ''') AND (TrainingDate <= ''' + DateToStr(YearEnding)    + ''') ';
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;
      sCriteria := sCriteria + ' AND ISNULL(Overtime, 0) <> 0 ';

    {$region 'replaced'}
    //UNPIVOT
    //LONG ASS QUERY THAT WORKS REALLY GOOD!
    sSql :=        'SELECT TaskName, Trainee, Overtime, TrainingDate, EmpDepartment, TaskDepartment = ''01 - Engineering'' FROM ';
    sSql := sSql + '(SELECT ID, DoorOrders, JobPrep, ProdJobEng, CustomJobEng, FramelessJobEng, JobCheck, JobReview, Other AS Other_Engineering , NonWorked, Safety, Absent, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Eng ) AS E ';
    sSql := sSql + 'UNPIVOT (Overtime FOR TaskName IN (DoorOrders, JobPrep, ProdJobEng, CustomJobEng, FramelessJobEng, JobCheck, JobReview, Other_Engineering, NonWorked, Safety, Absent )) AS U ';
    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, Overtime, TrainingDate, EmpDepartment, TaskDepartment = ''02 - Milling'' FROM ';
    sSql := sSql + '(SELECT ID, BeamSaw_380, GreenBrown_BookCutting, EdgeBanding, PointToPoint, Doweling, Other AS Other_Milling, NonWorked, Safety,Absent, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Milling ) AS F ';
    sSql := sSql + 'UNPIVOT(Overtime FOR TaskName IN (BeamSaw_380, GreenBrown_BookCutting, EdgeBanding, PointToPoint, Doweling, Other_Milling, NonWorked, Safety,Absent)) AS U ';
    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, Overtime, TrainingDate, EmpDepartment, TaskDepartment = ''03 - Face Frame'' FROM ';
    sSql := sSql + '(SELECT ID, Cutting, Kitting, FFAssembly, ShakerPanels, BeadedOpenings, RaisedPanels, PanelFrames, FlutesCorbels, Other AS Other_FaceFrame, NonWorked, Safety,Absent,Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_FaceFrame ) AS G ';
    sSql := sSql + 'UNPIVOT(Overtime FOR TaskName IN (Cutting, Kitting, FFAssembly, ShakerPanels, BeadedOpenings, RaisedPanels, PanelFrames, FlutesCorbels, Other_FaceFrame, NonWorked, Safety,Absent)) AS U ';
    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, Overtime, TrainingDate, EmpDepartment, TaskDepartment = ''05 - Line Sanding'' FROM ';
    sSql := sSql + '(SELECT ID, Sanding, PanelInstall, SandingQA, Other AS Other_LineSanding, NonWorked, Safety, Absent,Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_LineSanding) AS H ';
    sSql := sSql + 'UNPIVOT(Overtime FOR TaskName IN (Sanding, PanelInstall, SandingQA, Other_LineSanding, NonWorked, Safety,Absent)) AS U ';
    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, Overtime, TrainingDate, EmpDepartment, TaskDepartment = ''05 - Nailing'' FROM ';
    sSql := sSql + '(SELECT ID, Stacking, NailingCabinet, NailingIsland, NailingFrameless, Other AS Other_Nailing, NonWorked, Safety, Absent,Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Nailing ) AS I ';
    sSql := sSql + 'UNPIVOT(Overtime FOR TaskName IN (Stacking, NailingCabinet, NailingIsland, NailingFrameless, Other_Nailing, NonWorked, Safety,Absent)) AS U ';
    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, Overtime, TrainingDate, EmpDepartment, TaskDepartment = ''04 - Door'' FROM ';
    sSql := sSql + '(SELECT ID, DoorReceiving, DoorBoring, DoorSanding, Other AS Other_Door, NonWorked, Safety, Absent,Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Door) AS J ';
    sSql := sSql + 'UNPIVOT(Overtime FOR TaskName IN (DoorReceiving, DoorBoring, DoorSanding, Other_Door, NonWorked, Safety,Absent)) AS U ';
    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, Overtime, TrainingDate, EmpDepartment, TaskDepartment = ''06 - Custom'' FROM ';
    sSql := sSql + '(SELECT ID, CustomItems, SandingCustomItems, Other AS Other_Custom, NonWorked, Safety, Absent,Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_CDR) AS J ';
    sSql := sSql + 'UNPIVOT(Overtime FOR TaskName IN (CustomItems, SandingCustomItems, Other_Custom, NonWorked, Safety,Absent)) AS U ';
    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, Overtime, TrainingDate, EmpDepartment, TaskDepartment = ''09 - Moulding & Maintenance'' FROM ';
    sSql := sSql + '(SELECT ID, FeedGangRip, TailingGangRip, FeedMolding, PullMolding, Tooling, SetupMolder, Other AS Other_Molding, NonWorked, Safety, Absent,Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Molding) AS K ';
    sSql := sSql + 'UNPIVOT(Overtime FOR TaskName IN (FeedGangRip, TailingGangRip, FeedMolding, PullMolding, Tooling, SetupMolder, Other_Molding, NonWorked, Safety,Absent)) AS U ';
    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, Overtime, TrainingDate, EmpDepartment, TaskDepartment = ''10 - Storage'' FROM ';
    sSql := sSql + '(SELECT ID, LoadingTrucks, ReceivingSupplies, StoringCabinets, Other AS Other_Storage, NonWorked, Safety, Absent,Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Storage) AS N ';
    sSql := sSql + 'UNPIVOT(Overtime FOR TaskName IN (LoadingTrucks, ReceivingSupplies, StoringCabinets, Other_Storage, NonWorked, Safety,Absent)) AS U ';
    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, Overtime, TrainingDate, EmpDepartment, TaskDepartment = ''07 - Finish Dept.'' FROM ';
    sSql := sSql + '(SELECT ID, CabinetMasking, LoadingTowline, SandingStainWiping, UnloadingTowline, CabinetCleaning, DoorQA, MoldingQA, CabinetQA, StainSpray, SealerPrimerSpray, ';
    sSql := sSql + 'ClearTonerSpray, PaintSpray, Glazing, FinishTouchup, Other AS Other_Finishing, NonWorked, Safety, Absent, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Finishing) AS L ';
    sSql := sSql + 'UNPIVOT(Overtime FOR TaskName IN (CabinetMasking, LoadingTowline, SandingStainWiping, UnloadingTowline, CabinetCleaning, DoorQA, MoldingQA, CabinetQA, StainSpray, SealerPrimerSpray, ';
    sSql := sSql + 'ClearTonerSpray, PaintSpray, Glazing, FinishTouchup, Other_Finishing, NonWorked, Safety,Absent)) AS U ';
    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, Overtime, TrainingDate, EmpDepartment, TaskDepartment = ''08 - Final Assembly'' FROM ';
    sSql := sSql + '(SELECT ID, DrawerBox, DovetailDrawer, DrawerFaceSlide, DrawerInstall, ShelfDoorInstall, SpecialHardware, FinalInspection, EuroBox,  ';
    sSql := sSql + 'Other AS Other_FinalAssembly, NonWorked, Safety, Absent,Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_FinalAssembly) AS M ';
    sSql := sSql + 'UNPIVOT(Overtime FOR TaskName IN (DrawerBox, DovetailDrawer, DrawerFaceSlide, DrawerInstall, ShelfDoorInstall, SpecialHardware, FinalInspection, EuroBox, Other_FinalAssembly, NonWorked, Safety,Absent)) AS U ';
    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, Overtime, TrainingDate, EmpDepartment, TaskDepartment = ''12 - Work Order'' FROM ';
    sSql := sSql + '(SELECT ID, WorkOrderItems, Other AS Other_Custom, NonWorked, Safety, Absent,Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_WorkOrder) AS J ';
    sSql := sSql + 'UNPIVOT(Overtime FOR TaskName IN (WorkOrderItems, Other_Custom, NonWorked, Safety,Absent)) AS U ';
    sSql := sSql + sCriteria;
    //UNPIVOT
    {$endregion}
    	sSql :=        'SELECT Trainee, TrainingDate, EmpDepartment, TaskDepartment = ''01 - Engineering'', SUM(Overtime) As Overtime ';
    	sSql := sSql + 'FROM Training_Eng';
    	sSql := sSql + sCriteria;
    	sSql := sSql + 'GROUP BY Trainee, TrainingDate, EmpDepartment ';
    	sSql := sSql + 'UNION ALL ';
    	sSql := sSql + 'SELECT Trainee, TrainingDate, EmpDepartment, TaskDepartment = ''02 - Milling'', SUM(Overtime) As Overtime ';
    	sSql := sSql + 'FROM Training_Milling';
    	sSql := sSql + sCriteria;
    	sSql := sSql + 'GROUP BY Trainee, TrainingDate, EmpDepartment ';
    	sSql := sSql + 'UNION ALL ';
    	sSql := sSql + 'SELECT Trainee, TrainingDate, EmpDepartment, TaskDepartment = ''03 - Face Frame'', SUM(Overtime) As Overtime ';
    	sSql := sSql + 'FROM Training_FaceFrame';
    	sSql := sSql + sCriteria;
    	sSql := sSql + 'GROUP BY Trainee, TrainingDate, EmpDepartment ';
    	sSql := sSql + 'UNION ALL ';
    	sSql := sSql + 'SELECT Trainee, TrainingDate, EmpDepartment, TaskDepartment = ''05 - Line Sanding'', SUM(Overtime) As Overtime ';
    	sSql := sSql + 'FROM Training_LineSanding';
    	sSql := sSql + sCriteria;
    	sSql := sSql + 'GROUP BY Trainee, TrainingDate, EmpDepartment ';
     	sSql := sSql + 'UNION ALL ';
    	sSql := sSql + 'SELECT Trainee, TrainingDate, EmpDepartment, TaskDepartment = ''05 - Nailing'', SUM(Overtime) As Overtime ';
    	sSql := sSql + 'FROM Training_Nailing';
    	sSql := sSql + sCriteria;
    	sSql := sSql + 'GROUP BY Trainee, TrainingDate, EmpDepartment ';
    	sSql := sSql + 'UNION ALL ';
    	sSql := sSql + 'SELECT Trainee, TrainingDate, EmpDepartment, TaskDepartment = ''04 - Door'', SUM(Overtime) As Overtime ';
    	sSql := sSql + 'FROM Training_Door';
    	sSql := sSql + sCriteria;
    	sSql := sSql + 'GROUP BY Trainee, TrainingDate, EmpDepartment ';
    	sSql := sSql + 'UNION ALL ';
    	sSql := sSql + 'SELECT Trainee, TrainingDate, EmpDepartment, TaskDepartment = ''06 - Custom'', SUM(Overtime) As Overtime ';
    	sSql := sSql + 'FROM Training_CDR';
    	sSql := sSql + sCriteria;
    	sSql := sSql + 'GROUP BY Trainee, TrainingDate, EmpDepartment ';
    	sSql := sSql + 'UNION ALL ';
    	sSql := sSql + 'SELECT Trainee, TrainingDate, EmpDepartment, TaskDepartment = ''09 - Moulding & Maintenance'', SUM(Overtime) As Overtime ';
    	sSql := sSql + 'FROM Training_Molding';
    	sSql := sSql + sCriteria;
    	sSql := sSql + 'GROUP BY Trainee, TrainingDate, EmpDepartment ';
    	sSql := sSql + 'UNION ALL ';
    	sSql := sSql + 'SELECT Trainee, TrainingDate, EmpDepartment, TaskDepartment = ''10 - Storage'', SUM(Overtime) As Overtime ';
    	sSql := sSql + 'FROM Training_Storage';
    	sSql := sSql + sCriteria;
    	sSql := sSql + 'GROUP BY Trainee, TrainingDate, EmpDepartment ';
    	sSql := sSql + 'UNION ALL ';
    	sSql := sSql + 'SELECT Trainee, TrainingDate, EmpDepartment, TaskDepartment = ''07 - Finish Dept.'', SUM(Overtime) As Overtime ';
    	sSql := sSql + 'FROM Training_Finishing';
    	sSql := sSql + sCriteria;
    	sSql := sSql + 'GROUP BY Trainee, TrainingDate, EmpDepartment ';
    	sSql := sSql + 'UNION ALL ';
    	sSql := sSql + 'SELECT Trainee, TrainingDate, EmpDepartment, TaskDepartment = ''08 - Final Assembly'', SUM(Overtime) As Overtime ';
    	sSql := sSql + 'FROM Training_FinalAssembly';
    	sSql := sSql + sCriteria;
     	sSql := sSql + 'GROUP BY Trainee, TrainingDate, EmpDepartment ';
    	sSql := sSql + 'UNION ALL ';
	    sSql := sSql + 'SELECT Trainee, TrainingDate, EmpDepartment, TaskDepartment = ''12 - Work Order'', SUM(Overtime) As Overtime ';
	    sSql := sSql + 'FROM Training_WorkOrder';
      sSql := sSql + sCriteria;
	    sSql := sSql + 'GROUP BY Trainee, TrainingDate, EmpDepartment ';
      Sql.Add(sSql);
      Open;
    end;    // with
  finally
  	// free resources
    Screen.Cursor:= crArrow;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
  cxGrid1.SetFocus;
end;

procedure TfrmEmployeeOvertime.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(frmEmployeeOvertime);
end;

procedure TfrmEmployeeOvertime.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
  WindowState := wsMaximized;

    // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmEmployeeOvertime.FormShow(Sender: TObject);
var sAllow, sGoldenKey, sTitle : String;
begin
  inherited;
  SaveGridToRegistry(gvMfgOverHours);
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

    //ADMIN
  with dmTrainingMain.qrySearchGB do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Users WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllow    := VarNullToString(FieldValues['AllowEmployee']);
    sGoldenKey:= VarNullToString(FieldValues['AllowWages']);
    sTitle    := VarNullToString(FieldValues['Emp_Title']);
    if sAllow     = 'True' then bAllow := True;
    if sGoldenKey = 'True' then bGoldenKey := True;
  end;
  cxTabControl1.TabIndex := 0;
  cxTabControl1Change(self);
end;

function TfrmEmployeeOvertime.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmEmployeeOvertime.gvExceptionsDblClick(Sender: TObject);
var iRecordID : Integer;
    sCaller   : String;
begin
  inherited;
end;

procedure TfrmEmployeeOvertime.gvMfgOverHoursCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmEmployeeOvertime.gvMfgOverHoursCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word; 
begin
  inherited;
  for I := 0 to TcxGridDBTableView(cxGrid1Level1.GridView).ItemCount - 1 do begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag=2
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end 
    // by year Tag=4
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;    // for
end;

procedure TfrmEmployeeOvertime.gvMfgOverHoursDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);      
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year  
    else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
      end else
      if VarType(V2) = varNull then
        Compare := -1
      else
        Compare := VarCompare(V1, V2);
end;

procedure TfrmEmployeeOvertime.gvMfgOverHoursEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow:= False;
end;

procedure TfrmEmployeeOvertime.gvMfgOverHoursEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmEmployeeOvertime.gvMfgOverHoursHoursGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';

  
end;

procedure TfrmEmployeeOvertime.gvMfgOverHoursTaskNameGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if AText = 'Safety' then AText := '* Safety';
  if AText = 'NonWorked' then AText := '* NonWorked';
end;

procedure TfrmEmployeeOvertime.gvTrainingEngDoorOrdersGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';
end;

procedure TfrmEmployeeOvertime.gvTrainingEngKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmEmployeeOvertime.gvTrainingFaceFrameCuttingGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';
end;

procedure TfrmEmployeeOvertime.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(Self);
end;

procedure TfrmEmployeeOvertime.btnResetClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(cxGrid1Level1.GridView));
  btnRefresh.Click;
end;

procedure TfrmEmployeeOvertime.mitmAboutClick(Sender: TObject);
begin
  inherited;
  with frmAbout do begin

    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('');  //Description
    ShowModal;
  end;
end;

function TfrmEmployeeOvertime.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmEmployeeOvertime.GetFiveworkingDaysAgo: TDateTime;
begin
  Result := Now;
  dmEmployeeTraining.qryFiveWorkingDaysAgo.Close;
  dmEmployeeTraining.qryFiveWorkingDaysAgo.Open;
  if dmEmployeeTraining.qryFiveWorkingDaysAgo.RecordCount = 1 then
  begin
    Result := dmEmployeeTraining.qryFiveWorkingDaysAgo.Fields[0].AsDateTime;
  end;
end;

function TfrmEmployeeOvertime.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

//procedure TfrmBidReport.ToolButton6Click(Sender: TObject);
//begin
//  inherited;
//  TcxGridDBTableView(grdBidReportLevel1.GridView).ViewData.Collapse(True);
//end;

function TfrmEmployeeOvertime.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;


function TfrmEmployeeOvertime.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

//GET LASTEST APP VERSION
procedure TfrmEmployeeOvertime.GetLatestAppVersion(sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
  AppLog.Msg := '    Enter GetLatestAppVersion: [' + sSentAppName + ']';

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';  //get parameter for app being called
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);  //strip off parameters
  sWorkingDirectory:=  GetCurrentDir; //ExtractFileDir(sAppName);
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch3 do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end else begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;    // with

  sCommandLine := SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;
  AppLog.Msg := 'CommandLine = ' + sCommandLine;
  Applog.Msg := 'Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

  with JvCreateProcess do begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;  //save last wait state
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';

end;

procedure TfrmEmployeeOvertime.Format2DigitYear(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
var
  DateVal: TDateTime;
  sDate: String;
begin
  inherited;
  if Pos(':',AText) > 0 then begin
    AText := Copy(AText, Pos(':',AText)+1, Length(AText));
    Trim(AText);
  end;

  if AText <> '' then begin
    DateVal := StrToDateTime(AText);
    sDate   := IntToStr(YearOf(DateVal));
    if Length(sDate) = 4 then begin
      sDate[1] := #0;//sDate[3];
      sDate[2] := #0;//sDate[4];
      sDate := Trim(sDate);
    end;
    AText:= IntToStr(MonthOf(DateVal)) + '/' + IntToStr(DayOf(DateVal)) + '/' + sDate;
  end;
end;


end.
