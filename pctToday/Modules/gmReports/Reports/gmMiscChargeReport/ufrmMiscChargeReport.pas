unit ufrmMiscChargeReport;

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
  System.Types, cxPC, cxContainer, cxLabel, dxUIAClasses;

type
  TfrmMiscChargeReport = class(TPCTSecureForm)
    tvMiscSent: TcxGridDBTableView;
    lvMiscSent: TcxGridLevel;
    grdMisc: TcxGrid;
    dsMiscSent: TDataSource;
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
    qryMiscSent: TFDQuery;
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
    tvMiscSentID: TcxGridDBColumn;
    tvMiscSentwonum: TcxGridDBColumn;
    tvMiscSentJobNum: TcxGridDBColumn;
    tvMiscSentPart: TcxGridDBColumn;
    tvMiscSentContractor: TcxGridDBColumn;
    tvMiscSentJob_Name: TcxGridDBColumn;
    tvMiscSentSales_Initial: TcxGridDBColumn;
    tvMiscSentServices: TcxGridDBColumn;
    tvMiscSentwoclass: TcxGridDBColumn;
    tvMiscSentwoFinalizedAmount: TcxGridDBColumn;
    tvMiscSentwoPaymentReceived: TcxGridDBColumn;
    tvMiscSentwoRegion: TcxGridDBColumn;
    tvMiscSentwologgedin: TcxGridDBColumn;
    tvMiscSentwoLinktoMiscChargesDate: TcxGridDBColumn;
    tvMiscSentStage_1_Complete_DT: TcxGridDBColumn;
    tvMiscSentDaysBetween1and2: TcxGridDBColumn;
    tvMiscSentStage_2_Complete_DT: TcxGridDBColumn;
    tvMiscSentDaysBetween2and3: TcxGridDBColumn;
    tvMiscSentStage_3_Complete_DT: TcxGridDBColumn;
    tvMiscSentStage_5_Complete_DT: TcxGridDBColumn;
    tvMiscSentwoCancel: TcxGridDBColumn;
    lvMiscPaid: TcxGridLevel;
    lvMiscCancel: TcxGridLevel;
    tvMiscPaid: TcxGridDBTableView;
    tvMiscPaidID: TcxGridDBColumn;
    tvMiscPaidwonum: TcxGridDBColumn;
    tvMiscPaidJobNum: TcxGridDBColumn;
    tvMiscPaidPart: TcxGridDBColumn;
    tvMiscPaidContractor: TcxGridDBColumn;
    tvMiscPaidJob_Name: TcxGridDBColumn;
    tvMiscPaidSales_Initial: TcxGridDBColumn;
    tvMiscPaidServices: TcxGridDBColumn;
    tvMiscPaidwoclass: TcxGridDBColumn;
    tvMiscPaidwoFinalizedAmount: TcxGridDBColumn;
    tvMiscPaidwoPaymentReceived: TcxGridDBColumn;
    tvMiscPaidwoRegion: TcxGridDBColumn;
    tvMiscPaidwologgedin: TcxGridDBColumn;
    tvMiscPaidwoInvoiceDate: TcxGridDBColumn;
    tvMiscPaidStage_1_Complete_DT: TcxGridDBColumn;
    tvMiscPaidDaysBetween1and2: TcxGridDBColumn;
    tvMiscPaidStage_2_Complete_DT: TcxGridDBColumn;
    tvMiscPaidDaysBetween2and3: TcxGridDBColumn;
    tvMiscPaidStage_3_Complete_DT: TcxGridDBColumn;
    tvMiscPaidStage_5_Complete_DT: TcxGridDBColumn;
    tvMiscPaidwoCancel: TcxGridDBColumn;
    tvMiscCancel: TcxGridDBTableView;
    tvMiscCancelID: TcxGridDBColumn;
    tvMiscCancelwonum: TcxGridDBColumn;
    tvMiscCancelJobNum: TcxGridDBColumn;
    tvMiscCancelPart: TcxGridDBColumn;
    tvMiscCancelContractor: TcxGridDBColumn;
    tvMiscCancelJob_Name: TcxGridDBColumn;
    tvMiscCancelSales_Initial: TcxGridDBColumn;
    tvMiscCancelServices: TcxGridDBColumn;
    tvMiscCancelwoclass: TcxGridDBColumn;
    tvMiscCancelwoFinalizedAmount: TcxGridDBColumn;
    tvMiscCancelwoPaymentReceived: TcxGridDBColumn;
    tvMiscCancelwoRegion: TcxGridDBColumn;
    tvMiscCancelwologgedin: TcxGridDBColumn;
    tvMiscCancelwoInvoiceDate: TcxGridDBColumn;
    tvMiscCancelStage_1_Complete_DT: TcxGridDBColumn;
    tvMiscCancelDaysBetween1and2: TcxGridDBColumn;
    tvMiscCancelStage_2_Complete_DT: TcxGridDBColumn;
    tvMiscCancelDaysBetween2and3: TcxGridDBColumn;
    tvMiscCancelStage_3_Complete_DT: TcxGridDBColumn;
    tvMiscCancelStage_5_Complete_DT: TcxGridDBColumn;
    tvMiscCancelwoCancel: TcxGridDBColumn;
    qryMiscPaid: TFDQuery;
    dsMiscPaid: TDataSource;
    qryMiscCancel: TFDQuery;
    dsMiscCancel: TDataSource;
    ToolButton4: TToolButton;
    btnSentRange: TToolButton;
    lblSentRange: TcxLabel;
    tvMiscSentwoLinktoMiscChargesBy: TcxGridDBColumn;
    tvMiscPaidwoLinktoMiscChargesBy: TcxGridDBColumn;
    tvMiscCancelwoLinktoMiscChargesBy: TcxGridDBColumn;
    lblPaidRange: TcxLabel;
    lblCancelledRange: TcxLabel;
    btnPaidRange: TToolButton;
    btnCancelledRange: TToolButton;
    lvShipped: TcxGridLevel;
    tvShipped: TcxGridDBTableView;
    qryShipped: TFDQuery;
    dsShipped: TDataSource;
    tvShippedID: TcxGridDBColumn;
    tvShippedwonum: TcxGridDBColumn;
    tvShippedJobNum: TcxGridDBColumn;
    tvShippedPart: TcxGridDBColumn;
    tvShippedContractor: TcxGridDBColumn;
    tvShippedJob_Name: TcxGridDBColumn;
    tvShippedSales_Initial: TcxGridDBColumn;
    tvShippedServices: TcxGridDBColumn;
    tvShippedwoclass: TcxGridDBColumn;
    tvShippedwoFinalizedAmount: TcxGridDBColumn;
    tvShippedwoPaymentReceived: TcxGridDBColumn;
    tvShippedwoRegion: TcxGridDBColumn;
    tvShippedwologgedin: TcxGridDBColumn;
    tvShippedwoInvoiceDate: TcxGridDBColumn;
    tvShippedStage_1_Complete_DT: TcxGridDBColumn;
    tvShippedDaysBetween1and2: TcxGridDBColumn;
    tvShippedStage_2_Complete_DT: TcxGridDBColumn;
    tvShippedDaysBetween2and3: TcxGridDBColumn;
    tvShippedStage_3_Complete_DT: TcxGridDBColumn;
    tvShippedStage_5_Complete_DT: TcxGridDBColumn;
    tvShippedwoCancel: TcxGridDBColumn;
    btnShippedRange: TToolButton;
    lblShippedRange: TcxLabel;
    tvShippedApptCompleteDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvMiscSentEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMiscSentCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvMiscChargeReportGridFDDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvMiscSentCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvMiscSentMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure grdMiscActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure btnSentRangeClick(Sender: TObject);
    procedure btnPaidRangeClick(Sender: TObject);
    procedure btnCancelledRangeClick(Sender: TObject);
    procedure btnShippedRangeClick(Sender: TObject);
  private
    HitColumn: Integer;
    DateBeginning, DateEnding: TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
  frmMiscChargeReport: TfrmMiscChargeReport;

