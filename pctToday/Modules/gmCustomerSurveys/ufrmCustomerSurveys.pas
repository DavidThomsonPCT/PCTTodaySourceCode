unit ufrmCustomerSurveys;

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
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridExportLink, cxHyperLinkEdit,
  cxDateUtils, System.DateUtils, System.Types, System.UITypes, dxUIAClasses;

type
  TfrmCustomerSurveys = class(TPCTSecureForm)
    tvSurveys: TcxGridDBTableView;
    lvSurveys: TcxGridLevel;
    grdSurveys: TcxGrid;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    pnlToolBar: TPanel;
    tbToolBar: TToolBar;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    Separator1: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    Separator2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    Separator3: TToolButton;
    btnExportToExcel: TToolButton;
    pmPeriod: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    dsSurveys: TDataSource;
    qrySurveys: TFDQuery;
    tvSurveysID: TcxGridDBColumn;
    tvSurveysJobID: TcxGridDBColumn;
    tvSurveysJobNum: TcxGridDBColumn;
    tvSurveysPart: TcxGridDBColumn;
    tvSurveysSalesClass: TcxGridDBColumn;
    tvSurveysContractor: TcxGridDBColumn;
    tvSurveysJobName: TcxGridDBColumn;
    tvSurveysJobLocation: TcxGridDBColumn;
    tvSurveysCabSalesRep: TcxGridDBColumn;
    tvSurveysFinalizedAmount: TcxGridDBColumn;
    tvSurveysFinalizedFootage: TcxGridDBColumn;
    tvSurveysInstall: TcxGridDBColumn;
    tvSurveysCommittedDate: TcxGridDBColumn;
    tvSurveysSiteReadyDate: TcxGridDBColumn;
    tvSurveysFinalizedDate: TcxGridDBColumn;
    tvSurveysShipped: TcxGridDBColumn;
    tvSurveysInstallComplete: TcxGridDBColumn;
    tvSurveysMailedDate: TcxGridDBColumn;
    tvSurveysNextFollowup: TcxGridDBColumn;
    tvSurveysFormLink: TcxGridDBColumn;
    tvSurveysScore: TcxGridDBColumn;
    tvSurveysCloseDetail: TcxGridDBColumn;
    qryIsAdmin: TFDQuery;
    tvSurveysStage: TcxGridDBColumn;
    tvSurveysEmailedBy: TcxGridDBColumn;
    tvSurveysEmailedDate: TcxGridDBColumn;
    tvSurveysCalledBy: TcxGridDBColumn;
    tvSurveysCalledDate: TcxGridDBColumn;
    tvSurveysTextBy: TcxGridDBColumn;
    tvSurveysTextDate: TcxGridDBColumn;
    tvSurveysCompleteBy: TcxGridDBColumn;
    tvSurveysCompleteDate: TcxGridDBColumn;
    tvSurveysCloseBy: TcxGridDBColumn;
    tvSurveysCloseDate: TcxGridDBColumn;
    btnUpdateLink: TButton;
    updFormLink: TFDCommand;
    tvSurveysFinish_Type: TcxGridDBColumn;
    tvSurveysWood_Type: TcxGridDBColumn;
    tvSurveysApplianceStage: TcxGridDBColumn;
    tvSurveysApplianceInstallCompleteDate: TcxGridDBColumn;
    tvSurveysCounterTopStage: TcxGridDBColumn;
    tvSurveysCounterTopInstallCompleteDate: TcxGridDBColumn;
    tvSurveysTileStage: TcxGridDBColumn;
    tvSurveysTileInstallCompleteDate: TcxGridDBColumn;
    tvSurveysWoodStage: TcxGridDBColumn;
    tvSurveysWoodInstallCompleteDate: TcxGridDBColumn;
    tvSurveysCarpetStage: TcxGridDBColumn;
    tvSurveysCarpetInstallCompleteDate: TcxGridDBColumn;
    tvSurveysWindowStage: TcxGridDBColumn;
    tvSurveysWindowInstallCompleteDate: TcxGridDBColumn;
    tvSurveysWOCount: TcxGridDBColumn;
    tvSurveysWOCompleted: TcxGridDBColumn;
    tvSurveysWOCompleteDate: TcxGridDBColumn;
    qrySurveysAll: TFDQuery;
    ToolButton1: TToolButton;
    btnAllSurveys: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure btnExportToExcelClick(Sender: TObject);
    procedure tvSurveysFormLinkGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure tvSurveysEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSurveysCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvSurveysCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvSurveysDblClick(Sender: TObject);
    procedure tvSurveysMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormShow(Sender: TObject);
    procedure btnUpdateLinkClick(Sender: TObject);
    procedure btnAllSurveysClick(Sender: TObject);
  private
    { Private declarations }
    HitColumn: Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function IsAdmin(const aUserID: String): boolean;
    procedure GetFormLinks;
  public
    { Public declarations }
  end;

var
  frmCustomerSurveys: TfrmCustomerSurveys;

const
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

implementation

