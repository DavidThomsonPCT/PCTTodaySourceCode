unit ufrmCutReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxPSCore, dxPScxCommon, ImgList, DB, ADODB, 
  cxGridCustomPopupMenu, cxGridPopupMenu, cxPC, ComCtrls, ToolWin,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, DateUtils, cxCustomData,
  cxVariants, cxCalendar, cxGraphics, cxContainer,
  cxEdit, cxLabel, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxFilter, cxData,
  cxDataStorage, cxDBData, cxCurrencyEdit, cxCalc, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, ugasBinder, upctSecureForm, cxTextEdit, cxGridExportLink,
  cxDateUtils,
  PCTCollapseAll, PCTExpandAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTRefreshButton, PCTResetGrid, JvCreateProcess, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, Vcl.ExtCtrls, Vcl.Menus, JvMenus, JvComponentBase,
  JvSystemPopup, dxBarBuiltInMenu, dxScrollbarAnnotations, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts, System.ImageList, cxImageList;

type
  TfrmCutReport = class(TPCTSecureForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxTabControl1: TcxTabControl;
    grdReport: TcxGrid;
    tvReport: TcxGridDBTableView;
    tvReportJobNum: TcxGridDBColumn;
    tvReportPart: TcxGridDBColumn;
    tvReportSales_Class: TcxGridDBColumn;
    tvReportBidtype: TcxGridDBColumn;
    tvReportContractor: TcxGridDBColumn;
    tvReportBuyer: TcxGridDBColumn;
    tvReportOwner: TcxGridDBColumn;
    tvReportJob_Name: TcxGridDBColumn;
    tvReportJob_Location: TcxGridDBColumn;
    tvReportSales_Initial: TcxGridDBColumn;
    tvReportteam: TcxGridDBColumn;
    tvReportFinalized_Sales: TcxGridDBColumn;
    tvReportFinalized_Sales_Amount: TcxGridDBColumn;
    tvReportLF_Size_Final: TcxGridDBColumn;
    tvReportNumber_Of_Units: TcxGridDBColumn;
    tvReportsite_ready_date: TcxGridDBColumn;
    tvReportcommitted_delivery_date: TcxGridDBColumn;
    tvReportorders: TcxGridDBColumn;
    tvReportshipped: TcxGridDBColumn;
    tvReportplanned_install_date: TcxGridDBColumn;
    tvReportplanned_shipped_date: TcxGridDBColumn;
    tvReportInstallFinished: TcxGridDBColumn;
    tvReportclosed_by_payment: TcxGridDBColumn;
    tvReportFinal_Invoice: TcxGridDBColumn;
    tvReportJobID: TcxGridDBColumn;
    lvReport: TcxGridLevel;
    tvReportmanuf_nailed: TcxGridDBColumn;
    tvReportno_finish: TcxGridDBColumn;
    tvReportclear_finish: TcxGridDBColumn;
    tvReportstain_finish: TcxGridDBColumn;
    tvReportpercent_finish_final: TcxGridDBColumn;
    tvReportfinish_type: TcxGridDBColumn;
    tvReportPaint_LF: TcxGridDBColumn;
    tvReportDepartment: TcxGridDBColumn;
    tvReportcut_job: TcxGridDBColumn;
    tvReportbidsubmitted: TcxGridDBColumn;
    tvReportbidamount: TcxGridDBColumn;
    tvReportLFbid: TcxGridDBColumn;
    tvReportApproved_Sales: TcxGridDBColumn;
    tvReportSales_Amount: TcxGridDBColumn;
    tvReportLF_SIZE: TcxGridDBColumn;
    tvReportPercentDate: TcxGridDBColumn;
    tvReportCurrentPercent: TcxGridDBColumn;
    tvReportCurrentAmount: TcxGridDBColumn;
    tvReportAddedPercent: TcxGridDBColumn;
    tvReportAddedAmount: TcxGridDBColumn;
    JvCreateProcess: TJvCreateProcess;
    tvReportMfg_Start: TcxGridDBColumn;
    tvReportPaint_Glaze: TcxGridDBColumn;
    tvReportStain_Glaze: TcxGridDBColumn;
    tvReportSpecial_Paint: TcxGridDBColumn;
    tvReportSpecial_Stain: TcxGridDBColumn;
    tvReportStainDeptTotal: TcxGridDBColumn;
    tvReportPaintDeptTotal: TcxGridDBColumn;
    tvReportStainQtyTotal: TcxGridDBColumn;
    tvReportPaintQtyTotal: TcxGridDBColumn;
    tvReportPercent_Complete_Finish: TcxGridDBColumn;
    tvReportWood_Type_Final: TcxGridDBColumn;
    tvReportCustomer_Expected_Delivery: TcxGridDBColumn;
    tvReportClosed_by_Mfg: TcxGridDBColumn;
    imgLstSortGlyphs: TcxImageList;
    pmPeriod: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    N3: TMenuItem;
    Clear1: TMenuItem;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    btnReset: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton9: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport1: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    ToolButton3: TToolButton;
    ToolButton5: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnExport1Click(Sender: TObject);
    procedure grdFinalizedSalesReportYearToDateDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvReportCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; var AText: String);
    procedure tvReportCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvReportpercent_finish_finalGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvCurrentWeekpercent_finish_finalGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvLastWeekpercent_finish_finalGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvReportCurrentPercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnResetClick(Sender: TObject);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure tvReportMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    HitColumn : integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
  end;

