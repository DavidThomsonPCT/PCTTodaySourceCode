unit ufrmManageForms;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, uPCTSecureForm, ComCtrls, JvExControls, JvComponent,
  JvGradient, StdCtrls, DBCtrls, ExtCtrls, ugasBinder, JvExStdCtrls, typInfo,
  JvRichEdit, Buttons, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxDBEdit, ImgList, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxGraphics, dxSkinsCore, cxLookAndFeels, cxLookAndFeelPainters,
  System.ImageList, System.UITypes;

type
  TfrmManageFormSecurity = class(TForm)
    lblUserID: TDBText;
    gbxSecurityAttributes: TGroupBox;
    pnlAttributes: TPanel;
    cbExecute: TCheckBox;
    cbReadOnly: TCheckBox;
    cbVisible: TCheckBox;
    lblSelectForm: TLabel;
    lbxComponents: TListBox;
    lblSecurityForUser: TLabel;
    JvRichEdit1: TJvRichEdit;
    cbFormEnabled: TCheckBox;
    lblComponentSetting: TLabel;
    pnlComponentControl: TPanel;
    lblSUIDText: TLabel;
    btnSaveSUID: TBitBtn;
    gbDeptDefalutSUID: TGroupBox;
    btnSaveDeptDefault: TBitBtn;
    dblblDefaultDeptSUID: TDBText;
    lblDefaultDeptSUID: TLabel;
    lblUserSUID: TLabel;
    lblDeptDefaultInfo: TLabel;
    cbxDepts: TDBLookupComboBox;
    gbInheritFromUser: TGroupBox;
    btnCloneUser: TBitBtn;
    popmnulbxComponents: TPopupMenu;
    mnuitmLoadFormDefaults: TMenuItem;
    mnuSpacer1: TMenuItem;
    ImagesNavBar: TImageList;
    mnuitmVisible: TMenuItem;
    mnuitmReadOnly: TMenuItem;
    mnuitmExecute: TMenuItem;
    ImageList1: TImageList;
    lblComponentSUID: TLabel;
    lblSUIDValue: TLabel;
    lblCompIndexValue: TLabel;
    lblCompIndex: TLabel;
    cbxSelectForm: TcxLookupComboBox;
    cbxCloneUser: TcxLookupComboBox;
    btnSaveAsFormDefault: TBitBtn;
    lblSelectApplication: TLabel;
    cbxSelectApplication: TComboBox;
    pctSecureStatusBar: TStatusBar;

    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure lbxComponentsClick(Sender: TObject);
    procedure cbComponentPropertiesClick(Sender: TObject);
    procedure cbxSelectFormOnCloseUp(Sender: TObject);
    procedure btnSaveSUIDClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnSaveDeptDefaultClick(Sender: TObject);
    procedure cbxDeptsCloseUp(Sender: TObject);
    procedure cbxCloneUserCloseUp(Sender: TObject);
    procedure btnCloneUserClick(Sender: TObject);
    procedure mnuitmLoadFormDefaultsClick(Sender: TObject);
    procedure mnuitmVisibleClick(Sender: TObject);
    procedure mnuitmReadOnlyClick(Sender: TObject);
    procedure mnuitmExecuteClick(Sender: TObject);
    procedure btnSaveAsFormDefaultClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    iSelectedAppID: String;
    procedure LoadGasForm;
    procedure LoadGasComponents(sSUID: String);
    function LoadGasComponentsFromDB: Boolean;

  public
    { Public declarations }
    lstUsers: TStringList;
  end;

const
  // security attribute properties
  SUID_BIT_SIZE  = 3;  // number of bits per component in strUSABits
  SUID_FORM_SIZE = 1;  // number of bits that represent the form (enabled)
  SUID_START_BIT = 2;  // strUSABits starting position for the components
  SUID_BIT_ON    = 1;  // Bit ON definition
  SUID_BIT_OFF   = 0;  // Bit OFF definition

var
  frmManageFormSecurity: TfrmManageFormSecurity;
  sEdSUID: String;
  sDeptID, sAppID,sFormID, sFormRev, sUserID: String;
  iDeptID: Integer;
  frmMod: TCustomForm;

implementation
uses udmGasBinder, pctUserClass, uAppLog, StrUtils;
{$R *.dfm}

// save the attribute settings to the default departmental SUID
procedure TfrmManageFormSecurity.FormCreate(Sender: TObject);

