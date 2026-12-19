unit ufrmChangeOrderCancel;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxMemo, cxDBEdit, Data.DB, Data.Win.ADODB, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxLabel, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls;

type
  TfrmChangeOrderCancel = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    edtCancelledDate: TcxDBDateEdit;
    datChangeOrder: TADODataSet;
    dsChangeOrder: TDataSource;
    edtCancelledBy: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    mCancelledComments: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCancelledDatePropertiesChange(Sender: TObject);
  private
    FChangeOrderID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ChangeOrderID: integer read FChangeOrderID write FChangeOrderID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmChangeOrderCancel: TfrmChangeOrderCancel;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmChangeOrderCancel.acCancelExecute(Sender: TObject);
begin
  datChangeOrder.Cancel;
end;

procedure TfrmChangeOrderCancel.acSaveExecute(Sender: TObject);
begin
  if datChangeOrder.State in dsEditModes then datChangeOrder.Post;

end;

procedure TfrmChangeOrderCancel.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datChangeOrder.Active and (datChangeOrder.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmChangeOrderCancel.edtCancelledDatePropertiesChange(
  Sender: TObject);
begin
  if datChangeOrder.State in [dsEdit, dsInsert] then
  begin
    if Length(VarToStr(edtCancelledDate.EditingValue)) <> 0 then
    begin
      edtCancelledBy.Text := FUserID;
    end
    else
    begin
      edtCancelledBy.Clear;
    end;
  end;

  if not(datChangeOrder.state in [dsEdit,dsInsert]) then datChangeOrder.Edit;
  datChangeOrder.FieldByName('CancelledBy').AsString := FUserID;
end;

procedure TfrmChangeOrderCancel.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datChangeOrder.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datChangeOrder.Post
    else
      datChangeOrder.Cancel;
  end;
end;

procedure TfrmChangeOrderCancel.FormShow(Sender: TObject);
begin
  datChangeOrder.Close;
  datChangeOrder.Parameters.ParamByName('ChangeOrderID').Value := FChangeOrderID;
  datChangeOrder.Open;
end;

end.
