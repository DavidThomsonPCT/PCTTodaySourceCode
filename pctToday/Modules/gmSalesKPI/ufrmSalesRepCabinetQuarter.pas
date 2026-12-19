unit ufrmSalesRepCabinetQuarter;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel,
  Vcl.ExtCtrls, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Grids,
  Vcl.DBGrids, System.StrUtils, dxBarBuiltInMenu, cxPC, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCalendar, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxGridCustomView, cxClasses, cxGridLevel, cxGrid,
  Vcl.Menus, Vcl.StdCtrls, cxButtons, System.DateUtils;

type
  TfrmSalesRepCabinetQuarter = class(TForm)
    qryGoals: TFDQuery;
    qryActual: TFDQuery;
    qryGoalsLastYear: TFDQuery;
    qryActualLastYear: TFDQuery;
    cxPageControl1: TcxPageControl;
    tsDetailedPerformance: TcxTabSheet;
    tsSummaryPerformance: TcxTabSheet;
    Panel1: TPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    Panel2: TPanel;
    Panel3: TPanel;
    cxLabel5: TcxLabel;
    cxLabel3: TcxLabel;
    Panel4: TPanel;
    lbBidGoalMonth: TcxLabel;
    lbBidGoalYTD: TcxLabel;
    Panel5: TPanel;
    cxLabel4: TcxLabel;
    cxLabel6: TcxLabel;
    Panel6: TPanel;
    lbSoldGoalMonth: TcxLabel;
    lbSoldGoalYTD: TcxLabel;
    Panel7: TPanel;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    Panel8: TPanel;
    lbFinalizedGoalMonth: TcxLabel;
    lbFinalizedGoalYTD: TcxLabel;
    Panel9: TPanel;
    cxLabel13: TcxLabel;
    cxLabel14: TcxLabel;
    Panel10: TPanel;
    lbShippedGoalMonth: TcxLabel;
    lbShippedGoalYTD: TcxLabel;
    Panel12: TPanel;
    cxLabel12: TcxLabel;
    cxLabel15: TcxLabel;
    cxLabel16: TcxLabel;
    Panel13: TPanel;
    lbBidActual: TcxLabel;
    lbBidYTD: TcxLabel;
    Panel14: TPanel;
    lbBidDiff: TcxLabel;
    lbBidDiffYTD: TcxLabel;
    Panel15: TPanel;
    lbBidPercGoal: TcxLabel;
    lbBidPercGoalYTD: TcxLabel;
    Panel16: TPanel;
    lbSoldActual: TcxLabel;
    lbSoldYTD: TcxLabel;
    Panel17: TPanel;
    lbFinalizedActual: TcxLabel;
    lbFinalizedYTD: TcxLabel;
    Panel18: TPanel;
    lbShippedActual: TcxLabel;
    lbShippedYTD: TcxLabel;
    Panel19: TPanel;
    lbSoldDiff: TcxLabel;
    lbSoldDiffYTD: TcxLabel;
    Panel20: TPanel;
    lbFinalizedDiff: TcxLabel;
    lbFinalizedDiffYTD: TcxLabel;
    Panel21: TPanel;
    lbShippedDiff: TcxLabel;
    lbShippedDiffYTD: TcxLabel;
    Panel22: TPanel;
    lbSoldPercGoal: TcxLabel;
    lbSoldPercGoalYTD: TcxLabel;
    Panel23: TPanel;
    lbFinalizedPercGoal: TcxLabel;
    lbFinalizedPercGoalYTD: TcxLabel;
    Panel24: TPanel;
    lbShippedPercGoal: TcxLabel;
    lbShippedPercGoalYTD: TcxLabel;
    Panel11: TPanel;
    lbRepName: TcxLabel;
    cxLabel11: TcxLabel;
    lbReportDate: TcxLabel;
    Panel25: TPanel;
    lbLastYear: TcxLabel;
    cxLabel18: TcxLabel;
    cxLabel19: TcxLabel;
    Panel26: TPanel;
    lbBidActualLY: TcxLabel;
    lbBidYTDLY: TcxLabel;
    Panel27: TPanel;
    lbSoldActualLY: TcxLabel;
    lbSoldYTDLY: TcxLabel;
    Panel28: TPanel;
    lbFinalizedActualLY: TcxLabel;
    lbFinalizedYTDLY: TcxLabel;
    Panel29: TPanel;
    lbShippedActualLY: TcxLabel;
    lbShippedYTDLY: TcxLabel;
    Panel30: TPanel;
    lbFinalizedDiffLY: TcxLabel;
    lbFinalizedDiffYTDLY: TcxLabel;
    Panel31: TPanel;
    lbShippedDiffLY: TcxLabel;
    lbShippedDiffYTDLY: TcxLabel;
    Panel32: TPanel;
    lbSoldDiffLY: TcxLabel;
    lbSoldDiffYTDLY: TcxLabel;
    Panel33: TPanel;
    lbBidDiffLY: TcxLabel;
    lbBidDiffYTDLY: TcxLabel;
    Panel34: TPanel;
    lbBidPercGoalLY: TcxLabel;
    lbBidPercGoalYTDLY: TcxLabel;
    Panel35: TPanel;
    lbSoldPercGoalLY: TcxLabel;
    lbSoldPercGoalYTDLY: TcxLabel;
    Panel36: TPanel;
    lbFinalizedPercGoalLY: TcxLabel;
    lbFinalizedPercGoalYTDLY: TcxLabel;
    Panel37: TPanel;
    lbShippedPercGoalLY: TcxLabel;
    lbShippedPercGoalYTDLY: TcxLabel;
    Bevel1: TBevel;
    qryActive: TFDQuery;
    qryActiveLastYear: TFDQuery;
    Panel38: TPanel;
    cxLabel20: TcxLabel;
    Panel39: TPanel;
    cxLabel17: TcxLabel;
    Panel40: TPanel;
    cxLabel21: TcxLabel;
    Panel41: TPanel;
    lbActiveBidsGoal: TcxLabel;
    Panel42: TPanel;
    lbActiveSalesGoal: TcxLabel;
    Panel43: TPanel;
    lbReadyShipGoal: TcxLabel;
    Panel44: TPanel;
    lbActiveBidsActual: TcxLabel;
    Panel45: TPanel;
    lbActiveSalesActual: TcxLabel;
    Panel46: TPanel;
    lbReadyShipActual: TcxLabel;
    Panel47: TPanel;
    lbActiveBidsDiff: TcxLabel;
    Panel48: TPanel;
    lbActiveSalesDiff: TcxLabel;
    Panel49: TPanel;
    lbReadyShipDiff: TcxLabel;
    Panel50: TPanel;
    Panel51: TPanel;
    Panel52: TPanel;
    lbActiveBidsPercGoal: TcxLabel;
    lbActiveSalesPercGoal: TcxLabel;
    lbReadyShipPercGoal: TcxLabel;
    Panel53: TPanel;
    lbActiveBidsActualLY: TcxLabel;
    Panel54: TPanel;
    lbActiveSalesActualLY: TcxLabel;
    Panel55: TPanel;
    lbReadyShipActualLY: TcxLabel;
    Panel56: TPanel;
    lbReadyShipDiffLY: TcxLabel;
    Panel57: TPanel;
    lbActiveSalesDiffLY: TcxLabel;
    Panel58: TPanel;
    lbActiveBidsDiffLY: TcxLabel;
    Panel59: TPanel;
    lbActiveBidsPercGoalLY: TcxLabel;
    Panel60: TPanel;
    lbActiveSalesPercGoalLY: TcxLabel;
    Panel61: TPanel;
    lbReadyShipPercGoalLY: TcxLabel;
    Bevel2: TBevel;
    Panel62: TPanel;
    cxLabel22: TcxLabel;
    cxLabel23: TcxLabel;
    Panel63: TPanel;
    cxLabel24: TcxLabel;
    cxLabel25: TcxLabel;
    Panel64: TPanel;
    lbCloseRatioGoal: TcxLabel;
    lbCloseRatioGoalYTD: TcxLabel;
    Panel65: TPanel;
    lbLostBids: TcxLabel;
    lbLostBidsYTD: TcxLabel;
    qryLostBids: TFDQuery;
    qryLostBidsLastYear: TFDQuery;
    Panel66: TPanel;
    lbLostBidsGoalMonth: TcxLabel;
    lbLostBidsGoalMonthYTD: TcxLabel;
    Panel67: TPanel;
    lbCloseRatioPerc: TcxLabel;
    lbCloseRatioPercYTD: TcxLabel;
    Panel68: TPanel;
    lbCloseRatioDiff: TcxLabel;
    lbCloseRatioYTDDiff: TcxLabel;
    Panel69: TPanel;
    lbLostBidsDiff: TcxLabel;
    lbLostBidsYTDDiff: TcxLabel;
    Panel71: TPanel;
    lbLostBidsPercGoal: TcxLabel;
    lbLostBidsPercGoalYTD: TcxLabel;
    Panel72: TPanel;
    lbCloseRatioPercLY: TcxLabel;
    lbCloseRatioPercYTDLY: TcxLabel;
    Panel73: TPanel;
    lbCloseRatioDiffLY: TcxLabel;
    lbCloseRatioYTDDiffLY: TcxLabel;
    Panel74: TPanel;
    lbCloseRatioPercGoalLY: TcxLabel;
    lbCloseRatioPercGoalYTDLY: TcxLabel;
    Panel75: TPanel;
    lbLostBidsLY: TcxLabel;
    lbLostBidsYTDLY: TcxLabel;
    Panel76: TPanel;
    lbLostBidsDiffLY: TcxLabel;
    lbLostBidsYTDDiffLY: TcxLabel;
    Panel77: TPanel;
    lbLostBidsPercGoalLY: TcxLabel;
    lbLostBidsPercGoalYTDLY: TcxLabel;
    Bevel3: TBevel;
    Panel78: TPanel;
    cxLabel26: TcxLabel;
    cxLabel27: TcxLabel;
    Panel79: TPanel;
    cxLabel28: TcxLabel;
    cxLabel29: TcxLabel;
    Panel80: TPanel;
    cxLabel30: TcxLabel;
    cxLabel31: TcxLabel;
    Panel81: TPanel;
    lbMarginGoalMonth: TcxLabel;
    lbMarginGoalYTD: TcxLabel;
    Panel82: TPanel;
    lbMarginActual: TcxLabel;
    lbMarginYTD: TcxLabel;
    Panel83: TPanel;
    lbMarginDiff: TcxLabel;
    lbMarginDiffYTD: TcxLabel;
    Panel84: TPanel;
    lbMarginPercGoal: TcxLabel;
    lbMarginPercGoalYTD: TcxLabel;
    Panel85: TPanel;
    lbMarginActualLY: TcxLabel;
    lbMarginYTDLY: TcxLabel;
    Panel86: TPanel;
    lbMarginDiffLY: TcxLabel;
    lbMarginDiffYTDLY: TcxLabel;
    Panel87: TPanel;
    lbMarginPercGoalLY: TcxLabel;
    lbMarginPercGoalYTDLY: TcxLabel;
    qryMargin: TFDQuery;
    qryMarginLastYear: TFDQuery;
    Panel88: TPanel;
    lbReworkPGoalMonth: TcxLabel;
    lbReworkPGoalYTD: TcxLabel;
    qryReworkP: TFDQuery;
    qryReworkPLastYear: TFDQuery;
    Panel89: TPanel;
    lbReworkPActual: TcxLabel;
    lbReworkPYTD: TcxLabel;
    Panel90: TPanel;
    lbReworkPDiff: TcxLabel;
    lbReworkPDiffYTD: TcxLabel;
    Panel91: TPanel;
    lbReworkPPercGoal: TcxLabel;
    lbReworkPPercGoalYTD: TcxLabel;
    Panel92: TPanel;
    lbReworkPActualLY: TcxLabel;
    lbReworkPYTDLY: TcxLabel;
    Panel93: TPanel;
    lbReworkPDiffLY: TcxLabel;
    lbReworkPDiffYTDLY: TcxLabel;
    Panel94: TPanel;
    lbReworkPPercGoalLY: TcxLabel;
    lbReworkPPercGoalYTDLY: TcxLabel;
    Panel95: TPanel;
    lbReworkCGoalMonth: TcxLabel;
    lbReworkCGoalYTD: TcxLabel;
    Panel96: TPanel;
    lbReworkCActual: TcxLabel;
    lbReworkCYTD: TcxLabel;
    Panel97: TPanel;
    lbReworkCDiff: TcxLabel;
    lbReworkCDiffYTD: TcxLabel;
    Panel98: TPanel;
    lbReworkCPercGoal: TcxLabel;
    lbReworkCPercGoalYTD: TcxLabel;
    Panel99: TPanel;
    lbReworkCActualLY: TcxLabel;
    lbReworkCYTDLY: TcxLabel;
    Panel100: TPanel;
    lbReworkCDiffLY: TcxLabel;
    lbReworkCDiffYTDLY: TcxLabel;
    Panel101: TPanel;
    lbReworkCPercGoalLY: TcxLabel;
    lbReworkCPercGoalYTDLY: TcxLabel;
    Panel70: TPanel;
    lbCloseRatioPercGoal: TcxLabel;
    lbCloseRatioPercGoalYTD: TcxLabel;
    qryTab2: TFDQuery;
    dsTab2: TDataSource;
    Panel102: TPanel;
    lbRepName2: TcxLabel;
    lbGoal: TcxLabel;
    cxLabel32: TcxLabel;
    cxPageControl2: TcxPageControl;
    tsMonthly: TcxTabSheet;
    tsCumulative: TcxTabSheet;
    grdTab2: TcxGrid;
    btvTab2: TcxGridDBBandedTableView;
    btvTab2EndOfMonth: TcxGridDBBandedColumn;
    btvTab2BidAmount: TcxGridDBBandedColumn;
    btvTab2BidGoal: TcxGridDBBandedColumn;
    btvTab2BidPerc: TcxGridDBBandedColumn;
    btvTab2SoldAmount: TcxGridDBBandedColumn;
    btvTab2SoldGoal: TcxGridDBBandedColumn;
    btvTab2SoldPerc: TcxGridDBBandedColumn;
    btvTab2FinalizedAmount: TcxGridDBBandedColumn;
    btvTab2FinalizedGoal: TcxGridDBBandedColumn;
    btvTab2FinalizedMargin: TcxGridDBBandedColumn;
    btvTab2Column1: TcxGridDBBandedColumn;
    btvTab2FinalizedPerc: TcxGridDBBandedColumn;
    lvTab2: TcxGridLevel;
    grdCumulative: TcxGrid;
    tvCumulative: TcxGridDBBandedTableView;
    cxGridDBBandedColumn1: TcxGridDBBandedColumn;
    cxGridDBBandedBidAmountCumulativeTotal: TcxGridDBBandedColumn;
    cxGridDBBandedBidGoalCumulativeTotal: TcxGridDBBandedColumn;
    cxGridDBBandedBidCumulPerc: TcxGridDBBandedColumn;
    cxGridDBBandedSoldAmountCumulativeTotal: TcxGridDBBandedColumn;
    cxGridDBBandedSoldGoalCumulativeTotal: TcxGridDBBandedColumn;
    cxGridDBBandedSoldCumulPerc: TcxGridDBBandedColumn;
    cxGridDBBandedFinalizedAmountCumulativeTotal: TcxGridDBBandedColumn;
    cxGridDBBandedFinalizedGoalCumulativeTotal: TcxGridDBBandedColumn;
    cxGridDBBandedColumn10: TcxGridDBBandedColumn;
    cxGridDBBandedColumn11: TcxGridDBBandedColumn;
    cxGridDBBandedFinalCumulPerc: TcxGridDBBandedColumn;
    lvCumulative: TcxGridLevel;
    lbMonthly: TcxLabel;
    lbCumulative: TcxLabel;
    btnMonthlyCumulative: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure btvTab2Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btvTab2BidPercCustomDrawHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btvTab2BidPercStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btvTab2FinalizedMarginStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnMonthlyCumulativeClick(Sender: TObject);
  private
    FSalesRep: string;
    FReportDate: TDateTime;
    FRepName: string;
    FShowMonthly: Boolean;
    procedure ReplacePlaceHolders;
    function CurrencyStrToFloat(const S: string): Double;
    function QuarterOfDate(ADate: TDateTime): Integer;
    { Private declaRatios }
  public
    { Public declaRatios }
    property SalesRep: string read FSalesRep write FSalesRep;
    property RepName: string read FRepName write FRepName;
    property ReportDate: TDateTime read FReportDate write FReportDate;
  end;

