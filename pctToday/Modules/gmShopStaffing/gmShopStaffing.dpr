program gmShopStaffing;

uses
  Forms,
  Dialogs,
  SysUtils,
  Midas,
  System.UITypes,
  pctUserClass in '..\..\..\gasBinder\Framework\pctUserClass.pas',
  udmGASBinder in '..\..\..\gasBinder\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ufrmLogin in '..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  ugasBinder in '..\..\..\gasBinder\Framework\ugasBinder.pas',
  ufrmgasBinderAdminMain in '..\..\..\gasBinder\Admin_Plugin\ufrmgasBinderAdminMain.pas',
//  ufrmManageForms in '..\..\..\gasBinder\Admin_Plugin\ufrmManageForms.pas' {frmManageFormSecurity},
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
  udmShopStaffing in 'udmShopStaffing.pas' {dmShopStaffing: TDataModule},
  ufrmShopStaffing in 'ufrmShopStaffing.pas' {frmShopStaffing},
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  udmEmployeePTO in '..\gmEmployeePTO\udmEmployeePTO.pas' {dmEmployeePTO: TDataModule},
  ufrmEmployeePTO in '..\gmEmployeePTO\ufrmEmployeePTO.pas' {frmEmployeePTO},
  ufrmPCTCalendar in '..\gmEmployeePTO\ufrmPCTCalendar.pas' {frmPCTCalendar},
  udmADOMPCS in '..\..\..\common\udmADOMPCS.pas' {dmADOMPCS: TDataModule},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmEmployeePTODay in '..\gmEmployeePTO\ufrmEmployeePTODay.pas' {frmEmployeePTODay},
  ufrmEmployeeMultiPTO in '..\gmEmployeePTO\ufrmEmployeeMultiPTO.pas' {frmEmployeeMultiPTO},
  ufrmEmployeePTOYear in '..\gmEmployeePTO\ufrmEmployeePTOYear.pas' {frmEmployeePTOYear},
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmEmployeeSkillMatrix in 'ufrmEmployeeSkillMatrix.pas' {frmEmployeeSkillMatrix},
  ufrmAddEmployee in 'ufrmAddEmployee.pas' {frmAddEmployee},
  ufrmPartial in 'ufrmPartial.pas' {frmPartial},
  udmEmployeePTOReport in '..\gmReports\Reports\gmEmployeePTOReport\udmEmployeePTOReport.pas' {dmEmployeePTOReport: TDataModule},
  ufrmEmployeePTOReport in '..\gmReports\Reports\gmEmployeePTOReport\ufrmEmployeePTOReport.pas' {frmEmployeePTOReport},
  ufrmDateRange in '..\..\..\common\ufrmDateRange.pas' {frmDateRange};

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

    Application.Title := 'Shop Staffing';
    Application.Hint := 'View Shop Staffing';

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
      frmSplashScreen.WriteStatusLine('Loading frmShopStaffing...');
      AppLog.Msg := 'Loading frmShopStaffing...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      Application.CreateForm(TdmShopStaffing, dmShopStaffing);
  Application.CreateForm(TdmEmployeePTO, dmEmployeePTO);
  Application.CreateForm(TfrmShopStaffing, frmShopStaffing);
  Application.CreateForm(TdmEmployeePTOReport, dmEmployeePTOReport);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'frmShopStaffing shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.

