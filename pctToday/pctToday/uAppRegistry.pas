unit uAppRegistry;

{
  Simple key/value lookup for mapping NavBar item names (or any other key)
  to their associated executable names.

  Usage:
    ShellExecute(0, 'open', PChar(GetAppPath('nbFrontDesk')), nil, nil, SW_SHOWNORMAL);

    // or, if you don't want an exception when the key is missing:
    if TryGetAppPath('nbFrontDesk', LExeName) then
      ShellExecute(0, 'open', PChar(LExeName), nil, nil, SW_SHOWNORMAL);
}

interface

uses
  System.SysUtils, System.Generics.Collections;

/// <summary>Returns the value for AKey. Raises an exception if AKey is not registered.</summary>
function GetAppPath(const AKey: string): string; overload;

/// <summary>Returns the value for AKey, or ADefault if AKey is not registered.</summary>
function GetAppPath(const AKey: string; const ADefault: string): string; overload;

/// <summary>Returns True and sets AValue if AKey is registered; otherwise returns False.</summary>
function TryGetAppPath(const AKey: string; out AValue: string): Boolean;

/// <summary>Adds or updates a key/value pair at runtime.</summary>
procedure RegisterAppPath(const AKey, AValue: string);

implementation

var
  FMap: TDictionary<string, string>;

procedure RegisterAppPath(const AKey, AValue: string);
begin
  FMap.AddOrSetValue(AKey, AValue);
end;

function TryGetAppPath(const AKey: string; out AValue: string): Boolean;
begin
  Result := FMap.TryGetValue(AKey, AValue);
end;

function GetAppPath(const AKey: string): string; overload;
begin
  if not TryGetAppPath(AKey, Result) then
    raise Exception.CreateFmt('GetAppPath: no value registered for key "%s".', [AKey]);
end;

function GetAppPath(const AKey: string; const ADefault: string): string; overload;
begin
  if not TryGetAppPath(AKey, Result) then
    Result := ADefault;
end;

