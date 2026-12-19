unit ufrmBidReasonClosed;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB,
  Data.Win.ADODB, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  Vcl.ComCtrls, Vcl.ToolWin, System.Actions, Vcl.ActnList, cxMemo;

type
  TfrmBidReasonClosed = class(TForm)
    pnlClosed: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtClosedDate: TcxDBDateEdit;
    edtClosedBy: TcxDBTextEdit;
    datClosed: TADODataSet;
    dsClosed: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    mClosedComments: TcxDBMemo;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure edtClosedDatePropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FID: integer;
    FUserID: String;
    procedure SetID(const Value: integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write SetID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmBidReasonClosed: TfrmBidReasonClosed;

implementation

{$R *.dfm}

uses udmClosedBidReasons;

procedure TfrmBidReasonClosed.acCancelExecute(Sender: TObject);
begin
  datClosed.Cancel;
end;

procedure TfrmBidReasonClosed.acSaveExecute(Sender: TObject);
begin
  if datClosed.State in [dsEdit, dsInsert] then datClosed.Post;
end;

procedure TfrmBidReasonClosed.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datClosed.Active and (datClosed.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmBidReasonClosed.edtClosedDatePropertiesChange(Sender: TObject);
begin
  if Length(edtClosedDate.Text) = 0 then
    edtClosedBy.Clear
  else
    edtClosedBy.Text := FUserID;
end;

procedure TfrmBidReasonClosed.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datClosed.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datClosed.Post
    else
      datClosed.Cancel;
  end;
end;

procedure TfrmBidReasonClosed.FormShow(Sender: TObject);
begin
  datClosed.Close;
  datClosed.Parameters.ParamByName('ID').Value := FID;
  datClosed.Open;
end;

procedure TfrmBidReasonClosed.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmBidReasonClosed.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
