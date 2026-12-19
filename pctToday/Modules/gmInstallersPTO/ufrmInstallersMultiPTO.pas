unit ufrmInstallersMultiPTO;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, SYSTEM.UITypes,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  Provider, DBClient, cxContainer, cxLabel, cxDBLabel, StdCtrls, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, PlannerCal, ExtCtrls, ADODB,
  Menus, JvMenus, JvComponentBase, JvSystemPopup, ComCtrls, JvExControls,
  JvGradient, DateUtils, ToolWin, ActnList, cxImageComboBox, cxMaskEdit,
  cxDropDownEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  System.Actions, uPCTSecureForm, dxUIAClasses, dxScrollbarAnnotations,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxMemo;

type
  TfrmInstallersMultiPTO = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    pCal: TPlannerCalendar;
    dsInstallersPTO: TDataSource;
    btnAssign: TButton;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    Label3: TLabel;
    lkEmployees: TcxImageComboBox;
    dsEmployees: TDataSource;
    qryEmployees: TFDQuery;
    qryValidDates: TFDQuery;
    qryInvalidDates: TFDQuery;
    datInstallersPTO: TFDQuery;
    grd: TcxGrid;
    tv: TcxGridDBTableView;
    tvID: TcxGridDBColumn;
    tvFullName: TcxGridDBColumn;
    tvBadgeNumber: TcxGridDBColumn;
    tvPTODate: TcxGridDBColumn;
    tvComments: TcxGridDBColumn;
    lv: TcxGridLevel;
    updCrew11: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure pCalMonthChange(Sender: TObject; origDate, newDate: TDateTime);
    procedure btnAssignClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure lkEmployeesPropertiesChange(Sender: TObject);
    procedure cbDepartmentPropertiesChange(Sender: TObject);
    procedure datInstallersPTOAfterDelete(DataSet: TDataSet);
    procedure datInstallersPTOAfterPost(DataSet: TDataSet);
  private
    FBadgeNumber: Integer;
    procedure GetEmployees();
    procedure GetPTOData(const aBadgeNumber : Integer; const aStartDate, aEndDate: TDateTime);
    procedure SetCalanderEvents();
    { Private declarations }
  public
    { Public declarations }
    property BadgeNumber: Integer read FBadgeNumber write FBadgeNumber;
  end;

var
  frmInstallersMultiPTO: TfrmInstallersMultiPTO;

implementation

uses udmInstallersPTO;

{$R *.dfm}

procedure TfrmInstallersMultiPTO.acCancelExecute(Sender: TObject);
begin
  datInstallersPTO.CancelUpdates;
  Close;
end;

procedure TfrmInstallersMultiPTO.acSaveExecute(Sender: TObject);
begin
//  inherited;
  if datInstallersPTO.State in [dsEdit, dsInsert] then datInstallersPTO.Post;
  Close;
end;

