unit ufrmCabinetPurchaseOrders;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, cxCheckBox, cxButtons, frxClass, frxExportBaseDialog,
  frxExportPDF, frCoreClasses, frxDBSet, System.IOUtils, System.UITypes;

type
  TfrmCabinetPurchaseOrders = class(TPCTSecureForm)
    tvPurchaseOrders: TcxGridDBTableView;
    lvPurchaseOrders: TcxGridLevel;
    grdPurchaseOrders: TcxGrid;
    dsPOs: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryPOs: TFDQuery;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    MenuItem1: TMenuItem;
    Clear1: TMenuItem;
    imgSortGlyphs: TcxImageList;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvPurchaseOrdersHeaderID: TcxGridDBColumn;
    tvPurchaseOrdersPOStage: TcxGridDBColumn;
    tvPurchaseOrdersJobNum: TcxGridDBColumn;
    tvPurchaseOrdersPart: TcxGridDBColumn;
    tvPurchaseOrdersContractorID: TcxGridDBColumn;
    tvPurchaseOrdersContractor: TcxGridDBColumn;
    tvPurchaseOrdersJob_Name: TcxGridDBColumn;
    tvPurchaseOrdersPONumber: TcxGridDBColumn;
    tvPurchaseOrdersVendorID: TcxGridDBColumn;
    tvPurchaseOrdersVendor: TcxGridDBColumn;
    tvPurchaseOrdersCabinetJobStage: TcxGridDBColumn;
    tvPurchaseOrdersMfg_Start: TcxGridDBColumn;
    tvPurchaseOrdersSentDate: TcxGridDBColumn;
    tvPurchaseOrdersPORequestedDeliveryDate: TcxGridDBColumn;
    tvPurchaseOrdersDaysBetweenDelvStart: TcxGridDBColumn;
    tvPurchaseOrdersPOCost: TcxGridDBColumn;
    lvToOrder: TcxGridLevel;
    lvPOSchedule: TcxGridLevel;
    tvToOrder: TcxGridDBTableView;
    tvPOSchedule: TcxGridDBTableView;
    datToOrder: TFDQuery;
    dsToOrder: TDataSource;
    tvToOrderHeaderID: TcxGridDBColumn;
    tvToOrderPOStage: TcxGridDBColumn;
    tvToOrderJobNum: TcxGridDBColumn;
    tvToOrderPart: TcxGridDBColumn;
    tvToOrderContractorID: TcxGridDBColumn;
    tvToOrderContractor: TcxGridDBColumn;
    tvToOrderJob_Name: TcxGridDBColumn;
    tvToOrderPONumber: TcxGridDBColumn;
    tvToOrderVendorID: TcxGridDBColumn;
    tvToOrderVendor: TcxGridDBColumn;
    tvToOrderCabinetJobStage: TcxGridDBColumn;
    tvToOrderMfg_Start: TcxGridDBColumn;
    tvToOrderSentDate: TcxGridDBColumn;
    tvToOrderPORequestedDeliveryDate: TcxGridDBColumn;
    tvToOrderDaysBetweenDelvStart: TcxGridDBColumn;
    tvToOrderPOCost: TcxGridDBColumn;
    datToOrderPOStage: TStringField;
    datToOrderJobNum: TFloatField;
    datToOrderPart: TWideStringField;
    datToOrderContractorID: TIntegerField;
    datToOrderContractor: TWideStringField;
    datToOrderJob_Name: TWideStringField;
    datToOrderPONumber: TStringField;
    datToOrderVendorID: TIntegerField;
    datToOrderVendor: TStringField;
    datToOrderCabinetJobStage: TStringField;
    datToOrderMfg_Start: TSQLTimeStampField;
    datToOrderPORequestedDeliveryDate: TSQLTimeStampField;
    datToOrderDaysBetweenDelvStart: TIntegerField;
    datToOrderPOCost: TFMTBCDField;
    datToOrderOrderThis: TBooleanField;
    tvToOrderOrderThis: TcxGridDBColumn;
    btnOrderPO: TcxButton;
    frxDBToOrder: TfrxDBDataset;
    frxToOrder: TfrxReport;
    frxPDFToOrder: TfrxPDFExport;
    qryToOrderReport: TFDQuery;
    datToOrderSentDate: TSQLTimeStampField;
    datToOrderSentBy: TStringField;
    datToOrderID: TFDAutoIncField;
    qrySchedule: TFDQuery;
    dsSchedule: TDataSource;
    btnSchedule: TcxButton;
    tvPOScheduleVendorID: TcxGridDBColumn;
    tvPOScheduleHeaderID: TcxGridDBColumn;
    tvPOScheduleVendor: TcxGridDBColumn;
    tvPOScheduleMfgStartWeek: TcxGridDBColumn;
    tvPOSchedulePONumber: TcxGridDBColumn;
    tvPOScheduleConfirmedDate: TcxGridDBColumn;
    tvPOScheduleMfg_Start: TcxGridDBColumn;
    tvPOScheduleExpectedReceivedDate: TcxGridDBColumn;
    tvPOScheduleTotalQty: TcxGridDBColumn;
    tvPOScheduleTotalAmount: TcxGridDBColumn;
    frxDBSchedule: TfrxDBDataset;
    frxScheduleReport: TfrxReport;
    frxPDFSchedule: TfrxPDFExport;
    qryScheduleByVendor: TFDQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvPurchaseOrdersDblClick(Sender: TObject);
    procedure tvPurchaseOrdersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPurchaseOrdersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvPurchaseOrdersDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvPurchaseOrdersCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvPurchaseOrdersMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvToOrderEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure grdPurchaseOrdersActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure btnOrderPOClick(Sender: TObject);
    procedure btnScheduleClick(Sender: TObject);
    procedure tvPOScheduleExpectedReceivedDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    HitColumn: Integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure GetData;
    procedure SaveToOrder;
    procedure CreateSchedulePDFs;
    { Private declarations }
  public
    { Public declarations }
  end;

  const
    cGroupByWeek    = 1;
    cGroupByMonth   = 2;
    cGroupByQuarter = 3;
    cGroupByYear    = 4;

