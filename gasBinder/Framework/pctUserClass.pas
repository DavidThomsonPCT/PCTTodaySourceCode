(******************************************************************************
* pctUserClass.pas: gasBinder's User Class
* Describes pct users
*
* NOTES:
* 6/28/05: Copyright Dennis Dean 1998..2005
******************************************************************************)
unit pctUserClass;

interface

uses variants,classes, forms, controls, stdctrls, sysutils, windows, typinfo,
     dateutils, dialogs, uAppLog;

type
  TpctUserClass = Class(TComponent)
    public
      // user admin methods
      procedure NewUser;
      procedure DeleteUser(sUserID: String);
      procedure EditUser(sUserID: String);
    protected
    private
      fUserID:   String;       // Users ID (firstname, Last init)
      fUserName: String;       // Users Name
      fPassword: String;       // users password
      fEmail: String;          // users primary (pct) email address
      fAccountStatus:   String;// Users account status (Enabled,Disabled,Inactive)
      fDeptID:   Integer;      // Users department
      fGroupID:  Integer;      // Users group
      fSecLvl:    Integer;     // security level
//      fLastPwdChgDt: TDateTime;// last password change date
      fAutoLogoff: Boolean;    // auto logoff?
      fAutoLogoffTime: Integer;// time before automatic logoff
      fUserOnline: Boolean;    // is user OnLine?
      fWorkStationID: String;   // users WorkstationID (Computer Name: unique, Homw Workstation)
      fActiveWorkStationID: String; // users active workstation id (currently logged into workstation)
      AppLog: TLogFile;
      fSQLServer: String;
      fWindowsUserID: String;
      fIsAccountManager, fIsProductSales: boolean;
      fIsProductionSales: boolean;
      procedure SetUserID(UserID: String);
      procedure SetUserName(UserName: String);
      procedure SetEmail(Email: String);
      procedure SetPassword(Password: String);
      procedure SetUserAccountStatus(Status: String);
      procedure SetDeptID(DeptID: Integer);
      procedure SetGroupID(GroupID: Integer);
      procedure SetSecLvl(SecLvl: Integer);
//      procedure SetLastPwdChgDt(LastPwdChgDt: TDateTime);
      procedure SetAutoLogOff(bAutoLogOff: Boolean);
      procedure SetAutoLogOffTime(iAutoLogOffTime: Integer);
      procedure SetUserOnLine(UserOnLine: Boolean);
      procedure SetWorkStationID(WorkStationID: String);
      procedure SetActiveWorkStationID(ActiveWorkStationID: String);
      procedure SetSQLServer(const Value: String);
      procedure SetWindowsUserID(const Value: String);
      procedure SetIsAccountManager(IsAccountManager: boolean);
      procedure SetIsProductSales(IsProductSales: boolean);
      procedure SetIsProductionSales(IsProductionSales: boolean);
    published
      property UserID: String read fUserID write SetUserID;
      property UserName: String read fUserName write SetUserName;
      property Email: String read fEmail write SetEmail;
      property AccountStatus: String read fAccountStatus write SetUserAccountStatus;
      property Password: String read fPassword write SetPassword;
      property DeptID: Integer read fDeptID write SetDeptID;
      property GroupID: Integer read fGroupID write SetGroupID;
      property SecLvl: Integer read fSecLvl write SetSecLvl;
      property AutoLogOff: Boolean read fAutoLogOff write SetAutoLogOff;
      property AutoLogOffTime: Integer read fAutoLogOffTime write SetAutoLogOffTime;
      property UserOnLine: Boolean read fUserOnLine write SetUserOnLine;
      property WorkStationID: String read fWorkStationID write SetWorkStationID;
      property ActiveWorkStationID: String read fActiveWorkStationID write SetActiveWorkStationID;
      property SQLServer: String read fSQLServer write SetSQLServer;
      property WindowsUserID: String read fWindowsUserID write SetWindowsUserID;
      property IsAccountManager: boolean read fIsAccountManager write SetIsAccountManager;
      property IsProductSales: boolean read fIsProductSales write SetIsProductSales;
      property IsProductionSales: boolean read fIsProductionSales write SetIsProductionSales;

      Constructor Create(AOwner: TComponent); override;
      Destructor Destroy; override;
  end;  // class TpctUserClass

  var pctUser: TpctUserClass;
      //AppLog: TLogFile;   //-moved to private declarations by KC 01/31/07

implementation
uses udmGASBinder;

//*****************************************************************************
// DESCRIPTION: Constructor
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
constructor TpctUserClass.Create(AOwner: TComponent);
var bCreateAppLog: Boolean;
begin
  inherited Create(AOwner);

  bCreateAppLog := False;
  if AppLog = nil then begin
     AppLog := TLogfile.Create(Application);
     bCreateAppLog := True;
  end;
  AppLog.msg := '  ENTER pctUserClass.Create';

  // Add items here

  AppLog.msg := '  Exit pctUserClass.Create';
  
  if bCreateAppLog then
    FreeAndNil(AppLog);
end;



//*****************************************************************************
// DESCRIPTION: Destructor
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
destructor TpctUserClass.Destroy;
var bCreateAppLog: Boolean;
begin
  bCreateAppLog := False;
  if AppLog = nil then begin
     AppLog := TLogfile.Create(Application);
     bCreateAppLog := True;
  end;
  AppLog.msg := '  ENTER pctUserClass.Destroy';
  // add items here

  AppLog.msg := '  EXIT pctUserClass.Destroy';

  if bCreateAppLog then
    FreeAndNil(AppLog);
    
  inherited Destroy;
