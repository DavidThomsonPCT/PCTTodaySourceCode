unit ufrmTimeCards;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, uPCTSecureForm,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  Data.DB, cxDBData, cxTextEdit, cxCalendar, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Data.Win.ADODB, cxBlobEdit, cxCurrencyEdit, cxTimeEdit, cxContainer,
  Vcl.ComCtrls, dxCore, cxDateUtils, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls,
  DateUtils, PCTExpandAll, PCTCollapseAll, PCTResetGrid, PCTRefreshButton,
  Vcl.ToolWin, cxCheckBox, cxGridExportLink, Vcl.Menus, ShellAPI,
  dxScrollbarAnnotations, cxImageComboBox, dxBarBuiltInMenu,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxUIAClasses;

type
  TfrmTimeCards = class(TPCTSecureForm)
    Panel1: TPanel;
    Panel2: TPanel;
    grdJobHours: TcxGrid;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshData: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    btnExporttoExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    lvTimecardSummary: TcxGridLevel;
    tvTimecardSummary: TcxGridDBTableView;
    qryTimecardSummary: TADODataSet;
    dsTimecardSummary: TDataSource;
    MainMenu: TMainMenu;
    Report1: TMenuItem;
    NoSubmissions1: TMenuItem;
    ToolButton6: TToolButton;
    btnWeeklyReport: TToolButton;
    TotalSubmittedHours1: TMenuItem;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnGetTimeCards: TButton;
    tvTimecardSummaryInstallerName: TcxGridDBColumn;
    tvTimecardSummaryEmployeeID: TcxGridDBColumn;
    tvTimecardSummaryDateStartTime: TcxGridDBColumn;
    tvTimecardSummaryInstallHours: TcxGridDBColumn;
    tvTimecardSummaryFixInstallHours: TcxGridDBColumn;
    tvTimecardSummaryWorkOrderHours: TcxGridDBColumn;
    tvTimecardSummaryDeliveryHours: TcxGridDBColumn;
    tvTimecardSummaryTotalHours: TcxGridDBColumn;
    ToolButton3: TToolButton;
    btnNewTimeCard: TToolButton;
    Modules1: TMenuItem;
    FindNameinEmployees1: TMenuItem;
    tvTimecardSummaryPrevailingWageJob: TcxGridDBColumn;
    N1: TMenuItem;
    PayrollReport1: TMenuItem;
    Aliases1: TMenuItem;
    lvJobSummary: TcxGridLevel;
    tvJobSummary: TcxGridDBTableView;
    qryJobSummary: TADODataSet;
    dsJobSummary: TDataSource;
    tvJobSummaryJobNum: TcxGridDBColumn;
    tvJobSummaryInstallHours: TcxGridDBColumn;
    tvJobSummaryFixInstallHours: TcxGridDBColumn;
    tvJobSummaryWorkOrderHours: TcxGridDBColumn;
    tvJobSummaryDeliveryHours: TcxGridDBColumn;
    tvJobSummaryTotalHours: TcxGridDBColumn;
    tvJobSummaryJob_Name: TcxGridDBColumn;
    tvJobSummaryJob_Location: TcxGridDBColumn;
    tvJobSummaryContractor: TcxGridDBColumn;
    tvJobSummarySales_Initial: TcxGridDBColumn;
    tvJobSummaryLFSizeFinalGross: TcxGridDBColumn;
    tvJobSummaryTotalInstallHours: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvJobSummaryShipped: TcxGridDBColumn;
    tvJobSummaryInstallCrew: TcxGridDBColumn;
    tvTimecardSummaryTouchUpDetailHours: TcxGridDBColumn;
    tvTimecardSummaryFieldMeasureHours: TcxGridDBColumn;
    tvJobSummaryTouchUpDetailHours: TcxGridDBColumn;
    tvJobSummaryFieldMeasureHours: TcxGridDBColumn;
    deFrom: TDateTimePicker;
    deTo: TDateTimePicker;
    tvJobSummaryJobNumPart: TcxGridDBColumn;
    tvTimecardSummaryTileFloorHours: TcxGridDBColumn;
    cmdFixBadgeNumber: TADOCommand;
    tvJobSummaryPart: TcxGridDBColumn;
    lvDetails: TcxGridLevel;
    tvDetails: TcxGridDBTableView;
    qryDetails: TADODataSet;
    dsDetails: TDataSource;
    tvDetailsID: TcxGridDBColumn;
    tvDetailsSubmittedBy: TcxGridDBColumn;
    tvDetailsInstallerName: TcxGridDBColumn;
    tvDetailsEmployeeBadgeNumber: TcxGridDBColumn;
    tvDetailsJobNum: TcxGridDBColumn;
    tvDetailsPart: TcxGridDBColumn;
    tvDetailsDateWorked: TcxGridDBColumn;
    tvDetailsInstallHours: TcxGridDBColumn;
    tvDetailsFixInstallHours: TcxGridDBColumn;
    tvDetailsWorkOrderHours: TcxGridDBColumn;
    tvDetailsDeliveryHours: TcxGridDBColumn;
    tvDetailsTouchUpDetailHours: TcxGridDBColumn;
    tvDetailsFieldMeasureHours: TcxGridDBColumn;
    tvDetailsTileFloorHours: TcxGridDBColumn;
    tvDetailsTotalHours: TcxGridDBColumn;
    tvDetailsPrevailingWageJob: TcxGridDBColumn;
    tvDetailsJobFound: TcxGridDBColumn;
    InstallTimecardsReport1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExporttoExcelClick(Sender: TObject);
    procedure NoSubmissions1Click(Sender: TObject);
    procedure btnWeeklyReportClick(Sender: TObject);
    procedure TotalSubmittedHours1Click(Sender: TObject);
    procedure btnGetTimeCardsClick(Sender: TObject);
    procedure tvTimecardSummaryDblClick(Sender: TObject);
    procedure btnNewTimeCardClick(Sender: TObject);
    procedure FindNameinEmployees1Click(Sender: TObject);
    procedure PayrollReport1Click(Sender: TObject);
    procedure Aliases1Click(Sender: TObject);
    procedure tvTimecardSummaryEmployeeIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure deFromCloseUp(Sender: TObject);
    procedure deFromKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdJobHoursActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvDetailsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvDetailsDblClick(Sender: TObject);
    procedure InstallTimecardsReport1Click(Sender: TObject);
  private
    { Private declarations }
    procedure TimeCards(const aDateFrom, aDateTo: TDateTime); overload;
    procedure LaunchReports(const sFile: string); overload;
  public
    { Public declarations }
  end;

