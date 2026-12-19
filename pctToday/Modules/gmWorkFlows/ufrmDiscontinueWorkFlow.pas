unit ufrmDiscontinueWorkFlow;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit,
  cxTextEdit, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, System.UITypes,
  dxUIAClasses;

type
  TfrmDiscontinueWorkFlow = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acAdd: TAction;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtWorkFlowName: TcxDBTextEdit;
    edtDiscontinuedBy: TcxDBTextEdit;
    edtDiscontinuedDate: TcxDBDateEdit;
    datWorkFlow: TFDQuery;
    dsWorkFlow: TDataSource;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtDiscontinuedDatePropertiesChange(Sender: TObject);
  private
    FWorkFlowID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property WorkFlowID: integer read FWorkFlowID write FWorkFlowID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmDiscontinueWorkFlow: TfrmDiscontinueWorkFlow;

implementation

{$R *.dfm}

uses udmWorkFlows;

procedure TfrmDiscontinueWorkFlow.acCancelExecute(Sender: TObject);
begin
  datWorkFlow.Cancel;
  Close;
end;

procedure TfrmDiscontinueWorkFlow.acSaveExecute(Sender: TObject);
begin
  if datWorkFlow.State in [dsInsert, dsEdit] then datWorkFlow.Post;
  Close;
end;

procedure TfrmDiscontinueWorkFlow.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acSave.Enabled := datWorkFlow.Active and (datWorkFlow.State in [dsInsert, dsEdit]);
 acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmDiscontinueWorkFlow.edtDiscontinuedDatePropertiesChange(
  Sender: TObject);
begin
  if Length((Sender AS TcxDBDateEdit).Text) = 0 then
  begin
    (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('DiscontinuedBy').Clear;
  end
  else
  begin
    (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('DiscontinuedBy').AsString := FUserID;
  end;
end;

procedure TfrmDiscontinueWorkFlow.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datWorkFlow.State in [dsInsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datWorkFlow.Post
    else
      datWorkFlow.Cancel;
  end;
end;

procedure TfrmDiscontinueWorkFlow.FormShow(Sender: TObject);
begin
  datWorkFlow.Close;
  datWorkFlow.ParamByName('WorkFlowID').AsInteger := FWorkFlowID;
  datWorkFlow.Open();
end;

end.
