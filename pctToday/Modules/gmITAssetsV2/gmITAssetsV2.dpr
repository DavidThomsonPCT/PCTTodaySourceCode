program gmITAssetsV2;

uses
  Forms,
  Dialogs,
  SysUtils,
  MidasLib,
  System.UITypes,
  pctUserClass in '..\..\..\gasBinder\Framework\pctUserClass.pas',
  udmGASBinder in '..\..\..\gasBinder\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ufrmLogin in '..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  ugasBinder in '..\..\..\gasBinder\Framework\ugasBinder.pas',
  ufrmgasBinderAdminMain in '..\..\..\gasBinder\Admin_Plugin\ufrmgasBinderAdminMain.pas',
  ufrmManageForms in '..\..\..\gasBinder\Admin_Plugin\ufrmManageForms.pas' {frmManageFormSecurity},
  uHandleQuotes in '..\..\..\common\uHandleQuotes.pas',
  uSaveGrid in '..\..\..\common\uSaveGrid.pas',
  uVersioning in '..\..\..\common\uVersioning.pas',
  uAppLog in '..\..\..\common\uAppLog.pas',
  ufrmAbout in '..\..\..\common\ufrmAbout.pas' {frmAbout},
  ufrmAppException in '..\..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmSplashScreen in '..\..\..\common\ufrmSplashScreen.pas' {frmSplashScreen},
  uCheckPrevious in '..\..\..\common\uCheckPrevious.pas',
  uGridComparisons in '..\..\..\common\uGridComparisons.pas',
  uGridOperations in '..\..\..\common\uGridOperations.pas',
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  udmAssets in 'udmAssets.pas' {dmAssets: TDataModule},
  ufrmAssignAssetsToUser in 'ufrmAssignAssetsToUser.pas' {frmAssignAssetToUser},
  ufrmCamera in 'ufrmCamera.pas' {frmCamera},
  ufrmComputer in 'ufrmComputer.pas' {frmComputer},
  ufrmITAssetsV2 in 'ufrmITAssetsV2.pas' {frmITAssets},
  ufrmMonitor in 'ufrmMonitor.pas' {frmMonitor},
  ufrmPhoneTablet in 'ufrmPhoneTablet.pas' {frmPhoneTablet},
  ufrmPrinter in 'ufrmPrinter.pas' {frmPrinter},
  ufrmProjector in 'ufrmProjector.pas' {frmProjector},
  ufrmStaticTables in 'ufrmStaticTables.pas' {frmStaticTables},
  ufrmAudit in 'ufrmAudit.pas' {frmAudit},
  ufrmSoftwareList in 'ufrmSoftwareList.pas' {frmSoftwareList},
  ufrmNetwork in 'ufrmNetwork.pas' {frmNetwork},
  ufrmWarranty in 'ufrmWarranty.pas' {frmWarranty},
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmConsumable in 'ufrmConsumable.pas' {frmConsumable},
  ufrmComputerImage in 'ufrmComputerImage.pas' {frmComputerImage},
  ufrmLicense in 'ufrmLicense.pas' {frmLicense},
  ufrmIPAddressList in 'ufrmIPAddressList.pas' {frmIPAddressList},
  ufrmIPAddress in 'ufrmIPAddress.pas' {frmIPAddress},
  ufrmChanges in 'ufrmChanges.pas' {frmChanges},
  ufrmAlerts in 'ufrmAlerts.pas' {frmAlerts},
  ufrmMobileCarriers in 'ufrmMobileCarriers.pas' {frmMobileCarriers},
  ufrmMultiReceiving in 'ufrmMultiReceiving.pas' {frmMultiReceiving},
  ufrmApplicationUsage in 'ufrmApplicationUsage.pas' {frmApplicationUsage},
  ufrmAppAudit in 'ufrmAppAudit.pas' {frmAppAudit};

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
    with frmSplashScreen.ProgressBar do
    begin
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

    Application.Title := 'IT Assets';
    Application.Hint := 'View IT Assets';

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
    if UpperCase(dmgasBinder.GetAppParamValue('Key')) = 'PCTTODAY' then
    begin
      // user specified on commandline?
      if dmgasBinder.GetAppParamValue('USER') <> '' then
      begin
        gasBinder.UserID := dmgasBinder.GetAppParamValue('USER');
        frmSplashScreen.WriteStatusLine('Loading frmLogin...');
        frmSplashScreen.ProgressBar.StepIt;
        frmSplashScreen.Update;
        AppLog.Msg := 'Loading frmLogin..';
        if gasBinder.Login(lmSilent) then bRunApp := True;
      end
      // no... get user to login
      else
      begin
        AppLog.Msg := 'Loading frmLogin..';
        if gasBinder.Login(lmVisual) then bRunApp:= True;   //remove visual login mode
      end;
    end
    else
    begin
      MessageDlg('        This application must be run from pctToday.  '+#13+#10+''+#13+#10+'Please select the appropriate menu item to execute this'+#13+#10+'                program from inside pctToday.', mtWarning, [mbOK], 0);
      AppLog.Msg:= 'Application was not called by PCTToday, shutting down.';
      gasBinder.SecurityShutdown;
    end;

    if bRunApp then
    begin
      frmSplashScreen.WriteStatusLine('Loading frmITAssets...');
      AppLog.Msg := 'Loading frmITAssets...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      Application.CreateForm(TdmAssets, dmAssets);
  Application.CreateForm(TfrmITAssets, frmITAssets);
  Application.CreateForm(TfrmMultiReceiving, frmMultiReceiving);
  Application.CreateForm(TfrmApplicationUsage, frmApplicationUsage);
  Application.CreateForm(TfrmAppAudit, frmAppAudit);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'frmITAssets shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.


