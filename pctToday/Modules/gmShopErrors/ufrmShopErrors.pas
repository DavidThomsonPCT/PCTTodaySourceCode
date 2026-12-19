unit ufrmShopErrors;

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
  System.Types, cxHyperLinkEdit, cxButtons, System.UITypes;

type
  TfrmShopErrors = class(TPCTSecureForm)
    tvShopErrors: TcxGridDBTableView;
    lvShopErrors: TcxGridLevel;
    grdShopErrors: TcxGrid;
    dsShopErrors: TDataSource;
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
    qryShopErrors: TFDQuery;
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
    tvShopErrorsID: TcxGridDBColumn;
    tvShopErrorsSubmittedBy: TcxGridDBColumn;
    tvShopErrorsSubmittedByName: TcxGridDBColumn;
    tvShopErrorsSubmittedByBadgeNumber: TcxGridDBColumn;
    tvShopErrorsSubmittedDate: TcxGridDBColumn;
    tvShopErrorsSubmittedOn: TcxGridDBColumn;
    tvShopErrorsDepartment: TcxGridDBColumn;
    tvShopErrorsEmployeeName: TcxGridDBColumn;
    tvShopErrorsOtherEmployeeName: TcxGridDBColumn;
    tvShopErrorsEmployeeBadgeNumber: TcxGridDBColumn;
    tvShopErrorsJobNumPart: TcxGridDBColumn;
    tvShopErrorsRoomCabinetNumber: TcxGridDBColumn;
    tvShopErrorsDepartmentError: TcxGridDBColumn;
    tvShopErrorsComments: TcxGridDBColumn;
    tvShopErrorsAttachment1: TcxGridDBColumn;
    tvShopErrorsAttachment2: TcxGridDBColumn;
    tvShopErrorsAttachment3: TcxGridDBColumn;
    tvShopErrorsJobFound: TcxGridDBColumn;
    tvShopErrorsReassignCount: TcxGridDBColumn;
    tvShopErrorsAssignmentCompleteDate: TcxGridDBColumn;
    tvShopErrorsAssignmentCompleteBy: TcxGridDBColumn;
    tvShopErrorsProcessIssueIdentified: TcxGridDBColumn;
    tvShopErrorsProcessIssueLoggedBy: TcxGridDBColumn;
    tvShopErrorsProcessIssueLoggedDate: TcxGridDBColumn;
    tvShopErrorsProcessImprovementImplemented: TcxGridDBColumn;
    tvShopErrorsProcessImprovementLoggedBy: TcxGridDBColumn;
    tvShopErrorsProcessImprovementLoggedDate: TcxGridDBColumn;
    tvShopErrorsStage: TcxGridDBColumn;
    tvShopErrorsCancelledBy: TcxGridDBColumn;
    tvShopErrorsCancelledDate: TcxGridDBColumn;
    tvShopErrorsCancelledReason: TcxGridDBColumn;
    tvShopErrorsSeverityLevel: TcxGridDBColumn;
    btnGetShopErrors: TcxButton;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Modules2: TMenuItem;
    qryShopErrorSalesVendors: TFDQuery;
    dsShopErrorSalesVendors: TDataSource;
    lvSalesandVendorErrors: TcxGridLevel;
    tvSalesandVendorErrors: TcxGridDBTableView;
    tvSalesandVendorErrorsID: TcxGridDBColumn;
    tvSalesandVendorErrorsSubmittedBy: TcxGridDBColumn;
    tvSalesandVendorErrorsSubmittedByName: TcxGridDBColumn;
    tvSalesandVendorErrorsSubmittedByBadgeNumber: TcxGridDBColumn;
    tvSalesandVendorErrorsSubmittedDate: TcxGridDBColumn;
    tvSalesandVendorErrorsSubmittedOn: TcxGridDBColumn;
    tvSalesandVendorErrorsDepartment: TcxGridDBColumn;
    tvSalesandVendorErrorsEmployeeName: TcxGridDBColumn;
    tvSalesandVendorErrorsOtherEmployeeName: TcxGridDBColumn;
    tvSalesandVendorErrorsEmployeeBadgeNumber: TcxGridDBColumn;
    tvSalesandVendorErrorsJobNum: TcxGridDBColumn;
    tvSalesandVendorErrorsRoomCabinetNumber: TcxGridDBColumn;
    tvSalesandVendorErrorsDepartmentError: TcxGridDBColumn;
    tvSalesandVendorErrorsComments: TcxGridDBColumn;
    tvSalesandVendorErrorsAttachment1: TcxGridDBColumn;
    tvSalesandVendorErrorsAttachment2: TcxGridDBColumn;
    tvSalesandVendorErrorsAttachment3: TcxGridDBColumn;
    tvSalesandVendorErrorsJobFound: TcxGridDBColumn;
    tvSalesandVendorErrorsReassignCount: TcxGridDBColumn;
    tvSalesandVendorErrorsAssignmentCompleteDate: TcxGridDBColumn;
    tvSalesandVendorErrorsAssignmentCompleteBy: TcxGridDBColumn;
    tvSalesandVendorErrorsProcessIssueIdentified: TcxGridDBColumn;
    tvSalesandVendorErrorsProcessIssueLoggedBy: TcxGridDBColumn;
    tvSalesandVendorErrorsProcessIssueLoggedDate: TcxGridDBColumn;
    tvSalesandVendorErrorsProcessImprovementImplemented: TcxGridDBColumn;
    tvSalesandVendorErrorsProcessImprovementLoggedBy: TcxGridDBColumn;
    tvSalesandVendorErrorsProcessImprovementLoggedDate: TcxGridDBColumn;
    tvSalesandVendorErrorsStage: TcxGridDBColumn;
    tvSalesandVendorErrorsCancelledBy: TcxGridDBColumn;
    tvSalesandVendorErrorsCancelledDate: TcxGridDBColumn;
    tvSalesandVendorErrorsCancelledReason: TcxGridDBColumn;
    tvSalesandVendorErrorsSeverityLevel: TcxGridDBColumn;
    tvShopErrorsJobNum: TcxGridDBColumn;
    tvShopErrorsPart: TcxGridDBColumn;
    tvShopErrorsDaysLate: TcxGridDBColumn;
    btnEmailAll: TcxButton;
    qryShopDepartments: TFDQuery;
    spSendEmails: TFDStoredProc;
    qryEmailCount: TFDQuery;
    Reports1: TMenuItem;
    ShopErrorsReport1: TMenuItem;
    tvShopErrorsSalesInitial: TcxGridDBColumn;
    lvOutsideServices: TcxGridLevel;
    tvOutsideServices: TcxGridDBTableView;
    tvOutsideServicesID: TcxGridDBColumn;
    tvOutsideServicesSubmittedBy: TcxGridDBColumn;
    tvOutsideServicesSubmittedByName: TcxGridDBColumn;
    tvOutsideServicesSubmittedByBadgeNumber: TcxGridDBColumn;
    tvOutsideServicesSubmittedDate: TcxGridDBColumn;
    tvOutsideServicesSubmittedOn: TcxGridDBColumn;
    tvOutsideServicesDepartment: TcxGridDBColumn;
    tvOutsideServicesEmployeeName: TcxGridDBColumn;
    tvOutsideServicesOtherEmployeeName: TcxGridDBColumn;
    tvOutsideServicesEmployeeBadgeNumber: TcxGridDBColumn;
    tvOutsideServicesJobNum: TcxGridDBColumn;
    tvOutsideServicesRoomCabinetNumber: TcxGridDBColumn;
    tvOutsideServicesDepartmentError: TcxGridDBColumn;
    tvOutsideServicesComments: TcxGridDBColumn;
    tvOutsideServicesAttachment1: TcxGridDBColumn;
    tvOutsideServicesAttachment2: TcxGridDBColumn;
    tvOutsideServicesAttachment3: TcxGridDBColumn;
    tvOutsideServicesJobFound: TcxGridDBColumn;
    tvOutsideServicesReassignCount: TcxGridDBColumn;
    tvOutsideServicesAssignmentCompleteDate: TcxGridDBColumn;
    tvOutsideServicesAssignmentCompleteBy: TcxGridDBColumn;
    tvOutsideServicesProcessIssueIdentified: TcxGridDBColumn;
    tvOutsideServicesProcessIssueLoggedBy: TcxGridDBColumn;
    tvOutsideServicesProcessIssueLoggedDate: TcxGridDBColumn;
    tvOutsideServicesProcessImprovementImplemented: TcxGridDBColumn;
    tvOutsideServicesProcessImprovementLoggedBy: TcxGridDBColumn;
    tvOutsideServicesProcessImprovementLoggedDate: TcxGridDBColumn;
    tvOutsideServicesStage: TcxGridDBColumn;
    tvOutsideServicesCancelledBy: TcxGridDBColumn;
    tvOutsideServicesCancelledDate: TcxGridDBColumn;
    tvOutsideServicesCancelledReason: TcxGridDBColumn;
    tvOutsideServicesSeverityLevel: TcxGridDBColumn;
    qryOutsideServices: TFDQuery;
    dsOutsideServices: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvShopErrorsDblClick(Sender: TObject);
    procedure tvShopErrorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvShopErrorsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvShopErrorsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvShopErrorsCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvShopErrorsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvShopErrorsJobNumStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnGetShopErrorsClick(Sender: TObject);
    procedure Modules2Click(Sender: TObject);
    procedure tvSalesandVendorErrorsDblClick(Sender: TObject);
    procedure tvShopErrorsSubmittedDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnEmailAllClick(Sender: TObject);
    procedure ShopErrorsReport1Click(Sender: TObject);
    procedure tvShopErrorsAttachment1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvSalesandVendorErrorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvOutsideServicesDblClick(Sender: TObject);
    procedure tvOutsideServicesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure grdShopErrorsActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
  private
    HitColumn: Integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure LaunchReports(const sFile: string); overload;
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

  const
    cGroupByWeek = 1;
    cGroupByMonth = 2;
    cGroupByQuarter = 3;
    cGroupByYear = 4;
    AttachmentPath = '\\pct-fs1\PCT Public Share\Manufacturing Shared\Error Tracking Grid & X-Training Forms\Employee Error Tracking Attachments\';