var
  frmCabinetPurchaseOrders: TfrmCabinetPurchaseOrders;

implementation

uses uGasBinder, uGridOperations, udmCabinetPurchaseOrders, ufrmCabinetPurchaseOrdersDEF;

{$R *.dfm}

procedure TfrmCabinetPurchaseOrders.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdPurchaseOrders, False, True, True, 'xls');
  end;
end;

procedure TfrmCabinetPurchaseOrders.btnOrderPOClick(Sender: TObject);
var
  sList: String;
begin
  inherited;
  datToOrder.DisableControls;
  datToOrder.Filter := 'OrderThis = ''True''';
  datToOrder.Filtered := True;
  datToOrder.First;

  sList := '';
  while not datToOrder.eof do
  begin
    datToOrder.Edit;
    datToOrder.FieldByName('SentDate').AsDateTime := Now;
    datToOrder.FieldByName('SentBy').AsString := gasBinder.UserID;
    datToOrder.Post;
    sList := sList + datToOrder.FieldByName('ID').AsString+',';
    datToOrder.Next;
  end;

  SaveToOrder;

  datToOrder.First;
  datToOrder.Filtered := False;
  datToOrder.EnableControls;

  sList := sList.TrimRight([',']);

  qryToOrderReport.Close;
  qryToOrderReport.ParamByName('POList').AsString := sList;
  qryToOrderReport.Open();

  if frxToOrder.PrepareReport then frxToOrder.ShowPreparedReport;
  qryToOrderReport.Close;

  datToOrder.Close;
  datToOrder.Open();

  qryPOs.Close;
  qryPOs.Open();
end;

procedure TfrmCabinetPurchaseOrders.btnScheduleClick(Sender: TObject);
begin
  inherited;
  CreateSchedulePDFs;
end;

procedure TfrmCabinetPurchaseOrders.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmCabinetPurchaseOrders.CreateSchedulePDFs;
var
  sFileName, sDate, sPDFPath: String;
begin
  sDate := FormatDateTime('yyyy_mm_dd',Date);
  Screen.Cursor := crHourGlass;

  sPDFPath := TPath.GetDownloadsPath;

  qrySchedule.DisableControls;

  qryScheduleByVendor.Close;
  qryScheduleByVendor.Open();
  while not qryScheduleByVendor.eof do
  begin

    qrySchedule.Close;
    qrySchedule.Open();
    qrySchedule.Filter := 'VendorID = '+ qryScheduleByVendor.FieldByName('VendorID').AsString;
    qrySchedule.Filtered := True;

    while not qrySchedule.eof do
    begin
      sFileName := StringReplace(qrySchedule.FieldByName('Vendor').AsString,' ','',[rfReplaceAll])+'_POSchedule_'+'_'+sDate+'.PDF';

      frxPDFSchedule.FileName := sPDFPath+'\'+sFileName;
      frxPDFSchedule.ShowDialog := False;

      if frxScheduleReport.PrepareReport then frxScheduleReport.Export(frxPDFSchedule);

      qrySchedule.Next;
    end;

    qryScheduleByVendor.Next;
  end;
  qrySchedule.Filtered := False;
  qrySchedule.EnableControls;
  Screen.Cursor := crDefault;
  MessageDlg('Schedule PDFs created.', mtInformation, [mbOK], 0);
end;

