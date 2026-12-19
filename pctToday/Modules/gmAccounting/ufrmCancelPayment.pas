unit ufrmCancelPayment;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxDBEdit, cxLabel, cxMemo, System.UITypes,
  udmAccounting;

type
  TfrmCancelPayment = class(TForm)
    alDB: TActionList;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    datCancel: TFDQuery;
    dsCancel: TDataSource;
    cxLabel1: TcxLabel;
    edtCancelledDate: TcxDBDateEdit;
    cxLabel2: TcxLabel;
    acSave: TAction;
    acCancel: TAction;
    edtCancelledBy: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    mCancelledReason: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dsCancelStateChange(Sender: TObject);
  private
    FPaymentID: integer;
    FUSerID: String;
    FdmAccounting: TdmAccounting;
    { Private declarations }
  public
    { Public declarations }
    property PaymentID: integer read FPaymentID write FPaymentID;
    property UserID: String read FUSerID write FUserID;
    property dmAccounting: TdmAccounting read FdmAccounting write FdmAccounting;
  end;

var
  frmCancelPayment: TfrmCancelPayment;

implementation

{$R *.dfm}

procedure TfrmCancelPayment.acCancelExecute(Sender: TObject);
begin
  datCancel.Cancel;
end;

procedure TfrmCancelPayment.acSaveExecute(Sender: TObject);
begin
  if datCancel.State in dsEditModes then datCancel.Post;
end;

procedure TfrmCancelPayment.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (datCancel.Active) and (datCancel.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCancelPayment.dsCancelStateChange(Sender: TObject);
begin
  if datCancel.State in dsEditModes then datCancel.FieldByName('CancelledBy').AsString := FUserID;
end;

procedure TfrmCancelPayment.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCancel.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datCancel.Post
    else
      datCancel.Cancel;
  end;
end;

procedure TfrmCancelPayment.FormShow(Sender: TObject);
begin
  datCancel.Close;
  datCancel.ParamByName('PaymentID').AsInteger := FPaymentID;
  datCancel.Open();
end;

end.
