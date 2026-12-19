unit ufrmSalesFollowUpReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxMemo,
  cxCurrencyEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore, dxPScxCommon,
  cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, cxPC,
  cxContainer, cxLabel, ToolWin, DateUtils, cxDateUtils, cxVariants,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxBarBuiltInMenu, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, cxDBLookupComboBox, dxUIAClasses;

type
  TfrmSalesFollowUpReport = class(TPCTSecureForm)
    cxTabControl1: TcxTabControl;
    grdSalesFollowup: TcxGrid;
    tvSalesFollowup: TcxGridDBTableView;
    tvSalesFollowupJobID: TcxGridDBColumn;
    tvSalesFollowupJobNum: TcxGridDBColumn;
    tvSalesFollowupPart: TcxGridDBColumn;
    tvSalesFollowupContractor: TcxGridDBColumn;
    tvSalesFollowupJob_Name: TcxGridDBColumn;
    tvSalesFollowupSales_Initial: TcxGridDBColumn;
    tvSalesFollowupdatelogged: TcxGridDBColumn;
    tvSalesFollowupuserlogged: TcxGridDBColumn;
    tvSalesFollowupContact: TcxGridDBColumn;
    tvSalesFollowupwhy: TcxGridDBColumn;
    tvSalesFollowupchangeto: TcxGridDBColumn;
    tvSalesFollowupDaysIdle: TcxGridDBColumn;
    tvSalesFollowupbidsubmitted: TcxGridDBColumn;
    tvSalesFollowupbidamount: TcxGridDBColumn;
    tvSalesFollowupLFbid: TcxGridDBColumn;
    tvSalesFollowupApproved_Sales: TcxGridDBColumn;
    tvSalesFollowupSales_Amount: TcxGridDBColumn;
    tvSalesFollowupLF_SIZE: TcxGridDBColumn;
    lvSalesFollowup: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvSalesFollowupdepartment: TcxGridDBColumn;
    Panel1: TPanel;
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
    btnDateRange: TToolButton;
    ToolButton5: TToolButton;
    lblDateRange: TcxLabel;
    tvSalesFollowupAccountManager: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvLastWeekCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvLastWeekCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure gvLastWeekDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure btnDateRangeClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure PCTResetGrid1Click(Sender: TObject);
  private
    { Private declarations }
    YearBeginning,
    YearEnding: TDateTime;

  public
    { Public declarations }
  end;

var
  frmSalesFollowUpReport: TfrmSalesFollowUpReport;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;

implementation
uses udmSalesFollowUpReport, uGridOperations, ufrmDateRange, ufrmAbout;

{$R *.dfm}

procedure TfrmSalesFollowUpReport.cxTabControl1Change(Sender: TObject);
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
    tvSalesFollowupUserLogged.GroupIndex := 1;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
    begin
      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        tvSalesFollowupUserLogged.Tag := 0;
        tvSalesFollowupDateLogged.GroupIndex := -1;
      end
      else
      // last week
      if cxTabControl1.TabIndex = 1 then
      begin
        tvSalesFollowupUserLogged.Tag := 0;
        tvSalesFollowupDateLogged.GroupIndex := -1;
      end
      else
      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        tvSalesFollowupDateLogged.Tag := cRangeByWeek;
        tvSalesFollowupDateLogged.GroupIndex    := 0;
        btnDateRange.Enabled := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        tvSalesFollowupDateLogged.Tag := cRangeByMonth;
        tvSalesFollowupDateLogged.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        tvSalesFollowupDateLogged.Tag := cRangeByQuarter;
        tvSalesFollowupDateLogged.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        tvSalesFollowupDateLogged.Tag := cRangeByYear;
        tvSalesFollowupDateLogged.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      lvSalesFollowup.GridView:= tvSalesFollowup;

      with dmSalesFollowUpReport.qrySalesFollowUp do
      begin
        Close;
        SQL.Clear;
        sSql :=
          'SELECT ID '+
          '  ,JobID '+
          '  ,JobNum '+
          '  ,Part '+
          '  ,Contractor '+
          '  ,Job_Name '+
          '  ,Sales_Initial '+
          '  ,datelogged '+
          '  ,userlogged '+
          '  ,Contact '+
          '  ,why '+
          '  ,changeto '+
          '  ,DaysIdle '+
          '  ,bidsubmitted '+
          '  ,bidamount '+
          '  ,LFbid '+
          '  ,Approved_Sales '+
          '  ,Sales_Amount '+
          '  ,LF_SIZE '+
          '  ,Department '+
          '  ,ActionTaken '+
          'FROM BidFollowUpView ';
