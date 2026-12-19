unit ufrmDesEngTaskSummaryReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, cxMemo, cxPC, cxContainer, cxLabel,
  System.RegularExpressions, System.Generics.Collections, cxMaskEdit,
  cxDropDownEdit;

type
  TfrmDesEngTaskSummaryReport = class(TPCTSecureForm)
    tvReport: TcxGridDBTableView;
    lvReport: TcxGridLevel;
    grdReport: TcxGrid;
    dsReport: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryReport1: TFDQuery;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    MenuItem1: TMenuItem;
    Clear1: TMenuItem;
    imgSortGlyphs: TcxImageList;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxTabControl1: TcxTabControl;
    lblDateRange: TcxLabel;
    ToolButton4: TToolButton;
    btnDateRange: TToolButton;
    qryTasks: TFDQuery;
    qryReport2: TFDQuery;
    cbTasks: TcxComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvReportCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvReportMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure cbTasksPropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    YearBeginning,
    YearEnding: TDateTime;
    HitColumn, GroupColumn: Integer;
    AList, aCaptions, aAlternateCaptions: TStringList;
    procedure CreateGridColumns;
    function GetCaptions(const aID: String): String;
    function GetTaskSortOrder(const aID: String): integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure SetGroupFootersCount(const aID: integer);
    procedure SetGroupFootersSumCurr(const aID: integer);
    procedure SetGroupFootersSum(const aID: integer);
    function ExtractNumber(const aID: String): string;
    procedure SortColumns;
    { Private declarations }
  public
    { Public declarations }
  end;

  const
    cGroupByWeek    = 1;
    cGroupByMonth   = 2;
    cGroupByQuarter = 3;
    cGroupByYear    = 4;

var
  frmDesEngTaskSummaryReport: TfrmDesEngTaskSummaryReport;

implementation

uses uGasBinder, uGridOperations, udmDesEngTaskSummaryReport, ufrmDateRange;

{$R *.dfm}

procedure TfrmDesEngTaskSummaryReport.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  frmDateRange:= TfrmDateRange.Create(Self);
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
    end;
  finally
    frmDateRange.Release;
    cxTabControl1Change(Self);
  end;
end;

procedure TfrmDesEngTaskSummaryReport.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmDesEngTaskSummaryReport.cbTasksPropertiesChange(Sender: TObject);
var
  I: Integer;
begin
  inherited;
  if cbTasks.ItemIndex = 0 then
  begin
    dsReport.DataSet := qryReport1;
    for I := 0 to tvReport.ColumnCount - 1 do
    begin
      tvReport.Columns[i].Caption := aCaptions.Strings[i];
    end;
  end
  else
  begin
    dsReport.DataSet := qryReport2;
    for I := 0 to tvReport.ColumnCount - 1 do
    begin
      tvReport.Columns[i].Caption := aAlternateCaptions.Strings[i];
    end;
  end;

  cxTabControl1Change(Self);
end;

procedure TfrmDesEngTaskSummaryReport.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmDesEngTaskSummaryReport.CreateGridColumns;
var
  I : integer;
  AColumn: TcxGridDBColumn;
