unit ufrmCompanyEventDates;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, PlannerCal, DateUtils,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, uPCTSecureForm,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.UI.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef,
  FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client, FireDAC.Comp.DataSet,
  cxStyles, cxClasses, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel, Vcl.Menus, cxButtons,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxDropDownEdit, cxColorComboBox,
  cxDBEdit, cxTextEdit, cxMaskEdit, cxCalendar, dxCore, dxColorEdit,
  dxDBColorEdit, System.Actions, Vcl.ActnList, cxMemo, cxRichEdit, cxDBRichEdit,
  Vcl.Buttons, System.UITypes;

type
  TfrmCompanyEventDates = class(TPCTSecureForm)
    qryEvents: TFDQuery;
    cxStyleRepository1: TcxStyleRepository;
    styEventColor: TcxStyle;
    JvCaptionPanel1: TJvCaptionPanel;
    pcYear: TPlannerCalendarGroup;
    GroupBox1: TGroupBox;
    btnEventDates: TcxButton;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    shHolidays: TShape;
    shPayDay: TShape;
    shCompanyShutdown: TShape;
    shMFGShutdown: TShape;
    shCompanyMeetings: TShape;
    cxLabel1: TcxLabel;
    btnClosures: TcxButton;
    btnHolidays: TcxButton;
    cmdClosures: TFDCommand;
    cmdHolidays: TFDCommand;
    cxLabel2: TcxLabel;
    datAnnouncements: TFDQuery;
    dsAnnouncements: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryLegendColors: TFDQuery;
    btnSave: TcxButton;
    btnCancel: TcxButton;
    edtCompanyAnnouncements: TcxDBRichEdit;
    procedure FormShow(Sender: TObject);
    procedure btnEventDatesClick(Sender: TObject);
    procedure btnClosuresClick(Sender: TObject);
    procedure btnHolidaysClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure pcYearYearChange(Sender: TObject; origDate, newDate: TDateTime);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSaveClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
  private
    procedure SetCurrentYear;
    procedure GetEvents(const aYear: integer);
    function ColorToHex(const color: TColor): String;
    procedure GetLegendColors;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCompanyEventDates: TfrmCompanyEventDates;

implementation

{$R *.dfm}

uses udmCompanyEvents, ufrmCompanyEventDatesDEF;

procedure TfrmCompanyEventDates.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datAnnouncements.Active and (datAnnouncements.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCompanyEventDates.btnClosuresClick(Sender: TObject);
begin
  inherited;
  cmdClosures.ParamByName('Year').AsInteger := pcYear.StartYear;
  cmdClosures.Execute();
  GetEvents(pcYear.StartYear);
end;

procedure TfrmCompanyEventDates.btnEventDatesClick(Sender: TObject);
var
  frmCompanyEventDatesDEF: TfrmCompanyEventDatesDEF;
begin
  frmCompanyEventDatesDEF := TfrmCompanyEventDatesDEF.Create(Self);
  try
    frmCompanyEventDatesDEF.ShowModal;
  finally
    frmCompanyEventDatesDEF.Release;
    GetEvents(pcYear.StartYear);
  end;
end;

procedure TfrmCompanyEventDates.btnHolidaysClick(Sender: TObject);
begin
  inherited;
  cmdHolidays.ParamByName('Year').AsInteger := pcYear.StartYear;
  cmdHolidays.Execute();
  GetEvents(pcYear.StartYear);
end;

function TfrmCompanyEventDates.ColorToHex(const color: TColor): String;
begin
  Result := '$' + IntToHex(ColorToRGB(color), 6);
end;

procedure TfrmCompanyEventDates.btnCancelClick(Sender: TObject);
begin
  inherited;
  datAnnouncements.Cancel;
end;

procedure TfrmCompanyEventDates.btnSaveClick(Sender: TObject);
begin
  inherited;
  if datAnnouncements.State in [dsEdit, dsInsert] then datAnnouncements.Post;
end;

procedure TfrmCompanyEventDates.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if datAnnouncements.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datAnnouncements.Post
    else
      datAnnouncements.Cancel;
  end;
end;

procedure TfrmCompanyEventDates.FormCreate(Sender: TObject);
begin
  FormRev := '1.0h';
  inherited;
end;

procedure TfrmCompanyEventDates.FormShow(Sender: TObject);
begin
  inherited;
  SetCurrentYear;
  GetEvents(pcYear.StartYear);
  datAnnouncements.Close;
  datAnnouncements.Open();
  GetLegendColors;
end;

procedure TfrmCompanyEventDates.GetEvents(const aYear: integer);
var
  styColor : TcxStyle;
begin
  Screen.Cursor := crHourGlass;
  styColor := TcxStyle.Create(Self);
  try
    pcYear.Events.Clear;

    qryEvents.Close;
    qryEvents.ParamByName('Year').AsInteger := aYear;
    qryEvents.Open();
    while not qryEvents.eof do
    begin
      with pcYear.Events.Add do
      begin
        Date := qryEvents.FieldByName('CalendarDays').AsDateTime;
        Hint := qryEvents.FieldByName('Description').AsString;
        styColor.Color := qryEvents.FieldByName('ColorHex').AsInteger;
        if qryEvents.FieldByName('Shape').AsString = 'Circle' then Shape := evsCircle
        else
        if qryEvents.FieldByName('Shape').AsString = 'Square' then Shape := evsRecLeftUpCircle
        else
        if qryEvents.FieldByName('Shape').AsString = 'Triangle' then Shape := evsTriangle;

        Color := styColor.Color;
      end;

      qryEvents.Next;
    end;

  finally
    Screen.Cursor := crDefault
  end;
end;

procedure TfrmCompanyEventDates.GetLegendColors;
begin

//Company Shutdown	$1CACEA
//Holidays	$E19F64
//MFG Shutdown	$66B0BB
//Pay Day	$00E800

  shHolidays.Brush.Color := clWhite;
  shPayDay.Brush.Color := clWhite;
  shCompanyShutdown.Brush.Color := clWhite;
  shMFGShutdown.Brush.Color := clWhite;
  shCompanyMeetings.Brush.Color := clWhite;

  qryLegendColors.Close;
  qryLegendColors.Open();

  if qryLegendColors.Locate('Description','Holidays',[]) then
  begin
    shHolidays.Brush.Color := qryLegendColors.FieldByName('ColorHex').AsInteger;
  end;

  if qryLegendColors.Locate('Description','PayDay',[]) then
  begin
    shPayDay.Brush.Color := qryLegendColors.FieldByName('ColorHex').AsInteger;
  end;

  if qryLegendColors.Locate('Description','CompanyShutdown',[]) then
  begin
    shCompanyShutdown.Brush.Color := qryLegendColors.FieldByName('ColorHex').AsInteger;
  end;

  if qryLegendColors.Locate('Description','MFGShutdown',[]) then
  begin
    shMFGShutdown.Brush.Color := qryLegendColors.FieldByName('ColorHex').AsInteger;
  end;

  if qryLegendColors.Locate('Description','CompanyMeetings',[]) then
  begin
    shCompanyMeetings.Brush.Color := qryLegendColors.FieldByName('ColorHex').AsInteger;
  end;

  qryLegendColors.Close;
end;

procedure TfrmCompanyEventDates.pcYearYearChange(Sender: TObject; origDate,
  newDate: TDateTime);
begin
  inherited;
  GetEvents(pcYear.StartYear);
end;

procedure TfrmCompanyEventDates.SetCurrentYear;
begin
  pcYear.StartYear := YearOf(Now);
  pcYear.StartMonth := 1;
end;

end.
