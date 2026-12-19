inherited frmInstallTaskTracking: TfrmInstallTaskTracking
  Left = 2104
  Top = 53
  Caption = 'Install Task Tracking'
  ClientHeight = 338
  Menu = MainMenu1
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 319
    ExplicitTop = 768
  end
  object grdTracking: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 658
    Height = 278
    Align = alClient
    TabOrder = 1
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdTrackingActiveTabChanged
    ExplicitWidth = 1433
    ExplicitHeight = 727
    object tvTracking: TcxGridDBTableView
      OnDblClick = tvTrackingDblClick
      OnMouseDown = tvTrackingMouseDown
      OnEditing = tvTrackingEditing
      DataController.DataSource = dsInstallJobTasks
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobNum'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvTrackingJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvTrackingFinalized_Sales_Amount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvTrackingLF_Size_Final
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvTrackingRoomCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvTrackingTaskCount
        end
        item
          Format = ',0.00'
          Kind = skSum
          Position = spFooter
          Column = tvTrackingTotalTaskTime
        end
        item
          Format = ',0.00'
          Kind = skSum
          Position = spFooter
          Column = tvTrackingCompletedTaskHours
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          Column = tvTrackingActualHoursOnJob
        end
        item
          Format = ',0 %;-,0 %'
          Kind = skAverage
          Position = spFooter
          Column = tvTrackingPercentComplete
        end
        item
          Format = ',0 %;-,0 %'
          Kind = skAverage
          Position = spFooter
          Column = tvTrackingProductivity
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvTrackingJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvTrackingFinalized_Sales_Amount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvTrackingLF_Size_Final
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvTrackingRoomCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvTrackingTaskCount
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = tvTrackingTotalTaskTime
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = tvTrackingCompletedTaskHours
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = tvTrackingActualHoursOnJob
        end
        item
          Format = ',0 %;-,0 %'
          Kind = skAverage
          Column = tvTrackingPercentComplete
        end
        item
          Format = ',0 %;-,0 %'
          Kind = skAverage
          Column = tvTrackingProductivity
        end>
      DataController.Summary.OnAfterSummary = tvTrackingDataControllerSummaryAfterSummary
      DataController.OnCompare = tvTrackingDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmInstallTaskTracking.styOddRow
      OnCustomDrawColumnHeader = tvTrackingCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvTrackingCustomDrawGroupCell
      object tvTrackingJobID: TcxGridDBColumn
        Caption = 'JobID'
        DataBinding.FieldName = 'NewJobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTrackingJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTrackingPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvTrackingContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTrackingProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvTrackingPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTrackingJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvTrackingSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTrackingFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvTrackingConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'ConstructionTypes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvTrackingFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Gross Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrackingLF_Size_Final: TcxGridDBColumn
        Caption = 'Gross LF'
        DataBinding.FieldName = 'LF_Size_Final_Gross'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTrackingEstimateCompleteBy: TcxGridDBColumn
        Caption = 'Est. Complete By'
        DataBinding.FieldName = 'EstimateCompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrackingEstimateCompleteDate: TcxGridDBColumn
        DataBinding.FieldName = 'EstimateCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvTrackingPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrackingLastWorkedDate: TcxGridDBColumn
        Caption = 'Last Worked Date'
        DataBinding.FieldName = 'LastWorkedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvTrackingLastWorkedDateStylesGetContentStyle
        Width = 70
      end
      object tvTrackingScore_LoggedInDate: TcxGridDBColumn
        Caption = 'Scored Date'
        DataBinding.FieldName = 'Score_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrackingCommitted_CabInstall: TcxGridDBColumn
        Caption = 'Planned Install Complete'
        DataBinding.FieldName = 'Committed_CabInstall'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrackingInstallScorecardDate: TcxGridDBColumn
        Caption = 'Install Scorecard'
        DataBinding.FieldName = 'InstallScorecardDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrackingInstallCrew: TcxGridDBColumn
        Caption = 'Install Crew'
        DataBinding.FieldName = 'InstallCrew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrackingRoomCount: TcxGridDBColumn
        Caption = '# of Rooms'
        DataBinding.FieldName = 'RoomCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTrackingTaskCount: TcxGridDBColumn
        Caption = '# of Tasks'
        DataBinding.FieldName = 'TaskCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTrackingTotalTaskTime: TcxGridDBColumn
        Caption = 'Total Estimated Task Time'
        DataBinding.FieldName = 'TotalTaskTime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTrackingActualHoursOnJob: TcxGridDBColumn
        Caption = 'Actual Hours on Job'
        DataBinding.FieldName = 'ActualHoursOnJob'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvTrackingCompletedTaskHours: TcxGridDBColumn
        Caption = 'Completed Task Hours'
        DataBinding.FieldName = 'CompletedTaskHous'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrackingPercentComplete: TcxGridDBColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0 %;-,0 %'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvTrackingProductivity1: TcxGridDBColumn
        DataBinding.FieldName = 'Productivity'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 %;-,0.0 %'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvTrackingProductivity: TcxGridDBColumn
        Caption = 'Productivity'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'([Completed Task Hours]/[Actual Hours on Job])*100'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 %;-,0.0 %'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTrackingJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvTrackingNoteCategory: TcxGridDBColumn
        Caption = 'Note Category'
        DataBinding.FieldName = 'NoteCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvTrackingNotes: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvTrackingIsAddOn: TcxGridDBColumn
        Caption = 'Is Add On'
        DataBinding.FieldName = 'IsAddOn'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object tvTimeTracking: TcxGridDBTableView
      OnDblClick = tvTimeTrackingDblClick
      OnEditing = tvTimeTrackingEditing
      DataController.DataSource = dsTimecardSummary
      DataController.KeyFieldNames = 'HeaderID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvTimeTrackingFirstName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvTimeTrackingFirstName
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmInstallTaskTracking.styOddRow
      OnCustomDrawColumnHeader = tvTrackingCustomDrawColumnHeader
      object tvTimeTrackingHeaderID: TcxGridDBColumn
        Caption = 'Header ID'
        DataBinding.FieldName = 'HeaderID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTimeTrackingFirstName: TcxGridDBColumn
        Caption = 'First Name'
        DataBinding.FieldName = 'FirstName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvTimeTrackingLastName: TcxGridDBColumn
        Caption = 'Last Name'
        DataBinding.FieldName = 'LastName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvTimeTrackingBadgeNumber: TcxGridDBColumn
        Caption = 'Badge #'
        DataBinding.FieldName = 'BadgeNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTimeTrackingJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTimeTrackingPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvTimeTrackingsubmittingUser: TcxGridDBColumn
        Caption = 'Supervisor '
        DataBinding.FieldName = 'submittingUser'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvTimeTrackingDateWorked: TcxGridDBColumn
        Caption = 'Date Worked'
        DataBinding.FieldName = 'DateWorked'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvTimeTrackingCabinetInstallHours: TcxGridDBColumn
        Caption = 'Cabinet Install Hours'
        DataBinding.FieldName = 'CabinetInstallHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTimeTrackingFixInstallHours: TcxGridDBColumn
        Caption = 'Fix Install Hours'
        DataBinding.FieldName = 'FixInstallHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTimeTrackingWorkOrderHours: TcxGridDBColumn
        Caption = 'Work Order Hours'
        DataBinding.FieldName = 'WorkOrderHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTimeTrackingDeliveryHours: TcxGridDBColumn
        Caption = 'Delivery Hours'
        DataBinding.FieldName = 'DeliveryHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTimeTrackingTouchUpDetailHours: TcxGridDBColumn
        Caption = 'Touch-Up / Detail Hours'
        DataBinding.FieldName = 'TouchUpDetailHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTimeTrackingFieldMeasureHours: TcxGridDBColumn
        Caption = 'Field Measure hours'
        DataBinding.FieldName = 'FieldMeasureHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTimeTrackingTileFloorHours: TcxGridDBColumn
        Caption = 'Tile Floor Hours'
        DataBinding.FieldName = 'TileFloorHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTimeTrackingSolidSurfaceHours: TcxGridDBColumn
        Caption = 'Solid Surface Hours'
        DataBinding.FieldName = 'SolidSurfaceHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTimeTrackingTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'TotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTimeTrackingPrevailingWageJob: TcxGridDBColumn
        Caption = 'Prevailing Job Wage'
        DataBinding.FieldName = 'PrevailingWageJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
    end
    object tvInstallEstimate: TcxGridDBTableView
      OnDblClick = tvInstallEstimateDblClick
      OnMouseDown = tvInstallEstimateMouseDown
      OnEditing = tvInstallEstimateEditing
      DataController.DataSource = dsInstallEstimate
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvInstallEstimateJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateFinalized_Sales_Amount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateLF_Size_Final
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateRoomCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateTaskCount
        end
        item
          Format = ',0.0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateTotalEstTime
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateFieldNumOfCabs
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateBaseQty
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateUpperQty
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateFTCQty
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateMiscCabinetQty
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateEstNoOfCabs
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvInstallEstimateJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvInstallEstimateFinalized_Sales_Amount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateLF_Size_Final
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateRoomCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateTaskCount
        end
        item
          Format = ',0.0'
          Kind = skSum
          Column = tvInstallEstimateTotalEstTime
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateFieldNumOfCabs
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateBaseQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateUpperQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateFTCQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateMiscCabinetQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateEstNoOfCabs
        end>
      DataController.OnCompare = tvInstallEstimateDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentEven = dmInstallTaskTracking.styOddRow
      Styles.ContentOdd = dmInstallTaskTracking.styOddRow
      OnCustomDrawGroupCell = tvInstallEstimateCustomDrawGroupCell
      object tvInstallEstimateID: TcxGridDBColumn
        Caption = 'JobID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateMainJobID: TcxGridDBColumn
        Caption = 'Main JobID'
        DataBinding.FieldName = 'MainJobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimatePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvInstallEstimateContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvInstallEstimateProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvInstallEstimatePlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvInstallEstimateCabSalesRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateCity: TcxGridDBColumn
        DataBinding.FieldName = 'City'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvInstallEstimateConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvInstallEstimateFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallEstimateSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallEstimateCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallEstimatePlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallEstimateFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallEstimateLF_Size_Final: TcxGridDBColumn
        Caption = 'Gross LF'
        DataBinding.FieldName = 'LF_Size_Final_Gross'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallEstimateEstimateCompleteDate: TcxGridDBColumn
        Caption = 'Estimate Complete Date'
        DataBinding.FieldName = 'EstimateCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallEstimateEstimateCompleteBy: TcxGridDBColumn
        Caption = 'Est. Complete By'
        DataBinding.FieldName = 'EstimateCompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateFieldNumOfCabs: TcxGridDBColumn
        Caption = 'MFG # of Cabs'
        DataBinding.FieldName = '#ofCabs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateEstNoOfCabs: TcxGridDBColumn
        Caption = 'Estimated # of Cabs'
        DataBinding.FieldName = 'EstNoOfCabs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateBaseQty: TcxGridDBColumn
        Caption = 'Base Qty'
        DataBinding.FieldName = 'BaseQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvInstallEstimateUpperQty: TcxGridDBColumn
        Caption = 'Upper Qty'
        DataBinding.FieldName = 'UpperQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvInstallEstimateFTCQty: TcxGridDBColumn
        Caption = 'FTC Qty'
        DataBinding.FieldName = 'FTCQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvInstallEstimateMiscCabinetQty: TcxGridDBColumn
        Caption = 'Misc Cabinet Qty'
        DataBinding.FieldName = 'MiscCabinetQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvInstallEstimateRoomCount: TcxGridDBColumn
        Caption = '# of Rooms'
        DataBinding.FieldName = 'RoomCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateTotalQty: TcxGridDBColumn
        Caption = 'Total Est Qty'
        DataBinding.FieldName = 'TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvInstallEstimateTaskCount: TcxGridDBColumn
        Caption = '# of Tasks'
        DataBinding.FieldName = 'TaskCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateTotalEstTime: TcxGridDBColumn
        Caption = 'Total Est. Time (Hrs)'
        DataBinding.FieldName = 'TotalEstTime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallEstimateJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 400
      end
      object tvInstallEstimateIsAddOn: TcxGridDBColumn
        Caption = 'Is Add On'
        DataBinding.FieldName = 'IsAddOn'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvInstallEstimate: TcxGridLevel
      Caption = 'Install Estimate'
      GridView = tvInstallEstimate
    end
    object lvTracking: TcxGridLevel
      Caption = 'Job Task Tracking'
      GridView = tvTracking
    end
    object lvTimeTracking: TcxGridLevel
      Caption = 'Time Card Summary'
      GridView = tvTimeTracking
      Visible = False
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1433
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 448
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmInstallTaskTracking.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTracking
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTracking
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTracking
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTracking
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 297
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
      object ToolButton4: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 344
        Top = 0
        Caption = 'btnDateRange'
        Enabled = False
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
      object ToolButton5: TToolButton
        Left = 383
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 11
        Style = tbsSeparator
      end
      object btnNewTimeCard: TToolButton
        Left = 391
        Top = 0
        Caption = 'New Time Card'
        ImageIndex = 2
        OnClick = btnNewTimeCardClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 623
      Top = 2
      AutoSize = False
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      Visible = False
      Height = 38
      Width = 117
      AnchorX = 682
      AnchorY = 21
    end
    object btnExceptions: TButton
      Left = 1296
      Top = 10
      Width = 99
      Height = 25
      Caption = 'Exceptions (00)'
      TabOrder = 2
      Visible = False
      OnClick = btnExceptionsClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 674
    Top = 180
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 711
    Top = 180
  end
  inherited tmrCheckUpdate: TTimer
    Left = 638
    Top = 180
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 747
    Top = 180
  end
  object dsInstallJobTasks: TDataSource
    DataSet = qryInstallJobTasks
    Left = 144
    Top = 328
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 120
    Top = 112
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 784
    Top = 180
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdTracking
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45765.296256631950000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 224
    Top = 200
  end
  object qryInstallJobTasks: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT '
      #9'T.NewJobID'
      #9',T.JobNum'
      #9',T.Part'
      #9',T.EstimateCompleteDate'
      #9',T.EstimateCompleteBy'
      
        #9',CASE WHEN T.NewJobID IS NULL THEN 100 ELSE T.PercentComplete E' +
        'ND AS PercentComplete'
      
        #9',(SELECT ISNULL(SUM(InstallHours),0) FROM TimeCards WHERE JobNu' +
        'm = CASE WHEN LEN(T.Part) = 0 THEN CAST(T.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(T.JobNum AS VARCHAR(10))+'#39'-'#39'+T.Part END) AS ActualHou' +
        'rsOnJob'
      ' '#9',(SELECT COUNT(*) AS RoomCount '
      #9'  FROM InstallJobRooms JR '
      #9'  WHERE JR.JobID = T.NewJobID) AS RoomCount'
      ' '#9',(SELECT COUNT(*) AS RoomCount '
      #9'  FROM InstallJobRooms JR '
      #9#9'INNER JOIN InstallJobTasks JT ON JT.JobRoomID = JR.ID'
      #9'  WHERE JR.JobID = T.NewJobID) AS TaskCount'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial'
      #9',JD.Finalized_Sales'
      #9',JD.Planned_Install_Date'
      #9',JD.JobFolderLink'
      #9',JD.InstallCrew'
      #9',JD.InstallScorecardDate'
      #9',JD.Committed_CabInstall'
      
        #9',SUBSTRING(JD.ConstructionTypes,1,LEN(JD.ConstructionTypes) - 1' +
        ') AS ConstructionTypes'
      #9',Finalized_Sales_Amount'
      #9',LF_Size_Final_Gross'
      #9',JD.Score_LoggedInDate'
      #9',SUM(T.TotalTaskTime) AS TotalTaskTime'
      #9',SUM(T.CompletedTaskHous) AS CompletedTaskHous'
      #9',T.NoteCategory'
      #9',T.Notes'
      #9',T.LoggedDate AS LastWorkedDate'
      #9',P.ProjectName'
      #9',PP.[Plan]'
      'FROM'
      #9'(SELECT '
      #9#9#9'IJR.NewJobID'
      #9#9#9',IJD.JobNum'
      #9#9#9',IJD.Part'
      #9#9#9',IJD.AddOnPart'
      #9#9#9',JI.EstimateCompleteDate'
      #9#9#9',JI.EstimateCompleteBy'
      #9#9#9',N.NoteCategory'
      #9#9#9',N.Notes'
      #9#9#9',MAX(CL.LoggedDate) AS LoggedDate'
      #9#9#9',SUM((T.TaskQty * TT.TimePerTask) / 60.0) AS TotalTaskTime'
      
        #9#9#9',SUM(((T.TaskQty * TT.TimePerTask) / 60.0) * (CL.PercentageCo' +
        'mplete/100.0)) AS CompletedTaskHous'
      
        #9#9#9',CASE WHEN SUM((T.TaskQty * TT.TimePerTask) / 60.0) = 0 THEN ' +
        '0 ELSE '
      
        #9#9#9' (SUM(((T.TaskQty * TT.TimePerTask) / 60.0) * (CL.PercentageC' +
        'omplete/100.0)) / SUM((T.TaskQty * TT.TimePerTask) / 60.0)) * 10' +
        '0 END AS PercentComplete'
      #9'FROM InstallJobsInfo JI'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part, AddOnPart FROM PCJobData ' +
        'WHERE JobNum <> 888) IJD ON IJD.ID = JI.JobID'
      #9#9'LEFT OUTER JOIN InstallJobRooms IJR ON IJR.NewJobID = JI.JobID'
      #9#9'LEFT OUTER JOIN InstallJobTasks T ON T.JobRoomID = IJR.ID'
      #9#9'LEFT OUTER JOIN InstallTaskTimes TT ON TT.TaskID = T.TaskID'
      #9#9'LEFT OUTER JOIN '
      
        #9#9#9'(SELECT JN.JobID, JN.Notes, BC.Description AS NoteCategory FR' +
        'OM InstallJobNotes JN INNER JOIN InstallNoteCategories BC ON BC.' +
        'ID = JN.NoteCategoryID) N ON N.JobID = JI.JobID'
      #9#9'LEFT OUTER JOIN ('
      #9#9#9#9'SELECT ID'
      #9#9#9#9#9#9',RoomID'
      #9#9#9#9#9#9',PercentageComplete'
      #9#9#9#9#9#9',LoggedBy'
      #9#9#9#9#9#9',LoggedDate'
      #9#9#9#9'FROM dbo.ChangeLog_InstallRooms AS CLG'
      #9#9#9#9'WHERE ('
      #9#9#9#9#9#9'ID IN ('
      #9#9#9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9#9#9'FROM dbo.ChangeLog_InstallRooms AS CL2'
      #9#9#9#9#9#9#9'WHERE (CLG.RoomID = RoomID)'
      #9#9#9#9#9#9#9'GROUP BY RoomID'
      #9#9#9#9#9#9#9')'
      #9#9#9#9#9#9')'
      #9#9#9#9') AS CL ON CL.RoomID = IJR.ID'
      #9'WHERE JI.EstimateCompleteDate IS NOT NULL'
      #9'GROUP BY '
      #9#9#9'IJR.NewJobID'
      #9#9#9',IJD.JobNum'
      #9#9#9',IJD.Part'
      #9#9#9',IJD.AddOnPart'
      #9#9#9',JI.EstimateCompleteDate'
      #9#9#9',JI.EstimateCompleteBy'
      #9#9#9',N.NoteCategory'
      #9#9#9',N.Notes'
      #9#9#9'--,CL.LoggedDate'
      #9#9#9') T'
      #9'LEFT OUTER JOIN '
      #9'('
      #9#9'SELECT '
      #9#9#9'J.JobNum'
      #9#9#9',J.Part'
      #9#9#9',J.AddOnPart'
      
        #9#9#9',(SELECT ISNULL(Construction_Type,'#39#39')+'#39'; '#39' FROM PCJobData TC ' +
        'WHERE TC.JobNum = J.JobNum  GROUP BY ISNULL(Construction_Type,'#39#39 +
        ')  FOR XML PATH('#39#39')) AS ConstructionTypes'
      #9#9#9',SUM(J.Finalized_Sales_Amount) AS Finalized_Sales_Amount'
      #9#9#9',SUM(J.LF_Size_Final_Gross) AS LF_Size_Final_Gross'
      #9#9#9',C.Name AS Contractor'
      #9#9#9',J.Job_Name'
      #9#9#9',J.Sales_Initial'
      #9#9#9',J.JobFolderLink'
      #9#9#9',J.InstallCrew'
      #9#9#9',J.InstallScorecardDate'
      #9#9#9',J.Committed_CabInstall'
      #9#9#9',SC.Score_LoggedInDate'
      #9#9#9',J.ProjectID'
      #9#9#9',MIN(Finalized_Sales) AS Finalized_Sales'
      #9#9#9',MIN(Planned_Install_Date) AS Planned_Install_Date'
      #9#9'FROM PCJobData J'
      #9#9#9'LEFT OUTER JOIN Contractor C ON C.ID = J.ContractorID'
      
        #9#9#9'LEFT OUTER JOIN Scorecards SC ON SC.KeyID = J.ID AND SC.Type ' +
        '= '#39'Install'#39
      #9#9'WHERE J.Part NOT LIKE ('#39'%CC%'#39')'
      #9#9'GROUP BY '
      #9#9#9'J.JobNum'
      #9#9#9',J.Part'
      #9#9#9',J.AddOnPart'
      #9#9#9',C.Name'
      #9#9#9',J.Job_Name'
      #9#9#9',J.Sales_Initial'
      #9#9#9',J.JobFolderLink'
      #9#9#9',J.InstallCrew'#9
      #9#9#9',J.InstallScorecardDate'
      #9#9#9',J.Committed_CabInstall'
      #9#9#9',SC.Score_LoggedInDate'
      #9#9#9',J.ProjectID'
      #9') JD ON JD.JobNum = T.JobNum AND JD.Part = T.Part'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = T.NewJobID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      
        'WHERE JD.Planned_Install_Date IS NOT NULL AND CONVERT(VARCHAR(10' +
        '),JD.Planned_Install_Date,120) BETWEEN CONVERT(VARCHAR(10),@STAR' +
        'TDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      'GROUP BY '
      #9'T.NewJobID'
      #9',T.JobNum'
      #9',T.Part'
      #9',T.AddOnPart'
      #9',T.EstimateCompleteDate'
      #9',T.EstimateCompleteBy'
      #9',T.PercentComplete'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial'
      #9',JD.Finalized_Sales'
      #9',JD.Planned_Install_Date'
      #9',JD.JobFolderLink'
      #9',JD.InstallCrew'
      #9',JD.InstallScorecardDate'
      #9',JD.Committed_CabInstall'
      #9',JD.ConstructionTypes'
      #9',Finalized_Sales_Amount'
      #9',LF_Size_Final_Gross'
      #9',JD.Score_LoggedInDate'
      #9',T.NoteCategory'
      #9',T.Notes '
      #9',T.LoggedDate'
      #9',P.ProjectName'
      #9',PP.[Plan]')
    Left = 144
    Top = 272
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object MainMenu1: TMainMenu
    Left = 256
    Top = 200
    object Reports1: TMenuItem
      Caption = 'Reports'
      object InstallTasksChangelogReport1: TMenuItem
        Caption = 'Install Tasks Changelog Report'
        OnClick = InstallTasksChangelogReport1Click
      end
      object InstallTasksReport1: TMenuItem
        Caption = 'Install Tasks Report'
        OnClick = InstallTasksReport1Click
      end
      object InstallProductivityReport1: TMenuItem
        Caption = 'Install Productivity Report'
        OnClick = InstallProductivityReport1Click
      end
    end
    object Modules1: TMenuItem
      Caption = 'Modules'
      object UOM1: TMenuItem
        Caption = 'UOM'
        OnClick = UOM1Click
      end
      object Tasks1: TMenuItem
        Caption = 'Tasks'
        OnClick = Tasks1Click
      end
      object RoomTypes1: TMenuItem
        Caption = 'Room Types'
        OnClick = RoomTypes1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object AddRoomstoTrack1: TMenuItem
        Caption = 'Add Rooms to Track'
      end
      object rackCompletion1: TMenuItem
        Caption = 'Track Completion'
      end
      object InstallEmployees1: TMenuItem
        Caption = 'Install Employees'
        OnClick = InstallEmployees1Click
      end
      object InstallNoteCategories1: TMenuItem
        Caption = 'Install Note Categories'
        OnClick = InstallNoteCategories1Click
      end
    end
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 13107576
    ImageInfo = <
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00000000000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF0000000000FF00FF00FF00FF00FF00FF000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00BDBDBD00A5A5A500A5A5A500A5A5A500A5A5
          A50042424200FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C9C9C00DEDEDE00CECECE00DEDEDE00EFEFEF00DEDEDE00DEDE
          DE00C6C6C6006363630063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF009C9C9C00CECECE00C6C6C6009C9C9C00ADADAD00ADADAD00ADADAD009494
          9400CECECE00C6C6C6009494940063636300FF00FF00FF00FF00FF00FF009C9C
          9C00CECECE00C6C6C600C6C6C600CECECE00B5B5B500C6C6C600C6C6C600C6C6
          C600B5B5B500A5A5A500C6C6C6009494940063636300FF00FF00FF00FF00CECE
          CE00C6C6C600C6C6C600C6C6C600CECECE00ADADAD00C6C6C600C6C6C600C6C6
          C600CECECE00CECECE00A5A5A500C6C6C60052525200FF00FF00FF00FF00DEDE
          DE00CECECE00CECECE00C6C6C600C6C6C600DEDEDE00A5A5A500C6C6C600C6C6
          C600CECECE00CECECE00DEDEDE00CECECE0063636300FF00FF00BDBDBD00C6C6
          C600CECECE00CECECE00CECECE00B5B5B500FF00FF0094949400C6C6C600C6C6
          C600CECECE00A5A5A500C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600C6C6C600DEDEDE00B5B5B500ADADAD00A5A5A500ADAD
          AD00ADADAD00C6C6C600C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600CECECE00DEDEDE00C6C6C600CECECE00CECECE00C6C6
          C600BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600424242009C9C9C00CECE
          CE00C6C6C600C6C6C600C6C6C600BDBDBD00A5A5A500C6C6C600B5B5B500A5A5
          A500BDBDBD00CECECE00C6C6C600C6C6C6009494940063636300FF00FF00DEDE
          DE00C6C6C600C6C6C600C6C6C600DEDEDE00BDBDBD00B5B5B500C6C6C600C6C6
          C600BDBDBD00C6C6C600C6C6C600C6C6C60063636300FF00FF00FF00FF00BDBD
          BD00C6C6C600C6C6C600CECECE00C6C6C600EFEFEF00CECECE00B5B5B500ADAD
          AD00CECECE00C6C6C600C6C6C600C6C6C60042424200FF00FF00FF00FF00FF00
          FF00CECECE00CECECE00CECECE00CECECE00CECECE00DEDEDE00CECECE00C6C6
          C600C6C6C600DEDEDE00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00CECECE00CECECE00DEDEDE00DEDEDE00CECECE00DEDEDE00DEDE
          DE00EFEFEF00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00BDBDBD00DEDEDE00CECECE00CECECE00DEDEDE00C6C6
          C600FF00FF0063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end>
  end
  object pmPeriod: TPopupMenu
    Images = imgLstSortGlyphs
    Left = 376
    Top = 258
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      OnClick = GroupByDayMeetClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
      OnClick = GroupByWeekMeetClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
      OnClick = GroupByMonthMeetClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
      OnClick = GroupByQuarterMeetClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
      OnClick = GroupYearMeetClick
    end
    object MenuItem1: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdTracking
    PopupMenus = <>
    Left = 376
    Top = 320
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 528
    Top = 264
  end
  object dsTimecardSummary: TDataSource
    DataSet = qryTimecardSummary
    Left = 248
    Top = 423
  end
  object qryTimecardSummary: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE'#9'DATETIME = :StartDate'
      'DECLARE @ENDDATE'#9'DATETIME = :EndDate'
      'SELECT '
      #9'D.ID AS HeaderID'
      #9',E.BadgeNumber'
      #9',E.FirstName'
      #9',E.LastName'
      
        #9',CASE WHEN CHARINDEX('#39'-'#39',D.JobNum) = 0 THEN D.JobNum ELSE LEFT(' +
        'D.JobNum,CHARINDEX('#39'-'#39',D.JobNum)-1) END AS JobNum'
      
        #9',CASE WHEN CHARINDEX('#39'-'#39',D.JobNum) = 0 THEN NULL ELSE REVERSE(L' +
        'EFT(REVERSE(D.JobNum),CHARINDEX('#39'-'#39',REVERSE(D.JobNum))-1)) END A' +
        'S Part'
      #9',D.PrevailingWageJob'
      #9',D.DateWorked AS DateWorked'
      #9',D.SubmittedBy AS submittingUser'
      #9',SUM(D.InstallHours) AS CabinetInstallHours'
      #9',SUM(D.InstallFixHours) AS FixInstallHours'
      #9',SUM(D.WorkorderHours) AS WorkOrderHours'
      #9',SUM(D.DeliveryHours) AS DeliveryHours'
      #9',SUM(D.TouchUpDetailHours) AS TouchUpDetailHours'
      #9',SUM(D.FieldMeasureHours) AS FieldMeasureHours'
      #9',SUM(D.TileFloorHours) AS TileFloorHours'
      #9',SUM(D.SolidSurfaceHours) AS SolidSurfaceHours'
      #9',ISNULL(SUM(D.InstallHours),0)'
      #9' +ISNULL(SUM(D.InstallFixHours),0)'
      #9' +ISNULL(SUM(D.WorkorderHours),0)'
      #9' +ISNULL(SUM(D.DeliveryHours),0)'
      #9' +ISNULL(SUM(D.TouchUpDetailHours),0)'
      #9' +ISNULL(SUM(D.FieldMeasureHours),0)'
      #9' +ISNULL(SUM(D.TileFloorHours),0)'
      #9' +ISNULL(SUM(D.SolidSurfaceHours),0) AS TotalHours'
      'FROM TimeCards D'
      
        #9'LEFT OUTER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = D.Emp' +
        'loyeeBadgeNumber'
      
        'WHERE CONVERT(VARCHAR(10),D.DateWorked, 120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE, 120) AND CONVERT(VARCHAR(10),@ENDDATE, 120)'
      'GROUP BY '
      #9'D.ID'
      #9',E.BadgeNumber'
      #9',E.FirstName'
      #9',E.LastName'
      #9',D.JobNum'
      #9',D.PrevailingWageJob'
      #9',D.DateWorked'
      #9',D.SubmittedBy'
      '')
    Left = 248
    Top = 368
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45356d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45382d
      end>
  end
  object qryExceptionCount: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS ExceptionCount'
      'FROM'
      #9'(SELECT C.CalendarDays, I.BadgeNumber, E.FullName'
      #9' FROM Calendar C CROSS JOIN _dmJobHoursInstallers I'
      
        #9#9'LEFT OUTER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = I.Ba' +
        'dgeNumber'
      
        #9' WHERE C.OfficeWorkdays = '#39'WorkDay'#39' AND C.CalendarDays >= '#39'04/0' +
        '1/2024'#39' AND CONVERT(VARCHAR(10), C.CalendarDays,120) < CONVERT(V' +
        'ARCHAR(10), GETDATE(),120)) C'
      #9'LEFT OUTER JOIN '
      #9' '#9'(SELECT '
      #9#9#9' H.DateStartTime'
      #9#9#9',H.BadgeNumber'
      #9#9#9',SUM(H.TotalHours) AS TotalHoursWorked'
      #9#9'FROM  _dmJobHoursHeader H '
      #9#9'GROUP BY '
      #9#9#9'H.DateStartTime'
      
        #9#9#9',H.BadgeNumber) H ON H.BadgeNumber = C.BadgeNumber AND  CONVE' +
        'RT(VARCHAR(10), C.CalendarDays,120) = CONVERT(VARCHAR(10),H.Date' +
        'StartTime,120)'
      
        #9'LEFT OUTER JOIN _dmJobHoursExceptions X ON X.BadgeNumber = C.Ba' +
        'dgeNumber AND CONVERT(VARCHAR(10), X.DateOfException,120) = CONV' +
        'ERT(VARCHAR(10),H.DateStartTime,120)'
      'WHERE ISNULL(H.TotalHoursWorked,0) <> 8')
    Left = 1024
    Top = 176
  end
  object dsInstallEstimate: TDataSource
    DataSet = qryInstallEstimate
    Left = 48
    Top = 232
  end
  object qryInstallEstimate: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',CASE '
      
        #9#9'WHEN LEN(ISNULL(JD.AddOnPart,'#39#39')) = 0 AND LEN(ISNULL(JD.RPart,' +
        #39#39')) = 0 THEN  (SELECT TOP 1 M.ID FROM PCJobData M WHERE M.JobNu' +
        'm = JD.JobNum AND LEN(ISNULL(M.AddOnPart,'#39#39')) = 0) '
      #9' ELSE JD.ID '
      #9' END AS MainJobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.AddOnPart'
      #9',C.Name AS Contractor'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial AS CabSalesRep'
      #9',JD.Job_Location AS City'
      #9',JD.Finalized_Sales '
      #9',JD.Finalized_Sales_Amount'
      #9',JD.LF_Size_Final_Gross'
      #9',JD.Mfg_Start'
      #9',JD.Site_Ready_Date'
      #9',JD.Committed_Delivery_Date'
      #9',JD.Planned_Install_Date'
      #9',JD.Construction_Type'
      #9',JI.EstimateCompleteDate'
      #9',JI.EstimateCompleteBy'
      
        #9',(SELECT COUNT(*) FROM InstallJobRooms WHERE NewJobID = JD.ID) ' +
        'AS RoomCount'
      
        #9',(SELECT SUM(TaskQty) FROM InstallJobRooms R INNER JOIN Install' +
        'JobTasks T ON T.JobRoomID = R.ID WHERE R.NewJobID = JD.ID) AS To' +
        'talQty'
      
        #9',(SELECT COUNT(T.TaskID) FROM InstallJobRooms R INNER JOIN Inst' +
        'allJobTasks T ON T.JobRoomID = R.ID WHERE R.NewJobID = JD.ID) AS' +
        ' TaskCount'
      #9',(SELECT (SUM(T.TaskQty * M.TimePerTask) / 60.0)'
      #9'  FROM InstallJobRooms R '
      #9#9'INNER JOIN InstallJobTasks T ON T.JobRoomID = R.ID '
      #9#9'LEFT OUTER JOIN InstallTaskTimes M ON M.TaskID = T.TaskID '
      #9'  WHERE R.NewJobID = JD.ID) AS TotalEstTime'
      #9',JD.JobFolderLink'
      #9',JD.Services'
      #9',NC.#ofCabs'
      #9',(SELECT SUM(J.TaskQty) '
      #9#9'FROM InstallJobRooms R'
      #9#9#9'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'
      
        #9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND T.ID = 36 WH' +
        'ERE R.NewJobID = JD.ID) AS BaseQty'
      #9',(SELECT SUM(J.TaskQty) '
      #9#9'FROM InstallJobRooms R'
      #9#9#9'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'
      
        #9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND T.ID = 37 WH' +
        'ERE R.NewJobID = JD.ID) AS UpperQty'
      #9',(SELECT SUM(J.TaskQty) '
      #9#9'FROM InstallJobRooms R'
      #9#9#9'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'
      
        #9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND T.ID = 38 WH' +
        'ERE R.NewJobID = JD.ID) AS FTCQty'
      #9',(SELECT SUM(J.TaskQty) '
      #9#9'FROM InstallJobRooms R'
      #9#9#9'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'
      
        #9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND T.ID = 49 WH' +
        'ERE R.NewJobID = JD.ID) AS MiscCabinetQty'
      #9',ISNULL((SELECT SUM(J.TaskQty) '
      #9#9'FROM InstallJobRooms R'
      #9#9#9'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'
      
        #9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND T.ID = 36 WH' +
        'ERE R.NewJobID = JD.ID),0)'
      #9'+ISNULL((SELECT SUM(J.TaskQty) '
      #9#9'FROM InstallJobRooms R'
      #9#9#9'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'
      
        #9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND T.ID = 37 WH' +
        'ERE R.NewJobID = JD.ID),0) '
      #9'+ISNULL((SELECT SUM(J.TaskQty) '
      #9#9'FROM InstallJobRooms R'
      #9#9#9'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'
      
        #9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND T.ID = 38 WH' +
        'ERE R.NewJobID = JD.ID),0)'
      #9'+ISNULL((SELECT SUM(J.TaskQty) '
      #9#9'FROM InstallJobRooms R'
      #9#9#9'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'
      
        #9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND T.ID = 49 WH' +
        'ERE R.NewJobID = JD.ID),0) AS EstNoOfCabs'
      
        #9',CASE WHEN LEN(ISNULL(JD.AddOnPart,'#39#39')) > 0 AND LEN(ISNULL(JD.R' +
        'Part,'#39#39')) = 0 THEN 1 ELSE 0 END AS IsAddOn'
      #9',P.ProjectName'
      #9',PP.[Plan]'
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN InstallJobsInfo JI ON JI.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN dbo._vMfgNoOfCabs AS NC ON NC.JobID = JD.ID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      'WHERE JD.Finalized_Sales IS NOT NULL'
      #9'AND JD.Committed_Delivery_Date >= '#39'01/01/2024'#39
      #9'AND JD.Part NOT LIKE '#39'%CC%'#39
      #9'AND ISNULL(JD.Services,'#39#39') NOT IN ('#39'Delivery Only'#39','#39'Will Call'#39')'
      #9'AND NOT(JD.JobNum IN (888,999))'
      #9'AND JD.Planned_Install_Date IS NOT NULL'
      '')
    Left = 48
    Top = 176
  end
  object pmEstimateQtys: TPopupMenu
    Left = 712
    Top = 256
    object InstallQtys1: TMenuItem
      Caption = 'Install Qtys'
      OnClick = InstallQtys1Click
    end
  end
end
