unit ufrmProductLineAudit;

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
  cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, Data.Win.ADODB, Vcl.StdCtrls, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, cxImageComboBox, dxPSImgLnk,
  dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmProductLineAudit = class(TPCTSecureForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    SaveDialog1: TSaveDialog;
    JvCreateProcess: TJvCreateProcess;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdOverview: TcxGrid;
    tvOverview: TcxGridDBTableView;
    lvOverview: TcxGridLevel;
    pnlToolBar: TPanel;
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
    dsOverview: TDataSource;
    tvOverviewProductLine: TcxGridDBColumn;
    tvOverviewProductLineID: TcxGridDBColumn;
    tvOverviewJobID: TcxGridDBColumn;
    tvOverviewJobNum: TcxGridDBColumn;
    tvOverviewPart: TcxGridDBColumn;
    tvOverviewSales_Class: TcxGridDBColumn;
    tvOverviewMarkets: TcxGridDBColumn;
    tvOverviewLead_Provider: TcxGridDBColumn;
    tvOverviewLead_Type: TcxGridDBColumn;
    tvOverviewLead_Category: TcxGridDBColumn;
    tvOverviewLead_Source: TcxGridDBColumn;
    tvOverviewContractor: TcxGridDBColumn;
    tvOverviewBuyer: TcxGridDBColumn;
    tvOverviewOwner: TcxGridDBColumn;
    tvOverviewJob_Name: TcxGridDBColumn;
    tvOverviewStreet_Num: TcxGridDBColumn;
    tvOverviewStreet_Name: TcxGridDBColumn;
    tvOverviewJob_Location: TcxGridDBColumn;
    tvOverviewCabRep: TcxGridDBColumn;
    tvOverviewDepartment: TcxGridDBColumn;
    tvOverviewteam: TcxGridDBColumn;
    tvOverviewDesign_Deposit_Received: TcxGridDBColumn;
    tvOverviewReportDate: TcxGridDBColumn;
    tvOverviewShipped: TcxGridDBColumn;
    tvOverviewReportAmount: TcxGridDBColumn;
    tvOverviewUOM: TcxGridDBColumn;
    tvOverviewNumber_Of_Units: TcxGridDBColumn;
    tvOverviewStage: TcxGridDBColumn;
    tvOverviewMargin: TcxGridDBColumn;
    tvOverviewClosedBidDate: TcxGridDBColumn;
    tvOverviewClosedBidComment: TcxGridDBColumn;
    tvOverviewComputerCost: TcxGridDBColumn;
    tvOverviewResultingCabinetPrice: TcxGridDBColumn;
    tvOverviewBidScore: TcxGridDBColumn;
    tvOverviewSoldScore: TcxGridDBColumn;
    tvOverviewFinalizedScore: TcxGridDBColumn;
    tvOverviewProductRep: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    AuditTemplate1: TMenuItem;
    tvOverviewHasTemplate: TcxGridDBColumn;
    tvOverviewExempt: TcxGridDBColumn;
    tvOverviewExemptBy: TcxGridDBColumn;
    tvOverviewExemptDate: TcxGridDBColumn;
    ToolButton7: TToolButton;
    Reports1: TMenuItem;
    FailedCorrectedReport1: TMenuItem;
    qryOverview: TFDQuery;
    tvOverviewReportDate2: TcxGridDBColumn;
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
    procedure tvOverviewCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvOverviewCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvOverviewDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvOverviewProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvOverviewDblClick(Sender: TObject);
    procedure tvOverviewBidScoreStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure NewForm1Click(Sender: TObject);
    procedure AuditTemplate1Click(Sender: TObject);
    procedure FailedCorrectedReport1Click(Sender: TObject);
  private
    { Private declarations }
    procedure LaunchReports(const sFile: string);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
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
  frmProductLineAudit: TfrmProductLineAudit;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses
  udmProductLineAudit, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout,
  uAssocExec, pctUserClass, uGasBinder, ufrmProgress, udmGasBinder,
  ufrmProductLineScore;

{$R *.dfm}

// implement a date range
procedure TfrmProductLineAudit.AuditTemplate1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmPLAuditTemplate.exe');
end;

procedure TfrmProductLineAudit.btnDateRangeClick(Sender: TObject);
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

procedure TfrmProductLineAudit.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdOverview, False, True, True, 'xls');
  end;
end;

procedure TfrmProductLineAudit.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmProductLineAudit.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvOverview.GridView));
  btnRefresh.Click;
end;

procedure TfrmProductLineAudit.FailedCorrectedReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmFailedCorrectedAuditReport.exe');
end;

procedure TfrmProductLineAudit.FormCreate(Sender: TObject);
begin
  FormRev := '2.0i';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;

  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmProductLineAudit.FormShow(Sender: TObject);
var
  fltr1, fltr2: TcxFilterCriteriaItemList;