var
  LOCAL_APP_FOLDER:   ShortString;
  SHARED_APP_FOLDER:  ShortString;
  SHARED_ROOT_FOLDER: ShortString;

const
  // grouping constants
  cGroupByWeek    = 2;   
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmCutReport: TfrmCutReport;

implementation

uses StrUtils, ufrmDateRange, uGridOperations, udmCutReport, ufrmAbout,
  uVersioning, ufrmProgress, udmGASBinder, uAssocExec;

{$R *.dfm}

procedure TfrmCutReport.FormCreate(Sender: TObject);
begin
  AppLog.Msg := 'ENTER frmCutReport.FormCreate()';
  FormRev := '1.1s';
  inherited;
  AppLog.Msg := '  EXIT inherited pctSecureForm';
  WindowState := wsMaximized;
  AppLog.Msg := 'EXIT frmCutReport.FormCreate()';
  TdxVisualRefinements.Reset;
end;

procedure TfrmCutReport.FormShow(Sender: TObject);
var
  i: integer;
begin
  inherited;
  cxTabControl1Change(self);
  SaveGridToRegistry(tvReport);
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
end;

procedure TfrmCutReport.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  Action := caFree;
  dmCutReport.dbMPCS.Connected := False;
  FreeAndNil(dmcutReport);
end;

procedure TfrmCutReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding : TDateTime;
  i: Integer;
  j: Integer;
  sSQLString, sSql: String;
begin
  AppLog.Msg := 'ENTER frmCutReport.cxTabControl1Change()';
  inherited;
  AppLog.Msg := '  EXIT inherit pctSecureForm';
  try
    btnDateRange.Enabled:= False;
    screen.Cursor:= crSQLWait;
    // define the standard queries field list

    // Date Range / Market views
    if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 6) then begin  //Finalized by Year
      AppLog.Msg := ' ENTER setup YTDGridView';
      btnDateRange.Enabled := True;
      tvReportBidType.GroupIndex := -1;
      tvReportMfg_Start.GroupIndex := 0;
      // current week
      if cxTabControl1.TabIndex = 0 then begin
        tvReportMfg_Start.Tag := 0;
//        tvReportcut_job.SortIndex := 0;
//        tvReportcut_job.SortOrder := soAscending;
//        tvReportorders.SortIndex  := 1;
//        tvReportorders.SortOrder  := soAscending;
      end;
      // last week
      if cxTabControl1.TabIndex = 1 then begin
        tvReportMfg_Start.Tag := 0;
//        tvReportcut_job.SortIndex := 0;
//        tvReportcut_job.SortOrder := soAscending;
//        tvReportorders.SortIndex  := 1;
//        tvReportorders.SortOrder  := soAscending;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        tvReportMfg_Start.Tag := cGroupByWeek;
//        tvReportcut_job.SortIndex := 0;
//        tvReportcut_job.SortOrder := soAscending;
//        tvReportorders.SortIndex  := 1;
//        tvReportorders.SortOrder  := soAscending;
      end
      // group by month
      else if cxTabControl1.TabIndex = 3 then begin
        tvReportMfg_Start.Tag := cGroupByMonth;
//        tvReportcut_job.SortIndex := 0;
//        tvReportcut_job.SortOrder := soAscending;
//        tvReportorders.SortIndex  := 1;
//        tvReportorders.SortOrder  := soAscending;
      end
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then begin
        tvReportMfg_Start.Tag := cGroupByQuarter;
//        tvReportcut_job.SortIndex := 0;
//        tvReportcut_job.SortOrder := soAscending;
//        tvReportorders.SortIndex  := 1;
//        tvReportorders.SortOrder  := soAscending;
      end
      // group by quarteryear
      else if cxTabControl1.TabIndex = 5 then begin
        tvReportMfg_Start.Tag := cGroupByYear;
//        tvReportcut_job.SortIndex := 0;
//        tvReportcut_job.SortOrder := soAscending;
//        tvReportorders.SortIndex  := 1;
//        tvReportorders.SortOrder  := soAscending;
      end
      // group by market
      else if cxTabControl1.TabIndex = 6 then begin
        tvReportMfg_Start.GroupIndex := -1;