begin
  tvReport.BeginUpdate;
  tvReport.ClearItems;
  tvReport.DataController.CreateAllItems;
  for i := 0 to tvReport.ColumnCount - 1 do
  begin
    if ContainsText(tvReport.Columns[i].Caption, 'JobID') then
    begin
      tvReport.Columns[i].Caption := 'Job ID';
      tvReport.Columns[i].AlternateCaption := tvReport.Columns[i].Caption;
      tvReport.Columns[i].HeaderHint := IntToStr(tvReport.Columns[i].Index);
      tvReport.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvReport.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvReport.Columns[i].Properties).Alignment.Horz := taCenter;
      tvReport.Columns[i].Width := 55;
      tvReport.Columns[i].Visible := False;
    end
    else
    if ContainsText(tvReport.Columns[i].Caption, 'JobNum') then
    begin
      tvReport.Columns[i].Caption := 'Job #';
      tvReport.Columns[i].AlternateCaption := tvReport.Columns[i].Caption;
      tvReport.Columns[i].HeaderHint := IntToStr(tvReport.Columns[i].Index);
      tvReport.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvReport.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvReport.Columns[i].Properties).Alignment.Horz := taCenter;
      tvReport.Columns[i].Width := 65;
      tvReport.Columns[i].FooterAlignmentHorz := taCenter;
      tvReport.Columns[i].GroupSummaryAlignment:= taCenter;
      SetGroupFootersCount(i);
    end
    else
    if ContainsText(tvReport.Columns[i].Caption, 'Part') then
    begin
      tvReport.Columns[i].Caption := 'Part';
      tvReport.Columns[i].AlternateCaption := tvReport.Columns[i].Caption;
      tvReport.Columns[i].HeaderHint := IntToStr(tvReport.Columns[i].Index);
      tvReport.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvReport.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvReport.Columns[i].Properties).Alignment.Horz := taCenter;
      tvReport.Columns[i].Width := 55;
    end
    else
    if ContainsText(tvReport.Columns[i].Caption, 'Contractor') then
    begin
      tvReport.Columns[i].Caption := 'Contractor';
      tvReport.Columns[i].AlternateCaption := tvReport.Columns[i].Caption;
      tvReport.Columns[i].HeaderHint := IntToStr(tvReport.Columns[i].Index);
      tvReport.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvReport.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvReport.Columns[i].Properties).Alignment.Horz := taCenter;
      tvReport.Columns[i].Width := 95;
      tvReport.Columns[i].FooterAlignmentHorz := taCenter;
    end
    else
    if ContainsText(tvReport.Columns[i].Caption, 'Job_Name') then
    begin
      tvReport.Columns[i].Caption := 'Job Name';
      tvReport.Columns[i].AlternateCaption := tvReport.Columns[i].Caption;
      tvReport.Columns[i].HeaderHint := IntToStr(tvReport.Columns[i].Index);
      tvReport.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvReport.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvReport.Columns[i].Properties).Alignment.Horz := taCenter;
      tvReport.Columns[i].Width := 95;
      tvReport.Columns[i].FooterAlignmentHorz := taCenter;
    end
    else
    if ContainsText(tvReport.Columns[i].Caption, 'Sales_Initial') then
    begin
      tvReport.Columns[i].Caption := 'Cab. Sales Rep';
      tvReport.Columns[i].AlternateCaption := tvReport.Columns[i].Caption;
      tvReport.Columns[i].HeaderHint := IntToStr(tvReport.Columns[i].Index);
      tvReport.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvReport.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvReport.Columns[i].Properties).Alignment.Horz := taCenter;
      tvReport.Columns[i].Width := 55;
      tvReport.Columns[i].FooterAlignmentHorz := taCenter;
    end
    else
    if ContainsText(tvReport.Columns[i].Caption, 'Construction_Type') then
    begin
      tvReport.Columns[i].Caption := 'Construction Type';
      tvReport.Columns[i].AlternateCaption := tvReport.Columns[i].Caption;
      tvReport.Columns[i].HeaderHint := IntToStr(tvReport.Columns[i].Index);
      tvReport.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvReport.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvReport.Columns[i].Properties).Alignment.Horz := taCenter;
      tvReport.Columns[i].Width := 95;
      tvReport.Columns[i].FooterAlignmentHorz := taCenter;
    end
    else
    if ContainsText(tvReport.Columns[i].Caption, 'LF_Size_Final') then
    begin
      tvReport.Columns[i].Caption := 'Final LF';
      tvReport.Columns[i].AlternateCaption := tvReport.Columns[i].Caption;
      tvReport.Columns[i].HeaderHint := IntToStr(tvReport.Columns[i].Index);
      tvReport.Columns[i].HeaderAlignmentHorz := taCenter;
      tvReport.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvReport.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvReport.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvReport.Columns[i].Properties).DisplayFormat := '0;(0)';
      tvReport.Columns[i].FooterAlignmentHorz := taCenter;
      tvReport.Columns[i].GroupSummaryAlignment:= taCenter;
      tvReport.Columns[i].Width := 65;
      SetGroupFootersSum(i);
    end
    else
    if ContainsText(tvReport.Columns[i].Caption, 'FinalizedSalesDate') then
    begin
      tvReport.Columns[i].Caption := 'Finalized Date';
      tvReport.Columns[i].AlternateCaption := tvReport.Columns[i].Caption;
      tvReport.Columns[i].HeaderHint := IntToStr(tvReport.Columns[i].Index);
      tvReport.Columns[i].HeaderAlignmentHorz := taCenter;
      tvReport.Columns[i].PropertiesClass := TcxDateEditProperties;
      TcxDateEditProperties(tvReport.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxDateEditProperties(tvReport.Columns[i].Properties).DisplayFormat := 'mm/dd/yy';
      tvReport.Columns[i].Width := 72;
    end
    else
    if ContainsText(tvReport.Columns[i].Caption, 'FinalizedSalesAmount') then
    begin
      tvReport.Columns[i].Caption := 'Finalized Sales Amount';
      tvReport.Columns[i].AlternateCaption := tvReport.Columns[i].Caption;
      tvReport.Columns[i].HeaderHint := IntToStr(tvReport.Columns[i].Index);
      tvReport.Columns[i].HeaderAlignmentHorz := taCenter;
      tvReport.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvReport.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvReport.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvReport.Columns[i].Properties).DisplayFormat := '$,0;($,0)';
      tvReport.Columns[i].FooterAlignmentHorz := taCenter;
      tvReport.Columns[i].GroupSummaryAlignment:= taCenter;
      tvReport.Columns[i].Width := 75;
      SetGroupFootersSumCurr(i);
    end
    else
    if ContainsText(tvReport.Columns[i].Caption, 'TotalTaskOnTime') then
    begin
      tvReport.Columns[i].Caption := 'Total Hours';
      tvReport.Columns[i].AlternateCaption := tvReport.Columns[i].Caption;
      tvReport.Columns[i].HeaderHint := IntToStr(tvReport.Columns[i].Index);
      tvReport.Columns[i].HeaderAlignmentHorz := taCenter;
      tvReport.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvReport.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvReport.Columns[i].Properties).DecimalPlaces := 2;
      TcxCurrencyEditProperties(tvReport.Columns[i].Properties).DisplayFormat := '0.00;(0.00)';
      tvReport.Columns[i].FooterAlignmentHorz := taCenter;
      tvReport.Columns[i].GroupSummaryAlignment:= taCenter;
      tvReport.Columns[i].Width := 85;
      SetGroupFootersSum(i);
    end
    else
    if ContainsText(tvReport.Columns[i].Caption, 'ID-') then
    begin
      tvReport.Columns[i].Tag := GetTaskSortOrder(tvReport.Columns[i].Caption);
      tvReport.Columns[i].HeaderHint := tvReport.Columns[i].DataBinding.FieldName;
      tvReport.Columns[i].Caption := GetCaptions(tvReport.Columns[i].Caption);
      tvReport.Columns[i].AlternateCaption := tvReport.Columns[i].Caption+ ' Per LF';
      tvReport.Columns[i].HeaderAlignmentHorz := taCenter;
      tvReport.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvReport.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvReport.Columns[i].Properties).DecimalPlaces := 2;
      TcxCurrencyEditProperties(tvReport.Columns[i].Properties).DisplayFormat := ',0.00;(,0.00)';
      tvReport.Columns[i].FooterAlignmentHorz := taCenter;
      tvReport.Columns[i].GroupSummaryAlignment:= taCenter;
      tvReport.Columns[i].Width := 95;
      SetGroupFootersSum(i);
    end;
  end;

  AColumn := tvReport.CreateColumn;
  AColumn.Caption := 'Revenue Per Task Hour';
  AColumn.AlternateCaption := tvReport.Columns[i].Caption;
  AColumn.DataBinding.Expression := '([Finalized Sales Amount]/[Total Hours])';
  AColumn.DataBinding.ValueType := 'Float';
  AColumn.PropertiesClass := TcxCurrencyEditProperties;
  AColumn.Properties.Alignment.Horz := taCenter;
  TcxCurrencyEditProperties(AColumn.Properties).Alignment.Horz := taCenter;
  TcxCurrencyEditProperties(AColumn.Properties).DecimalPlaces := 2;
  TcxCurrencyEditProperties(AColumn.Properties).DisplayFormat := '0.00;(0.00)';
  AColumn.FooterAlignmentHorz := taCenter;
  AColumn.GroupSummaryAlignment := taCenter;
  AColumn.HeaderAlignmentHorz := taCenter;
  AColumn.Width := 80;
  AColumn.Index := 9;
  AColumn.Tag := 0;
  AColumn.HeaderHint := IntToStr(AColumn.Index);

  AColumn := tvReport.CreateColumn;
  AColumn.Caption := 'Total LF Per Hour';
  AColumn.AlternateCaption := tvReport.Columns[i].Caption;
  AColumn.DataBinding.Expression := '([Final LF]/[Total Hours])';
  AColumn.DataBinding.ValueType := 'Float';
  AColumn.PropertiesClass := TcxCurrencyEditProperties;
  AColumn.Properties.Alignment.Horz := taCenter;
  TcxCurrencyEditProperties(AColumn.Properties).Alignment.Horz := taCenter;
  TcxCurrencyEditProperties(AColumn.Properties).DecimalPlaces := 2;
  TcxCurrencyEditProperties(AColumn.Properties).DisplayFormat := '0.00;(0.00)';
  AColumn.FooterAlignmentHorz := taCenter;
  AColumn.GroupSummaryAlignment := taCenter;
  AColumn.HeaderAlignmentHorz := taCenter;
  AColumn.Width := 80;
  AColumn.Index := 11;
  AColumn.Tag := 0;
  AColumn.HeaderHint := IntToStr(AColumn.Index);

  for i := 0 to tvReport.ColumnCount - 1 do
  begin
    if tvReport.Columns[i].Caption = 'Finalized Date' then
    begin
      GroupColumn := i;
      Break;
    end;
  end;

  SortColumns;

  tvReport.EndUpdate;
