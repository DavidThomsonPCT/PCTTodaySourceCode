unit ufrmCustomerReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit,
  cxDBLookupComboBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, cxPC,
  cxContainer, cxLabel, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, ToolWin, cxVariants, DateUtils, cxDateUtils,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPSContainerLnk, cxGridCustomPopupMenu, cxGridPopupMenu, dxPScxCommon,
  cxHyperLinkEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSImgLnk, dxScrollbarAnnotations,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmCustomerReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnResetFilters: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    ToolButton3: TToolButton;
    lblDateRange: TcxLabel;
    ToolButton8: TToolButton;
    cxTabControl1: TcxTabControl;
    grdRetailPDSales: TcxGrid;
    gvCustomerReport: TcxGridDBTableView;
    grdRetailPDSalesLevel1: TcxGridLevel;
    gvCustomerReportID: TcxGridDBColumn;
    gvCustomerReportJobNum: TcxGridDBColumn;
    gvCustomerReportPart: TcxGridDBColumn;
    gvCustomerReportContractor: TcxGridDBColumn;
    gvCustomerReportJob_Name: TcxGridDBColumn;
    gvCustomerReportOwner: TcxGridDBColumn;
    gvCustomerReportpd_Release: TcxGridDBColumn;
    gvCustomerReportpd_Plan: TcxGridDBColumn;
    gvCustomerReportLot_Num: TcxGridDBColumn;
    gvCustomerReportpd_CustomerApproval: TcxGridDBColumn;
    gvCustomerReportpd_CabinetUpgradeAmount: TcxGridDBColumn;
    gvCustomerReportpd_ApplianceUpgradeAmount: TcxGridDBColumn;
    gvCustomerReportpd_SelectionsAuth: TcxGridDBColumn;
    gvCustomerReportpd_DrawingsAuth: TcxGridDBColumn;
    gvCustomerReportpd_CheckReceived: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    cxGridPopupMenu1: TcxGridPopupMenu;
    gvCustomerReportpd_CabinetUpgradeAmount_AVG: TcxGridDBColumn;
    gvCustomerReportpd_SurverySent1: TcxGridDBColumn;
    gvCustomerReportpd_SurveySent2: TcxGridDBColumn;
    gvCustomerReportpd_SurveyReceived: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvCustomerReportpd_owneremail: TcxGridDBColumn;
    gvCustomerReportpd_ThirdSurvey: TcxGridDBColumn;
    gvCustomerReportpd_BouncedSurvey: TcxGridDBColumn;
    gvCustomerReportpd_OptOutSurvey: TcxGridDBColumn;
    gvCustomerReportpd_pctDES: TcxGridDBColumn;
    gvCustomerReportGreenFolderLink: TcxGridDBColumn;
    gvCustomerReportCons_Avg: TcxGridDBColumn;
    gvCustomerReportCompany_Avg: TcxGridDBColumn;
    gvCustomerReportDaysBetween_Prop_Sent: TcxGridDBColumn;
    gvCustomerReportpd_CustomerMeeting: TcxGridDBColumn;
    gvCustomerReportpd_ProposalSent: TcxGridDBColumn;
    gvCustomerReportDaysBetween_Meet_Prop: TcxGridDBColumn;
    procedure gvCustomerReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure gvCustomerReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvCustomerReportCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvCustomerReportDblClick(Sender: TObject);
    procedure gvCustomerReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvCustomerReportGreenFolderLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnResetFiltersClick(Sender: TObject);
//    procedure btnSurveyClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
    sFinalizedAmount, sTotalTime, sCaller, sJobID, sProject, sEmail, sAllow : String;
    bSurvey : Boolean;
  end;

const
  // grouping constants
  cGroupByWeek    = 2;   
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;  

var
  frmCustomerReport: TfrmCustomerReport;


implementation
uses udmProdSchedule, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout, uAssocExec,
pctUserClass, uGasBinder, ufrmProgress, udmGasBinder, cxGridExportLink, ufrmProdSchedule,
  ufrmSelectionsSchedForm, ufrmSurveyForm;

{$R *.dfm}

procedure TfrmCustomerReport.gvCustomerReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;