var
  frmSalesRepCabinetQuarter: TfrmSalesRepCabinetQuarter;

implementation

{$R *.dfm}

uses udmSalesKPI;

procedure TfrmSalesRepCabinetQuarter.btnMonthlyCumulativeClick(Sender: TObject);
begin
  FShowMonthly := not FShowMonthly ;
  if FShowMonthly then
  begin
    btnMonthlyCumulative.Caption := 'Show Cumulative';
    cxPageControl2.ActivePageIndex := 0;
    lbCumulative.Visible := False;
    lbMonthly.Visible := True;
  end
  else
  begin
    btnMonthlyCumulative.Caption := 'Show Monthly';
    cxPageControl2.ActivePageIndex := 1;
    lbCumulative.Visible := True;
    lbMonthly.Visible := False;
  end;
end;

procedure TfrmSalesRepCabinetQuarter.btvTab2BidPercCustomDrawHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmSalesRepCabinetQuarter.btvTab2BidPercStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  scellValue: String;
  fCellValue: real;
begin
  scellValue := VarToStr(ARecord.Values[Aitem.Index]);
  fCellValue := StrToFloatDef(scellValue,0.0);

  if fCellValue < 100 then
    AStyle := dmSalesKPI.styRed
  else
  if fCellValue >= 100 then
    AStyle := dmSalesKPI.styGreen;
