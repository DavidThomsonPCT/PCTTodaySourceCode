object frmConstructionHoldJobs: TfrmConstructionHoldJobs
  Left = 0
  Top = 0
  Caption = 'Construction Hold Jobs'
  ClientHeight = 614
  ClientWidth = 1831
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object grd: TcxGrid
    Left = 0
    Top = 41
    Width = 1831
    Height = 573
    Align = alClient
    TabOrder = 0
    ExplicitLeft = -8
    ExplicitTop = 112
    ExplicitHeight = 614
    object tv: TcxGridDBTableView
      OnEditing = tvEditing
      DataController.DataSource = dsHold
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalized_Sales_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalized_Sales_Amount
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationSorted = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvCustomDrawColumnHeader
      object tvID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'DeliveryStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 5
        SortOrder = soDescending
        Width = 135
      end
      object tvJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvRoleJobSuper: TcxGridDBColumn
        Caption = 'Job Super'
        DataBinding.FieldName = 'Role_JobSuper'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.DropDownWidth = 150
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvpd_pctPM: TcxGridDBColumn
        Caption = 'Order Processsing PM'
        DataBinding.FieldName = 'pd_pctPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 4
        SortOrder = soAscending
        Width = 110
      end
      object tvMarketingName: TcxGridDBColumn
        Caption = 'Project MKGT Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvBuildingNumber: TcxGridDBColumn
        Caption = 'Building #'
        DataBinding.FieldName = 'BuildingNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object tvpd_BuildSequence: TcxGridDBColumn
        Caption = 'Build Sequence'
        DataBinding.FieldName = 'pd_BuildSequence'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object tvVersion: TcxGridDBColumn
        Caption = 'Base House Contract #'
        DataBinding.FieldName = 'Version'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvVersionOld: TcxGridDBColumn
        Caption = 'Contract Amendment # (Old)'
        DataBinding.FieldName = 'VersionOld'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBaseContractAmount: TcxGridDBColumn
        Caption = 'Base Contract Amount'
        DataBinding.FieldName = 'BaseHouseAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvBuilderContractAmount: TcxGridDBColumn
        Caption = 'Total Contract Amount'
        DataBinding.FieldName = 'BuilderContractAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvHasStructuralOptions: TcxGridDBColumn
        Caption = 'Structural Options'
        DataBinding.FieldName = 'HasStructuralOptions'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvHasStructuralOptionsStylesGetContentStyle
        Width = 65
      end
      object tvStructuralOptions: TcxGridDBColumn
        Caption = 'Structural Options Notes'
        DataBinding.FieldName = 'StructuralOptions'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 3
        SortOrder = soAscending
        Width = 105
      end
      object tvpd_Release: TcxGridDBColumn
        Caption = 'Release'
        DataBinding.FieldName = 'pd_Release'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 67
      end
      object tvpd_ConstructionReleaseDate: TcxGridDBColumn
        Caption = 'Construction Release'
        DataBinding.FieldName = 'pd_ConstructionReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvpd_ConstructionReleaseBy: TcxGridDBColumn
        Caption = 'Construction Release By'
        DataBinding.FieldName = 'pd_ConstructionReleaseBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 43
      end
      object tvpd_Plan: TcxGridDBColumn
        Caption = 'Plan (Old)'
        DataBinding.FieldName = 'pd_Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvPlanName: TcxGridDBColumn
        Caption = 'Plan Name'
        DataBinding.FieldName = 'ProjectPlanName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvPCONumber: TcxGridDBColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPCONumberStylesGetContentStyle
        Width = 55
      end
      object tvPlanOverallStatus: TcxGridDBColumn
        Caption = 'Plan Overall Status'
        DataBinding.FieldName = 'PlanOverallStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvFieldMeasureBooks: TcxGridDBColumn
        Caption = 'Field Measure Books Rev.'
        DataBinding.FieldName = 'FieldMeasureBooksRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvApprovedDrawings: TcxGridDBColumn
        Caption = 'Approved Drawings Ver.'
        DataBinding.FieldName = 'ApprovedDrawingsVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelector: TcxGridDBColumn
        Caption = 'Selector Rev.'
        DataBinding.FieldName = 'SelectorRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBillingSheet: TcxGridDBColumn
        Caption = 'Billing Sheet Rev.'
        DataBinding.FieldName = 'BillingSheetRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMasterCabinetFile: TcxGridDBColumn
        Caption = 'Master Cabinet File Ver.'
        DataBinding.FieldName = 'MasterCabinetFileVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMasterContract: TcxGridDBColumn
        Caption = 'Master Contract Rev.'
        DataBinding.FieldName = 'MasterContractRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAppliancePlumbingCounters: TcxGridDBColumn
        Caption = 'Appliance Plumbing Counters Rev.'
        DataBinding.FieldName = 'AppliancePlumbingCountersRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLateChangeStatus: TcxGridDBColumn
        Caption = 'Late Change Status'
        DataBinding.FieldName = 'LateChangeStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLateChangeStatusStylesGetContentStyle
        Width = 75
      end
      object tvPCOCompleteDate: TcxGridDBColumn
        Caption = 'PCO Complete Date'
        DataBinding.FieldName = 'PCOCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvElevation: TcxGridDBColumn
        DataBinding.FieldName = 'Elevation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLayout: TcxGridDBColumn
        Caption = 'Arc. Layout'
        DataBinding.FieldName = 'ArchitecturalLayout'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvGarageLocation: TcxGridDBColumn
        Caption = 'Garage Loc.'
        DataBinding.FieldName = 'GarageLocation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvUnitName: TcxGridDBColumn
        Caption = 'Unit Name'
        DataBinding.FieldName = 'UnitType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCabOptionsVersion: TcxGridDBColumn
        Caption = 'Cab Options Ver.'
        DataBinding.FieldName = 'CabOptionsVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 110
      end
      object tvAppSinkCTVersion: TcxGridDBColumn
        Caption = 'App, Sink, CT Ver'
        DataBinding.FieldName = 'AppSinkCTVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 110
      end
      object tvJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvStreetName: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSuitePOBox: TcxGridDBColumn
        Caption = 'Suite/PO Box'
        DataBinding.FieldName = 'SuitePOBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvCity: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvState: TcxGridDBColumn
        DataBinding.FieldName = 'State'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvLot_Status: TcxGridDBColumn
        Caption = 'Lot Status'
        DataBinding.FieldName = 'SpecHome'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvpd_JobContact: TcxGridDBColumn
        Caption = 'Customer Name'
        DataBinding.FieldName = 'pd_JobContact'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvpd_BuyerNotification: TcxGridDBColumn
        Caption = 'Buyer Notification'
        DataBinding.FieldName = 'pd_BuyerNotification'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvpd_SelectionsNeeded: TcxGridDBColumn
        Caption = 'Customer Selections Cut-Off'
        DataBinding.FieldName = 'pd_SelectionsNeeded'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvpd_ProposalSent: TcxGridDBColumn
        Caption = 'Proposal Sent'
        DataBinding.FieldName = 'pd_ProposalSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvpd_SelectionsAuth: TcxGridDBColumn
        Caption = 'Selections Signed'
        DataBinding.FieldName = 'pd_SelectionsAuth'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvpd_DrawingsAuth: TcxGridDBColumn
        Caption = 'Drawings Signed'
        DataBinding.FieldName = 'pd_DrawingsAuth'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvpd_ApprovedSelSent: TcxGridDBColumn
        Caption = 'Buyer Signed Exhibit B'
        DataBinding.FieldName = 'pd_ApprovedSelSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvpd_PricingRev: TcxGridDBColumn
        Caption = 'Cabinet Drawing'
        DataBinding.FieldName = 'pd_PricingRev'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvDaysBetweenCalcScheduledFieldMeasure: TcxGridDBColumn
        Caption = 'Days Between Calc Field Measure and Scheduled for Field Measure'
        DataBinding.FieldName = 'DaysBetweenCalcScheduledFieldMeasure'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCalcScheduledFieldMeasure: TcxGridDBColumn
        Caption = 'Calculated Field Measure'
        DataBinding.FieldName = 'CalcScheduledFieldMeasure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object tvScheduled_For_Measure: TcxGridDBColumn
        Caption = 'Scheduled For Measure'
        DataBinding.FieldName = 'Scheduled_For_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvFinal_Field_Measure: TcxGridDBColumn
        Caption = 'Final Field Measure'
        DataBinding.FieldName = 'Final_Field_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvFinal_Field_MeasureStylesGetContentStyle
        Width = 80
      end
      object tvFieldMeasureWeeks: TcxGridDBColumn
        Caption = 'Field Measure Weeks'
        DataBinding.FieldName = 'FieldMeasureWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Completed'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionCutOffWeeks: TcxGridDBColumn
        Caption = 'Selection Cut-Off Weeks'
        DataBinding.FieldName = 'SelectionCutOffWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCalcScheduledSelectionCutOff: TcxGridDBColumn
        Caption = 'Scheduled Selection Cut-Off'
        DataBinding.FieldName = 'CalcScheduledSelectionCutOff'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object tvWeekFromSelectionCutOff: TcxGridDBColumn
        Caption = 'Week From Selection Cut-Off'
        DataBinding.FieldName = 'WeekFromSelectionCutOff'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWeekFromSelectionCutOffStylesGetContentStyle
        Width = 75
      end
      object tvTheRealSelectionStatus: TcxGridDBColumn
        Caption = 'Selection Status'
        DataBinding.FieldName = 'SelectionStatusNew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvTheRealSelectionStatusStylesGetContentStyle
        Width = 75
      end
      object tvIgnoreSelectionHold: TcxGridDBColumn
        Caption = 'Ignore Selection Hold'
        DataBinding.FieldName = 'IgnoreSelectionHold'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvpd_ConstructionStatus: TcxGridDBColumn
        Caption = 'Construction Status'
        DataBinding.FieldName = 'pd_ConstructionStatus'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Framing Hold'
          'Sheetrock Hold')
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvFinalized_SalesStylesGetContentStyle
        Width = 75
      end
      object tvpd_BuilderApproval: TcxGridDBColumn
        Caption = 'Sales Packet to PM'
        DataBinding.FieldName = 'pd_BuilderApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvpd_BuilderApprovalStylesGetContentStyle
        Width = 70
      end
      object tvSelectionsComplete: TcxGridDBColumn
        Caption = 'Selections Complete'
        DataBinding.FieldName = 'SelectionsComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsReceived: TcxGridDBColumn
        Caption = 'Selections Received'
        DataBinding.FieldName = 'SelectionsReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalVersionDate: TcxGridDBColumn
        Caption = 'Final Rev Date'
        DataBinding.FieldName = 'FinalVersionDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvpd_POApproval: TcxGridDBColumn
        Caption = 'PO Posted Complete'
        DataBinding.FieldName = 'pd_POApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvpd_POApprovalStylesGetContentStyle
        Width = 80
      end
      object tvFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvpd_ApprovedSiteIssues: TcxGridDBColumn
        Caption = 'Approved Site Concerns'
        DataBinding.FieldName = 'pd_ApprovedSiteIssues'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvpd_CustomerApproval: TcxGridDBColumn
        Caption = 'Customer Approved'
        DataBinding.FieldName = 'pd_CustomerApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCommitted_Delivery_Qualifier: TcxGridDBColumn
        Caption = 'Delivery Status'
        DataBinding.FieldName = 'Committed_Delivery_Qualifier'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditList
        Properties.KeyFieldNames = 'Status'
        Properties.ListColumns = <
          item
            FieldName = 'Status'
          end>
        Properties.ListSource = dmProdSchedule.dsDelStatus
        HeaderAlignmentHorz = taCenter
        Width = 96
      end
      object tvRevisedCom_Delivery_Qualifier: TcxGridDBColumn
        Caption = 'Revised Delivery Status'
        DataBinding.FieldName = 'RevisedCom_Delivery_Qualifier'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditList
        Properties.KeyFieldNames = 'Status'
        Properties.ListColumns = <
          item
            FieldName = 'Status'
          end>
        Properties.ListSource = dmProdSchedule.dsDelStatus
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvRevisedCom_Delivery_QualifierStylesGetContentStyle
        VisibleForCustomization = False
        Width = 80
      end
      object tvSite_Ready_Date: TcxGridDBColumn
        Caption = 'Cabinet Site Ready'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvSite_Ready_DateStylesGetContentStyle
        Width = 80
      end
      object tvDaysBetweenSiteReadyCommitted: TcxGridDBColumn
        Caption = 'Days Between Site Ready & Commit'
        DataBinding.FieldName = 'DaysBetweenSiteReadyCommitted'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDaysBetweenSiteReadyCommittedStylesGetContentStyle
        VisibleForCustomization = False
        Width = 65
      end
      object tvStorageToCommit: TcxGridDBColumn
        Caption = 'Storage To Commit'
        DataBinding.FieldName = 'StorageToCommit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvApprovedSales: TcxGridDBColumn
        Caption = 'Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWeeksFromCommitted: TcxGridDBColumn
        Caption = 'Weeks From Committed Delv. Date'
        DataBinding.FieldName = 'WeeksFromCommitted'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWeeksFromSiteReady: TcxGridDBColumn
        Caption = 'Weeks From Site Ready Date'
        DataBinding.FieldName = 'WeeksFromSiteReady'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWeeksFromPOCompleteCommittedDelivery: TcxGridDBColumn
        Caption = 'Weeks from PO Complete & Committed Delivery'
        DataBinding.FieldName = 'WeeksFromPOCompleteCommittedDelivery'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWeeksFromGFCCommittedDelivery: TcxGridDBColumn
        Caption = 'Weeks from GFC & Committed Delivery'
        DataBinding.FieldName = 'WeeksFromGFCCommittedDelivery'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDaysBetween_CommitSite: TcxGridDBColumn
        Caption = 'Days Between Commit & Site'
        DataBinding.FieldName = 'DaysBetween_CommitSite'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvpd_DaysStartCommit: TcxGridDBColumn
        Caption = 'Days Between Start & Commit'
        DataBinding.FieldName = 'pd_DaysStartCommit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequest_New_CDD: TcxGridDBColumn
        Caption = 'Revised Cabinet Site Ready'
        DataBinding.FieldName = 'Request_New_CDD'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        Properties.DateButtons = [btnClear, btnToday]
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvRequest_New_CDDStylesGetContentStyle
        Width = 80
      end
      object tvCabinet_Delivery: TcxGridDBColumn
        Caption = 'Cabinet Delivery'
        DataBinding.FieldName = 'Cabinet_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvCommitted_Delivery_DateStylesGetContentStyle
        Width = 80
      end
      object tvDeliveryDayOfWeek: TcxGridDBColumn
        Caption = 'Delivery Day Of Week'
        DataBinding.FieldName = 'DeliveryDayOfWeek'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPreSched_Notes: TcxGridDBColumn
        Caption = 'Delivery Status Notes'
        DataBinding.FieldName = 'PreSched_Notes'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvpd_Comments: TcxGridDBColumn
        Caption = 'Field Comments'
        DataBinding.FieldName = 'pd_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvpd_SelectionsStage: TcxGridDBColumn
        Caption = 'Selections Stage'
        DataBinding.FieldName = 'SelectionsStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvpd_SelectorRev: TcxGridDBColumn
        Caption = 'Selector Rev'
        DataBinding.FieldName = 'pd_SelectorRev'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvpd_DrawingsRev: TcxGridDBColumn
        Caption = 'Drawings Rev'
        DataBinding.FieldName = 'pd_DrawingsRev'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvLinkToMeasure: TcxGridDBColumn
        Caption = 'Link To Measure'
        DataBinding.FieldName = 'LinkToMeasure'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvpd_WeeksTillComm: TcxGridDBColumn
        Caption = 'Committed Delivery Week #'
        DataBinding.FieldName = 'pd_WeeksTillComm'
        Visible = False
      end
      object tvpd_Scheduling_Comments: TcxGridDBColumn
        Caption = 'Scheduling Comments'
        DataBinding.FieldName = 'pd_Scheduling_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvLastLoggedInBy: TcxGridDBColumn
        Caption = 'Date Change Logged In By'
        DataBinding.FieldName = 'LastLoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        VisibleForCustomization = False
      end
      object tvLogInDate: TcxGridDBColumn
        Caption = 'Last Followed-Up Date'
        DataBinding.FieldName = 'LogInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvNextFollowUp: TcxGridDBColumn
        Caption = 'FollowUp Date'
        DataBinding.FieldName = 'NextFollowUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvLastComment: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'LastComment'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        Width = 250
      end
      object tvJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvApplianceStage: TcxGridDBColumn
        Caption = 'Appliance Stage'
        DataBinding.FieldName = 'ApplianceStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvApplianceLotStatus: TcxGridDBColumn
        Caption = 'Appliance Lot Status'
        DataBinding.FieldName = 'ApplianceLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCounterTopStage: TcxGridDBColumn
        Caption = 'Solid Surface Stage'
        DataBinding.FieldName = 'CounterTopStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvCounterTopLotStatus: TcxGridDBColumn
        Caption = 'Solid Surface Lot Status'
        DataBinding.FieldName = 'CounterTopLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTileStage: TcxGridDBColumn
        Caption = 'Tile Stage'
        DataBinding.FieldName = 'TileStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvTileLotStatus: TcxGridDBColumn
        Caption = 'Tile Lot Status'
        DataBinding.FieldName = 'TileLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWoodStage: TcxGridDBColumn
        Caption = 'Wood Stage'
        DataBinding.FieldName = 'WoodStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvWoodLotStatus: TcxGridDBColumn
        Caption = 'Wood Lot Status'
        DataBinding.FieldName = 'WoodLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCarpetStage: TcxGridDBColumn
        Caption = 'Carpet Stage'
        DataBinding.FieldName = 'CarpetStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvCarpetLotStatus: TcxGridDBColumn
        Caption = 'Carpet Lot Status'
        DataBinding.FieldName = 'CarpetLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWindowStage: TcxGridDBColumn
        Caption = 'Window Stage'
        DataBinding.FieldName = 'WindowStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvWindowLotStatus: TcxGridDBColumn
        Caption = 'Window Lot Status'
        DataBinding.FieldName = 'WindowLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvContractAddendumID: TcxGridDBColumn
        Caption = 'Base House Contract ID'
        DataBinding.FieldName = 'ContractAddendumID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
    end
    object lv: TcxGridLevel
      GridView = tv
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1831
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 938
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmSalesDashBoard.imgList
      TabOrder = 0
      object btnCollapseAll: TPCTCollapseAll
        Left = 0
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object btnExpandAll: TPCTExpandAll
        Left = 39
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object ToolButton2: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
    end
  end
  object qryHold: TFDQuery
    Active = True
    Connection = dmSalesDashBoard.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PSV.*'
      
        #9',(SELECT COUNT(*) FROM Calendar WHERE CalendarDays BETWEEN ISNU' +
        'LL(PSV.Green_Folder_Completed,GETDATE()) AND PSV.Committed_Deliv' +
        'ery_Original) AS DaysBetweenGFCandOriCDD'
      
        #9',CASE WHEN AJ.ApplianceStage IS NULL THEN '#39'No bid'#39' ELSE AJ.Appl' +
        'ianceStage END AS ApplianceStage'
      #9',AJ.ApplianceLotStatus'
      
        #9',CASE WHEN CTJ.CounterTopStage IS NULL THEN '#39'No bid'#39' ELSE CTJ.C' +
        'ounterTopStage END AS CounterTopStage'
      #9',CTJ.CounterTopLotStatus'
      
        #9',CASE WHEN TJ.TileStage IS NULL THEN '#39'No bid'#39' ELSE TJ.TileStage' +
        ' END AS TileStage'
      #9',TJ.TileLotStatus'
      
        #9',CASE WHEN WDJ.WoodStage IS NULL THEN '#39'No bid'#39' ELSE WDJ.WoodSta' +
        'ge END AS WoodStage'
      #9',WDJ.WoodLotStatus'
      
        #9',CASE WHEN CJ.CarpetStage IS NULL THEN '#39'No bid'#39' ELSE CJ.CarpetS' +
        'tage END AS CarpetStage'
      #9',CJ.CarpetLotStatus'
      
        #9',CASE WHEN WJ.WindowStage IS NULL THEN '#39'No bid'#39' ELSE WJ.WindowS' +
        'tage END AS WindowStage'
      #9',WJ.WindowLotStatus'
      #9',TASK.PMTaskHours'
      #9',TASK.SMTaskHours'
      #9',TASK.TotalTaskHours'
      
        #9',DATEDIFF(dd,PSV.Site_Ready_Date,PSV.Committed_Delivery_Date) A' +
        'S DaysBetweenSiteReadyCommitted'
      
        #9',(DATEDIFF(dd,GETDATE(),PSV.Committed_Delivery_Date) / 7.0) AS ' +
        'WeeksFromCommitted'
      
        #9',(DATEDIFF(dd,GETDATE(),PSV.Site_Ready_Date) / 7.0) AS WeeksFro' +
        'mSiteReady'
      #9',PD.GarageLocation'
      #9',PD.UnitType'
      #9',PD.CabOptionsVersion'
      #9',PD.AppSinkCTVersion'
      #9',PD.IgnoreSelectionHold'
      #9',PD.BuildingNumber'
      #9',PD.SelectionsReceived'
      #9',PD.SelectionsComplete'
      #9',V.FinalVersionDate'
      #9',V.FinalVersionBy'
      #9',PRD.*'
      #9',CASE'
      #9#9'WHEN Shipped IS NOT NULL THEN '#39'6 - Shipped'#39
      #9#9'WHEN Finalized_Sales IS NOT NULL THEN '#39'5 - Manufacturing'#39
      
        #9#9'WHEN Green_Folder_Completed IS NOT NULL THEN '#39'4 - Green Folder' +
        ' Complete'#39
      
        #9#9'WHEN pd_POApproval IS NOT NULL AND Final_Field_Measure IS NOT ' +
        'NULL THEN '#39'3 - Order Processing'#39
      
        #9#9'WHEN pd_ConstructionReleaseDate IS NOT NULL THEN '#39'2 - Released' +
        #39
      #9#9'WHEN pd_ConstructionReleaseDate IS NULL THEN '#39'1 - Unreleased'#39
      #9'ELSE '#39'No Stage'#39' END AS Stage'
      #9',CASE WHEN PD.IgnoreSelectionHold = 1'
      
        #9#9#9'AND PSV.pd_POApproval IS NULL THEN '#39'Ignore Selection Hold'#39' EL' +
        'SE CASE WHEN PSV.pd_SelectionHold = '#39'Complete'#39' THEN PSV.pd_Selec' +
        'tionHold WHEN PSV.Shipped IS NULL'
      #9#9#9#9#9'AND PSV.pd_POApproval IS NULL'
      
        #9#9#9#9#9'AND PSV.Committed_Delivery_Date < DATEADD(ww, P.SelectionHo' +
        'ldWeeks, GETDATE())'
      #9#9#9#9#9'AND PSV.PART NOT LIKE '#39'%R%'#39' THEN '#39'Selection Hold'#39' END '
      #9' END AS SelectionStatusNew'
      #9',CASE '
      #9#9'WHEN PSV.Shipped IS NOT NULL THEN '#39'5 - Delivered'#39
      
        #9#9'WHEN PSV.Final_Field_Measure IS NOT NULL THEN '#39'4 - Scheduled f' +
        'or Delivery'#39
      
        #9#9'WHEN PSV.Final_Field_Measure IS NULL AND PSV.Committed_Deliver' +
        'y_Date <= (DATEADD(wk,PSV.FieldMeasureEndRange, GETDATE())) THEN' +
        ' '#39'3 - Scheduled for Measure'#39
      
        #9#9'WHEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN '#39'2 - Rele' +
        'ased'#39
      
        #9#9'WHEN PSV.pd_ConstructionReleaseDate IS NULL THEN '#39'1 - Unreleas' +
        'ed'#39
      #9'ELSE '#39'No Stage'#39' END AS DeliveryStage'
      #9',CASE '
      
        #9#9'WHEN PD.LateChangeRequestDate IS NOT NULL AND PD.LateChangeCom' +
        'pleteDate IS NULL THEN '#39'0 - Changes Needed'#39
      #9#9'WHEN PSV.Shipped IS NOT NULL THEN '#39'7 - Shipped'#39
      #9#9'WHEN PSV.Finalized_Sales IS NOT NULL THEN '#39'6 - Manufacturing'#39
      
        #9#9'WHEN PSV.Green_Folder_Completed IS NOT NULL THEN '#39'5 - Green Fo' +
        'lder Complete'#39
      
        #9#9'WHEN PSV.Final_Field_Measure IS NOT NULL AND PSV.pd_POApproval' +
        ' IS NOT NULL THEN '#39'4 - Order Processing'#39
      
        #9#9'WHEN PSV.Final_Field_Measure IS NULL AND PSV.pd_POApproval IS ' +
        'NOT NULL THEN '#39'3 - Selections Complete'#39
      
        #9#9'WHEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN '#39'2 - Rele' +
        'ased'#39
      
        #9#9'WHEN PSV.pd_ConstructionReleaseDate IS NULL THEN '#39'1 - Unreleas' +
        'ed'#39
      #9'ELSE '#39'No Stage'#39' END AS FinalizedStage'
      #9',PSV.pd_POApproval'
      
        #9',(DATEDIFF(dd,PSV.pd_POApproval, PSV.Committed_Delivery_Date) /' +
        ' 7.0) AS WeeksFromPOCompleteCommittedDelivery'
      
        #9',(DATEDIFF(dd,PSV.Green_Folder_Completed, PSV.Committed_Deliver' +
        'y_Date) / 7.0) AS WeeksFromGFCCommittedDelivery'
      #9',PD.HasStructuralOptions'
      #9',PD.StructuralOptions'
      #9',PSV.pd_DaysStartCommit - 7 AS StorageToCommit'
      #9',PP.[Plan]'
      #9',PP.PlanName AS ProjectPlanName'
      
        #9',CASE WHEN PSV.Scheduled_For_Measure < PSV.CalcScheduledFieldMe' +
        'asure THEN '
      
        #9' (SELECT COUNT(ID) FROM Calendar WHERE OfficeWorkdays = '#39'workda' +
        'y'#39' AND CalendarDays BETWEEN PSV.Scheduled_For_Measure AND PSV.Ca' +
        'lcScheduledFieldMeasure) * -1'
      #9' ELSE'
      
        #9' (SELECT COUNT(ID) FROM Calendar WHERE OfficeWorkdays = '#39'workda' +
        'y'#39' AND CalendarDays BETWEEN PSV.CalcScheduledFieldMeasure AND PS' +
        'V.Scheduled_For_Measure) '
      #9' END AS DaysBetweenCalcScheduledFieldMeasure'
      #9',PD.PlanID'
      #9',PCO.PCONumber'
      #9',PCO.CompleteDate AS PCOCompleteDate'
      #9',CASE '
      
        #9#9'WHEN PD.LateChangeRequestDate IS NOT NULL AND PD.LateChangeCom' +
        'pleteDate IS NULL THEN '#39'Changes Needed'#39
      #9#9'WHEN PD.LateChangeCompleteDate IS NOT NULL THEN '#39'Complete'#39
      #9#9'ELSE NULL'
      #9' END AS LateChangeStatus'
      #9',SH.FieldMeasureBooks AS FieldMeasureBooksRevision'
      #9',SH.ApprovedDrawings AS ApprovedDrawingsVersion'
      #9',SH.Selector AS SelectorRevision'
      #9',SH.BillingSheet AS BillingSheetRevision'
      #9',SH.MasterCabinetFile AS MasterCabinetFileVersion'
      #9',SH.MasterContract AS MasterContractRevision'
      
        #9',SH.AppliancePlumbingCounters AS AppliancePlumbingCountersRevis' +
        'ion'
      #9',SH.ContractAddendum AS [Version]'
      #9',SH.ContractAddendumID'
      
        #9',DATENAME(weekday, PSV.Committed_Delivery_Date) AS DeliveryDayO' +
        'fWeek'
      #9',PD.ArchitecturalLayout'
      #9',TUA.BaseHouseAmount'
      #9',TUA.OCIPAmount'
      #9',TUA.BuilderCost'
      #9',TUA.BuilderContractAmount'
      #9',PD.LateChangeRequestDate'
      #9',PD.LateChangeRequestBy'
      #9',PD.LateChangeComments'
      #9',PD.LateChangeCompleteDate'
      #9',PD.LateChangeCompleteBy'
      #9',PD.LateChangeCompleteComments'
      #9',PD.ActionTakenDate'
      #9',PD.ActionTakenBy'
      #9',PD.ActionTakenComments'
      #9',LCC.Description AS LateChangeCategory'
      #9',CASE '
      #9#9'WHEN (CASE '
      
        #9#9#9#9'WHEN PD.LateChangeRequestDate IS NOT NULL AND PD.LateChangeC' +
        'ompleteDate IS NULL THEN '#39'Changes Needed'#39
      #9#9#9#9'WHEN PD.LateChangeCompleteDate IS NOT NULL THEN '#39'Complete'#39
      #9#9#9' ELSE NULL END) = '#39'Changes Needed'#39' THEN '#39'0 - Late Change'#39
      #9#9'WHEN PSV.Shipped IS NOT NULL THEN '#39'7 - Shipped'#39
      #9#9'WHEN PSV.Finalized_Sales IS NOT NULL THEN '#39'6 - Manufacturing'#39
      
        #9#9'WHEN PSV.Green_Folder_Completed IS NOT NULL THEN '#39'5 - Green Fo' +
        'lder Complete'#39
      
        #9#9'WHEN PSV.Final_Field_Measure IS NOT NULL THEN '#39'4 - Order Proce' +
        'ssing'#39#9#9#9
      
        #9#9'WHEN PSV.pd_POApproval IS NOT NULL THEN '#39'3 - Selections Comple' +
        'te'#39
      
        #9#9'WHEN PSV.pd_CustomerApproval IS NOT NULL THEN '#39'2.4 - Builder A' +
        'pproved'#39
      
        #9#9'WHEN PSV.pd_SelectionsAuth IS NOT NULL THEN '#39'2.3 - Customer Dr' +
        'awings Approval'#39
      
        #9#9'WHEN PSV.pd_ProposalSent IS NOT NULL THEN '#39'2.2 - Customer Sele' +
        'ction Approval'#39' '
      
        #9#9'WHEN PSV.pd_BuyerNotification IS NOT NULL THEN '#39'2.1 - Customer' +
        ' Meeting'#39
      #9#9'WHEN PD.SalesReleaseDate IS NOT NULL THEN '#39'2 - Sales Release'#39
      #9' ELSE '#39'1 - Unreleased'#39
      #9' END SelectionsStage'
      #9',PPS.Description AS PlanOverallStatus'
      #9',PD.NoSiteIssuesDate'
      #9',PD.NoSiteIssuesBy'
      #9',PD.SiteConcernsApprovedDate'
      #9',PD.SiteConcernsApprovedBy'
      'FROM Prod_Schedule_View PSV'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = PSV.ID'
      #9'LEFT OUTER JOIN PCProjectData PRD ON PRD.JobID = PSV.ID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = PSV.ProjectID'
      #9'LEFT OUTER JOIN PCOs PCO ON PCO.ID = PD.PCOID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.ApplianceStage, H.Desc' +
        'ription AS ApplianceLotStatus FROM Appliance_Jobs P INNER JOIN v' +
        'ApplianceStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.' +
        'ID = P.SpecHomeID) AJ ON AJ.JobID = PSV.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.CounterTopStage, H.Des' +
        'cription AS CounterTopLotStatus  FROM CounterTop_Jobs P INNER JO' +
        'IN vCounterTopStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ' +
        'ON H.ID = P.SpecHomeID) CTJ ON CTJ.JobID = PSV.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.TileStage, H.Descripti' +
        'on AS TileLotStatus  FROM Tile_Jobs P INNER JOIN vTileStage S ON' +
        ' S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHomeID) ' +
        'TJ ON TJ.JobID = PSV.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.WoodStage, H.Descripti' +
        'on AS WoodLotStatus  FROM Wood_Jobs P INNER JOIN vWoodStage S ON' +
        ' S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHomeID) ' +
        'WDJ ON WDJ.JobID = PSV.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.CarpetStage, H.Descrip' +
        'tion AS CarpetLotStatus  FROM Carpet_Jobs P INNER JOIN vCarpetSt' +
        'age S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.Spec' +
        'HomeID) CJ ON CJ.JobID = PSV.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.WindowStage, H.Descrip' +
        'tion AS WindowLotStatus  FROM Window_Jobs P INNER JOIN vWindowSt' +
        'age S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.Spec' +
        'HomeID) WJ ON WJ.JobID = PSV.ID'
      #9'LEFT OUTER JOIN'
      
        '    (SELECT CASE WHEN TIM.JobID = 0 THEN TIM.ProjectID ELSE TIM.' +
        'JobID END AS JobID'
      
        #9#9#9',SUM(CASE WHEN TAS.DepartmentID = 1 THEN TIM.TimeOnTask END) ' +
        'AS PMTaskHours'
      
        #9#9#9',SUM(CASE WHEN TAS.DepartmentID = 2 THEN TIM.TimeOnTask END) ' +
        'AS SMTaskHours'
      #9#9#9',SUM(TIM.TimeOnTask) AS TotalTaskHours'
      #9#9' FROM TimeTracking TIM'
      #9#9#9'INNER JOIN TimeTasks TAS ON TAS.ID = TIM.TaskID'
      
        #9#9' GROUP BY CASE WHEN TIM.JobID = 0 THEN TIM.ProjectID ELSE JobI' +
        'D END) TASK ON CASE WHEN TASK.JobID = 0 THEN PSV.ProjectID ELSE ' +
        'TASK.JobID END = PSV.ID'
      
        #9'LEFT OUTER JOIN dbo.PCOProjectStakeHolders SH ON SH.ProjectID =' +
        ' PSV.ProjectID AND SH.PCOID = PD.PCOID '
      
        #9'LEFT OUTER JOIN ProjectPlansContractAddendum PPA ON PPA.Project' +
        'ID = PSV.ProjectID AND PPA.PlanID = PD.PlanID AND PPA.ContractAd' +
        'dendumID = SH.ContractAddendumID'
      
        #9'LEFT OUTER JOIN LateChangeCategories LCC ON LCC.ID = PD.LateCha' +
        'ngeCategoryID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotSelectionVersions V ON V.' +
        'JobID = PSV.ID AND V.FinalVersionDate IS NOT NULL'
      
        #9'LEFT OUTER JOIN mpcs.dbo.Contractor C ON C.ID = PSV.ContractorI' +
        'D'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.vTotals TUA ON TUA.JobID = P' +
        'SV.ID AND TUA.VersionID = V.ID'
      
        #9'LEFT OUTER JOIN ProjectPlanOverallStatus OV ON OV.ProjectID = P' +
        'SV.ProjectID AND OV.PCOID = PD.PCOID AND OV.PlanID = PD.PlanID'
      #9'LEFT OUTER JOIN PCOProjectStatus PPS ON PPS.ID = OV.PCOStatusID'
      ' WHERE '#9'pd_ConstructionStatus = '#39'Sheetrock Hold'#39
      '')
    Left = 488
    Top = 216
  end
  object dsHold: TDataSource
    DataSet = qryHold
    Left = 488
    Top = 272
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 736
    Top = 184
    PixelsPerInch = 96
    object styGreen: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styRed: TcxStyle
      AssignedValues = [svColor]
      Color = 8421631
    end
    object styYellow: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styPurple: TcxStyle
      AssignedValues = [svColor]
      Color = 10630504
    end
    object styOrange: TcxStyle
      AssignedValues = [svColor]
      Color = 33023
    end
  end
end
