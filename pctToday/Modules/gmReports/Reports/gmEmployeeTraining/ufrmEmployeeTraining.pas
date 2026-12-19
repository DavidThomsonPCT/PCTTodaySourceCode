unit ufrmEmployeeTraining;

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
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPScxDBEditorLnks,
  dxScrollbarAnnotations, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, System.UITypes, dxUIAClasses;

type
  TfrmEmployeeTraining = class(TPCTSecureForm)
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
    gvMfgTaskHours: TcxGridDBTableView;
    gvMfgTaskHoursTaskName: TcxGridDBColumn;
    gvMfgTaskHoursTrainee: TcxGridDBColumn;
    gvMfgTaskHoursHours: TcxGridDBColumn;
    gvMfgTaskHoursDate: TcxGridDBColumn;
    gvMfgTaskHoursTaskDept: TcxGridDBColumn;
    gvMfgTaskHoursEmpDept: TcxGridDBColumn;
    gvExceptions: TcxGridDBTableView;
    gvExceptionsEmpDepartment: TcxGridDBColumn;
    gvExceptionsTrainee: TcxGridDBColumn;
    gvExceptionsTrainingDate: TcxGridDBColumn;
    gvExceptionsTotalHours: TcxGridDBColumn;
    gvExceptionsID: TcxGridDBColumn;
    gvExceptionsPosition: TcxGridDBColumn;
    btnSafety: TToolButton;
    cxLookAndFeelController1: TcxLookAndFeelController;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnResetClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure btnDateRangeClick(Sender: TObject);
    procedure gvTrainingEngKeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure gvTrainingEngDoorOrdersGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvTrainingFaceFrameCuttingGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvExceptionsDblClick(Sender:TObject);
    procedure gvMfgTaskHoursDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure gvMfgTaskHoursCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvMfgTaskHoursCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure gvMfgTaskHoursEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvMfgTaskHoursEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvMfgTaskHoursHoursGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure btnSafetyClick(Sender: TObject);
    procedure gvMfgTaskHoursTaskNameGetDataText(Sender: TcxCustomGridTableItem;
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
 frmEmployeeTraining: TfrmEmployeeTraining;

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

uses
  udmEmployeeTraining, udmTrainingMain, ufrmTrainingDEF, ufrmDateRange,
  uAssocExec, pctUserClass, udmGasBinder, ufrmProgress;

{$R *.dfm}

procedure TfrmEmployeeTraining.btnDateRangeClick(Sender: TObject);
begin
  inherited;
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
      cxTabControl1Change(self);
    //  btnRefresh.Click;
    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
  end;  // try/finally
end;

procedure TfrmEmployeeTraining.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmEmployeeTraining.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding, FiveWorkingDaysAgo: TDateTime;
  sSQL, sCriteria: String;
  fci1, fci2: TcxFilterCriteriaItemList;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 7) then
    begin
      cxGrid1Level1.GridView := gvMfgTaskHours;
      gvMfgTaskHoursDate.GroupIndex := 0;
      gvMfgTaskHoursTaskName.GroupIndex := 3;
      gvMfgTaskHoursTrainee.GroupIndex := 2;
      gvMfgTaskHoursTaskDept.GroupIndex := 1;

      with gvMfgTaskHours.DataController.Filter do
      begin
        Clear;
        Root.Clear;
      end;

      {$region 'Tab 0 Actual Tracked Hours'}
      if cxTabControl1.TabIndex = 0 then
      begin
        gvMfgTaskHoursDate.Tag := 0;
        gvMfgTaskHoursDate.DateTimeGrouping := dtgbyDate;
        btnDateRange.Enabled := False;

        with gvMfgTaskHours.DataController.Filter do
        begin
          Clear;
          Root.Clear;
          fci1 := Root.AddItemList(fboAND);
          fci1.AddItem(gvMfgTaskHoursTaskName, foNotLike, '%Absent%', 'Absent');
          fci1.AddItem(gvMfgTaskHoursTaskName, foNotLike, '%Safety%', 'Safety');

          fci2 := fci1.AddItemList(fboOR);
          fci2.AddItem(gvMfgTaskHoursTaskDept, foEqual, '01 - Engineering','01 - Engineering');
          fci2.AddItem(gvMfgTaskHoursTaskDept, foEqual, '02 - Milling','02 - Milling');
          fci2.AddItem(gvMfgTaskHoursTaskDept, foEqual, '03 - Face Frame','03 - Face Frame');
          fci2.AddItem(gvMfgTaskHoursTaskDept, foEqual, '04 - Nailing','04 - Nailing');
          fci2.AddItem(gvMfgTaskHoursTaskDept, foEqual, '04.1 - Line Sanding','04.1 - Line Sanding');
          fci2.AddItem(gvMfgTaskHoursTaskDept, foEqual, '05 - Door','05 - Door');
          fci2.AddItem(gvMfgTaskHoursTaskDept, foEqual, '06 - Custom','06 - Custom');
          fci2.AddItem(gvMfgTaskHoursTaskDept, foEqual, '07 - Finishing','07 - Finishing');
          fci2.AddItem(gvMfgTaskHoursTaskDept, foEqual, '07 - Finishing Swing Shift','07 - Finishing Swing Shift');
          fci2.AddItem(gvMfgTaskHoursTaskDept, foEqual, '08 - Final Assembly','08 - Final Assembly');

          Active := True;
        end;
      end;
      {$endregion}

      {$region 'Tab 1 Current Week'}
      if cxTabControl1.TabIndex = 1 then
      begin
        gvMfgTaskHoursDate.Tag := 0;
        gvMfgTaskHoursDate.DateTimeGrouping := dtgbyDate;
        btnDateRange.Enabled := False;
      end;
      {$endregion}

      {$region 'Tab 2 Last Week'}
      if cxTabControl1.TabIndex = 2 then
      begin
        gvMfgTaskHoursDate.Tag := 0;
        gvMfgTaskHoursDate.DateTimeGrouping := dtgbyDate;
        btnDateRange.Enabled := False;
      end;
      {$endregion}

      {$region 'Tab 3 Group by Week'}
      if cxTabControl1.TabIndex = 3 then
      begin
        gvMfgTaskHoursDate.Tag := cRangebyWeek;
        gvMfgTaskHoursDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        PCTCollapseAll1.Click;
        PCTCollapseAll1.Click;
      end
      {$endregion}

      {$region 'Tab 4 Group by Month'}
      else if cxTabControl1.TabIndex = 4 then
      begin
        gvMfgTaskHoursDate.Tag := cRangebyMonth;
        gvMfgTaskHoursDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        PCTCollapseAll1.Click;
        PCTCollapseAll1.Click;
      end
      {$endregion}

      {$region 'Tab 5 Group by Quarter'}
      else if cxTabControl1.TabIndex = 5 then
      begin
        gvMfgTaskHoursDate.Tag := cRangebyQuarter;
        gvMfgTaskHoursDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        PCTCollapseAll1.Click;
        PCTCollapseAll1.Click;
      end
      {$endregion}

      {$region 'Tab 6 Group by Year'}
      else if cxTabControl1.TabIndex = 6 then
      begin
        gvMfgTaskHoursDate.Tag := cRangebyYear;
        gvMfgTaskHoursDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        PCTCollapseAll1.Click;
        PCTCollapseAll1.Click;
      end;
      {$endregion}

      {$region 'Tab 7 Exceptions'}
      if cxTabControl1.TabIndex = 7 then
      begin
        btnDateRange.Enabled := False;
        cxGrid1Level1.GridView := gvExceptions;
        gvMfgTaskHoursDate.Tag := 0;
        gvMfgTaskHoursDate.DateTimeGrouping := dtgbyDate;
        gvMfgTaskHoursDate.GroupIndex := 0;
        gvMfgTaskHoursTaskName.GroupIndex := -1;
        gvMfgTaskHoursTrainee.GroupIndex := -1;
        gvMfgTaskHoursTaskDept.GroupIndex := 1;
        PCTCollapseAll1.Click;
        PCTCollapseAll1.Click;
        with dmEmployeeTraining.qryExceptions do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT * FROM Training_Hours_Exception_Active ORDER BY EmpDepartment, Trainee');
          Open;
        end;
      end
      {$endregion}

      else
      begin
        with dmEmployeeTraining.qryTaskHours do
        begin
          Close;
          SQL.Clear;

          {$region 'Tab 0 Actual Tracked Hours'}
          if (cxtabControl1.TabIndex = 0) then
          begin
          //Get 5 working days ago
            FiveWorkingDaysAgo := GetFiveWorkingDaysAgo();
            sCriteria     := 'WHERE (TrainingDate >= ''' + DateToStr(FiveWorkingDaysAgo) + ''')';
            lblDateRange.Caption:= 'Start Date: ' + DateToStr(FiveWorkingDaysAgo) + #10#13 + 'End Date: ' + DateToStr(Now);
          end
          {$endregion}

          {$region 'Tab 1 Current Week'}
          else if (cxtabControl1.TabIndex = 1) then
          begin
          //Set Week variable equal to beginning and ending dates of week
            WeekBeginning := StartOfTheWeek(DateOf(Now));
            WeekEnding    := EndOfTheWeek(DateOf(Now));
            sCriteria     := 'WHERE (TrainingDate >= ''' + DateToStr(WeekBeginning) + ''') AND (TrainingDate <= ''' + DateToStr(WeekEnding)    + ''') ';
            lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          end
          {$endregion}

          {$region 'Tab 2 Last Week'}
          else if  (cxtabControl1.TabIndex = 2) then
          begin
            //Set Week variable equal to beginning and ending dates of week
            WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
            WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
            sCriteria     := 'WHERE (TrainingDate >= ''' + DateToStr(WeekBeginning) + ''') AND (TrainingDate <= ''' + DateToStr(WeekEnding)    + ''') ';
            lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          end
          {$endregion}

         // other views
          else
          begin
            sCriteria :=
              'WHERE (TrainingDate >= ''' + DateToStr(YearBeginning) + ''') AND (TrainingDate <= ''' +
                  DateToStr(YearEnding)    + ''') ';
            lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          end;

          {$region 'big ass sql statement'}
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment = ''01 - Engineering'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT ID ';
          sSql := sSql + '		,DoorOrders AS [01 - Door Ordering] ';
          sSql := sSql + '		,JobPrep AS [02 - Prep Engineering] ';
          sSql := sSql + '		,ProdJobEng AS [03 - Cab Engineering] ';
          sSql := sSql + '		,CustomJobEng AS [04 - BBG Engineering] ';
          sSql := sSql + '		,FramelessJobEng AS [05 - Red Engineering] ';
          sSql := sSql + '		,JobCheck AS [06 - Optimization] ';
          sSql := sSql + '		,JobReview AS [07 - Scheduling] ';
          sSql := sSql + '		,Other AS [Other Engineering] ';
          sSql := sSql + '		,Safety AS [Safety Engineering] ';
          sSql := sSql + '		,NonWorked AS [Absent Engineering] ';
          sSql := sSql + '		,Trainee ';
          sSql := sSql + '		,TrainingDate ';
          sSql := sSql + '		,EmpDepartment ';
          sSql := sSql + '		,TaskDepartment ';
          sSql := sSql + '	FROM Training_Eng ';
          sSql := sSql + '	) AS E ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '			 [01 - Door Ordering] ';
          sSql := sSql + '			,[02 - Prep Engineering] ';
          sSql := sSql + '			,[03 - Cab Engineering] ';
          sSql := sSql + '			,[04 - BBG Engineering] ';
          sSql := sSql + '			,[05 - Red Engineering] ';
          sSql := sSql + '			,[06 - Optimization] ';
          sSql := sSql + '			,[07 - Scheduling] ';
          sSql := sSql + '		  ,[Other Engineering] ';
          sSql := sSql + '		  ,[Safety Engineering] ';
          sSql := sSql + '		  ,[Absent Engineering] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          sSql := sSql + ' ';
          sSql := sSql + 'UNION ALL ';
          sSql := sSql + ' ';
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment = ''02 - Milling'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT ID ';
          sSql := sSql + '		,BeamSaw_380 AS [01 - Beam Saw] ';
          sSql := sSql + '		,BeamSawStockParts AS [01 - Beam Saw Stock Parts] ';
          sSql := sSql + '		,EdgeBanding AS [02 - Edgebander] ';
          sSql := sSql + '		,EdgeBandStockParts AS [02 - Edge Band Stock Parts] ';
          sSql := sSql + '		,GreenBrown_BookCutting AS [03 - Cut Off Saw] ';
          sSql := sSql + '		,DrawerDowelDado AS [04 - Drawer Dowel/Dado] ';
          sSql := sSql + '		,PointToPoint AS [05 - CNC] ';
          sSql := sSql + '		,Doweling AS [06 - Cab Dowel/Dado] ';
          sSql := sSql + '		,Stacking AS [07 - Stacking] ';
          sSql := sSql + '		,Other AS [Other Milling] ';
          sSql := sSql + '		,Safety AS [Safety Milling] ';
          sSql := sSql + '		,NonWorked AS [Absent Milling] ';
          sSql := sSql + '		,Trainee ';
          sSql := sSql + '		,TrainingDate ';
          sSql := sSql + '		,EmpDepartment ';
          sSql := sSql + '		,TaskDepartment ';
          sSql := sSql + '	FROM Training_Milling ';
          sSql := sSql + '	) AS F ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '			 [01 - Beam Saw] ';
          sSql := sSql + '			,[01 - Beam Saw Stock Parts] ';
          sSql := sSql + '			,[02 - Edgebander] ';
          sSql := sSql + '			,[02 - Edge Band Stock Parts] ';
          sSql := sSql + '			,[03 - Cut Off Saw] ';
          sSql := sSql + '			,[04 - Drawer Dowel/Dado] ';
          sSql := sSql + '			,[05 - CNC] ';
          sSql := sSql + '			,[06 - Cab Dowel/Dado] ';
          sSql := sSql + '			,[07 - Stacking] ';
          sSql := sSql + '			,[Other Milling] ';
          sSql := sSql + '		  ,[Safety Milling] ';
          sSql := sSql + '		  ,[Absent Milling] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          sSql := sSql + ' ';
          sSql := sSql + 'UNION ALL ';
          sSql := sSql + ' ';
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment = ''03 - Face Frame'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT ID ';
          sSql := sSql + '		,CutAndKit AS [01 - Cut & Kit] ';
          sSql := sSql + '		,Cutting ';
          sSql := sSql + '		,Kitting ';
          sSql := sSql + '		,FFAssembly AS [02 - Assembly] ';
          sSql := sSql + '		,MiscTasks AS [03 - Misc Task] ';
          sSql := sSql + '		,ShakerPanels ';
          sSql := sSql + '		,BeadedOpenings ';
          sSql := sSql + '		,RaisedPanels ';
          sSql := sSql + '		,PanelFrames ';
          sSql := sSql + '		,FlutesCorbels ';
          sSql := sSql + '		,Other AS [Other FaceFrame] ';
          sSql := sSql + '		,Safety AS [Safety FaceFrame] ';
          sSql := sSql + '		,NonWorked AS [Absent FaceFrame] ';
          sSql := sSql + '		,Trainee ';
          sSql := sSql + '		,TrainingDate ';
          sSql := sSql + '		,EmpDepartment ';
          sSql := sSql + '		,TaskDepartment ';
          sSql := sSql + '	FROM Training_FaceFrame ';
          sSql := sSql + '	) AS G ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '			[01 - Cut & Kit] ';
          sSql := sSql + '			,Cutting ';
          sSql := sSql + '			,Kitting ';
          sSql := sSql + '			,[02 - Assembly] ';
          sSql := sSql + '			,[03 - Misc Task] ';
          sSql := sSql + '			,ShakerPanels ';
          sSql := sSql + '			,BeadedOpenings ';
          sSql := sSql + '			,RaisedPanels ';
          sSql := sSql + '			,PanelFrames ';
          sSql := sSql + '			,FlutesCorbels ';
          sSql := sSql + '		  ,[Other FaceFrame] ';
          sSql := sSql + '		  ,[Safety FaceFrame] ';
          sSql := sSql + '		  ,[Absent FaceFrame] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          sSql := sSql + ' ';
          sSql := sSql + 'UNION ALL ';
          sSql := sSql + ' ';
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment = ''05 -  Door'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT ID ';
          sSql := sSql + '		,DoorReceiving AS [01 - Door Receiving] ';
          sSql := sSql + '		,DoorBoring AS [02 - Door Boring] ';
          sSql := sSql + '		,DoorSanding AS [03 - Door Sanding] ';
          sSql := sSql + '		,Other AS [Other Door] ';
          sSql := sSql + '		,Safety AS [Safety Door] ';
          sSql := sSql + '		,NonWorked AS [Absent Door] ';
          sSql := sSql + '		,Trainee ';
          sSql := sSql + '		,TrainingDate ';
          sSql := sSql + '		,EmpDepartment ';
          sSql := sSql + '		,TaskDepartment ';
          sSql := sSql + '	FROM Training_Door ';
          sSql := sSql + '	) AS J ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '			 [01 - Door Receiving] ';
          sSql := sSql + '			,[02 - Door Boring] ';
          sSql := sSql + '			,[03 - Door Sanding] ';
          sSql := sSql + '		  ,[Other Door] ';
          sSql := sSql + '		  ,[Safety Door] ';
          sSql := sSql + '		  ,[Absent Door] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          sSql := sSql + ' ';

          sSql := sSql + 'UNION ALL ';
          sSql := sSql + ' ';
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment = ''04.1 - Line Sanding'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT ID ';
          sSql := sSql + '		,Sanding AS [03 - Sanding] ';
          sSql := sSql + '		,PanelInstall AS [04 - Panel Ends] ';
          sSql := sSql + '		,SandingQA  AS [06 - Base & QA Complete] ';
          sSql := sSql + '		,Other AS [Other Sanding] ';
          sSql := sSql + '		,Safety AS [Safety Sanding] ';
          sSql := sSql + '		,NonWorked AS [Absent Sanding] ';
          sSql := sSql + '		,Trainee ';
          sSql := sSql + '		,TrainingDate ';
          sSql := sSql + '		,EmpDepartment ';
          sSql := sSql + '		,TaskDepartment ';
          sSql := sSql + '	FROM Training_LineSanding ';
          sSql := sSql + '	) AS I ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '			 [03 - Sanding] ';
          sSql := sSql + '			,[04 - Panel Ends] ';
          sSql := sSql + '			,[06 - Base & QA Complete] ';
          sSql := sSql + '		  ,[Other Sanding] ';
          sSql := sSql + '		  ,[Safety Sanding] ';
          sSql := sSql + '		  ,[Absent Sanding] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          sSql := sSql + ' ';

          sSql := sSql + 'UNION ALL ';
          sSql := sSql + ' ';
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment = ''04 - Nailing'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT ID ';
          sSql := sSql + '		,Stacking AS [01 - Stacking] ';
          sSql := sSql + '		,NailingCabinet AS [02 - Cabinet Nailing] ';
          sSql := sSql + '		,Sanding AS [03 - Sanding] ';
          sSql := sSql + '		,PanelEnds AS [04 - Panel Ends] ';
          sSql := sSql + '		,CustomItemsNailing AS [05 - Custom Items Nailing] ';
          sSql := sSql + '		,BaseQAComplete  AS [06 - Base & QA Complete] ';
          sSql := sSql + '		,NailingIsland AS [Island]';
          sSql := sSql + '		,NailingFrameless ';
          sSql := sSql + '		,Other AS [Other Nailing] ';
          sSql := sSql + '		,Safety AS [Safety Nailing] ';
          sSql := sSql + '		,NonWorked AS [Absent Nailing] ';
          sSql := sSql + '		,Trainee ';
          sSql := sSql + '		,TrainingDate ';
          sSql := sSql + '		,EmpDepartment ';
          sSql := sSql + '		,TaskDepartment ';
          sSql := sSql + '	FROM Training_Nailing ';
          sSql := sSql + '	) AS I ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '			 [01 - Stacking] ';
          sSql := sSql + '			,[02 - Cabinet Nailing] ';
          sSql := sSql + '			,[03 - Sanding] ';
          sSql := sSql + '			,[04 - Panel Ends] ';
          sSql := sSql + '			,[05 - Custom Items Nailing] ';
          sSql := sSql + '			,[06 - Base & QA Complete] ';
          sSql := sSql + '			,Island ';
          sSql := sSql + '			,NailingFrameless ';
          sSql := sSql + '		  ,[Other Nailing] ';
          sSql := sSql + '		  ,[Safety Nailing] ';
          sSql := sSql + '		  ,[Absent Nailing] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          sSql := sSql + ' ';
          sSql := sSql + 'UNION ALL ';
          sSql := sSql + ' ';
          sSql := sSql + ' ';
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment = ''06 - Custom'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT ID ';
          sSql := sSql + '		,CustomItems AS [Level 1] ';
          sSql := sSql + '		,Level2 AS [Level 2] ';
          sSql := sSql + '		,Level3 As [Level 3] ';
          sSql := sSql + '		,SandingCustomItems AS [Sanding Custom Items] ';
          sSql := sSql + '		,Other AS [Other Custom] ';
          sSql := sSql + '		,Safety AS [Safety Custom] ';
          sSql := sSql + '		,NonWorked AS [Absent Custom] ';
          sSql := sSql + '		,Trainee ';
          sSql := sSql + '		,TrainingDate ';
          sSql := sSql + '		,EmpDepartment ';
          sSql := sSql + '		,TaskDepartment ';
          sSql := sSql + '	FROM Training_CDR ';
          sSql := sSql + '	) AS J ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '			 [Level 1] ';
          sSql := sSql + '			,[Level 2] ';
          sSql := sSql + '			,[Level 3] ';
          sSql := sSql + '			,[Sanding Custom Items] ';
          sSql := sSql + '		  ,[Other Custom] ';
          sSql := sSql + '		  ,[Safety Custom] ';
          sSql := sSql + '		  ,[Absent Custom] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          sSql := sSql + ' ';
          sSql := sSql + 'UNION ALL ';
          sSql := sSql + ' ';
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment = ''07 - Finishing'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT ID ';
          sSql := sSql + '		,CabinetMasking AS [Cabinets Masking] ';
          sSql := sSql + '		,LoadingTowline AS [Loading Towline] ';
          sSql := sSql + '		,SandingStainWiping AS [Sanding & Stain Wiping] ';
          sSql := sSql + '		,UnloadingTowline AS [Unloading Towline] ';
          sSql := sSql + '		,CabinetCleaning AS [Cabinet Cleaning] ';
          sSql := sSql + '		,DoorQA AS [DDP QA] ';
          sSql := sSql + '		,MoldingQA AS [Moldings QA] ';
          sSql := sSql + '		,CabinetQA AS [Cabinets QA] ';
          sSql := sSql + '		,StainSpray AS [Stain Spraying] ';
          sSql := sSql + '		,SealerPrimerSpray AS [Sealer & Primer Spraying] ';
          sSql := sSql + '		,ClearTonerSpray AS [Clear & Toner Spraying] ';
          sSql := sSql + '		,PaintSpray AS [Paint Spraying] ';
          sSql := sSql + '		,Glazing  ';
          sSql := sSql + '		,FinishTouchup AS [Finish Touch-up] ';
          sSql := sSql + '		,Other AS [Other Finishing] ';
          sSql := sSql + '		,Safety AS [Safety Finishing] ';
          sSql := sSql + '		,NonWorked AS [Absent Finishing] ';
          sSql := sSql + '		,Trainee ';
          sSql := sSql + '		,TrainingDate ';
          sSql := sSql + '		,EmpDepartment ';
          sSql := sSql + '		,TaskDepartment ';
          sSql := sSql + '	FROM Training_Finishing ';
          sSql := sSql + '	) AS L ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '			 [Cabinets Masking] ';
          sSql := sSql + '			,[Loading Towline] ';
          sSql := sSql + '			,[Sanding & Stain Wiping] ';
          sSql := sSql + '			,[Unloading Towline] ';
          sSql := sSql + '			,[Cabinet Cleaning] ';
          sSql := sSql + '			,[DDP QA] ';
          sSql := sSql + '			,[Moldings QA] ';
          sSql := sSql + '			,[Cabinets QA] ';
          sSql := sSql + '			,[Stain Spraying] ';
          sSql := sSql + '			,[Sealer & Primer Spraying] ';
          sSql := sSql + '			,[Clear & Toner Spraying] ';
          sSql := sSql + '			,[Paint Spraying] ';
          sSql := sSql + '			,Glazing ';
          sSql := sSql + '			,[Finish Touch-up] ';
          sSql := sSql + '		  ,[Other Finishing] ';
          sSql := sSql + '		  ,[Safety Finishing] ';
          sSql := sSql + '		  ,[Absent Finishing] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          sSql := sSql + ' ';
          sSql := sSql + 'UNION ALL ';
          sSql := sSql + ' ';
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment = ''08 - Final Assembly'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT ID ';
          sSql := sSql + '		,DrawerBox AS [Drawer Assembly] ';
          sSql := sSql + '		,DrawerFaceSlide AS [Drawer Slides] ';
          sSql := sSql + '		,DrillDrawersHinge AS [Drill Drawers Hardware] ';
          sSql := sSql + '		,PrepFLDoors AS [Prep FL Doors] ';
          sSql := sSql + '		,EuroBox AS [Front End Assembly] ';
          sSql := sSql + '		,FinalInspection AS [Back End Assembly] ';
          sSql := sSql + '		,DrawerInstall AS [Install Drawer Box Frame] ';
          sSql := sSql + '		,ShelfDoorInstall AS [Final Assembly & QA] ';
          sSql := sSql + '		,SpecialHardware AS [Special Hardware] ';
          sSql := sSql + '		,ClosetTask AS [Closet Tasks] ';
          sSql := sSql + '		,DovetailDrawer ';
          sSql := sSql + '		,Other AS [Other FinalAssembly] ';
          sSql := sSql + '		,Safety AS [Safety FinalAssembly] ';
          sSql := sSql + '		,NonWorked AS [Absent FinalAssembly] ';
          sSql := sSql + '		,Trainee ';
          sSql := sSql + '		,TrainingDate ';
          sSql := sSql + '		,EmpDepartment ';
          sSql := sSql + '		,TaskDepartment ';
          sSql := sSql + '	FROM Training_FinalAssembly ';
          sSql := sSql + '	) AS M ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '		 [Drawer Assembly] ';
          sSql := sSql + '		,[Drawer Slides] ';
          sSql := sSql + '		,[Drill Drawers Hardware] ';
          sSql := sSql + '		,[Prep FL Doors] ';
          sSql := sSql + '		,[Front End Assembly] ';
          sSql := sSql + '		,[Back End Assembly] ';
          sSql := sSql + '		,[Install Drawer Box Frame] ';
          sSql := sSql + '		,[Final Assembly & QA] ';
          sSql := sSql + '		,[Special Hardware] ';
          sSql := sSql + '		,[Closet Tasks] ';
          sSql := sSql + '		,DovetailDrawer ';
          sSql := sSql + '		,[Other FinalAssembly] ';
          sSql := sSql + '		,[Safety FinalAssembly] ';
          sSql := sSql + '		,[Absent FinalAssembly] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          sSql := sSql + ' ';
          sSql := sSql + 'UNION ALL ';
          sSql := sSql + ' ';
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment = ''09 - Moulding'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT ID ';
          sSql := sSql + '		,FeedGangRip AS [Feed Gang Rip] ';
          sSql := sSql + '		,TailingGangRip AS [Tailing Gang Rip] ';
          sSql := sSql + '		,FeedMolding AS [Feed Molding] ';
          sSql := sSql + '		,PullMolding AS [Pull Molding] ';
          sSql := sSql + '		,Tooling ';
          sSql := sSql + '		,SetupMolder AS [Setup Molder] ';
          sSql := sSql + '		,Other AS [Other Molding] ';
          sSql := sSql + '		,Safety AS [Safety Molding] ';
          sSql := sSql + '		,NonWorked AS [Absent Molding] ';
          sSql := sSql + '		,Trainee ';
          sSql := sSql + '		,TrainingDate ';
          sSql := sSql + '		,EmpDepartment ';
          sSql := sSql + '		,TaskDepartment ';
          sSql := sSql + '	FROM Training_Molding ';
          sSql := sSql + '	) AS K ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '			[Feed Gang Rip] ';
          sSql := sSql + '			,[Tailing Gang Rip] ';
          sSql := sSql + '			,[Feed Molding] ';
          sSql := sSql + '			,[Pull Molding] ';
          sSql := sSql + '			,Tooling ';
          sSql := sSql + '			,[Setup Molder] ';
          sSql := sSql + '		  ,[Other Molding] ';
          sSql := sSql + '		  ,[Safety Molding] ';
          sSql := sSql + '		  ,[Absent Molding] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          sSql := sSql + ' ';
          sSql := sSql + 'UNION ALL ';
          sSql := sSql + ' ';
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment = ''10 - Storage'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT ID ';
          sSql := sSql + '		,StoringCabinets AS [Storing Cabinets] ';
          sSql := sSql + '		,LoadingTrucks AS [Loading Trucks] ';
          sSql := sSql + '		,ReceivingSupplies AS [Receiving Supplies] ';
          sSql := sSql + '		,Other AS [Other Storage] ';
          sSql := sSql + '		,Safety AS [Safety Storage] ';
          sSql := sSql + '		,NonWorked AS [Absent Storage] ';
          sSql := sSql + '		,Trainee ';
          sSql := sSql + '		,TrainingDate ';
          sSql := sSql + '		,EmpDepartment ';
          sSql := sSql + '		,TaskDepartment ';
          sSql := sSql + '	FROM Training_Storage ';
          sSql := sSql + '	) AS N ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '			 [Storing Cabinets] ';
          sSql := sSql + '			,[Loading Trucks] ';
          sSql := sSql + '			,[Receiving Supplies] ';
          sSql := sSql + '		  ,[Other Storage] ';
          sSql := sSql + '		  ,[Safety Storage] ';
          sSql := sSql + '		  ,[Absent Storage] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          sSql := sSql + ' ';
          sSql := sSql + 'UNION ALL ';
          sSql := sSql + ' ';
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment = ''12 - Work Order'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT ID ';
          sSql := sSql + '		,WorkOrderItems AS [Work Order Items] ';
          sSql := sSql + '		,Other AS [Other Custom] ';
          sSql := sSql + '		,Safety AS [Safety Custom] ';
          sSql := sSql + '		,NonWorked AS [Absent Custom] ';
          sSql := sSql + '		,Trainee ';
          sSql := sSql + '		,TrainingDate ';
          sSql := sSql + '		,EmpDepartment ';
          sSql := sSql + '		,TaskDepartment ';
          sSql := sSql + '	FROM Training_WorkOrder ';
          sSql := sSql + '	) AS J ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '			[Work Order Items] ';
          sSql := sSql + '		  ,[Other Custom] ';
          sSql := sSql + '		  ,[Safety Custom] ';
          sSql := sSql + '		  ,[Absent Custom] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          sSql := sSql + ' ';
          sSql := sSql + 'UNION ALL ';
          sSql := sSql + ' ';
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment = ''14 - Admin'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT ID ';
          sSql := sSql + '		,AdminAndSafety AS [Admin & Safety] ';
          sSql := sSql + '		,Other AS [Other Admin] ';
          sSql := sSql + '		,Safety AS [Safety Admin] ';
          sSql := sSql + '		,NonWorked AS [Absent Admin] ';
          sSql := sSql + '		,Trainee ';
          sSql := sSql + '		,TrainingDate ';
          sSql := sSql + '		,EmpDepartment ';
          sSql := sSql + '		,TaskDepartment ';
          sSql := sSql + '	FROM Training_Admin ';
          sSql := sSql + '	) AS J ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '			[Admin & Safety] ';
          sSql := sSql + '		  ,[Other Admin] ';
          sSql := sSql + '		  ,[Safety Admin] ';
          sSql := sSql + '		  ,[Absent Admin] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          sSql := sSql + ' ';
          sSql := sSql + 'UNION ALL ';
          sSql := sSql + ' ';
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment = ''13 - Delivery'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT ID ';
          sSql := sSql + '		,StoringCabinets AS [Storing Cabinets] ';
          sSql := sSql + '		,LoadingTrucks AS [Loading Trucks] ';
          sSql := sSql + '		,ReceivingSupplies AS [Receiving Supplies] ';
          sSql := sSql + '		,Other AS [Other Storage] ';
          sSql := sSql + '		,Safety AS [Safety Storage] ';
          sSql := sSql + '		,NonWorked AS [Absent Storage] ';
          sSql := sSql + '		,Trainee ';
          sSql := sSql + '		,TrainingDate ';
          sSql := sSql + '		,EmpDepartment ';
          sSql := sSql + '		,TaskDepartment ';
          sSql := sSql + '	FROM Training_Delivery ';
          sSql := sSql + '	) AS N ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '			 [Storing Cabinets] ';
          sSql := sSql + '			,[Loading Trucks] ';
          sSql := sSql + '			,[Receiving Supplies] ';
          sSql := sSql + '		  ,[Other Storage] ';
          sSql := sSql + '		  ,[Safety Storage] ';
          sSql := sSql + '		  ,[Absent Storage] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          sSql := sSql + ' ';
          sSql := sSql + 'UNION ALL ';
          sSql := sSql + ' ';
          sSql := sSql + 'SELECT TaskName ';
          sSql := sSql + '	,Trainee ';
          sSql := sSql + '	,[Hours] ';
          sSql := sSql + '	,TrainingDate ';
          sSql := sSql + '	,EmpDepartment ';
          sSql := sSql + '	,TaskDepartment  = ''14 - Training'' ';
          sSql := sSql + 'FROM ( ';
          sSql := sSql + '	SELECT TT.ID ';
          sSql := sSql + '		,TT.Hours AS [Training Hours] ';
          sSql := sSql + '		,E.FullName AS Trainee ';
          sSql := sSql + '		,TT.TrainingDate ';
          sSql := sSql + '		,TT.EmpDepartment ';
          sSql := sSql + '		,T.Task AS TaskDepartment ';
          sSql := sSql + '	FROM Training_Time TT ';
          sSql := sSql + '		LEFT OUTER JOIN Training_Employees E ON E.ID = TT.EmployeeID ';
          sSql := sSql + '		LEFT OUTER JOIN Training_Time_Tasks T ON T.ID = TT.TaskID ';
          sSql := sSql + '	) AS N ';
          sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN ( ';
          sSql := sSql + '			 [Training Hours] ';
          sSql := sSql + '			)) AS U ';
          sSql := sSql + '<criteria> ';
          {$endRegion}

          sSql := StringReplace(sSql,'<criteria>',sCriteria,[rfReplaceAll]);

          Sql.Add(sSql);
          Open;
        end;    // with
      end;
    end;
  finally
  	// free resources
    Screen.Cursor:= crDefault;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
  cxGrid1.SetFocus;
end;

procedure TfrmEmployeeTraining.FormCreate(Sender: TObject);
begin
  FormRev := '1.5w';
  inherited;
  WindowState := wsMaximized;

    // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmEmployeeTraining.FormShow(Sender: TObject);
var sAllow, sGoldenKey, sTitle : String;
begin
  inherited;
  SaveGridToRegistry(gvMfgTaskHours);
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

    //ADMIN
  with dmTrainingMain.qrySearchGB do
  begin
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

function TfrmEmployeeTraining.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmEmployeeTraining.gvExceptionsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sCaller   : String;
begin
  inherited;
//  if sTitle = 'SUP' then //what does this do?
 Screen.Cursor := crSQLWait;
   try
    if frmTrainingDEF = nil then
     Application.CreateForm(TfrmTrainingDEF, frmTrainingDEF);

    iRecordID     := gvExceptions.Controller.SelectedRecords[0].RecordIndex;
    sEmployeeID   := gvExceptions.DataController.GetValue(iRecordID, gvExceptionsTrainee.Index);
    sExceptionsID := gvExceptions.DataController.GetValue(iRecordID, gvExceptionsID.Index); // I added this

    with frmTrainingDEF do
    begin
      sEmployeeID   := self.sEmployeeID;
      sExceptionsID := self.sExceptionsID;   //I added this
      sCaller       := 'Exceptions';
      sTitle        := self.sTitle;
      ShowModal;
      end;
    finally
      FreeAndNil(frmTrainingDEF);
      dmEmployeeTraining.qryExceptions.Close;
      dmEmployeeTraining.qryExceptions.Open;
      with gvExceptions.DataController.DataSet do
      begin
        Locate('ID', sExceptionsID,[]);
      end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmEmployeeTraining.gvMfgTaskHoursCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmEmployeeTraining.gvMfgTaskHoursCustomDrawGroupCell(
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

procedure TfrmEmployeeTraining.gvMfgTaskHoursDataControllerCompare(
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

procedure TfrmEmployeeTraining.gvMfgTaskHoursEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow:= False;
end;

procedure TfrmEmployeeTraining.gvMfgTaskHoursEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmEmployeeTraining.gvMfgTaskHoursHoursGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';

  
end;

procedure TfrmEmployeeTraining.gvMfgTaskHoursTaskNameGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if AText = 'Safety' then AText := '* Safety';
  if AText = 'NonWorked' then AText := '* NonWorked';
end;

procedure TfrmEmployeeTraining.gvTrainingEngDoorOrdersGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';
end;

procedure TfrmEmployeeTraining.gvTrainingEngKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmEmployeeTraining.gvTrainingFaceFrameCuttingGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';
end;

procedure TfrmEmployeeTraining.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(Self);
end;

procedure TfrmEmployeeTraining.btnResetClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(cxGrid1Level1.GridView));
  btnRefresh.Click;
end;

procedure TfrmEmployeeTraining.btnSafetyClick(Sender: TObject);
begin
  inherited;
    with gvMfgTaskHours.DataController.Filter do begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvMfgTaskHoursTaskName, foLike, 'Safety', 'Safety');
      Root.AddItem(gvMfgTaskHoursDate, foYesterday, 'Yesterday', 'Yesterday');
      Active := True;
      end;
    gvMfgTaskHoursTrainee.GroupIndex  := -1;
    gvMfgTaskHoursDate.GroupIndex     := -1;
    gvMfgTaskHoursTaskName.GroupIndex := -1;
    PCTExpandAll1.Click;
end;

function TfrmEmployeeTraining.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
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

function TfrmEmployeeTraining.GetFiveworkingDaysAgo: TDateTime;
begin
  Result := Now;
  dmEmployeeTraining.qryFiveWorkingDaysAgo.Close;
  dmEmployeeTraining.qryFiveWorkingDaysAgo.Open;
  if dmEmployeeTraining.qryFiveWorkingDaysAgo.RecordCount = 1 then
  begin
    Result := dmEmployeeTraining.qryFiveWorkingDaysAgo.Fields[0].AsDateTime;
  end;
end;

function TfrmEmployeeTraining.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

function TfrmEmployeeTraining.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;


function TfrmEmployeeTraining.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end; 


//-----------------------------------------------------------------------------
// execute an application... note sAppName must have full path if sPath is empty or null
// if sPath is empty, then application comes from the MyApps location.
// if sPath contains a value, then the application is a pctToday module.
//-----------------------------------------------------------------------------
procedure TfrmEmployeeTraining.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1: String;
  sCurrDir: String;
begin
  try

    with frmProgress do begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';// + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
    end;    // with
    Application.ProcessMessages;

    // remove the application parameters
    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
    ShowStatusMsg(sCurrDir);
    if (not FileExists(sAppName1)) then begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName); //calls gasGUM, which will execute the app.
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with JvCreateProcess do begin
      // execute the app
      frmProgress.Update;
      Application.ProcessMessages;
      CommandLine  := sCommandLine;
      CurrentDirectory := sPath;
      WaitForTerminate := False;
      Run;
      Application.ProcessMessages;
      frmProgress.Update;
    end; // with createprocess

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
//    AppLog.Msg := '  EXIT ExecuteApp';
  end;  // try/except

end;

//GET LASTEST APP VERSION
procedure TfrmEmployeeTraining.GetLatestAppVersion(sSentAppName: String);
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

end.