begin
//  Self.FormRev := '0.8';       // must set before inherit !
  AppLog.Msg := '  Enter frmManageFormSecurity.FormCreate';

  // create the user list to operate on
  lstUsers := TStringList.Create;
  WindowState := wsMaximized;
  
  AppLog.Msg := '  Leaving frmManageFormSecurity.FormCreate';
end;

procedure TfrmManageFormSecurity.FormShow(Sender: TObject);
var strSql, sSql: String;
    i, j: Integer;
begin
  // inherited;
  AppLog.Msg := '  Leaving frmManageFormSecurity.FormShow';

  // clear out and add user list
  lblUserID.Caption := '';
  for i := 0 to lstUsers.Count - 1 do
    lblUserID.Caption := lblUserID.Caption + lstUsers.Strings[i] + ' ';

  // populate the application edit box
  with dmGasBinder.QrySearch3 do begin
    Close;
    sql.Clear;
    strSql := 'Select AppID, Active, CurrentVersion from dbo.gasApps where' +
             ' AppID Like ''' + gasBinder.AppID + '%''' +
             ' and Active=1';   // sqlServer uses bit for boolean 1= True
    Sql.Add(strSql);
    Open;

    // if we have an active application, then proceed
    if RecordCount > 0 then begin
      sAppID := FieldByName('AppID').AsString + '-' + FieldByName('CurrentVersion').AsString;
      cbxSelectApplication.Items.Add(sAppID);
      cbxSelectApplication.Text := sAppID;
      cbxSelectApplication.Color := clBtnFace;
      cbxSelectForm.SetFocus;
    end


    // otherwise, provide a list of applications for the user to select from.
    else begin
      MessageBox(0, 'There is no active instance of this application.  You must select a version from the application listbox.', 'gasBinder Security Notice', MB_ICONERROR or MB_OK);
      with dmgasBinder.qrygasApps do begin
         sSql := '';
         sSql := 'SELECT TOP(3) * from gasApps where AppID = ''' + gasBinder.AppID + ''' order by LastChangeDT DESC';
         sql.Clear;
         sql.Add(sSql);
         Open;
         // if no instances to work with, exit form
         if RecordCount = 0 then begin
           MessageDlg('gasBinder is not currently tracking this application.'+#13+#10+'   Please REGISTER the application in gasBinder to '+#13+#10+'             proceed with security changes.', mtInformation, [mbOK], 0);
           Self.Close;
         end;

      end;
      // have instances of the application, so populate the application combo box
      for j := 1 to dmgasBinder.qrygasApps.RecordCount do begin
        sSql := dmgasBinder.qrygasApps.FieldByName('AppID').AsString + '-' + dmgasBinder.qrygasApps.FieldByName('CurrentVersion').AsString;
        cbxSelectApplication.Items.Add(sSql);
        dmgasBinder.qrygasApps.Next;
      end;

      cbxSelectApplication.SetFocus;
    end;
    Sql.Clear;
    Close;
  end; // end with dmGasBinder.QrySearch3 do begin

  // load forms combo box
  sAppID := cbxSelectApplication.Text;
  // populate the forms combo box
  with dmGasBinder.tblgasForms do begin
    Close;
    Filter := 'SiteID = ''' + gasBinder.SiteID +''''+
              ' and AppID  =  ''' + sAppID + '''';
    Filtered := True;
    Open;
    if RecordCount < 1 then
      MessageBox(0, 'Application forms not found when populating Forms combo-box.', 'gasBinder Security Notice', MB_ICONERROR or MB_OK);

  end;    // with

  // set search table on Users NEEDED in inherited
  AppLog.Msg := '    Setting search table';
  with dmGASBinder.tblSearch2 do begin
    Close;
    TableName := 'Users';
    Open;
  end;

  AppLog.Msg := '    initializing variables...';
  pnlAttributes.Enabled := False;
  cbFormEnabled.Enabled := False;
  cbVisible .Enabled := False;
  cbReadOnly.Enabled := False;
  cbExecute.Enabled  := False;
  btnSaveDeptDefault.Enabled := False;
  btnSaveSUID.Enabled := False;
  btnSaveAsFormDefault.Enabled := False;

  AppLog.Msg := '  Leaving frmManageFormSecurity.FormShow';
end;


// close form
procedure TfrmManageFormSecurity.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  AppLog.Msg := '  ENTER frmManageFormSecurity.FormClose';
  // inherited;
   FreeAndNil(lstUsers);
   AppLog.Msg := '    Closing search table';
   with dmGASBinder do begin
     tblSearch2.Close;
     tblSearch2.Tablename := '';
   end;

  Action := caHide;
  AppLog.Msg := '  EXIT frmManageFormSecurity.FormClose';
end;

// Load one of the project forms requested by the user
procedure TfrmManageFormSecurity.LoadGasForm;
var
  sMesg, sMethod: string;
  i: Integer;
begin
  AppLog.Msg := '  ENTER frmManageFormSecurity.LoadGasForm';

  // filter out the creation run.
  if (cbxSelectForm.Text = '') then begin
    MessageBox(0, 'You must select a form to manage', 'gasBinder Security Notice', MB_ICONWARNING or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
    exit;
  end;

  lbxComponents.Items.Clear;
  with dmGasBinder do begin
    // set attributes for selected user's form   sAppID set in formcreate
    sFormID := cbxSelectForm.Text;
    sFormRev := Copy(cbxSelectForm.Text, Pos('-', sFormID) + 1,Length(sFormID));
    sEdSUID := '';
    sUserID := lstUsers[0]; //lblUserID.Caption; // set UserID
    pctSecureStatusBar.Panels.Items[1].Text := 'Configuring User ' + sUserID;
    Application.ProcessMessages;

    //load the clone user box
    with qrySearch2 do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT DISTINCT UserID FROM GASBinderMap WHERE AppID = ''' + sAppID +
              ''' AND FormID = ''' + cbxSelectForm.Text + ''' AND SiteID = ''' +
              GASBinder.SiteID + ''' AND NOT (UserID = ''' + sUserID + ''')');
      Open;
    end;    // with

    pctSecureStatusBar.Panels.Items[1].Text := 'Loading '+sAppID+'''s form ' + cbxSelectForm.Text;
    AppLog.Msg := '    Loading '+sAppID+'''s form ' + cbxSelectForm.Text;

    // use user's suid if it exists

//    tblDeptDefaults.Refresh;
    tblDeptDefaults.Close;
    tblDeptDefaults.Open;
//    tblGASForms.Refresh;
    tblGASForms.Close;
    tblGASForms.Open;

    if not(tblGASBinderMap.Active) then tblGASBinderMap.Open;

    tblGasBinderMap.First;

    // if the user has no mapping, then create one w/group,dept or form default

    if not tblGASBinderMap.Locate('SiteID;UserID;AppID;FormID',VarArrayOf([gasbinder.SiteID, sUserID, sAppID, sFormID]), [loCaseInsensitive]) then begin
      if (MessageBox(0, 'User has no mapping in gasBinderMap for selected form. '+#13+#10+'  Would you like to add the default attributes?', 'gasBinder Security Notice', MB_ICONQUESTION or MB_YESNO or MB_SETFOREGROUND or MB_TOPMOST) in [idYes]) then begin
        // use group suid if it exists  (NEEDS IMPLEMENTATION)
      
        // use dept suid if they exist
        with qrySearch do begin
          Close;
          SQL.Clear;
          SQL.Add('SELECT * FROM gasDeptDefaults WHERE SiteID = ''' + GASBinder.SiteID +
                  ''' AND DeptID = ' + IntToStr(tblUsers.FieldByName('DeptID').AsInteger) +
                  ' AND AppID = ''' + sAppID + ''' AND FormID = ''' + cbxSelectForm.Text +
                  ''' AND FormVer = ''' + sFormRev + '''');
          Open;
          if not Eof then begin  // have a dept default!
            if Length(qrySearch.fieldbyname('Default_SUID').AsString) > 0 then begin
              sEdSUID := qrySearch.fieldbyname('Default_SUID').AsString;
              LoadGasComponents(sEdSUID);
              //migrate any permissions from old forms
              sEdSUID:= GASBinder.MigrateUserSUID(LeftStr(sFormID, Pos('-', sFormID) - 1), sFormRev, lbxComponents.Items.DelimitedText, sEdSUID, sUserID);
            end;
            AppLog.Msg := 'Assigned DeptDefault SUID to User ' + sUserID;
            sMethod := 'DEPT';
          end  // if not eof dept default

          // no dept SUID, use the forms default
          else begin
            with dmGASBinder.qrySearch do begin
              Close;
              SQL.Clear;
              SQL.Add('SELECT * FROM gasForms WHERE SiteID = ''' + GASBinder.SiteID +
                     ''' AND AppID = ''' + sAppID + ''' AND FormID = ''' + cbxSelectForm.Text +
                     ''' AND FormVer = ''' + sFormRev + '''');
              Open;
            end;
            if not qrySearch.Eof then begin  // should NEVER be EOF        
              sEdSUID := qrySearch.FieldByName('SUID').AsString;
              LoadGasComponents(sEdSUID);
              //migrate any permissions from old forms
              sEdSUID:= GASBinder.MigrateUserSUID(LeftStr(sFormID, Pos('-', sFormID) - 1), sFormRev, lbxComponents.Items.DelimitedText, sEdSUID, sUserID);
              AppLog.Msg := 'Assigned FormDefault SUID to User ' + sUserID;
              sMethod := 'FORMS';
            end
            else begin
              lbxComponents.Items.Clear;
              MessageBox(0, 'FATAL ERROR: '+#13+#10+'Cannot locate form in gasForms table.', 'gasBinder Security Notice', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST);
              sEdSUID := 'ERROR';
            end;
          end; // no dept suid
        end;  // with qrySearch do: set SUID to dept or form.
      
        // update the table
        try
          if (sEdSUID <> '') and (sEdSUID <> 'ERROR') then begin
            with tblGASBinderMap do begin
              Insert;
              FieldByName('SiteID').AsString   := gasBinder.SiteID;
              FieldByName('UserID').AsString   := sUserID;
              FieldByName('AppID').AsString    :=  sAppID;
              FieldByName('FormID').AsString   := sFormID;
              FieldByName('FormVer').AsString  := sFormRev;
              FieldByName('UserSUID').AsString := sEdSUID;
              FieldByName('LastChangeDt').AsDateTime  := Date;
              FieldByName('LastChangeBy').AsString := gasBinder.UserID;
              Post;
            end;
          end
        except
          MessageBox(0, 'Unable to save this forms security attributes.'+#13+#10+'                 Please try again', 'gasBinder Security Notice', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST);
          tblGASBinderMap.cancel;
        end; // try/except
      end;  // if messagebox...
    end  // if not locate record  
    // located SUID in users gasBinder table, so use it!
    else  
      sEdSUID := tblGASBinderMap.FieldByName('UserSUID').AsString;   
  end; // with gasBinderMap do begin
  
  pctSecureStatusBar.Panels.Items[1].Text := 'Loading '+cbxSelectForm.Text+'''s Components';
  if (sEdSUID <> 'ERROR') and (sEdSUID <> '') then
    LoadGasComponents(sEdSUID);
  pctSecureStatusBar.Panels.Items[1].Text := 'Ready...'
