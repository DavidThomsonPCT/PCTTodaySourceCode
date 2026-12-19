unit ufrmChangelogEmployeeDepartment;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxContainer, cxCurrencyEdit,
  cxCalendar, cxTextEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxDBEdit, Vcl.StdCtrls, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxDBLookupComboBox, dxUIAClasses;

type
  TfrmChangelogEmployeeDepartment = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datChangelog: TFDQuery;
    qryEmployee: TFDQuery;
    dsChangelog: TDataSource;
    dsEmployee: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    tvChangelog: TcxGridDBTableView;
    lvChangelog: TcxGridLevel;
    grdChangelog: TcxGrid;
    Label1: TLabel;
    edtFullName: TcxDBTextEdit;
    Label2: TLabel;
    edtJobTitle: TcxDBTextEdit;
    Label3: TLabel;
    edtMainDepartment: TcxDBTextEdit;
    Label4: TLabel;
    edtDepartment: TcxDBTextEdit;
    Label5: TLabel;
    edtManager: TcxDBTextEdit;
    tvChangelogID: TcxGridDBColumn;
    tvChangelogEmployeeID: TcxGridDBColumn;
    tvChangelogDepartmentID: TcxGridDBColumn;
    tvChangelogStartDate: TcxGridDBColumn;
    tvChangelogComments: TcxGridDBColumn;
    tvChangelogLoggedBy: TcxGridDBColumn;
    tvChangelogLoggedDate: TcxGridDBColumn;
    updDepartmentID: TFDCommand;
    qryDepts: TFDQuery;
    dsDepts: TDataSource;
    Label6: TLabel;
    edtIntermediateDepartment: TcxDBTextEdit;
    procedure tvChangelogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure datChangelogNewRecord(DataSet: TDataSet);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datChangelogAfterPost(DataSet: TDataSet);
  private
    FEmployeeID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property EmployeeID: integer read FEmployeeID write FEmployeeID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmChangelogEmployeeDepartment: TfrmChangelogEmployeeDepartment;

implementation

{$R *.dfm}

uses udmEmployees;

procedure TfrmChangelogEmployeeDepartment.acCancelExecute(Sender: TObject);
begin
  datChangelog.Cancel;
  datChangelog.Close;
  datChangelog.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  datChangelog.Open;
end;

procedure TfrmChangelogEmployeeDepartment.acNewExecute(Sender: TObject);
begin
  if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
  datChangelog.Insert;
end;

procedure TfrmChangelogEmployeeDepartment.acSaveExecute(Sender: TObject);
begin
  if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
end;

procedure TfrmChangelogEmployeeDepartment.ActionManager1Update(
  Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datChangelog.Active and (datChangelog.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmChangelogEmployeeDepartment.datChangelogAfterPost(
  DataSet: TDataSet);
begin
  updDepartmentID.ParamByName('DepartmentID').AsInteger := DataSet.FieldByName('DepartmentID').AsInteger;
  updDepartmentID.ParamByName('EmployeeID').AsInteger := DataSet.FieldByName('EmployeeID').AsInteger;
  updDepartmentID.Execute();
end;

procedure TfrmChangelogEmployeeDepartment.datChangelogNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmChangelogEmployeeDepartment.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datChangelog.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datChangelog.Post
    else
      datChangelog.Cancel;
  end;
end;

procedure TfrmChangelogEmployeeDepartment.FormShow(Sender: TObject);
begin
  dmEmployees.qryJobTitles.Close;
  dmEmployees.qryJobTitles.Open;

  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  qryEmployee.Open;

  qryDepts.Close;
  qryDepts.Open();

  datChangelog.Close;
  datChangelog.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  datChangelog.Open;
end;

procedure TfrmChangelogEmployeeDepartment.tvChangelogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvChangelogDepartmentID) or
      (AItem = tvChangelogStartDate) or
       (AItem = tvChangelogComments) then
  AAllow := True;
end;

end.
