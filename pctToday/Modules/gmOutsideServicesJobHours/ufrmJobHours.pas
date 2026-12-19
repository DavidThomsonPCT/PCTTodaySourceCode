unit ufrmJobHours;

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
  dxScrollbarAnnotations;

type
  TfrmJobHours = class(TPCTSecureForm)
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
    deFrom: TcxDateEdit;
    Label2: TLabel;
    deTo: TcxDateEdit;
    btnExporttoExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    lvSummary: TcxGridLevel;
    tvSummary: TcxGridDBTableView;
    qrySummary: TADODataSet;
    dsSummary: TDataSource;
    MainMenu: TMainMenu;
    Report1: TMenuItem;
    NoSubmissions1: TMenuItem;
    ToolButton6: TToolButton;
    btnWeeklyReport: TToolButton;
    TotalSubmittedHours1: TMenuItem;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnGetTimeCards: TButton;
    tvSummarysubmittingUser: TcxGridDBColumn;
    tvSummaryInstallerName: TcxGridDBColumn;
    tvSummaryEmployeeID: TcxGridDBColumn;
    tvSummaryDateStartTime: TcxGridDBColumn;
    tvSummaryInstallHours: TcxGridDBColumn;
    tvSummaryFixInstallHours: TcxGridDBColumn;
    tvSummaryWorkOrderHours: TcxGridDBColumn;
    tvSummaryDeliveryHours: TcxGridDBColumn;
    tvSummaryTotalHours: TcxGridDBColumn;
    ToolButton3: TToolButton;
    btnNewTimeCard: TToolButton;
    ToolButton5: TToolButton;
    tvSummaryJobNum: TcxGridDBColumn;
    Modules1: TMenuItem;
    Aliases1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExporttoExcelClick(Sender: TObject);
    procedure tvJobHoursInstallerNameStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure NoSubmissions1Click(Sender: TObject);
    procedure btnWeeklyReportClick(Sender: TObject);
    procedure TotalSubmittedHours1Click(Sender: TObject);
    procedure btnGetTimeCardsClick(Sender: TObject);
    procedure tvSummaryDblClick(Sender: TObject);
    procedure btnNewTimeCardClick(Sender: TObject);
    procedure Aliases1Click(Sender: TObject);
  private
    { Private declarations }
    procedure DateChange(Sender: TObject);
    procedure GetJobHours(const aDateFrom, aDateTo: TDateTime); overload;
    procedure LaunchReports(const sFile: string); overload;
  public
    { Public declarations }
  end;

var
  frmJobHours: TfrmJobHours;

implementation

{$R *.dfm}

uses udmJobHours, uGridOperations, ufrmTimeCardsDEF,
  ugasBinder, ufrmNoJobHourSubmissions, uExecuteApp,
  ufrmTotalSubmittedHours, ufrmEmployeeAliasNames;

procedure TfrmJobHours.Aliases1Click(Sender: TObject);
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

procedure TfrmJobHours.btnExporttoExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xlsx)|*.XLSX';
  if SaveDialog1.Execute then
    ExportGridToXLSX(SaveDialog1.FileName, grdJobHours, False, True, True, 'xlsx');
end;

procedure TfrmJobHours.btnWeeklyReportClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmJobHoursWeeklyReport.exe');
end;

procedure TfrmJobHours.btnGetTimeCardsClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmGetTimeCards.exe');
  qrySummary.Close;
  qrySummary.Open;
end;

procedure TfrmJobHours.DateChange(Sender: TObject);
begin
  GetJobHours(deFrom.Date, deTo.Date);
end;

procedure TfrmJobHours.FormCreate(Sender: TObject);
begin
  FormRev := '1.1i';
  inherited;
end;

procedure TfrmJobHours.FormShow(Sender: TObject);
var
  defDate: TDateTime;
