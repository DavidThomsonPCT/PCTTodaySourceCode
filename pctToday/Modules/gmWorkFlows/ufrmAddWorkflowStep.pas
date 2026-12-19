unit ufrmAddWorkflowStep;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxDBEdit, dxUIAClasses, System.UITypes;

type
  TfrmAddWorkflowStep = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlWorkflowStep: TJvCaptionPanel;
    datWorkFlowStep: TFDQuery;
    dsWorkFlowStep: TDataSource;
    dsDepartments: TDataSource;
    qryDepartments: TFDQuery;
    cbDepartmentID: TcxDBLookupComboBox;
    edtStepName: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datWorkFlowStepNewRecord(DataSet: TDataSet);
  private
    FWorkFlowID: integer;
    FWorkFlowStepID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property WorkFlowID: integer read FWorkFlowID write FWorkFlowID;
    property WorkFlowStepID: integer read FWorkFlowStepID write FWorkFlowStepID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmAddWorkflowStep: TfrmAddWorkflowStep;

implementation

{$R *.dfm}

uses udmWorkFlows;

procedure TfrmAddWorkflowStep.acCancelExecute(Sender: TObject);
begin
  datWorkFlowStep.Cancel;
end;

procedure TfrmAddWorkflowStep.acSaveExecute(Sender: TObject);
begin
  if datWorkFlowStep.State in [dsEdit, dsInsert] then datWorkFlowStep.Post;

end;

procedure TfrmAddWorkflowStep.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datWorkFlowStep.Active and (datWorkFlowStep.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAddWorkflowStep.datWorkFlowStepNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('WorkFlowID').AsInteger := FWorkFlowID;
end;

procedure TfrmAddWorkflowStep.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datWorkFlowStep.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datWorkFlowStep.Post;
    end;
  end;
end;

procedure TfrmAddWorkflowStep.FormShow(Sender: TObject);
begin
  qryDepartments.Close;
  qryDepartments.Open();

  datWorkFlowStep.Close;
  datWorkFlowStep.ParamByName('WorkFlowStepID').AsInteger := FWorkFlowStepID;
  datWorkFlowStep.Open();
end;

end.
