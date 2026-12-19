unit ufrmDeliveryOverview;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxTextEdit,
  cxCalendar, cxCurrencyEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  Data.Win.ADODB, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, PCTRefreshButton, cxPC, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk, cxVariants,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxDateUtils,
  System.DateUtils, cxGridExportLink, cxContainer, cxLabel, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmDeliveryOverview = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    qryDelivery: TADODataSet;
    dsDelivery: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    grdDelivery: TcxGrid;
    tvDelivery: TcxGridDBTableView;
    tvDeliveryJobID: TcxGridDBColumn;
    tvDeliveryJobNum: TcxGridDBColumn;
    tvDeliveryPart: TcxGridDBColumn;
    tvDeliveryProductLine: TcxGridDBColumn;
    tvDeliveryContractor: TcxGridDBColumn;
    tvDeliveryJob_Name: TcxGridDBColumn;
    tvDeliveryJob_Location: TcxGridDBColumn;
    tvDeliverySales_Initial: TcxGridDBColumn;
    tvDeliveryShipped: TcxGridDBColumn;
    tvDeliveryFinalized_Sales: TcxGridDBColumn;
    tvDeliveryFinalized_Sales_Amount: TcxGridDBColumn;
    tvDeliveryDesign_Deposit_Received: TcxGridDBColumn;
    tvDeliveryDesign_Deposit_Amount: TcxGridDBColumn;
    tvDeliveryDeposit_Invoiced: TcxGridDBColumn;
    tvDeliveryDeposit_Received: TcxGridDBColumn;
    tvDeliveryDeposit_Amount: TcxGridDBColumn;
    tvDeliveryPreLien_Sent: TcxGridDBColumn;
    tvDeliveryPreBill_Sent: TcxGridDBColumn;
    tvDeliveryFinal_Invoice: TcxGridDBColumn;
    tvDeliveryClosed_by_Payment: TcxGridDBColumn;
    tvDeliveryDelivery_Comments: TcxGridDBColumn;
    tvDeliveryComments: TcxGridDBColumn;
    tvDeliveryFollowUpDate: TcxGridDBColumn;
    lvDelivery: TcxGridLevel;
    cxTabControl1: TcxTabControl;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    bnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    ToolButton2: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPagesetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapse: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnExporttoExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    btnDateRange: TToolButton;
    ToolButton6: TToolButton;
    lblDateRange: TcxLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvDeliveryProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvDeliveryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvDeliveryDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvDeliveryCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure btnExporttoExcelClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);

  private
    { Private declarations }
    YearBeginning, YearEnding: TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
  public
    { Public declarations }
  end;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;
  SQL =
    {$region 'Delivery Overview SQL'}
    'SELECT  '+
    '	AC.*  '+
    '	,NF.Comments '+
    '	,NF.FollowUpDate '+
    'FROM  '+
    '( '+
    '	SELECT  '+
    '		 JD.ID AS JobID '+
    '		,JD.JobNum '+
    '		,JD.Part '+
    '		,''Cabinets'' AS ProductLine '+
    '		,JD.Contractor '+
    '		,JD.Job_Name '+
    '		,JD.Job_Location '+
    '		,JD.Sales_Initial '+
    '		,JD.Shipped '+
    '		,JD.Finalized_Sales '+
    '		,JD.Finalized_Sales_Amount '+
    '		,JD.Design_Deposit_Received '+
    '		,JD.Design_Deposit_Amount '+
    '		,JD.Deposit_Invoiced '+
    '		,JD.Deposit_Received '+
    '		,JD.Deposit_Amount '+
    '		,JD.PreLien_Sent '+
    '		,JD.PreBill_Sent '+
    '		,JD.Final_Invoice '+
    '		,JD.Closed_by_Payment '+
    '		,JD.Delivery_Comments '+
    '	FROM PCJobData JD '+
    '		INNER JOIN customteamlog CTL ON CTL.JobNum = JD.ID '+
    '	WHERE (JD.Shipped IS NOT NULL)  '+
    ' '+
    '	UNION All '+
    ' '+
    '	SELECT  '+
    '		 JD.ID AS JobID '+
    '		,JD.JobNum '+
    '		,JD.Part '+
    '		,''Appliance'' AS ProductLine '+
    '		,JD.Contractor '+
    '		,JD.Job_Name '+
    '		,JD.Job_Location '+
    '		,JD.Sales_Initial '+
    '		,AJ.DeliveryInstall_Complete '+
    '		,AJ.Finalized_Date '+
    '		,AJ.Finalized_Amount '+
    '		,NULL AS Design_Deposit_Amount '+
    '		,NULL AS Design_Deposit_Received '+
    '		,AJ.Deposit_Invoiced '+
    '		,AJ.Deposit_Received '+
    '		,AJ.Deposit_Amount '+
    '		,JD.PreLien_Sent '+
    '		,AJ.PreBill_Sent '+
    '		,AJ.Final_Invoice '+
    '		,AJ.Closed_by_Payment '+
    '		,AJ.DeliveryInstall_Comments '+
    '	FROM PCJobData JD '+
    '		INNER JOIN Appliance_Jobs AJ ON AJ.JobID = JD.ID '+
    '	WHERE (AJ.DeliveryInstall_Complete IS NOT NULL)  '+
    ' '+
    '	UNION ALL '+
    ' '+
    '	SELECT  '+
    '		 JD.ID AS JobID '+
    '		,JD.JobNum '+
    '		,JD.Part '+
    '		,''Solid Surface'' AS ProductLine '+
    '		,JD.Contractor '+
    '		,JD.Job_Name '+
    '		,JD.Job_Location '+
    '		,JD.Sales_Initial '+
    '		,CJ.DeliveryInstall_Complete '+
    '		,CJ.Finalized_Date '+
    '		,CJ.Finalized_Amount '+
    '		,NULL AS Design_Deposit_Amount '+
    '		,NULL AS Design_Deposit_Received '+
    '		,CJ.Deposit_Invoiced '+
    '		,CJ.Deposit_Received '+
    '		,CJ.Deposit_Amount '+
    '		,JD.PreLien_Sent '+
    '		,CJ.PreBill_Sent '+
    '		,CJ.Final_Invoice '+
    '		,CJ.Closed_by_Payment '+
    '		,CJ.DeliveryInstall_Comments '+
    '	FROM PCJobData JD '+
    '		INNER JOIN CounterTop_Jobs CJ ON CJ.JobID = JD.ID '+
    '	WHERE (CJ.DeliveryInstall_Complete IS NOT NULL)  '+
    ' ) AC '+
    ' 	LEFT OUTER JOIN '+
    '	( '+
    '		SELECT  '+
    '			ID '+
    '			,JobID '+
    '			,Comments '+
    '			,FollowUpDate '+
    '		FROM ChangeLog_Accounting CLA '+
    '		WHERE (ID IN  '+
    '				(SELECT MAX(ID) AS MaxID '+
    '				 FROM dbo.ChangeLog_Accounting AS CL2 '+
    '				 WHERE (CLA.JobID = JobID) '+
    '				 GROUP BY JobID '+
    '				) '+
    '			  ) '+
    '	) AS NF ON NF.JobID = AC.JobID ';
    {$endregion}

