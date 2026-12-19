unit ufrmSubDepartmentErrorGoals;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, System.Actions, Vcl.ActnList,
  PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls,
  cxDBLookupComboBox, cxDBEditRepository;

type
  TfrmSubDepartmentErrorGoals = class(TForm)
    datGoals: TFDQuery;
    dsGoals: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    tvSubDepartment: TcxGridDBTableView;
    lvSubDepartment: TcxGridLevel;
    grdSubDepartment: TcxGrid;
    tvSubDepartmentSubDepartmentID: TcxGridDBColumn;
    acSave: TAction;
    acCancel: TAction;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    tvSubDepartmentGoal: TcxGridDBColumn;
    qrySubDepartments: TFDQuery;
    dsSubDepartments: TDataSource;
    tvSubDepartmentYear: TcxGridDBColumn;
    qryDepartments: TFDQuery;
    dsDepartments: TDataSource;
    tvSubDepartmentDepartmentID: TcxGridDBColumn;
    cxEditRepository1: TcxEditRepository;
    cxEditRepository1LookupComboBoxItem1: TcxEditRepositoryLookupComboBoxItem;
    qryDeptSubDept: TFDQuery;
    dsDeptSubDept: TDataSource;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure tvSubDepartmentCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvSubDepartmentSubDepartmentIDGetPropertiesForEdit(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AProperties: TcxCustomEditProperties);
    procedure datGoalsBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSubDepartmentErrorGoals: TfrmSubDepartmentErrorGoals;

implementation

{$R *.dfm}

uses udmErrorGoalReport;

procedure TfrmSubDepartmentErrorGoals.acCancelExecute(Sender: TObject);
begin
  datGoals.Cancel;
end;

procedure TfrmSubDepartmentErrorGoals.acSaveExecute(Sender: TObject);
begin
  if datGoals.State in dsEditModes then datGoals.Post;
end;

procedure TfrmSubDepartmentErrorGoals.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datGoals.Active and (datGoals.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSubDepartmentErrorGoals.datGoalsBeforePost(DataSet: TDataSet);
begin
  if Dataset.FieldByName('Year').IsNull then
  begin
    MessageDlg('Please enter a Year.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmSubDepartmentErrorGoals.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datGoals.State in dsEditModes then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datGoals.Post
    else
      datGoals.Cancel;
  end;
end;

procedure TfrmSubDepartmentErrorGoals.FormShow(Sender: TObject);
begin
  qryDepartments.Close;
  qryDepartments.Open();

  qrySubDepartments.Close;
  qrySubDepartments.Open();

  qryDeptSubDept.Close;
  qryDeptSubDept.Open();

  datGoals.Close;
  datGoals.Open();
end;

procedure TfrmSubDepartmentErrorGoals.tvSubDepartmentCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmSubDepartmentErrorGoals.tvSubDepartmentSubDepartmentIDGetPropertiesForEdit(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
var
  sDeptID: String;
begin
  sDeptID := ARecord.Values[tvSubDepartmentDepartmentID.Index];
  qryDeptSubDept.Filter := 'DeptID = '+sDeptID;

  cxEditRepository1LookupComboBoxItem1.Properties.Assign(AProperties);
  cxEditRepository1LookupComboBoxItem1.Properties.ListSource := dsDeptSubDept;
  AProperties := cxEditRepository1LookupComboBoxItem1.Properties;
end;

end.
