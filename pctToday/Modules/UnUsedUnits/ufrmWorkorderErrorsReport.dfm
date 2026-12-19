inherited frmWorkorderErrorsReport: TfrmWorkorderErrorsReport
  Top = 180
  Caption = 'Workorder Errors Report'
  ClientHeight = 657
  ClientWidth = 1270
  Color = clBtnFace
  ExplicitTop = 180
  ExplicitWidth = 1280
  ExplicitHeight = 686
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Top = 64
    Width = 1270
    Height = 574
    StartColor = clBtnFace
    EndColor = clBtnFace
    ExplicitTop = 64
    ExplicitWidth = 1259
    ExplicitHeight = 404
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 638
    Width = 1270
    ExplicitTop = 638
    ExplicitWidth = 1275
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 1270
    Height = 40
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = imgLstButtonGlyphs
    ParentColor = False
    TabOrder = 1
    Transparent = False
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnRefresh: TToolButton
      Left = 8
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'btnRefresh'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      OnClick = btnRefreshClick
    end
    object btnResetFilters: TToolButton
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default Settings'
      Caption = 'btnResetFilters'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      OnClick = btnResetFiltersClick
    end
    object ToolButton4: TToolButton
      Left = 90
      Top = 0
      Width = 36
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnPrint: TToolButton
      Left = 126
      Top = 0
      Hint = 'Print Report'
      Caption = 'btnPrint'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPrintClick
    end
    object btnPreview: TToolButton
      Left = 167
      Top = 0
      Hint = 'Print Preview'
      Caption = 'btnPreview'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPreviewClick
    end
    object btnConfigureReport: TToolButton
      Left = 208
      Top = 0
      Hint = 'Configure Report'
      Caption = 'btnConfigureReport'
      ImageIndex = 6
      ParentShowHint = False
      ShowHint = True
      OnClick = btnConfigureReportClick
    end
    object btnPageSetup: TToolButton
      Left = 249
      Top = 0
      Hint = 'Page Setup'
      Caption = 'btnPageSetup'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPageSetupClick
    end
    object ToolButton9: TToolButton
      Left = 290
      Top = 0
      Width = 36
      Caption = 'ToolButton9'
      ImageIndex = 5
      Style = tbsSeparator
    end
    object btnCollapseAll: TToolButton
      Left = 326
      Top = 0
      Hint = 'Collapse All'
      Caption = 'btnCollapseAll'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCollapseAllClick
    end
    object btnExpandAll: TToolButton
      Left = 367
      Top = 0
      Hint = 'Expand All'
      Caption = 'btnExpandAll'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      OnClick = btnExpandAllClick
    end
    object ToolButton2: TToolButton
      Left = 408
      Top = 0
      Width = 17
      Caption = 'ToolButton2'
      ImageIndex = 9
      Style = tbsSeparator
    end
    object btnDateRange: TToolButton
      Left = 425
      Top = 0
      Hint = 'Select a specified date range'
      ImageIndex = 13
      ParentShowHint = False
      ShowHint = True
      OnClick = btnDateRangeClick
    end
    object btnExport: TToolButton
      Left = 466
      Top = 0
      Caption = 'btnExport'
      ImageIndex = 12
      Visible = False
      OnClick = btnExportClick
    end
    object ToolButton3: TToolButton
      Left = 507
      Top = 0
      Width = 19
      Caption = 'ToolButton3'
      ImageIndex = 10
      Style = tbsSeparator
    end
    object lblDateRange: TcxLabel
      Left = 526
      Top = 0
      AutoSize = False
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Height = 38
      Width = 117
    end
  end
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 40
    Width = 1270
    Height = 24
    Align = alTop
    TabIndex = 0
    TabOrder = 2
    Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year'
      'Date Range - By Department')
    OnChange = cxTabControl1Change
    ExplicitWidth = 1284
    ClientRectBottom = 24
    ClientRectRight = 1270
    ClientRectTop = 24
  end
  object grdReport: TcxGrid [4]
    Left = 0
    Top = 64
    Width = 1270
    Height = 574
    Align = alClient
    TabOrder = 3
    ExplicitWidth = 1284
    object grdReportCurrentWeek: TcxGridDBTableView
      OnDblClick = grdReportYearToDateDblClick
      NavigatorButtons.ConfirmDelete = False
      OnEditing = grdReportYearToDateEditing
      DataController.DataSource = dmErrors.dsWOErrors
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '$,0.00;($-,0.00)'
          Kind = skSum
          Position = spFooter
          Column = grdReportCurrentWeekErrorCost
        end
        item
          Kind = skCount
          Position = spFooter
          Column = grdReportCurrentWeekWorkorderDate
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '$,0.00;($-,0.00)'
          Kind = skSum
          Column = grdReportCurrentWeekErrorCost
        end
        item
          Kind = skCount
          Column = grdReportCurrentWeekWorkorderDate
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.Options = [soNullIgnore]
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmErrors.styOddRow
      OnCustomDrawColumnHeader = CustomDrawColumnHeader
      OnCustomDrawGroupCell = grdReportYearToDateCustomDrawGroupCell
      object grdReportCurrentWeekWorkorderDate: TcxGridDBColumn
        Caption = 'Workorder Date'
        DataBinding.FieldName = 'WorkorderDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdReportCurrentWeekwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object grdReportCurrentWeekwoClass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woClass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object grdReportCurrentWeekErrorCode: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'ErrorCode'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'CatID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ReadOnly = True
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
      end
      object grdReportCurrentWeekErrorDept: TcxGridDBColumn
        Caption = 'Sub-Dept'
        DataBinding.FieldName = 'ErrorDept'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'DeptID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ReadOnly = True
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
      end
      object grdReportCurrentWeekSubCategory: TcxGridDBColumn
        Caption = 'Item'
        DataBinding.FieldName = 'SubCategory'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ErrorCatID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 85
      end
      object grdReportCurrentWeekProblemCode: TcxGridDBColumn
        Caption = 'Problem'
        DataBinding.FieldName = 'ProblemCode'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ErrorID'
        Properties.ListColumns = <
          item
            FieldName = 'ErrorDesc'
          end>
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 110
      end
      object grdReportCurrentWeekErrorCost: TcxGridDBColumn
        Caption = 'Error Cost'
        DataBinding.FieldName = 'ErrorCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0.00;($-,0.00)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 85
      end
      object grdReportCurrentWeekComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 343
      end
      object grdReportCurrentWeekLinkToPDF: TcxGridDBColumn
        Caption = 'Link To PDF'
        DataBinding.FieldName = 'LinkToPDF'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.OnStartClick = grdReportYearToDateLinkToPDFPropertiesStartClick
        Properties.Prefix = ''
        OnGetDisplayText = grdReportLastWeekLinkToPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 112
      end
      object grdReportCurrentWeekLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdReportCurrentWeekLoginDate: TcxGridDBColumn
        Caption = 'Error Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdReportCurrentWeekLastChangeDate: TcxGridDBColumn
        Caption = 'Last Change Date'
        DataBinding.FieldName = 'LastChangeDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdReportCurrentWeekLastChangeBy: TcxGridDBColumn
        Caption = 'Last Change By'
        DataBinding.FieldName = 'LastChangeBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
      end
      object grdReportCurrentWeekID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
      end
      object grdReportCurrentWeekcontractor: TcxGridDBColumn
        DataBinding.FieldName = 'contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 123
      end
      object grdReportCurrentWeekjobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'jobnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 53
      end
      object grdReportCurrentWeekpart: TcxGridDBColumn
        DataBinding.FieldName = 'part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Filtering = False
        Width = 33
      end
      object grdReportCurrentWeekwoCity: TcxGridDBColumn
        Caption = 'Location'
        DataBinding.FieldName = 'woCity'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'City'
          end>
        Properties.ListSource = dmADOMPCS.dsCities
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 87
      end
      object grdReportCurrentWeeksales_initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'sales_initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 88
      end
      object grdReportCurrentWeekwoCreatedby: TcxGridDBColumn
        Caption = 'Created By'
        DataBinding.FieldName = 'woCreatedby'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 59
      end
      object grdReportCurrentWeekwoBy: TcxGridDBColumn
        Caption = 'Technician'
        DataBinding.FieldName = 'woBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 97
      end
      object grdReportCurrentWeekwoRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'woRegion'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownAutoSize = True
        Properties.KeyFieldNames = 'Region_ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 85
      end
    end
    object grdReportYearToDate: TcxGridDBTableView
      OnDblClick = grdReportYearToDateDblClick
      NavigatorButtons.ConfirmDelete = False
      OnEditing = grdReportYearToDateEditing
      DataController.DataSource = dmErrors.dsWOErrors
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '$,0.0;($-,0.0)'
          Kind = skSum
          Position = spFooter
          Column = grdReportYearToDateErrorCost
        end
        item
          Kind = skCount
          Position = spFooter
          Column = grdReportYearToDateWorkorderDate
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '$,0.00;($-,0.00)'
          Kind = skSum
          Column = grdReportYearToDateErrorCost
        end
        item
          Kind = skCount
          Column = grdReportYearToDatewonum
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.Options = [soNullIgnore]
      DataController.OnCompare = DataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmErrors.styOddRow
      OnCustomDrawColumnHeader = CustomDrawColumnHeader
      OnCustomDrawGroupCell = grdReportYearToDateCustomDrawGroupCell
      object grdReportYearToDateWorkorderDate: TcxGridDBColumn
        Caption = 'Workorder Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 72
      end
      object grdReportYearToDatewonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object grdReportYearToDatewoClass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woClass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 40
      end
      object grdReportYearToDateErrorCode: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'ErrorCode'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'CatID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
      end
      object grdReportYearToDateErrorDept: TcxGridDBColumn
        Caption = 'Sub-Dept'
        DataBinding.FieldName = 'ErrorDept'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'DeptID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
      end
      object grdReportYearToDateSubCategory: TcxGridDBColumn
        Caption = 'Item'
        DataBinding.FieldName = 'SubCategory'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ErrorCatID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 85
      end
      object grdReportYearToDateProblemCode: TcxGridDBColumn
        Caption = 'Problem'
        DataBinding.FieldName = 'ProblemCode'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ErrorID'
        Properties.ListColumns = <
          item
            FieldName = 'ErrorDesc'
          end>
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 110
      end
      object grdReportYearToDateErrorCost: TcxGridDBColumn
        Caption = 'Error Cost'
        DataBinding.FieldName = 'ErrorCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 85
      end
      object grdReportYearToDateComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 456
      end
      object grdReportYearToDateLinkToPDF: TcxGridDBColumn
        Caption = 'Link To PDF'
        DataBinding.FieldName = 'LinkToPDF'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.OnStartClick = grdReportYearToDateLinkToPDFPropertiesStartClick
        Properties.Prefix = ''
        OnGetDataText = grdReportYearToDateLinkToPDFGetDataText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 134
      end
      object grdReportYearToDateLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdReportYearToDateLoginDate: TcxGridDBColumn
        Caption = 'Error Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdReportYearToDateLastChangeDate: TcxGridDBColumn
        Caption = 'Last Change Date'
        DataBinding.FieldName = 'LastChangeDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdReportYearToDateLastChangeBy: TcxGridDBColumn
        Caption = 'Last Change By'
        DataBinding.FieldName = 'LastChangeBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
      end
      object grdReportYearToDateID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
      end
      object grdReportYearToDatecontractor: TcxGridDBColumn
        DataBinding.FieldName = 'contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
      end
      object grdReportYearToDatejobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'jobnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 53
      end
      object grdReportYearToDatepart: TcxGridDBColumn
        DataBinding.FieldName = 'part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Filtering = False
        Width = 41
      end
      object grdReportYearToDatewoCity: TcxGridDBColumn
        Caption = 'Location'
        DataBinding.FieldName = 'woCity'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'City'
          end>
        Properties.ListSource = dmADOMPCS.dsCities
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdReportYearToDatesales_initial: TcxGridDBColumn
        Caption = 'Sales Initials'
        DataBinding.FieldName = 'sales_initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 56
      end
      object grdReportYearToDatewoCreatedby: TcxGridDBColumn
        Caption = 'Created By'
        DataBinding.FieldName = 'woCreatedby'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
      end
      object grdReportYearToDatewoBy: TcxGridDBColumn
        Caption = 'Technician'
        DataBinding.FieldName = 'woBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 99
      end
      object grdReportYearToDatewoRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'woRegion'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'Region_ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 55
      end
    end
    object grdReportLastWeek: TcxGridDBTableView
      OnDblClick = grdReportYearToDateDblClick
      NavigatorButtons.ConfirmDelete = False
      OnEditing = grdReportYearToDateEditing
      DataController.DataSource = dmErrors.dsWOErrors
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '$,0.00;($-,0.00)'
          Kind = skSum
          Position = spFooter
          Column = grdReportLastWeekErrorCost
        end
        item
          Kind = skCount
          Position = spFooter
          Column = grdReportLastWeekWorkorderDate
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = grdReportLastWeekWorkorderDate
        end
        item
          Format = '$,0.00;($-,0.00'
          Kind = skSum
          Column = grdReportLastWeekErrorCost
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmErrors.styOddRow
      OnCustomDrawColumnHeader = CustomDrawColumnHeader
      OnCustomDrawGroupCell = grdReportYearToDateCustomDrawGroupCell
      object grdReportLastWeekWorkorderDate: TcxGridDBColumn
        Caption = 'Workorder Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdReportLastWeekwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object grdReportLastWeekErrorCode: TcxGridDBColumn
        Caption = 'Main Department'
        DataBinding.FieldName = 'MainDept'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'CatID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsErrorDepartment
        Properties.ReadOnly = True
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
      end
      object grdReportLastWeekErrorDept: TcxGridDBColumn
        Caption = 'Main Item'
        DataBinding.FieldName = 'MainItem'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'DeptID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsErrorItems
        Properties.ReadOnly = True
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
      end
      object grdReportLastWeekSubCategory: TcxGridDBColumn
        Caption = 'Specific Item'
        DataBinding.FieldName = 'SpecificItem'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ErrorCatID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsSpecificItem
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 85
      end
      object grdReportLastWeekProblemCode: TcxGridDBColumn
        Caption = 'Main Error'
        DataBinding.FieldName = 'MainError'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'MainErrorID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsMainError
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 110
      end
      object grdReportLastWeekErrorCost: TcxGridDBColumn
        Caption = 'Error Cost'
        DataBinding.FieldName = 'ErrorCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 85
      end
      object grdReportLastWeekComments: TcxGridDBColumn
        DataBinding.FieldName = 'ErrorComments'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 492
      end
      object grdReportLastWeekLinkToPDF: TcxGridDBColumn
        Caption = 'Error Related Documents'
        DataBinding.FieldName = 'ErrorDocLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.OnStartClick = grdReportYearToDateLinkToPDFPropertiesStartClick
        Properties.Prefix = ''
        OnGetDisplayText = grdReportLastWeekLinkToPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 112
      end
      object grdReportLastWeekLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdReportLastWeekLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdReportLastWeekLastChangeBy: TcxGridDBColumn
        Caption = 'Last Change By'
        DataBinding.FieldName = 'LastChangeBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
      end
      object grdReportLastWeekLastChangeDate: TcxGridDBColumn
        Caption = 'Last Change Date'
        DataBinding.FieldName = 'LastChangeDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdReportLastWeekID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
      end
      object grdReportLastWeekcontractor: TcxGridDBColumn
        DataBinding.FieldName = 'contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
      end
      object grdReportLastWeekjobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'jobnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
      end
      object grdReportLastWeekpart: TcxGridDBColumn
        DataBinding.FieldName = 'part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Filtering = False
        Width = 55
      end
      object grdReportLastWeekwoCity: TcxGridDBColumn
        Caption = 'Location'
        DataBinding.FieldName = 'woCity'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'City'
          end>
        Properties.ListSource = dmADOMPCS.dsCities
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdReportLastWeeksales_initial: TcxGridDBColumn
        Caption = 'Sales Initials'
        DataBinding.FieldName = 'sales_initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 49
      end
      object grdReportLastWeekwoCreatedby: TcxGridDBColumn
        Caption = 'Created By'
        DataBinding.FieldName = 'woCreatedby'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 76
      end
      object grdReportLastWeekwoBy: TcxGridDBColumn
        Caption = 'Technician'
        DataBinding.FieldName = 'woBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 97
      end
    end
    object Level1: TcxGridLevel
      GridView = grdReportLastWeek
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 908
    Top = 0
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 940
    Top = 0
  end
  inherited tmrCheckUpdate: TTimer
    Left = 876
    Top = 0
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 820
    Top = 1
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdReport
      DateFormat = 1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Workorder Error Report'
      ReportDocument.CreationDate = 40410.332195752310000000
      ReportTitle.Font.Charset = ANSI_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -19
      ReportTitle.Font.Name = 'Tahoma'
      ReportTitle.Font.Style = [fsBold]
      ReportTitle.Text = 'Workorder Errors Report'
      ShrinkToPageWidth = True
      AssignedFormatValues = [fvDate]
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 748
  end
  object imgLstButtonGlyphs: TImageList
    Height = 32
    Width = 32
    Left = 782
    Bitmap = {
      494C01010E001000040020002000FFFFFFFFFF00FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000800000008000000001002000000000000000
      0100000000000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00003131310031313100313131003131310031313100A5A5A500A5A5A500A5A5
      A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
      A500A5A5A500A5A5A50031313100313131003131310031313100000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000007373
      73008C8C8C008C8C8C00737373007373730073737300FF000000FF0000008C8C
      8C008C8C8C008C8C8C008C8C8C008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31004242420039393900393939003939390039393900B5B5B500C6C6C6003939
      390052525200525252005A5A5A0039393900D6D6D600D6D6D600D6D6D600D6D6
      D600D6D6D600D6D6D60031313100313131003131310021212100212121000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000007373
      73009C9C9C009C9C9C008C8C8C008C8C8C008C8C8C007373730073737300FF00
      0000FF000000FF0000008C8C8C008C8C8C008C8C8C008C8C8C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31004242420042424200424242003939390039393900B5B5B500C6C6C6003939
      39004A4A4A00525252005252520039393900D6D6D600D6D6D600D6D6D600D6D6
      D600D6D6D600D6D6D60029292900313131003131310021212100292929002121
      2100000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000737373008C8C
      8C00ADADAD00ADADAD009C9C9C009C9C9C009C9C9C008C8C8C008C8C8C007373
      73007373730073737300FF000000FF0000008C8C8C008C8C8C008C8C8C000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31004242420042424200424242004242420039393900B5B5B500C6C6C6003939
      3900424242004A4A4A005252520039393900D6D6D600D6D6D600D6D6D600D6D6
      D600D6D6D600D6D6D60029292900292929003131310021212100292929002929
      2900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000737373009C9C
      9C00BDBDBD00BDBDBD00ADADAD00ADADAD00ADADAD009C9C9C009C9C9C008C8C
      8C008C8C8C008C8C8C007373730073737300FF000000FF0000008C8C8C008C8C
      8C008C8C8C008C8C8C0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31004242420042424200424242004242420039393900B5B5B500BDBDBD003939
      390039393900424242004A4A4A0039393900CECECE00D6D6D600D6D6D600D6D6
      D600D6D6D600D6D6D60029292900292929002929290021212100292929002929
      2900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF000000737373008C8C8C00ADAD
      AD00CECECE00737373007373730073737300BDBDBD00BDBDBD00ADADAD009C9C
      9C009C9C9C009C9C9C008C8C8C008C8C8C007373730073737300FF000000FF00
      0000FF0000008C8C8C008C8C8C00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31004242420042424200424242004242420039393900B5B5B500BDBDBD003939
      390039393900393939004242420039393900CECECE00CECECE00D6D6D600D6D6
      D600D6D6D600D6D6D60021212100292929002929290021212100292929002929
      2900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF000000737373009C9C9C00BDBD
      BD00DEDEDE0073737300FFFFFF00FFFFFF007373730073737300BDBDBD00ADAD
      AD00ADADAD00ADADAD009C9C9C009C9C9C008C8C8C008C8C8C00737373007373
      730073737300FF0000008C8C8C008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31004242420042424200424242004242420039393900B5B5B500BDBDBD003939
      390031313100393939003939390039393900C6C6C600CECECE00CECECE00D6D6
      D600D6D6D600D6D6D60021212100212121002929290021212100292929002929
      2900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000737373008C8C8C00ADADAD00CECE
      CE0073737300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00737373007373
      730073737300BDBDBD00ADADAD00ADADAD009C9C9C009C9C9C008C8C8C008C8C
      8C008C8C8C0073737300737373008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31004A4A4A004A4A4A00424242004242420039393900B5B5B500B5B5B5003939
      390031313100313131003131310039393900C6C6C600C6C6C600CECECE00CECE
      CE00CECECE00D6D6D60021212100212121002121210021212100292929002929
      2900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000737373009C9C9C00BDBDBD007373
      7300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF007373730073737300BDBDBD00ADADAD00ADADAD009C9C9C009C9C
      9C009C9C9C008C8C8C008C8C8C008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31004A4A4A004A4A4A004A4A4A004242420039393900B5B5B500B5B5B500B5B5
      B500BDBDBD00BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600C6C6C600CECE
      CE00CECECE00CECECE0021212100212121002121210021212100292929002929
      2900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF000000737373008C8C8C00ADADAD0073737300FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      FF000000FF00FFFFFF00FFFFFF007373730073737300BDBDBD00ADADAD00ADAD
      AD00ADADAD009C9C9C009C9C9C008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31004A4A4A004A4A4A004A4A4A004A4A4A003939390039393900393939003939
      3900393939003939390039393900393939003939390039393900393939003939
      3900393939003939390039393900393939003939390031313100313131002929
      2900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF000000737373009C9C9C0073737300EFEFEF00EFEF
      EF00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000FF00FFFFFF00FFFFFF00FFFFFF0073737300737373007373
      7300BDBDBD00ADADAD00ADADAD008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31004A4A4A004A4A4A004A4A4A004A4A4A004A4A4A0042424200424242004242
      4200424242004242420042424200393939003939390039393900393939003939
      3900393939003131310031313100313131003131310031313100313131002929
      2900000000000000000000000000000000000000000000000000000000000000
      000000000000FF000000737373008C8C8C0073737300CECECE00CECECE00DEDE
      DE00DEDEDE00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000FF000000FF000000FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF007373730073737300BDBDBD008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31004A4A4A004A4A4A004A4A4A004A4A4A004A4A4A004A4A4A00424242004242
      4200424242004242420042424200424242003939390039393900393939003939
      3900393939003939390031313100313131003131310031313100313131002929
      2900000000000000000000000000000000000000000000000000000000000000
      0000FF000000737373008C8C8C0073737300BDBDBD00BDBDBD00BDBDBD00CECE
      CE00CECECE00DEDEDE00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00737373008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      3100525252004A4A4A00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0031313100313131002929
      2900000000000000000000000000000000000000000000000000000000000000
      0000FF0000008C8C8C0073737300DEDEDE00CECECE00CECECE00CECECE00BDBD
      BD00BDBDBD00CECECE00DEDEDE00EFEFEF00EFEFEF00EFEFEF000000FF000000
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00737373008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005252520052525200F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0031313100313131002929
      290000000000000000000000000000000000000000000000000000000000FF00
      00007373730073737300EFEFEF00EFEFEF00DEDEDE00DEDEDE00DEDEDE00CECE
      CE00CECECE00BDBDBD00CECECE00DEDEDE00DEDEDE000000FF000000FF00EFEF
      EF00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00737373008C8C8C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005252520052525200F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0031313100313131002929
      290000000000000000000000000000000000000000000000000000000000FF00
      000073737300FFFFFF00FFFFFF00FFFFFF00EFEFEF00EFEFEF00EFEFEF00DEDE
      DE00DEDEDE00CECECE000000FF00BDBDBD000000FF000000FF00CECECE00DEDE
      DE00DEDEDE00EFEFEF00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00737373008C8C8C0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005252520052525200F7F7FF00B59C8400B59C8400B59C8400B59C8400B59C
      8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C
      8400B59C8400B59C8400B59C8400B59C8400F7F7FF0039393900313131002929
      2900000000000000000000000000000000000000000000000000FF0000000000
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEF
      EF00EFEFEF00DEDEDE000000FF000000FF000000FF00BDBDBD00BDBDBD00CECE
      CE00CECECE00DEDEDE00DEDEDE00EFEFEF00EFEFEF00EFEFEF00EFEFEF007373
      73008C8C8C000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005252520052525200F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0039393900393939002929
      2900000000000000000000000000000000000000000000000000FF000000FFFF
      0000FFFF0000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00EFEFEF000000FF000000FF00DEDEDE00CECECE00CECECE00BDBD
      BD00BDBDBD00CECECE00CECECE00DEDEDE00DEDEDE00DEDEDE00737373008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005A5A5A0052525200F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0039393900393939002929
      29000000000000000000000000000000000000000000FF000000FFFF0000FFFF
      0000FF000000FF000000FF000000FF0000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000FF00EFEFEF00EFEFEF00DEDEDE00DEDEDE00CECE
      CE00CECECE00BDBDBD00BDBDBD00CECECE00CECECE00737373008C8C8C000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005A5A5A005A5A5A00F7F7FF00B59C8400B59C8400B59C8400B59C8400B59C
      8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C
      8400B59C8400B59C8400B59C8400B59C8400F7F7FF0039393900393939002929
      29000000000000000000000000000000000000000000FF000000FFFF0000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00EFEFEF00DEDE
      DE00DEDEDE00CECECE00CECECE00BDBDBD00737373008C8C8C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005A5A5A005A5A5A00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0039393900393939002929
      29000000000000000000000000000000000000000000FFFF0000FFFF0000FF00
      0000FF000000FF000000009C9C0000636300FF000000FF000000FF000000FF00
      0000FF0000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEF
      EF00EFEFEF00DEDEDE00DEDEDE00737373008C8C8C0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005A5A5A005A5A5A00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0042424200393939002929
      29000000000000000000000000000000000000000000FFFF0000FFFF0000FF00
      0000FF000000FF00000000FFFF00009C9C00FF000000FF000000FF000000FF00
      0000FF000000FF000000FF0000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00EFEFEF00737373008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005A5A5A005A5A5A00F7F7FF00B59C8400B59C8400B59C8400B59C8400B59C
      8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C
      8400B59C8400B59C8400B59C8400B59C8400F7F7FF0042424200424242002929
      29000000000000000000000000000000000000000000FFFF0000FF000000FFFF
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF00000000000000000000000000
      0000FFFFFF00737373008C8C8C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      3100636363005A5A5A00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0042424200424242002929
      2900000000000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF0000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000737373000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31006363630063636300F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0029292900848484002929
      2900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFF0000FFFF0000FFFF0000FF000000FF000000FF00
      0000FF000000FF000000FF000000009C9C0000636300FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31006363630063636300C65A0800C65A0800C65A0800C65A0800C65A0800C65A
      0800C65A0800C65A0800C65A0800C65A0800C65A0800C65A0800C65A0800C65A
      0800C65A0800C65A0800C65A0800C65A0800C65A080000000000000000002929
      2900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000FFFF0000FFFF
      0000FF000000FF000000FF00000000FFFF00009C9C00FF000000FF000000FF00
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
      00003131310031313100E77B1800E77B1800E77B1800E77B1800E77B1800E77B
      1800E77B1800E77B1800E77B1800E77B1800E77B1800E77B1800E77B1800E77B
      1800E77B1800E77B1800E77B1800E77B1800E77B180029292900292929000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF0000FF000000FF000000FF000000FF000000FF0000000000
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
      00000000000000000000FFFF0000FFFF0000FFFF0000FF000000FF0000000000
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
      000000000000000000000000000000000000000000000000000000000000FFE7
      AD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007B7BCE001010AD001010AD005A5AC6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009494DE009494D600000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000008484
      DE000010BD001042EF001039D6000821BD000000AD005A5ACE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008484DE000008AD000010AD001010A5008C8CD60000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000000808
      B500184AFF00184AFF001842F7001042EF001039D6000818B5001818B5000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      D6000008B5000839F7000839E7000029C6000010AD000000A5004242B5000000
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
      00000000000000000000000000000000000000000000000000009494DE000821
      CE001852FF00184AFF00184AFF00184AFF001842F7001042E7000829BD000000
      AD009494E70000000000000000000000000000000000000000007373D6000008
      B5000842F7000839F7000839EF000839EF000831E7000831D6000010A5004A4A
      B500000000000000000000000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000000000003939BD00214A
      F700295AFF002152FF00184AFF00184AFF00184AFF00184AF7001842EF001039
      CE000008AD006B6BD6000000000000000000000000007373D6000008B5001042
      F7001042F7000842F7000839F7000839F7000839EF000831EF000831D6000008
      A5007373CE000000000000000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000000000009494E7000808
      B5002142EF00295AFF002152FF002152FF001852FF001852FF00184AFF00184A
      F7001042D6000010AD005252C600000000006B6BD6000008BD001042FF001042
      F7001042F7001042F7000839F7000839F7000839F7000839EF000831EF000829
      CE0000009C000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000009494
      DE001021CE002963FF00215AFF002152FF002152FF002152FF002152FF00184A
      FF00184AF7001042DE000810AD002121AD000010BD00184AFF001042FF001042
      FF001042FF001042F7001042F7000839F7000839F7000839F7000839EF000831
      E7000018B5008484CE0000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000006B6B
      D6001839E7002963FF00295AFF00295AFF00215AFF002152FF002152FF002152
      FF002152FF00184AF7001842E7000821CE00184AFF00184AFF00184AFF001042
      FF001042FF001042FF001042F7001042F7000839F7000839F7000839F7000839
      F7000018BD005A5AC60000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000004A4A
      D600315AF700396BFF003163FF00295AFF00295AFF00295AFF00295AFF00295A
      FF002152FF002152FF00184AF700184AF700184AFF00184AFF00184AFF00184A
      FF001042FF001042FF001042FF001042F7001042F7001042F7000839F7000008
      B5004A4AC6000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000007373
      E7000810C6003963F7004273FF003163FF003163FF00295AFF00295AFF00295A
      FF00295AFF00215AFF002152FF002152FF001852FF00184AFF00184AFF00184A
      FF00184AFF001042FF001042FF001042F7001042FF000839EF000000AD008C8C
      DE00000000000000000000000000000000000000000000000000008C00000084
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
      0000000000001818BD002139DE00427BFF00396BFF003163FF003163FF00295A
      FF00295AFF00295AFF00295AFF002152FF002152FF001852FF00184AFF00184A
      FF00184AFF00184AFF00104AFF00104AFF000831E7001010AD00000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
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
      000000000000000000006363D6000808BD00396BF7004273FF00396BFF003163
      FF002963FF00295AFF00295AFF00295AFF00215AFF002152FF002152FF00184A
      FF00184AFF00184AFF00184AFF000829D6002121B50000000000000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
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
      0000000000000000000000000000000000001818BD002139DE004A7BFF00396B
      FF003163FF003163FF00295AFF00295AFF00295AFF002152FF002152FF001852
      FF00184AFF00184AFF000829D6002929B5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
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
      000000000000000000000000000000000000000000005252CE001018C6004273
      FF00396BFF003163FF003163FF00295AFF00295AFF00295AFF00215AFF002152
      FF00184AFF001029D6002121B500000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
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
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000810BD004273
      FF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295AFF002152
      FF00184AF7001039D6000000AD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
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
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004242CE003152EF004273
      FF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295A
      FF002152FF00184AEF001029BD001818B5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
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
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000808C6004A7BFF004273
      FF00396BFF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295A
      FF00215AFF001852FF00184AE7000818B5005252CE0000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000005A5ADE00314AE7004A7BFF004273
      FF004273FF003973FF00396BFF00396BFF00396BFF00396BFF003163FF00295A
      FF00295AFF002152FF00184AF7001842DE000008AD009C9CE700000000000000
      0000000000000000000000000000000000000000000000000000008C0000ADFF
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000808BD005284FF004A7BFF004273
      FF004273FF004273FF00396BFF00396BFF00294AEF004273FF00396BFF003163
      FF00295AFF00295AFF002152FF00184AF7001031CE000808B500000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000008C8CE7002139DE005284FF004A7BFF004A7B
      FF004273FF004273FF00396BFF002952F7000808B5000810C6004273FF00396B
      FF00295AFF00295AFF002152FF00184AFF00184AEF000821B5003939C6000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000002929CE00527BF7005284FF004A7BFF004A7B
      FF004A7BFF004273FF00396BFF000008BD00000000008484E7000810C6004273
      FF003163FF00295AFF002152FF002152FF00184AF7001842DE000008AD008C8C
      DE00000000000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000810CE006394FF005284FF00527BFF004A7B
      FF004A7BFF004273FF001029D6007B7BDE0000000000000000008484E7000818
      C6004273FF003163FF00295AFF002152FF00184AFF00184AF7001039CE000808
      B500000000000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000007B7BE700314AE7006394FF005284FF005284FF00527B
      FF004A7BFF00315AF7002929C600000000000000000000000000000000007373
      DE001021CE003973FF002963FF002152FF002152FF00184AFF001842EF000821
      BD003939C6000000000000000000000000000000000000000000000000000000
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
      000000000000000000002929D6006B94FF006394FF005A8CFF005284FF00527B
      FF004A7BFF000008C60000000000000000000000000000000000000000000000
      00005A5AD6001829D600396BFF00295AFF002152FF00184AFF00184AF7001042
      DE000008B5008C8CDE0000000000000000000000000000000000000000000000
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
      000000000000000000005252DE003952E7007BADFF006394FF005A8CFF005284
      FF002142E7005252DE0000000000000000000000000000000000000000000000
      0000000000003939CE001839DE00316BFF002152FF001852FF00184AFF00184A
      FF001039E7001010B50000000000000000000000000000000000000000000000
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
      00000000000000000000000000004242D6002129D6005A7BF700739CFF005284
      FF000808C6000000000000000000000000000000000000000000000000000000
      000000000000000000002929C6002142EF002963FF002152FF00184AFF000821
      DE000808BD006B6BDE0000000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000A5A5EF004A4ADE000810CE001821
      D6008484E7000000000000000000000000000000000000000000000000000000
      00000000000000000000000000001818C6001839E7000810CE002121BD008484
      DE00000000000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000007B7B
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003131C600ADADE700000000000000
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
      2800000080000000800000000100010000000000000800000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFFFFE0FFFF0000000000000000
      FFFFFFFFFFE01FFF0000000000000000FFFFFFFFFFE007FF0000000000000000
      F000003FFFC000FF0000000000000000E000001FFFC0003F0000000000000000
      E000000FFF80001F0000000000000000E000000FFF8000030000000000000000
      E000000FFF0000000000000000000000E000000FFF0000000000000000000000
      E000000FFE0000000000000000000000E000000FFE0000000000000000000000
      E000000FFC0000000000000000000000E000000FFC0000000000000000000000
      E000000FF80000000000000000000000E000000FF00000000000000000000000
      E000000FF00000000000000000000000E000000FE00000010000000000000000
      E000000FE00000030000000000000000E000000FC00000070000000000000000
      E000000FC000000F0000000000000000E000000F8000001F0000000000000000
      E000000F8000003F0000000000000000E000000F0000007F0000000000000000
      E000000F000000FF0000000000000000E000000F000001FF0000000000000000
      E000000F800003FF0000000000000000E000000FF00007FF0000000000000000
      E000000FFC0007FF0000000000000000F000001FFF800FFF0000000000000000
      FFFFFFFFFFF00FFF0000000000000000FFFFFFFFFFFC1FFF0000000000000000
      FFFFFFFFFFFFBFFF0000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFFFFFFFF0FFF9FFFFE007FF
      FFC7FFFFFFFFFFFFE03FF07FFFE007FFFF83FFFFFFFFFFFFE01FE01FFFE007FF
      FF03FFFFFFFFFFFFC007C00FFFE007FFFE01FFFFFFFFFFFFC0038007FFE007FF
      FC00FFFFFFFFFFFFC0010007FFE007FFF8007FFFFFC007FFE0000003FFE007FF
      F0003FFFFFDFF7FFE0000003FFE007FFE0001FFFFFD077FFE0000007FFE007FF
      C0000FFFFFD017FFE000000FC0000003FC00FFFFFFD017FFF800003FC0000003
      FC00FFFFFFD017FFFC00007FC0000003FC00FFFFFFD017FFFF0000FFC0000003
      FC00FC1FFFD017FFFF8001FFC0000003FC00FC1FFFD017FFFFC001FFC0000003
      FC00FC1FFFD017FFFF8000FFC0000003FC00FC1FFFDC37FFFF80007FC0000003
      FC00C001FFDC37FFFF00003FC0000003FC00C001FFC007FFFF00003FC0000003
      FC00C001FFFC3FFFFE00001FFFE007FFFC00C001FFFC3FFFFE00800FFFE007FF
      FC00C001FFFC3FFFFE00C00FFFE007FFFC00FC1FFFFFFFFFFC01E007FFE007FF
      FC00FC1FFFFFFFFFFC03F003FFE007FFFC00FC1FFFFFFFFFFC03F803FFE007FF
      FC00FC1FFFFFFFFFFE07FC03FFE007FFFC00FFFFFFFFFFFFFF07FE0FFFE007FF
      FC00FFFFFFFFFFFFFFEFFF3FFFE007FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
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
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 980
  end
end