end;

procedure TfrmSalesRepCabinetQuarter.btvTab2Editing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmSalesRepCabinetQuarter.btvTab2FinalizedMarginStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  scellValue: String;
  fCellValue, fGoal: real;
begin
  scellValue := VarToStr(ARecord.Values[Aitem.Index]);
  fCellValue := StrToFloatDef(scellValue,0.0);
  fGoal := CurrencyStrToFloat(lbGoal.Caption);
  if fCellValue < fGoal then
    AStyle := dmSalesKPI.styRed
  else
  if fCellValue >= fGoal then
    AStyle := dmSalesKPI.styGreen;
end;

function TfrmSalesRepCabinetQuarter.CurrencyStrToFloat(const S: string): Double;
var
  CleanStr: string;
begin
  // Remove currency symbols and thousand separators
  CleanStr := S;
  CleanStr := StringReplace(CleanStr, '$', '', [rfReplaceAll]); // Remove currency symbol
  CleanStr := StringReplace(CleanStr, '%', '', [rfReplaceAll]); // Remove percentage symbol
  CleanStr := StringReplace(CleanStr, ',', '', [rfReplaceAll]); // Remove thousand separator

  // Trim spaces
  CleanStr := Trim(CleanStr);

  // Convert to float using locale-aware function
  try
    Result := StrToFloat(CleanStr);
  except
    on E: EConvertError do
    begin
      Writeln('Invalid currency string: ', S);
      raise;
    end;
  end;
end;

procedure TfrmSalesRepCabinetQuarter.FormShow(Sender: TObject);
begin
  FShowMonthly := True;
  ReplacePlaceHolders;
  lbRepName.Caption := FRepName;
  lbReportDate.Caption := DateToStr(FReportDate);
  lbLastYear.Caption := FormatDateTime('yyyy', FReportDate - 365);

  lbRepName2.Caption := FRepName;

  cxPageControl1.ActivePageIndex := 0;
  cxPageControl2.ActivePageIndex := 0;

  cxPageControl2.HideTabs := True;

  {$region 'Goals'}
  qryGoals.Close;
  qryGoals.ParamByName('SalesRep').AsString := FSalesRep;
  qryGoals.ParamByName('ReportDate').AsDateTime := FReportDate;
  qryGoals.Open();
  if qryGoals.RecordCount > 0 then
  begin
    if qryGoals.Locate('Period','Qtr',[]) then
    begin
      lbBidGoalMonth.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryGoals.FieldByName('Bid').AsCurrency);
      lbSoldGoalMonth.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryGoals.FieldByName('Sold').AsCurrency);
      lbFinalizedGoalMonth.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryGoals.FieldByName('Finalized').AsCurrency);
      lbShippedGoalMonth.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryGoals.FieldByName('Shipped').AsCurrency);
