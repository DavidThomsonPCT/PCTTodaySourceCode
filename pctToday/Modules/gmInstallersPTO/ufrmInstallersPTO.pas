unit ufrmInstallersPTO;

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
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmInstallersPTO = class(TForm)
    pnlCalendar: TPanel;
    pnlGrid: TPanel;
    pnlSubDept: TPanel;
    pnlToolBar: TPanel;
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
    dsInstallersPTO: TDataSource;
    dsEmployees: TDataSource;
    grd: TcxGrid;
    tv: TcxGridDBTableView;
    tvID: TcxGridDBColumn;
    tvPTODate: TcxGridDBColumn;
    tvComments: TcxGridDBColumn;
    lv: TcxGridLevel;
    dspNonWorkDays: TDataSetProvider;
    cdsNonWorkDays: TClientDataSet;
    dsCalendarPTO: TDataSource;
    mmPTO: TMainMenu;
    Reports1: TMenuItem;
    PCTCalendar1: TMenuItem;
    MultiMonth1: TMenuItem;
    MultipleDates1: TMenuItem;
    AssignMultiplePTODates1: TMenuItem;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryCalendarPTO: TFDQuery;
    qryEmployees: TFDQuery;
    datInstallersPTO: TFDQuery;
    qryPTOValidate: TFDQuery;
    qryNonWorkDays: TFDQuery;
    tvBadgeNumber: TcxGridDBColumn;
    tvFullName: TcxGridDBColumn;
    updCrew11: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure tcMainDeptClick(Sender: TObject);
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
    procedure datInstallersPTONewRecord(DataSet: TDataSet);
    procedure datInstallersPTOBeforePost(DataSet: TDataSet);
    procedure datInstallersPTOAfterDelete(DataSet: TDataSet);
    procedure datInstallersPTOAfterPost(DataSet: TDataSet);
  private
    FSelectedDate: string;
    FMonthStart, FMonthEnd: TDateTime;
    procedure GetEmployees;
    procedure GetInstallersPTO;
    procedure GetCalendarPTO;
    procedure SetupNonWorkDays;
  public
  end;

var
  frmInstallersPTO: TfrmInstallersPTO;

implementation

{$R *.dfm}

uses udmInstallersPTO, ufrmPCTCalendar, ufrmInstallersPTOYear, ufrmInstallersMultiPTO;

procedure TfrmInstallersPTO.acCancelExecute(Sender: TObject);
begin
  datInstallersPTO.CancelUpdates;
end;

procedure TfrmInstallersPTO.acSaveExecute(Sender: TObject);
begin
  if datInstallersPTO.State in [dsEdit, dsInsert] then datInstallersPTO.Post;
  GetInstallersPTO;
  GetCalendarPTO;
end;

procedure TfrmInstallersPTO.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  if (datInstallersPTO.Active) then
  begin
    acCancel.Enabled := (datInstallersPTO.State in [dsEdit, dsInsert]);
    acSave.Enabled := (datInstallersPTO.State in [dsEdit, dsInsert]);
  end;
end;

procedure TfrmInstallersPTO.AssignMultiplePTODates1Click(Sender: TObject);
var
  frmInstallersMultiPTO : TfrmInstallersMultiPTO;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmInstallersMultiPTO := TfrmInstallersMultiPTO.Create(Self);
  try
    frmInstallersMultiPTO.ShowModal;
  finally
    frmInstallersMultiPTO.Release;

    GetEmployees;
    GetInstallersPTO;
    GetCalendarPTO;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmInstallersPTO.btnHideShowClick(Sender: TObject);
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

procedure TfrmInstallersPTO.datInstallersPTOAfterDelete(DataSet: TDataSet);
begin
  updCrew11.ParamByName('BadgeNumber').AsInteger := DataSet.FieldByName('BadgeNumber').AsInteger;
  updCrew11.ParamByName('PTODate').AsDateTime := DataSet.FieldByName('PTODate').AsDateTime;
  updCrew11.ParamByName('Delete').AsBoolean := True;
  updCrew11.Execute();
  GetInstallersPTO;
  GetCalendarPTO;
end;

procedure TfrmInstallersPTO.datInstallersPTOAfterPost(DataSet: TDataSet);
begin
  updCrew11.ParamByName('BadgeNumber').AsInteger := DataSet.FieldByName('BadgeNumber').AsInteger;
  updCrew11.ParamByName('PTODate').AsDateTime := DataSet.FieldByName('PTODate').AsDateTime;
  updCrew11.ParamByName('Delete').AsBoolean := False;
  updCrew11.Execute();
