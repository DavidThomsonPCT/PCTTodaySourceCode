program gmCustomerSalesReworkReport;


uses
  Forms,
  Dialogs,
  SysUtils,
  System.UITypes,
  uPCTSecureForm in '..\..\..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  pctUserClass in '..\..\..\..\..\gasBinder\Framework\pctUserClass.pas',
  udmGASBinder in '..\..\..\..\..\gasBinder\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ufrmLogin in '..\..\..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  ugasBinder in '..\..\..\..\..\gasBinder\Framework\ugasBinder.pas',
  ufrmgasBinderAdminMain in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmgasBinderAdminMain.pas',
  ufrmManageForms in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmManageForms.pas' {frmManageFormSecurity},
  uHandleQuotes in '..\..\..\..\..\common\uHandleQuotes.pas',
  uSaveGrid in '..\..\..\..\..\common\uSaveGrid.pas',
  uVersioning in '..\..\..\..\..\common\uVersioning.pas',
  ufrmAbout in '..\..\..\..\..\common\ufrmAbout.pas' {frmAbout},
  ufrmAppException in '..\..\..\..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmSplashScreen in '..\..\..\..\..\common\ufrmSplashScreen.pas' {frmSplashScreen},
  uCheckPrevious in '..\..\..\..\..\common\uCheckPrevious.pas',
  uGridComparisons in '..\..\..\..\..\common\uGridComparisons.pas',
  uGridOperations in '..\..\..\..\..\common\uGridOperations.pas',
  uAppLog in '..\..\..\..\..\common\uAppLog.pas',
  uAppMesg in '..\..\..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmDateRange in '..\..\..\..\..\common\ufrmDateRange.pas' {frmDateRange},
  ufrmProgress in '..\..\..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\..\..\common\uPctGlobalConst.pas',
  uAssocExec in '..\..\..\..\..\common\uAssocExec.pas',
  ufrmFindAD in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmAllowMe in '..\..\..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  udmCustomerSalesReworkReport in 'udmCustomerSalesReworkReport.pas' {dmCustomerSalesReworkReport: TDataModule},
  ufrmCustomerSalesReworkReport in 'ufrmCustomerSalesReworkReport.pas' {frmCustomerSalesReworkReport};

//  //  ufrmJobErrorsList in '..\..\..\..\..\common\ufrmJobErrorsList.pas' {frmJobErrorsList},
//  dmDocViewer in '..\..\..\gmDocViewer\dmDocViewer.pas' {DataModule1: TDataModule},
//  ufrmDocViewer in '..\..\..\gmDocViewer\ufrmDocViewer.pas' {frmDocViewer},
//  ufrmErrorDataEntry1 in '..\..\..\..\..\common\ufrmErrorDataEntry1.pas' {frmErrorDataEntry1},
//  ufrmStories in '..\..\..\gmErrorReporting\ufrmStories.pas' {frmStories},
//  ufrmCommonCauseDataEntry in '..\..\..\gmErrorReporting\ufrmCommonCauseDataEntry.pas' {frmCommonCauseDataEntry},
//  ufrmSuggestedSolutions in '..\..\..\gmErrorReporting\ufrmSuggestedSolutions.pas' {frmSuggestedSolutions},
//  udmErrors in '..\..\..\..\..\common\udmErrors.pas' {dmErrors: TDataModule},
//  ufrmErrorPolicies in '..\..\..\gmErrorReporting\ufrmErrorPolicies.pas' {frmErrorPolicies},
//  ufrmCommonCauses in '..\..\..\gmErrorReporting\ufrmCommonCauses.pas' {frmCommonCauses},
////  ufrmCosting in '..\..\..\..\..\common\ufrmCosting.pas' {frmCosting},
//  ufrmUploadDocs in '..\..\..\gmDocUpload\ufrmUploadDocs.pas' {frmUploadJobDocs},
//  ufrmDocumentViewer in '..\..\..\gmDocumentViewer\ufrmDocumentViewer.pas' {frmDocumentViewer};

{$R *.res}

var
  bRunApp: Boolean;
  sFileName,
  sFilePath: String;


begin
 if not RestoreIfRunning(Application.Handle,1) then begin //if app is running, bring to front, else start app.
    Application.Initialize;
    Application.MainFormOnTaskbar := True;
    frmSplashScreen := TfrmSplashScreen.Create(Application) ;
    with frmSplashScreen.ProgressBar do begin
      Visible:= True;
      max:= 7;
      Step:= 1;
    end;    // with

//    frmSplashScreen.Show;
    frmSplashScreen.Update;
    bRunApp := False;

    sFilename := ChangeFileExt(Application.ExeName, '.log');
    sFilename := ExtractFileName(sFileName);
    sFilePath := ExtractFilePath(Application.ExeName) + 'LogFiles\';
    if FileExists(sFilePath + sFileName) then
      DeleteFile(sFilePath + sFileName);

    AppLog:= TLogFile.Create(Application);

    Application.Title := 'gmCustomerSalesReworkReport';
    Application.Hint := 'View Appliance Shipped Report';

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

      frmSplashScreen.WriteStatusLine('Loading frmCustomerSalesReworkReport...');
      AppLog.Msg := 'Loading frmCustomerSalesReworkReport...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
      Application.CreateForm(TdmCustomerSalesReworkReport, dmCustomerSalesReworkReport);
      Application.CreateForm(TfrmCustomerSalesReworkReport, frmCustomerSalesReworkReport);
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
