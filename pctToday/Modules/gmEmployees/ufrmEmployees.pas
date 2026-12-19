unit ufrmEmployees;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCurrencyEdit,
  cxTextEdit, cxCalendar, cxCheckBox, cxHyperLinkEdit, cxDBLookupComboBox,
  PCTResetGrid, PCTRefreshButton, Vcl.AppEvnts, System.UITypes,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxSpellCheckerCore, dxSpellChecker, PCTExpandAll, PCTCollapseAll, cxDateUtils,
  System.ImageList, Vcl.ImgList, cxImageList, System.DateUtils, cxVariants,
  System.Types, dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu,
  PCTPrint, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, cxGridExportLink, Data.Win.ADODB,
  dxPScxEditorLnks, dxPSTextLnk, dxUIAClasses, dxPScxDBEditorLnks;

type
  TfrmEmployees = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    pnlEmployees: TJvCaptionPanel;
    grdEmployees: TcxGrid;
    dsActive: TDataSource;
    tvActiveEmployees: TcxGridDBTableView;
    lvActiveEmployees: TcxGridLevel;
    tvActiveEmployeesID: TcxGridDBColumn;
    tvActiveEmployeesManagerID: TcxGridDBColumn;
    tvActiveEmployeesPositionID: TcxGridDBColumn;
    tvActiveEmployeesDepartmentID: TcxGridDBColumn;
    tvActiveEmployeesStatusID: TcxGridDBColumn;
    tvActiveEmployeesBadgeNumber: TcxGridDBColumn;
    tvActiveEmployeesFirstName: TcxGridDBColumn;
    tvActiveEmployeesMiddleName: TcxGridDBColumn;
    tvActiveEmployeesLastName: TcxGridDBColumn;
    tvActiveEmployeesHireDate: TcxGridDBColumn;
    tvActiveEmployeesTerminationDate: TcxGridDBColumn;
    tvActiveEmployeesRehireable: TcxGridDBColumn;
    tvActiveEmployeesNotes: TcxGridDBColumn;
    tvActiveEmployeesPhotoFileName: TcxGridDBColumn;
    tvActiveEmployeesPCTUserID: TcxGridDBColumn;
    tvActiveEmployeesTrainingEmployeeID: TcxGridDBColumn;
    tvActiveEmployeesCreatedBy: TcxGridDBColumn;
    tvActiveEmployeesCreatedDate: TcxGridDBColumn;
    tvActiveEmployeesJobTitle: TcxGridDBColumn;
    tvActiveEmployeesDepartment: TcxGridDBColumn;
    tvActiveEmployeesStatus: TcxGridDBColumn;
    tvActiveEmployeesManager: TcxGridDBColumn;
    tvActiveEmployeesFullName: TcxGridDBColumn;
    tvActiveEmployeesAssetCount: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    ypes1: TMenuItem;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnNewEmployee: TToolButton;
    dsNewHires: TDataSource;
    lvNewHires: TcxGridLevel;
    tvNewHires: TcxGridDBTableView;
    tvNewHiresID: TcxGridDBColumn;
    tvNewHiresManagerID: TcxGridDBColumn;
    tvNewHiresPositionID: TcxGridDBColumn;
    tvNewHiresDepartmentID: TcxGridDBColumn;
    tvNewHiresStatusID: TcxGridDBColumn;
    tvNewHiresBadgeNumber: TcxGridDBColumn;
    tvNewHiresFirstName: TcxGridDBColumn;
    tvNewHiresMiddleName: TcxGridDBColumn;
    tvNewHiresLastName: TcxGridDBColumn;
    tvNewHiresHireDate: TcxGridDBColumn;
    tvNewHiresTerminationDate: TcxGridDBColumn;
    tvNewHiresRehireable: TcxGridDBColumn;
    tvNewHiresNotes: TcxGridDBColumn;
    tvNewHiresPhotoFileName: TcxGridDBColumn;
    tvNewHiresPCTUserID: TcxGridDBColumn;
    tvNewHiresTrainingEmployeeID: TcxGridDBColumn;
    tvNewHiresCreatedBy: TcxGridDBColumn;
    tvNewHiresCreatedDate: TcxGridDBColumn;
    tvNewHiresJobTitle: TcxGridDBColumn;
    tvNewHiresDepartment: TcxGridDBColumn;
    tvNewHiresEmployeeStatus: TcxGridDBColumn;
    tvNewHiresManager: TcxGridDBColumn;
    tvNewHiresFullName: TcxGridDBColumn;
    tvNewHiresAssetCount: TcxGridDBColumn;
    tvNewHiresPoints: TcxGridDBColumn;
    tvNewHiresMainDepartmentID: TcxGridDBColumn;
    tvNewHiresMainDepartment: TcxGridDBColumn;
    tvNewHiresGender: TcxGridDBColumn;
    dsTerminations: TDataSource;
    lvTerminations: TcxGridLevel;
    tvTerminations: TcxGridDBTableView;
    tvTerminationsID: TcxGridDBColumn;
    tvTerminationsManagerID: TcxGridDBColumn;
    tvTerminationsPositionID: TcxGridDBColumn;
    tvTerminationsDepartmentID: TcxGridDBColumn;
    tvTerminationsStatusID: TcxGridDBColumn;
    tvTerminationsBadgeNumber: TcxGridDBColumn;
    tvTerminationsFirstName: TcxGridDBColumn;
    tvTerminationsMiddleName: TcxGridDBColumn;
    tvTerminationsLastName: TcxGridDBColumn;
    tvTerminationsHireDate: TcxGridDBColumn;
    tvTerminationsTerminationDate: TcxGridDBColumn;
    tvTerminationsRehireable: TcxGridDBColumn;
    tvTerminationsNotes: TcxGridDBColumn;
    tvTerminationsPhotoFileName: TcxGridDBColumn;
    tvTerminationsPCTUserID: TcxGridDBColumn;
    tvTerminationsTrainingEmployeeID: TcxGridDBColumn;
    tvTerminationsCreatedBy: TcxGridDBColumn;
    tvTerminationsCreatedDate: TcxGridDBColumn;
    tvTerminationsJobTitle: TcxGridDBColumn;
    tvTerminationsDepartment: TcxGridDBColumn;
    tvTerminationsEmployeeStatus: TcxGridDBColumn;
    tvTerminationsManager: TcxGridDBColumn;
    tvTerminationsFullName: TcxGridDBColumn;
    tvTerminationsAssetCount: TcxGridDBColumn;
    Points1: TMenuItem;
    tvActiveEmployeesPoints: TcxGridDBColumn;
    tvTerminationsPoints: TcxGridDBColumn;
    qryActive: TFDQuery;
    qryNewHires: TFDQuery;
    qryTerminations: TFDQuery;
    tvActiveEmployeesGender: TcxGridDBColumn;
    tvTerminationsGender: TcxGridDBColumn;
    tvActiveEmployeesMainDepartment: TcxGridDBColumn;
    tvActiveEmployeesMainDepartmentID: TcxGridDBColumn;
    tvTerminationsMainDepartmentID: TcxGridDBColumn;
    tvTerminationsMainDepartment: TcxGridDBColumn;
    tvActiveEmployeesVerbals: TcxGridDBColumn;
    qryOnLeave: TFDQuery;
    dsOnLeave: TDataSource;
    lvOnLeave: TcxGridLevel;
    tvOnLeave: TcxGridDBTableView;
    tvOnLeaveID: TcxGridDBColumn;
    tvOnLeaveManagerID: TcxGridDBColumn;
    tvOnLeavePositionID: TcxGridDBColumn;
    tvOnLeaveDepartmentID: TcxGridDBColumn;
    tvOnLeaveStatusID: TcxGridDBColumn;
    tvOnLeaveBadgeNumber: TcxGridDBColumn;
    tvOnLeaveFirstName: TcxGridDBColumn;
    tvOnLeaveMiddleName: TcxGridDBColumn;
    tvOnLeaveLastName: TcxGridDBColumn;
    tvOnLeaveHireDate: TcxGridDBColumn;
    tvOnLeaveTerminationDate: TcxGridDBColumn;
    tvOnLeaveRehireable: TcxGridDBColumn;
    tvOnLeaveNotes: TcxGridDBColumn;
    tvOnLeavePhotoFileName: TcxGridDBColumn;
    tvOnLeavePCTUserID: TcxGridDBColumn;
    tvOnLeaveTrainingEmployeeID: TcxGridDBColumn;
    tvOnLeaveCreatedBy: TcxGridDBColumn;
    tvOnLeaveCreatedDate: TcxGridDBColumn;
    tvOnLeaveJobTitle: TcxGridDBColumn;
    tvOnLeaveDepartment: TcxGridDBColumn;
    tvOnLeaveEmployeeStatus: TcxGridDBColumn;
    tvOnLeaveManager: TcxGridDBColumn;
    tvOnLeaveFullName: TcxGridDBColumn;
    tvOnLeaveAssetCount: TcxGridDBColumn;
    tvOnLeavePoints: TcxGridDBColumn;
    tvOnLeaveMainDepartmentID: TcxGridDBColumn;
    tvOnLeaveMainDepartment: TcxGridDBColumn;
    tvOnLeaveGender: TcxGridDBColumn;
    qryAll: TFDQuery;
    dsAll: TDataSource;
    lvAll: TcxGridLevel;
    tvAll: TcxGridDBTableView;
    tvAllID: TcxGridDBColumn;
    tvAllManagerID: TcxGridDBColumn;
    tvAllPositionID: TcxGridDBColumn;
    tvAllDepartmentID: TcxGridDBColumn;
    tvAllStatusID: TcxGridDBColumn;
    tvAllBadgeNumber: TcxGridDBColumn;
    tvAllFirstName: TcxGridDBColumn;
    tvAllMiddleName: TcxGridDBColumn;
    tvAllLastName: TcxGridDBColumn;
    tvAllHireDate: TcxGridDBColumn;
    tvAllTerminationDate: TcxGridDBColumn;
    tvAllRehireable: TcxGridDBColumn;
    tvAllNotes: TcxGridDBColumn;
    tvAllPhotoFileName: TcxGridDBColumn;
    tvAllPCTUserID: TcxGridDBColumn;
    tvAllTrainingEmployeeID: TcxGridDBColumn;
    tvAllCreatedBy: TcxGridDBColumn;
    tvAllCreatedDate: TcxGridDBColumn;
    tvAllJobTitle: TcxGridDBColumn;
    tvAllDepartment: TcxGridDBColumn;
    tvAllEmployeeStatus: TcxGridDBColumn;
    tvAllManager: TcxGridDBColumn;
    tvAllFullName: TcxGridDBColumn;
    tvAllAssetCount: TcxGridDBColumn;
    tvAllPoints: TcxGridDBColumn;
    tvAllMainDepartmentID: TcxGridDBColumn;
    tvAllMainDepartment: TcxGridDBColumn;
    tvAllGender: TcxGridDBColumn;
    dxSpellChecker1: TdxSpellChecker;
    tvActiveEmployeesNotices: TcxGridDBColumn;
    N1: TMenuItem;
    AuxPhoneList1: TMenuItem;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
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
    btnExportToExcel: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPrintPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    tvActiveEmployeesYearsEmployeed: TcxGridDBColumn;
    tvActiveEmployeesMilestone: TcxGridDBColumn;
    tvActiveEmployeesBellSchedule: TcxGridDBColumn;
    tvActiveEmployeesPremiumPayCount: TcxGridDBColumn;
    tvActiveEmployeesAutoInsuranceRequired: TcxGridDBColumn;
    tvActiveEmployeesAutoInsuranceExpireDate: TcxGridDBColumn;
    tvActiveEmployeesAutoLicenseExpireDate: TcxGridDBColumn;
    N2: TMenuItem;
    SeatingChart1: TMenuItem;
    lvPending: TcxGridLevel;
    tvPending: TcxGridDBTableView;
    qryPending: TFDQuery;
    dsPending: TDataSource;
    tvPendingEmployeeID: TcxGridDBColumn;
    tvPendingManagerID: TcxGridDBColumn;
    tvPendingFirstName: TcxGridDBColumn;
    tvPendingLastName: TcxGridDBColumn;
    tvPendingTargetStartDate: TcxGridDBColumn;
    tvPendingJobTitleID: TcxGridDBColumn;
    tvPendingDepartmentID: TcxGridDBColumn;
    tvPendingLocationID: TcxGridDBColumn;
    tvPendingLoggedBy: TcxGridDBColumn;
    tvPendingLoggedDate: TcxGridDBColumn;
    tvPendingSubmittedtoHRBy: TcxGridDBColumn;
    tvPendingSubmittedtoHRDate: TcxGridDBColumn;
    tvPendingJobTitle: TcxGridDBColumn;
    tvPendingDepartment: TcxGridDBColumn;
    tvPendingLocation: TcxGridDBColumn;
    tvPendingNewEmpLoggedBy: TcxGridDBColumn;
    tvPendingNewEmpSubmittedBy: TcxGridDBColumn;
    tvPendingFullName: TcxGridDBColumn;
    tvPendingStage: TcxGridDBColumn;
    tvActiveEmployeesIntermediateDepartment: TcxGridDBColumn;
    tvActiveEmployeesRehireDate: TcxGridDBColumn;
    tvTerminationsTerminationReason: TcxGridDBColumn;
    tvActiveEmployeesReffered: TcxGridDBColumn;
    tvTerminationsTerminationNotes: TcxGridDBColumn;
    tvTerminationsPremiumPayCount: TcxGridDBColumn;
    tvTerminationsYearsWithP: TcxGridDBColumn;
    tvTerminationsMilestone: TcxGridDBColumn;
    N3: TMenuItem;
    N4: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvActiveEmployeesCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvActiveEmployeesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ypes1Click(Sender: TObject);
    procedure tvEmployeesSTATUSStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvActiveEmployeesPhotoFileNameGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnNewEmployeeClick(Sender: TObject);
    procedure tvActiveEmployeesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure grdEmployeesActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvNewHiresCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvTerminationsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure Points1Click(Sender: TObject);
    procedure tvOnLeaveCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvAllCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure AuxPhoneList1Click(Sender: TObject);
    procedure tvActiveEmployeesMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvActiveEmployeesDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvActiveEmployeesCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure btnExportToExcelClick(Sender: TObject);
    procedure SeatingChart1Click(Sender: TObject);
    procedure tvPendingDblClick(Sender: TObject);
    procedure N4Click(Sender: TObject);
  private
    HitColumn: Integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    { Private declarations }
  public
    { Public declarations }
  end;

