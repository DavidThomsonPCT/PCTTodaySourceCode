inherited frmBalanceLoadJobs: TfrmBalanceLoadJobs
  Left = 2104
  Top = 53
  Caption = 'Balance Load Jobs'
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  object grdLoadJobs: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 658
    Height = 298
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1531
    ExplicitHeight = 779
    object tvLoadJobs: TcxGridDBTableView
      OnDblClick = tvLoadJobsDblClick
      OnMouseDown = tvLoadJobsMouseDown
      OnCellClick = tvLoadJobsCellClick
      OnEditing = tvLoadJobsEditing
      DataController.DataSource = dsLoadJobs
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvLoadJobsJobNum
        end
        item
          Format = '$,0.0;($,0.0)'
          Kind = skSum
          Position = spFooter
          Column = tvLoadJobsFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvLoadJobsLF_Size_Final
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Position = spFooter
          Column = tvLoadJobsMfgShopHours
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Position = spFooter
          Column = tvLoadJobsCalcMFGShopHours
        end
        item
          Format = ',0.0'
          Kind = skSum
          Position = spFooter
          FieldName = 'MFGMoved'
          Column = tvLoadJobsMoved
        end
        item
          Format = ',0.0'
          Kind = skSum
          Position = spFooter
          Column = tvLoadJobsMfgShopHours
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvLoadJobsMovedAmount
        end
        item
          Format = ',0.00'
          Kind = skSum
          Position = spFooter
          Column = tvLoadJobsCalcAndMfgShopHours
        end
        item
          Format = ',0.0'
          Kind = skSum
          Position = spFooter
          Column = tvLoadJobsMovedHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvLoadJobsJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvLoadJobsFinalized_Sales_Amount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvLoadJobsLF_Size_Final
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Column = tvLoadJobsMfgShopHours
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Column = tvLoadJobsCalcMFGShopHours
        end
        item
          Format = ',0.0'
          Kind = skSum
          FieldName = 'MFGMoved'
          Column = tvLoadJobsMoved
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvLoadJobsMovedAmount
        end
        item
          Format = ',0.0'
          Kind = skSum
          Column = tvLoadJobsMfgShopHours
        end
        item
          Format = ',0.0'
          Kind = skSum
          Column = tvLoadJobsCalcAndMfgShopHours
        end
        item
          Format = ',0.0'
          Kind = skSum
          Column = tvLoadJobsMovedHours
        end>
      DataController.OnCompare = tvBalanceLoadJobsDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsSelection.HideSelection = True
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OnCustomDrawColumnHeader = tvLoadJobsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvLoadJobsCustomDrawGroupCell
      object tvLoadJobsJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLoadJobsJobNum: TcxGridDBColumn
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
      object tvLoadJobsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvLoadJobsOrders: TcxGridDBColumn
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLoadJobsOrdersStylesGetContentStyle
        Width = 67
      end
      object tvLoadJobsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLoadJobsProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvLoadJobspd_Release: TcxGridDBColumn
        Caption = 'Release'
        DataBinding.FieldName = 'pd_Release'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLoadJobsBuildingNumber: TcxGridDBColumn
        Caption = 'Building #'
        DataBinding.FieldName = 'BuildingNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLoadJobsLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLoadJobspd_BuildSequence: TcxGridDBColumn
        Caption = 'Build Sequence'
        DataBinding.FieldName = 'pd_BuildSequence'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLoadJobsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLoadJobsProductionOrCustom: TcxGridDBColumn
        Caption = 'Custom / Production'
        DataBinding.FieldName = 'ProductionOrCustom'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLoadJobsSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLoadJobsSpecHome: TcxGridDBColumn
        Caption = 'Lot Status'
        DataBinding.FieldName = 'SpecHome'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 56
      end
      object tvLoadJobsSelectionsComplete: TcxGridDBColumn
        Caption = 'Selections Complete'
        DataBinding.FieldName = 'SelectionsComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLoadJobsSelectionsReceived: TcxGridDBColumn
        Caption = 'Selections Received'
        DataBinding.FieldName = 'SelectionsReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLoadJobsWeeksSelectReady: TcxGridDBColumn
        Caption = 'Wks from Selection Comp. to Site'
        DataBinding.FieldName = 'WeeksSelectReady'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object tvLoadJobsMfg_Start: TcxGridDBColumn
        Tag = 1
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLoadJobsCalcAndMfgShopHours: TcxGridDBColumn
        Caption = 'Calc & Mfg Shop Hours'
        DataBinding.FieldName = 'CalcAndMfgShopHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLoadJobsSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLoadJobsDaysBetween_CommitSite: TcxGridDBColumn
        Caption = 'Days from Site to Commit'
        DataBinding.FieldName = 'DaysBetween_CommitSite'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLoadJobsCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLoadJobsCommittedWeekDay: TcxGridDBColumn
        Caption = 'Committed Delv Day of Week'
        DataBinding.FieldName = 'CommittedWeekDay'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLoadJobsNewWeekDayStylesGetContentStyle
        Width = 85
      end
      object tvLoadJobsWeekDay: TcxGridDBColumn
        Caption = 'Weekday'
        DataBinding.FieldName = 'WeekDay'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 105
      end
      object tvLoadJobsStorageToCommit: TcxGridDBColumn
        Caption = 'Storage To Commit'
        DataBinding.FieldName = 'StorageToCommit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLoadJobsEarliestMfgStart: TcxGridDBColumn
        Caption = 'Earliest Mfg Start Date'
        DataBinding.FieldName = 'EarliestMfgStart'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLoadJobsGreenFolderCompleted: TcxGridDBColumn
        Caption = 'Green Folder Completed Date'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLoadJobsFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLoadJobsFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvLoadJobsLF_Size_Final: TcxGridDBColumn
        Caption = 'Finalized Sales LF'
        DataBinding.FieldName = 'LF_Size_Final'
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
      object tvLoadJobsMfgShopHours: TcxGridDBColumn
        Caption = 'Mfg Shop Hours'
        DataBinding.FieldName = 'MfgShopHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmBalanceLoadJobs.styBold
        Width = 70
      end
      object tvLoadJobsCalcMFGShopHours: TcxGridDBColumn
        Caption = 'Calc MFG Shop Hours'
        DataBinding.FieldName = 'CalcMFGShopHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLoadJobsNewMfgStart: TcxGridDBColumn
        Caption = 'New Mfg Start'
        DataBinding.FieldName = 'NewMfgStart'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvLoadJobsNewMfgStartStylesGetContentStyle
        Width = 70
      end
      object tvLoadJobsMFGMoved: TcxGridDBColumn
        DataBinding.FieldName = 'MFGMoved'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLoadJobsCalcSelectionStatus: TcxGridDBColumn
        Caption = 'Selection Status'
        DataBinding.FieldName = 'CalcSelectionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLoadJobsMovedHours: TcxGridDBColumn
        Caption = 'Moved Hours'
        DataBinding.FieldName = 'MovedHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLoadJobsNewWeekDayStylesGetContentStyle
        Width = 70
      end
      object tvLoadJobsMovedShopHours: TcxGridDBColumn
        Caption = 'Shop Hours Moved'
        DataBinding.FieldName = 'MovedShopHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvLoadJobsNewDaysFromSiteToCommitt: TcxGridDBColumn
        Caption = 'New Days from Site to Commit'
        DataBinding.FieldName = 'NewDaysFromSiteToCommitt'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLoadJobsNewWeekDayStylesGetContentStyle
        Width = 65
      end
      object tvLoadJobsNewCommittedDeliveryDate: TcxGridDBColumn
        Caption = 'New Committed Delivery Date'
        DataBinding.FieldName = 'NewCommittedDeliveryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLoadJobsNewWeekDayStylesGetContentStyle
        Width = 70
      end
      object tvLoadJobsMovedCommittedWeekDay: TcxGridDBColumn
        Caption = 'New Committed Delv. Day of Week'
        DataBinding.FieldName = 'MovedCommittedWeekDay'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLoadJobsNewWeekDayStylesGetContentStyle
        Width = 95
      end
      object tvLoadJobsMfgStartUpdated: TcxGridDBColumn
        Caption = '# of Moves'
        DataBinding.FieldName = 'MfgStartUpdated'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLoadJobsMovedAmount: TcxGridDBColumn
        Caption = '$ Moved'
        DataBinding.FieldName = 'MovedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLoadJobsNewWeekDayStylesGetContentStyle
        Width = 85
      end
      object tvLoadJobsNewWeekDay: TcxGridDBColumn
        Caption = 'New Weekday'
        DataBinding.FieldName = 'MovedWeekDay'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLoadJobsNewWeekDayStylesGetContentStyle
        Width = 105
      end
      object tvLoadJobsPlanned_Install_Date: TcxGridDBColumn
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvLoadJobsServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        VisibleForCustomization = False
        Width = 55
      end
      object tvLoadJobsCommitted_Delivery_Qualifier: TcxGridDBColumn
        DataBinding.FieldName = 'Committed_Delivery_Qualifier'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvLoadJobsManufHoursStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'ManufHoursStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvLoadJobsChangedMfgStart: TcxGridDBColumn
        Caption = 'Changed Mfg Start'
        DataBinding.FieldName = 'ChangedMfgStart'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLoadJobsNotes: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLoadJobsNewWeekDayStylesGetContentStyle
        Width = 250
      end
      object tvLoadJobsMovedUpdated: TcxGridDBColumn
        Caption = 'Moved Updated'
        DataBinding.FieldName = 'MovedUpdated'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvLoadJobsApproved: TcxGridDBColumn
        Caption = 'Move Approved'
        DataBinding.FieldName = 'Approved'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLoadJobsNewWeekDayStylesGetContentStyle
        Width = 55
      end
      object tvLoadJobsMoved: TcxGridDBColumn
        DataBinding.FieldName = 'Moved'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvLoadJobs: TcxGridLevel
      GridView = tvLoadJobs
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1531
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 430
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmBalanceLoadJobs.ButtonImageList
      TabOrder = 0
      object btnUpdate: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton6: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 11
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 47
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLoadJobs
      end
      object btnResetGrid: TPCTResetGrid
        Left = 86
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLoadJobs
      end
      object ToolButton1: TToolButton
        Left = 125
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 133
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 172
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 211
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 250
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 258
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLoadJobs
      end
      object btnExpandAll: TPCTExpandAll
        Left = 297
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLoadJobs
      end
      object ToolButton2: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 344
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
      object ToolButton4: TToolButton
        Left = 383
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 391
        Top = 0
        Caption = 'Date Range'
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 449
      Top = 7
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorY = 16
    end
    object cxLabel1: TcxLabel
      Left = 638
      Top = 12
      Caption = 'Grid View'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 686
    end
    object cbMfgStart: TcxComboBox
      Left = 692
      Top = 11
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'MFG Start'
        'New MFG Start')
      Properties.OnChange = cbMfgStartPropertiesChange
      TabOrder = 3
      Text = 'MFG Start'
      Width = 121
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 923
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 960
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 886
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 997
    Top = 4
  end
  object dsLoadJobs: TDataSource
    DataSet = qryLoadJobs
    Left = 64
    Top = 240
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 1072
    Top = 4
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 1034
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdLoadJobs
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
      ReportDocument.CreationDate = 45590.559822488420000000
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
  object qryLoadJobs: TFDQuery
    BeforePost = qryLoadJobsBeforePost
    OnCalcFields = qryLoadJobsCalcFields
    OnFilterRecord = qryLoadJobsFilterRecord
    CachedUpdates = True
    Connection = dmBalanceLoadJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      '--BalanceLoadJobsReport'
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SET @STARTDATE = GETDATE()'
      ''
      'SET DATEFIRST 1'
      ''
      'SELECT R.*'
      
        #9',CASE WHEN R.MfgShopHours > 0 THEN R.MfgShopHours ELSE R.CalcMF' +
        'GShopHours END AS CalcAndMfgShopHours'
      'FROM '
      #9'(SELECT JD.JobID'
      #9#9',JD.Mfg_Start'
      
        #9#9',CASE WHEN ND.NewMfgStartDate IS NOT NULL THEN ND.NewMfgStartD' +
        'ate ELSE JD.Mfg_Start END AS NewMfgStart'
      
        #9#9',CAST(DATEPART(WEEKDAY, JD.Mfg_Start) AS VARCHAR(2)) +'#39' - '#39'+ D' +
        'ATENAME(WEEKDAY, JD.Mfg_Start) AS [WeekDay]'
      #9#9',ND.NewMfgStartDate AS ChangedMfgStart'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Orders'
      #9#9',JD.Contractor'
      #9#9',JD.Job_Name'
      
        #9#9',CASE WHEN JD.Sales_Initial = '#39'PD'#39' THEN '#39'Production'#39' ELSE '#39'Cus' +
        'tom'#39' END AS ProductionOrCustom'
      #9#9',JD.Sales_Initial'
      #9#9',JD.Site_Ready_Date'
      #9#9',JD.Finalized_Sales_Amount'
      #9#9',JD.LF_Size_Final'
      #9#9',JD.Committed_Delivery_Date'
      #9#9',JD.Planned_Install_Date'
      #9#9',JD.Committed_Delivery_Qualifier'
      #9#9',JD.Services'
      #9#9',JD.StorageToCommit'
      #9#9',JD.pd_Release'
      #9#9',JD.Lot_Num'
      #9#9',JD.pd_BuildSequence'
      #9#9',JD.BuildingNumber'
      #9#9',JD.SelectionsReceived'
      #9#9',JD.SelectionsComplete'
      #9#9',JD.Green_Folder_Completed'
      #9#9',JD.Finalized_Sales'
      
        #9#9',DATEDIFF(WEEK,JD.SelectionsComplete, JD.Site_Ready_Date) AS W' +
        'eeksSelectReady'
      
        #9#9',CAST(DATEPART(WEEKDAY, JD.Committed_Delivery_Date) AS VARCHAR' +
        '(2)) +'#39' - '#39'+ DATENAME(WEEKDAY, JD.Committed_Delivery_Date) AS [C' +
        'ommittedWeekDay]'
      #9#9',(SELECT MIN(CalendarDays) AS Expr1'
      #9#9#9'FROM (SELECT TOP (8) CalendarDays'
      #9#9#9#9'FROM dbo.Calendar AS Calendar_4'
      
        #9#9#9#9'WHERE (CalendarDays <= JD.Site_Ready_Date) AND (OfficeWorkda' +
        'ys = '#39'Workday'#39')'
      #9#9#9#9'ORDER BY CalendarDays DESC) AS This'
      #9#9#9') AS EarliestMfgStart'
      #9#9',(SELECT COUNT(*) - 1 AS SCCount'
      #9#9#9'FROM dbo.Calendar'
      
        #9#9#9'WHERE (OfficeWorkdays = '#39'WorkDay'#39') AND (CalendarDays BETWEEN ' +
        'JD.Site_Ready_Date AND JD.Committed_Delivery_Date)) AS DaysBetwe' +
        'en_CommitSite'
      #9#9',CASE '
      #9#9#9'WHEN (SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 1)) = 0 THEN 0'
      #9#9#9'ELSE ISNULL(MBL.Baseline_Custom_Hours_Total, 0) / ('
      #9#9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 1))'
      #9#9#9'END + CASE '
      #9#9#9'WHEN (SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 2)) = 0 THEN 0'
      #9#9#9'ELSE ISNULL(MBL.Baseline_Door_Hours_Total, 0) / ('
      #9#9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_10'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 2))'
      #9#9#9'END + CASE '
      #9#9#9'WHEN (SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 4)) = 0 THEN 0'
      #9#9#9'ELSE ISNULL(MBL.Baseline_FF_Hours_Total, 0) / ('
      #9#9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_8'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 4))'
      #9#9#9'END + CASE '
      #9#9#9'WHEN (SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 5)) = 0 THEN 0'
      #9#9#9'ELSE ISNULL(MBL.Baseline_Final_Hours_Total, 0) / ('
      #9#9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_7'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 5))'
      #9#9#9'END + CASE '
      #9#9#9'WHEN (SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 6)) = 0 THEN 0'
      #9#9#9'ELSE ISNULL(MBL.Baseline_Finishing_Hours_Total, 0) / ('
      #9#9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_6'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 6))'
      #9#9#9'END + CASE '
      #9#9#9'WHEN (SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 8)) = 0 THEN 0'
      #9#9#9'ELSE ISNULL(MBL.Baseline_Milling_Hours_Total, 0) / ('
      #9#9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_5'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 8))'
      #9#9#9'END + CASE '
      #9#9#9'WHEN (SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 9)) = 0 THEN 0'
      #9#9#9'ELSE ISNULL(MBL.Baseline_Molding_Hours_Total, 0) / ('
      #9#9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_4'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 9))'
      #9#9#9'END + CASE '
      #9#9#9'WHEN (SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 10)) = 0 THEN 0'
      #9#9#9'ELSE ISNULL(MBL.Baseline_Nailing_Hours_Total, 0) / ('
      #9#9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_3'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 10))'
      #9#9#9'END + CASE '
      #9#9#9'WHEN (SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 11)) = 0 THEN 0'
      #9#9#9'ELSE ISNULL(MBL.Baseline_Storage_Hours_Total, 0) / ('
      #9#9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_2'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 11))'
      #9#9#9'END + CASE '
      #9#9#9'WHEN (SELECT ProductivityPercent'
      #9#9#9#9'FROM dbo.Manuf_Task_Department'
      #9#9#9#9'WHERE (TaskDepartmentID = 13)) = 0 THEN 0'
      #9#9#9'ELSE ISNULL(MBL.Baseline_Sanding_Hours_Total, 0) / ('
      #9#9#9#9#9'SELECT ProductivityPercent'
      #9#9#9#9#9'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_1'
      #9#9#9#9#9'WHERE (TaskDepartmentID = 13))'
      #9#9#9'END AS MfgShopHours'
      #9#9',CASE '
      #9#9#9'WHEN JD.Part LIKE '#39'%CC%'#39' THEN 0'
      #9#9#9'ELSE CASE '
      #9#9#9#9#9'WHEN CASE '
      
        #9#9#9#9#9#9#9'WHEN JD.Finalized_Sales_Amount IS NOT NULL THEN JD.Finali' +
        'zed_Sales_Amount'
      #9#9#9#9#9#9#9'WHEN JD.pd_POAmount IS NOT NULL THEN JD.pd_POAmount'
      #9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount'
      #9#9#9#9#9#9'END IS NOT NULL'
      #9#9#9#9#9#9'AND ISNULL(JD.LF_Size_Final, 0) <> 0'
      
        #9#9#9#9#9#9'THEN EH.RLFIntercept + (EH.RLFLFCoefficient * JD.LF_Size_F' +
        'inal) + (EH.RLFRevenueCoefficient * '
      #9#9#9#9#9#9#9'CASE '
      
        #9#9#9#9#9#9#9#9'WHEN JD.Finalized_Sales_Amount IS NOT NULL THEN JD.Final' +
        'ized_Sales_Amount'
      #9#9#9#9#9#9#9#9'WHEN JD.pd_POAmount IS NOT NULL THEN JD.pd_POAmount'
      #9#9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount'
      #9#9#9#9#9#9#9'END)'
      #9#9#9#9#9'WHEN CASE '
      
        #9#9#9#9#9#9#9'WHEN JD.Finalized_Sales_Amount IS NOT NULL THEN JD.Finali' +
        'zed_Sales_Amount'
      #9#9#9#9#9#9#9'WHEN JD.pd_POAmount IS NOT NULL THEN JD.pd_POAmount'
      #9#9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount'
      #9#9#9#9#9#9'END IS NOT NULL'
      #9#9#9#9#9#9'AND ISNULL(JD.LF_Size_Final, 0) = 0'
      #9#9#9#9#9#9'THEN EH.Intercept + (EH.RevenueCoefficient * '
      #9#9#9#9#9#9#9#9'CASE '
      
        #9#9#9#9#9#9#9#9#9'WHEN JD.Finalized_Sales_Amount IS NOT NULL THEN JD.Fina' +
        'lized_Sales_Amount'
      #9#9#9#9#9#9#9#9#9'WHEN JD.pd_POAmount IS NOT NULL THEN JD.pd_POAmount'
      #9#9#9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount'
      #9#9#9#9#9#9#9#9'END) ELSE NULL END END AS CalcMFGShopHours'
      #9#9',P.ProjectName'
      #9#9',SH.Description AS SpecHome'
      #9#9',CASE '
      #9#9#9'WHEN JD.IgnoreSelectionHold = 1'
      #9#9#9#9'AND pd_POApproval IS NULL'
      #9#9#9#9'THEN '#39'Ignore Selection Hold'#39
      #9#9#9'ELSE CASE '
      #9#9#9#9#9'WHEN JD.pd_SelectionHold = '#39'Complete'#39
      #9#9#9#9#9#9'THEN JD.pd_SelectionHold'
      #9#9#9#9#9'WHEN JD.Shipped IS NULL'
      #9#9#9#9#9#9'AND JD.pd_POApproval IS NULL'
      
        #9#9#9#9#9#9'AND JD.Committed_Delivery_Date < DATEADD(ww, JD.SelectionH' +
        'oldWeeks, GETDATE())'
      #9#9#9#9#9#9'AND JD.PART = '#39#39
      #9#9#9#9#9#9'THEN '#39'Selection Hold'#39
      #9#9#9#9#9'END'
      #9#9#9'END AS CalcSelectionStatus'
      
        #9#9',(SELECT COUNT(*) FROM Changelog_NewMfgStartDate WHERE JobID =' +
        ' JD.JobID) AS MfgStartUpdated'
      #9#9',JD.ManufHoursStage'
      #9#9',ND.Notes'
      #9#9',ND.Approved'
      
        #9'FROM (SELECT J.ID AS JobID, J.ProjectID, J.Mfg_Start, J.JobNum,' +
        ' J.Part, J.Job_Name, J.ContractorID, C.Name AS Contractor'
      
        #9#9#9#9',J.Orders, J.Sales_Initial, J.Site_Ready_Date, J.Committed_D' +
        'elivery_Date, J.Finalized_Sales_Amount'
      
        #9#9#9#9',J.LF_Size_Final, J.pd_DaysStartCommit - 7 AS StorageToCommi' +
        't, J.pd_POAmount, J.Services'
      
        #9#9#9#9',J.Target_Finalized_Amount, J.JobSchedule, J.SpecHomeID, J.P' +
        'lanned_Install_Date, J.Committed_Delivery_Qualifier'
      
        #9#9#9#9',PD.IgnoreSelectionHold, J.pd_POApproval, J.pd_SelectionHold' +
        ', J.Shipped, P.SelectionHoldWeeks, J.pd_Release'
      
        #9#9#9#9',J.Lot_Num, J.pd_BuildSequence, PD.BuildingNumber, PD.Select' +
        'ionsReceived,PD.SelectionsComplete, J.Green_Folder_Completed'
      #9#9#9#9',J.Finalized_Sales'
      #9#9#9#9',CASE '
      #9#9#9#9#9'WHEN ISNULL(JI.FinalTaskPostBy, '#39#39') = '#39'Incomplete'#39
      #9#9#9#9#9#9'THEN '#39'Incomplete Actual'#39
      #9#9#9#9#9'WHEN ISNULL(JI.EstimateCompleteBy, '#39#39') = '#39'Incomplete'#39
      #9#9#9#9#9#9'THEN '#39'Incomplete Estimate'#39
      #9#9#9#9#9'WHEN LEN(ISNULL(JI.FinalTaskPostBy, '#39#39')) <> 0'
      #9#9#9#9#9#9'THEN '#39'Actual Complete'#39
      #9#9#9#9#9'WHEN LEN(ISNULL(JI.ClearEstimateBy, '#39#39')) <> 0'
      #9#9#9#9#9#9'THEN '#39'In Process'#39
      #9#9#9#9#9'WHEN LEN(ISNULL(JI.EstimateCompleteBy, '#39#39')) <> 0'
      #9#9#9#9#9#9'THEN '#39'Estimate Complete'#39
      #9#9#9#9#9'WHEN LEN(ISNULL(JI.EstimateCompleteBy, '#39#39')) = 0'
      #9#9#9#9#9#9'AND LEN(ISNULL(JI.FinalTaskPostBy, '#39#39')) = 0'
      #9#9#9#9#9#9'THEN '#39#39
      #9#9#9#9#9'END AS ManufHoursStage'
      #9#9#9#9'FROM PCJobData J '
      #9#9#9#9#9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = J.ID'
      #9#9#9#9#9'LEFT OUTER JOIN ProductProjects P ON P.ID = J.ProjectID'
      #9#9#9#9#9'LEFT OUTER JOIN ConTractor C ON C.ID = J.ContractorID'
      #9#9#9#9#9'LEFT OUTER JOIN _MfgJobInfo JI ON JI.JobID = J.ID) JD '
      #9#9'LEFT OUTER JOIN ('
      #9#9#9'SELECT TOP (100) PERCENT MTQ.JobID'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'1'#39' THEN (MTQ.TotalQt' +
        'y / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_Cust' +
        'om_Hours_Total'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'2'#39' THEN (MTQ.TotalQt' +
        'y / NULLIF(MRL.Baseline_UnitsPerHour, 0))END)) AS Baseline_Door_' +
        'Hours_Total'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'3'#39' THEN (MTQ.TotalQt' +
        'y / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_Eng_' +
        'Hours_Total'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'4'#39' THEN (MTQ.TotalQt' +
        'y / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_FF_H' +
        'ours_Total'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'5'#39' THEN (MTQ.TotalQt' +
        'y / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_Fina' +
        'l_Hours_Total'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'6'#39' THEN (MTQ.TotalQt' +
        'y / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_Fini' +
        'shing_Hours_Total'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'8'#39' THEN (MTQ.TotalQt' +
        'y / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_Mill' +
        'ing_Hours_Total'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'9'#39' THEN (MTQ.TotalQt' +
        'y / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_Mold' +
        'ing_Hours_Total'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'10'#39' THEN (MTQ.TotalQ' +
        'ty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_Nai' +
        'ling_Hours_Total'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'11'#39' THEN (MTQ.TotalQ' +
        'ty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_Sto' +
        'rage_Hours_Total'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'13'#39' THEN (MTQ.TotalQ' +
        'ty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_San' +
        'ding_Hours_Total'
      
        #9#9#9#9',SUM(MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) AS' +
        ' Baseline_Mfg_Hours_Total'
      
        #9#9#9#9',SUM(EST.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) AS' +
        ' Estimated_Mfg_Hours_Total'
      
        #9#9#9#9',SUM(MTQ.RemainingQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)' +
        ') AS Baseline_Mfg_Hours_Remaining'
      
        #9#9#9#9',AVG(CASE WHEN MTQ.Task_ID IN (671,1062) THEN MTQ.PercentCom' +
        'plete END) * 100 AS OrderMaterialPerc'
      #9#9#9'FROM dbo.Manuf_Task_Department AS MTD'
      
        #9#9#9#9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MTD.TaskDepar' +
        'tmentID = MRL.TaskDepartmentID'
      
        #9#9#9#9'INNER JOIN dbo.Manuf_Task_Quantities AS MTQ ON MRL.LaborID =' +
        ' MTQ.Task_ID'
      
        #9#9#9#9'LEFT OUTER JOIN dbo._MfgTasksQty_Estimate AS EST ON EST.Manu' +
        'fID = MTQ.ManufID'
      #9#9#9'GROUP BY MTQ.JobID'
      #9#9#9') AS MBL ON JD.JobID = MBL.JobID'
      
        #9#9'LEFT OUTER JOIN EstimateHelper AS EH ON EH.Year = YEAR(JD.Mfg_' +
        'Start) AND EH.JobType = CASE WHEN JD.Sales_Initial = '#39'PD'#39' THEN '#39 +
        'Production'#39' ELSE '#39'Custom'#39' END'
      #9#9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9#9'LEFT OUTER JOIN SpecHome AS SH ON SH.ID = JD.SpecHomeID'
      #9#9'OUTER APPLY ('
      #9#9#9'SELECT TOP 1 NewMfgStartDate, Notes, Approved'
      #9#9#9'FROM Changelog_NewMfgStartDate t'
      #9#9#9'WHERE t.JobID = JD.JobID'
      #9#9#9'  AND CAST(t.LoggedDate AS DATE) <= CAST(GETDATE() AS DATE)'
      #9#9#9'ORDER BY t.LoggedDate DESC) ND'
      ''
      
        #9'WHERE CAST(JD.Mfg_Start AS DATE) BETWEEN CAST(@STARTDATE AS DAT' +
        'E) AND CAST(@ENDDATE AS DATE) '
      #9') R')
    Left = 64
    Top = 184
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46174d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46204d
      end>
    object qryLoadJobsMoved: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'Moved'
    end
    object qryLoadJobsMFGMoved: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'MovedShopHours'
    end
    object qryLoadJobsMovedAmount: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'MovedAmount'
    end
    object qryLoadJobsMovedHours: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'MovedHours'
    end
    object qryLoadJobsNewWeekDay: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'MovedWeekDay'
    end
    object qryLoadJobsMovedUpdated: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'MovedUpdated'
    end
    object qryLoadJobsJobID: TFMTBCDField
      AutoGenerateValue = arAutoInc
      FieldName = 'JobID'
      Origin = 'JobID'
      ProviderFlags = [pfInWhere]
      ReadOnly = True
      Precision = 19
      Size = 0
    end
    object qryLoadJobsMfg_Start: TSQLTimeStampField
      FieldName = 'Mfg_Start'
      Origin = 'Mfg_Start'
    end
    object qryLoadJobsNewMfgStart: TSQLTimeStampField
      FieldName = 'NewMfgStart'
      Origin = 'NewMfgStart'
    end
    object qryLoadJobsWeekDay: TWideStringField
      FieldName = 'WeekDay'
      Origin = 'WeekDay'
      ReadOnly = True
      Size = 35
    end
    object qryLoadJobsJobNum: TFloatField
      FieldName = 'JobNum'
      Origin = 'JobNum'
      Required = True
    end
    object qryLoadJobsPart: TWideStringField
      FieldName = 'Part'
      Origin = 'Part'
      Required = True
      Size = 10
    end
    object qryLoadJobsOrders: TWideStringField
      FieldName = 'Orders'
      Origin = 'Orders'
      Size = 50
    end
    object qryLoadJobsContractor: TWideStringField
      FieldName = 'Contractor'
      Origin = 'Contractor'
      Size = 50
    end
    object qryLoadJobsJob_Name: TWideStringField
      FieldName = 'Job_Name'
      Origin = 'Job_Name'
      Size = 125
    end
    object qryLoadJobsProductionOrCustom: TStringField
      FieldName = 'ProductionOrCustom'
      Origin = 'ProductionOrCustom'
      ReadOnly = True
      Required = True
      Size = 10
    end
    object qryLoadJobsSales_Initial: TWideStringField
      FieldName = 'Sales_Initial'
      Origin = 'Sales_Initial'
      Size = 10
    end
    object qryLoadJobsSite_Ready_Date: TSQLTimeStampField
      FieldName = 'Site_Ready_Date'
      Origin = 'Site_Ready_Date'
    end
    object qryLoadJobsFinalized_Sales_Amount: TCurrencyField
      FieldName = 'Finalized_Sales_Amount'
      Origin = 'Finalized_Sales_Amount'
    end
    object qryLoadJobsLF_Size_Final: TFloatField
      FieldName = 'LF_Size_Final'
      Origin = 'LF_Size_Final'
    end
    object qryLoadJobsCommitted_Delivery_Date: TSQLTimeStampField
      FieldName = 'Committed_Delivery_Date'
      Origin = 'Committed_Delivery_Date'
    end
    object qryLoadJobsStorageToCommit: TFloatField
      FieldName = 'StorageToCommit'
      Origin = 'StorageToCommit'
      ReadOnly = True
    end
    object qryLoadJobsEarliestMfgStart: TSQLTimeStampField
      FieldName = 'EarliestMfgStart'
      Origin = 'EarliestMfgStart'
      ReadOnly = True
    end
    object qryLoadJobsDaysBetween_CommitSite: TIntegerField
      FieldName = 'DaysBetween_CommitSite'
      Origin = 'DaysBetween_CommitSite'
      ReadOnly = True
    end
    object qryLoadJobsMfgShopHours: TFloatField
      FieldName = 'MfgShopHours'
      Origin = 'MfgShopHours'
      ReadOnly = True
    end
    object qryLoadJobsCalcMFGShopHours: TFloatField
      FieldName = 'CalcMFGShopHours'
      Origin = 'CalcMFGShopHours'
      ReadOnly = True
    end
    object qryLoadJobsProjectName: TStringField
      FieldName = 'ProjectName'
      Origin = 'ProjectName'
      Size = 150
    end
    object qryLoadJobsSpecHome: TStringField
      FieldName = 'SpecHome'
      Origin = 'SpecHome'
      Size = 100
    end
    object qryLoadJobsCalcSelectionStatus: TWideStringField
      FieldName = 'CalcSelectionStatus'
      Origin = 'CalcSelectionStatus'
      ReadOnly = True
      Size = 50
    end
    object qryLoadJobsMfgStartUpdated: TIntegerField
      FieldName = 'MfgStartUpdated'
      Origin = 'MfgStartUpdated'
    end
    object qryLoadJobsCalcAndMfgShopHours: TFloatField
      FieldName = 'CalcAndMfgShopHours'
      Origin = 'CalcAndMfgShopHours'
      ReadOnly = True
    end
    object qryLoadJobsPlanned_Install_Date: TSQLTimeStampField
      FieldName = 'Planned_Install_Date'
      Origin = 'Planned_Install_Date'
    end
    object qryLoadJobsServices: TWideStringField
      FieldName = 'Services'
      Origin = 'Services'
      Size = 50
    end
    object qryLoadJobsCommitted_Delivery_Qualifier: TWideStringField
      FieldName = 'Committed_Delivery_Qualifier'
      Origin = 'Committed_Delivery_Qualifier'
      Size = 150
    end
    object qryLoadJobsManufHoursStage: TStringField
      FieldName = 'ManufHoursStage'
      Origin = 'ManufHoursStage'
      ReadOnly = True
      Size = 19
    end
    object qryLoadJobsChangedMfgStart: TSQLTimeStampField
      FieldName = 'ChangedMfgStart'
      Origin = 'ChangedMfgStart'
      ProviderFlags = []
    end
    object qryLoadJobspd_Release: TIntegerField
      FieldName = 'pd_Release'
      Origin = 'pd_Release'
    end
    object qryLoadJobsLot_Num: TWideStringField
      FieldName = 'Lot_Num'
      Origin = 'Lot_Num'
      Size = 50
    end
    object qryLoadJobspd_BuildSequence: TFloatField
      FieldName = 'pd_BuildSequence'
      Origin = 'pd_BuildSequence'
    end
    object qryLoadJobsBuildingNumber: TStringField
      FieldName = 'BuildingNumber'
      Origin = 'BuildingNumber'
      Size = 50
    end
    object qryLoadJobsSelectionsReceived: TSQLTimeStampField
      FieldName = 'SelectionsReceived'
      Origin = 'SelectionsReceived'
    end
    object qryLoadJobsSelectionsComplete: TSQLTimeStampField
      FieldName = 'SelectionsComplete'
      Origin = 'SelectionsComplete'
    end
    object qryLoadJobsWeeksSelectReady: TIntegerField
      FieldName = 'WeeksSelectReady'
      Origin = 'WeeksSelectReady'
      ReadOnly = True
    end
    object qryLoadJobsCommittedWeekDay: TWideStringField
      FieldName = 'CommittedWeekDay'
      Origin = 'CommittedWeekDay'
      ReadOnly = True
      Size = 35
    end
    object qryLoadJobsNewCommittedDeliveryDate: TDateTimeField
      FieldKind = fkInternalCalc
      FieldName = 'NewCommittedDeliveryDate'
    end
    object qryLoadJobsNewDaysFromSiteToCommitt: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'NewDaysFromSiteToCommitt'
    end
    object qryLoadJobsNotes: TStringField
      FieldName = 'Notes'
      Origin = 'Notes'
      ProviderFlags = []
      Size = 500
    end
    object qryLoadJobsMovedCommittedWeekDay: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'MovedCommittedWeekDay'
    end
    object qryLoadJobsApproved: TBooleanField
      FieldName = 'Approved'
      Origin = 'Approved'
      ProviderFlags = []
    end
    object qryLoadJobsGreen_Folder_Completed: TSQLTimeStampField
      FieldName = 'Green_Folder_Completed'
      Origin = 'Green_Folder_Completed'
    end
    object qryLoadJobsFinalized_Sales: TSQLTimeStampField
      FieldName = 'Finalized_Sales'
      Origin = 'Finalized_Sales'
    end
  end
  object pmPeriod: TPopupMenu
    Left = 552
    Top = 186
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
  object imgSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 8913552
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
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdLoadJobs
    PopupMenus = <>
    Left = 656
    Top = 193
  end
  object updChangeLog: TFDCommand
    Connection = dmBalanceLoadJobs.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @LOGGEDBY VARCHAR(50) = :UserID'
      'DECLARE @MFGSTARTDATE DATETIME = :MfgStartDate'
      'DECLARE @NEWMFGSTARTDATE DATETIME = :NewMfgStartDate'
      'DECLARE @NOTES VARCHAR(500) = :Notes'
      'DECLARE @APPROVED BIT = :Approved'
      ''
      ''
      
        '--INSERT INTO Changelog_NewMfgStartDate (JobID,LoggedDate,Logged' +
        'By,MfgStartDate,NewMfgStartDate, Notes, Approved)'
      
        '--VALUES (@JOBID,GETDATE(),@LOGGEDBY,@MFGSTARTDATE,@NEWMFGSTARTD' +
        'ATE,@NOTES,@APPROVED)'
      ''
      ';WITH periodsales AS ('
      #9'SELECT '
      #9#9' @JOBID AS JobID'
      #9#9',@LOGGEDBY AS LoggedBy'
      #9#9',@MFGSTARTDATE AS MfgStartDate'
      #9#9',@NEWMFGSTARTDATE AS NewMfgStartDate'
      #9#9',@NOTES AS Notes'
      #9#9',@APPROVED AS Approved)'
      ''
      ' MERGE Changelog_NewMfgStartDate su'
      ' USING periodsales sa'
      
        #9'ON su.JobID = sa.JobID AND su.NewMfgStartDate = sa.NewMfgStartD' +
        'ate'
      ' WHEN MATCHED '
      #9'THEN UPDATE SET su.Notes = sa.Notes, su.Approved = sa.Approved'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (JobID,   LoggedDate,LoggedBy   ,MfgStartDate   ,NewMfgS' +
        'tartDate   ,Notes   ,Approved)'
      
        #9'VALUES (sa.JobID,GETDATE(), sa.LoggedBy,sa.MfgStartDate,sa.NewM' +
        'fgStartDate,sa.Notes,sa.Approved);')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MFGSTARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NEWMFGSTARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NOTES'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'APPROVED'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
    Left = 64
    Top = 312
  end
  object ActionList1: TActionList
    Images = dmBalanceLoadJobs.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 328
    Top = 200
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
  end
  object qryGetWorkDays: TFDQuery
    Connection = dmBalanceLoadJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT (COUNT(ID) - 1) AS WorkDays'
      'FROM Calendar'
      
        'WHERE CAST(CalendarDays AS DATE) BETWEEN CAST(@STARTDATE AS DATE' +
        ') AND CAST(@ENDDATE AS DATE)'
      #9'AND OfficeWorkdays = '#39'Workday'#39
      '')
    Left = 200
    Top = 416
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
  object qryWorkingDate: TFDQuery
    Connection = dmBalanceLoadJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @DAYS INT =  :Days'
      'DECLARE @ENDDATE DATETIME '
      ''
      'SET @ENDDATE = DATEADD(mm,1,@STARTDATE)'
      ''
      ';WITH Dates (CalendarDays, ID) AS'
      
        #9'(SELECT CalendarDays, ROW_NUMBER() OVER(ORDER BY CalendarDays) ' +
        'AS ID'
      #9'FROM Calendar'
      
        #9'WHERE CAST(CalendarDays AS DATE) BETWEEN CAST(@STARTDATE AS DAT' +
        'E) AND CAST(@ENDDATE AS DATE)'
      #9#9'AND OfficeWorkdays = '#39'Workday'#39')'
      ''
      'SELECT TOP 1 CalendarDays'
      'FROM Dates'
      'WHERE ID <= @DAYS + 1'
      'ORDER BY ID DESC')
    Left = 80
    Top = 416
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DAYS'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object pmReset: TPopupMenu
    Left = 576
    Top = 376
    object Reset1: TMenuItem
      Caption = 'Reset'
      OnClick = Reset1Click
    end
  end
end
