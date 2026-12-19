program gmSSProducts;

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
  ufrmSSProducts in 'ufrmSSProducts.pas' {frmSSProducts},
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmDateRangeDlg in '..\..\..\common\ufrmDateRangeDlg.pas' {frmDateRangeDlg},
  udmSSProducts in 'udmSSProducts.pas' {dmSSProducts: TDataModule},
  ufrmSSSKUDEF in 'ufrmSSSKUDEF.pas' {frmSSSKUDEF},
  ufrmSSMaterialTypes in 'ufrmSSMaterialTypes.pas' {frmSSMaterialTypes},
  ufrmSSPatternTypes in 'ufrmSSPatternTypes.pas',
  ufrmSSFinishes in 'ufrmSSFinishes.pas' {frmSSFinishes},
  ufrmSSBookMatch in 'ufrmSSBookMatch.pas' {frmSSBookMatch},
  ufrmSSMaterialLaborCosts in 'ufrmSSMaterialLaborCosts.pas' {frmSSMaterialLaborCosts},
  ufrmSSOptions in 'ufrmSSOptions.pas' {frmSSOptions},
  ufrmSSVendorFinishes in 'ufrmSSVendorFinishes.pas' {frmSSVendorFinishes},
  ufrmSelectVendor in 'ufrmSelectVendor.pas' {frmSelectVendor},
  ufrmSSProductDEF in 'ufrmSSProductDEF.pas' {frmSSProductDEF},
  ufrmSSCreateSKUs in 'ufrmSSCreateSKUs.pas' {frmSSCreateSKUs},
  ufrmSSDimensions in 'ufrmSSDimensions.pas' {frmSSDimensions},
  ufrmSSMFGProcess in 'ufrmSSMFGProcess.pas' {frmSSMFGProcess},
  ufrmSSPricingGroup in 'ufrmSSPricingGroup.pas' {frmSSPricingGroup},
  ufrmSSPriceTypes in 'ufrmSSPriceTypes.pas' {frmSSPriceTypes},
  ufrmSSProductFinishes in 'ufrmSSProductFinishes.pas' {frmSSProductFinishes},
  ufrmSelectProduct in 'ufrmSelectProduct.pas' {frmSelectProduct},
  ufrmSSFinishTypes in 'ufrmSSFinishTypes.pas' {frmSSFinishTypes},
  ufrmSSProductChoices in 'ufrmSSProductChoices.pas' {frmSSProductChoices},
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
  ufrmSSSKUDiscontinued in 'ufrmSSSKUDiscontinued.pas' {frmSSSKUDiscontinued},
  ufrmSSProductDiscontinue in 'ufrmSSProductDiscontinue.pas' {frmSSProductDiscontinue},
  ufrmSSShowroomLocations in 'ufrmSSShowroomLocations.pas' {frmSSShowroomLocations},
  ufrmSSEdges in 'ufrmSSEdges.pas' {frmSSEdges},
  ufrmSSBidMarkups in 'ufrmSSBidMarkups.pas' {frmSSBidMarkups},
  ufrmSSProductView in 'ufrmSSProductView.pas' {frmSSProductView},
  ufrmSSListView in 'ufrmSSListView.pas' {frmSSListView};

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

    Application.Title := 'SSProducts';
    Application.Hint := 'View SSProducts';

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
      frmSplashScreen.WriteStatusLine('Loading frmSSProducts...');
      AppLog.Msg := 'Loading frmSSProducts...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      Application.CreateForm(TfrmSSProducts, frmSSProducts);
  Application.CreateForm(TdmSSProducts, dmSSProducts);
  Application.CreateForm(TdmVendor, dmVendor);
  frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
    begin
      // free resources
      AppLog.Msg:= 'frmSSProducts shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end; //if restorrunning
end.


