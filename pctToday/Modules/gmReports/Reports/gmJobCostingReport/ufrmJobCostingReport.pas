unit ufrmJobCostingReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxPC, ToolWin, cxTextEdit, cxCalendar, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  cxDBLookupComboBox, cxCurrencyEdit, cxContainer, cxLabel, DateUtils,
  cxDateUtils, cxVariants, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxBarBuiltInMenu,
  dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmJobCostingReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    cxTabControl1: TcxTabControl;
    ToolButton1: TToolButton;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnDateRange: TToolButton;
    gvJobCostingReport: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvJobCostingReportctJobID: TcxGridDBColumn;
    gvJobCostingReportJobNum: TcxGridDBColumn;
    gvJobCostingReportPart: TcxGridDBColumn;
    gvJobCostingReportSales_Class: TcxGridDBColumn;
    gvJobCostingReportContractor: TcxGridDBColumn;
    gvJobCostingReportJob_Name: TcxGridDBColumn;
    gvJobCostingReportBuyer: TcxGridDBColumn;
    gvJobCostingReportOwner: TcxGridDBColumn;
    gvJobCostingReportJob_Location: TcxGridDBColumn;
    gvJobCostingReportFinalized_Sales: TcxGridDBColumn;
    gvJobCostingReportFinalized_Sales_Amount: TcxGridDBColumn;
    gvJobCostingReportOptionsCost: TcxGridDBColumn;
    gvJobCostingReportFinishCost: TcxGridDBColumn;
    gvJobCostingReportDeliveryCost: TcxGridDBColumn;
    gvJobCostingReportInstallCost: TcxGridDBColumn;
    gvJobCostingReportTouchUpCost: TcxGridDBColumn;
    gvJobCostingReportTotalCost: TcxGridDBColumn;
    gvJobCostingReportJobMargin: TcxGridDBColumn;
    lblDateRange: TcxLabel;
    gvJobCostingReportCabinetCost: TcxGridDBColumn;
    gvJobCostingReportComputerCost: TcxGridDBColumn;
    gvJobCostingReportSales_Initial: TcxGridDBColumn;
    gvJobCostingReportFactor: TcxGridDBColumn;
    gvJobCostingReportGrossProfit: TcxGridDBColumn;
    btnResetGrid: TToolButton;
    btnRefresh: TToolButton;
    gvJobCostingReportCostingBy: TcxGridDBColumn;
    gvJobCostingReportCostingDate: TcxGridDBColumn;
    gvJobCostingReportLF_Size_Final: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvJobCostingReportCabinetsCost: TcxGridDBColumn;
    gvJobCostingReportActualGrossProfit: TcxGridDBColumn;
    gvJobCostingReportReferralCost: TcxGridDBColumn;
    gvJobCostingReportFinalized_Sales_Amount_Gross: TcxGridDBColumn;
    gvJobCostingReportMfgCostAmount: TcxGridDBColumn;
    gvJobCostingReportMfgCostPercent: TcxGridDBColumn;
    gvJobCostingReportMfg_Cost_Amount_Total: TcxGridDBColumn;
    gvJobCostingReportAdjustedLF: TcxGridDBColumn;
    gvJobCostingReportMfg_Start: TcxGridDBColumn;
    gvJobCostingReportConstruction_Type: TcxGridDBColumn;
    gvJobCostingReportInstall_per_LF: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvJobCostingReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvJobCostingReportCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnResetGridClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure gvJobCostingReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure FormShow(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure gvJobCostingReportMfgCostPercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvJobCostingReportDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
  private
    { Private declarations }
    YearBeginning,
    YearEnding: TDateTime;
  public
    { Public declarations }
  end;

var
  frmJobCostingReport: TfrmJobCostingReport;

const
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 3;
  cGroupByYear    = 4;
  cGroupByMarket  = 5;

implementation
uses udmJobCostingReport, ufrmDateRange, uGridOperations, pctUserClass, ufrmAbout;

{$R *.dfm}

procedure TfrmJobCostingReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  if frmDateRange = nil then
    Application.CreateForm(TfrmDateRange, frmDateRange);

  with frmDateRange do begin
    top:= btnDateRange.Top + 20; //header height
    left:= btnDateRange.Left + btnDateRange.Width;
    if ShowModal = mrOK then begin
      YearBeginning := dtStartDate;
      YearEnding    := dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      Application.ProcessMessages;
      btnRefresh.Click;
    end;
  end;    // with
    
end;

procedure TfrmJobCostingReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(Self);

end;

procedure TfrmJobCostingReport.btnResetGridClick(Sender: TObject);
begin
  inherited;
  LoadGridFromRegistry(TcxCustomGridTableView(cxGrid1Level1.GridView));
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  btnRefresh.Click;
end;

procedure TfrmJobCostingReport.cxTabControl1Change(Sender: TObject);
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
    gvJobCostingReportFinalized_Sales.GroupIndex   := -1;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then begin
      // current week
      if cxTabControl1.TabIndex = 0 then begin
        gvJobCostingReportFinalized_Sales.Tag := 0;
        gvJobCostingReportFinalized_Sales.GroupIndex := 0;
      end;
      // last week
      if cxTabControl1.TabIndex = 1 then begin
        gvJobCostingReportFinalized_Sales.Tag := 0;
        gvJobCostingReportFinalized_Sales.GroupIndex := 0;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        gvJobCostingReportFinalized_Sales.Tag := cGroupByWeek;
        gvJobCostingReportFinalized_Sales.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by month
      else if cxTabControl1.TabIndex = 3 then begin
        gvJobCostingReportFinalized_Sales.Tag := cGroupByMonth;
        gvJobCostingReportFinalized_Sales.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then begin
        gvJobCostingReportFinalized_Sales.Tag := cGroupByQuarter;
        gvJobCostingReportFinalized_Sales.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by year
      else if cxTabControl1.TabIndex = 5 then begin
        gvJobCostingReportFinalized_Sales.Tag := cGroupByYear;
        gvJobCostingReportFinalized_Sales.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by markets
      else if cxTabControl1.TabIndex = 6 then begin
//        gvNewJobLeadsProject_Type.GroupIndex := 0;
        gvJobCostingReportFinalized_Sales.Tag := cGroupByMarket;
        btnDateRange.Enabled := True;
      end;

//      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxGrid1Level1.GridView:= gvJobCostingReport;

      with dmJobCostingReport.qryJobCostingReport do begin
        Close;
        SQL.Clear;
        sSql := 'SELECT ctJobID, JobNum, Part, Sales_Class, Contractor, Job_Name, Buyer, ';
        sSql := sSql + 'Owner, Job_Location, Finalized_Sales, Finalized_Sales_Amount, Finalized_Sales_Amount_Gross, Sales_Initial, ';
        sSql := sSql + 'OptionsCost, LF_Size_Final, TotalCost, ActualGrossProfit, MfgCostPercent, MfgCostAmount, Mfg_Cost_Amount_Total, ';
        sSql := sSql + 'FinishCost, DeliveryCost, InstallCost, TouchUpCost, ReferralCost, JobMargin, GrossProfit, ';
        sSql := sSql + 'CostingDate, CostingBy, ComputerCost, Factor, CabinetCost, CabinetsCost, AdjustedLF, Mfg_Start, Construction_Type, Install_per_LF  ';
        sSql := sSql + 'FROM DataEntryView ';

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
          sSql := sSql + 'WHERE (Finalized_Sales > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Finalized_Sales <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          gvJobCostingReport.DateTimeHandling.Grouping := dtgByDate;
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
          sSql := sSql + 'WHERE (Finalized_Sales > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Finalized_Sales <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          gvJobCostingReport.DateTimeHandling.Grouping := dtgByDate;
        end
        //other views
        else begin
          sSql := sSql + 'WHERE (Finalized_Sales >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Finalized_Sales <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
          gvJobCostingReport.DateTimeHandling.Grouping := dtgByDateAndTime;

        end;
        sSql := sSql + 'ORDER BY Finalized_Sales';
        Sql.Add(sSql);
        Open;
      end;    // with
      PCTExpandAll1.Click;
//      SaveGridToRegistry(gvJobCostingReport);
    end;
  finally
  	// free resources
    Screen.Cursor:= crArrow;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;


procedure TfrmJobCostingReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.1i';
  inherited;
  WindowState := wsMaximized; 
end;

procedure TfrmJobCostingReport.FormShow(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(Now)));
//  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(Self);
  SaveGridToRegistry(gvJobCostingReport);
