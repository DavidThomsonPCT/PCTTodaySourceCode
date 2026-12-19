inherited frmInstallSchedule: TfrmInstallSchedule
  Left = 1962
  Top = 10
  Caption = 'Install Schedule'
  ClientHeight = 772
  ClientWidth = 1741
  Menu = JvMainMenu1
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 753
    Width = 1741
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1741
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 1
    Properties.Tabs.Strings = (
      'Services Timeline'
      'Install Schedule'
      'Install Workorders'
      'Mfg Workorders'
      'Install Hours'
      'CS Tech Hours'
      'Install Quantities'
      'Site Measure and Inspections')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1741
    ClientRectTop = 24
  end
  object grdSchedule: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1741
    Height = 688
    Align = alClient
    TabOrder = 3
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    object gvInstall: TcxGridDBTableView
      OnCellDblClick = gvInstallCellDblClick
      OnEditing = gvInstallEditing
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
          Column = gvInstalllf_size_final
        end
        item
          Format = '$0,'
          Kind = skSum
          Position = spFooter
          FieldName = 'Finalized_Sales_Amount'
          Column = gvInstallFinalized_Sales_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvInstalljobnum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = gvInstalllf_size_final
        end
        item
          Format = '$0,'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = gvInstallFinalized_Sales_Amount
        end>
      DataController.OnCompare = gvInstallDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterAutoHeight = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmInstallSchedule.styOddRow
      OnCustomDrawColumnHeader = gvInstallCustomDrawColumnHeader
      object gvInstallID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvInstallJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 50
      end
      object gvInstalljobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'jobnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 60
      end
      object gvInstallpart: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 43
      end
      object gvInstallwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvInstallwonumGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 43
      end
      object gvInstallSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 44
      end
      object gvInstallcontractor: TcxGridDBColumn
        Caption = 'Contractor'
        DataBinding.FieldName = 'contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvInstalljob_name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'job_name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 103
      end
      object gvInstallCADTool: TcxGridDBColumn
        Caption = 'CAD Tool'
        DataBinding.FieldName = 'CADTool'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvInstallMarketingName: TcxGridDBColumn
        Caption = 'Project Marketing Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object gvInstallOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvInstallSuitePOBox: TcxGridDBColumn
        Caption = 'Suite / POBox'
        DataBinding.FieldName = 'SuitePOBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvInstallpd_Plan: TcxGridDBColumn
        Caption = 'Plan / Elevation'
        DataBinding.FieldName = 'pd_Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvInstallStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvInstallStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvInstalljob_location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'job_location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvInstallMiles_From_Shop: TcxGridDBColumn
        Caption = 'Miles From Shop'
        DataBinding.FieldName = 'Miles_From_Shop'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvInstallMfg_Start: TcxGridDBColumn
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvInstallWood_Type_Final: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvInstallFinish_type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvInstallPreWalk_Complete: TcxGridDBColumn
        Caption = 'Pre-Walk Complete'
        DataBinding.FieldName = 'PreWalk_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvInstallJobSiteClosed: TcxGridDBColumn
        Caption = 'Job Shut-down'
        DataBinding.FieldName = 'JobSiteClosed'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
          end
          item
            Description = 'No'
            Value = False
          end
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvInstallJobSiteClosedStylesGetContentStyle
        Width = 70
      end
      object gvInstallClosureLoggedInDate: TcxGridDBColumn
        Caption = 'Closure Logged In Date'
        DataBinding.FieldName = 'ClosureLoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvInstallClosureLoggedInBy: TcxGridDBColumn
        Caption = 'Closure Logged In By'
        DataBinding.FieldName = 'ClosureLoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallClosureComments: TcxGridDBColumn
        Caption = 'Closure Comments'
        DataBinding.FieldName = 'ClosureComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvInstallClosurePriority: TcxGridDBColumn
        Caption = 'Closure Priority'
        DataBinding.FieldName = 'ClosurePriority'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          '1'
          '2'
          '3')
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallplanned_install_date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'planned_install_date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnNow, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.WeekNumbers = True
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 63
      end
      object gvInstallTotalEstTime: TcxGridDBColumn
        Caption = 'Total Est. Time'
        DataBinding.FieldName = 'TotalEstTime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvInstallInstallCrew: TcxGridDBColumn
        Caption = 'Install Crew'
        DataBinding.FieldName = 'InstallCrew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 66
      end
      object gvInstallOrig_InstallCrew: TcxGridDBColumn
        Caption = 'Original Install Crew'
        DataBinding.FieldName = 'Orig_InstallCrew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvInstallCommitted_CabInstall: TcxGridDBColumn
        Caption = 'Committed Install Complete'
        DataBinding.FieldName = 'Committed_CabInstall'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 63
      end
      object gvInstallTotalInstallHours: TcxGridDBColumn
        Caption = 'Install Hours'
        DataBinding.FieldName = 'TotalInstallHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallActualInstallHours: TcxGridDBColumn
        Caption = 'Actual Install Hours'
        DataBinding.FieldName = 'ActualInstallHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstalllf_size_final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'lf_size_final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvInstallEnvironment: TcxGridDBColumn
        DataBinding.FieldName = 'Environment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvInstallConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvInstallInstallComments: TcxGridDBColumn
        Caption = 'Install Comments'
        DataBinding.FieldName = 'InstallComments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvInstallSpecial_Instructions: TcxGridDBColumn
        Caption = 'Special Instructions'
        DataBinding.FieldName = 'Special_Instructions'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvInstallProjectSuper: TcxGridDBColumn
        Caption = 'Project Super'
        DataBinding.FieldName = 'ProjectSuper'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object gvInstallOfficePhone: TcxGridDBColumn
        Caption = 'Office Phone'
        DataBinding.FieldName = 'OfficePhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object gvInstallCellPhone: TcxGridDBColumn
        Caption = 'Cell Phone'
        DataBinding.FieldName = 'CellPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 98
      end
      object gvInstallRegion: TcxGridDBColumn
        DataBinding.FieldName = 'Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvInstallRegionGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvInstallsales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvInstallDelivery_Complete: TcxGridDBColumn
        Caption = 'Delivery Complete 100%'
        DataBinding.FieldName = 'Delivery_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallClosed_by_Delivery: TcxGridDBColumn
        Caption = 'Delivery Complete'
        DataBinding.FieldName = 'Closed_by_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallCabInstall_Complete: TcxGridDBColumn
        Caption = 'Install Complete 100%'
        DataBinding.FieldName = 'CabInstall_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvInstallCabInstall_CompleteStylesGetContentStyle
        Width = 55
      end
      object gvInstallInstallScorecardDate: TcxGridDBColumn
        Caption = 'Install Scorecard'
        DataBinding.FieldName = 'InstallScorecardDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallCabInstall_Missing_Items: TcxGridDBColumn
        Caption = 'Install # of Missing Items'
        DataBinding.FieldName = 'CabInstall_Missing_Items'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvInstallCabInstall_Missing_Comments: TcxGridDBColumn
        Caption = 'Missing Items Description'
        DataBinding.FieldName = 'CabInstall_Missing_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 180
      end
      object gvInstallCabPL_Missing_Comments: TcxGridDBColumn
        Caption = 'Delivery PL Missing Comments'
        DataBinding.FieldName = 'CabPL_Missing_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 180
      end
      object gvInstallPunch_Mfg_Complete: TcxGridDBColumn
        Caption = 'Mfg PL Complete'
        DataBinding.FieldName = 'Punch_Mfg_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvInstallPunch_Mfg_CompleteDate: TcxGridDBColumn
        Caption = 'Mfg PL Complete Date'
        DataBinding.FieldName = 'Punch_Mfg_CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallPunch_Del_Complete: TcxGridDBColumn
        Caption = 'Del PL Complete'
        DataBinding.FieldName = 'Punch_Del_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvInstallPunch_Del_CompleteDate: TcxGridDBColumn
        Caption = 'Del PL Complete Date'
        DataBinding.FieldName = 'Punch_Del_CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallPunch_Del_MissingItems: TcxGridDBColumn
        Caption = 'Del PL # of Missing Items'
        DataBinding.FieldName = 'Punch_Del_MissingItems'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvInstallPunch_Del_MissingComments: TcxGridDBColumn
        Caption = 'Del PL Missing Items Description'
        DataBinding.FieldName = 'Punch_Del_MissingComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvInstallMasterSchedule_Comment: TcxGridDBColumn
        Caption = 'Master Schedule Comment'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvInstallTrim_Hours: TcxGridDBColumn
        Caption = 'Trim Hours'
        DataBinding.FieldName = 'Trim_Hours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallScribe_Hours: TcxGridDBColumn
        Caption = 'Scribe Fit Hours'
        DataBinding.FieldName = 'Scribe_Hours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallWoodTop_Hours: TcxGridDBColumn
        Caption = 'Wood Top Hours'
        DataBinding.FieldName = 'WoodTop_Hours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallMisc_Hours: TcxGridDBColumn
        Caption = 'Misc Task Hours'
        DataBinding.FieldName = 'Misc_Hours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallInstall2_Hours: TcxGridDBColumn
        Caption = '2nd Install Hours'
        DataBinding.FieldName = 'Install2_Hours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallCommitted_Delivery_Qualifier: TcxGridDBColumn
        Caption = 'Committed Delivery Qualifier'
        DataBinding.FieldName = 'Committed_Delivery_Qualifier'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvInstallplanned_install_Date_byWeek: TcxGridDBColumn
        Tag = 1
        Caption = 'Planned Install Week'
        DataBinding.FieldName = 'planned_install_Date_byWeek'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
      end
      object gvInstallcommitted_Install_byWeek: TcxGridDBColumn
        Tag = 1
        Caption = 'Committed Install Complete By Week'
        DataBinding.FieldName = 'Committed_Install_ByWeek'
        Visible = False
      end
      object gvInstallInstalled: TcxGridDBColumn
        DataBinding.FieldName = 'Installed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvInstallFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvInstallFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 88
      end
      object gvInstalldelivery_comments: TcxGridDBColumn
        Caption = 'Delivery Comments'
        DataBinding.FieldName = 'delivery_comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvInstallJobSiteComments: TcxGridDBColumn
        Caption = 'Job Site Comments'
        DataBinding.FieldName = 'JobSiteComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvInstallDriver: TcxGridDBColumn
        DataBinding.FieldName = 'Driver'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvInstallShipped: TcxGridDBColumn
        Caption = 'Delivery Date'
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallPercent_Complete_of_Job: TcxGridDBColumn
        Caption = '% Mfg Complete'
        DataBinding.FieldName = 'Percent_Complete_of_Job'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallShipped_Complete: TcxGridDBColumn
        Caption = 'Mfg Complete 100%'
        DataBinding.FieldName = 'Shipped_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvInstallClosed_by_Mfg: TcxGridDBColumn
        Caption = 'Mfg Complete'
        DataBinding.FieldName = 'Closed_by_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallMissing_Items: TcxGridDBColumn
        Caption = 'Mfg/Del # of Missing Items'
        DataBinding.FieldName = 'Missing_Items'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallMissing_Comments: TcxGridDBColumn
        Caption = 'Mfg/Del Missing Items Description'
        DataBinding.FieldName = 'Missing_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvInstallMissing_LoggedInBy: TcxGridDBColumn
        Caption = 'Mfg Missing Logged In By'
        DataBinding.FieldName = 'Missing_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallMissing_LoggedInDate: TcxGridDBColumn
        Caption = 'Mfg Missing Logged In Date'
        DataBinding.FieldName = 'Missing_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallPercent_Complete_Delivery: TcxGridDBColumn
        Caption = '% Delivery Complete'
        DataBinding.FieldName = 'Percent_Complete_Delivery'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallDelivery_Missing_LoggedInBy: TcxGridDBColumn
        Caption = 'Delivery Missing Logged In By'
        DataBinding.FieldName = 'Delivery_Missing_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallDelivery_Missing_LoggedInDate: TcxGridDBColumn
        Caption = 'Delivery Missing Logged In Date'
        DataBinding.FieldName = 'Delivery_Missing_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallPercent_Complete_CabInstall: TcxGridDBColumn
        Caption = '% Install Complete'
        DataBinding.FieldName = 'Percent_Complete_CabInstall'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallCabInstall_Missing_Reasons: TcxGridDBColumn
        Caption = 'Install Missing Items Reason'
        DataBinding.FieldName = 'CabInstall_Missing_Reasons'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvInstallPunchMfg_SalesCheck: TcxGridDBColumn
        Caption = 'Sales'
        DataBinding.FieldName = 'PunchMfg_SalesCheck'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvInstallMissing_SubDept: TcxGridDBColumn
        Caption = 'Sub: Sales'
        DataBinding.FieldName = 'Missing_SubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvInstallPunchMfg_OSCheck: TcxGridDBColumn
        Caption = 'OS'
        DataBinding.FieldName = 'PunchMfg_OSCheck'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvInstallMissing_SubDept_OS: TcxGridDBColumn
        Caption = 'Sub: OS'
        DataBinding.FieldName = 'Missing_SubDept_OS'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvInstallPunchMfg_MfgCheck: TcxGridDBColumn
        Caption = 'Mfg'
        DataBinding.FieldName = 'PunchMfg_MfgCheck'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvInstallMissing_SubDept_Mfg: TcxGridDBColumn
        Caption = 'Sub: Mfg'
        DataBinding.FieldName = 'Missing_SubDept_Mfg'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvInstallCabInstall_Missing_LoggedInBy: TcxGridDBColumn
        Caption = 'Scorecard Logged In By'
        DataBinding.FieldName = 'CabInstall_Missing_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvInstallCabInstall_Missing_LoggedInDate: TcxGridDBColumn
        Caption = 'Scorecard Logged In Date'
        DataBinding.FieldName = 'CabInstall_Missing_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvInstallCabInstall_Missing_LoggedInDateStylesGetContentStyle
        Width = 55
      end
      object gvInstallPunch_Del_CommitDate: TcxGridDBColumn
        Caption = 'Del PL Commit'
        DataBinding.FieldName = 'Punch_Del_CommitDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallPunch_Del_MissingReasons: TcxGridDBColumn
        Caption = 'Del PL Missing Items Reason'
        DataBinding.FieldName = 'Punch_Del_MissingReasons'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvInstallPunch_Del_LoggedInBy: TcxGridDBColumn
        Caption = 'Del PL Logged In By'
        DataBinding.FieldName = 'Punch_Del_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvInstallPunch_Del_LoggedInDate: TcxGridDBColumn
        Caption = 'Del PL Logged In Date'
        DataBinding.FieldName = 'Punch_Del_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvInstallPunch_Inst_CommitDate: TcxGridDBColumn
        Caption = 'Inst PL Commit'
        DataBinding.FieldName = 'Punch_Inst_CommitDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallPunch_Inst_Complete: TcxGridDBColumn
        Caption = 'Inst PL Complete'
        DataBinding.FieldName = 'Punch_Inst_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvInstallPunch_Inst_CompleteStylesGetContentStyle
        Width = 50
      end
      object gvInstallPunch_Inst_CompleteDate: TcxGridDBColumn
        Caption = 'Inst PL Complete Date'
        DataBinding.FieldName = 'Punch_Inst_CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallPunch_Inst_MissingItems: TcxGridDBColumn
        Caption = 'Inst PL # of Missing Items'
        DataBinding.FieldName = 'Punch_Inst_MissingItems'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvInstallPunch_Inst_MissingComments: TcxGridDBColumn
        Caption = 'Inst PL Missing Items Description'
        DataBinding.FieldName = 'Punch_Inst_MissingComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvInstallPunch_Inst_MissingReasons: TcxGridDBColumn
        Caption = 'Inst PL Missing Items Reason'
        DataBinding.FieldName = 'Punch_Inst_MissingReasons'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvInstallPunch_Inst_LoggedInBy: TcxGridDBColumn
        Caption = 'Inst PL Logged In By'
        DataBinding.FieldName = 'Punch_Inst_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvInstallPunch_Inst_LoggedInDate: TcxGridDBColumn
        Caption = 'Inst PL Logged In Date'
        DataBinding.FieldName = 'Punch_Inst_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvInstallLinkToScore: TcxGridDBColumn
        Caption = 'Link To Docs'
        DataBinding.FieldName = 'LinkToScore'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        OnGetDisplayText = gvInstallLinkToScoreGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvInstallCompleted: TcxGridDBColumn
        Caption = 'WO Mfg Complete'
        DataBinding.FieldName = 'Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallWO_Delivery_Complete: TcxGridDBColumn
        Caption = 'WO Delivery Complete'
        DataBinding.FieldName = 'WO_Delivery_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallpd_DaysStartCommit: TcxGridDBColumn
        Caption = 'Days Between Start & Commit'
        DataBinding.FieldName = 'pd_DaysStartCommit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvInstallGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Completed'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object gvHours: TcxGridDBTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      OnEditing = gvHoursEditing
      OnEditKeyDown = gvHoursEditKeyDown
      OnFocusedItemChanged = gvHoursFocusedItemChanged
      DataController.DataSource = dsHours
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvHoursEmployeeName
        end
        item
          Format = '0.00 hrs'
          Kind = skSum
          Position = spFooter
          Column = gvHoursTotalHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvHoursEmployeeName
        end
        item
          Format = '0.00 hrs'
          Kind = skSum
          Column = gvHoursTotalHours
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add new task hours'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.HeaderHeight = 32
      OptionsView.Indicator = True
      Styles.ContentOdd = dmInstallSchedule.styOddRow
      OnCustomDrawColumnHeader = gvHoursCustomDrawColumnHeader
      object gvHoursID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvHoursEmployeeName: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'EmployeeName'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object gvHoursTrainingDate: TcxGridDBColumn
        Caption = 'Task Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvHoursTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'TotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmInstallSchedule.cxStyle1
        Width = 65
      end
      object gvHoursJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvHoursPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvHoursInstall: TcxGridDBColumn
        DataBinding.FieldName = 'Install'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvHoursPunchList: TcxGridDBColumn
        Caption = 'Punch List'
        DataBinding.FieldName = 'PunchList'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvHoursPreWalk: TcxGridDBColumn
        Caption = 'Pre-Walk'
        DataBinding.FieldName = 'PreWalk'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvHoursTravel: TcxGridDBColumn
        DataBinding.FieldName = 'Travel'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvHoursTouchUpDetail: TcxGridDBColumn
        Caption = 'Touch Up & Detail'
        DataBinding.FieldName = 'TouchUpDetail'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvHoursOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvHoursSafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvHoursTraining: TcxGridDBColumn
        DataBinding.FieldName = 'Training'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvHoursAbsent: TcxGridDBColumn
        DataBinding.FieldName = 'Absent'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvHoursComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
    end
    object gvWOscorecard: TcxGridDBTableView
      OnEditing = gvInstallEditing
      DataController.DataSource = dsWOscorecard
      DataController.KeyFieldNames = 'ID'
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterAutoHeight = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmInstallSchedule.styOddRow
      OnCustomDrawColumnHeader = gvInstallCustomDrawColumnHeader
      object gvWOscorecardID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWOscorecardJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWOscorecardJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvWOscorecardPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvWOscorecardType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWOscorecardwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvWOscorecardJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvWOscorecardWood_Type_Final: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWOscorecardFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWOscorecardConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWOscorecardInstallCrew: TcxGridDBColumn
        Caption = 'Crew'
        DataBinding.FieldName = 'InstallCrew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWOscorecardCommitted_CabInstall: TcxGridDBColumn
        Caption = 'Committed Install Complete'
        DataBinding.FieldName = 'Committed_CabInstall'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWOscorecardInstallScorecardDate: TcxGridDBColumn
        Caption = 'Install Scorecard'
        DataBinding.FieldName = 'InstallScorecardDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWOscorecardCabInstall_Complete: TcxGridDBColumn
        Caption = 'Install Complete 100%'
        DataBinding.FieldName = 'CabInstall_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWOscorecardCabInstall_Missing_Items: TcxGridDBColumn
        Caption = '# of Missing Items'
        DataBinding.FieldName = 'MissingItems'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWOscorecardCabInstall_Missing_Details: TcxGridDBColumn
        Caption = 'Missing Items Description'
        DataBinding.FieldName = 'MissingComments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvWOscorecardMissingReasons: TcxGridDBColumn
        Caption = 'Missed Reasons'
        DataBinding.FieldName = 'MissingReasons'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvWOscorecard_Commitdate: TcxGridDBColumn
        Caption = 'Committed Complete Date'
        DataBinding.FieldName = 'CommitDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWOscorecard_Complete: TcxGridDBColumn
        Caption = 'Complete 100%'
        DataBinding.FieldName = 'Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWOscorecard_CompleteDate: TcxGridDBColumn
        Caption = 'Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWOscorecard_LoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWOscorecard_LoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object gvCSHours: TcxGridDBTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      OnEditing = gvCSHoursEditing
      OnEditKeyDown = gvCSHoursEditKeyDown
      OnFocusedItemChanged = gvCSHoursFocusedItemChanged
      DataController.DataSource = dsCSHours
      DataController.KeyFieldNames = 'ID'
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add new task hours'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmInstallSchedule.styOddRow
      OnCustomDrawColumnHeader = gvHoursCustomDrawColumnHeader
      object gvCSHoursID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCSHoursEmployeeName: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'EmployeeName'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object gvCSHoursTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCSHoursTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'TotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmInstallSchedule.cxStyle1
        Width = 65
      end
      object gvCSHoursWoNum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'WoNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCSHoursTouchUp: TcxGridDBColumn
        Caption = 'Touch-up and Detail'
        DataBinding.FieldName = 'TouchUp'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCSHoursWorkorder: TcxGridDBColumn
        DataBinding.FieldName = 'Workorder'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCSHoursInstall: TcxGridDBColumn
        DataBinding.FieldName = 'Install'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCSHoursShopVisit: TcxGridDBColumn
        Caption = 'Shop Visit'
        DataBinding.FieldName = 'ShopVisit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCSHoursTravel: TcxGridDBColumn
        DataBinding.FieldName = 'Travel'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCSHoursOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCSHoursSafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCSHoursAbsent: TcxGridDBColumn
        DataBinding.FieldName = 'Absent'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvHoursTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCSHoursComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
    end
    object gvInstallQuantities: TcxGridDBTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dsInstallQuantities
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvInstallQuantitiesJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterAutoHeight = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmInstallSchedule.styOddRow
      OnCustomDrawColumnHeader = gvInstallCustomDrawColumnHeader
      object gvInstallQuantitiesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
      end
      object gvInstallQuantitiesJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        Visible = False
      end
      object gvInstallQuantitiesJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
      end
      object gvInstallQuantitiesPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
      end
      object gvInstallQuantitiesContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 119
      end
      object gvInstallQuantitiesJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 119
      end
      object gvInstallQuantitiesStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object gvInstallQuantitiesStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 105
      end
      object gvInstallQuantitiesJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 105
      end
      object gvInstallQuantitiesPreWalk_Complete: TcxGridDBColumn
        Caption = 'PreWalk Complete'
        DataBinding.FieldName = 'PreWalk_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvInstallQuantitiesFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        Visible = False
      end
      object gvInstallQuantitiesCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvInstallQuantitiesPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvInstallQuantitiesInstallCrew: TcxGridDBColumn
        Caption = 'Install Crew'
        DataBinding.FieldName = 'InstallCrew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvInstallQuantitiesCommitted_CabInstall: TcxGridDBColumn
        Caption = 'Committed Install Complete'
        DataBinding.FieldName = 'Committed_CabInstall'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvInstallQuantitiesMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvInstallQuantitiesTotal_Install_Hours: TcxGridDBColumn
        Caption = 'Total Install Hours'
        DataBinding.FieldName = 'Total_Install_Hours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
      end
      object gvInstallQuantitiesTotalInstallHours: TcxGridDBColumn
        DataBinding.FieldName = 'TotalInstallHours'
        Visible = False
      end
      object gvInstallQuantitiesShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvInstallQuantitiesEnvironment: TcxGridDBColumn
        DataBinding.FieldName = 'Environment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 105
      end
      object gvInstallQuantitiesConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object gvInstallQuantitiesInstallComments: TcxGridDBColumn
        Caption = 'Install Comments'
        DataBinding.FieldName = 'InstallComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 126
      end
      object gvInstallQuantitiesSpecialty_Instructions: TcxGridDBColumn
        Caption = 'Special Instructions'
        DataBinding.FieldName = 'Specialty_Instructions'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 126
      end
      object gvInstallQuantitiesProjectSuper: TcxGridDBColumn
        Caption = 'Project Super'
        DataBinding.FieldName = 'ProjectSuper'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 105
      end
      object gvInstallQuantitiesSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
      end
      object gvInstallQuantitiesEng_Dept_Percent: TcxGridDBColumn
        Caption = 'Job Review % Complete'
        DataBinding.FieldName = 'Eng_Dept_Percent'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
      end
      object gvInstallQuantitiesFinal_Dept_Percent: TcxGridDBColumn
        Caption = 'Final Dept %'
        DataBinding.FieldName = 'Final_Dept_Percent'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvInstallQuantitiesMasterSchedule_Comment: TcxGridDBColumn
        Caption = 'Master Schedule Comment'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object tvTimeline: TcxGridDBTableView
      OnDblClick = tvTimelineDblClick
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      OnEditing = tvTimelineEditing
      DataController.DataSource = dsServices
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvTimelineJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvTimelineJobNum
        end>
      DataController.OnCompare = gvInstallDataControllerCompare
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
      Styles.ContentEven = dmInstallSchedule.styOddRow
      OnCustomDrawColumnHeader = tvTimelineCustomDrawColumnHeader
      object tvTimelineID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineServiceStage: TcxGridDBColumn
        Caption = 'Service Stage'
        DataBinding.FieldName = 'ServiceStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvTimelineJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvTimelinePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvTimelineSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvTimelineContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvTimelineProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvTimelineJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvTimelineMarketingName: TcxGridDBColumn
        Caption = 'Project Marketing Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvTimelineLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvTimelinepd_Plan: TcxGridDBColumn
        Caption = 'Plan / Elevation'
        DataBinding.FieldName = 'pd_Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        Width = 58
      end
      object tvTimelineCADTool: TcxGridDBColumn
        Caption = 'CAD Tool'
        DataBinding.FieldName = 'CADTool'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvTimelineStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object tvTimelineStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTimelineOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTimelineJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 94
      end
      object tvTimelinePass: TcxGridDBColumn
        Caption = 'Criteria'
        DataBinding.FieldName = 'Pass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTimelineSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvTimelineLF_Size_Final: TcxGridDBColumn
        Caption = 'Gross FL Size'
        DataBinding.FieldName = 'LF_Size_Final_Gross'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvTimelineTotalEstTime: TcxGridDBColumn
        Caption = 'Total Est. Time'
        DataBinding.FieldName = 'TotalEstTime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineTotalInstallHours: TcxGridDBColumn
        Caption = 'Install Hours'
        DataBinding.FieldName = 'TotalInstallHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvTimelineConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTimelineSite_Measure_ReqDT: TcxGridDBColumn
        Caption = 'Measure Request Date'
        DataBinding.FieldName = 'Site_Measure_ReqDT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineSite_Measure_ReqBy: TcxGridDBColumn
        Caption = 'Measure Request By'
        DataBinding.FieldName = 'Site_Measure_ReqBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineFinal_Field_Measure: TcxGridDBColumn
        Caption = 'Target Measure Scheduled'
        DataBinding.FieldName = 'Final_Field_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTimelineSite_Measure_CompDT: TcxGridDBColumn
        Caption = 'Actual Measure Complete'
        DataBinding.FieldName = 'Site_Measure_CompDT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTimelineFinal_Field_Measure_By: TcxGridDBColumn
        Caption = 'Field Measured By'
        DataBinding.FieldName = 'Final_Field_Measure_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTimelineTarget_Site_Inspect: TcxGridDBColumn
        Caption = 'Target Site Inspection Date'
        DataBinding.FieldName = 'Target_Site_Inspect'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object tvTimelineSite_Inspect_Date: TcxGridDBColumn
        Caption = 'Site Inspection Date'
        DataBinding.FieldName = 'Site_Inspect_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Properties.OnValidate = tvTimelineSite_Inspect_DatePropertiesValidate
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineSite_Inspect_By: TcxGridDBColumn
        Caption = 'Site Inspection By'
        DataBinding.FieldName = 'Site_Inspect_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineInspection_Results: TcxGridDBColumn
        Caption = 'Inspection Results'
        DataBinding.FieldName = 'Inspection_Results'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineSite_Inspect_Notes: TcxGridDBColumn
        Caption = 'Site Inspection Notes'
        DataBinding.FieldName = 'Site_Inspect_Notes'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.ScrollBars = ssVertical
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvTimelineStop: TcxGridDBColumn
        DataBinding.FieldName = 'Stop'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineProjectSuper: TcxGridDBColumn
        Caption = 'Project Super'
        DataBinding.FieldName = 'ProjectSuper'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTimelineOfficePhone: TcxGridDBColumn
        Caption = 'Office Phone'
        DataBinding.FieldName = 'OfficePhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTimelineCellPhone: TcxGridDBColumn
        Caption = 'Cell Phone'
        DataBinding.FieldName = 'CellPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTimelinePlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 72
      end
      object tvTimelineInstallCrew: TcxGridDBColumn
        Caption = 'Install Crew'
        DataBinding.FieldName = 'InstallCrew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTimelinesvc_CompletedBy: TcxGridDBColumn
        Caption = 'Assigned To'
        DataBinding.FieldName = 'svc_CompletedBy'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          '')
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvTimelinesvc_PlanWalkThru: TcxGridDBColumn
        Caption = 'Planned Walk Thru'
        DataBinding.FieldName = 'svc_PlanWalkThru'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvTimelinesvc_PlanWalkThruStylesGetContentStyle
        VisibleForCustomization = False
        Width = 60
      end
      object tvTimelineCalcScheduledPreWalk: TcxGridDBColumn
        Caption = 'Scheduled Pre-Walk'
        DataBinding.FieldName = 'CalcScheduledPreWalk'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvTimelinesvc_PlanWalkThru_AlternateDate: TcxGridDBColumn
        Caption = 'Scheduled Pre-Walk'
        DataBinding.FieldName = 'svc_PlanWalkThru_AlternateDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.InputKind = ikRegExpr
        Properties.ShowTime = False
        Visible = False
        OnGetDisplayText = tvTimelinesvc_PlanWalkThru_AlternateDateGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvTimelinesvc_PlanWalkThru_AlternateDateStylesGetContentStyle
        Styles.Header = dmInstallSchedule.cxGreen
        VisibleForCustomization = False
        Width = 74
      end
      object tvTimelinesvc_PlanWalkThruComp: TcxGridDBColumn
        Caption = 'Pre-Walk Complete'
        DataBinding.FieldName = 'svc_PlanWalkThruComp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmInstallSchedule.cxGreen
        Width = 73
      end
      object tvTimelinesvc_PostWalkThru_AlternateDate: TcxGridDBColumn
        Caption = 'Scheduled Post-Walk'
        DataBinding.FieldName = 'svc_PostWalkThru_AlternateDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        OnGetDisplayText = tvTimelinesvc_PostWalkThru_AlternateDateGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvTimelinesvc_PostWalkThru_AlternateDateStylesGetContentStyle
        Styles.Header = dmInstallSchedule.cxGreen
        Width = 73
      end
      object tvTimelinesvc_PostWalkThruComp: TcxGridDBColumn
        Caption = 'Post-Walk Complete'
        DataBinding.FieldName = 'svc_PostWalkThruComp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmInstallSchedule.cxGreen
        Width = 73
      end
      object tvTimelineCommitted_CabInstall: TcxGridDBColumn
        Caption = 'Committed Install Complete'
        DataBinding.FieldName = 'Committed_CabInstall'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvTimelineCommitted_CabInstallStylesGetContentStyle
        Width = 60
      end
      object tvTimelineInstallScorecardDate: TcxGridDBColumn
        Caption = 'Install Scorecard'
        DataBinding.FieldName = 'InstallScorecardDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelinePunchList: TcxGridDBColumn
        Caption = 'Scheduled Punch List'
        DataBinding.FieldName = 'Punch_Inst_CommitDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        OnGetDisplayText = tvTimelinePunchListGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvTimelinePunchListStylesGetContentStyle
        Width = 60
      end
      object tvTimelinePunchCompleteDate: TcxGridDBColumn
        Caption = 'Punch List Complete'
        DataBinding.FieldName = 'Punch_Inst_CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvTimelinesvc_ReturnTrip: TcxGridDBColumn
        Caption = 'Schedule Return Trip'
        DataBinding.FieldName = 'svc_ReturnTrip'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvTimelinesvc_ReturnTripStylesGetContentStyle
        Styles.Header = dmInstallSchedule.cxGreen
        Width = 60
      end
      object tvTimelinesvc_ReturnTripComp: TcxGridDBColumn
        Caption = 'Return Trip Complete'
        DataBinding.FieldName = 'svc_ReturnTripComp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmInstallSchedule.cxGreen
        Width = 60
      end
      object tvTimelinesvc_TouchUp: TcxGridDBColumn
        Caption = 'Schedule Touch-up'
        DataBinding.FieldName = 'svc_TouchUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvTimelinesvc_TouchUpStylesGetContentStyle
        Styles.Header = dmInstallSchedule.cxGreen
        Width = 60
      end
      object tvTimelinesvc_TouchUpComp: TcxGridDBColumn
        Caption = 'Touch-up Complete'
        DataBinding.FieldName = 'svc_TouchUpComp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmInstallSchedule.cxGreen
        Width = 60
      end
      object tvTimelinesvc_ScheduledTouchUpPostWalk: TcxGridDBColumn
        Caption = 'Scheduled Touch Up Post Walk'
        DataBinding.FieldName = 'svc_ScheduledTouchUpPostWalk'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmInstallSchedule.cxGreen
        Width = 60
      end
      object tvTimelinesvc_TouchUpPostWalkComplete: TcxGridDBColumn
        Caption = 'Touch Up Post Walk Complete'
        DataBinding.FieldName = 'svc_TouchUpPostWalkComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmInstallSchedule.cxGreen
        Width = 60
      end
      object tvTimelineGreenFolderCompleted: TcxGridDBColumn
        Caption = 'Green Folder Completed'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineFinalizedSales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineByWeek: TcxGridDBColumn
        Tag = 1
        Caption = 'Planned Install By Week'
        DataBinding.FieldName = 'Planned_Install_Date_ByWeek'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineEmail: TcxGridDBColumn
        DataBinding.FieldName = 'Email'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTimelineTimeline_Service_Notes: TcxGridDBColumn
        Caption = 'Install Comments'
        DataBinding.FieldName = 'InstallComments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 220
      end
      object tvTimelinePercent_Complete_CabInstall: TcxGridDBColumn
        Caption = 'Cab Install Percent Complete'
        DataBinding.FieldName = 'Percent_Complete_CabInstall'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelinesvc_PostWalkThru: TcxGridDBColumn
        Caption = 'Post Walk Thru'
        DataBinding.FieldName = 'svc_PostWalkThru'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmInstallSchedule.cxGreen
        VisibleForCustomization = False
        Width = 65
      end
      object tvTimelinesvc_PostTouchUp: TcxGridDBColumn
        Caption = 'Target Post Touch-up'
        DataBinding.FieldName = 'svc_PostTouchUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvTimelinesvc_PostTouchUpStylesGetContentStyle
        Styles.Header = dmInstallSchedule.cxGreen
        Width = 60
      end
      object tvTimelineCabInstall_Complete: TcxGridDBColumn
        Caption = 'Install 100% Complete'
        DataBinding.FieldName = 'CabInstall_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTimelineMasterSchedule_Comment: TcxGridDBColumn
        Caption = 'Master Schedule Comment'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvTimelinesvc_PostTouchUpComp: TcxGridDBColumn
        Caption = 'Post Touch-up Complete'
        DataBinding.FieldName = 'svc_PostTouchUpComp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmInstallSchedule.cxGreen
        Width = 60
      end
      object tvTimelinesvc_Stage: TcxGridDBColumn
        Caption = 'Services Stage'
        DataBinding.FieldName = 'svc_Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTimelineForeman: TcxGridDBColumn
        DataBinding.FieldName = 'Foreman'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTimelineFront_Super: TcxGridDBColumn
        Caption = 'Front-end Super'
        DataBinding.FieldName = 'Front_Super'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTimelineFront_Phone: TcxGridDBColumn
        Caption = 'Front-end Super (cell)'
        DataBinding.FieldName = 'Front_Phone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvTimelineMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTimelineSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTimelineLinkToMeasure: TcxGridDBColumn
        Caption = 'Link To Measure'
        DataBinding.FieldName = 'LinkToMeasure'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvTimelineTimeline_Service_Notes1: TcxGridDBColumn
        DataBinding.FieldName = 'Service Timeline Notes'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 220
      end
      object tvTimelineCommittedDeliveryQualifier: TcxGridDBColumn
        Caption = 'Delivery Status'
        DataBinding.FieldName = 'Committed_Delivery_Qualifier'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTimelineFinalTouchUp: TcxGridDBColumn
        Caption = 'Final Touch-Up & Adjustment'
        DataBinding.FieldName = 'FinalTouchUp'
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
        Width = 75
      end
      object tvTimelineKnobsPulls: TcxGridDBColumn
        Caption = 'Knobs & Pulls (Drill & Install)'
        DataBinding.FieldName = 'KnobsPulls'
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
        Width = 75
      end
      object tvTimelineReturnTrip: TcxGridDBColumn
        Caption = 'Return Install Trip'
        DataBinding.FieldName = 'ReturnTrip'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTimelineAppliancePanelMeasure: TcxGridDBColumn
        Caption = 'Integrated App Panel Measure'
        DataBinding.FieldName = 'AppliancePanelMeasure'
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
        Width = 75
      end
      object tvTimelineAppliancePanelInstall: TcxGridDBColumn
        Caption = 'App Panels Installed (On-Site)'
        DataBinding.FieldName = 'AppliancePanelInstall'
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
        Width = 75
      end
      object tvTimelineInstallFinishedFloor: TcxGridDBColumn
        Caption = 'Install on Finished Flooring'
        DataBinding.FieldName = 'InstallFinishedFloor'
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
        Width = 75
      end
      object tvTimelineTrashPickUpRequest: TcxGridDBColumn
        Caption = 'Trash Pick-Up Requested'
        DataBinding.FieldName = 'TrashPickUpRequest'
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
        Width = 75
      end
      object tvTimelineFarmSink: TcxGridDBColumn
        Caption = 'Farmhouse Sink'
        DataBinding.FieldName = 'FarmSink'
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
        Width = 75
      end
      object tvTimelineDaysInServiceStage: TcxGridDBColumn
        Caption = 'Days In Stage'
        DataBinding.FieldName = 'DaysInServiceStage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
    end
    object gvInstallSC: TcxGridDBTableView
      OnDblClick = gvInstallSCDblClick
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      OnEditing = gvInstallSCEditing
      DataController.DataSource = dsUnionInstall
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvInstallSCJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvInstallSCJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterAutoHeight = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmInstallSchedule.styOddRow
      OnCustomDrawColumnHeader = gvInstallSCCustomDrawColumnHeader
      object gvInstallSCID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvInstallSCJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvInstallSCPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvInstallSCSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvInstallSCJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvInstallSCSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvInstallSCStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvInstallSCStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvInstallSCJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvInstallSCInstallCrew: TcxGridDBColumn
        Caption = 'Install Crew'
        DataBinding.FieldName = 'InstallCrew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvInstallSCRegion: TcxGridDBColumn
        DataBinding.FieldName = 'Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvInstallSCDelivery_Comments: TcxGridDBColumn
        Caption = 'Delivery Comments'
        DataBinding.FieldName = 'Delivery_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvInstallSCMasterSchedule_Comment: TcxGridDBColumn
        Caption = 'Master Schedule Comment'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvInstallSCtr_Driver: TcxGridDBColumn
        Caption = 'Driver'
        DataBinding.FieldName = 'tr_Driver'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvInstallSCProjectSuper: TcxGridDBColumn
        Caption = 'Project Super'
        DataBinding.FieldName = 'ProjectSuper'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object gvInstallSCOfficePhone: TcxGridDBColumn
        DataBinding.FieldName = 'OfficePhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object gvInstallSCCellPhone: TcxGridDBColumn
        Caption = 'Cell Phone'
        DataBinding.FieldName = 'CellPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object gvInstallSCCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallSCSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallSCMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallSCPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallSCCommitted_CabInstall: TcxGridDBColumn
        Caption = 'Committed Install Date'
        DataBinding.FieldName = 'Committed_CabInstall'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvInstallSCShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvSchedule: TcxGridLevel
      GridView = gvInstall
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1741
    Height = 41
    Align = alTop
    TabOrder = 1
    DesignSize = (
      1741
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 1536
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      GradientEndColor = 11982554
      Images = dmInstallSchedule.Images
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
        GridLink = grdSchedule
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = PCTResetGrid1Click
        GridLink = grdSchedule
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
        GridLink = grdSchedule
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSchedule
      end
      object ToolButton4: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnReinstate: TToolButton
        Left = 319
        Top = 0
        Hint = 'Reinstate'
        Caption = 'btnReinstate'
        ImageIndex = 13
        ParentShowHint = False
        ShowHint = True
        OnClick = btnReinstateClick
      end
      object btnExport: TToolButton
        Left = 360
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'Export to Excel'
        ImageIndex = 14
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportClick
      end
      object ToolButton7: TToolButton
        Left = 401
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 15
        Style = tbsSeparator
      end
      object btnToggleDataSets: TToolButton
        Left = 409
        Top = 0
        Hint = 'Show All Records'
        Caption = 'Show All Records'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = btnToggleDataSetsClick
      end
      object gbPlannedInstallDays: TGroupBox
        Left = 450
        Top = 0
        Width = 124
        Height = 38
        Align = alLeft
        Color = clBtnFace
        ParentBackground = False
        ParentColor = False
        TabOrder = 2
        object Label6: TLabel
          Left = 9
          Top = 6
          Width = 56
          Height = 26
          Alignment = taRightJustify
          Caption = 'Planned Install Days'
          WordWrap = True
        end
        object edtPlannedInstallDays: TcxCurrencyEdit
          Left = 75
          Top = 9
          EditValue = 21.000000000000000000
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          TabOrder = 0
          OnKeyDown = edtPlannedInstallDaysKeyDown
          Width = 37
        end
      end
      object tbsSeparator1: TToolButton
        Left = 574
        Top = 0
        Width = 8
        Caption = 'tbsSeparator1'
        ImageIndex = 16
        Style = tbsSeparator
      end
      object gbDate: TGroupBox
        Left = 582
        Top = 0
        Width = 398
        Height = 38
        Color = clBtnFace
        ParentBackground = False
        ParentColor = False
        TabOrder = 0
        object Label1: TLabel
          Left = 9
          Top = 15
          Width = 48
          Height = 13
          Alignment = taRightJustify
          Caption = 'Task Date'
          Color = clBtnFace
          ParentColor = False
          Layout = tlCenter
        end
        object Label2: TLabel
          Left = 152
          Top = 15
          Width = 25
          Height = 13
          Alignment = taRightJustify
          Caption = 'Crew'
          Color = clBtnFace
          ParentColor = False
          Layout = tlCenter
        end
        object cbTrainingDate: TcxDateEdit
          Left = 67
          Top = 12
          Properties.OnEditValueChanged = cbTrainingDatePropertiesEditValueChanged
          TabOrder = 0
          OnEnter = cbTrainingDateEnter
          Width = 75
        end
        object cbCrew: TcxComboBox
          Left = 180
          Top = 12
          TabOrder = 1
          OnEnter = cbCrewEnter
          Width = 75
        end
        object btnAddEmployee: TBitBtn
          Left = 317
          Top = -1
          Width = 35
          Height = 37
          Hint = 'Add EMployee'
          Glyph.Data = {
            42080000424D4208000000000000420000002800000020000000200000000100
            1000030000000008000000000000000000000000000000000000007C0000E003
            00001F0000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CDF735E5BDC467C323A22
            FA19DA11B90DB909D90DDA111A1A5B2A1D4F400240024002400240021F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7CFF7B5F57BE32FC11BA0199013B165C1E7C22
            9D26BD2ABD2ADE2EFA093B169C1E5C161D4B4002262F262FC31A40021F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7CFA15DA093C169D26FE32B901FE32DE2EDE2E
            DD2EDD2EBE2EFE32FB09FB0DBD2A9D223E474002AA4BA947052B40025E571F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7CFA159D26BD2ABD2ADE32B901DE36DE32DE32
            DE32DE36DE32FC01B141DD423E4F3E4B5E534002AA47894305274002FD4A1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1A1E7C22BD2ABD2EDE32DE36DE36DE36FE36
            FE3ABD2E9A019A01737A40024002400240024002AA4789430523400240024002
            400240021F7C1F7C1F7C1F7C1F7C7B2E5C1EDE2EDE2EDE32DE36DE3AFE3A1F43
            9D2A78015E16CC2CB57A40026837472F462F4733AA4389436737042305270527
            C31A40021F7C1F7C1F7C1F7C1F7CFC461B12DE32DE32DE36FE3AFE3E3F475C22
            78011F433E0A2060B57A4002EC53CB4BAA47AA47A94389438943894389438947
            262F40021F7C1F7C1F7C1F7C1F7C9E67D905FE36DE36FE36FE3E1F477C267801
            1F475F4BBC01A070B57A4002ED57EC4FCB4FCA47AA43A943AA43AA47AA47AA4B
            262F40021F7C1F7C1F7C1F7C1F7CFF7FFA11BD2EFE36FE3A1F3FDE3A58013F4B
            5F4FBE2E3D0E0379B57A40024002400240024002CB4BAA47472F400240024002
            400240021F7C1F7C1F7C1F7C1F7C1F7C1E4BFB0D1F3FFE3A1F437C22FB117F57
            5F53FB0D1E434579B57A1F7C1D575F535E534002EC4FCB4725274002FF7F1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CFF7BFB119D2A1F433F473F475801FE3E
            5F533801FF77877904751F7C5801DE325E5B4002EC4FCB4B262B40021F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C9F67BA05BD3299017801DA093F4B
            DE36BA051F7CE46CED711F7C7901DD2E3E574002ED57EC53472F40021F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C7F63DB099901FE3A5F4F3F4B
            FC09FF3EF67E006400541F7C9A01BE2A7F5B400240024002400240021F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CDF739D2A79011C0EDF2A
            D229887E647E867E657E0D7FB8093D0EFD423E579F671F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CBF6B9C36286A
            647EA97ECB7ECC7ECB7E887E637E14363F57FF7F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CFE7FC97EA77E
            EC7ECC7EEC7EEC7EEC7EEC7ECB7E657EDA7F1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C527F887EED7E
            ED7EED7EED7EED7EED7EED7EED7EAA7E0E7F1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CFF7F777B877EED7EED7E
            0E7F0E7F0E7F0E7F0E7F0E7FED7EED7E867EFE7F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C78778049AA7E0E7F0E7F
            0F7F2F7F307F307F2F7F0F7F0E7FEE7E887EB87F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C126F6045EC7ECB7A307F
            307F307F517F517F307F307F0F7F0E7F897E757F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CCD6A8049476A203DCC76
            317F517F527F527F517F307F0F7F0E7FA97E747F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C8A66A05180496049686A
            527F527F737F737F527F317F2F7F0F7FA97E757F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C6862005AA051E055814D
            517F737F947F947F747F517F0F7F0F7FA97E987F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C6962005E20622062C051
            4045A14DC251A14D6045404560456045804DBA7F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CAC66005A206220622062
            205E005AE059E059005AE059E055E055A04D34731F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C126FC055406640622062
            205E205E005E005A005AE059E055E055A04D78771F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CDD7FC251406260664062
            2062205E005E005A005AE059E059C0552556FF7F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C7877E451E0556066
            4062205E205E005E005E005AE055C151997B1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CDD7FE455E055
            206240622062205EE055A0510556997B1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CDE7FAF66
            E45180498049C3514A5A356FFF7F1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C}
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
          OnClick = btnAddEmployeeClick
        end
        object btnAdd: TBitBtn
          Left = 277
          Top = -1
          Width = 35
          Height = 38
          Glyph.Data = {
            36100000424D3610000000000000360000002800000020000000200000000100
            2000000000000010000000000000000000000000000000000000FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00846352008463520084634A0084634A0084634A008463
            4A0084634A0084634A0084634A0084634A00845A4A00845A4A00845A4A00845A
            4A00845A4A00845A4A00845A4A00BDA59C000094000000940000009400000094
            000000940000B5A59C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF0084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DE
            CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
            CE00F7DECE00F7DEC600F7DEC600F7EFDE000094000031CE5A0031CE5A0018B5
            310000940000B5A59C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF0084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7
            EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7
            E700FFF7E700FFF7E700FFF7E700FFF7EF000094000052EF94004AEF8C0029C6
            520000940000B5A59C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF0084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7
            EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
            EF00FFFFF700FFFFF700FFFFF700FFFFF7000094000052EF8C004AE7840029C6
            4A0000940000BDA59C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF0084635200FFFFF700FFF7EF00FFF7EF00DEC6B500DEC6
            B500DEC6B500DEC6B500DEC6B500DEC6B500DEC6B500DEC6B500DEC6B500EFDE
            D600009400000094000000940000009400000094000052EF8C004AE7840029C6
            42000094000000940000009400000094000000940000FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF008C635200FFFFF700FFF7EF00FFF7EF00DEC6B500DEC6
            B500DEC6B500DEC6B500DEC6B500DEBDB500DEBDB500DEBDAD00DEBDAD00EFDE
            D6000094000042DE6B0039D65A0031D65A0039D6630052EF84004AE7840039DE
            6B0021C6420029C64A0029C64A0018B5310000940000FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF008C635200FFFFFF00FFF7EF00FFF7EF00DEC6BD00DEC6
            BD00DEC6BD00DEC6B500DEC6B500DEC6B500DEBDB500DEBDB500DEBDAD00EFDE
            D6000094000063FFA5005AF7940052EF8C0052EF8C004AEF84004AE784004AE7
            84004AE784004AE784004AE78C0031CE5A0000940000FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF008C635200FFFFFF00FFFFF700FFFFF700DEC6BD00DEC6
            BD00DEC6BD00DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDB500EFDE
            D600009400006BFFAD0063FF9C005AF79C0052F78C0052EF84004AEF840052EF
            840052EF8C0052EF8C0052EF940031CE5A0000940000FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF008C635200FFFFFF00FFFFF700FFFFF700DEC6BD00DEC6
            BD00DEC6BD00DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500EFDE
            D60000940000009400000094000000940000009400005AF7940052EF8C0039D6
            5A000094000000940000009400000094000000940000FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF008C635200FFFFFF00FFFFF700FFFFF700DEC6C600DEC6
            C600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500EFDE
            DE00EFDED600EFDED600EFDECE00EFDECE000094000063FF9C005AF78C0029CE
            4A0000940000BDA59C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF008C635200FFFFFF00FFFFF700FFFFF700DECEC600DECE
            C600DECEC600DECEC600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBD
            B500DEBDAD00DEBDAD00DEBDAD00EFDECE000094000063FF9C005AF7940031CE
            520000940000BDA59C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF008C635200FFFFFF00FFFFF700FFFFF700DEC6C600DEC6
            C600DEC6C600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBD
            B500DEBDAD00DEBDAD00DEBDAD00EFDECE00009400006BFFAD0063FFA50039D6
            5A0000940000BDA59C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6
            C600DEC6C600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBD
            B500DEBDB500DEBDAD00DEBDAD00EFDECE000094000000940000009400000094
            000000940000BDA59C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6
            C600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBD
            B500DEBDAD00DEBDAD00DEBDAD00EFDED600EFDECE00EFDED600FFFFF700FFFF
            F700FFF7EF00BDA59C00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6
            C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBD
            B500DEBDAD00DEBDAD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFF7EF00FFF7
            EF00F7E7D600845A4A00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            F700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFF7EF00FFF7EF00FFFF
            EF00F7E7D600845A4A00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7
            EF00F7E7DE0084634A00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00946B5A00FFFFFF00FFFFFF00FFFFFF00E7CECE00E7D6
            CE00E7CECE00DECECE00DECECE00DECECE00DECEC600DECEC600DEC6BD00DEC6
            BD00DEC6BD00DEC6B500DEC6B500DEBDAD00DEBDAD00E7C6B500FFF7EF00FFF7
            F700F7E7DE0084635200FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00946B5A00FFFFFF00FFFFFF00FFFFFF00DECECE00DECE
            CE00DECECE00DECEC600DECEC600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6
            B500DEBDB500DEBDAD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFF7EF00FFF7
            F700F7E7D60084634A00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF009C6B5A00FFFFFF00FFFFFF00FFFFFF00DECECE00DECE
            CE00DECECE00DECEC600DECEC600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6
            B500DEBDB500DEBDAD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFFFF700FFFF
            F700F7E7DE0084635200FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7
            EF00EFD6CE008C635200FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00E7DED600DECEC600E7D6CE00DECEC600D6C6BD00CEB5AD00BDA5
            9C0094736300AD8C8400FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00BDA59400A5847300A58C7B00A5846B00A57B6300B58C6300946B
            5200A5847B00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00CEB5AD00C6AD9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C
            7B00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00CEBDB500BDA58C00F7DEBD00F7CE9400C69C6B009C7B7300FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00D6CEC600B58C7300F7D69C00CE9C6B00A5847300FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00D6C6BD00B5946B00CEA56B00A5847300FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            F700FFFFFF00CEBDB500A57B5A00A5847300FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00B5948C00A5847300FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF009C735A009C735A009C735A009C735A009C735A009C73
            5A009C735A009C735A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B
            5A00946B5A00AD948400FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
          TabOrder = 3
          OnClick = btnAddClick
        end
        object btnCrews: TBitBtn
          Left = 358
          Top = -1
          Width = 35
          Height = 37
          Hint = 'Manage Crew Assignments'
          Glyph.Data = {
            36100000424D3610000000000000360000002800000020000000200000000100
            2000000000000010000000000000000000000000000000000000FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000000000000000
            000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF000000000066993300666633006699
            330000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF000000000066993300666633006699
            330000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000000000000000
            000000000000FF00FF00FF00FF00FF00FF000000000066993300666633006699
            330000000000FF00FF00FF00FF00FF00FF000000000000000000000000000000
            000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF000000000066993300666633006699
            330000000000FF00FF00FF00FF00FF00FF000000000066993300666633006699
            330000000000FF00FF00FF00FF00FF00FF000000000066993300666633006699
            330000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF000000000066993300666633006699
            330000000000FF00FF00FF00FF00FF00FF000000000066993300666633006699
            330000000000FF00FF00FF00FF00FF00FF000000000066993300666633006699
            330000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF000000000066993300666633006699
            330000000000FF00FF0000000000000000000000000000000000000000000000
            0000000000000000000000000000FF00FF000000000066993300666633006699
            330000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF000000000066993300666633006699
            330000000000FF00FF0000000000CC99660000000000FFCC9900CC996600CC99
            660000000000CC99660000000000FF00FF000000000066993300666633006699
            330000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF000000000066993300666633006699
            330000000000FF00FF0000000000CC99660000000000FFCC9900CC996600CC99
            660000000000CC99660000000000FF00FF000000000066993300666633006699
            330000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF0000000000000000000000000000000000000000000000
            0000000000000000000000000000CC99660000000000FFCC9900CC996600CC99
            660000000000CC99660000000000000000000000000000000000000000000000
            0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00000000009966990000000000CC66CC00996699009966
            9900000000009966990000000000CC99660000000000FFCC9900CC996600CC99
            660000000000CC99660000000000FF99990000000000FFCCCC00FF999900FF99
            990000000000FF99990000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00000000009966990000000000CC66CC00996699009966
            9900000000009966990000000000CC99660000000000FFCC9900FFCC9900CC99
            660000000000CC99660000000000FF99990000000000FFCCCC00FF999900FF99
            990000000000FF99990000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00000000009966990000000000CC66CC00996699009966
            99000000000099669900FFFFFF00000000000000000000000000000000000000
            0000000000000000000000000000FF99990000000000FFCCCC00FF999900FF99
            990000000000FF99990000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00000000009966990000000000CC66CC00996699009966
            9900000000009966990000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF0000000000FF99990000000000FFCCCC00FF999900FF99
            990000000000FF99990000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00000000009966990000000000CC66CC00CC66CC009966
            9900000000009966990000000000FF00FF00FF00FF0000000000000000000000
            0000FF00FF00FF00FF0000000000FF99990000000000FFCCCC00FFCCCC00FF99
            990000000000FF99990000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00000000000000000000000000000000000000
            00000000000000000000FF00FF00FF00FF000000000099CCFF006699CC006699
            CC0000000000FF00FF00FF00FF00000000000000000000000000000000000000
            00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000CCFFFF0099CCFF006699
            CC0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
            0000FF00FF00FF00FF00FF00FF00FF00FF0000000000CCFFFF00CCFFFF0099CC
            FF0000000000FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
            0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF000000000099CCFF006699CC006699
            CC0000000000FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
            0000FF00FF00FF00FF00FF00FF00FF00FF000000000099CCFF006699CC006699
            CC0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000CCFFFF0099CCFF006699
            CC0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000CCFFFF0099CCFF006699
            CC0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000CCFFFF00CCFFFF0099CC
            FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000CCFFFF00CCFFFF0099CC
            FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
            0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
            0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
          TabOrder = 4
          OnClick = btnCrewsClick
        end
      end
      object gbUpdate: TGroupBox
        Left = 980
        Top = 0
        Width = 404
        Height = 38
        Color = clBtnFace
        ParentBackground = False
        ParentColor = False
        TabOrder = 1
        Visible = False
        object Label3: TLabel
          Left = 9
          Top = 12
          Width = 32
          Height = 13
          Alignment = taRightJustify
          Caption = 'Owner'
          Color = clBtnFace
          ParentColor = False
          Layout = tlCenter
        end
        object Label4: TLabel
          Left = 162
          Top = 12
          Width = 22
          Height = 13
          Alignment = taRightJustify
          Caption = 'Task'
          Color = clBtnFace
          ParentColor = False
          Layout = tlCenter
        end
        object Label5: TLabel
          Left = 301
          Top = 12
          Width = 24
          Height = 13
          Alignment = taRightJustify
          Caption = 'Days'
          Color = clBtnFace
          ParentColor = False
          Layout = tlCenter
        end
        object cbTask: TcxComboBox
          Left = 190
          Top = 9
          Properties.Items.Strings = (
            'Knobs/Pulls'
            'Return Trip'
            'Touchup'
            'Post Touchup')
          TabOrder = 0
          OnEnter = cbCrewEnter
          Width = 100
        end
        object BitBtn2: TBitBtn
          Left = 367
          Top = 1
          Width = 35
          Height = 36
          Glyph.Data = {
            66090000424D660900000000000036000000280000001C0000001C0000000100
            18000000000030090000120B0000120B00000000000000000000FF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FF068F18057A12057A12057A12057A12057A12057A12FF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06A1
            162CBB6606A11606A11606A11606A116057A12FF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06A1162CBB662CBB662CBB662CBB
            662CBB66057A12FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            FF00FFFF00FF06A11606A11606A11606A11606A11606A116068F18FF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            983100FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFC05000F86700983100FF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFC05000F86700C05000C05000983100FF00FFFF00FFFF00FFFF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF068F18057A12057A12057A
            12057A12057A12057A12057A12057A12057A12FF00FFFF00FFFF00FFC05000FF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            FF00FFFF00FFFF00FF06A1162CBB6606A11606A11606A11606A11606A11606A1
            1606A116057A12FF00FFFF00FFFF00FFC05000FF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06A116
            2CBB662CBB662CBB662CBB662CBB662CBB662CBB662CBB66057A12C05000C050
            00C05000C05000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FF06A11606A11606A11606A11606A116
            06A11606A11606A11606A116068F18FF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FF983100FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC05000F8
            6700983100FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFC05000F86700C05000C05000983100FF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            FF00FFFF00FFFF00FF068F18057A12057A12057A12057A12057A12057A12FF00
            FFFF00FFFF00FFC05000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06A116
            2CBB6606A11606A11606A11606A116057A12FF00FFFF00FFFF00FFC05000FF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FF06A1162CBB662CBB662CBB662CBB66
            2CBB66057A12C05000C05000C05000C05000FF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FF06A11606A11606A11606A11606A11606A116068F18FF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0013ABFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FF0013ABFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FF0013AB2743FF0013ABFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            0013AB2743FF0013ABFF00FFFF00FFFF00FFFF00FFFF00FF0013AB2743FF1335
            FB0115CF0013ABFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FF0013AB2743FF1335FB0115CF0013AB
            FF00FFFF00FFFF00FF0013AB2743FF1335FB1335FB1335FB0115CF0013AB0013
            AB0013AB0013AB0013AB0013AB0013AB0013AB0013AB0013AB0013AB0013AB00
            13AB0013AB2743FF1335FB1335FB1335FB0115CF0013ABFF00FFFF00FF0013AB
            2743FF1335FB1335FB1335FB1335FB1335FB1335FB1335FB1335FB1335FB1335
            FB1335FB1335FB1335FB1335FB1335FB1335FB1335FB1335FB1335FB1335FB13
            35FB1335FB0115CF0013ABFF00FFFF00FF0013AB0013AB0013AB0013AB0013AB
            0013AB0013AB0013AB0013AB0013AB0013AB0013AB0013AB0013AB0013AB0013
            AB0013AB0013AB0013AB0013AB0013AB0013AB0013AB0013AB0013AB0013ABFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FF}
          TabOrder = 1
          OnClick = BitBtn2Click
        end
        object cbOwner: TcxComboBox
          Left = 47
          Top = 9
          TabOrder = 2
          OnEnter = cbOwnerEnter
          Width = 100
        end
        object edDays: TcxTextEdit
          Left = 331
          Top = 9
          TabOrder = 3
          Width = 30
        end
      end
    end
    object btnJobClosures: TButton
      Left = 1621
      Top = 10
      Width = 91
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Job Shut-down'
      TabOrder = 1
      Visible = False
      OnClick = btnJobClosuresClick
    end
    object btnViewDates: TButton
      Left = 1536
      Top = 10
      Width = 75
      Height = 25
      Caption = 'Dates View'
      TabOrder = 2
      OnClick = btnViewDatesClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 518
    Top = 267
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 518
    Top = 440
  end
  inherited tmrCheckUpdate: TTimer
    Left = 518
    Top = 377
  end
  object qryGrid: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT IV.*'
      #9',ClosureLoggedInDate'
      #9',ClosureLoggedInBy'
      #9',JobSiteClosed'
      #9',ClosureComments'
      #9',ClosurePriority'
      #9',(SELECT (SUM(T.TaskQty * M.TimePerTask) / 60.0)'
      #9'  FROM InstallJobRooms R '
      #9#9'INNER JOIN InstallJobTasks T ON T.JobRoomID = R.ID '
      #9#9'LEFT OUTER JOIN InstallTaskTimes M ON M.TaskID = T.TaskID '
      #9'  WHERE R.JobID = IV.ID) AS TotalEstTime'
      #9',P.MarketingName'
      'FROM InstView IV'
      'LEFT OUTER JOIN '
      #9'(SELECT ID'
      #9#9',JobID'
      #9#9',LoggedInDate AS ClosureLoggedInDate'
      #9#9',LoggedInBy AS ClosureLoggedInBy'
      #9#9',JobSiteClosed'
      #9#9',Comments AS ClosureComments'
      #9#9',Priority AS ClosurePriority'
      #9' FROM dbo.ChangeLog_JobSiteClosures AS MI'
      #9' WHERE (ID = '
      #9#9#9'(SELECT MAX(ID) AS MaxID'
      #9#9#9' FROM dbo.ChangeLog_JobSiteClosures AS M'
      #9#9#9' WHERE (JobID = MI.JobID)))'
      
        #9' ) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.Jo' +
        'bID = IV.JobID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = IV.ProjectID'
      '')
    Left = 750
    Top = 298
  end
  object dsGrid: TDataSource
    DataSet = qryGrid
    Left = 666
    Top = 298
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 518
    Top = 322
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdSchedule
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
        'Install Schedule')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Install Schedule'
      ReportDocument.CreationDate = 45729.390460405090000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dsReinstate: TDataSource
    DataSet = qryReinstate
    Left = 34
    Top = 298
  end
  object qryReinstate: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Reinstates')
    Left = 118
    Top = 298
  end
  object qryInstall: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM DataEntryView')
    Left = 118
    Top = 253
  end
  object dsInstall: TDataSource
    DataSet = qryInstall
    Left = 34
    Top = 253
  end
  object SaveDialog1: TSaveDialog
    Left = 518
    Top = 212
  end
  object dsMasterHistory: TDataSource
    DataSet = qryMasterHistory
    Left = 664
    Top = 567
  end
  object qryMasterHistory: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    AfterInsert = qryMasterHistoryAfterInsert
    Parameters = <>
    SQL.Strings = (
      'SELECT    * '
      'FROM ChangeLog_Master'
      'ORDER BY LogInDate')
    Left = 754
    Top = 567
  end
  object ADOCommand1: TADOCommand
    Connection = dmInstallSchedule.dbMPCS
    Parameters = <>
    Left = 436
    Top = 212
  end
  object JvMainMenu1: TJvMainMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 436
    Top = 440
    object mitmReports: TMenuItem
      Caption = '&Reports'
      object DoorOrders1: TMenuItem
        Caption = 'Shipped Report'
        OnClick = DoorOrders1Click
      end
      object CompletionScorecard1: TMenuItem
        Caption = 'Install Scorecard'
        OnClick = CompletionScorecard1Click
      end
      object PunchlistScorecard1: TMenuItem
        Caption = 'Punchlist Scorecard'
        OnClick = PunchlistScorecard1Click
      end
      object EstimatedInstallHours1: TMenuItem
        Caption = 'Estimated Install Hours'
        OnClick = EstimatedInstallHours1Click
      end
      object InstallTaskHours1: TMenuItem
        Caption = 'Actual Install Hours'
        OnClick = InstallTaskHours1Click
      end
      object InstallTaskHoursbyJob1: TMenuItem
        Caption = 'Actual vs Estimate Install Hours'
        Visible = False
        OnClick = InstallTaskHoursbyJob1Click
      end
      object JobServicesTimelineReport1: TMenuItem
        Caption = 'Job ServicesTimeline Report'
        OnClick = JobServicesTimelineReport1Click
      end
    end
    object InstallersCalendar1: TMenuItem
      Caption = 'Installers Calendar'
      object InstallersPTO1: TMenuItem
        Caption = 'Installers PTO'
        OnClick = InstallersPTO1Click
      end
    end
    object Modules1: TMenuItem
      Caption = 'Modules'
      object InstallSupervisorAreas1: TMenuItem
        Caption = 'Install Supervisor Areas'
        OnClick = InstallSupervisorAreas1Click
      end
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 436
    Top = 377
  end
  object dsSearch: TDataSource
    DataSet = qrySearch
    Left = 34
    Top = 343
  end
  object qrySearch: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Reinstates')
    Left = 118
    Top = 343
  end
  object dsHours: TDataSource
    DataSet = qryHours
    Left = 218
    Top = 298
  end
  object qryHours: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Install_Hours')
    Left = 308
    Top = 298
  end
  object dsEmployee: TDataSource
    DataSet = qryEmployee
    Left = 34
    Top = 433
  end
  object qryEmployee: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Install_Employees'
      'ORDER BY EmployeeName')
    Left = 118
    Top = 433
  end
  object dsJobSearch: TDataSource
    DataSet = qryJobSearch
    Left = 34
    Top = 478
  end
  object qryJobSearch: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT ID, JobNum, Part FROM PCJobData '
      'WHERE Committed_CabInstall ='#39'4/22/14'#39)
    Left = 118
    Top = 478
  end
  object dsWOscorecard: TDataSource
    DataSet = qryWOscorecard
    Left = 34
    Top = 523
  end
  object qryWOscorecard: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Punchlist_View')
    Left = 118
    Top = 523
  end
  object dsCS: TDataSource
    DataSet = qryCS
    Left = 34
    Top = 568
  end
  object qryCS: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Punchlist_View')
    Left = 118
    Top = 568
  end
  object qryCSHours: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Install_CS_Hours_View')
    Left = 308
    Top = 343
  end
  object dsCSHours: TDataSource
    DataSet = qryCSHours
    Left = 218
    Top = 343
  end
  object dsWonum: TDataSource
    DataSet = qryWoNum
    Left = 218
    Top = 388
  end
  object qryWoNum: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT wonum'
      'FROM workorder')
    Left = 308
    Top = 388
  end
  object dsAddEmp: TDataSource
    DataSet = qryAddEmp
    Left = 218
    Top = 433
  end
  object qryAddEmp: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT EmployeeName FROM Install_Employees')
    Left = 308
    Top = 433
  end
  object dsSearch2: TDataSource
    DataSet = qrySearch2
    Left = 34
    Top = 388
  end
  object qrySearch2: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Reinstates')
    Left = 118
    Top = 388
  end
  object dsCrews: TDataSource
    DataSet = qryCrews
    Left = 218
    Top = 478
  end
  object qryCrews: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT FullName AS EmployeeName'
      'FROM _dmJobHoursInstallers I'
      
        #9'INNER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = I.BadgeNum' +
        'ber'
      'WHERE ISNULL(I.TeamLeader,0) = 1'
      'ORDER BY FullName')
    Left = 308
    Top = 478
  end
  object dsTaskHours: TDataSource
    DataSet = qryTaskHours
    Left = 34
    Top = 614
  end
  object qryTaskHours: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM DelInstView')
    Left = 118
    Top = 614
  end
  object dsInstallQuantities: TDataSource
    DataSet = qryInstallQuantities
    Left = 34
    Top = 208
  end
  object qryInstallQuantities: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM DelInstView')
    Left = 118
    Top = 208
  end
  object dsSub: TDataSource
    DataSet = qrySub
    Left = 218
    Top = 523
  end
  object qrySub: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    Left = 308
    Top = 523
  end
  object dsEstimate: TDataSource
    DataSet = qryEstimate
    Left = 218
    Top = 568
  end
  object qryEstimate: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM InstView'
      '')
    Left = 308
    Top = 568
  end
  object dsServices: TDataSource
    DataSet = qryServices
    Left = 218
    Top = 614
  end
  object qryServices: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT IV.*'
      #9',(SELECT (SUM(T.TaskQty * M.TimePerTask) / 60.0)'
      #9'  FROM InstallJobRooms R '
      #9#9'INNER JOIN InstallJobTasks T ON T.JobRoomID = R.ID '
      #9#9'LEFT OUTER JOIN InstallTaskTimes M ON M.TaskID = T.TaskID '
      #9'  WHERE R.JobID = IV.JobID) AS TotalEstTime'
      '  ,P.MarketingName'
      'FROM InstView IV'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = IV.ProjectID'
      
        'WHERE IV.Planned_Install_Date >= '#39'01/01/2024'#39' AND JobNum <> '#39'999' +
        #39
      'ORDER BY IV.Planned_Install_Date')
    Left = 308
    Top = 614
  end
  object dsTimelineRep: TDataSource
    DataSet = qryTimelineRep
    Left = 666
    Top = 254
  end
  object qryTimelineRep: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM InstView WHERE Planned_Install_Date > '#39'12/31/2014'#39
      'ORDER BY Planned_Install_Date')
    Left = 750
    Top = 254
  end
  object dsSMI: TDataSource
    DataSet = qrySMI
    Left = 218
    Top = 208
  end
  object qrySMI: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM InstView WHERE Planned_Install_Date > '#39'12/31/2015'#39
      'ORDER BY Planned_Install_Date')
    Left = 308
    Top = 208
  end
  object dsPass: TDataSource
    DataSet = qryPass
    Left = 218
    Top = 253
  end
  object qryPass: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT DISTINCT Pass'
      'FROM InstView '#39
      '')
    Left = 308
    Top = 253
  end
  object dsPartsList: TDataSource
    DataSet = qryPartsList
    Left = 666
    Top = 342
  end
  object qryPartsList: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    AfterInsert = qryPartsListAfterInsert
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Workorder_Instructions')
    Left = 750
    Top = 342
  end
  object dsWoodType: TDataSource
    DataSet = qryWoodType
    Left = 666
    Top = 387
  end
  object qryWoodType: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT Wood'
      'FROM Mfg_Finishing_Quantities')
    Left = 750
    Top = 387
  end
  object dsFinishType: TDataSource
    DataSet = qryFinishType
    Left = 666
    Top = 431
  end
  object qryFinishType: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT FinishType'
      'FROM Parts_Finish')
    Left = 750
    Top = 431
  end
  object dsFinishColor: TDataSource
    DataSet = qryFinishColor
    Left = 866
    Top = 347
  end
  object qryFinishColor: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT Finish_Color'
      'FROM Mfg_Finishing_Quantities')
    Left = 932
    Top = 347
  end
  object dsCategory: TDataSource
    DataSet = qryCategory
    Left = 866
    Top = 391
  end
  object qryCategory: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT Part'
      'FROM Parts_Category'
      'ORDER BY Part')
    Left = 932
    Top = 391
  end
  object dsSearch3: TDataSource
    DataSet = qrySearch3
    Left = 866
    Top = 434
  end
  object qrySearch3: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    Left = 932
    Top = 434
  end
  object dsAllowCrew: TDataSource
    DataSet = qryAllowCrew
    Left = 866
    Top = 208
  end
  object qryAllowCrew: TADOQuery
    Connection = dmInstallSchedule.dbGasBinder
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Users')
    Left = 932
    Top = 208
  end
  object dsSearch4: TDataSource
    DataSet = qrySearch4
    Left = 866
    Top = 478
  end
  object qrySearch4: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    Left = 932
    Top = 478
  end
  object dsSearchGB: TDataSource
    DataSet = qrySearchGB
    Left = 866
    Top = 251
  end
  object qrySearchGB: TADOQuery
    Connection = dmInstallSchedule.dbGasBinder
    CursorType = ctStatic
    Parameters = <>
    Left = 932
    Top = 251
  end
  object dsUnionInstall: TDataSource
    DataSet = qryUnionInstall
    Left = 666
    Top = 520
  end
  object qryUnionInstall: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Union_Install_View')
    Left = 750
    Top = 520
  end
  object dsSearchWo: TDataSource
    DataSet = qrySearchWo
    Left = 866
    Top = 521
  end
  object qrySearchWo: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    Left = 932
    Top = 521
  end
  object dsSearchID: TDataSource
    DataSet = qrySearchID
    Left = 866
    Top = 565
  end
  object qrySearchID: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    Left = 932
    Top = 565
  end
  object qryWorkorders1: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Workorders')
    Left = 750
    Top = 475
  end
  object dsWorkorders1: TDataSource
    DataSet = qryWorkorders1
    Left = 666
    Top = 475
  end
  object dsSearch1: TDataSource
    DataSet = qrySearch1
    Left = 666
    Top = 210
  end
  object qrySearch1: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT ID, JobNum, Part FROM PCJobData '
      'WHERE Committed_CabInstall ='#39'4/22/14'#39)
    Left = 750
    Top = 210
  end
  object qryCompletedBy: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT FirstName AS svc_CompletedBy'#13#10'FROM _dmJobHoursInstallers ' +
      'I'#13#10#9'INNER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = I.Badge' +
      'Number'#13#10'WHERE ISNULL(I.InstallSupervisor,0) = 1'#13#10'ORDER BY FullNa' +
      'me'
    Parameters = <>
    Left = 1048
    Top = 208
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 576
    Top = 184
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 464
    Top = 528
  end
  object spUpdateServiceDates: TADOStoredProc
    Connection = dmInstallSchedule.dbMPCS
    ProcedureName = 'spUpdateServiceDates;1'
    Parameters = <>
    Left = 456
    Top = 640
  end
end
