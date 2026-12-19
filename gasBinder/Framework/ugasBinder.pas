
(******************************************************************************
* Global Application Security Binder
* User/Application Security System
* Created by Dennis Dean 6/28/05
* Copyright Dennis Dean 2005..2009
* See documentation for use.
******************************************************************************)
unit uGASBinder;

interface

uses
  variants, classes, forms, controls, stdctrls, sysutils, windows, typinfo,
  DateUtils, Dialogs, jvCipher, DB, ADODB, Math, jvComponent, menus, ExtCtrls,
  ActnList, ExtActns, StrUtils, cxGridDBTableView, cxGridTableView, cxTextEdit,
  ufrmProgress, cxGridLevel, cxStyles, cxGridDBBandedTableView,
  cxGridBandedTableView, uAppMesg, uAppLog, upctsecureform, pctUserClass,
  uVersioning, udmGASBinder;

const
  GAS_BINDER_VERSION = '2.8-05/08/08';   // Version of gasBinder
  DEVELOPMENT = 'PCTDEV';

type
  TLoginMode = (lmVisual, lmSilent);     // type of login

  // TGASBinder: Encapsulates security functionality
  TGASBinder = Class(TComponent)
    public
      function Login(lMode:TLoginMode): Boolean;  // user login
      procedure LogOff;                           // user logoff
      procedure SecurityShutdown;                 // emergency shutdown
      procedure ChangePassword;                   // user change password
      procedure UserPreferences;                  // user change preferences
      function CheckLogin(sUserID, sPassword: String; lMode:TLoginMode): String; // check user/pswrd
      function EncryptString(sPassword: String): String;  // encrypt password
      function GetReportName(const aID: integer): String;
      procedure CheckApplication;                    // app registration/version check, once per session
      procedure CloseDatabases;                      // close all databases/tables
      procedure OpenDatabases;                       // open all databases/tables
//      procedure MailslotDataExist(Sender: TObject; Recipient: String; Buffer: Pointer; Size: Word; Protocol: Byte); // data in from another computer
    protected
    private
      fSiteID: String;            // site ID
      fUserID: String;            // user ID
      fAppID: String;             // application ID
      fVersion: String;           // this version of gasBinder in use
      AppLog: TLogFile;           // Logger object
      fIsDevelopment: boolean;
      fAboutText: String;
      fWindowsUserID: String;
      fBusinessFolderLink: String;
      fCompetitorFolderLink: String;
      FUserSiteID: String;
      fLogo: String;
      fLoginImage: String;
      FAppDocs: String;
      FLogFilesFolder: String;
      FstyCabinets: TcxStyle;
      FstyAppliance: TcxStyle;
      FstyFlooring: TcxStyle;
      FstyDesign: TcxStyle;
      FstySolidSurface: TcxStyle;
      FstyCountertop: TcxStyle;
      FstyCarpet: TcxStyle;
      FstyWindow: TcxStyle;
      FstyWood: TcxStyle;
      FstyTile: TcxStyle;
      FstyAccountManager: TcxStyle;
      FPaymentDocs: String;
      FMaintenanceImages: String;
      FProductCatalogs: String;
      FWorkFlowDocs: String;
      FDeliverySchedule: String;
      fAppChecked: Boolean;       // True once CheckApplication has run
      procedure SetSiteID(SiteID: String);  // set the Site ID
      procedure SetUserID(UserID: String);  // set the User ID
      procedure SetAppID(AppID: String);    // set the Application ID
      function GetUserComputerName: String;         // returns the computer name application is running on.    public
      function GetProductLineColor(const aProductLineID: integer): integer;
      procedure SetIsDevelopment(const Value: boolean);
      procedure SetAboutText(const Value: String);
      procedure SetWindowsUserID(const Value: String);
      procedure SetBusinessFolderLink(const Value: String);
      procedure SetCompetitorFolderLink(const Value: String);
      procedure SetUserSiteID(const Value: String);
      procedure SetLogo(const Value: String);
      procedure SetLoginImage(const Value: String);
      procedure SetAppDocs(const Value: String);
      procedure SetLogFilesFolder(const Value: String);
    public
