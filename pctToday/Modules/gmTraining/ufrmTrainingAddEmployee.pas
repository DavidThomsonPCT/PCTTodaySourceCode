unit ufrmTrainingAddEmployee;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, ToolWin, StdCtrls, DB, ADODB,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.AppEvnts;

type
  TfrmTrainingAddEmployee = class(TPCTSecureForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton4: TToolButton;
    cbAddEmployee: TcxLookupComboBox;
    qryExists: TADODataSet;
    dsEmployees: TDataSource;
    qryEmployees: TADOQuery;
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbAddEmployeePropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
    sID : String;
    function EmployeeAlreadyAdded(const aID, aDept: String): Boolean;
  public
    { Public declarations }
    sDate, sCaller, sUserID : String;
  end;

var
  frmTrainingAddEmployee: TfrmTrainingAddEmployee;

implementation
uses udmTrainingMain, ufrmTrainingMain;

{$R *.dfm}

procedure TfrmTrainingAddEmployee.btnPostClick(Sender: TObject);
var
  sEmpDept : String;
begin
  inherited;
 //search for Employee's current subdepartment
  with dmTrainingMain.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT ISNULL(SubDept,'''') AS SubDept FROM Training_Employees where FullName = '''+cbAddEmployee.Text+''' ');
    Open;
    sEmpDept := FieldValues['SubDept'];
  end;

  if Length(Trim(sEmpDept)) = 0 then
  begin
    MessageDlg('This Employee has not been assigned to a Department.', mtWarning, [mbOK], 0);
  end
  else
  begin
	  if sCaller = 'Engineering'  then
	  begin
      if not(EmployeeAlreadyAdded(sID, sCaller)) then
      begin
    		with dmTrainingMain.ADOCommand1 do
	    	begin
		      CommandText :=
            'INSERT into Training_Eng (Trainee, TrainingDate, EmpDepartment, EmployeeID, UserID) '+
            'VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''','''+sEmpDept+''','+sID+','+QuotedStr(sUserID)+')';
  		    Execute;
	  	  end;
      end;
	  end;

	  if sCaller = 'Milling'  then
	  begin
      if not(EmployeeAlreadyAdded(sID, sCaller)) then
      begin
    		with dmTrainingMain.ADOCommand1 do
	    	begin
		      CommandText := 'INSERT into Training_Milling (Trainee, TrainingDate, EmpDepartment, EmployeeID, UserID) '+
          'VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''',  '''+sEmpDept+''','+sID+','+QuotedStr(sUserID)+')';
		      Execute;
  		  end;
      end;
	  end;

	  if sCaller = 'Face Frame'  then
	  begin
      if not(EmployeeAlreadyAdded(sID, sCaller)) then
      begin
    		with dmTrainingMain.ADOCommand1 do
	    	begin
		      CommandText := 'INSERT into Training_FaceFrame (Trainee, TrainingDate, EmpDepartment, EmployeeID, UserID) '+
          'VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''',  '''+sEmpDept+''','+sID+','+QuotedStr(sUserID)+')';
  		    Execute;
	    	end;
      end;
	  end;

	  if sCaller = 'Line Sanding'  then
	  begin
      if not(EmployeeAlreadyAdded(sID, sCaller)) then
      begin
  		  with dmTrainingMain.ADOCommand1 do
	  	  begin
		      CommandText := 'INSERT into Training_LineSanding (Trainee, TrainingDate, EmpDepartment, EmployeeID, UserID) '+
          'VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''',  '''+sEmpDept+''','+sID+','+QuotedStr(sUserID)+')';
		      Execute;
  		  end;
      end;
	  end;

	  if sCaller = 'Nailing'  then
	  begin
      if not(EmployeeAlreadyAdded(sID, sCaller)) then
      begin
  		  with dmTrainingMain.ADOCommand1 do
	  	  begin
		      CommandText := 'INSERT into Training_Nailing (Trainee, TrainingDate, EmpDepartment, EmployeeID, UserID) '+
          'VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''',  '''+sEmpDept+''','+sID+','+QuotedStr(sUserID)+')';
		      Execute;
  		  end;
      end;
	  end;

	  if sCaller = 'Door'  then
	  begin
      if not(EmployeeAlreadyAdded(sID, sCaller)) then
      begin
  	  	with dmTrainingMain.ADOCommand1 do
	  	  begin
		      CommandText := 'INSERT into Training_Door (Trainee, TrainingDate, EmpDepartment, EmployeeID, UserID) '+
          'VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''',  '''+sEmpDept+''','+sID+','+QuotedStr(sUserID)+')';
		      Execute;
  		  end;
      end;
	  end;

	  if sCaller = 'Custom'  then
	  begin
      if not(EmployeeAlreadyAdded(sID, sCaller)) then
      begin
  	  	with dmTrainingMain.ADOCommand1 do
	  	  begin
		      CommandText := 'INSERT into Training_CDR (Trainee, TrainingDate, EmpDepartment, EmployeeID, UserID) '+
          'VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''',  '''+sEmpDept+''','+sID+','+QuotedStr(sUserID)+')';
		      Execute;
        end;
		  end;
	  end;

	  if sCaller = 'Finishing'  then
	  begin
      if not(EmployeeAlreadyAdded(sID, sCaller)) then
      begin
  		  with dmTrainingMain.ADOCommand1 do
	  	  begin
		      CommandText := 'INSERT into Training_Finishing (Trainee, TrainingDate, EmpDepartment, EmployeeID, UserID) '+
          'VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''',  '''+sEmpDept+''','+sID+','+QuotedStr(sUserID)+')';
		      Execute;
        end;
		  end;
	  end;

	  if sCaller = 'Final Assembly'  then
	  begin
      if not(EmployeeAlreadyAdded(sID, sCaller)) then
      begin
  		  with dmTrainingMain.ADOCommand1 do
	  	  begin
		      CommandText := 'INSERT into Training_FinalAssembly (Trainee, TrainingDate, EmpDepartment, EmployeeID, UserID) '+
          'VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''',  '''+sEmpDept+''','+sID+','+QuotedStr(sUserID)+')';
		      Execute;
        end;
		  end;
	  end;

	  if sCaller = 'Molding'  then
	  begin
      if not(EmployeeAlreadyAdded(sID, sCaller)) then
      begin
  		  with dmTrainingMain.ADOCommand1 do
	  	  begin
		      CommandText := 'INSERT into Training_Molding (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) '+
          'VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''',  '''+sEmpDept+''','+sID+','+QuotedStr(sUserID)+')';
		      Execute;
        end;
		  end;
	  end;

	  if sCaller = 'Storage'  then
	  begin
      if not(EmployeeAlreadyAdded(sID, sCaller)) then
      begin
  		  with dmTrainingMain.ADOCommand1 do
	  	  begin
		     CommandText := 'INSERT into Training_Storage (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) '+
         'VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''',  '''+sEmpDept+''','+sID+','+QuotedStr(sUserID)+')';
		      Execute;
        end;
		  end;
	  end;

	  if sCaller = 'Work Order'  then
	  begin
      if not(EmployeeAlreadyAdded(sID, sCaller)) then
      begin
  		  with dmTrainingMain.ADOCommand1 do
	  	  begin
		     CommandText := 'INSERT into Training_WorkOrder (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) '+
         'VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''',  '''+sEmpDept+''','+sID+','+QuotedStr(sUserID)+')';
		      Execute;
        end;
		  end;
	  end;

	  if sCaller = 'Admin'  then
	  begin
      if not(EmployeeAlreadyAdded(sID, sCaller)) then
      begin
  		  with dmTrainingMain.ADOCommand1 do
	  	  begin
		     CommandText := 'INSERT into Training_Admin (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) '+
         'VALUES ('''+cbAddEmployee.Text+''','''+(sDate)+''',  '''+sEmpDept+''','+sID+','+QuotedStr(sUserID)+')';
		      Execute;
        end;
		  end;
	  end;

	  if sCaller = 'Training'  then
	  begin
      if not(EmployeeAlreadyAdded(sID, sCaller)) then
      begin
  		  with dmTrainingMain.ADOCommand1 do
	  	  begin
		     CommandText :=
          'INSERT INTO Training_Time '+
          '  (EmployeeID, '+
          '   TrainingDate, '+
          '   EmpDepartment, '+
          '   TransferedBy) '+
         'VALUES ( '+
          QuotedStr(sID)+', '+
          QuotedStr(sDate)+', '+
          QuotedStr(sEmpDept)+', '+
          QuotedStr(sUserID)+')';
		      Execute;
        end;
		  end;
	  end;
	  Close;
  end;
end;

procedure TfrmTrainingAddEmployee.cbAddEmployeePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  sID :=  TcxLookupComboBox(Sender).EditingValue;
end;

function TfrmTrainingAddEmployee.EmployeeAlreadyAdded(
  const aID, aDept: String): Boolean;
var
  sTable: String;
begin
  Result := False;
//  if aDept = 'Engineering' then sTable := 'Training_Eng';
//  if aDept = 'Milling' then sTable := 'Training_Milling';
//  if aDept = 'Face Frame' then sTable := 'Training_FaceFrame';
//  if aDept = 'Line Sanding' then sTable := 'Training_LineSanding';
//  if aDept = 'Nailing' then sTable := 'Training_Nailing';
//  if aDept = 'Door'  then sTable := 'Training_Door';
//  if aDept = 'Custom' then sTable := 'Training_CDR';
//  if aDept = 'Finishing' then sTable := 'Training_Finishing';
//  if aDept = 'Final Assembly' then sTable := 'Training_FinalAssembly';
//  if aDept = 'Molding' then sTable := 'Training_Molding';
//  if aDept = 'Storage' then sTable := 'Training_Storage';
//  if aDept = 'Work Order' then sTable := 'Training_WorkOrder';
//  if aDept = 'Admin' then sTable := 'Training_WorkOrder';
//
//  qryExists.Close;
//  qryExists.CommandText := 'SELECT * FROM '+sTable+' WHERE EmployeeID = ' + aID;
//  qryExists.Open;
//
//  if qryExists.RecordCount <> 0 then
//    Result := True;
//
//  qryExists.Close;
end;

procedure TfrmTrainingAddEmployee.FormCreate(Sender: TObject);
begin
  FormRev := '0.0e';
  inherited;

end;

procedure TfrmTrainingAddEmployee.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  qryEmployees.Open;

  cbAddEmployee.SetFocus;
end;

end.
