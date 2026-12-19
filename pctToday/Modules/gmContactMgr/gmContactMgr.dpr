program gmContactMgr;

uses
  Forms,
  SysUtils,
  Dialogs,
  System.UITypes,
  uVersioning in '..\..\..\common\uVersioning.pas',
  uImportFilters in '..\..\..\common\uImportFilters.pas',
  uAppLog in '..\..\..\common\uAppLog.pas',
  uCheckPrevious in '..\..\..\common\uCheckPrevious.pas',
  ufrmAbout in '..\..\..\common\ufrmAbout.pas',
  ufrmAppException in '..\..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmSplashScreen in '..\..\..\common\ufrmSplashScreen.pas' {frmSplashScreen},
  uAppMesg in '..\..\..\gasBinder\FrameWork\uAppMesg.pas' {uappmesg},
  udmGASBinder in '..\..\..\gasBinder\FrameWork\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ugasBinder in '..\..\..\gasBinder\FrameWork\ugasBinder.pas',
//  ufrmManageForms in '..\..\..\gasBinder\Admin_Plugin\ufrmManageForms.pas' {frmManageFormSecurity},
  ufrmGasBinderAdminMain in '..\..\..\gasBinder\Admin_Plugin\ufrmGasBinderAdminMain.pas' {frmGasBinderAdminMain},
  udmContactMgr in 'udmContactMgr.pas' {dmContactMgr: TDataModule},
  ufrmMain in 'ufrmMain.pas' {frmMain},
  ufrmResults in 'ufrmResults.pas' {frmResults},
  ufrmIncomplete in 'ufrmIncomplete.pas' {frmIncomplete},
  ufrmOrphanContacts in 'ufrmOrphanContacts.pas' {frmOrphanContacts},
  ufrmMissingContacts in 'ufrmMissingContacts.pas' {frmMissingContacts},
  ufrmVerifyContacts in 'ufrmVerifyContacts.pas' {frmVerifyContacts},
  ufrmDuplicateContacts in 'ufrmDuplicateContacts.pas' {frmDuplicateContacts},
  uPCTSecureForm in '..\..\..\gasBinder\FrameWork\uPCTSecureForm.pas' {PCTSecureForm},
  ufrmVerifyForm in 'ufrmVerifyForm.pas' {frmVerifyForm},
  ufrmContactDEF in 'ufrmContactDEF.pas' {frmContactDEF},
  pctUserClass in '..\..\..\gasBinder\Framework\pctUserClass.pas',
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  ufrmLogin in '..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  udmContacts in '..\..\..\common\udmContacts.pas' {dmcontacts: TDataModule},
  ufrmJobContactsForm in '..\..\..\common\ufrmJobContactsForm.pas' {frmJobContactsForm},
  ufrmJobContactDEF in '..\..\..\common\ufrmJobContactDEF.pas' {frmJobContactDEF},
  ufrmAvailableContacts in '..\..\..\common\ufrmAvailableContacts.pas' {frmAvailableContacts},
  ufrmLinkedJobs in 'ufrmLinkedJobs.pas' {frmLinkedJobs},
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  uGridOperations in '..\..\..\common\PCT Default Buttons13\uGridOperations.pas';

{$R *.res}

var bRunApp: Boolean;
    sFile: String;
    SR: TSearchRec;

begin
  if not RestoreIfRunning(Application.Handle, 1) then begin
    // application settings
    with Application do begin 
      Initialize;
      MainFormOnTaskbar := True;
      Title := 'PCT Contact Management Tool';
      Hint  := 'Tool for maintaining valid and consistent contact information.';
    end;
    
    frmSplashScreen         := TfrmSplashScreen.Create(Application);
    frmSplashScreen.Caption := 'gmContactMgr - Loading...';
    with frmSplashScreen.ProgressBar do begin
      Visible:= True;
      max:= 6;
      Step:= 1;
    end;    // with

    // reset logfile if size > 5000 k  
    sfile := ExtractFilePath(Application.ExeName);
    sFile := sfile + 'LogFiles\' + ExtractFileName(Application.ExeName);
    sfile := ChangeFileExt(sfile, '.log');
    if (FindFirst(sFile, faAnyFile, SR) = 0) then 
      if SR.Size > 5000 then   // 5000 K
        DeleteFile(sfile);    
    FindClose(SR);

    frmSplashScreen.Show;
    frmSplashScreen.Update;
    bRunApp := False;
    AppLog  := TLogFile.Create(Application);
	
    Application.Title := 'Contact Manager';
    Application.Hint := 'View Contact Manager';	
	
    Application.OnException := frmAppExceptionHandler.AppException;
    
    frmSplashScreen.WriteStatusLine('Loading gasBinder datamodule...');
    frmSplashScreen.ProgressBar.StepIt;
    frmSplashScreen.Update;
    AppLog.Msg := 'Loading gasBinder datamodule...';
    dmGasBinder := TdmGASBinder.Create(Application);

    frmSplashScreen.WriteStatusLine('Loading gasBinder...');
    frmSplashScreen.ProgressBar.StepIt;
    frmSplashScreen.Update;
    AppLog.Msg := 'Loading gasBinder...';
    gasBinder := TgasBinder.Create(Application);

    frmAppExceptionHandler  := TfrmAppExceptionHandler.Create(Application);    

    if UpperCase(dmgasBinder.GetAppParamValue('Key')) = 'PCTTODAY' then begin
      gasBinder.UserID := dmgasBinder.GetAppParamValue('USER');
      frmSplashScreen.WriteStatusLine('Loading frmLogin...');
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
      AppLog.Msg := 'Loading frmLogin...';
      if gasBinder.Login(lmSilent) then
        bRunApp := True;
    end
    else begin
      MessageDlg('        This application must be run from pctToday.  '+#13+#10+''+#13+#10+'Please select the appropriate menu item to execute this'+#13+#10+'                program from inside pctToday.', mtWarning, [mbOK], 0);
      AppLog.Msg:= 'Application was not called by PCTToday, shutting down.';
      gasBinder.SecurityShutdown;
    end;

    if bRunApp then begin
      frmSplashScreen.WriteStatusLine('Loading Contact Mgr datamodule...');
      frmSplashScreen.ProgressBar.StepIt;
      AppLog.Msg := 'Loading Contact Mgr datamodule';
      frmSplashScreen.Update;
      Application.CreateForm(TdmContactMgr, dmContactMgr);
  Application.CreateForm(Tdmcontacts, dmcontacts);
  Application.CreateForm(TfrmMain, frmMain);
  frmSplashScreen.WriteStatusLine('Loading main form...');
      AppLog.Msg := 'Loading frmMain...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
      Application.CreateForm(TfrmMain, frmMain);
      frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end 
    else begin
      // free resources
      AppLog.Msg:= 'Shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end;
end.
