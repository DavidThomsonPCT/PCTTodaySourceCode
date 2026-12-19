unit ufrmContStatus;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, upctsecureform, cxStyles, dxSkinsCore,  dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  JvExControls, JvGradient, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore, dxPScxCommon,
  cxMemo, cxCurrencyEdit, cxContainer, cxLabel, cxPC, cxDateUtils, DateUtils, cxVariants,
  cxCalendar, cxCheckBox, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPScxDBEditorLnks,
  dxPSTextLnk, dxScrollbarAnnotations, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmContStatus = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton9: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    cxGrid: TcxGrid;
    gvContStatus: TcxGridDBTableView;
    Level1: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxStyle1: TcxStyle;
    cxTabControl1: TcxTabControl;
    lblDateRange: TcxLabel;
    btnDateRange: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    gvContStatusID: TcxGridDBColumn;
    gvContStatusExternalID: TcxGridDBColumn;
    gvContStatusStatusID: TcxGridDBColumn;
    gvContStatusStatusDetailID: TcxGridDBColumn;
    gvContStatusComments: TcxGridDBColumn;
    gvContStatusLast_Edit_Date: TcxGridDBColumn;
    gvContStatusLast_Edit_User: TcxGridDBColumn;
    gvContStatusName: TcxGridDBColumn;
    gvContStatusOld_Status: TcxGridDBColumn;
    gvContStatusOld_Stage: TcxGridDBColumn;
    gvContStatusOld_Rep: TcxGridDBColumn;
    gvContStatusNew_Status: TcxGridDBColumn;
    gvContStatusNew_Stage: TcxGridDBColumn;
    gvContStatusNew_Rep: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvTaskReportCompletePercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvContStatusCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnDateRangeClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvContStatusCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure gvDeliveryScorecardDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
  public
      YearBeginning, YearEnding: TDateTime;
      sCaller : String;
    { Public declarations }
  end;

var
  frmContStatus: TfrmContStatus;

const
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation
uses udmContStatus,  uGasBinder, ufrmDateRange, uGridOperations;

{$R *.dfm}

procedure TfrmContStatus.btnDateRangeClick(Sender: TObject);
begin
  inherited;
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
end;

procedure TfrmContStatus.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL, sField : String;
  fci : TcxFilterCriteriaItemList;
begin
  inherited;
  Toolbar1.SetFocus;
  
  //DATE RANGE VIEWS
  if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 5) then begin
      btnDateRange.Enabled:= True;
      with gvContStatus.DataController.Filter do begin
        Clear;
        Active := True;
      end;
      gvContStatusLast_Edit_Date.GroupIndex := 0;
      // current week
      if cxTabControl1.TabIndex = 0 then begin
        gvContStatusLast_Edit_Date.Tag := 0;
        gvContStatusLast_Edit_Date.DateTimeGrouping := dtgbyDate;
      end;
      // last week
      if cxTabControl1.TabIndex = 1 then begin
        gvContStatusLast_Edit_Date.Tag := 0;
        gvContStatusLast_Edit_Date.DateTimeGrouping := dtgbyDate;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        gvContStatusLast_Edit_Date.Tag := cGroupByWeek;
        gvContStatusLast_Edit_Date.DateTimeGrouping := dtgbyDateAndTime;
      end;
      // group by month
      if cxTabControl1.TabIndex = 3 then begin
        gvContStatusLast_Edit_Date.Tag := cGroupByMonth;
        gvContStatusLast_Edit_Date.DateTimeGrouping := dtgbyDateAndTime;
      end;
      // group by quarter
      if cxTabControl1.TabIndex = 4 then begin
        gvContStatusLast_Edit_Date.Tag := cGroupByQuarter;
        gvContStatusLast_Edit_Date.DateTimeGrouping := dtgbyDateAndTime;
      end;
      // group by year
      if cxTabControl1.TabIndex = 5 then begin
        gvContStatusLast_Edit_Date.Tag := cGroupByYear;
        gvContStatusLast_Edit_Date.DateTimeGrouping := dtgbyDateAndTime;
      end;

      end;

   //QUERY
    with dmContStatus.qryReport do begin
        Close;
        SQL.Clear;
        sSQL := 'SELECT * FROM ContractorStatusStageHistory_View  ';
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
          sSql := sSql + 'WHERE (Last_Edit_Date > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Last_Edit_Date <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          btnDateRange.Enabled:= False;
          PCTCollapseAll1.Click;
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
          sSql := sSql + 'WHERE (Last_Edit_Date > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Last_Edit_Date <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          btnDateRange.Enabled:= False;
          PCTCollapseAll1.Click;
        end
        //other views
        else begin
          sSql := sSql + 'WHERE (Last_Edit_Date >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Last_Edit_Date <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          btnDateRange.Enabled:= True;
          PCTCollapseAll1.Click;
        end;    // with
        sSql := sSql + 'ORDER BY Last_Edit_Date';
        Sql.Add(sSql);
        Open;
      end;

end;

procedure TfrmContStatus.FormCreate(Sender: TObject);
begin
  FormRev := '2.1a';
  inherited;

end;

procedure TfrmContStatus.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(gvContStatus);
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
//  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);

end;

procedure TfrmContStatus.gvTaskReportCompletePercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

function TfrmContStatus.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmContStatus.gvContStatusCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContStatus.gvContStatusCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Level1.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end      
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;          
  end;    // for
end;

function TfrmContStatus.GetDateQuarterValue(ADate: TDateTime): String;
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
function TfrmContStatus.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
//  Result := GetDateElement(ADate, deMonth) div 4 * 3 + 1;
end;

// return a dates starting quarter date
function TfrmContStatus.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

// return a dates ending quarter date
function TfrmContStatus.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmContStatus.gvDeliveryScorecardDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

  //group by week
  if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
  (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare := VarCompare(StartDateOfQuarter(V1), StartDateOfQuarter(V2));

  end
  //group by year
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

end.