end;

procedure TfrmDesEngTaskSummaryReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  Self.ShowStatusMsg('Loading finalized view...');
  dxComponentPrinter1Link1.ReportTitle.Text := 'Finalized Sales';

  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);

  if (cxTabControl1.TabIndex < 2) then
    tvReport.Columns[GroupColumn].DateTimeGrouping := dtgbyDate
  else
    tvReport.Columns[GroupColumn].DateTimeGrouping := dtgbyDateAndTime;

  if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 5) then
  begin
    tvReport.Columns[GroupColumn].GroupIndex := 0;
    tvReport.DateTimeHandling.Grouping := dtgByDateAndTime;
  end;

  tvReport.Columns[GroupColumn].Tag := 0;
  if cxTabControl1.TabIndex = 2 then tvReport.Columns[GroupColumn].Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 3 then tvReport.Columns[GroupColumn].Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 4 then tvReport.Columns[GroupColumn].Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 5 then tvReport.Columns[GroupColumn].Tag := cGroupByYear;
  if cxTabControl1.TabIndex = 6 then tvReport.Columns[GroupColumn].GroupIndex := 0;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  dsReport.DataSet.Close;
  if (cxtabControl1.TabIndex = 0) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now));
    WeekEnding    := EndOfTheWeek(DateOf(Now));
    TFDQuery(dsReport.DataSet).ParamByName('StartDate').Value := WeekBeginning;
    TFDQuery(dsReport.DataSet).ParamByName('EndDate').Value := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  else
  if  (cxtabControl1.TabIndex = 1) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
    WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
    TFDQuery(dsReport.DataSet).ParamByName('StartDate').Value := WeekBeginning;
    TFDQuery(dsReport.DataSet).ParamByName('EndDate').Value := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  else
  begin
    TFDQuery(dsReport.DataSet).ParamByName('StartDate').Value := YearBeginning;
    TFDQuery(dsReport.DataSet).ParamByName('EndDate').Value := YearEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  end;

  dsReport.DataSet.Open;
  btnCollapseAll.Click;
  Screen.Cursor:= crDefault;
  Self.ShowStatusMsg(' ');
