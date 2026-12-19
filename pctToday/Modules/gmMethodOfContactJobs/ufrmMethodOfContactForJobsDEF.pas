unit ufrmMethodOfContactForJobsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxCurrencyEdit, System.UITypes, dxUIAClasses;

type
  TfrmMethodOfContactForJobsDEF = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datMethodOfContactForJobs: TADODataSet;
    dsMethodOfContactForJobs: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlReason: TJvCaptionPanel;
    edtDescription: TcxDBTextEdit;
    edtRequirement: TcxDBMemo;
    Label1: TLabel;
    Requirement: TLabel;
    JvCaptionPanel1: TJvCaptionPanel;
    Label3: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    edtClosedDate: TcxDBDateEdit;
    edtClosedBy: TcxDBTextEdit;
    edtClosedReason: TcxDBMemo;
    Label4: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    procedure FormCreate(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtClosedDatePropertiesChange(Sender: TObject);
    procedure datMethodOfContactForJobsBeforePost(DataSet: TDataSet);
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
  frmMethodOfContactForJobsDEF: TfrmMethodOfContactForJobsDEF;

implementation

uses uGasBinder, udmMethodOfContactForJobs;

{$R *.dfm}

procedure TfrmMethodOfContactForJobsDEF.acCancelExecute(Sender: TObject);
begin
  inherited;
  datMethodOfContactForJobs.Cancel;
end;

procedure TfrmMethodOfContactForJobsDEF.acNewExecute(Sender: TObject);
begin
  inherited;
  if datMethodOfContactForJobs.State in [dsEdit, dsInsert] then datMethodOfContactForJobs.Post;
  datMethodOfContactForJobs.Insert;
  edtDescription.SetFocus;
end;

procedure TfrmMethodOfContactForJobsDEF.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datMethodOfContactForJobs.State in [dsEdit, dsInsert] then datMethodOfContactForJobs.Post;
end;

procedure TfrmMethodOfContactForJobsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datMethodOfContactForJobs.Active and (datMethodOfContactForJobs.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmMethodOfContactForJobsDEF.datMethodOfContactForJobsBeforePost(
  DataSet: TDataSet);
begin
  inherited;
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmMethodOfContactForJobsDEF.edtClosedDatePropertiesChange(
  Sender: TObject);
begin
  inherited;
  if Length(edtClosedDate.Text) = 0 then
    edtClosedBy.Clear
  else
    edtClosedBy.Text := FUserID;
end;

procedure TfrmMethodOfContactForJobsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datMethodOfContactForJobs.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datMethodOfContactForJobs.Post
    else
      datMethodOfContactForJobs.Cancel;
  end;
end;

procedure TfrmMethodOfContactForJobsDEF.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmMethodOfContactForJobsDEF.FormShow(Sender: TObject);
begin
  inherited;
  datMethodOfContactForJobs.Close;
  datMethodOfContactForJobs.Parameters.ParamByName('ID').Value := FID;
  datMethodOfContactForJobs.Open;

  if FID = 0 then datMethodOfContactForJobs.Insert;
end;

procedure TfrmMethodOfContactForJobsDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmMethodOfContactForJobsDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.



