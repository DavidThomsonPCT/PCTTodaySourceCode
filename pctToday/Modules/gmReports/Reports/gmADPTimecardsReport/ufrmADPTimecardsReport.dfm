inherited frmADPTimecardsReport: TfrmADPTimecardsReport
  Left = 1980
  Top = 25
  Caption = 'ADP Timecards Report'
  ClientHeight = 832
  ClientWidth = 1356
  Position = poMainFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1374
  ExplicitHeight = 873
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 813
    Width = 1356
    ExplicitTop = 813
    ExplicitWidth = 1356
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1356
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 399
      Height = 38
      Align = alNone
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmADPTimecardsReport.imgList
      ParentColor = False
      TabOrder = 0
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
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default Settings'
        Caption = 'btnResetFilters'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = btnResetFiltersClick
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton7: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 11
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTimes
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTimes
      end
      object ToolButton2: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 305
        Top = 0
        Caption = 'btnExport'
        ImageIndex = 13
        OnClick = btnExportClick
      end
      object ToolButton3: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 352
        Top = 0
        Hint = 'Select a specified date range'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
      object ToolButton5: TToolButton
        Left = 391
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 5
        Style = tbsSeparator
      end
    end
    object lblDateRange: TcxLabel
      Left = 411
      Top = -3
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
      Height = 38
      Width = 117
      AnchorX = 470
      AnchorY = 16
    end
    object btnImport: TButton
      Left = 584
      Top = 9
      Width = 125
      Height = 25
      Caption = 'Import Timecard'
      TabOrder = 2
      OnClick = btnImportClick
    end
    object btnLoadTimecards: TButton
      Left = 731
      Top = 10
      Width = 125
      Height = 25
      Caption = 'Load ADP Timecards'
      TabOrder = 3
      Visible = False
      OnClick = btnLoadTimecardsClick
    end
    object btnUploadTimecards: TButton
      Left = 872
      Top = 9
      Width = 161
      Height = 25
      Caption = 'Upload Timecards to Database'
      Enabled = False
      TabOrder = 4
      Visible = False
      OnClick = btnUploadTimecardsClick
    end
  end
  object cxPageControl1: TcxPageControl [2]
    Left = 0
    Top = 41
    Width = 1356
    Height = 772
    Align = alClient
    TabOrder = 2
    Properties.ActivePage = tsImport
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 768
    ClientRectLeft = 4
    ClientRectRight = 1352
    ClientRectTop = 24
    object tsReport: TcxTabSheet
      Caption = 'tsReport'
      ImageIndex = 0
      object cxTabControl1: TcxTabControl
        Left = 0
        Top = 0
        Width = 1348
        Height = 24
        Align = alTop
        TabOrder = 0
        Properties.CustomButtons.Buttons = <>
        Properties.TabIndex = 0
        Properties.Tabs.Strings = (
          'Current Week'
          'Last Week'
          'Date Range - By Week'
          'Date Range - By Month'
          'Date Range - By Quarter'
          'Date Range - By Year')
        OnChange = cxTabControl1Change
        ClientRectBottom = 24
        ClientRectLeft = 4
        ClientRectRight = 1344
        ClientRectTop = 24
      end
      object grdTimes: TcxGrid
        Left = 0
        Top = 24
        Width = 1348
        Height = 720
        Align = alClient
        TabOrder = 1
        object tvTimes: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvTimesEditing
          DataController.DataSource = dsOverview
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Format = ',0;(,0)'
              Kind = skCount
              Position = spFooter
              Column = tvTimesLastName
            end
            item
              Format = ',0.00;(,0.00)'
              Kind = skSum
              Position = spFooter
              Column = tvTimesHours
            end
            item
              Format = ',0.00;(,0.00)'
              Kind = skSum
              Position = spFooter
              Column = tvTimesCalcHours
            end
            item
              Format = ',0;(,0)'
              Kind = skSum
              Position = spFooter
              Column = tvTimesLunchAdjustment
            end
            item
              Format = ',0;(,0)'
              Kind = skSum
              Position = spFooter
              Column = tvTimesCalcLunchTaken
            end
            item
              Format = ',0.00;(,0.00)'
              Kind = skSum
              Position = spFooter
              Column = tvTimesCalcTotalHours
            end
            item
              Format = ',0.00;(,0.00)'
              Kind = skSum
              Position = spFooter
              Column = tvTimesHourDiff
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvTimesLastName
            end
            item
              Format = ',0.00;(,0.00)'
              Kind = skSum
              Column = tvTimesHours
            end
            item
              Format = ',0.00;(,0.00)'
              Kind = skSum
              Column = tvTimesCalcHours
            end
            item
              Format = ',0;(,0)'
              Kind = skSum
              Column = tvTimesCalcLunchTaken
            end
            item
              Format = ',0.00;(,0.00)'
              Kind = skSum
              Column = tvTimesCalcTotalHours
            end
            item
              Format = ',0.00;(,0.00)'
              Kind = skSum
              Column = tvTimesHourDiff
            end
            item
              Format = ',0;(,0)'
              Kind = skSum
              Column = tvTimesLunchAdjustment
            end>
          DataController.Summary.SummaryGroups = <>
          DataController.OnCompare = tvTimesDataControllerCompare
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupFooters = gfAlwaysVisible
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmADPTimecardsReport.styOddRow
          OnCustomDrawColumnHeader = tvTimesCustomDrawColumnHeader
          OnCustomDrawGroupCell = tvTimesCustomDrawGroupCell
          object tvTimesID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvTimesCompanyCode: TcxGridDBColumn
            Caption = 'Company Code   '
            DataBinding.FieldName = 'CompanyCode'
            DataBinding.IsNullValueType = True
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTimesLastName: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'LastName'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object tvTimesFirstName: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'FirstName'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object tvTimesPositionID: TcxGridDBColumn
            Caption = 'Position ID'
            DataBinding.FieldName = 'PositionID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            OnGetDisplayText = tvTimesPositionIDGetDisplayText
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTimesBadgeNumber: TcxGridDBColumn
            Caption = 'Badge#'
            DataBinding.FieldName = 'BadgeNumber'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTimesWorkedDepartment: TcxGridDBColumn
            Caption = 'Worked Department'
            DataBinding.FieldName = 'WorkedDepartment'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvTimesState: TcxGridDBColumn
            DataBinding.FieldName = 'State'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTimesInTime: TcxGridDBColumn
            Caption = 'In-Time'
            DataBinding.FieldName = 'InTime'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy MM:hh AM/PM'
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvTimesOutTime: TcxGridDBColumn
            DataBinding.FieldName = 'OutTime'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy MM:hh AM/PM'
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvTimesOutPunchType: TcxGridDBColumn
            Caption = 'Out Punch Type'
            DataBinding.FieldName = 'OutPunchType'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTimesHours: TcxGridDBColumn
            DataBinding.FieldName = 'Hours'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTimesPayCode: TcxGridDBColumn
            Caption = 'Pay Code'
            DataBinding.FieldName = 'PayCode'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTimesNotes: TcxGridDBColumn
            DataBinding.FieldName = 'Notes'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 250
          end
          object tvTimesTimecardLevelNote: TcxGridDBColumn
            Caption = 'Timecard Level Note'
            DataBinding.FieldName = 'TimecardLevelNote'
            DataBinding.IsNullValueType = True
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTimesLunchWaiverLink: TcxGridDBColumn
            Caption = 'Lunch Waiver Link'
            DataBinding.FieldName = 'LunchWaiverLink'
            DataBinding.IsNullValueType = True
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTimesCalcHours: TcxGridDBColumn
            Caption = 'Calc Hours'
            DataBinding.FieldName = 'CalcHours'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvTimesCalcLunchTaken: TcxGridDBColumn
            Caption = '1st Lunch Time (mins)'
            DataBinding.FieldName = 'CalcLunchTaken'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvTimesLunchAdjustment: TcxGridDBColumn
            Caption = 'Lunch Adjustment (mins)'
            DataBinding.FieldName = 'LunchAdjustment'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvTimesAdjustmentNotes: TcxGridDBColumn
            Caption = 'Adjustment Notes'
            DataBinding.FieldName = 'AdjustmentNotes'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxMemoProperties'
            HeaderAlignmentHorz = taCenter
            Width = 250
          end
          object tvTimesCalcMinutes: TcxGridDBColumn
            Caption = 'Calc Minutes'
            DataBinding.FieldName = 'CalcMinutes'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTimesCalcTotalHours: TcxGridDBColumn
            Caption = 'Total Hours Decimal'
            DataBinding.FieldName = 'CalcTotalHours'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTimesHourDiff: TcxGridDBColumn
            Caption = 'Difference'
            DataBinding.FieldName = 'HourDiff'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvTimesImportedFileName: TcxGridDBColumn
            Caption = 'Imported File Name '
            DataBinding.FieldName = 'ImportedFileName'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
        end
        object lvTimes: TcxGridLevel
          GridView = tvTimes
        end
      end
    end
    object tsImport: TcxTabSheet
      Caption = 'tsImport'
      ImageIndex = 1
      object grdTemp: TcxGrid
        Left = 0
        Top = 0
        Width = 1348
        Height = 744
        Align = alClient
        TabOrder = 0
        object tvTemp: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsTempPunches
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Position = spFooter
              Column = tvTempLastName
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              Column = tvTempHours
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvTempLastName
            end
            item
              Format = ',0.00'
              Kind = skSum
              Column = tvTempHours
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmADPTimecardsReport.styOddRow
          object tvTempCompanyCode: TcxGridDBColumn
            DataBinding.FieldName = 'Company Code'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvTempLastName: TcxGridDBColumn
            DataBinding.FieldName = 'Last Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 175
          end
          object tvTempFirstName: TcxGridDBColumn
            DataBinding.FieldName = 'First Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvTempPositionID: TcxGridDBColumn
            DataBinding.FieldName = 'Position ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvTempWorkedDepartment: TcxGridDBColumn
            Caption = 'Worked Dept.'
            DataBinding.FieldName = 'Worked Department'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTempState: TcxGridDBColumn
            DataBinding.FieldName = 'State'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
          end
          object tvTempIntime: TcxGridDBColumn
            DataBinding.FieldName = 'In time'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvTempOuttime: TcxGridDBColumn
            DataBinding.FieldName = 'Out time'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvTempOutPunchType: TcxGridDBColumn
            DataBinding.FieldName = 'Out Punch Type'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTempHours: TcxGridDBColumn
            DataBinding.FieldName = 'Hours'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvTempPayCode: TcxGridDBColumn
            DataBinding.FieldName = 'Pay Code'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTempNotes: TcxGridDBColumn
            DataBinding.FieldName = 'Notes'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 250
          end
          object tvTempTimecardLevelNote: TcxGridDBColumn
            DataBinding.FieldName = 'Timecard Level Note'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
        end
        object lvTemp: TcxGridLevel
          Caption = 'In/Out Punches'
          GridView = tvTemp
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 626
    Top = 166
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 658
    Top = 166
  end
  inherited tmrCheckUpdate: TTimer
    Left = 594
    Top = 166
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 196
    Top = 200
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 284
    Top = 228
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 222
    Top = 200
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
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
        '[Date & Time Printed]  [Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        '')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 688
    Top = 166
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 722
    Top = 166
  end
  object dsOverview: TDataSource
    DataSet = datOverview
    Left = 74
    Top = 272
  end
  object pmPeriod: TPopupMenu
    Left = 72
    Top = 330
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
    object N1: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 13107448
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
  object OpenDialogPunches: TOpenDialog
    Filter = 'CSV|*.CSV'
    Left = 632
    Top = 280
  end
  object BatchMovePunches: TFDBatchMove
    Mappings = <>
    LogFileName = 'Data.log'
    Left = 632
    Top = 336
  end
  object datTempPunches: TFDQuery
    AfterOpen = datTempPunchesAfterOpen
    Connection = dmADPTimecardsReport.conMPCS
    SQL.Strings = (
      'SELECT  '
      #9'[Company Code]'
      #9',[Last Name]'
      #9',[First Name]'
      #9',[Position ID]'
      #9',[Worked Department]'
      #9',[State] '
      #9',[In time]'
      #9',[Out time]'
      #9',[Out Punch Type]'
      #9',[Hours]'
      #9',[Pay Code]'
      #9',[Notes]'
      #9',[Timecard Level Note]'
      'FROM ADPTimeCardsTemp')
    Left = 608
    Top = 392
  end
  object dsTempPunches: TDataSource
    DataSet = datTempPunches
    Left = 656
    Top = 392
  end
  object cmdUploadPunches: TFDCommand
    Connection = dmADPTimecardsReport.conMPCS
    CommandText.Strings = (
      'DECLARE @FILENAME VARCHAR(250) = :Filename'
      ''
      'IF (OBJECT_ID('#39'TEMPDB..#SummaryChanges'#39') IS NOT NULL)'
      #9'DROP TABLE #SummaryChanges'
      ''
      'CREATE TABLE #SummaryChanges(ChangeType NVARCHAR(10));'
      ''
      'WITH ADPTemp AS '
      #9'(SELECT [Company Code]'
      '      ,[Last Name]'
      '      ,[First Name]'
      '      ,[Position ID]'
      '      ,[Worked Department]'
      '      ,[State]'
      '      ,[In Time]'
      '      ,[Out Time]'
      '      ,[Out Punch Type]'
      '      ,[Hours]'
      '      ,[Pay Code]'
      '      ,[Notes]'
      '      ,[Timecard Level Note] '
      #9' FROM ADPTimeCardsTemp)'
      ''
      'MERGE ADPTimeCards Act '
      'USING ADPTemp Tmp'
      
        #9'ON Act.PositionID = Tmp.[Position ID] AND Act.InTime = Tmp.[In ' +
        'Time] AND Act.OutTime = Tmp.[Out Time]'
      'WHEN NOT MATCHED BY TARGET THEN '
      #9'INSERT '
      #9#9'([CompanyCode]'
      #9#9',[LastName]'
      #9#9',[FirstName]'
      #9#9',[PositionID]'
      #9#9',[WorkedDepartment]'
      #9#9',[State]'
      #9#9',[InTime]'
      #9#9',[OutTime]'
      #9#9',[OutPunchType]'
      #9#9',[Hours]'
      #9#9',[PayCode]'
      #9#9',[Notes]'
      #9#9',[TimecardLevelNote]'
      #9#9',[ImportedFileName])'
      #9'VALUES '
      #9#9'([Company Code]'
      #9#9',[Last Name]'
      #9#9',[First Name]'
      #9#9',[Position ID]'
      #9#9',[Worked Department]'
      #9#9',[State]'
      #9#9',[In Time]'
      #9#9',[Out Time]'
      #9#9',[Out Punch Type]'
      #9#9',[Hours]'
      #9#9',[Pay Code]'
      #9#9',[Notes]'
      #9#9',[Timecard Level Note]'
      #9#9',@FILENAME)'
      ''
      'OUTPUT'
      '   $ACTION ChangeType'
      '    INTO #SummaryChanges'
      '-------------------------------------'
      ';'
      ' '
      
        'SELECT COUNT(ChangeType) AS InsertedRecords FROM #SummaryChanges' +
        ' GROUP BY ChangeType;'
      ''
      'TRUNCATE TABLE ADPTimeCardsTemp'
      '')
    ParamData = <
      item
        Name = 'FILENAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 632
    Top = 457
  end
  object datOverview: TFDQuery
    Connection = dmADPTimecardsReport.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',CompanyCode'
      #9',LastName'
      #9',FirstName'
      #9',PositionID'
      #9',WorkedDepartment'
      #9',State'
      #9',InTime'
      #9',OutTime'
      #9',OutPunchType'
      #9',Hours'
      #9',PayCode'
      #9',Notes'
      #9',TimecardLevelNote'
      #9',LunchWaiverLink'
      #9',LunchAdjustment'
      #9',AdjustmentNotes'
      ' '#9',ImportedFileName'
      #9',DATEDIFF(MINUTE,InTime, OutTime) AS CalcMinutes'
      #9',(DATEDIFF(MINUTE,InTime, OutTime) / 60.0) AS CalcHours'
      
        #9',CASE WHEN PayCode IN ('#39'UNPAID TIME'#39','#39'SICK'#39','#39'BEREAV'#39','#39'FMLA'#39','#39'VA' +
        'CATION'#39','#39'STO'#39','#39'REGSAL'#39','#39'HOLIDAY'#39','#39'COMPANY SHUTDOWN'#39','#39'VACATION'#39','#39 +
        'LACK OF WORK'#39','#39'BEREAV UNPAID'#39') THEN 0 ELSE '
      
        #9#9'CASE WHEN ROUND((DATEDIFF(MINUTE,InTime, OutTime) / 60.0),2) >' +
        ' 6 THEN 40 END END AS CalcLunchTaken'#9#9
      #9',(DATEDIFF(MINUTE,InTime, OutTime) -'
      
        #9' ISNULL((CASE WHEN PayCode IN ('#39'UNPAID TIME'#39','#39'SICK'#39','#39'BEREAV'#39','#39'F' +
        'MLA'#39','#39'VACATION'#39','#39'STO'#39','#39'REGSAL'#39','#39'HOLIDAY'#39','#39'COMPANY SHUTDOWN'#39','#39'VAC' +
        'ATION'#39','#39'LACK OF WORK'#39','#39'BEREAV UNPAID'#39') THEN 0 ELSE '
      
        #9#9'CASE WHEN ROUND((DATEDIFF(MINUTE,InTime, OutTime) / 60.0),2) >' +
        ' 6 THEN 40 END END),0)) / 60.0 AS CalcTotalHours'
      #9',RIGHT(PositionID,6) AS BadgeNumber'
      ' '#9',ROUND(ROUND(Hours,2) - '
      #9#9'ROUND(((DATEDIFF(MINUTE,InTime, OutTime) -'
      
        #9#9#9'ISNULL((CASE WHEN PayCode IN ('#39'UNPAID TIME'#39','#39'SICK'#39','#39'BEREAV'#39','#39 +
        'FMLA'#39','#39'VACATION'#39','#39'STO'#39','#39'REGSAL'#39','#39'HOLIDAY'#39','#39'COMPANY SHUTDOWN'#39','#39'VA' +
        'CATION'#39','#39'LACK OF WORK'#39','#39'BEREAV UNPAID'#39') THEN 0 ELSE '
      
        #9#9#9'CASE WHEN ROUND((DATEDIFF(MINUTE,InTime, OutTime) / 60.0),2) ' +
        '> 6 THEN 40 END END),0)) / 60.0),2),2,2) AS HourDiff'
      'FROM mpcs.dbo.ADPTimeCards'
      
        'WHERE CONVERT(VARCHAR(10), InTime, 120) BETWEEN CONVERT(VARCHAR(' +
        '10), :StartDate, 120) AND CONVERT(VARCHAR(10), :EndDate, 120)'
      '')
    Left = 76
    Top = 225
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45658d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45850d
      end>
  end
end
