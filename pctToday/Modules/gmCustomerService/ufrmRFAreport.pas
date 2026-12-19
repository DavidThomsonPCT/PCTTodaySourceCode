unit ufrmRFAreport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxContainer, cxLabel, ComCtrls, ToolWin, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, ExtCtrls, Menus, JvMenus, JvComponentBase, JvSystemPopup, cxDateUtils,
  JvExControls, JvGradient, cxTextEdit, cxCalendar, cxVariants, DateUtils, cxPC,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, dxPSCore, dxPSContainerLnk, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxRichEdit, cxHyperLinkEdit, cxMemo,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxBarBuiltInMenu,
  dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts,
  dxUIAClasses;

type
  TfrmRFAReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnDateRange: TToolButton;
    ToolButton3: TToolButton;
    lblDateRange: TcxLabel;
    cxTabControl1: TcxTabControl;
    dxComponentPrinter1: TdxComponentPrinter;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxGrid: TcxGrid;
    gvRFAreport: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    gvRFAreportwonum: TcxGridDBColumn;
    gvRFAreportjobnum: TcxGridDBColumn;
    gvRFAreportpart: TcxGridDBColumn;
    gvRFAreportwologgedin: TcxGridDBColumn;
    gvRFAreportwoCreatedBy: TcxGridDBColumn;
    gvRFAreportwoRegion: TcxGridDBColumn;
    gvRFAreportwoclass: TcxGridDBColumn;
    gvRFAreportWho_Requested: TcxGridDBColumn;
    gvRFAreportWho_Requested_Phone: TcxGridDBColumn;
    gvRFAreportRequest_Turned_In: TcxGridDBColumn;
    gvRFAreportCause_Job_Delay: TcxGridDBColumn;
    gvRFAreportCust_Request_Billable: TcxGridDBColumn;
    gvRFAreportRequest_Cause: TcxGridDBColumn;
    gvRFAreportCust_Request_Logistics: TcxGridDBColumn;
    gvRFAreportwoFinalizedDate: TcxGridDBColumn;
    gvRFAreportwoFinalizedAmount: TcxGridDBColumn;
    gvRFAreportwoPaymentReceived: TcxGridDBColumn;
    gvRFAreportwoCancel: TcxGridDBColumn;
    gvRFAreportStage_1_Complete_DT: TcxGridDBColumn;
    gvRFAreportStage_2_Complete_DT: TcxGridDBColumn;
    gvRFAreportwoReceived: TcxGridDBColumn;
    gvRFAreportwoapptdate: TcxGridDBColumn;
    gvRFAreportwoappt_completedate: TcxGridDBColumn;
    gvRFAreportType: TcxGridDBColumn;
    gvRFAreportComments: TcxGridDBColumn;
    gvRFAreportRoom_Num: TcxGridDBColumn;
    gvRFAreportCab_Num: TcxGridDBColumn;
    gvRFAreportID: TcxGridDBColumn;
    gvRFAreportwoLinktoRFA: TcxGridDBColumn;
    gvRFAreportwoLinktoPDF: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure DataControllerCompare(ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure gvYearToDateCustomDrawGroupCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
              AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure gvCurrentWeekCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnDateRangeClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure gvRFAreportDblClick(Sender: TObject);
    procedure gvRFAreportwoLinktoRFAGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvRFAreportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
  end;

var
  frmRFAReport: TfrmRFAReport;
const
  // grouping constants
  cGroupByWeek    = 2;   
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation
uses udmWorkOrder, ufrmDateRange, uGridOperations, ufrmWorkorder, ufrmScoreForm;

{$R *.dfm}

procedure TfrmRFAReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.3c';
  inherited;
end;

procedure TfrmRFAReport.FormShow(Sender: TObject);
var
  sToday, sSql1 : String;
begin
  inherited;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

procedure TfrmRFAReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
    Screen.Cursor := crSQLWait;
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
    Screen.Cursor := crArrow;
end;

procedure TfrmRFAReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSql: String;
begin
  inherited;
  try
    btnDateRange.Enabled:= False;
    gvRFAreportwologgedin.GroupIndex := 0;
    screen.Cursor:= crSQLWait;
    with dmWorkorder.qryRFAreport do begin
        Close;
        SQL.Clear;
        sSQL := 'SELECT * FROM Workorder_Requests_View ';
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
          sSql := sSql + 'WHERE (wologgedin > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (wologgedin <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          SaveGridToRegistry(gvRFAReport);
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
          sSql := sSql + 'WHERE (wologgedin > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (wologgedin <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          SaveGridToRegistry(gvRFAReport);
          PCTExpandAll1.Click;
        end
        //other views
        else begin
          btnDateRange.Enabled:= True;
          sSql := sSql + 'WHERE (wologgedin > ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (wologgedin <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          SaveGridToRegistry(gvRFAReport);
          PCTCollapseAll1.Click;
        end;    // with
        sSql := sSql + 'ORDER BY wologgedin';
        Sql.Add(sSql);
        Open;
      end;

      // group by week
      if cxTabControl1.TabIndex = 0 then begin
        gvRFAreportwologgedin.Tag := 0;
        gvRFAreportwologgedin.DateTimeGrouping := dtgbyDate;
      end;
      // group by week
      if cxTabControl1.TabIndex = 1 then begin
        gvRFAreportwologgedin.Tag := 0;
        gvRFAreportwologgedin.DateTimeGrouping := dtgbyDate;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        btnDateRange.Enabled:= True;
        gvRFAreportwologgedin.Tag := cGroupByWeek;
        gvRFAreportwologgedin.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by month
      if cxTabControl1.TabIndex = 3 then begin
        btnDateRange.Enabled:= True;
        gvRFAreportwologgedin.Tag := cGroupByMonth;
        gvRFAreportwologgedin.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by quarter
      if cxTabControl1.TabIndex = 4 then begin
        btnDateRange.Enabled:= True;
        gvRFAreportwologgedin.Tag := cGroupByQuarter;
        gvRFAreportwologgedin.DateTimeGrouping := dtgByDateAndTime;
      end;
      // group by quarteryear
      if cxTabControl1.TabIndex = 5 then begin
        btnDateRange.Enabled:= True;
        gvRFAreportwologgedin.Tag := cGroupByYear;
        gvRFAreportwologgedin.DateTimeGrouping := dtgByDateAndTime;
      end;

      //FILTER
      with gvRFAReport.DataController.Filter do begin
          Clear;
          Root.AddItem(gvRFAreportwoCancel, foLike, '', 'Blank');
          Active := True;
        end;

  finally
  	// free resources
    screen.Cursor:= crArrow;
  end;  // try/finally
end;

procedure TfrmRFAReport.DataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
//  T,V: TDateTime;
begin
  inherited;

    //group by week
  if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
//    DecodeDate(V1, AYear, AMonth1, ADay);
//    DecodeDate(V2, AYear, AMonth2, ADay);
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
    Compare := VarCompare(StartDateOfQuarter(V1{, True}), StartDateOfQuarter(V2{, True}));

  end
  //group by year
  else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(AYear, AYear2); //AYear - AYear2;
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

// return the quarter a date is in
function TfrmRFAReport.GetDateQuarterValue(ADate: TDateTime): String;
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
function TfrmRFAReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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


// return a dates starting quarter date
function TfrmRFAReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result :=
    EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;



// return a dates ending quarter date
function TfrmRFAReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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


// show custom group text
procedure TfrmRFAReport.gvCurrentWeekCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;


procedure TfrmRFAReport.gvRFAreportDblClick(Sender: TObject);
//var
//  iRecordID : Integer;
begin
  inherited;
//    try
//    Screen.Cursor:= crSQLWait;
//
//      if frmScoreForm = nil then
//      Application.CreateForm(TfrmScoreForm, frmScoreForm);
//
//      with frmScoreForm do begin
//        iRecordID    := gvScorecard.Controller.SelectedRecords[0].RecordIndex;
//        sWoNum       := gvScorecard.DataController.GetValue(iRecordID, gvScorecardwonum.Index);
//        ShowModal;
//      end;
//    finally
//  	  // free resources
//      FreeAndNil(frmScoreForm);
//      PCTRefreshButton1.Click;
//      Screen.Cursor:= crArrow;
//    end  // try/finally

end;

procedure TfrmRFAReport.gvRFAreportEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if ((AItem = gvRFAreportwoLinktoRFA) or (AITem = gvRFAreportwoLinktoPDF)) then AAllow := True else AAllow := False;
end;

procedure TfrmRFAReport.gvRFAreportwoLinktoRFAGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

procedure TfrmRFAReport.gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmRFAReport.gvYearToDateCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(cxGrid1Level1.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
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
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;          
  end;    // for
end;


end.
