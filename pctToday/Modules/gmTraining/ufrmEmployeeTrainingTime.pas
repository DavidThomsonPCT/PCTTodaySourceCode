unit ufrmEmployeeTrainingTime;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxCalendar,
  cxDropDownEdit, cxCalc, cxTextEdit, cxMaskEdit, cxSpinEdit, Vcl.StdCtrls,
  Data.DB, Data.Win.ADODB, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxCurrencyEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxImageComboBox, dxUIAClasses, System.UITypes;

type
  TfrmEmployeeTrainingTime = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlTraining: TJvCaptionPanel;
    datTrainingTime: TADODataSet;
    qryTrainer: TADODataSet;
    qryTrainingTasks: TADODataSet;
    qryTrainingDept: TADODataSet;
    dsTrainingTime: TDataSource;
    dsTrainer: TDataSource;
    dsTrainingTasks: TDataSource;
    dsTrainingDept: TDataSource;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    edtTrainingDate: TcxDBDateEdit;
    Label9: TLabel;
    edtTrainerFeedback: TcxDBMemo;
    Label10: TLabel;
    edtEmployeeFeedback: TcxDBMemo;
    edtTaskID: TcxDBLookupComboBox;
    edtTrainerID: TcxDBLookupComboBox;
    edtEmployeeID: TcxDBLookupComboBox;
    edtHours: TcxDBCurrencyEdit;
    qryEmployee: TADODataSet;
    dsEmployee: TDataSource;
    edtEmpDepartment: TcxDBTextEdit;
    Label8: TLabel;
    edtDepartmentID: TcxDBLookupComboBox;
    qryEmployeeDept: TADODataSet;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtEmployeeIDPropertiesCloseUp(Sender: TObject);
    procedure edtTrainingDatePropertiesChange(Sender: TObject);
  private
    { Private declarations }
    FID: integer;
    procedure SetID(const Value: integer);
    function GetEmployeeDept(const aEmployeeID: integer): String;
  public
    { Public declarations }
    property ID: integer read FID write SetID;
  end;

var
  frmEmployeeTrainingTime: TfrmEmployeeTrainingTime;

implementation

{$R *.dfm}

uses udmTrainingMain;

procedure TfrmEmployeeTrainingTime.acCancelExecute(Sender: TObject);
begin
  datTrainingTime.Cancel;
end;

procedure TfrmEmployeeTrainingTime.acNewExecute(Sender: TObject);
begin
  if datTrainingTime.State in [dsInsert, dsEdit] then datTrainingTime.Post;
  datTrainingTime.Insert;
  edtEmployeeID.Enabled := True;
end;

procedure TfrmEmployeeTrainingTime.acSaveExecute(Sender: TObject);
begin
  if datTrainingTime.State in [dsInsert, dsEdit] then datTrainingTime.Post;
end;

procedure TfrmEmployeeTrainingTime.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datTrainingTime.Active and (datTrainingTime.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmEmployeeTrainingTime.edtEmployeeIDPropertiesCloseUp(
  Sender: TObject);
begin
  datTrainingTime.FieldByName('EmpDepartment').AsString :=
    GetEmployeeDept(qryEmployee.FieldByName('ID').AsInteger);
end;

procedure TfrmEmployeeTrainingTime.edtTrainingDatePropertiesChange(
  Sender: TObject);
begin
  if edtTrainingDate.EditingValue > Now then
  begin
    MessageDlg('Future dates are not allowed.', mtWarning, [mbOK], 0);
    edtTrainingDate.Clear;
    edtTrainingDate.SetFocus;
  end;
end;

procedure TfrmEmployeeTrainingTime.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datTrainingTime.State in [dsInsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datTrainingTime.Post;
    end;
  end;
end;

procedure TfrmEmployeeTrainingTime.FormShow(Sender: TObject);
begin
  qryTrainer.Close;
  qryTrainer.Open;

  qryEmployee.Close;
  qryEmployee.Open;

  qryTrainingDept.Close;
  qryTrainingDept.Open;

  qryTrainingTasks.Close;
  qryTrainingTasks.Open;

  datTrainingTime.Close;
  datTrainingTime.Parameters.ParamByName('ID').Value := FID;
  datTrainingTime.Open;

  if datTrainingTime.RecordCount = 0 then datTrainingTime.Insert;
  edtEmployeeID.Enabled := datTrainingTime.RecordCount = 0;
end;

function TfrmEmployeeTrainingTime.GetEmployeeDept(
  const aEmployeeID: integer): String;
begin
  Result := 'No Dept';
  qryEmployeeDept.Close;
  qryEmployeeDept.Parameters.ParamByName('EmployeeID').Value := aEmployeeID;
  qryEmployeeDept.Open;
  if qryEmployeeDept.RecordCount = 1 then
    Result := qryEmployeeDept.FieldByName('SubDept').AsString;
  qryEmployeeDept.Close;
end;

procedure TfrmEmployeeTrainingTime.SetID(const Value: integer);
begin
  FID := Value;
end;

end.