implementation

uses uGasBinder, uGridOperations, udmMiscChargeReport, ufrmDateRangeDlg;

{$R *.dfm}

procedure TfrmMiscChargeReport.btnPaidRangeClick(Sender: TObject);
var
  frmDateRangeDlg : TfrmDateRangeDlg;
begin
  inherited;
  DateBeginning := StartOfTheYear(Now);
  DateEnding := EndOfTheYear(Now);
  frmDateRangeDlg := TfrmDateRangeDlg.Create(Self);
  try
    frmDateRangeDlg.Top:= btnPaidRange.Top + 20;
    frmDateRangeDlg.Left:= btnPaidRange.Left + btnPaidRange.Width;
    frmDateRangeDlg.StartDate := DateBeginning;
    frmDateRangeDlg.EndDate := DateEnding;

    if frmDateRangeDlg.ShowModal = mrOK then
    begin
      DateBeginning := frmDateRangeDlg.StartDate;
      DateEnding    := frmDateRangeDlg.EndDate;
      lblPaidRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
    end;
  finally
    frmDateRangeDlg.Release;
  end;

  qryMiscPaid.Close;
  qryMiscPaid.ParamByName('DateStart').AsDate := DateBeginning;
  qryMiscPaid.ParamByName('DateEnd').AsDate := DateEnding;
  qryMiscPaid.Open;

  tvMiscPaid.DataController.Groups.FullExpand;