var
  frmShopErrors: TfrmShopErrors;

implementation

uses uGasBinder, ufrmShopErrorsDEF, uGridOperations, udmShopErrors, uExecuteApp,
  ufrmDepartmentEmails;

{$R *.dfm}

procedure TfrmShopErrors.btnEmailAllClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Send Emails?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
//    qryEmailCount.Close;
//    qryEmailCount.Open();
//    MessageDlg('Sending 298 emails...', mtInformation, [mbOK], 0);
    qryShopDepartments.Close;
    qryShopDepartments.Open();
    while not qryShopDepartments.eof do
    begin
      spSendEmails.ParamByName('@DEPARTMENT').AsString := qryShopDepartments.FieldByName('Department').AsString;
      spSendEmails.ExecProc;
      qryShopDepartments.Next;
    end;
    qryShopDepartments.Close;
    MessageDlg('Emails Sent.', mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmShopErrors.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdShopErrors, False, True, True, 'xls');
  end;
end;

procedure TfrmShopErrors.btnGetShopErrorsClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmGetShopErrors.exe');
  GetData;
end;

procedure TfrmShopErrors.btnNewClick(Sender: TObject);
var
  frmShopErrorsDEF : TfrmShopErrorsDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmShopErrorsDEF := TfrmShopErrorsDEF.Create(self);
  try
    frmShopErrorsDEF.ID := 0;
    frmShopErrorsDEF.UserID := gasBinder.UserID;
    frmShopErrorsDEF.ShowModal;
  finally
    frmShopErrorsDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmShopErrors.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

