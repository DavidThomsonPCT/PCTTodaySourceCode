unit ufrmNewJobLeadsReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxSkinscxPCPainter, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxCalendar, cxTextEdit, cxDBLookupComboBox, cxCurrencyEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxPC, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxContainer, cxLabel,
  ToolWin, DateUtils, cxDateUtils, cxVariants, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, cxGridExportLink,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxBarBuiltInMenu, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxPScxDBEditorLnks, dxPSTextLnk,
  Data.Win.ADODB;

type
  TfrmNewJobLeadsReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnResetFilters: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton2: TToolButton;
    btnDateRange: TToolButton;
    ToolButton5: TToolButton;
    lblDateRange: TcxLabel;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    grdReport: TcxGrid;
    tvReport: TcxGridDBTableView;
    tvReportLogin_Date: TcxGridDBColumn;
    tvReportLead_Number: TcxGridDBColumn;
    tvReportCustomer_Name: TcxGridDBColumn;
    tvReportContractor: TcxGridDBColumn;
    tvReportNext_Follow_Up: TcxGridDBColumn;
    tvReportNextFollowupDate: TcxGridDBColumn;
    tvReportAssigned_Sales_Person: TcxGridDBColumn;
    tvReportLogged_In_By: TcxGridDBColumn;
    tvReportCity: TcxGridDBColumn;
    tvReportLast_Changed_On: TcxGridDBColumn;
    tvReportLast_Changed_By: TcxGridDBColumn;
    tvReportComments: TcxGridDBColumn;
    tvReportProject_Type: TcxGridDBColumn;
    tvReportLead_Provider: TcxGridDBColumn;
    tvReportLead_Type: TcxGridDBColumn;
    tvReportLead_Category: TcxGridDBColumn;
    tvReportLead_Source: TcxGridDBColumn;
    tvReportJob_Number_Assigned: TcxGridDBColumn;
    tvReportJob_Number_Assigned_Date: TcxGridDBColumn;
    tvReportLead_Closed_Date: TcxGridDBColumn;
    tvReportLead_Closed_Reason: TcxGridDBColumn;
    tvReportLead_Closed_By: TcxGridDBColumn;
    tvReportJob_Name: TcxGridDBColumn;
    tvReportJob_Address: TcxGridDBColumn;
    tvReportJobID: TcxGridDBColumn;
    tvReportbidsubmitted: TcxGridDBColumn;
    tvReportbidamount: TcxGridDBColumn;
    tvReportbidresultdate: TcxGridDBColumn;
    tvReportbidresult: TcxGridDBColumn;
    tvReportApproved_Sales: TcxGridDBColumn;
    tvReportSales_Amount: TcxGridDBColumn;
    tvReportFinalized_Sales: TcxGridDBColumn;
    tvReportFinalized_Sales_Amount: TcxGridDBColumn;
    lvReport: TcxGridLevel;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnExport: TToolButton;
    SaveDialog1: TSaveDialog;
    tvReportDepartment: TcxGridDBColumn;
    tvReportJobStage: TcxGridDBColumn;
    tvReportCustomerType: TcxGridDBColumn;
    tvReportSize: TcxGridDBColumn;
    tvReportScopeofWork: TcxGridDBColumn;
    tvReportPart: TcxGridDBColumn;
    tvReportTotalFinal: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryNewJobLeads: TADODataSet;
    dsNewJobLeads: TDataSource;
  
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure tvReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvReportCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    procedure btnRefreshClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
    sLeadNumber, sJobID : String;
  end;

var
  frmNewJobLeadsReport: TfrmNewJobLeadsReport;

const
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 3;
  cGroupByYear    = 4;
  cGroupByMarket  = 5;

implementation

uses udmNewJobLeadsReport, uGridOperations, ufrmDateRange;

{$R *.dfm}


procedure TfrmNewJobLeadsReport.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  Action := caFree;
end;

procedure TfrmNewJobLeadsReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0l';
  inherited;
  WindowState := wsMaximized;
end;

