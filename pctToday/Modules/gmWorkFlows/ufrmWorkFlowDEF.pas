unit ufrmWorkFlowDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, cxLabel, Vcl.StdCtrls, System.UITypes, cxMemo;

type
  TfrmWorkFlowDEF = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acAdd: TAction;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnAddWorkFlow: TToolButton;
    pnlNewWOrkflow: TJvCaptionPanel;
    datWorkFlow: TFDQuery;
    dsWorkFlow: TDataSource;
    cxLabel1: TcxLabel;
    edtWorkFlowName: TcxDBTextEdit;
    btnSteps: TButton;
    acSteps: TAction;
    cxLabel2: TcxLabel;
    mPurpose: TcxDBMemo;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datWorkFlowAfterPost(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure acStepsExecute(Sender: TObject);
  private
    FWorkFlowID: integer;
    { Private declarations }
  public
    { Public declarations }
    property WorkFlowID: integer read FWorkFlowID write FWorkFlowID;
  end;

var
  frmWorkFlowDEF: TfrmWorkFlowDEF;

implementation

{$R *.dfm}

uses udmWorkFlows, ufrmWorkFlowStepDEF;

procedure TfrmWorkFlowDEF.acCancelExecute(Sender: TObject);
begin
  datWorkFlow.Cancel;
end;

procedure TfrmWorkFlowDEF.acSaveExecute(Sender: TObject);
begin
  if datWorkFlow.State in [dsEdit, dsinsert] then datWorkFlow.Post;
  ModalResult := mrOk;
//  Close;
end;

procedure TfrmWorkFlowDEF.acStepsExecute(Sender: TObject);
var
  frmWorkFlowStepDEF: TfrmWorkFlowStepDEF;
begin
  frmWorkFlowStepDEF := TfrmWorkFlowStepDEF.Create(Self);
  try
    frmWorkFlowStepDEF.WorkFlowID := FWorkFlowID;
    frmWorkFlowStepDEF.ShowModal;
  finally
    frmWorkFlowStepDEF.Release;
  end;
end;

procedure TfrmWorkFlowDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datWorkFlow.Active and (datWorkFlow.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acSteps.Enabled := not(acSave.Enabled) and (FWorkFlowID <> 0);
end;

procedure TfrmWorkFlowDEF.datWorkFlowAfterPost(DataSet: TDataSet);
begin
  FWorkFlowID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmWorkFlowDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datWorkFlow.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datWorkFlow.Post
    else
      datWorkFlow.Cancel;
  end;
end;

procedure TfrmWorkFlowDEF.FormShow(Sender: TObject);
begin
  datWorkFlow.Close;
  datWorkFlow.Open();
  edtWorkFlowName.SetFocus;
end;

end.