var
  frmDeliveryOverview: TfrmDeliveryOverview;

implementation

uses uGasBinder, udmDeliveryOverview, uGridOperations, ufrmDateRange;

{$R *.dfm}

procedure TfrmDeliveryOverview.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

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
    FreeAndNil(frmDateRange);
  end;
end;

procedure TfrmDeliveryOverview.btnExporttoExcelClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdDelivery, False, True, True, 'xls');
  end;
end;

procedure TfrmDeliveryOverview.cxTabControl1Change(Sender: TObject);
var
  sSQL: String;
  WeekBeginning, WeekEnding: TDateTime;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  qryDelivery.Close;

  tvDeliveryShipped.Tag := 0;
  if cxTabControl1.TabIndex = 2 then tvDeliveryShipped.Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 3 then tvDeliveryShipped.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 4 then tvDeliveryShipped.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 5 then tvDeliveryShipped.Tag := cGroupByYear;

  Self.ShowStatusMsg('Loading Appliance Overview Data...');
  dxComponentPrinter1Link1.ReportTitle.Text := 'Appliance Overview';

  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);
  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  tvDeliveryShipped.GroupIndex := 0;
  tvDeliveryProductLine.GroupIndex := 1;

  sSQL := SQL;

  if (cxTabControl1.TabIndex < 2) then
    tvDeliveryShipped.DateTimeGrouping := dtgbyDate
  else
    tvDeliveryShipped.DateTimeGrouping := dtgbyDateAndTime;

  if (cxtabControl1.TabIndex = 0) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now));
    WeekEnding    := EndOfTheWeek(DateOf(Now));
    sSql := sSql + ' WHERE (Shipped >= ''' + DateToStr(WeekBeginning) + ''') ';
    sSql := sSql + ' AND (Shipped <= ''' + DateToStr(WeekEnding) + ''') ';
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  //  last week
  else
  if  (cxtabControl1.TabIndex = 1) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
    WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
    sSql := sSql + ' WHERE (Shipped >= ''' + DateToStr(WeekBeginning) + ''') ';
    sSql := sSql + ' AND (Shipped <= ''' + DateToStr(WeekEnding) + ''') ';
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  //other views
  else
  begin
    sSql := sSql + ' WHERE (Shipped >= ''' + DateToStr(YearBeginning) + ''') ';
    sSql := sSql + ' AND (Shipped <= ''' + DateToStr(YearEnding) + ''') ';
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  end;

  qryDelivery.CommandText := sSQl;
  qryDelivery.Open;
  btnCollapse.Click;
  Screen.Cursor:= crDefault;
  Self.ShowStatusMsg(' ');
end;

function TfrmDeliveryOverview.EndDateOfQuarter(ADate: TDateTime;
  AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmDeliveryOverview.FormCreate(Sender: TObject);
begin
  FormRev := '1.0d';
  TdxVisualRefinements.Reset;
  inherited;
end;

procedure TfrmDeliveryOverview.FormShow(Sender: TObject);
begin
  inherited;

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

//  tvDelivery.DataController.Filter.BeginUpdate;
//  try
//    tvDelivery.DataController.Filter.Root.Clear;
//    tvDelivery.DataController.Filter.Root.AddItem(tvDeliveryShipped, foNotEqual, null,'blank');
//  finally
//    tvDelivery.DataController.Filter.Active := True;
//    tvDelivery.DataController.Filter.EndUpdate;
//  end;
  SaveGridToRegistry(tvDelivery);
  cxTabControl1Change(self);
end;

function TfrmDeliveryOverview.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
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

function TfrmDeliveryOverview.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := 1;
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

procedure TfrmDeliveryOverview.tvDeliveryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDeliveryOverview.tvDeliveryCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvDelivery.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvDelivery.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByWeek}) and
         (TcxGridDBTableView(lvDelivery.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvDelivery.GridView).Items[I].Caption, AViewInfo.Text) > 0 {=cRangeByMonth}) and
        (TcxGridDBTableView(lvDelivery.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else
    if (Pos(TcxGridDBTableView(lvDelivery.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByQuarter}) and
        (TcxGridDBTableView(lvDelivery.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvDelivery.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByYear}) and
        (TcxGridDBTableView(lvDelivery.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;    // for
end;

procedure TfrmDeliveryOverview.tvDeliveryDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvDelivery.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else
    if (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvDelivery.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else
    if (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvDelivery.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else
    if (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Tag = cGroupByYear) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvDelivery.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := AYear - AYear2;
    end
    // default compare
    else
    if VarType(V1) = varNull then
    begin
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

procedure TfrmDeliveryOverview.tvDeliveryProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := (ARecord.Values[Aitem.Index]);
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := dmDeliveryOverview.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := dmDeliveryOverview.styCounterTops;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := dmDeliveryOverview.styAppliances;
end;

end.

