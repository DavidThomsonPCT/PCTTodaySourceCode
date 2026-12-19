unit ufrmCalendarForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, dxSkinsCore, cxGraphics, cxDropDownEdit, cxDBEdit,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxCalendar, StdCtrls,
  DB, Provider, DBClient, ADODB, cxLookAndFeels, cxLookAndFeelPainters,
  System.UITypes, Vcl.AppEvnts, dxUIAClasses;

type
  TfrmCalendarForm = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton4: TToolButton;
    lblCalendarDays: TLabel;
    lblOfficeWorkDays: TLabel;
    dbCalendarDays: TcxDBDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    edMfgWorkHrs: TcxDBTextEdit;
    edEndRange: TcxDBTextEdit;
    edTotalTeamMembers: TcxDBTextEdit;
    edMfgLF: TcxDBTextEdit;
    dbOrderDoors: TcxDBDateEdit;
    cbOfficeWorkDays: TcxDBComboBox;
    cbWorkorderDays: TcxDBComboBox;
    Label7: TLabel;
    edEmpTaskHours: TcxDBTextEdit;
    cmdUpdateMfgScheduleEmpTaskHours: TADOCommand;
    spUpdateMfgScheduleEmpTaskHours: TADOStoredProc;
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure edTotalTeamMembersExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FID: integer;
    { Private declarations }
    function IsWorkHoursValidate(): boolean;
  public
    { Public declarations }
    property ID: integer read FID write FID;
  end;

var
  frmCalendarForm: TfrmCalendarForm;

implementation

uses
  udmCalendar;

{$R *.dfm}

procedure TfrmCalendarForm.btnPostClick(Sender: TObject);
begin
  Toolbar1.SetFocus;
  if IsWorkHoursValidate then
  begin
    MessageDlg('Work Hours cannot be 0 when there are Workload Hours.', mtError, [mbOK], 0);
    edMfgWorkHrs.SetFocus;
  end
  else
  begin
    with dmCalendar.qryCalendarForm do
    begin
      Edit;
      Post;
      spUpdateMfgScheduleEmpTaskHours.ExecProc;
    end;
  end;
 end;

procedure TfrmCalendarForm.edTotalTeamMembersExit(Sender: TObject);
begin
  dmCalendar.qryCalendarForm.Post;
  dmCalendar.qryCalendarForm.Refresh;
  dmCalendar.qryCalendarForm.Edit;
  dmCalendar.qryCalendarForm.FieldByName('MfgLF').AsFloat :=
    (dmCalendar.qryCalendarForm.FieldByName('EmpTaskHours').AsFloat) *
      dmCalendar.qryCalendarForm.FieldByName('TotalTeamMembers').AsInteger;
end;

procedure TfrmCalendarForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if dmCalendar.qryCalendarForm.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Discard changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then  dmCalendar.qryCalendarForm.Cancel
    else
    begin
       abort;
    end;
  end;
end;

procedure TfrmCalendarForm.FormShow(Sender: TObject);
begin
  toolbar1.SetFocus;
  with dmCalendar.qryCalendarForm do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM CALENDAR WHERE ID = '+ IntToStr(FID));
    Open;
  end;
end;

function TfrmCalendarForm.IsWorkHoursValidate: boolean;
begin
  // Make sure there are Work Hours when Workload hours has a value
  Result := False;
  Result :=
    ((dmCalendar.qryCalendarForm.FieldByName('MfgLF').AsFloat > 0) and
      (dmCalendar.qryCalendarForm.FieldByName('MfgWorkHours').AsFloat = 0));
end;

end.
