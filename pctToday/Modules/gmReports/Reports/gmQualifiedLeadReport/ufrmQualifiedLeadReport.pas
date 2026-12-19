unit ufrmQualifiedLeadReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, DateUtils, cxDateUtils,
  dxSkinsCore, dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCalendar,
  cxCalc, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, cxContainer, cxLabel,
  ToolWin, cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore, dxPScxCommon,
  cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, cxPC,
  cxVariants, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, PCTRefreshButton, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxBarBuiltInMenu, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, cxCurrencyEdit, Data.Win.ADODB,
  dxPScxExtDBEditorLnks, Vcl.StdCtrls, dxPScxDBEditorLnks, dxPSTextLnk,
  cxImageComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmQualifiedLeadReport = class(TPCTSecureForm)
    cxTabControl1: TcxTabControl;
    grdQualifiedLeads: TcxGrid;
    tvQualifiedLeads: TcxGridDBTableView;
    tvQualifiedLeadsJobNum: TcxGridDBColumn;
    tvQualifiedLeadsPart: TcxGridDBColumn;
    tvQualifiedLeadsSales_Class: TcxGridDBColumn;
    tvQualifiedLeadsBidType: TcxGridDBColumn;
    tvQualifiedLeadsContractor: TcxGridDBColumn;
    tvQualifiedLeadsJob_Name: TcxGridDBColumn;
    tvQualifiedLeadsStreet_Num: TcxGridDBColumn;
    tvQualifiedLeadsStreet_Name: TcxGridDBColumn;
    tvQualifiedLeadsCity: TcxGridDBColumn;
    tvQualifiedLeadsTeam: TcxGridDBColumn;
    tvQualifiedLeadsSales_Initial: TcxGridDBColumn;
    tvQualifiedLeadsSite_Ready_Date: TcxGridDBColumn;
    tvQualifiedLeadsNextFollowupDate: TcxGridDBColumn;
    tvQualifiedLeadsBidLogType: TcxGridDBColumn;
    tvQualifiedLeadsLFBid: TcxGridDBColumn;
    tvQualifiedLeadsBidDate: TcxGridDBColumn;
    tvQualifiedLeadsBidAmount: TcxGridDBColumn;
    tvQualifiedLeadsNumber_of_Units: TcxGridDBColumn;
    tvQualifiedLeadsLead_Provider: TcxGridDBColumn;
    tvQualifiedLeadsLead_Category: TcxGridDBColumn;
    tvQualifiedLeadsLead_Source: TcxGridDBColumn;
    tvQualifiedLeadsLoggedInBy: TcxGridDBColumn;
    tvQualifiedLeadsLoggedIn: TcxGridDBColumn;
    tvQualifiedLeadsJobID: TcxGridDBColumn;
    lvQualifiedLeads: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    tvQualifiedLeadsDepartment: TcxGridDBColumn;
    tvQualifiedLeadsOwner: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton3: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    dsQualifiedLeads: TDataSource;
    tvQualifiedLeadsBidPerLF: TcxGridDBColumn;
    tvQualifiedLeadsContractorOpenClosed: TcxGridDBColumn;
    tvQualifiedLeadsTimeInOpenClosed: TcxGridDBColumn;
    tvQualifiedLeadsContractorStatus: TcxGridDBColumn;
    tvQualifiedLeadsTimeInStatus: TcxGridDBColumn;
    tvQualifiedLeadsContractorStage: TcxGridDBColumn;
    tvQualifiedLeadsTimeInStage: TcxGridDBColumn;
    tvQualifiedLeadsBusinessType: TcxGridDBColumn;
    tvQualifiedLeadsArchitect: TcxGridDBColumn;
    tvQualifiedLeadsDesigner: TcxGridDBColumn;
    tvQualifiedLeadsAppSalesRep: TcxGridDBColumn;
    tvQualifiedLeadsRequestApplianceBid: TcxGridDBColumn;
    tvQualifiedLeadsNoApplianceBidReason: TcxGridDBColumn;
    tvQualifiedLeadsApplianceBidComment: TcxGridDBColumn;
    tvQualifiedLeadsLoggedInDate: TcxGridDBColumn;
    tvQualifiedLeadsApplianceStage: TcxGridDBColumn;
    tvQualifiedLeadsApplianceStageDate: TcxGridDBColumn;
    tvQualifiedLeadsApplianceStageAmount: TcxGridDBColumn;
    tvQualifiedLeadsBidSentDate: TcxGridDBColumn;
    tvQualifiedLeadsBidSentAmount: TcxGridDBColumn;
    tvQualifiedLeadsSoldDate: TcxGridDBColumn;
    tvQualifiedLeadsSoldAmount: TcxGridDBColumn;
    tvQualifiedLeadsFinalizedDate: TcxGridDBColumn;
    tvQualifiedLeadsFinalizedAmount: TcxGridDBColumn;
    tvQualifiedLeadsLostBidDate: TcxGridDBColumn;
    tvQualifiedLeadsLostSaleDate: TcxGridDBColumn;
    tvQualifiedLeadsLeadLoginBy: TcxGridDBColumn;
    tvQualifiedLeadsLeadLoginDate: TcxGridDBColumn;
    tvQualifiedLeadsLeadCompleteBy: TcxGridDBColumn;
    tvQualifiedLeadsLeadCompleteDate: TcxGridDBColumn;
    tvQualifiedLeadsLeadType: TcxGridDBColumn;
    qryQualifiedLeads: TFDQuery;
    tvQualifiedLeadsRequestCounterTopBid: TcxGridDBColumn;
    tvQualifiedLeadsCounterTopBidComment: TcxGridDBColumn;
    tvQualifiedLeadsSSSalesRep: TcxGridDBColumn;
    tvQualifiedLeadsNoCounterTopBidReason: TcxGridDBColumn;
    tvQualifiedLeadsSSLoggedInDate: TcxGridDBColumn;
    tvQualifiedLeadsCounterTopStage: TcxGridDBColumn;
    tvQualifiedLeadsCounterTopStageDate: TcxGridDBColumn;
    tvQualifiedLeadsCounterTopStageAmount: TcxGridDBColumn;
    tvQualifiedLeadsSSBidSentDate: TcxGridDBColumn;
    tvQualifiedLeadsSSBidSentAmount: TcxGridDBColumn;
    tvQualifiedLeadsSSSoldDate: TcxGridDBColumn;
    tvQualifiedLeadsSSSoldAmount: TcxGridDBColumn;
    tvQualifiedLeadsSSFinalizedDate: TcxGridDBColumn;
    tvQualifiedLeadsSSFinalizedAmount: TcxGridDBColumn;
    tvQualifiedLeadsSSLostBidDate: TcxGridDBColumn;
    tvQualifiedLeadsSSLostSaleDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure tvNewJobsLoggedInGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvNewJobsLoggedInByGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);

    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure tvNewJobsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvNewJobsCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvNewJobsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvNewJobsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure tvQualifiedLeadsDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvQualifiedLeadsTimeInOpenClosedGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvQualifiedLeadsDblClick(Sender: TObject);
  private
    { Private declarations }
    YearBeginning,
    YearEnding: TDateTime;
  public
    { Public declarations }
  end;

