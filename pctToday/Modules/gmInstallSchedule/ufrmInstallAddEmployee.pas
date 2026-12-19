unit ufrmInstallAddEmployee;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, dxSkinsCore, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, ToolWin, StdCtrls, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.AppEvnts;

type
  TfrmAddEmployee = class(TPCTSecureForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton4: TToolButton;
    cbAddEmployee: TcxLookupComboBox;
    lblNum: TLabel;
    edNumber: TcxTextEdit;
    edPart: TcxTextEdit;
    Label2: TLabel;
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbAddEmployeePropertiesEditValueChanged(Sender: TObject);
    procedure edNumberKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    sDate, sCaller : String;
  end;

var
  frmAddEmployee: TfrmAddEmployee;

implementation
uses ufrmInstallSchedule;

{$R *.dfm}

procedure TfrmAddEmployee.btnPostClick(Sender: TObject);
begin
  inherited;

  if edNumber.Text = '' then begin
    MessageDlg('Please enter your Job/WO # before saving.', mtWarning, [mbOK], 0);
    exit;
  end;

 if ((sCaller = '6') AND (edPart.Text = '')) then begin
  with frmInstallSchedule.ADOCommand1 do begin
    CommandText := 'INSERT into Install_Hours (EmployeeName, TrainingDate, Jobnum) VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''', '''+edNumber.Text+''') ';
    Execute;
  end;
//  self.Close;
 end;

 if ((sCaller = '6') AND (edPart.Text <> '')) then begin
  with frmInstallSchedule.ADOCommand1 do begin
    CommandText := 'INSERT into Install_Hours (EmployeeName, TrainingDate, Jobnum, Part) VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''', '''+edNumber.Text+''', '''+edPart.Text+''') ';
    Execute;
  end;
//  self.Close;
 end;

 if sCaller = '7'  then begin
  with frmInstallSchedule.ADOCommand1 do begin
    CommandText := 'INSERT into Install_CS_Hours (EmployeeName, TrainingDate, Wonum) VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''', '''+edNumber.Text+''') ';
    Execute;
  end;
//  self.Close;
 end;
 frmInstallSchedule.PCTRefreshButton1.Click;
 edNumber.Clear;

end;

procedure TfrmAddEmployee.cbAddEmployeePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
end;

procedure TfrmAddEmployee.edNumberKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then begin
    btnPost.Click;
    edNumber.Clear;
  end;
end;

procedure TfrmAddEmployee.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;

end;

procedure TfrmAddEmployee.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  if sCaller = '6'  then begin //LOAD INSTALL CREW------------------
  lblNum.Caption := 'Job #';
//  with frmInstallSchedule.qryAddEmp do begin
//    Close;
//    sql.Clear;
//    sql.Add(' SELECT DISTINCT(InstallCrew) FROM PCJobData Where Planned_Install_Date >= ''1/1/2014'' ORDER BY InstallCrew ');
//    Open;
//    end;
  end;

 if sCaller = '7'  then begin //LOAD CS CREW------------------
  lblNum.Caption := 'WO #';
//  with frmInstallSchedule.qryAddEmp do begin
//    Close;
//    sql.Clear;
//    SQL.Add('SELECT DISTINCT(woby) FROM workorder WHERE woapptdate >= ''1/1/2014'' ORDER BY woby');
//    Open;
//    end;
  end;

  with frmInstallSchedule.qryAddEmp do begin
    Close;
    sql.Clear;
    sql.Add('SELECT EmployeeName FROM Install_Employees ORDER BY EmployeeName ');
//    sql.Add('SELECT DISTINCT InstallCrew FROM PCJobData WHERE (Planned_Install_Date >= ''1/1/2014'') UNION ALL ');
//    sql.Add('SELECT DISTINCT woby AS InstallCrew FROM workorder WHERE  (woapptdate >= ''1/1/2014'') ');
    Open;
  end;


end;

end.


