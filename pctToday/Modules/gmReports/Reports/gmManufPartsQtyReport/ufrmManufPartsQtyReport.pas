unit ufrmManufPartsQtyReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, dxSkinscxPCPainter, cxPC,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, cxTextEdit,
  cxCheckBox, cxCalendar, cxMemo, cxContainer, cxLabel, cxVariants, cxDateUtils,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  JvCreateProcess, PCTExpandAll, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts;

type
  TfrmManufPartsQtyReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    ToolButton4: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    gvManufPartQtyReport: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxTabControl1: TcxTabControl;
    gvManufPartQtyReportDescription: TcxGridDBColumn;
    gvManufPartQtyReportConstructionTypeID: TcxGridDBColumn;
    gvManufPartQtyReportPartTypeID: TcxGridDBColumn;
    gvManufPartQtyReportDisplaySequence: TcxGridDBColumn;
    gvManufPartQtyReportActive: TcxGridDBColumn;
    gvManufPartQtyReportPartsQtyID: TcxGridDBColumn;
    gvManufPartQtyReportJobID: TcxGridDBColumn;
    gvManufPartQtyReportPartID: TcxGridDBColumn;
    gvManufPartQtyReportTotalPartQty: TcxGridDBColumn;
    gvManufPartQtyReportComments: TcxGridDBColumn;
    gvManufPartQtyReportLaborID: TcxGridDBColumn;
    gvManufPartQtyReportMultiplier: TcxGridDBColumn;
    gvManufPartQtyReportJobNum: TcxGridDBColumn;
    gvManufPartQtyReportPart: TcxGridDBColumn;
    gvManufPartQtyReportContractor: TcxGridDBColumn;
    gvManufPartQtyReportJob_Name: TcxGridDBColumn;
    gvManufPartQtyReportMfg_Start: TcxGridDBColumn;
    gvManufPartQtyReportOrders: TcxGridDBColumn;
    gvManufPartQtyReportConstruction_Type: TcxGridDBColumn;
    lblDateRange: TcxLabel;
    JvCreateProcess: TJvCreateProcess;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    PCTExpandAll1: TPCTExpandAll;
    gvManufPartQtyReportWoodType: TcxGridDBColumn;
    gvManufPartQtyReportFinishType: TcxGridDBColumn;
    gvManufPartQtyReportFinishColor: TcxGridDBColumn;
    gvManufPartQtyReportPartType: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function ShortDateFormat(aDate: String): String;
    procedure gvManufPartQtyReportCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure gvManufPartQtyReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure btnExportClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure gvManufPartQtyReportCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure gvManufPartQtyReportColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
  private
    FEstimateActual: String;
    procedure SetEstimateActual(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    iWeekNumber, iYear: Integer;
    dtDate : TDateTime;
    YearBeginning,
    YearEnding: TDateTime;
    property EstimateActual: String read FEstimateActual write SetEstimateActual;
  end;
var
  frmManufPartsQtyReport: TfrmManufPartsQtyReport;
  LOCAL_APP_FOLDER:   ShortString;
  SHARED_APP_FOLDER:  ShortString;
  SHARED_ROOT_FOLDER: ShortString;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;
  cRangeByMarket  = 5;

implementation
uses
udmManufPartsQtyReport, DateUtils, uGridOperations, cxGridExportLink, pctUserClass, uAssocExec, ufrmProgress,
udmGasBinder, uGasBinder, StrUtils, ufrmDateRange;

{$R *.dfm}

procedure TfrmManufPartsQtyReport.btnDateRangeClick(Sender: TObject);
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
      cxtabcontrol1change(self);
    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
  end;  // try/finally
end;

procedure TfrmManufPartsQtyReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxgrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmManufPartsQtyReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL: String;
begin
  inherited;

  if cxTabControl1.TabIndex = 0 then begin
        gvManufPartQtyReportMfg_Start.Tag := 0;
        gvManufPartQtyReportMfg_Start.DateTimeGrouping := dtgbyDate;

      end;
      // last week
      if cxTabControl1.TabIndex = 1 then begin
        gvManufPartQtyReportMfg_Start.Tag := 0;
        gvManufPartQtyReportMfg_Start.DateTimeGrouping := dtgbyDate;

      end;

      if cxTabControl1.TabIndex = 2 then begin
        gvManufPartQtyReportMfg_Start.Tag := 0;
        gvManufPartQtyReportMfg_Start.DateTimeGrouping := dtgbyDateAndTime;

      end;
      // group by week
      if cxTabControl1.TabIndex = 3 then begin
        gvManufPartQtyReportMfg_Start.Tag := cRangebyWeek;
        gvManufPartQtyReportMfg_Start.GroupIndex := 0;
        gvManufPartQtyReportMfg_Start.DateTimeGrouping := dtgbyDateAndTime;
//        gvNewJobLeadsLogin_Date.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by month
      else if cxTabControl1.TabIndex = 4 then begin
        gvManufPartQtyReportMfg_Start.Tag := cRangeByMonth;
        gvManufPartQtyReportMfg_Start.GroupIndex := 0;
        gvManufPartQtyReportMfg_Start.DateTimeGrouping := dtgbyDateAndTime;
//        gvNewJobLeadsLogin_Date.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else if cxTabControl1.TabIndex = 5 then begin
        gvManufPartQtyReportMfg_Start.Tag := cRangeByQuarter;
        gvManufPartQtyReportMfg_Start.GroupIndex := 0;
        gvManufPartQtyReportMfg_Start.DateTimeGrouping := dtgbyDateAndTime;
//        gvNewJobLeadsLogin_Date.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by year
      else if cxTabControl1.TabIndex = 6 then begin
        gvManufPartQtyReportMfg_Start.Tag := cRangeByYear;
        gvManufPartQtyReportMfg_Start.GroupIndex := 0;
        gvManufPartQtyReportMfg_Start.DateTimeGrouping := dtgbyDateAndTime;
//        gvNewJobLeadsLogin_Date.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;

    if Pos('Estimate',FEstimateActual) > 0 then
    begin
    {$region ' Estimate'}
    gvManufPartQtyReport.DataController.DataSource := dmManufPartsQtyReport.dsReportEstimate;
    with dmManufPartsQtyReport.qryReportEstimate do
    begin
      Close;
      SQL.Clear;
      sSQL :='SELECT *  FROM _vMfgPartsReportView_Estimate ' ;

      if (cxtabControl1.TabIndex = 0) then begin
      btndaterange.Enabled := False;
        //Set Week variable equal to beginning and ending dates of week
        WeekBeginning := StartOfTheWeek(DateOf(Now));
        WeekEnding    := EndOfTheWeek(DateOf(Now));
        sSql := sSql + 'WHERE (Mfg_Start >= ''' + DateToStr(WeekBeginning) + ''') ';
        sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(WeekEnding)    + ''') ';
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
        //  last week
      else if  (cxtabControl1.TabIndex = 1) then begin
      btndaterange.Enabled := False;
          //Set Week variable equal to beginning and ending dates of week
          WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
          WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
          sSql := sSql + 'WHERE (Mfg_Start >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //other views
        else begin
        btndaterange.Enabled := True;
          sSql := sSql + 'WHERE (Mfg_Start >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        end;
        sSql := sSql + 'ORDER BY Mfg_Start ';
        Sql.Add(sSql);
        Open;
    end;
    {$endregion}
    end
    else
    begin
    {$region ' Actual'}
    gvManufPartQtyReport.DataController.DataSource := dmManufPartsQtyReport.dsReportActual;
    with dmManufPartsQtyReport.qryReportActual do
    begin
      Close;
      SQL.Clear;
      sSQL :='SELECT *  FROM _vMfgPartsReportView ' ;

      if (cxtabControl1.TabIndex = 0) then begin
      btndaterange.Enabled := False;
        //Set Week variable equal to beginning and ending dates of week
        WeekBeginning := StartOfTheWeek(DateOf(Now));
        WeekEnding    := EndOfTheWeek(DateOf(Now));
        sSql := sSql + 'WHERE (Mfg_Start >= ''' + DateToStr(WeekBeginning) + ''') ';
        sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(WeekEnding)    + ''') ';
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
        //  last week
      else if  (cxtabControl1.TabIndex = 1) then begin
      btndaterange.Enabled := False;
          //Set Week variable equal to beginning and ending dates of week
          WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
          WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
          sSql := sSql + 'WHERE (Mfg_Start >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //other views
        else begin
        btndaterange.Enabled := True;
          sSql := sSql + 'WHERE (Mfg_Start >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Mfg_Start <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        end;
        sSql := sSql + 'ORDER BY Mfg_Start ';
        Sql.Add(sSql);
        Open;
    end;
    {$endregion}
    end;

    PCTCollapseAll1.Click;
