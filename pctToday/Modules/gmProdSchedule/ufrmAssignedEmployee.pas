unit ufrmAssignedEmployee;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Datasnap.Provider, Datasnap.DBClient,
  Data.Win.ADODB, cxDBLookupComboBox, System.UITypes, dxUIAClasses, cxTextEdit;

type
  TfrmAssignedEmployee = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlDepartment: TJvCaptionPanel;
    tvEmployee: TcxGridDBTableView;
    lvEmployee: TcxGridLevel;
    grdEmployee: TcxGrid;
    qryEmployees: TADODataSet;
    dsEmployees: TDataSource;
    datDeptEmployees: TADODataSet;
    dsDeptEmployees: TDataSource;
    cdsDeptEmployees: TClientDataSet;
    dspDeptEmployees: TDataSetProvider;
    tvEmployeeDepartmentID: TcxGridDBColumn;
    tvEmployeeEmployeeID: TcxGridDBColumn;
    qryDepartment: TADODataSet;
    cdsDeptEmployeesDepartmentID: TIntegerField;
    cdsDeptEmployeesEmployeeID: TIntegerField;
    cdsDeptEmployeesStatus: TStringField;
    tvEmployeeStatus: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure cdsDeptEmployeesNewRecord(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
  private
    FDepartmentID: integer;
    { Private declarations }
  public
    { Public declarations }
    property DepartmentID: integer read FDepartmentID write FDepartmentID;
  end;

var
  frmAssignedEmployee: TfrmAssignedEmployee;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmAssignedEmployee.acCancelExecute(Sender: TObject);
begin
  if cdsDeptEmployees.State in [dsInsert, dsEdit] then cdsDeptEmployees.Post;
  if cdsDeptEmployees.ChangeCount > 0 then cdsDeptEmployees.CancelUpdates;
end;

procedure TfrmAssignedEmployee.acSaveExecute(Sender: TObject);
begin
  if cdsDeptEmployees.State in [dsInsert, dsEdit] then cdsDeptEmployees.Post;
  if cdsDeptEmployees.ChangeCount > 0 then cdsDeptEmployees.ApplyUpdates(0);
end;

procedure TfrmAssignedEmployee.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    cdsDeptEmployees.Active and ((cdsDeptEmployees.State in [dsInsert, dsEdit]) or (cdsDeptEmployees.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAssignedEmployee.cdsDeptEmployeesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('DepartmentID').AsInteger := FDepartmentID;
end;

procedure TfrmAssignedEmployee.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsDeptEmployees.State in [dsInsert, dsEdit] then cdsDeptEmployees.Post;
  if cdsDeptEmployees.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsDeptEmployees.ApplyUpdates(0)
    else
      cdsDeptEmployees.CancelUpdates;
  end;
end;

procedure TfrmAssignedEmployee.FormShow(Sender: TObject);
begin
  qryDepartment.Close;
  qryDepartment.Parameters.ParamByName('DepartmentID').Value := FDepartmentID;
  qryDepartment.Open;
  if qryDepartment.RecordCount = 1 then
    pnlDepartment.Caption := 'Department - '+qryDepartment.FieldByName('Department').AsString;
  qryDepartment.Close;

  qryEmployees.Close;
  qryEmployees.Open;

  cdsDeptEmployees.Close;
  datDeptEmployees.Parameters.ParamByName('DepartmentID').Value := FDepartmentID;
  cdsDeptEmployees.Open;
end;

end.