const
  // grouping constants before Var
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

var
  frmEmployees: TfrmEmployees;

implementation

uses uGasBinder, udmEmployees, ufrmEmployee, ufrmStaticTables, ufrmAssetList,
  uGridOperations, ufrmPoints, ufrmEmployeePoints, ufrmEmployeeVerbals,
  ufrmPhoneListAuxDEF, ufrmHREmployeeSearch, ufrmEmployeePremiumPay, ufrmSeatingChart,
  ufrmEmployeeCallIns;

{$R *.dfm}

procedure TfrmEmployees.AuxPhoneList1Click(Sender: TObject);
var
  frmPhoneListAuxDEF: TfrmPhoneListAuxDEF;
begin
  inherited;
  frmPhoneListAuxDEF := TfrmPhoneListAuxDEF.Create(Self);
  try
    frmPhoneListAuxDEF.ShowModal;
  finally
    frmPhoneListAuxDEF.Release;
  end;
end;

procedure TfrmEmployees.btnExportToExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdEmployees, False, True, True, 'xls');
  end;
end;

procedure TfrmEmployees.btnNewEmployeeClick(Sender: TObject);
var
  frmHREmployeeSearch: TfrmHREmployeeSearch;
begin
  inherited;
  frmHREmployeeSearch := TfrmHREmployeeSearch.Create(Self);
  try
    frmHREmployeeSearch.ShowModal;
  finally
    frmHREmployeeSearch.Release;
    qryActive.Close;
    qryActive.Open();
    qryPending.Close;
    qryPEnding.Open();
  end;
