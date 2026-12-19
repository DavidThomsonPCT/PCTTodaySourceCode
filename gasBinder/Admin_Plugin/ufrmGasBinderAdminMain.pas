unit ufrmGasBinderAdminMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, JvExControls, JvComponent,
  JvGradient, StdCtrls, JvXPBar, JvXPCore, JvXPContainer, ImgList, ExtCtrls,
  Grids, DBGrids, JvExDBGrids, JvDBGrid, JvDBUltimGrid, ToolWin, DB,
  JvExExtCtrls, JvCaptionPanel, DBCtrls, JvDBImage, Mask, JvDBLookup,
  JvExComCtrls, JvPageListTreeView, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, JvExtComponent, cxStyles, System.UITypes,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGrid, cxTextEdit,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.ImageList,
  dxDateRanges, cxImageList, Data.Win.ADODB, cxContainer, cxImage, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLabel,
  cxDBLabel, cxButtonEdit, dxScrollbarAnnotations, cxCurrencyEdit, cxDBEdit;
type
  TfrmGasBinderAdminMain = class(TForm)
    PageControl1: TPageControl;
    pgUserAdmin: TTabSheet;
    pnlUserControl: TPanel;
    tbUsers: TToolBar;
    tbtnNewUser: TToolButton;
    tbtnEditUser: TToolButton;
    tbtnSaveUser: TToolButton;
    tbtnCancelUser: TToolButton;
    pgPreferences: TTabSheet;
    GroupBox2: TGroupBox;
    DBGrid5: TDBGrid;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    pnlMain: TPanel;
    cxImageList1: TcxImageList;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    datUsers: TADODataSet;
    dsUsers: TDataSource;
    styHeader: TcxStyle;
    qryPicturePath: TADODataSet;
    qryAD: TADODataSet;
    qryUserID: TADODataSet;
    pnlUserList: TPanel;
    grdUsers: TcxGrid;
    gvUsers: TcxGridDBTableView;
    gvUsersUserID: TcxGridDBColumn;
    gvUsersFullName: TcxGridDBColumn;
    grdUsersLevel1: TcxGridLevel;
    Panel3: TPanel;
    Label3: TLabel;
    edtFindUser: TEdit;
    btnCopyfromUser: TToolButton;
    qryUserList: TADODataSet;
    dsUserList: TDataSource;
    qryNewUserExists: TADODataSet;
    cmdCopyUser: TADOCommand;
    pnlData: TPanel;
    lblUserID: TLabel;
    edUserID: TDBEdit;
    lblUserIDError: TLabel;
    lblFirstName: TLabel;
    edFirstName: TDBEdit;
    cbPicture: TCheckBox;
    lblLastName: TLabel;
    edLastName: TDBEdit;
    Label4: TLabel;
    edUserName: TDBEdit;
    lblDept: TLabel;
    cbxDept: TDBLookupComboBox;
    lblGroup: TLabel;
    cbxGroup: TDBLookupComboBox;
    lblSecurityLevel: TLabel;
    edSecurityLevel: TDBEdit;
    lblStatus: TLabel;
    cbStatus: TDBComboBox;
    lblEmail1: TLabel;
    edCompanyEmail: TDBEdit;
    lblEmail2: TLabel;
    edPersonalEmail: TDBEdit;
    lblSiteID: TLabel;
    cbSiteID: TDBComboBox;
    lblPassword: TLabel;
    edPassword: TEdit;
    lblWorkstationID: TLabel;
    dblblWorkstationID: TDBText;
    lblUserOnline: TLabel;
    dblblUserOnline: TDBText;
    lblLastLogon: TLabel;
    dblblLastLogon: TDBText;
    lblLastLogoff: TLabel;
    dblblLastLogOff: TDBText;
    lblDateCreated: TLabel;
    dblblDateCreated: TDBText;
    Label1: TLabel;
    dblblLastModifiedOn: TDBText;
    Label2: TLabel;
    dblblLastModifiedBy: TDBText;
    imgEmployee: TcxImage;
    pnlCopy: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    lbNewUserExists: TLabel;
    edtNewUserName: TEdit;
    btnCheckAvail: TButton;
    cblUserList: TcxLookupComboBox;
    btnCopyUser: TButton;
    btnCancel: TButton;
    gvUsersStatus: TcxGridDBColumn;
    Label7: TLabel;
    lbPicturePath: TLabel;
    ToolButton1: TToolButton;
    btnAllow: TToolButton;
    Label8: TLabel;
    edBadgeNumber: TcxDBCurrencyEdit;
    qryBadgeNumber: TADODataSet;
    lblBadgeNumberError: TLabel;
    procedure tbtnEditUserClick(Sender: TObject);
    procedure tbtnNewUserClick(Sender: TObject);
    procedure tbtnSaveUserClick(Sender: TObject);
    procedure tbtnCancelUserClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure barPreferencesItems0Click(Sender: TObject);
    procedure barUserAdminItems0Click(Sender: TObject);
    procedure mitmNewUser1Click(Sender: TObject);
    procedure mitmEditSelectedUser1Click(Sender: TObject);
    procedure mitmCloneIdenticalOffThisUserClick(Sender: TObject);
    procedure OnEnterControl(Sender: TObject);
    procedure OnExitControl(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure PageControl1Changing(Sender: TObject;
      var AllowChange: Boolean);
    procedure FormShow(Sender: TObject);
    procedure datUsersAfterScroll(DataSet: TDataSet);
    procedure datUsersNewRecord(DataSet: TDataSet);
    procedure gvUsersDblClick(Sender: TObject);
    procedure edtFindUserChange(Sender: TObject);
    procedure btnCopyfromUserClick(Sender: TObject);
    procedure btnCheckAvailClick(Sender: TObject);
    procedure btnCopyUserClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnAllowClick(Sender: TObject);
  private
    { Private declarations }
    lstUsers: TStringList;
    procedure BuildUserList(ARowIndex: Integer; ARowInfo: TcxRowInfo);
    procedure CheckUserID(const aUserID: String);
    procedure FilterUser(const aUser: String);
    function GetBadgeNumber(const aFirstName, aLastName: String): integer;
  public
    { Public declarations }
  end;

var
  frmGasBinderAdminMain: TfrmGasBinderAdminMain;

implementation

uses
  ugasBinder, udmGasBinder, ufrmProgress, uVersioning, ufrmFindAD, ufrmAllowMe;

{$R *.dfm}

procedure TfrmGasBinderAdminMain.FormCreate(Sender: TObject);
begin
  Caption := 'gasBinder Admin ';
  lstUsers := TStringList.Create;
  PageControl1.ActivePage := pgUserAdmin;
  PageControl1.Refresh;
  edPassword.Text:= '';
end;

procedure TfrmGasBinderAdminMain.FormShow(Sender: TObject);
begin
  Self.Width := 690;

  pnlCopy.Visible := False;
  pnlData.Visible := True;
  datUsers.Close;
  datUsers.Open;

  qryPicturePath.Close;
  qryPicturePath.Open;

  dmGASBinder.tblDeptGroups.Close;
  dmGASBinder.tblDeptGroups.Open;

  PageControl1.ActivePage := pgUserAdmin;

  gvUsers.DataController.Filter.BeginUpdate;
  try
    gvUsers.DataController.Filter.Root.Clear;
    gvUsers.DataController.Filter.Root.AddItem(gvUsersStatus, foEqual, 'ENABLED','ENABLED');
  finally
    gvUsers.DataController.Filter.Active := True;
    gvUsers.DataController.Filter.EndUpdate;
  end;
end;

function TfrmGasBinderAdminMain.GetBadgeNumber(const aFirstName,
  aLastName: String): integer;
begin
  Result := -1;
  qryBadgeNumber.Close;
  qryBadgeNumber.Parameters.ParamByName('FirstName').Value := aFirstName;
  qryBadgeNumber.Parameters.ParamByName('LastName').Value := aLastName;
  qryBadgeNumber.Open;
  if qryBadgeNumber.RecordCount = 1 then
    Result := qryBadgeNumber.FieldByName('BadgeNumber').AsInteger;

  qryBadgeNumber.Close;
end;

procedure TfrmGasBinderAdminMain.gvUsersDblClick(Sender: TObject);
begin
  tbtnEditUserClick(self);
  edUserID.SetFocus;
end;

procedure TfrmGasBinderAdminMain.tbtnEditUserClick(Sender: TObject);
begin
  datUsers.Edit;
  edUserID.SetFocus;
  tbtnEditUser.Visible   := False;
  tbtnNewUser.Visible    := False;
  tbtnSaveUser.Visible   := True;
  tbtnCancelUser.Visible := True;
  grdUsers.Enabled   := False;
end;

procedure TfrmGasBinderAdminMain.tbtnNewUserClick(Sender: TObject);
begin
  datUsers.Append;

  grdUsers.Enabled   := False;
  tbtnEditUser.Visible   := False;
  tbtnNewUser.Visible    := False;
  tbtnSaveUser.Visible   := True;
  tbtnCancelUser.Visible := True;
end;

procedure TfrmGasBinderAdminMain.tbtnSaveUserClick(Sender: TObject);
begin
  if edUserID.Text = '' then
  begin
    MessageDlg('Please enter an user ID.', mtError, [mbOK],0);
    exit;
  end;
  if cbSiteID.Text = '' then
  begin
    MessageDlg('Please enter a Site ID.', mtError, [mbOK],0);
    exit;
  end;

  with datUsers do
  begin
    if edPassword.Text <> '' then
      FieldByName('Password').AsString := gasbinder.EncryptString(edPassword.Text);

    FieldbyName('LastChangeDt').AsDateTime := Now;
    FieldByName('LastChangeBy').AsString := gasBinder.UserID;
    Post;
  end;

  tbtnEditUser.Visible   := True;
  tbtnNewUser.Visible    := True;
  tbtnSaveUser.Visible   := False;
  tbtnCancelUser.Visible := False;
  grdUsers.Enabled   := True;
  edPassword.Text:= '';
  PageControl1.ActivePage := pgUserAdmin;
end;

procedure TfrmGasBinderAdminMain.btnAllowClick(Sender: TObject);
var
  frmAllowMe: TfrmAllowMe;
begin
  frmAllowMe := TfrmAllowMe.Create(Self);
  try
    frmAllowMe.ShowModal;
  finally
    frmAllowMe.Release;
  end;
end;

procedure TfrmGasBinderAdminMain.tbtnCancelUserClick(Sender: TObject);
begin
  datUsers.Cancel;
  tbtnEditUser.Visible   := True;
  tbtnNewUser.Visible    := True;
  tbtnSaveUser.Visible   := False;
  tbtnCancelUser.Visible := False;
  edPassword.Text:= '';
  grdUsers.Enabled   := True;
  lblUserIDError.Visible := False;
  lblBadgeNumberError.Visible := False;

  gvUsers.DataController.GotoFirst;
end;

procedure TfrmGasBinderAdminMain.BuildUserList(ARowIndex: Integer; ARowInfo: TcxRowInfo);
begin
  Self.lstUsers.Add(gvUsers.DataController.Values[aRowInfo.RecordIndex, gvUsersUserID.Index]);
end;

procedure TfrmGasBinderAdminMain.btnCancelClick(Sender: TObject);
begin
  pnlData.Visible := True;
  pnlCopy.Visible := False;
  qryUserList.Close;
  edtFindUser.SetFocus;
end;

procedure TfrmGasBinderAdminMain.btnCheckAvailClick(Sender: TObject);
begin
  if cblUserList.ItemIndex < 0 then
  begin
    MessageDlg('Please select an Existing User.', mtWarning, [mbOK], 0);
    cblUserList.SetFocus;
    exit;
  end;

  if Length(edtNewUserName.Text) = 0 then
  begin
    MessageDlg('Please enter the New Users Name.', mtWarning, [mbOK], 0);
    edtNewUserName.SetFocus;
    exit;
  end;

  qryNewUserExists.Close;
  qryNewUserExists.Parameters.ParamByName('ExistingUser').Value := cblUserList.Text;
  qryNewUserExists.Parameters.ParamByName('NewUser').Value := edtNewUserName.Text;
  qryNewUserExists.Open;
  if qryNewUserExists.FieldByName('UserFound').AsInteger  = 1 then
  begin
    lbNewUserExists.Font.Color := clRed;
    lbNewUserExists.Caption := 'User ID "'+qryNewUserExists.FieldByName('UserID').AsString+'" already exists.';
    lbNewUserExists.Visible := True;
    btnCopyUser.Enabled := False;
  end
  else
  begin
    lbNewUserExists.Font.Color := clWindowText;
    lbNewUserExists.Caption := 'User ID "'+qryNewUserExists.FieldByName('UserID').AsString+'" does not exists.';
    lbNewUserExists.Visible := True;
    btnCopyUser.Enabled := True;
  end;
end;

procedure TfrmGasBinderAdminMain.CheckUserID(const aUserID: String);
begin
  qryUserID.Close;
  qryUserID.Parameters.ParamByName('UserID').Value := aUserID;
  qryUserID.Open;
  if qryUserID.RecordCount <> 0 then
  begin
    lblUserIDError.Visible := True;
    edUserID.SetFocus;
  end;
  qryUserID.Close;
end;

procedure TfrmGasBinderAdminMain.datUsersAfterScroll(DataSet: TDataSet);
begin
  imgEmployee.Clear;
  if cbPicture.Checked then
  begin
    if qryPicturePath.Locate('FULLNAME',DataSet.FieldByName('FullName').AsString,[]) then
    begin
      imgEmployee.Picture.LoadFromFile(qryPicturePath.FieldByName('FILENAME').AsString);
      lbPicturePath.Caption := qryPicturePath.FieldByName('FILENAME').AsString;
    end
    else
      lbPicturePath.Caption := DataSet.FieldByName('FullName').AsString;
  end;
end;

procedure TfrmGasBinderAdminMain.datUsersNewRecord(DataSet: TDataSet);
var
  userPrincipalName: String;
begin
  lblUserIDError.Visible := False;
  lblBadgeNumberError.Visible := False;
  if (MessageDlg('Copy information from Active Directory?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    Screen.Cursor := crSQLWait;
    if FindAD('', userPrincipalName) then
    begin
      qryAD.Close;
      qryAD.Parameters.ParamByName('userPrincipalName').Value := userPrincipalName;
      qryAD.Open;
      if qryAD.RecordCount = 1 then
      begin
        DataSet.FieldByName('UserID').AsString := qryAD.FieldByName('UserID').AsString;
        DataSet.FieldByName('FirstName').AsString := qryAD.FieldByName('FirstName').AsString;
        DataSet.FieldByName('LastName').AsString := qryAD.FieldByName('LastName').AsString;
        DataSet.FieldByName('Email').AsString := qryAD.FieldByName('Email').AsString;
        DataSet.FieldByName('DeptID').AsString := qryAD.FieldByName('DeptID').AsString;
        DataSet.FieldByName('UserName').AsString :=
          qryAD.FieldByName('FirstName').AsString+' '+qryAD.FieldByName('LastName').AsString;
        DataSet.FieldByName('STATUS').AsString := 'ENABLED';

        CheckUserID(qryAD.FieldByName('UserID').AsString);
      end;
      qryAD.Close;
    end;
  end;
   Screen.Cursor := crDefault;
end;

procedure TfrmGasBinderAdminMain.edtFindUserChange(Sender: TObject);
begin
  FilterUser(edtFindUser.Text);
end;

procedure TfrmGasBinderAdminMain.barPreferencesItems0Click(
  Sender: TObject);
begin
  PageControl1.ActivePage := pgPreferences;
end;

procedure TfrmGasBinderAdminMain.barUserAdminItems0Click(Sender: TObject);
begin
  PageControl1.ActivePage := pgUserAdmin;
end;

procedure TfrmGasBinderAdminMain.btnCopyfromUserClick(Sender: TObject);
begin
  qryUserList.Close;
  qryUserList.Open;
  pnlData.Visible := False;
  pnlCopy.Visible := True;
  cblUserList.SetFocus;
end;

procedure TfrmGasBinderAdminMain.btnCopyUserClick(Sender: TObject);
var
  iBadgeNumber : integer;
begin
  cmdCopyUser.Parameters.ParamByName('ExistingUser').Value := cblUserList.Text;
  cmdCopyUser.Parameters.ParamByName('NewUser').Value := edtNewUserName.Text;
  cmdCopyUser.Execute;
  MessageDlg('User '+edtNewUserName.Text+' Created.', mtInformation, [mbOK], 0);
  pnlData.Visible := True;
  pnlCopy.Visible := False;
  qryUserList.Close;
  datUsers.Close;
  datUsers.Open;

  edtFindUser.Text := edtNewUserName.Text;
  edtFindUser.SetFocus;
  iBadgeNumber := GetBadgeNumber(edFirstName.Text, edLastName.Text);
  if iBadgeNumber = -1 then
    lblBadgeNumberError.Visible := True
  else
    edBadgeNumber.Value := iBadgeNumber;

end;

procedure TfrmGasBinderAdminMain.mitmNewUser1Click(Sender: TObject);
begin
  tbtnNewUser.Click;
end;

procedure TfrmGasBinderAdminMain.mitmEditSelectedUser1Click(
  Sender: TObject);
begin
  tbtnEditUser.Click;
end;

{ TODO -cTo Complete :
  Complete the UserCloneIdenticalOffThisUser procedure.
  This allows setting a users attributes from another user for all applications and forms.
  A good way to add a new user }
// clone visible user from selected user.
// NOTE: this procedure copies identically ALL apps and Forms.
procedure TfrmGasBinderAdminMain.mitmCloneIdenticalOffThisUserClick(
  Sender: TObject);
begin
  frmProgress := TfrmProgress.Create(Self);
  with frmProgress do
  begin
    btnCancel.Visible := True;
    Show;
  end;
end;

procedure TfrmGasBinderAdminMain.OnEnterControl(Sender: TObject);
begin
  TEdit(Sender).Color := clMoneyGreen;
end;

procedure TfrmGasBinderAdminMain.OnExitControl(Sender: TObject);
begin
  TEdit(Sender).Color:= clWindow;
end;

procedure TfrmGasBinderAdminMain.FilterUser(const aUser: String);
begin
  if Length(aUser) = 0 then
  begin
    datUsers.Filter := '';
    datUsers.Filtered := False;
  end
  else
  begin
    datUsers.Filter :=
      '(UserID LIKE '+ QuotedStr('%'+aUser+'%')+') or '+
      '(FullName LIKE '+ QuotedStr('%'+aUser+'%')+')';
    datUsers.Filtered := True;
  end;
end;

procedure TfrmGasBinderAdminMain.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datUsers.State in [dsEdit, dsInsert] then
  begin
    if (MessageBox(0, 'Your user record has not been saved yet.'+#13+#10+'Would you like to save it before you exit?'+#13+#10+''+#13+#10+'    (if you don''t, you''ll loose it forever)', 'gasBinder Datamodule Notice', MB_ICONWARNING or MB_YESNO or MB_TOPMOST) = idYes) then
      datUsers.Post
    else
      datUsers.Cancel;
  end;

  lstUsers.Free;
end;

procedure TfrmGasBinderAdminMain.PageControl1Changing(Sender: TObject;
  var AllowChange: Boolean);
begin
  // make sure the user has been saved
  if datUsers.State in [dsEdit, dsInsert] then
  begin
    if (MessageBox(0, 'Your user record has not been saved yet.'+#13+#10+'Would you like to save it before you change pages?'+#13+#10+''+#13+#10+'    (if you don''t, you''ll loose it forever)', 'gasBinder Datamodule Notice', MB_ICONWARNING or MB_YESNO or MB_TOPMOST) = idYes) then
      datUsers.Post
    else
      AllowChange := False;
  end;
end;

end.
