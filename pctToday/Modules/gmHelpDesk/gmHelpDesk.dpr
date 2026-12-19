program gmHelpDesk;

uses
  Forms,
  Dialogs,
  SysUtils,
  UITypes,
  StrUtils,
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  pctUserClass in '..\..\..\gasBinder\Framework\pctUserClass.pas',
  udmGASBinder in '..\..\..\gasBinder\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ufrmLogin in '..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  ugasBinder in '..\..\..\gasBinder\Framework\ugasBinder.pas',
  ufrmGasBinderAdminMain in '..\..\..\gasBinder\Admin_Plugin\ufrmGasBinderAdminMain.pas',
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
  ufrmHelpDesk in 'ufrmHelpDesk.pas' {frmHelpDesk},
  udmHelpDesk in 'udmHelpDesk.pas' {dmHelpDesk: TDataModule},
  ufrmHelpDeskDEF in 'ufrmHelpDeskDEF.pas' {frmHelpDeskDEF},
  udmHelpDeskRequest in '..\gmHelpDeskRequest\udmHelpDeskRequest.pas' {dmHelpDeskRequest: TDataModule},
  ufrmHelpDeskDeviceReq in '..\gmHelpDeskRequest\ufrmHelpDeskDeviceReq.pas' {frmHelpDeskDeviceReq},
  ufrmHelpDeskRequest in '..\gmHelpDeskRequest\ufrmHelpDeskRequest.pas' {frmHelpDeskRequest},
  ufrmHelpDeskMove in '..\gmHelpDeskRequest\ufrmHelpDeskMove.pas' {frmHelpDeskMove},
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  udmHelpDeskReport in '..\gmReports\Reports\gmHelpDeskReport\udmHelpDeskReport.pas' {dmHelpDeskReport: TDataModule},
  ufrmHelpDeskReport in '..\gmReports\Reports\gmHelpDeskReport\ufrmHelpDeskReport.pas' {frmHelpDeskReport},
  ufrmDateRange in '..\..\..\common\ufrmDateRange.pas' {frmDateRange},
  ufrmMTOLabels in '..\gmMTOLabels\ufrmMTOLabels.pas' {frmMTOLabels},
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  udmOptionsPricing in '..\gmOptionsPricing\udmOptionsPricing.pas' {dmOptionsPricing: TDataModule},
  ufrmMaterialsDEF in '..\gmOptionsPricing\ufrmMaterialsDEF.pas' {frmMaterialsDEF},
  ufrmOptionsPricing in '..\gmOptionsPricing\ufrmOptionsPricing.pas' {frmOptionsPricing},
  ufrmOptionsPricingForm in '..\gmOptionsPricing\ufrmOptionsPricingForm.pas' {frmOptionsPricingForm},
  ufrmRequests in 'ufrmRequests.pas' {frmRequests},
  ufrmRichEdit in 'ufrmRichEdit.pas' {frmRichEdit},
  ufrmITCheckList in 'ufrmITCheckList.pas' {frmITCheckList},
  uExecuteApp in '..\..\..\common\uExecuteApp.pas',
  uAssocExec in '..\..\..\common\uAssocExec.pas',
  ufrmFinishMaterials in '..\gmOptionsPricing\ufrmFinishMaterials.pas' {frmFinishMaterials},
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmMemo in 'ufrmMemo.pas' {frmMemo},
  ufrmHelpDeskNew in '..\gmHelpDeskRequest\ufrmHelpDeskNew.pas' {frmHelpDeskNew},
  ufrmAlerts in '..\gmHelpDeskRequest\ufrmAlerts.pas' {frmAlerts},
  ufrmNewHireTickets in '..\gmHelpDeskRequest\ufrmNewHireTickets.pas' {frmNewHireTickets},
  ufrmIssueTypes in 'ufrmIssueTypes.pas' {frmIssueTypes},
  ufrmIssueTypeAssignments in 'ufrmIssueTypeAssignments.pas' {frmIssueTypeAssignments},
  ufrmShowEmailInfo in '..\..\..\common\ufrmShowEmailInfo.pas' {frmShowEmailInfo},
  ufrmKPICategories in 'ufrmKPICategories.pas' {frmKPICategories},
  ufrmMainCategory in 'ufrmMainCategory.pas' {frmMainCategory},
  udmMTO in '..\gmMTO\udmMTO.pas' {dmMTO: TDataModule},
  ufrmMTO in '..\gmMTO\ufrmMTO.pas' {frmMTO},
  ufrmMTOAdd in '..\gmMTO\ufrmMTOAdd.pas' {frmMTOAdd},
  ufrmMTOChangeLogHistory in '..\gmMTO\ufrmMTOChangeLogHistory.pas' {frmMTOChangeLogHistory},
  ufrmMTOCopy in '..\gmMTO\ufrmMTOCopy.pas' {frmMTOCopy},
  ufrmMTODateRange in '..\gmMTO\ufrmMTODateRange.pas' {frmMTODateRange},
  ufrmMTOFind in '..\gmMTO\ufrmMTOFind.pas' {frmMTOFind},
  ufrmMTOFindGLCode in '..\gmMTO\ufrmMTOFindGLCode.pas' {frmMTOFindGLCode},
  ufrmMTOItems in '..\gmMTO\ufrmMTOItems.pas' {frmMTOItems},
  ufrmMTOItemTaxable in '..\gmMTO\ufrmMTOItemTaxable.pas' {frmMTOItemTaxable},
  ufrmMTOOptions in '..\gmMTO\ufrmMTOOptions.pas' {frmMTOOptions},
  ufrmMTOParts in '..\gmMTO\ufrmMTOParts.pas' {frmMTOParts},
  ufrmMTOPOInfo in '..\gmMTO\ufrmMTOPOInfo.pas' {frmMTOPOInfo},
  ufrmMTOPOPrint in '..\gmMTO\ufrmMTOPOPrint.pas' {frmMTOPOPrint},
  ufrmMTOPOVendors in '..\gmMTO\ufrmMTOPOVendors.pas' {frmMTOPOVendors},
  ufrmMTOPrintPO in '..\gmMTO\ufrmMTOPrintPO.pas' {frmMTOPrintPO},
  ufrmMTOProduct in '..\gmMTO\ufrmMTOProduct.pas' {frmMTOProduct},
  ufrmMTOImport in '..\gmMTO\ufrmMTOImport.pas' {frmMTOImport},
  udmSeatingChart in '..\gmSeatingChart\udmSeatingChart.pas' {dmSeatingChart: TDataModule},
  ufrmEditOccupier in '..\gmSeatingChart\ufrmEditOccupier.pas' {frmEditOccupier},
  ufrmEmployeeSearch in '..\gmSeatingChart\ufrmEmployeeSearch.pas' {frmEmployeeSearch},
  ufrmLargeImageSC in '..\gmSeatingChart\ufrmLargeImageSC.pas' {frmLargeImage},
  ufrmMoveHotSpot in '..\gmSeatingChart\ufrmMoveHotSpot.pas' {frmMoveHotSpot},
  ufrmSeatingChart in '..\gmSeatingChart\ufrmSeatingChart.pas' {frmSeatingChart},
  uHSMaintenance in '..\gmSeatingChart\uHSMaintenance.pas' {frmMaintenance},
  ufrmDISCSimpleDEF in '..\gmSeatingChart\ufrmDISCSimpleDEF.pas' {frmDISCSimpleDEF},
  ufrmDosDontsViewer in '..\gmSeatingChart\ufrmDosDontsViewer.pas' {frmDosDontsViewer},
  udmEmployees in '..\gmEmployees\udmEmployees.pas' {dmEmployees: TDataModule},
  ufrmPhoneListDEF in '..\gmEmployees\ufrmPhoneListDEF.pas' {frmPhoneListDEF},
  ufrmMTOOrderMaterials in '..\gmMTO\ufrmMTOOrderMaterials.pas',
  ufrmNewOptionPricingItem in '..\gmOptionsPricing\ufrmNewOptionPricingItem.pas',
  ufrmCalDoorWoodTypesDEF in '..\gmOptionsPricing\ufrmCalDoorWoodTypesDEF.pas',
  ufrmCalDoorConstructionsDEF in '..\gmOptionsPricing\ufrmCalDoorConstructionsDEF.pas',
  ufrmCalDoorPanelsDEF in '..\gmOptionsPricing\ufrmCalDoorPanelsDEF.pas',
  ufrmCaldoorPricing in '..\gmOptionsPricing\ufrmCaldoorPricing.pas',
  ufrmCalDoorRailSizesDEF in '..\gmOptionsPricing\ufrmCalDoorRailSizesDEF.pas',
  ufrmCalDoorsDEF in '..\gmOptionsPricing\ufrmCalDoorsDEF.pas',
  ufrmCalDoorStyleSizesDEF in '..\gmOptionsPricing\ufrmCalDoorStyleSizesDEF.pas',
  ufrmMTOInventoryAudit in '..\gmMTO\ufrmMTOInventoryAudit.pas',
  ufrmMTOScanAudit in '..\gmMTO\ufrmMTOScanAudit.pas';