//      Mailslot: TMailslot;      // interapp collaboration
      sAppServerName: String;   // server where applications are housed
      function ExtractServerName(const aConnectionString: String): String;

    published
      function AddNewApplication(AppID, sVer: String): String;   // Add a new application
      property Version: String read fVersion;                // gasBinder Version
      property SiteID: String read fSiteID write SetSiteID;  // Site ID property
      property UserID: String read fUserID write SetUserID;  // User ID property
      property AppID: String read fAppID write SetAppID;     // Application ID property
      property AboutText: String read fAboutText write SetAboutText;
      property WindowsUserID: String read fWindowsUserID write SetWindowsUserID;  // User ID property
      property BusinessFolderLink: String read fBusinessFolderLink write SetBusinessFolderLink;  // User ID property
      property CompetitorFolderLink: String read fCompetitorFolderLink write SetCompetitorFolderLink;  // User ID property
      property UserSiteID: String read FUserSiteID write SetUserSiteID;
      property Logo: String read fLogo write SetLogo;
      property LoginImage: String read fLoginImage write SetLoginImage;
      property AppDocs: String read FAppDocs write SetAppDocs;
      property LogFilesFolder: String read FLogFilesFolder write SetLogFilesFolder;
      property styCabinets: TcxStyle read FstyCabinets write FStyCabinets;
      property styAppliance: TcxStyle read FstyAppliance write FStyAppliance;
      property stySolidSurface: TcxStyle read FstySolidSurface write FStySolidSurface;
      property styCountertop: TcxStyle read FstyCountertop write FStyCountertop;
      property styFlooring: TcxStyle read FstyFlooring write FStyFlooring;
      property styTile: TcxStyle read FstyTile write FStyTile;
      property styWood: TcxStyle read FstyWood write FStyWood;
      property styCarpet: TcxStyle read FstyCarpet write FStyCarpet;
      property styWindow: TcxStyle read FstyWindow write FStyWindow;
      property styDesign: TcxStyle read FstyDesign write FStyDesign;
      property styAccountManager: TcxStyle read FstyAccountManager write FStyAccountManager;
      property PaymentDocs: String read FPaymentDocs write FPaymentDocs;
      property MaintenanceImages: String read FMaintenanceImages write FMaintenanceImages;
      property ProductCatalogs: String read FProductCatalogs write FProductCatalogs;
      property WorkFlowDocs: String read FWorkFlowDocs write FWorkFlowDocs;
      property DeliverySchedule: String read FDeliverySchedule write FDeliverySchedule;

      Constructor Create(AOwner: TComponent); override;
      Destructor Destroy; override;
end; // class TGASBinder

var GASBinder : TGASBinder;        // pointer to class
    bSlotMsgReceived: Boolean;     // True if a gasBinder message is present
    bSilentLoginMode: Boolean;     // True if login is a silent one (loading a module)

implementation

uses 
	ufrmLogin;

//*****************************************************************************
// DESCRIPTION: gasBinder Create
// PARAMETERS: Owner
// BY: Dennis Dean 6/28/05
// NOTES: creates the pctUser object from TpctUserClass
//*****************************************************************************
constructor TGASBinder.Create(AOwner: TComponent);
var
  sNetWork: String;
begin
   inherited Create(Application); // base of TComponent
   // check logging system
   if AppLog = nil then
     AppLog := TLogfile.Create(Application);

   AppLog.msg := ' ';
   AppLog.msg := '***********************************************';
   AppLog.msg := 'loading gasBinder Runtime Version['+GAS_BINDER_VERSION+']...';
   AppLog.msg := '***********************************************';

   bSilentLoginMode := False;
   fAppChecked      := False;

  // create the user object for gasBinder to operate with
  pctUser := TpctUserClass.Create(Application);

  // open the gasBinder datamodule backend.
  with dmGASBinder do
  begin
//    dbGASBinder.Open;  //Database is already open, open table instead

    gasBinderPrefs.Close;