//        tvReportBidType.GroupIndex := 0;
        tvReportorders.SortIndex  := 1;
      end;

      lvReport.GridView := tvReport;

      with dmCutReport.qryReport do begin
        Close;
        SQL.Clear;
        sSQL := 'SELECT *, (coalesce(Clear_Finish, 0) + (coalesce(Stain_Finish, 0)*2) + (coalesce(Stain_Glaze, 0)*3) + (coalesce(Special_Stain, 0)*4)) AS StainDeptTotal, ';
        sSql := sSql + ' (coalesce(Paint_LF, 0) + (coalesce(Paint_Glaze, 0)*1.4) + (coalesce(Special_Paint, 0)*2.5)) AS PaintDeptTotal, ';
        sSql := sSql + '(coalesce(Clear_Finish, 0) + coalesce(Stain_Finish, 0) + coalesce(Stain_Glaze, 0) + coalesce(Special_Stain, 0)) AS StainQtyTotal, ';
        sSql := sSql + '(coalesce(Paint_LF, 0) + coalesce(Paint_Glaze, 0) + coalesce(Special_Paint, 0)) AS PaintQtyTotal FROM CutReportView ' ;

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
          sSql := sSql + 'WHERE (Mfg_Start > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          PCTExpandAll1.Click;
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
          sSql := sSql + 'WHERE (Mfg_Start > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          PCTExpandAll1.Click;
        end
        //other views
        else begin
          sSql := sSql + 'WHERE (Mfg_Start >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        end;    // with
        sSql := sSql + 'ORDER BY Mfg_Start, orders ';
        Sql.Add(sSql);
        Open;
    end;
      AppLog.Msg := ' EXIT setup Date Range GridView';
    end;
  finally
  	// free resources
    screen.Cursor:= crArrow;
    PCTCollapseAll1.Click;
  end;  // try/finally
  AppLog.Msg := 'EXIT frmCutReport.cxTabControl1Change()';
end;

procedure TfrmCutReport.btnExport1Click(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmCutReport.btnResetClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvReport.GridView));
  PCTRefreshButton1.Click;
end;

// custom compare for  mo/ qtr/ yr
procedure TfrmCutReport.grdFinalizedSalesReportYearToDateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

    //group by week
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin

    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin

    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin

    Compare := VarCompare(StartDateOfQuarter(V1{, True}), StartDateOfQuarter(V2{, True}));

  end
  //group by year
  else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

// show custom group text
procedure TfrmCutReport.tvReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvReport.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end      
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;          
  end;    // for
end;

procedure TfrmCutReport.tvReportMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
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
    end;
  end;
end;

procedure TfrmCutReport.tvReportpercent_finish_finalGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
    if (AText <> NULL) AND (AText <> '') then
    AText := AText + '%';
end;

// format percent of total finalized amount
procedure TfrmCutReport.grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: String);
begin
  inherited;
  AText:= StringReplace(AText, '$', '', [rfReplaceAll]);
  if AText <> '' then
    AText:= LeftStr(AText, Pos('.', AText) + 4) + '%';
end;

procedure TfrmCutReport.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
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

procedure TfrmCutReport.GroupThisColumnByDay1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp)
end;

procedure TfrmCutReport.GroupThisColumnByMonth1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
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

procedure TfrmCutReport.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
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

procedure TfrmCutReport.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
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

// implement a date range
procedure TfrmCutReport.btnDateRangeClick(Sender: TObject);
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

// display filtered columns in sky blue
procedure TfrmCutReport.gvCurrentWeekpercent_finish_finalGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
    if (AText <> NULL) AND (AText <> '') then
    AText := AText + '%';
end;

procedure TfrmCutReport.gvLastWeekpercent_finish_finalGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) OR (AText <> '') then begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmCutReport.tvReportCurrentPercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) OR (AText <> '') then begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmCutReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

// return the quarter a date is in
function TfrmCutReport.GetDateQuarterValue(ADate: TDateTime): String;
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

// return starting month of quarter
function TfrmCutReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

// return a dates starting quarter date
function TfrmCutReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

// return a dates ending quarter date
function TfrmCutReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmCutReport.GetLatestAppVersion(sSentAppName: String);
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

//-----------------------------------------------------------------------------
// execute an application... note sAppName must have full path if sPath is empty or null
// if sPath is empty, then application comes from the MyApps location.
// if sPath contains a value, then the application is a pctToday module.
//-----------------------------------------------------------------------------
procedure TfrmCutReport.ExecuteApp(sAppName, sPath: String);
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

end.