var
  frmTimeCards: TfrmTimeCards;

implementation

{$R *.dfm}

uses udmTimeCards, uGridOperations, ufrmTimeCardsDEF,
  ugasBinder, ufrmNoTimeCardSubmissions, uExecuteApp,
  ufrmTotalSubmittedHours, ufrmFindEmployee, ufrmPayrollReport,
  ufrmEmployeeAliasNames, ufrmInstallTimecardsReport;

procedure TfrmTimeCards.Aliases1Click(Sender: TObject);
var
  frmEmployeeAliasNames: TfrmEmployeeAliasNames;
begin
  inherited;
  frmEmployeeAliasNames := TfrmEmployeeAliasNames.Create(Self);
  try
    frmEmployeeAliasNames.ShowModal;
  finally
    frmEmployeeAliasNames.Release;
    btnRefreshData.Click;
  end;
end;

procedure TfrmTimeCards.btnExporttoExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xlsx)|*.XLSX';
  if SaveDialog1.Execute then
    ExportGridToXLSX(SaveDialog1.FileName, grdJobHours, False, True, True, 'xlsx');
end;

procedure TfrmTimeCards.btnWeeklyReportClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmTimeCardsWeeklyReport.exe');
end;

procedure TfrmTimeCards.btnGetTimeCardsClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmGetTimeCards.exe');
  qryDetails.Close;
  qryDetails.Open;
  qryTimecardSummary.Close;
  qryTimecardSummary.Open;
  qryJobSummary.Close;
  qryJobSummary.Open;
end;

procedure TfrmTimeCards.deFromCloseUp(Sender: TObject);
begin
  inherited;
  TimeCards(deFrom.Date, deTo.Date);
end;

procedure TfrmTimeCards.deFromKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then TimeCards(deFrom.Date, deTo.Date);
end;

procedure TfrmTimeCards.FindNameinEmployees1Click(Sender: TObject);
var
  frmFindEmployee: TfrmFindEmployee;
begin
  inherited;
  frmFindEmployee := TfrmFindEmployee.Create(Self);
  try
    frmFindEmployee.ShowModal;
  finally
    frmFindEmployee.Release;
  end;
end;

procedure TfrmTimeCards.FormCreate(Sender: TObject);
begin
  FormRev := '1.2t';
  inherited;
end;

procedure TfrmTimeCards.FormShow(Sender: TObject);
var
  defDate: TDateTime;
begin
  cmdFixBadgeNumber.Execute;

  defDate := Date - 1;
  deFrom.Date := defDate;
  deTo.Date := defDate + 1;

  TimeCards(deFrom.Date, deTo.Date);

  SaveGridToRegistry(tvTimecardSummary);
  SaveGridToRegistry(tvJobSummary);
end;

procedure TfrmTimeCards.grdJobHoursActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  TimeCards(deFrom.Date, deTo.Date);
end;

procedure TfrmTimeCards.InstallTimecardsReport1Click(Sender: TObject);
var
  frmInstallTimecardsReport: TfrmInstallTimecardsReport;
begin
  inherited;
  frmInstallTimecardsReport := TfrmInstallTimecardsReport.Create(self);
  try
    frmInstallTimecardsReport.Showmodal;
  finally
    frmInstallTimecardsReport.Release;
  end;
end;

