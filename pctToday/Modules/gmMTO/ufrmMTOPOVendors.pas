unit ufrmMTOPOVendors;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxTextEdit, cxCalendar, cxCheckBox, cxHyperLinkEdit, cxDateUtils,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxControls,
  cxGridCustomView, cxClasses, cxGridLevel, cxGrid, cxPC, cxContainer,
  cxLabel, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, ComCtrls, ToolWin, uPCTSecureForm, DateUtils, ADODB,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPScxCommon, PCTRefreshButton, PCTResetGrid, cxGridExportLink,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxVariants, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPSLbxLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxScrollbarAnnotations, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmMTOPOVendors = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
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
    ToolButton7: TToolButton;
    cxTabControl1: TcxTabControl;
    grdPOVendors: TcxGrid;
    lvPOVendors: TcxGridLevel;
    tvPOVendors: TcxGridDBTableView;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    PCTResetGrid1: TPCTResetGrid;
    PCTRefreshButton1: TPCTRefreshButton;
    SaveDialog1: TSaveDialog;
    PCTSecureGridPopUp: TcxGridPopupMenu;
    dsPOVendors: TDataSource;
    tvPOVendorsPO_Num: TcxGridDBColumn;
    tvPOVendorsHasSagePO: TcxGridDBColumn;
    tvPOVendorsHasMTOPO: TcxGridDBColumn;
    tvPOVendorsSageVendor: TcxGridDBColumn;
    tvPOVendorsMTOVendor: TcxGridDBColumn;
    tvPOVendorsIssuedVendor: TcxGridDBColumn;
    tvPOVendorsPOIssusedDate: TcxGridDBColumn;
    tvPOVendorsSageOrderDate: TcxGridDBColumn;
    tvPOVendorsMTOOrderDate: TcxGridDBColumn;
    qryPOVendors: TFDQuery;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    procedure cxTabControl1Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvPOVendorsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPOVendorsCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure btnExportClick(Sender: TObject);
    procedure gvMTOPartsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
  end;

  const
  // grouping constants
  cGroupByWeek    = 2;   
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmMTOPOVendors: TfrmMTOPOVendors;

implementation

uses udmMTO, uGridOperations, ufrmMTODateRange;

{$R *.dfm}

procedure TfrmMTOPOVendors.btnDateRangeClick(Sender: TObject);
begin
  try
    if frmMTODateRange = nil then
      Application.CreateForm(TfrmMTODateRange, frmMTODateRange);

    frmMTODateRange.Top:= btnDateRange.Top + 20; //page header height = 20;
    frmMTODateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmMTODateRange.ShowModal = mrOK then begin //will set yearbeginning and yearending variables.
      YearBeginning := frmMTODateRange.dtStartDate;
      YearEnding    := frmMTODateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);

    end;
  finally
  	// free resources
    FreeAndNil(frmMTODateRange);
  end;  // try/finally
end;

procedure TfrmMTOPOVendors.btnExportClick(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdPOVendors, False, True, True, 'xls');                             //8/7/2015!!!!!
  end;
end;