uses udmCustomerSurveys, uGasBinder, ufrmCustomerSurveyDEF, uGridOperations;

{$R *.dfm}

procedure TfrmCustomerSurveys.btnAllSurveysClick(Sender: TObject);
begin
  inherited;
  if btnAllSurveys.Down then
  begin
    if not(qrySurveysAll.Active) then qrySurveysAll.Open();
    dsSurveys.DataSet := qrySurveysAll;
  end
  else
    dsSurveys.DataSet := qrySurveys;
end;

procedure TfrmCustomerSurveys.btnExportToExcelClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdSurveys, False, True, True, 'xls');
  end;
end;

procedure TfrmCustomerSurveys.btnUpdateLinkClick(Sender: TObject);
begin
  inherited;
  GetFormLinks;
end;

function TfrmCustomerSurveys.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmCustomerSurveys.FormCreate(Sender: TObject);
begin
  FormRev := '1.0l';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmCustomerSurveys.FormShow(Sender: TObject);
var
  fci1 : TcxFilterCriteriaItemList;
begin
  inherited;
  GetFormLinks;

  qrySurveys.Close;
  qrySurveys.Open;

  with tvSurveys.DataController.Filter do
  begin
    BeginUpdate;
    try
      Active := False;
      Root.Clear;
      fci1 := Root.AddItemList(fboOR);
      fci1.AddItem(tvSurveysInstallComplete, foLessEqual, Date-14, 'Two Weeks Ago');
      fci1.AddItem(tvSurveysMailedDate, foNotEqual, NULL, 'Blank');
      fci1 := Root.AddItemList(fboAND);
      fci1.AddItem(tvSurveysStage, foNotEqual, '6 - Complete', 'Complete');
      fci1.AddItem(tvSurveysStage, foNotEqual, '7 - Closed', 'Closed');
    finally
      Active := True;
      EndUpdate;
    end;
  end;
  btnExpandAll.Click;
  SaveGridtoRegistry(tvSurveys);
end;

function TfrmCustomerSurveys.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmCustomerSurveys.GetFormLinks;
var
  iRow, iID: integer;
  sFormLink: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  with tvSurveys.DataController do
  begin
    for iRow := 0 to FilteredRecordCount - 1 do
    begin
      if Length(DisplayTexts[FilteredRecordIndex[iRow], 0]) = 0 then continue;
      if Length(DisplayTexts[FilteredRecordIndex[iRow], 29]) > 0 then continue;
      sFormLink := dmCustomerSurveys.SurveyDoc(StrToIntDef(VarToStr(DisplayTexts[FilteredRecordIndex[iRow], 2]),0));
      iID := StrToIntDef(VarToStr(DisplayTexts[FilteredRecordIndex[iRow], 0]),0);
      if Length(sFormLink) > 0 then
      begin
        updFormLink.ParamByName('ID').AsInteger := iID;
        updFormLink.ParamByName('FormLink').AsString := sFormLink;
        updFormLink.Execute();
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

function TfrmCustomerSurveys.IsAdmin(const aUserID: String): boolean;
begin
  Result := False;
  qryIsAdmin.Close;
  qryIsAdmin.ParamByName('UserID').Value := aUserID;
  qryIsAdmin.Open;

  if qryIsAdmin.RecordCount = 1 then
    Result := qryIsAdmin.FieldByName('AllowSurveys').AsBoolean;
end;

function TfrmCustomerSurveys.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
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

procedure TfrmCustomerSurveys.tvSurveysCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomerSurveys.tvSurveysCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else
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

procedure TfrmCustomerSurveys.tvSurveysDblClick(Sender: TObject);
var
  RecordID: Integer;
  sJobID: String;
  frmCustomerSurveyDEF: TfrmCustomerSurveyDEF;
begin
  inherited;

//  if tvSurveys.DataController.FocusedRecordIndex = -1 then
//  begin
//    MessageDlg('Please select a record.', mtError, [mbOK], 0);
//    exit;
//  end;
  if tvSurveys.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  RecordID := tvSurveys.Controller.SelectedRecords[0].RecordIndex;
  sJobID   := VarToStr(tvSurveys.DataController.GetValue(RecordID, tvSurveysJobID.Index));

  frmCustomerSurveyDEF := TfrmCustomerSurveyDEF.Create(Self);
  try
    frmCustomerSurveyDEF.JobID := StrToIntDef(sJobID,0);
    frmCustomerSurveyDEF.UserID := gasBinder.UserID;
    frmCustomerSurveyDEF.IsAdmin := IsAdmin(gasBinder.UserID);
    frmCustomerSurveyDEF.ShowModal;
  finally
    frmCustomerSurveyDEF.Release;
    btnRefresh.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmCustomerSurveys.tvSurveysEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvSurveysFormLink then AAllow := True;
end;

procedure TfrmCustomerSurveys.tvSurveysFormLinkGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if AText <> '' then AText := ExtractFilename(AText);
end;

procedure TfrmCustomerSurveys.tvSurveysMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight) then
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
      end
    end;
  end;
end;

end.


