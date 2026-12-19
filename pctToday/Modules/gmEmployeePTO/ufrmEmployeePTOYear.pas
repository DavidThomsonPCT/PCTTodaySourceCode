unit ufrmEmployeePTOYear;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, DB, ADODB, cxGraphics,
  Grids, DBGrids, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxDBEdit, StdCtrls, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxImageComboBox, Planner, DBPlanner,
  PlannerMonthView, DBPlannerMonthView, DateUtils, cxLookAndFeels,
  cxLookAndFeelPainters, cxClasses;

type
  TfrmEmployeePTOYear = class(TForm)
    pnlTop: TPanel;
    qryEmployees: TADODataSet;
    dsEmployees: TDataSource;
    Label1: TLabel;
    qryPTO: TADODataSet;
    dsPTO: TDataSource;
    lkEmployees: TcxImageComboBox;
    Label2: TLabel;
    qryDepartment: TADODataSet;
    dsDepartment: TDataSource;
    cbDepartment: TcxComboBox;
    daySourceMonth1: TDBActiveDaySource;
    ScrollBox1: TScrollBox;
    FlowPanel1: TFlowPanel;
    qryTotalDaysOff: TADODataSet;
    lbTotalDays: TLabel;
    cbYear: TcxComboBox;
    Label3: TLabel;
    qryYears: TADODataSet;
    procedure FormShow(Sender: TObject);
    procedure lkEmployeesPropertiesChange(Sender: TObject);
    procedure cbDepartmentPropertiesChange(Sender: TObject);
    procedure cbYearPropertiesChange(Sender: TObject);
  private
    FDepartment: String;
    { Private declarations }
    procedure CreateCalendar(const aEmployeeID, aMonth, aYear : integer);
    procedure CreateYearView;
    procedure GetEmployees(const aDepartment: String);
    procedure ResetYearView;
    procedure SetUpFlowPanel;
    procedure SetDepartment(const Value: String);
  public
    { Public declarations }
    property Department: String read FDepartment write SetDepartment;
  end;

var
  frmEmployeePTOYear: TfrmEmployeePTOYear;

implementation

uses udmEmployeePTO;