end;

procedure TfrmInstallersPTO.datInstallersPTOBeforePost(DataSet: TDataSet);
begin
  qryPTOValidate.Close;
  qryPTOValidate.ParamByName('BadgeNumber').AsInteger := DataSet.FieldByName('BadgeNumber').AsInteger;
  qryPTOValidate.ParamByName('Date').AsDateTime := DataSet.FieldByName('PTODate').AsDateTime;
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

procedure TfrmInstallersPTO.datInstallersPTONewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PTODate').AsDateTime := StrToDate(FSelectedDate);
  DataSet.FieldByName('CallIn').AsBoolean := False;
end;

procedure TfrmInstallersPTO.tcMainDeptClick(Sender: TObject);
begin
  GetEmployees;
  GetCalendarPTO;
  GetInstallersPTO;
end;

procedure TfrmInstallersPTO.FormShow(Sender: TObject);
begin

  FSelectedDate := DateToStr(Date);
  FMonthStart := StartofTheMonth(Date);
  FMonthEnd   := EndofTheMonth(Date);

  plMonth.Date := StrToDate(FSelectedDate);
  lbDate.Caption := FSelectedDate;

  SetUpNonWorkDays;

  GetEmployees;
  GetCalendarPTO;
  GetInstallersPTO;
end;

procedure TfrmInstallersPTO.GetCalendarPTO;
begin
  qryCalendarPTO.Close;
  qryCalendarPTO.ParamByName('MonthStart').AsDateTime := FMonthStart;
  qryCalendarPTO.ParamByName('MonthEnd').AsDateTime := FMonthEnd;
  qryCalendarPTO.Open;
end;

procedure TfrmInstallersPTO.GetInstallersPTO;
begin
  datInstallersPTO.Close;
  datInstallersPTO.ParamByName('Date').Value := FSelectedDate;
  datInstallersPTO.Open;
end;

procedure TfrmInstallersPTO.GetEmployees;
begin
  qryEmployees.Close;
  qryEmployees.Open;
end;

procedure TfrmInstallersPTO.MultiMonth1Click(Sender: TObject);
var
  frmInstallersPTOYear: TfrmInstallersPTOYear;
begin
  inherited;
  if datInstallersPTO.State in [dsEdit, dsInsert] then datInstallersPTO.Post;

  Screen.Cursor := crSQLWait;
  frmInstallersPTOYear := TfrmInstallersPTOYear.Create(Self);
  try
    frmInstallersPTOYear.ShowModal;
  finally
    frmInstallersPTOYear.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmInstallersPTO.PCTCalendar1Click(Sender: TObject);
var
  frmPCTCalendar: TfrmPCTCalendar;
begin
  inherited;
  if datInstallersPTO.State in [dsEdit, dsInsert] then datInstallersPTO.Post;

  Screen.Cursor := crSQLWait;
  frmPCTCalendar := TfrmPCTCalendar.Create(Self);
  try
    frmPCTCalendar.ShowModal;
  finally
    frmPCTCalendar.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmInstallersPTO.plMonthDayDraw(Sender: TObject; Date: TDateTime;
  Canvas: TCanvas; ARect: TRect; Selected: Boolean);
begin
  if cdsNonWorkDays.Locate('CalendarDays',Date,[]) then
  begin
    Canvas.TextOut(
      ARect.Left+25,
      Round((ARect.Top+ARect.Bottom) / 2)-10,
      cdsnonWorkDays.FieldByName('WorkorderDays').AsString);
  end;
end;

procedure TfrmInstallersPTO.plMonthItemSelect(Sender: TObject; Item: TPlannerItem);
begin
  FSelectedDate := Item.DBKey;
  lbDate.Caption := Item.DBKey;

  GetInstallersPTO;
end;

procedure TfrmInstallersPTO.plMonthMonthChange(Sender: TObject; origDate,
  newDate: TDateTime);
begin
  FMonthStart := StartofTheMonth(newDate);
  FMonthEnd   := EndofTheMonth(newDate);
  GetCalendarPTO;
end;

procedure TfrmInstallersPTO.SetupNonWorkDays;
begin
  cdsNonWorkDays.Close;
  cdsNonWorkDays.Open;
end;

end.

