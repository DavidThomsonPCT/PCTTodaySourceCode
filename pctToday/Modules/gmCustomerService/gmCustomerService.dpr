program gmCustomerService;

uses
  Forms,
  Dialogs,
  sysutils,
  System.UITypes,
  uAppLog in '..\..\..\common\uAppLog.pas',
  uAssocExec in '..\..\..\common\uAssocExec.pas',
  uCheckPrevious in '..\..\..\common\uCheckPrevious.pas',
  udmContacts in '..\..\..\common\udmContacts.pas' {dmcontacts: TDataModule},
  udmErrors in '..\..\..\common\udmErrors.pas' {dmErrors: TDataModule},
  udmJobSearch in '..\..\..\common\udmJobSearch.pas' {dmJobSearch: TDataModule},
  uExecuteApp in '..\..\..\common\uExecuteApp.pas',
  ufrmAbout in '..\..\..\common\ufrmAbout.pas' {frmAbout},
  ufrmAppException in '..\..\..\common\ufrmAppException.pas' {frmAppExceptionHandler},
  ufrmAvailableContacts in '..\..\..\common\ufrmAvailableContacts.pas' {frmAvailableContacts},
  ufrmContactDEF in '..\..\..\common\ufrmContactDEF.pas' {frmContactDEF},
  ufrmCosting in '..\..\..\common\ufrmCosting.pas' {frmCosting},
  ufrmDateRange in '..\..\..\common\ufrmDateRange.pas' {frmDateRange},
  ufrmDateRangeDlg in '..\..\..\common\ufrmDateRangeDlg.pas' {frmDateRangeDlg},
  ufrmErrorDataEntry1 in '..\..\..\common\ufrmErrorDataEntry1.pas' {frmErrorDataEntry1},
  ufrmJobContactDEF in '..\..\..\common\ufrmJobContactDEF.pas' {frmJobContactDEF},
  ufrmJobContactsForm in '..\..\..\common\ufrmJobContactsForm.pas' {frmJobContactsForm},
  ufrmJobErrorsList in '..\..\..\common\ufrmJobErrorsList.pas' {frmJobErrorsList},
  ufrmJobSearch in '..\..\..\common\ufrmJobSearch.pas' {frmJobSearch},
  ufrmProgress in '..\..\..\common\ufrmProgress.pas' {frmProgress},
  ufrmSalesAvailableContacts in '..\..\..\common\ufrmSalesAvailableContacts.pas' {frmSalesAvailableContacts},
  ufrmSalesForm in '..\..\..\common\ufrmSalesForm.pas' {frmSalesForm},
  ufrmShowEmailInfo in '..\..\..\common\ufrmShowEmailInfo.pas' {frmShowEmailInfo},
  ufrmSplashScreen in '..\..\..\common\ufrmSplashScreen.pas' {frmSplashScreen},
  uGridComparisons in '..\..\..\common\uGridComparisons.pas',
  uGridOperations in '..\..\..\common\uGridOperations.pas',
  uHandleQuotes in '..\..\..\common\uHandleQuotes.pas',
  uPctGlobalConst in '..\..\..\common\uPctGlobalConst.pas',
  uSaveGrid in '..\..\..\common\uSaveGrid.pas',
  uStrSimilar in '..\..\..\common\uStrSimilar.pas',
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
  udmAccountManager in '..\gmAccountManager\udmAccountManager.pas' {dmAccountManager: TDataModule},
  ufrmAccountManager in '..\gmAccountManager\ufrmAccountManager.pas' {frmAccountManager},
  ufrmAccountManagerDEF in '..\gmAccountManager\ufrmAccountManagerDEF.pas' {frmAccountManagerDEF},
  ufrmAssignJobNumber in '..\gmAccountManager\ufrmAssignJobNumber.pas' {frmAssignJobNumber},
  ufrmBusinessSearch in '..\gmAccountManager\ufrmBusinessSearch.pas' {frmBusinessSearch},
  ufrmFindAccountManagerJob in '..\gmAccountManager\ufrmFindAccountManagerJob.pas' {frmFindAccountManagerJob},
  ufrmJobDupsDateRange in '..\gmAccountManager\ufrmJobDupsDateRange.pas' {frmJobDupsDateRange},
  ufrmJobLeadInformation in '..\gmAccountManager\ufrmJobLeadInformation.pas' {frmJobLeadInformation},
  ufrmLeadJobRequirements in '..\gmAccountManager\ufrmLeadJobRequirements.pas' {frmLeadJobRequirements},
  ufrmLeadRequirements in '..\gmAccountManager\ufrmLeadRequirements.pas' {frmLeadRequirements},
  ufrmLicenseExceptions in '..\gmAccountManager\ufrmLicenseExceptions.pas' {frmLicenseExceptions},
  ufrmNewBusiness in '..\gmAccountManager\ufrmNewBusiness.pas' {frmNewBusiness},
  ufrmNewJobLeadDEF in '..\gmAccountManager\ufrmNewJobLeadDEF.pas' {frmNewJobLeadDEF},
  ufrmPossibleJobDuplicates in '..\gmAccountManager\ufrmPossibleJobDuplicates.pas' {frmPossibleJobDuplicates},
  udmApplianceTracking in '..\gmApplianceTracking\udmApplianceTracking.pas' {dmApplianceTracking: TDataModule},
  ufrmApplianceFinalized in '..\gmApplianceTracking\ufrmApplianceFinalized.pas' {frmApplianceFinalized},
  ufrmApplianceImport in '..\gmApplianceTracking\ufrmApplianceImport.pas' {frmApplianceImport},
  ufrmAppliancePOItems in '..\gmApplianceTracking\ufrmAppliancePOItems.pas' {frmAppliancePOItems},
  udmBuilderProgram in '..\gmBuilderProgram\udmBuilderProgram.pas' {dmBuilderProgram: TDataModule},
  ufrmBuilderOptionChoicesDEF in '..\gmBuilderProgram\ufrmBuilderOptionChoicesDEF.pas' {frmBuilderOptionChoicesDEF},
  ufrmBuilderOptionsDEF in '..\gmBuilderProgram\ufrmBuilderOptionsDEF.pas' {frmBuilderOptionsDEF},
  ufrmBuilderOptionSubCategories in '..\gmBuilderProgram\ufrmBuilderOptionSubCategories.pas' {frmBuilderOptionSubCategories},
  ufrmBuilderProgram in '..\gmBuilderProgram\ufrmBuilderProgram.pas' {frmBuilderProgram},
  ufrmBuilderProgramDEF in '..\gmBuilderProgram\ufrmBuilderProgramDEF.pas' {frmBuilderProgramDEF},
  ufrmBuilderWoodFinishDoorStyleDEF in '..\gmBuilderProgram\ufrmBuilderWoodFinishDoorStyleDEF.pas' {frmBuilderWoodFinishDoorStyleDEF},
  ufrmPricingUOMDEF in '..\gmBuilderProgram\ufrmPricingUOMDEF.pas',
  ufrmProjectOptionChoicesDEF in '..\gmBuilderProgram\ufrmProjectOptionChoicesDEF.pas' {frmProjectOptionChoicesDEF},
  ufrmProjectProgramDEF in '..\gmBuilderProgram\ufrmProjectProgramDEF.pas' {frmProjectProgramDEF},
  udmBusinessType in '..\gmBusinessType\udmBusinessType.pas' {dmBusinessType: TDataModule},
  ufrmBusinessType in '..\gmBusinessType\ufrmBusinessType.pas' {frmBusinessType},
  ufrmBusinessTypeDEF in '..\gmBusinessType\ufrmBusinessTypeDEF.pas' {frmBusinessTypeDEF},
  udmClosedBidReasons in '..\gmClosedBidReasons\udmClosedBidReasons.pas' {dmClosedBidReasons: TDataModule},
  ufrmBidReasonClosed in '..\gmClosedBidReasons\ufrmBidReasonClosed.pas' {frmBidReasonClosed},
  ufrmClosedBidReasonDEF in '..\gmClosedBidReasons\ufrmClosedBidReasonDEF.pas' {frmClosedBidReasonDEF},
  ufrmClosedBidReasons in '..\gmClosedBidReasons\ufrmClosedBidReasons.pas' {frmClosedBidReasons},
  udmCompanyOptions in '..\gmCompanyOptions\udmCompanyOptions.pas' {dmCompanyOptions: TDataModule},
  ufrmBuilderOptions in '..\gmCompanyOptions\ufrmBuilderOptions.pas',
  ufrmCategoryOptions in '..\gmCompanyOptions\ufrmCategoryOptions.pas',
  ufrmCompanyOptions in '..\gmCompanyOptions\ufrmCompanyOptions.pas' {frmCompanyOptions},
  ufrmCompanyOptionsDEF in '..\gmCompanyOptions\ufrmCompanyOptionsDEF.pas' {frmCompanyOptionsDEF},
  ufrmOptionsCategoriesAll in '..\gmCompanyOptions\ufrmOptionsCategoriesAll.pas' {frmOptionsCategoriesAll},
  ufrmOptionsGeneralCategories in '..\gmCompanyOptions\ufrmOptionsGeneralCategories.pas' {frmOptionsGeneralCategories},
  ufrmOptionsMainCategories in '..\gmCompanyOptions\ufrmOptionsMainCategories.pas',
  ufrmOptionsSubCategories in '..\gmCompanyOptions\ufrmOptionsSubCategories.pas' {frmOptionsSubCategories},
  ufrmProjectOptions in '..\gmCompanyOptions\ufrmProjectOptions.pas',
  ufrmSelectedOptions in '..\gmCompanyOptions\ufrmSelectedOptions.pas',
  udmCompetitors in '..\gmCompetitors\udmCompetitors.pas' {dmCompetitors: TDataModule},
  ufrmCompetitorDEF in '..\gmCompetitors\ufrmCompetitorDEF.pas' {frmCompetitorDEF},
  ufrmCompetitorNew in '..\gmCompetitors\ufrmCompetitorNew.pas' {frmCompetitorNew},
  ufrmCompetitors in '..\gmCompetitors\ufrmCompetitors.pas' {frmCompetitors},
  ufrmCompetitorSearch in '..\gmCompetitors\ufrmCompetitorSearch.pas' {frmCompetitorSearch},
  ufrmLostJobs in '..\gmCompetitors\ufrmLostJobs.pas' {frmLostJobs},
  udmJobContacts in '..\gmContacts\udmJobContacts.pas' {dmJobContacts: TDataModule},
  ufrmContactCRUD in '..\gmContacts\ufrmContactCRUD.pas' {frmContactCRUD},
  ufrmJobContactList in '..\gmContacts\ufrmJobContactList.pas' {frmJobContactList},
  udmContractorOpenClosedReason in '..\gmContractorOpenClosed\udmContractorOpenClosedReason.pas' {dmContractorOpenClosedReason: TDataModule},
  ufrmContractorOpenClosedReason in '..\gmContractorOpenClosed\ufrmContractorOpenClosedReason.pas' {frmContractorOpenClosedReason},
  ufrmContractorOpenClosedReasonDEF in '..\gmContractorOpenClosed\ufrmContractorOpenClosedReasonDEF.pas' {frmContractorOpenClosedReasonDEF},
  udmCustomApps in '..\gmCustomApps\udmCustomApps.pas' {dmCustomApps: TDataModule},
  udmCustomAppsForm in '..\gmCustomAppsForm\udmCustomAppsForm.pas' {dmCustomAppsForm: TDataModule},
  ufrmCustomAppsChangelog in '..\gmCustomAppsForm\ufrmCustomAppsChangelog.pas' {frmCustomAppsChangelog},
  ufrmCustomAppsDataEntryForm in '..\gmCustomAppsForm\ufrmCustomAppsDataEntryForm.pas' {frmCustomAppsDataEntryForm},
  ufrmReAssignCustomApp in '..\gmCustomAppsForm\ufrmReAssignCustomApp.pas' {frmReAssignCustomApp},
  ufrmSearchResultsForm in '..\gmCustomAppsForm\ufrmSearchResultsForm.pas' {frmSearchResultsForm},
  udmCustomMaterialRequest in '..\gmCustomMaterialRequest\udmCustomMaterialRequest.pas' {dmCustomMaterialRequest: TDataModule},
  ufrmCancelRequest in '..\gmCustomMaterialRequest\ufrmCancelRequest.pas' {frmCancelRequest},
  ufrmCustomMaterialRequestDEF in '..\gmCustomMaterialRequest\ufrmCustomMaterialRequestDEF.pas' {frmCustomMaterialRequestDEF},
  udmDesignTracking in '..\gmDesignTracking\udmDesignTracking.pas' {dmDesignTracking: TDataModule},
  ufrmDesignFinalized in '..\gmDesignTracking\ufrmDesignFinalized.pas' {frmDesignFinalized},
  ufrmDocumentViewer in '..\gmDocumentViewer\ufrmDocumentViewer.pas' {frmDocumentViewer},
  ufrmUploadDocs in '..\gmDocUpload\ufrmUploadDocs.pas' {frmUploadJobDocs},
  ufrmCommonCauseDataEntry in '..\gmErrorReporting\ufrmCommonCauseDataEntry.pas' {frmCommonCauseDataEntry},
  ufrmCommonCauses in '..\gmErrorReporting\ufrmCommonCauses.pas' {frmCommonCauses},
  ufrmErrorPolicies in '..\gmErrorReporting\ufrmErrorPolicies.pas' {frmErrorPolicies},
  ufrmLinkCEtoWO in '..\gmErrorReporting\ufrmLinkCEtoWO.pas' {frmLinkCEtoWO},
  ufrmStories in '..\gmErrorReporting\ufrmStories.pas' {frmStories},
  ufrmSuggestedSolutions in '..\gmErrorReporting\ufrmSuggestedSolutions.pas' {frmSuggestedSolutions},
  udmFloorTracking in '..\gmFloorTracking\udmFloorTracking.pas' {dmFloorTracking: TDataModule},
  ufrmCarpetFinalized in '..\gmFloorTracking\ufrmCarpetFinalized.pas' {frmCarpetFinalized},
  ufrmFloorFinalized in '..\gmFloorTracking\ufrmFloorFinalized.pas' {frmFloorFinalized},
  ufrmTileFinalized in '..\gmFloorTracking\ufrmTileFinalized.pas' {frmTileFinalized},
  ufrmWoodFinalized in '..\gmFloorTracking\ufrmWoodFinalized.pas' {frmWoodFinalized},
  udmFollowUpPurpose in '..\gmFollowUpPurpose\udmFollowUpPurpose.pas' {dmFollowUpPurpose: TDataModule},
  ufrmFollowUpPurpose in '..\gmFollowUpPurpose\ufrmFollowUpPurpose.pas' {frmFollowUpPurpose},
  ufrmFollowUpPurposeDEF in '..\gmFollowUpPurpose\ufrmFollowUpPurposeDEF.pas' {frmFollowUpPurposeDEF},
  ufrmPurposeDateRange in '..\gmFollowUpPurpose\ufrmPurposeDateRange.pas' {frmPurposeDateRange},
  udmLateChangeCategories in '..\gmLateChangeCategories\udmLateChangeCategories.pas',
  ufrmLateChangeCategories in '..\gmLateChangeCategories\ufrmLateChangeCategories.pas',
  ufrmLateChangeCategoriesDEF in '..\gmLateChangeCategories\ufrmLateChangeCategoriesDEF.pas',
  udmLeads in '..\gmLeads\udmLeads.pas' {dmLeads: TDataModule},
  udmProductLines in '..\gmLeads\udmProductLines.pas' {dmProductLines: TDataModule},
  uFrameAnalytics in '..\gmLeads\uFrameAnalytics.pas' {frameAnalytics: TFrame},
  uFrameCompetitorDataEntry in '..\gmLeads\uFrameCompetitorDataEntry.pas' {frameCompetitorDataEntry: TFrame},
  uFrameLostJobs in '..\gmLeads\uFrameLostJobs.pas' {frameLostJobs: TFrame},
  ufrmAcctManagerChangeLog in '..\gmLeads\ufrmAcctManagerChangeLog.pas' {frmAcctManagerChangeLog},
  ufrmApplianceBidSoldFinalized in '..\gmLeads\ufrmApplianceBidSoldFinalized.pas' {frmApplianceBidSoldFinalized},
  ufrmBidChangeLog in '..\gmLeads\ufrmBidChangeLog.pas' {frmBidChangelog},
  ufrmBidSoldBreakdown in '..\gmLeads\ufrmBidSoldBreakdown.pas' {frmBidBreakdown},
  ufrmBillingTermsChangeLog in '..\gmLeads\ufrmBillingTermsChangeLog.pas' {frmBillingTermsChangeLog},
  ufrmBusinessLogo in '..\gmLeads\ufrmBusinessLogo.pas' {frmBusinessLogo},
  ufrmBuyingProfile in '..\gmLeads\ufrmBuyingProfile.pas' {frmBuyingProfile},
  ufrmCabExpectedDelvDate in '..\gmLeads\ufrmCabExpectedDelvDate.pas',
  ufrmCabinetBid in '..\gmLeads\ufrmCabinetBid.pas' {frmCabinetBid},
  ufrmCabinetLeadTime in '..\gmLeads\ufrmCabinetLeadTime.pas' {frmCabinetLeadTime},
  ufrmCabinetWorkOrders in '..\gmLeads\ufrmCabinetWorkOrders.pas',
  ufrmCancelPO in '..\gmLeads\ufrmCancelPO.pas' {frmCancelPO},
  ufrmCancelWO in '..\gmLeads\ufrmCancelWO.pas' {frmCancelWO},
  ufrmChangeLog in '..\gmLeads\ufrmChangeLog.pas' {frmChangeLog},
  ufrmChangelogBusinessType in '..\gmLeads\ufrmChangelogBusinessType.pas' {frmChangelogBusinessType},
  ufrmChangeLogContractorJobStatus in '..\gmLeads\ufrmChangeLogContractorJobStatus.pas' {frmChangeLogContractorJobStatus},
  ufrmChangelogOpenClosed in '..\gmLeads\ufrmChangelogOpenClosed.pas' {frmChangelogOpenClosed},
  ufrmChangeLogSpecHome in '..\gmLeads\ufrmChangeLogSpecHome.pas' {frmChangeLogSpecHome},
  ufrmChangelogTargetGreenFolderDate in '..\gmLeads\ufrmChangelogTargetGreenFolderDate.pas',
  ufrmChangeOrphanSpelling in '..\gmLeads\ufrmChangeOrphanSpelling.pas' {frmChangeOrphanSpelling},
  ufrmChangeSelectedRecordSpelling in '..\gmLeads\ufrmChangeSelectedRecordSpelling.pas' {frmChangeSelectedRecordSpelling},
  ufrmCheckContractors in '..\gmLeads\ufrmCheckContractors.pas' {frmContractorCheck},
  ufrmChngSpelling in '..\gmLeads\ufrmChngSpelling.pas' {frmChangeContSpelling},
  ufrmCloseOut in '..\gmLeads\ufrmCloseOut.pas' {frmCloseOut},
  ufrmCompetitorDataEntry in '..\gmLeads\ufrmCompetitorDataEntry.pas' {frmCompetitorDataEntry},
  ufrmContractorHistory in '..\gmLeads\ufrmContractorHistory.pas' {frmContractorHistory},
  ufrmContractorJobActivity in '..\gmLeads\ufrmContractorJobActivity.pas' {frmContractorJobActivity},
  ufrmContractorList in '..\gmLeads\ufrmContractorList.pas' {frmContractorList},
  ufrmContractorProfileDEF in '..\gmLeads\ufrmContractorProfileDEF.pas' {frmContractorProfileDEF},
  ufrmContractorProfileHistory in '..\gmLeads\ufrmContractorProfileHistory.pas' {frmContractorProfileHistory},
  ufrmContractorRepCreditTerms in '..\gmLeads\ufrmContractorRepCreditTerms.pas' {frmContractorRepCreditTerms},
  ufrmContractorSlsPersonHistory in '..\gmLeads\ufrmContractorSlsPersonHistory.pas' {frmContractorSalesPersonHistory},
  ufrmContrCreditTermsHistory in '..\gmLeads\ufrmContrCreditTermsHistory.pas' {frmContrCreditTermsHistory},
  ufrmCounterTopBid in '..\gmLeads\ufrmCounterTopBid.pas' {frmCounterTopBid},
  ufrmDateChange in '..\gmLeads\ufrmDateChange.pas' {frmDateChange},
  ufrmFindCabinetJob in '..\gmLeads\ufrmFindCabinetJob.pas' {frmFindCabinetJob},
  ufrmFloorBidSoldFinalized in '..\gmLeads\ufrmFloorBidSoldFinalized.pas' {frmFloorBidSoldFinalized},
  ufrmFollowUp in '..\gmLeads\ufrmFollowUp.pas',
  ufrmForcast in '..\gmLeads\ufrmForcast.pas' {frmForcast},
  ufrmJobActivity in '..\gmLeads\ufrmJobActivity.pas' {frmJobActivity},
  ufrmJobAddOn in '..\gmLeads\ufrmJobAddOn.pas' {frmJobAddOn},
  ufrmJobFollowUpHistory in '..\gmLeads\ufrmJobFollowUpHistory.pas' {frmJobFollowUpHistory},
  ufrmJobPurchaseOrders in '..\gmLeads\ufrmJobPurchaseOrders.pas' {frmJobPurchaseOrders},
  ufrmJobStatus in '..\gmLeads\ufrmJobStatus.pas' {frmJobStatus},
  ufrmLatePOReason in '..\gmLeads\ufrmLatePOReason.pas' {frmLatePOReason},
  ufrmLeads in '..\gmLeads\ufrmLeads.pas' {frmLeads},
  ufrmLeadsDataEntry in '..\gmLeads\ufrmLeadsDataEntry.pas' {frmLeadsDataEntry},
  ufrmLeadsInformation in '..\gmLeads\ufrmLeadsInformation.pas' {frmLeadsInformation},
  ufrmLinkedJobs in '..\gmLeads\ufrmLinkedJobs.pas' {frmLinkedJobs},
  ufrmMissingGFCComments in '..\gmLeads\ufrmMissingGFCComments.pas' {frmMissingGFCComments},
  ufrmNewBid in '..\gmLeads\ufrmNewBid.pas' {frmNewBid},
  ufrmNewJobDEF in '..\gmLeads\ufrmNewJobDEF.pas' {frmNewJobDEF},
  ufrmNewJobMiscDEF in '..\gmLeads\ufrmNewJobMiscDEF.pas',
  ufrmNewJobProjectDEF in '..\gmLeads\ufrmNewJobProjectDEF.pas',
  ufrmNewJobThomasJamesDEF in '..\gmLeads\ufrmNewJobThomasJamesDEF.pas',
  ufrmNJLDataEntry in '..\gmLeads\ufrmNJLDataEntry.pas' {frmNJLDataEntry},
  ufrmNotAwarded in '..\gmLeads\ufrmNotAwarded.pas' {frmNotAwarded},
  ufrmOperationDEF in '..\gmLeads\ufrmOperationDEF.pas' {frmOperationDEF},
  ufrmOtherBusinesses in '..\gmLeads\ufrmOtherBusinesses.pas' {frmOtherBusinesses},
  ufrmPermitClosed in '..\gmLeads\ufrmPermitClosed.pas' {frmPermitClosed},
  ufrmPermitHistory in '..\gmLeads\ufrmPermitHistory.pas' {frmPermitHistory},
  ufrmPolicyChangeLog in '..\gmLeads\ufrmPolicyChangeLog.pas' {frmPolicyChangeLog},
  ufrmProductFinalized in '..\gmLeads\ufrmProductFinalized.pas' {frmProductFinalized},
  ufrmProductGFC in '..\gmLeads\ufrmProductGFC.pas' {frmProductGFC},
  ufrmProductLineBids in '..\gmLeads\ufrmProductLineBids.pas' {frmProductLineBids},
  ufrmProductLines in '..\gmLeads\ufrmProductLines.pas' {frmProductLines},
  ufrmProductMeasure in '..\gmLeads\ufrmProductMeasure.pas' {frmProductMeasure},
  ufrmProductPurchaseOrderDEF in '..\gmLeads\ufrmProductPurchaseOrderDEF.pas' {frmProductPurchaseOrderDEF},
  ufrmProductPurchaseOrders in '..\gmLeads\ufrmProductPurchaseOrders.pas' {frmProductPurchaseOrders},
  ufrmProductReworks in '..\gmLeads\ufrmProductReworks.pas' {frmProductReworks},
  ufrmProductWorkOrderDEF in '..\gmLeads\ufrmProductWorkOrderDEF.pas' {frmProductWorkOrderDEF},
  ufrmProductWorkOrders in '..\gmLeads\ufrmProductWorkOrders.pas' {frmProductWorkOrders},
  ufrmProjectCoordinatorHistory in '..\gmLeads\ufrmProjectCoordinatorHistory.pas' {frmProjectCoordHistory},
  ufrmProposedTransfer in '..\gmLeads\ufrmProposedTransfer.pas' {frmProposedTransfer},
  ufrmRepChange in '..\gmLeads\ufrmRepChange.pas' {frmRepChange},
  ufrmSalesForecast in '..\gmLeads\ufrmSalesForecast.pas' {frmSalesForecast},
  ufrmSalesRepChangeLog in '..\gmLeads\ufrmSalesRepChangeLog.pas' {frmSalesRepChangeLog},
  ufrmSelectFloorLineBids in '..\gmLeads\ufrmSelectFloorLineBids.pas' {frmSelectFloorLineBids},
  ufrmSelectJobNum in '..\gmLeads\ufrmSelectJobNum.pas' {frmSelectJobNum},
  ufrmSelectProductLineBids in '..\gmLeads\ufrmSelectProductLineBids.pas' {frmSelectProductLineBids},
  ufrmShowroomMeetings in '..\gmLeads\ufrmShowroomMeetings.pas' {frmShowroomMeetings},
  ufrmSimilarItems in '..\gmLeads\ufrmSimilarItems.pas' {frmSimilarItems},
  ufrmSiteReadyChangeLog in '..\gmLeads\ufrmSiteReadyChangeLog.pas' {frmSiteReadyChangeLog},
  ufrmSiteReadyHistory in '..\gmLeads\ufrmSiteReadyHistory.pas' {frmSiteReadyHistory},
  ufrmStatusInfo in '..\gmLeads\ufrmStatusInfo.pas' {frmStatusInfo},
  ufrmTPDataEntry in '..\gmLeads\ufrmTPDataEntry.pas' {frmTPDataEntry},
  ufrmWindowBidSoldFinalized in '..\gmLeads\ufrmWindowBidSoldFinalized.pas' {frmWindowBidSoldFinalized},
  uTimers in '..\gmLeads\uTimers.pas' {dmTimers: TDataModule},
  udmMethodOfContactForBusiness in '..\gmMethodOfContactBusiness\udmMethodOfContactForBusiness.pas' {dmMethodOfContactForBusiness: TDataModule},
  ufrmMethodOfContactForBusiness in '..\gmMethodOfContactBusiness\ufrmMethodOfContactForBusiness.pas' {frmMethodOfContactForBusiness},
  ufrmMethodOfContactForBusinessDEF in '..\gmMethodOfContactBusiness\ufrmMethodOfContactForBusinessDEF.pas' {frmMethodOfContactForBusinessDEF},
  udmMTO in '..\gmMTO\udmMTO.pas' {dmMTO: TDataModule},
  ufrmMTO in '..\gmMTO\ufrmMTO.pas' {frmMTO},
  ufrmMTOAdd in '..\gmMTO\ufrmMTOAdd.pas' {frmMTOAdd},
  ufrmMTOChangeLogHistory in '..\gmMTO\ufrmMTOChangeLogHistory.pas' {frmMTOChangeLogHistory},
  ufrmMTOCopy in '..\gmMTO\ufrmMTOCopy.pas' {frmMTOCopy},
  ufrmMTODateRange in '..\gmMTO\ufrmMTODateRange.pas' {frmMTODateRange},
  ufrmMTOFind in '..\gmMTO\ufrmMTOFind.pas' {frmMTOFind},
  ufrmMTOFindGLCode in '..\gmMTO\ufrmMTOFindGLCode.pas' {frmMTOFindGLCode},
  ufrmMTOImport in '..\gmMTO\ufrmMTOImport.pas' {frmMTOImport},
  ufrmMTOInventoryAudit in '..\gmMTO\ufrmMTOInventoryAudit.pas',
  ufrmMTOItems in '..\gmMTO\ufrmMTOItems.pas' {frmMTOItems},
  ufrmMTOItemTaxable in '..\gmMTO\ufrmMTOItemTaxable.pas' {frmMTOItemTaxable},
  ufrmMTOOptions in '..\gmMTO\ufrmMTOOptions.pas' {frmMTOOptions},
  ufrmMTOOrderMaterials in '..\gmMTO\ufrmMTOOrderMaterials.pas',
  ufrmMTOParts in '..\gmMTO\ufrmMTOParts.pas' {frmMTOParts},
  ufrmMTOPOInfo in '..\gmMTO\ufrmMTOPOInfo.pas' {frmMTOPOInfo},
  ufrmMTOPOPrint in '..\gmMTO\ufrmMTOPOPrint.pas' {frmMTOPOPrint},
  ufrmMTOPOVendors in '..\gmMTO\ufrmMTOPOVendors.pas' {frmMTOPOVendors},
  ufrmMTOPrintPO in '..\gmMTO\ufrmMTOPrintPO.pas' {frmMTOPrintPO},
  ufrmMTOProduct in '..\gmMTO\ufrmMTOProduct.pas' {frmMTOProduct},
  ufrmMTOScanAudit in '..\gmMTO\ufrmMTOScanAudit.pas',
  ufrmMTOLabels in '..\gmMTOLabels\ufrmMTOLabels.pas',
  udmOperations in '..\gmOperations\udmOperations.pas' {dmOperations: TDataModule},
  ufrmJobScheduleCalendar in '..\gmOperations\ufrmJobScheduleCalendar.pas' {frmJobScheduleCalendar},
  ufrmJobScheduleDatesChangeLog in '..\gmOperations\ufrmJobScheduleDatesChangeLog.pas' {frmJobScheduleDatesChangeLog},
  ufrmJobScheduleDaysChangeLog in '..\gmOperations\ufrmJobScheduleDaysChangeLog.pas' {frmJobScheduleDaysChangeLog},
  ufrmJobScheduleMultiCalendar in '..\gmOperations\ufrmJobScheduleMultiCalendar.pas' {frmJobScheduleMultiCalendar},
  ufrmOperationsJobSchedule in '..\gmOperations\ufrmOperationsJobSchedule.pas' {frmOperationsJobSchedule},
  ufrmPDSCalendar in '..\gmOperations\ufrmPDSCalendar.pas' {frmPDSCalendar},
  ufrmPOSplitDEF in '..\gmOperations\ufrmPOSplitDEF.pas' {frmPOSplitDEF},
  ufrmPOSplits in '..\gmOperations\ufrmPOSplits.pas' {frmPOSplits},
  ufrmProductCostingDEF in '..\gmOperations\ufrmProductCostingDEF.pas' {frmProductCostingDEF},
  ufrmPurchaseOrderPayments in '..\gmOperations\ufrmPurchaseOrderPayments.pas' {frmPurchaseOrderPayments},
  udmOptionChoices in '..\gmOptionChoices\udmOptionChoices.pas' {dmOptionChoices: TDataModule},
  ufrmDoorStyles in '..\gmOptionChoices\ufrmDoorStyles.pas',
  ufrmFinishes in '..\gmOptionChoices\ufrmFinishes.pas',
  ufrmFinishesGroup in '..\gmOptionChoices\ufrmFinishesGroup.pas',
  ufrmHardwareApplications in '..\gmOptionChoices\ufrmHardwareApplications.pas',
  ufrmHardwareCenters in '..\gmOptionChoices\ufrmHardwareCenters.pas',
  ufrmHardwareFinishes in '..\gmOptionChoices\ufrmHardwareFinishes.pas',
  ufrmHardwareFinishesGroup in '..\gmOptionChoices\ufrmHardwareFinishesGroup.pas',
  ufrmHardwareSizes in '..\gmOptionChoices\ufrmHardwareSizes.pas',
  ufrmHardwareSKUDEF in '..\gmOptionChoices\ufrmHardwareSKUDEF.pas',
  ufrmHardwareSKUs in '..\gmOptionChoices\ufrmHardwareSKUs.pas',
  ufrmHardwareStyles in '..\gmOptionChoices\ufrmHardwareStyles.pas',
  ufrmHardwareStyleSizeCenter in '..\gmOptionChoices\ufrmHardwareStyleSizeCenter.pas',
  ufrmKnobsImage in '..\gmOptionChoices\ufrmKnobsImage.pas',
  ufrmWoodDoorStyles in '..\gmOptionChoices\ufrmWoodDoorStyles.pas',
  ufrmWoodDoorStylesDEF in '..\gmOptionChoices\ufrmWoodDoorStylesDEF.pas',
  ufrmWoodFinishes in '..\gmOptionChoices\ufrmWoodFinishes.pas',
  ufrmWoodFinishesDEF in '..\gmOptionChoices\ufrmWoodFinishesDEF.pas',
  ufrmWoodTypes in '..\gmOptionChoices\ufrmWoodTypes.pas',
  udmOptionsPricing in '..\gmOptionsPricing\udmOptionsPricing.pas',
  ufrmCalDoorConstructionsDEF in '..\gmOptionsPricing\ufrmCalDoorConstructionsDEF.pas',
  ufrmCalDoorPanelsDEF in '..\gmOptionsPricing\ufrmCalDoorPanelsDEF.pas',
  ufrmCaldoorPricing in '..\gmOptionsPricing\ufrmCaldoorPricing.pas',
  ufrmCalDoorRailSizesDEF in '..\gmOptionsPricing\ufrmCalDoorRailSizesDEF.pas',
  ufrmCalDoorsDEF in '..\gmOptionsPricing\ufrmCalDoorsDEF.pas',
  ufrmCalDoorStyleSizesDEF in '..\gmOptionsPricing\ufrmCalDoorStyleSizesDEF.pas',
  ufrmCalDoorWoodTypesDEF in '..\gmOptionsPricing\ufrmCalDoorWoodTypesDEF.pas',
  ufrmFinishMaterials in '..\gmOptionsPricing\ufrmFinishMaterials.pas',
  ufrmMaterialsDEF in '..\gmOptionsPricing\ufrmMaterialsDEF.pas',
  ufrmNewOptionPricingItem in '..\gmOptionsPricing\ufrmNewOptionPricingItem.pas',
  ufrmOptionsPricing in '..\gmOptionsPricing\ufrmOptionsPricing.pas',
  ufrmOptionsPricingForm in '..\gmOptionsPricing\ufrmOptionsPricingForm.pas',
  udmOptionsSelector in '..\gmOptionsSelector\udmOptionsSelector.pas' {dmOptionsSelector: TDataModule},
  ufrmBillingSheet in '..\gmOptionsSelector\ufrmBillingSheet.pas',
  ufrmGroupsDEF in '..\gmOptionsSelector\ufrmGroupsDEF.pas',
  ufrmLastUpdateCommentsDEF in '..\gmOptionsSelector\ufrmLastUpdateCommentsDEF.pas',
  ufrmLotSelectionVersions in '..\gmOptionsSelector\ufrmLotSelectionVersions.pas' {frmLotSelectionVersions},
  ufrmOptionsGroups in '..\gmOptionsSelector\ufrmOptionsGroups.pas',
  ufrmOptionsProgramRules in '..\gmOptionsSelector\ufrmOptionsProgramRules.pas',
  ufrmOptionsSelector in '..\gmOptionsSelector\ufrmOptionsSelector.pas',
  ufrmOptionsSelectorDEF in '..\gmOptionsSelector\ufrmOptionsSelectorDEF.pas' {frmOptionsSelectorDEF},
  ufrmPrintCustomerApproval in '..\gmOptionsSelector\ufrmPrintCustomerApproval.pas',
  ufrmPrintCustomerCopy in '..\gmOptionsSelector\ufrmPrintCustomerCopy.pas',
  ufrmPrintPORequest in '..\gmOptionsSelector\ufrmPrintPORequest.pas',
  ufrmPrintSelections in '..\gmOptionsSelector\ufrmPrintSelections.pas',
  ufrmStructuralOptionsAffected in '..\gmOptionsSelector\ufrmStructuralOptionsAffected.pas',
  ufrmVersionChangeLogDEF in '..\gmOptionsSelector\ufrmVersionChangeLogDEF.pas',
  ufrmViewOptionsSelector in '..\gmOptionsSelector\ufrmViewOptionsSelector.pas' {frmViewOptionsSelector},
  udmPCOCategories in '..\gmPCOCategories\udmPCOCategories.pas' {dmPCOCategories: TDataModule},
  ufrmPCOCategories in '..\gmPCOCategories\ufrmPCOCategories.pas' {frmPCOCategories},
  ufrmPCOCategoriesDEF in '..\gmPCOCategories\ufrmPCOCategoriesDEF.pas' {frmPCOCategoriesDEF},
  udmPCOs in '..\gmPCOs\udmPCOs.pas' {dmPCOs: TDataModule},
  ufrmCategoryPCOStatusDEF in '..\gmPCOs\ufrmCategoryPCOStatusDEF.pas',
  ufrmChangeLogLotPCO in '..\gmPCOs\ufrmChangeLogLotPCO.pas',
  ufrmChangeLogProjectPlanOverallStatus in '..\gmPCOs\ufrmChangeLogProjectPlanOverallStatus.pas',
  ufrmLateChanges in '..\gmPCOs\ufrmLateChanges.pas',
  ufrmLotAssignmentConfirmation in '..\gmPCOs\ufrmLotAssignmentConfirmation.pas',
  ufrmLotPCO in '..\gmPCOs\ufrmLotPCO.pas',
  ufrmLotProcessingInformation in '..\gmPCOs\ufrmLotProcessingInformation.pas',
  ufrmLots in '..\gmPCOs\ufrmLots.pas' {frmLots},
  ufrmPCOs in '..\gmPCOs\ufrmPCOs.pas' {frmPCOs},
  ufrmPCOsDEF in '..\gmPCOs\ufrmPCOsDEF.pas' {frmPCOsDEF},
  ufrmPlanPCOStatus in '..\gmPCOs\ufrmPlanPCOStatus.pas' {frmPlanPCOStatus},
  udmPCOStatus in '..\gmPCOStatus\udmPCOStatus.pas' {dmPCOStatus: TDataModule},
  ufrmPCOStatus in '..\gmPCOStatus\ufrmPCOStatus.pas',
  udmPCOTasks in '..\gmPCOTasks\udmPCOTasks.pas' {dmPCOTasks: TDataModule},
  ufrmPCOTasks in '..\gmPCOTasks\ufrmPCOTasks.pas' {frmPCOTasks},
  ufrmPCOTasksDEF in '..\gmPCOTasks\ufrmPCOTasksDEF.pas' {frmPCOTasksDEF},
  udmPermitClosedReason in '..\gmPermitClosedReason\udmPermitClosedReason.pas' {dmPermitClosedReason: TDataModule},
  ufrmPermitClosedReason in '..\gmPermitClosedReason\ufrmPermitClosedReason.pas' {frmPermitClosedReason},
  ufrmPermitClosedReasonDEF in '..\gmPermitClosedReason\ufrmPermitClosedReasonDEF.pas' {frmPermitClosedReasonDEF},
  udmJobLeads in '..\gmPermitLeads\udmJobLeads.pas' {dmJobLeads: TDataModule},
  udmPermitContact in '..\gmPermitLeads\udmPermitContact.pas' {dmPermitContact: TDataModule},
  ufrmChangeLogAssigned in '..\gmPermitLeads\ufrmChangeLogAssigned.pas' {frmChangeLogAssigned},
  ufrmClosePermit in '..\gmPermitLeads\ufrmClosePermit.pas' {frmClosePermit},
  ufrmContractorPermits in '..\gmPermitLeads\ufrmContractorPermits.pas' {frmContractorPermits},
  ufrmDuplicateBids in '..\gmPermitLeads\ufrmDuplicateBids.pas' {frmDuplicateBids},
  ufrmIgnoreReason in '..\gmPermitLeads\ufrmIgnoreReason.pas' {frmIgnoreReason},
  ufrmJobsAssignedToPermit in '..\gmPermitLeads\ufrmJobsAssignedToPermit.pas' {frmJobsAssignedToPermit},
  ufrmPermitAcctMgrChangeLog in '..\gmPermitLeads\ufrmPermitAcctMgrChangeLog.pas' {frmPermitAcctMgrChangeLog},
  ufrmPermitContact in '..\gmPermitLeads\ufrmPermitContact.pas' {frmPermitContact},
  ufrmPermitMaintenance in '..\gmPermitLeads\ufrmPermitMaintenance.pas' {frmPermitMaint},
  ufrmPermitsDateRange in '..\gmPermitLeads\ufrmPermitsDateRange.pas' {frmPermitsDateRange},
  ufrmPossibleJobMatches in '..\gmPermitLeads\ufrmPossibleJobMatches.pas' {frmPossibleJobMatches},
  ufrmPossiblePermitMatches in '..\gmPermitLeads\ufrmPossiblePermitMatches.pas' {frmPossiblePermitMatches},
  udmJobSearchProduction in '..\gmProdSchedule\udmJobSearchProduction.pas' {dmJobSearchProduction: TDataModule},
  udmProdSchedule in '..\gmProdSchedule\udmProdSchedule.pas' {dmProdSchedule: TDataModule},
  udmProductionSiteIssues in '..\gmProdSchedule\udmProductionSiteIssues.pas',
  udmProjectContacts in '..\gmProdSchedule\udmProjectContacts.pas',
  udmProjectDetails in '..\gmProdSchedule\udmProjectDetails.pas' {dmProjectDetails: TDataModule},
  udmSalesIssuesByProject in '..\gmProdSchedule\udmSalesIssuesByProject.pas',
  ufrmAddJob in '..\gmProdSchedule\ufrmAddJob.pas',
  ufrmArchitecturalDesignerPlanDEF in '..\gmProdSchedule\ufrmArchitecturalDesignerPlanDEF.pas',
  ufrmArchitecturalDesignerPlanHistory in '..\gmProdSchedule\ufrmArchitecturalDesignerPlanHistory.pas',
  ufrmAssignContact in '..\gmProdSchedule\ufrmAssignContact.pas' {frmAssignContact},
  ufrmAssignedEmployee in '..\gmProdSchedule\ufrmAssignedEmployee.pas' {frmAssignedEmployee},
  ufrmAuditedFields in '..\gmProdSchedule\ufrmAuditedFields.pas',
  ufrmBidLogDEF in '..\gmProdSchedule\ufrmBidLogDEF.pas' {frmBidLogDEF},
  ufrmChangeLogCustomerMeeting in '..\gmProdSchedule\ufrmChangeLogCustomerMeeting.pas',
  ufrmChangeLogLotStatus in '..\gmProdSchedule\ufrmChangeLogLotStatus.pas' {frmChangeLogLotStatus},
  ufrmChangeLogProjectComments in '..\gmProdSchedule\ufrmChangeLogProjectComments.pas',
  ufrmChangeOrderCancel in '..\gmProdSchedule\ufrmChangeOrderCancel.pas',
  ufrmChangeOrderDEF in '..\gmProdSchedule\ufrmChangeOrderDEF.pas',
  ufrmChangeOrderHistory in '..\gmProdSchedule\ufrmChangeOrderHistory.pas',
  ufrmClosePDBid in '..\gmProdSchedule\ufrmClosePDBid.pas' {frmClosePDBid},
  ufrmClosingReportStatus in '..\gmProdSchedule\ufrmClosingReportStatus.pas',
  ufrmClosingReportStatusDEF in '..\gmProdSchedule\ufrmClosingReportStatusDEF.pas',
  ufrmConstructionDocsLinkDEF in '..\gmProdSchedule\ufrmConstructionDocsLinkDEF.pas',
  ufrmConstructionStatusDEF in '..\gmProdSchedule\ufrmConstructionStatusDEF.pas',
  ufrmConstructionStatusEffectsDEF in '..\gmProdSchedule\ufrmConstructionStatusEffectsDEF.pas',
  ufrmContractAmendmentDEF in '..\gmProdSchedule\ufrmContractAmendmentDEF.pas' {frmContractAmendmentDEF},
  ufrmContractAmendments in '..\gmProdSchedule\ufrmContractAmendments.pas' {frmContractAmendments},
  ufrmCustomerReport in '..\gmProdSchedule\ufrmCustomerReport.pas' {frmCustomerReport},
  ufrmDateVariables in '..\gmProdSchedule\ufrmDateVariables.pas' {frmDateVariables},
  ufrmFieldMeasureRequired in '..\gmProdSchedule\ufrmFieldMeasureRequired.pas' {frmFieldMeasureRequired},
  ufrmGreenFolderComp in '..\gmProdSchedule\ufrmGreenFolderComp.pas' {frmGreenFolderComp},
  ufrmIssueTypesDEF in '..\gmProdSchedule\ufrmIssueTypesDEF.pas',
  ufrmJobAudits in '..\gmProdSchedule\ufrmJobAudits.pas',
  ufrmJobFolderLinkDEF in '..\gmProdSchedule\ufrmJobFolderLinkDEF.pas',
  ufrmJobRepair in '..\gmProdSchedule\ufrmJobRepair.pas' {frmJobRepair},
  ufrmJobSearchProduction in '..\gmProdSchedule\ufrmJobSearchProduction.pas' {frmJobSearchProduction},
  ufrmJobSiteInfo in '..\gmProdSchedule\ufrmJobSiteInfo.pas' {frmJobSiteInfo},
  ufrmJobTaskTime in '..\gmProdSchedule\ufrmJobTaskTime.pas' {frmJobTaskTime},
  ufrmJobWOList in '..\gmProdSchedule\ufrmJobWOList.pas' {frmJobWOList},
  ufrmLargeImagePreview in '..\gmProdSchedule\ufrmLargeImagePreview.pas',
  ufrmLotStatusesDEF in '..\gmProdSchedule\ufrmLotStatusesDEF.pas' {frmLotStatusesDEF},
  ufrmMISC in '..\gmProdSchedule\ufrmMISC.pas' {frmMisc},
  ufrmMissingInformation in '..\gmProdSchedule\ufrmMissingInformation.pas',
  ufrmMoveSelectionHoldJobs in '..\gmProdSchedule\ufrmMoveSelectionHoldJobs.pas' {frmMoveSelectionHoldJobs},
  ufrmNRT in '..\gmProdSchedule\ufrmNRT.pas' {frmNRT},
  ufrmOptionsChoices in '..\gmProdSchedule\ufrmOptionsChoices.pas',
  ufrmOptionsSelections in '..\gmProdSchedule\ufrmOptionsSelections.pas',
  ufrmPCTPMList in '..\gmProdSchedule\ufrmPCTPMList.pas' {frmPCTPMList},
  ufrmPickProject in '..\gmProdSchedule\ufrmPickProject.pas' {frmPickProject},
  ufrmPlanLotInfo in '..\gmProdSchedule\ufrmPlanLotInfo.pas' {frmPlanLotInfo},
  ufrmPrintingSchedules in '..\gmProdSchedule\ufrmPrintingSchedules.pas' {frmPrintingSchedules},
  ufrmProcessImprovementByProject in '..\gmProdSchedule\ufrmProcessImprovementByProject.pas',
  ufrmProdSchedule in '..\gmProdSchedule\ufrmProdSchedule.pas' {frmProdSchedule},
  ufrmProdSchedulePCO in '..\gmProdSchedule\ufrmProdSchedulePCO.pas',
  ufrmProductionCustomerNameDEF in '..\gmProdSchedule\ufrmProductionCustomerNameDEF.pas',
  ufrmProductionSiteIssues in '..\gmProdSchedule\ufrmProductionSiteIssues.pas',
  ufrmProductionSiteIssuesDEF in '..\gmProdSchedule\ufrmProductionSiteIssuesDEF.pas',
  ufrmProductionUnassignedErrors in '..\gmProdSchedule\ufrmProductionUnassignedErrors.pas',
  ufrmProductNotes in '..\gmProdSchedule\ufrmProductNotes.pas' {frmProductNotes},
  ufrmProjectAssignRole in '..\gmProdSchedule\ufrmProjectAssignRole.pas',
  ufrmProjectBaseDetails in '..\gmProdSchedule\ufrmProjectBaseDetails.pas',
  ufrmProjectBaseHouseContracts in '..\gmProdSchedule\ufrmProjectBaseHouseContracts.pas',
  ufrmProjectBidHistory in '..\gmProdSchedule\ufrmProjectBidHistory.pas',
  ufrmProjectBidRevisionDEF in '..\gmProdSchedule\ufrmProjectBidRevisionDEF.pas',
  ufrmProjectDetails in '..\gmProdSchedule\ufrmProjectDetails.pas' {frmProjectDetails},
  ufrmProjectNoConcerns in '..\gmProdSchedule\ufrmProjectNoConcerns.pas',
  ufrmProjectNoConcernsReport in '..\gmProdSchedule\ufrmProjectNoConcernsReport.pas',
  ufrmProjectNoIssues in '..\gmProdSchedule\ufrmProjectNoIssues.pas',
  ufrmProjectNoIssuesReport in '..\gmProdSchedule\ufrmProjectNoIssuesReport.pas',
  ufrmProjectOverview in '..\gmProdSchedule\ufrmProjectOverview.pas',
  ufrmProjectPCOs in '..\gmProdSchedule\ufrmProjectPCOs.pas' {frmProjectPCOs},
  ufrmProjectRevisionTracking in '..\gmProdSchedule\ufrmProjectRevisionTracking.pas' {frmProjectRevisionTracking},
  ufrmProjectSiteConcerns in '..\gmProdSchedule\ufrmProjectSiteConcerns.pas',
  ufrmProjectTypes in '..\gmProdSchedule\ufrmProjectTypes.pas',
  ufrmProposalsForm in '..\gmProdSchedule\ufrmProposalsForm.pas' {frmProposalsForm},
  ufrmPSJobContactDEF in '..\gmProdSchedule\ufrmPSJobContactDEF.pas' {frmPSJobContactDEF},
  ufrmReassign in '..\gmProdSchedule\ufrmReassign.pas',
  ufrmReconcileTasks in '..\gmProdSchedule\ufrmReconcileTasks.pas' {frmReconcileTasks},
  ufrmReleaseInfo in '..\gmProdSchedule\ufrmReleaseInfo.pas' {frmReleaseInfo},
  ufrmRequestForAction in '..\gmProdSchedule\ufrmRequestForAction.pas' {frmRequestForAction},
  ufrmRetailPDReport in '..\gmProdSchedule\ufrmRetailPDReport.pas' {frmRetailPDSales},
  ufrmRetailPricing in '..\gmProdSchedule\ufrmRetailPricing.pas',
  ufrmRevisionTrackingDEF in '..\gmProdSchedule\ufrmRevisionTrackingDEF.pas' {frmRevisionTrackingDEF},
  ufrmSalesIssuesByProject in '..\gmProdSchedule\ufrmSalesIssuesByProject.pas',
  ufrmSchedulingDEF in '..\gmProdSchedule\ufrmSchedulingDEF.pas' {frmSchedulingDEF},
  ufrmSelectContractAmendment in '..\gmProdSchedule\ufrmSelectContractAmendment.pas' {frmSelectContractAmendment},
  ufrmSelectionsForm in '..\gmProdSchedule\ufrmSelectionsForm.pas' {frmSelectionsForm},
  ufrmSelectionsProcessed in '..\gmProdSchedule\ufrmSelectionsProcessed.pas' {frmSelectionsProcessed},
  ufrmSelectionsSchedForm in '..\gmProdSchedule\ufrmSelectionsSchedForm.pas' {frmSelectionsSchedForm},
  ufrmSelectionsStage in '..\gmProdSchedule\ufrmSelectionsStage.pas',
  ufrmSurveyForm in '..\gmProdSchedule\ufrmSurveyForm.pas' {frmSurveyForm},
  ufrmTaskList in '..\gmProdSchedule\ufrmTaskList.pas' {frmTaskList},
  ufrmUpgradesProgram in '..\gmProdSchedule\ufrmUpgradesProgram.pas',
  ufrmWOBillingDEF in '..\gmProdSchedule\ufrmWOBillingDEF.pas' {frmWOBillingDEF},
  udmProductGFCIssues in '..\gmProductGFCIssues\udmProductGFCIssues.pas' {dmProductGFCIssues: TDataModule},
  ufrmGFCIssueCategories in '..\gmProductGFCIssues\ufrmGFCIssueCategories.pas' {frmGFCIssueCategories},
  ufrmGFCIssueTypes in '..\gmProductGFCIssues\ufrmGFCIssueTypes.pas' {frmGFCIssueTypes},
  ufrmProductGFCIssuesDEF in '..\gmProductGFCIssues\ufrmProductGFCIssuesDEF.pas' {frmProductGFCIssuesDEF},
  udmProductLineAudit in '..\gmProductLineAudit\udmProductLineAudit.pas' {dmProductLineAudit: TDataModule},
  ufrmProductLineAudit in '..\gmProductLineAudit\ufrmProductLineAudit.pas' {frmProductLineAudit},
  ufrmProductLineScore in '..\gmProductLineAudit\ufrmProductLineScore.pas' {frmProductLineScore},
  udmProductMeasureIssues in '..\gmProductMeasureIssues\udmProductMeasureIssues.pas' {dmProductMeasureIssues: TDataModule},
  ufrmMeasureIssueCategories in '..\gmProductMeasureIssues\ufrmMeasureIssueCategories.pas' {frmMeasureIssueCategories},
  ufrmMeasureIssueTypes in '..\gmProductMeasureIssues\ufrmMeasureIssueTypes.pas' {frmMeasureIssueTypes},
  ufrmProductMeasureIssuesDEF in '..\gmProductMeasureIssues\ufrmProductMeasureIssuesDEF.pas' {frmProductMeasureIssuesDEF},
  udmProductReworks in '..\gmProductProcessImprovement\udmProductReworks.pas' {dmProductReworks: TDataModule},
  ufrmMainErrorsDEF in '..\gmProductProcessImprovement\ufrmMainErrorsDEF.pas' {frmMainErrorsDEF},
  ufrmProductErrorCost in '..\gmProductProcessImprovement\ufrmProductErrorCost.pas' {dmTimers: TDataModule},
  ufrmProductReWorkDEF in '..\gmProductProcessImprovement\ufrmProductReWorkDEF.pas' {frmProductReWorkDEF},
  ufrmUploadErrorDocs in '..\gmProductProcessImprovement\ufrmUploadErrorDocs.pas' {frmUploadErrorDocs},
  udmProductProjectSchedule in '..\gmProductProjectSchedule\udmProductProjectSchedule.pas' {dmProductProjectSchedule: TDataModule},
  ufrmAddProjectTasks in '..\gmProductProjectSchedule\ufrmAddProjectTasks.pas',
  ufrmJobSchedule in '..\gmProductProjectSchedule\ufrmJobSchedule.pas',
  ufrmJobScheduleDEF in '..\gmProductProjectSchedule\ufrmJobScheduleDEF.pas' {frmJobScheduleDEF},
  udmOptions in '..\gmProjectPlansAmendments\udmOptions.pas' {dmOptions: TDataModule},
  udmProjectPlansAmendments in '..\gmProjectPlansAmendments\udmProjectPlansAmendments.pas' {dmProjectPlansAmendments: TDataModule},
  ufrmAPCSpecificationsDEF in '..\gmProjectPlansAmendments\ufrmAPCSpecificationsDEF.pas',
  ufrmApprovedDrawingsDEF in '..\gmProjectPlansAmendments\ufrmApprovedDrawingsDEF.pas',
  ufrmArchitecturalImage in '..\gmProjectPlansAmendments\ufrmArchitecturalImage.pas' {frmArchitecturalImage},
  ufrmAssignOptiontoRooms in '..\gmProjectPlansAmendments\ufrmAssignOptiontoRooms.pas' {frmAssignOptiontoRooms},
  ufrmBaseHousePCOStatusDEF in '..\gmProjectPlansAmendments\ufrmBaseHousePCOStatusDEF.pas',
  ufrmBuyerOptionsProgramDEF in '..\gmProjectPlansAmendments\ufrmBuyerOptionsProgramDEF.pas',
  ufrmCabinetOptionsProgramDEF in '..\gmProjectPlansAmendments\ufrmCabinetOptionsProgramDEF.pas',
  ufrmChangeLogMasterCabinetFilesStatus in '..\gmProjectPlansAmendments\ufrmChangeLogMasterCabinetFilesStatus.pas',
  ufrmChangeLogMCFPlansStatus in '..\gmProjectPlansAmendments\ufrmChangeLogMCFPlansStatus.pas',
  ufrmChangeLogPCOStatus in '..\gmProjectPlansAmendments\ufrmChangeLogPCOStatus.pas',
  ufrmContractAddendumDEF in '..\gmProjectPlansAmendments\ufrmContractAddendumDEF.pas',
  ufrmFieldMeasureBooksDEF in '..\gmProjectPlansAmendments\ufrmFieldMeasureBooksDEF.pas' {dmTimers: TDataModule},
  ufrmLargeImage in '..\gmProjectPlansAmendments\ufrmLargeImage.pas' {frmLargeImage},
  ufrmMasterCabinetFileDEF in '..\gmProjectPlansAmendments\ufrmMasterCabinetFileDEF.pas',
  ufrmMasterContractDEF in '..\gmProjectPlansAmendments\ufrmMasterContractDEF.pas',
  ufrmMerchandisingDrawingsDEF in '..\gmProjectPlansAmendments\ufrmMerchandisingDrawingsDEF.pas',
  ufrmOptionChoiceSelectionsDEF in '..\gmProjectPlansAmendments\ufrmOptionChoiceSelectionsDEF.pas',
  ufrmOptionRulesDEF in '..\gmProjectPlansAmendments\ufrmOptionRulesDEF.pas',
  ufrmOptionsPriceDEF in '..\gmProjectPlansAmendments\ufrmOptionsPriceDEF.pas',
  ufrmOptionsPricingProgramDEF in '..\gmProjectPlansAmendments\ufrmOptionsPricingProgramDEF.pas' {frmOptionsPricingProgramDEF},
  ufrmPlanOptionsPricingDEF in '..\gmProjectPlansAmendments\ufrmPlanOptionsPricingDEF.pas' {frmPlanOptionsPricingDEF},
  ufrmPlanRoomDEF in '..\gmProjectPlansAmendments\ufrmPlanRoomDEF.pas',
  ufrmPlanRooms in '..\gmProjectPlansAmendments\ufrmPlanRooms.pas' {frmPlanRooms},
  ufrmPMOptionsProgram in '..\gmProjectPlansAmendments\ufrmPMOptionsProgram.pas' {frmPMOptionsProgram},
  ufrmProjectPlansAmendments in '..\gmProjectPlansAmendments\ufrmProjectPlansAmendments.pas',
  ufrmProjectRoomsDEF in '..\gmProjectPlansAmendments\ufrmProjectRoomsDEF.pas',
  ufrmRepeatableCount in '..\gmProjectPlansAmendments\ufrmRepeatableCount.pas',
  ufrmRoomCategoriesDEF in '..\gmProjectPlansAmendments\ufrmRoomCategoriesDEF.pas',
  ufrmRoomImage in '..\gmProjectPlansAmendments\ufrmRoomImage.pas',
  ufrmRoomLocationsDEF in '..\gmProjectPlansAmendments\ufrmRoomLocationsDEF.pas' {frmRoomLocationsDEF},
  ufrmRoomsDEF in '..\gmProjectPlansAmendments\ufrmRoomsDEF.pas',
  ufrmRoomTypesDEF in '..\gmProjectPlansAmendments\ufrmRoomTypesDEF.pas',
  ufrmSelectOptionsProgram in '..\gmProjectPlansAmendments\ufrmSelectOptionsProgram.pas',
  udmProjectTimeline in '..\gmProjectTimeline\udmProjectTimeline.pas' {dmProjectTimeline: TDataModule},
  ufrmAmendmentDEF in '..\gmProjectTimeline\ufrmAmendmentDEF.pas' {frmAmendmentDEF},
  ufrmAmendmentPlanInfo in '..\gmProjectTimeline\ufrmAmendmentPlanInfo.pas',
  ufrmArchitecturalChangeDEF in '..\gmProjectTimeline\ufrmArchitecturalChangeDEF.pas',
  ufrmArchitecturalPlanInfo in '..\gmProjectTimeline\ufrmArchitecturalPlanInfo.pas',
  ufrmConcernCategoriesDEF in '..\gmProjectTimeline\ufrmConcernCategoriesDEF.pas',
  ufrmConcernTypesDEF in '..\gmProjectTimeline\ufrmConcernTypesDEF.pas',
  ufrmNoConcernsDEF in '..\gmProjectTimeline\ufrmNoConcernsDEF.pas',
  ufrmNoIssuesDEF in '..\gmProjectTimeline\ufrmNoIssuesDEF.pas',
  ufrmPlanDEF in '..\gmProjectTimeline\ufrmPlanDEF.pas',
  ufrmProjectDEF in '..\gmProjectTimeline\ufrmProjectDEF.pas' {frmProjectDEF},
  ufrmProjectJobList in '..\gmProjectTimeline\ufrmProjectJobList.pas' {frmProjectJobList},
  ufrmProjectPackages in '..\gmProjectTimeline\ufrmProjectPackages.pas',
  ufrmProjectPlans in '..\gmProjectTimeline\ufrmProjectPlans.pas',
  ufrmProjects in '..\gmProjectTimeline\ufrmProjects.pas' {frmProjects},
  ufrmProjectScheduleDEF in '..\gmProjectTimeline\ufrmProjectScheduleDEF.pas',
  ufrmProjectSetup in '..\gmProjectTimeline\ufrmProjectSetup.pas',
  udmPurchaseOrders in '..\gmPurchaseOrders\udmPurchaseOrders.pas' {dmPurchaseOrders: TDataModule},
  ufrmPurchaseOrderADJ in '..\gmPurchaseOrders\ufrmPurchaseOrderADJ.pas' {frmPurchaseOrderADJ},
  ufrmPurchaseOrderDEF in '..\gmPurchaseOrders\ufrmPurchaseOrderDEF.pas' {frmPurchaseOrderDEF},
  ufrmPurchaseOrderEDIT in '..\gmPurchaseOrders\ufrmPurchaseOrderEDIT.pas' {frmPurchaseOrderEDIT},
  udmActiveBids in '..\gmReports\Reports\gmActiveBids\udmActiveBids.pas' {dmActiveBids: TDataModule},
  ufrmActiveBids in '..\gmReports\Reports\gmActiveBids\ufrmActiveBids.pas' {frmActiveBids},
  ufrmWeekPicker in '..\gmReports\Reports\gmActiveBids\ufrmWeekPicker.pas' {frmWeekPicker},
  udmActiveSales in '..\gmReports\Reports\gmActiveSales\udmActiveSales.pas' {dmActiveSales: TDataModule},
  ufrmActiveSales in '..\gmReports\Reports\gmActiveSales\ufrmActiveSales.pas' {frmActiveSales},
  ufrmDayPicker in '..\gmReports\Reports\gmActiveSales\ufrmDayPicker.pas' {frmDayPicker},
  udmBidFollowUpReport in '..\gmReports\Reports\gmBidFollowUpReport\udmBidFollowUpReport.pas' {dmBidFollowUpReport: TDataModule},
  ufrmBidFollowUpReport in '..\gmReports\Reports\gmBidFollowUpReport\ufrmBidFollowUpReport.pas' {frmBidFollowUpReport},
  udmBidReport in '..\gmReports\Reports\gmBidReport\udmBidReport.pas' {dmBidReport: TDataModule},
  ufrmBidComments in '..\gmReports\Reports\gmBidReport\ufrmBidComments.pas' {frmBidComments},
  ufrmBidReport in '..\gmReports\Reports\gmBidReport\ufrmBidReport.pas' {frmBidReport},
  udmContStatus in '..\gmReports\Reports\gmContStatus\udmContStatus.pas' {dmContStatus: TDataModule},
  ufrmContStatus in '..\gmReports\Reports\gmContStatus\ufrmContStatus.pas',
  udmCustomerFollowups in '..\gmReports\Reports\gmCustomerFollowups\udmCustomerFollowups.pas' {dmCustomerFollowups: TDataModule},
  ufrmCustomerAllFollowUps in '..\gmReports\Reports\gmCustomerFollowups\ufrmCustomerAllFollowUps.pas' {frmCustomerAllFollowUps},
  ufrmSRChangelog in '..\gmReports\Reports\gmCustomerFollowups\ufrmSRChangelog.pas' {frmSRChangelog},
  udmDoorOrderReport in '..\gmReports\Reports\gmDoorOrdersReport\udmDoorOrderReport.pas' {dmDoorOrderReport: TDataModule},
  ufrmDoorOrderingDEF in '..\gmReports\Reports\gmDoorOrdersReport\ufrmDoorOrderingDEF.pas' {frmDoorOrderingDEF},
  ufrmDoorOrderingFinish in '..\gmReports\Reports\gmDoorOrdersReport\ufrmDoorOrderingFinish.pas' {frmDoorOrderingFinish},
  ufrmDoorOrderReport in '..\gmReports\Reports\gmDoorOrdersReport\ufrmDoorOrderReport.pas' {frmDoorOrderReport},
  ufrmRemakeDoorOrderingFinish in '..\gmReports\Reports\gmDoorOrdersReport\ufrmRemakeDoorOrderingFinish.pas' {frmRemakeDoorOrderingFinish},
  ufrmSearchForm in '..\gmReports\Reports\gmDoorOrdersReport\ufrmSearchForm.pas' {frmSearchForm},
  udmFinalizedSales in '..\gmReports\Reports\gmFinalizedSales\udmFinalizedSales.pas' {dmFinalizedSales: TDataModule},
  ufrmFinalizedSales in '..\gmReports\Reports\gmFinalizedSales\ufrmFinalizedSales.pas' {frmFinalizedSales},
  udmLostBidReport in '..\gmReports\Reports\gmLostBidsReport\udmLostBidReport.pas' {dmLostBidReport: TDataModule},
  ufrmLostBidReport in '..\gmReports\Reports\gmLostBidsReport\ufrmLostBidReport.pas' {frmLostBidReport},
  udmLostCabinetBidsReport in '..\gmReports\Reports\gmLostCabinetBidsReport\udmLostCabinetBidsReport.pas' {dmLostCabinetBidsReport: TDataModule},
  ufrmLostCabinetBidsReport in '..\gmReports\Reports\gmLostCabinetBidsReport\ufrmLostCabinetBidsReport.pas' {frmLostCabinetBidsReport},
  udmNewJobLeadsReport in '..\gmReports\Reports\gmNewJobLeadsReport\udmNewJobLeadsReport.pas' {dmNewJobLeadsReport: TDataModule},
  ufrmNewJobLeadsReport in '..\gmReports\Reports\gmNewJobLeadsReport\ufrmNewJobLeadsReport.pas' {frmNewJobLeadsReport},
  ufrmOldJobLeadDEF in '..\gmReports\Reports\gmNewJobLeadsReport\ufrmOldJobLeadDEF.pas' {frmOldJobLeadDEF},
  udmProductionSiteConcernsReport in '..\gmReports\Reports\gmProductionSiteConcernsReport\udmProductionSiteConcernsReport.pas',
  ufrmProductionSiteConcernsReport in '..\gmReports\Reports\gmProductionSiteConcernsReport\ufrmProductionSiteConcernsReport.pas',
  udmSalesOverview in '..\gmReports\Reports\gmSalesOverview\udmSalesOverview.pas' {dmSalesOverview: TDataModule},
  ufrmSalesOverview in '..\gmReports\Reports\gmSalesOverview\ufrmSalesOverview.pas' {frmSalesOverview},
  udmSalesReport in '..\gmReports\Reports\gmSalesReport\udmSalesReport.pas' {dmSalesReport: TDataModule},
  ufrmSalesReport in '..\gmReports\Reports\gmSalesReport\ufrmSalesReport.pas' {frmSalesReport},
  udmScorecard in '..\gmReports\Reports\gmScorecard\udmScorecard.pas',
  ufrmDeliveryScorecard in '..\gmReports\Reports\gmScorecard\ufrmDeliveryScorecard.pas',
  ufrmDelScoreForm in '..\gmReports\Reports\gmScorecard\ufrmDelScoreForm.pas',
  ufrmScoreCardWorkorderList in '..\gmReports\Reports\gmScorecard\ufrmScoreCardWorkorderList.pas',
  ufrmWorkOrderForm in '..\gmReports\Reports\gmScorecard\ufrmWorkOrderForm.pas',
  udmShippedReport in '..\gmReports\Reports\gmShippedReport\udmShippedReport.pas' {dmShippedReport: TDataModule},
  ufrmDataEntry in '..\gmReports\Reports\gmShippedReport\ufrmDataEntry.pas' {frmDataEntry},
  ufrmDoorOrders in '..\gmReports\Reports\gmShippedReport\ufrmDoorOrders.pas' {frmDoorOrders},
  ufrmShippedReport in '..\gmReports\Reports\gmShippedReport\ufrmShippedReport.pas' {frmShippedReport},
  udmSalesDEF in '..\gmSalesForm\udmSalesDEF.pas' {dmSalesDEF: TDataModule},
  ufrmBidDEF in '..\gmSalesForm\ufrmBidDEF.pas' {frmBidDEF},
  ufrmCloseBid in '..\gmSalesForm\ufrmCloseBid.pas' {frmCloseBid},
  ufrmCloseQualifying in '..\gmSalesForm\ufrmCloseQualifying.pas' {frmCloseQualifying},
  ufrmSalesDEF in '..\gmSalesForm\ufrmSalesDEF.pas' {frmSalesDEF},
  ufrmSiteReady in '..\gmSalesForm\ufrmSiteReady.pas' {frmSiteReady},
  udmSalesIssues in '..\gmSalesIssues\udmSalesIssues.pas' {dmSalesIssues: TDataModule},
  ufrmSalesIssues in '..\gmSalesIssues\ufrmSalesIssues.pas' {frmSalesIssues},
  ufrmSalesIssuesForm in '..\gmSalesIssues\ufrmSalesIssuesForm.pas' {frmSalesIssuesForm},
  udmSolidSurfaceTracking in '..\gmSolidSurfaceTracking\udmSolidSurfaceTracking.pas' {dmSolidSurfaceTracking: TDataModule},
  ufrmSolidSurfaceFinalized in '..\gmSolidSurfaceTracking\ufrmSolidSurfaceFinalized.pas' {frmSolidSurfaceFinalized},
  udmTaskSchedule in '..\gmTaskSchedule\udmTaskSchedule.pas' {dmTaskSchedule: TDataModule},
  udmTimeTracking in '..\gmTaskSchedule\udmTimeTracking.pas' {dmTimeTracking: TDataModule},
  ufrmReconcile in '..\gmTaskSchedule\ufrmReconcile.pas' {frmReconcile},
  ufrmTaskCategories in '..\gmTaskSchedule\ufrmTaskCategories.pas' {frmTaskCategories},
  ufrmTaskSchedule in '..\gmTaskSchedule\ufrmTaskSchedule.pas' {frmTaskSchedule},
  ufrmTaskScheduleDEF in '..\gmTaskSchedule\ufrmTaskScheduleDEF.pas' {frmTaskScheduleDEF},
  ufrmTaskScheduleFindJob in '..\gmTaskSchedule\ufrmTaskScheduleFindJob.pas' {frmfrmTaskScheduleFindJob},
  ufrmTaskScheduleInfo in '..\gmTaskSchedule\ufrmTaskScheduleInfo.pas' {frmTaskScheduleInfo},
  ufrmTimeDepartments in '..\gmTaskSchedule\ufrmTimeDepartments.pas' {frmTimeDepartments},
  ufrmTimeExceptions in '..\gmTaskSchedule\ufrmTimeExceptions.pas' {frmTimeExceptions},
  ufrmTimeTasks in '..\gmTaskSchedule\ufrmTimeTasks.pas' {frmTimeTasks},
  ufrmTimeTasksDEF in '..\gmTaskSchedule\ufrmTimeTasksDEF.pas',
  ufrmTimeTracker in '..\gmTaskSchedule\ufrmTimeTracker.pas' {frmTimeTracker},
  udmTaskTracking in '..\gmTaskTrackingForm\udmTaskTracking.pas' {dmTaskTracking: TDataModule},
  ufrmTaskTracking in '..\gmTaskTrackingForm\ufrmTaskTracking.pas' {frmTaskTracking},
  ufrmTaskTrackingDEF in '..\gmTaskTrackingForm\ufrmTaskTrackingDEF.pas' {frmTaskTrackingDEF},
  udmWindowCoveringTracking in '..\gmWindowCoveringTracking\udmWindowCoveringTracking.pas' {dmWindowCoveringTracking: TDataModule},
  ufrmWindowCoveringFinalized in '..\gmWindowCoveringTracking\ufrmWindowCoveringFinalized.pas' {frmWindowCoveringFinalized},
  uDMWorkorder in 'uDMWorkorder.pas' {dmWorkorder: TDataModule},
  ufrmAppointmentScorecard in 'ufrmAppointmentScorecard.pas' {frmAppointmentScorecard},
  ufrmCancelWorkOrder in 'ufrmCancelWorkOrder.pas' {frmCancelWorkOrder},
  ufrmChangePart in 'ufrmChangePart.pas' {frmChangePart},
  ufrmContractorDetail in 'ufrmContractorDetail.pas' {frmContractorDetail},
  ufrmGetWONum in 'ufrmGetWONum.pas' {frmGetWONum},
  ufrmJobOpenLineItems in 'ufrmJobOpenLineItems.pas' {frmJobOpenLineItems},
  ufrmJobShipped in 'ufrmJobShipped.pas' {frmJobShipped},
  ufrmPOSearch in 'ufrmPOSearch.pas' {frmPOSearch},
  ufrmRFAreport in 'ufrmRFAreport.pas' {frmRFAReport},
  ufrmScheduleRequest in 'ufrmScheduleRequest.pas' {frmScheduleRequest},
  ufrmScorecard in 'ufrmScorecard.pas' {frmScorecard},
  ufrmScoreForm in 'ufrmScoreForm.pas' {frmScoreForm},
  ufrmUpdateFollowups in 'ufrmUpdateFollowups.pas' {frmUpdateFollowups},
  ufrmWOCancelReasons in 'ufrmWOCancelReasons.pas' {frmWOCancelReasons},
  ufrmWOCategories in 'ufrmWOCategories.pas' {frmWOCategories},
  ufrmWOClasses in 'ufrmWOClasses.pas' {frmWOClasses},
  ufrmWOFollowUps in 'ufrmWOFollowUps.pas' {frmWOFollowups},
  ufrmWOForm in 'ufrmWOForm.pas' {frmWOForm},
  ufrmWorkOrder in 'ufrmWorkOrder.pas' {frmWorkOrder},
  ufrmWorkorderDEF in 'ufrmWorkorderDEF.pas' {frmWorkorderDEF},
  ufrmEmailDeliveryNotification in '..\gmSalesForm\ufrmEmailDeliveryNotification.pas',
  ufrmJobsList in 'ufrmJobsList.pas' {frmJobsList},
  ufrmProjectDesignStandards in '..\gmProdSchedule\ufrmProjectDesignStandards.pas',
  ufrmMerchandizingOpportunities in '..\gmProdSchedule\ufrmMerchandizingOpportunities.pas',
  ufrmAccountManagerActionNeeded in '..\gmAccountManager\ufrmAccountManagerActionNeeded.pas',
  ufrmRevisionChangeOrderStatusDEF in '..\gmProdSchedule\ufrmRevisionChangeOrderStatusDEF.pas',
  ufrmCabinetPOQtys in '..\gmProdSchedule\ufrmCabinetPOQtys.pas',
  ufrmPOsNeedingQtys in '..\gmProdSchedule\ufrmPOsNeedingQtys.pas',
  ufrmCabinetPOQtysByJob in '..\gmProdSchedule\ufrmCabinetPOQtysByJob.pas',
  ufrmSiteIssuesNotification in '..\gmProdSchedule\ufrmSiteIssuesNotification.pas';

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

    Application.Title := 'gmCustomerService';
    Application.Hint := 'View ACustomer Service / Workorders';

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
        if gasBinder.Login(lmSilent) then
          bRunApp := True;
      end
      // no... get user to login
      else
      begin
        AppLog.Msg := 'Loading frmLogin..';
        if gasBinder.Login(lmVisual) then
          bRunApp:= True;   //remove visual login mode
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
      frmSplashScreen.WriteStatusLine('Loading Data Module..');
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;
      Application.CreateForm(TdmWorkOrder, dmWorkOrder);
  Application.CreateForm(TfrmWorkOrder, frmWorkOrder);
  Application.CreateForm(TdmContacts, dmContacts);
  Application.CreateForm(TdmAccountManager, dmAccountManager);
  Application.CreateForm(TdmApplianceTracking, dmApplianceTracking);
  Application.CreateForm(TdmBusinessType, dmBusinessType);
  Application.CreateForm(TdmClosedBidReasons, dmClosedBidReasons);
  Application.CreateForm(TdmCompetitors, dmCompetitors);
  Application.CreateForm(TdmJobContacts, dmJobContacts);
  Application.CreateForm(TdmContractorOpenClosedReason, dmContractorOpenClosedReason);
  Application.CreateForm(TdmCustomApps, dmCustomApps);
  Application.CreateForm(TdmCustomAppsForm, dmCustomAppsForm);
  Application.CreateForm(TdmCustomMaterialRequest, dmCustomMaterialRequest);
  Application.CreateForm(TdmDesignTracking, dmDesignTracking);
  Application.CreateForm(TdmFloorTracking, dmFloorTracking);
  Application.CreateForm(TdmFollowUpPurpose, dmFollowUpPurpose);
  Application.CreateForm(TdmLeads, dmLeads);
  Application.CreateForm(TdmOperations, dmOperations);
  Application.CreateForm(TdmPermitClosedReason, dmPermitClosedReason);
  Application.CreateForm(TdmJobLeads, dmJobLeads);
  Application.CreateForm(TdmPermitContact, dmPermitContact);
  Application.CreateForm(TdmJobSearchProduction, dmJobSearchProduction);
  Application.CreateForm(TdmProdSchedule, dmProdSchedule);
  Application.CreateForm(TdmProjectDetails, dmProjectDetails);
  Application.CreateForm(TdmProductGFCIssues, dmProductGFCIssues);
  Application.CreateForm(TdmProductMeasureIssues, dmProductMeasureIssues);
  Application.CreateForm(TdmProductReworks, dmProductReworks);
  Application.CreateForm(TdmProjectTimeline, dmProjectTimeline);
  Application.CreateForm(TdmBidReport, dmBidReport);
  Application.CreateForm(TdmDoorOrderReport, dmDoorOrderReport);
  Application.CreateForm(TdmLostCabinetBidsReport, dmLostCabinetBidsReport);
  Application.CreateForm(TdmShippedReport, dmShippedReport);
  Application.CreateForm(TdmSalesIssues, dmSalesIssues);
  Application.CreateForm(TdmTaskSchedule, dmTaskSchedule);
  Application.CreateForm(TdmTimeTracking, dmTimeTracking);
  Application.CreateForm(TdmTaskTracking, dmTaskTracking);
  Application.CreateForm(TdmWindowCoveringTracking, dmWindowCoveringTracking);
  Application.CreateForm(TdmPCOCategories, dmPCOCategories);
  Application.CreateForm(TdmPCOTasks, dmPCOTasks);
  Application.CreateForm(TdmPCOs, dmPCOs);
  Application.CreateForm(TdmCustomerFollowups, dmCustomerFollowups);
  Application.CreateForm(TdmProductProjectSchedule, dmProductProjectSchedule);
  Application.CreateForm(TdmMethodOfContactForBusiness, dmMethodOfContactForBusiness);
  Application.CreateForm(TdmJobSearch, dmJobSearch);
  Application.CreateForm(TdmMTO, dmMTO);
  Application.CreateForm(TdmOptionChoices, dmOptionChoices);
  Application.CreateForm(TdmOptionsSelector, dmOptionsSelector);
  Application.CreateForm(TdmBuilderProgram, dmBuilderProgram);
  Application.CreateForm(TdmCompanyOptions, dmCompanyOptions);
  //  Application.CreateForm(TdmMTOProduct, dmMTOProduct);
      Application.CreateForm(TdmOptionsPricing, dmOptionsPricing);
      Application.CreateForm(TdmScorecard, dmScorecard);
      Application.CreateForm(TdmErrors, dmErrors);
      Application.CreateForm(TdmCustomApps, dmCustomApps);
      Application.CreateForm(TdmDoorOrderReport, dmDoorOrderReport);
      Application.CreateForm(TdmLeads, dmLeads);
      Application.CreateForm(TdmDesignTracking, dmDesignTracking);
      Application.CreateForm(TdmFloorTracking, dmFloorTracking);
      Application.CreateForm(TdmWindowCoveringTracking, dmWindowCoveringTracking);
      Application.CreateForm(TdmPurchaseOrders, dmPurchaseOrders);
      Application.CreateForm(TdmShippedReport, dmShippedReport);
      Application.CreateForm(TdmJobContacts, dmJobContacts);
      Application.CreateForm(TdmCustomerFollowups, dmCustomerFollowups);
      Application.CreateForm(TdmAccountManager, dmAccountManager);
      Application.CreateForm(TdmJobLeads, dmJobLeads);
      Application.CreateForm(TdmPermitContact, dmPermitContact);
      Application.CreateForm(TdmPermitClosedReason, dmPermitClosedReason);
      Application.CreateForm(TdmContractorOpenClosedReason, dmContractorOpenClosedReason);
      Application.CreateForm(TdmFollowUpPurpose, dmFollowUpPurpose);
      Application.CreateForm(TdmMethodOfContactForBusiness, dmMethodOfContactForBusiness);
      Application.CreateForm(TdmClosedBidReasons, dmClosedBidReasons);
      Application.CreateForm(TdmBusinessType, dmBusinessType);
      Application.CreateForm(TdmCompetitors, dmCompetitors);
      Application.CreateForm(TdmLostCabinetBidsReport, dmLostCabinetBidsReport);
      Application.CreateForm(TdmJobSearch, dmJobSearch);
      Application.CreateForm(TdmOperations, dmOperations);
      Application.CreateForm(TdmProductLines, dmProductLines);
      Application.CreateForm(TdmProductReworks, dmProductReworks);
      Application.CreateForm(TdmProductGFCIssues, dmProductGFCIssues);
      Application.CreateForm(TdmProductProjectSchedule, dmProductProjectSchedule);
      Application.CreateForm(TdmProdSchedule, dmProdSchedule);
      Application.CreateForm(TdmSalesIssues, dmSalesIssues);
      Application.CreateForm(TdmTaskSchedule, dmTaskSchedule);
      Application.CreateForm(TdmTimeTracking, dmTimeTracking);
      Application.CreateForm(TdmTaskTracking, dmTaskTracking);
      Application.CreateForm(TdmBidReport, dmBidReport);
      Application.CreateForm(TdmJobSearchProduction, dmJobSearchProduction);
      Application.CreateForm(TdmProjectDetails, dmProjectDetails);
      Application.CreateForm(TdmProductMeasureIssues, dmProductMeasureIssues);
      Application.CreateForm(TdmProjectTimeline, dmProjectTimeline);
      Application.CreateForm(TdmCustomMaterialRequest, dmCustomMaterialRequest);
      Application.CreateForm(TdmCustomAppsForm, dmCustomAppsForm);
      Application.CreateForm(TdmApplianceTracking, dmApplianceTracking);
      Application.CreateForm(TfrmCancelWorkOrder, frmCancelWorkOrder);
      Application.CreateForm(TdmPCOCategories, dmPCOCategories);
      Application.CreateForm(TdmPCOTasks, dmPCOTasks);
      Application.CreateForm(TdmPCOs, dmPCOs);
      Application.CreateForm(TdmMTO, dmMTO);

      frmSplashScreen.WriteStatusLine('Loading frmWorkOrderGrid...');
      AppLog.Msg := 'Loading frmWorkOrderGrid...';
      frmSplashScreen.ProgressBar.StepIt;
      frmSplashScreen.Update;

      frmSplashScreen.Hide;
      frmSplashScreen.Free;
      Application.Run;
    end
    else
  	begin
      // free resources
      AppLog.Msg:= 'Leads shutting down...';
      FreeAndNil(frmSplashScreen);
      FreeAndNil(dmGASBinder);
      FreeAndNil(GASBinder);
      FreeAndNil(AppLog);
    end;
  end;
end.