end;


// load the component list and link the checkboxes
procedure  TfrmManageFormSecurity.LoadGasComponents(sSUID: String);
var  i, iStartbit : Integer;
     sMsg: String;
begin
  //try to use stored vals in the gasComponentLists table
  if LoadGasComponentsFromDB then
    exit;

  // get the form to use
  frmMod := nil;
  for i := 0 to Screen.FormCount-1 do begin
    sMsg := Copy(cbxSelectForm.Text, 1, Pos('-', cbxSelectForm.Text)-1);
    if Screen.CustomForms[i].Name = sMsg then begin
      frmMod := screen.forms[i];
      break;
    end;
  end;

  if frmMod = nil then begin
    MessageBox(0, '                                 FATAL ERROR '+#13+#10+''+#13+#10
    +'The gasBinder selected form was not found in the application.'+#13+#10
    +'gasBinderAdmin.frmManageFormSecurity.LoadGasComponents: '+#13+#10
    +'', 'gasBinder Security Notice', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
    AppLog.Msg := 'Load Gas Components: ' + cbxSelectForm.Text + ' Not Found!';

    Exit;
  end;

  with TpctSecureForm(frmMod) do begin
    lbxComponents.Items.Clear;
    lbxComponents.Items.DelimitedText:= GetComponentListStr;
    Application.ProcessMessages;
    if (lbxComponents.Items.Count)*3 + 1 <> Length(sEdSUID) then begin
      MessageDlg('SUID size mismatch. ' + IntToStr(lbxComponents.Items.Count) + ' Component names. ' +
                IntToStr(Length(sEdSUID)) + ' SUID bits.', mtError, [mbOK],0);
      //lbxComponents.Items.Clear;
      //exit; //SUID size mismatch
    end;

    // form enabled?
    if sEdSUID[1]= '1' then
      cbFormEnabled.Checked:= True
    else
      cbFormEnabled.Checked:= False;

    iStartBit:= 2;
    lblSuidValue.Caption := '';
    if sEdSUID[iStartBit]  = '1' then begin
      cbVisible.Checked := True;
      lblSuidValue.Caption := '1';
    end
    else begin
      cbVisible.Checked := False;
      lblSuidValue.Caption := '0';
    end;

    if sEdSUID[iStartBit + 1]  = '1' then begin
      cbReadonly.Checked := True;
      lblSuidValue.Caption := lblSuidValue.Caption + '1';
    end
    else begin
      cbReadOnly.Checked := False;
      lblSuidValue.Caption := lblSuidValue.Caption + '0';
    end;

    if sEdSUID[iStartBit + 2]  = '1' then begin
      cbExecute.Checked := True;
      lblSuidValue.Caption := lblSuidValue.Caption + '1';
    end
    else begin
      cbExecute.Checked := False;
      lblSuidValue.Caption := lblSuidValue.Caption + '0';
    end;
  end; // with frmMod

  // need about
  lbxComponents.Visible := True;
  pctSecureStatusBar.Panels.Items[1].Text := 'Ready';
  lblSUIDText.Caption := sEdSUID;
end;



procedure TfrmManageFormSecurity.lbxComponentsClick(Sender: TObject);
var iSelNdx, iStartBit: Integer;
begin
  // inherited;
  // NOTE: the listbox is zero based while the SUID string starts at one.
  iSelNdx := lbxComponents.ItemIndex;  // user's selection

  if iSelNdx = 0 then
    iStartBit := 2                     // 1 is the form
  else
    iStartBit := ((iSelNdx + 1) * 3) - 1;    // nth Item + form + attribute size

  lblSUIDValue.Caption := '---';

  // visible property
  if sEdSUID[iStartBit] = '1' then begin
    cbVisible.Checked := True;
    lblSuidValue.Caption := '1';
  end
  else begin
    cbVisible.Checked := False;
    lblSUIDValue.Caption := '0';
  end;

  // read only
  if sEdSUID[iStartBit + 1] = '1' then begin
    cbReadOnly.Checked := True;
    lblSuidValue.Caption := lblSuidValue.Caption + '1';
  end
  else begin
    cbReadOnly.Checked := False;
    lblSuidValue.Caption := lblSuidValue.Caption + '0';
  end;

  // execute
  if sEdSUID[iStartBit + 2] = '1' then begin
    cbExecute.Checked := True;
    lblSuidValue.Caption := lblSuidValue.Caption + '1';
  end
  else begin
    cbExecute.Checked := False;
    lblSuidValue.Caption := lblSuidValue.Caption + '0';
  end;

  lblSUIDText.Caption := sEdSUID;
end;


// user clicked on component List box
// display attributes in header
procedure TfrmManageFormSecurity.cbComponentPropertiesClick(Sender: TObject);
var i, iSelNdx, iStartBit: Integer;
    strCompSUID: string;
begin
  // inherited;

  // NOTE: This routine manages the onClick event for all three attribute
  // checkboxes as well as the form's checkbox.

  // if the form checkbox was clicked, handle that and exit.
  if (Sender as TCheckbox).Name = 'cbFormEnabled' then begin
    if cbFormEnabled.Checked then
      sEdSUID[1] := '1'
    else
      sEdSUID[1] := '0';
    lblSUIDText.Caption := sEdSUID;
    exit;
  end;

  // Ok, user didnt click form, so, handle one of the three attribute clicks
  // NOTE: the listbox is zero based while the SUID string starts at one.
  // handle multiple selections
  strCompSUID := '';
  for i := 0 to lbxComponents.Count -1 do begin
    if not lbxComponents.Selected[i] then
      continue;
    iSelNdx := i;        // user's selection
    if iSelNdx = 0 then
      iStartBit := 2     // 1 is the form
    else
      iStartBit :=  2 + (iSelNdx * 3);//(iSelNdx) * 3 + 2;

    if (Sender as TCheckbox).Name = 'cbVisible' then begin
      if cbVisible.Checked then begin
        sEdSUID[iStartBit] := '1';
        strCompSUID := '1';
      end
      else begin
        sEdSUID[iStartBit] := '0';
        strCompSUID := '0';
      end;
    end;

    if (Sender as TCheckbox).Name = 'cbReadOnly' then begin
      if cbReadOnly.Checked then begin
        sEdSUID[iStartBit + 1] := '1';
        strCompSUID := strCompSuid + '1';
      end
      else begin
        sEdSUID[iStartBit + 1] := '0';
        strCompSUID := strCompSuid + '0';
      end;
    end;

    if (Sender as TCheckbox).Name = 'cbExecute' then begin
      if cbExecute.Checked then begin
        sEdSUID[iStartBit + 2] := '1';
        strCompSUID := strCompSuid + '1';
      end
      else begin
        sEdSUID[iStartBit + 2] := '0';
        strCompSUID := strCompSuid + '';
      end;
    end;

    lblCompIndexValue.Caption := IntToStr(i+1);
  end; // for

  lblSUIDText.Caption := sEdSUID;
end;

procedure TfrmManageFormSecurity.cbxSelectFormOnCloseUp(Sender: TObject);
begin
  // inherited;

  LoadGasForm;

  pnlAttributes.Enabled := True;
  cbFormEnabled.Enabled := True;
  cbVisible .Enabled := True;
  cbReadOnly.Enabled := True;
  cbExecute.Enabled  := True;
  btnSaveDeptDefault.Enabled := True;
  btnSaveSUID.Enabled := True;
  btnSaveAsFormDefault.Enabled := True;
end;

// Save the current users attribute settings to gasbinderMap table
procedure TfrmManageFormSecurity.btnSaveSUIDClick(Sender: TObject);
var i: Integer;
begin
  // inherited;

  with dmGasBinder.tblGASBinderMap do begin
    try
      Refresh;
      for i := 0 to lstUsers.Count - 1 do begin
        if NOT dmgasbinder.tblGASBinderMap.Locate('SiteID;UserID;AppID;FormID',VarArrayOf([gasbinder.SiteID, lstUsers[i], sAppID, sFormID]), [loCaseInsensitive]) then begin
          Append;
          FieldByName('SiteID').AsString := gasBinder.SiteID;
          FieldByName('UserID').AsString := sUserID;
          FieldByName('AppID').AsString := sAppID;
          FieldByName('FormID').AsString := sFormID;
          FieldByName('FormVer').AsString := sFormRev;
          FieldByName('UserSUID').AsString := sEdSUID;
          FieldbyName('LastChangeDt').AsDateTime := Now;
          FieldbyName('LastChangeBy').AsString := gasBinder.UserID;
          post;
        end
        else begin
          Edit;
          FieldByName('UserSUID').AsString := sEdSUID;
          FieldbyName('LastChangeDt').AsDateTime := Now;
          FieldbyName('LastChangeBy').AsString := gasBinder.UserID;
          Post;
        end;
      end;
    except
      MessageDlg('ERROR: btnSaveSUIDClick' + #10+#13+ 'Unable to save '+sUserID+'''s SUID', mtError, [mbOK], 0);
    end;
  end;
end;

//  Save the current SUID string as the current form default SUID
procedure TfrmManageFormSecurity.btnSaveAsFormDefaultClick(Sender: TObject);
begin
  // inherited;

  with dmGasBinder.qrySearch3 do begin
    sql.Clear;
    sql.Add('Select * from gasForms where SiteID = ''' + GasBinder.SiteID + ''' AND AppID = ''' + sAppID + '''');
    sql.Add(' AND FormID = ''' + sFormID + '''');
    sql.Add(' AND FormVer = ''' + sFormRev + '''');
    Open;
    if RecordCount = 1 then begin  // edit
      Edit;
      FieldByName('SUID').AsString := sEdSUID;
      FieldbyName('LastChangeDt').AsDateTime := Now;
      FieldbyName('LastChangeBy').AsString := gasBinder.UserID;      
      Post;
    end
    else 
      MessageDlg('Form was not found for updating.', mtError, [mbOK], 0);
  end;
end;

procedure TfrmManageFormSecurity.btnSaveDeptDefaultClick(Sender: TObject);
begin
  // inherited;

  with dmGASBinder.tblDeptDefaults do begin
    Close;
    Filter:= 'SiteID = ''' + GASBinder.SiteID + ''' AND DeptID = ''' +
              IntToStr(pctUser.DeptID) + ''' AND AppID = ''' + sAppID +
              ''' AND FormID = ''' + sFormID + ''' AND FormVer = ''' +
              sFormRev + '''';
    Filtered:= True;
    Open;
    if Eof then begin
      Append;
      FieldByName('SiteID').AsString := gasBinder.SiteID;
      FieldByName('DeptID').AsInteger := iDeptID;
      FieldByName('AppID').AsString := sAppID;
      FieldByName('FormID').AsString  := sFormID;
      FieldByName('Default_SUID').AsString:= sEdSUID;
      FieldByName('FormVer').AsString :=  sFormRev;
      FieldbyName('LastChangeDt').AsDateTime := Now;
      FieldbyName('LastChangeBy').AsString   := gasBinder.UserID;
    end else begin
      Edit;
      Append;
      FieldByName('SiteID').AsString := gasBinder.SiteID;
      FieldByName('DeptID').AsInteger := iDeptID;
      FieldByName('AppID').AsString := sAppID;
      FieldByName('FormID').AsString  := sFormID;
      FieldByName('FormVer').AsString :=  sFormRev;
      FieldByName('Default_SUID').AsString:= sEdSUID;
      FieldbyName('LastChangeDt').AsDateTime := Now;
      FieldbyName('LastChangeBy').AsString   := gasBinder.UserID;
    end;
    Post;
    Filtered:= False;
    Filter:= '';
  end;
  MessageDlg('Department defaults saved', mtInformation, [mbOK], 0);
end;



procedure TfrmManageFormSecurity.cbxDeptsCloseUp(Sender: TObject);
begin
  // inherited;
  sDeptID := cbxDepts.Text;
  iDeptID := dmGasBinder.tblUserDepts.FieldByName('DeptID').AsInteger;
end;



procedure TfrmManageFormSecurity.cbxCloneUserCloseUp(Sender: TObject);
var Suid2Copy,strFormVer: String;

begin
  // inherited;
  
  // filter out the creation run.
  if (gasBinder.AppID = '') or (cbxSelectForm.Text = '') then begin
    MessageBox(0, 'You must select an application and form to manage', 'gasBinder Security Notice', MB_ICONWARNING or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
    exit;
  end;

  with Sender as TcxLookupComboBox do begin
    if Text = '' then
      exit;
  end;    // with

  btnCloneUser.Enabled := True;  // enable button
  exit;     //debug
  // locate user to clone from
  with dmGasBinder do begin
    qrySearch3.SQL.Clear;
    strFormVer := Copy( cbxSelectForm.Text, Pos('-', cbxSelectForm.Text) +1, Length(cbxSelectForm.Text) );
    qrySearch3.sql.Add('Select UserSUID from gasBinderMap where ' +
                          'SiteID  =''' + gasBinder.SiteID   + ''' AND ' +
                          'UserID  =''' + cbxCloneUser.Text  + ''' AND ' +
                          'AppID   =''' + gasBinder.AppID    + ''' AND ' +
                          'FormID  =''' + cbxSelectForm.Text + ''' AND ' +
                          'FormVer =''' + Suid2Copy + '''') ;
    qrySearch3.Open;

    // retrieve users SUID to clone
    if qrySearch3.FieldByName('UserSuid').AsString = '' then begin
      MessageDlg('Selected user has no defined '+#13+#10+'  attributes for selected form. '+#13+#10+'           Cannot clone !', mtError, [mbOK], 0);
      qrySearch3.SQL.Clear;
      qrySearch3.Close;
      exit;
    end
    else begin
      Suid2Copy := qrySearch3.FieldByName('UserSUID').AsString;
    end;
  end;    // with

  dmGasBinder.qrySearch3.SQL.Clear;
  dmGasBinder.qrySearch3.Close;
end;



procedure TfrmManageFormSecurity.btnCloneUserClick(Sender: TObject);
var sCpyFrmSUID: String;
begin
  // inherited;

  // get the SUID from the combobox user and copy it to the user
  // being edited.
  with dmGASBinder do begin
    // if source user has mappings for this form, copy them to active user.
    //iRecNo := dmGasBinder.tblgasBinderMap.RecNo; // save user record we are on.

    with qrySearch3 do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT UserSUID FROM gasBinderMap WHERE UserID = ''' + cbxCloneUser.Text +
              ''' AND AppID = ''' + sAppID + ''' AND FormID = ''' + sFormID + '''');
      Open;
    end;    // with
    // locate record
    if not qrySearch3.Eof then begin
      sCpyFrmSUID := qrySearch3.FieldByName('UserSUID').AsString;
        try
          with tblGASBinderMap do begin
            Edit;
            FieldByName('UserSUID').AsString := sCpyFrmSUID;
            FieldByName('LastChangeDt').AsDateTime:= Date;
            FieldByName('LastChangeBy').AsString:= GASBinder.UserID;
            Post;
          end;    // with
          
          MessageBox(0, 'Security attributes copied.', 'gasBinder Security Notice', MB_ICONINFORMATION or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
          lblSUIDText.Caption:= sCpyFrmSUID;
          sEdSUID:= sCpyFrmSUID;
        except
          MessageBox(0, 'Unable to save your changes!', 'gasBinder Security Notice', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
        end;
    end
    else begin
      MessageBox(0, 'Your selected user does not have binder'+#13+#10+'settings for this form to copy from.', 'gasBinder Security Notice', MB_ICONINFORMATION or MB_OK or MB_TOPMOST or MB_APPLMODAL);
      //tblGasBinderMap.Append;
//      tblgasBinderMap.FieldByName(')
    end;
  end;
  cbxCloneUser.Clear;
  btnCloneUser.Enabled:= False;
end;


procedure TfrmManageFormSecurity.mnuitmLoadFormDefaultsClick(
  Sender: TObject);
begin
  // inherited;


  with dmGasBinder.qrySearch3 do begin
    Sql.Clear;
    sql.Add('Select SUID from gasForms where' +
               ' SiteID     = ''' + gasBinder.SiteID + '''' +
               ' AND AppID  = ''' + sAppID  + '''' +
               ' AND FormID = ''' + sFormID +'''');
    Open;
    if RecordCount > 0 then begin
      sEdSUID := dmGasBinder.qrySearch3.FieldByName('SUID').AsString;
      lbxComponentsClick(lbxComponents);
    end else
      MessageBox(0, 'Cannot find an entry in gasForms for the default SUID.', 'gasBinder Security Notice', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST);

  end;    // with

end;

function TfrmManageFormSecurity.LoadGasComponentsFromDB: Boolean;
var
  iStartBit: Integer;
begin
  Result:= False; //Default to false.

  with dmGASBinder.qrySearch1 do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM GASComponentLists WHERE SiteID = ''' + GASBinder.SiteID +
            ''' AND AppID = ''' + sAppID + ''' AND FormID = ''' +
            cbxSelectForm.Text + ''' AND FormVer = ''' + sFormRev + '''');
    Open;
    if not Eof then begin
      lbxComponents.Items.DelimitedText:= FieldByName('ComponentList').AsString;
      //lbxComponents.Items.SaveToFile('c:\Temp\dbComponents.txt');  //debug
      if (lbxComponents.Items.Count)*3 + 1 <> Length(sEdSUID) then begin
        MessageDlg('SUID size mismatch. ' + IntToStr(lbxComponents.Items.Count) + ' Component names. ' +
                  IntToStr(Length(sEdSUID)) + ' SUID bits.', mtError, [mbOK],0);
        lbxComponents.Items.Clear;
        Close;
        exit;     //try alternate route - SUID mismatch
      end;
      Result:= True;
      Close;
    end else begin
      Close;
      exit;     //didn't find the list, go back and try alternate route.
    end;
  end;

  if sEdSUID[1]= '1' then
    cbFormEnabled.Checked:= True
  else
    cbFormEnabled.Checked:= False;

  iStartBit:= SUID_START_BIT;
  lblSuidValue.Caption := '';
  if sEdSUID[iStartBit]  = '1' then begin
    cbVisible.Checked := True;
    lblSuidValue.Caption := '1';
  end
  else begin
    cbVisible.Checked := False;
    lblSuidValue.Caption := '0';
  end;

  if sEdSUID[iStartBit + 1]  = '1' then begin
    cbReadonly.Checked := True;
    lblSuidValue.Caption := lblSuidValue.Caption + '1';
  end
  else begin
    cbReadOnly.Checked := False;
    lblSuidValue.Caption := lblSuidValue.Caption + '0';
  end;

  if sEdSUID[iStartBit + 2]  = '1' then begin
    cbExecute.Checked := True;
    lblSuidValue.Caption := lblSuidValue.Caption + '1';
  end
  else begin
    cbExecute.Checked := False;
    lblSuidValue.Caption := lblSuidValue.Caption + '0';
  end;
  lblSUIDText.Caption:= sEdSUID;
  lbxComponents.Visible:= True;
  pctSecureStatusBar.Panels.Items[1].Text := 'Ready - Loaded Values From DB';
end;

procedure TfrmManageFormSecurity.mnuitmVisibleClick(Sender: TObject);
begin
  // inherited;
  cbVisible.Checked:= not cbVisible.Checked; //switch the bit
  cbComponentPropertiesClick(cbVisible);
end;

procedure TfrmManageFormSecurity.mnuitmReadOnlyClick(Sender: TObject);
begin
  // inherited;
  cbReadOnly.Checked:= not cbReadOnly.Checked; //switch the bit
  cbComponentPropertiesClick(cbReadOnly);
end;

procedure TfrmManageFormSecurity.mnuitmExecuteClick(Sender: TObject);
begin
  // inherited;
  cbExecute.Checked:= not cbExecute.Checked; //switch the bit
  cbComponentPropertiesClick(cbExecute);
end;

end.


