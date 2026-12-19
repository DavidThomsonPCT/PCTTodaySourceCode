unit ufrmSuggestDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxImage, cxCurrencyEdit, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxControls,
  cxContainer, cxEdit, cxTextEdit, StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxStyles, dxSkinscxPCPainter, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxMemo, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxLookAndFeels, cxLookAndFeelPainters, Vcl.AppEvnts,
  System.Actions, Vcl.ActnList, Data.Win.ADODB, System.UITypes, dxUIAClasses,
  System.StrUtils;

type
  TfrmSuggestDEF = class(TForm)
    pnlEmployee: TJvCaptionPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    Label2: TLabel;
    Label5: TLabel;
    cbSuggestedDate: TcxDBDateEdit;
    Label6: TLabel;
    memComments: TcxDBMemo;
    Label1: TLabel;
    edCategory: TcxDBTextEdit;
    Label7: TLabel;
    cbReviewedDate: TcxDBDateEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label8: TLabel;
    cbImpDate: TcxDBDateEdit;
    Label9: TLabel;
    Label10: TLabel;
    cbCompletedDate: TcxDBDateEdit;
    Label11: TLabel;
    cbCancelBy: TcxDBComboBox;
    Label12: TLabel;
    cbCancelDate: TcxDBDateEdit;
    cbAssignedTo: TcxDBLookupComboBox;
    Label13: TLabel;
    memImplement: TcxDBMemo;
    btnGoldenKey: TToolButton;
    ToolButton3: TToolButton;
    ActionList1: TActionList;
    datSuggest: TADODataSet;
    dsSuggest: TDataSource;
    acSave: TAction;
    acCancel: TAction;
    qryAssignedTo: TADODataSet;
    dsAssignedTo: TDataSource;
    edtImplementBy: TcxDBTextEdit;
    edtCompleteBy: TcxDBTextEdit;
    qryIsAdmin: TADODataSet;
    qryEmployee: TADODataSet;
    dsEmployee: TDataSource;
    edtEmployeeID: TcxDBLookupComboBox;
    spSendSQLEmail: TADOStoredProc;
    qryEmailTo: TADODataSet;
    procedure FormShow(Sender: TObject);
    procedure cbAssignedToPropertiesEditValueChanged(Sender: TObject);
    procedure cbImpDatePropertiesEditValueChanged(Sender: TObject);
    procedure cbCompletedDatePropertiesEditValueChanged(Sender: TObject);
    procedure cbCancelDatePropertiesEditValueChanged(Sender: TObject);
    procedure btnGoldenKeyClick(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datSuggestAfterOpen(DataSet: TDataSet);
    procedure datSuggestAfterPost(DataSet: TDataSet);
  private
    FSuggestID: Integer;
    FUserID: String;
    FUnAssigned:boolean;
    procedure SendNotificationEmail(const aUserID: String);
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    { Private declarations }
  public
    { Public declarations }
    property SuggestID: Integer read FSuggestID write FSuggestID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmSuggestDEF: TfrmSuggestDEF;

implementation

uses udmSuggest, udmGASBinder,ufrmShowEmailInfo;

{$R *.dfm}

procedure TfrmSuggestDEF.acCancelExecute(Sender: TObject);
begin
  datSuggest.Cancel;
end;

procedure TfrmSuggestDEF.acSaveExecute(Sender: TObject);
begin
  if datSuggest.State in [dsEdit, dsInsert] then datSuggest.Post;
end;

procedure TfrmSuggestDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datSuggest.Active and (datSuggest.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSuggestDEF.btnGoldenKeyClick(Sender: TObject);
begin
  inherited;
  memComments.Enabled     := btnGoldenKey.Down;
  cbAssignedTo.Enabled    := btnGoldenKey.Down;
  cbImpDate.Enabled       := btnGoldenKey.Down;
  cbCompletedDate.Enabled := btnGoldenKey.Down;
  cbCancelDate.Enabled    := btnGoldenKey.Down;
end;

procedure TfrmSuggestDEF.cbAssignedToPropertiesEditValueChanged(
  Sender: TObject);
begin
  if cbReviewedDate.Text = '' then cbReviewedDate.Text := DateToStr(Now);
end;

procedure TfrmSuggestDEF.cbCancelDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  if cbCancelBy.Text = '' then cbCancelBy.Text := FUserID;
end;

procedure TfrmSuggestDEF.cbCompletedDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  if edtCompleteBy.Text = '' then edtCompleteBy.Text := FUserID;
end;

procedure TfrmSuggestDEF.cbImpDatePropertiesEditValueChanged(Sender: TObject);
begin
  if edtImplementBy.Text = '' then edtImplementBy.Text := FUserID;
end;

procedure TfrmSuggestDEF.datSuggestAfterOpen(DataSet: TDataSet);
begin
  FUnAssigned := DataSet.FieldByName('AssignedTo').IsNull;
end;

procedure TfrmSuggestDEF.datSuggestAfterPost(DataSet: TDataSet);
begin
  if FUnAssigned then
  begin
    if not(DataSet.FieldByName('AssignedTo').IsNull) then
    begin
      SendNotificationEmail(DataSet.FieldByName('AssignedTo').AsString);
      MessageDlg('Notification Sent.', mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TfrmSuggestDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datSuggest.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datSuggest.Post;
    end;
  end;
end;

procedure TfrmSuggestDEF.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  qryIsAdmin.Close;
  qryIsAdmin.Parameters.ParamByName('UserID').Value := FUserID;
  qryIsAdmin.Open;
  if qryIsAdmin.RecordCount = 1 then
    btnGoldenKey.Enabled := qryIsAdmin.FieldByName('AllowSuggest').AsBoolean = True;
  qryIsAdmin.Close;

  qryEmployee.Close;
  qryEmployee.Open;

  qryAssignedTo.Close;
  qryAssignedTo.Open;

  datSuggest.Close;
  datSuggest.Parameters.ParamByName('SuggestID').Value := FSuggestID;
  datSuggest.Open;

  if cbCancelDate.Text <> '' then cbCancelDate.Enabled := False;
  if cbCompletedDate.Text <> '' then cbCompletedDate.Enabled := False;
  if cbImpDate.Text <> '' then cbImpDate.Enabled := False;
  if cbAssignedTo.Text <> '' then cbAssignedTo.Enabled := False;
end;

procedure TfrmSuggestDEF.SendNotificationEmail(const aUserID: String);
var
  slBody, slAttachments: TStringList;
  sRecipients, sSubject: String;
  frmShowEmailInfo: TfrmShowEmailInfo;
begin

  // recipients
  qryEmailTo.Close;
  qryEmailTo.Parameters.ParamByName('UserID').Value := aUserID;
  qryEmailTo.Open;
  if qryEmailTo.RecordCount = 1 then
  begin
    sRecipients   := '';
    slBody        := TStringList.Create;
    slAttachments := TStringList.Create;
    sSubject      := 'You have been Assigned an Employee Suggestion.';
    sRecipients := qryEmailTo.FieldByName('email').AsString+';';

    with slBody do
    begin
      Add('Please check Employee Suggestions'+'<br>');
      Add('<br>');
    end;

    if ContainsText(dmGasBinder.sServer,'SQLPROD') then
    begin
      SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);
    end
    else
    begin
      frmShowEmailInfo := TfrmShowEmailInfo.Create(self);
      try
        frmShowEmailInfo.Recipients := sRecipients;
        frmShowEmailInfo.Subject := sSubject;
        frmShowEmailInfo.Body := slBody;
        frmShowEmailInfo.Attachments := slAttachments;
        frmShowEmailInfo.ShowModal;
      finally
        frmShowEmailInfo.Release;
      end;
    end;

    slBody.Free;
    slAttachments.Free;
  end;
end;

procedure TfrmSuggestDEF.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := FUserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

end.
