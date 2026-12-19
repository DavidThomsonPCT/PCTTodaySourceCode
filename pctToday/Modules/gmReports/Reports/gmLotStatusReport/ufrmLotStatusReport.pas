unit ufrmLotStatusReport;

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
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxMemo;

type
  TfrmLotStatusReport = class(TPCTSecureForm)
    cxTabControl1: TcxTabControl;
    grdLotStatus: TcxGrid;
    tvLotStatus: TcxGridDBTableView;
    lvLotStatus: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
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
    dsLotStatus: TDataSource;
    qryLotStatus: TFDQuery;
    tvLotStatusJobNum: TcxGridDBColumn;
    tvLotStatusPart: TcxGridDBColumn;
    tvLotStatusContractor: TcxGridDBColumn;
    tvLotStatusProjectName: TcxGridDBColumn;
    tvLotStatusPlanOld: TcxGridDBColumn;
    tvLotStatusPlan: TcxGridDBColumn;
    tvLotStatusPlanName: TcxGridDBColumn;
    tvLotStatusBuildingNumber: TcxGridDBColumn;
    tvLotStatusLot_Num: TcxGridDBColumn;
    tvLotStatusLotStatus: TcxGridDBColumn;
    tvLotStatusComments: TcxGridDBColumn;
    tvLotStatusLoggedBy: TcxGridDBColumn;
    tvLotStatusLoggedDate: TcxGridDBColumn;
    tvLotStatusElevation: TcxGridDBColumn;
    tvLotStatusLayout: TcxGridDBColumn;
    tvLotStatusGarageLocation: TcxGridDBColumn;
    tvLotStatusUnitType: TcxGridDBColumn;
    tvLotStatusStreet_Num: TcxGridDBColumn;
    tvLotStatusStreet_Name: TcxGridDBColumn;
    tvLotStatusJob_Location: TcxGridDBColumn;
    tvLotStatusScheduled_For_Measure: TcxGridDBColumn;
    tvLotStatuspd_BuyerNotification: TcxGridDBColumn;
    tvLotStatusFinalized_Sales_Amount: TcxGridDBColumn;
    tvLotStatusID: TcxGridDBColumn;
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
    procedure tvLotStatusTimeInOpenClosedGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    { Private declarations }
    YearBeginning,
    YearEnding: TDateTime;
  public
    { Public declarations }
  end;

var
  frmLotStatusReport: TfrmLotStatusReport;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;
  cRangeByMarket  = 5;

implementation

uses udmLotStatusReport, uGridOperations, ufrmDateRange, cxGridExportLink,
  ugasBinder;

{$R *.dfm}


procedure TfrmLotStatusReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmLotStatusReport.FormShow(Sender: TObject);
begin
  inherited;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(Self);
  SaveGridToRegistry(tvLotStatus);
end;

procedure TfrmLotStatusReport.tvLotStatusTimeInOpenClosedGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if Length(AText) > 0 then AText := AText + ' Yrs';
end;

