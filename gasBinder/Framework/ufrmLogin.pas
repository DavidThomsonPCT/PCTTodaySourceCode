(******************************************************************************
* ufrmLogin.pas: gasBinder's Global Login unit
* Login Form:
*
* NOTES:
* 6/28/05: Copyright Dennis Dean 1998..2005
******************************************************************************)
unit ufrmLogin;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, DBCtrls, JvExControls, JvComponent,
  JvDBLookup, Mask, JvExMask, JvToolEdit, ComCtrls, jpeg, JvGradient,
  JvExStdCtrls, JvgLabel, udmGASBinder, ugasBinder, Data.DB, Data.Win.ADODB,
  System.UITypes, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, dxGDIPlusClasses,
  cxImage;

const
  FORM_LOGIN_REVISION = '1.0';  // manually edit this each time a new form is pushed out.

type TLoginMode = (slVisual, slSilent);

type
  TfrmLogin = class(TForm)
    StatusBar1: TStatusBar;
    PageControl1: TPageControl;
    pgLogin: TTabSheet;
    pgChangePassword: TTabSheet;
    edPassword: TEdit;
    btnLogin: TBitBtn;
    edOldPassword: TEdit;
    edNewPassword: TEdit;
    edVerifyPassword: TEdit;
    btnPswdOk: TBitBtn;
    btnPswdCancel: TBitBtn;
    lblChgPwdUserName: TLabel;
    lblPswdUser: TLabel;
    btnCancelLogin: TBitBtn;
    lblUserName: TLabel;
    lblPassword: TLabel;
    JvGradient2: TJvGradient;
    lblOldPassword: TLabel;
    lblNewPassword: TLabel;
    lblVerifyPassword: TLabel;
    Bevel5: TBevel;
    Bevel1: TBevel;
    JvgLabel1: TJvgLabel;
    Bevel6: TBevel;
    JvGradient1: TJvGradient;
    qryUsers: TADODataSet;
    Panel1: TPanel;
    imgLoginImage: TImage;
    cbUserList: TcxComboBox;
    pnlImage: TPanel;
    imgLogo: TcxImage;
    procedure btnLoginClick(Sender: TObject);
    procedure FormCreate(Sender: TObject); overload;
    procedure btnCancelLoginClick(Sender: TObject);
    procedure btnPswdOkClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPswdCancelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FPasswordChange: boolean;
    { Private declarations }
    function DefaultUserID(const aWindowsAuth: String): String;
    procedure SetPasswordChange(const Value: boolean);
  public
    { Public declarations }
    sLoginResult: String;
    cPurpose: Char;
    LoginMode: TLoginMode;
    property PasswordChange: boolean read FPasswordChange write SetPasswordChange;
  end;

var
  frmLogin: TfrmLogin;


implementation

{$R *.dfm}

//*****************************************************************************
// DESCRIPTION: Handle the users OK button click
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TfrmLogin.btnLoginClick(Sender: TObject);
begin
  sUserID := cbUserList.Text;
  sLoginResult := gasBinder.CheckLogin(cbUserList.Text, edPassword.Text, lmVisual);  //they can see the login form...
  if (sLoginResult = 'PASS') or (sLoginResult = 'PASSWORD') then
    Application.ProcessMessages
  else
  begin
    dmGASBinder.tblUsers.Locate('UserID', sUserID, []);  // filter was turned off
    cbUserList.Text := sUserID;
    edPassword.SetFocus;
    edPassword.SelectAll;
  end;
end;


//*****************************************************************************
// DESCRIPTION: Create the login form
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TfrmLogin.FormCreate(Sender: TObject);
begin
//  lblSiteName.Caption := gasBinder.SiteID;
  StatusBar1.Panels[0].Text := ' Form Revision: ' + FORM_LOGIN_REVISION;
  StatusBar1.Panels[2].Text := ' gasBinder: ' + gasBinder.Version;
end;



//*****************************************************************************
// DESCRIPTION: handle the users cancel button click
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TfrmLogin.btnCancelLoginClick(Sender: TObject);
begin
  sLoginResult := 'CANCEL';
  Close;
end;