function TfrmShopErrors.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmShopErrors.FormCreate(Sender: TObject);
begin
  FormRev := '1.0t';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmShopErrors.FormShow(Sender: TObject);
begin
  inherited;

  tvShopErrors.DataController.Filter.BeginUpdate;
  try
    tvShopErrors.DataController.Filter.Root.Clear;
    tvShopErrors.DataController.Filter.Root.AddItem(tvShopErrorsCancelledDate, foLike, '', 'blank');
  finally
    tvShopErrors.DataController.Filter.Active := True;
    tvShopErrors.DataController.Filter.EndUpdate;
  end;

  tvSalesandVendorErrors.DataController.Filter.BeginUpdate;
  try
    tvSalesandVendorErrors.DataController.Filter.Root.Clear;
    tvSalesandVendorErrors.DataController.Filter.Root.AddItem(tvSalesandVendorErrorsCancelledDate, foLike, '', 'blank');
  finally
    tvSalesandVendorErrors.DataController.Filter.Active := True;
    tvSalesandVendorErrors.DataController.Filter.EndUpdate;
  end;

  tvOutsideServices.DataController.Filter.BeginUpdate;
  try
    tvOutsideServices.DataController.Filter.Root.Clear;
    tvOutsideServices.DataController.Filter.Root.AddItem(tvOutsideServicesCancelledDate, foLike, '', 'blank');
  finally
    tvOutsideServices.DataController.Filter.Active := True;
    tvOutsideServices.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvShopErrors);
  SaveGridToRegistry(tvSalesandVendorErrors);
  SaveGridToRegistry(tvOutsideServices);

  qryShopErrors.Close;
  qryShopErrors.Open();
  tvShopErrors.DataController.Groups.FullExpand;
