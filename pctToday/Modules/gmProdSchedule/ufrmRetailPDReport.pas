unit ufrmRetailPDReport;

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
  cxHyperLinkEdit, ADODB, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSImgLnk, dxScrollbarAnnotations,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses;

type
  TfrmRetailPDSales = class(TPCTSecureForm)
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
    gvRetailPDSales: TcxGridDBTableView;
    grdRetailPDSalesLevel1: TcxGridLevel;
    gvRetailPDSalesID: TcxGridDBColumn;
    gvRetailPDSalesJobNum: TcxGridDBColumn;
    gvRetailPDSalesPart: TcxGridDBColumn;
    gvRetailPDSalesContractor: TcxGridDBColumn;
    gvRetailPDSalesJob_Name: TcxGridDBColumn;
    gvRetailPDSalesOwner: TcxGridDBColumn;
    gvRetailPDSalespd_Release: TcxGridDBColumn;
    gvRetailPDSalespd_Plan: TcxGridDBColumn;
    gvRetailPDSalesLot_Num: TcxGridDBColumn;
    gvRetailPDSalespd_CustomerApproval: TcxGridDBColumn;
    gvRetailPDSalespd_CabinetUpgradeAmount: TcxGridDBColumn;
    gvRetailPDSalespd_ApplianceUpgradeAmount: TcxGridDBColumn;
    gvRetailPDSalespd_SelectionsAuth: TcxGridDBColumn;
    gvRetailPDSalespd_DrawingsAuth: TcxGridDBColumn;
    gvRetailPDSalespd_CheckReceived: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    cxGridPopupMenu1: TcxGridPopupMenu;
    gvRetailPDSalespd_CabinetUpgradeAmount_AVG: TcxGridDBColumn;
    gvRetailPDSalespd_SurverySent1: TcxGridDBColumn;
    gvRetailPDSalespd_SurveySent2: TcxGridDBColumn;
    gvRetailPDSalespd_SurveyReceived: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvRetailPDSalespd_owneremail: TcxGridDBColumn;
    gvRetailPDSalespd_ThirdSurvey: TcxGridDBColumn;
    gvRetailPDSalespd_BouncedSurvey: TcxGridDBColumn;
    gvRetailPDSalespd_OptOutSurvey: TcxGridDBColumn;
    gvRetailPDSalespd_pctDES: TcxGridDBColumn;
    gvRetailPDSalesGreenFolderLink: TcxGridDBColumn;
    btnSurvey: TToolButton;
    ToolButton6: TToolButton;
    gvRetailPDSalesCons_Avg: TcxGridDBColumn;
    gvRetailPDSalesCompany_Avg: TcxGridDBColumn;
    gvRetailPDSalesDaysBetween_Prop_Sent: TcxGridDBColumn;
    gvRetailPDSalesDaysBetween_Sel_Draw: TcxGridDBColumn;
    gvRetailPDSalesGreen_Folder_Completed: TcxGridDBColumn;
    gvRetailPDSalesFinalized_Sales: TcxGridDBColumn;
    gvRetailPDSalesCommitted_Delivery_Date: TcxGridDBColumn;
    gvRetailPDSalesFactor: TcxGridDBColumn;
    UpdateOwnerEmail: TADOCommand;
    gvRetailPDSalespd_JobContact: TcxGridDBColumn;
    gvRetailPDSalesShipped: TcxGridDBColumn;
    gvRetailPDSalesFinalizedSalesAmount: TcxGridDBColumn;
    procedure gvRetailPDSalesDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure gvRetailPDSalesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvRetailPDSalesCustomDrawGroupCell(Sender: TcxCustomGridTableView;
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
    procedure gvRetailPDSalesDblClick(Sender: TObject);
    procedure gvRetailPDSalesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvRetailPDSalesGreenFolderLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnSurveyClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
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
  frmRetailPDSales: TfrmRetailPDSales;


implementation
uses udmProdSchedule, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout, uAssocExec,
pctUserClass, uGasBinder, ufrmProgress, udmGasBinder, cxGridExportLink, ufrmProdSchedule,
  ufrmSelectionsSchedForm, ufrmSurveyForm;

{$R *.dfm}

procedure TfrmRetailPDSales.gvRetailPDSalesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmRetailPDSales.gvRetailPDSalesCustomDrawGroupCell(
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
procedure TfrmRetailPDSales.FormCreate(Sender: TObject);
begin
  FormRev := '1.1g';
  inherited;

end;

procedure TfrmRetailPDSales.FormShow(Sender: TObject);
begin
  inherited;
  screen.Cursor := crHourglass;
  SaveGridToRegistry(gvRetailPDSales);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  //UPDATE Homeowner Email field
  UpdateOwnerEmail.Execute;
//  with dmProdSchedule.qrySearch do
//  begin
//    Close;
//    sql.Clear;
//    sql.Add('SELECT * FROM Prod_Schedule_View WHERE pd_SelectionsAuth IS NOT NULL AND pd_OwnerEmail IS NULL ');
//    Open;
//    First;
//    while not eof do begin
//      sJobID := FieldValues['ID'];
//      with dmProdSchedule.qrySearch2 do begin
//        Close;
//        sql.Clear;
//        sql.Add('SELECT * FROM Leads_Contacts WHERE Title like ''Homeowner'' AND Job_Number = '''+sJobID+''' ');
//        Open;
//        sEmail := frmProdSchedule.VarNullToString(FieldValues['Email']);
//        if sEmail <> '' then begin
//          with dmProdSchedule.ADOCommand1 do begin
//            CommandText := 'UPDATE PCJobData SET pd_OwnerEmail = '''+sEMail+''' WHERE ID = '''+sJobID+''' ';
//            Execute;
//          end;
//        end;
//      end;
//    Next;
//    end;
//  end;

  //ADMIN
  with dmProdSchedule.qrySearchGB do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Users WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllow    := VarToStr(FieldValues['AllowProdSurvey']);
    if sAllow = 'True' then begin
    bSurvey := True;
    btnSurvey.Visible := True;
    end
    else begin
      btnSurvey.Visible := False;
    end;
  end;

  cxTabControl1Change(self);
  screen.Cursor := crArrow;
end;

function TfrmRetailPDSales.GetDateQuarterValue(ADate: TDateTime): String;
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
function TfrmRetailPDSales.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
function TfrmRetailPDSales.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;



// return a dates ending quarter date
procedure TfrmRetailPDSales.btnDateRangeClick(Sender: TObject);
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

procedure TfrmRetailPDSales.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdRetailPDSales, False, True, True, 'xls');
  end;
end;

procedure TfrmRetailPDSales.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(grdRetailPDSalesLevel1.GridView));
  btnRefresh.Click;