end;

procedure TfrmJobCostingReport.gvJobCostingReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmJobCostingReport.gvJobCostingReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(cxGrid1Level1.GridView).ItemCount - 1 do begin   // Iterate
    // by week 
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end                                                                             
    // by month 
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end     
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and 
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end     

  end;    // for
end;

procedure TfrmJobCostingReport.gvJobCostingReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

    //group by week
  if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end 
  
  //group by month
  else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  
  // group records by quarter
  else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
     Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(V2, True));
  end 
  
  //group by year
  else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByYear{5}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := Varcompare(AYear,AYear2);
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


procedure TfrmJobCostingReport.gvJobCostingReportDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  // calc footer summaries
  procedure CalcFooterSummary;
  var V1, V2, V3, V4, V5, V6, V7, AResult, BResult: Variant;
    ColGrossFS, ColResCabCost, ColFinalized, ColTotalCost, ColJobMargin, ColSalesMargin : TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    ColGrossFS    := gvJobCostingReportFinalized_Sales_Amount_Gross;
    ColTotalCost  := gvJobCostingReportTotalCost;
    ColJobMargin  := gvJobCostingReportJobMargin;
    ColResCabCost := gvJobCostingReportCabinetsCost;
    ColSalesMargin:= gvJobCostingReportFactor;

    ASummary := cxGrid1Level1.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColResCabCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTotalCost)];
    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColSalesMargin)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColJobMargin)];
    V5  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColGrossFS)];

    //Sales Margin aka Cabinet Markup
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSalesMargin)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSalesMargin)] := strToFloat('0.0');

    //Job Margin aka Job Markup
    if (NOT VarIsNull(V5)) AND (NOT VarIsNull(V2)) then begin
      BResult := 0;
      if (V2 > 0) then
        BResult :=   Round((V5 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColJobMargin)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColJobMargin)] := strToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if cxGrid1Level1.GridView = gvJobCostingReport then
        Result := gvJobCostingReport.DataController.Groups
        end;

    // calc an individual group 
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, V4, V5, V6, AResult, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColGrossFS, ColResCabCost, ColFinalized, ColTotalCost, ColJobMargin, ColSalesMargin : TcxGridColumn;
    begin
      // year to date view
      if cxGrid1Level1.GridView = gvJobCostingReport then begin
        ColGrossFS    := gvJobCostingReportFinalized_Sales_Amount_Gross;
        ColTotalCost  := gvJobCostingReportTotalCost;
        ColJobMargin  := gvJobCostingReportJobMargin;
        ColResCabCost := gvJobCostingReportCabinetsCost;
        ColSalesMargin:= gvJobCostingReportFactor;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Sales Margin
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(ColResCabCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(ColTotalCost)];
      AResult := 0;
      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(ColSalesMargin)] := AResult;

      //Job Margin
      V3 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(ColGrossFS)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(ColTotalCost)];
      BResult := 0;
      if (V4 > 0) then
        BResult := (Round((V3 / V4) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(ColJobMargin)] := BResult;

    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

// perform the summary calculations.  
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmJobCostingReport.gvJobCostingReportMfgCostPercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 1);
    AText := AText + '%';
  end;
end;

procedure TfrmJobCostingReport.mitmAboutClick(Sender: TObject);
begin
  inherited;
  with frmAbout do begin

    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('');
    ShowModal;
  end;    // with
end;

function TfrmJobCostingReport.GetDateQuarterValue(ADate: TDateTime): String;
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



function TfrmJobCostingReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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



function TfrmJobCostingReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end; 



function TfrmJobCostingReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;


end.