function TfrmCabinetPurchaseOrders.EndDateOfQuarter(ADate: TDateTime;
  AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmCabinetPurchaseOrders.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmCabinetPurchaseOrders.FormShow(Sender: TObject);
begin
  inherited;

//  tvPurchaseOrders.DataController.Filter.BeginUpdate;
//  try
//    tvPurchaseOrders.DataController.Filter.Root.Clear;
//    tvPurchaseOrders.DataController.Filter.Root.AddItem(tvPurchaseOrdersClosedDate, foLike, '', 'blank');
//  finally
//    tvPurchaseOrders.DataController.Filter.Active := True;
//    tvPurchaseOrders.DataController.Filter.EndUpdate;
//  end;

  SaveGridToRegistry(tvPurchaseOrders);
  GetData;
end;

procedure TfrmCabinetPurchaseOrders.GetData;
begin
  qryPOS.Close;
  qryPOs.Open;
end;

function TfrmCabinetPurchaseOrders.GetDateQuarterValue(ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  sQtr := '';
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

procedure TfrmCabinetPurchaseOrders.grdPurchaseOrdersActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
begin
  inherited;
  btnOrderPO.Enabled := False;
  btnSchedule.Enabled := False;

  if ALevel = lvToOrder then
  begin
    btnOrderPO.Enabled := True;
    if not(datToOrder.Active) then
    begin
      datToOrder.Close;
      datToOrder.Open();
    end;
  end
  else
  if ALevel = lvPOSchedule then
  begin
    btnSchedule.Enabled := True;
    if not(qrySchedule.Active) then
    begin
      qrySchedule.Close;
      qrySchedule.Open();
    end;
  end;
end;

procedure TfrmCabinetPurchaseOrders.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmCabinetPurchaseOrders.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmCabinetPurchaseOrders.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmCabinetPurchaseOrders.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmCabinetPurchaseOrders.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmCabinetPurchaseOrders.SaveToOrder;
var
  iErrors: integer;
begin
  if datToOrder.State in dsEditModes then datToOrder.Post;
  if datToOrder.ChangeCount > 0 then
  begin
    dmCabinetPurchaseOrders.conMPCS.StartTransaction;
    iErrors := datToOrder.ApplyUpdates;
    if iErrors = 0 then
    begin
      datToOrder.CommitUpdates;
      dmCabinetPurchaseOrders.conMPCS.Commit;
    end
    else
    dmCabinetPurchaseOrders.conMPCS.Rollback;
  end;
end;

function TfrmCabinetPurchaseOrders.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >=  1) and (iMonth <=  3) then Result :=  1
  else
  if (iMonth >=  4) and (iMonth <=  6) then Result :=  4
  else
  if (iMonth >=  7) and (iMonth <=  9) then Result :=  7
  else
  if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

procedure TfrmCabinetPurchaseOrders.tvPOScheduleExpectedReceivedDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sStartValue, sExpectValue: String;
  dtStartValue, dtExpectValue: TDateTime;
  colStart: TcxCustomGridTableItem;
begin
  inherited;
  sStartValue := VarToStr(ARecord.Values[AItem.Index]);
  if Length(sStartValue) > 0 then dtStartValue := StrToDate(sStartValue);

  colStart := (Sender as TcxGridDBTableView).GetColumnByFieldName('Mfg_Start');

  sExpectValue := VarToStr(ARecord.Values[colStart.Index]);
  if Length(sExpectValue) > 0 then dtExpectValue := StrToDate(sExpectValue);

  if dtExpectValue <> dtStartValue then aStyle := dmCabinetPurchaseOrders.styRed;
end;

procedure TfrmCabinetPurchaseOrders.tvPurchaseOrdersCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCabinetPurchaseOrders.tvPurchaseOrdersCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmCabinetPurchaseOrders.tvPurchaseOrdersDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
//  if not(lvActiveEmployees.Visible) then exit;

  if (TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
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
  else
  if (TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdPurchaseOrders.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  end
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmCabinetPurchaseOrders.tvPurchaseOrdersDblClick(Sender: TObject);
var
  iRecordID : integer;
  sHeaderID: String;
  frmCabinetPurchaseOrdersDEF : TfrmCabinetPurchaseOrdersDEF;
begin
  inherited;
  if tvPurchaseOrders.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvPurchaseOrders.Controller.SelectedRecords[0].RecordIndex;
  sHeaderID := VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersHeaderID.Index));

  frmCabinetPurchaseOrdersDEF := TfrmCabinetPurchaseOrdersDEF.Create(self);
  try
    frmCabinetPurchaseOrdersDEF.HeaderID := StrToIntDef(sHeaderID,0);
    frmCabinetPurchaseOrdersDEF.UserID := gasBinder.UserID;
    frmCabinetPurchaseOrdersDEF.ShowModal;
  finally
    frmCabinetPurchaseOrdersDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCabinetPurchaseOrders.tvPurchaseOrdersEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmCabinetPurchaseOrders.tvPurchaseOrdersMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;

  if (Button = mbRight)  then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

procedure TfrmCabinetPurchaseOrders.tvToOrderEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvToOrderOrderThis then AAllow := True;

end;

end.


