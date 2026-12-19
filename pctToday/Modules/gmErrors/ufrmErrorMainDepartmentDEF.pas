unit ufrmErrorMainDepartmentDEF;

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
  System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin;

type
  TfrmErrorMainDepartmentDEF = class(TForm)
    datMainDept: TFDQuery;
    dsMainDept: TDataSource;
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
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure datMainDeptBeforePost(DataSet: TDataSet);
    procedure edtInactiveDatePropertiesCloseUp(Sender: TObject);
  private
    FUserID: String;
    FDepartmentID: integer;
    { Private declarations }
  public
    { Public declarations }
    property DepartmentID: integer read FDepartmentID write FDepartmentID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmErrorMainDepartmentDEF: TfrmErrorMainDepartmentDEF;

implementation

{$R *.dfm}

uses udmErrors;

procedure TfrmErrorMainDepartmentDEF.acCancelExecute(Sender: TObject);
begin
  datMainDept.Cancel;
end;

procedure TfrmErrorMainDepartmentDEF.acNewExecute(Sender: TObject);
begin
  if datMainDept.State in [dsEdit, dsInsert] then datMainDept.Post;
  edtDescription.SetFocus;
end;

procedure TfrmErrorMainDepartmentDEF.acSaveExecute(Sender: TObject);
begin
  if datMainDept.State in [dsEdit, dsInsert] then datMainDept.Post;
end;

procedure TfrmErrorMainDepartmentDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datMainDept.Active and (datMainDept.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmErrorMainDepartmentDEF.datMainDeptBeforePost(DataSet: TDataSet);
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

procedure TfrmErrorMainDepartmentDEF.edtInactiveDatePropertiesCloseUp(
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

procedure TfrmErrorMainDepartmentDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
if datMainDept.State in [dsEdit, dsinsert] then
    begin
      if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
        datMainDept.Post
      else
        datMainDept.Cancel;
    end;
end;

procedure TfrmErrorMainDepartmentDEF.FormShow(Sender: TObject);
begin
  datMainDept.Close;
  datMainDept.ParamByName('DepartmentID').AsInteger := FDepartmentID;
  datMainDept.Open();
  ToolBar1.SetFocus;
end;

end.
