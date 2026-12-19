unit ufrmPayrollReport;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.ComCtrls, dxCore, cxDateUtils,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.StdCtrls,
  PCTExpandAll, PCTCollapseAll, PCTResetGrid, PCTRefreshButton, Vcl.ToolWin,
  Vcl.ExtCtrls, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  Data.Win.ADODB, cxGridLevel, cxClasses, cxGridCustomView, cxGridExportLink,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxCurrencyEdit, System.DateUtils;

type
  TfrmPayrollReport = class(TForm)
    Panel1: TPanel;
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
    tvPayrollReport: TcxGridDBTableView;
    lvPayrollReport: TcxGridLevel;
    grdPayrollReport: TcxGrid;
    qryPayrollReport: TADODataSet;
    dsPayrollReport: TDataSource;
    tvPayrollReportInstallerName: TcxGridDBColumn;
    tvPayrollReportEmployeeID: TcxGridDBColumn;
    tvPayrollReportJobNum: TcxGridDBColumn;
    tvPayrollReportDateStartTime: TcxGridDBColumn;
    tvPayrollReportPrevailingWageJob: TcxGridDBColumn;
    tvPayrollReportTotalHours: TcxGridDBColumn;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    ToolButton3: TToolButton;
    deFrom: TDateTimePicker;
    deTo: TDateTimePicker;
    procedure FormShow(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure deFromChange(Sender: TObject);
  private
    { Private declarations }
    procedure TimeCards(const aDateFrom, aDateTo: TDateTime); overload;
  public
    { Public declarations }
  end;

var
  frmPayrollReport: TfrmPayrollReport;

implementation

{$R *.dfm}

uses udmTimeCards, uGridOperations;

procedure TfrmPayrollReport.btnExcelClick(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xlsx)|*.XLSX';
  if SaveDialog1.Execute then
    ExportGridToXLSX(SaveDialog1.FileName, grdPayrollReport , False, True, True, 'xlsx');
end;

procedure TfrmPayrollReport.deFromChange(Sender: TObject);
begin
  TimeCards(deFrom.Date, deTo.Date);
end;

procedure TfrmPayrollReport.FormShow(Sender: TObject);
begin
  deFrom.Date := StartOfTheWeek(Date - 7);
  deTo.Date := EndOfTheWeek(Date - 7);

  TimeCards(deFrom.Date, deTo.Date);

  SaveGridToRegistry(tvPayrollReport);
end;

procedure TfrmPayrollReport.TimeCards(const aDateFrom, aDateTo: TDateTime);
begin
  try
    Screen.Cursor := crSQLWait;
    qryPayrollReport.Close;
    qryPayrollReport.DisableControls;
    qryPayrollReport.Parameters.ParamByName('StartDate').Value := aDateFrom;
    qryPayrollReport.Parameters.ParamByName('EndDate').Value := aDateTo;
    qryPayrollReport.Open;
  finally
    qryPayrollReport.EnableControls;
    Screen.Cursor := crDefault;
    btnExpandAll.Click;
  end;
end;

end.
