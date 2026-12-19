unit ufrmEmployeeMultiPTO;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, System.UITypes,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  Provider, DBClient, cxContainer, cxLabel, cxDBLabel, StdCtrls, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, PlannerCal, ExtCtrls, ADODB,
  Menus, JvMenus, JvComponentBase, JvSystemPopup, ComCtrls, JvExControls,
  JvGradient, DateUtils, ToolWin, ActnList, cxImageComboBox, cxMaskEdit,
  cxDropDownEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  System.Actions, uPCTSecureForm, dxUIAClasses, dxScrollbarAnnotations,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmEmployeeMultiPTO = class(TForm)
    qryValidDates: TADODataSet;
    Panel1: TPanel;
    Panel2: TPanel;
    pCal: TPlannerCalendar;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    datEmployeePTO: TADODataSet;
    cdsEmployeePTO: TClientDataSet;
    dspEmployeePTO: TDataSetProvider;
    dsEmployeePTO: TDataSource;
    tvID: TcxGridDBColumn;
    tvEmployeeID: TcxGridDBColumn;
    tvPTODate: TcxGridDBColumn;
    tvCallIn: TcxGridDBColumn;
    tvPartial: TcxGridDBColumn;
    tvComments: TcxGridDBColumn;
    btnAssign: TButton;
    qryInvalidDates: TADODataSet;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    Label2: TLabel;
    cbDepartment: TcxComboBox;
    Label3: TLabel;
    lkEmployees: TcxImageComboBox;
    qryDepartment: TADODataSet;
    qryEmployees: TADODataSet;
    dsDepartment: TDataSource;
    dsEmployees: TDataSource;
    tvLOA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure pCalMonthChange(Sender: TObject; origDate, newDate: TDateTime);
    procedure btnAssignClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure lkEmployeesPropertiesChange(Sender: TObject);
    procedure cbDepartmentPropertiesChange(Sender: TObject);
  private
    FEmployeeID: Integer;
    FDepartment: string;
    procedure GetEmployees(const aDepartment: String);
    procedure GetPTOData(const aEmployeeID : Integer; const aStartDate, aEndDate: TDateTime);
    procedure SetCalanderEvents();
    procedure SetEmployeeID(const Value: Integer);
    procedure SetDepartment(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    property EmployeeID: Integer read FEmployeeID write SetEmployeeID;
    property Department: string read FDepartment write SetDepartment;
  end;

var
  frmEmployeeMultiPTO: TfrmEmployeeMultiPTO;

implementation

uses udmEmployeePTO;

{$R *.dfm}

procedure TfrmEmployeeMultiPTO.acCancelExecute(Sender: TObject);
begin
//  inherited;
  if cdsEmployeePTO.State in [dsEdit, dsInsert] then cdsEmployeePTO.Post;
  cdsEmployeePTO.CancelUpdates;
end;

procedure TfrmEmployeeMultiPTO.acSaveExecute(Sender: TObject);
begin
//  inherited;
  if cdsEmployeePTO.State in [dsEdit, dsInsert] then cdsEmployeePTO.Post;
  if cdsEmployeePTO.ChangeCount > 0 then  cdsEmployeePTO.ApplyUpdates(0);
end;

procedure TfrmEmployeeMultiPTO.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
//  inherited;
  if (cdsEmployeePTO.Active)  then
  begin
    acCancel.Enabled :=
      ((cdsEmployeePTO.ChangeCount > 0) or (cdsEmployeePTO.State in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((cdsEmployeePTO.ChangeCount > 0) or (cdsEmployeePTO.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmEmployeeMultiPTO.btnAssignClick(Sender: TObject);
var
  FStartDate, FEndDate: TDateTime;
  I: Integer;
begin
//  inherited;
  FStartDate := pCal.Dates[0].Date;
  FEndDate := pCal.Dates[pCal.Dates.Count-1].Date;

  qryValidDates.Close;
  qryValidDates.Parameters.ParamByName('StartDate').Value := FStartDate;
  qryValidDates.Parameters.ParamByName('EndDate').Value := FEndDate;
  qryValidDates.Open;

  for I := 0 to pCal.Dates.Count - 1 do
  begin
    if qryValidDates.Locate('CalendarDays',pCal.Dates[I].Date,[]) then
    begin
      if not(cdsEmployeePTO.Locate('PTODate',pCal.Dates[I].Date,[])) then
      begin
        cdsEmployeePTO.Insert;
        cdsEmployeePTO.FieldByName('EmployeeID').AsInteger := FEmployeeID;
        cdsEmployeePTO.FieldByName('PTODate').AsDateTime := pCal.Dates[I].Date;
        cdsEmployeePTO.FieldByName('CallIn').AsBoolean := False;
        cdsEmployeePTO.FieldByName('Partial').AsBoolean := False;
        cdsEmployeePTO.FieldByName('LOA').AsBoolean := False;
        cdsEmployeePTO.Post;
      end;
    end;
  end;
end;

procedure TfrmEmployeeMultiPTO.cbDepartmentPropertiesChange(Sender: TObject);
begin
//  inherited;
  GetEmployees(cbDepartment.Properties.Items[cbDepartment.ItemIndex]);
end;

procedure TfrmEmployeeMultiPTO.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
//  inherited;
  if cdsEmployeePTO.State in [dsEdit, dsInsert] then cdsEmployeePTO.Post;
  if cdsEmployeePTO.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsEmployeePTO.ApplyUpdates(0)
    else
      cdsEmployeePTO.CancelUpdates;
  end;
end;

procedure TfrmEmployeeMultiPTO.FormShow(Sender: TObject);
begin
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

  GetEmployees(cbDepartment.Properties.Items[cbDepartment.ItemIndex]);

  pCal.Date := Date;
end;

procedure TfrmEmployeeMultiPTO.GetEmployees(const aDepartment: String);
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
  lkEmployees.ItemIndex := -1;
end;

procedure TfrmEmployeeMultiPTO.GetPTOData(const aEmployeeID: Integer;
  const aStartDate, aEndDate: TDateTime);
begin
  cdsEmployeePTO.Close;
  datEmployeePTO.Parameters.ParamByName('EmployeeID').Value := aEmployeeID;
  datEmployeePTO.Parameters.ParamByName('StartDate').Value := aStartDate;
  datEmployeePTO.Parameters.ParamByName('EndDate').Value := aEndDate;
  cdsEmployeePTO.Open;
end;

procedure TfrmEmployeeMultiPTO.lkEmployeesPropertiesChange(Sender: TObject);
begin
//  inherited;
  FEmployeeID := lkEmployees.Properties.Items[lkEmployees.ItemIndex].Value;
  GetPTOData(FEmployeeID, StartOfTheMonth(pCal.Date), EndOfTheMonth(pCal.Date));
  SetCalanderEvents;
end;

procedure TfrmEmployeeMultiPTO.pCalMonthChange(Sender: TObject; origDate,
  newDate: TDateTime);
begin
//  inherited;
  GetPTOData(FEmployeeID, StartOfTheMonth(pCal.Date), EndOfTheMonth(pCal.Date));
  SetCalanderEvents;
end;

procedure TfrmEmployeeMultiPTO.SetCalanderEvents;
begin
  Screen.Cursor := crHourGlass;
  try
    pCal.Events.Clear;
    qryInvalidDates.Parameters.ParamByName('StartDate').Value := StartOfTheMonth(pCal.Date);
    qryInvalidDates.Parameters.ParamByName('EndDate').Value := EndOfTheMonth(pCal.Date);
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

    cdsEmployeePTO.First;
    while not cdsEmployeePTO.eof do
    begin
      with pCal.Events.Add do
      begin
        Date := cdsEmployeePTO.FieldByName('PTODate').AsDateTime;
        Hint := 'PTO';
        Shape := evsRectangle;
        FontColor := clBlue;
        Color := clGreen;
      end;
      cdsEmployeePTO.Next;
    end;

  finally
    cdsEmployeePTO.First;
    Screen.Cursor := crDefault
  end;
end;

procedure TfrmEmployeeMultiPTO.SetDepartment(const Value: string);
begin
  FDepartment := Value;
end;

procedure TfrmEmployeeMultiPTO.SetEmployeeID(const Value: Integer);
begin
  FEmployeeID := Value;
end;

end.