procedure InitializeMap;
begin
  FMap := TDictionary<string, string>.Create;

  // Add key/value pairs here -----------------------------------------

  {$region 'Marketing'}
  FMap.Add('nbMarketingManager', 'gmMarketing.exe');
  FMap.Add('nbPermitLeads', 'gmPermitLeads.exe');
  FMap.Add('nbCustomerSurveys', 'gmCustomerSurveys.exe');
  FMap.Add('nbContactManager', 'gmContactMgr.exe');
  FMap.Add('nbImportPermits', 'gmImportCleanPermits.exe');
  {$endregion}

  {$region 'Sales'}
  FMap.Add('nbLeads', 'gmLeads.exe');
  FMap.Add('nbProdSchedule', 'gmProdSchedule.exe');
  FMap.Add('nbManagedSelector', 'gmManagedSelector.exe');
  FMap.Add('nbCustomApplications', 'gmCustomApps.exe');
  FMap.Add('nbTaskTracking', 'gmDesEngSched.exe');
  FMap.Add('nbSalesEngineering', 'gmSalesEngineering.exe');
  FMap.Add('nbOptionsPricing', 'gmOptionsPricing.exe');
  FMap.Add('nbProductCatalog', 'gmProductCatalog.exe');
  FMap.Add('nbSalesIssues', 'gmSalesIssues.exe');
  FMap.Add('nbProductLineSalesIssues', 'gmProductMeasureIssues.exe');
  FMap.Add('nbDeliverySchedule', 'gmDeliveryForecast.exe');
  FMap.Add('nbSalesOpenTasks', 'gmSalesOpenTasks.exe');
  FMap.Add('nbCustomFinishesMaterials', 'gmCustomFinishes.exe');
  FMap.Add('nbSampleDoors', 'gmSampleDoors.exe');
  FMap.Add('nbFrontDesk', 'gmFrontDesk.exe');
  FMap.Add('nbHardwareProducts', 'gmHardwareProducts.exe');
  {$endregion}

  {$region 'PDS'}
  FMap.Add('nbAccountManager', 'gmAccountManager.exe');
  FMap.Add('nbApplianceInventory', 'gmApplianceInventory.exe');
  FMap.Add('nbApplianceProductCatalog', 'gmApplianceCatalog.exe');
  FMap.Add('nbApplianceTracking', 'gmApplianceTracking.exe');
  FMap.Add('nbCarpetProducts', 'gmCPProducts.exe');
  FMap.Add('nbCounterFlooringTracking', 'gmFloorTracking.exe');
  FMap.Add('nbCustomer', 'gmPDSCustomers.exe');
  FMap.Add('nbDesignServicesTracking', 'gmDesignServiceTracking.exe');
  FMap.Add('nbOperations', 'gmOperations.exe');
  FMap.Add('nbPDSProcessImprovement', 'gmProductProcessImprovement.exe');
  FMap.Add('nbShowroomAppointments', 'gmShowroomMeeting.exe');
  FMap.Add('nbSolidSurfaceProducts', 'gmSSProducts.exe');
  FMap.Add('nbShowroomLocations', 'gmShowroomLocations.exe');
  FMap.Add('nbTileProducts', 'gmTLProducts.exe');
  FMap.Add('nbVendors', 'gmVendor.exe');
  FMap.Add('nbWindowCoveringTracking', 'gmWindowCoveringTracking.exe');
  FMap.Add('nbWoodProducts', 'gmWDProducts.exe');
  {$endregion}

  {$region 'Manufucturing'}
  FMap.Add('nbManufacturingSchedule', 'gmMfgQuantities.exe');
  FMap.Add('nbMaintenance', 'gmMaintenance.exe');
  FMap.Add('nbMTOInventory', 'gmMTOItemsToGet.exe');
  FMap.Add('nbEdgeBandingItems', 'gmEdgeBandingItemsToGet.exe');
  FMap.Add('nbEmployeeSuggestions', 'gmSuggest.exe');
  FMap.Add('nbShopErrors', 'gmShopErrors.exe');
  FMap.Add('nbEmployeeTaskTracking', 'gmTraining.exe');
  FMap.Add('nbMfgMTO', 'gmMTO.exe');
  FMap.Add('nbMfgWorkInProcess', 'gmWIP.exe');
  FMap.Add('nbCaldoorProfiles', 'gmCalDoorProfiles.exe');
  {$endregion}

  {$region 'Outside Services'}
  FMap.Add('nbCustomerServices', 'gmCustomerService.exe');
  FMap.Add('nbOSDeliverySchedule', 'gmDeliverySchedule.exe');
  FMap.Add('nbInstallSchedule' ,'gmInstallSchedule.exe');
  FMap.Add('nbInstallersSchedule' ,'gmInstallersSchedule.exe');
  FMap.Add('nbScorecard' ,'gmScorecard.exe');
  FMap.Add('nbOSEmployees' ,'gmOutsideServices.exe');
  FMap.Add('nbInstallTaskTracking' ,'gmInstallTaskTracking.exe');
  FMap.Add('nbTimeCards' ,'gmTimeCards.exe');
  FMap.Add('nbExportOpenWOItems' ,'gmExportOpenWO.exe');
  FMap.Add('nbImportScannedWOItems' ,'gmImportScanned.exe');
  FMap.Add('nbImportExportOpenWOItems' ,'gmProcessWOScanned.exe');
  FMap.Add('nbPreWalk' ,'gmPreWalks.exe');
  FMap.Add('nbMasterWorkorderGrid' ,'gmMasterWorkOrderGrid.exe');
  FMap.Add('nbCSTechnicianCalendar' ,' gmCSTechnicianCalendar.exe');
  {$endregion}

  {$region 'Company'}
  FMap.Add('nbDiscApp' ,'gmEmployeesDisc.exe');
  FMap.Add('nbDocumentManager' ,'gmPolicyChangeLog.exe');
  FMap.Add('nbDocumentViewer' ,'gmDocumentViewer.exe');
  FMap.Add('nbJobSearch' ,'gmJobSearch.exe');
  FMap.Add('nbCOMaterialsToOrder' ,'gmMTO.exe');
  FMap.Add('nbProcessImprovement' ,'gmErrorReporting.exe');
  FMap.Add('nbSeatingChart' ,'gmSeatingChart.exe');
  FMap.Add('nbUploadJobDocs' ,'gmDocUpload.exe');
  FMap.Add('nbWorkflows' ,'gmWorkFlows.exe');
  FMap.Add('nbManagerEmployees' ,'gmManagerEmployees.exe');
  {$endregion}

  {$region 'Reports'}
  FMap.Add('nbReportHub' ,'gmReports.exe');
  FMap.Add('nbExecutiveReportHub' ,'gmExecReports');
  {$endregion}

  {$region 'Accounting'}
  FMap.Add('nbAccounting', 'gmAccounting.exe');
  FMap.Add('nbACMaterialsToOrder' ,'gmMTO.exe');
  FMap.Add('nbPrecisionMerchandizingInventory' ,'gmPrecisionMerchandise.exe');
  FMap.Add('nbPurchaseOrders' ,'gmPurchasing.exe');
  FMap.Add('nbSalesTaxUploader' ,'gmTaxUploader.exe');
  FMap.Add('nbSubscriptions' ,'gmSubscriptions.exe');
  FMap.Add('nbWorkInProcess' ,'gmWIP.exe');
  FMap.Add('nbBuilderBillingProfiles' ,'gmBuilderBillingProfiles.exe');
  FMap.Add('nbCabinetPOs' ,'gmCabinetPurchaseOrders.exe');
  FMap.Add('nbPurchasingItems' ,'gmPurchasingItems.exe');
  {$endregion}

  {$region 'IT'}
  FMap.Add('nbHelpdesk', 'gmHelpDesk.exe');
  FMap.Add('nbITAssets', 'gmITAssetsV2.exe');
  FMap.Add('nbITTasks', 'gmtagURIT.exe');
  {$endregion}

  {$region 'Admin'}
  FMap.Add('nbCityEditor' ,'gmCityEditor.exe');
  FMap.Add('nbCalendar' ,'gmCalendar.exe');
  FMap.Add('nbProductLineAudit' ,'gmProductLineAudit.exe');
  FMap.Add('nbPickFromLists' ,'gmPickfromLists.exe');
  FMap.Add('nbProductionJobDataEntry' ,'gmProductionJobsDataEntry.exe');
  FMap.Add('nbADSubscriptions' ,'gmSubscriptions.exe');
  FMap.Add('nbCabinetContractChanges' ,'gmCabinetContractChanges.exe');
  FMap.Add('nbFinalizedCabinetJobs' ,'gmFinalizeCabinetJobs.exe');
  {$endregion}

  {$region 'HR'}
  FMap.Add('nbEmployees' ,'gmEmployees.exe');
  FMap.Add('nbCompanyEvents' ,'gmCompanyEventDates.exe');
  {$endregion}

  {$region 'Archive'}
  FMap.Add('nbCustomMaterialRequest' ,' gmCustomMaterialRequest.exe');
  FMap.Add('nbProducts' ,'gmProducts.exe');
  FMap.Add('nbCounterFloorProductCatalog' ,'gmMeasureSquareProducts.exe');
  FMap.Add('nbJobDataEntry' ,'gmJobDataEntry.exe');
  {$endregion}

  // ---------------------------------------------------------------------
end;

initialization
  InitializeMap;

finalization
  FMap.Free;

end.