end;

procedure TfrmMiscChargeReport.btnSentRangeClick(Sender: TObject);
var
  frmDateRangeDlg : TfrmDateRangeDlg;
begin
  inherited;
  DateBeginning := StartOfTheYear(Now);
  DateEnding := EndOfTheYear(Now);
  frmDateRangeDlg := TfrmDateRangeDlg.Create(Self);
  try
    frmDateRangeDlg.Top:= btnSentRange.Top + 20;
    frmDateRangeDlg.Left:= btnSentRange.Left + btnSentRange.Width;
    frmDateRangeDlg.StartDate := DateBeginning;
    frmDateRangeDlg.EndDate := DateEnding;

    if frmDateRangeDlg.ShowModal = mrOK then
    begin
      DateBeginning := frmDateRangeDlg.StartDate;
      DateEnding    := frmDateRangeDlg.EndDate;
      lblSentRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
    end;
  finally
    frmDateRangeDlg.Release;
  end;

  qryMiscSent.Close;
  qryMiscSent.ParamByName('DateStart').AsDate := DateBeginning;
  qryMiscSent.ParamByName('DateEnd').AsDate := DateEnding;
  qryMiscSent.Open;

  tvMiscSent.DataController.Groups.FullExpand;
end;

procedure TfrmMiscChargeReport.btnShippedRangeClick(Sender: TObject);
var
  frmDateRangeDlg : TfrmDateRangeDlg;
begin
  inherited;
  DateBeginning := StartOfTheYear(Now);
  DateEnding := EndOfTheYear(Now);
  frmDateRangeDlg := TfrmDateRangeDlg.Create(Self);
  try
    frmDateRangeDlg.Top:= btnCancelledRange.Top + 20;
    frmDateRangeDlg.Left:= btnCancelledRange.Left + btnCancelledRange.Width;
    frmDateRangeDlg.StartDate := DateBeginning;
    frmDateRangeDlg.EndDate := DateEnding;

    if frmDateRangeDlg.ShowModal = mrOK then
    begin
      DateBeginning := frmDateRangeDlg.StartDate;
      DateEnding    := frmDateRangeDlg.EndDate;
      lblCancelledRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
    end;
  finally
    frmDateRangeDlg.Release;
  end;

  qryShipped.Close;
  qryShipped.ParamByName('DateStart').AsDate := DateBeginning;
  qryShipped.ParamByName('DateEnd').AsDate := DateEnding;
  qryShipped.Open;

  tvShipped.DataController.Groups.FullExpand;
end;

procedure TfrmMiscChargeReport.btnCancelledRangeClick(Sender: TObject);
var
  frmDateRangeDlg : TfrmDateRangeDlg;
begin
  inherited;
  DateBeginning := StartOfTheYear(Now);
  DateEnding := EndOfTheYear(Now);
  frmDateRangeDlg := TfrmDateRangeDlg.Create(Self);
  try
    frmDateRangeDlg.Top:= btnCancelledRange.Top + 20;
    frmDateRangeDlg.Left:= btnCancelledRange.Left + btnCancelledRange.Width;
    frmDateRangeDlg.StartDate := DateBeginning;
    frmDateRangeDlg.EndDate := DateEnding;

    if frmDateRangeDlg.ShowModal = mrOK then
    begin
      DateBeginning := frmDateRangeDlg.StartDate;
      DateEnding    := frmDateRangeDlg.EndDate;
      lblCancelledRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
    end;
  finally
    frmDateRangeDlg.Release;
  end;

  qryMiscCancel.Close;
  qryMiscCancel.ParamByName('DateStart').AsDate := DateBeginning;
  qryMiscCancel.ParamByName('DateEnd').AsDate := DateEnding;
  qryMiscCancel.Open;

  tvMiscCancel.DataController.Groups.FullExpand;
end;

procedure TfrmMiscChargeReport.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdMisc, False, True, True, 'xls');
  end;
end;

procedure TfrmMiscChargeReport.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdMisc.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

function TfrmMiscChargeReport.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmMiscChargeReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0m';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmMiscChargeReport.FormShow(Sender: TObject);
begin
  inherited;
  DateBeginning := StartOfTheYear(Now);
  DateEnding := EndOfTheYear(Now);

  lblSentRange.Top := 7;
  lblPaidRange.Top := 7;
  lblCancelledRange.Top := 7;
  lblShippedRange.Top := 7;

  lblSentRange.Left := 408;
  lblPaidRange.Left := 408;
  lblCancelledRange.Left := 408;
  lblShippedRange.Left := 408;

  lblSentRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
  lblPaidRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
  lblCancelledRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
  lblShippedRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);

  tvMiscSentwoLinktoMiscChargesDate.Tag := cGroupByMonth;
  tvMiscPaidwoPaymentReceived.Tag := cGroupByMonth;
  tvMiscCancelwoCancel.Tag := cGroupByMonth;

  SaveGridToRegistry(tvMiscSent);
  SaveGridToRegistry(tvMiscPaid);
  SaveGridToRegistry(tvMiscCancel);