procedure TfrmTimeCards.TimeCards(const aDateFrom, aDateTo: TDateTime);
begin
  if aDateTo < aDateFrom then exit;

  Screen.Cursor := crSQLWait;
  qryTimecardSummary.DisableControls;
  qryJobSummary.DisableControls;
  qryDetails.DisableControls;
  try
    if grdJobHours.ActiveView = tvTimecardSummary then
    begin
      qryTimecardSummary.Close;
      qryTimecardSummary.Parameters.ParamByName('StartDate').Value := aDateFrom;
      qryTimecardSummary.Parameters.ParamByName('EndDate').Value := aDateTo;
      qryTimecardSummary.Open;
    end
    else
    if grdJobHours.ActiveView = tvJobSummary then
    begin
      qryJobSummary.Close;
      qryJobSummary.Parameters.ParamByName('StartDate').Value := aDateFrom;
      qryJobSummary.Parameters.ParamByName('EndDate').Value := aDateTo;
      qryJobSummary.Open;
    end
    else
    if grdJobHours.ActiveView = tvDetails then
    begin
      qryDetails.Close;
      qryDetails.Parameters.ParamByName('StartDate').Value := aDateFrom;
      qryDetails.Parameters.ParamByName('EndDate').Value := aDateTo;
      qryDetails.Open;
    end;
  finally
    qryTimecardSummary.EnableControls;
    qryJobSummary.EnableControls;
    qryDetails.EnableControls;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmTimeCards.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmTimeCards.NoSubmissions1Click(Sender: TObject);
var
  frmNoTimeCardSubmissions : TfrmNoTimeCardSubmissions;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmNoTimeCardSubmissions := TfrmNoTimeCardSubmissions.Create(Self);
  try
    frmNoTimeCardSubmissions.ShowModal;
  finally
    frmNoTimeCardSubmissions.Free;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTimeCards.PayrollReport1Click(Sender: TObject);
var
  frmPayrollReport: TfrmPayrollReport;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmPayrollReport := TfrmPayrollReport.Create(Self);
  try
    frmPayrollReport.ShowModal;
  finally
    frmPayrollReport.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTimeCards.btnNewTimeCardClick(Sender: TObject);
var
  frmTimeCardsDEF: TfrmTimeCardsDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmTimeCardsDEF := TfrmTimeCardsDEF.Create(Self);
  try
    frmTimeCardsDEF.ShowModal;
  finally
    frmTimeCardsDEF.Free;
  end;
  qryTimecardSummary.Close;
  qryTimecardSummary.Open;
  qryJobSummary.Close;
  qryJobSummary.Open;
  qryDetails.Close;
  qryDetails.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmTimeCards.TotalSubmittedHours1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmTotalSubmittedHours := TfrmTotalSubmittedHours.Create(Self);
  try
    frmTotalSubmittedHours.UserID := gasBinder.UserID;
    frmTotalSubmittedHours.ShowModal;
  finally
    frmTotalSubmittedHours.Free;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTimeCards.tvDetailsDblClick(Sender: TObject);
var
  iRecordID: integer;
  frmTimeCardsDEF: TfrmTimeCardsDEF;
  sID: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvDetails.Controller.SelectedRecords[0].RecordIndex;

  sID := VarToStr(tvDetails.DataController.GetValue(iRecordID, tvDetailsID.Index));

  frmTimeCardsDEF := TfrmTimeCardsDEF.Create(Self);
  try
    frmTimeCardsDEF.ID := StrToIntDef(sID, 0);
    frmTimeCardsDEF.ShowModal;
  finally
    frmTimeCardsDEF.Free;
  end;
  qryTimecardSummary.Close;
  qryTimecardSummary.Open;

  tvDetails.DataController.DataSet.Locate('ID', sID,[]);
  Screen.Cursor := crDefault;
end;

procedure TfrmTimeCards.tvDetailsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmTimeCards.tvTimecardSummaryDblClick(Sender: TObject);
var
  iRecordID: integer;
  frmTimeCardsDEF: TfrmTimeCardsDEF;
  sInstallerName, sWorkedDate: String;
  dtWorkedDate: TDateTime;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvTimecardSummary.Controller.SelectedRecords[0].RecordIndex;

  sInstallerName := VarToStr(tvTimecardSummary.DataController.GetValue(iRecordID, tvTimecardSummaryInstallerName.Index));
  sWorkedDate := VarToStr(tvTimecardSummary.DataController.GetValue(iRecordID, tvTimecardSummaryDateStartTime.Index));
  dtWorkedDate := StrToDate(sWorkedDate);

  frmTimeCardsDEF := TfrmTimeCardsDEF.Create(Self);
  try
    frmTimeCardsDEF.EmployeeName := sInstallerName;
    frmTimeCardsDEF.WorkedDate := dtWorkedDate;
    frmTimeCardsDEF.ShowModal;
  finally
    frmTimeCardsDEF.Free;
  end;
  qryTimecardSummary.Close;
  qryTimecardSummary.Open;

  tvTimecardSummary.DataController.DataSet.Locate('InstallerName', sInstallerName,[]);
  Screen.Cursor := crDefault;
end;

procedure TfrmTimeCards.tvTimecardSummaryEmployeeIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if Length(VarToStr(ARecord.Values[Aitem.Index])) = 0 then AStyle := dmTimeCards.styRed;
end;

end.