//    gasBinderPrefs.Parameters.ParamByName('SiteID').Value := dmGASBinder.UserSiteID;

    gasBinderPrefs.Open;
    fSiteID := gasBinderPrefs.FieldByName('SiteID').AsString;
    sAppServerName := gasBinderPrefs.FieldByName('AppServer').AsString;
    fBusinessFolderLink := gasBinderPrefs.FieldByName('BusinessFolderLink').AsString;
    fCompetitorFolderLink := gasBinderPrefs.FieldByName('CompetitorFolderLink').AsString;
    fLogo := gasBinderPrefs.FieldByName('Logo').AsString;
    fLoginImage := gasBinderPrefs.FieldByName('LoginImage').AsString;
    fAppDocs := gasBinderPrefs.FieldByName('AppDocs').AsString;
    fLogFilesFolder := gasBinderPrefs.FieldByName('LogFilesFolder').AsString;
    fPaymentDocs := gasBinderPrefs.FieldByName('PaymentDocs').AsString;
    fMaintenanceImages := gasBinderPrefs.FieldByName('MaintenanceImages').AsString;
    FProductCatalogs := gasBinderPrefs.FieldByName('ProductCatalogs').AsString;
    fWorkFlowDocs := gasBinderPrefs.FieldByName('WorkFlowDocs').AsString;
    fDeliverySchedule := gasBinderPrefs.FieldByName('DeliverySchedules').AsString;
    AppLog.msg := '***********************************************';
    AppLog.msg := 'fSiteID:['+fSiteID+']';
    AppLog.msg := 'gasBinderPrefs.FieldByName(''SiteID'').AsString:['+gasBinderPrefs.FieldByName('SiteID').AsString+']';
    AppLog.msg := '***********************************************';
  end;
  AppLog.Msg := 'Open gasBinder datamodule backend';

  // set some variables
  fAppID   := ExtractFileName(Application.ExeName);// + '-' + ExtractEXEVersion;
  fVersion := GAS_BINDER_VERSION;
  sNetWork := GetEnvironmentVariable('userdomain');
  styAppliance := TcxStyle.Create(Self);

    styCabinets := TcxStyle.Create(Self);
    with styCabinets do
    begin
      styCabinets.Color := GetProductLineColor(1);
    end;

    styAppliance := TcxStyle.Create(Self);
    with styAppliance do
    begin
      styAppliance.Color := GetProductLineColor(2);
    end;

    stySolidSurface := TcxStyle.Create(Self);
    with stySolidSurface do
    begin
      stySolidSurface.Color := GetProductLineColor(3);
    end;

    styFlooring := TcxStyle.Create(Self);
    with styFlooring do
    begin
      styFlooring.Color := GetProductLineColor(4);
    end;

    styTile := TcxStyle.Create(Self);
    with styTile do
    begin
      styTile.Color := GetProductLineColor(5);
    end;

    styWood := TcxStyle.Create(Self);
    with styWood do
    begin
      styWood.Color := GetProductLineColor(6);
    end;

    styCarpet := TcxStyle.Create(Self);
    with styCarpet do
    begin
      styCarpet.Color := GetProductLineColor(7);
    end;

    styWindow := TcxStyle.Create(Self);
    with styWindow do
    begin
      styWindow.Color := GetProductLineColor(8);
    end;

    styDesign := TcxStyle.Create(Self);
    with styDesign do
    begin
      styDesign.Color := GetProductLineColor(9);
    end;

    styAccountManager := TcxStyle.Create(Self);
    with styAccountManager do
    begin
      styAccountManager.Color := GetProductLineColor(10);
    end;
  // Check for new version
  CheckForUpdate;   // method in common\uVersioning.pas

//  // If this is not a pctToday module, then activate remote backend sensing
//  if (UpperCase(dmGasBinder.GetAppParamValue('KEY')) <> 'PCTTODAY') then
//    // if this is NOT a gasBinder MODULE Application then instantiate Mailslot.
//    if UpperCase(Copy(fAppID, 1, 2)) <> 'GM' then begin
//      try
//        if MailSlot = nil then begin
//          MailSlot := TMailSlot.Create(Application);
//          MailSlot.DispatchInterval := 300;
//          MailSlot.Recipient := rSlot;
//          MailSlot.SlotName := 'Server';
//          MailSlot.OnDataExist := MailslotDataExist;
//        end;
//        if MailSlot.Active <> True then
//          MailSlot.Active := True;       // activate backend communications
//        bSlotMsgReceived := False;
//        AppLog.Msg := 'Backend communications activated.';
//      except
//        AppLog.Msg := 'ERROR PCTSecureForm.Create: Exception Activating MailSlot.';
//      end;
//    end;

  Application.ProcessMessages;
end;

//*****************************************************************************
// DESCRIPTION: gasBinder destructor
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
destructor TGASBinder.Destroy;
var bAppLogCreated: Boolean;
begin


  // log this event
  bAppLogCreated := False;
  if AppLog = nil then begin
    AppLog.Create(Application);
    bAppLogCreated := True;
  end;
  AppLog.Msg := 'gasBinder.Destroy: shutting down';

  if bAppLogCreated then
    FreeAndNil(AppLog);

  Application.ProcessMessages;
  // now let it finish destroying itself
  inherited Destroy;
end;


//*****************************************************************************
// DESCRIPTION: Open the database and tables
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TGASBinder.OpenDatabases;
begin
  // open all databases
  dmGASBinder.dbGASBinder.Open;
end;

//*****************************************************************************
// DESCRIPTION: Close the database and tables
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TGASBinder.CloseDatabases;
begin
  // Close all databases
  dmGASBinder.dbGASBinder.Close;
end;


//*****************************************************************************
// DESCRIPTION: gasBinder shutdown
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES: Calls gasBinder.Destroy
//*****************************************************************************
procedure TGASBinder.SecurityShutdown;
begin
  AppLog.Msg := 'gasBinder.SecurityShutdown called.';

  //  // Notify the user ??
  //  MessageBox(0, '  gasBinder is closing the application.', //'Security Shutdown has been . '+#13+#10+'  gasBinder is closing the application.',
  //                'gasBinder Security Notice', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST );

  if pctUser.UserOnLine then          // just in case... logoff the user
    gasBinder.Logoff;