var
  frmQualifiedLeadReport: TfrmQualifiedLeadReport;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;
  cRangeByMarket  = 5;

implementation

uses udmQualifiedLeadReport, uGridOperations, ufrmDateRange, cxGridExportLink,
     ufrmAbout, ufrmProductLines, ugasBinder;

{$R *.dfm}


procedure TfrmQualifiedLeadReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0f';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
end;

procedure TfrmQualifiedLeadReport.FormShow(Sender: TObject);
begin
  inherited;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(Self);
  SaveGridToRegistry(tvQualifiedLeads);
end;

procedure TfrmQualifiedLeadReport.tvQualifiedLeadsDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  procedure CalcFooterSummary;
  var
    V1, V2, AResult: Variant;
    colBidAmount, colBidLF, colBidPerLF: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvQualifiedLeads.GridView = tvQualifiedLeads then
    begin
      colBidAmount    := tvQualifiedLeadsbidamount;
      colBidLF        := tvQualifiedLeadsLFbid;
      colBidPerLF     := tvQualifiedLeadsBidPerLF;
    end;

    ASummary := lvQualifiedLeads.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidAmount)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidLF)];
    if ((V1 > 0) AND (V2 > 0)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvQualifiedLeads.GridView = tvQualifiedLeads then
        Result := tvQualifiedLeads.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colBidAmount, colBidLF, colBidPerLF: TcxGridColumn;
    begin
    // year to date view
      if lvQualifiedLeads.GridView = tvQualifiedLeads then
      begin
        colBidAmount    := tvQualifiedLeadsbidamount;
        colBidLF        := tvQualifiedLeadsLFbid;
        colBidPerLF     := tvQualifiedLeadsBidPerLF;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidAmount)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidLF)];
      AResult := 0;
      if ((V1 > 0) AND (V2 > 0)) then
      begin
        if (V2 > 0) then AResult := (Round((V1 / V2) * 100))/100;
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidPerLF)] := AResult;
      end;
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

