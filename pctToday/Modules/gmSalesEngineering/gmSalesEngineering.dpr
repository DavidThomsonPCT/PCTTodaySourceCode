program gmSalesEngineering;

uses
  Forms,
  Dialogs,
  SysUtils,
  System.UITypes,
  uAppLog in '..\..\..\common\uAppLog.pas',
  uAssocExec in '..\..\..\common\uAssocExec.pas',
  uCheckPrevious in '..\..\..\common\uCheckPrevious.pas',
  uExecuteApp in '..\..\..\common\uExecuteApp.pas',
  ufrmAbout in '..\..\..\common\ufrmAbout.pas' {frmAbout},
  ufrmAppException in '..\..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmDateRange in '..\..\..\common\ufrmDateRange.pas' {frmDateRange},
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  ufrmShowEmailInfo in '..\..\..\common\ufrmShowEmailInfo.pas' {frmShowEmailInfo},
  ufrmSplashScreen in '..\..\..\common\ufrmSplashScreen.pas' {frmSplashScreen},
  uGridComparisons in '..\..\..\common\uGridComparisons.pas',
  uGridOperations in '..\..\..\common\uGridOperations.pas',
  uHandleQuotes in '..\..\..\common\uHandleQuotes.pas',
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  uSaveGrid in '..\..\..\common\uSaveGrid.pas',
  uVersioning in '..\..\..\common\uVersioning.pas',
  ufrmAllowMe in '..\..\..\gasBinder\Admin_Plugin\ufrmAllowMe.pas' {frmAllowMe},
  ufrmFindAD in '..\..\..\gasBinder\Admin_Plugin\ufrmFindAD.pas' {frmFindAD},
  ufrmgasBinderAdminMain in '..\..\..\gasBinder\Admin_Plugin\ufrmgasBinderAdminMain.pas',
//  ufrmManageForms in '..\..\..\gasBinder\Admin_Plugin\ufrmManageForms.pas' {frmManageFormSecurity},
  pctUserClass in '..\..\..\gasBinder\Framework\pctUserClass.pas',
  uAppMesg in '..\..\..\gasBinder\Framework\uAppMesg.pas',
  udmGASBinder in '..\..\..\gasBinder\Framework\udmGASBinder.pas' {dmGASBinder: TDataModule},
  ufrmLogin in '..\..\..\gasBinder\Framework\ufrmLogin.pas' {frmLogin},
  ugasBinder in '..\..\..\gasBinder\Framework\ugasBinder.pas',
  uPCTSecureForm in '..\..\..\gasBinder\Framework\uPCTSecureForm.pas' {PCTSecureForm},
  udmCustomAppsForm in '..\gmCustomAppsForm\udmCustomAppsForm.pas' {dmCustomAppsForm: TDataModule},
  ufrmCustomAppsChangelog in '..\gmCustomAppsForm\ufrmCustomAppsChangelog.pas' {frmCustomAppsChangelog},
  ufrmCustomAppsDataEntryForm in '..\gmCustomAppsForm\ufrmCustomAppsDataEntryForm.pas' {frmCustomAppsDataEntryForm},
  ufrmReAssignCustomApp in '..\gmCustomAppsForm\ufrmReAssignCustomApp.pas' {frmReAssignCustomApp},
  ufrmSearchResultsForm in '..\gmCustomAppsForm\ufrmSearchResultsForm.pas' {frmSearchResultsForm},
  udmInstallTaskTracking in '..\gmInstallTaskTracking\udmInstallTaskTracking.pas' {dmInstallTaskTracking: TDataModule},
  ufrmAddRooms in '..\gmInstallTaskTracking\ufrmAddRooms.pas' {frmAddRooms},
  ufrmAllTasks in '..\gmInstallTaskTracking\ufrmAllTasks.pas' {frmAllTasks},
  ufrmEnterRoomTaskQuantities in '..\gmInstallTaskTracking\ufrmEnterRoomTaskQuantities.pas' {frmEnterRoomTaskQuantities},
  ufrmRoomTaskSetup in '..\gmInstallTaskTracking\ufrmRoomTaskSetup.pas' {frmRoomTaskSetup},
  ufrmRoomTypesDEF in '..\gmInstallTaskTracking\ufrmRoomTypesDEF.pas' {frmRoomTypesDEF},
  ufrmSelectSpecialtyTasks in '..\gmInstallTaskTracking\ufrmSelectSpecialtyTasks.pas' {frmSelectSpecialtyTasks},
  ufrmTaskDescriptions in '..\gmInstallTaskTracking\ufrmTaskDescriptions.pas' {frmTaskDescriptions},
  ufrmTaskRoomSetup in '..\gmInstallTaskTracking\ufrmTaskRoomSetup.pas' {frmTaskRoomSetup},
  ufrmTasksDEF in '..\gmInstallTaskTracking\ufrmTasksDEF.pas' {frmTasksDEF},
  ufrmTaskTimesDEF in '..\gmInstallTaskTracking\ufrmTaskTimesDEF.pas' {frmTaskTimesDEF},
  ufrmUOMDEF in '..\gmInstallTaskTracking\ufrmUOMDEF.pas' {frmUOMDEF},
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
  ufrmMTOLabels in '..\gmMTOLabels\ufrmMTOLabels.pas' {frmMTOLabels},
  udmOptionsPricing in '..\gmOptionsPricing\udmOptionsPricing.pas' {dmOptionsPricing: TDataModule},
  ufrmFinishMaterials in '..\gmOptionsPricing\ufrmFinishMaterials.pas' {frmFinishMaterials},
  ufrmMaterialsDEF in '..\gmOptionsPricing\ufrmMaterialsDEF.pas' {frmMaterialsDEF},
  ufrmOptionsPricing in '..\gmOptionsPricing\ufrmOptionsPricing.pas' {frmOptionsPricing},
  ufrmOptionsPricingForm in '..\gmOptionsPricing\ufrmOptionsPricingForm.pas' {frmOptionsPricingForm},
  udmSalesEngTaskReport in '..\gmReports\Reports\gmSalesEngTaskReport\udmSalesEngTaskReport.pas' {dmSalesEngTaskReport: TDataModule},
  ufrmSalesEngTaskReport in '..\gmReports\Reports\gmSalesEngTaskReport\ufrmSalesEngTaskReport.pas' {frmSalesEngTaskReport},
  udmSalesIssuesReport in '..\gmReports\Reports\gmSalesIssuesReport\udmSalesIssuesReport.pas' {dmSalesIssuesReport: TDataModule},
  ufrmSalesIssuesReport in '..\gmReports\Reports\gmSalesIssuesReport\ufrmSalesIssuesReport.pas' {frmSalesIssuesReport},
  udmSalesIssues in '..\gmSalesIssues\udmSalesIssues.pas' {dmSalesIssues: TDataModule},
  ufrmSalesIssues in '..\gmSalesIssues\ufrmSalesIssues.pas' {frmSalesIssues},
  ufrmSalesIssuesForm in '..\gmSalesIssues\ufrmSalesIssuesForm.pas' {frmSalesIssuesForm},
  udmTaskTracking in '..\gmTaskTrackingForm\udmTaskTracking.pas' {dmTaskTracking: TDataModule},
  ufrmTaskTracking in '..\gmTaskTrackingForm\ufrmTaskTracking.pas' {frmTaskTracking},
  ufrmTaskTrackingDEF in '..\gmTaskTrackingForm\ufrmTaskTrackingDEF.pas' {frmTaskTrackingDEF},
  udmSalesEngineering in 'udmSalesEngineering.pas' {dmSalesEngineering: TDataModule},
  ufrmJobApplianceBrands in 'ufrmJobApplianceBrands.pas' {frmJobApplianceBrands},
  ufrmSalesEngineering in 'ufrmSalesEngineering.pas' {frmSalesEngineering},
  ufrmMTOImport in '..\gmMTO\ufrmMTOImport.pas' {frmMTOImport},
  ufrmLateChanges in 'ufrmLateChanges.pas' {frmLateChanges},
  udmPCOs in '..\gmPCOs\udmPCOs.pas' {dmPCOs: TDataModule},
  ufrmTaskLevelsDEF in '..\gmInstallTaskTracking\ufrmTaskLevelsDEF.pas',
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
  ufrmMTOScanAudit in '..\gmMTO\ufrmMTOScanAudit.pas',
  udmSalesIssuesByProject in '..\gmProdSchedule\udmSalesIssuesByProject.pas' {dmSalesIssuesByProject: TDataModule},
  ufrmSalesIssuesByProject in '..\gmProdSchedule\ufrmSalesIssuesByProject.pas',
  ufrmCopyRoomsTasksFromProject in '..\gmInstallTaskTracking\ufrmCopyRoomsTasksFromProject.pas',
  ufrmEngineeringJobAudit in 'ufrmEngineeringJobAudit.pas' {frmEngineeringJobAudit},
  ufrmEngineeringErrorAudit in 'ufrmEngineeringErrorAudit.pas';