//  CloseDatabases;
  Application.ProcessMessages;
  Application.Terminate;
end;


//*****************************************************************************
// DESCRIPTION: User Change Password
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES: Calls gasBinder.Destroy
//*****************************************************************************
procedure TGASBinder.ChangePassword;
begin
  // show the change password page
  FreeAndNil(frmLogin);
  frmLogin := frmLogin.Create(Application);
  frmLogin.Visible := True;
  with frmLogin do begin
    PageControl1.ActivePage := frmLogin.pgChangePassword;
    while sLoginResult = 'PASSWORD' do
      ShowModal;

    // return
    PageControl1.ActivePage := frmLogin.pgLogin;
    sLoginResult := 'PASS';
  end;
  FreeAndNil(frmLogin);
end;


//*****************************************************************************
// DESCRIPTION: User Change Preferences
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES: Calls gasBinder.Destroy
//*****************************************************************************
procedure TGASBinder.UserPreferences;
begin
{ TODO 2 -oDennis -cComplete : Complete User Preferences Method... }
end;


//----------------------------- properties -----------------------------

//*****************************************************************************
// DESCRIPTION: Set the SiteID
// PARAMETERS:
// BY: Dennis Dean 10/24/05
// NOTES:
//*****************************************************************************
procedure TGASBinder.SetSiteID(SiteID: String);
begin
  AppLog.Msg := '  ENTER TGASBinder.SetSiteID';
  fSiteID := SiteID;
  AppLog.msg := '    gasBinder.SiteID set to: ' + SiteID;
  AppLog.Msg := '  EXIT TGASBinder.SetSiteID';
end;

//*****************************************************************************
// DESCRIPTION: Set the UserID
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TGASBinder.SetUserID(UserID: String);
begin
  AppLog.Msg := '  ENTER TGASBinder.SetUserID';
  fUserID := UserID;
  AppLog.msg := '    gasBinder.UserID set to: ' + UserID;
  AppLog.Msg := '  EXIT TGASBinder.SetUserID';
end;

procedure TGASBinder.SetWindowsUserID(const Value: String);
begin
  fWindowsUserID := Value;
end;

//*****************************************************************************
// DESCRIPTION: set the applications ID
// PARAMETERS: AppID, the applications ID (it's filename w/extension)
// BY: Dennis Dean 6/28/05
// NOTES: For Admin purposes, if App does not exist in gasBinder then we are
//        prompted to add it to the system.  This is an on-the-fly append and
//        does not define all fields... only those required to run.
//*****************************************************************************
procedure TGASBinder.SetAboutText(const Value: String);
begin
  fAboutText := Value;
end;

procedure TGASBinder.SetAppDocs(const Value: String);
begin
  FAppDocs := Value;
end;