end;

procedure TfrmShopErrors.GetData;
begin
  qryShopErrors.Close;
  qryShopErrorSalesVendors.CLose;
  qryOutsideServices.Close;

  if grdShopErrors.ActiveLevel = lvShopErrors then
  begin
    if not(qryShopErrors.Active) then
    begin
      qryShopErrors.Close;
      qryShopErrors.Open();
      tvShopErrors.DataController.Groups.FullExpand;
    end;
  end
  else
  if grdShopErrors.ActiveLevel = lvSalesandVendorErrors then
  begin
    if not(qryShopErrorSalesVendors.Active) then
    begin
      qryShopErrorSalesVendors.Close;
      qryShopErrorSalesVendors.Open();
      tvSalesandVendorErrors.DataController.Groups.FullExpand;
    end;
  end
  else
  if grdShopErrors.ActiveLevel = lvOutsideServices then
  begin
    if not(qryOutsideServices.Active) then
    begin
      qryOutsideServices.Close;
      qryOutsideServices.Open();
      tvOutsideServices.DataController.Groups.FullExpand;
    end;
  end
end;

function TfrmShopErrors.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmShopErrors.grdShopErrorsActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  if ALevel = lvShopErrors then
  begin
    if not(qryShopErrors.Active) then
    begin
      qryShopErrors.Close;
      qryShopErrors.Open();
      tvShopErrors.DataController.Groups.FullExpand;
    end;
  end
  else
  if ALevel = lvSalesandVendorErrors then
  begin
    if not(qryShopErrorSalesVendors.Active) then
    begin
      qryShopErrorSalesVendors.Close;
      qryShopErrorSalesVendors.Open();
      tvSalesandVendorErrors.DataController.Groups.FullExpand;
    end;
  end
  else
  if ALevel = lvOutsideServices then
  begin
    if not(qryOutsideServices.Active) then
    begin
      qryOutsideServices.Close;
      qryOutsideServices.Open();
      tvOutsideServices.DataController.Groups.FullExpand;
    end;
  end
end;

procedure TfrmShopErrors.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView);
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

procedure TfrmShopErrors.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView);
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

procedure TfrmShopErrors.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView);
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

procedure TfrmShopErrors.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView);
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

procedure TfrmShopErrors.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView);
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

procedure TfrmShopErrors.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmShopErrors.Modules2Click(Sender: TObject);
var
  frmDepartmentEmails: TfrmDepartmentEmails;
begin
  inherited;
  frmDepartmentEmails := TfrmDepartmentEmails.Create(Self);
  try
    frmDepartmentEmails.ShowModal
  finally
    frmDepartmentEmails.Release;
  end;
end;

procedure TfrmShopErrors.ShopErrorsReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmShopErrorsReport.exe');
end;

function TfrmShopErrors.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
  if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
  if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
  if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

