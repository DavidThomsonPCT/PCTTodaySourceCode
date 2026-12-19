(******************************************************************************
* ufrmAbout: About form for applications
* Display application about box.  This version incorporates system information,
* version info, access to release notes and applications log file. Includes
* hyperlinks to Support Central and gasBinder Admin.
* This form is NOT a pctSecureForm !!!
* 6/28/05: Created by Dennis Dean 2005..2006
* NOTES:
*
******************************************************************************)

unit ufrmAbout;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxContainer, cxEdit, cxTextEdit, cxHyperLinkEdit, StdCtrls,
  cxButtons, cxPC, ExtCtrls, cxControls, cxLabel, cxMemo, JvComponentBase,
  JvComputerInfoEx, cxListBox, Menus, JvMenus, JvSystemPopup, upctGlobalConst,
  cxLookAndFeelPainters, JvComponent, dxSkinsCore, DB, System.UITypes,
  ADODB, cxGraphics, cxLookAndFeels, cxCustomListBox, TypInfo, RTTI,
  System.StrUtils, dxBarBuiltInMenu, dxUIAClasses, cxRichEdit, cxDBRichEdit,
  dxGDIPlusClasses;
type
  TfrmAbout = class(TForm)
    PageControl: TcxPageControl;
    pnlAboutControl: TPanel;
    pgAbout: TcxTabSheet;
    pgReleaseNotes: TcxTabSheet;
    pgSystemInfo: TcxTabSheet;
    btnAboutOK: TcxButton;
    lnkRequestSupport: TcxHyperLinkEdit;
    pgLogFile: TcxTabSheet;
    memReleaseNotes: TcxMemo;
    jvSysInfo: TJvComputerInfoEx;
    memSystemInfo: TcxMemo;
    memLogFile: TcxMemo;
    lbxSystemInfo: TcxListBox;
    pgSettings: TcxTabSheet;
    memSettings: TcxMemo;
    lblgasBinderServer: TcxLabel;
    lnkgasBinderAdmin: TcxHyperLinkEdit;
    tbResetGasbinderForm: TcxTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtAppID: TEdit;
    edtFormID: TEdit;
    edtUserID: TEdit;
    btnReset: TButton;
    spResetGasBinderFormInfo: TADOStoredProc;
    pgForms: TcxTabSheet;
    mFormsList: TMemo;
    memAppDescription: TcxDBRichEdit;
    qryAppNotes: TADODataSet;
    dsAppNotes: TDataSource;
    pnlTop: TPanel;
    Image1: TImage;
    Panel1: TPanel;
    lblAppServer: TLabel;
    lblApplicationName: TcxLabel;
    lblVersion: TcxLabel;
    lblUser: TcxLabel;
    lblPCTUser: TcxLabel;
    lblSite: TcxLabel;
    procedure btnAboutOKClick(Sender: TObject);
    procedure pgReleaseNotesEnter(Sender: TObject);
    procedure pgLogFileEnter(Sender: TObject);
    procedure PageControlChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure lnkRequestSupportClick(Sender: TObject);
    procedure pgSystemInfoEnter(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure pgSettingsEnter(Sender: TObject);
    procedure lbxSystemInfoClick(Sender: TObject);
    procedure lnkgasBinderAdminClick(Sender: TObject);
    procedure btnResetClick(Sender: TObject);
    procedure FormShow(Sender: TObject);

  private
    FUserID: String;
    FAppID: String;
    FFormID: String;
    procedure SetAppID(const Value: String);
    procedure SetFormID(const Value: String);
    procedure SetUserID(const Value: String);
    procedure ListAllFormClasses(Target: TStrings);
    { Private declarations }
  public
    { Public declarations }
    property AppID: String read FAppID write SetAppID;
    property FormID: String read FFormID write SetFormID;
    property USerID: String read FUserID write SetUserID;

  end;

var
  frmAbout: TfrmAbout;

implementation

uses 
	uAppLog, udmGASBinder, ugasBinder, pctUserClass,
    uVersioning, ufrmGasBinderAdminMain;
	
{$R *.dfm}

// form create
procedure TfrmAbout.FormCreate(Sender: TObject);
begin
//  AppLog := TLogFile.Create(Application);
  AppLog.Msg := 'Creating frmAbout';
  // spoof server from gasBinder... all databases are on same server.
  //lblgasBinderServer.Caption := 'Database in use: ' + dmGasBinder.dbGASBinder.ServerName;
  lblgasBinderServer.Caption := 'Database in use: ' + dmGasBinder.sServer;
  lblVersion.Caption := 'Version: ' + ExtractExeVersion;
  lblUser.Caption :='Windows User: '+gasBinder.WindowsUserID;
  lblPCTUser.Caption :='PCT User: '+gasBinder.UserID;
  lblSite.Caption :='Site: '+gasBinder.UserSiteID;
  lblAppServer.Caption := 'App Server: '+gasBinder.sAppServerName;
  if ContainsText(GetEnvironmentVariable('userdomain'),'PCTINTERNAL') then
  else
    lblAppServer.Caption  := StringReplace(lblAppServer.Caption ,'pct-fs1','Perseus.pds.local',[]);

  // if security level is IT then show admin module
  if pctUser.SecLvl = 111 then
    lnkGasBinderAdmin.Visible := True;

  lbxSystemInfo.ItemIndex := 0;
  lbxSystemInfoClick(self);
  PageControl.ActivePage := pgAbout;
end;

procedure TfrmAbout.FormShow(Sender: TObject);
begin
  edtAppID.Text := FAppID;
  edtFormID.Text := FFormID;
  edtUserID.Text := FUserID;
  memAppDescription.Lines.Clear;
  memAppDescription.Lines.Append(gasbinder.AboutText);

  qryAppNotes.Connection := dmGasBinder.dbGASBinder;
  qryAppNotes.Parameters.ParamByName('AppID').Value := lblApplicationName.Caption;
  qryAppNotes.Open;

end;

procedure TfrmAbout.btnAboutOKClick(Sender: TObject);
begin
  Close;
end;

// handle a page change
procedure TfrmAbout.PageControlChange(Sender: TObject);
var
  slForms:TstringList;
begin
  AppLog.Msg := '-->ENTER frmAbout.PageControlChange';
 if PageControl.ActivePage = pgLogFile then
   pgLogFileEnter(Sender)
 else
  if PageControl.ActivePage = pgReleaseNotes then
   pgReleaseNotesEnter(Sender)
 else
  if PageControl.ActivePage = pgSystemInfo then
   pgSystemInfoEnter(Sender)
 else
  if PageControl.ActivePage = pgSettings then
   pgSettingsEnter(Sender)
 else
  if PageControl.ActivePage = pgForms then
  begin
    try
      slForms := TStringList.Create;
      slForms.Sorted := True;
      slForms.Duplicates := dupIgnore;
      ListAllFormClasses(slForms);
      mFormsList.Lines := slForms;
    finally
      slForms.Free;
    end;
  end;


  AppLog.Msg := '-->EXIT frmAbout.PageControlChange';
end;

// applicaton release notes
// loaded from ApplicationName.TXT file (foo.exe .: foo.txt)
// this file is located in the applications folder
procedure TfrmAbout.pgReleaseNotesEnter(Sender: TObject);
var sFilename: String;
begin
  AppLog.Msg := '-->ENTER frmAbout.pgReleaseNotesEnter';
  memReleaseNotes.Lines.Clear;
  sFilename := Application.ExeName;
  sFilename := ChangeFileExt(Application.Exename, '.txt');

  if FileExists(sFilename) then begin
    Applog.Msg := 'loading Release Notes: ' + sFilename;
    memReleaseNotes.Lines.LoadFromFile(sFilename);
  end
  else begin
    memReleaseNotes.Lines.Add('Sorry, Release Notes file not found.');
    memReleaseNotes.Lines.Add('Release notes are not available for this application.');
    AppLog.Msg := sFilename + ' Release Notes file not found.';
  end;
  AppLog.Msg := '-->EXIT frmAbout.pgReleaseNotesExit';
end;

// display the system information
// info is retrieved from component
procedure TfrmAbout.pgSystemInfoEnter(Sender: TObject);
begin
  AppLog.Msg := '-->ENTER frmAbout.pgSystemInfoEnter';
  // Display system information
  AppLog.Msg := '-->EXIT frmAbout.pgSystemInfoExit';
end;

procedure TfrmAbout.SetAppID(const Value: String);
begin
  FAppID := Value;
end;

procedure TfrmAbout.SetFormID(const Value: String);
begin
  FFormID := Value;
end;

procedure TfrmAbout.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

// display the logfile.
// log file is located on users local machine, in their
// mydocuments/my applications/LogFiles folder
procedure TfrmAbout.pgLogFileEnter(Sender: TObject);
var
  sFilename: String;
begin
  AppLog.Msg := '  ENTER frmAbout.pgLogFileEnter';

  sFilename := ExtractFileName(Application.ExeName);
  sFilename := ChangeFileExt(sFilename, '.log');
  sFilename := AppLog.strRootFolder + 'LogFiles\' + sFilename;

  if FileExists(sFilename) = True then begin
    memLogFile.Lines.Clear;
    memLogFile.Lines.LoadFromFile(sFilename);
    AppLog.Msg := 'Loading log file: ' + sFilename;
  end
  else begin
    memLogFile.Lines.Add('Sorry, application logfile not found.');
    memLogFile.Lines.Add('A log file for this application is not available.');
    AppLog.Msg := '    '+sFilename + ' logfile not found.';
    MessageDlg(sfilename, mtInformation, [mbOK], 0);
//    MessageBox(0, sFilename, 'gasBinder Security Notice', MB_ICONEXCLAMATION or MB_OK or MB_SETFOREGROUND or MB_TOPMOST);
  end;

  AppLog.Msg := '  EXIT frmAbout.pgLogFileExit';
end;

// view settings file (ini or registry)
// this file is located on the users local machine
// in the my documents\my applications folder
procedure TfrmAbout.pgSettingsEnter(Sender: TObject);
var sFilename: String;
begin
  // load ini file
  AppLog.Msg := '-->ENTER frmAbout.pgSettingsEnter';
  memSettings.Lines.Clear;

  // INI:in applications folder
  sFilename := ChangeFileExt(Application.ExeName, '.ini');

  if FileExists(sFilename) then begin
    memSettings.Lines.LoadFromFile(sFilename);
    AppLog.Msg := 'Loading Ini file: ' + sFilename;
  end
  else begin
    memSettings.Lines.Add('Application Settings File: ' + sFilename);
    memSettings.Lines.Add('Sorry, application ini file not found.');
    memSettings.Lines.Add('An ini settings file for this application is not available.');
    AppLog.Msg := sFilename + ' inifile not found.'
  end;

  // show application registry settings

  AppLog.Msg := '-->EXIT frmAbout.pgSettingsExit';
end;

// close and free the about form...
procedure TfrmAbout.btnResetClick(Sender: TObject);
begin
  if (MessageDlg('Are You Sure?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    spResetGasBinderFormInfo.Connection := dmGasBinder.dbGASBinder;
    spResetGasBinderFormInfo.Parameters.ParamByName('@APPID').Value := edtAppID.Text;
    spResetGasBinderFormInfo.Parameters.ParamByName('@FORMID').Value := edtFormID.Text;
    spResetGasBinderFormInfo.Parameters.ParamByName('@USERID').Value := edtUserID.Text;
    spResetGasBinderFormInfo.ExecProc;
    MessageDlg('Please exit pctToday and re-open.', mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmAbout.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

// navigate user to the tech request center.
procedure TfrmAbout.lnkRequestSupportClick(Sender: TObject);
begin
  MessageBox(0, 'Coming soon.... PCT Support Central', 'gasBinder Security Notice', MB_ICONINFORMATION or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
end;

procedure TfrmAbout.lbxSystemInfoClick(Sender: TObject);
var
  I, K: Integer;
  J: TStrings;
  DM : TDataModule;
begin
  // display the appropriate system info. from the listbox
  with memSystemInfo.Lines do
  begin
    Clear;

    case lbxSystemInfo.ItemIndex of    //
      {$region '0 Identification'}
      0: begin
           Add('SYSTEM IDENTIFICATION:');
           Add('         Domain: ' + jvSysInfo.Identification.DomainName);
           Add('     IP Address: ' + jvSysInfo.Identification.IPAddress);
           Add('  Computer Name: ' + jvSysInfo.Identification.LocalComputerName);
         end;
      {$endregion}

      {$region '1 System'}
      1: begin
           Add('SYSTEM INFORMATION:');
         end;
      {$endregion}

      {$region '2 OS'}
      2: begin
           Add('OPERATING SYSTEM INFORMATION:');
           Add('Product ID: ' + jvSysInfo.OS.ProductID);
           Add('Product Name: ' + jvSysInfo.OS.ProductName);
           Add('Version CSD String: ' + jvSysInfo.OS.VersionCSDString);
         end;
      {$endregion}

      {$region '3 Power Management'}
      3: begin
           Add('POWER MANAGEMENT INFORMATION:');
         end;
      {$endregion}

      {$region '4 bios'}
      4: begin
           Add('BIOS INFORMATION:');
           Add('    Copyright: ' + jvSysInfo.BIOS.Copyright);
           Add('Extended Info: ' + jvSysInfo.BIOS.ExtendedInfo);
           Add('         Name: ' + jvSysInfo.BIOS.Name);
         end;
      {$endregion}

      {$region '5 CPU'}
      5: begin
           Add('CPU INFORMATION:');
           Add('     Manufacturer: ' + jvSysInfo.CPU.Manufacturer);
           Add('             Name: ' + jvSysInfo.CPU.Name);
         end;
      {$endregion}

      {$region '6 Folders'}
      6: begin
           Add('FOLDER INFORMATION:');
           Add('       App Data: ' + jvSysInfo.Folders.AppData);
           Add('Common Desktop Directory: ' + jvSysInfo.Folders.CommonDesktopDirectory);
           Add('Common Favorites: ' + jvSysInfo.Folders.CommonFavorites);
           Add('    Common Files: ' + jvSysInfo.Folders.CommonFiles);
           Add(' Common Programs: ' + jvSysInfo.Folders.CommonPrograms);
           Add('Common Startmenu: ' + jvSysInfo.Folders.CommonStartmenu);
           Add('  Common Startup: ' + jvSysInfo.Folders.CommonStartup);
           Add('         Cookies: ' + jvSysInfo.Folders.Cookies);
           Add('         Current: ' + jvSysInfo.Folders.Current);
           Add('         Desktop: ' + jvSysInfo.Folders.Desktop);
           Add('Desktop Dirctory: ' + jvSysInfo.Folders.DesktopDirectory);
           Add('     Favorites: ' + jvSysInfo.Folders.Favorites);
           Add('         Fonts: ' + jvSysInfo.Folders.Fonts);
           Add('       History: ' + jvSysInfo.Folders.History);
           Add('Internet Cache: ' + jvSysInfo.Folders.InternetCache);
           Add('       Nethood: ' + jvSysInfo.Folders.Nethood);
           Add('      Personal: ' + jvSysInfo.Folders.Personal);
           Add('     Printhood: ' + jvSysInfo.Folders.Printhood);
           Add('       Profile: ' + jvSysInfo.Folders.Profile);
           Add(' Program Files: ' + jvSysInfo.Folders.ProgramFiles);
           Add('      Programs: ' + jvSysInfo.Folders.Programs);
           Add('        Recent: ' + jvSysInfo.Folders.Recent);
           Add('        SendTo: ' + jvSysInfo.Folders.SendTo);
           Add('    Start Menu: ' + jvSysInfo.Folders.StartMenu);
           Add('       Startup: ' + jvSysInfo.Folders.Startup);
           Add('        System: ' + jvSysInfo.Folders.System);
           Add('          Temp: ' + jvSysInfo.Folders.Temp);
           Add('     Templates: ' + jvSysInfo.Folders.Templates);
           Add('       Windows: ' + jvSysInfo.Folders.Windows);
         end;
      {$endregion}

      {$region '7 Misc'}
      7: begin
           Add('MISCELLANEOUS INFORMATION:');
         end;
      {$endregion}

      {$region '8 Screen'}
      8: begin
           Add('VIDEO SCREEN INFORMATION:');
           Add('Bits Per Pixel: ' + IntToStr(jvSysInfo.Screen.BitsPerPixel));
           Add('        Height: ' + IntToStr(jvSysInfo.Screen.Height));
           Add('         Width: ' + IntToStr(jvSysInfo.Screen.Width));
           Add('         Hertz: ' + IntToStr(jvSysInfo.Screen.Hz));
         end;
      {$endregion}

      {$region '9 Connection String'}
      9:
        begin
          Add('CONNECTION STRINGS:');

          for I := 0 to Application.ComponentCount - 1 do
          begin
            if Application.Components[I] is TDataModule then
            begin
              DM := TDataModule(Application.Components[I]);
              for K := 0 to DM.ComponentCount - 1 do
              begin
                if DM.Components[K] is TADOConnection then
                begin
                  Add('Connection '+DM.Name+': ' + TADOConnection(DM.Components[K]).ConnectionString);
                end;
              end;
            end;
          end;
        end;
      {$endregion}
    end;    // case
  end;  // with
end;

procedure TfrmAbout.ListAllFormClasses(Target: TStrings);
var
  aClass: TClass;
  context: TRttiContext;
  types: TArray<TRttiType>;
  aType: TRttiType;
begin
  context := TRttiContext.Create;
  types := context.GetTypes;
  Target.Clear;
  for aType in types do
  begin
    if aType.TypeKind = tkClass then
    begin
      aClass := aType.AsInstance.MetaclassType;
      if (aClass <> TForm) and aClass.InheritsFrom(TForm) then
      begin
        if (ContainsStr(aClass.ClassName,'Tcx')) or
            (ContainsStr(aClass.ClassName,'Tdx')) or
             (ContainsStr(aClass.ClassName,'ConditionalFormatting')) then
        else
          Target.Add(aClass.ClassName);
      end;
    end;
  end;
end;

procedure TfrmAbout.lnkgasBinderAdminClick(Sender: TObject);
var
  frmgasBinderAdminMain : TfrmgasBinderAdminMain;
begin
  try
    frmgasBinderAdminMain := TfrmgasBinderAdminMain.Create(Self);
    frmgasBinderAdminMain.ShowModal;
  finally
    frmGasBinderAdminMain.Release;
  end;
end;

end.