procedure TGASBinder.SetAppID(AppID: String);
var sMesg, sVer: string;
begin
  AppLog.Msg := '  ENTER TGASBinder.SetAppID';

  sVer := ExtractEXEVersion;
  dmGasBinder.qrySearch.SQL.Clear;
  // DDEAN:11/19/09: Do not use the Active flag in query.  New applications will not have been
  // deployed, so the active flag would be false and even though the app is
  // registered, it will not be found and always prompt for registration
  // during development.  THIS ONLY AFFECTS DEVELOPMENT on New Application that
  // has NOT been deployed
  sMesg := 'Select * from gasBinder.dbo.gasApps where SiteID=''' + SiteID +
           ''' and AppID ='''+AppID+''' and CurrentVersion = ''' + sVer + ''' ';// and Active = 1';
  dmGasBinder.qrySearch.SQL.Add(sMesg);
  dmGasBinder.qrySearch.Open;

  if dmGasBinder.qrySearch.RecordCount = 0 then begin
    // if user is not in the IT Department (seclvl 111)
    if pctuser.SecLvl <> 111 then begin
      MessageBox(0, 'The Application your trying to use is not available.'+#13+#10+''+#13+#10+'Please contact support to add this application to '+#13+#10+'                 your profile.', 'gasBinder Security Notice', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
      gasBinder.SecurityShutdown;
    end;
    AppLog.msg := 'SetAppID: Application not found. Calling AddNewApplication('+AppID+'-'+ExtractExeVersion+')';
    fAppID := gasBinder.AddNewApplication(AppID, sVer);  // app not found... so add it
  end
  else // app found
    fAppID := dmGasBinder.qrySearch.FieldByName('AppID').AsString;

  fAppID := AppID;
  AppLog.msg := '    AppID set to: ' + AppID;
  AppLog.Msg := '  EXIT TGASBinder.SetAppID';
end;

procedure TGASBinder.SetBusinessFolderLink(const Value: String);
begin
  fBusinessFolderLink := Value;
end;

procedure TGASBinder.SetCompetitorFolderLink(const Value: String);
begin

end;


//*****************************************************************************
// DESCRIPTION: Add a new application to the security list
// PARAMETERS:  AppID, the form to add
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
function TGASBinder.AddNewApplication(AppID, sVer: String): String;
var sMesg: String;
    sStatement: String;
    Cursor: Pointer;
begin         // add a new application to the security list
  AppLog.Msg := '  ENTER AddNewApplication ('+AppID+')';
  if(MessageBox(0, PChar(AppID + ' is not currently monitored by gasBinder.'
       +#13+#10+'Would you like to add it to the security list?')
       ,'gasBinder Security Notice', MB_SETFOREGROUND or MB_TOPMOST or MB_ICONQUESTION or MB_YESNO or MB_DEFBUTTON1) in [idYes]) then begin
     AppLog.Msg  := '    gasBinder: Application not found, registering it...';

     // add the form to the gasApps table
     with dmGASBinder.tblGASApps do
     begin
      if not Active then Open;
      Append;
      FieldByName('SiteID').AsString := gasBinder.SiteID;
      FieldByName('AppID').AsString  := AppID; //ExtractFileName(Application.ExeName);// + '-'+ExtractEXEVersion;
      FieldByName('CurrentVersion').AsString := ExtractExeVersion;
      FieldbyName('Path').AsString           := ExtractFilePath(Application.ExeName);
      FieldbyName('LastChangeDt').AsDateTime := Date;
      FieldByName('Active').AsBoolean        := False;
      FieldbyName('LastChangeBy').AsString   := gasBinder.UserID;
      Post;
      fAppID := AppID
     end; // end add new app
     dmGasBinder.tblGASApps.Close;
     Application.ProcessMessages;
     sMesg := 'Application '+ AppID + ' added to the security list';
     //MessageBox(0, PChar(sMesg), 'gasBinder Security Notice', MB_ICONINFORMATION or MB_SETFOREGROUND or MB_TOPMOST or MB_OK);
  end
  else
     fAppID := AppID;  // application found...

  AppLog.msg := '  Exit AddNewApplication: ' + fAppID;
end;


//*****************************************************************************
// DESCRIPTION: Application registration / version check
// NOTES: Replaces the SetAppID call that used to run inside
//        SetUserFormSecurity for every form. Runs once per session: the app
//        must be registered in gasApps at its current version, otherwise
//        non-IT users (SecLvl <> 111) are shut down.
//*****************************************************************************
procedure TGASBinder.CheckApplication;
begin
  if fAppChecked then exit;
  fAppChecked := True;
  SetAppID(fAppID);
end;

procedure TGASBinder.SetUserSiteID(const Value: String);
begin
  FUserSiteID := Value;
end;


//*****************************************************************************
// Encrypt a string password
// PARAMETERS: sPassword: String
// BY: Dennis Dean 10/4/05
// NOTES: Max password size is 15 chars
//------------------------------------------------------------------------------
function TGASBinder.EncryptString(sPassword: String): String;
var p: String;
   jvCyph: TJvVigenereCipher;
begin
  jvCyph := TJvVigenereCipher.Create(Self);
  p := jvCyph.EncodeString('DF51F670-C32D-4F4E-9DC4-DE0B452ABAA6', sPassword);
  FreeAndNil(jvCyph);
  Result := p;
end;


function TGASBinder.ExtractServerName(const aConnectionString: String): String;
var
  iB, iE: integer;
  sT: String;
begin
  Result := '';
  iB := Pos('Data Source=',aConnectionString) + 12;
  sT := Copy(aConnectionString,iB,Length(aConnectionString) - iB);
  if Pos(';',sT) <> 0 then
    iE := Pos(';',sT)
  else
    iE := Length(sT)+1;

  Result := Copy(aConnectionString,iB,iE-1);
end;


//*****************************************************************************
// DESCRIPTION: User Logoff
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TGASBinder.LogOff;
begin
  AppLog.Msg := '  ENTER gasBinder.LogOff';
  // do any user logoff actions

  // update last logon date.

  if GASBinder.UserID <> '' then begin
    with dmGASBinder.qrySearch do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM Users WHERE UserID = ''' + GASBinder.UserID + '''');
      Open;
      if not Eof then begin
        Edit;
        FieldByName('LastLogOffDate').AsDateTime := NOW;  // log this logoff.
        FieldByName('UserOnLine').AsBoolean := False;    // user is now offline
        Post;
      end else
        MessageBox(0, 'Cannot locate user record for Logoff.', 'gasBinder: Logoff', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST);
    end;
  end;

  AppLog.msg := '    ' + UserID + ' Logged off. <logon cancel>';
  AppLog.Msg := '  EXIT gasBinder.LogOff';
  // save users preferences.
end;


//*****************************************************************************
// DESCRIPTION: User Login
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES: Calls frmLogin
//*****************************************************************************
function TGASBinder.Login(lMode:TLoginMode): Boolean;
begin
  AppLog.Msg := '  Enter gasBinder.Login';
  // perform user login
  Result := True;  // default success

  // check the mode of login we are supposed to perform
  // if silent mode, then bypass login entry form.
  if lMode = lmSilent then begin
    bSilentLoginMode := True;
    if CheckLogin(gasBinder.UserID,'', lmSilent) = 'FAIL' then
      Result:= False;
  end
  else
  begin  // its lmVisualMode
    AppLog.Msg := '    Loading Login form';
    frmLogin := TfrmLogin.Create(Application);  // freed in GASBinder.Destroy !

    with frmLogin do
    begin
      sLoginResult := '';
      while (frmLogin.sLoginResult <> 'PASS') and
             (frmLogin.sLoginResult <> 'CANCEL') and
              (frmLogin.sLoginResult <> 'PASSWORD') do
      begin
        ShowModal;
        if frmLogin.sLoginResult = 'CANCEL' then
        begin
          if frmLogin.PageControl1.ActivePage = pgLogin then
          begin
            AppLog.Msg := '    Login: Cancel';
            Result := False;
          end
          else
          begin
            AppLog.Msg := '    Password Change: Cancel';
            Result := False;  // user cancelled a password change request.
          end
        end
        else
        if (frmLogin.sLoginResult = 'PASS') or (frmLogin.sLoginResult = 'PASSWORD') then
        begin
          AppLog.msg := '    Successful Login: '+gasBinder.UserID;
          result := True;
        end;
      end;
    end;

    with frmLogin do
    begin
      if frmLogin.sLoginResult = 'PASSWORD' then
      begin
        while frmLogin.sLoginResult = 'PASSWORD' do
          gasBinder.ChangePassword;
      end;
    end;
    FreeAndNil(frmLogin);
  end; // else

  AppLog.Msg := '  EXIT gasBinder.Login';
end;


//*****************************************************************************
// DESCRIPTION: CHECK A USERS ID AND PASSWORD FOR LOGIN PURPOSES
// PARAMETERS: sUserID, sPassword: String
// RETURNS:  string
//           "FAIL" : user failed login validation
//           "PASS" : user passed login validation
//           "PASSWORD" : user requested a password change
// BY: Dennis Dean 6/28/05
// NOTES:  Updates user information on login.  User MUST EXIST in user table
//         Users cannot be added on the fly... only in the admin program.
//*****************************************************************************
function TGASBinder.CheckLogin(sUserID, sPassword: String; lMode:TLoginMode): String;
var iperiod: Integer;
    dwSize: DWORD;
    smsg,sCurrWorkSta,sChkPswd1,sChkPswd2: string;
    p: String;
    wow: Variant;
    Qry1: TADOQuery;
    MaxPswdDays: Integer;
    pBuff: array[0..255] of char;
begin
  AppLog.Msg := '    ENTER gasBinder.CheckLogin';
  // Check User Login information
  // NOTE: routine must handle conversion from legacy users table. The password
  // encryption cannot be replicated so a painless migration to gasBinder's user
  // table is used by checking gasBinder for an empty password.  If gasBinder's
  // password is empty, then the mpcs.users table is used along with the .dll
  // to validate the user using the OLD encryption method.  The password is then
  // gasBinder encrypted and saved to the gasBinder users table.
  with dmGASBinder.tblUsers do
  begin
    if not Active then Open;
    //IndexFieldNames := 'UserID';
    //First;
    Close;
    Filter:= 'UserID = ''' + sUserID + '''';
    Filtered:= True;
    Open;

    // locate the user record
    if not Eof then
    begin
      // user has a gasBinder password so lets use it
      if (gasBinder.EncryptString(sPassword) <> FieldByName('Password').AsString) and (not bSilentLoginMode) then
      begin
        sChkPswd1 := FieldByName('Password').AsString;
        sChkPswd2 := gasBinder.EncryptString(sPassword);
        MessageBox(frmLogin.Handle, 'Invalid User Name or Password'+#13+#10+'                try again', 'GASBinder Login Failure', (MB_ICONEXCLAMATION or MB_OK or MB_SYSTEMMODAL or MB_SETFOREGROUND or MB_TOPMOST));
        Result := 'FAIL';  // fail login - bad password
        with dmGASBinder.tblUsers do
        begin
          if not Active then Open;
          Locate('UserID', sUserID, []);
          Edit;
          FieldByName('UserOnLine').AsBoolean := False;   // force user offline
          Post;
        end;

      end
      else
      begin
        Result := 'PASS';  // default: pass login
        gasBinder.UserID := sUserID;
        gasBinder.WindowsUserID := GetEnvironmentVariable('username');
        gasBinder.UserSiteID := dmgasBinder.UserSiteID;

        // check users account status
        if FieldByName('status').AsString <> 'ENABLED' then
        begin
          MessageBox(0, '  Your account is currently disabled.'+#13+#10+'Please see your department manager.', 'gasBinder Security Notice', MB_ICONINFORMATION or MB_OK or MB_SYSTEMMODAL or MB_SETFOREGROUND or MB_TOPMOST);
          Result := 'FAIL';
          AppLog.msg := '  '+ UserID + ' account is *DISABLED*';
          exit;
        end;

        AppLog.msg := '    UserID: '+ sUserID + ' found.';   // log item

        // update users login history
        if lMode <> lmSilent then
        begin
          with dmGasBinder.tblUsers do
          begin
            if not Active then Open;
            Edit;
            if FieldByName('AccountCreateDate').AsDateTime = NULL then
              FieldByName('AccountCreateDate').AsDateTime := NOW;

            FieldByName('LastLogonDate').AsDateTime:=NOW; // log this login session.
            FieldByName('UserOnLine').AsBoolean := True;    // user is now online
            Post;
          end;    // with

          // load pctUser info
          with pctUser do
          begin
            UserID   := sUserID;
            UserName := dmGASBinder.tblUsers.FieldByName('UserName').AsString;
            DeptID   := dmGASBinder.tblUsers.FieldByName('DeptID').AsInteger;
            GroupID  := dmGASBinder.tblUsers.FieldByName('GroupID').AsInteger;
            SecLvl   := dmGASBinder.tblUsers.FieldByName('SecurityLevel').AsInteger;
            WorkStationID := dmGASBinder.tblUsers.FieldByName('WorkStationID').AsString;
            WindowsUserID := GetEnvironmentVariable('username');

            dmGASBinder.qryIsAccountManager.Close;
            dmGASBinder.qryIsAccountManager.Parameters.ParamByName('UserID').Value := sUserID;
            dmGASBinder.qryIsAccountManager.Open;
            IsAccountManager :=
              (dmGASBinder.qryIsAccountManager.RecordCount = 1) and
                (dmGASBinder.qryIsAccountManager.FieldByName('IsAccountManager').AsBoolean);
            dmGASBinder.qryIsAccountManager.Close;

            dmGASBinder.qryIsProductSales.Close;
            dmGASBinder.qryIsProductSales.Parameters.ParamByName('UserID').Value := sUserID;
            dmGASBinder.qryIsProductSales.Open;
            IsProductSales :=
              (dmGASBinder.qryIsProductSales.RecordCount = 1) and
                (dmGASBinder.qryIsProductSales.FieldByName('IsProductSales').AsBoolean);
            dmGASBinder.qryIsProductSales.Close;

            dmGASBinder.qryIsProductionSales.Close;
            dmGASBinder.qryIsProductionSales.Parameters.ParamByName('UserID').Value := sUserID;
            dmGASBinder.qryIsProductionSales.Open;
            IsProductionSales :=
              (dmGASBinder.qryIsProductionSales.RecordCount = 1) and
                (dmGASBinder.qryIsProductionSales.FieldByName('IsProductionSales').AsBoolean);
            dmGASBinder.qryIsProductionSales.Close;

            // if users workstation is blank, then add the current one.
            // else if user is at unassigned workstation, then see if permanent
            // and update user table.
            sCurrWorkSta := GetUserComputerName;
            if (WorkStationID = NULL) or (WorkStationID = '') then
            begin
              WorkStationID := sCurrWorkSta;
              dmGASBinder.tblUsers.Edit;
              dmGASBinder.tblUsers.FieldByName('WorkstationID').AsString := WorkstationID;
              dmGASBinder.tblUsers.Post;
//          end
//            else
//            if WorkStationID <> sCurrWorkSta then
//            begin
//              if (MessageBox(0,
//                            'You are not logged in at your regular workstation. '
//                   +#13+#10+'           Is this change permanent?',
//                   'gasBinder Security Notice',
//                   MB_ICONWARNING or MB_YESNO or MB_SYSTEMMODAL or MB_DEFBUTTON1 or MB_SETFOREGROUND or MB_TOPMOST)
//                   in [idYes]) then
//              begin
//                 dmGASBinder.tblUsers.Edit;
//                 dmGASBinder.tblUsers.FieldByName('WorkstationID').AsString := sCurrWorkSta;
//                 dmGASBinder.tblUsers.Post;
//              end;
            end;
            ActiveWorkStationID:= sCurrWorkSta;
            dmGASBinder.tblUsers.Edit;
            dmGASBinder.tblUsers.FieldByName('ActiveWorkstationID').AsString:= ActiveWorkStationID;
            dmGASBinder.tblUsers.Post;
            AppLog.Msg := '    ' + UserID + ' is logged in at ' + ActiveWorkStationID;


            // if password is blank, then prompt for change password.
            if (dmGASBinder.tblUsers.FieldbyName('password').AsString = '') or
               (dmGASBinder.tblUsers.FieldbyName('password').AsString = NULL) then
               gasBinder.ChangePassword;

            MaxPswdDays := dmGASBinder.gasBinderPrefs.FieldByName('PasswordPeriod').AsInteger;

            //if UserName is empty, update it
            if (dmGASBinder.tblUsers.FieldByName('UserName').AsString = '') or
               (dmGASBinder.tblUsers.FieldByName('UserName').AsString = NULL) then
            begin
               dwSize := 256;
               GetUserName(pBuff, dwSize);
               dmGASBinder.tblUsers.Edit;
               dmGASBinder.tblUsers.FieldByName('UserName').AsString := pBuff;
               dmGASBinder.tblUsers.Post;
            end;
          end;//end with pctUser

        end //if lMode <> lmSilent then begin
        else
        begin // if silent login, assign user info...
          with pctUser do
          begin
            UserID   := sUserID;
            UserName := dmGASBinder.tblUsers.FieldByName('UserName').AsString;
            Email    := dmgasBinder.tblUsers.FieldByName('Email').AsString;
            DeptID   := dmGASBinder.tblUsers.FieldByName('DeptID').AsInteger;
            GroupID  := dmGASBinder.tblUsers.FieldByName('GroupID').AsInteger;
            SecLvl   := dmGASBinder.tblUsers.FieldByName('SecurityLevel').AsInteger;
            WorkStationID := dmGASBinder.tblUsers.FieldByName('WorkStationID').AsString;
            WindowsUserID := GetEnvironmentVariable('username');

            Password := sPassword;
            ActiveWorkStationID:= sCurrWorkSta;
          end;
        end;

      end // end else... password = ''

    end // if find userID
    else begin  // error locating user
      AppLog.Msg := '    Invalid UserID: ' + UserID;
      MessageBox(0, 'Invalid User ID or Password'+#13+#10+'          please try again', 'pctUser: Invalid User ID', (MB_SYSTEMMODAL or MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST));
      Result := 'FAIL';  // fail login - bad userid
    end;
    Filtered:= False;
    Filter:= '';
  end;
  AppLog.Msg := '    EXIT gasBinder.Login';
end;  // end: CheckLogin


//*****************************************************************************
// DESCRIPTION: get the computer name app is running on
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
function TGASBinder.GetProductLineColor(const aProductLineID: integer): integer;
begin
  Result := $1FFFFFFF;
  dmGasBinder.qryProductLineColors.Close;
  dmGasBinder.qryProductLineColors.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  dmGasBinder.qryProductLineColors.Open;
  if dmGasBinder.qryProductLineColors.RecordCount = 1 then
  begin
    Result := dmGasBinder.qryProductLineColors.Fields[0].AsInteger;
  end;
  dmGasBinder.qryProductLineColors.Close;
end;

function TGASBinder.GetReportName(const aID: integer): String;
begin
  Result := 'Not Found';
  dmGasBinder.qryReportName.Close;
  dmGasBinder.qryReportName.Parameters.ParamByName('ReportID').Value := aID;
  dmGasBinder.qryReportName.Open;
  if dmGasBinder.qryReportName.RecordCount = 1 then
    Result := dmGasBinder.qryReportName.FieldByName('Name').AsString;
  dmGasBinder.qryReportName.Close;
end;

function TGasBinder.GetUserComputerName: String;
var pcName: pChar;
    dwSize: dword;
begin
  try
    dwSize := MAX_COMPUTERNAME_LENGTH + 1;
    pcName := strAlloc(dwSize);
    GetComputerName(pcName, dwSize);
    Result := pcName;
  finally

  end;
end;


 

procedure TGASBinder.SetIsDevelopment(const Value: boolean);
begin
  fIsDevelopment := Value;
end;

procedure TGASBinder.SetLogFilesFolder(const Value: String);
begin
  FLogFilesFolder := Value;
end;

procedure TGASBinder.SetLoginImage(const Value: String);
begin
  fLoginImage := Value;
end;

procedure TGASBinder.SetLogo(const Value: String);
begin
  FLogo := Value;
end;


end.  // end unit uGASBinder
