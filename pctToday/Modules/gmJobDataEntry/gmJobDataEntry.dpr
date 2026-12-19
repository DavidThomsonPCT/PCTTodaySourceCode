program gmJobDataEntry;

uses
  Forms,
  Dialogs,
  SysUtils,
  System.UITypes,
  pctUserClass in '..\..\..\gasBinder\Framework\pctUserClass.pas',
  udmGASBinder in '..\..\..\gasBinder\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ufrmLogin in '..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  ugasBinder in '..\..\..\gasBinder\Framework\ugasBinder.pas',
  ufrmgasBinderAdminMain in '..\..\..\gasBinder\Admin_Plugin\ufrmgasBinderAdminMain.pas',
  ufrmManageForms in '..\..\..\gasBinder\Admin_Plugin\ufrmManageForms.pas' {frmManageFormSecurity},
  uHandleQuotes in '..\..\..\common\uHandleQuotes.pas',
  uGridOperations in '..\..\..\common\uGridOperations.pas',
  uVersioning in '..\..\..\common\uVersioning.pas',
  uAppLog in '..\..\..\common\uAppLog.pas',
  ufrmAbout in '..\..\..\common\ufrmAbout.pas' {frmAbout},
  ufrmAppException in '..\..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmSplashScreen in '..\..\..\common\ufrmSplashScreen.pas' {frmSplashScreen},
  uCheckPrevious in '..\..\..\common\uCheckPrevious.pas',
  uGridComparisons in '..\..\..\common\uGridComparisons.pas',
  udmJobDataEntry in 'udmJobDataEntry.pas' {dmJobDataEntry: TDataModule},
  ufrmJobDataEntry in 'ufrmJobDataEntry.pas' {frmJobDataEntry},
  ufrmFollowupChangeLog in 'ufrmFollowupChangeLog.pas' {frmFollowUpChangeLog},
  ufrmJobCosting in 'ufrmJobCosting.pas' {frmJobCosting},
  ufrmServices in 'ufrmServices.pas' {frmServices},
  ufrmLinkJobLead in 'ufrmLinkJobLead.pas' {frmLinkJobLead},
  ufrmErrorsList in 'ufrmErrorsList.pas' {frmErrorsList},
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  ufrmMasterChangeLog in 'ufrmMasterChangeLog.pas' {frmMasterChangeLog},
  ufrmEngineeringTasks in 'ufrmEngineeringTasks.pas' {frmEngineeringTasks},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmDateRange in '..\..\..\common\ufrmDateRange.pas' {frmDateRange},
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  uAssocExec in '..\..\..\common\uAssocExec.pas',
  ugbSendEmail_GF in '..\..\..\common\ugbSendEmail_GF.pas',
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  udmJobContacts in '..\gmContacts\udmJobContacts.pas' {dmJobContacts: TDataModule},
  ufrmContactCRUD in '..\gmContacts\ufrmContactCRUD.pas' {frmContactCRUD},
  ufrmJobContactList in '..\gmContacts\ufrmJobContactList.pas' {frmJobContactList},
  ufrmCabExpectedDelvDate in 'ufrmCabExpectedDelvDate.pas' {frmCabExpectedDelvDate},
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmSelectProductLineBids in 'ufrmSelectProductLineBids.pas' {frmSelectProductLineBids};

// end uses

var
  bRunApp: Boolean;
  sFileName,
  sFilePath: String;
{$R *.res}

begin
 if not RestoreIfRunning(Application.Handle,1) then
 begin //if app is running, bring to front, else start app.
    Application.Initialize;
    Application.MainFormOnTaskbar := True;
    frmSplashScreen := TfrmSplashScreen.Create(Application) ;
    with frmSplashScreen.ProgressBar do begin
      Visible:= True;
      max:= 7;
      Step:= 1;
    end;    // with

    frmSplashScreen.Show;
    frmSplashScreen.Update;
    bRunApp := False;

    sFilename := ChangeFileExt(Application.ExeName, '.log');
    sFilename := ExtractFileName(sFileName);
    sFilePath := ExtractFilePath(Application.ExeName) + 'LogFiles\';
    if FileExists(sFilePath + sFileName) then
      DeleteFile(sFilePath + sFileName);

    AppLog:= TLogFile.Create(Application);

    Application.Title := 'gmJobDataEntry';
    Application.Hint := 'Enter and Edit Jobs.';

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

    frmAppExceptionHandler:= TfrmAppExceptionHandler.Create(Application);

    // is a pcttoday module?
    if UpperCase(dmgasBinder.GetAppParamValue('Key')) = 'PCTTODAY' then begin
      // user specified on commandline?
      if dmgasBinder.GetAppParamValue('USER') <> '' then begin
        gasBinder.UserID := dmgasBinder.GetAppParamValue('USER');
        frmSplashScreen.WriteStatusLine('Loading frmLogin...');
        frmSplashScreen.ProgressBar.StepIt;
        frmSplashScreen.Update;
        AppLog.Msg := 'Loading frmLogin..';
        if gasBinder.Login(lmSilent) then
          bRunApp := True;
      end
      // no... get user to login
      else begin
        AppLog.Msg := 'Loading frmLogin..';
        if gasBinder.Login(lmVisual) then
          bRunApp:= True;   //remove visual login mode
      end;
    end
    else begin
        MessageDlg('        This application must be run from pctToday.  '+#13+#10+''+#13+#10+'Please select the appropriate menu item to execute this'+#13+#10+'                program from inside pctToday.', mtWarning, [mbOK], 0);
        AppLog.Msg:= 'Application was not called by PCTToday, shutting down.';
        gasBinder.SecurityShutdown;
    end;

    if bRunApp then begin
      frmSplashScreen.WriteStatusLine('Loading dmJobDataEntry');
      AppLog.Msg := 'Loading job data entry datamodule...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
      Application.CreateForm(TdmJobContacts, dmJobContacts);
  Application.CreateForm(TdmJobDataEntry, dmJobDataEntry);
  Application.CreateForm(TfrmJobDataEntry, frmJobDataEntry);
  frmSplashScreen.WriteStatusLine('Loading frmJobDataEntry...');
      AppLog.Msg := 'Loading frmJobDataEntry...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
      frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else begin
      // free resources
      AppLog.Msg:= 'Leads shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.