procedure TfrmLotStatusReport.tvNewJobsCustomDrawColumnHeader(
  Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLotStatusReport.tvNewJobsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word; 
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvLotStatus.GridView).ItemCount - 1 do begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvLotStatus.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvLotStatus.GridView).Items[I].Tag = cRangeByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then 
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag=2
    else if (Pos(TcxGridDBTableView(lvLotStatus.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvLotStatus.GridView).Items[I].Tag = cRangeByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(lvLotStatus.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvLotStatus.GridView).Items[I].Tag = cRangeByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end 
    // by year Tag=4
    else if (Pos(TcxGridDBTableView(lvLotStatus.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvLotStatus.GridView).Items[I].Tag = cRangeByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end     
  end;    // for
end;

procedure TfrmLotStatusReport.tvNewJobsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvLotStatus.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvLotStatus.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvLotStatus.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);      
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else if (TcxGridDBTableView(lvLotStatus.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvLotStatus.GridView).Items[AItemIndex].Tag = cRangeByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvLotStatus.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else if (TcxGridDBTableView(lvLotStatus.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvLotStatus.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvLotStatus.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else if (TcxGridDBTableView(lvLotStatus.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvLotStatus.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvLotStatus.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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


procedure TfrmLotStatusReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdLotStatus, False, True, True, 'xls');
  end;
end;

procedure TfrmLotStatusReport.cxTabControl1Change(Sender: TObject);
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
    tvLotStatusLoggedDate.GroupIndex := 0;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) and (cxTabControl1.TabIndex <= 6) then
    begin
      // current week
      if cxTabControl1.TabIndex = 0 then
        tvLotStatusLoggedDate.Tag := 0;
        tvLotStatusLoggedDate.GroupIndex := 0;
      // last week
      if cxTabControl1.TabIndex = 1 then
        tvLotStatusLoggedDate.Tag := 0;
        tvLotStatusLoggedDate.GroupIndex := 0;
      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        tvLotStatusLoggedDate.Tag := cRangeByWeek;
        tvLotStatusLoggedDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        tvLotStatusLoggedDate.Tag := cRangeByMonth;
        tvLotStatusLoggedDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        tvLotStatusLoggedDate.Tag := cRangeByQuarter;
        tvLotStatusLoggedDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        tvLotStatusLoggedDate.Tag := cRangeByYear;
        tvLotStatusLoggedDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;

      lvLotStatus.GridView:= tvLotStatus;
      qryLotStatus.Close;

      // current week
      if (cxtabControl1.TabIndex = 0) then
      begin
        tvLotStatusLoggedDate.DateTimeGrouping := dtgbyDate;
        WeekBeginning := DateOf(Now);
        WeekEnding    := (DateOf(Now));
        j := 0;
        i := 0;
        while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
        WeekEnding := WeekEnding + i;
        while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
        WeekBeginning := WeekBeginning - j;

        qryLotStatus.ParamByName('StartDate').Value := WeekBeginning;
        qryLotStatus.ParamByName('EndDate').Value := WeekEnding;
        qryLotStatus.Open;

        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //  last week
      else
      if  (cxtabControl1.TabIndex = 1) then
      begin
        tvLotStatusLoggedDate.DateTimeGrouping := dtgbyDate;
        WeekBeginning := DateOf(Now - 7);
        WeekEnding    := DateOf(Now - 7);
        j := 0;
        i := 0;
        while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
        WeekEnding := WeekEnding + i;
        while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
        WeekBeginning := WeekBeginning - j;
        qryLotStatus.ParamByName('StartDate').Value := WeekBeginning;
        qryLotStatus.ParamByName('EndDate').Value := WeekEnding;
        qryLotStatus.Open;

        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //other views
      else
      begin
        tvLotStatusLoggedDate.DateTimeGrouping := dtgbyDateAndTime;
        qryLotStatus.ParamByName('StartDate').Value := YearBeginning;
        qryLotStatus.ParamByName('EndDate').Value := YearEnding;
        qryLotStatus.Open;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;
    end;
  finally
  	// free resources
    Screen.Cursor:= crDefault;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;

procedure TfrmLotStatusReport.tvNewJobsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmLotStatusReport.tvNewJobsLoggedInByGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText = '') AND (TcxGridDBTableView(lvLotStatus.GridView).DataController.dataset.FieldValues['Finalized_Sales'] <> NULL) then
    AText := 'MPCS';
end;

procedure TfrmLotStatusReport.tvNewJobsLoggedInGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (Length(AText) < 18) then
    AText := TcxGridDBTableView(lvLotStatus.GridView).DataController.dataset.FieldValues['Finalized_Sales'];
end;

procedure TfrmLotStatusReport.btnDateRangeClick(Sender: TObject);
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

function TfrmLotStatusReport.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmLotStatusReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

function TfrmLotStatusReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end; 

function TfrmLotStatusReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
