inherited frmDeliveryForecast: TfrmDeliveryForecast
  Left = 2025
  Top = 48
  Caption = 'Sales Delivery Schedule'
  ClientHeight = 975
  ClientWidth = 1531
  Menu = MainMenu1
  Position = poMainFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1549
  ExplicitHeight = 1036
  TextHeight = 13
  object PCTResetGrid1: TPCTResetGrid [0]
    Left = 48
    Top = 20
    Hint = 'Reset Grid to Default View'
    Caption = 'PCTResetGrid1'
    ParentShowHint = False
    ShowHint = True
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 956
    Width = 1531
    ExplicitTop = 956
    ExplicitWidth = 1531
  end
  object grdSalesDelivery: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1531
    Height = 891
    Align = alClient
    TabOrder = 1
    object tvSalesDelivery: TcxGridDBTableView
      OnMouseDown = tvSalesDeliveryMouseDown
      OnCellDblClick = tvSalesDeliveryCellDblClick
      OnEditing = tvSalesDeliveryEditing
      DataController.DataSource = dsGrid
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvSalesDeliverylf_size_final
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvSalesDeliveryFinalized_Sales_Amount
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSalesDeliveryMissing_Comments
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvSalesDeliveryCustomAmount
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvSalesDeliveryPDAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvSalesDeliveryCustomLF
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvSalesDeliveryPDlf
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvSalesDeliveryConfirmed_FSA
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvSalesDeliveryReschedule_FSA
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvSalesDeliveryConfirmed_LF
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvSalesDeliveryReschedule_LF
        end
        item
          Format = ',0.00'
          Kind = skSum
          Position = spFooter
          Column = tvSalesDeliveryTotalTaskTime
        end
        item
          Format = ',0.00'
          Kind = skSum
          Position = spFooter
          Column = tvSalesDeliveryRemainTaskHours
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skMax
          Position = spFooter
          Column = tvSalesDeliveryCumulativeSum
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesDeliveryNewRemainInstallHours
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skMax
          Position = spFooter
          Column = tvSalesDeliveryNewCumulativeSum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSalesDeliveryjobnum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvSalesDeliverylf_size_final
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvSalesDeliveryFinalized_Sales_Amount
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvSalesDeliveryMissing_Comments
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvSalesDeliveryCustomAmount
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvSalesDeliveryPDAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvSalesDeliveryCustomLF
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvSalesDeliveryPDlf
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvSalesDeliveryReschedule_FSA
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvSalesDeliveryConfirmed_FSA
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvSalesDeliveryConfirmed_LF
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvSalesDeliveryReschedule_LF
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = tvSalesDeliveryTotalTaskTime
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = tvSalesDeliveryRemainTaskHours
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skMax
          Column = tvSalesDeliveryCumulativeSum
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Column = tvSalesDeliveryNewRemainInstallHours
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skMax
          Column = tvSalesDeliveryNewCumulativeSum
        end>
      DataController.OnCompare = tvSalesDeliveryDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterAutoHeight = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = styOddRow
      OnCustomDrawColumnHeader = tvSalesDeliveryCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvSalesDeliveryCustomDrawGroupCell
      object tvSalesDeliveryID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSalesDeliveryJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSalesDeliveryjobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'jobnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvSalesDeliverypart: TcxGridDBColumn
        DataBinding.FieldName = 'part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvSalesDeliverySales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvSalesDeliverycontractor: TcxGridDBColumn
        DataBinding.FieldName = 'contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSalesDeliverysales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvSalesDeliveryConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesDeliveryjob_name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'job_name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSalesDeliverySuitePOBox: TcxGridDBColumn
        Caption = 'Suite / POBox'
        DataBinding.FieldName = 'SuitePOBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvSalesDeliveryStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSalesDeliveryStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesDeliveryjob_location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'job_location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSalesDeliveryMiles_From_Shop: TcxGridDBColumn
        Caption = 'Miles From Shop'
        DataBinding.FieldName = 'Miles_From_Shop'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvSalesDeliveryMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSalesDeliverypd_DaysStartCommit: TcxGridDBColumn
        Caption = 'Days From Start to Commit'
        DataBinding.FieldName = 'pd_DaysStartCommit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle5
        VisibleForCustomization = False
        Width = 55
      end
      object tvSalesDeliveryStorageToCommit: TcxGridDBColumn
        Caption = 'Storage To Commit'
        DataBinding.FieldName = 'StorageToCommit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle5
        Width = 55
      end
      object tvSalesDeliverySite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesDeliverySite_Ready_DateStylesGetContentStyle
        Width = 68
      end
      object tvSalesDeliveryDaysBetween_CommitSite: TcxGridDBColumn
        Caption = 'Days From Commit to Site'
        DataBinding.FieldName = 'DaysBetween_CommitSite'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle5
        Width = 45
      end
      object tvSalesDeliveryCommitted_Delivery_Original: TcxGridDBColumn
        Caption = 'Original Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Original'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvSalesDeliveryCommitted_DaysBetween: TcxGridDBColumn
        Caption = 'Days From Original to Commit'
        DataBinding.FieldName = 'Committed_DaysBetween'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvSalesDeliveryCommittedDeliveryDateWeek: TcxGridDBColumn
        Caption = 'Committed Delivery Week'
        DataBinding.FieldName = 'CommittedDeliveryDateWeek'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.Header = cxStyle5
        Width = 68
      end
      object tvSalesDeliveryCommittedDeliveryDateDay: TcxGridDBColumn
        Caption = 'Committed Delv Day'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Styles.Header = cxStyle5
        Width = 68
      end
      object tvSalesDeliveryEarliestDelvDateWeek: TcxGridDBColumn
        Caption = 'Earliest Avail Delv Week'
        DataBinding.FieldName = 'EarliestDelvDateWeek'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSalesDeliveryMfg7DaysOut: TcxGridDBColumn
        Caption = 'Early Avail Delv Date'
        DataBinding.FieldName = 'EarliestDelvDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesDeliveryMfg7DaysOutStylesGetContentStyle
        Styles.Header = cxStyle5
        Width = 68
      end
      object tvSalesDeliveryEarlyAvailDayCount: TcxGridDBColumn
        Caption = 'Early Avail Days'
        DataBinding.FieldName = 'EarlyAvailDayCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesDeliveryEarlyAvailDayCountStylesGetContentStyle
        Styles.Header = cxStyle5
        Width = 45
      end
      object tvSalesDeliveryWeekAvailPullUp: TcxGridDBColumn
        Caption = 'Week Avail to Pull Up   '
        DataBinding.FieldName = 'WeekAvailPullUp'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesDeliveryEarlyAvailDayCountStylesGetContentStyle
        Styles.Header = cxStyle5
        Width = 45
      end
      object tvSalesDeliveryCommitted_Delivery_Qualifier: TcxGridDBColumn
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
        Properties.ListSource = dsDelStatus
        Properties.OnValidate = gvDeliveryForecastCommitted_Delivery_QualifierPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 105
      end
      object tvSalesDeliveryGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Complete'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesDeliveryDaysBetween_GF_CDD: TcxGridDBColumn
        Caption = 'Days From Green to Commit'
        DataBinding.FieldName = 'DaysBetween_GF_CDD'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle5
        Width = 55
      end
      object tvSalesDeliveryplanned_install_date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'planned_install_date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnNow, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.WeekNumbers = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSalesDeliveryRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'CityRegion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSalesDeliveryInstallCrew: TcxGridDBColumn
        Caption = 'Install Crew'
        DataBinding.FieldName = 'InstallCrew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSalesDeliveryDriver: TcxGridDBColumn
        DataBinding.FieldName = 'Driver'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesDeliveryMfg_Complete: TcxGridDBColumn
        Caption = 'Mfg Complete'
        DataBinding.FieldName = 'Mfg_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 63
      end
      object tvSalesDeliveryMasterSchedule_Comment: TcxGridDBColumn
        Caption = 'Master Schedule Comment'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvSalesDeliveryPreBill_Sent: TcxGridDBColumn
        Caption = 'PreBill Sent'
        DataBinding.FieldName = 'PreBill_Sent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 63
      end
      object tvSalesDeliverycomments: TcxGridDBColumn
        Caption = 'General Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesDeliverydelivery_comments: TcxGridDBColumn
        Caption = 'Delivery Comments'
        DataBinding.FieldName = 'delivery_comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvSalesDeliveryClosed_by_Mfg: TcxGridDBColumn
        Caption = 'Mfg Complete'
        DataBinding.FieldName = 'Closed_by_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSalesDeliveryShipped_Complete: TcxGridDBColumn
        Caption = 'Mfg 100% Complete'
        DataBinding.FieldName = 'Shipped_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSalesDeliveryDelivery_Complete: TcxGridDBColumn
        Caption = 'Delivery 100% Complete'
        DataBinding.FieldName = 'Delivery_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSalesDeliveryMissing_Items: TcxGridDBColumn
        Caption = 'Missing Items'
        DataBinding.FieldName = 'Missing_Items'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSalesDeliveryMissing_Comments: TcxGridDBColumn
        Caption = 'Missing Comments'
        DataBinding.FieldName = 'Missing_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvSalesDeliveryInstallComments: TcxGridDBColumn
        Caption = 'Install Comments'
        DataBinding.FieldName = 'InstallComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSalesDeliveryJobSiteComments: TcxGridDBColumn
        Caption = 'Job Site Comments'
        DataBinding.FieldName = 'JobSiteComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSalesDeliveryDelivery_Missing_Comments: TcxGridDBColumn
        Caption = 'Delivery Missing Comments'
        DataBinding.FieldName = 'Delivery_Missing_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvSalesDeliveryProjectSuper: TcxGridDBColumn
        Caption = 'Job Supervisor'
        DataBinding.FieldName = 'ProjectSuper'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSalesDeliveryOfficePhone: TcxGridDBColumn
        Caption = 'Office Phone'
        DataBinding.FieldName = 'OfficePhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSalesDeliveryCellPhone: TcxGridDBColumn
        Caption = 'Cell Phone'
        DataBinding.FieldName = 'CellPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSalesDeliveryClosed_by_Delivery: TcxGridDBColumn
        Caption = 'Delivery Complete Date'
        DataBinding.FieldName = 'Closed_by_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesDeliveryDelivery_Missing_LoggedInBy: TcxGridDBColumn
        Caption = 'Delivery Missing Logged In By'
        DataBinding.FieldName = 'Delivery_Missing_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesDeliveryDelivery_Missing_LoggedInDate: TcxGridDBColumn
        Caption = 'Delivery Missing Logged In Date'
        DataBinding.FieldName = 'Delivery_Missing_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.Kind = ckDateTime
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesDeliveryWood_Type_Final: TcxGridDBColumn
        Caption = 'Wood Type Final'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSalesDeliveryFinish_type: TcxGridDBColumn
        DataBinding.FieldName = 'Finish_type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvSalesDeliveryShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 83
      end
      object tvSalesDeliveryPreSched_Notes: TcxGridDBColumn
        Caption = 'Delivery Status Notes'
        DataBinding.FieldName = 'PreSched_Notes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 126
      end
      object tvSalesDeliveryCustomAmount: TcxGridDBColumn
        Caption = 'Custom Amount'
        DataBinding.FieldName = 'Custom_FSA'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;(-$,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object tvSalesDeliveryCustomLF: TcxGridDBColumn
        Caption = 'Custom LF'
        DataBinding.FieldName = 'Custom_LF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSalesDeliveryPDAmount: TcxGridDBColumn
        Caption = 'Production Amount'
        DataBinding.FieldName = 'Prod_FSA'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;(-$,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSalesDeliveryPDlf: TcxGridDBColumn
        Caption = 'Production LF'
        DataBinding.FieldName = 'Prod_LF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSalesDeliveryReschedule_FSA: TcxGridDBColumn
        Caption = 'Reschedule Amount'
        DataBinding.FieldName = 'Reschedule_FSA'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvSalesDeliveryReschedule_LF: TcxGridDBColumn
        Caption = 'Reschedule LF'
        DataBinding.FieldName = 'Reschedule_LF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesDeliveryConfirmed_FSA: TcxGridDBColumn
        Caption = 'Confirmed Amount'
        DataBinding.FieldName = 'Confirmed_FSA'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvSalesDeliveryConfirmed_LF: TcxGridDBColumn
        Caption = 'Confirmed LF'
        DataBinding.FieldName = 'Confirmed_LF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesDeliveryFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 63
      end
      object tvSalesDeliveryFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Total Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;(-$,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvSalesDeliverylf_size_final: TcxGridDBColumn
        Caption = 'Total LF'
        DataBinding.FieldName = 'lf_size_final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesDeliveryInstalled: TcxGridDBColumn
        DataBinding.FieldName = 'Installed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSalesDeliveryMfgStage: TcxGridDBColumn
        Caption = 'Mfg Stage'
        DataBinding.FieldName = 'MfgStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvSalesDeliveryMfg_Days: TcxGridDBColumn
        Caption = 'Days in Manufacturing'
        DataBinding.FieldName = 'Mfg_Days'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object tvSalesDeliveryCommitted_CabInstall: TcxGridDBColumn
        Caption = 'Committed Install Complete'
        DataBinding.FieldName = 'Committed_CabInstall'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle5
        Width = 55
      end
      object tvSalesDeliveryPreSched_High: TcxGridDBColumn
        Caption = 'Highlight'
        DataBinding.FieldName = 'PreSched_High'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        Width = 40
      end
      object tvSalesDeliveryTotalTaskTime: TcxGridDBColumn
        Caption = 'Total Install Task Hours'
        DataBinding.FieldName = 'TotalTaskTime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesDeliveryPercentComplete: TcxGridDBColumn
        Caption = 'Percent Complete'
        DataBinding.FieldName = 'PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 %;(,0%)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesDeliveryCompleteTaskHours: TcxGridDBColumn
        Caption = 'Complete Install Task Hours'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[Total Install Task Hours]*([Percent Complete]/100)'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesDeliveryNewRemainInstallHours: TcxGridDBColumn
        Caption = 'Remaining Install Task Hours'
        DataBinding.FieldName = 'NewRemainInstallHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 3
        SortOrder = soAscending
        Width = 70
      end
      object tvSalesDeliveryRemainTaskHours: TcxGridDBColumn
        Caption = 'Remaining Install Task Hours (Old)'
        DataBinding.FieldName = 'RemainInstallHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesDeliveryCumulativeSum: TcxGridDBColumn
        Caption = 'Remaining Task Hours Cumulative Total (old)'
        DataBinding.FieldName = 'CumulativeSum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesDeliveryNewCumulativeSum: TcxGridDBColumn
        Caption = 'Remaining Task Hours Cumulative Total'
        DataBinding.FieldName = 'NewCumulativeSum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 70
      end
    end
    object lvSalesDelivery: TcxGridLevel
      GridView = tvSalesDelivery
    end
  end
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 41
    Width = 1531
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.Style = 8
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Delivery by Status'
      'Delivery by Dept')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1531
    ClientRectTop = 24
  end
  object pnlToolBar: TPanel [4]
    Left = 0
    Top = 0
    Width = 1531
    Height = 41
    Align = alTop
    TabOrder = 3
    object Label1: TLabel
      Left = 656
      Top = 13
      Width = 105
      Height = 13
      Caption = 'Balance Delivery Date'
      Visible = False
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 417
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = Images
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesDelivery
      end
      object PCTResetGrid2: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid2'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = PCTResetGrid2Click
        GridLink = grdSalesDelivery
      end
      object ToolButton2: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 98
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 139
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 180
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 221
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 229
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesDelivery
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesDelivery
      end
      object ToolButton5: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 319
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'Export to Excel'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportClick
      end
      object ToolButton9: TToolButton
        Left = 360
        Top = 0
        Width = 8
        Caption = 'ToolButton9'
        ImageIndex = 17
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 368
        Top = 0
        Caption = 'btnDateRange'
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
      object ToolButton6: TToolButton
        Left = 409
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 11
        Style = tbsSeparator
      end
    end
    object btnPullUp: TcxButton
      Left = 1200
      Top = 10
      Width = 210
      Height = 25
      Caption = 'Jobs Available to Pull Up (000)'
      TabOrder = 1
      Visible = False
      OnClick = btnPullUpClick
    end
    object edtBalanceDate: TcxDateEdit
      Left = 767
      Top = 10
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtBalanceDatePropertiesChange
      TabOrder = 2
      Visible = False
      Width = 98
    end
    object btnBalanceDeliveryDate: TButton
      Left = 722
      Top = 8
      Width = 122
      Height = 25
      Caption = 'Balance Delivery Date'
      TabOrder = 3
      OnClick = btnBalanceDeliveryDateClick
    end
    object lblDateRange: TcxLabel
      Left = 425
      Top = 8
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 4
    end
    object btnCabsInStorage: TcxButton
      Left = 976
      Top = 10
      Width = 210
      Height = 25
      Caption = 'Cabinets In Storage '
      TabOrder = 5
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 804
    Top = 286
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 845
    Top = 286
  end
  inherited tmrCheckUpdate: TTimer
    Left = 764
    Top = 286
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 92
  end
  object Images: TImageList
    Height = 32
    Width = 32
    Left = 885
    Top = 286
    Bitmap = {
      494C010112001400040020002000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      000000000000360000002800000080000000A000000001002000000000000040
      0100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EFDED600DED6CE00D6CEC600CEC6
      C600DECECE00EFDED60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EFDED600D6CECE00B5ADAD008C8C8C007B7B7B00737373007B7B
      7B007B7B7B0084848400BDB5B500EFDED6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000AD73
      6300AD6B6300AD6B6300AD6B6300AD6B6300AD6B6300AD6B6300AD6B6300AD6B
      6300AD6B6300AD6B6300AD6B6300A5635A00A5635A00A5635A009C5A5A009C5A
      52009C5A52009C52520094524A00944A4A00944A4A008C4A4A008C4242008C42
      42008C4242000000000000000000000000000000000000000000EFDED600D6CE
      C600ADADAD008C8C8C00737373006B6B6B006B6B6B006B6B63006B6B6B004A4A
      5200525252004A4A4A00393939008C8C8C00CEC6C600EFDED600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000AD73
      6300EFD6AD00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE
      9C00FFCE9C00FFC69400FFBD8C00F7B58400EFAD7B00EFA57300E79C6B00E794
      6300DE8C5A00DE845A00D67B5200CE734A00CE6B4200C6633900C65A3100C65A
      31008C42420000000000000000000000000000000000D6CEC600949494007373
      73006B6B6B0073736B008C8C8400A59C8C009C947B0084735A0063635A002121
      210052525200B5B5B500636363004A4A4A007373730094949400D6CEC6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B57B
      6B00AD6B6300FFF7EF00FFF7EF00FFF7EF00FFEFE700FFEFD600FFE7CE00FFDE
      C600FFD6BD00FFCEB500FFCEAD00F7C6A500F7BD9C00F7B58C00F7B58400F7AD
      7B00F7A57300F79C6B00EF9C6300E7844A00E7844A00D6734200CE6B39008C4A
      4A008C4A4A0000000000000000000000000000000000EFDED600ADADA5009494
      8C00ADADA500CECEBD00CEC6AD00B5AD94008C847300635A5A00847B6B003939
      31006B6B6B00B5B5B5008C8C8C00393939006B6B6B006B6B6B00737373009C9C
      9C00DECECE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B57B
      6B00FFD6BD00AD6B6300FFF7EF00FFF7EF00FFF7EF00FFEFE700FFEFD600FFE7
      CE00FFDEC600FFD6BD00FFCEB500FFCEAD00F7C6A500F7BD9C00F7B58C00F7B5
      8400F7AD7B00F7A57300F79C6B00EF9C6300EF945A00E7844A008C424200C65A
      3100944A4A00000000000000000000000000E7D6C600DECEBD00E7DED600EFEF
      EF00DEDEDE009C9C94006B635A009C9C9C007BCEDE00526BC60094847B006363
      5A0063636300B5B5B50063636300424242006B6B73006B6B6B006B6B6B006B6B
      6B007B7B7B00ADA5A500DED6CE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B584
      7300FFDEC600FFD6BD00AD6B6300FFF7EF00FFF7EF00FFF7EF00FFEFE700FFEF
      D600FFE7CE00FFDEC600FFD6BD00FFCEB500FFCEAD00F7C6A500F7BD9C00F7B5
      8C00F7B58400F7AD7B00F7A57300F79C6B00EF9C63008C4A4200E7844A00C663
      390094524A00000000000000000000000000BDB59C00A5A58C0094948C006B63
      6300424242004A4A420052525200BDBDBD00D6E7E7009C949C0094847B009484
      7B00292929005A5A5A0029292900212121006B6B6300736B6B006B6B6B006B6B
      6B006B6B6B006B6B6B0084848400B5B5B500E7D6D60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B584
      7300FFE7CE00FFDEC600FFD6BD00AD6B6300FFF7EF00FFF7EF00FFF7EF00FFEF
      E700FFEFD600FFE7CE00FFDEC600FFD6BD00FFCEB500FFCEAD00F7C6A500F7BD
      9C00F7B58C00F7B58400F7AD7B00F7A57300944A4A00F7945A00E7844A00D673
      4A009C5252000000000000000000000000007BADB5004A4A4A00313129004242
      4200524A4A00525252005A5A5A00BDB5AD00E7DED6009C949400847B6B00BDB5
      AD00635A5200101010001010100010080800736B52007B6B5200736B5A007373
      6B006B6B6B006B6B6B006B6B6B007373730084848400BDBDB500EFDED6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000BD84
      7B00FFEFDE00FFE7CE00FFDEC600FFD6BD00AD6B6300FFF7EF00FFF7EF00FFF7
      EF00FFEFE700FFEFD600FFE7CE00FFDEC600FFD6BD00FFCEB500FFCEAD00F7C6
      A500F7BD9C00F7B58C00F7B5840094524A00F7A57300F79C6300F7945A00DE84
      5A009C5A5200000000000000000000000000B5D6DE0063635A00423939004A4A
      4200525252005252520063636300BDB5AD00DEDED6009C9494007B736300ADA5
      9C00E7DEDE00ADA5A50039393900080808007B6B5200A59C84007B735A007363
      4A006B6B63006B6B6B00636363004A4A4A00525252004A4A4A006B6B6B00CEC6
      C600EFDED6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000BD8C
      7B00FFF7E700FFEFDE00FFE7CE00FFDEC600FFD6BD00AD6B6300FFF7EF00FFF7
      EF00FFF7EF00FFEFE700FFEFD600FFE7CE00FFDEC600FFD6BD00FFCEB500FFCE
      AD00F7C6A500F7BD9C009C525200FFC69400F7B58400F7A57300F79C6300E794
      6B00A55A5A00000000000000000000000000D6CEC6008C8484006B6363005252
      52005A5A5A005A5A5A006B6B6B00BDBDB500DED6D6009C9C940084736B00847B
      7300ADA59C00C6BDB50063635A000008080029292100736B5A00A59C8400948C
      73008C7B6B00948C84004A4A4200181818005252520094949400393939006363
      630084848400D6C6C60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000BD8C
      8400FFF7EF00FFF7E700FFEFDE00FFE7CE00FFDEC600FFD6BD00AD6B6300FFF7
      EF00FFF7EF00FFF7EF00FFEFE700FFEFD600FFE7CE00FFDEC600FFD6BD00FFCE
      B500FFCEAD009C5A5200FFC69400FFCEA500FFC69400F7B58400F7A57300EFA5
      7B00A5635A00000000000000000000000000D6CEC6008C848400847B7B008484
      8400848484007B7B84009C9C9C00CEC6C600DED6CE00A59C9400847B6B008C84
      7B008C7B730094847B00524A4A00000810000008000000080000292921006B63
      5A0094847300B5A59400A5948C0042423900636B6B00D6D6D6004A4A4A004242
      4200525252004A4A4A00ADA5A500000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000BD8C
      8400FFF7EF00FFF7EF00FFF7E700FFEFDE00FFE7CE00FFD6BD00AD736300AD6B
      6300FFF7EF00FFF7EF00FFF7EF00FFEFE700FFEFD600FFE7CE00FFDEC600FFD6
      BD009C5A5A00AD6B6300FFC69400FFD6AD00FFCEA500FFC69400F7B58400F7BD
      8C00AD6B6300000000000000000000000000CEC6BD0084847B007B7B7B00948C
      8C00A59C9C00C6BDBD00E7DEDE00D6D6CE00D6D6CE00A59C9400847B6B008C84
      7B008C847B009C8C840052524A00000810000008000000080000000800000008
      0000212921006B635A00A5948C00635A52004A4A4A00A5A5A500313131005A5A
      5A00BDBDBD0042424200B5ADAD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C694
      8400FFF7EF00FFF7EF00FFF7EF00FFF7E700FFD6BD00B57B6B00F7F7F700EFE7
      DE00AD6B6300FFEFD600FFF7EF00FFF7EF00FFEFE700FFEFD600FFDEC600A563
      5A00D6C6B500E7D6CE00AD6B6300FFC69400FFD6AD00FFCEA500FFC69400F7BD
      8C00AD6B6300000000000000000000000000D6CEC600CECEC600CEC6C600BDB5
      AD00B5ADA500C6BDB500CEC6BD00CECEC600DED6CE00AD9C9C00847B73009484
      7B0094847B009C8C84004A524A00000810000010000000100000000800000008
      0000000800000008000018292100292929001818180031292900212121006B6B
      6B00CECECE0042424200E7D6CE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C694
      8C00FFF7EF00FFF7EF00FFF7EF00FFD6BD00BD847B00FFFFF700FFF7F700F7F7
      F700EFE7DE00BD8C7B00BD8C7B00BD847B00B57B7300AD736B00AD6B6300D6C6
      B500E7DED600E7DED600E7D6CE00AD6B6300FFC69400FFD6AD00FFCEA500F7BD
      8C00AD6B6300000000000000000000000000D6D6CE00DED6D600D6CECE00D6CE
      C600DED6CE00DEDED600E7DEDE00EFE7E700E7DEDE00ADA59C00736B63009484
      7B00948C7B009C8C84004A524A00000810000010000000080000001010000010
      1000000800000010080000294200001810000010080010181800292929003129
      29005A5A5A004A424200EFDED600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C694
      8C00FFF7EF00FFF7EF00FFDEC600C6948400FFFFFF00FFFFFF00FFFFF700FFF7
      F700F7F7F700F7F7EF00F7EFEF00F7EFE700EFEFE700EFE7E700EFE7DE00EFE7
      DE00EFDEDE00E7DED600E7DED600E7D6CE00AD6B6300FFC69400FFD6AD00F7BD
      8C00AD6B6300000000000000000000000000DED6D600E7DEDE00EFEFE700F7EF
      EF00EFEFE700D6D6D600BDBDB50094948C0084847B00A59C9400736B63008C84
      7B009C948400A5948C0052524A00000810000010080000080000002129000863
      9400000800000010000000426B00002931000008000000080000001010000810
      10000810180010080800635A5A00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C694
      8C00FFF7EF00FFE7CE00C6948C00FFFFFF00FFFFFF00D6BDAD00D6BDAD00D6BD
      AD00D6BDAD00D6B5AD00D6B5AD00D6B5A500D6ADA500CEAD9C00CEA59C00CEA5
      9C00CEA59400CEA59400CE9C9400E7DED600E7D6CE00AD6B6300FFC69400FFD6
      AD00AD6B6300000000000000000000000000DEDED600D6D6D600B5ADAD007B7B
      7B005A5A5A004A424200524A4A006B635A00635A52009C949400A59C94007B73
      6B0052525200847B7B00525A520000081000001008000008000000212100089C
      FF00004A6B000018100008639C00086BB500085A9C0000314A00000800000010
      1000001021000010180029292900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C694
      8C00FFE7CE00C6948C0063D6FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFF700FFF7F700F7F7F700F7F7EF00F7EFEF00F7EFE700EFEFE700EFE7
      E700EFE7DE00EFE7DE00EFDEDE00E7DED600E7DED600086BAD00AD6B6300FFC6
      9400AD6B6300000000000000000000000000A59C9C0018181800080808000808
      080021181800313129004A423900635A52006B6B6300A59C9400C6BDB5007B73
      730031292900313131004A524A000008100000100800000800000018180008A5
      F7000894E700086BAD0008A5FF000894FF000894FF000894FF00084A8C000010
      1000001018000810210018212900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C694
      8C00C6948C009CE7FF0063D6FF00FFFFFF00FFFFFF00D6BDAD00D6BDAD00D6BD
      AD00FFFFFF00FFFFF700FFF7F700F7F7F700F7F7EF00F7EFEF00F7EFE700EFEF
      E700EFE7E700EFE7DE00EFE7DE00EFDEDE00E7DED600086BAD001084CE00AD6B
      6300AD6B6300000000000000000000000000A59C9C0031313100312929002929
      290031313100424242005A5A52007B7B7300847B7B00ADA59C00847B73006B63
      630039393900313131004A4A4A00000810000010080000100000000800000073
      A50008B5FF00088CDE0000527B00002939000021290000426B000884F7000029
      4A00001010000818180018212100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C694
      8C00CEF7FF00A5E7FF0063D6FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFF700FFF7F700F7F7F700F7F7EF00F7EFEF00F7EF
      E700EFEFE700EFE7E700EFE7DE00EFE7DE00EFDEDE00086BAD001084D6001084
      CE00AD6B6300000000000000000000000000ADADAD0031313100312931002929
      2900313131004A42420063636300736B6B008C8C8C00BDB5B500736B63004242
      4200424242005A525A004A525200000810000010080000100800000800000018
      1800089CDE000894DE00002129000000000000293900004A730000315A000831
      5200081010000818180018212100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C6948C00CEF7FF0063D6FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFF7F700F7F7F700F7F7EF00F7EF
      EF00F7EFE700EFEFE700EFE7E700EFE7DE00EFE7DE00086BAD00188CD6009C63
      630000000000000000000000000000000000ADADAD005A5A5A00636363008C8C
      84009C949400B5ADAD00C6BDBD00C6BDBD00CEC6C600CEC6BD00C6B5B500A59C
      9400736B63007B6B6B00525A5200000810000010080000100800001008000008
      000000394A0008ADFF00088CDE00086394000894F70008A5FF00004273000010
      1000081818000818180021292100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C6948C0063D6FF0029B5FF0029B5FF0029B5FF0029B5FF0029B5
      FF0029B5FF0029B5FF0021ADFF0021A5F70021A5EF00189CE7001894DE00188C
      D600188CCE001084CE00107BC600107BBD001073B5001073B5009C6B63000000
      000000000000000000000000000000000000DECEC600CEBDB500C6B5AD00BDAD
      A500B5AD9C00B5AD9C00B5ADA500BDB5AD00C6BDB500CEC6C600DED6CE00E7DE
      DE00D6CECE00B5A59C0039393100000810000010080000100800001008000010
      080000080000006B94000894E700088CDE0008ADFF000894EF0008395A000810
      1000081818000818100021292100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000C6948C00CEF7FF00A5E7FF009CE7FF0094E7FF0084E7
      FF007BDEFF0073DEFF006BDEFF0063D6FF005ACEFF0052C6F7004AC6F7004ABD
      EF0042B5EF0039ADEF0031ADE70031A5E700299CE700A56B6300000000000000
      0000000000000000000000000000000000000000000000000000DECEC600CEBD
      AD00BDADA500B5A59C00BDADA500BDB5AD00ADA59C009C9494007B848400525A
      5200393939001021180000100800001018000010080000100800001008000010
      080000100800001810000073A500088CD600086BA50000213100081010000818
      1800081818001018100021292100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C6948C00CEF7FF00A5E7FF009CE7FF0094E7
      FF0084E7FF007BDEFF0073DEFF006BDEFF0063D6FF005ACEFF0052C6F7004AC6
      F7004ABDEF0042B5EF0039ADEF0031ADE700A573630000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EFD6CE00CEBDB500292921001018080000100800000808000008
      0800000810000010180000102100001018000010080000100800001008000010
      0800001008000010100000314A00002139000008100008101800081821000818
      1800081810001018100021292100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6948C00CEF7FF00A5E7FF009CE7
      FF0094E7FF0084E7FF007BDEFF0073DEFF006BDEFF0063D6FF005ACEFF0052C6
      F7004AC6F7004ABDEF0042B5EF00AD7363000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D6C6C600081008000810100008181800081821000818
      2100101821001818210021182100291818002118180010181000081010000010
      1000001010000010180000425A00002131000810180008182100081818000818
      1800101810001018100029292100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6948C00CEF7FF00A5E7
      FF009CE7FF0094E7FF0084E7FF007BDEFF0073DEFF006BDEFF0063D6FF005ACE
      FF0052C6F7004AC6F700AD736300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EFD6CE00737373003131310021181800311818003918
      1800422118004221180042211800422118004221210042212100392118003118
      1800181818001010180000213100001829000010180008181800081810001018
      1000101810001818100029292100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C6948C00CEF7
      FF00A5E7FF009CE7FF0094E7FF0084E7FF007BDEFF0073DEFF006BDEFF0063D6
      FF005ACEFF00AD73630000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EFD6CE00CEBDBD008C737300634A
      4A00422121003918180039181000421810004221180042211800422118004221
      1800422118004221210039181800291818001818180010181800081810001018
      1000101810001818100029292100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C694
      8C00CEF7FF00CEF7FF00CEF7FF00C6EFFF00BDEFFF00B5EFFF00ADEFFF00A5E7
      FF00AD7363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000DEC6BD00BDADAD00949494006B636B003921210031181800311818003918
      1800392118003921180042211800422118004221180042211800392118003121
      1800211810001818100018181800000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C6948C00C6948C00C6948C00C68C8400BD8C7B00B5847300B57B6B00B57B
      6B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DEC6C600AD9CA500847B7B00524A
      4A00291821003118180039212100391818003918180042211800422118005231
      21006B524A0073635A008C7B7300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000EFD6
      CE00CEBDBD009C9494006B5A5A009C9CA500BDADAD00BDA59C00CEB5AD00DEC6
      BD00EFD6CE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFCFAFFEBF3EBFFF1F6F1FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000031CE0000319C0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000946B63009C5A4200A55A4200734A390000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFEFFF7FAF7FFE8F0
      E7FFD0E1CFFFB2CEB0FF90B98EFF70A46DFF549351FF77A974FFF3F8F3FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      00007B7BCE001010AD001010AD005A5AC6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009494DE009494D600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000009CFF00009CFF000031FF000031CE0000319C00003163000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000946B5A009C5A
      4A009C5A4A00B5735A00C6948400BD846B009C5A42005A210800000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFDFEFDFFF3F7F3FFE0EBDFFFC6DBC5FFA6C7A4FF84B182FF659E62FF4D8E
      49FF3B8338FF327D2EFF2F7B2BFF2F7B2BFF2E7B2AFF498C46FFE7EFE6FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000008484
      DE000010BD001042EF001039D6000821BD000000AD005A5ACE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008484DE000008AD000010AD001010A5008C8CD60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000009C
      FF00009CFF00009CFF000063FF000063FF000063FF000031FF000031CE000031
      9C00003163000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000946352009C5A4A00B5735A00CE9C
      8C00CE9C8C00EFDED600D6C6BD00B59C8C00DEA594009C5A42005A2108000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F1F6F1FFD8E6D7FFBCD4BAFF9BBF
      99FF7AAA77FF5C9859FF468A42FF388134FF307C2CFF2F7B2AFF2F7B2BFF307C
      2CFF317D2DFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D48FFE7EFE6FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000808
      B500184AFF00184AFF001842F7001042EF001039D6000818B5001818B5000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      D6000008B5000839F7000839E7000029C6000010AD000000A5004242B5000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000009CFF0031CEFF00009C
      FF000063FF000063FF000063FF000063FF000063FF000063FF000063FF000031
      FF000031CE0000319C0000316300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000946352009C5A4A00B5735A00CE9C
      8C00CE9C8C00EFDED600D6C6BD00B59C8C00DEA594009C5A42005A2108000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000639C60FF40863CFF347F30FF2F7B
      2BFF2E7B2AFF2F7B2BFF317C2DFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D48FFE5EDE4FFFFFE
      FEFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFD
      FCFFFDFDFCFFFDFDFCFFFDFDFDFFFEFEFEFF00000000000000009494DE000821
      CE001852FF00184AFF00184AFF00184AFF001842F7001042E7000829BD000000
      AD009494E70000000000000000000000000000000000000000007373D6000008
      B5000842F7000839F7000839EF000839EF000831E7000831D6000010A5004A4A
      B500000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000009CFF00CEFFFF0031CEFF000063FF000063
      FF000063FF000063FF000063FF000063FF000063FF000063FF000063FF000063
      FF000063FF000031FF000031CE0000319C000031630000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000945A4A0094524200B5735A00CE9C8C00EFD6CE00F7EF
      EF00F7EFEF00FFFFFF00DED6CE00BDA59C00F7E7DE00DEA59400A5634A005A21
      08005A2108000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000307C2CFF317C2DFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B46FFDCE3D8FFF4F2
      EFFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1
      EEFFF3F1EEFFF3F1EEFFF3F1EEFFF4F3F1FF00000000000000003939BD00214A
      F700295AFF002152FF00184AFF00184AFF00184AFF00184AF7001842EF001039
      CE000008AD006B6BD6000000000000000000000000007373D6000008B5001042
      F7001042F7000842F7000839F7000839F7000839EF000831EF000831D6000008
      A5007373CE000000000000000000000000000000000000000000000000000000
      000000000000009CFF00CEFFFF0031CEFF000063FF000063FF000063FF000063
      FF000063FF000063FF000063FF000063FF000063FF000063FF000063FF000063
      FF000063FF000063FF000063FF000031FF000031CE0000319C00003163000000
      0000000000000000000000000000000000000000000000000000000000009463
      520094635200944A3900B5735A00DEA58C00E7D6CE00FFF7F700FFF7F700FFF7
      EF00FFF7EF00E7C6BD00B5735A005A2108009C6B5A00EFD6D600DEA594009C5A
      42009C5A42005A21080000000000000000000000000000000000000000000000
      000000000000000000000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B46FFDBE1D6FFF2F0
      EDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EF
      ECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF00000000000000009494E7000808
      B5002142EF00295AFF002152FF002152FF001852FF001852FF00184AFF00184A
      F7001042D6000010AD005252C600000000006B6BD6000008BD001042FF001042
      F7001042F7001042F7000839F7000839F7000839F7000839EF000831EF000829
      CE0000009C000000000000000000000000000000000000000000000000000000
      0000009CFF00CEFFFF000063FF000063FF000063FF000063FF000063FF000063
      FF000063FF000031CE000031CE00003163000031630000003100000031000031
      CE000031CE000031FF000063FF000063FF000063FF000031FF000031CE000031
      63000000000000000000000000000000000000000000000000009C523900B573
      5A00B5735A00D69C8C00E7C6BD00FFEFE700FFEFEF00F7E7E700DEBDB500C68C
      7300C68C730073392100733921007B3918005A210800A56B5A00EFD6D600DEA5
      8C00DEA58C009C5A42005A210800000000000000000000000000000000000000
      000000000000000000000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B46FFDCE2D7FFF4F1
      EFFFF2F0EDFFF2EFEDFFF1EFECFFF1EFECFFF2EFEDFFF2F0EDFFF2F0EDFFF2EF
      EDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000009494
      DE001021CE002963FF00215AFF002152FF002152FF002152FF002152FF00184A
      FF00184AF7001042DE000810AD002121AD000010BD00184AFF001042FF001042
      FF001042FF001042F7001042F7000839F7000839F7000839F7000839EF000831
      E7000018B5008484CE0000000000000000000000000000000000000000000000
      0000000000000063FF000063FF000063FF000063FF000063FF000063FF000031
      CE000031CE000063FF000031FF000031CE000031CE000031CE0000319C000000
      3100000031000031CE000031CE000031CE000031FF000063FF000063FF000000
      000000000000000000000000000000000000000000009C523900CE8C7B00DEB5
      AD00DEB5AD00EFD6CE00F7DEDE00F7DED600DEB5AD00BD847300945239008C4A
      31008C4A31008C4A310084422900843921007B3918005A210800A56B5A00F7D6
      CE00F7D6CE00D6A58C00945242005A2108000000000000000000000000000000
      000000000000000000000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF317C2DFF478A43FFC8D7C3FFDDE4
      D8FFDCE3D7FFE7EAE2FFF1EFECFFF1EFECFFE7EAE2FFDCE3D7FFDCE3D7FFE7EA
      E2FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000006B6B
      D6001839E7002963FF00295AFF00295AFF00215AFF002152FF002152FF002152
      FF002152FF00184AF7001842E7000821CE00184AFF00184AFF00184AFF001042
      FF001042FF001042FF001042F7001042F7000839F7000839F7000839F7000839
      F7000018BD005A5AC60000000000000000000000000000000000000000000000
      00000000000000000000000000000063FF000063FF000063FF000031CE0031CE
      FF00009CFF000063FF000031FF000031CE000031CE000031CE0000319C000031
      630000003100000031000031CE000031CE000031CE0000000000000000000000
      000000000000000000000000000000000000000000009C5A4200DEA59C00EFC6
      C600EFC6C600F7CECE00E7B5A500AD7B6B00A5634A0094523900A55A42009C5A
      42009C5A4200945239008C4A31008C422900843921007B3918005A210800A573
      6300A5736300F7CECE00D6A58C00945239005A21080000000000000000000000
      000000000000000000000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF317D2DFF317D2DFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF317D2DFF317D2DFF327D2EFF327D2EFF327D2EFF368032FF4D9549FF5199
      4DFF4F984BFF77AE73FFE8EAE3FFE7EAE2FF77AE73FF4F984BFF4F984BFF77AE
      73FFE7E9E2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000000000004A4A
      D600315AF700396BFF003163FF00295AFF00295AFF00295AFF00295AFF00295A
      FF002152FF002152FF00184AF700184AF700184AFF00184AFF00184AFF00184A
      FF001042FF001042FF001042FF001042F7001042F7001042F7000839F7000008
      B5004A4AC6000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000063FF000031CE0031CE
      FF00009CFF000063FF000031FF000031CE000031CE000031CE000031CE000031
      9C0000316300000031000031CE00000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C5A4200E7AD9C00E7B5
      A500E7B5A500AD736300A55A4A00A5634A00B56B5200B5735A00AD6B5200A563
      4A00A5634A009C5A420094523900944A31008C422900844221007B3921005A21
      08005A2108009C6B6300EFCECE00D6A58C00945A42005A210800000000000000
      000000000000000000000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF3D8439FF3D8439FF317C2DFF327D2EFF327D2EFF327D2EFF317C
      2DFF3D8439FF3D8439FF327D2EFF327D2EFF327D2EFF368032FF4D9649FF5199
      4DFF4F984BFF77AE72FFE8EAE3FFE7EAE2FF77AE72FF4F984BFF4F984BFF77AE
      72FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000000000007373
      E7000810C6003963F7004273FF003163FF003163FF00295AFF00295AFF00295A
      FF00295AFF00215AFF002152FF002152FF001852FF00184AFF00184AFF00184A
      FF00184AFF001042FF001042FF001042F7001042FF000839EF000000AD008C8C
      DE00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000031CE0031CE
      FF00009CFF000063FF000031FF000031CE000031CE000031CE000031CE000031
      9C00003163000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C5A4200B5735A009452
      390094523900B5735A00C6846B00CE8C6B00C6846B00BD7B6300B5735A00AD6B
      5200AD6B5200A5634A009C5A420094523900944A31008C422900844221007B39
      21007B3921005A210800A5736B00F7D6CE00D69C8C00945A42005A2108000000
      000000000000000000000000000000000000327D2EFF327D2EFF327D2EFF317D
      2DFF3D8439FFB9D2B7FFBFD5BEFF478A43FF307C2CFF327D2EFF307C2CFF4B8D
      47FFC1D7BFFFB9D1B7FF3D8439FF317D2DFF317C2DFF478A43FFC9D8C4FFDEE5
      D9FFDDE4D8FFE7EAE2FFF1EFECFFF1EFECFFE8EAE3FFDDE4D8FFDDE4D8FFE7EA
      E2FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      0000000000001818BD002139DE00427BFF00396BFF003163FF003163FF00295A
      FF00295AFF00295AFF00295AFF002152FF002152FF001852FF00184AFF00184A
      FF00184AFF00184AFF00104AFF00104AFF000831E7001010AD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000031CE
      FF00009CFF000063FF000063FF000031CE000031CE000031CE000031CE000031
      9C0000319C000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C5A4200B5735A009452
      390094523900B5735A00C6846B00CE8C6B00C6846B00BD7B6300B5735A00AD6B
      5200AD6B5200A5634A009C5A420094523900944A31008C422900844221007B39
      21007B3921005A210800A5736B00F7D6CE00D69C8C00945A42005A2108000000
      000000000000000000000000000000000000327D2EFF327D2EFF327D2EFF317D
      2DFF3D8439FFC6DAC5FFFFFDFFFFACCAAAFF398135FF307C2CFF41863DFFBBD3
      B9FFFFFEFFFFC4D9C3FF3D8439FF317D2DFF317C2DFF478A43FFC9D8C5FFDFE5
      DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4D8FFDDE4D8FFE8EA
      E3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000006363D6000808BD00396BF7004273FF00396BFF003163
      FF002963FF00295AFF00295AFF00295AFF00215AFF002152FF002152FF00184A
      FF00184AFF00184AFF00184AFF000829D6002121B50000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000031CE
      FF00009CFF00009CFF000063FF000031CE000031CE000031CE000031CE000031
      9C0000319C000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CE846300EFC6
      B500EFC6B500EFC6B500DE9C8C00D6947B00CE8C7300C6846B00BD7B6300B573
      5A00B5735A00AD6B5200A5634A009C5A420094523900944A31008C4229008442
      2100844221007B3921005A210800AD736B00F7DED600D69C8400945242005A21
      08005A210800000000000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF307C2CFF5E995AFFE3ECE2FFF8F9F8FF8AB488FF3A8337FFA9C8A7FFFDFC
      FDFFD9E5D8FF569453FF307C2CFF327D2EFF327D2EFF368032FF4D9649FF5199
      4DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE73FF50984BFF4F984BFF77AE
      73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000000000000000
      0000000000000000000000000000000000001818BD002139DE004A7BFF00396B
      FF003163FF003163FF00295AFF00295AFF00295AFF002152FF002152FF001852
      FF00184AFF00184AFF000829D6002929B5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000031CE
      FF00009CFF00009CFF000063FF000031CE000031CE000031CE000031CE000031
      9C0000319C000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CE84
      6300CE846300EFC6B500F7DED600E7A59400D69C8400CE8C7300C6846B00BD7B
      6300BD7B6300B5735A00AD6B5200A5634A009C5A420094523900944A31008C42
      29008C422900844221007B3921005A210800AD7B6B00F7DED600D69C84009452
      3900945239005A2108000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF307C2CFF7BAB78FFF3F6F3FFE9F0E9FFBAD2B8FFF8F9F8FFE4ED
      E4FF649D61FF2F7B2BFF327D2EFF327D2EFF327D2EFF368032FF4D9649FF5199
      4DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE72FF4F984BFF4F984BFF77AE
      73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000000000000000000000000000005252CE001018C6004273
      FF00396BFF003163FF003163FF00295AFF00295AFF00295AFF00215AFF002152
      FF00184AFF001029D6002121B500000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000031CEFF00009CFF000063FF000031FF000031CE000031CE000031CE000031
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CE846300EFC6B500F7DED600E7AD9400D69C8400CE8C7300C684
      6B00C6846B00BD7B6300B5735A00AD6B5200A5634A009C5A420094523900944A
      3100944A31008C422900844221007B3921005A210800B57B7300E7CEC600B57B
      6300B57B6300733921000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF347F30FF9BBF99FFFAFAFAFFFDFCFDFFEBF1EBFF74A6
      71FF307C2CFF327D2EFF327D2EFF327D2EFF317C2DFF478A43FFC9D8C5FFDFE5
      DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4D8FFDDE4D8FFE8EA
      E3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      00000000000000000000000000000000000000000000000000000810BD004273
      FF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295AFF002152
      FF00184AF7001039D6000000AD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000031CEFF00009CFF000063FF000031FF000031CE000031CE000031CE000031
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000CE846300EFC6B500F7DED600E7AD9400D69C8400CE8C
      7300CE8C7300C6846B00BD7B6300B5735A00B56B5200A5634A00A55A42009452
      390094523900944A31008C422900844229007B3921005A210800B57B7300946B
      5A00946B5A00000000000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF2F7B2BFF7CAC79FFF5F7F5FFFDFCFEFFD0E0CFFF4187
      3EFF307C2CFF327D2EFF327D2EFF327D2EFF317C2DFF478A43FFC9D8C5FFDFE5
      DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4D8FFDDE4D8FFE8EA
      E3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000000000000000000000000000004242CE003152EF004273
      FF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295A
      FF002152FF00184AEF001029BD001818B5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009CFFFF00009CFF000063FF000063FF000031CE000031CE000031CE000031
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000CE846300EFC6B500F7DED600E7AD9400D694
      8400D6948400CE8C7300C6846B00BD7B6300B5735A00B56B5200A5634A009C5A
      42009C5A42009C523900944A31008C4A2900844229007B3921005A210800946B
      5A00946B5A00000000000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF2F7B2BFF649D61FFE4ECE3FFF8F9F8FFEEF3EEFFFAFAFAFF9CC0
      9AFF347F30FF327D2EFF327D2EFF327D2EFF327D2EFF368032FF4D9649FF5199
      4DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE73FF4F984BFF4F984BFF77AE
      73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000000000000000000000000000000808C6004A7BFF004273
      FF00396BFF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295A
      FF00215AFF001852FF00184AE7000818B5005252CE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009CFFFF00009CFF00009CFF000063FF000031CE000031CE000031CE000031
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CE846300EFC6B500F7DED600E7A5
      9400E7A59400D6947B00CE8C7300C6846B00BD7B6300B5735A00AD6B5200A563
      4A00A5634A009C5A42009C523900944A31008C4A2900844229007B3921005A29
      10005A291000000000000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF307C2CFF579453FFD9E5D8FFFDFCFDFFA8C7A6FF75A772FFECF1EBFFF3F6
      F3FF7BAB79FF307C2CFF327D2EFF327D2EFF327D2EFF368032FF4D9649FF5199
      4DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE73FF4F984BFF4F984BFF77AE
      73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000000000000000
      0000000000000000000000000000000000005A5ADE00314AE7004A7BFF004273
      FF004273FF003973FF00396BFF00396BFF00396BFF00396BFF003163FF00295A
      FF00295AFF002152FF00184AF7001842DE000008AD009C9CE700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009CFFFF00009CFF00009CFF000063FF000031FF000031CE000031CE000031
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CE846300EFC6B500F7DE
      D600F7DED600DEA58C00D6947B00CE8C7300C6846B00BD7B6300B5735A00AD6B
      5200AD6B5200A5634A009C5A42009C523900944A31008C422900844229008442
      310084423100000000000000000000000000327D2EFF327D2EFF327D2EFF317D
      2DFF3D8439FFC4D9C3FFFFFEFFFFBBD3BAFF41863DFF307C2CFF8CB589FFF9F9
      F9FFE3ECE3FF5E995BFF307C2CFF327D2EFF317C2DFF478A43FFC9D8C5FFDFE5
      DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4D8FFDDE4D8FFE8EA
      E3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      0000000000000000000000000000000000000808BD005284FF004A7BFF004273
      FF004273FF004273FF00396BFF00396BFF00294AEF004273FF00396BFF003163
      FF00295AFF00295AFF002152FF00184AF7001031CE000808B500000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000031CEFF00009CFF000063FF000031FF000031CE000031CE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CE846300EFC6B500F7DE
      D600F7DED600DEA58C00D6947B00CE8C7300C6846B00BD7B6300B5735A00AD6B
      5200AD6B5200A5634A009C5A42009C523900944A31008C422900844229008442
      310084423100000000000000000000000000327D2EFF327D2EFF327D2EFF317D
      2DFF3D8439FFB9D1B7FFC1D6C0FF4B8D47FF307C2CFF317D2DFF398135FFADCA
      ABFFFFFDFFFFC7DAC6FF3D8439FF317D2DFF317C2DFF478A43FFC9D8C4FFDEE5
      D9FFDDE4D8FFE7EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4D8FFDDE4D8FFE8EA
      E3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      00000000000000000000000000008C8CE7002139DE005284FF004A7BFF004A7B
      FF004273FF004273FF00396BFF002952F7000808B5000810C6004273FF00396B
      FF00295AFF00295AFF002152FF00184AFF00184AEF000821B5003939C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000031CEFF00009CFF000063FF000031FF000031CE000031CE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CE846300EFC6
      B500EFC6B500F7DED600E7A59400DE9C8400D6947B00C6846B00BD7B6300B573
      5A00B5735A00B56B5200A5634A009C5A420094523900844231009C5A42000000
      000000000000000000000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF3D8439FF3D8439FF317C2DFF327D2EFF327D2EFF307C2CFF478A
      43FFBFD5BEFFB9D2B8FF3D8439FF317D2DFF327D2EFF368032FF4D9649FF5199
      4DFF4F984BFF77AE73FFE8EAE3FFE7EAE2FF77AE72FF4F984BFF4F984BFF77AE
      72FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000000000000000
      00000000000000000000000000002929CE00527BF7005284FF004A7BFF004A7B
      FF004A7BFF004273FF00396BFF000008BD00000000008484E7000810C6004273
      FF003163FF00295AFF002152FF002152FF00184AF7001842DE000008AD008C8C
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009CFFFF00009CFF000063FF000031FF000031CE000031CE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CE84
      6300CE846300EFC6B500F7DED600E7A59400DE9C8400D6947B00CE8C7300C684
      6300C6846300B56B52009C5A4200844231009C5A420000000000000000000000
      000000000000000000000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF317D2DFF317D2DFF327D2EFF327D2EFF327D2EFF327D2EFF317C
      2DFF3D8439FF3D8439FF327D2EFF327D2EFF327D2EFF368032FF4D9549FF5199
      4DFF4F984BFF77AE73FFE8EAE3FFE7EAE2FF77AE73FF4F984BFF4F984BFF77AD
      73FFE7E9E2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000000000000000
      00000000000000000000000000000810CE006394FF005284FF00527BFF004A7B
      FF004A7BFF004273FF001029D6007B7BDE0000000000000000008484E7000818
      C6004273FF003163FF00295AFF002152FF00184AFF00184AF7001039CE000808
      B500000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009CFFFF00009CFF000063FF000031FF000031CE000031CE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CE846300EFC6B500EFC6B500DE9C8C00DE9C8400C6846B00B56B
      5200B56B5200844231009C5A4200000084000000000000000000000000000000
      000000000000000000000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF317D2DFF317D2DFF327D2EFF327D2EFF317C2DFF478A43FFC8D7C3FFDDE4
      D8FFDCE3D7FFE7EAE2FFF1EFECFFF1EFECFFE7EAE2FFDCE3D7FFDCE3D7FFE7E9
      E2FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000007B7BE700314AE7006394FF005284FF005284FF00527B
      FF004A7BFF00315AF7002929C600000000000000000000000000000000007373
      DE001021CE003973FF002963FF002152FF002152FF00184AFF001842EF000821
      BD003939C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009CFFFF00009CFF00009CFF000031FF000031CE000031CE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000CE846300EFC6B500EFC6B500C68C7300844231009C5A
      42009C5A4200738CFF004263FF001839FF000000840000000000000000000000
      000000000000000000000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B46FFDCE2D7FFF4F1
      EFFFF2F0EDFFF2EFEDFFF1EFECFFF1EFECFFF2EFEDFFF2F0EDFFF2F0EDFFF2EF
      EDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000002929D6006B94FF006394FF005A8CFF005284FF00527B
      FF004A7BFF000008C60000000000000000000000000000000000000000000000
      00005A5AD6001829D600396BFF00295AFF002152FF00184AFF00184AF7001042
      DE000008B5008C8CDE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000009CFFFF00009CFF000031FF000031CE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000CE846300844231009C5A42000018F700ADBD
      FF00ADBDFF00ADBDFF00738CFF004263FF001839FF0000008400000000000000
      000000000000000000000000000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B46FFDBE1D6FFF2F0
      EDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EF
      ECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000005252DE003952E7007BADFF006394FF005A8CFF005284
      FF002142E7005252DE0000000000000000000000000000000000000000000000
      0000000000003939CE001839DE00316BFF002152FF001852FF00184AFF00184A
      FF001039E7001010B50000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000009CFFFF00009CFF000031FF000031CE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000018
      F7000018F700ADBDFF00ADBDFF00738CFF004263FF000018F700000000000000
      000000000000000000000000000000000000307C2CFF317C2DFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B46FFDCE3D8FFF4F2
      EFFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1
      EEFFF3F1EEFFF3F1EEFFF3F1EEFFF4F3F1FF0000000000000000000000000000
      00000000000000000000000000004242D6002129D6005A7BF700739CFF005284
      FF000808C6000000000000000000000000000000000000000000000000000000
      000000000000000000002929C6002142EF002963FF002152FF00184AFF000821
      DE000808BD006B6BDE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000009CFFFF0000319C0000319C000031CE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000018F700ADBDFF000018F7000018F70000000000000000000000
      000000000000000000000000000000000000639C60FF40863CFF347F30FF2F7B
      2BFF2E7B2AFF2F7B2BFF317C2DFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D48FFE5EDE4FFFFFE
      FEFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFD
      FCFFFDFDFCFFFDFDFCFFFDFDFDFFFEFEFEFF0000000000000000000000000000
      000000000000000000000000000000000000A5A5EF004A4ADE000810CE001821
      D6008484E7000000000000000000000000000000000000000000000000000000
      00000000000000000000000000001818C6001839E7000810CE002121BD008484
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000003163000031630000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000018F700ADBDFF000018F7000018F70000000000000000000000
      000000000000000000000000000000000000F1F6F1FFD8E6D7FFBCD4BAFF9BBF
      99FF7AAA77FF5C9859FF468A42FF388134FF307C2CFF2F7B2AFF2F7B2BFF307C
      2CFF317D2DFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D48FFE7EFE6FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003131C600ADADE700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000319C000031CE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000018F700000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFDFEFDFFF3F7F3FFE0EBDFFFC6DBC5FFA6C7A4FF84B182FF659E62FF4D8E
      49FF3B8338FF327D2EFF2F7B2BFF2F7B2BFF2E7B2AFF498C46FFE7EFE6FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFEFFF7FAF7FFE8F0
      E7FFD0E1CFFFB2CEB0FF90B98EFF70A46DFF549351FF77A975FFF3F8F3FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFCFAFFEBF3EBFFF1F6F1FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008C8C
      8C008C8C8C008C8C8C008C8C8C008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF0000008C8C8C008C8C8C008C8C8C008C8C8C008C8C8C000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFE7
      AD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      00007373730073737300FF000000FF000000FF0000008C8C8C008C8C8C008C8C
      8C008C8C8C000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      0000007B00000073000000730000007300000073000000730000007300000073
      0000007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF9C0000FF9C
      0000FFE7AD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000007373
      73008C8C8C008C8C8C00737373007373730073737300FF000000FF0000008C8C
      8C008C8C8C008C8C8C008C8C8C008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00004AD67B0031C65A0031C65A0031C65A0031C65A0031BD5A0031BD5A0029B5
      5200007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9C0800FFCE8C00F7BD
      8C00FF9C0000FFE7AD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000007373
      73009C9C9C009C9C9C008C8C8C008C8C8C008C8C8C007373730073737300FF00
      0000FF000000FF0000008C8C8C008C8C8C008C8C8C008C8C8C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BE78C0039D66B0039CE6B0039CE6B0039CE630039CE630031CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF9C0800FFC68400FFCE9C00FFCE
      9C00E7AD7300FF9C080000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000737373008C8C
      8C00ADADAD00ADADAD009C9C9C009C9C9C009C9C9C008C8C8C008C8C8C007373
      73007373730073737300FF000000FF0000008C8C8C008C8C8C008C8C8C000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940042D6730039D66B0039D66B0039D66B0039D66B0039CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF9C0800FFC67B00FFCE9C00FFC68C00FFC6
      8C00FFC68C00D69C6300FF9C0800000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000737373009C9C
      9C00BDBDBD00BDBDBD00ADADAD00ADADAD00ADADAD009C9C9C009C9C9C008C8C
      8C008C8C8C008C8C8C007373730073737300FF000000FF0000008C8C8C008C8C
      8C008C8C8C008C8C8C0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF940042DE730039D66B0039D66B0039D66B0039D66B0039CE6B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF9C0800FFBD7B00FFCE9C00FFC68C00FFBD8400F7BD
      8400FFBD8400F7BD8400CE945200FF9408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF000000737373008C8C8C00ADAD
      AD00CECECE00737373007373730073737300BDBDBD00BDBDBD00ADADAD009C9C
      9C009C9C9C009C9C9C008C8C8C008C8C8C007373730073737300FF000000FF00
      0000FF0000008C8C8C008C8C8C00FFFFFF000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF9C004ADE730039D66B0039D66B0039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF9C0800FFBD7300FFC69400FFC68C00F7BD8400F7BD8400F7BD
      7B00F7B57B00F7B57B00E7AD7300C68C4A00F78C080000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000212121006363
      6300636363006363630063636300636363006363630063636300636363006363
      6300313131000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF000000737373009C9C9C00BDBD
      BD00DEDEDE0073737300FFFFFF00FFFFFF007373730073737300BDBDBD00ADAD
      AD00ADADAD00ADADAD009C9C9C009C9C9C008C8C8C008C8C8C00737373007373
      730073737300FF0000008C8C8C008C8C8C000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00007BEF9C004ADE7B0042D6730042D6730039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF941000FFBD6B00FFC68C00F7BD8400F7BD8400F7BD7B00F7B57B00F7B5
      7300F7B57300F7B57300F7B57300D69C6300CE8C4200F78C0800000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000737373008C8C8C00ADADAD00CECE
      CE0073737300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00737373007373
      730073737300BDBDBD00ADADAD00ADADAD009C9C9C009C9C9C008C8C8C008C8C
      8C008C8C8C0073737300737373008C8C8C000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000084F7A50052E77B0042DE730042DE730042D6730042D6730039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF9C
      1000FFBD7B00FFD6B500FFD6B500FFDEBD00FFCEA500F7B57300F7B57300F7B5
      7300F7AD6B00EFAD6B00CE945A00CE945A00BD845A00C68C4200EF8408000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B00FF7B7B00FF7B7B00BDBDBD0000000000000000000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000737373009C9C9C00BDBDBD007373
      7300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF007373730073737300BDBDBD00ADADAD00ADADAD009C9C9C009C9C
      9C009C9C9C008C8C8C008C8C8C008C8C8C000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940052E7840042DE730042DE730042DE730042D6730039D66B0039CE
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF9C1000F78C
      0800F7941800F7941000EF8C0000F7BD8400F7CE9C00F7B56B00F7AD6B00EFAD
      6B00EFAD6B00EFAD6300BD844A00E7840000DE7B0800DE7B1000DE7B0000E784
      0800000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B00FF7B7B00BD7B7B0039393900FF7B7B00FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF000000737373008C8C8C00ADADAD0073737300FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      FF000000FF00FFFFFF00FFFFFF007373730073737300BDBDBD00ADADAD00ADAD
      AD00ADADAD009C9C9C009C9C9C008C8C8C000000000000000000008C00000084
      000000840000008400000084000000840000008400000084000000840000007B
      00004AE77B004ADE7B0042DE730042DE730042DE730042DE730039D66B0039CE
      6300007300000073000000730000007300000073000000730000007300000073
      0000006B0000006B000000000000000000000000000000000000000000000000
      00000000000000000000F78C1800F7BD8400F7C69C00EFAD6B00EFAD6B00EFAD
      6300EFA56300EFA56300BD844A00EF8410000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B00FF7B7B00BDBDBD00C6C6C6007B393900FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF000000737373009C9C9C0073737300EFEFEF00EFEF
      EF00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000FF00FFFFFF00FFFFFF00FFFFFF0073737300737373007373
      7300BDBDBD00ADADAD00ADADAD008C8C8C000000000000000000008C000094FF
      B5005AE7840042DE73004ADE730042DE730042DE730042DE730042DE730042DE
      730042DE7B0042DE7B0042DE730042DE730042DE730042DE730042D6730039D6
      6B0039CE6B0039CE630039CE630039CE630039CE630031C6630031C6630031C6
      630029B55200006B000000000000000000000000000000000000000000000000
      00000000000000000000FF942100F7BD8400F7C69400EFAD6300EFAD6300EFA5
      5A00EFA55A00EFA55A00B57B4200FF8C10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B006BEFEF0063BDBD0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF000000737373008C8C8C0073737300CECECE00CECECE00DEDE
      DE00DEDEDE00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000FF000000FF000000FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF007373730073737300BDBDBD008C8C8C000000000000000000008C000094FF
      B5007BEF9C005AE7840052E7840052E7840052E7840052E7840052E77B004AE7
      7B0052E77B004AE77B004ADE7B0042DE730042DE730042DE730042DE730042DE
      730042D66B0039D66B0039D66B0039D66B0039D66B0039D66B0039CE6B0031CE
      630029BD5200006B000000000000000000000000000000000000000000000000
      00000000000000000000FF9C2100F7BD7B00F7C69400EFA55A00EFA55A00EFA5
      5A00EF9C5200E79C5200B57B3900FF8C18000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B007BFFFF0063DEDE0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF000000737373008C8C8C0073737300BDBDBD00BDBDBD00BDBDBD00CECE
      CE00CECECE00DEDEDE00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00737373008C8C8C000000000000000000008C000094FF
      B5007BF79C0063EF8C005AEF8C005AEF8C005AEF840052E7840052E7840052E7
      840052E7840052E77B004AE77B004ADE7B0042DE7B0042DE730042DE730042DE
      730042DE730042D6730042D6730042D6730039D66B0039D66B0039D66B0031CE
      630029BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000FF942100EFB57B00F7BD8C00EFA55200EFA55200E79C
      5200E79C5200E79C4A00B57B3900F78C18000000000000000000000000000000
      0000000000000000000000940000009400000094000000940000009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B007BFFFF0063DEDE0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF0000008C8C8C0073737300DEDEDE00CECECE00CECECE00CECECE00BDBD
      BD00BDBDBD00CECECE00DEDEDE00EFEFEF00EFEFEF00EFEFEF000000FF000000
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00737373008C8C8C000000000000000000008C00009CFF
      B50084F7A50063EF8C0063EF8C0063EF8C005AEF8C005AEF8C005AEF840052E7
      840052E7840052E7840052E77B0052E77B004ADE7B0042DE7B0042DE730042DE
      730042DE730042DE730042D6730039D66B0039D66B0039D66B0039D66B0039CE
      630031BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000FF8C2100EFB57300EFBD8400E79C4A00E79C5200E79C
      4A00E7944A00E7944A00B5733100F78C18000000000000000000000000000000
      000000000000000000000094000031CE5A0031CE5A0018B53100009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B007BFFFF0063DEDE0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      00007373730073737300EFEFEF00EFEFEF00DEDEDE00DEDEDE00DEDEDE00CECE
      CE00CECECE00BDBDBD00CECECE00DEDEDE00DEDEDE000000FF000000FF00EFEF
      EF00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00737373008C8C8C00000000000000000000000000008C00009CFF
      B50084F7A5006BEF940063EF8C0063EF8C0063EF8C0063EF8C005AEF8C005AEF
      8C0052E7840052E7840052E7840052E77B0052E77B004ADE7B0042DE730042DE
      730042DE730042DE730042DE730042D6730039D66B0039D66B0039D66B0039CE
      6B0031BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000F78C2100EFAD7300EFBD8400E7944A00E79C4A00E794
      4A00E7944200E7944200B5733100EF8418000000000000000000000000000000
      000000000000000000000094000052EF94004AEF8C0029C65200009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B007BFFFF0063DEDE0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      000073737300FFFFFF00FFFFFF00FFFFFF00EFEFEF00EFEFEF00EFEFEF00DEDE
      DE00DEDEDE00CECECE000000FF00BDBDBD000000FF000000FF00CECECE00DEDE
      DE00DEDEDE00EFEFEF00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00737373008C8C8C0000000000000000000000000000000000008C00009CFF
      B5008CF7A50073F794006BF794006BEF94006BEF940063EF940063EF8C0063EF
      8C005AEF8C005AEF840052E7840052E7840052E77B004AE77B004ADE7B0042DE
      730042DE730042DE730042DE730042D6730042D6730039D66B0039D66B0039CE
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      00000000000000000000F7841800EFAD6B00EFB57B00E7944200E7944200E794
      4200E7943900DE8C3900B5732900EF7B18000000000000000000000000000000
      000000000000000000000094000052EF8C004AE7840029C64A00009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      000000000000000000007BBDBD007BFFFF0063DEDE0000424200000000000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000000000
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEF
      EF00EFEFEF00DEDEDE000000FF000000FF000000FF00BDBDBD00BDBDBD00CECE
      CE00CECECE00DEDEDE00DEDEDE00EFEFEF00EFEFEF00EFEFEF00EFEFEF007373
      73008C8C8C000000000000000000000000000000000000000000008C00009CFF
      B5008CF7AD008CF7A5008CF7A50084F7A50084F7A50084F7A50084F7A50084F7
      A5007BF79C0063EF8C005AEF840052E7840052E7840052E77B004AE77B004ADE
      7B0052E77B005AE784005AE7840052DE7B004ADE7B004ADE7B0042DE730039D6
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      00000000000000000000EF841800EFAD6B00EFB57300E7943900E7943900DE8C
      3900DE8C3900DE8C3100B56B2100E77B18000000000000000000009400000094
      000000940000009400000094000052EF8C004AE7840029C64200009400000094
      0000009400000094000000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      000000000000000000007BBDBD007BFFFF0063DEDE0000424200000000000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF000000FFFF
      0000FFFF0000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00EFEFEF000000FF000000FF00DEDEDE00CECECE00CECECE00BDBD
      BD00BDBDBD00CECECE00CECECE00DEDEDE00DEDEDE00DEDEDE00737373008C8C
      8C00000000000000000000000000000000000000000000000000008C0000ADFF
      C6009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFF
      B50094F7AD007BF79C005AEF8C0052E7840052E7840052E784004AE77B0042DE
      7B004AE784007BF79C0084F7A50084EFA5007BEF9C0073EF9C0073EF94006BEF
      94004ADE7B000073000000000000000000000000000000000000000000000000
      00000000000000000000EF7B1800E7A56300EFAD7300DE8C3900DE8C3900DE8C
      3100DE8C3100DE843100B56B2100E77B210000000000000000000094000042DE
      6B0039D65A0031D65A0039D6630052EF84004AE7840039DE6B0021C6420029C6
      4A0029C64A0018B5310000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000212121004242
      42004242420042424200426363009CDEDE0084BDBD0021424200424242004242
      4200424242000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000FFFF0000FFFF
      0000FF000000FF000000FF000000FF0000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000FF00EFEFEF00EFEFEF00DEDEDE00DEDEDE00CECE
      CE00CECECE00BDBDBD00BDBDBD00CECECE00CECECE00737373008C8C8C000000
      0000000000000000000000000000000000000000000000000000008C0000008C
      0000008C0000008C0000008C0000008C0000008C0000008C0000008400000084
      00009CFFB5007BF79C0063EF8C005AEF8C0052E7840052E784004ADE7B0042DE
      7300007B0000007B0000007B0000007B0000007B0000007B0000007300000073
      0000007300000073000000000000000000000000000000000000000000000000
      00000000000000000000E7731000E7A56300E7AD6B00DE8C3100DE8C3100DE84
      3100DE842900DE842900AD631800DE73210000000000000000000094000063FF
      A5005AF7940052EF8C0052EF8C004AEF84004AE784004AE784004AE784004AE7
      84004AE78C0031CE5A0000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000042424200CECECE00A5A5A50042424200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000FFFF0000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00EFEFEF00DEDE
      DE00DEDEDE00CECECE00CECECE00BDBDBD00737373008C8C8C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C005AEF8C005AEF840052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DE731000E7A55A00E7A56B00DE842900DE842900DE84
      2900DE842100DE7B2100AD631800DE7321000000000000000000009400006BFF
      AD0063FF9C005AF79C0052F78C0052EF84004AEF840052EF840052EF8C0052EF
      8C0052EF940031CE5A0000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000042007B00DE0000009C0000004200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000FFFF0000FF00
      0000FF000000FF000000009C9C0000636300FF000000FF000000FF000000FF00
      0000FF0000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEF
      EF00EFEFEF00DEDEDE00DEDEDE00737373008C8C8C0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C0063EF8C005AEF8C0052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DE6B1000E79C5200E7A56300DE842100DE842900D67B
      2100D67B2100D67B2100AD631000DE7321000000000000000000009400000094
      00000094000000940000009400005AF7940052EF8C0039D65A00009400000094
      0000009400000094000000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000021003900BD0000009C0000002100000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000FFFF0000FF00
      0000FF000000FF00000000FFFF00009C9C00FF000000FF000000FF000000FF00
      0000FF000000FF000000FF0000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00EFEFEF00737373008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A50063EF940063EF8C005AEF8C005AEF840052E77B0042D6
      7300007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D6631000E79C5200E79C5A00DE7B2100D67B2100D67B
      1800D67B1800D6731800AD5A1000D66B21000000000000000000000000000000
      000000000000000000000094000063FF9C005AF78C0029CE4A00009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000FF000000FFFF
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF00000000000000000000000000
      0000FFFFFF00737373008C8C8C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BEF940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000CE5A0800DE944A00E79C5200D67B1800D67B1800D673
      1800D6731000D6731000AD5A0800CE6B21000000000000000000000000000000
      000000000000000000000094000063FF9C005AF7940031CE5200009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF0000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000737373000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BF7940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD5A0800DE944200DE944A00D6731000D6731000D673
      1000D6731000D6730800AD5A0000CE6321000000000000000000000000000000
      00000000000000000000009400006BFFAD0063FFA50039D65A00009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFF0000FFFF0000FFFF0000FF000000FF000000FF00
      0000FF000000FF000000FF000000009C9C0000636300FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7A50073F794006BEF940063EF940063EF8C0052E7840042D6
      7300008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD520800DE944200E7A56300DE843100D67B2100D66B
      0800CE6B0000CE6B0000AD520000C65A21000000000000000000000000000000
      0000000000000000000000940000009400000094000000940000009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000FFFF0000FFFF
      0000FF000000FF000000FF00000000FFFF00009C9C00FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7AD008CF7A5008CF7A50084F7A50084F7A5007BEF9C0052DE
      7B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5520800D67B2100DE8C3900DE8C3900DE8C3900DE8C
      3100D67B2100D6731000B55A0000C65A18000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF0000FF000000FF000000FF000000FF000000FF0000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000ADFFC6009CFFB5009CFFB5009CFFB5009CFFB50094FFB50094FFB50094FF
      AD00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B56B2900B5521800AD4A1000AD4A1000AD4A1000A54A
      1000AD4A1800AD4A1800AD4A1800C66B31000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFF0000FFFF0000FFFF0000FF000000FF0000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000008C0000008C0000008C0000008C0000008C000000840000008400000084
      0000008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000846352008463520084634A0084634A0084634A0084634A0084634A008463
      4A0084634A0084634A00845A4A00845A4A00845A4A00845A4A00845A4A00845A
      4A00845A4A007B5A4A007B5A4A007B5A4A00AD948C00BDADA5008C8C84008C84
      7B00C6C6C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200A5847B008C8484006363630063636300636363006363
      63006363630063636300636363006363630063636300636363008C848400A58C
      84007B5A4A007B5A4A007B5A4A00000000000000000000000000000000000000
      0000846352008463520084634A0084634A0084634A0084634A0084634A008463
      4A0084634A0084634A00845A4A00845A4A00845A4A00845A4A00845A4A00845A
      4A00845A4A007B5A4A007B5A4A007B5A4A007B5A4A007B5A4A007B5A4A007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      C600F7DEC600F7DEC600F7DEC600F7DEC600F7E7D6005A7BEF008C94A500CEC6
      C6008C8C8400BDBDBD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFF7EF005A5A5A00DEDEDE00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00D6D6DE00F7FFFF00FFFFFF00FFFFFF00FFFFFF0073737300F7EF
      DE00F7D6BD00F7DEBD007B5A4A00000000000000000000000000000000000000
      000084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      C600F7DEC600F7DEC600F7DEC600F7DEC600F7D6BD00F7D6BD00F7DEBD007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5521000AD4A0800A5420800A5420800A5420800A542
      0800A5420800A5421000A5421000BD5218000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700FFF7E700FFF7E700F7EFDE005A84F7002973FF004AADFF00E7E7
      E700CECEC600B5B5B50000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFFFFF005A5A5A00E7E7E700FFFFFF00FFFFFF00FFFF
      FF00B55A2100AD948400C6C6CE00FFFFFF00FFFFFF00FFFFFF0073737300FFF7
      EF00FFEFDE00F7DEC6007B5A4A00000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700FFF7E700FFF7E700FFEFDE00FFEFDE00FFEFDE00F7DEC6007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AD420000DE8C2900D67B1800D6730800CE6B0800CE6B
      0000C6630000BD630000AD520000BD4A10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      E700FFF7E700FFF7E700F7EFE7005A84F700297BFF0052B5FF006BD6FF005ABD
      FF00ADADAD009C9C9C0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFFFFF005A5A5A00E7E7E700FFFFFF00FFFFFF00E7CE
      BD0094210000A5390000ADB5BD00E7E7E700FFFFFF00FFFFFF0073737300FFFF
      F700FFF7E700F7DECE007B5A4A00000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00AD84840094635A00B58C8C00FFF7EF00FFF7EF00FFF7
      E700FFF7E700FFF7E700FFF7E700FFF7E700FFEFE700FFF7DE00F7DEC6007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AD4A0000DE8C3900DE9C5200D6731000D6731000D673
      0800D66B0800D66B0000AD520000C65210000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00F7EFE700527BF700297BFF005AB5FF006BD6FF005AC6FF00398C
      FF004273FF00D6D6CE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEDEDE00FFFFFF00FFFFFF00A539
      0000A5390000A5310000AD6B4A00ADB5BD00FFFFFF00FFFFFF0073737300FFFF
      F700FFF7E700F7E7CE007B5A4A00000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00F7EFE700A56B6B00AD7B7B00844A4A00EFDED600FFF7EF00EFDE
      CE009C736B00DEC6BD00FFF7E700FFF7E700FFF7E700FFF7E700F7DECE007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B54A0000DE944200E79C5200D6731000D6731000D673
      1000D6731000D6730800AD5A0000CE5A10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00EFE7DE004A6BEF00317BFF005ABDFF006BD6FF005ABDFF00398CFF00295A
      EF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEDEDE00FFFFFF00BD734A00A531
      0000A5390000A5390000AD310000A59C9400B5BDBD00FFFFFF0073737300FFFF
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFF700FFF7EF00FFF7EF00FFF7EF00EFE7DE0094636300A573
      7300E7CEC600CEB5AD00B5848400F7D6D600A5737300946B6B00BD9C9C009463
      6300E7ADAD007B4A4A00E7D6CE00FFF7E700FFF7E700FFF7E700F7E7CE007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD5A0000E7944200E79C5A00D67B1800D67B1800D673
      1800D6731000D6731000AD5A0800CE6310000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700F7F7
      EF0094948C005A7394004AADF7006BDEFF005ABDFF00398CFF00396BF700BDB5
      BD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEE7E700DEBDA5009C290000A531
      0000AD735200AD390000AD390000AD4A0000A5ADB500D6D6D6007B7B7B00FFFF
      F700FFF7EF00F7E7D6007B5A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFF7EF00FFF7EF00FFF7EF00AD7B7B00E7C6C6009C63
      63008C5A5A00B57B7B00EFBDBD00E7C6C600CEA5A500A56B6B00B5848400FFCE
      CE00E7BDBD009C737300DECEBD00FFF7E700FFF7E700FFF7E700F7E7CE007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5630000E7944A00E7A55A00DE7B2100D67B2100D67B
      1800D67B1800D67B1800AD5A1000D66310000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFFF
      F700F7F7EF00B5B5B5008C8C8C0084848C0084848C0084848400ADADAD00E7E7
      DE008C8C8C00E7DED6007BA5B5004AB5FF00398CFF004273FF00EFE7E700AD94
      8C00000000000000000000000000000000000000000084635200846352008463
      4A0084634A0084634A0084634A0084634A00845A4A00845A4A00845A4A00845A
      4A007B5A4A008C635200FFFFFF0063636300CEC6C600A5310000AD390000A542
      0800DEEFFF00D6A58400AD390000AD420000AD6B3900A5ADB50073737300FFFF
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700F7EFE700B58C8C00F7DEDE00E7CE
      CE00CE9C9C00EFC6C600E7C6C600DEBDBD00E7C6C600CEA5A500D6ADAD00DEB5
      B500E7C6C6008C5A5A00F7EFE700FFF7EF00FFF7E700FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD630000E79C5200E7A56300DE842100DE842900DE7B
      2100D67B2100D67B1800AD631000D66B100000000000000000000021E7000021
      E7000021DE000018D6000018D6000018CE000010C6000010BD000010BD000008
      B5000008AD000000A5000000A500000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700DED6
      D6007B7B8400B5AD9400EFCE9C00F7CE8C00F7CE8C00F7D6A500C6B5A5004A52
      5A0094949400EFEFEF00EFE7DE004A73AD003963EF00EFEFEF00FFEFE7007B5A
      4A00000000000000000000000000000000000000000084635200FFE7D600F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DEC600F7DE
      C600F7DEC600946B5200FFFFFF0063636300AD420000AD390000AD390000BDBD
      B500F7F7FF00F7FFFF00BD632100AD420000B5420000A58C7B005A5A5A00FFF7
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700B58C8C00E7CECE00E7CE
      CE00E7CECE00E7CECE00E7CECE00E7CECE00E7CECE00E7CECE00E7C6C600DEBD
      BD00DEBDBD007B4A4A00CEB5AD00D6C6BD00F7E7DE00FFF7EF00F7E7D6007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DE6B0800E79C5A00E7AD6B00DE842900DE842900DE84
      2900DE842900DE842100AD631800DE6B100000000000000000000029EF00186B
      F700185AF700185AF7001052F700104AF7000842F7000842F7000039F7000031
      F7000029F7000029F7000000A500000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700DEDEDE008484
      8400E7C69400FFCE8C00F7CE9400EFCE9400F7CE9C00F7D6A500F7CE8C00F7D6
      9C0063636B009C9C9C00949494009C9C8C00EFE7E700FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000084635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700946B5200FFFFFF0094421000AD420000B542000094735A00C6CE
      CE00BDBDBD00BDC6C600BDBDBD00B5420000B54A0000BD4A000052525200CEC6
      C600FFFFF700F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700F7EFEF00DEC6C600BD949400A57B7B00EFDE
      DE00E7C6C600E7CECE00E7CECE00E7CECE00E7C6C600DEC6C600E7C6C600E7CE
      CE00DEB5B5009C636300C68C8C00CE949400AD8C8400FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E76B0800E7A55A00EFAD7300DE8C3100DE8C3100DE84
      3100DE842900DE842900AD632100DE73100000000000000000000029EF00298C
      FF00217BFF00186BFF00186BFF001063FF00105AFF000852FF00084AFF000039
      FF000031FF000029F7000008AD00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700F7F7F700848C8C00E7CE
      9C00F7D69400EFCE9C00EFCE9400EFCE9400EFCE8C00EFC68C00F7D6A500F7D6
      9C00F7CE9C004A525A00DEDED600E7E7D600FFF7EF00FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000084635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7E700946B5A00FFFFFF00CE845200B54A00008C4A18005A5A63005A5A
      5A005A5A5A005A5A5A005A6363008C634200BD4A0000BD520000C6631800ADAD
      A500D6D6CE00F7EFDE0084634A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700C69C9C00CE949400AD737300D6B5B500E7CE
      CE00E7D6D600E7D6D600E7D6D600D6ADAD00DEB5B500E7C6C600DEC6C600E7C6
      C600E7C6C600D6ADAD00E7BDBD00DEADAD009C636300FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E7730800E7A56300EFB57B00E78C3900DE8C3900DE8C
      3100DE8C3100DE843100AD6B2100E773100000000000000000000029F700298C
      FF00298CFF002184FF00217BFF00217BFF002173FF00186BFF00186BFF001863
      FF00105AFF000839F7000008AD00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700CEC6C600B5A58C00FFDE
      A500F7D6A500F7DEA500F7D6A500F7D6A500EFD69C00EFCE9400EFCE8C00F7D6
      A500F7CE9400B5AD9C00C6BDBD00FFFFF700FFF7EF00FFF7EF00F7E7D600845A
      4A0000000000000000000000000000000000000000008C635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00946B5A00FFFFFF00DEAD8C00CE7B4200F7F7F700FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DE945A00BD520000C6520000CE7B
      3100B5ADAD00DED6C60094736300000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700BD8C8C00FFEFEF00EFE7E700EFE7E700E7C6
      C600EFDEDE00EFDEDE00B5848400F7E7E700FFEFEF00EFC6C600E7C6C600DEC6
      C600E7C6C600DEBDBD00E7C6C600EFC6C600A5737300FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EF7B1000EFAD6300EFB57B00E7943900E7944200DE8C
      3900DE8C3900E78C3100B56B2900E773100000000000000000000031FF000029
      F7000029EF000021EF000021E7000021DE000018D6000018D6000018CE000010
      C6000010C6000010BD000008B500000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5AD00DECE9C00F7DE
      AD00F7DEAD00F7DEAD00F7DEAD00F7DEAD00F7DEAD00EFD69C00EFCE9C00EFCE
      8C00F7DEB500EFD6A5008C8C9400FFFFF700FFF7EF00FFF7EF00F7E7D600845A
      4A0000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF009C6B5A00FFFFFF00FFEFDE00FFFFF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFF7EF00CE732900BD520000C65A
      0000CE844200B5ADA50094736B00000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00BD949400FFFFFF00F7E7E700EFDEDE00E7C6
      C600F7E7E700C6ADAD00DEC6C600FFFFF700FFFFF700FFF7F700D6ADAD00E7C6
      C600E7C6C600E7C6C600AD8484009C736B00E7D6CE00FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F77B1000EFAD6B00EFBD8400E7944200E7944200E794
      4200E7943900E78C3900B5732900EF7B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF0094949400F7DEAD00F7E7
      BD00F7E7BD00F7EFC600F7E7BD00F7E7B500F7DEAD00F7DEAD00EFD69C00EFCE
      9400F7D6A500F7D69C008C8C9400FFFFF700FFF7EF00FFF7EF00F7E7D6008463
      4A0000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00FFF7
      EF00FFF7EF009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFE7D600C6631000C65A
      0000CE630000CE844A008C7B7300000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00E7C6C600CE949400CEA5A500FFEFEF00E7C6
      C600F7E7E700CEADAD00946B6B00F7EFEF00FFF7F700D6B5B500D6B5B500E7CE
      CE00E7C6C600EFCECE00844A4A00CEADAD00FFF7EF00FFF7EF00F7E7D6008463
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F7841000EFAD7300EFBD8C00E7944A00E79C4A00E794
      4A00E7944200E7944200B5733100EF7B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF0094949C00FFE7B500FFEF
      CE00FFF7D600FFEFCE00FFEFCE00F7EFC600F7E7BD00F7DEAD00F7DEA500EFD6
      9C00F7D6A500F7D69C008C949400FFFFF700FFF7EF00FFF7EF00F7E7D600845A
      4A0000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFF7F700FFF7
      EF00FFF7EF009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00E7DED600DECEC600E7D6CE00E7D6D600EFC69C00C663
      0000C65A0000CE6B18009C948C00000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00CE9C9C00E7D6D600E7C6
      C600F7E7E700F7EFEF00AD7B7B00945A5A00AD7B7B00DEBDBD00EFD6D600E7CE
      CE00E7C6C600E7CECE00B58C8C00945A5A00EFDED600FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF8C1000EFB57300EFC68C00E79C4A00E79C5200E79C
      4A00E79C4A00E79C4A00AD733100F77B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00B5B5B500DECEAD00FFF7
      DE00FFF7DE00FFFFEF00FFF7E700FFEFCE00F7EFC600F7E7B500F7DEAD00EFD6
      9C00F7D6A500E7CE9C0094949C00FFF7EF00FFF7EF00FFFFEF00F7E7D600845A
      4A000000000000000000000000000000000000000000946B5200FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700FFFF
      F700FFF7F7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00BDA59400A5847300A58C7B00A5846B00BDA59400E7A5
      6300CE630000D6731000BDBDBD00000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00F7DEDE00CEA5A500FFEFEF00EFE7
      E700E7C6C600F7EFEF00FFEFEF00F7E7E700F7E7E700EFDEDE00E7D6D600E7C6
      C600E7CECE00E7CECE00F7D6D600B5848400EFD6CE00FFFFEF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF8C1000EFB57B00F7C69400EF9C5200EFA55200E79C
      5200E79C5200E79C4A00B5733900F78410000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEDE00B5AD9C00FFFF
      E700FFFFF700FFFFFF00FFFFF700FFF7D600FFEFCE00F7E7BD00F7DEAD00F7D6
      A500FFDEA500ADA59400C6C6C600FFF7F700FFF7EF00FFF7EF00F7E7DE008463
      4A000000000000000000000000000000000000000000946B5200FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEB5AD00C6AD9C00FFF7E700FFE7BD00FFD69C00DEC6
      A500E79C5A00EF84210000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00DEB5B500FFFFFF00FFF7F700FFFF
      FF00F7E7E700DEBDBD00EFDEDE00EFE7E700EFDEDE00EFD6D600E7C6C600EFCE
      CE00CEADAD00BD9C9C00D6B5B500B5848400FFF7EF00FFF7EF00F7E7DE008463
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF941000F7BD7B00F7C69C00EFA55A00EFA55A00EFA5
      5A00EF9C5200EF9C5200B57B4200FF8C10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5AD00E7E7
      C600FFFFEF00FFFFF700FFFFEF00FFF7DE00FFEFCE00F7E7BD00F7DEAD00F7DE
      A500E7CE9C007B848C00FFF7EF00FFFFF700FFF7EF00FFF7F700F7E7DE008463
      52000000000000000000000000000000000000000000946B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEBDB500BDA58C00F7DEBD00F7CE9400C69C6B009C84
      7300FFFFF700FFC6940000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFEFEF00D6ADAD00DEC6C600CE9C
      9C00D6BDBD00F7F7F700E7CECE00E7C6C600E7CECE00E7C6C600EFD6D600D6B5
      B500BD9C9C00E7D6CE00D6B5B500F7E7DE00FFF7EF00FFF7F700F7E7DE008463
      5200000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF941000F7BD8400F7CEA500EFA56300EFAD6300EFA5
      5A00EFA55A00EFA55A00B57B4200FF8408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F7009C9C
      9C00EFE7CE00FFFFEF00FFFFEF00FFF7DE00FFEFCE00FFE7BD00FFE7AD00E7CE
      A50084848400E7DEDE00FFFFF700FFFFF700FFF7EF00FFF7F700F7E7D6008463
      4A000000000000000000000000000000000000000000946B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00D6CEC600B58C7300F7D69C00CE9C6B00A58473000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFEFEF00FFEFEF00FFFF
      FF00DEBDBD00E7CECE00FFF7F700E7CECE00CEADAD00DEC6C600F7E7E700DEC6
      C600D6B5B500FFFFF700FFFFF700FFFFF700FFF7EF00FFF7F700F7E7D6008463
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F78C1000F7BD8C00F7CEAD00EFAD6B00EFAD6B00EFAD
      6300EFA56300EFA56300B5844A00EF8408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7
      F700A5A5A500B5AD9C00E7DEBD00FFF7C600FFEFBD00E7D6AD00B5A59400848C
      8C00DEDEDE00FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700F7E7DE008463
      520000000000000000000000000000000000000000009C6B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00D6C6BD00B5946B00CEA56B00A5847300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00F7DEDE00EFDEDE00FFF7F700C69C9C00F7E7E700C69C9C00E7CECE00C69C
      9C00E7C6C600FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700F7E7DE008463
      5200000000000000000000000000000000000000000000000000FF940800F78C
      0800F7940800F78C0000EF840000F7BD7B00F7BD8400F7B57300F7AD6B00EFAD
      6B00EFAD6B00EFAD6300B57B4A00E77B0000DE7B0000DE7B0800DE7B0000E77B
      0000FFD6AD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00D6D6D600A5A5AD008C8C9400848C8C009C9CA500BDBDBD00F7F7
      F700FFFFFF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7EF00EFD6CE008C63
      520000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEBDB500A57B5A00A584730000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFEFEF00DEB5B500D6A5A500FFF7F700FFFFFF00FFFFF700CEADAD00F7DE
      DE00FFFFFF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7EF00EFD6CE008C63
      520000000000000000000000000000000000000000000000000000000000FF94
      0000FFC68C00FFD6BD00FFCEA500F7BD7B00F7BD7B00F7B57B00F7B57300F7B5
      7300F7AD6B00EFAD6B00CE945A00D69C6300E7A56B00EFA55A00EF840000FFDE
      AD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DE
      D600DECEC600E7D6CE00DECEC600D6C6BD00CEB5AD00BDA59C0094736300AD8C
      840000000000000000000000000000000000000000009C6B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DED600DECE
      C600E7D6CE009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00B5948C00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DE
      D600DECEC600E7D6CE00DECEC600D6C6BD00CEB5AD00BDA59C0094736300AD8C
      8400000000000000000000000000000000000000000000000000000000000000
      0000FF940000FFCE9C00FFDEC600FFBD8400F7BD8400F7BD7B00F7B57B00F7B5
      7300F7B57300F7B57300F7B57300F7B57300EFAD6300EF840000FFDEA5000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA5
      9400A5847300A58C7B00A5846B00A57B6300B58C6300946B5200A5847B000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA59400A584
      7300A58C7B009C735A009C735A009C735A009C735A009C735A009C6B5A00946B
      5A00946B5A00946B5A00AD948400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA5
      9400A5847300A58C7B00A5846B00A57B6300B58C6300946B5200A5847B000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFE7AD00FF940000FFCE9C00FFDEC600FFC68C00F7BD8400F7BD8400F7BD
      7B00F7B57B00F7B57300F7B57B00F7B56B00F78C0000FFDE9C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5
      AD00C6AD9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B00000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5AD00C6AD
      9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5
      AD00C6AD9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFE7AD00FF9C0000FFCE9C00FFDEC600FFC68C00FFBD8400F7BD
      8400F7BD7B00F7BD8400F7B57300FF940000FFDE9C0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBD
      B500BDA58C00F7DEBD00F7CE9400C69C6B009C7B730000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBDB500BDA5
      8C00F7DEBD00F7CE9400C69C6B009C7B73000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBD
      B500BDA58C00F7DEBD00F7CE9400C69C6B009C7B730000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFE7A500FF9C0000FFD6A500FFDEC600FFC68C00FFC6
      8400FFC68C00F7BD8400FF940000FFDE9C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CE
      C600B58C7300F7D69C00CE9C6B00A58473000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CEC600B58C
      7300F7D69C00CE9C6B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CE
      C600B58C7300F7D69C00CE9C6B00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFE7A500FF9C0000FFD6AD00FFDEC600FFCE
      A500FFC68C00FF9C0000FFDE9C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6
      BD00B5946B00CEA56B00A5847300000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6BD00B594
      6B00CEA56B00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6
      BD00B5946B00CEA56B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFE79C00FF9C0000FFD6B500FFD6
      AD00FF9C0000FFDE940000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFFF00CEBD
      B500A57B5A00A584730000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBDB500A57B
      5A00A58473000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFFF00CEBD
      B500A57B5A00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFE79C00FF9C0800FFA5
      0800FFDE8C000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B594
      8C00A58473000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B5948C00A584
      7300000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B594
      8C00A58473000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFDE9400FFDE
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A009C735A009C735A009C735A009C735A009C735A009C735A009C73
      5A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B5A00946B5A00AD94
      8400000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A009C735A009C73
      5A009C735A009C735A009C6B5A00946B5A00946B5A00946B5A00AD9484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A009C735A009C735A009C735A009C735A009C735A009C735A009C73
      5A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B5A00946B5A00AD94
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003139CE004A4A
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B5B5B5007B7B7B0063636300636363000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E7BD
      9400CE8C4A00BD632100B5521800AD522100BD6B4A00D6AD9C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000003942CE001029D600184A
      FF000000A5008C8CD6000000000000000000000000000008B5000008AD000000
      9C00A5ADEF00EFEFEF007B7B7B009C9C9C00ADADAD009C9C9C006B6B6B009494
      9400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000EFDEDE00DEBD
      BD00CEADAD00E7D6D600EF8C1000EFB57B00DEC6C600DEA56B00CE6B0800CE63
      0000CE731800D67B2900D67B2900CE732100BD5210009C390000AD5A31000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000808A5002152F7002163
      FF00215AFF000818BD004242AD00000000000000AD001042EF00104AFF00084A
      FF000000A500BDBDBD00E7E7E700DEDEDE00B5B5B500949494006B6B6B008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFEFEF00EFBDBD00D6A5A500DEADAD00DEAD
      AD00DEA5A500EFDEDE00F7941000EF840000E78C2100DE730000E7943900EFAD
      6300EFA56300EFA55A00DE8C3900C6631000AD4A0000AD420000BD633100D6A5
      8C000000000000000000000000000000000000000000FFD68C00FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FFD68C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000D6D6D600949494009494940094949400CECECE0094949400949494007B7B
      7B009C9C9C00D6D6D60000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000008484D6000821CE002963
      FF00215AFF00215AFF000821C60000009C001042EF00104AFF00104AFF001042
      EF000010B500DEDEDE00FFFFFF00CECECE00B5B5B50094949400636363008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E7CECE00E7BDBD00F7CECE00F7CECE00EFBDBD00E7B5
      B500DEADAD00EFDEDE00FF9C1000F79C2900EF840000F7B56B00F7B57B00F7B5
      7300EFAD6B00D67B1800C65A0000CE7B3100CE947B00CEB5AD00EFEFEF000000
      00000000000000000000000000000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009C9C
      9C00A5A5A500E7E7E700CECECE00ADADAD0094949400D6D6D600D6D6D600A5A5
      A50094949400848484008C8C8C00CECECE000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000808B500184A
      EF002963FF00215AFF00215AFF001842EF001852FF00184AFF001042EF000018
      C6005252AD00EFEFEF00FFFFFF00CECECE00B5B5B500949494006B6B6B008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EFBDBD00F7CECE00FFDEDE00F7CECE00F7C6C600EFBDBD00E7B5
      B500DEADAD00EFDEDE00FF9C1000FFBD6300FFCE9400FFC68C00F7BD8400F7B5
      7300DE7B0800D6731000DEB59400CEB5B500A57B7B00845252006B3939000000
      00000000000000000000000000000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C0000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000ADADAD00A5A5A500DEDE
      DE00F7F7F700F7F7F700C6C6C600A5A5A500ADADAD00EFEFEF00D6D6D6009C9C
      9C00A5A5A500ADADAD009C9C9C008484840084848400C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000808
      9C001839DE002963FF002152FF002152FF001852FF001852FF000008AD005A5A
      BD00C6C6C600EFEFEF00FFFFFF00CECECE00B5B5B500949494006B6B6B008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7DEDE00F7C6C600FFE7E700FFD6D600F7CECE00EFC6C600EFBDBD00E7AD
      AD00DEA5A500EFD6D600FF9C1000FFBD5A00FFCE9C00FFCE9400FFC68C00EF8C
      0800E78C2100E7C6B500BD949400A57B7B00A57373009C7373009C7B7B00B59C
      9C000000000000000000000000000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C0000000000000000000000000000000000000000
      0000000000000000000000000000B5B5B5009C9C9C00DEDEDE00F7F7F700F7F7
      F700F7F7F700F7F7F700ADADAD009C9C9C009C9C9C00EFEFEF00B5B5B5008C8C
      8C00A5A5A500A5A5A500A5A5A500ADADAD00A5A5A500848484007B7B7B00BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      0000212194001842E700295AFF002152FF00215AFF001031DE0029299C000000
      000094949400F7F7F700F7F7F700CECECE00B5B5B500949494006B6B6B007B7B
      7B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFE7E700FFD6D600F7D6D600FFDEDE00FFE7E700FFDE
      DE00FFD6D600F7DEDE00FF9C1000FFBD5A00FFD6A500FFCEA500FFC68C00F78C
      0000EF9C3900E7CECE00C6948C00D6AD8C00DEB58400E7AD6B00E7A55A00EFA5
      4A00FFB54A00FFAD3100FFAD31000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C0000000000000000000000000000000000000000
      000000000000BDBDBD009C9C9C00D6D6D600F7F7F700F7F7F700F7F7F700F7F7
      F700D6D6D600DEDEDE00BDBDBD009C9C9C0094949400D6D6D600E7E7E7009494
      94008C8C8C008C8C8C009C9C9C00A5A5A500ADADAD00ADADAD00A5A5A5008C8C
      8C0073737300ADADAD0000000000000000000000000000000000000000000000
      000008089400316BFF002963FF002963FF00215AFF00215AFF000000A500A5A5
      DE008C8C8C00FFFFFF00FFFFFF00D6D6D600B5B5B50094949400636363007B7B
      7B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFE7E700FFF7F700EFD6D600D6ADAD00CE9C9C00BD8C
      8C00BD848400E7CECE00FF9C1000FFA52900FFAD3900FFA52100FFA51800FF94
      0000F78C0000E7943900D6BDB500E7943900F78C0000FF940000FFA51800FFA5
      2100FFAD3900FFA52900FFA518000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C000000000000000000000000000000000000C6C6
      C600A5A5A500D6D6D600F7F7F700F7F7F700F7F7F700F7F7F700DEDEDE00DEDE
      DE00F7F7F700FFFFFF00BDBDBD00A5A5A5009C9C9C00F7F7F700E7E7E7009494
      94009C9C9C009C9C9C008C8C8C008C8C8C009C9C9C00A5A5A500ADADAD00ADAD
      AD00ADADAD008C8C8C007B7B7B00000000000000000000000000000000000000
      00000818AD003973FF00316BFF001029CE002152FF002963FF002152FF000808
      9C00A5A5BD00FFFFFF00E7E7E700BDBDBD009494940073737300636363006B6B
      6B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFE7E700F7EFEF00E7BDBD00EFC6C600F7C6C600EFC6C600E7B5
      B500DEADAD00EFD6D600FFA52900FFA52900FFAD4200F7B55200F7B56B00F7BD
      7B00EFBD9400DEB59400BD8C8400D6BDBD00E7943100F78C0000FFC68C00FFCE
      A500FFD6A500FFBD5A00FFA518000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C00000000000000000000D6D6D600A5A5A500CECE
      CE00F7F7F700F7F7F700F7F7F700F7F7F700DEDEDE00DEDEDE00F7F7F700F7F7
      F700F7F7F700FFFFFF00BDBDBD009C9C9C0094949400FFFFFF00E7E7E7009494
      94009C9C9C009C9C9C009C9C9C00A5A5A500949494008C8C8C0094949400ADAD
      AD00ADADAD00B5B5B50073737300000000000000000000000000000000002121
      AD00294AEF003973FF001831D60029299C00000094001842EF002963FF001031
      DE004242A500EFEFEF00D6D6D600CECECE00B5B5B50094949400737373006363
      6300000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFDEDE00F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500EFD6D600EFD6D600E7C6C600DEBDBD00D6B5B500CEA5
      A500C69C9C00BD8C8C00BD949400D6BDAD00DE841800EF8C0800FFC68C00FFCE
      9400FFCE9C00FFBD5A00FFA518000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C000000000000000000009C9C9C00F7F7F700F7F7
      F700F7F7F700F7F7F700DEDEDE00DEDEDE00F7F7F700F7F7F700F7F7F700F7F7
      F700F7F7F700FFFFFF00BDBDBD009C9C9C0094949400FFFFFF00E7E7E7009494
      9400949494009C9C9C009C9C9C009C9C9C00A5A5A500A5A5A5009C9C9C008C8C
      8C008C8C8C00A5A5A50073737300000000000000000000000000000000000008
      A5003163EF002952EF0010109C00000000000000000000009C00184AEF00216B
      FF000008A500F7F7F700D6D6D600CECECE00B5B5B5009C9C9C00848484006B6B
      6B006B6B6B000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFD6D600FFE7E700FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEA5A500DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00C69C9C00D6BDBD00DEAD9400D6731000DE7B0800F7B57300F7BD8400FFC6
      8C00FFCE9400FFBD6300FF9C10000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C000000000000000000009C9C9C00F7F7F700F7F7
      F700DEDEDE00DEDEDE00EFEFEF00F7F7F700F7F7F700F7F7F700F7F7F700F7F7
      F700F7F7F700FFFFFF00B5B5B5009494940094949400FFFFFF00E7E7E7008C8C
      8C0094949400949494009C9C9C009C9C9C009C9C9C009C9C9C00A5A5A500A5A5
      A500A5A5A5009494940073737300000000000000000000000000000000005A5A
      BD001831D6001018BD009494DE000000000000000000FFFFFF000008B500184A
      FF000010BD00EFEFEF00CECECE00CECECE00B5B5B500A5A5A5008C8C8C007373
      7300636363007B7B7B0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFDEDE00FFD6D600F7CECE00F7C6C600F7C6C600F7CE
      CE00EFCECE00EFC6C600EFBDBD00E7B5B500DEADAD00E7BDBD00EFCECE00E7CE
      CE00DEAD8C00D67B3900C65A0000D67B1800EFAD6B00F7B57300F7B57B00F7B5
      6B00EF840000F79C2900FF9C10000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C000000000000000000009C9C9C00DEDEDE00DEDE
      DE00EFEFEF00F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700FFFF
      FF00FFFFFF00FFFFFF00B5B5B5008C8C8C0094949400FFFFFF00EFEFEF008C8C
      8C009494940094949400949494009C9C9C009C9C9C009C9C9C009C9C9C00A5A5
      A500A5A5A500A5A5A50073737300000000000000000000000000000000000000
      00008C8CDE003131BD00000000000000000000000000ADADAD00DEDEDE004242
      C6007B7BC600DEDEDE00CECECE00CECECE00BDBDBD00A5A5A500949494007B7B
      7B0073737300636363009C9C9C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFDEDE00FFDEDE00FFEFEF00FFF7F700E7CECE00DEB5B500CE9C
      9C00C68C8C00BD8C8C00BD848400B5848400C6A5A500C6846B00B5522100AD42
      0000AD4A0000C6631000DE8C3900EFA55A00EFA56300EFAD6300E7943900DE73
      0000EF942900EF840000F79410000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C000000000000000000009C9C9C00F7F7F700F7F7
      F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00B5B5B5008C8C8C0094949400FFFFFF00EFEFEF008C8C
      8C00949494009494940094949400949494009C9C9C009C9C9C009C9C9C009C9C
      9C00A5A5A500A5A5A50073737300000000000000000000000000000000000000
      000000000000000000000000000000000000D6D6D600ADADAD00F7F7F700EFEF
      EF00E7E7E700D6D6D600CECECE00CECECE00BDBDBD00ADADAD00949494008484
      84007B7B7B006B6B6B005A5A5A00BDBDBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFE7E700F7F7F700E7CECE00DEADAD00EFBDBD00EFBDBD00E7B5
      B500DEADAD00DEADAD00DEADAD00DEA5A500D6A5A500DEBDBD00A55229009C39
      0000BD521000CE732100D67B2900D67B2900CE731800CE630000CE6B0800D694
      5A0000000000FFCE9400EF8C10000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C00000000000000000000A5A5A500F7F7F700F7F7
      F700F7F7F700F7F7F700F7F7F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00B5B5B5008C8C8C008C8C8C00FFFFFF00E7E7E7007B7B
      7B008C8C8C00949494009494940094949400949494009C9C9C009C9C9C009C9C
      9C009C9C9C00A5A5A5007B7B7B00000000000000000000000000000000000000
      0000000000000000000000000000E7E7E7009C9C9C00F7F7F700EFEFEF00E7E7
      E700DEDEDE00D6D6D600CECECE00CECECE00BDBDBD00ADADAD009C9C9C008C8C
      8C007B7B7B0073737300636363005A5A5A000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFEFEF00FFDEDE00FFDEDE00F7D6D600F7C6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE9C9C00E7C6C600C694
      7B00B5633900AD4A1800AD4A1000B55A1800C6733900CE946B00CEB5AD009C7B
      7B000000000000000000000000000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C00000000000000000000A5A5A500FFFFFF00F7F7
      F700F7F7F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00F7F7F700EFEFEF009C9C9C007373730084848400EFEFEF00E7E7E7007B7B
      7B007B7B7B007B7B7B008C8C8C00949494009494940094949400949494009C9C
      9C009C9C9C009C9C9C0073737300000000000000000000000000000000000000
      0000000000000000000000000000A5A5A500EFEFEF00EFEFEF00E7E7E700DEDE
      DE00D6D6D600D6D6D600CECECE00CECECE00BDBDBD00ADADAD00A5A5A5009494
      9400848484007B7B7B006B6B6B00636363006B6B6B0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7D6D600FFD6D600FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C6949400CEA5
      A500D6BDBD00DEC6C600D6C6C600CEB5B500BD9C9C009C7B7B007B4242007B4A
      4A000000000000000000000000000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C00000000000000000000A5A5A500FFFFFF00F7F7
      F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7
      F700EFEFEF00FFFFFF00ADADAD00848484008C8C8C00FFFFFF00EFEFEF007B7B
      7B008C8C8C008C8C8C00848484007B7B7B008484840094949400949494009C9C
      9C009C9C9C009C9C9C007B7B7B00000000000000000000000000000000000000
      00000000000000000000B5B5B500DEDEDE00F7F7F700E7E7E700E7E7E700DEDE
      DE00D6D6D600CECECE00CECECE00CECECE00C6C6C600B5B5B500A5A5A5009494
      94008C8C8C007B7B7B00737373006B6B6B00636363007B7B7B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7AD
      AD00DEA5A500D6A5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A00733939007342
      42000000000000000000000000000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C00000000000000000000A5A5A500FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7
      E700FFFFFF00FFFFFF00B5B5B500848484008C8C8C00FFFFFF00F7F7F700CECE
      CE00ADADAD00848484008C8C8C008C8C8C008C8C8C0084848400848484008C8C
      8C009C9C9C009C9C9C007B7B7B00000000000000000000000000000000000000
      000000000000C6C6C600CECECE00FFFFFF00EFEFEF00E7E7E700E7E7E700DEDE
      DE00D6D6D600CECECE00CECECE00CECECE00BDBDBD00ADADAD00A5A5A5009494
      94008C8C8C008484840073737300737373006B6B6B005A5A5A009C9C9C000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFDEDE00FFDEDE00FFD6D600F7CECE00F7D6D600F7D6D600F7D6
      D600F7CECE00F7C6C600EFBDBD00E7B5B500E7ADAD00DEA5A500D69C9C00CE9C
      9C00C68C8C00B5848400AD7373009C6363008C5A5A007B4A4A00733939007342
      42000000000000000000000000000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00FFFF
      FF00FFFFFF00FFFFFF00ADADAD00A5A5A500A5A5A500EFEFEF00ADADAD009494
      9400B5B5B500D6D6D600C6C6C600A5A5A5008C8C8C008C8C8C00949494009494
      940084848400848484007B7B7B00000000000000000000000000000000000000
      0000E7E7E700BDBDBD00FFFFFF00F7F7F700E7E7E700DEDEDE00CECECE00C6C6
      C600BDBDBD00BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600C6C6C600BDBD
      BD00B5B5B5009C9C9C007B7B7B006B6B6B0063636300636363005A5A5A00BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFDEDE00FFEFEF00FFFFFF00EFDEDE00DEBDBD00D6ADAD00CE9C
      9C00C68C8C00BD8C8C00BD8C8C00BD848400B57B7B00AD7B7B00AD737300A573
      7300A5737300A56B6B00A56B6B009C6B6B00A56B6B0084525200733939006B39
      39000000000000000000000000000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00FFFF
      FF00FFFFFF00F7F7F700ADADAD00ADADAD00BDBDBD009C9C9C00BDBDBD00FFFF
      FF00D6D6D600A5A5A5009C9C9C00BDBDBD00CECECE00B5B5B5009C9C9C008C8C
      8C0094949400949494007B7B7B00000000000000000000000000000000000000
      0000BDBDBD00DEDEDE00BDBDBD00ADADAD009C9C9C0094949400949494009C9C
      9C00ADADAD00B5B5B500BDBDBD00CECECE00D6D6D600DEDEDE00EFEFEF00F7F7
      F700F7F7F700FFFFFF00F7F7F700DEDEDE00B5B5B500848484005A5A5A005252
      5200000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFFFFF00F7DEDE00E7BDBD00EFC6C600F7C6C600EFBDBD00E7B5
      B500DEADAD00DEADAD00DEADAD00DEA5A500D69C9C00CE9C9C00C6949400BD8C
      8C00B5848400B57B7B00A573730094636300844A4A0084525200946363006B39
      39000000000000000000000000000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E700FFFFFF00FFFF
      FF00FFFFFF00C6CEC6008CF79C00ADD6B5009C9CA500EFEFEF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7F7F700C6C6C600A5A5A500ADADAD00C6C6C600C6C6
      C600B5B5B5009C9C9C007B7B7B0000000000000000000000000000000000C6C6
      C600B5B5B5009C9C9C00848484007B7B7B008C8C8C00949494009C9C9C00A5A5
      A500ADADAD00B5B5B500C6C6C600CECECE00D6D6D600DEDEDE00E7E7E700EFEF
      EF00F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F700D6D6D6008C8C
      8C00636363000000000000000000000000000000000000000000000000000000
      0000F7D6D600FFD6D600FFDEDE00FFDEDE00F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A00734242007B52
      52000000000000000000000000000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0084AD8C0073DE9400ADB5AD00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00BDBDBD00A5A5
      A500D6D6D600A5A5A500ADADAD00000000000000000000000000CECECE00A5A5
      A50073737300737373007B7B7B00848484008C8C8C00949494009C9C9C00A5A5
      A500ADADAD00BDBDBD00C6C6C600CECECE00CECECE00DEDEDE00E7E7E700EFEF
      EF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700F7F7F700F7F7F700F7F7
      F700B5B5B5008484840000000000000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A0073393900734A
      4A000000000000000000000000000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7F7F700E7E7E700FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00CECECE00C6BDBD00BDB5BD00E7D6C600FFF7DE00FFF7E700FFF7EF00FFFF
      F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0094949400B5B5B500000000000000000000000000DEDEDE00A5A5A5006B6B
      6B00737373007B7B7B00848484008C8C8C00949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00DEDEDE00E7E7E700E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00F7F7F700F7F7F700EFEFEF00EFEF
      EF00F7F7F700A5A5A500A5A5A500000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A0073424200734A
      4A000000000000000000000000000000000000000000FF9C00003963FF00396B
      FF003963FF00295AFF002152FF00396BFF003963FF00295AFF002152FF00396B
      FF003963FF00295AFF002152FF00396BFF003963FF00295AFF002152FF00396B
      FF003963FF00295AFF002152FF00396BFF003963FF00295AFF002152FF00396B
      FF003963FF00295AFF00FF9C00000000000000000000ADADAD00FFFFFF00EFEF
      EF00E7E7E700E7E7E700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDE
      DE00C6C6C600C6C6C600C6BDB500FFEFBD00FFEFC600FFEFCE00FFEFD600FFF7
      DE00FFF7E700FFF7EF00FFFFF700FFFFFF00FFFFFF00FFFFFF00CECECE009494
      9400D6D6D60000000000000000000000000000000000CECECE00737373007373
      73007B7B7B0084848400848484008C8C8C00949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700EFEFEF00EFEF
      EF00EFEFEF00EFEFEF006B6B6B00000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00DEAD
      AD00DEA5A500D6A5A500DEA5A500D6A5A500CE9C9C00C6949400BD8C8C00BD84
      8400B57B7B00AD7B7B00A5737300946363008C5A5A007B4A4A0073424200734A
      4A000000000000000000000000000000000000000000FF9C0000FF9C0800FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C00000000000000000000ADADAD00EFEFEF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEDE00CECE
      CE00CECECE00C6C6CE00BDAD8C00D6BD9400E7CEA500F7DEAD00FFE7B500FFEF
      BD00FFEFCE00FFF7D600FFEFD600DED6C600B5B5AD008C8C8C00BDBDBD000000
      00000000000000000000000000000000000000000000CECECE007B7B7B007373
      73007B7B7B00848484008C8C8C0094949400949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700F7F7F700EFEF
      EF00EFEFEF00EFEFEF0073737300000000000000000000000000000000000000
      0000FFCECE00FFDEDE00FFEFEF00FFEFEF00FFEFEF00FFEFEF00FFE7E700FFE7
      E700FFDEDE00FFDEDE00FFD6D600F7D6D600F7CECE00EFC6C600E7BDBD00E7AD
      AD00D6A5A500C6949400B5848400A573730094636300845252006B3939007B4A
      4A000000000000000000000000000000000000000000FF9C0000FFB55200F78C
      0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C
      0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C
      0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C
      0000F78C0000FF940000FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7F7F700EFEFEF00DEDEDE00DEDEDE00D6D6D600D6D6
      D600C6C6C6007B7B7B0073736B00848473009C8C7B00A59C8400AD9C8C00ADA5
      8C00A5A5940094948C00848C8C00ADADAD00D6D6D60000000000000000000000
      00000000000000000000000000000000000000000000F7F7F700BDBDBD007B7B
      7B007B7B7B00848484008C8C8C00949494009C9C9C00A5A5A500A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700F7F7F700FFFFFF00FFFFFF00F7F7F700F7F7F700F7F7
      F700FFFFFF008C8C8C00BDBDBD00000000000000000000000000000000000000
      0000FFCECE00FFFFFF00FFEFEF00FFD6D600F7C6C600F7BDBD00F7BDBD00F7BD
      BD00EFBDBD00EFB5B500EFB5B500E7B5B500E7B5B500E7B5B500E7ADAD00DEAD
      AD00DEADAD00DEADAD00DEADAD00DEA5A500CE9C9C00B58484009C6363007B4A
      4A000000000000000000000000000000000000000000FF9C0000FFC67300EF84
      0000EF840000EF840000EF840000EF840000EF840000EF840000EF840000EF84
      0000EF840000EF840000EF840000EF840000EF840000EF840000EF840000EF84
      0000EF840000EF840000EF840000EF840000EF840000EF840000EF840000EF84
      0000EF840000F7940000FF9C00000000000000000000B5B5B500DEDEDE00E7E7
      E700EFEFEF00EFEFEF00EFEFEF00EFEFEF00E7E7E700E7E7E700DEDEDE00CECE
      CE00BDBDBD00A5A5A5008C8C8C007B7B7B0063636B006B6B6B00ADADAD009494
      9400ADADAD00D6D6DE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F7F7F700C6C6
      C60094949400848484008C8C8C00949494009C9C9C00A5A5A500ADADAD00ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7
      E7007B7B7B00B5B5B50000000000000000000000000000000000000000000000
      0000FFEFEF00FFD6D600FFC6C600FFC6C600FFC6C600F7C6C600F7C6C600F7BD
      BD00EFBDBD00EFBDBD00EFBDBD00EFB5B500E7B5B500E7B5B500E7B5B500E7AD
      AD00E7ADAD00DEADAD00DEADAD00DEADAD00DEADAD00DEADAD008C525200A584
      84000000000000000000000000000000000000000000FFB53900FFCE9C00FFCE
      9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE
      9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE
      9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE
      9C00FFC67300FFAD3900FFB53900000000000000000000000000DEDEDE00D6D6
      D600C6C6C600B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDE
      DE00E7E7E700E7E7E700DEDEDE00DEDEDE00D6D6D600D6D6D600CECECE009C9C
      9C00DEDEDE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFEFEF00CECECE00ADADAD009C9C9C009C9C9C00A5A5A500ADADAD00B5B5
      B500B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00D6D6D600949494008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFDEDE00F7C6C600F7BDBD00F7BDBD00F7BDBD00F7BD
      BD00F7BDBD00F7BDBD00EFBDBD00EFBDBD00EFBDBD00EFB5B500E7B5B500E7AD
      AD00DEADAD00D69C9C00C6949400BD848400A5737300A5737300CEB5B5000000
      0000000000000000000000000000000000000000000000000000FFB53900FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FFB5390000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E7E7E700D6D6D600CECECE00BDBD
      BD00ADADAD00ADADAD00B5B5B500BDBDBD00B5B5B500A5A5A5009C9C9C00BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EFEFEF00CECECE00BDBDBD00B5B5B500B5B5B500B5B5
      B500BDBDBD00C6C6C600CECECE00D6D6D600D6D6D600DEDEDE00DEDEDE00DEDE
      DE00D6D6D600CECECE00B5B5B5009494940084848400B5B5B500000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7DEDE00EFD6D600EFC6
      C600E7BDBD00DEB5B500DEADAD00D6ADAD00CEA5A500CE9C9C00CE9C9C00C69C
      9C00C6A5A500CEADAD00D6BDBD00DECECE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E7E7E700D6D6D600DEDEDE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E7E7E700D6D6D600CECE
      CE00BDBDBD00B5B5B500ADADAD00A5A5A5009C9C9C009C9C9C009C9C9C00A5A5
      A500ADADAD00BDBDBD00CECECE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000A00000000100010000000000000A00000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFFFFFFFFFF0000000000000000
      FFFFFFFFFF03FFFF0000000000000000FFFFFFFFF800FFFF0000000000000000
      E0000007C0003FFF0000000000000000E000000780001FFF0000000000000000
      E0000007800007FF0000000000000000E0000007000001FF0000000000000000
      E00000070000007F0000000000000000E00000070000001F0000000000000000
      E0000007000000070000000000000000E0000007000000030000000000000000
      E0000007000000010000000000000000E0000007000000010000000000000000
      E0000007000000010000000000000000E0000007000000010000000000000000
      E0000007000000010000000000000000E0000007000000010000000000000000
      E0000007000000010000000000000000E0000007000000010000000000000000
      E0000007000000010000000000000000F000000F000000010000000000000000
      F800001F000000010000000000000000FC00003FC00000010000000000000000
      FE00007FF80000010000000000000000FF0000FFFC0000010000000000000000
      FF8001FFFC0000010000000000000000FFC003FFFF0000010000000000000000
      FFE007FFFFF000010000000000000000FFF00FFFFFFF00010000000000000000
      FFFFFFFFFFFFE0070000000000000000FFFFFFFFFFFFFFFF0000000000000000
      FFFFFFFFFFFFFFFF0000000000000000FFFFFFFFFFFE7FFFFFFFFFFF00000000
      FFFFFFFFFFF81FFFFFF87FFF00000000F0FFF9FFFFE007FFFFC03FFF00000000
      E03FF07FFF8001FFFF001FFF00000000E01FE01FFE00007FFF001FFF00000000
      C007C00FF800001FFC0007FF00000000C0038007E0000007E00003FF00000000
      C0010007E0000007C00001FF00000000E0000003F000000F800000FF00000000
      E0000003F800001F8000007F00000000E0000007FE00007F8000003F00000000
      E000000FFF8001FF8000001F00000000F800003FFFC003FF8000001F00000000
      FC00007FFFC003FFC000000700000000FF0000FFFFC003FFE000000300000000
      FF8001FFFFE007FFF800000300000000FFC001FFFFE007FFFC00000700000000
      FF8000FFFFE007FFFE00000700000000FF80007FFFE007FFFF00000700000000
      FF00003FFFE007FFFF80000700000000FF00003FFFF00FFFFF80000700000000
      FE00001FFFF00FFFFFC0001F00000000FE00800FFFF00FFFFFE0007F00000000
      FE00C00FFFF00FFFFFF800FF00000000FC01E007FFF00FFFFFFC007F00000000
      FC03F003FFF81FFFFFFE003F00000000FC03F803FFF81FFFFFFFE03F00000000
      FE07FC03FFF81FFFFFFFF87F00000000FF07FE0FFFFC3FFFFFFFF87F00000000
      FFEFFF3FFFFC3FFFFFFFFDFF00000000FFFFFFFFFFFE7FFFFFFFFFFF00000000
      FFFFFFFFFFFFFFFFFFFFFFFF00000000FFFFFFFFFFFFFFFFFFE0FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFE01FFFFFFFFFFFFFEFFFFFFFFFFFFFFFE007FFFFE007FF
      FFC7FFFFFFFFFFFFFFC000FFFFE007FFFF83FFFFFFFFFFFFFFC0003FFFE007FF
      FF03FFFFFFFFFFFFFF80001FFFE007FFFE01FFFFFFFFFFFFFF800003FFE007FF
      FC00FFFFFFFFFFFFFF000000FFE007FFF8007FFFFFC007FFFF000000FFE007FF
      F0003FFFFFDFF7FFFE000000FFE007FFE0001FFFFFD077FFFE000000FFE007FF
      C0000FFFFFD017FFFC000000C0000003FC00FFFFFFD017FFFC000000C0000003
      FC00FFFFFFD017FFF8000000C0000003FC00FFFFFFD017FFF0000000C0000003
      FC00FC1FFFD017FFF0000000C0000003FC00FC1FFFD017FFE0000001C0000003
      FC00FC1FFFD017FFE0000003C0000003FC00FC1FFFDC37FFC0000007C0000003
      FC00C001FFDC37FFC000000FC0000003FC00C001FFC007FF8000001FC0000003
      FC00C001FFFC3FFF8000003FFFE007FFFC00C001FFFC3FFF0000007FFFE007FF
      FC00C001FFFC3FFF000000FFFFE007FFFC00FC1FFFFFFFFF000001FFFFE007FF
      FC00FC1FFFFFFFFF800003FFFFE007FFFC00FC1FFFFFFFFFF00007FFFFE007FF
      FC00FC1FFFFFFFFFFC0007FFFFE007FFFC00FFFFFFFFFFFFFF800FFFFFE007FF
      FC00FFFFFFFFFFFFFFF00FFFFFE007FFFFFFFFFFFFFFFFFFFFFC1FFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      F0000007FFF80001F000000FFFFFFFFFF0000003FFF80001F000000FFC00FFFF
      F0000003FFF80001F000000FFC00FFFFF0000003FFF80001F000000FFC00FFFF
      F0000003FFF80001F000000FFC00FFFFF000000FFFF80001F000000FFC00FFFF
      F000000FFFF80001F000000FFC00FFFFF000000F80000001F000000FFC00C001
      F000000F80000001F000000FFC00C001F000000F80000001F000000FFC00C001
      F000000F80000001F000000FFC00C001F000000F80000001F000000FFC00C001
      F000000F80000001F000000FFC00FFFFF000000F80000001F000000FFC00FFFF
      F000000F80000001F000000FFC00FFFFF000000F80000001F000000FFC00FFFF
      F000000F80000003F000000FFC00FFFFF000000F80000003F000000FFC00FFFF
      F000000F8000001FF000000FFC00FFFFF000000F8000003FF000000FC00007FF
      F000000F8000007FF000000FE0000FFFF000000F800000FFF000000FF0001FFF
      F000001F800001FFF000001FF0003FFFF000003F80007FFFF000003FF8007FFF
      F000007F8000FFFFF000007FFC00FFFFF00000FF8001FFFFF00000FFFE01FFFF
      F00001FF8003FFFFF00001FFFF03FFFFF00003FF8007FFFFF00003FFFF87FFFF
      F00007FF800FFFFFF00007FFFFCFFFFFF0000FFF801FFFFFF0000FFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      CFFE1FFFFFFFE03FFFFFFFFFFFFFFFFF83800FFFFFC0001FFFFFFFFFFFFFDFFF
      81000FFFFE00000F80000001FFF003FF80000FFFFC00001F80000001FFE000FF
      C0000FFFF800001F80000001FF80003FE0000FFFF000000F80000001FE00000F
      F0100FFFF000000180000001F8000003F0000FFFF000000180000001E0000001
      F0000FFFF00000018000000180000001E0000FFFF00000018000000180000001
      E18007FFF00000018000000180000001E18003FFF00000018000000180000001
      F38001FFF00000018000000180000001FF0000FFF00000098000000180000001
      FE0000FFF000000F8000000180000001FE00007FF000000F8000000180000001
      FC00003FF000000F8000000180000001F800001FF000000F8000000180000001
      F000000FF000000F8000000180000001F000000FF000000F8000000180000001
      E0000007F000000F8000000180000001C0000003F000000F8000000180000003
      80000001F000000F800000018000000780000001F000000F800000018000001F
      80000001F000000F800000018000007F80000001F000000F80000001800003FF
      C0000003F000000F80000001C00007FFF000000FFC00001FC0000003FF000FFF
      FC00003FFF8000FFFFFFFFFFFFFC7FFFFF8001FFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object qryGrid: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT DIV.*'
      
        #9',FORMAT(DATEPART(YEAR,DIV.Committed_Delivery_Date),'#39'0000'#39')+'#39' #'#39 +
        '+FORMAT(DATEPART(wk,DIV.Committed_Delivery_Date),'#39'00'#39') + '#39' Week ' +
        'ending: '#39'+ '
      
        #9#9'CONVERT(VARCHAR(10),DATEADD(wk, 1, DATEADD(DAY, 1-DATEPART(WEE' +
        'KDAY, DIV.Committed_Delivery_Date), DATEDIFF(dd, 0, DIV.Committe' +
        'd_Delivery_Date))),101)'
      #9#9' AS CommittedDeliveryDateWeek'
      
        #9',CASE WHEN DIV.Mfg_7_DaysOut > DIV.Site_Ready_Date THEN DIV.Mfg' +
        '_7_DaysOut ELSE DIV.Site_Ready_Date END AS EarliestDelvDate'
      #9',(SELECT COUNT(*) - 1 '
      #9'  FROM vWorkDays '
      #9'  WHERE CalendarDays BETWEEN '
      
        #9'    CASE WHEN DIV.Mfg_7_DaysOut > DIV.Site_Ready_Date THEN DIV.' +
        'Mfg_7_DaysOut '
      #9#9'  ELSE DIV.Site_Ready_Date '
      #9#9'END AND DIV.Committed_Delivery_Date) AS EarlyAvailDayCount'
      #9',T.TotalTaskTime'
      '    ,DIV.pd_DaysStartCommit - 7 AS StorageToCommit'
      
        #9', CONVERT(VARCHAR(10),DATEADD(wk, 1, DATEADD(DAY, 1-DATEPART(WE' +
        'EKDAY, CASE WHEN Mfg_7_DaysOut > Site_Ready_Date THEN Mfg_7_Days' +
        'Out ELSE Site_Ready_Date END), DATEDIFF(dd, 0, CASE WHEN Mfg_7_D' +
        'aysOut > Site_Ready_Date THEN Mfg_7_DaysOut ELSE Site_Ready_Date' +
        ' END))),101)'
      #9#9' AS EarliestDelvDateWeek'
      #9',(DATEDIFF(WEEK,'
      
        #9#9'(CASE WHEN DIV.Mfg_7_DaysOut > DIV.Site_Ready_Date THEN DIV.Mf' +
        'g_7_DaysOut ELSE DIV.Site_Ready_Date END),DIV.Committed_Delivery' +
        '_Date)) AS WeekAvailPullUp'
      #9',R.PercentComplete'
      
        #9',T.TotalTaskTime - (T.TotalTaskTime * (R.PercentComplete/100.00' +
        ')) AS RemainInstallHours'
      ''
      
        #9',SUM(T.TotalTaskTime - (T.TotalTaskTime * (R.PercentComplete/10' +
        '0.00))) OVER (ORDER BY DIV.Committed_Delivery_Date, DIV.ID) AS C' +
        'umulativeSum'
      ''
      #9',CASE '
      
        #9#9'WHEN ISNULL(T.TotalTaskTime*(R.PercentComplete/100.00),0) = 0 ' +
        'THEN T.TotalTaskTime '
      
        #9' ELSE T.TotalTaskTime - (T.TotalTaskTime * (R.PercentComplete/1' +
        '00.00)) '
      #9' END AS NewRemainInstallHours'
      #9',SUM(CASE '
      
        #9#9'WHEN ISNULL(T.TotalTaskTime*(R.PercentComplete/100.00),0) = 0 ' +
        'THEN T.TotalTaskTime '
      
        #9' ELSE T.TotalTaskTime - (T.TotalTaskTime * (R.PercentComplete/1' +
        '00.00)) '
      
        #9' END) OVER (ORDER BY DIV.Committed_Delivery_Date, DIV.ID) AS Ne' +
        'wCumulativeSum'
      'FROM DelInstView DIV'
      #9'LEFT OUTER JOIN'
      
        #9#9'(SELECT R.JobID, SUM((T.TaskQty * TT.TimePerTask) / 60.0) AS T' +
        'otalTaskTime'
      #9#9'FROM InstallJobTaskTimes TT'
      #9#9#9'INNER JOIN InstallJobTasks T ON T.TaskID = TT.JobTaskID'
      #9#9#9'INNER JOIN InstallJobRooms R ON R.ID = T.JobRoomID'
      #9#9'GROUP BY R.JobID) T ON T.JobID = DIV.JobID'
      
        #9'LEFT OUTER JOIN (SELECT JobID, AVG(PercentComplete) AS PercentC' +
        'omplete FROM InstallJobRooms GROUP BY JobID) R ON R.JobID = DIV.' +
        'JobID'
      
        'WHERE DIV.Committed_Delivery_Date >= '#39'1/1/2023'#39' AND DIV.JobNum <' +
        '> '#39'888'#39)
    Left = 324
    Top = 274
  end
  object dsGrid: TDataSource
    DataSet = qryGrid
    Left = 352
    Top = 274
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 724
    Top = 286
    PixelsPerInch = 96
    object styOddRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 8421631
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxGrayText: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGrayText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle4: TcxStyle
      AssignedValues = [svColor]
      Color = 7585785
    end
    object cxStyle5: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle6: TcxStyle
    end
    object styYellow: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 684
    Top = 286
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdSalesDelivery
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
        '')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45709.373858587960000000
      ReportTitle.Text = 'Delivery Schedule'
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dsReinstate: TDataSource
    DataSet = qryReinstate
    Left = 352
    Top = 369
  end
  object qryReinstate: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Reinstates')
    Left = 324
    Top = 368
  end
  object dsDelivery: TDataSource
    DataSet = qryDelivery
    Left = 126
    Top = 376
  end
  object qryDelivery: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM DelInstView')
    Left = 94
    Top = 376
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 352
    Top = 321
  end
  object qryJobInfo: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM DataEntryView')
    Left = 324
    Top = 321
  end
  object dsSiteReady: TDataSource
    DataSet = qrySiteReady
    Left = 126
    Top = 234
  end
  object dsCommittedDel: TDataSource
    DataSet = qryCommittedDel
    Left = 126
    Top = 281
  end
  object qrySiteReady: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM ChangeLog_Ready')
    Left = 94
    Top = 234
  end
  object dsStatusList: TDataSource
    DataSet = qryStatusList
    Left = 126
    Top = 336
  end
  object cxStyleRepository2: TcxStyleRepository
    Left = 1006
    Top = 286
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = clGradientActiveCaption
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styRequiredField: TcxStyle
      AssignedValues = [svColor]
      Color = 12629242
    end
    object cxRed: TcxStyle
      AssignedValues = [svColor]
      Color = 8421631
    end
    object cxGreen: TcxStyle
      AssignedValues = [svColor]
      Color = 8454016
    end
    object cxClear: TcxStyle
    end
  end
  object qryCommittedDel: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM ChangeLog_Commit')
    Left = 94
    Top = 281
  end
  object qrySearch1: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    Left = 380
    Top = 205
  end
  object ADOCommand1: TADOCommand
    Connection = dmDeliveryForecast.dbMPCS
    Parameters = <>
    Left = 236
    Top = 176
  end
  object qryOriginalCommit: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM CommittedDelivery_OriginalDate')
    Left = 324
    Top = 415
  end
  object dsOriginalCommit: TDataSource
    DataSet = qryOriginalCommit
    Left = 352
    Top = 415
  end
  object qryMainReason: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_Committed_Reasons')
    Left = 324
    Top = 463
  end
  object dsMainReason: TDataSource
    DataSet = qryMainReason
    Left = 352
    Top = 463
  end
  object qrySubReason: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_Committed_Reasons')
    Left = 324
    Top = 510
  end
  object dsSubReason: TDataSource
    DataSet = qrySubReason
    Left = 352
    Top = 510
  end
  object dsworkordernote: TDataSource
    DataSet = qryworkordernote
    Left = 190
    Top = 470
  end
  object qryworkordernote: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM ChangeLog_Workorder'
      '')
    Left = 174
    Top = 558
  end
  object SaveDialog1: TSaveDialog
    Left = 925
    Top = 286
  end
  object dsMasterHistory: TDataSource
    DataSet = qryMasterHistory
    Left = 126
    Top = 423
  end
  object qryMasterHistory: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT    * '
      'FROM ChangeLog_Master'
      'ORDER BY LogInDate')
    Left = 94
    Top = 423
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdSalesDelivery
    PopupMenus = <>
    Left = 965
    Top = 286
  end
  object dsDelStatus: TDataSource
    DataSet = qryDelStatus
    Left = 190
    Top = 518
  end
  object qryDelStatus: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM Delivery_Status')
    Left = 94
    Top = 518
  end
  object spProductionDaysBetween: TADOStoredProc
    Connection = dmDeliveryForecast.dbMPCS
    ProcedureName = 'spProductionDaysBetween;1'
    Parameters = <>
    Left = 152
    Top = 160
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 296
    Top = 192
  end
  object pmPeriod: TPopupMenu
    Left = 194
    Top = 638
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
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 45613248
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
  object qryStatusList: TADOQuery
    Connection = dmDeliveryForecast.dbMPCS
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      'FROM SiteReadyStatus')
    Left = 96
    Top = 336
  end
  object qryPullUpCount: TADODataSet
    Connection = dmDeliveryForecast.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      #13#10'SELECT COUNT(JD.ID)'#13#10'FROM'#13#10#9'(SELECT '#13#10#9#9'JD.ID'#13#10#9#9',JD.JobNum'#13#10#9 +
      #9',JD.Part'#13#10#9#9',C.Name AS Contractor'#13#10#9#9',JD.Sales_Initial'#13#10#9#9',JD.J' +
      'ob_Name'#13#10#9#9',JD.Mfg_Start'#13#10#9#9',JD.pd_DaysStartCommit'#13#10#9#9',JD.Site_R' +
      'eady_Date'#13#10#9#9',JD.DaysBetween_CommitSite'#13#10#9#9',FORMAT(DATEPART(YEAR' +
      ',JD.Committed_Delivery_Date),'#39'0000'#39')+'#39' #'#39'+FORMAT(DATEPART(wk,JD.' +
      'Committed_Delivery_Date),'#39'00'#39')+'#39' Week ending: '#39'+ '#13#10#9#9#9'CONVERT(VA' +
      'RCHAR(10),DATEADD(wk, 1, DATEADD(DAY, 1-DATEPART(WEEKDAY, JD.Com' +
      'mitted_Delivery_Date), DATEDIFF(dd, 0, JD.Committed_Delivery_Dat' +
      'e))),101)'#13#10#9#9#9' AS CommittedDeliveryDateWeek'#13#10#9#9',JD.Committed_Del' +
      'ivery_Date'#13#10#9#9',(SELECT MAX(CalendarDays) AS Expr1'#13#10#9#9#9'FROM ('#13#10#9#9 +
      #9#9'SELECT TOP (8) CalendarDays'#13#10#9#9#9#9'FROM dbo.Calendar'#13#10#9#9#9#9'WHERE ' +
      '(OfficeWorkdays = '#39'WorkDay'#39')'#13#10#9#9#9#9#9'AND (CalendarDays >= JD.Mfg_S' +
      'tart)'#13#10#9#9#9#9') AS C'#13#10#9#9#9') AS Mfg_7_DaysOut'#13#10#9#9',JD.Committed_Delive' +
      'ry_Qualifier'#13#10#9#9',JD.PreSched_Notes'#13#10#9#9',CASE '#13#10#9#9#9'WHEN JD.Committ' +
      'ed_Delivery_Qualifier IN ('#13#10#9#9#9#9#9#39'Re-Scheduled'#39#13#10#9#9#9#9#9','#39'Re-sched' +
      'uled Confirmed'#39#13#10#9#9#9#9#9')'#13#10#9#9#9#9'THEN JD.Finalized_Sales_Amount'#13#10#9#9#9 +
      'END AS Reschedule_FSA'#13#10#9#9',CASE '#13#10#9#9#9'WHEN JD.Committed_Delivery_Q' +
      'ualifier IN ('#13#10#9#9#9#9#9#39'Re-Scheduled'#39#13#10#9#9#9#9#9','#39'Re-scheduled Confirme' +
      'd'#39#13#10#9#9#9#9#9')'#13#10#9#9#9#9'THEN JD.LF_Size_Final'#13#10#9#9#9'END AS Reschedule_LF'#13#10 +
      #9#9',CASE '#13#10#9#9#9'WHEN JD.Committed_Delivery_Qualifier NOT IN ('#13#10#9#9#9#9 +
      #9#39'Re-Scheduled'#39#13#10#9#9#9#9#9','#39'Re-scheduled Confirmed'#39#13#10#9#9#9#9#9')'#13#10#9#9#9#9'THE' +
      'N JD.Finalized_Sales_Amount'#13#10#9#9#9'END AS Confirmed_FSA'#13#10#9#9',CASE '#13#10 +
      #9#9#9'WHEN Committed_Delivery_Qualifier NOT IN ('#13#10#9#9#9#9#9#39'Re-Schedule' +
      'd'#39#13#10#9#9#9#9#9','#39'Re-scheduled Confirmed'#39#13#10#9#9#9#9#9')'#13#10#9#9#9#9'THEN JD.LF_Size_' +
      'Final'#13#10#9#9#9'END AS Confirmed_LF'#13#10#9#9',JD.Finalized_Sales_Amount'#13#10#9#9',' +
      'JD.LF_Size_Final'#13#10#13#10#9'FROM PCJobData JD'#13#10#9#9'INNER JOIN customteaml' +
      'og CTL ON CTL.jobnum = JD.ID'#13#10#9#9'LEFT OUTER JOIN Contractor C ON ' +
      'C.ID = JD.ContractorID'#13#10#9#9'LEFT OUTER JOIN dbo.Calendar AS CAL ON' +
      ' JD.Committed_Delivery_Date = CAL.CalendarDays'#13#10#9'WHERE JD.Shippe' +
      'd IS NULL AND NOT(JD.Part LIKE '#39'%CC%'#39')'#13#10#9'AND (CTL.Lost_Sales_Dat' +
      'e IS NULL)'#13#10#9'AND (CTL.bidresultdate IS NULL)'#13#10#9'AND (CAL.WeekDays' +
      ' NOT LIKE '#39'Sunday'#39')'#13#10#9'AND (JD.JobNum NOT LIKE '#39'999'#39')'#13#10#9'AND (ISNU' +
      'LL(JD.Sales_Initial, '#39#39') NOT LIKE '#39'IT'#39')'#13#10') AS JD'#13#10'WHERE (SELECT ' +
      'COUNT(*) - 1 '#13#10#9'  FROM vWorkDays '#13#10#9'  WHERE CalendarDays BETWEEN' +
      ' '#13#10#9'    CASE WHEN Mfg_7_DaysOut > Site_Ready_Date THEN Mfg_7_Day' +
      'sOut '#13#10#9#9'  ELSE Site_Ready_Date '#13#10#9'  END AND Committed_Delivery_' +
      'Date) > 0'#13#10
    Parameters = <>
    Left = 616
    Top = 200
  end
  object qryCabsInStorage: TADODataSet
    Connection = dmDeliveryForecast.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT SUM(Finalized_Sales_Amount) AS CabinetsInStorage'#13#10'FROM PC' +
      'JobData'#13#10'WHERE Mfg_Start < '#13#10#9'(SELECT TOP 1 CAL.CalendarDays'#13#10#9' ' +
      'FROM'#13#10#9#9'(SELECT TOP 7 CalendarDays'#13#10#9#9' FROM Calendar'#13#10#9#9' WHERE O' +
      'fficeWorkdays = '#39'WorkDay'#39' AND CalendarDays <= GETDATE()'#13#10#9#9' ORDE' +
      'R BY CalendarDays DESC) CAL'#13#10#9'ORDER BY CAL.CalendarDays )'#13#10#9'AND ' +
      'Shipped IS NULL'#13#10#9'AND JobNum NOT IN (888,999)'#13#10#9'AND Part NOT LIK' +
      'E '#39'%CC%'#39
    Parameters = <>
    Left = 328
    Top = 616
  end
  object MainMenu1: TMainMenu
    Left = 488
    Top = 328
    object Report1: TMenuItem
      Caption = 'Report'
      object InstallTasksChangelogReport1: TMenuItem
        Caption = 'Install Tasks Changelog Report'
        OnClick = InstallTasksChangelogReport1Click
      end
    end
  end
  object JvCreateProcess1: TJvCreateProcess
    Left = 488
    Top = 416
  end
end
