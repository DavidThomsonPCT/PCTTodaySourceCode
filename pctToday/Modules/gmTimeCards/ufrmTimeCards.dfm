object frmTimeCards: TfrmTimeCards
  Left = 0
  Top = 0
  Caption = 'Time Cards'
  ClientHeight = 839
  ClientWidth = 1439
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1439
    Height = 40
    Align = alTop
    TabOrder = 0
    DesignSize = (
      1439
      40)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 327
      Height = 38
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      GradientEndColor = clBtnFace
      Images = dmTimeCards.ButtonImageList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshData: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Data'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobHours
      end
      object btnResetGrid: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobHours
      end
      object ToolButton2: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 98
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobHours
      end
      object btnExpandAll: TPCTExpandAll
        Left = 139
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobHours
      end
      object ToolButton4: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnExporttoExcel: TToolButton
        Left = 188
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 4
        OnClick = btnExporttoExcelClick
      end
      object ToolButton6: TToolButton
        Left = 229
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnWeeklyReport: TToolButton
        Left = 237
        Top = 0
        Hint = 'Weekly CSV and PDF'
        Caption = 'Weekly Report'
        ImageIndex = 14
        ParentShowHint = False
        ShowHint = True
        OnClick = btnWeeklyReportClick
      end
      object ToolButton3: TToolButton
        Left = 278
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 15
        Style = tbsSeparator
      end
      object btnNewTimeCard: TToolButton
        Left = 286
        Top = 0
        Hint = 'New TimeCard'
        Caption = 'btnNewTimeCard'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewTimeCardClick
      end
    end
    object GroupBox1: TGroupBox
      Left = 361
      Top = 4
      Width = 328
      Height = 32
      TabOrder = 1
      object Label1: TLabel
        Left = 6
        Top = 9
        Width = 81
        Height = 13
        Caption = 'Start Date From:'
      end
      object Label2: TLabel
        Left = 196
        Top = 9
        Width = 16
        Height = 13
        Caption = ' to '
      end
      object deFrom: TDateTimePicker
        Left = 93
        Top = 6
        Width = 97
        Height = 21
        Date = 44788.000000000000000000
        Time = 0.400093761571042700
        TabOrder = 0
        OnCloseUp = deFromCloseUp
        OnKeyDown = deFromKeyDown
      end
      object deTo: TDateTimePicker
        Left = 218
        Top = 6
        Width = 97
        Height = 21
        Date = 44788.000000000000000000
        Time = 0.400093761571042700
        TabOrder = 1
        OnCloseUp = deFromCloseUp
        OnKeyDown = deFromKeyDown
      end
    end
    object btnGetTimeCards: TButton
      Left = 1310
      Top = 8
      Width = 107
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Get TimeCards'
      TabOrder = 2
      OnClick = btnGetTimeCardsClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 40
    Width = 1439
    Height = 799
    Align = alClient
    TabOrder = 1
    object grdJobHours: TcxGrid
      Left = 1
      Top = 1
      Width = 1437
      Height = 797
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      OnActiveTabChanged = grdJobHoursActiveTabChanged
      object tvTimecardSummary: TcxGridDBTableView
        OnDblClick = tvTimecardSummaryDblClick
        OnEditing = tvDetailsEditing
        DataController.DataSource = dsTimecardSummary
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'BadgeNumber'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvTimecardSummaryInstallHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvTimecardSummaryFixInstallHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvTimecardSummaryWorkOrderHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvTimecardSummaryDeliveryHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvTimecardSummaryTotalHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvTimecardSummaryFieldMeasureHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvTimecardSummaryTouchUpDetailHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvTimecardSummaryTileFloorHours
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = tvTimecardSummaryInstallHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = tvTimecardSummaryFixInstallHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = tvTimecardSummaryWorkOrderHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = tvTimecardSummaryDeliveryHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = tvTimecardSummaryTotalHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = tvTimecardSummaryTouchUpDetailHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = tvTimecardSummaryFieldMeasureHours
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = tvTimecardSummaryTileFloorHours
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTimeCards.styOddRow
        Styles.Header = dmTimeCards.styBold
        object tvTimecardSummaryInstallerName: TcxGridDBColumn
          Caption = 'Installer Name'
          DataBinding.FieldName = 'InstallerName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvTimecardSummaryEmployeeID: TcxGridDBColumn
          Caption = 'Badge #'
          DataBinding.FieldName = 'BadgeNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvTimecardSummaryEmployeeIDStylesGetContentStyle
          Width = 73
        end
        object tvTimecardSummaryDateStartTime: TcxGridDBColumn
          Caption = 'Date Worked'
          DataBinding.FieldName = 'DateStartTime'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvTimecardSummaryInstallHours: TcxGridDBColumn
          Caption = 'Install Hours'
          DataBinding.FieldName = 'InstallHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvTimecardSummaryFixInstallHours: TcxGridDBColumn
          Caption = 'Fix Install Hours'
          DataBinding.FieldName = 'FixInstallHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvTimecardSummaryWorkOrderHours: TcxGridDBColumn
          Caption = 'Work Order Hours'
          DataBinding.FieldName = 'WorkOrderHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvTimecardSummaryDeliveryHours: TcxGridDBColumn
          Caption = 'Delivery Hours'
          DataBinding.FieldName = 'DeliveryHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvTimecardSummaryTouchUpDetailHours: TcxGridDBColumn
          Caption = 'Touch-Up / Detail Hours'
          DataBinding.FieldName = 'TouchUpDetailHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvTimecardSummaryFieldMeasureHours: TcxGridDBColumn
          Caption = 'Field Measure Hours'
          DataBinding.FieldName = 'FieldMeasureHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvTimecardSummaryTileFloorHours: TcxGridDBColumn
          Caption = 'Tile Floor Hours'
          DataBinding.FieldName = 'TileFloorHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvTimecardSummaryTotalHours: TcxGridDBColumn
          Caption = 'Total Hours'
          DataBinding.FieldName = 'TotalHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvTimecardSummaryPrevailingWageJob: TcxGridDBColumn
          Caption = 'Prevailing Wage Job'
          DataBinding.FieldName = 'PrevailingWageJob'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = 'Yes'
            end
            item
              Description = 'No'
              Value = 'No'
            end
            item
            end>
          Width = 72
        end
      end
      object tvJobSummary: TcxGridDBTableView
        OnEditing = tvDetailsEditing
        DataController.DataSource = dsJobSummary
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobNum'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvJobSummaryJobNum
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvJobSummaryLFSizeFinalGross
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvJobSummaryTotalInstallHours
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvJobSummaryInstallHours
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvJobSummaryFixInstallHours
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvJobSummaryWorkOrderHours
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvJobSummaryDeliveryHours
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvJobSummaryTotalHours
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvJobSummaryFieldMeasureHours
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvJobSummaryTouchUpDetailHours
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvJobSummaryJobNum
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvJobSummaryLFSizeFinalGross
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvJobSummaryTotalInstallHours
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvJobSummaryInstallHours
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvJobSummaryFixInstallHours
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvJobSummaryWorkOrderHours
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvJobSummaryDeliveryHours
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvJobSummaryTotalHours
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvJobSummaryFieldMeasureHours
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvJobSummaryTouchUpDetailHours
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTimeCards.styOddRow
        Styles.Header = dmTimeCards.styBold
        object tvJobSummaryShipped: TcxGridDBColumn
          DataBinding.FieldName = 'Shipped'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvJobSummaryJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobSummaryPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobSummaryJobNumPart: TcxGridDBColumn
          Caption = 'Job# Found'
          DataBinding.FieldName = 'JobNumPart'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobSummaryJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobSummaryJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobSummaryContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvJobSummarySales_Initial: TcxGridDBColumn
          Caption = 'Cab. Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvJobSummaryLFSizeFinalGross: TcxGridDBColumn
          Caption = 'Gross LF'
          DataBinding.FieldName = 'LF_Size_Final_Gross'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvJobSummaryInstallCrew: TcxGridDBColumn
          Caption = 'Install Crew'
          DataBinding.FieldName = 'InstallCrew'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvJobSummaryTotalInstallHours: TcxGridDBColumn
          Caption = 'Est. Install Hours'
          DataBinding.FieldName = 'TotalEstTime'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvJobSummaryInstallHours: TcxGridDBColumn
          Caption = 'Actual Install Hours'
          DataBinding.FieldName = 'InstallHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvJobSummaryFixInstallHours: TcxGridDBColumn
          Caption = 'Fix Install Hours'
          DataBinding.FieldName = 'FixInstallHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvJobSummaryWorkOrderHours: TcxGridDBColumn
          Caption = 'Work Order Hours'
          DataBinding.FieldName = 'WorkOrderHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvJobSummaryDeliveryHours: TcxGridDBColumn
          Caption = 'Delivery Hours'
          DataBinding.FieldName = 'DeliveryHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvJobSummaryTouchUpDetailHours: TcxGridDBColumn
          Caption = 'Touch-Up / Detail Hours'
          DataBinding.FieldName = 'TouchUpDetailHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvJobSummaryFieldMeasureHours: TcxGridDBColumn
          Caption = 'Field Measure Hours'
          DataBinding.FieldName = 'FieldMeasureHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvJobSummaryTotalHours: TcxGridDBColumn
          Caption = 'Total Hours'
          DataBinding.FieldName = 'TotalHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object tvDetails: TcxGridDBTableView
        OnDblClick = tvDetailsDblClick
        OnEditing = tvDetailsEditing
        DataController.DataSource = dsDetails
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvDetailsSubmittedBy
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvDetailsSubmittedBy
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTimeCards.styOddRow
        Styles.Header = dmTimeCards.styBold
        object tvDetailsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvDetailsSubmittedBy: TcxGridDBColumn
          Caption = 'Submitted By'
          DataBinding.FieldName = 'SubmittedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvDetailsInstallerName: TcxGridDBColumn
          Caption = 'Installer Name'
          DataBinding.FieldName = 'InstallerName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvDetailsEmployeeBadgeNumber: TcxGridDBColumn
          Caption = 'Badge #'
          DataBinding.FieldName = 'EmployeeBadgeNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvDetailsJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvDetailsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvDetailsDateWorked: TcxGridDBColumn
          Caption = 'Date Worked'
          DataBinding.FieldName = 'DateWorked'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailsInstallHours: TcxGridDBColumn
          Caption = 'Install Hours'
          DataBinding.FieldName = 'InstallHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailsFixInstallHours: TcxGridDBColumn
          Caption = 'Fix Install Hours'
          DataBinding.FieldName = 'FixInstallHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailsWorkOrderHours: TcxGridDBColumn
          Caption = 'Work Order Hours'
          DataBinding.FieldName = 'WorkOrderHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailsDeliveryHours: TcxGridDBColumn
          Caption = 'Delivery Hours'
          DataBinding.FieldName = 'DeliveryHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailsTouchUpDetailHours: TcxGridDBColumn
          Caption = 'Touch-Up / Detail Hours'
          DataBinding.FieldName = 'TouchUpDetailHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailsFieldMeasureHours: TcxGridDBColumn
          Caption = 'Field Measure Hours'
          DataBinding.FieldName = 'FieldMeasureHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailsTileFloorHours: TcxGridDBColumn
          Caption = 'Tile Floor Hours'
          DataBinding.FieldName = 'TileFloorHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailsTotalHours: TcxGridDBColumn
          Caption = 'Total Hours'
          DataBinding.FieldName = 'TotalHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailsPrevailingWageJob: TcxGridDBColumn
          Caption = 'Prevailing Wage Job'
          DataBinding.FieldName = 'PrevailingWageJob'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvDetailsJobFound: TcxGridDBColumn
          Caption = 'Job Found'
          DataBinding.FieldName = 'JobFound'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvDetails: TcxGridLevel
        Caption = 'Individual Records'
        GridView = tvDetails
      end
      object lvTimecardSummary: TcxGridLevel
        Caption = 'Time Card Summary'
        GridView = tvTimecardSummary
      end
      object lvJobSummary: TcxGridLevel
        Caption = 'Job Summary'
        GridView = tvJobSummary
      end
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 110
    Top = 261
  end
  object qryTimecardSummary: TADODataSet
    Connection = dmTimeCards.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE'#9'DATETIME = :StartDate'#13#10'DECLARE @ENDDATE'#9'DATET' +
      'IME = :EndDate'#13#10#13#10'SELECT '#13#10'--'#9' T.SubmittedBy AS submittingUser'#13#10 +
      #9' T.Employee AS  InstallerName'#13#10#9',T.EmployeeBadgeNumber AS Badge' +
      'Number'#13#10'--'#9',CASE WHEN CHARINDEX('#39'-'#39',T.JobNum) = 0 THEN T.JobNum ' +
      'ELSE LEFT(T.JobNum,CHARINDEX('#39'-'#39',T.JobNum)-1) END AS JobNum'#13#10'--'#9 +
      ',CASE WHEN CHARINDEX('#39'-'#39',T.JobNum) = 0 THEN NULL ELSE REVERSE(LE' +
      'FT(REVERSE(T.JobNum),CHARINDEX('#39'-'#39',REVERSE(T.JobNum))-1)) END AS' +
      ' Part'#13#10#9',T.DateWorked AS DateStartTime'#13#10#9',ISNULL(T.PrevailingWag' +
      'eJob,'#39#39') AS PrevailingWageJob'#13#10#9',SUM(T.InstallHours) AS InstallH' +
      'ours'#13#10#9',SUM(T.InstallFixHours) AS FixInstallHours'#13#10#9',SUM(T.Worko' +
      'rderHours) AS WorkOrderHours'#13#10#9',SUM(T.DeliveryHours) AS Delivery' +
      'Hours'#13#10#9',SUM(T.TouchUpDetailHours) AS TouchUpDetailHours'#13#10#9',SUM(' +
      'T.FieldMeasureHours) AS FieldMeasureHours'#13#10#9',SUM(T.TileFloorHour' +
      's) AS TileFloorHours'#13#10#9',ISNULL(SUM(T.InstallHours),0)'#13#10#9' +ISNULL' +
      '(SUM(T.InstallFixHours),0)'#13#10#9' +ISNULL(SUM(T.WorkorderHours),0)'#13#10 +
      #9' +ISNULL(SUM(T.DeliveryHours),0)'#13#10#9' +ISNULL(SUM(T.TouchUpDetail' +
      'Hours),0)'#13#10#9' +ISNULL(SUM(T.FieldMeasureHours),0)'#13#10#9' +ISNULL(SUM(' +
      'T.TileFloorHours),0) AS TotalHours'#13#10'--'#9',CASE WHEN JD.JobCount > ' +
      '0 THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS JobFound'#13#10'FROM TimeCards T'#13#10'--'#9'LEF' +
      'T OUTER JOIN (SELECT JobNum, COUNT(ID) AS JobCount FROM PCJobDat' +
      'a GROUP BY JobNum) JD ON CAST(JD.JobNum AS VARCHAR(10)) = T.JobN' +
      'um'#13#10'WHERE CONVERT(VARCHAR(10),T.DateWorked, 120) BETWEEN CONVERT' +
      '(VARCHAR(10),@STARTDATE, 120) AND CONVERT(VARCHAR(10),@ENDDATE, ' +
      '120)'#13#10'GROUP BY '#13#10'--'#9' T.SubmittedBy'#13#10#9' T.Employee'#13#10#9',T.EmployeeBa' +
      'dgeNumber'#13#10'--'#9',T.JobNum'#13#10#9'--,D.Part'#13#10#9',T.DateWorked'#13#10#9',ISNULL(T.' +
      'PrevailingWageJob,'#39#39') '#13#10'--'#9',JD.JobCount'#13#10'ORDER BY'#13#10#9' CONVERT(VAR' +
      'CHAR(10),T.DateWorked,101)'#13#10'--'#9',T.SubmittedBy'#13#10#13#10#13#10#13#10#13#10#13#10
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44515d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 44515d
      end>
    Left = 112
    Top = 167
  end
  object dsTimecardSummary: TDataSource
    DataSet = qryTimecardSummary
    Left = 112
    Top = 215
  end
  object MainMenu: TMainMenu
    Left = 224
    Top = 241
    object Report1: TMenuItem
      Caption = 'Report'
      object NoSubmissions1: TMenuItem
        Caption = 'No Submissions'
        OnClick = NoSubmissions1Click
      end
      object TotalSubmittedHours1: TMenuItem
        Caption = 'Total Submitted Hours'
        OnClick = TotalSubmittedHours1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object PayrollReport1: TMenuItem
        Caption = 'Payroll Report'
        OnClick = PayrollReport1Click
      end
      object InstallTimecardsReport1: TMenuItem
        Caption = 'Install Timecards Report'
        OnClick = InstallTimecardsReport1Click
      end
    end
    object Modules1: TMenuItem
      Caption = 'Modules'
      object FindNameinEmployees1: TMenuItem
        Caption = 'Find Time Card Name in Employees'
        OnClick = FindNameinEmployees1Click
      end
      object Aliases1: TMenuItem
        Caption = 'Aliases'
        OnClick = Aliases1Click
      end
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 576
    Top = 305
  end
  object qryJobSummary: TADODataSet
    Connection = dmTimeCards.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE'#9'DATETIME = :StartDate'#13#10'DECLARE @ENDDATE'#9'DATET' +
      'IME = :EndDate'#13#10'SELECT '#13#10#9' CASE WHEN CHARINDEX('#39'-'#39',T.JobNum) = 0' +
      ' THEN T.JobNum ELSE LEFT(T.JobNum,CHARINDEX('#39'-'#39',T.JobNum)-1) END' +
      ' AS JobNum'#13#10#9',CASE WHEN CHARINDEX('#39'-'#39',T.JobNum) = 0 THEN NULL EL' +
      'SE REVERSE(LEFT(REVERSE(T.JobNum),CHARINDEX('#39'-'#39',REVERSE(T.JobNum' +
      '))-1)) END AS Part'#13#10#9',SUM(T.InstallHours) AS InstallHours'#13#10#9',SUM' +
      '(T.InstallFixHours) AS FixInstallHours'#13#10#9',SUM(T.WorkorderHours) ' +
      'AS WorkOrderHours'#13#10#9',SUM(T.DeliveryHours) AS DeliveryHours'#13#10#9',SU' +
      'M(T.TouchUpDetailHours) AS TouchUpDetailHours'#13#10#9',SUM(T.FieldMeas' +
      'ureHours) AS FieldMeasureHours'#13#10#9',ISNULL(SUM(T.InstallHours),0)'#13 +
      #10#9' +ISNULL(SUM(T.InstallFixHours),0)'#13#10#9'  +ISNULL(SUM(T.Workorder' +
      'Hours),0)'#13#10#9'   +ISNULL(SUM(T.DeliveryHours),0)'#13#10#9'    +ISNULL(SUM' +
      '(T.TouchUpDetailHours),0)'#13#10#9'     +ISNULL(SUM(T.FieldMeasureHours' +
      '),0) AS TotalHours'#13#10#9',JD.ID'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9 +
      ',C.Name AS Contractor'#13#10#9',JD.Sales_Initial'#13#10#9',JD.LF_Size_Final_Gr' +
      'oss'#13#10#9',JD.TotalInstallHours'#13#10#9',JD.Shipped'#13#10#9',JD.InstallCrew'#13#10#9',(' +
      'SELECT (SUM(T.TaskQty * M.TimePerTask) / 60.0)'#13#10#9'  FROM InstallJ' +
      'obRooms R '#13#10#9#9'INNER JOIN InstallJobTasks T ON T.JobRoomID = R.ID' +
      ' '#13#10#9#9'LEFT OUTER JOIN InstallTaskTimes M ON M.TaskID = T.TaskID '#13 +
      #10#9'  WHERE R.JobID = JD.ID) AS TotalEstTime'#13#10'FROM TimeCards T'#13#10#9'L' +
      'EFT OUTER JOIN PCJobData JD ON CAST(JD.JobNum AS VARCHAR(10)) = ' +
      'CASE WHEN CHARINDEX('#39'-'#39',T.JobNum) = 0 THEN T.JobNum ELSE LEFT(T.' +
      'JobNum,CHARINDEX('#39'-'#39',T.JobNum)-1) END '#13#10#9#9'AND JD.Part = CASE WHE' +
      'N CHARINDEX('#39'-'#39',T.JobNum) = 0 THEN '#39#39' ELSE REVERSE(LEFT(REVERSE(' +
      'T.JobNum),CHARINDEX('#39'-'#39',REVERSE(T.JobNum))-1)) END'#13#10#9'LEFT OUTER ' +
      'JOIN Contractor C ON C.ID = JD.ContractorID'#13#10'WHERE CONVERT(VARCH' +
      'AR(10),T.DateWorked, 120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE' +
      ', 120) AND CONVERT(VARCHAR(10),@ENDDATE, 120)'#13#10'GROUP BY '#13#10#9' CASE' +
      ' WHEN CHARINDEX('#39'-'#39',T.JobNum) = 0 THEN T.JobNum ELSE LEFT(T.JobN' +
      'um,CHARINDEX('#39'-'#39',T.JobNum)-1) END'#13#10#9',CASE WHEN CHARINDEX('#39'-'#39',T.J' +
      'obNum) = 0 THEN NULL ELSE REVERSE(LEFT(REVERSE(T.JobNum),CHARIND' +
      'EX('#39'-'#39',REVERSE(T.JobNum))-1)) END'#13#10#9',JD.ID'#13#10#9',JD.Job_Name'#13#10#9',JD.' +
      'Job_Location'#13#10#9',C.Name'#13#10#9',JD.Sales_Initial'#13#10#9',JD.LF_Size_Final_G' +
      'ross'#13#10#9',JD.TotalInstallHours'#13#10#9',JD.Shipped'#13#10#9',JD.InstallCrew'#13#10'OR' +
      'DER BY'#13#10#9'  CASE WHEN CHARINDEX('#39'-'#39',T.JobNum) = 0 THEN T.JobNum E' +
      'LSE LEFT(T.JobNum,CHARINDEX('#39'-'#39',T.JobNum)-1) END'#13#10#13#10
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44732d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 44732d
      end>
    Left = 344
    Top = 191
  end
  object dsJobSummary: TDataSource
    DataSet = qryJobSummary
    Left = 344
    Top = 231
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdJobHours
    PopupMenus = <>
    Left = 688
    Top = 569
  end
  object cmdFixBadgeNumber: TADOCommand
    CommandText = 
      'UPDATE _dmJobHoursHeader SET BadgeNumber = E.BadgeNumber'#13#10'FROM [' +
      'mpcs].[dbo].[_dmJobHoursHeader] H'#13#10#9'INNER JOIN HR.dbo.vEmployeeL' +
      'ist E ON E.FullName = H.InstallerName'#13#10'WHERE H.BadgeNumber IS NU' +
      'LL'
    Connection = dmTimeCards.conMPCS
    Parameters = <>
    Left = 264
    Top = 376
  end
  object qryDetails: TADODataSet
    Connection = dmTimeCards.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE'#9'DATETIME = :StartDate'#13#10'DECLARE @ENDDATE'#9'DATET' +
      'IME = :EndDate'#13#10'SELECT T.ID'#13#10#9',T.SubmittedBy'#13#10#9',T.Employee AS In' +
      'stallerName'#13#10#9',T.EmployeeBadgeNumber'#13#10#9',CASE WHEN CHARINDEX('#39'-'#39',' +
      'T.JobNum) = 0 THEN T.JobNum ELSE LEFT(T.JobNum,CHARINDEX('#39'-'#39',T.J' +
      'obNum)-1) END AS JobNum'#13#10#9',CASE WHEN CHARINDEX('#39'-'#39',T.JobNum) = 0' +
      ' THEN NULL ELSE REVERSE(LEFT(REVERSE(T.JobNum),CHARINDEX('#39'-'#39',REV' +
      'ERSE(T.JobNum))-1)) END AS Part'#13#10#9',T.DateWorked'#13#10#9',(T.InstallHou' +
      'rs) AS InstallHours'#13#10#9',(T.InstallFixHours) AS FixInstallHours'#13#10#9 +
      ',(T.WorkorderHours) AS WorkOrderHours'#13#10#9',(T.DeliveryHours) AS De' +
      'liveryHours'#13#10#9',(T.TouchUpDetailHours) AS TouchUpDetailHours'#13#10#9',(' +
      'T.FieldMeasureHours) AS FieldMeasureHours'#13#10#9',(T.TileFloorHours) ' +
      'AS TileFloorHours'#13#10#9',ISNULL((T.InstallHours),0)'#13#10#9' +ISNULL((T.In' +
      'stallFixHours),0)'#13#10#9'  +ISNULL((T.WorkorderHours),0)'#13#10#9'   +ISNULL' +
      '((T.DeliveryHours),0)'#13#10#9'    +ISNULL((T.TouchUpDetailHours),0)'#13#10#9 +
      '     +ISNULL((T.FieldMeasureHours),0) '#13#10#9#9'  +ISNULL((T.TileFloor' +
      'Hours),0) AS TotalHours'#13#10#9',T.PrevailingWageJob'#13#10#9',CASE WHEN (SEL' +
      'ECT COUNT(ID) FROM PCJoBData WHERE CAST(JobNum AS VARCHAR(10)) =' +
      ' CASE WHEN CHARINDEX('#39'-'#39',T.JobNum) = 0 THEN T.JobNum ELSE LEFT(T' +
      '.JobNum,CHARINDEX('#39'-'#39',T.JobNum)-1) END) > 0 THEN '#39'Yes'#39' ELSE '#39'No'#39 +
      ' END AS JobFound'#13#10'FROM TimeCards T'#13#10'WHERE CONVERT(VARCHAR(10),T.' +
      'DateWorked, 120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE, 120) AN' +
      'D CONVERT(VARCHAR(10),@ENDDATE, 120)'#13#10'ORDER BY'#13#10#9'  CASE WHEN CHA' +
      'RINDEX('#39'-'#39',T.JobNum) = 0 THEN T.JobNum ELSE LEFT(T.JobNum,CHARIN' +
      'DEX('#39'-'#39',T.JobNum)-1) END'
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 45657d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 45658d
      end>
    Left = 120
    Top = 383
  end
  object dsDetails: TDataSource
    DataSet = qryDetails
    Left = 120
    Top = 439
  end
end