{$R *.dfm}
const
  SQL =
    'DECLARE @MONTH INT = :Month '+
    'DECLARE @YEAR INT = :Year '+
    'DECLARE @START DATETIME '+
    'DECLARE @END DATETIME '+
    'SET @START = CAST(@MONTH AS VARCHAR(2))+''/01/''+CAST(@YEAR AS VARCHAR(4)) '+
    'SET @START = (SELECT CONVERT(VARCHAR(10),DATEADD(DD,-(DAY(@START)-1),@START),120)) '+
    'SET @END = (SELECT CONVERT(VARCHAR(10),DATEADD(DD,-(DAY(DATEADD(MM,1,@START))),DATEADD(MM,1,@START)),120)) '+
    'SELECT E.*, TE.FullName + ISNULL(Comments,'''') AS FullName '+
    'FROM Employee_PTO E '+
    '	INNER JOIN Training_Employees TE ON TE.ID = E .EmployeeID '+
    'WHERE E.EmployeeID = :EmployeeID '+
    '	AND CONVERT(VARCHAR(10),E.PTODate,120) BETWEEN CONVERT(VARCHAR(10),@START,120) AND CONVERT(VARCHAR(10),@END,120)';

procedure TfrmEmployeePTOYear.cbDepartmentPropertiesChange(Sender: TObject);
begin
  GetEmployees(cbDepartment.Properties.Items[cbDepartment.ItemIndex]);
end;

procedure TfrmEmployeePTOYear.cbYearPropertiesChange(Sender: TObject);
begin
  if (lkEmployees.ItemIndex <> -1) and (cbYear.ItemIndex <> -1) then
  begin
    qryPTO.Close;
    qryPTO.Parameters.ParamByName('EmployeeID').Value := lkEmployees.Properties.Items[lkEmployees.ItemIndex].Value;
    qryPTO.Parameters.ParamByName('StartDate').Value := '01/01/'+cbYear.Properties.Items[cbYear.ItemIndex];
    qryPTO.Open;

    lbTotalDays.Caption := 'Total Days Taken: 0';

    qryTotalDaysOff.Close;
    qryTotalDaysOff.Parameters.ParamByName('EmployeeID').Value := lkEmployees.Properties.Items[lkEmployees.ItemIndex].Value;
    qryTotalDaysOff.Open;
    if qryTotalDaysOff.RecordCount = 1 then
      lbTotalDays.Caption := 'Total Days Taken: '+ qryTotalDaysOff.FieldByName('TotalDays').AsString;
    qryTotalDaysOff.Close;

    CreateYearView;

    FlowPanel1.SetFocus;
  end;
end;

procedure TfrmEmployeePTOYear.CreateCalendar(const aEmployeeID, aMonth, aYear : integer);
var
  Panel: TPanel;
  Calendar: TDBPlannerMonthView;
  Data: TADODataSet;
  DSource: TDataSource;
  CSource: TDBActiveDaySource;
begin
  Panel := TPanel.Create(Self);

  Panel.Parent := FlowPanel1;
  Panel.Width  := 520;
  Panel.Height := 400;
  Panel.Tag := aMonth;

  Data := TADODataSet.Create(Self);
  Data.Connection := dmEmployeePTO.conMPCS;
  Data.CommandText := SQL;
  Data.LockType := ltReadOnly;
  Data.ParamCheck := True;
  Data.Parameters.ParamByName('Month').Value := aMonth;
  Data.Parameters.ParamByName('Year').Value := aYear;
  Data.Parameters.ParamByName('EmployeeID').Value := aEmployeeID;
  Data.Tag := aMonth;

  DSource := TDataSource.Create(Self);
  DSource.DataSet := Data;
  DSource.Tag := aMonth;

  CSource := TDBActiveDaySource.Create(Self);
  CSource.DataSource := DSource;
  CSource.EndTimeField := 'PTODate';
  CSource.StartTimeField := 'PTODate';
  CSource.KeyField := 'ID';
  CSource.Mode := dmMultiDay;
  CSource.SubjectField := 'FullName';
  CSource.NotesField := 'FullName';
  CSource.Tag := aMonth;
  CSource.ReadOnly := True;

  Data.Open;
  CSource.Active := True;

  Calendar := TDBPlannerMonthView.Create(Self);
  Calendar.Parent := Panel;
  Calendar.Align := alClient;
  Calendar.DataSource := DSource;
  Calendar.DataBinding.EndTimeField := 'PTODate';
  Calendar.DataBinding.StartTimeField := 'PTODate';
  Calendar.DataBinding.KeyField := 'ID';
  Calendar.DataBinding.SubjectField := 'FullName';
  Calendar.DataBinding.NotesField := 'FullName';
  Calendar.DefaultItem.ReadOnly := True;
  Calendar.Browsers.NextMonth := False;
  Calendar.Browsers.NextYear := False;
  Calendar.Browsers.PrevMonth := False;
  Calendar.Browsers.PrevYear := False;
  Calendar.Balloon.Enable := True;

  Calendar.Day := 1;
  Calendar.Month := aMonth;
  Calendar.Year  := aYear;
  Calendar.Tag := aMonth;

  if Data.RecordCount <> 0 then Calendar.Date  := Data.FieldByName('PTODate').AsDateTime;
end;

procedure TfrmEmployeePTOYear.CreateYearView;
var
  I: Integer;
begin
  if lkEmployees.ItemIndex < 0 then exit;

  ResetYearView;

  for I := 1 to 12 do
  begin
    CreateCalendar(lkEmployees.Properties.Items[lkEmployees.ItemIndex].Value,I,StrToIntDef(cbYear.Properties.Items[cbYear.ItemIndex],2018));
  end;
end;

procedure TfrmEmployeePTOYear.FormShow(Sender: TObject);
var
  FCurrentYear : String;
begin
  cbYear.Properties.Items.Clear;
  qryYears.Close;
  qryYears.Open;
  while not qryYears.eof do
  begin
    cbYear.Properties.Items.Append(qryYears.FieldByName('TheYear').AsString);
    qryYears.Next;
  end;
  FCurrentYear := IntToStr(YearOf(Date));
  cbYear.ItemIndex := cbYear.Properties.Items.IndexOf(FCurrentYear);
  qryYears.Close;

  cbDepartment.Properties.Items.Clear;
  qryDepartment.Close;
  qryDepartment.Parameters.ParamByName('Department').Value := FDepartment;
  qryDepartment.Open;
  while not qryDepartment.eof do
  begin
    cbDepartment.Properties.Items.Append(qryDepartment.FieldByName('MainDept').AsString);
    qryDepartment.Next;
  end;
  cbDepartment.ItemIndex := 0;
  qryDepartment.Close;

  GetEmployees(cbDepartment.Properties.Items[cbDepartment.ItemIndex]);

  SetUpFlowPanel;
end;

procedure TfrmEmployeePTOYear.GetEmployees(const aDepartment: String);
begin
  qryEmployees.Close;
  qryEmployees.Parameters.ParamByName('Department').Value := aDepartment;
  qryEmployees.Open;
  lkEmployees.Properties.Items.Clear;
  while not qryEmployees.eof do
  begin
    with lkEmployees.Properties.Items.Add do
    begin
      Value :=  qryEmployees.FieldByName('ID').AsString;
      Description :=  qryEmployees.FieldByName('FullName').AsString;
    end;
    qryEmployees.Next;
  end;
  lkEmployees.ItemIndex := 0;
end;

procedure TfrmEmployeePTOYear.lkEmployeesPropertiesChange(Sender: TObject);
begin
  if (lkEmployees.ItemIndex <> -1) and (cbYear.ItemIndex <> -1) then
  begin
    qryPTO.Close;
    qryPTO.Parameters.ParamByName('EmployeeID').Value := lkEmployees.Properties.Items[lkEmployees.ItemIndex].Value;
    qryPTO.Parameters.ParamByName('StartDate').Value := '01/01/'+cbYear.Properties.Items[cbYear.ItemIndex];
    qryPTO.Open;

    lbTotalDays.Caption := 'Total Days Taken: 0';

    qryTotalDaysOff.Close;
    qryTotalDaysOff.Parameters.ParamByName('EmployeeID').Value := lkEmployees.Properties.Items[lkEmployees.ItemIndex].Value;
    qryTotalDaysOff.Open;
    if qryTotalDaysOff.RecordCount = 1 then
      lbTotalDays.Caption := 'Total Days Taken: '+ qryTotalDaysOff.FieldByName('TotalDays').AsString;
    qryTotalDaysOff.Close;

    CreateYearView;

    FlowPanel1.SetFocus;
  end;
end;

procedure TfrmEmployeePTOYear.ResetYearView;
var
  I: Integer;
  ChildControl: TControl;
begin
  I := FlowPanel1.ControlCount-1;
  if I < 0 then exit;

  repeat
    ChildControl := FlowPanel1.Controls[I];
    ChildControl.Destroy;
    I := FlowPanel1.ControlCount-1;
  until (FlowPanel1.ControlCount = 0);
end;

procedure TfrmEmployeePTOYear.SetDepartment(const Value: String);
begin
  FDepartment := Value;
end;

procedure TfrmEmployeePTOYear.SetUpFlowPanel;
begin
  FlowPanel1.Top := 5;
  FlowPanel1.Left := 5;
//  FlowPanel1.Width := ScrollBox1.Width - 1;
//  FlowPanel1.Height := ScrollBox1.Height - 1;
  FlowPanel1.Width := 3 * 522;
  FlowPanel1.Height := 4 * 405;
end;

end.