end;

procedure TfrmEmployees.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdEmployees.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

function TfrmEmployees.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmEmployees.FormCreate(Sender: TObject);
begin
  FormRev := '2.2e';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmEmployees.FormShow(Sender: TObject);
var
  sThisYear: String;
begin
  inherited;

  sThisYear := DateToStr(StartOfTheYear(Now));

  tvTerminations.DataController.Filter.BeginUpdate;
  try
    tvTerminations.DataController.Filter.Root.Clear;
    tvTerminations.DataController.Filter.Root.AddItem
          (tvTerminationsTerminationDate, foGreaterEqual, sThisYear, sThisYear);
  finally
    tvTerminations.DataController.Filter.Active := True;
    tvTerminations.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvActiveEmployees);
  SaveGridToRegistry(tvNewHires);
  SaveGridToRegistry(tvTerminations);
  SaveGridToRegistry(tvAll);
  SaveGridToRegistry(tvPending);

  qryActive.Close;
  qryActive.Open;
end;

function TfrmEmployees.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmEmployees.grdEmployeesActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  if ALevel = lvActiveEmployees then
  begin
    if not(qryActive.Active) then
    begin
      qryActive.Close;
      qryActive.Open;
    end;
  end
  else
  if ALevel = lvNewHires then
  begin
    if not(qryNewHires.Active) then
    begin
      qryNewHires.Close;
      qryNewHires.Open;
    end;
  end
  else
  if ALevel = lvOnLeave then
  begin
    if not(qryOnLeave.Active) then
    begin
      qryOnLeave.Close;
      qryOnLeave.Open;
    end;
  end
  else
  if ALevel = lvTerminations then
  begin
    if not(qryTerminations.Active) then
    begin
      qryTerminations.Close;
      qryTerminations.Open;
    end;
  end
  else
  if ALevel = lvAll then
  begin
    if not(qryAll.Active) then
    begin
      qryAll.Close;
      qryAll.Open;
    end;
  end
  else
  if ALevel = lvPending then
  begin
    if not(qryPending.Active) then
    begin
      qryPending.Close;
      qryPending.Open;
    end;
  end;
