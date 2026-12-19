unit ufrmPermitClosedReasonDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar;

type
  TfrmPermitClosedReasonDEF = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datPermitClosedReason: TADODataSet;
    dsPermitClosedReason: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlReason: TJvCaptionPanel;
    edtDescription: TcxDBTextEdit;
    edtRequirement: TcxDBMemo;
    Label1: TLabel;
    Requirement: TLabel;
    Label4: TLabel;
    edtCommentRequirement: TcxDBMemo;
    JvCaptionPanel1: TJvCaptionPanel;
    Label3: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    edtClosedDate: TcxDBDateEdit;
    edtClosedBy: TcxDBTextEdit;
    edtClosedReason: TcxDBMemo;
    procedure FormCreate(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtClosedDatePropertiesChange(Sender: TObject);
    procedure datPermitClosedReasonBeforePost(DataSet: TDataSet);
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
  frmPermitClosedReasonDEF: TfrmPermitClosedReasonDEF;

implementation

uses uGasBinder, udmPermitClosedReason;

{$R *.dfm}

procedure TfrmPermitClosedReasonDEF.acCancelExecute(Sender: TObject);
begin
  inherited;
  datPermitClosedReason.Cancel;
end;

procedure TfrmPermitClosedReasonDEF.acNewExecute(Sender: TObject);
begin
  inherited;
  if datPermitClosedReason.State in [dsEdit, dsInsert] then datPermitClosedReason.Post;
  datPermitClosedReason.Insert;
  edtDescription.SetFocus;
end;

procedure TfrmPermitClosedReasonDEF.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datPermitClosedReason.State in [dsEdit, dsInsert] then datPermitClosedReason.Post;
end;

procedure TfrmPermitClosedReasonDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datPermitClosedReason.Active and (datPermitClosedReason.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPermitClosedReasonDEF.datPermitClosedReasonBeforePost(
  DataSet: TDataSet);
begin
  inherited;
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmPermitClosedReasonDEF.edtClosedDatePropertiesChange(
  Sender: TObject);
begin
  inherited;
  if Length(edtClosedDate.Text) = 0 then
    edtClosedBy.Clear
  else
    edtClosedBy.Text := FUserID;end;

procedure TfrmPermitClosedReasonDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datPermitClosedReason.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datPermitClosedReason.Post
    else
      datPermitClosedReason.Cancel;
  end;
end;

procedure TfrmPermitClosedReasonDEF.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmPermitClosedReasonDEF.FormShow(Sender: TObject);
begin
  inherited;
  datPermitClosedReason.Close;
  datPermitClosedReason.Parameters.ParamByName('ID').Value := FID;
  datPermitClosedReason.Open;

  if FID = 0 then datPermitClosedReason.Insert;
end;

procedure TfrmPermitClosedReasonDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmPermitClosedReasonDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.