procedure TfrmShopErrors.tvOutsideServicesDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmShopErrorsDEF : TfrmShopErrorsDEF;
begin
  inherited;
  if tvOutsideServices.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvOutsideServices.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvOutsideServices.DataController.GetValue(iRecordID, tvOutsideServicesID.Index));

  frmShopErrorsDEF := TfrmShopErrorsDEF.Create(self);
  try
    frmShopErrorsDEF.ID := StrToIntDef(sID,0);
    frmShopErrorsDEF.UserID := gasBinder.UserID;
    frmShopErrorsDEF.ShowModal;
  finally
    frmShopErrorsDEF.Release;

    qryOutsideServices.Close;
    qryOutsideServices.Open();

    tvOutsideServices.DataController.Groups.FullExpand;
    tvOutsideServices.DataController.Search.Locate(tvOutsideServicesID.Index, sID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmShopErrors.tvOutsideServicesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvOutsideServicesAttachment1) or
      (AItem = tvOutsideServicesAttachment2) or
       (AItem = tvOutsideServicesAttachment3) then
    AAllow := True;
end;

procedure TfrmShopErrors.tvSalesandVendorErrorsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmShopErrorsDEF : TfrmShopErrorsDEF;
begin
  inherited;
  if tvSalesandVendorErrors.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvSalesandVendorErrors.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvSalesandVendorErrors.DataController.GetValue(iRecordID, tvSalesandVendorErrorsID.Index));

  frmShopErrorsDEF := TfrmShopErrorsDEF.Create(self);
  try
    frmShopErrorsDEF.ID := StrToIntDef(sID,0);
    frmShopErrorsDEF.UserID := gasBinder.UserID;
    frmShopErrorsDEF.ShowModal;
  finally
    frmShopErrorsDEF.Release;

    qryShopErrorSalesVendors.Close;
    qryShopErrorSalesVendors.Open();

    tvSalesandVendorErrors.DataController.Search.Locate(tvSalesandVendorErrorsID.Index, sID);
    tvSalesandVendorErrors.DataController.Groups.FullExpand;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmShopErrors.tvSalesandVendorErrorsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvSalesandVendorErrorsAttachment1) or
      (AItem = tvSalesandVendorErrorsAttachment2) or
       (AItem = tvSalesandVendorErrorsAttachment3) then
    AAllow := True;
end;

procedure TfrmShopErrors.tvShopErrorsAttachment1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if Length(AText) > 0 then AText := ExtractFileName(AText);
end;

procedure TfrmShopErrors.tvShopErrorsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmShopErrors.tvShopErrorsCustomDrawGroupCell(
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

procedure TfrmShopErrors.tvShopErrorsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
//  if not(lvActiveEmployees.Visible) then exit;

  if (TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdShopErrors.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmShopErrors.tvShopErrorsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmShopErrorsDEF : TfrmShopErrorsDEF;
begin
  inherited;
  if tvShopErrors.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvShopErrors.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvShopErrors.DataController.GetValue(iRecordID, tvShopErrorsID.Index));

  frmShopErrorsDEF := TfrmShopErrorsDEF.Create(self);
  try
    frmShopErrorsDEF.ID := StrToIntDef(sID,0);
    frmShopErrorsDEF.UserID := gasBinder.UserID;
    frmShopErrorsDEF.ShowModal;
  finally
    frmShopErrorsDEF.Release;

    qryShopErrors.Close;
    qryShopErrors.Open();
    tvShopErrors.DataController.Groups.FullExpand;

    tvShopErrors.DataController.Search.Locate(tvShopErrorsID.Index, sID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmShopErrors.tvShopErrorsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvShopErrorsAttachment1) or
      (AItem = tvShopErrorsAttachment2) or
       (AItem = tvShopErrorsAttachment3) then
    AAllow := True;
end;

procedure TfrmShopErrors.tvShopErrorsJobNumStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ContractrRep: String;
  AppRep: String;
begin
  inherited;
  AppRep := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobFound');
  ContractrRep := VarToStr(ARecord.Values[Column.Index]);

  if (ContractrRep = 'Red') then aStyle := dmShopErrors.styNotFound;
end;

procedure TfrmShopErrors.tvShopErrorsMouseDown(Sender: TObject;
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

procedure TfrmShopErrors.tvShopErrorsSubmittedDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  LateDays: integer;
begin
  inherited;
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('DaysLate');
  LateDays := StrToIntDef(VarToStr(ARecord.Values[Column.Index]),0);

  if LateDays > 2 then aStyle := dmShopErrors.styLate;

end;

end.


