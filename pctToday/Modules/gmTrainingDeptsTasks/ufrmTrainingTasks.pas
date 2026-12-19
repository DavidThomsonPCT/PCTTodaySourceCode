unit ufrmTrainingTasks;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.AppEvnts;

type
  TfrmTrainingTasks = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datTasks: TADODataSet;
    dsTasks: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    btnDepartments: TToolButton;
    pnlTasks: TJvCaptionPanel;
    edtDepartment: TcxDBLookupComboBox;
    edtTask: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    qryDepartments: TADODataSet;
    dsDepartments: TDataSource;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnDepartmentsClick(Sender: TObject);

  private
    FTaskID: integer;
    procedure SetTaskID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property TaskID: integer read FTaskID write SetTaskID;
  end;

var
  frmTrainingTasks: TfrmTrainingTasks;

implementation

uses uGasBinder, udmTrainingDeptsTasks, ufrmTrainingDepartments;

{$R *.dfm}

procedure TfrmTrainingTasks.acCancelExecute(Sender: TObject);
begin
  datTasks.Cancel;
end;

procedure TfrmTrainingTasks.acNewExecute(Sender: TObject);
begin
  if datTasks.State in [dsEdit, dsInsert] then datTasks.Post;
  datTasks.Insert;
end;

procedure TfrmTrainingTasks.acSaveExecute(Sender: TObject);
begin
  if datTasks.State in [dsEdit, dsInsert] then datTasks.Post;
end;

procedure TfrmTrainingTasks.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datTasks.Active and (datTasks.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmTrainingTasks.btnDepartmentsClick(Sender: TObject);
var
  frmTrainingDepartments : TfrmTrainingDepartments;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmTrainingDepartments := TfrmTrainingDepartments.Create(Self);
  try
    frmTrainingDepartments.ShowModal;
  finally
    frmTrainingDepartments.Release;
  end;
  qryDepartments.Close;
  qryDepartments.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingTasks.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datTasks.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datTasks.Post
    else
      datTasks.Cancel;
  end;
end;

procedure TfrmTrainingTasks.FormShow(Sender: TObject);
begin
  qryDepartments.Close;
  qryDepartments.Open;

  datTasks.Close;
  datTasks.Parameters.ParamByName('TaskID').Value := FTaskID;
  datTasks.Open;
  if datTasks.RecordCount = 0 then datTasks.Insert;

  ToolBar1.SetFocus;
end;

procedure TfrmTrainingTasks.SetTaskID(const Value: integer);
begin
  FTaskID := Value;
end;

end.


