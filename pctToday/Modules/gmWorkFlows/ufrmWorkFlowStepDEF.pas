unit ufrmWorkFlowStepDEF;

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
  cxDBEdit, cxLabel, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxCurrencyEdit, cxDBLookupComboBox;

type
  TfrmWorkFlowStepDEF = class(TForm)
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
    qryWorkFlow: TFDQuery;
    dsWorkFlow: TDataSource;
    cxLabel1: TcxLabel;
    edtWorkFlowName: TcxDBTextEdit;
    pnlSteps: TJvCaptionPanel;
    datSteps: TFDQuery;
    dsSteps: TDataSource;
    tvSteps: TcxGridDBTableView;
    lvSteps: TcxGridLevel;
    grdSteps: TcxGrid;
    tvStepsID: TcxGridDBColumn;
    tvStepsWorkFlowID: TcxGridDBColumn;
    tvStepsDepartmentID: TcxGridDBColumn;
    tvStepsStepName: TcxGridDBColumn;
    qryDepartments: TFDQuery;
    dsDepartments: TDataSource;
    tvStepsStepSortOrder: TcxGridDBColumn;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure qryWorkFlowAfterPost(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure datStepsNewRecord(DataSet: TDataSet);
    procedure acAddExecute(Sender: TObject);
  private
    FWorkFlowID: integer;
    { Private declarations }
  public
    { Public declarations }
    property WorkFlowID: integer read FWorkFlowID write FWorkFlowID;
  end;

var
  frmWorkFlowStepDEF: TfrmWorkFlowStepDEF;

implementation

{$R *.dfm}

uses udmWorkFlows;

procedure TfrmWorkFlowStepDEF.acAddExecute(Sender: TObject);
begin
  if datSteps.State in [dsEdit, dsinsert] then datSteps.Post;
  datSteps.Append;
end;

procedure TfrmWorkFlowStepDEF.acCancelExecute(Sender: TObject);
begin
  datSteps.Cancel;
end;

procedure TfrmWorkFlowStepDEF.acSaveExecute(Sender: TObject);
begin
  if datSteps.State in [dsEdit, dsinsert] then datSteps.Post;
end;

procedure TfrmWorkFlowStepDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datSteps.Active and (datSteps.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acAdd.Enabled := not(acSave.Enabled);
end;

procedure TfrmWorkFlowStepDEF.datStepsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('WorkFlowID').AsInteger := FWorkFlowID;
end;

procedure TfrmWorkFlowStepDEF.qryWorkFlowAfterPost(DataSet: TDataSet);
begin
  FWorkFlowID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmWorkFlowStepDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datSteps.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datSteps.Post
    else
      datSteps.Cancel;
  end;
end;

procedure TfrmWorkFlowStepDEF.FormShow(Sender: TObject);
begin
  qryDepartments.Close;
  qryDepartments.Open();

  qryWorkFlow.Close;
  qryWorkFlow.ParamByName('WorkFlowID').AsInteger := FWorkFlowID;
  qryWorkFlow.Open();

  datSteps.Close;
  datSteps.ParamByName('WorkFlowID').AsInteger := FWorkFlowID;
  datSteps.Open();

  ToolBar1.SetFocus;
end;

end.