procedure TfrmCustomerReport.Format2DigitYear(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
var
  DateVal: TDateTime;
  sDate: String;
begin
  inherited;
  if Pos(':',AText) > 0 then begin
    AText := Copy(AText, Pos(':',AText)+1, Length(AText));
    Trim(AText);
  end;

  if AText <> '' then begin
    DateVal := StrToDateTime(AText);
    sDate   := IntToStr(YearOf(DateVal));
    if Length(sDate) = 4 then begin
      sDate[1] := #0;//sDate[3];
      sDate[2] := #0;//sDate[4];
     // sDate[3] := #0;
//      sDate[4] := #0;
      sDate := Trim(sDate);
    end;
    AText:= IntToStr(MonthOf(DateVal)) + '/' + IntToStr(DayOf(DateVal)) + '/' + sDate;
  end;

  if AText = '1/1/00' then AText := 'NA';
  
end;

procedure TfrmCustomerReport.gvCustomerReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[I].Tag = {1}cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[I].Tag = {2}cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[I].Tag = {3}cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[I].Tag = {3}cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;
  end;    // for
end;


// return the quarter a date is in
procedure TfrmCustomerReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.1e';
  inherited;

end;

procedure TfrmCustomerReport.FormShow(Sender: TObject);
begin
  inherited;
  screen.Cursor := crHourglass;
  SaveGridToRegistry(gvCustomerReport);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  //UPDATE Homeowner Email field
  with dmProdSchedule.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Prod_Schedule_View WHERE pd_SelectionsAuth IS NOT NULL AND pd_OwnerEmail IS NULL ');
    Open;
    First;
    while not eof do begin
      sJobID := FieldValues['ID'];
      with dmProdSchedule.qrySearch2 do begin
        Close;
        sql.Clear;
        sql.Add('SELECT * FROM Leads_Contacts WHERE Title like ''Homeowner'' AND Job_Number = '''+sJobID+''' ');
        Open;
        sEmail := VarToStr(FieldValues['Email']);
        if sEmail <> '' then begin
          with dmProdSchedule.ADOCommand1 do begin
            CommandText := 'UPDATE PCJobData SET pd_OwnerEmail = '''+sEMail+''' WHERE ID = '''+sJobID+''' ';
            Execute; 
          end;
        end;
      end;
    Next;
    end;
  end;

  cxTabControl1Change(self);
  screen.Cursor := crArrow;
end;

function TfrmCustomerReport.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
    i, iQtr: integer;
begin
//   i := dxGetDateElement(Adate, deMonth) div 4 + 1;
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
function TfrmCustomerReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
//  Result := dxGetDateElement(ADate, deMonth) div 4 * 3 + 1;
end;




// return a dates starting quarter date
function TfrmCustomerReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;



// return a dates ending quarter date
procedure TfrmCustomerReport.btnDateRangeClick(Sender: TObject);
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

procedure TfrmCustomerReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdRetailPDSales, False, True, True, 'xls');
  end;
end;

procedure TfrmCustomerReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(grdRetailPDSalesLevel1.GridView));
  btnRefresh.Click;
end;

//procedure TfrmCustomerReport.btnSurveyClick(Sender: TObject);
//var iRecordID : Integer;
//begin
//  inherited;
//  Screen.Cursor := crSQLWait;
//  try
//    if frmSurveyForm = nil then
//      Application.CreateForm(TfrmSurveyForm, frmSurveyForm);
//
//      iRecordID := gvCustomerReport.Controller.SelectedRecords[0].RecordIndex;
//      sJobID    := gvCustomerReport.DataController.GetValue(iRecordID, gvCustomerReportID.Index);
//
//    with frmSurveyForm do begin
//      frmSurveyForm.sJobID  := self.sJobID;
//      frmSurveyForm.ShowModal;
//      end;
//    finally
//      FreeAndNil(frmSurveyForm);
//      dmProdSchedule.qryRetailSales.Close;
//      dmProdSchedule.qryRetailSales.Open;
//
//    with gvCustomerReport.DataController.DataSet do begin
//      Locate('ID',sJobID,[]);
//    end;
//  end;
//  Screen.Cursor := crArrow;
//end;

procedure TfrmCustomerReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL, sSQL2: String;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    gvCustomerReport.BeginUpdate;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;
//    gvNewJobLeadsProject_Type.GroupIndex := -1;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then begin
      // current week
      if cxTabControl1.TabIndex = 0 then
        gvCustomerReportpd_CustomerMeeting.Tag := 0;
        gvCustomerReportpd_CustomerMeeting.GroupIndex := 0;
      // last week
      if cxTabControl1.TabIndex = 1 then
        gvCustomerReportpd_CustomerMeeting.Tag := 0;
        gvCustomerReportpd_CustomerMeeting.GroupIndex := 0;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        gvCustomerReportpd_CustomerMeeting.Tag := cGroupByWeek;
        gvCustomerReportpd_CustomerMeeting.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by month
      else if cxTabControl1.TabIndex = 3 then begin
        gvCustomerReportpd_CustomerMeeting.Tag := cGroupByMonth;
        gvCustomerReportpd_CustomerMeeting.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then begin
        gvCustomerReportpd_CustomerMeeting.Tag := cGroupByQuarter;
        gvCustomerReportpd_CustomerMeeting.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by year
      else if cxTabControl1.TabIndex = 5 then begin
        gvCustomerReportpd_CustomerMeeting.Tag := cGroupByYear;
        gvCustomerReportpd_CustomerMeeting.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      grdRetailPDSalesLevel1.GridView := gvCustomerReport;
      with dmProdSchedule.qryRetailSales do begin
        Close;
        SQL.Clear;
        sSql :=
        'SELECT * FROM Prod_Schedule_View ';

        if (cxtabControl1.TabIndex = 0) then begin
          WeekBeginning := StartOfTheWeek(DateOf(Now));
          WeekEnding    := EndOfTheWeek(DateOf(Now));
//          j := 0;
//          i := 0;
//          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
//          WeekEnding := WeekEnding + i;
//          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
//          WeekBeginning := WeekBeginning - j;
          sSql := sSql + ' WHERE (pd_CustomerMeeting >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (pd_CustomerMeeting <= ''' + DateToStr(WeekEnding) + ''') ';
//          sSql := sSql + sSQL2;
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //  last week
        else if  (cxtabControl1.TabIndex = 1) then begin
          WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
          WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
//          j := 0;
//          i := 0;
//          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
//          WeekEnding := WeekEnding + i;
//          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
//          WeekBeginning := WeekBeginning - j;
          sSql := sSql + ' WHERE (pd_CustomerMeeting >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (pd_CustomerMeeting <= ''' + DateToStr(WeekEnding) + ''') ';
//          sSql := sSql + sSQL2;
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //other views
        else begin
          sSql := sSql + ' WHERE (pd_CustomerMeeting >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + ' AND (pd_CustomerMeeting <= ''' + DateToStr(YearEnding) + ''') ';
//          sSql := sSql + sSQL2;
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        end;
        sSql := sSql + 'ORDER BY pd_CustomerMeeting';
        Sql.Add(sSql);
        Open;
      end;    // with

    end;
    gvCustomerReport.EndUpdate;
    SaveGridToRegistry(gvCustomerReport);
  finally
  	// free resources
    PCTCollapseAll1.Click;
//    PCTCollapseAll1.Click;
    Screen.Cursor:= crArrow;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;

function TfrmCustomerReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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


procedure TfrmCustomerReport.gvCustomerReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[AItemIndex].Tag = cGroupByWeek){2} and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end 
  //group by month
  else if (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[AItemIndex].Tag = cGroupByMonth{3}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[AItemIndex].Tag = cGroupByQuarter{4}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
//      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(V2, True));    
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
  else if (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Items[AItemIndex].Tag = cGroupByYear{5}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(grdRetailPDSalesLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  end 
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmCustomerReport.gvCustomerReportDblClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmSelectionsSchedForm = nil then
      Application.CreateForm(TfrmSelectionsSchedForm, frmSelectionsSchedForm);

    iRecordID := gvCustomerReport.Controller.SelectedRecords[0].RecordIndex;
    sJobID    := gvCustomerReport.DataController.GetValue(iRecordID, gvCustomerReportID.Index);
    sProject  := gvCustomerReport.DataController.GetValue(iRecordID, gvCustomerReportOwner.Index);
    with frmSelectionsSchedForm do begin
      frmSelectionsSchedForm.sJobID   := self.sJobID;
      frmSelectionsSchedForm.sProject := self.sProject;
      frmSelectionsSchedForm.ShowModal;
      end;
    finally
    FreeAndNil(frmSelectionsSchedForm);
    dmProdSchedule.qryRetailSales.Close;
    dmProdSchedule.qryRetailSales.Open;
//    PCTExpandAll1.Click;
//    UpdateStages;
    btnRefresh.Click;
    with gvCustomerReport.DataController.DataSet do begin
      Locate('ID', sJobID,[]);
    end;
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmCustomerReport.gvCustomerReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = gvCustomerReportpd_owneremail then AAllow := True else AAllow := False;
  if ((AItem = gvCustomerReportGreenFolderLink) AND (bSurvey)) then AAllow := True else AAllow := False;
end;

procedure TfrmCustomerReport.gvCustomerReportGreenFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

end.