begin
  inherited;

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  with tvOverview.DataController.Filter do
  begin
    Clear;
    begin
      Root.Clear;
      fltr1 := Root.AddItemList(fboAND);

      fltr1.AddItem(tvOverviewHasTemplate, foEqual, 1,'Yes');
      fltr1.AddItem(tvOverviewExempt, foEqual, 0,'No');

      fltr2 := fltr1.AddItemList(fboOR);
      fltr2.AddItem(tvOverviewBidScore, foEqual, Null,'Blank');
      fltr2.AddItem(tvOverviewBidScore, foEqual, 'Fail','Fail');

      fltr2 := fltr1.AddItemList(fboOR);
      fltr2.AddItem(tvOverviewSoldScore, foEqual, Null,'Blank');
      fltr2.AddItem(tvOverviewSoldScore, foEqual, 'Fail','Fail');

      fltr2 := fltr1.AddItemList(fboOR);
      fltr2.AddItem(tvOverviewFinalizedScore, foEqual, Null,'Blank');
      fltr2.AddItem(tvOverviewFinalizedScore, foEqual, 'Fail','Fail');
      Active := True;
    end;
  end;

  SaveGridToRegistry(tvOverview);
  cxTabControl1Change(self);
end;

 procedure TfrmProductLineAudit.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  TotalTime: Integer;
  StartTime: TDateTime;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  StartTime := Now;
  Self.ShowStatusMsg('Loading Product Lines Overview Data...');
  dxComponentPrinter1Link1.ReportTitle.Text := 'Product Lines Overview';
  lvOverview.GridView:= tvOverview;

  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);

  if (cxTabControl1.TabIndex < 2) then
  begin
    tvOverviewReportDate.GroupIndex := 0;
    tvOverviewStage.GroupIndex := 1;
    tvOverviewProductLine.GroupIndex := 2;
  end;

  if (cxTabControl1.TabIndex > 1) and (cxTabControl1.TabIndex <= 5) then
  begin
    tvOverviewStage.GroupIndex := 0;
    tvOverviewProductLine.GroupIndex := 1;
    tvOverviewReportDate.GroupIndex := 2;
    tvOverviewReportDate2.SortOrder := TcxDataSortOrder.soAscending;
  end;

  tvOverviewReportDate.Tag := 0;

  if (cxTabControl1.TabIndex < 2) then
    tvOverviewReportDate.DateTimeGrouping := dtgbyDate
  else
    tvOverviewReportDate.DateTimeGrouping := dtgbyDateAndTime;

  if cxTabControl1.TabIndex = 2 then tvOverviewReportDate.Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 3 then tvOverviewReportDate.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 4 then tvOverviewReportDate.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 5 then tvOverviewReportDate.Tag := cGroupByYear;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  qryOverview.Close;

  if (cxtabControl1.TabIndex = 0) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now));
    WeekEnding    := EndOfTheWeek(DateOf(Now));
    qryOverview.ParamByName('StartDate').AsDateTime := WeekBeginning;
    qryOverview.ParamByName('EndDate').AsDateTime := WeekEnding;

    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  //  last week
  else
  if  (cxtabControl1.TabIndex = 1) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
    WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
    qryOverview.ParamByName('StartDate').AsDateTime := WeekBeginning;
    qryOverview.ParamByName('EndDate').AsDateTime := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  //other views
  else
  begin
    qryOverview.ParamByName('StartDate').AsDateTime := YearBeginning;
    qryOverview.ParamByName('EndDate').AsDateTime := YearEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  end;
  qryOverView.Open();
  // free resources
  PCTCollapseAll1.Click;
  Screen.Cursor:= crDefault;
  TotalTime:= SecondsBetween(StartTime, Now);
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
end;

// return the quarter a date is in
function TfrmProductLineAudit.GetDateQuarterValue(ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  i := dxGetDateElement(ADate, demonth);
  iQtr := 0;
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

procedure TfrmProductLineAudit.GetLatestAppVersion(sSentAppName: String);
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

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);
  sWorkingDirectory:=  GetCurrentDir;
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then
  begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then
    begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end
    else
    begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;

  sCommandLine :=
    SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName +
      ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
      ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;

  AppLog.Msg := 'CommandLine = ' + sCommandLine;
  Applog.Msg := 'Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

  with JvCreateProcess do
  begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do
    begin
      Sleep(100);
      Application.ProcessMessages;
    end;
    WaitForTerminate:= bWaitForTerminate;
  end;

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
end;

procedure TfrmProductLineAudit.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLineAudit.NewForm1Click(Sender: TObject);
begin
  inherited;
end;

// return starting month of quarter
function TfrmProductLineAudit.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := 0;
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

procedure TfrmProductLineAudit.tvOverviewBidScoreStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(cellValue, 'Pass')) then aStyle := dmProductLineAudit.styGreen
  else
  if (ContainsText(cellValue, 'Fail')) then aStyle := dmProductLineAudit.styRed
  else
  if (ContainsText(cellValue, 'Corrected')) then aStyle := dmProductLineAudit.styYellow;
