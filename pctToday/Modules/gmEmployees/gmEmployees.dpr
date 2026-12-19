program gmEmployees;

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
  ufrmEmployees in 'ufrmEmployees.pas' {frmEmployees},
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmEmployee in 'ufrmEmployee.pas' {frmEmployee},
  ufrmStaticTables in 'ufrmStaticTables.pas' {frmStaticTables},
  udmEmployees in 'udmEmployees.pas' {dmEmployees: TDataModule},
  ufrmAssetList in 'ufrmAssetList.pas' {frmAssetList},
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmLargeImageHR in 'ufrmLargeImageHR.pas' {frmLargeImageHR},
  ufrmPoints in 'ufrmPoints.pas' {frmPoints},
  ufrmPointsDEF in 'ufrmPointsDEF.pas' {frmPointsDEF},
  ufrmEmployeePoints in 'ufrmEmployeePoints.pas' {frmEmployeePoints},
  ufrmEmployeePointsDEF in 'ufrmEmployeePointsDEF.pas' {frmEmployeePointsDEF},
  ufrmEvaluation in 'ufrmEvaluation.pas' {frmEvaluation},
  ufrmChangelogEmployeeJobTitle in 'ufrmChangelogEmployeeJobTitle.pas' {frmChangelogEmployeeJobTitle},
  ufrmMemo in 'ufrmMemo.pas' {frmMemo},
  ufrmEmployeeVerbals in 'ufrmEmployeeVerbals.pas' {frmEmployeeVerbals},
  ufrmEmployeeNoticesDEF in 'ufrmEmployeeNoticesDEF.pas' {frmEmployeeNoticesDEF},
  ufrmEmployeeWaivedDEF in 'ufrmEmployeeWaivedDEF.pas' {frmEmployeeWaivedDEF},
  ufrmPhoneListDEF in 'ufrmPhoneListDEF.pas' {frmPhoneListDEF},
  ufrmPhoneListAuxDEF in 'ufrmPhoneListAuxDEF.pas' {frmPhoneListAuxDEF},
  ufrmHREmployeeSearch in 'ufrmHREmployeeSearch.pas' {frmHREmployeeSearch},
  ufrmChangelogEmployeeDepartment in 'ufrmChangelogEmployeeDepartment.pas' {frmChangelogEmployeeDepartment},
  ufrmEmployeePremiumPayDEF in 'ufrmEmployeePremiumPayDEF.pas' {frmEmployeePremiumPayDEF},
  ufrmEmployeePremiumPay in 'ufrmEmployeePremiumPay.pas' {frmEmployeePremiumPay},
  ufrmChangelogEmployeeAutoInsurance in 'ufrmChangelogEmployeeAutoInsurance.pas' {frmChangelogEmployeeAutoInsurance},
  ufrmChangelogEmployeeHire in 'ufrmChangelogEmployeeHire.pas' {frmChangelogEmployeeHire},
  ufrmChangelogEmployeeOnLeave in 'ufrmChangelogEmployeeOnLeave.pas' {frmChangelogEmployeeOnLeave},
  udmSeatingChart in '..\gmSeatingChart\udmSeatingChart.pas' {dmSeatingChart: TDataModule},
  ufrmDISCSimpleDEF in '..\gmSeatingChart\ufrmDISCSimpleDEF.pas' {frmDISCSimpleDEF},
  ufrmDosDontsViewer in '..\gmSeatingChart\ufrmDosDontsViewer.pas' {frmDosDontsViewer},
  ufrmEditOccupier in '..\gmSeatingChart\ufrmEditOccupier.pas' {frmEditOccupier},
  ufrmEmployeeSearch in '..\gmSeatingChart\ufrmEmployeeSearch.pas' {frmEmployeeSearch},
  ufrmMoveHotSpot in '..\gmSeatingChart\ufrmMoveHotSpot.pas' {frmMoveHotSpot},
  ufrmSeatingChart in '..\gmSeatingChart\ufrmSeatingChart.pas' {frmSeatingChart},
  uHSMaintenance in '..\gmSeatingChart\uHSMaintenance.pas' {frmMaintenance},
  ufrmLargeImageSC in '..\gmSeatingChart\ufrmLargeImageSC.pas' {frmLargeImageSC},
  ufrmEmployeeCallIns in 'ufrmEmployeeCallIns.pas' {frmEmployeeCallIns};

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

    Application.Title := 'Employees';
    Application.Hint := 'View Employees';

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
      frmSplashScreen.WriteStatusLine('Loading frmEmployees...');
      AppLog.Msg := 'Loading frmEmployees...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      Application.CreateForm(TdmEmployees, dmEmployees);
  Application.CreateForm(TfrmEmployees, frmEmployees);
  Application.CreateForm(TdmSeatingChart, dmSeatingChart);
  Application.CreateForm(TfrmLargeImageSC, frmLargeImageSC);
  Application.CreateForm(TfrmEmployeeCallIns, frmEmployeeCallIns);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'frmEmployees shutting down...';
      FreeAndNil(frmEmployees);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.