var
  bRunApp: Boolean;
  sFileName,
  sFilePath: String;
{$R *.res}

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

    frmSplashScreen.Show;
    frmSplashScreen.Update;
    bRunApp := False;

    sFilename := ChangeFileExt(Application.ExeName, '.log');
    sFilename := ExtractFileName(sFileName);
    sFilePath := ExtractFilePath(Application.ExeName) + 'LogFiles\';
    if FileExists(sFilePath + sFileName) then
      DeleteFile(sFilePath + sFileName);

    AppLog:= TLogFile.Create(Application);

    Application.Title := 'gmSalesEngineering';
    Application.Hint := 'View Sales Engineering Grid';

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

      frmSplashScreen.WriteStatusLine('Loading frmSalesEngineering...');
      AppLog.Msg := 'Loading frmSalesEngineering...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
      Application.CreateForm(TdmSalesEngineering, dmSalesEngineering);
  Application.CreateForm(TfrmSalesEngineering, frmSalesEngineering);
  Application.CreateForm(TdmTaskTracking, dmTaskTracking);
  Application.CreateForm(TdmCustomAppsForm, dmCustomAppsForm);
  Application.CreateForm(TdmSalesIssues, dmSalesIssues);
  Application.CreateForm(TdmSalesIssuesReport, dmSalesIssuesReport);
  Application.CreateForm(TdmSalesEngTaskReport, dmSalesEngTaskReport);
  Application.CreateForm(TdmOptionsPricing, dmOptionsPricing);
  Application.CreateForm(TdmInstallTaskTracking, dmInstallTaskTracking);
  Application.CreateForm(TdmMTO, dmMTO);
  Application.CreateForm(TdmPCOs, dmPCOs);
  Application.CreateForm(TdmPCOs, dmPCOs);
  Application.CreateForm(TdmSalesIssuesByProject, dmSalesIssuesByProject);
  //  Application.CreateForm(TfrmCustomAppsChangelog, frmCustomAppsChangelog);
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