//      lbWorkDays.Caption := qryGoals.FieldByName('WorkDays').AsString;
//      lbCurrentDays.Caption := qryGoals.FieldByName('CurrentDays').AsString;
    end;
    if qryGoals.Locate('Period','YTD',[]) then
    begin
      lbBidGoalYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryGoals.FieldByName('Bid').AsCurrency);
      lbSoldGoalYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryGoals.FieldByName('Sold').AsCurrency);
      lbFinalizedGoalYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryGoals.FieldByName('Finalized').AsCurrency);
      lbShippedGoalYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryGoals.FieldByName('Shipped').AsCurrency);
    end;
  end;
  {$endregion}

  {$region 'Actual'}
  qryActual.Close;
  qryActual.ParamByName('SalesRep').AsString := FSalesRep;
  qryActual.ParamByName('ReportDate').AsDateTime := FReportDate;
  qryActual.Open();
  if qryActual.RecordCount > 0 then
  begin
    if qryActual.Locate('Area','Bid',[]) then
    begin
      lbBidActual.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActual.FieldByName('Amount').AsCurrency);
      lbBidYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActual.FieldByName('YTD').AsCurrency);
    end;
    if qryActual.Locate('Area','Sold',[]) then
    begin
      lbSoldActual.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActual.FieldByName('Amount').AsCurrency);
      lbSoldYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActual.FieldByName('YTD').AsCurrency);
    end;
    if qryActual.Locate('Area','Finalized',[]) then
    begin
      lbFinalizedActual.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActual.FieldByName('Amount').AsCurrency);
      lbFinalizedYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActual.FieldByName('YTD').AsCurrency);
    end;
    if qryActual.Locate('Area','Shipped',[]) then
    begin
      lbShippedActual.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActual.FieldByName('Amount').AsCurrency);
      lbShippedYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActual.FieldByName('YTD').AsCurrency);
    end;
  end;
  {$endregion}

  {$region 'Actual Last Year'}
  qryActualLastYear.Close;
  qryActualLastYear.ParamByName('SalesRep').AsString := FSalesRep;
  qryActualLastYear.ParamByName('ReportDate').AsDateTime := FReportDate - 365;
  qryActualLastYear.Open();
  if qryActualLastYear.RecordCount > 0 then
  begin
    if qryActualLastYear.Locate('Area','Bid',[]) then
    begin
      lbBidActualLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActualLastYear.FieldByName('Amount').AsCurrency);
      lbBidYTDLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActualLastYear.FieldByName('YTD').AsCurrency);
    end;
    if qryActualLastYear.Locate('Area','Sold',[]) then
    begin
      lbSoldActualLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActualLastYear.FieldByName('Amount').AsCurrency);
      lbSoldYTDLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActualLastYear.FieldByName('YTD').AsCurrency);
    end;
    if qryActualLastYear.Locate('Area','Finalized',[]) then
    begin
      lbFinalizedActualLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActualLastYear.FieldByName('Amount').AsCurrency);
      lbFinalizedYTDLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActualLastYear.FieldByName('YTD').AsCurrency);
    end;
    if qryActualLastYear.Locate('Area','Shipped',[]) then
    begin
      lbShippedActualLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActualLastYear.FieldByName('Amount').AsCurrency);
      lbShippedYTDLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActualLastYear.FieldByName('YTD').AsCurrency);
    end;
  end;
  {$endregion}

  {$region 'Selected Year'}
  lbBidDiff.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbBidActual.Caption) - CurrencyStrToFloat(lbBidGoalMonth.Caption));
  lbBidDiffYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbBidYTD.Caption) - CurrencyStrToFloat(lbBidGoalYTD.Caption));

  if CurrencyStrToFloat(lbBidGoalMonth.Caption) <> 0 then
  begin
    lbBidPercGoal.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbBidActual.Caption) / CurrencyStrToFloat(lbBidGoalMonth.Caption)) * 100);
  end;
  if CurrencyStrToFloat(lbBidGoalYTD.Caption) <> 0 then
  begin
    lbBidPercGoalYTD.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbBidYTD.Caption) / CurrencyStrToFloat(lbBidGoalYTD.Caption)) * 100);
  end;
  if ContainsText(lbBidDiff.Caption,'-') then lbBidDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbBidDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbBidDiff.Caption,'-') then lbBidPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbBidPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbBidDiffYTD.Caption,'-') then lbBidDiffYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbBidDiffYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbBidDiffYTD.Caption,'-') then lbBidPercGoalYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbBidPercGoalYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  lbSoldDiff.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbSoldActual.Caption) - CurrencyStrToFloat(lbSoldGoalMonth.Caption));
  lbSoldDiffYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbSoldYTD.Caption) - CurrencyStrToFloat(lbSoldGoalYTD.Caption));

  if CurrencyStrToFloat(lbSoldGoalMonth.Caption) <> 0 then
  begin
    lbSoldPercGoal.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbSoldActual.Caption) / CurrencyStrToFloat(lbSoldGoalMonth.Caption)) * 100);
  end;
  if CurrencyStrToFloat(lbSoldGoalYTD.Caption) <> 0 then
  begin
    lbSoldPercGoalYTD.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbSoldYTD.Caption) / CurrencyStrToFloat(lbSoldGoalYTD.Caption)) * 100);
  end;
  if ContainsText(lbSoldDiff.Caption,'-') then lbSoldDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbSoldDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbSoldDiff.Caption,'-') then lbSoldPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbSoldPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbSoldDiffYTD.Caption,'-') then lbSoldDiffYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbSoldDiffYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbSoldPercGoalYTD.Caption,'-') then lbSoldPercGoalYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbSoldPercGoalYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  lbFinalizedDiff.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbFinalizedActual.Caption) - CurrencyStrToFloat(lbFinalizedGoalMonth.Caption));
  lbFinalizedDiffYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbFinalizedYTD.Caption) - CurrencyStrToFloat(lbFinalizedGoalYTD.Caption));
  if CurrencyStrToFloat(lbFinalizedGoalMonth.Caption) <> 0 then
  begin
    lbFinalizedPercGoal.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbFinalizedActual.Caption) / CurrencyStrToFloat(lbFinalizedGoalMonth.Caption)) * 100);
  end;
  if CurrencyStrToFloat(lbFinalizedGoalYTD.Caption) <> 0 then
  begin
    lbFinalizedPercGoalYTD.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbFinalizedYTD.Caption) / CurrencyStrToFloat(lbFinalizedGoalYTD.Caption)) * 100);
  end;
  if ContainsText(lbFinalizedDiff.Caption,'-') then lbFinalizedDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbFinalizedDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbFinalizedDiff.Caption,'-') then lbFinalizedPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbFinalizedPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbFinalizedDiffYTD.Caption,'-') then lbFinalizedDiffYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbFinalizedDiffYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbFinalizedDiffYTD.Caption,'-') then lbFinalizedPercGoalYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbFinalizedPercGoalYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  lbShippedDiff.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbShippedActual.Caption) - CurrencyStrToFloat(lbShippedGoalMonth.Caption));
  lbShippedDiffYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbShippedYTD.Caption) - CurrencyStrToFloat(lbShippedGoalYTD.Caption));
  if CurrencyStrToFloat(lbShippedGoalMonth.Caption) <> 0 then
  begin
  lbShippedPercGoal.Caption :=
    FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbShippedActual.Caption) / CurrencyStrToFloat(lbShippedGoalMonth.Caption)) * 100);
  end;
  if CurrencyStrToFloat(lbShippedGoalYTD.Caption) <> 0 then
  begin
    lbShippedPercGoalYTD.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbShippedYTD.Caption) / CurrencyStrToFloat(lbShippedGoalYTD.Caption)) * 100);
  end;
  if ContainsText(lbShippedDiff.Caption,'-') then lbShippedDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbShippedDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbShippedDiff.Caption,'-') then lbShippedPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbShippedPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbShippedDiffYTD.Caption,'-') then lbShippedDiffYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbShippedDiffYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbShippedDiffYTD.Caption,'-') then lbShippedPercGoalYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbShippedPercGoalYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  {$endregion}

  {$region 'Last Year'}
  lbBidDiffLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbBidActual.Caption) - CurrencyStrToFloat(lbBidActualLY.Caption));
  lbBidDiffYTDLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbBidYTD.Caption) - CurrencyStrToFloat(lbBidYTDLY.Caption));

  if CurrencyStrToFloat(lbBidActualLY.Caption) <> 0 then
  begin
    lbBidPercGoalLY.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbBidActual.Caption) / CurrencyStrToFloat(lbBidActualLY.Caption)) * 100);
  end;
  if CurrencyStrToFloat(lbBidYTDLY.Caption) <> 0 then
  begin
    lbBidPercGoalYTDLY.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbBidYTD.Caption) / CurrencyStrToFloat(lbBidYTDLY.Caption)) * 100);
  end;

  if ContainsText(lbBidDiffLY.Caption,'-') then lbBidDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbBidDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbBidDiffYTDLY.Caption,'-') then lbBidDiffYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbBidDiffYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  if ContainsText(lbBidDiffLY.Caption,'-') then lbBidPercGoalLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbBidPercGoalLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbBidDiffYTDLY.Caption,'-') then lbBidPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbBidPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  lbSoldDiffLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbSoldActual.Caption) - CurrencyStrToFloat(lbSoldActualLY.Caption));
  lbSoldDiffYTDLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbSoldYTD.Caption) - CurrencyStrToFloat(lbSoldYTDLY.Caption));

  if CurrencyStrToFloat(lbSoldActualLY.Caption) <> 0 then
  begin
    lbSoldPercGoalLY.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbSoldActual.Caption) / CurrencyStrToFloat(lbSoldActualLY.Caption)) * 100);
  end;
  if CurrencyStrToFloat(lbSoldYTDLY.Caption) <> 0 then
  begin
    lbSoldPercGoalYTDLY.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbSoldYTD.Caption) / CurrencyStrToFloat(lbSoldYTDLY.Caption)) * 100);
  end;

  if ContainsText(lbSoldDiffLY.Caption,'-') then lbSoldDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbSoldDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbSoldDiffYTDLY.Caption,'-') then lbSoldDiffYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbSoldDiffYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  if ContainsText(lbSoldDiffLY.Caption,'-') then lbSoldPercGoalLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbSoldPercGoalLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbSoldDiffYTDLY.Caption,'-') then lbSoldPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbSoldPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  lbFinalizedDiffLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbFinalizedActual.Caption) - CurrencyStrToFloat(lbFinalizedActualLY.Caption));
  lbFinalizedDiffYTDLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbFinalizedYTD.Caption) - CurrencyStrToFloat(lbFinalizedYTDLY.Caption));

  if CurrencyStrToFloat(lbFinalizedActualLY.Caption) <> 0 then
  begin
    lbFinalizedPercGoalLY.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbFinalizedActual.Caption) / CurrencyStrToFloat(lbFinalizedActualLY.Caption)) * 100);
  end;
  if CurrencyStrToFloat(lbFinalizedYTDLY.Caption) <> 0 then
  begin
    lbFinalizedPercGoalYTDLY.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbFinalizedYTD.Caption) / CurrencyStrToFloat(lbFinalizedYTDLY.Caption)) * 100);
  end;

  if ContainsText(lbFinalizedDiffLY.Caption,'-') then lbFinalizedDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbFinalizedDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbFinalizedDiffYTDLY.Caption,'-') then lbFinalizedDiffYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbFinalizedDiffYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  if ContainsText(lbFinalizedDiffLY.Caption,'-') then lbFinalizedPercGoalLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbFinalizedPercGoalLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbFinalizedDiffYTDLY.Caption,'-') then lbFinalizedPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbFinalizedPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  lbShippedDiffLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbShippedActual.Caption) - CurrencyStrToFloat(lbShippedActualLY.Caption));
  lbShippedDiffYTDLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbShippedYTD.Caption) - CurrencyStrToFloat(lbShippedYTDLY.Caption));

  if CurrencyStrToFloat(lbShippedActualLY.Caption) <> 0 then
  begin
    lbShippedPercGoalLY.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbShippedActual.Caption) / CurrencyStrToFloat(lbShippedActualLY.Caption)) * 100);
  end;
  if CurrencyStrToFloat(lbShippedYTDLY.Caption) <> 0 then
  begin
    lbShippedPercGoalYTDLY.Caption :=
      FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbShippedYTD.Caption) / CurrencyStrToFloat(lbShippedYTDLY.Caption)) * 100);
  end;

  if ContainsText(lbShippedDiffLY.Caption,'-') then lbShippedDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbShippedDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbShippedDiffYTDLY.Caption,'-') then lbShippedDiffYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbShippedDiffYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  if ContainsText(lbShippedDiffLY.Caption,'-') then lbShippedPercGoalLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbShippedPercGoalLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbShippedDiffYTDLY.Caption,'-') then lbShippedPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbShippedPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  {$endregion}

  {$region 'Activies'}
  qryActive.Close;
  qryActive.ParamByName('SalesRep').AsString := FSalesRep;
  qryActive.ParamByName('ReportDate').AsDateTime := FReportDate;
  qryActive.Open();
  if qryActive.RecordCount > 0 then
  begin
    if qryActive.Locate('ReportStage','ActiveBids',[]) then
    begin
      lbActiveBidsActual.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActive.FieldByName('ActiveAmount').AsCurrency);
      lbActiveBidsGoal.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActive.FieldByName('ActiveGoal').AsCurrency);
      lbActiveBidsDiff.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActive.FieldByName('ActiveAmount').AsCurrency - qryActive.FieldByName('ActiveGoal').AsCurrency);
      if qryActive.FieldByName('ActiveGoal').AsCurrency <> 0 then
      begin
        lbActiveBidsPercGoal.Caption :=
          FormatCurr('#,##0"%";-#,##0"%"', (qryActive.FieldByName('ActiveAmount').AsCurrency / qryActive.FieldByName('ActiveGoal').AsCurrency) * 100);
      end;
      if ContainsText(lbActiveBidsDiff.Caption,'-') then lbActiveBidsDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbActiveBidsDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
      if ContainsText(lbActiveBidsDiff.Caption,'-') then lbActiveBidsPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbActiveBidsPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
    end;
    if qryActive.Locate('ReportStage','ActiveSales',[]) then
    begin
      lbActiveSalesActual.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActive.FieldByName('ActiveAmount').AsCurrency);
      lbActiveSalesGoal.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActive.FieldByName('ActiveGoal').AsCurrency);
      lbActiveSalesDiff.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActive.FieldByName('ActiveAmount').AsCurrency - qryActive.FieldByName('ActiveGoal').AsCurrency);
      if qryActive.FieldByName('ActiveGoal').AsCurrency <> 0 then
      begin
        lbActiveSalesPercGoal.Caption :=
          FormatCurr('#,##0"%";-#,##0"%"', (qryActive.FieldByName('ActiveAmount').AsCurrency / qryActive.FieldByName('ActiveGoal').AsCurrency) * 100);
      end;
      if ContainsText(lbActiveSalesDiff.Caption,'-') then lbActiveSalesDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbActiveSalesDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
      if ContainsText(lbActiveSalesDiff.Caption,'-') then lbActiveSalesPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbActiveSalesPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
    end;
    if qryActive.Locate('ReportStage','ReadyShip',[]) then
    begin
      lbReadyShipActual.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActive.FieldByName('ActiveAmount').AsCurrency);
      lbReadyShipGoal.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActive.FieldByName('ActiveGoal').AsCurrency);
      lbReadyShipDiff.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActive.FieldByName('ActiveAmount').AsCurrency - qryActive.FieldByName('ActiveGoal').AsCurrency);
      if qryActive.FieldByName('ActiveGoal').AsCurrency <> 0 then
      begin
        lbReadyShipPercGoal.Caption :=
          FormatCurr('#,##0"%";-#,##0"%"', (qryActive.FieldByName('ActiveAmount').AsCurrency / qryActive.FieldByName('ActiveGoal').AsCurrency) * 100);
      end;
      if ContainsText(lbReadyShipDiff.Caption,'-') then lbReadyShipDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbReadyShipDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
      if ContainsText(lbReadyShipDiff.Caption,'-') then lbReadyShipPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbReadyShipPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
    end;
  end;
  {$endregion}

  {$region 'Activies Last Year'}
  qryActiveLastYear.Close;
  qryActiveLastYear.ParamByName('SalesRep').AsString := FSalesRep;
  qryActiveLastYear.ParamByName('ReportDate').AsDateTime := FReportDate - 365;
  qryActiveLastYear.Open();
  if qryActiveLastYear.RecordCount > 0 then
  begin
    if qryActiveLastYear.Locate('ReportStage','ActiveBids',[]) then
    begin
      lbActiveBidsActualLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActiveLastYear.FieldByName('ActiveAmount').AsCurrency);
      lbActiveBidsDiffLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbActiveBidsActual.Caption) - qryActiveLastYear.FieldByName('ActiveAmount').AsCurrency);
      if CurrencyStrToFloat(lbActiveBidsActual.Caption) <> 0 then
      begin
        lbActiveBidsPercGoalLY.Caption :=
          FormatCurr('#,##0"%";-#,##0"%"', (qryActiveLastYear.FieldByName('ActiveAmount').AsCurrency / CurrencyStrToFloat(lbActiveBidsActual.Caption)) * 100);
      end;
      if ContainsText(lbActiveBidsDiffLY.Caption,'-') then lbActiveBidsDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbActiveBidsDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
      if ContainsText(lbActiveBidsDiffLY.Caption,'-') then lbActiveBidsPercGoalLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbActiveBidsPercGoalLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
    end;
    if qryActiveLastYear.Locate('ReportStage','ActiveSales',[]) then
    begin
      lbActiveSalesActualLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActiveLastYear.FieldByName('ActiveAmount').AsCurrency);
      lbActiveSalesDiffLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbActiveSalesActual.Caption) - qryActiveLastYear.FieldByName('ActiveAmount').AsCurrency);
      if CurrencyStrToFloat(lbActiveSalesActual.Caption) <> 0 then
      begin
        lbActiveSalesPercGoalLY.Caption :=
          FormatCurr('#,##0"%";-#,##0"%"', (qryActiveLastYear.FieldByName('ActiveAmount').AsCurrency / CurrencyStrToFloat(lbActiveSalesActual.Caption)) * 100);
      end;
      if ContainsText(lbActiveSalesDiffLY.Caption,'-') then lbActiveSalesDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbActiveSalesDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
      if ContainsText(lbActiveSalesDiffLY.Caption,'-') then lbActiveSalesPercGoalLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbActiveSalesPercGoalLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
    end;
    if qryActiveLastYear.Locate('ReportStage','ReadyShip',[]) then
    begin
      lbReadyShipActualLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryActiveLastYear.FieldByName('ActiveAmount').AsCurrency);
      lbReadyShipDiffLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', CurrencyStrToFloat(lbReadyShipActual.Caption) - qryActiveLastYear.FieldByName('ActiveAmount').AsCurrency);
      if CurrencyStrToFloat(lbReadyShipActual.Caption) <> 0 then
      begin
        lbReadyShipPercGoalLY.Caption :=
          FormatCurr('#,##0"%";-#,##0"%"', (qryActiveLastYear.FieldByName('ActiveAmount').AsCurrency / CurrencyStrToFloat(lbReadyShipActual.Caption)) * 100);
      end;
      if ContainsText(lbReadyShipDiffLY.Caption,'-') then lbReadyShipDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbReadyShipDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
      if ContainsText(lbReadyShipDiffLY.Caption,'-') then lbReadyShipPercGoalLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbReadyShipPercGoalLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
    end;
  end;
  {$endregion}

  {$region 'Lost Bids'}
  qryLostBids.Close;
  qryLostBids.ParamByName('SalesRep').AsString := FSalesRep;
  qryLostBids.ParamByName('ReportDate').AsDateTime := FReportDate;
  qryLostBids.Open();
  if qryLostBids.RecordCount > 0 then
  begin
    lbCloseRatioGoal.Caption := FormatCurr('#,##0.0"%";-#,##0.0"%"', qryLostBids.FieldByName('CloseRatioGoal').AsFloat);
    lbCloseRatioGoalYTD.Caption := FormatCurr('#,##0.0"%";-#,##0.0"%"', qryLostBids.FieldByName('CloseRatioGoal').AsFloat);
    lbLostBids.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryLostBids.FieldByName('Amount').AsCurrency);
    lbLostBidsYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryLostBids.FieldByName('YTD').AsCurrency);

    if qryLostBids.FieldByName('CloseRatioGoal').AsFloat <> 0 then
    begin
      lbLostBidsGoalMonth.Caption :=
        FormatCurr('"$"#,##0;-"$"#,##0'
          ,CurrencyStrToFloat(lbSoldActual.Caption) / (qryLostBids.FieldByName('CloseRatioGoal').AsFloat / 100) - CurrencyStrToFloat(lbSoldActual.Caption));
    end;
    if qryLostBids.FieldByName('CloseRatioGoal').AsFloat <> 0 then
    begin
      lbLostBidsGoalMonthYTD.Caption :=
        FormatCurr('"$"#,##0;-"$"#,##0'
          ,CurrencyStrToFloat(lbSoldYTD.Caption) / (qryLostBids.FieldByName('CloseRatioGoal').AsFloat / 100) - CurrencyStrToFloat(lbSoldYTD.Caption));
    end;
  end;
  if CurrencyStrToFloat(lbSoldActual.Caption) <> 0 then
  begin
    lbCloseRatioPerc.Caption :=  FormatCurr('#,##0.0"%";-#,##0.0"%"',
      (CurrencyStrToFloat(lbSoldActual.Caption) / (CurrencyStrToFloat(lbSoldActual.Caption) + CurrencyStrToFloat(lbLostBids.Caption))) * 100);
  end;
  if CurrencyStrToFloat(lbSoldYTD.Caption) <> 0 then
  begin
    lbCloseRatioPercYTD.Caption :=  FormatCurr('#,##0.0"%";-#,##0.0"%"',
      (CurrencyStrToFloat(lbSoldYTD.Caption) / (CurrencyStrToFloat(lbSoldYTD.Caption) + CurrencyStrToFloat(lbLostBidsYTD.Caption))) * 100);
  end;
  lbCloseRatioDiff.Caption := FormatCurr('#,##0.0"%";-#,##0.0"%"',CurrencyStrToFloat(lbCloseRatioPerc.Caption) - CurrencyStrToFloat(lbCloseRatioGoal.Caption));
  lbCloseRatioYTDDiff.Caption := FormatCurr('#,##0.0"%";-#,##0.0"%"',CurrencyStrToFloat(lbCloseRatioPercYTD.Caption) - CurrencyStrToFloat(lbCloseRatioGoalYTD.Caption));
  lbLostBidsDiff.Caption := FormatCurr('"$"#,##0;-"$"#,##0',CurrencyStrToFloat(lbLostBids.Caption) - CurrencyStrToFloat(lbLostBidsGoalMonth.Caption));
  lbLostBidsYTDDiff.Caption := FormatCurr('"$"#,##0;-"$"#,##0',CurrencyStrToFloat(lbLostBidsYTD.Caption) - CurrencyStrToFloat(lbLostBidsGoalMonthYTD.Caption));
  if CurrencyStrToFloat(lbCloseRatioGoal.Caption) <> 0 then
    lbCloseRatioPercGoal.Caption :=  FormatCurr('#,##0"%";-#,##0"%"',(CurrencyStrToFloat(lbCloseRatioPerc.Caption) / CurrencyStrToFloat(lbCloseRatioGoal.Caption)) * 100);
  if CurrencyStrToFloat(lbCloseRatioGoalYTD.Caption) <> 0 then
    lbCloseRatioPercGoalYTD.Caption :=  FormatCurr('#,##0"%";-#,##0"%"',(CurrencyStrToFloat(lbCloseRatioPercYTD.Caption) / CurrencyStrToFloat(lbCloseRatioGoalYTD.Caption)) * 100);
  if CurrencyStrToFloat(lbLostBidsGoalMonth.Caption) <> 0 then
    lbLostBidsPercGoal.Caption := FormatCurr('#,##0"%";-#,##0"%"',(CurrencyStrToFloat(lbLostBids.Caption) / CurrencyStrToFloat(lbLostBidsGoalMonth.Caption)) *100);
  if CurrencyStrToFloat(lbLostBidsGoalMonthYTD.Caption) <> 0 then
    lbLostBidsPercGoalYTD.Caption := FormatCurr('#,##0"%";-#,##0"%"',(CurrencyStrToFloat(lbLostBidsYTD.Caption) / CurrencyStrToFloat(lbLostBidsGoalMonthYTD.Caption)) * 100);

  if ContainsText(lbCloseRatioDiff.Caption,'-') then lbCloseRatioDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbCloseRatioDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbCloseRatioYTDDiff.Caption,'-') then lbCloseRatioYTDDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbCloseRatioYTDDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbLostBidsDiff.Caption,'-') then lbLostBidsDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbLostBidsDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbLostBidsYTDDiff.Caption,'-') then lbLostBidsYTDDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbLostBidsYTDDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  var fGoal := StrToFloatDef(StringReplace(lbCloseRatioPercGoal.Caption,'%','',[]),0);
  if fGoal < 100 then lbCloseRatioPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbCloseRatioPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  //if ContainsText(lbCloseRatioPercGoal.Caption,'-') then lbCloseRatioPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbCloseRatioPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  fGoal := StrToFloatDef(StringReplace(lbCloseRatioPercGoalYTD.Caption,'%','',[]),0);
  if fGoal < 100 then lbCloseRatioPercGoalYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbCloseRatioPercGoalYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  //if ContainsText(lbCloseRatioPercGoalYTD.Caption,'-') then lbCloseRatioPercGoalYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbCloseRatioPercGoalYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  fGoal := StrToFloatDef(StringReplace(lbLostBidsPercGoal.Caption,'%','',[]),0);
  if fGoal < 100 then lbLostBidsPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbLostBidsPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  //if ContainsText(lbLostBidsPercGoal.Caption,'-') then lbLostBidsPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbLostBidsPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  fGoal := StrToFloatDef(StringReplace(lbLostBidsPercGoalYTD.Caption,'%','',[]),0);
  if fGoal < 100 then lbLostBidsPercGoalYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbLostBidsPercGoalYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  //if ContainsText(lbLostBidsPercGoalYTD.Caption,'-') then lbLostBidsPercGoalYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbLostBidsPercGoalYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  {$endregion}

  {$region 'Lost Bids Last Year'}
  qryLostBidsLastYear.Close;
  qryLostBidsLastYear.ParamByName('SalesRep').AsString := FSalesRep;
  qryLostBidsLastYear.ParamByName('ReportDate').AsDateTime := FReportDate - 365;
  qryLostBidsLastYear.Open();
  if qryLostBidsLastYear.RecordCount > 0 then
  begin
    lbLostBidsLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryLostBidsLastYear.FieldByName('Amount').AsCurrency);
    lbLostBidsYTDLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0', qryLostBidsLastYear.FieldByName('YTD').AsCurrency);
  end;

  if CurrencyStrToFloat(lbSoldActualLY.Caption) <> 0 then
  begin
    lbCloseRatioPercLY.Caption := FormatCurr('#,##0.0"%";-#,##0.0"%"',
      (CurrencyStrToFloat(lbSoldActualLY.Caption) / (CurrencyStrToFloat(lbSoldActualLY.Caption) + CurrencyStrToFloat(lbLostBidsLY.Caption))) * 100);
  end;
  if CurrencyStrToFloat(lbSoldYTDLY.Caption) <> 0 then
  begin
    lbCloseRatioPercYTDLY.Caption := FormatCurr('#,##0.0"%";-#,##0.0"%"',
      (CurrencyStrToFloat(lbSoldYTDLY.Caption) / (CurrencyStrToFloat(lbSoldYTDLY.Caption) + CurrencyStrToFloat(lbLostBidsYTDLY.Caption))) * 100);
  end;

  lbCloseRatioDiffLY.Caption := FormatCurr('#,##0.0"%";-#,##0.0"%"',CurrencyStrToFloat(lbCloseRatioPerc.Caption) - CurrencyStrToFloat(lbCloseRatioPercLY.Caption));
  lbCloseRatioYTDDiffLY.Caption := FormatCurr('#,##0.0"%";-#,##0.0"%"',CurrencyStrToFloat(lbCloseRatioPercYTD.Caption) - CurrencyStrToFloat(lbCloseRatioPercYTDLY.Caption));

  lbLostBidsDiffLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0',CurrencyStrToFloat(lbLostBids.Caption) - CurrencyStrToFloat(lbLostBidsLY.Caption));
  lbLostBidsYTDDiffLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0',CurrencyStrToFloat(lbLostBidsYTD.Caption) - CurrencyStrToFloat(lbLostBidsYTDLY.Caption));

  if CurrencyStrToFloat(lbCloseRatioPercLY.Caption) <> 0 then
     lbCLoseRatioPercGoalLY.Caption := FormatCurr('#,##0"%";-#,##0"%"',(CurrencyStrToFloat(lbCloseRatioPerc.Caption) / CurrencyStrToFloat(lbCloseRatioPercLY.Caption)) * 100);
  if CurrencyStrToFloat(lbCloseRatioPercYTD.Caption) <> 0 then
    lbCloseRatioPercGoalYTDLY.Caption := FormatCurr('#,##0"%";-#,##0"%"',(CurrencyStrToFloat(lbCloseRatioPercYTD.Caption) / CurrencyStrToFloat(lbCloseRatioGoalYTD.Caption)) * 100);

  if ContainsText(lbCloseRatioDiffLY.Caption,'-') then lbCloseRatioDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbCloseRatioDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbCloseRatioYTDDiffLY.Caption,'-') then lbCloseRatioYTDDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbCloseRatioYTDDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbLostBidsDiffLY.Caption,'-') then lbLostBidsDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbLostBidsDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbLostBidsYTDDiffLY.Caption,'-') then lbLostBidsYTDDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbLostBidsYTDDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbCloseRatioPercGoalLY.Caption,'-') then lbCloseRatioPercGoalLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbCloseRatioPercGoalLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  if ContainsText(lbCloseRatioPercGoalYTDLY.Caption,'-') then lbCloseRatioPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbCloseRatioPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  {$endregion}

  {$region 'Margin'}
  qryMargin.Close;
  qryMargin.ParamByName('SalesRep').AsString := FSalesRep;
  qryMargin.ParamByName('ReportDate').AsDateTime := FReportDate;
  qryMargin.Open();
  if qryMargin.RecordCount > 0 then
  begin
    lbMarginActual.Caption := FormatCurr('#,##0.00;-#,##0.00', qryMargin.FieldByName('Amount').AsCurrency);
    lbMarginYTD.Caption := FormatCurr('#,##0.00;-#,##0.00', qryMargin.FieldByName('YTD').AsCurrency);
    lbMarginGoalMonth.Caption := FormatCurr('#,##0.00;-#,##0.00', qryMargin.FieldByName('MarginGoal').AsCurrency);
    lbMarginGoalYTD.Caption := FormatCurr('#,##0.00;-#,##0.00', qryMargin.FieldByName('MarginGoal').AsCurrency);
  end;

  lbMarginDiff.Caption := FormatCurr('#,##0.00;-#,##0.00', CurrencyStrToFloat(lbMarginActual.Caption) - CurrencyStrToFloat(lbMarginGoalMonth.Caption));
  lbMarginDiffYTD.Caption := FormatCurr('#,##0.00;-#,##0.00',CurrencyStrToFloat(lbMarginYTD.Caption) -  CurrencyStrToFloat(lbMarginGoalYTD.Caption));
  if CurrencyStrToFloat(lbMarginGoalMonth.Caption) <> 0 then
    lbMarginPercGoal.Caption := FormatCurr('#,##0"%";-#,##0"%"', ((CurrencyStrToFloat(lbMarginActual.Caption) / CurrencyStrToFloat(lbMarginGoalMonth.Caption)*100)));
  if CurrencyStrToFloat(lbMarginGoalYTD.Caption) <> 0 then
    lbMarginPercGoalYTD.Caption := FormatCurr('#,##0"%";-#,##0"%"', ((CurrencyStrToFloat(lbMarginYTD.Caption) / CurrencyStrToFloat(lbMarginGoalYTD.Caption)*100)));

  var fDiff := StrToFloatDef(StringReplace(lbMarginDiff.Caption,'%','',[]),0);
  if fDiff < 100 then lbMarginDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  //if ContainsText(lbMarginDiff.Caption,'-') then lbMarginDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  fDiff := StrToFloatDef(StringReplace(lbMarginDiffYTD.Caption,'%','',[]),0);
  if fDiff < 100 then lbMarginDiffYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginDiffYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  //if ContainsText(lbMarginDiffYTD.Caption,'-') then lbMarginDiffYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginDiffYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  fDiff := StrToFloatDef(StringReplace(lbMarginPercGoal.Caption,'%','',[]),0);
  if fDiff < 100 then lbMarginPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  //if ContainsText(lbMarginPercGoal.Caption,'-') then lbMarginPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  fDiff := StrToFloatDef(StringReplace(lbMarginPercGoalYTD.Caption,'%','',[]),0);
  if fDiff < 100 then lbMarginPercGoalYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginPercGoalYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  //if ContainsText(lbMarginPercGoalYTD.Caption,'-') then lbMarginPercGoalYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginPercGoalYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  lbGoal.Caption := lbMarginGoalMonth.Caption;

  {$endregion}

  {$region 'Margin Last Year'}
  qryMarginLastYear.Close;
  qryMarginLastYear.ParamByName('SalesRep').AsString := FSalesRep;
  qryMarginLastYear.ParamByName('ReportDate').AsDateTime := FReportDate - 365;
  qryMarginLastYear.Open();
  if qryMarginLastYear.RecordCount > 0 then
  begin
    lbMarginActualLY.Caption := FormatCurr('#,##0.00;-#,##0.00', qryMarginLastYear.FieldByName('Amount').AsCurrency);
    lbMarginYTDLY.Caption := FormatCurr('#,##0.00;-#,##0.00', qryMarginLastYear.FieldByName('YTD').AsCurrency);
  end;

  lbMarginDiffLY.Caption := FormatCurr('#,##0.00;-#,##0.00', CurrencyStrToFloat(lbMarginActual.Caption) - CurrencyStrToFloat(lbMarginActualLY.Caption));
  lbMarginDiffYTDLY.Caption := FormatCurr('#,##0.00;-#,##0.00', CurrencyStrToFloat(lbMarginActualLY.Caption) - CurrencyStrToFloat(lbMarginYTDLY.Caption));

  if CurrencyStrToFloat(lbMarginActualLY.Caption) <> 0 then
    lbMarginPercGoalLY.Caption := FormatCurr('#,##0"%";-#,##0"%"', ((CurrencyStrToFloat(lbMarginActual.Caption) / CurrencyStrToFloat(lbMarginActualLY.Caption) * 100)));
  if CurrencyStrToFloat(lbMarginYTDLY.Caption) <> 0 then
    lbMarginPercGoalYTDLY.Caption := FormatCurr('#,##0"%";-#,##0"%"', ((CurrencyStrToFloat(lbMarginYTD.Caption) / CurrencyStrToFloat(lbMarginYTDLY.Caption) * 100)));


  fDiff := StrToFloatDef(StringReplace(lbMarginDiffLY.Caption,'%','',[]),0);
  if fDiff < 100 then lbMarginDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  //if ContainsText(lbMarginDiffLY.Caption,'-') then lbMarginDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  fDiff := StrToFloatDef(StringReplace(lbMarginDiffYTDLY.Caption,'%','',[]),0);
  if fDiff < 100 then lbMarginDiffYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginDiffYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  //if ContainsText(lbMarginDiffYTDLY.Caption,'-') then lbMarginDiffYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginDiffYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  fDiff := StrToFloatDef(StringReplace(lbMarginPercGoalLY.Caption,'%','',[]),0);
  if fDiff < 100 then lbMarginPercGoalLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginPercGoalLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  //if ContainsText(lbMarginPercGoalLY.Caption,'-') then lbMarginPercGoalLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginPercGoalLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  fDiff := StrToFloatDef(StringReplace(lbMarginPercGoalYTDLY.Caption,'%','',[]),0);
  if fDiff < 100 then lbMarginPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  //if ContainsText(lbMarginPercGoalYTDLY.Caption,'-') then lbMarginPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbMarginPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color;
  {$endregion}

  {$region 'Rework %'}
  var ErrorCost := 0.0;
  var ErrorCostYTD := 0.0;

  qryReworkP.Close;
  qryReworkP.ParamByName('SalesRep').AsString := FSalesRep;
  qryReworkP.ParamByName('ReportDate').AsDateTime := FReportDate;
  qryReworkP.Open();
  if qryReworkP.RecordCount > 0 then
  begin
    ErrorCost := qryReworkP.FieldByName('Amount').AsCurrency;
    ErrorCostYTD := qryReworkP.FieldByName('YTD').AsCurrency;
    lbReworkPGoalMonth.Caption := FormatCurr('#,##0.00"%";-#,##0.00"%"', qryReworkP.FieldByName('ReworkGoal').AsCurrency);
    lbReworkPGoalYTD.Caption := FormatCurr('#,##0.00"%";-#,##0.00"%"', qryReworkP.FieldByName('ReworkGoal').AsCurrency);
  end;

  if CurrencyStrToFloat(lbShippedActual.Caption) <> 0 then
    lbReworkPActual.Caption := FormatCurr('#,##0.00"%";-#,##0.00"%"', (ErrorCost / CurrencyStrToFloat(lbShippedActual.Caption)) * 100);
  if CurrencyStrToFloat(lbShippedYTD.Caption) <> 0 then
    lbReworkPYTD.Caption := FormatCurr('#,##0.00"%";-#,##0.00"%"', (ErrorCostYTD / CurrencyStrToFloat(lbShippedYTD.Caption)) * 100);

  lbReworkPDiff.Caption := FormatCurr('#,##0.00"%";-#,##0.00"%"', CurrencyStrToFloat(lbReworkPActual.Caption) - CurrencyStrToFloat(lbReworkPGoalMonth.Caption));
  lbReworkPDiffYTD.Caption := FormatCurr('#,##0.00"%";-#,##0.00"%"',CurrencyStrToFloat(lbReworkPYTD.Caption) -  CurrencyStrToFloat(lbReworkPGoalYTD.Caption));
  if CurrencyStrToFloat(lbReworkPGoalMonth.Caption) <> 0 then
    lbReworkPPercGoal.Caption := FormatCurr('#,##0.00"%";-#,##0"%"', ((CurrencyStrToFloat(lbReworkPActual.Caption) / CurrencyStrToFloat(lbReworkPGoalMonth.Caption)*100)));
  if CurrencyStrToFloat(lbReworkPGoalYTD.Caption) <> 0 then
    lbReworkPPercGoalYTD.Caption := FormatCurr('#,##0.00"%";-#,##0"%"', ((CurrencyStrToFloat(lbReworkPYTD.Caption) / CurrencyStrToFloat(lbReworkPGoalYTD.Caption)*100)));


  fDiff := StrToFloatDef(StringReplace(lbReworkPDiff.Caption,'%','',[]),0);
  if fDiff < 100 then lbReworkPDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color;
  //if ContainsText(lbReworkPDiff.Caption,'-') then lbReworkPDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color;

  fDiff := StrToFloatDef(StringReplace(lbReworkPDiffYTD.Caption,'%','',[]),0);
  if fDiff < 100 then lbReworkPDiffYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPDiffYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color;
  //if ContainsText(lbReworkPDiffYTD.Caption,'-') then lbReworkPDiffYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPDiffYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color;

  fDiff := StrToFloatDef(StringReplace(lbReworkPPercGoal.Caption,'%','',[]),0);
  if fDiff < 100 then lbReworkPPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color;
  //if ContainsText(lbReworkPPercGoal.Caption,'-') then lbReworkPPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color;

  fDiff := StrToFloatDef(StringReplace(lbReworkPPercGoalYTD.Caption,'%','',[]),0);
  if fDiff < 100 then lbReworkPPercGoalYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPPercGoalYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color;
  //if ContainsText(lbReworkPPercGoalYTD.Caption,'-') then lbReworkPPercGoalYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPPercGoalYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color;
  {$endregion}

  {$region 'Rework % Last Year'}
  var ErrorCostLY := 0.0;
  var ErrorCostYTDLY := 0.0;

  qryReworkPLastYear.Close;
  qryReworkPLastYear.ParamByName('SalesRep').AsString := FSalesRep;
  qryReworkPLastYear.ParamByName('ReportDate').AsDateTime := FReportDate - 365;
  qryReworkPLastYear.Open();
  if qryReworkPLastYear.RecordCount > 0 then
  begin
    ErrorCostLY := qryReworkPLastYear.FieldByName('Amount').AsCurrency;
    ErrorCostYTDLY := qryReworkPLastYear.FieldByName('YTD').AsCurrency;
  end;

  if CurrencyStrToFloat(lbShippedActualLY.Caption) <> 0 then
    lbReworkPActual.Caption := FormatCurr('#,##0.00"%";-#,##0.00"%"', (ErrorCost / CurrencyStrToFloat(lbShippedActualLY.Caption)) * 100);
  if CurrencyStrToFloat(lbShippedActualLY.Caption) <> 0 then
    lbReworkPYTD.Caption := FormatCurr('#,##0.00"%";-#,##0.00"%"', (ErrorCostYTD / CurrencyStrToFloat(lbShippedActualLY.Caption)) * 100);


  lbReworkPDiffLY.Caption := FormatCurr('#,##0.00"%";-#,##0.00"%"', CurrencyStrToFloat(lbReworkPActual.Caption) - CurrencyStrToFloat(lbReworkPActualLY.Caption));
  lbReworkPDiffYTDLY.Caption := FormatCurr('#,##0.00"%";-#,##0.00"%"', CurrencyStrToFloat(lbReworkPYTD.Caption) - CurrencyStrToFloat(lbReworkPYTDLY.Caption));

  if CurrencyStrToFloat(lbReworkPActualLY.Caption) <> 0 then
    lbReworkPPercGoalLY.Caption := FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbReworkPActual.Caption) / CurrencyStrToFloat(lbReworkPActualLY.Caption)) * 100)
  else
    lbReworkPPercGoalLY.Caption := FormatCurr('#,##0"%";-#,##0"%"', 0);

  if CurrencyStrToFloat(lbReworkPYTDLY.Caption) <> 0 then
    lbReworkPPercGoalYTDLY.Caption := FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbReworkPYTD.Caption) / CurrencyStrToFloat(lbReworkPYTDLY.Caption)) * 100)
  else
    lbReworkPPercGoalYTDLY.Caption := FormatCurr('#,##0"%";-#,##0"%"', 0);


  if ContainsText(lbReworkPDiff.Caption,'-') then lbReworkPDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color;
  if ContainsText(lbReworkPDiffYTD.Caption,'-') then lbReworkPDiffYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPDiffYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color;

  if ContainsText(lbReworkPDiffLY.Caption,'-') then lbReworkPDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color;
  if ContainsText(lbReworkPDiffYTDLY.Caption,'-') then lbReworkPDiffYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPDiffYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color;

  if ContainsText(lbReworkPPercGoal.Caption,'-') then lbReworkPPercGoal.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPPercGoal.Style.Font.Color := dmSalesKPI.styBad.Font.Color;
  if ContainsText(lbReworkPPercGoalYTD.Caption,'-') then lbReworkPPercGoalYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPPercGoalYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color;

  if ContainsText(lbReworkPPercGoalLY.Caption,'-') then lbReworkPPercGoalLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPPercGoalLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color;
  if ContainsText(lbReworkPPercGoalYTDLY.Caption,'-') then lbReworkPPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkPPercGoalYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color;

  {$endregion}

  {$region 'Rework'}
  lbReworkCGoalMonth.Caption := FormatCurr('"$"#,##0;-"$"#,##0',CurrencyStrToFloat(lbShippedActual.Caption) * (CurrencyStrToFloat(lbReworkPGoalMonth.Caption)/100));
  lbReworkCGoalYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0',CurrencyStrToFloat(lbShippedYTD.Caption) * (CurrencyStrToFloat(lbReworkPGoalYTD.Caption)/100));

  lbReworkCActual.Caption := FormatCurr('"$"#,##0;-"$"#,##0',ErrorCost);
  lbReworkCYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0',ErrorCostYtd);

  lbReworkCDiff.Caption := FormatCurr('"$"#,##0;-"$"#,##0',CurrencyStrToFloat(lbReworkCActual.Caption) - CurrencyStrToFloat(lbReworkCGoalMonth.Caption));
  if ContainsText(lbReworkCDiff.Caption,'-') then lbReworkCDiff.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkCDiff.Style.Font.Color := dmSalesKPI.styBad.Font.Color;

  lbReworkCDiffYTD.Caption := FormatCurr('"$"#,##0;-"$"#,##0',CurrencyStrToFloat(lbReworkCYTD.Caption) - CurrencyStrToFloat(lbReworkCGoalYTD.Caption));
  if ContainsText(lbReworkCDiffYTD.Caption,'-') then lbReworkCDiffYTD.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkCDiffYTD.Style.Font.Color := dmSalesKPI.styBad.Font.Color;
  {$endregion}

  {$region 'Rework Last Year'}

  lbReworkCActualLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0',ErrorCostLY);
  lbReworkCYTDLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0',ErrorCostYTDLY);

  lbReworkCDiffLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0',CurrencyStrToFloat(lbReworkCActual.Caption) - CurrencyStrToFloat(lbReworkCActualLY.Caption));
  if ContainsText(lbReworkCDiffLY.Caption,'-') then lbReworkCDiffLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkCDiffLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color;

  lbReworkCDiffYTDLY.Caption := FormatCurr('"$"#,##0;-"$"#,##0',CurrencyStrToFloat(lbReworkCYTD.Caption) - CurrencyStrToFloat(lbReworkCYTDLY.Caption));
  if ContainsText(lbReworkCDiffYTDLY.Caption,'-') then lbReworkCDiffYTDLY.Style.Font.Color := dmSalesKPI.styGood.Font.Color else lbReworkCDiffYTDLY.Style.Font.Color := dmSalesKPI.styBad.Font.Color;
  {$endregion}

