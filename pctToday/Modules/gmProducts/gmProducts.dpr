program gmProducts;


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
  udmProducts in 'udmProducts.pas' {dmProducts: TDataModule},
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmProductLocations in 'ufrmProductLocations.pas' {frmProductLocations},
  ufrmManufacturer in 'ufrmManufacturer.pas' {frmManufacturer},
  ufrmProductList in 'ufrmProductList.pas' {frmProductList},
  ufrmProductType in 'ufrmProductType.pas' {frmProductType},
  ufrmProductTypes in 'ufrmProductTypes.pas' {frmProductTypes},
  ufrmProductLocation in 'ufrmProductLocation.pas' {frmProductLocation},
  ufrmProductPriceGroup in 'ufrmProductPriceGroup.pas' {frmProductPriceGroup},
  ufrmFinishType in 'ufrmFinishType.pas' {frmFinishType},
  udmVendor in '..\gmVendor\udmVendor.pas' {dmVendor: TDataModule},
  ufrmVendorDEF in '..\gmVendor\ufrmVendorDEF.pas' {frmVendorDEF},
  ufrmVendorList in '..\gmVendor\ufrmVendorList.pas' {frmVendorList},
  ufrmProductSolidSurface in 'ufrmProductSolidSurface.pas' {frmProductSolidSurface},
  ufrmVendorPricing in 'ufrmVendorPricing.pas' {frmVendorPricing},
  ufrmProductVendors in 'ufrmProductVendors.pas' {frmProductVendors},
  ufrmProductName in 'ufrmProductName.pas' {frmProductName},
  ufrmVendorGroup in 'ufrmVendorGroup.pas' {frmVendorGroup},
  ufrmProductVendorsDEF in 'ufrmProductVendorsDEF.pas' {frmProductVendorsDEF},
  ufrmProductNameDEF in 'ufrmProductNameDEF.pas' {frmProductNameDEF},
  ufrmProductTypeDEF in 'ufrmProductTypeDEF.pas' {frmProductTypeDEF},
  ufrmManufacturerDEF in 'ufrmManufacturerDEF.pas' {frmManufacturerDEF},
  ufrmCollections in 'ufrmCollections.pas' {frmCollections},
  ufrmGroups in 'ufrmGroups.pas' {frmGroups},
  ufrmSolidSurfaceDataEntry in 'ufrmSolidSurfaceDataEntry.pas' {frmSolidSurfaceDataEntry},
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmVendorContactList in '..\gmVendor\ufrmVendorContactList.pas' {frmVendorContactList},
  ufrmVendorContactDEF in '..\gmVendor\ufrmVendorContactDEF.pas' {frmVendorContactDEF},
  ufrmVendorOpenClosed in '..\gmVendor\ufrmVendorOpenClosed.pas' {frmVendorOpenClosed},
  ufrmVendorAddressDEF in '..\gmVendor\ufrmVendorAddressDEF.pas' {frmVendorAddressDEF},
  ufrmVendorSpending in '..\gmVendor\ufrmVendorSpending.pas' {frmVendorSpending},
  ufrmBusinessSearch in '..\gmVendor\ufrmBusinessSearch.pas' {frmBusinessSearch},
  ufrmPOSummary in '..\gmVendor\ufrmPOSummary.pas' {frmPOSummary};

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

    Application.Title := 'Products';
    Application.Hint := 'View Products';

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
      frmSplashScreen.WriteStatusLine('Loading frmProductList...');
      AppLog.Msg := 'Loading frmProductList...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      Application.CreateForm(TdmProducts, dmProducts);
  Application.CreateForm(TfrmProductList, frmProductList);
  Application.CreateForm(TdmVendor, dmVendor);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'frmProductList shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.

