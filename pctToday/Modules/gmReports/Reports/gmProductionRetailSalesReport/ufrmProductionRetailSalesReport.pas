unit ufrmProductionRetailSalesReport;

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
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGridExportLink;

type
  TfrmProductionRetailSalesReport = class(TPCTSecureForm)
    cxTabControl1: TcxTabControl;
    grdReport: TcxGrid;
    tvReport: TcxGridDBTableView;
    lvReport: TcxGridLevel;
    tvReportID: TcxGridDBColumn;
    tvReportJobNum: TcxGridDBColumn;
    tvReportPart: TcxGridDBColumn;
    tvReportContractor: TcxGridDBColumn;
    tvReportJob_Name: TcxGridDBColumn;
    tvReportOwner: TcxGridDBColumn;
    tvReportpd_Release: TcxGridDBColumn;
    tvReportpd_Plan: TcxGridDBColumn;
    tvReportLot_Num: TcxGridDBColumn;
    tvReportpd_CustomerApproval: TcxGridDBColumn;
    tvReportpd_CabinetUpgradeAmount: TcxGridDBColumn;
    tvReportpd_ApplianceUpgradeAmount: TcxGridDBColumn;
    tvReportpd_SelectionsAuth: TcxGridDBColumn;
    tvReportpd_DrawingsAuth: TcxGridDBColumn;
    tvReportpd_CheckReceived: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvReportpd_CabinetUpgradeAmount_AVG: TcxGridDBColumn;
    tvReportpd_SurverySent1: TcxGridDBColumn;
    tvReportpd_SurveySent2: TcxGridDBColumn;
    tvReportpd_SurveyReceived: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvReportpd_owneremail: TcxGridDBColumn;
    tvReportpd_ThirdSurvey: TcxGridDBColumn;
    tvReportpd_BouncedSurvey: TcxGridDBColumn;
    tvReportpd_OptOutSurvey: TcxGridDBColumn;
    tvReportpd_pctDES: TcxGridDBColumn;
    tvReportGreenFolderLink: TcxGridDBColumn;
    tvReportCons_Avg: TcxGridDBColumn;
    tvReportCompany_Avg: TcxGridDBColumn;
    tvReportDaysBetween_Prop_Sent: TcxGridDBColumn;
    tvReportDaysBetween_Sel_Draw: TcxGridDBColumn;
    tvReportGreen_Folder_Completed: TcxGridDBColumn;
    tvReportFinalized_Sales: TcxGridDBColumn;
    tvReportCommitted_Delivery_Date: TcxGridDBColumn;
    tvReportFactor: TcxGridDBColumn;
    tvReportpd_JobContact: TcxGridDBColumn;
    tvReportShipped: TcxGridDBColumn;
    tvReportFinalizedSalesAmount: TcxGridDBColumn;
    pnlToolBar: TPanel;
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
    ToolButton8: TToolButton;
    btnSurvey: TToolButton;
    ToolButton6: TToolButton;
    lblDateRange: TcxLabel;
    qryReport: TFDQuery;
    dsReport: TDataSource;
    qryAllowSurvey: TFDQuery;
    UpdateOwnerEmail: TFDCommand;
    tvReportSpecHome: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    procedure tvReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvReportCustomDrawGroupCell(Sender: TcxCustomGridTableView;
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
    procedure tvReportDblClick(Sender: TObject);
    procedure tvReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReportGreenFolderLinkGetDisplayText(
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

  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmProductionRetailSalesReport: TfrmProductionRetailSalesReport;

implementation

uses udmProductionRetailSalesReport, ugasBinder, uGridOperations,
  ufrmDateRange, ufrmSurveyForm, ufrmSelectionsSchedForm;

{$R *.dfm}

procedure TfrmProductionRetailSalesReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductionRetailSalesReport.tvReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvReport.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = {1}cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = {2}cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = {3}cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = {3}cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;
  end;    // for
end;

procedure TfrmProductionRetailSalesReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmProductionRetailSalesReport.FormShow(Sender: TObject);
begin
  inherited;
  screen.Cursor := crHourglass;
  SaveGridToRegistry(tvReport);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  UpdateOwnerEmail.Execute;

  qryAllowSurvey.Close;
  qryAllowSurvey.ParamByName('UserID').AsString := gasBinder.UserID;
  qryAllowSurvey.Open();
  if qryAllowSurvey.RecordCount = 1 then
  begin
    btnSurvey.Visible := qryAllowSurvey.FieldByName('AllowProdSurvey').AsBoolean;
  end;
  qryAllowSurvey.Close;

  cxTabControl1Change(self);
  screen.Cursor := crDefault;
end;

function TfrmProductionRetailSalesReport.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmProductionRetailSalesReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

function TfrmProductionRetailSalesReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),StartMonthOfQuarter(Adate), 1);
end;

