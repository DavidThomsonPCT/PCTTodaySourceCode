unit ufrmEMarketingForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxDBEdit, StdCtrls, DateUtils, Grids, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.AppEvnts, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, System.UITypes;

type
  TfrmEMarketingForm = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    btnCancelCampaign: TToolButton;
    ToolButton3: TToolButton;
    btnAdminMode: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datEMarketing: TADODataSet;
    dsEMarketing: TDataSource;
    pnleMarketing: TPanel;
    lblIssueName: TLabel;
    edIssueName: TcxDBTextEdit;
    lblActual: TLabel;
    lblPlanned: TLabel;
    lblSchedule_Photoshoot: TLabel;
    edActual_Schedule_Photoshoot: TcxDBDateEdit;
    edPlanned_Schedule_Photoshoot: TcxDBDateEdit;
    lblCreate_Graphics: TLabel;
    edActual_Email_Graphics: TcxDBDateEdit;
    edPlanned_Email_Graphics: TcxDBDateEdit;
    lblUpdate_Website: TLabel;
    edActual_Update_Website: TcxDBDateEdit;
    edPlanned_Update_Website: TcxDBDateEdit;
    lblUpdate_CC: TLabel;
    edActual_Update_CC: TcxDBDateEdit;
    edPlanned_Update_CC: TcxDBDateEdit;
    lblSend_Campaign: TLabel;
    edActual_Send_Campaign: TcxDBDateEdit;
    edPlanned_Send_Campaign: TcxDBDateEdit;
    procedure FormShow(Sender: TObject);
    procedure LockDownFields;
    procedure edActual_Schedule_PhotoshootExit(Sender: TObject);
    procedure edActual_Email_GraphicsExit(Sender: TObject);
    procedure edActual_Update_WebsiteExit(Sender: TObject);
    procedure edActual_Update_CCExit(Sender: TObject);
    procedure edActual_Send_CampaignExit(Sender: TObject);
    procedure btnCancelCampaignClick(Sender: TObject);
    procedure btnAdminModeClick(Sender: TObject);
    procedure datEMarketingNewRecord(DataSet: TDataSet);
    procedure datEMarketingBeforePost(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure edPlanned_Send_CampaignPropertiesCloseUp(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
  private
    FIssueID: integer;
    FAction: String;
    FUserID: String;
    procedure SetIssueID(const Value: integer);
    procedure SetAction(const Value: String);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property IssueID: integer read FIssueID write SetIssueID;
    property Action: String read FAction write SetAction;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmEMarketingForm: TfrmEMarketingForm;

implementation

uses udmMarketing, uGasBinder, ufrmCancelEMarketing ;

{$R *.dfm}

procedure TfrmEMarketingForm.btnCancelCampaignClick(Sender: TObject);
var
  frmCancelEMarketing :TfrmCancelEMarketing;
begin
  inherited;
  try
    frmCancelEMarketing := TfrmCancelEMarketing.Create(Self);
    frmCancelEMarketing.IssueID := FIssueID;
    frmCancelEMarketing.UserID := FUserID;
    frmCancelEMarketing.ShowModal;
  finally
    frmCancelEMarketing.Release;
  end;
end;

procedure TfrmEMarketingForm.edActual_Email_GraphicsExit(Sender: TObject);
begin
  inherited;
  if edActual_Email_Graphics.Text <> '' then
  begin
    if datEmarketing.FieldByName('Complete_Create_Graphics').AsDateTime < (Today - 7) then
    begin
      datEmarketing.Edit;
      datEmarketing.FieldByName('Complete_Create_Graphics').Clear;
      MessageDlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
      edActual_Email_Graphics.SetFocus
    end;
  end;
end;

procedure TfrmEMarketingForm.edActual_Schedule_PhotoshootExit(Sender: TObject);
begin
  inherited;
  if edActual_Schedule_Photoshoot.Text <> '' then
  begin
    if datEmarketing.FieldByName('Complete_Photoshoot').AsDateTime < (Today - 7) then
    begin
      datEmarketing.Edit;
      datEmarketing.FieldByName('Complete_Photoshoot').Clear;
      MessageDlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
      edActual_Schedule_Photoshoot.SetFocus
    end;
  end;
end;


procedure TfrmEMarketingForm.edActual_Send_CampaignExit(Sender: TObject);
begin
  inherited;
  if edActual_Send_Campaign.Text <> '' then
  begin
    if datEmarketing.FieldByName('Complete_Send_Campaign').AsDateTime < (Today - 7) then
    begin
      datEmarketing.Edit;
      datEmarketing.FieldByName('Complete_Send_Campaign').Clear;
      MessageDlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
      edActual_Send_Campaign.SetFocus
    end;
  end;
end;

procedure TfrmEMarketingForm.edActual_Update_CCExit(Sender: TObject);
begin
  inherited;
  if edActual_Update_CC.Text <> '' then
  begin
    if datEmarketing.FieldByName('Complete_Update_CC').AsDateTime < (Today - 7) then
    begin
      datEmarketing.Edit;
      datEmarketing.FieldByName('Complete_Update_CC').Clear;
      MessageDlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
      edActual_Update_CC.SetFocus
    end;
  end;
end;

procedure TfrmEMarketingForm.edActual_Update_WebsiteExit(Sender: TObject);
begin
  inherited;
  if edActual_Update_Website.Text <> '' then
  begin
    if datEmarketing.FieldByName('Complete_Update_Website').AsDateTime < (Today - 7) then
    begin
      datEmarketing.Edit;
      datEmarketing.FieldByName('Complete_Update_Website').Clear;
      MessageDlg('Please enter todays date.', mtError, [mbOK], 0);
      edActual_Update_Website.SetFocus
    end;
  end;
end;

procedure TfrmEMarketingForm.edPlanned_Send_CampaignPropertiesCloseUp(
  Sender: TObject);
begin
  if datEmarketing.FieldByName('Complete_Send_Campaign').IsNull then exit;

  if not(datEmarketing.State in [dsEdit, dsInsert]) then datEmarketing.Edit;

  datEmarketing.FieldByName('Due_Update_CC').AsDateTime :=
    datEmarketing.FieldByName('Complete_Send_Campaign').AsDateTime - 3;

  datEmarketing.FieldByName('Due_Update_Website').AsDateTime :=
    datEmarketing.FieldByName('Complete_Send_Campaign').AsDateTime - 6;

  datEmarketing.FieldByName('Due_Create_Graphics').AsDateTime :=
    datEmarketing.FieldByName('Complete_Send_Campaign').AsDateTime - 10;

  datEmarketing.FieldByName('Due_Photoshoot').AsDateTime :=
    datEmarketing.FieldByName('Complete_Send_Campaign').AsDateTime - 14;
end;

procedure TfrmEMarketingForm.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  datEMarketing.Close;
  datEMarketing.Parameters.ParamByName('ID').Value := FIssueID;
  datEMarketing.Open;

  LockDownFields;
end;

procedure TfrmEMarketingForm.LockDownFields;
begin
  if edActual_Schedule_Photoshoot.Text = '' then edActual_Schedule_Photoshoot.Enabled := True else edActual_Schedule_Photoshoot.Enabled := False;
  if edActual_Email_Graphics.Text = '' then edActual_Email_Graphics.Enabled := True else edActual_Email_Graphics.Enabled := False;
  if edActual_Update_Website.Text = '' then edActual_Update_Website.Enabled := True else edActual_Update_Website.Enabled := False;
  if edActual_Update_CC.Text = '' then edActual_Update_CC.Enabled := True else edActual_Update_CC.Enabled := False;
  if edActual_Send_Campaign.Text = '' then edActual_Send_Campaign.Enabled := True else edActual_Send_Campaign.Enabled := False;
  if edPlanned_Send_Campaign.Text = '' then edPlanned_Send_Campaign.Enabled := True else edPlanned_Send_Campaign.Enabled := False;
end;

procedure TfrmEMarketingForm.SetAction(const Value: String);
begin
  FAction := Value;
end;

procedure TfrmEMarketingForm.SetIssueID(const Value: integer);
begin
  FIssueID := Value;
end;

procedure TfrmEMarketingForm.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmEMarketingForm.acCancelExecute(Sender: TObject);
begin
  datEMarketing.Cancel;
  LockDownFields;
end;

procedure TfrmEMarketingForm.acSaveExecute(Sender: TObject);
begin
  if datEMarketing.State in [dsEdit, dsInsert] then datEMarketing.Post;
  LockDownFields;
end;

procedure TfrmEMarketingForm.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (datEMarketing.Active) and (datEMarketing.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmEMarketingForm.btnAdminModeClick(Sender: TObject);
var
  sUnlock : Boolean;
begin
  inherited;

  if btnAdminMode.Tag = 0 then
  begin
     btnAdminMode.Tag := 1;
     btnAdminMode.Down := True;
     sUnlock := True;
  end
  else
  begin
     btnAdminMode.Tag := 0;
     btnAdminMode.Down := False;
     sUnlock := False;
  end;

  edActual_Schedule_Photoshoot.Enabled     := sUnlock;
  edActual_Email_Graphics.Enabled          := sUnlock;
  edActual_Update_Website.Enabled          := sUnlock;
  edActual_Update_CC.Enabled               := sUnlock;
  edActual_Send_Campaign.Enabled           := sUnlock;
  edPlanned_Send_Campaign.Enabled          := sUnlock;
end;


procedure TfrmEMarketingForm.datEMarketingBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Issue_Name').AsString) = 0 then
  begin
    MessageDlg('Please enter an Issue Name.', mtError, [mbOK], 0);
    edIssueName.SetFocus;
    Abort;
  end;

  if DataSet.FieldByName('Due_Send_Campaign').IsNull then
  begin
    MessageDlg('Please enter Planned Send Campaign date.', mtError, [mbOK], 0);
    edPlanned_Send_Campaign.SetFocus;
    Abort;
  end;
end;

procedure TfrmEMarketingForm.datEMarketingNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
end;

end.
