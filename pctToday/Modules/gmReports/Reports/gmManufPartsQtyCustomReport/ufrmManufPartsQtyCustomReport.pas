unit ufrmManufPartsQtyCustomReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, dxSkinscxPCPainter, cxPC,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, cxTextEdit,
  cxCheckBox, cxCalendar, cxMemo, cxContainer, cxLabel, cxVariants, cxDateUtils,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  JvCreateProcess, PCTExpandAll, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, Data.Win.ADODB, cxCurrencyEdit,
  cxImageComboBox, cxDataUtils, Math;

type
  TfrmManufPartsQtyCustomReport = class(TPCTSecureForm)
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
    ToolButton4: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    tvParts: TcxGridDBTableView;
    lvParts: TcxGridLevel;
    grdParts: TcxGrid;
    cxTabControl1: TcxTabControl;
    tvPartsDescription: TcxGridDBColumn;
    tvPartsConstructionTypeID: TcxGridDBColumn;
    tvPartsPartTypeID: TcxGridDBColumn;
    tvPartsDisplaySequence: TcxGridDBColumn;
    tvPartsActive: TcxGridDBColumn;
    tvPartsPartsQtyID: TcxGridDBColumn;
    tvPartsJobID: TcxGridDBColumn;
    tvPartsPartID: TcxGridDBColumn;
    tvPartsTotalPartQty: TcxGridDBColumn;
    tvPartsComments: TcxGridDBColumn;
    tvPartsMultiplier: TcxGridDBColumn;
    tvPartsJobNum: TcxGridDBColumn;
    tvPartsPart: TcxGridDBColumn;
    tvPartsContractor: TcxGridDBColumn;
    tvPartsJob_Name: TcxGridDBColumn;
    tvPartsMfg_Start: TcxGridDBColumn;
    tvPartsConstruction_Type: TcxGridDBColumn;
    lblDateRange: TcxLabel;
    JvCreateProcess: TJvCreateProcess;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    PCTExpandAll1: TPCTExpandAll;
    tvPartsWoodType: TcxGridDBColumn;
    tvPartsFinishType: TcxGridDBColumn;
    tvPartsFinishColor: TcxGridDBColumn;
    tvPartsPartType: TcxGridDBColumn;
    qryReport: TADODataSet;
    dsReport: TDataSource;
    tvPartsSalesInitial: TcxGridDBColumn;
    tvPartsShipped: TcxGridDBColumn;
    tvPartsFinalizedSales: TcxGridDBColumn;
    tvPartsFinalizedSalesAmount: TcxGridDBColumn;
    tvPartsLFSizeFinal: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvPartsBuyer: TcxGridDBColumn;
    tvPartsOwner: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure tvPartsCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure gvManufPartQtyReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure btnExportClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvPartsCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvPartsColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure tvPartsCustomDrawFooterCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    LOCAL_APP_FOLDER:   String;
    SHARED_APP_FOLDER:  String;
    SHARED_ROOT_FOLDER: String;
    { Private declarations }
  public
    { Public declarations }
    iWeekNumber, iYear: Integer;
    dtDate : TDateTime;
    YearBeginning,
    YearEnding: TDateTime;
  end;
var
  frmManufPartsQtyCustomReport: TfrmManufPartsQtyCustomReport;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;
  cRangeByMarket  = 5;

implementation
uses
udmManufPartsQtyCustomReport, DateUtils, uGridOperations, cxGridExportLink, pctUserClass, uAssocExec, ufrmProgress,
udmGasBinder, uGasBinder, StrUtils, ufrmDateRange;

{$R *.dfm}

procedure TfrmManufPartsQtyCustomReport.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  frmDateRange := TfrmDateRange.Create(Self);
  try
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
      cxtabcontrol1change(self);
    end;
  finally
  	// free resources
    frmDateRange.Release;
  end;  // try/finally
end;

procedure TfrmManufPartsQtyCustomReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdParts, False, True, True, 'xls');
  end;
end;

procedure TfrmManufPartsQtyCustomReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
begin
  inherited;

  tvPartsFinishColor.GroupIndex := 0;

  if cxTabControl1.TabIndex = 0 then
  begin
    tvPartsMfg_Start.Tag := 0;
    tvPartsMfg_Start.DateTimeGrouping := dtgbyDate;
  end;

  // last week
  if cxTabControl1.TabIndex = 1 then
  begin
    tvPartsMfg_Start.Tag := 0;
    tvPartsMfg_Start.DateTimeGrouping := dtgbyDate;
  end;

  if cxTabControl1.TabIndex = 2 then
  begin
    tvPartsMfg_Start.Tag := 0;
    tvPartsMfg_Start.DateTimeGrouping := dtgbyDateAndTime;
  end;
  // group by week
  if cxTabControl1.TabIndex = 3 then
  begin
    tvPartsMfg_Start.Tag := cRangebyWeek;
    tvPartsFinishColor.GroupIndex := 0;
    tvPartsMfg_Start.GroupIndex := 1;
    tvPartsMfg_Start.DateTimeGrouping := dtgbyDateAndTime;
    btnDateRange.Enabled := True;
  end
  // group by month
  else
  if cxTabControl1.TabIndex = 4 then
  begin
    tvPartsMfg_Start.Tag := cRangeByMonth;
    tvPartsFinishColor.GroupIndex := 0;
    tvPartsMfg_Start.GroupIndex := 1;
    tvPartsMfg_Start.DateTimeGrouping := dtgbyDateAndTime;
    btnDateRange.Enabled := True;
  end
  // group by quarter
  else
  if cxTabControl1.TabIndex = 5 then
  begin
    tvPartsMfg_Start.Tag := cRangeByQuarter;
    tvPartsFinishColor.GroupIndex := 0;
    tvPartsMfg_Start.GroupIndex := 1;
    tvPartsMfg_Start.DateTimeGrouping := dtgbyDateAndTime;
    btnDateRange.Enabled := True;
  end
  // group by year
  else
  if cxTabControl1.TabIndex = 6 then
  begin
    tvPartsMfg_Start.Tag := cRangeByYear;
    tvPartsFinishColor.GroupIndex := 0;
    tvPartsMfg_Start.GroupIndex := 1;
    tvPartsMfg_Start.DateTimeGrouping := dtgbyDateAndTime;
    btnDateRange.Enabled := True;
  end;

  with qryReport do
  begin
    Close;
    CommandText := '';
    CommandText :='SELECT *  FROM _vMfgPartsReportView ' ;

    if (cxtabControl1.TabIndex = 0) then
    begin
      btndaterange.Enabled := False;
      //Set Week variable equal to beginning and ending dates of week
      WeekBeginning := StartOfTheWeek(DateOf(Now));
      WeekEnding    := EndOfTheWeek(DateOf(Now));
      CommandText := CommandText + 'WHERE Description = ''Custom Job Footage'' AND (Mfg_Start >= ''' + DateToStr(WeekBeginning) + ''') ';
      CommandText := CommandText + '   AND (Mfg_Start <= ''' + DateToStr(WeekEnding)    + ''') ';
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    end
    //  last week
    else
    if (cxtabControl1.TabIndex = 1) then
    begin
      btndaterange.Enabled := False;
      //Set Week variable equal to beginning and ending dates of week
      WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
      WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
      CommandText := CommandText + 'WHERE Description = ''Custom Job Footage'' AND (Mfg_Start >= ''' + DateToStr(WeekBeginning) + ''') ';
      CommandText := CommandText + '   AND (Mfg_Start <= ''' + DateToStr(WeekEnding)    + ''') ';
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    end
    //other views
    else
    begin
      btndaterange.Enabled := True;
      CommandText := CommandText + 'WHERE Description = ''Custom Job Footage'' AND (Mfg_Start >= ''' + DateToStr(YearBeginning) + ''') ';
      CommandText := CommandText + '   AND (Mfg_Start <= ''' + DateToStr(YearEnding)    + ''') ';
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
     end;
     CommandText := CommandText + 'ORDER BY Mfg_Start ';
     Open;
  end;
  PCTCollapseAll1.Click;
end;

procedure TfrmManufPartsQtyCustomReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0d';
  inherited;
  TdxVisualRefinements.Reset;
  dtDate:= Today;
  WindowState := wsMaximized;

  // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmManufPartsQtyCustomReport.FormShow(Sender: TObject);
begin
  inherited;
  tvParts.DataController.Filter.BeginUpdate;
  try
    tvParts.DataController.Filter.Root.Clear;
    tvParts.DataController.Filter.Root.AddItem
          (tvPartsTotalPartQty, foNotEqual, 0,'0');
  finally
    tvParts.DataController.Filter.Active := True;
    tvParts.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvParts);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  cxTabControl1Change(self);
end;

procedure TfrmManufPartsQtyCustomReport.tvPartsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmManufPartsQtyCustomReport.tvPartsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmManufPartsQtyCustomReport.tvPartsCustomDrawFooterCell(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
var
  ARowIndex, ALevel: Integer;
  ARecord: TcxCustomGridRow;
  ASumValue, ACellValue: Variant;
  res : Real;
begin
  inherited;
  if AViewInfo.Column <> tvPartsTotalPartQty then Exit;

  if (AViewInfo is TcxGridRowFooterCellViewInfo)  then
  begin
    ARecord := TcxGridRowFooterCellViewInfo(AViewInfo).GridRecord;
    ARowIndex := ARecord.Index;
    ALevel := TcxGridRowFooterCellViewInfo(AViewInfo).Container.Level;

    if ALevel = 1 then
    begin
      ACellValue := Sender.DataController.Summary.GetGroupFooterSummaryText(ARowIndex, 1, 0);
      ASumValue := Sender.DataController.Summary.GetGroupFooterSummaryText(ARowIndex, 0, 0);
    end;

    ACellValue := Sender.DataController.Summary.GetGroupFooterSummaryText(ARowIndex, 0, 3);
    ASumValue := Sender.DataController.Summary.FooterSummaryValues[3];

    if (not VarIsNull(ASumValue)) and (not VarIsNull(ACellValue)) and
        (Length(VarToStr(ASumValue)) > 0) and (Length(VarToStr(ACellValue)) > 0) then
    begin
      res := RoundTo(ACellValue / ASumValue * 100, -2);
      AViewInfo.Text := '('+VarToStr(ACellValue)+')'+'    '+Format('%0.1f%%', [res]);
    end;
  end;
end;

procedure TfrmManufPartsQtyCustomReport.tvPartsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvParts.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvParts.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvParts.GridView).Items[I].Tag = cRangeByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvParts.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvParts.GridView).Items[I].Tag = cRangeByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(lvParts.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvParts.GridView).Items[I].Tag = cRangeByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvParts.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvParts.GridView).Items[I].Tag = cRangeByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;
end;

procedure TfrmManufPartsQtyCustomReport.gvManufPartQtyReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
  //group records with the same week
    if (TcxGridDBTableView(lvParts.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvParts.GridView).Items[AItemIndex].Tag = cRangeByWeek) and
         (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvParts.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else
    if (TcxGridDBTableView(lvParts.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvParts.GridView).Items[AItemIndex].Tag = cRangeByMonth) and
         (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvParts.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else
    if (TcxGridDBTableView(lvParts.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvParts.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and
         (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvParts.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else
    if (TcxGridDBTableView(lvParts.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvParts.GridView).Items[AItemIndex].Tag = cRangeByYear) and
         (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvParts.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

function TfrmManufPartsQtyCustomReport.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmManufPartsQtyCustomReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var iMonth: Integer;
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

function TfrmManufPartsQtyCustomReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

function TfrmManufPartsQtyCustomReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmManufPartsQtyCustomReport.GetLatestAppVersion(sSentAppName: String);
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
