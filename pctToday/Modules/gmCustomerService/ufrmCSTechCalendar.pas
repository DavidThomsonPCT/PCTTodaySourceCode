unit ufrmCSTechCalendar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Data.Win.ADODB, cxCurrencyEdit, cxTextEdit, cxCalendar, cxTimeEdit,
  cxContainer, Planner, PlannerMonthView, DBPlannerMonthView, cxMaskEdit,
  cxDropDownEdit, Vcl.Buttons, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Datasnap.DBClient,
  Datasnap.Provider, System.DateUtils, JvExControls, JvLabel, JvDBControls,
  System.Actions, Vcl.ActnList, System.UITypes, dxUIAClasses;

type
  TfrmCSTechCalendar = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    pnlCalendar: TPanel;
    pnlGrids: TPanel;
    pnlScheduledWork: TJvCaptionPanel;
    pnlTimeOff: TJvCaptionPanel;
    Splitter1: TSplitter;
    tvWork: TcxGridDBTableView;
    lvWork: TcxGridLevel;
    grdWork: TcxGrid;
    tvOff: TcxGridDBTableView;
    lvOff: TcxGridLevel;
    grdOff: TcxGrid;
    qryWork: TADODataSet;
    dsWork: TDataSource;
    tvWorkID: TcxGridDBColumn;
    tvWorkJobID: TcxGridDBColumn;
    tvWorkJobNum: TcxGridDBColumn;
    tvWorkPart: TcxGridDBColumn;
    tvWorkwonum: TcxGridDBColumn;
    tvWorkJob_Location: TcxGridDBColumn;
    tvWorkStop_Num: TcxGridDBColumn;
    tvWorkCSTechnician: TcxGridDBColumn;
    tvWorkwoapptdate: TcxGridDBColumn;
    tvWorkwoApptTime: TcxGridDBColumn;
    tvWorkAppointmentLength: TcxGridDBColumn;
    qryTimeOff: TADODataSet;
    dsTimeOff: TDataSource;
    tvOffID: TcxGridDBColumn;
    tvOffCSTechnician: TcxGridDBColumn;
    tvOffTimeOffDate: TcxGridDBColumn;
    tvOffHoursOff: TcxGridDBColumn;
    tvOffTimeOffType: TcxGridDBColumn;
    tvOffTimeOffTime: TcxGridDBColumn;
    pnlCalendarTitle: TPanel;
    lbDate: TLabel;
    plMonth: TDBPlannerMonthView;
    Splitter2: TSplitter;
    dsCalendar: TDataSource;
    qryCalendar: TADODataSet;
    qryNonWorkDays: TADODataSet;
    dspNonWorkDays: TDataSetProvider;
    cdsNonWorkDays: TClientDataSet;
    Panel1: TPanel;
    ToolBar2: TToolBar;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    btnNew: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure plMonthDayDraw(Sender: TObject; Date: TDateTime; Canvas: TCanvas;
      ARect: TRect; Selected: Boolean);
    procedure plMonthItemSelect(Sender: TObject; Item: TPlannerItem);
    procedure plMonthMonthChanged(Sender: TObject; origDate,
      newDate: TDateTime);
    procedure tvOffEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvOffDblClick(Sender: TObject);
    procedure tvWorkCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
  private
    FSelectedDate: string;
    FMonthStart, FMonthEnd: TDateTime;
    procedure GetWork(const aDate: TDateTime);
    procedure GetTimeOff(const aDate: TDateTime);
    procedure GetCalendarData;
    procedure SetupNonWorkDays;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCSTechCalendar: TfrmCSTechCalendar;

implementation

{$R *.dfm}

uses uDMWorkorder, ufrmCSTechTimeOff;

{ TfrmCSTechCalendar }

procedure TfrmCSTechCalendar.acNewExecute(Sender: TObject);
var
  frmCSTechTimeOff: TfrmCSTechTimeOff;
