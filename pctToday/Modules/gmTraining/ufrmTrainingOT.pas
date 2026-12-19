unit ufrmTrainingOT;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxGraphics, cxTextEdit, StdCtrls,
  cxControls, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, ToolWin, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxCalendar, cxCurrencyEdit, cxLookAndFeels,
  cxLookAndFeelPainters, dxCore, cxDateUtils;

type
  TfrmOvertimeHours = class(TPCTSecureForm)
    JvCaptionPanel1: TJvCaptionPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    Department: TLabel;
    Date: TLabel;
    OvertimeHours: TLabel;
    cbOvertimeDate: TcxDateEdit;
    ebOvertimeHours: TcxCurrencyEdit;
    cbDepartment: TcxLookupComboBox;
    procedure cbDepartmentEnter(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbDepartmentPropertiesEditValueChanged(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sEmployeeID, sEmpDept : String;
  end;

var
  frmOvertimeHours: TfrmOvertimeHours;

implementation
  uses udmTrainingMain, ufrmTrainingDEF ;

{$R *.dfm}

procedure TfrmOvertimeHours.btnCancelClick(Sender: TObject);
begin
  inherited;
  cbDepartment.Clear;
  cbOvertimeDate.Clear;
  ebOvertimeHours.Clear;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;

  Screen.Cursor := crArrow;
end;

procedure TfrmOvertimeHours.btnPostClick(Sender: TObject);
begin
  inherited;
 if cbDepartment.Text    = '' then exit;
 if cbOvertimeDate.Text  = '' then exit;
 if ebOvertimeHours.Text = '' then exit;

 if cbDepartment.Text = '01 - Engineering' then begin
 with dmTrainingMain.qrySearch do begin
   Close;
   sql.Clear;
   sql.Add('SELECT Overtime FROM Training_Eng WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ');
   open;
   if recordcount >0 then begin

 with dmTrainingMain.ADOCommand1 do begin
 CommandText := 'UPDATE Training_Eng SET Overtime = '''+ebOvertimeHours.Text+''' WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ';
 Execute;
 end;
 end
 else begin
   with dmTrainingMain.ADOCommand1 do begin
 CommandText := 'INSERT into Training_Eng (Trainee, EmpDepartment, TrainingDate, Overtime) VALUES ('''+self.sEmployeeID+''', '''+self.sEmpDept+''', '''+cbOvertimeDate.Text+''', '''+ebOvertimeHours.Text+''') ';
 Execute;
   end;
  end;
 end;
end;

 if cbDepartment.Text = '02 - Milling' then begin
 with dmTrainingMain.qrySearch do begin
   Close;
   sql.Clear;
   sql.Add('SELECT Overtime FROM Training_Milling WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ');
   open;
   if recordcount >0 then begin

 with dmTrainingMain.ADOCommand1 do begin
CommandText := 'UPDATE Training_Milling SET Overtime = '''+ebOvertimeHours.Text+''' WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ';
Execute;
 end;
 end
 else begin
    with dmTrainingMain.ADOCommand1 do begin
CommandText := 'INSERT into Training_Milling (Trainee, EmpDepartment, TrainingDate, Overtime) VALUES ('''+self.sEmployeeID+''', '''+self.sEmpDept+''', '''+cbOvertimeDate.Text+''', '''+ebOvertimeHours.Text+''') ';
Execute;
   end;
  end;
 end;
end;

 if cbDepartment.Text = '03 - Face Frame' then begin
 with dmTrainingMain.qrySearch do begin
   Close;
   sql.Clear;
   sql.Add('SELECT Overtime FROM Training_FaceFrame WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ');
   open;
   if recordcount >0 then begin

 with dmTrainingMain.ADOCommand1 do begin
CommandText := 'UPDATE Training_FaceFrame SET Overtime = '''+ebOvertimeHours.Text+''' WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ';
Execute;
  end;
 end
 else begin
    with dmTrainingMain.ADOCommand1 do begin
CommandText := 'INSERT into Training_FaceFrame (Trainee, EmpDepartment, TrainingDate, Overtime) VALUES ('''+self.sEmployeeID+''', '''+self.sEmpDept+''', '''+cbOvertimeDate.Text+''', '''+ebOvertimeHours.Text+''') ';
Execute;
     end;
    end;
   end;
  end;

if cbDepartment.Text = '04 - Door' then begin
 with dmTrainingMain.qrySearch do begin
   Close;
   sql.Clear;
   sql.Add('SELECT Overtime FROM Training_Door WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ');
   open;
   if recordcount >0 then begin

with dmTrainingMain.ADOCommand1 do begin
CommandText := 'UPDATE Training_Door SET Overtime = '''+ebOvertimeHours.Text+''' WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ';
Execute;
 end;
end
else begin
   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'INSERT into Training_Door (Trainee, EmpDepartment, TrainingDate, Overtime) VALUES ('''+self.sEmployeeID+''', '''+self.sEmpDept+''', '''+cbOvertimeDate.Text+''', '''+ebOvertimeHours.Text+''') ';
Execute;
     end;
    end;
   end;
  end;

if cbDepartment.Text = '05 - Line Sanding' then begin
with dmTrainingMain.qrySearch do begin
   Close;
   sql.Clear;
   sql.Add('SELECT Overtime FROM Training_LineSanding WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ');
   open;
   if recordcount >0 then begin

with dmTrainingMain.ADOCommand1 do begin
CommandText := 'UPDATE Training_LineSanding SET Overtime = '''+ebOvertimeHours.Text+''' WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ';
Execute;
 end;
end
else begin
   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'INSERT into Training_LineSanding (Trainee, EmpDepartment, TrainingDate, Overtime) VALUES ('''+self.sEmployeeID+''', '''+self.sEmpDept+''', '''+cbOvertimeDate.Text+''', '''+ebOvertimeHours.Text+''') ';
Execute;
    end;
   end;
  end;
 end;

if cbDepartment.Text = '05 - Nailing' then begin
with dmTrainingMain.qrySearch do begin
   Close;
   sql.Clear;
   sql.Add('SELECT Overtime FROM Training_Nailing WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ');
   open;
   if recordcount >0 then begin

   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'UPDATE Training_Nailing SET Overtime = '''+ebOvertimeHours.Text+''' WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ';
Execute;
 end;
end
else begin
   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'INSERT into Training_Nailing (Trainee, EmpDepartment, TrainingDate, Overtime) VALUES ('''+self.sEmployeeID+''', '''+self.sEmpDept+''', '''+cbOvertimeDate.Text+''', '''+ebOvertimeHours.Text+''') ';
Execute;
    end;
   end;
  end;
 end;

if cbDepartment.Text = '06 - Custom' then begin
with dmTrainingMain.qrySearch do begin
   Close;
   sql.Clear;
   sql.Add('SELECT Overtime FROM Training_CDR WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ');
   open;
   if recordcount >0 then begin

   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'UPDATE Training_CDR SET Overtime = '''+ebOvertimeHours.Text+''' WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ';
Execute;
 end;
end
else begin
   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'INSERT into Training_CDR (Trainee, EmpDepartment, TrainingDate, Overtime) VALUES ('''+self.sEmployeeID+''', '''+self.sEmpDept+''', '''+cbOvertimeDate.Text+''', '''+ebOvertimeHours.Text+''') ';
Execute;
    end;
   end;
  end;
 end;

if cbDepartment.Text = '07 - Finish Dept.' then begin
with dmTrainingMain.qrySearch do begin
   Close;
   sql.Clear;
   sql.Add('SELECT Overtime FROM Training_Finishing WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ');
   open;
   if recordcount >0 then begin

   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'UPDATE Training_Finishing SET Overtime = '''+ebOvertimeHours.Text+''' WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ';
Execute;
 end;
end
else begin

   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'INSERT into Training_Finishing (Trainee, EmpDepartment, TrainingDate, Overtime) VALUES ('''+self.sEmployeeID+''', '''+self.sEmpDept+''', '''+cbOvertimeDate.Text+''', '''+ebOvertimeHours.Text+''') ';
Execute;
    end;
   end;
  end;
 end;

if cbDepartment.Text = '07 - Finish Dept.  Swing Shift' then begin
with dmTrainingMain.qrySearch do begin
   Close;
   sql.Clear;
   sql.Add('SELECT Overtime FROM Training_Finishing WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ');
   open;
   if recordcount >0 then begin

   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'UPDATE Training_Finishing SET Overtime = '''+ebOvertimeHours.Text+''' WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ';
Execute;
 end;
end
else begin

   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'INSERT into Training_Finishing (Trainee, EmpDepartment, TrainingDate, Overtime) VALUES ('''+self.sEmployeeID+''', '''+self.sEmpDept+''', '''+cbOvertimeDate.Text+''', '''+ebOvertimeHours.Text+''') ';
Execute;
    end;
   end;
  end;
 end;

if cbDepartment.Text = '08 - Final Assembly' then begin
with dmTrainingMain.qrySearch do begin
   Close;
   sql.Clear;
   sql.Add('SELECT Overtime FROM Training_FinalAssembly WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ');
   open;
   if recordcount >0 then begin

   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'UPDATE Training_FinalAssembly SET Overtime = '''+ebOvertimeHours.Text+''' WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ';
Execute;
  end;
 end
else begin
   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'INSERT into Training_FinalAssembly (Trainee, EmpDepartment, TrainingDate, Overtime) VALUES ('''+self.sEmployeeID+''', '''+self.sEmpDept+''', '''+cbOvertimeDate.Text+''', '''+ebOvertimeHours.Text+''') ';
Execute;
    end;
   end;
  end;
 end;

if cbDepartment.Text = '09 - Moulding & Maintenance' then begin        // Was '09 - Moulding'
with dmTrainingMain.qrySearch do begin
   Close;
   sql.Clear;
   sql.Add('SELECT Overtime FROM Training_Molding WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ');
   open;
   if recordcount >0 then begin

   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'UPDATE Training_Molding SET Overtime = '''+ebOvertimeHours.Text+''' WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ';
Execute;
  end;
 end
else begin
   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'INSERT into Training_Molding (Trainee, EmpDepartment, TrainingDate, Overtime) VALUES ('''+self.sEmployeeID+''', '''+self.sEmpDept+''', '''+cbOvertimeDate.Text+''', '''+ebOvertimeHours.Text+''') ';
Execute;
    end;
   end;
  end;
 end;

if cbDepartment.Text = '10 - Storage' then begin
with dmTrainingMain.qrySearch do begin
   Close;
   sql.Clear;
   sql.Add('SELECT Overtime FROM Training_Storage WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ');
   open;
   if recordcount >0 then begin

   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'UPDATE Training_Storage SET Overtime = '''+ebOvertimeHours.Text+''' WHERE Trainee = '''+self.sEmployeeID+''' AND TrainingDate = '''+cbOvertimeDate.Text+''' ';
Execute;
 end;
end
else begin
   with dmTrainingMain.ADOCommand1 do begin
CommandText := 'INSERT into Training_Storage (Trainee, EmpDepartment, TrainingDate, Overtime) VALUES ('''+self.sEmployeeID+''', '''+self.sEmpDept+''', '''+cbOvertimeDate.Text+''', '''+ebOvertimeHours.Text+''') ';
Execute;
    end;
   end;
  end;
 end;
self.Close;
Screen.Cursor := crArrow;
end;

procedure TfrmOvertimeHours.cbDepartmentEnter(Sender: TObject);
begin
  inherited;

  cbDepartment.Properties.Items.Clear;

  with dmTrainingMain.qryTrainingOT do begin
    Close;
    sql.Clear;
    sql.Add('SELECT DISTINCT(SubDept) FROM Training_Employees WHERE (MainDept) = ''Manufacturing'' ');
    Open;
    First;
      while not Eof do begin
        cbDepartment.Properties.Items.Add(FieldByName('SubDept').AsString);
        Next;
      end;    
    end;
end;


procedure TfrmOvertimeHours.cbDepartmentPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmOvertimeHours.FormCreate(Sender: TObject);
begin
  FormRev := '0.2b';
  inherited;

end;

procedure TfrmOvertimeHours.FormShow(Sender: TObject);
begin
  inherited;
   Toolbar1.SetFocus;
   dmTrainingMain.qryTrainingOT.Open;
   btnPost.Enabled := False;
   btnCancel.Enabled := False;

end;

end.