procedure TfrmInstallersMultiPTO.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datInstallersPTO.Active and (datInstallersPTO.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmInstallersMultiPTO.btnAssignClick(Sender: TObject);
var
  FStartDate, FEndDate: TDateTime;
  I: Integer;
begin
  FStartDate := pCal.Dates[0].Date;
  FEndDate := pCal.Dates[pCal.Dates.Count-1].Date;

  qryValidDates.Close;
  qryValidDates.ParamByName('StartDate').AsDateTime := FStartDate;
  qryValidDates.ParamByName('EndDate').AsDateTime := FEndDate;
  qryValidDates.Open;

  for I := 0 to pCal.Dates.Count - 1 do
  begin
    if qryValidDates.Locate('CalendarDays',pCal.Dates[I].Date,[]) then
    begin
      if not(datInstallersPTO.Locate('PTODate',pCal.Dates[I].Date,[])) then
      begin
        datInstallersPTO.Insert;
        datInstallersPTO.FieldByName('BadgeNumber').AsInteger := FBadgeNumber;
        datInstallersPTO.FieldByName('PTODate').AsDateTime := pCal.Dates[I].Date;
        datInstallersPTO.Post;
      end;
    end;
  end;
end;

procedure TfrmInstallersMultiPTO.cbDepartmentPropertiesChange(Sender: TObject);
begin
  GetEmployees();
end;

procedure TfrmInstallersMultiPTO.datInstallersPTOAfterDelete(DataSet: TDataSet);
begin
  updCrew11.ParamByName('BadgeNumber').AsInteger := DataSet.FieldByName('BadgeNumber').AsInteger;
  updCrew11.ParamByName('PTODate').AsDateTime := DataSet.FieldByName('PTODate').AsDateTime;
  updCrew11.ParamByName('Delete').AsBoolean := True;
  updCrew11.Execute();
end;

procedure TfrmInstallersMultiPTO.datInstallersPTOAfterPost(DataSet: TDataSet);
begin
  updCrew11.ParamByName('BadgeNumber').AsInteger := DataSet.FieldByName('BadgeNumber').AsInteger;
  updCrew11.ParamByName('PTODate').AsDateTime := DataSet.FieldByName('PTODate').AsDateTime;
  updCrew11.ParamByName('Delete').AsBoolean := False;
  updCrew11.Execute();
end;

procedure TfrmInstallersMultiPTO.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
//  inherited;
  if datInstallersPTO.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datInstallersPTO.Post
    else
      datInstallersPTO.Cancel;
  end;
end;

procedure TfrmInstallersMultiPTO.FormShow(Sender: TObject);
begin
  GetEmployees();
  pCal.Date := Date;
end;

procedure TfrmInstallersMultiPTO.GetEmployees();
begin
  qryEmployees.Close;
  qryEmployees.Open;

  lkEmployees.Properties.Items.Clear;
  while not qryEmployees.eof do
  begin
    with lkEmployees.Properties.Items.Add do
    begin
      Value :=  qryEmployees.FieldByName('InstallerBadgeNumber').AsString;
      Description :=  qryEmployees.FieldByName('FullName').AsString;
    end;
    qryEmployees.Next;
  end;
  lkEmployees.ItemIndex := -1;
end;

procedure TfrmInstallersMultiPTO.GetPTOData(const aBadgeNumber: Integer;
  const aStartDate, aEndDate: TDateTime);
begin
  datInstallersPTO.Close;
  datInstallersPTO.ParamByName('BadgeNumber').AsInteger := aBadgeNumber;
  datInstallersPTO.ParamByName('StartDate').AsDateTime := aStartDate;
  datInstallersPTO.ParamByName('EndDate').AsDateTime := aEndDate;
  datInstallersPTO.Open;
end;

procedure TfrmInstallersMultiPTO.lkEmployeesPropertiesChange(Sender: TObject);
begin
  FBadgeNumber := lkEmployees.Properties.Items[lkEmployees.ItemIndex].Value;
  GetPTOData(FBadgeNumber, StartOfTheMonth(pCal.Date), EndOfTheMonth(pCal.Date));
  SetCalanderEvents;
  pCal.Enable := FBadgeNumber <> 0;
end;

procedure TfrmInstallersMultiPTO.pCalMonthChange(Sender: TObject; origDate,
  newDate: TDateTime);
begin
  GetPTOData(FBadgeNumber, StartOfTheMonth(pCal.Date), EndOfTheMonth(pCal.Date));
  SetCalanderEvents;
end;

procedure TfrmInstallersMultiPTO.SetCalanderEvents;
begin
  Screen.Cursor := crHourGlass;
  try
    pCal.Events.Clear;
    qryInvalidDates.ParamByName('StartDate').AsDateTime := StartOfTheMonth(pCal.Date);
    qryInvalidDates.ParamByName('EndDate').AsDateTime := EndOfTheMonth(pCal.Date);
    qryInvalidDates.Open;
    while not qryInvalidDates.Eof do
    begin
      with pCal.Events.Add do
      begin
        Date := qryInvalidDates.FieldByName('CalendarDays').AsDateTime;
        Hint := qryInvalidDates.FieldByName('WorkOrderDays').AsString;
        Shape := evsRectangle;
        FontColor := clBlue;
        Color := clRed;
      end;
      qryInvalidDates.Next;
    end;
    qryInvalidDates.Close;

    datInstallersPTO.First;
    while not datInstallersPTO.eof do
    begin
      with pCal.Events.Add do
      begin
        Date := datInstallersPTO.FieldByName('PTODate').AsDateTime;
        Hint := 'PTO';
        Shape := evsRectangle;
        FontColor := clBlue;
        Color := clGreen;
      end;
      datInstallersPTO.Next;
    end;

  finally
    datInstallersPTO.First;
    Screen.Cursor := crDefault
  end;
end;

end.