end;

procedure TfrmEmployees.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdEmployees.ActiveLevel.GridView);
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

procedure TfrmEmployees.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdEmployees.ActiveLevel.GridView);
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

procedure TfrmEmployees.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdEmployees.ActiveLevel.GridView);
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

procedure TfrmEmployees.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdEmployees.ActiveLevel.GridView);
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

procedure TfrmEmployees.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdEmployees.ActiveLevel.GridView);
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

procedure TfrmEmployees.N4Click(Sender: TObject);
var
  frmEmployeeCallIns: TfrmEmployeeCallIns;
begin
  inherited;
  frmEmployeeCallIns := TfrmEmployeeCallIns.Create(Self);
  try
    frmEmployeeCallIns.UserID := gasBinder.UserID;
    frmEmployeeCallIns.ShowModal;
  finally
    frmEmployeeCallIns.Release;
  end;
end;

procedure TfrmEmployees.Points1Click(Sender: TObject);
var
  frmPoints: TfrmPoints;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmPoints := TfrmPoints.Create(Self);
  try
    frmPoints.ShowModal;
  finally
    frmPoints.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmEmployees.SeatingChart1Click(Sender: TObject);
var
  frmSeatingChart: TfrmSeatingChart;
begin
  frmSeatingChart := TfrmSeatingChart.Create(Self);
  try
    frmSeatingChart.ShowModal;
  finally
    frmSeatingChart.Release;
  end;
