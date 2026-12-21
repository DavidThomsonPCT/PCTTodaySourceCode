unit ufrmDoorOrderReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics, System.UITypes,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, ToolWin, cxGridChartView,
  cxGridDBChartView, dxSkinscxPCPainter, cxContainer, cxLabel, cxPC,
  cxTextEdit, cxCalendar, JvCreateProcess, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxDateUtils, uGridOperations, cxGridExportLink,
  DateUtils, uGASBinder, cxVariants, StrUtils, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon,  cxCurrencyEdit,
  cxMemo, cxCheckBox, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPScxDBEditorLnks,
  dxPSTextLnk, dxBarBuiltInMenu, dxScrollbarAnnotations, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts, dxPSImgLnk, dxUIAClasses;

type
  TfrmDoorOrderReport = class(TPCTSecureForm)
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
    gvDoorOrderReport: TcxGridDBTableView;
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
    gvDoorOrderReportJobNum: TcxGridDBColumn;
    gvDoorOrderReportPart: TcxGridDBColumn;
    gvDoorOrderReportWood: TcxGridDBColumn;
    gvDoorOrderReportFinish_Type: TcxGridDBColumn;
    gvDoorOrderReportFinish_Color: TcxGridDBColumn;
    gvDoorOrderReportJobID: TcxGridDBColumn;
    gvDoorOrderReportMfg_Start: TcxGridDBColumn;
    gvDoorOrderReportDoors_TotalQty: TcxGridDBColumn;
    gvDoorOrderReportDrawerFaces_TotalQty: TcxGridDBColumn;
    gvDoorOrderReportPullOuts_TotalQty: TcxGridDBColumn;
    gvDoorOrderReportDoorDept_TotalQty: TcxGridDBColumn;
    gvDoorOrderReportDoor_PONum: TcxGridDBColumn;
    gvDoorOrderReportDoor_Ordered_Date: TcxGridDBColumn;
    gvDoorOrderReportDoor_Received_Date: TcxGridDBColumn;
    gvDoorOrderReportDoor_Scheduled_Date: TcxGridDBColumn;
    gvDoorOrderReportDoor_Vendor: TcxGridDBColumn;
    gvDoorOrderReportLoggedInBy: TcxGridDBColumn;
    gvDoorOrderReportLoggedInDate: TcxGridDBColumn;
    gvDoorOrderReportID: TcxGridDBColumn;
    gvDoorOrderReportJob_Name: TcxGridDBColumn;
    gvDoorOrderReportDoor_Confirmed_Box: TcxGridDBColumn;
    gvDoorOrderReportDoor_Confirmed_Date: TcxGridDBColumn;
    gvDoorOrderReportDoor_Confirmed_By: TcxGridDBColumn;
    gvDoorOrderReportDoor_Received_Box: TcxGridDBColumn;
    gvDoorOrderReportDoor_Received_By: TcxGridDBColumn;
    gvDoorOrderReportDoor_Stage: TcxGridDBColumn;
    gvDoorOrderReportRemake: TcxGridDBColumn;
    gvDoorOrderReportRemake_Reason: TcxGridDBColumn;
    gvDoorOrderReportRemake_Resp_Company: TcxGridDBColumn;
    gvDoorOrderReportRemake_Resp_Dept: TcxGridDBColumn;
    gvDoorOrderReportRemake_Identified_During: TcxGridDBColumn;
    gvDoorOrderReportRemake_OriginalPO: TcxGridDBColumn;
    gvDoorOrderReportRemake_CabNum: TcxGridDBColumn;
    gvDoorOrderReportRemake_WO: TcxGridDBColumn;
    btnJobSearch: TToolButton;
    ToolButton3: TToolButton;
    ToolButton2: TToolButton;
    btnRemake: TToolButton;
    gvDoorOrderReportStyle: TcxGridDBColumn;
    gvDoorOrderReportDovetails_TotalQty: TcxGridDBColumn;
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
    procedure gvDoorOrderReportCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure gvDoorOrderReportCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure btnDateRangeClick(Sender: TObject);
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvDoorOrderReportEditing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure gvDoorOrderReportEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure gvDoorOrderReportKeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure gvDoorOrderReportCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure gvDoorOrderReportColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure gvDoorOrderReportDblClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    function VarNullToZero(varValue: Variant):String;
    procedure gvDoorOrderReportDoor_Received_BoxPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure UpdateDoorStage;
    procedure btnJobSearchClick(Sender: TObject);
    procedure btnRemakeClick(Sender: TObject);
    procedure gvDoorOrderReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
    sJobID, sAction, sID : String;
  end;

