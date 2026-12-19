unit ufrmEmployeePTO;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, Data.DB, Data.Win.ADODB, cxPC, Vcl.ExtCtrls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxLabel, cxDBLabel, Vcl.StdCtrls, Planner,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, cxDBData, cxCalendar, cxCheckBox, cxMemo, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, PlannerMonthView, DBPlannerMonthView, Vcl.Buttons,
  Datasnap.DBClient, Datasnap.Provider, System.DateUtils, Vcl.Menus, Midaslib,
  System.UITypes, dxBarBuiltInMenu, dxScrollbarAnnotations, dxUIAClasses,
  cxTimeEdit;

type
  TfrmEmployeePTO = class(TForm)
    tcMainDept: TcxTabControl;
    qryMainDept: TADODataSet;
    qrySubDept: TADODataSet;
    dsMainDept: TDataSource;
    dsSubDept: TDataSource;
    pnlCalendar: TPanel;
    pnlGrid: TPanel;
    pnlSubDept: TPanel;
    pnlToolBar: TPanel;
    cbSubDept: TcxComboBox;
    lbDate: TLabel;
    Splitter1: TSplitter;
    btnHideShow: TSpeedButton;
    plMonth: TDBPlannerMonthView;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datEmployeePTO: TADODataSet;
    datEmployeePTOID: TAutoIncField;
    datEmployeePTOEmployeeID: TIntegerField;
    datEmployeePTOPTODate: TDateTimeField;
    datEmployeePTOCallIn: TBooleanField;
    datEmployeePTOSubDept: TWideStringField;
    datEmployeePTOFullName: TWideStringField;
    datEmployeePTOPartial: TBooleanField;
    datEmployeePTOComments: TStringField;
    qryEmployees: TADODataSet;
    dsEmployeePTO: TDataSource;
    dsEmployees: TDataSource;
    grd: TcxGrid;
    tv: TcxGridDBTableView;
    tvID: TcxGridDBColumn;
    tvEmployeeID: TcxGridDBColumn;
    tvPTODate: TcxGridDBColumn;
    tvCallIn: TcxGridDBColumn;
    tvPartial: TcxGridDBColumn;
    tvSubDept: TcxGridDBColumn;
    tvComments: TcxGridDBColumn;
    lv: TcxGridLevel;
    qryNonWorkDays: TADODataSet;
    dspNonWorkDays: TDataSetProvider;
    cdsNonWorkDays: TClientDataSet;
    qryCalendarPTO: TADODataSet;
    dsCalendarPTO: TDataSource;
    mmPTO: TMainMenu;
    Reports1: TMenuItem;
    PCTCalendar1: TMenuItem;
    MultiMonth1: TMenuItem;
    MultipleDates1: TMenuItem;
    AssignMultiplePTODates1: TMenuItem;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryPTOValidate: TADODataSet;
    datEmployeePTOLOA: TBooleanField;
    tvLOA: TcxGridDBColumn;
    tvPTODateTime: TcxGridDBColumn;
    EmployeePTOReport1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure tcMainDeptClick(Sender: TObject);
    procedure cbSubDeptPropertiesCloseUp(Sender: TObject);
    procedure plMonthItemSelect(Sender: TObject; Item: TPlannerItem);
    procedure plMonthDayDraw(Sender: TObject; Date: TDateTime; Canvas: TCanvas;
      ARect: TRect; Selected: Boolean);
    procedure plMonthMonthChange(Sender: TObject; origDate, newDate: TDateTime);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure btnHideShowClick(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure PCTCalendar1Click(Sender: TObject);
    procedure MultiMonth1Click(Sender: TObject);
    procedure AssignMultiplePTODates1Click(Sender: TObject);
    procedure datEmployeePTONewRecord(DataSet: TDataSet);
    procedure datEmployeePTOBeforePost(DataSet: TDataSet);
    procedure EmployeePTOReport1Click(Sender: TObject);
    procedure tvPTODateTimeGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
  private
    FSelectedDate, FMainDept, FSubDept: string;
    FMonthStart, FMonthEnd: TDateTime;
    procedure GetEmployees;
    procedure GetEmployeePTO;
    procedure GetCalendarPTO;
    procedure PopulateSubDept;
    procedure SetupNonWorkDays;
    procedure SetUpDepts;
    procedure SetMainDept(const Value: String);
  public
    property MainDept: String read FMainDept write SetMainDept;
  end;

var
  frmEmployeePTO: TfrmEmployeePTO;

implementation

{$R *.dfm}

uses udmEmployeePTO, ufrmPCTCalendar, ufrmEmployeePTOYear, ufrmEmployeeMultiPTO,
  ufrmEmployeePTOReport;

procedure TfrmEmployeePTO.acCancelExecute(Sender: TObject);
begin
  datEmployeePTO.CancelUpdates;
end;

procedure TfrmEmployeePTO.acSaveExecute(Sender: TObject);
begin
  if datEmployeePTO.State in [dsEdit, dsInsert] then datEmployeePTO.Post;
  GetEmployeePTO;
  GetCalendarPTO;
end;

procedure TfrmEmployeePTO.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  if (datEmployeePTO.Active) then
  begin
    acCancel.Enabled := (datEmployeePTO.State in [dsEdit, dsInsert]);
    acSave.Enabled := (datEmployeePTO.State in [dsEdit, dsInsert]);
  end;
end;

procedure TfrmEmployeePTO.AssignMultiplePTODates1Click(Sender: TObject);
var
  frmEmployeeMultiPTO : TfrmEmployeeMultiPTO;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmEmployeeMultiPTO := TfrmEmployeeMultiPTO.Create(Self);
    frmEmployeeMultiPTO.Department := FMainDept;
    frmEmployeeMultiPTO.ShowModal;
  finally
    frmEmployeeMultiPTO.Release;
    GetEmployees;
    GetEmployeePTO;
    GetCalendarPTO;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmEmployeePTO.btnHideShowClick(Sender: TObject);
begin
  if pnlGrid.Visible then
  begin
    btnHideShow.Caption := '<';
    pnlGrid.Visible := False;
    Splitter1.Visible := False;
  end
  else
  begin
    btnHideShow.Caption := '>';
    pnlGrid.Visible := True;
    Splitter1.Visible :=  True;
  end;
end;

procedure TfrmEmployeePTO.cbSubDeptPropertiesCloseUp(Sender: TObject);
begin
  FSubDept := cbSubDept.Text;
  if cbSubDept.ItemIndex = 0 then FSubDept := '%';

  GetEmployees;
  GetEmployeePTO;
  GetCalendarPTO;
end;

procedure TfrmEmployeePTO.datEmployeePTOBeforePost(DataSet: TDataSet);
begin
  qryPTOValidate.Close;
  qryPTOValidate.Parameters[0].Value := DataSet.FieldByName('EmployeeID').AsInteger;
  qryPTOValidate.Parameters[1].Value := DataSet.FieldByName('PTODate').AsDateTime;
  qryPTOValidate.Open;

  if DataSet.FieldByName('PTODate').AsDateTime = 0 then
  begin
    MessageDlg('Please enter a date.', mtError, [mbOK],0);
    Abort;
  end;

  if (DataSet.State IN [dsInsert]) and (qryPTOValidate.RecordCount = 1) and (qryPTOValidate.Fields[0].AsInteger <> 0) then
  begin
    MessageDlg('This Employee already has PTO for this date.', mtError, [mbOK],0);
    Abort;
  end;
end;

procedure TfrmEmployeePTO.datEmployeePTONewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PTODate').AsDateTime := StrToDate(FSelectedDate);
  DataSet.FieldByName('CallIn').AsBoolean := False;
end;

procedure TfrmEmployeePTO.EmployeePTOReport1Click(Sender: TObject);
var
  frmEmployeePTOReport: TfrmEmployeePTOReport;
begin
  frmEmployeePTOReport := TfrmEmployeePTOReport.Create(Self);
  try
    frmEmployeePTOReport.ShowModal;
  finally
    frmEmployeePTOReport.Release;
  end;
end;

procedure TfrmEmployeePTO.tcMainDeptClick(Sender: TObject);
begin
  FMainDept := tcMainDept.Tabs[tcMainDept.TabIndex].Caption;
  PopulateSubDept;

  GetEmployees;
  GetCalendarPTO;
  GetEmployeePTO;
end;

procedure TfrmEmployeePTO.tvPTODateTimeGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if AText = '12:00 AM' then AText := '';

end;

procedure TfrmEmployeePTO.FormShow(Sender: TObject);
begin
  if Length(FMainDept) = 0 then FMainDept := 'Manufacturing';

  FSelectedDate := DateToStr(Date);
  FMonthStart := StartofTheMonth(Date);
  FMonthEnd   := EndofTheMonth(Date);
  FSubDept := '%';

  plMonth.Date := StrToDate(FSelectedDate);
  lbDate.Caption := FSelectedDate;

  SetUpDepts;
  SetUpNonWorkDays;

  GetEmployees;
  GetCalendarPTO;
  GetEmployeePTO;
end;

procedure TfrmEmployeePTO.GetCalendarPTO;
begin
  qryCalendarPTO.Close;
  qryCalendarPTO.Parameters.ParamByName('MonthStart').Value := FMonthStart;
  qryCalendarPTO.Parameters.ParamByName('MonthEnd').Value := FMonthEnd;
  qryCalendarPTO.Parameters.ParamByName('MainDept').Value := FMainDept;
  qryCalendarPTO.Parameters.ParamByName('SubDept').Value := FSubDept;
  qryCalendarPTO.Open;
end;

procedure TfrmEmployeePTO.GetEmployeePTO;
begin
  datEmployeePTO.Close;
  datEmployeePTO.Parameters.ParamByName('Date').Value := FSelectedDate;
  datEmployeePTO.Parameters.ParamByName('MainDept').Value := FMainDept;
  datEmployeePTO.Parameters.ParamByName('SubDept').Value := FSubDept;
  datEmployeePTO.Open;
end;

procedure TfrmEmployeePTO.GetEmployees;
begin
  qryEmployees.Close;
  qryEmployees.Parameters.ParamByName('MainDept').Value := FMainDept;
  qryEmployees.Parameters.ParamByName('SubDept').Value := FSubDept;
  qryEmployees.Open;
end;

procedure TfrmEmployeePTO.MultiMonth1Click(Sender: TObject);
var
  frmEmployeePTOYear: TfrmEmployeePTOYear;
begin
  inherited;
  if datEmployeePTO.State in [dsEdit, dsInsert] then datEmployeePTO.Post;

  Screen.Cursor := crSQLWait;
  try
    frmEmployeePTOYear := TfrmEmployeePTOYear.Create(Self);
    frmEmployeePTOYear.Department := FMainDept;
    frmEmployeePTOYear.ShowModal;
  finally
    frmEmployeePTOYear.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmEmployeePTO.PCTCalendar1Click(Sender: TObject);
var
  frmPCTCalendar: TfrmPCTCalendar;
begin
  inherited;
  if datEmployeePTO.State in [dsEdit, dsInsert] then datEmployeePTO.Post;

  Screen.Cursor := crSQLWait;
  try
    frmPCTCalendar := TfrmPCTCalendar.Create(Self);
    frmPCTCalendar.ShowModal;
  finally
    frmPCTCalendar.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmEmployeePTO.plMonthDayDraw(Sender: TObject; Date: TDateTime;
  Canvas: TCanvas; ARect: TRect; Selected: Boolean);
begin
  if (cdsNonWorkDays.Active) and (cdsNonWorkDays.Locate('CalendarDays',Date,[])) then
  begin
    Canvas.TextOut(
      ARect.Left+25,
      Round((ARect.Top+ARect.Bottom) / 2)-10,
      cdsnonWorkDays.FieldByName('WorkorderDays').AsString);
  end;
end;

procedure TfrmEmployeePTO.plMonthItemSelect(Sender: TObject; Item: TPlannerItem);
begin
  FSelectedDate := Item.DBKey;
  lbDate.Caption := Item.DBKey;

  GetEmployeePTO;
end;

procedure TfrmEmployeePTO.plMonthMonthChange(Sender: TObject; origDate,
  newDate: TDateTime);
begin
  FMonthStart := StartofTheMonth(newDate);
  FMonthEnd   := EndofTheMonth(newDate);
  GetCalendarPTO;
end;

procedure TfrmEmployeePTO.PopulateSubDept;
begin
  Screen.Cursor := crHourGlass;
  try
    qrySubDept.Close;
    qrySubDept.Parameters.ParamByName('MainDept').Value := FMainDept;
    qrySubDept.Open;

    cbSubDept.Properties.Items.Clear;

    cbSubDept.Properties.Items.Append('All Departments');
    while not qrySubDept.eof do
    begin
      cbSubDept.Properties.Items.Append(qrySubDept.FieldByName('SubDept').AsString);
      qrySubDept.Next;
    end;
    cbSubDept.ItemIndex := 0;
  finally
    qrySubDept.Close;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmEmployeePTO.SetMainDept(const Value: String);
begin
  FMainDept := Value;
end;

procedure TfrmEmployeePTO.SetUpDepts;
begin
  Screen.Cursor := crHourGlass;
  try
    tcMainDept.Tabs.Clear;
    qryMainDept.Close;
    qryMainDept.Filter := '';;
    qryMainDept.Filtered := False;
    qryMainDept.Open;

    if Length(FMainDept) <> 0 then
    begin
      tcMainDept.Visible := False;
      qryMainDept.Filter := 'MainDept = '+QuotedStr(FMainDept);
      qryMainDept.Filtered := True;
    end;

    qryMainDept.First;
    while not qryMainDept.eof do
    begin
      tcMainDept.Tabs.Append(qryMainDept.FieldByName('MainDept').AsString);
      qryMainDept.Next;
    end;
    qryMainDept.First;
    FMainDept := qryMainDept.FieldByName('MainDept').AsString;
    qryMainDept.Close;
    PopulateSubDept;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmEmployeePTO.SetupNonWorkDays;
begin
  cdsNonWorkDays.Close;
  cdsNonWorkDays.Open;
end;

end.

