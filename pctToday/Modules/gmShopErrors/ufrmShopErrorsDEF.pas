unit ufrmShopErrorsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxHyperLinkEdit, cxCurrencyEdit, cxButtons, cxLabel;

type
  TfrmShopErrorsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsShopError: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    datShopError: TFDQuery;
    pnlLeft: TPanel;
    pnlRight: TPanel;
    pnlShopErrors: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    edtSubmittedBy: TcxDBTextEdit;
    edtSubmittedByName: TcxDBTextEdit;
    edtJobNum: TcxDBTextEdit;
    edtRoomCabinetNumber: TcxDBTextEdit;
    edtSubmittedByBadgeNumber: TcxDBCurrencyEdit;
    mComments: TcxDBMemo;
    edtAttachment1: TcxDBHyperLinkEdit;
    edtAttachment2: TcxDBHyperLinkEdit;
    edtAttachment3: TcxDBHyperLinkEdit;
    edtID: TcxDBCurrencyEdit;
    edtSubmittedOn: TcxDBTextEdit;
    JvCaptionPanel3: TJvCaptionPanel;
    Label12: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label4: TLabel;
    Label18: TLabel;
    edtDepartmentError: TcxDBTextEdit;
    edtEmployeeName: TcxDBTextEdit;
    edtOtherEmployeeName: TcxDBTextEdit;
    edtEmployeeBadgeNumber: TcxDBCurrencyEdit;
    btnReaasign: TcxButton;
    btnNotify: TcxButton;
    edtAssignmentCompleteDate: TcxDBDateEdit;
    edtAssignmentCompleteBy: TcxDBTextEdit;
    JvCaptionPanel1: TJvCaptionPanel;
    Label19: TLabel;
    mProcessIssueIdentified: TcxDBMemo;
    JvCaptionPanel2: TJvCaptionPanel;
    Label20: TLabel;
    edtProcessIssueLoggedBy: TcxDBTextEdit;
    Label21: TLabel;
    edtProcessIssueLoggedDate: TcxDBDateEdit;
    Label22: TLabel;
    mProcessImprovementImplemented: TcxDBMemo;
    Label23: TLabel;
    edtProcessImprovementLoggedDate: TcxDBDateEdit;
    Label24: TLabel;
    edtProcessImprovementLoggedBy: TcxDBTextEdit;
    spSendSQLEmail: TFDStoredProc;
    qryRecipients: TFDQuery;
    Label25: TLabel;
    edtDepartment: TcxDBTextEdit;
    btnCancelError: TcxButton;
    lbCancelDate: TcxLabel;
    edtCancelledDate: TcxDBDateEdit;
    lbCancelBy: TcxLabel;
    edtCancelledBy: TcxDBTextEdit;
    Label6: TLabel;
    cbSeverityLevel: TcxDBComboBox;
    ckAssigned: TCheckBox;
    ckProcess: TCheckBox;
    ckComplete: TCheckBox;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnReaasignClick(Sender: TObject);
    procedure btnNotifyClick(Sender: TObject);
    procedure btnCancelErrorClick(Sender: TObject);
    procedure datShopErrorAfterOpen(DataSet: TDataSet);
    procedure ckAssignedClick(Sender: TObject);
    procedure ckProcessClick(Sender: TObject);
    procedure ckCompleteClick(Sender: TObject);
  private
    FID: integer;
    FUserID: String;
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
        sSubject: String);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmShopErrorsDEF: TfrmShopErrorsDEF;

implementation

uses udmShopErrors, ufrmReassign, ufrmShowEmailInfo, udmgasBinder, ufrmCancelShopError;

{$R *.dfm}

procedure TfrmShopErrorsDEF.acCancelExecute(Sender: TObject);
begin
  datShopError.Cancel;
end;

procedure TfrmShopErrorsDEF.acNewExecute(Sender: TObject);
begin
  if datShopError.State in [dsEdit, dsInsert] then datShopError.Post;
  datShopError.Insert;
  edtSubmittedBy.SetFocus;
end;

procedure TfrmShopErrorsDEF.acSaveExecute(Sender: TObject);
begin
  if datShopError.State in [dsEdit, dsInsert] then datShopError.Post;
end;

