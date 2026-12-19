unit ufrmClosedBidReasonDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.ExtCtrls, Vcl.StdCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxMemo, cxDBEdit, cxCalendar;

type
  TfrmClosedBidReasonDEF = class(TForm)
    pnlToolBar: TPanel;
    pnlBidReason: TJvCaptionPanel;
    ToolBar1: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton3: TToolButton;
    btnPrint: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datBidReason: TADODataSet;
    dsBidReason: TDataSource;
    acNew: TAction;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    qryReasonID: TADODataSet;
    qryReason: TADODataSet;
    dsReasonID: TDataSource;
    dsReason: TDataSource;
    cbReasonID: TcxDBLookupComboBox;
    cbReason: TcxDBLookupComboBox;
    edtDetail: TcxDBTextEdit;
    edtAwardedTo: TcxDBTextEdit;
    mReasonRequirement: TcxDBMemo;
    mDetailRequirement: TcxDBMemo;
    mDetailComments: TcxDBMemo;
    btnCloseReason: TButton;
    GroupBox1: TGroupBox;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    Label8: TLabel;
    Label10: TLabel;
    edtClosedBy: TcxDBTextEdit;
    edtClosedDate: TcxDBDateEdit;
    mClosedComments: TcxDBMemo;
    Label9: TLabel;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseReasonClick(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
  private
    { Private declarations }
    FID: integer;
    FUserID: String;
    FIsAdmin: boolean;
    procedure SetID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetIsAdmin(const Value: boolean);
  public
    { Public declarations }
    property ID: integer read FID write SetID;
    property UserID: String read FUserID write SetUserID;
    property IsAdmin: boolean read FIsAdmin write SetIsAdmin;
  end;

var
  frmClosedBidReasonDEF: TfrmClosedBidReasonDEF;

implementation

{$R *.dfm}

uses udmClosedBidReasons, ufrmBidReasonClosed;

procedure TfrmClosedBidReasonDEF.acCancelExecute(Sender: TObject);
begin
  datBidReason.Cancel;
end;

procedure TfrmClosedBidReasonDEF.acNewExecute(Sender: TObject);
begin
  if datBidReason.State in [dsEdit, dsInsert] then datBidReason.Post;
  datBidReason.Insert;
  cbReasonID.SetFocus;
end;

procedure TfrmClosedBidReasonDEF.acSaveExecute(Sender: TObject);
begin
  if datBidReason.State in [dsEdit, dsInsert] then datBidReason.Post;
end;

procedure TfrmClosedBidReasonDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (datBidReason.Active) and (datBidReason.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmClosedBidReasonDEF.btnAdminClick(Sender: TObject);
begin
  btnCloseReason.Enabled := btnAdmin.Down;
end;

procedure TfrmClosedBidReasonDEF.btnCloseReasonClick(Sender: TObject);
var
  frmBidReasonClosed: TfrmBidReasonClosed;
begin
  Screen.Cursor := crSQLWait;
  if datBidReason.State in[dsEdit, dsInsert] then datBidReason.Post;

  frmBidReasonClosed := TfrmBidReasonClosed.Create(Self);
  try
    frmBidReasonClosed.ID:= FID;
    frmBidReasonClosed.UserID := FUserID;
    frmBidReasonClosed.ShowModal;
  finally
    frmBidReasonClosed.Release;
    datBidReason.Close;
    datBidReason.Parameters.ParamByName('ID').Value := FID;
    datBidReason.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmClosedBidReasonDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datBidReason.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datBidReason.Post;
    end;
  end;
end;

procedure TfrmClosedBidReasonDEF.FormShow(Sender: TObject);
begin
  btnAdmin.Enabled := FIsAdmin;

  qryReasonID.Close;
  qryReasonID.Open;

  qryReason.Close;
  qryReason.Open;

  datBidReason.Close;
  datBidReason.Parameters.ParamByName('ID').Value := FID;
  datBidReason.Open;
  if datBidReason.RecordCount = 0 then datBidReason.Insert;

  cbReasonID.SetFocus;
end;

procedure TfrmClosedBidReasonDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmClosedBidReasonDEF.SetIsAdmin(const Value: boolean);
begin
  FIsAdmin := Value;
end;

procedure TfrmClosedBidReasonDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