end;

procedure TfrmProductLineAudit.tvOverviewCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductLineAudit.tvOverviewCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvOverview.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByWeek}) and
         (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0 {=cRangeByMonth}) and
        (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByQuarter}) and
        (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByYear}) and
        (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByYear) then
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

procedure TfrmProductLineAudit.tvOverviewDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else
    if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else
    if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else
    if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cGroupByYear) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmProductLineAudit.tvOverviewDblClick(Sender: TObject);
var
  iRecordID, FID: integer;
  frmProductLineScore: TfrmProductLineScore;
  sJobID, sProductLine, sProductLineID, sStage, sJobDate: String;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  FID := -1;
  try
    iRecordID := tvOverview.Controller.SelectedRecords[0].RecordIndex;
    FID := StrToIntDef(VarToStr(tvOverview.DataController.GetValue(iRecordID, tvOverviewProductLineID.Index)),0);
    FBookMark := TcxGridDBTableView(grdOverview.ActiveView).DataController.DataSet.BookMark;
    sJobID := VarToStr(tvOverview.DataController.GetValue(iRecordID, tvOverviewJobID.Index));
    sProductLine := VarToStr(tvOverview.DataController.GetValue(iRecordID, tvOverviewProductLine.Index));
    sProductLineID := VarToStr(tvOverview.DataController.GetValue(iRecordID, tvOverviewProductLineID.Index));
    sStage := VarToStr(tvOverview.DataController.GetValue(iRecordID, tvOverviewStage.Index));
    sJobDate := VarToStr(tvOverview.DataController.GetValue(iRecordID, tvOverviewReportDate.Index));

    tvOverview.Controller.GoToNext(False);
    iRecordID := tvOverview.Controller.SelectedRecords[0].RecordIndex;
    FID := StrToIntDef(VarToStr(tvOverview.DataController.GetValue(iRecordID, tvOverviewProductLineID.Index)),0);

    sStage := Copy(sStage,5, Length(sStage) - 4);
    sProductLine := Copy(sProductLine,5, Length(sProductLine) - 4);

    frmProductLineScore := TfrmProductLineScore.Create(Self);
    try
      frmProductLineScore.JobID := StrToIntDef(sJobID,-1);
      frmProductLineScore.ProductLine := sProductLine;
      frmProductLineScore.ProductLineID := StrToIntDef(sProductLineID,-1);
      frmProductLineScore.Stage := sStage;
      frmProductLineScore.UserID := gasBinder.UserID;
      frmPRoductLineScore.JobDate := StrToDateTime(sJobDate);
      frmProductLineScore.ShowModal;
    finally
      frmProductLineScore.Release;
    end;
  finally
    qryOverview.Close;
    qryOverview.Open;

    TcxGridDBTableView(grdOverview.ActiveView).DataController.DataSet.BookMark := FBookMark;

	  if tvOverview.DataController.Search.Locate(tvOverviewProductLineID.Index, IntToStr(FID)) then
    begin
      if not(tvOverview.Controller.FocusedRow.IsData) then
      begin
        tvOverview.Controller.FocusedRow.Expand(false);
        tvOverview.Controller.GoToNext(False);
      end;
//    end
//    else
//    begin
//      tvOverview.Controller.GoToNext(true);
//      tvOverview.Controller.FocusedRow.Expand(false);
    end;
//    tvOverview.Controller.MakeFocusedRecordVisible;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLineAudit.tvOverviewProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := (ARecord.Values[Aitem.Index]);
  if (ContainsText(ProductLine, 'Design')) then aStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Floor')) then aStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then aStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window')) then aStyle := gasBinder.styWindow;
end;

function TfrmProductLineAudit.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

function TfrmProductLineAudit.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmProductLineAudit.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1, sCurrDir: String;
begin
  try
    AppLog.Msg := '  Enter Execute App: [' + sAppName+', '+ sPath + ']';

    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
      frmProgress.Update;
      AppLog.Msg := 'Executing: ' + sAppName;
    end;
    Application.ProcessMessages;

    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
    ShowStatusMsg(sCurrDir);
    if (not FileExists(sAppName1)) then
    begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName);
      AppLog.Msg := '  Update required for ' + ExtractFileName(sAppName1);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with jvCreateProcess do
    begin
      frmProgress.Update;
      Application.ProcessMessages;
      AppLog.Msg := '  Executing: ['+ sCommandLine + ']';
      Commandline  := sCommandLine;
      CurrentDirectory := sPath;
      WaitForTerminate := False;
      Run;
      Application.ProcessMessages;
      frmProgress.Update;
    end;

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
    AppLog.Msg := '  EXIT ExecuteApp';
  end;
end;

end.