end;


//*****************************************************************************
// public methods
//*****************************************************************************

//*****************************************************************************
// DESCRIPTION: Add a new User Profile
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TpctUserClass.NewUser;
begin
  AppLog.msg := UserID + ' Add New User.';
  MessageBox(0, 'Under Development', 'pctUserClass: NewUser', MB_ICONINFORMATION or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
end;


//*****************************************************************************
// DESCRIPTION: Delete a user Profile
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TpctUserClass.DeleteUser(sUserID: String);
begin
  AppLog.msg := UserID + ' Delete User.';
  MessageBox(0, 'Under Development', 'pctUserClass: DeleteUser', MB_ICONINFORMATION or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
end;


//*****************************************************************************
// DESCRIPTION: Edit User Profile
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TpctUserClass.EditUser(sUserID: String);
begin
  AppLog.msg := UserID + ' Edit User.';
  MessageBox(0, 'Under Development', 'pctUserClass: EditUser', MB_ICONINFORMATION or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
end;


// property methods

//*****************************************************************************
// DESCRIPTION: Set the UserID
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TpctUserClass.SetUserID(UserID: String);
begin
  AppLog.msg := '  Set UserID to: ' + UserID;
  fUserID := UserID;
end;


//*****************************************************************************
// DESCRIPTION: Set users name
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TpctUserClass.SetUserName(UserName: String);
begin
  AppLog.msg := '  Set UserName to: ' + UserName;
  fUserName := UserName;
end;


//*****************************************************************************
// DESCRIPTION: Set users email address
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TpctUserClass.SetEmail(Email: String);
begin
  AppLog.msg := '  Set User Email to: ' + Email;
  fEmail := Email;
end;


//*****************************************************************************
// DESCRIPTION: Set the users password
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TpctUserClass.SetPassword(Password: String);
begin
  AppLog.msg := '  Setting new password';
  fPassword := Password;
end;


//*****************************************************************************
// DESCRIPTION:  Set the users account status (enabled/disabled)
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TpctUserClass.SetUserAccountStatus(Status: String);
begin
  AppLog.msg := '  Set Users Account status to: ' + Status;
  fAccountStatus := AccountStatus;
end;


//*****************************************************************************
// DESCRIPTION: Set the users department ID
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TpctUserClass.SetDeptID(DeptID: Integer);
begin
  fDeptID := DeptID;
end;


//*****************************************************************************
// DESCRIPTION: Set the users group ID
// PARAMETERS:
// BY: Dennis Dean 6/7/07
// NOTES:
//*****************************************************************************
procedure TpctUserClass.SetGroupID(GroupID: Integer);
begin
  fGroupID := GroupID;
end;



//*****************************************************************************
// DESCRIPTION: set the users security level (to be deprecated... old security property
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TpctUserClass.SetSecLvl(SecLvl: Integer);
begin
  fSecLvl := SecLvl;
end;


procedure TpctUserClass.SetSQLServer(const Value: String);
begin
  fSQLServer := Value;
end;

//*****************************************************************************
// DESCRIPTION:  SetAutoLogOff
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TpctUserClass.SetAutoLogOff(bAutoLogOff: Boolean);
begin
  fAutoLogOff := AutoLogOff;
end;


//*****************************************************************************
// DESCRIPTION:  Set users online status.
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TpctUserClass.SetUserOnLine(UserOnLine: Boolean);
begin
  fUserOnLine := UserOnLine;
end;


//*****************************************************************************
// DESCRIPTION:  Set the autologoff time parameter
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TpctUserClass.SetAutoLogOffTime(iAutoLogOffTime: Integer);
begin
  fAutoLogOffTime := AutoLogOffTime;
end;



//*****************************************************************************
// DESCRIPTION: set the users workstation ID
// PARAMETERS:
// BY: Dennis Dean 6/28/05
// NOTES:
//*****************************************************************************
procedure TpctUserClass.SetWindowsUserID(const Value: String);
begin
  fWindowsUserID := Value;
end;

procedure TpctUserClass.SetWorkStationID(WorkStationID: String);
begin
  fWorkStationID := WorkStationID;
end;


//*****************************************************************************
// DESCRIPTION: set the users active workstation ID
// PARAMETERS:
// BY: Casey Gray 01/26/07
// NOTES:
//*****************************************************************************
procedure TpctUserClass.SetIsAccountManager(IsAccountManager: boolean);
begin
  AppLog.msg := '  Set IsAccountManager to: ' + BoolToStr(IsAccountManager);
  fIsAccountManager := IsAccountManager;
end;

procedure TpctUserClass.SetIsProductionSales(IsProductionSales: boolean);
begin
  AppLog.msg := '  Set IsProductionSales to: ' + BoolToStr(IsProductionSales);
  fIsProductionSales := IsProductionSales;
end;

procedure TpctUserClass.SetIsProductSales(IsProductSales: boolean);
begin
  AppLog.msg := '  Set IsProductSales to: ' + BoolToStr(IsProductSales);
  fIsProductSales := IsProductSales;
end;

procedure TpctUserClass.SetActiveWorkStationID(
  ActiveWorkStationID: String);
begin
  fActiveWorkStationID:= ActiveWorkStationID;
end;

end.
// *********************
// end unit pctUserClass
// *********************

