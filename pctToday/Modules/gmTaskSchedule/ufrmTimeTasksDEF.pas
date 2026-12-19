unit ufrmTimeTasksDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxCurrencyEdit, cxDBLookupComboBox, cxTextEdit, cxDropDownEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  cxContainer, cxMaskEdit, cxLookupEdit, cxDBLookupEdit, cxMemo, cxDBEdit,
  cxCalendar, Vcl.ComCtrls, System.UITypes, cxImageComboBox;

type
  TfrmTimeTasksDEF = class(TForm)
    datTasks: TFDQuery;
    dsTasks: TDataSource;
    qryDepartments: TFDQuery;
    dsDepartments: TDataSource;
    qryCategories: TFDQuery;
    dsCategories: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    cbDepartmentID: TcxDBLookupComboBox;
    cbTaskCategoryID: TcxDBLookupComboBox;
    cbStatus: TcxDBComboBox;
    edtDescription: TcxDBTextEdit;
    edtLoggedBy: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    mComments: TcxDBMemo;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    btnAdmin: TToolButton;
    Label1: TLabel;
    edtProcessImprovementClosedDate: TcxDBDateEdit;
    edtTimeTrackingClosedDate: TcxDBDateEdit;
    edtProcessImprovementClosedBy: TcxDBTextEdit;
    Label4: TLabel;
    edtTimeTrackingClosedBy: TcxDBTextEdit;
    Label10: TLabel;
    Label11: TLabel;
    qryAllowTimeTasks: TFDQuery;
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datTasksNewRecord(DataSet: TDataSet);
    procedure datTasksAfterOpen(DataSet: TDataSet);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure btnAdminClick(Sender: TObject);
    procedure edtProcessImprovementClosedDatePropertiesChange(Sender: TObject);
    procedure edtTimeTrackingClosedDatePropertiesChange(Sender: TObject);
  private
    FTaskID: integer;
    FUserID: String;
    function AllowTimeTasks(const aUserID: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property TasKID: integer read FTaskID write FTaskID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmTimeTasksDEF: TfrmTimeTasksDEF;

implementation

{$R *.dfm}

uses udmTaskSchedule;

procedure TfrmTimeTasksDEF.acCancelExecute(Sender: TObject);
begin
  datTasks.Cancel;
end;

procedure TfrmTimeTasksDEF.acNewExecute(Sender: TObject);
begin
  if datTasks.State in [dsEdit, dsInsert] then datTasks.Post;
  cbDepartmentID.Enabled := True;
  cbTaskCategoryID.Enabled := True;
  edtDescription.Enabled := True;
  cbStatus.Enabled := True;
  mComments.Properties.ReadOnly := False;
  mComments.Style.Color := clWindow;
  datTasks.Insert;
end;

procedure TfrmTimeTasksDEF.acSaveExecute(Sender: TObject);
begin
  if datTasks.State in [dsEdit, dsInsert] then datTasks.Post;
end;

procedure TfrmTimeTasksDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datTasks.Active and (datTasks.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmTimeTasksDEF.AllowTimeTasks(const aUserID: String): boolean;
begin
  Result := False;
  qryAllowTimeTasks.Close;
  qryAllowTimeTasks.ParamByName('UserID').AsString := aUserID;
  qryAllowTimeTasks.Open();
  Result :=
    (qryAllowTimeTasks.RecordCount = 1) and (qryAllowTimeTasks.FieldByName('AllowTimeTasks').AsBoolean);
  qryAllowTimeTasks.Close;
end;

procedure TfrmTimeTasksDEF.btnAdminClick(Sender: TObject);
begin
  if btnAdmin.Down then
  begin
    cbDepartmentID.Enabled := True;
    cbTaskCategoryID.Enabled := True;
    edtDescription.Enabled := True;
    cbStatus.Enabled := True;
    mComments.Properties.ReadOnly := False;
    mComments.Style.Color := clWindow;
  end
  else
  begin
    if datTasks.RecordCount = 1 then
    begin
      cbDepartmentID.Enabled := False;
      cbTaskCategoryID.Enabled := False;
      edtDescription.Enabled := False;
      cbStatus.Enabled := False;
      mComments.Properties.ReadOnly := True;
      mComments.Style.Color := clBtnFace;
    end;
  end;
end;

procedure TfrmTimeTasksDEF.datTasksAfterOpen(DataSet: TDataSet);
begin
  if DataSet.RecordCount = 1 then
  begin
    cbDepartmentID.Enabled := False;
    cbTaskCategoryID.Enabled := False;
    edtDescription.Enabled := False;
    cbStatus.Enabled := False;
    mComments.Properties.ReadOnly := True;
    mComments.Style.Color := clBtnFace;
  end;
end;

procedure TfrmTimeTasksDEF.datTasksNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmTimeTasksDEF.edtProcessImprovementClosedDatePropertiesChange(
  Sender: TObject);
begin
  if datTasks.State in [dsEdit, dsInsert] then
  begin
    if Length(VarToStr(TcxDBDateEdit(Sender).EditingValue)) <> 0 then
    begin
      edtProcessImprovementClosedBy.Text := FUserID;
    end
    else
    begin
      edtProcessImprovementClosedBy.Clear;
    end;
  end;
end;

procedure TfrmTimeTasksDEF.edtTimeTrackingClosedDatePropertiesChange(
  Sender: TObject);
begin
  if datTasks.State in [dsEdit, dsInsert] then
  begin
    if Length(VarToStr(TcxDBDateEdit(Sender).EditingValue)) <> 0 then
    begin
      edtTimeTrackingClosedBy.Text := FUserID;
    end
    else
    begin
      edtTimeTrackingClosedBy.Clear;
    end;
  end;
end;

procedure TfrmTimeTasksDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datTasks.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datTasks.Post
    else
      datTasks.Cancel;
  end;
end;

procedure TfrmTimeTasksDEF.FormShow(Sender: TObject);
begin
  btnAdmin.Enabled := AllowTimeTasks(FUserID);
  qryDepartments.Close;
  qryDepartments.Open();

  qryCategories.Close;
  qryCategories.Open();

  datTasks.Close;
  datTasks.ParamByName('TaskID').AsInteger := FTaskID;
  datTasks.Open();
end;

end.