//  qryMiscSent.Close;
//  qryMiscSent.ParamByName('DateStart').AsDate := DateBeginning;
//  qryMiscSent.ParamByName('DateEnd').AsDate := DateEnding;
//  qryMiscSent.Open;

  btnPaidRange.Visible := True;
  lblPaidRange.Visible := True;

  qryMiscPaid.Close;
  qryMiscPaid.ParamByName('DateStart').AsDate := DateBeginning;
  qryMiscPaid.ParamByName('DateEnd').AsDate := DateEnding;
  qryMiscPaid.Open;

  tvMiscSent.DataController.Groups.FullExpand;
end;

function TfrmMiscChargeReport.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmMiscChargeReport.grdMiscActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  btnSentRange.Visible := False;
  lblSentRange.Visible := False;

  btnPaidRange.Visible := False;
  lblPaidRange.Visible := False;

  btnShippedRange.Visible := False;
  lblShippedRange.Visible := False;

  btnCancelledRange.Visible := False;
  lblCancelledRange.Visible := False;

  if ALevel = lvMiscSent then
  begin
    btnSentRange.Visible := True;
    lblSentRange.Visible := True;
    if not(qryMiscSent.Active) then
    begin
      qryMiscSent.Close;
      qryMiscSent.ParamByName('DateStart').AsDate := DateBeginning;
      qryMiscSent.ParamByName('DateEnd').AsDate := DateEnding;
      qryMiscSent.Open;
      tvMiscSent.DataController.Groups.FullExpand;
    end;
  end;

  if ALevel = lvMiscPaid then
  begin
    btnPaidRange.Visible := True;
    lblPaidRange.Visible := True;
    if not(qryMiscPaid.Active) then
    begin
      qryMiscPaid.Close;
      qryMiscPaid.ParamByName('DateStart').AsDate := DateBeginning;
      qryMiscPaid.ParamByName('DateEnd').AsDate := DateEnding;
      qryMiscPaid.Open;
      tvMiscPaid.DataController.Groups.FullExpand;
    end;
  end;

  if ALevel = lvShipped then
  begin
    btnShippedRange.Visible := True;
    lblShippedRange.Visible := True;
    if not(qryShipped.Active) then
    begin
      qryShipped.Close;
      qryShipped.ParamByName('DateStart').AsDate := DateBeginning;
      qryShipped.ParamByName('DateEnd').AsDate := DateEnding;
      qryShipped.Open;
      tvShipped.DataController.Groups.FullExpand;
    end;
  end;

  if ALevel = lvMiscCancel then
  begin
    btnCancelledRange.Visible := True;
    lblCancelledRange.Visible := True;
    if not(qryMiscCancel.Active) then
    begin
      qryMiscCancel.Close;
      qryMiscCancel.ParamByName('DateStart').AsDate := DateBeginning;
      qryMiscCancel.ParamByName('DateEnd').AsDate := DateEnding;
      qryMiscCancel.Open;
      tvMiscCancel.DataController.Groups.FullExpand;
    end;
  end;
end;

procedure TfrmMiscChargeReport.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdMisc.ActiveLevel.GridView);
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

procedure TfrmMiscChargeReport.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdMisc.ActiveLevel.GridView);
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

procedure TfrmMiscChargeReport.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdMisc.ActiveLevel.GridView);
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

procedure TfrmMiscChargeReport.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdMisc.ActiveLevel.GridView);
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

procedure TfrmMiscChargeReport.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdMisc.ActiveLevel.GridView);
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

function TfrmMiscChargeReport.StartMonthOfQuarter(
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

procedure TfrmMiscChargeReport.tvMiscSentCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMiscChargeReport.tvMiscSentCustomDrawGroupCell(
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

procedure TfrmMiscChargeReport.tvMiscChargeReportGridFDDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
//  if not(lvActiveEmployees.Visible) then exit;

  if (TcxGridDBTableView(grdMisc.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdMisc.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdMisc.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdMisc.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdMisc.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdMisc.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdMisc.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdMisc.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdMisc.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdMisc.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdMisc.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdMisc.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmMiscChargeReport.tvMiscSentEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmMiscChargeReport.tvMiscSentMouseDown(Sender: TObject;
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