begin
  frmCSTechTimeOff := TfrmCSTechTimeOff.Create(Self);
  try
    frmCSTechTimeOff.ID := 0;
    frmCSTechTimeOff.ShowModal;
  finally
    frmCSTechTimeOff.Release;
    GetWork(Now);
    GetTimeOff(Now);
    GetCalendarData;
  end;
end;

procedure TfrmCSTechCalendar.btnRefreshClick(Sender: TObject);
begin
  GetWork(StrToDate(FSelectedDate));
  GetTimeOff(StrToDate(FSelectedDate));
  GetCalendarData;
end;

procedure TfrmCSTechCalendar.FormShow(Sender: TObject);
begin
  FSelectedDate := DateToStr(Date);
  FMonthStart := StartofTheMonth(Date);
  FMonthEnd   := EndofTheMonth(Date);

  plMonth.Date := StrToDate(FSelectedDate);
  lbDate.Caption := FSelectedDate;

  plMonth.Date := StrToDate(FSelectedDate);
  lbDate.Caption := FSelectedDate;

  SetUpNonWorkDays;
  GetWork(Now);
  GetTimeOff(Now);
  GetCalendarData;
end;

procedure TfrmCSTechCalendar.GetCalendarData;
begin
  qryCalendar.Close;
  qryCalendar.Parameters.ParamByName('MonthStart').Value := FMonthStart;
  qryCalendar.Parameters.ParamByName('MonthEnd').Value := FMonthEnd;
  qryCalendar.Open;
end;

procedure TfrmCSTechCalendar.GetTimeOff(const aDate: TDateTime);
begin
  qryTimeOff.Close;
  qryTimeOff.Parameters.ParamByName('AppointmentDate').Value := aDate;
  qryTimeOff.Open;
  tvOff.DataController.Groups.FullExpand;
end;

procedure TfrmCSTechCalendar.GetWork(const aDate: TDateTime);
begin
  qryWork.Close;
  qryWork.Parameters.ParamByName('AppointmentDate').Value := aDate;
  qryWork.Open;
  tvWork.DataController.Groups.FullExpand;
end;

procedure TfrmCSTechCalendar.plMonthDayDraw(Sender: TObject; Date: TDateTime;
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

procedure TfrmCSTechCalendar.plMonthItemSelect(Sender: TObject;
  Item: TPlannerItem);
begin
  FSelectedDate := Item.DBKey;
  lbDate.Caption := Item.DBKey;

  GetWork(StrToDate(FSelectedDate));
  GetTimeOff(StrToDate(FSelectedDate));
end;

procedure TfrmCSTechCalendar.plMonthMonthChanged(Sender: TObject; origDate,
  newDate: TDateTime);
begin
  FMonthStart := StartofTheMonth(newDate);
  FMonthEnd   := EndofTheMonth(newDate);
  GetWork(FMonthStart);
  GetTimeOff(FMonthEnd);
  GetCalendarData;
end;

procedure TfrmCSTechCalendar.SetupNonWorkDays;
begin
  cdsNonWorkDays.Close;
  cdsNonWorkDays.Open;
end;

procedure TfrmCSTechCalendar.tvOffDblClick(Sender: TObject);
var
  frmCSTechTimeOff: TfrmCSTechTimeOff;
  iRecordID : Integer;
  sID: String;
begin
  if tvOff.Controller.SelectedRecordCount < 1 then exit;
  iRecordID :=  tvOff.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvOff.DataController.GetValue(iRecordID, tvOffID.Index));

  frmCSTechTimeOff := TfrmCSTechTimeOff.Create(Self);
  try
    frmCSTechTimeOff.ID := StrToIntDef(sID,0);
    frmCSTechTimeOff.ShowModal;
  finally
    frmCSTechTimeOff.Release;
  end;
end;

procedure TfrmCSTechCalendar.tvOffEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmCSTechCalendar.tvWorkCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

end.