end;

procedure TfrmManufPartsQtyReport.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  FormRev := '1.0b';
  inherited;
  dtDate:= Today;
  WindowState := wsMaximized;

  // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';

  for I := 1 to System.ParamCount do
  begin
    if LowerCase(ParamStr(i)) = 'estimate' then
      FEstimateActual := ParamStr(I);

    if LowerCase(ParamStr(i)) = 'actual' then
      FEstimateActual := ParamStr(I);
  end;
end;

procedure TfrmManufPartsQtyReport.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(gvManufPartQtyReport);
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  if Pos('Estimate',FEstimateActual) > 0 then
    Self.Caption := 'Manufacturing Part Qty Report - Estimate';

  if Pos('Actual',FEstimateActual) > 0 then
    Self.Caption := 'Manufacturing Part Qty Report - Actual';

  cxTabControl1Change(self);
end;

procedure TfrmManufPartsQtyReport.gvManufPartQtyReportColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmManufPartsQtyReport.gvManufPartQtyReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmManufPartsQtyReport.gvManufPartQtyReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(cxGrid1Level1.GridView).ItemCount - 1 do begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then 
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag=2
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end 
    // by year Tag=4
    else if (Pos(TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cRangeByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;    // for
end;

procedure TfrmManufPartsQtyReport.gvManufPartQtyReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
  //group records with the same week
    if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);      
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year  
    else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

function TfrmManufPartsQtyReport.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmManufPartsQtyReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

function TfrmManufPartsQtyReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

function TfrmManufPartsQtyReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmManufPartsQtyReport.SetEstimateActual(const Value: String);
begin
  FEstimateActual := Value;
end;

function TfrmManufPartsQtyReport.ShortDateFormat(aDate: String): String;
var
  ValidDateTest: TDateTime;
  TempDate: String;
  StartIndex: integer;
begin
  Result := '';
  StartIndex := Pos(':',aDate);
  if StartIndex = 0 then
  begin
    try
     ValidDateTest := StrToDate(aDate);
     Result := FormatDateTime('mm/dd/yy', ValidDateTest);
    except on E: Exception do
      Result := '';
    end;
  end
  else
  begin
    TempDate := Trim(Copy(aDate,StartIndex+1,Length(aDate)));
    try
      ValidDateTest := StrToDate(TempDate);
      Result := FormatDateTime('mm/dd/yy', ValidDateTest);
    except on E: Exception do
      Result := '';
    end;
  end;
end;


procedure TfrmManufPartsQtyReport.GetLatestAppVersion(sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
  AppLog.Msg := '    Enter GetLatestAppVersion: [' + sSentAppName + ']';

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';  //get parameter for app being called
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);  //strip off parameters
  sWorkingDirectory:=  GetCurrentDir; //ExtractFileDir(sAppName);
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch3 do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end else begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;    // with

  sCommandLine := SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;
  AppLog.Msg := 'CommandLine = ' + sCommandLine;
  Applog.Msg := 'Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

  with JvCreateProcess do begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;  //save last wait state
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';

end;


end.
