unit ufrmCSTechnicianCalendar;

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
  System.Types, Planner, cxTimeEdit, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, PlannerMonthView, DBPlannerMonthView, Datasnap.Provider,
  Datasnap.DBClient, System.Actions, Vcl.ActnList, dxUIAClasses,
  dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmCSTechnicianCalendar = class(TPCTSecureForm)
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    dsCalendar: TDataSource;
    cdsNonWorkDays: TClientDataSet;
    dspNonWorkDays: TDataSetProvider;
    qryCalendar: TFDQuery;
    qryNonWorkDays: TFDQuery;
    pnlCalendar: TPanel;
    pnlCalendarTitle: TPanel;
    lbDate: TLabel;
    plMonth: TDBPlannerMonthView;
    Splitter2: TSplitter;
    dsWork: TDataSource;
    dsTimeOff: TDataSource;
    qryWork: TFDQuery;
    qryTimeOff: TFDQuery;
    pnlGrids: TPanel;
    Splitter1: TSplitter;
    pnlScheduledWork: TJvCaptionPanel;
    grdWork: TcxGrid;
    tvWork: TcxGridDBTableView;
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
    lvWork: TcxGridLevel;
    pnlTimeOff: TJvCaptionPanel;
    grdOff: TcxGrid;
    tvOff: TcxGridDBTableView;
    tvOffID: TcxGridDBColumn;
    tvOffCSTechnician: TcxGridDBColumn;
    tvOffTimeOffDate: TcxGridDBColumn;
    tvOffTimeOffType: TcxGridDBColumn;
    tvOffTimeOffTime: TcxGridDBColumn;
    tvOffHoursOff: TcxGridDBColumn;
    lvOff: TcxGridLevel;
    Panel1: TPanel;
    ToolBar2: TToolBar;
    ToolButton2: TToolButton;
    btnNew: TToolButton;
    ActionList1: TActionList;
    acNew: TAction;
    btnRefresh: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvCSTechnicianCalendarEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCSTechnicianCalendarCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure plMonthDayDraw(Sender: TObject; Date: TDateTime; Canvas: TCanvas;
      ARect: TRect; Selected: Boolean);
    procedure plMonthItemSelect(Sender: TObject; Item: TPlannerItem);
    procedure plMonthMonthChanged(Sender: TObject; origDate,
      newDate: TDateTime);
    procedure tvWorkCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvWorkEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvOffDblClick(Sender: TObject);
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
  frmCSTechnicianCalendar: TfrmCSTechnicianCalendar;

implementation

uses uGasBinder, ufrmCSTechnicianTimeOff, uGridOperations, udmCSTechnicianCalendar;

{$R *.dfm}

procedure TfrmCSTechnicianCalendar.acNewExecute(Sender: TObject);
var
  frmCSTechnicianTimeOff: TfrmCSTechnicianTimeOff;
begin
  frmCSTechnicianTimeOff := TfrmCSTechnicianTimeOff.Create(Self);
  try
    frmCSTechnicianTimeOff.ID := 0;
    frmCSTechnicianTimeOff.ShowModal;
  finally
    frmCSTechnicianTimeOff.Release;
    GetWork(Now);
    GetTimeOff(Now);
    GetCalendarData;
  end;
end;

procedure TfrmCSTechnicianCalendar.FormCreate(Sender: TObject);
begin
  FormRev := '1.0h';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmCSTechnicianCalendar.FormShow(Sender: TObject);
begin
  inherited;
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

procedure TfrmCSTechnicianCalendar.GetCalendarData;
begin
  qryCalendar.Close;
  qryCalendar.ParamByName('MonthStart').AsDateTime := FMonthStart;
  qryCalendar.ParamByName('MonthEnd').AsDateTime := FMonthEnd;
  qryCalendar.Open;
end;

procedure TfrmCSTechnicianCalendar.GetTimeOff(const aDate: TDateTime);
begin
  qryTimeOff.Close;
  qryTimeOff.ParamByName('AppointmentDate').AsDateTime := aDate;
  qryTimeOff.Open;
  tvOff.DataController.Groups.FullExpand;
end;

procedure TfrmCSTechnicianCalendar.GetWork(const aDate: TDateTime);
begin
  qryWork.Close;
  qryWork.ParamByName('AppointmentDate').AsDateTime := aDate;
  qryWork.Open;
  tvWork.DataController.Groups.FullExpand;
end;

procedure TfrmCSTechnicianCalendar.plMonthDayDraw(Sender: TObject;
  Date: TDateTime; Canvas: TCanvas; ARect: TRect; Selected: Boolean);
begin
  inherited;
  if cdsNonWorkDays.Locate('CalendarDays',Date,[]) then
  begin
    Canvas.TextOut(
      ARect.Left+25,
      Round((ARect.Top+ARect.Bottom) / 2)-10,
      cdsnonWorkDays.FieldByName('WorkorderDays').AsString);
  end;
end;

procedure TfrmCSTechnicianCalendar.plMonthItemSelect(Sender: TObject;
  Item: TPlannerItem);
begin
  inherited;
  FSelectedDate := Item.DBKey;
  lbDate.Caption := Item.DBKey;

  GetWork(StrToDate(FSelectedDate));
  GetTimeOff(StrToDate(FSelectedDate));
end;

procedure TfrmCSTechnicianCalendar.plMonthMonthChanged(Sender: TObject; origDate,
  newDate: TDateTime);
begin
  inherited;
  FMonthStart := StartofTheMonth(newDate);
  FMonthEnd   := EndofTheMonth(newDate);
  GetWork(FMonthStart);
  GetTimeOff(FMonthEnd);
  GetCalendarData;
end;

procedure TfrmCSTechnicianCalendar.SetupNonWorkDays;
begin
  cdsNonWorkDays.Close;
  cdsNonWorkDays.Open;
end;

procedure TfrmCSTechnicianCalendar.btnRefreshClick(Sender: TObject);
begin
  inherited;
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

procedure TfrmCSTechnicianCalendar.tvCSTechnicianCalendarCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCSTechnicianCalendar.tvCSTechnicianCalendarEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmCSTechnicianCalendar.tvOffDblClick(Sender: TObject);
var
  frmCSTechnicianTimeOff: TfrmCSTechnicianTimeOff;
  iRecordID : Integer;
  sID: String;
begin
  inherited;
  if tvOff.Controller.SelectedRecordCount < 1 then exit;
  iRecordID :=  tvOff.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvOff.DataController.GetValue(iRecordID, tvOffID.Index));

  frmCSTechnicianTimeOff := TfrmCSTechnicianTimeOff.Create(Self);
  try
    frmCSTechnicianTimeOff.ID := StrToIntDef(sID,0);
    frmCSTechnicianTimeOff.ShowModal;
  finally
    frmCSTechnicianTimeOff.Release;
  end;
end;

procedure TfrmCSTechnicianCalendar.tvWorkCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmCSTechnicianCalendar.tvWorkEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