end;

procedure TfrmRetailPDSales.btnSurveyClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmSurveyForm = nil then
      Application.CreateForm(TfrmSurveyForm, frmSurveyForm);

      iRecordID := gvRetailPDSales.Controller.SelectedRecords[0].RecordIndex;
      sJobID    := gvRetailPDSales.DataController.GetValue(iRecordID, gvRetailPDSalesID.Index);

    with frmSurveyForm do begin
      frmSurveyForm.sJobID  := self.sJobID;
      frmSurveyForm.ShowModal;
      end;
    finally
      FreeAndNil(frmSurveyForm);
      dmProdSchedule.qryRetailSales.Close;
      dmProdSchedule.qryRetailSales.Open;

    with gvRetailPDSales.DataController.DataSet do begin
      Locate('ID',sJobID,[]);
    end;
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmRetailPDSales.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL, sSQL2: String;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    gvRetailPDSales.BeginUpdate;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;
//    gvNewJobLeadsProject_Type.GroupIndex := -1;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then begin
      // current week
      if cxTabControl1.TabIndex = 0 then
        gvRetailPDSalespd_SelectionsAuth.Tag := 0;
        gvRetailPDSalespd_SelectionsAuth.GroupIndex := 0;
      // last week
      if cxTabControl1.TabIndex = 1 then
        gvRetailPDSalespd_SelectionsAuth.Tag := 0;
        gvRetailPDSalespd_SelectionsAuth.GroupIndex := 0;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        gvRetailPDSalespd_SelectionsAuth.Tag := cGroupByWeek;
        gvRetailPDSalespd_SelectionsAuth.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by month
      else if cxTabControl1.TabIndex = 3 then begin
        gvRetailPDSalespd_SelectionsAuth.Tag := cGroupByMonth;
        gvRetailPDSalespd_SelectionsAuth.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then begin
        gvRetailPDSalespd_SelectionsAuth.Tag := cGroupByQuarter;
        gvRetailPDSalespd_SelectionsAuth.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by year
      else if cxTabControl1.TabIndex = 5 then begin
        gvRetailPDSalespd_SelectionsAuth.Tag := cGroupByYear;
        gvRetailPDSalespd_SelectionsAuth.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      grdRetailPDSalesLevel1.GridView := gvRetailPDSales;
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
          sSql := sSql + ' WHERE (pd_SelectionsAuth >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (pd_SelectionsAuth <= ''' + DateToStr(WeekEnding) + ''') ';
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
          sSql := sSql + ' WHERE (pd_SelectionsAuth >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (pd_SelectionsAuth <= ''' + DateToStr(WeekEnding) + ''') ';
//          sSql := sSql + sSQL2;
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //other views
        else begin
          sSql := sSql + ' WHERE (pd_SelectionsAuth >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + ' AND (pd_SelectionsAuth <= ''' + DateToStr(YearEnding) + ''') ';
//          sSql := sSql + sSQL2;
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        end;
        sSql := sSql + 'ORDER BY Finalized_Sales';
        Sql.Add(sSql);
        Open;
      end;    // with

    end;
    gvRetailPDSales.EndUpdate;
    SaveGridToRegistry(gvRetailPDSales);
  finally
  	// free resources
    PCTCollapseAll1.Click;
//    PCTCollapseAll1.Click;
    Screen.Cursor:= crArrow;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;

function TfrmRetailPDSales.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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


procedure TfrmRetailPDSales.gvRetailPDSalesDataControllerCompare(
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

procedure TfrmRetailPDSales.gvRetailPDSalesDblClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmSelectionsSchedForm = nil then
      Application.CreateForm(TfrmSelectionsSchedForm, frmSelectionsSchedForm);

    iRecordID := gvRetailPDSales.Controller.SelectedRecords[0].RecordIndex;
    sJobID    := gvRetailPDSales.DataController.GetValue(iRecordID, gvRetailPDSalesID.Index);
    sProject  := gvRetailPDSales.DataController.GetValue(iRecordID, gvRetailPDSalesOwner.Index);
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
    with gvRetailPDSales.DataController.DataSet do begin
      Locate('ID', sJobID,[]);
    end;
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmRetailPDSales.gvRetailPDSalesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = gvRetailPDSalespd_owneremail then AAllow := True else AAllow := False;
  if ((AItem = gvRetailPDSalesGreenFolderLink) AND (bSurvey)) then AAllow := True else AAllow := False;
end;

procedure TfrmRetailPDSales.gvRetailPDSalesGreenFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

end.