end;

function TfrmEmployees.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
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

procedure TfrmEmployees.tvActiveEmployeesCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  sID, sEmployeeID, sPCTUser, sBadgeNumber: String;
  frmEmployee : TfrmEmployee;
  frmAssetList: TfrmAssetList;
  frmEmployeePoints: TfrmEmployeePoints;
  frmEmployeeVerbals: TfrmEmployeeVerbals;
  FBookMark : TBookmark;
begin
  inherited;
  if tvActiveEmployees.Controller.SelectedRecordCount < 1 then exit;

  FBookMark := TcxGridDBTableView(grdEmployees.ActiveView).DataController.DataSet.BookMark;
  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
    iRecordID := tvActiveEmployees.Controller.SelectedRecords[0].RecordIndex;

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if AColumn.DataBinding.FieldName = 'AssetCount' then
      begin
        sPCTUser := VarToStr(tvActiveEmployees.DataController.GetValue(iRecordID, tvActiveEmployeesPCTUserID.Index));
        sBadgeNumber := VarToStr(tvActiveEmployees.DataController.GetValue(iRecordID, tvActiveEmployeesBadgeNumber.Index));
        if Length(sPCTUser) > 0 then
        begin
          frmAssetList := TfrmAssetList.Create(Self);
          try
            frmAssetList.UserID := sPCTUser;
            frmAssetList.BadgeNumber := StrToIntDef(sBadgeNumber,0);
            frmAssetList.ShowModal;
          finally
            frmAssetList.Release;
            qryActive.Close;
            qryActive.Open();
          end;
        end
        else
          MessageDlg('No PCT User ID.', mtWarning, [mbOK], 0);
      end
      else
      if AColumn.DataBinding.FieldName = 'Points' then
      begin
        sEmployeeID := VarToStr(tvActiveEmployees.DataController.GetValue(iRecordID, tvActiveEmployeesID.Index));
        frmEmployeePoints := TfrmEmployeePoints.Create(Self);
        try
          frmEmployeePoints.EmployeeID := StrTointDef(sEmployeeID,0);
          frmEmployeePoints.UserID := gasBinder.UserID;
          frmEmployeePoints.ShowModal;
        finally
          frmEmployeePoints.Release;
          qryActive.Close;
          qryActive.Open();
        end;
      end
      else
      if AColumn.DataBinding.FieldName = 'Verbals' then
      begin
        sEmployeeID := VarToStr(tvActiveEmployees.DataController.GetValue(iRecordID, tvActiveEmployeesID.Index));
        frmEmployeeVerbals := TfrmEmployeeVerbals.Create(Self);
        try
          frmEmployeeVerbals.EmployeeID := StrTointDef(sEmployeeID,0);
          frmEmployeeVerbals.UserID := gasBinder.UserID;
          frmEmployeeVerbals.ShowModal;
        finally
          frmEmployeeVerbals.Release;
          qryActive.Close;
          qryActive.Open();
        end;
      end
      else

      if AColumn.DataBinding.FieldName = 'PremiumPayCount' then
      begin
        sEmployeeID := VarToStr(tvActiveEmployees.DataController.GetValue(iRecordID, tvActiveEmployeesID.Index));
        frmEmployeePremiumPay := TfrmEmployeePremiumPay.Create(Self);
        try
          frmEmployeePremiumPay.EmployeeID := StrTointDef(sEmployeeID,0);
          frmEmployeePremiumPay.UserID := gasBinder.UserID;
          frmEmployeePremiumPay.ShowModal;
        finally
          frmEmployeePremiumPay.Release;
          qryActive.Close;
          qryActive.Open();
        end;
      end
      else


      begin
        sID := tvActiveEmployees.DataController.GetValue(iRecordID, tvActiveEmployeesID.Index);
        frmEmployee := TfrmEmployee.Create(Self);
        try
          frmEmployee.EmployeeID := StrToIntDef(sID, -1);
          frmEmployee.UserID := gasBinder.UserID;
          frmEmployee.ShowModal;
        finally
          frmEmployee.Release;
          qryActive.Close;
          qryActive.Open();
          tvActiveEmployees.DataController.Search.Locate(tvActiveEmployeesID.Index, sID)
        end;
      end;
    end;
  finally
    TcxGridDBTableView(grdEmployees.ActiveView).DataController.DataSet.BookMark := FBookMark;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmEmployees.tvActiveEmployeesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmEmployees.tvActiveEmployeesCustomDrawGroupCell(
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

procedure TfrmEmployees.tvActiveEmployeesDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
//  if not(lvActiveEmployees.Visible) then exit;

  if (TcxGridDBTableView(grdEmployees.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdEmployees.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdEmployees.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdEmployees.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdEmployees.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdEmployees.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdEmployees.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdEmployees.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdEmployees.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdEmployees.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdEmployees.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdEmployees.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmEmployees.tvActiveEmployeesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmEmployees.tvActiveEmployeesMouseDown(Sender: TObject;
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

procedure TfrmEmployees.tvActiveEmployeesPhotoFileNameGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

procedure TfrmEmployees.tvAllCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  sID, sPCTUser : String;
  frmEmployee : TfrmEmployee;
  frmAssetList: TfrmAssetList;
begin
  inherited;
  if tvAll.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
    iRecordID := tvAll.Controller.SelectedRecords[0].RecordIndex;

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if AColumn.DataBinding.FieldName = 'AssetCount' then
      begin
        sPCTUser := VarToStr(tvAll.DataController.GetValue(iRecordID, tvAllPCTUserID.Index));
        if Length(sPCTUser) > 0 then
        begin
          frmEmployeePoints := TfrmEmployeePoints.Create(Self);
          frmAssetList := TfrmAssetList.Create(Self);
          try
            frmAssetList.UserID := sPCTUser;
            frmAssetList.ShowModal;
          finally
            frmAssetList.Release;
            qryActive.Close;
            qryActive.Open();
          end;
        end
        else
          MessageDlg('No PCT User ID.', mtWarning, [mbOK], 0);
      end
      else
      begin
        sID := tvAll.DataController.GetValue(iRecordID, tvAllID.Index);
        frmEmployee := TfrmEmployee.Create(Self);
        try
          frmEmployee.EmployeeID := StrToIntDef(sID, -1);
          frmEMployee.UserID := gasBinder.UserID;
          frmEmployee.ShowModal;
        finally
          frmEmployee.Release;
          qryAll.Close;
          qryAll.Open();
          tvAll.DataController.Search.Locate(tvAllID.Index, sID)
        end;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmEmployees.tvEmployeesSTATUSStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(cellValue, 'Terminated')) then
    aStyle := dmEmployees.styRed
  else
  if (ContainsText(cellValue, 'Active')) then
    aStyle := dmEmployees.styLime
  else
  if (ContainsText(cellValue, 'Leave')) then
    aStyle := dmEmployees.styOnLeave;
end;

procedure TfrmEmployees.tvNewHiresCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  sID, sPCTUser : String;
  frmEmployee : TfrmEmployee;
  frmAssetList: TfrmAssetList;
begin
  inherited;
  if tvNewHires.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
    iRecordID := tvNewHires.Controller.SelectedRecords[0].RecordIndex;

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if AColumn.DataBinding.FieldName = 'AssetCount' then
      begin
        sPCTUser := VarToStr(tvNewHires.DataController.GetValue(iRecordID, tvNewHiresPCTUserID.Index));
        if Length(sPCTUser) > 0 then
        begin
          frmEmployeePoints := TfrmEmployeePoints.Create(Self);
          frmAssetList := TfrmAssetList.Create(Self);
          try
            frmAssetList.UserID := sPCTUser;
            frmAssetList.ShowModal;
          finally
            frmAssetList.Release;
            qryActive.Close;
            qryActive.Open();
          end;
        end
        else
          MessageDlg('No PCT User ID.', mtWarning, [mbOK], 0);
      end
      else
      begin
        sID := tvNewHires.DataController.GetValue(iRecordID, tvNewHiresID.Index);
        frmEmployee := TfrmEmployee.Create(Self);
        try
          frmEmployee.EmployeeID := StrToIntDef(sID, -1);
          frmEMployee.UserID := gasBinder.UserID;
          frmEmployee.ShowModal;
        finally
          frmEmployee.Release;
          qryNewHires.Close;
          qryNewHires.Open();
          tvNewHires.DataController.Search.Locate(tvNewHiresID.Index, sID)
        end;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmEmployees.tvOnLeaveCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  sID, sPCTUser : String;
  frmEmployee : TfrmEmployee;
  frmAssetList: TfrmAssetList;
begin
  inherited;
  if tvOnLeave.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
    iRecordID := tvOnLeave.Controller.SelectedRecords[0].RecordIndex;

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if AColumn.DataBinding.FieldName = 'AssetCount' then
      begin
        sPCTUser := VarToStr(tvOnLeave.DataController.GetValue(iRecordID, tvOnLeavePCTUserID.Index));
        if Length(sPCTUser) > 0 then
        begin
          frmEmployeePoints := TfrmEmployeePoints.Create(Self);
          frmAssetList := TfrmAssetList.Create(Self);
          try
            frmAssetList.UserID := sPCTUser;
            frmAssetList.ShowModal;
          finally
            frmAssetList.Release;
            qryActive.Close;
            qryActive.Open();
          end;
        end
        else
          MessageDlg('No PCT User ID.', mtWarning, [mbOK], 0);
      end
      else
      begin
        sID := tvOnLeave.DataController.GetValue(iRecordID, tvOnLeaveID.Index);
        frmEmployee := TfrmEmployee.Create(Self);
        try
          frmEmployee.EmployeeID := StrToIntDef(sID, -1);
          frmEmployee.UserID := gasBinder.UserID;
          frmEmployee.ShowModal;
        finally
          frmEmployee.Release;
          qryOnLeave.Close;
          qryOnLeave.Open();
          tvOnLeave.DataController.Search.Locate(tvOnLeaveID.Index, sID)
        end;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmEmployees.tvPendingDblClick(Sender: TObject);
var
  frmEmployee: TfrmEmployee;
  iRecordID : Integer;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  sEmployeeID: String;
begin
  inherited;
  if tvPending.Controller.SelectedRecordCount < 1 then exit;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  iRecordID := tvPending.Controller.SelectedRecords[0].RecordIndex;

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      sEmployeeID := tvPending.DataController.GetValue(iRecordID, tvPendingEmployeeID.Index);
      frmEmployee := TfrmEmployee.Create(Self);
      try
        frmEmployee.EmployeeID := StrToIntDef(sEmployeeID, -1);
        frmEmployee.UserID := gasBinder.UserID;
        frmEmployee.ShowModal;
      finally
        frmEmployee.Release;
        qryPending.Close;
        qryPending.Open();
      end;
    end;
  end;
end;

procedure TfrmEmployees.tvTerminationsCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  sID, sPCTUser: String;
  frmEmployee : TfrmEmployee;
  frmAssetList: TfrmAssetList;
begin
  inherited;
  if tvTerminations.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
    iRecordID := tvTerminations.Controller.SelectedRecords[0].RecordIndex;

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if AColumn.DataBinding.FieldName = 'AssetCount' then
      begin
        sPCTUser := VarToStr(tvTerminations.DataController.GetValue(iRecordID, tvTerminationsPCTUserID.Index));
        if Length(sPCTUser) > 0 then
        begin
          frmEmployeePoints := TfrmEmployeePoints.Create(Self);
          frmAssetList := TfrmAssetList.Create(Self);
          try
            frmAssetList.UserID := sPCTUser;
            frmAssetList.ShowModal;
          finally
            frmAssetList.Release;
            qryActive.Close;
            qryActive.Open();
          end;
        end
        else
          MessageDlg('No PCT User ID.', mtWarning, [mbOK], 0);
      end
      else
      begin
        sID := tvTerminations.DataController.GetValue(iRecordID, tvTerminationsID.Index);
        frmEmployee := TfrmEmployee.Create(Self);
        try
          frmEmployee.EmployeeID := StrToIntDef(sID, -1);
          frmEMployee.UserID := gasBinder.UserID;
          frmEmployee.ShowModal;
        finally
          frmEmployee.Release;
          qryTerminations.Close;
          qryTerminations.Open();
          tvTerminations.DataController.Search.Locate(tvTerminationsID.Index, sID)
        end;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmEmployees.ypes1Click(Sender: TObject);
var
  frmStaticTables : TfrmStaticTables;
begin
  inherited;
  frmStaticTables := TfrmStaticTables.Create(Self);
  try
    frmStaticTables.ShowModal;
  finally
    frmStaticTables.Release;
  end;
end;

end.