//          'WHERE COALESCE(Sales_Initial, '''') NOT LIKE ''PD%'' ';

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
          sSql := sSql + ' WHERE (DateLogged > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (DateLogged <= ''' + DateToStr(WeekEnding)    + ''') ';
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
          sSql := sSql + ' WHERE (DateLogged > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (DateLogged <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //other views
        else
        begin
          sSql := sSql + ' WHERE (DateLogged > ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + ' AND (DateLogged <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        end;
        Sql.Add(sSql);
        Open;
      end;    // with
    end;
  finally
    Screen.Cursor:= crArrow;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;

procedure TfrmSalesFollowUpReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0g';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
end;

procedure TfrmSalesFollowUpReport.FormShow(Sender: TObject);
begin
  inherited;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(Self);
  SaveGridToRegistry(tvSalesFollowup);
end;

procedure TfrmSalesFollowUpReport.gvLastWeekCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSalesFollowUpReport.gvLastWeekCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvSalesFollowup.GridView).ItemCount - 1 do begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvSalesFollowup.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByWeek}) and
       (TcxGridDBTableView(lvSalesFollowup.GridView).Items[I].Tag = cRangeByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else if (Pos(TcxGridDBTableView(lvSalesFollowup.GridView).Items[I].Caption, AViewInfo.Text) > 0 {=cRangeByMonth}) and
      (TcxGridDBTableView(lvSalesFollowup.GridView).Items[I].Tag = cRangeByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else if (Pos(TcxGridDBTableView(lvSalesFollowup.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByQuarter}) and
      (TcxGridDBTableView(lvSalesFollowup.GridView).Items[I].Tag = cRangeByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else if (Pos(TcxGridDBTableView(lvSalesFollowup.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByYear}) and
      (TcxGridDBTableView(lvSalesFollowup.GridView).Items[I].Tag = cRangeByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end     
  end;    // for
end;

procedure TfrmSalesFollowUpReport.gvLastWeekDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvSalesFollowup.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvSalesFollowup.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvSalesFollowup.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);      
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else if (TcxGridDBTableView(lvSalesFollowup.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvSalesFollowup.GridView).Items[AItemIndex].Tag = cRangeByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvSalesFollowup.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else if (TcxGridDBTableView(lvSalesFollowup.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvSalesFollowup.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvSalesFollowup.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year  
    else if (TcxGridDBTableView(lvSalesFollowup.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvSalesFollowup.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvSalesFollowup.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

procedure TfrmSalesFollowUpReport.mitmAboutClick(Sender: TObject);
 begin
  inherited;
    with frmAbout do begin

    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('');  //Description
    ShowModal;
 end;
end;

procedure TfrmSalesFollowUpReport.PCTResetGrid1Click(Sender: TObject);
begin
  inherited;
  if cxTabControl1.TabIndex > 1 then
  tvSalesFollowupDateLogged.GroupIndex    := 0;

end;

function TfrmSalesFollowUpReport.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmSalesFollowUpReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

function TfrmSalesFollowUpReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end; 

function TfrmSalesFollowUpReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmSalesFollowUpReport.btnDateRangeClick(Sender: TObject);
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
    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
    cxTabControl1Change(Self);
  end;  // try/finally
end;

end.