//  if CurrencyStrToFloat(lbWorkDays.Caption) <> 0 then
//    lbWorkCurrent.Caption := FormatCurr('#,##0"%";-#,##0"%"', (CurrencyStrToFloat(lbCurrentDays.Caption) / CurrencyStrToFloat(lbWorkDays.Caption)) * 100);
//  if ContainsText(lbWorkCurrent.Caption,'-') then lbWorkCurrent.Style.Font.Color := dmSalesKPI.styBad.Font.Color else lbWorkCurrent.Style.Font.Color := dmSalesKPI.styGood.Font.Color;

  // Tab2
  qryTab2.Close;
  qryTab2.ParamByName('SalesRep').AsString := FSalesRep;
  qryTab2.ParamByName('ReportDate').AsDateTime := FReportDate;
  qryTab2.Open();

end;

function TfrmSalesRepCabinetQuarter.QuarterOfDate(ADate: TDateTime): Integer;
begin
  Result := ((MonthOf(ADate) - 1) div 3) + 1;
end;

procedure TfrmSalesRepCabinetQuarter.ReplacePlaceHolders;
begin

  for var I := 0 to componentcount - 1 do
  begin
    if (components[I] is TcxLabel) then
    begin
      if ContainsText(TcxLabel(components[i]).Caption,'<quarter>') then
        TcxLabel(components[i]).Caption := StringReplace(TcxLabel(components[i]).Caption,'<quarter>','Quarter '+IntToStr(QuarterOfDate(FReportDate)),[]);

      if ContainsText(TcxLabel(components[i]).Caption,'<year>') then
        TcxLabel(components[i]).Caption := StringReplace(TcxLabel(components[i]).Caption,'<year>',FormatDateTime('yyyy', FReportDate),[]);
    end;

    if (components[I] is TPanel) then
    begin
      if ContainsText(TPanel(components[i]).Caption,'<quarter>') then
        TcxLabel(components[i]).Caption := StringReplace(TcxLabel(components[i]).Caption,'<quarter>','Quarter '+IntToStr(QuarterOfDate(FReportDate)),[]);

      if ContainsText(TPanel(components[i]).Caption,'<year>') then
        TcxLabel(components[i]).Caption := StringReplace(TcxLabel(components[i]).Caption,'<year>',FormatDateTime('yyyy', FReportDate),[]);
    end;
  end;
end;

end.