begin
  defDate := Date - 1;
  deFrom.Date := defDate;
  deTo.Date := defDate;

  deFrom.Properties.OnEditValueChanged := DateChange;
  deTo.Properties.OnEditValueChanged := DateChange;
  GetJobHours(deFrom.Date, deTo.Date);

  SaveGridToRegistry(tvSummary);
end;

procedure TfrmJobHours.GetJobHours(const aDateFrom, aDateTo: TDateTime);
begin
  try
    Screen.Cursor := crSQLWait;
    qrySummary.Close;
    qrySummary.DisableControls;
    qrySummary.Parameters.ParamByName('StartDate').Value := aDateFrom;
    qrySummary.Parameters.ParamByName('EndDate').Value := aDateTo;
    qrySummary.Open;
  finally
    qrySummary.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmJobHours.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmJobHours.NoSubmissions1Click(Sender: TObject);
var
  frmNoJobHourSubmissions : TfrmNoJobHourSubmissions;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmNoJobHourSubmissions := TfrmNoJobHourSubmissions.Create(Self);
  try
    frmNoJobHourSubmissions.ShowModal;
  finally
    frmNoJobHourSubmissions.Free;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmJobHours.btnNewTimeCardClick(Sender: TObject);
var
  iRecordID: integer;
  frmTimeCardsDEF: TfrmTimeCardsDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmTimeCardsDEF := TfrmTimeCardsDEF.Create(Self);
  try
    frmTimeCardsDEF.SubmittedUser := '';
    frmTimeCardsDEF.ShowModal;
  finally
    frmTimeCardsDEF.Free;
  end;
  qrySummary.Close;
  qrySummary.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmJobHours.TotalSubmittedHours1Click(Sender: TObject);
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

procedure TfrmJobHours.tvJobHoursInstallerNameStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CrewName, InstallerName: TcxCustomGridTableItem;
begin
  inherited;
  CrewName := (Sender as TcxGridDBTableView).GetColumnByFieldName('CrewName');
  InstallerName := (Sender as TcxGridDBTableView).GetColumnByFieldName('InstallerName');

  if (CrewName <> nil) and (InstallerName <> nil) and
    (UpperCase(VarToStr(ARecord.Values[CrewName.Index])) = UpperCase(VarToStr(ARecord.Values[InstallerName.Index]))) then
    aStyle := dmJobHours.styBold;
end;

procedure TfrmJobHours.tvSummaryDblClick(Sender: TObject);
var
  iRecordID: integer;
  frmTimeCardsDEF: TfrmTimeCardsDEF;
  sSubmittedUser, sInstallerName, sWorkedDate: String;
  dtWorkedDate: TDateTime;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvSummary.Controller.SelectedRecords[0].RecordIndex;
  if not(VarIsNull(tvSummary.DataController.GetValue(iRecordID, tvSummarysubmittingUser.Index))) then
  begin
    frmTimeCardsDEF := TfrmTimeCardsDEF.Create(Self);
    try
      sSubmittedUser := VarToStr(tvSummary.DataController.GetValue(iRecordID, tvSummarysubmittingUser.Index));
      sInstallerName := VarToStr(tvSummary.DataController.GetValue(iRecordID, tvSummaryInstallerName.Index));
      sWorkedDate := VarToStr(tvSummary.DataController.GetValue(iRecordID, tvSummaryDateStartTime.Index));
      dtWorkedDate := StrToDate(sWorkedDate);

      frmTimeCardsDEF.SubmittedUser := sSubmittedUser;
      frmTimeCardsDEF.InstallerName := sInstallerName;
      frmTimeCardsDEF.WorkedDate := dtWorkedDate;
      frmTimeCardsDEF.ShowModal;
    finally
      frmTimeCardsDEF.Free;
    end;
    qrySummary.Close;
    qrySummary.Open;
  end;
  tvSummary.DataController.DataSet.Locate('submittingUser', sSubmittedUser,[]);
  Screen.Cursor := crDefault;
end;

end.
