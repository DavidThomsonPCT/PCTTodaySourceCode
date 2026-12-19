unit ufrmErrorSubDepartmentDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, Vcl.StdCtrls, cxTextEdit,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.Mask,
  Vcl.DBCtrls, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxMemo,
  System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, System.UITypes, cxCurrencyEdit;

type
  TfrmErrorSubDepartmentDEF = class(TForm)
    datSubDept: TFDQuery;
    dsSubDept: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    Label2: TLabel;
    edtDescription: TcxDBTextEdit;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    edtInactiveDate: TcxDBDateEdit;
    Label4: TLabel;
    edtInactiveBy: TcxDBTextEdit;
    Label5: TLabel;
    mInactiveComments: TcxDBMemo;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    qryDepts: TFDQuery;
    dsDepts: TDataSource;
    cbDeptID: TcxDBLookupComboBox;
    Label1: TLabel;
    Label6: TLabel;
    edtGoal: TcxDBCurrencyEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure datSubDeptBeforePost(DataSet: TDataSet);
    procedure edtInactiveDatePropertiesCloseUp(Sender: TObject);
  private
    FUserID: String;
    FSubDepartmentID: integer;
    { Private declarations }
  public
    { Public declarations }
    property SubDepartmentID: integer read FSubDepartmentID write FSubDepartmentID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmErrorSubDepartmentDEF: TfrmErrorSubDepartmentDEF;

implementation

{$R *.dfm}

uses udmErrors;

procedure TfrmErrorSubDepartmentDEF.acCancelExecute(Sender: TObject);
begin
  datSubDept.Cancel;
end;

procedure TfrmErrorSubDepartmentDEF.acNewExecute(Sender: TObject);
begin
  if datSubDept.State in [dsEdit, dsInsert] then datSubDept.Post;
  edtDescription.SetFocus;
end;

procedure TfrmErrorSubDepartmentDEF.acSaveExecute(Sender: TObject);
begin
  if datSubDept.State in [dsEdit, dsInsert] then datSubDept.Post;
end;

procedure TfrmErrorSubDepartmentDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSubDept.Active and (datSubDept.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmErrorSubDepartmentDEF.datSubDeptBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('InactiveDate').IsNull) then
  begin
    if Length(DataSet.FieldByName('InactiveComments').AsString) = 0 then
    begin
      MessageDlg('Please enter why this is Inactive in the Comments.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

end;

procedure TfrmErrorSubDepartmentDEF.edtInactiveDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('InactiveBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('InactiveBy').AsString := FUserID;
  end;
end;

procedure TfrmErrorSubDepartmentDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
if datSubDept.State in [dsEdit, dsinsert] then
    begin
      if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
        datSubDept.Post
      else
        datSubDept.Cancel;
    end;
end;

procedure TfrmErrorSubDepartmentDEF.FormShow(Sender: TObject);
begin
  qryDepts.Close;
  qryDepts.Open();

  datSubDept.Close;
  datSubDept.ParamByName('SubDepartmentID').AsInteger := FSubDepartmentID;
  datSubDept.Open();
  ToolBar1.SetFocus;
end;

end.