procedure TfrmQualifiedLeadReport.tvQualifiedLeadsDblClick(Sender: TObject);
var
  iRecordID: integer;
  frmProductLines: TfrmProductLines;
  sJobID: String;
begin
  inherited;
  if tvQualifiedLeads.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvQualifiedLeads.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvQualifiedLeads.DataController.GetValue(iRecordID, tvQualifiedLeadsJobID.Index);
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := StrToIntDef(sJobID,0);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;
end;

procedure TfrmQualifiedLeadReport.tvQualifiedLeadsTimeInOpenClosedGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if Length(AText) > 0 then AText := AText + ' Yrs';
end;

procedure TfrmQualifiedLeadReport.tvNewJobsCustomDrawColumnHeader(
  Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmQualifiedLeadReport.tvNewJobsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word; 
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvQualifiedLeads.GridView).ItemCount - 1 do begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvQualifiedLeads.GridView).Items[I].Caption, AViewInfo.Text) = 1) and 
       (TcxGridDBTableView(lvQualifiedLeads.GridView).Items[I].Tag = cRangeByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then 
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag=2
    else if (Pos(TcxGridDBTableView(lvQualifiedLeads.GridView).Items[I].Caption, AViewInfo.Text) = 1) and 
      (TcxGridDBTableView(lvQualifiedLeads.GridView).Items[I].Tag = cRangeByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(lvQualifiedLeads.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvQualifiedLeads.GridView).Items[I].Tag = cRangeByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end 
    // by year Tag=4
    else if (Pos(TcxGridDBTableView(lvQualifiedLeads.GridView).Items[I].Caption, AViewInfo.Text) = 1) and 
      (TcxGridDBTableView(lvQualifiedLeads.GridView).Items[I].Tag = cRangeByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end     
  end;    // for
end;

procedure TfrmQualifiedLeadReport.tvNewJobsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvQualifiedLeads.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvQualifiedLeads.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvQualifiedLeads.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);      
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else if (TcxGridDBTableView(lvQualifiedLeads.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvQualifiedLeads.GridView).Items[AItemIndex].Tag = cRangeByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvQualifiedLeads.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else if (TcxGridDBTableView(lvQualifiedLeads.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvQualifiedLeads.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvQualifiedLeads.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else if (TcxGridDBTableView(lvQualifiedLeads.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvQualifiedLeads.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvQualifiedLeads.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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


procedure TfrmQualifiedLeadReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdQualifiedLeads, False, True, True, 'xls');
  end;
end;

procedure TfrmQualifiedLeadReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;
    tvQualifiedLeadsLeadCompleteDate.GroupIndex := 0;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) and (cxTabControl1.TabIndex <= 6) then
    begin
      // current week
      if cxTabControl1.TabIndex = 0 then
        tvQualifiedLeadsLeadCompleteDate.Tag := 0;
        tvQualifiedLeadsLeadCompleteDate.GroupIndex := 0;
      // last week
      if cxTabControl1.TabIndex = 1 then
        tvQualifiedLeadsLeadCompleteDate.Tag := 0;
        tvQualifiedLeadsLeadCompleteDate.GroupIndex := 0;
      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        tvQualifiedLeadsLeadCompleteDate.Tag := cRangeByWeek;
        tvQualifiedLeadsLeadCompleteDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        tvQualifiedLeadsLeadCompleteDate.Tag := cRangeByMonth;
        tvQualifiedLeadsLeadCompleteDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        tvQualifiedLeadsLeadCompleteDate.Tag := cRangeByQuarter;
        tvQualifiedLeadsLeadCompleteDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        tvQualifiedLeadsLeadCompleteDate.Tag := cRangeByYear;
        tvQualifiedLeadsLeadCompleteDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;

      lvQualifiedLeads.GridView:= tvQualifiedLeads;
      qryQualifiedLeads.Close;

      // current week
      if (cxtabControl1.TabIndex = 0) then
      begin
        tvQualifiedLeadsLeadCompleteDate.DateTimeGrouping := dtgbyDate;
        WeekBeginning := DateOf(Now);
        WeekEnding    := (DateOf(Now));
        j := 0;
        i := 0;
        while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
        WeekEnding := WeekEnding + i;
        while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
        WeekBeginning := WeekBeginning - j;

        qryQualifiedLeads.ParamByName('StartDate').Value := WeekBeginning;
        qryQualifiedLeads.ParamByName('EndDate').Value := WeekEnding;
        qryQualifiedLeads.Open;

        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //  last week
      else
      if  (cxtabControl1.TabIndex = 1) then
      begin
        tvQualifiedLeadsLeadCompleteDate.DateTimeGrouping := dtgbyDate;
        WeekBeginning := DateOf(Now - 7);
        WeekEnding    := DateOf(Now - 7);
        j := 0;
        i := 0;
        while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
        WeekEnding := WeekEnding + i;
        while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
        WeekBeginning := WeekBeginning - j;
        qryQualifiedLeads.ParamByName('StartDate').Value := WeekBeginning;
        qryQualifiedLeads.ParamByName('EndDate').Value := WeekEnding;
        qryQualifiedLeads.Open;

        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //other views
      else
      begin
        tvQualifiedLeadsLeadCompleteDate.DateTimeGrouping := dtgbyDateAndTime;
        qryQualifiedLeads.ParamByName('StartDate').Value := YearBeginning;
        qryQualifiedLeads.ParamByName('EndDate').Value := YearEnding;
        qryQualifiedLeads.Open;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;
    end;
  finally
  	// free resources
    Screen.Cursor:= crDefault;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;

procedure TfrmQualifiedLeadReport.tvNewJobsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmQualifiedLeadReport.tvNewJobsLoggedInByGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText = '') AND (TcxGridDBTableView(lvQualifiedLeads.GridView).DataController.dataset.FieldValues['Finalized_Sales'] <> NULL) then
    AText := 'MPCS';
end;

procedure TfrmQualifiedLeadReport.tvNewJobsLoggedInGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (Length(AText) < 18) then
    AText := TcxGridDBTableView(lvQualifiedLeads.GridView).DataController.dataset.FieldValues['Finalized_Sales'];
end;

procedure TfrmQualifiedLeadReport.btnDateRangeClick(Sender: TObject);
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
      PCTRefreshButton1.Click;
      Self.YearBeginning := YearBeginning;
      Self.YearEnding    := YearEnding;
      Self.cxTabControl1Change(Self);
    end;
  finally
  	// free resources
    
    FreeAndNil(frmDateRange);
  end;  // try/finally
end;

function TfrmQualifiedLeadReport.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmQualifiedLeadReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

function TfrmQualifiedLeadReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end; 

function TfrmQualifiedLeadReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