end;

function TfrmDesEngTaskSummaryReport.EndDateOfQuarter(ADate: TDateTime;
  AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then Result := Result + EncodeTime(23,59,59,999);
end;

function TfrmDesEngTaskSummaryReport.ExtractNumber(const aID: String): string;
begin
  Result := TRegEx.Match(aID, '\d+').Value;
end;

procedure TfrmDesEngTaskSummaryReport.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  aCaptions.Free;
  aAlternateCaptions.Free;
end;

procedure TfrmDesEngTaskSummaryReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0g';
  inherited;
  TdxVisualRefinements.Reset;
  aCaptions := TStringList.Create;
  aAlternateCaptions := TStringList.Create;
end;

procedure TfrmDesEngTaskSummaryReport.FormShow(Sender: TObject);
begin
  inherited;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  qryTasks.Close;
  qryTasks.Open();

  dsReport.DataSet := qryReport2;

  TFDQuery(dsReport.DataSet).Close;
  TFDQuery(dsReport.DataSet).Open();

  CreateGridColumns;
  for var I := 0 to tvReport.ColumnCount - 1 do
  begin
    tvReport.Columns[i].Caption := aAlternateCaptions.Strings[i];
  end;

  cxTabControl1Change(Self);
  tvReport.DataController.Groups.FullExpand;
  tvReport.Controller.FocusedRowIndex := 0;

  SaveGridToRegistry(tvReport);
end;

function TfrmDesEngTaskSummaryReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  sQtr := '';
  iQtr := -1;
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

function TfrmDesEngTaskSummaryReport.GetCaptions(const aID: String): String;
var
  iID: integer;
begin
  iID := StrTointDef(ExtractNumber(aID),0);
  Result := 'No Task Found';
  if qryTasks.Locate('TaskID',iID,[]) then
    Result := qryTasks.FieldByName('Name').AsString;
end;

function TfrmDesEngTaskSummaryReport.GetTaskSortOrder(
  const aID: String): integer;
var
  iID: integer;
begin
  iID := StrTointDef(ExtractNumber(aID),0);
  Result := 0;
  if qryTasks.Locate('TaskID',iID,[]) then
    Result := qryTasks.FieldByName('SortOrder').AsInteger+12;
end;

procedure TfrmDesEngTaskSummaryReport.GroupByDayMeetClick(Sender: TObject);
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
  imgSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmDesEngTaskSummaryReport.GroupByMonthMeetClick(Sender: TObject);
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
  imgSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmDesEngTaskSummaryReport.GroupByQuarterMeetClick(Sender: TObject);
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
  imgSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmDesEngTaskSummaryReport.GroupByWeekMeetClick(Sender: TObject);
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
  imgSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmDesEngTaskSummaryReport.GroupYearMeetClick(Sender: TObject);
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
  imgSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmDesEngTaskSummaryReport.SetGroupFootersCount(const aID: integer);
var
  aSummaryItem, aTotalItem: TcxDataSummaryItem;
  x, t: TcxGridDBTableSummaryItem;
begin
  aSummaryItem := tvReport.DataController.Summary.DefaultGroupSummaryItems.Add;
  x := TcxGridDBTableSummaryItem(ASummaryItem);
  x.Column := tvReport.Columns[aID];
  x.Format := ',0;(,0)';
  x.Kind := skCount;
  x.Position := spFooter;

  aTotalItem := tvReport.DataController.Summary.FooterSummaryItems.Add;
  t := TcxGridDBTableSummaryItem(aTotalItem);
  t.Format := ',0;(,0)';
  t.Column := tvReport.Columns[aID];
  t.Kind := skCount;
  t.Position := spFooter;
end;

procedure TfrmDesEngTaskSummaryReport.SetGroupFootersSum(const aID: integer);
var
  aSummaryItem, aTotalItem: TcxDataSummaryItem;
  x, t: TcxGridDBTableSummaryItem;
begin
  aSummaryItem := tvReport.DataController.Summary.DefaultGroupSummaryItems.Add;
  x := TcxGridDBTableSummaryItem(ASummaryItem);
  x.Column := tvReport.Columns[aID];
  x.Format := ',0.00;(,0.00)';
  x.Kind := skSum;
  x.Position := spFooter;

  aTotalItem := tvReport.DataController.Summary.FooterSummaryItems.Add;
  t := TcxGridDBTableSummaryItem(aTotalItem);
  t.Format := ',0.00;(,0.00)';
  t.Column := tvReport.Columns[aID];
  t.Kind := skSum;
  t.Position := spFooter;
end;

procedure TfrmDesEngTaskSummaryReport.SetGroupFootersSumCurr(
  const aID: integer);
var
  aSummaryItem, aTotalItem: TcxDataSummaryItem;
  x, t: TcxGridDBTableSummaryItem;
begin
  aSummaryItem := tvReport.DataController.Summary.DefaultGroupSummaryItems.Add;
  x := TcxGridDBTableSummaryItem(aSummaryItem);
  x.Format := '$,0;($,0)';
  x.Column := tvReport.Columns[aID];
  x.Kind := skSum;
  x.Position := spFooter;

  aTotalItem := tvReport.DataController.Summary.FooterSummaryItems.Add;
  t := TcxGridDBTableSummaryItem(aTotalItem);
  t.Format := '$,0;($,0)';
  t.Column := tvReport.Columns[aID];
  t.Kind := skSum;
  t.Position := spFooter;
end;

procedure TfrmDesEngTaskSummaryReport.SortColumns;
var
  i, key: integer;
  OrderedDict: TOrderedDictionary<Integer, String>;
begin
  inherited;
  OrderedDict := TOrderedDictionary<Integer, String>.Create;

  //Sort Order
  for i := 0 to tvReport.ItemCount - 1 do
  begin
    if tvReport.Columns[i].Tag > 0 then
    begin
      OrderedDict.Add(tvReport.Columns[i].Tag,tvReport.Columns[i].DataBinding.FieldName);
    end;
  end;

  OrderedDict.SortByKeys;
  for Key in OrderedDict.Keys do
  begin
    tvReport.GetColumnByFieldName(OrderedDict[Key]).Index := Key;
  end;
  OrderedDict.Free;

  aCaptions.Clear;
  aAlternateCaptions.Clear;
  for I := 0 to tvReport.ColumnCount - 1 do
  begin
    aCaptions.Append(tvReport.Columns[i].Caption);
    aAlternateCaptions.Append(tvReport.Columns[i].AlternateCaption);
  end;
end;

function TfrmDesEngTaskSummaryReport.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
  if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
  if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
  if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

procedure TfrmDesEngTaskSummaryReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDesEngTaskSummaryReport.tvReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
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

procedure TfrmDesEngTaskSummaryReport.tvReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
//  if not(lvActiveEmployees.Visible) then exit;

  if (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmDesEngTaskSummaryReport.tvReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmDesEngTaskSummaryReport.tvReportMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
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
      end;
    end
  end;
end;

end.


