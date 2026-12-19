unit ufrmFollowUpPurposeDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes;

type
  TfrmFollowUpPurposeDEF = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datFollowUpPurpose: TADODataSet;
    dsFollowUpPurpose: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlReason: TJvCaptionPanel;
    edtDescription: TcxDBTextEdit;
    edtRequirement: TcxDBMemo;
    Label1: TLabel;
    Requirement: TLabel;
    pnlReasonClosed: TJvCaptionPanel;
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
    procedure datFollowUpPurposeBeforePost(DataSet: TDataSet);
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
  frmFollowUpPurposeDEF: TfrmFollowUpPurposeDEF;

implementation

uses uGasBinder, udmFollowUpPurpose;

{$R *.dfm}

procedure TfrmFollowUpPurposeDEF.acCancelExecute(Sender: TObject);
begin
  inherited;
  datFollowUpPurpose.Cancel;
end;

procedure TfrmFollowUpPurposeDEF.acNewExecute(Sender: TObject);
begin
  inherited;
  if datFollowUpPurpose.State in [dsEdit, dsInsert] then datFollowUpPurpose.Post;
  datFollowUpPurpose.Insert;
  edtDescription.SetFocus;
end;

procedure TfrmFollowUpPurposeDEF.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datFollowUpPurpose.State in [dsEdit, dsInsert] then datFollowUpPurpose.Post;
end;

procedure TfrmFollowUpPurposeDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datFollowUpPurpose.Active and (datFollowUpPurpose.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmFollowUpPurposeDEF.datFollowUpPurposeBeforePost(
  DataSet: TDataSet);
begin
  inherited;
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmFollowUpPurposeDEF.edtClosedDatePropertiesChange(
  Sender: TObject);
begin
  inherited;
  if Length(edtClosedDate.Text) = 0 then
    edtClosedBy.Clear
  else
    edtClosedBy.Text := FUserID;
end;

procedure TfrmFollowUpPurposeDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datFollowUpPurpose.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datFollowUpPurpose.Post
    else
      datFollowUpPurpose.Cancel;
  end;
end;

procedure TfrmFollowUpPurposeDEF.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmFollowUpPurposeDEF.FormShow(Sender: TObject);
begin
  inherited;
  datFollowUpPurpose.Close;
  datFollowUpPurpose.Parameters.ParamByName('ID').Value := FID;
  datFollowUpPurpose.Open;

  if FID = 0 then datFollowUpPurpose.Insert;
end;

procedure TfrmFollowUpPurposeDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmFollowUpPurposeDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.