var
  frmDoorOrderReport: TfrmDoorOrderReport;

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

uses udmDoorOrderReport, ufrmDateRange, ufrmAbout, uAssocExec, pctUserClass, ufrmSearchForm,
     udmGasBinder, ufrmProgress, ufrmDoorOrderingFinish, ufrmRemakeDoorOrderingFinish;

{$R *.dfm}

procedure TfrmDoorOrderReport.btnDateRangeClick(Sender: TObject);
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
      btnRefresh.Click;
    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
  end;  // try/finally
end;

procedure TfrmDoorOrderReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmDoorOrderReport.btnJobSearchClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmSearchForm = nil then
      Application.CreateForm(TfrmSearchForm, frmSearchForm);
    with frmSearchForm do begin
      frmSearchForm.ShowModal;
      end;
    finally
    FreeAndNil(frmSearchForm);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmDoorOrderReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL: String;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 7) then
    begin
      // current week
      if cxTabControl1.TabIndex = 2 then
      begin
        gvDoorOrderReportDoor_Ordered_Date.Tag := 0;
        gvDoorOrderReportDoor_Ordered_Date.GroupIndex := 0;
        gvDoorOrderReportDoor_Stage.GroupIndex := -1;
        gvDoorOrderReportDoor_Ordered_Date.DateTimeGrouping := dtgbyDate;
        //remake fields
        gvDoorOrderReportRemake.Visible := False;
        gvDoorOrderReportRemake_Reason.Visible := False;
        gvDoorOrderReportRemake_Resp_Company.Visible := False;
        gvDoorOrderReportRemake_Resp_Dept.Visible := False;
        gvDoorOrderReportRemake_Identified_During.Visible := False;
        gvDoorOrderReportRemake_OriginalPO.Visible := False;
        gvDoorOrderReportRemake_CabNum.Visible := False;
        gvDoorOrderReportRemake_WO.Visible := True;
      end;
      // last week
      if cxTabControl1.TabIndex = 3 then
      begin
        gvDoorOrderReportDoor_Ordered_Date.Tag := 0;
        gvDoorOrderReportDoor_Ordered_Date.GroupIndex := 0;
        gvDoorOrderReportDoor_Stage.GroupIndex := -1;
        gvDoorOrderReportDoor_Ordered_Date.DateTimeGrouping := dtgbyDate;
        //remake fields
        gvDoorOrderReportRemake.Visible := False;
        gvDoorOrderReportRemake_Reason.Visible := False;
        gvDoorOrderReportRemake_Resp_Company.Visible := False;
        gvDoorOrderReportRemake_Resp_Dept.Visible := False;
        gvDoorOrderReportRemake_Identified_During.Visible := False;
        gvDoorOrderReportRemake_OriginalPO.Visible := False;
        gvDoorOrderReportRemake_CabNum.Visible := False;
        gvDoorOrderReportRemake_WO.Visible := True;
      end;
      // group by week
      if cxTabControl1.TabIndex = 4 then
      begin
        gvDoorOrderReportDoor_Ordered_Date.Tag := cRangebyWeek;
        gvDoorOrderReportDoor_Ordered_Date.GroupIndex := 0;
        gvDoorOrderReportDoor_Stage.GroupIndex := -1;
        gvDoorOrderReportDoor_Ordered_Date.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        //remake fields
        gvDoorOrderReportRemake.Visible := False;
        gvDoorOrderReportRemake_Reason.Visible := False;
        gvDoorOrderReportRemake_Resp_Company.Visible := False;
        gvDoorOrderReportRemake_Resp_Dept.Visible := False;
        gvDoorOrderReportRemake_Identified_During.Visible := False;
        gvDoorOrderReportRemake_OriginalPO.Visible := False;
        gvDoorOrderReportRemake_CabNum.Visible := False;
        gvDoorOrderReportRemake_WO.Visible := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        gvDoorOrderReportDoor_Ordered_Date.Tag := cRangeByMonth;
        gvDoorOrderReportDoor_Ordered_Date.GroupIndex := 0;
        gvDoorOrderReportDoor_Stage.GroupIndex := -1;
        gvDoorOrderReportDoor_Ordered_Date.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        //remake fields
        gvDoorOrderReportRemake.Visible := False;
        gvDoorOrderReportRemake_Reason.Visible := False;
        gvDoorOrderReportRemake_Resp_Company.Visible := False;
        gvDoorOrderReportRemake_Resp_Dept.Visible := False;
        gvDoorOrderReportRemake_Identified_During.Visible := False;
        gvDoorOrderReportRemake_OriginalPO.Visible := False;
        gvDoorOrderReportRemake_CabNum.Visible := False;
        gvDoorOrderReportRemake_WO.Visible := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 6 then
      begin
        gvDoorOrderReportDoor_Ordered_Date.Tag := cRangeByQuarter;
        gvDoorOrderReportDoor_Ordered_Date.GroupIndex := 0;
        gvDoorOrderReportDoor_Stage.GroupIndex := -1;
        gvDoorOrderReportDoor_Ordered_Date.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        //remake fields
        gvDoorOrderReportRemake.Visible := False;
        gvDoorOrderReportRemake_Reason.Visible := False;
        gvDoorOrderReportRemake_Resp_Company.Visible := False;
        gvDoorOrderReportRemake_Resp_Dept.Visible := False;
        gvDoorOrderReportRemake_Identified_During.Visible := False;
        gvDoorOrderReportRemake_OriginalPO.Visible := False;
        gvDoorOrderReportRemake_CabNum.Visible := False;
        gvDoorOrderReportRemake_WO.Visible := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 7 then
      begin
        gvDoorOrderReportDoor_Ordered_Date.Tag := cRangeByYear;
        gvDoorOrderReportDoor_Ordered_Date.GroupIndex := 0;
        gvDoorOrderReportDoor_Stage.GroupIndex := -1;
        gvDoorOrderReportDoor_Ordered_Date.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        //remake fields
        gvDoorOrderReportRemake.Visible := False;
        gvDoorOrderReportRemake_Reason.Visible := False;
        gvDoorOrderReportRemake_Resp_Company.Visible := False;
        gvDoorOrderReportRemake_Resp_Dept.Visible := False;
        gvDoorOrderReportRemake_Identified_During.Visible := False;
        gvDoorOrderReportRemake_OriginalPO.Visible := False;
        gvDoorOrderReportRemake_CabNum.Visible := False;
        gvDoorOrderReportRemake_WO.Visible := True;
      end
      // ORIGINAL DOOR PROCESSING GRID
      else
      if cxTabControl1.TabIndex = 0 then
      begin
        gvDoorOrderReportDoor_Ordered_Date.Tag := 0;
        gvDoorOrderReportDoor_Stage.GroupIndex := 0;
        gvDoorOrderReportDoor_Ordered_Date.GroupIndex := -1;
        gvDoorOrderReportDoor_Ordered_Date.SortIndex := 0;
        gvDoorOrderReportDoor_Ordered_Date.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        //remake fields
        gvDoorOrderReportRemake.Visible := False;
        gvDoorOrderReportRemake_Reason.Visible := False;
        gvDoorOrderReportRemake_Resp_Company.Visible := False;
        gvDoorOrderReportRemake_Resp_Dept.Visible := False;
        gvDoorOrderReportRemake_Identified_During.Visible := False;
        gvDoorOrderReportRemake_OriginalPO.Visible := False;
        gvDoorOrderReportRemake_CabNum.Visible := False;
        gvDoorOrderReportRemake_WO.Visible := True;
      end
      // REMAKE DOOR PROCESSING GRID
      else
      if cxTabControl1.TabIndex = 1 then
      begin
        gvDoorOrderReportDoor_Ordered_Date.Tag := 0;
        gvDoorOrderReportDoor_Stage.GroupIndex := 0;
        gvDoorOrderReportDoor_Ordered_Date.GroupIndex := -1;
        gvDoorOrderReportDoor_Ordered_Date.SortIndex := 0;
        gvDoorOrderReportDoor_Ordered_Date.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
        //remake fields
        gvDoorOrderReportRemake.Visible := False;
        gvDoorOrderReportRemake_Reason.Visible := False;
        gvDoorOrderReportRemake_Resp_Company.Visible := False;
        gvDoorOrderReportRemake_Resp_Dept.Visible := False;
        gvDoorOrderReportRemake_Identified_During.Visible := False;
        gvDoorOrderReportRemake_OriginalPO.Visible := False;
        gvDoorOrderReportRemake_CabNum.Visible := True;
        gvDoorOrderReportRemake_WO.Visible := True;
      end;

      cxGrid1Level1.GridView:= gvDoorOrderReport;

      with dmDoorOrderReport.qryReport do
      begin
        Close;
        SQL.Clear;

        sSQL :='SELECT * FROM DoorOrders_View ' ;

        // current week
        if (cxtabControl1.TabIndex = 2) then
        begin
        //Set Week variable equal to beginning and ending dates of week
          WeekBeginning := StartOfTheWeek(DateOf(Now));
          WeekEnding    := EndOfTheWeek(DateOf(Now));
          sSql := sSql + 'WHERE (Door_Ordered_Date >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Door_Ordered_Date <= ''' + DateToStr(WeekEnding)    + ''')  ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //  last week
        else
        if (cxtabControl1.TabIndex = 3) then
        begin
          //Set Week variable equal to beginning and ending dates of week
          WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
          WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
          sSql := sSql + 'WHERE (Door_Ordered_Date >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Door_Ordered_Date <= ''' + DateToStr(WeekEnding)    + ''')  ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //  ORIGINAL ORDER PROCESSING GRID
        else
        if (cxtabControl1.TabIndex = 0) then
        begin
          sSQL :='SELECT * FROM DoorOrders_View ' ;
          //change to DoorReceivedDate after updating records
          sSql := sSql + 'WHERE (Door_Ordered_Date is not null) AND ((Remake IS NULL) OR (Remake = 0)) ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        end
        //  REMAKE ORDER PROCESSING GRID
        else
        if (cxtabControl1.TabIndex = 1) then
        begin
          sSQL :='SELECT * FROM DoorOrders_View ' ;
          //change to DoorReceivedDate after updating records
          sSql := sSql + 'WHERE (Door_Ordered_Date is not null) AND (Remake = 1) ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        end
        //other views
        else
        begin
          sSql := sSql + 'WHERE (Door_Ordered_Date >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Door_Ordered_Date <= ''' + DateToStr(YearEnding)    + ''')  ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        end;
        sSql := sSql + ' ORDER BY Door_Ordered_Date';
        Sql.Add(sSql);
        Open;
      end;    // with
    end;

    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 2) then PCTExpandAll1.Click;

    if (cxTabControl1.TabIndex < 2) then
    with gvDoorOrderreport.DataController.Filter do
    begin
      Clear;
      Root.AddItem(gvDoorOrderReportDoor_Stage,foNotLike, '3%', 'Stage 3 - Door Orders Complete');
      Active := True;
    end;
  finally
  	// free resources
    Screen.Cursor:= crDefault;
    Self.ShowStatusMsg(' ');
  end;  // try/finally

end;

procedure TfrmDoorOrderReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.2z';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;

    // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmDoorOrderReport.FormShow(Sender: TObject);
var
  sSql : String;
begin
  inherited;
  SaveGridToRegistry(gvDoorOrderReport);

  UpdateDoorStage;

  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

procedure TfrmDoorOrderReport.gvDoorOrderReportCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) then AAllow:= False;
end;

procedure TfrmDoorOrderReport.UpdateDoorStage;
var
  sSql : String;
begin
  //UPDATE Door Stage
  sSql := 'UPDATE DoorOrders SET Door_Stage = ''1 - Confirm Door Orders'' WHERE ((Door_Confirmed_Box is null) OR (Door_Confirmed_Box = 0)) ';
  dmDoorOrderReport.ADOCommand1.CommandText := sSql;
  dmDoorOrderReport.ADOCommand1.Execute;
  sSql := 'UPDATE DoorOrders SET Door_Stage = ''2 - Receive Door Orders'' WHERE (Door_Confirmed_Box = 1)';
  dmDoorOrderReport.ADOCommand1.CommandText := sSql;
  dmDoorOrderReport.ADOCommand1.Execute;
  sSql := 'UPDATE DoorOrders SET Door_Stage = ''3 - Door Order Complete'' WHERE (Door_Received_Box = 1)';
  dmDoorOrderReport.ADOCommand1.CommandText := sSql;
  dmDoorOrderReport.ADOCommand1.Execute;
end;

procedure TfrmDoorOrderReport.gvDoorOrderReportColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmDoorOrderReport.gvDoorOrderReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDoorOrderReport.gvDoorOrderReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(cxGrid1Level1.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByWeek) then
      begin
        if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
          AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
        else
          AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByYear) then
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

procedure TfrmDoorOrderReport.gvDoorOrderReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByWeek) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    else
    if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByMonth) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    else
    if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    else
    if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByYear) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := AYear - AYear2;
    end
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

procedure TfrmDoorOrderReport.gvDoorOrderReportDblClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  if cxTabControl1.TabIndex = 1 then
  begin
    try
      if frmRemakeDoorOrderingFinish = nil then
        Application.CreateForm(TfrmRemakeDoorOrderingFinish, frmRemakeDoorOrderingFinish);

      iRecordID  := gvDoorOrderReport.Controller.SelectedRecords[0].RecordIndex;
      sJobID     := gvDoorOrderReport.DataController.GetValue(iRecordID, gvDoorOrderReportJobID.Index);

      with frmRemakeDoorOrderingFinish do
      begin
        frmRemakeDoorOrderingFinish.sJobID   := self.sJobID;
        frmRemakeDoorOrderingFinish.ShowModal;
      end;
    finally
      FreeAndNil(frmRemakeDoorOrderingFinish);
      dmDoorOrderReport.qryReport.Close;
      dmDoorOrderReport.qryReport.Open;
      PCTExpandAll1.Click;
    end;

    with gvDoorOrderReport.DataController.DataSet do
    begin
      Locate('ID', sJobID,[]);
    end;
  end
  else
  begin
    try
      if frmDoorOrderingFinish = nil then
        Application.CreateForm(TfrmDoorOrderingFinish, frmDoorOrderingFinish);

      iRecordID  := gvDoorOrderReport.Controller.SelectedRecords[0].RecordIndex;
      sJobID     := gvDoorOrderReport.DataController.GetValue(iRecordID, gvDoorOrderReportJobID.Index);
      sID        := gvDoorOrderReport.DataController.GetValue(iRecordID, gvDoorOrderReportID.Index);

      with frmDoorOrderingFinish do
      begin
        frmDoorOrderingFinish.sJobID   := self.sJobID;
        frmDoorOrderingFinish.sID      := self.sID;
        frmDoorOrderingFinish.ShowModal;
      end;
    finally
      FreeAndNil(frmDoorOrderingFinish);
      dmDoorOrderReport.qryReport.Close;
      dmDoorOrderReport.qryReport.Open;
      PCTExpandAll1.Click;
    end;

    with gvDoorOrderReport.DataController.DataSet do
    begin
      Locate('ID', sJobID,[]);
    end;
  end;

  UpdateDoorStage;

  Screen.Cursor := crDefault;
end;

procedure TfrmDoorOrderReport.gvDoorOrderReportDoor_Received_BoxPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  sOldValue : String;
begin
  inherited;

  //CALCULATE COMPLETED QTY
  gvDoorOrderReport.DataController.DataSet.FieldValues['Door_Received_Box']   := True;
  gvDoorOrderReport.DataController.DataSet.FieldValues['Door_Received_Date']  := Now;
  gvDoorOrderReport.DataController.DataSet.FieldValues['Door_Received_By']    := gasBinder.UserID;
  gvDoorOrderReport.DataController.DataSet.Post;
  UpdateDoorStage;
  PCTExpandAll1.Click;
end;

function TfrmDoorOrderReport.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

function TfrmDoorOrderReport.VarNullToZero(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := '0'
  else
    Result := varValue;
end;

procedure TfrmDoorOrderReport.gvDoorOrderReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmDoorOrderReport.gvDoorOrderReportEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmDoorOrderReport.gvDoorOrderReportKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmDoorOrderReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(Self);
end;

procedure TfrmDoorOrderReport.btnRemakeClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmSearchForm = nil then Application.CreateForm(TfrmSearchForm, frmSearchForm);
    with frmSearchForm do
    begin
      frmSearchForm.sAction   := 'ADD';
      frmSearchForm.ShowModal;
    end;
  finally
      FreeAndNil(frmSearchForm);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmDoorOrderReport.btnResetClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(cxGrid1Level1.GridView));
  btnRefresh.Click;
end;

function TfrmDoorOrderReport.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmDoorOrderReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

function TfrmDoorOrderReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;


function TfrmDoorOrderReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
procedure TfrmDoorOrderReport.ExecuteApp(sAppName, sPath: String);
var sPswrd, sColSec, sCommandLine, sAppName1, sDir: String;
    AssExc: TAssocExec;
    sAppType,sCurrDir: String;
begin
  try

    with frmProgress do begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';// + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
//      frmProgress.Show;
//      frmProgress.Update;
//      AppLog.Msg := 'Executing: ' + sAppName;
    end;    // with
    Application.ProcessMessages;

    // remove the application parameters
    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
//    sCurrDir := RemoveLastPart(sCurrDir);
    ShowStatusMsg(sCurrDir);
//    sAppName1 := ExtractFileName(sAppName);
    if (not FileExists(sAppName1)) then begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName); //calls gasGUM, which will execute the app.
//      AppLog.Msg := '  Update required for ' + ExtractFileName(sAppName1);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with JvCreateProcess do begin
      // execute the app
      frmProgress.Update;
      Application.ProcessMessages;
//      AppLog.Msg := '  Executing: ['+ sCommandLine + ']';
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
procedure TfrmDoorOrderReport.GetLatestAppVersion(sSentAppName: String);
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
  with dmGASBinder.qrySearch do
  begin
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

procedure TfrmDoorOrderReport.Format2DigitYear(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
var
  DateVal: TDateTime;
  sDate: String;
begin
  inherited;
  if Pos(':',AText) > 0 then
  begin
    AText := Copy(AText, Pos(':',AText)+1, Length(AText));
    Trim(AText);
  end;

  if AText <> '' then
  begin
    DateVal := StrToDateTime(AText);
    sDate   := IntToStr(YearOf(DateVal));
    if Length(sDate) = 4 then
    begin
      sDate[1] := #0;//sDate[3];
      sDate[2] := #0;//sDate[4];
      sDate := Trim(sDate);
    end;
    AText:= IntToStr(MonthOf(DateVal)) + '/' + IntToStr(DayOf(DateVal)) + '/' + sDate;
  end;
end;

end.