procedure TfrmShopErrorsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datShopError.Active and (datShopError.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmShopErrorsDEF.btnReaasignClick(Sender: TObject);
var
  frmReassign: TfrmReassign;
begin
  if datShopError.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datShopError.Post
    else
      datShopError.Cancel;
  end;

  frmReassign := TfrmReassign.Create(Self);
  try
    frmReassign.ErrorID := FID;
    frmReassign.UserID := FUserID;
    frmReassign.AssignedFrom := datShopError.FieldByName('Department').AsString;
    frmReassign.ShowModal
  finally
    frmReassign.Release;
    datShopError.Close;
    datShopError.ParamByName('ID').AsInteger := FID;
    datShopError.Open;
  end;
end;

procedure TfrmShopErrorsDEF.ckAssignedClick(Sender: TObject);
begin
  if not(datShopError.State in dsEditModes) then datShopError.Edit;

  if ckAssigned.Checked then
  begin
    datShopError.FieldByName('AssignmentCompleteDate').AsDateTime := Now;
    datShopError.FieldByName('AssignmentCompleteBy').AsString := FUserID;
  end
  else
  begin
    datShopError.FieldByName('AssignmentCompleteDate').Clear;
    datShopError.FieldByName('AssignmentCompleteBy').Clear;
  end;
end;

procedure TfrmShopErrorsDEF.ckCompleteClick(Sender: TObject);
begin
  if not(datShopError.State in dsEditModes) then datShopError.Edit;

  if ckComplete.Checked then
  begin
    datShopError.FieldByName('ProcessImprovementLoggedDate').AsDateTime := Now;
    datShopError.FieldByName('ProcessImprovementLoggedBy').AsString := FUserID;
  end
  else
  begin
    datShopError.FieldByName('ProcessImprovementLoggedDate').Clear;
    datShopError.FieldByName('ProcessImprovementLoggedBy').Clear;
  end;
end;

procedure TfrmShopErrorsDEF.ckProcessClick(Sender: TObject);
begin
  if not(datShopError.State in dsEditModes) then datShopError.Edit;

  if ckProcess.Checked then
  begin
    datShopError.FieldByName('ProcessIssueLoggedDate').AsDateTime := Now;
    datShopError.FieldByName('ProcessIssueLoggedBy').AsString := FUserID;
  end
  else
  begin
    datShopError.FieldByName('ProcessIssueLoggedDate').Clear;
    datShopError.FieldByName('ProcessIssueLoggedBy').Clear;
  end;
end;

procedure TfrmShopErrorsDEF.datShopErrorAfterOpen(DataSet: TDataSet);
begin
  lbCancelDate.Visible := not(DataSet.FieldByName('CancelledDate').IsNull);
  edtCancelledDate.Visible := not(DataSet.FieldByName('CancelledDate').IsNull);
  lbCancelBy.Visible := not(DataSet.FieldByName('CancelledDate').IsNull);
  edtCancelledBy.Visible := not(DataSet.FieldByName('CancelledDate').IsNull);

  ckComplete.Checked := not(datShopError.FieldByName('ProcessImprovementLoggedDate').IsNull);
  ckProcess.Checked := not(datShopError.FieldByName('ProcessIssueLoggedDate').IsNull);
  ckAssigned.Checked := not(datShopError.FieldByName('AssignmentCompleteDate').IsNull);
end;

procedure TfrmShopErrorsDEF.btnCancelErrorClick(Sender: TObject);
var
  frmCancelShopError: TfrmCancelShopError;
begin
  if datShopError.State in dsEditModes then datShopError.Post;

  frmCancelShopError := TfrmCancelShopError.Create(Self);
  try
    frmCancelShopError.ID := FID;
    frmCancelShopError.UserID := FUserID;
    frmCancelShopError.ShowModal;
  finally
    frmCancelShopError.Release;
  end;
  datShopError.Close;
  datShopError.ParamByName('ID').AsInteger := FID;
  datShopError.Open;
end;

procedure TfrmShopErrorsDEF.btnNotifyClick(Sender: TObject);
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject : String;
begin
  Screen.Cursor := crSQLWait;
  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;

  // Find email address of Sales Team

  qryRecipients.Close;
  qryRecipients.ParamByName('Department').AsString := edtDepartment.Text;
  qryRecipients.Open;
  while not qryRecipients.eof do
  begin
    sRecipients := sRecipients + qryRecipients.FieldByName('Email').AsString+';';
    qryRecipients.Next;
  end;
  qryRecipients.Close;

  if Length(sRecipients) = 0 then
  begin
    MessageDlg('No one to Notify.', mtInformation, [mbOK], 0);
  end
  else
  begin
    sSubject := 'Shop Error # ' + datShopError.FieldByName('ID').AsString + ' Assigned'  ;
    // body
    with slBody do
    begin
      Add('Shop Error Information:');
      Add(datShopError.FieldByName('Comments').AsString +'<br>');
      Add('<br>');
    end;  // with Body

    //attachments  NONE

    if ContainsText(dmGasBinder.sServer,'SQLPROD') then
    begin
      SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);
      MessageDlg('Email Sent to -'+sRecipients, mtInformation, [mbOK], 0);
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
  end;

  Screen.cursor := crDefault;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmShopErrorsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datShopError.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datShopError.Post
    else
      datShopError.Cancel;
  end;
end;

procedure TfrmShopErrorsDEF.FormShow(Sender: TObject);
begin
  ToolBar1.SetFocus;
  datShopError.Close;
  datShopError.ParamByName('ID').AsInteger := FID;
  datShopError.Open;

  if FID = 0 then datShopError.Insert;
end;

procedure TfrmShopErrorsDEF.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.UnPrepare;
  spSendSQLEmail.ParamByName('@USER').Value := FUserID;
  spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.Prepare;
  spSendSQLEmail.ExecProc;
end;

end.