procedure TfrmProductionRetailSalesReport.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  frmDateRange := TfrmDateRange.Create(Self);
  try
    frmDateRange.Top:= btnDateRange.Top + 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);
    end;
  finally
    frmDateRange.Release;
  end;
end;

procedure TfrmProductionRetailSalesReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
      Filter := 'Excel Files (*.xls)|*.XLS';
      if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmProductionRetailSalesReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvReport.GridView));
  btnRefresh.Click;
end;

procedure TfrmProductionRetailSalesReport.btnSurveyClick(Sender: TObject);
var
  iRecordID : Integer;
  frmSurveyForm: TfrmSurveyForm;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvReport.Controller.SelectedRecords[0].RecordIndex;
  sJobID    := tvReport.DataController.GetValue(iRecordID, tvReportID.Index);

  frmSurveyForm := TfrmSurveyForm.Create(Self);
  try
    frmSurveyForm.sJobID  := self.sJobID;
    frmSurveyForm.ShowModal;
  finally
    frmSurveyForm.Release;

    qryReport.Close;
    qryReport.Open();

    tvReport.DataController.DataSet.Locate('ID',sJobID,[]);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductionRetailSalesReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    tvReport.BeginUpdate;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
    begin
      // current week
      if cxTabControl1.TabIndex = 0 then
        tvReportpd_SelectionsAuth.Tag := 0;
        tvReportpd_SelectionsAuth.GroupIndex := 0;
      // last week
      if cxTabControl1.TabIndex = 1 then
        tvReportpd_SelectionsAuth.Tag := 0;
        tvReportpd_SelectionsAuth.GroupIndex := 0;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        tvReportpd_SelectionsAuth.Tag := cGroupByWeek;
        tvReportpd_SelectionsAuth.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by month
      else if cxTabControl1.TabIndex = 3 then begin
        tvReportpd_SelectionsAuth.Tag := cGroupByMonth;
        tvReportpd_SelectionsAuth.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then begin
        tvReportpd_SelectionsAuth.Tag := cGroupByQuarter;
        tvReportpd_SelectionsAuth.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by year
      else if cxTabControl1.TabIndex = 5 then begin
        tvReportpd_SelectionsAuth.Tag := cGroupByYear;
        tvReportpd_SelectionsAuth.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      lvReport.GridView := tvReport;
      qryReport.Close;

      if (cxtabControl1.TabIndex = 0) then
      begin
        WeekBeginning := StartOfTheWeek(DateOf(Now));
        WeekEnding    := EndOfTheWeek(DateOf(Now));
        qryReport.ParamByName('StartDate').AsDateTime := WeekBeginning;
        qryReport.ParamByName('EndDate').AsDateTime := WeekEnding;

        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
        //  last week
      else
      if  (cxtabControl1.TabIndex = 1) then
      begin
        WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
        WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
        qryReport.ParamByName('StartDate').AsDateTime := WeekBeginning;
        qryReport.ParamByName('EndDate').AsDateTime := WeekEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //other views
      else
      begin
        qryReport.ParamByName('StartDate').AsDateTime := YearBeginning;
        qryReport.ParamByName('EndDate').AsDateTime := YearEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;

      qryReport.Open();

    end;
    tvReport.EndUpdate;
    SaveGridToRegistry(tvReport);
  finally
    PCTCollapseAll1.Click;
    Screen.Cursor:= crDefault;
    Self.ShowStatusMsg(' ');
  end;
end;

function TfrmProductionRetailSalesReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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


procedure TfrmProductionRetailSalesReport.tvReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByWeek){2} and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end 
  //group by month
  else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByMonth{3}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByQuarter{4}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByYear{5}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

procedure TfrmProductionRetailSalesReport.tvReportDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmSelectionsSchedForm: TfrmSelectionsSchedForm;
  sJob, sProject: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmSelectionsSchedForm := TfrmSelectionsSchedForm.Create(Self);
  try
    iRecordID := tvReport.Controller.SelectedRecords[0].RecordIndex;
    sJobID    := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportID.Index));
    sProject  := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportOwner.Index));

    frmSelectionsSchedForm.sJobID   := sJobID;
    frmSelectionsSchedForm.sProject := sProject;
    frmSelectionsSchedForm.ShowModal;
  finally
    frmSelectionsSchedForm.Release;
    qryReport.Close;
    qryReport.Open();
    btnRefresh.Click;
    tvReport.DataController.DataSet.Locate('ID', sJobID,[]);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductionRetailSalesReport.tvReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = tvReportpd_owneremail then AAllow := True else AAllow := False;
  if ((AItem = tvReportGreenFolderLink) AND (bSurvey)) then AAllow := True else AAllow := False;
end;

procedure TfrmProductionRetailSalesReport.tvReportGreenFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

end.