procedure TfrmNewJobLeadsReport.FormShow(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  dmNewJobLeadsReport.qryLeadCloseReasons.Open;
  cxTabControl1Change(self);
  SaveGridToRegistry(tvReport);
end;


procedure TfrmNewJobLeadsReport.cxTabControl1Change(Sender: TObject);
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
    tvReportProject_Type.GroupIndex := -1;
    
    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then begin
      // current week
      if cxTabControl1.TabIndex = 0 then
        tvReportLogin_date.Tag := 0;
        tvReportLogin_Date.GroupIndex := 0;
        tvReportLogin_Date.DateTimeGrouping := dtgByDate;
      // last week
      if cxTabControl1.TabIndex = 1 then
        tvReportLogin_date.Tag := 0;
        tvReportLogin_Date.GroupIndex := 0;
        tvReportLogin_Date.DateTimeGrouping := dtgByDate;
      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        tvReportLogin_Date.Tag := cGroupByWeek;
        tvReportLogin_Date.GroupIndex := 0;
        btnDateRange.Enabled := True;
        tvReportLogin_Date.DateTimeGrouping := dtgByDateandTime;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        tvReportLogin_Date.Tag := cGroupByMonth;
        tvReportLogin_Date.GroupIndex := 0;
        btnDateRange.Enabled := True;
        tvReportLogin_Date.DateTimeGrouping := dtgByDateandTime;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        tvReportLogin_Date.Tag := cGroupByQuarter;
        tvReportLogin_Date.GroupIndex := 0;
        btnDateRange.Enabled := True;
        tvReportLogin_Date.DateTimeGrouping := dtgByDateandTime;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        tvReportLogin_Date.Tag := cGroupByYear;
        tvReportLogin_Date.GroupIndex := 0;
        btnDateRange.Enabled := True;
        tvReportLogin_Date.DateTimeGrouping := dtgByDateandTime;
      end
      // group by markets
      else
      if cxTabControl1.TabIndex = 6 then
      begin
        tvReportLogin_Date.GroupIndex := -1;
        tvReportProject_Type.GroupIndex := 0;
        tvReportLogin_Date.Tag := cGroupByMarket;
        btnDateRange.Enabled := True;
      end;
      lvReport.GridView:= tvReport;

      qryNewJobLeads.Close;

      // current week
      if (cxtabControl1.TabIndex = 0) then
      begin
        WeekBeginning := DateOf(Now);
        WeekEnding    := (DateOf(Now));
        j := 0;
        i := 0;
        while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
        WeekEnding := WeekEnding + i;
        while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
        WeekBeginning := WeekBeginning - j;

        qryNewJobLeads.Parameters.ParamByName('StartDate').Value := WeekBeginning;
        qryNewJobLeads.Parameters.ParamByName('EndDate').Value := WeekEnding;

        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //  last week
      else
      if  (cxtabControl1.TabIndex = 1) then
      begin
        WeekBeginning := DateOf(Now - 7);
        WeekEnding    := DateOf(Now - 7);
        j := 0;
        i := 0;
        while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
        WeekEnding := WeekEnding + i;
        while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
        WeekBeginning := WeekBeginning - j;

        qryNewJobLeads.Parameters.ParamByName('StartDate').Value := WeekBeginning;
        qryNewJobLeads.Parameters.ParamByName('EndDate').Value := WeekEnding;

        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //other views
      else
      begin
        qryNewJobLeads.Parameters.ParamByName('StartDate').Value := YearBeginning;
        qryNewJobLeads.Parameters.ParamByName('EndDate').Value := YearEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;
      qryNewJobLeads.Open;
      PCTCollapseAll1.Click;
    end;
  finally
  	// free resources
    Screen.Cursor:= crDefault;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;

procedure TfrmNewJobLeadsReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmNewJobLeadsReport.tvReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvReport.GridView).ItemCount - 1 do begin   // Iterate
    // by week 
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption,AViewInfo.Text) = 1) and 
       (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end                                                                             
    // by month 
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption,AViewInfo.Text) = 1) and 
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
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
        AViewInfo.Text := 'Year: (BLANK) ';
    end     
    
  end;    // for
end;

procedure TfrmNewJobLeadsReport.tvReportDataControllerCompare(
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
     Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(V2, True));
  end 
  
  //group by year
  else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByYear{5}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

function TfrmNewJobLeadsReport.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

function TfrmNewJobLeadsReport.GetDateQuarterValue(ADate: TDateTime): String;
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



function TfrmNewJobLeadsReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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



function TfrmNewJobLeadsReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end; 

function TfrmNewJobLeadsReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmNewJobLeadsReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmNewJobLeadsReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;


procedure TfrmNewJobLeadsReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  LoadGridFromRegistry(TcxCustomGridTableView(lvReport.GridView));
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  btnRefresh.Click;
  if cxTabControl1.TabIndex = 6 then  tvReportProject_Type.GroupIndex := 0;
end;

procedure TfrmNewJobLeadsReport.btnDateRangeClick(Sender: TObject);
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


end.