var
  bRunApp: Boolean;
  sFileName,
  sFilePath: String;
{$R *.res}

begin
 if not RestoreIfRunning(Application.Handle,1) then begin //if app is running, bring to front, else start app.
    Application.Initialize;
    Application.MainFormOnTaskbar := False;
    frmSplashScreen := TfrmSplashScreen.Create(Application) ;
    with frmSplashScreen.ProgressBar do begin
      Visible:= True;
      max:= 7;
      Step:= 1;
    end;    // with

    frmSplashScreen.Update;
    bRunApp := False;

    sFilename := ChangeFileExt(Application.ExeName, '.log');
    sFilename := ExtractFileName(sFileName);
    sFilePath := ExtractFilePath(Application.ExeName) + 'LogFiles\';
    if FileExists(sFilePath + sFileName) then
      DeleteFile(sFilePath + sFileName);

    AppLog:= TLogFile.Create(Application);

    Application.Title := 'gmHelpDesk';
  Application.Hint := 'View Outside Services Delivery Schedule';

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

    if bRunApp then
    begin
      frmSplashScreen.WriteStatusLine('Loading frmDeliverySchedule...');
      AppLog.Msg := 'Loading frmDeliverySchedule...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
      Application.CreateForm(TdmHelpDesk, dmHelpDesk);
      Application.CreateForm(TdmMTO, dmMTO);
      Application.CreateForm(TdmSeatingChart, dmSeatingChart);
      Application.CreateForm(TdmEmployees, dmEmployees);
      if (ContainsText(gasBinder.UserID,'DavidT'))  then
      begin
        Application.CreateForm(TfrmRequests, frmRequests);
        frmRequests.UserID := gasBinder.UserID;
      end
      else
        Application.CreateForm(TfrmHelpDesk, frmHelpDesk);

  Application.CreateForm(TdmHelpDeskRequest, dmHelpDeskRequest);
  Application.CreateForm(TdmHelpDeskReport, dmHelpDeskReport);
  Application.CreateForm(TdmMTO, dmMTO);
  Application.CreateForm(TdmHelpDeskReport, dmHelpDeskReport);
  Application.CreateForm(TdmOptionsPricing, dmOptionsPricing);
//  Application.CreateForm(TfrmRequests, frmRequests);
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