procedure TfrmMTOPOVendors.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
begin
  try
    Screen.Cursor := crSQLWait;
    tvPOVendors.BeginUpdate;
    btnDateRange.Enabled := False;
    dxComponentPrinter1Link1.ReportTitle.Text := 'MTO Parts Ordered Report';

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) and (cxTabControl1.TabIndex <= 6) then
    begin
      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        tvPOVendorsPOIssusedDate.Tag := 0;
        tvPOVendorsPOIssusedDate.GroupIndex := 0;
      end;
      // last week
      if cxTabControl1.TabIndex = 1 then
      begin
        tvPOVendorsPOIssusedDate.Tag := 0;
        tvPOVendorsPOIssusedDate.GroupIndex := 0;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        tvPOVendorsPOIssusedDate.Tag := cGroupByWeek;
        tvPOVendorsPOIssusedDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;
      // group by month
      if cxTabControl1.TabIndex = 3 then
      begin
        tvPOVendorsPOIssusedDate.Tag := cGroupByMonth;
        tvPOVendorsPOIssusedDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;
      // group by quarter
      if cxTabControl1.TabIndex = 4 then
      begin
        tvPOVendorsPOIssusedDate.Tag := cGroupByQuarter;
        tvPOVendorsPOIssusedDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;
      // group by year
      if cxTabControl1.TabIndex = 5 then
      begin
        tvPOVendorsPOIssusedDate.Tag := cGroupByYear;
        tvPOVendorsPOIssusedDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      lvPOVendors.GridView := tvPOVendors;

      qryPOVendors.Close;
      if (cxtabControl1.TabIndex = 0) then
      begin
        WeekBeginning := StartOfTheWeek(DateOf(Now));
        WeekEnding    := EndOfTheWeek(DateOf(Now));
        qryPOVendors.ParamByName('StartDate').AsDateTime := WeekBeginning;
        qryPOVendors.ParamByName('EndDate').AsDateTime := WeekEnding;

        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //  last week
      else
      if  (cxtabControl1.TabIndex = 1) then
      begin
        WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
        WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
        qryPOVendors.ParamByName('StartDate').AsDateTime := WeekBeginning;
        qryPOVendors.ParamByName('EndDate').AsDateTime := WeekEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //other views
      else
      begin
        qryPOVendors.ParamByName('StartDate').AsDateTime := YearBeginning;
        qryPOVendors.ParamByName('EndDate').AsDateTime := YearEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;
      qryPOVendors.Open();

    end;
    tvPOVendors.EndUpdate;
  finally
  	// free resources
    PCTCollapseAll1.Click;
    Screen.Cursor:= crDefault;
  end;
end;

procedure TfrmMTOPOVendors.FormShow(Sender: TObject);
begin
  Screen.Cursor := crHourglass;
  SaveGridToRegistry(tvPOVendors);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  cxTabControl1Change(self);
  Screen.Cursor := crDefault;
end;

function TfrmMTOPOVendors.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := -1;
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

procedure TfrmMTOPOVendors.tvPOVendorsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMTOPOVendors.tvPOVendorsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  for I := 0 to TcxGridDBTableView(lvPOVendors.GridView).ItemCount - 1 do // Iterate
  begin
    // by week tag = 2
    if (Pos(TcxGridDBTableView(lvPOVendors.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvPOVendors.GridView).Items[I].Tag = {1}cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag = 3
    else
    if (Pos(TcxGridDBTableView(lvPOVendors.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvPOVendors.GridView).Items[I].Tag = {2}cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(lvPOVendors.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvPOVendors.GridView).Items[I].Tag = {3}cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else
    if (Pos(TcxGridDBTableView(lvPOVendors.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvPOVendors.GridView).Items[I].Tag = {3}cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;
  end;    // for
end;


procedure TfrmMTOPOVendors.gvMTOPartsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  //group by week
  if (TcxGridDBTableView(lvPOVendors.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvPOVendors.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and
        (VarType(V1) = varDate) and
         (TcxGridDBTableView(lvPOVendors.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(lvPOVendors.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvPOVendors.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
        (VarType(V1) = VarType(V2)) and
         (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvPOVendors.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(lvPOVendors.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvPOVendors.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
        (VarType(V1) = VarType(V2)) and
         (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvPOVendors.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(StartDateOfQuarter(V1), StartDateOfQuarter(V2));
  end
  //group by year
  else
  if (TcxGridDBTableView(lvPOVendors.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvPOVendors.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and
        (VarType(V1) = varDate) and
         (TcxGridDBTableView(lvPOVendors.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(AYear, AYear2); //AYear - AYear2;
  end
  // default compare
  else
  if VarType(V1) = varNull then
  begin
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

function TfrmMTOPOVendors.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

function TfrmMTOPOVendors.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := 0;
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

end.
