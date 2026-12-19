program gmTLProducts;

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
  ufrmTLProducts in 'ufrmTLProducts.pas' {frmTLProducts},
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmDateRangeDlg in '..\..\..\common\ufrmDateRangeDlg.pas' {frmDateRangeDlg},
  udmTLProducts in 'udmTLProducts.pas' {dmTLProducts: TDataModule},
  ufrmTLSKUDEF in 'ufrmTLSKUDEF.pas' {frmTLSKUDEF},
  ufrmTLMaterialTypes in 'ufrmTLMaterialTypes.pas' {frmTLMaterialTypes},
  ufrmTLFinishes in 'ufrmTLFinishes.pas' {frmTLFinishes},
  ufrmTLWallOnly in 'ufrmTLWallOnly.pas' {frmTLWallOnly},
  ufrmTLMaterialLaborCosts in 'ufrmTLMaterialLaborCosts.pas' {frmTLMaterialLaborCosts},
  ufrmTLOptions in 'ufrmTLOptions.pas' {frmTLOptions},
  ufrmSelectVendor in 'ufrmSelectVendor.pas' {frmSelectVendor},
  ufrmTLProductDEF in 'ufrmTLProductDEF.pas' {frmTLProductDEF},
  ufrmTLCreateSKUs in 'ufrmTLCreateSKUs.pas' {frmTLCreateSKUs},
  ufrmTLMFGProcess in 'ufrmTLMFGProcess.pas' {frmTLMFGProcess},
  ufrmTLPricingGroup in 'ufrmTLPricingGroup.pas' {frmTLPricingGroup},
  ufrmSelectProduct in 'ufrmSelectProduct.pas' {frmSelectProduct},
  ufrmTLProductChoices in 'ufrmTLProductChoices.pas' {frmTLProductChoices},
  udmVendor in '..\gmVendor\udmVendor.pas' {dmVendor: TDataModule},
  ufrmBusinessSearch in '..\gmVendor\ufrmBusinessSearch.pas' {frmBusinessSearch},
  ufrmPOSummary in '..\gmVendor\ufrmPOSummary.pas' {frmPOSummary},
  ufrmVendorAddressDEF in '..\gmVendor\ufrmVendorAddressDEF.pas' {frmVendorAddressDEF},
  ufrmVendorContactDEF in '..\gmVendor\ufrmVendorContactDEF.pas' {frmVendorContactDEF},
  ufrmVendorContactList in '..\gmVendor\ufrmVendorContactList.pas' {frmVendorContactList},
  ufrmVendorDEF in '..\gmVendor\ufrmVendorDEF.pas' {frmVendorDEF},
  ufrmVendorList in '..\gmVendor\ufrmVendorList.pas' {frmVendorList},
  ufrmVendorOpenClosed in '..\gmVendor\ufrmVendorOpenClosed.pas' {frmVendorOpenClosed},
  ufrmVendorSpending in '..\gmVendor\ufrmVendorSpending.pas' {frmVendorSpending},
  ufrmTLSKUDiscontinued in 'ufrmTLSKUDiscontinued.pas' {frmTLSKUDiscontinued},
  ufrmTLProductDiscontinue in 'ufrmTLProductDiscontinue.pas' {frmTLProductDiscontinue},
  ufrmTLShowroomLocations in 'ufrmTLShowroomLocations.pas' {frmTLShowroomLocations},
  ufrmTLBidMarkups in 'ufrmTLBidMarkups.pas' {frmTLBidMarkups},
  ufrmTLProductView in 'ufrmTLProductView.pas' {frmTLProductView},
  ufrmTLListView in 'ufrmTLListView.pas' {frmTLListView},
  ufrmTLShapes in 'ufrmTLShapes.pas' {frmTLShapes},
  ufrmTLColors in 'ufrmTLColors.pas' {frmTLColors},
  ufrmTLColorTypes in 'ufrmTLColorTypes.pas' {frmTLColorTypes};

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

    Application.Title := 'TLProducts';
    Application.Hint := 'View TLProducts';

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
      frmSplashScreen.WriteStatusLine('Loading frmTLProducts...');
      AppLog.Msg := 'Loading frmTLProducts...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      Application.CreateForm(TdmTLProducts, dmTLProducts);
  Application.CreateForm(TfrmTLProducts, frmTLProducts);
  Application.CreateForm(TdmVendor, dmVendor);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'frmTLProducts shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.