//*****************************************************************************
// DESCRIPTION: save users new password
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TfrmLogin.btnPswdOkClick(Sender: TObject);
var encryptedPswd: String;
begin
  encryptedPswd := gasBinder.EncryptString(edOldPassword.Text);
  dmGasBinder.tblUsers.Locate('UserID', gasBinder.UserID, []);
  if encryptedPswd <> dmGasBinder.tblUsers.FieldByName('Password').AsString then begin
    MessageBox(0, 'Your old password does not match your current password, please retry', 'gasBinder Security Notice', MB_ICONWARNING or MB_OK or MB_APPLMODAL);
    edOldPassword.Text := '';
    edNewPassword.Text := '';
    edVerifyPassword.Text := '';
    ModalResult := mrRetry;
    sLoginResult := 'PASSWORD';
    exit;
  end;


  // new passwords the same?
  if edNewPassword.Text <> edVerifyPassword.Text then begin
    MessageBox(0, 'Your new password entries must match, please retry', 'gasBinder Security Notice', MB_ICONWARNING or MB_OK or MB_APPLMODAL);
    edVerifyPassword.Text := '';
    edOldPassword.Text := '';
    edNewPassword.Text := '';
    ModalResult := mrRetry;
    sLoginResult := 'PASSWORD';
    exit;
  end;

  // passwords meet structure guidelines?
  if Length(edNewPassword.Text) < 6 then begin
    MessageBox(0, 'Password must be a minimum of six alphanumeric characters, please retry', 'gasBinder Security Notice', MB_ICONWARNING or MB_OK or MB_APPLMODAL);
    edVerifyPassword.Text := '';
    edOldPassword.Text := '';
    edNewPassword.Text := '';
    ModalResult := mrRetry;
    sLoginResult := 'PASSWORD';
    exit;
  end;

  // password same as last password?
  if gasBinder.EncryptString(edNewPassword.Text) = dmGasBinder.tblUsers.FieldByName('Password').AsString then begin
    MessageBox(0, 'Old and new passwords must be different', 'gasBinder Security Notice', MB_ICONWARNING or MB_OK or MB_SYSTEMMODAL);
    edVerifyPassword.Text := '';
    edOldPassword.Text := '';
    edNewPassword.Text := '';
    ModalResult := mrRetry;
    sLoginResult := 'PASSWORD';
    exit;
  end;

  // password ok, so update table
  with dmGasBinder do begin
    tblUsers.Edit;
    tblUsers.FieldByName('Password').AsString := gasBinder.EncryptString(edNewPassword.Text);
    tblUsers.FieldByName('Passworddate').AsDateTime := Now;
    tblUsers.Post;

    MessageDlg('    Your password has '+#13+#10+'been successfully changed', mtInformation, [mbOK], 0);
  end;

  ModalResult := mrOK;
  sLoginResult :='PASS';
end;


function TfrmLogin.DefaultUserID(const aWindowsAuth: String): String;
var
  qry : TADOQuery;
begin
  Result := '';
  qry := TADOQuery.Create(nil);
  try
    qry.Connection := dmGASBinder.dbGASBinder;
    qry.SQL.Append('SELECT UserID FROM Users WHERE WindowsAuth LIKE '+QuotedStr('%'+aWindowsAuth+'%')+' AND Status = ''ENABLED'' ');
    qry.Open;
    if qry.RecordCount = 1 then
    begin
      Result := qry.Fields[0].AsString;
    end;
  finally
    qry.Close;
    qry.Free;
  end;
end;

//*****************************************************************************
// DESCRIPTION: Close form
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TfrmLogin.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (sLoginResult <> 'PASS') and (sLoginResult <> 'CANCEL') and (sLoginResult <> 'PASSWORD') then begin
    sLoginResult := 'CANCEL';    // ASSUME this is a CANCEL -- NOT!!!!
    action := caNone;
  end
  else
    action := caFree;// caHide;   // Pass, cancel or password result
end;


//*****************************************************************************
// DESCRIPTION: cancel the password change request
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TfrmLogin.btnPswdCancelClick(Sender: TObject);
begin
  sLoginResult := 'CANCEL';
  ModalResult := mrCancel
end;

procedure TfrmLogin.FormShow(Sender: TObject);
var
  sFilePath: String;
  UserIndex: integer;
begin
  PageControl1.ActivePage := pgLogin;
  cbUserList.Properties.Items.Clear;

  qryUsers.Close;
  qryUsers.Open;
  while not qryUsers.eof do
  begin
    cbUserList.Properties.Items.Append(qryUsers.Fields[0].AsString);
    qryUsers.Next;
  end;

  qryUsers.Close;

  UserIndex := cbUserList.Properties.Items.IndexOf(DefaultUserID(GetEnvironmentVariable('username')));

  if UserIndex > 0 then
  begin
    cbUserList.ItemIndex := UserIndex;
    edPassword.SetFocus;
  end
  else
  begin
    cbUserList.ItemIndex := -1;
    cbUserList.SetFocus;
  end;

//  if PageControl1.ActivePage = pgLogin then
//    cbUserList.SetFocus
//  else
//    edOldPassword.SetFocus;

  sLoginResult := '';

  sFilePath := gasBinder.Logo;
  if FileExists(sFilePath) then imgLogo.Picture.LoadFromFile(sFilePath);

  sFilePath := gasBinder.LoginImage;
  if FileExists(sFilePath) then imgLoginImage.Picture.LoadFromFile(sFilePath);

  if not dmGASBinder.tblUsers.Active then dmGASBinder.tblUsers.Open;

  if FPasswordChange then
    PageControl1.ActivePage := pgChangePassword
  else
    PageControl1.ActivePage := pgLogin;
end;

procedure TfrmLogin.SetPasswordChange(const Value: boolean);
begin
  FPasswordChange := Value;
end;

end.
