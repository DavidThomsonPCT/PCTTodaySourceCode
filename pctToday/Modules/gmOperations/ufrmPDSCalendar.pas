unit ufrmPDSCalendar;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, JvCalendar, Grids,
  cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, ToolWin, PCTCollapseAll,
  PCTExpandAll, PCTRefreshButton, PCTResetGrid, cxCurrencyEdit,
  cxLookAndFeelPainters, StdCtrls, cxButtons, ADODB, Spin, cxLookAndFeels,
  cxNavigator, dxDateRanges, System.UITypes, System.DateUtils,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, System.Actions,
  Vcl.ActnList, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxDropDownEdit,
  cxContainer, cxLabel;

type
  TfrmPDSCalendar = class(TForm)
    cxStyleRepository1: TcxStyleRepository;
    styHoliday: TcxStyle;
    styWeekEnd: TcxStyle;
    styBold: TcxStyle;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    seperator1: TToolButton;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    seperator2: TToolButton;
    datCalendar: TFDQuery;
    dsCalendar: TDataSource;
    ActionList1: TActionList;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    grdCalendar: TcxGrid;
    tvCalendar: TcxGridDBTableView;
    tvCalendarID: TcxGridDBColumn;
    tvCalendarCalendarDays: TcxGridDBColumn;
    tvCalendarWeekDays: TcxGridDBColumn;
    tvCalendarOfficeWorkdays: TcxGridDBColumn;
    tvCalendarWorkorderDays: TcxGridDBColumn;
    lvCalendar: TcxGridLevel;
    acSave: TAction;
    acCancel: TAction;
    tvCalendarPDSWorkDays: TcxGridDBColumn;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    tvCalendarPCTOfficeSchedule: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvCalendarEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnResetClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvCalendarCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvCalendarStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure tvCalendarOfficeWorkdaysStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
    YearBeginning, YearEnding: TDateTime;
    procedure SaveData;
    procedure GetCalendarData;
  public
    { Public declarations }
  end;

var
  frmPDSCalendar: TfrmPDSCalendar;

implementation

uses
  udmOperations, uGasBinder, ufrmDateRangeDlg, uGridOperations;

{$R *.dfm}

procedure TfrmPDSCalendar.tvCalendarCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPDSCalendar.tvCalendarEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (AItem = tvCalendarPDSWorkDays) or (AItem = tvCalendarPCTOfficeSchedule) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmPDSCalendar.tvCalendarOfficeWorkdaysStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
 if VarToStr(ARecord.Values[Aitem.Index]) = 'Holiday' then AStyle := styHoliday
 else
 if VarToStr(ARecord.Values[Aitem.Index]) = 'Closure' then AStyle := styHoliday
 else
 if VarToStr(ARecord.Values[Aitem.Index]) = 'Weekend' then AStyle := styWeekend
end;

procedure TfrmPDSCalendar.tvCalendarStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  calDate: TcxCustomGridTableItem;
  today: string;
begin
  inherited;
  calDate := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalendarDays');
  today := FormatDateTime('m/d/yyyy',Now);

  if (calDate <> nil) and
      (VarToStr(ARecord.Values[calDate.Index]) = today) then
    aStyle := styBold;
end;

procedure TfrmPDSCalendar.acCancelExecute(Sender: TObject);
begin
  if datCalendar.State in [dsEdit, dsInsert] then datCalendar.Post;
  if datCalendar.ChangeCount > 0 then datCalendar.CancelUpdates;
end;

procedure TfrmPDSCalendar.acSaveExecute(Sender: TObject);
begin
  SaveData;
end;

procedure TfrmPDSCalendar.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datCalendar.Active and
    ((datCalendar.State in [dsEdit, dsInsert]) or (datCalendar.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPDSCalendar.btnDateRangeClick(Sender: TObject);
var
  frmDateRangeDlg: TfrmDateRangeDlg;
begin
  frmDateRangeDlg := TfrmDateRangeDlg.Create(Self);
  try
    frmDateRangeDlg.Top:= btnDateRange.Top + 20;
    frmDateRangeDlg.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRangeDlg.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRangeDlg.StartDate;
      YearEnding    := frmDateRangeDlg.EndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
    end;
  finally
    frmDateRangeDlg.Release;
    GetCalendarData;
  end;
end;

procedure TfrmPDSCalendar.btnResetClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  GetCalendarData;
end;

procedure TfrmPDSCalendar.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datCalendar.State in [dsEdit, dsInsert] then datCalendar.Post;
  if datCalendar.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveData
    else
      datCalendar.CancelUpdates;
  end;
end;

procedure TfrmPDSCalendar.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvCalendar);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));

  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  GetCalendarData;

  if tvCalendar.DataController.Search.Locate(tvCalendarCalendarDays.Index, FormatDateTime('mm/dd/yy',Now)) then
  begin
    tvCalendar.Controller.TopRowIndex := tvCalendar.Controller.FocusedRowIndex -
      tvCalendar.ViewInfo.VisibleRecordCount div 2;
  end;
end;

procedure TfrmPDSCalendar.SaveData;
var
  iErrors: integer;
begin
  if datCalendar.State in [dsEdit, dsInsert] then datCalendar.Post;
  if datCalendar.ChangeCount > 0 then
  begin
    dmOperations.conMPCS.StartTransaction;
    iErrors := datCalendar.ApplyUpdates;
    if iErrors = 0 then
    begin
      datCalendar.CommitUpdates;
      dmOperations.conMPCS.Commit;
    end
    else
    dmOperations.conMPCS.Rollback;
  end;
end;

procedure TfrmPDSCalendar.GetCalendarData;
begin
  datCalendar.Close;
  datCalendar.ParamByName('StartDate').AsDateTime := YearBeginning;
  datCalendar.ParamByName('EndDate').AsDateTime := YearEnding;
  datCalendar.Open;
end;

end.
