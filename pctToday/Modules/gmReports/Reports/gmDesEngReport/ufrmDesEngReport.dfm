inherited frmDesEngReport: TfrmDesEngReport
  Left = 1973
  Top = 13
  Caption = 'Task Tracking Report'
  ClientHeight = 981
  ClientWidth = 1388
  Color = clWindow
  Position = poMainFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1406
  ExplicitHeight = 1022
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 962
    Width = 1388
    ExplicitTop = 962
    ExplicitWidth = 1388
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1388
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmDesEngReport.imgList
    TabOrder = 1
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
      GridLink = cxGrid
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 47
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      OnClick = PCTResetGrid1Click
      GridLink = cxGrid
    end
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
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
    object ToolButton3: TToolButton
      Left = 211
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 0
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
      GridLink = cxGrid
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object ToolButton6: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 10
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 305
      Top = 0
      Hint = 'Export To Excel...'
      Caption = 'btnExport'
      ImageIndex = 15
      ParentShowHint = False
      ShowHint = True
      OnClick = btnExportClick
    end
    object btnDateRange: TToolButton
      Left = 344
      Top = 0
      Caption = 'btnDateRange'
      ImageIndex = 10
      OnClick = btnDateRangeClick
    end
    object lblDateRange: TcxLabel
      Left = 383
      Top = 0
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
      TabOrder = 0
      Height = 38
      Width = 117
      AnchorX = 442
      AnchorY = 19
    end
    object ToolButton4: TToolButton
      Left = 500
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 9
      Style = tbsSeparator
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1388
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year'
      'Date Range - By Sales Rep'
      'Date Range - By Task')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1384
    ClientRectTop = 24
  end
  object cxGrid: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1388
    Height = 899
    Align = alClient
    TabOrder = 3
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvYearToDate: TcxGridDBTableView
      OnEditing = gvYearToDateEditing
      DataController.DataSource = dmDesEngReport.dsDesEngReport
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvYearToDateJobNum
        end
        item
          Kind = skSum
          Position = spFooter
          Column = gvYearToDateTimeOnTask
        end
        item
          Format = ',0.00;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvYearToDateLF_Size_Final
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = gvYearToDateFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skMax
          Position = spFooter
          Column = gvYearToDateLF_SIZE
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skMax
          Position = spFooter
          Column = gvYearToDateSales_Amount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = gvYearToDatebidamount
        end
        item
          Position = spFooter
          Column = gvYearToDateLoggedInBy
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvYearToDateLF_SIZE2
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvYearToDateJobNum
        end
        item
          Kind = skSum
          Column = gvYearToDateTimeOnTask
        end
        item
          Format = ',0.00;(,0)'
          Kind = skSum
          Column = gvYearToDateLF_Size_Final
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = gvYearToDateFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Column = gvYearToDateLF_SIZE
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = gvYearToDateSales_Amount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = gvYearToDatebidamount
        end
        item
          Column = gvYearToDateLoggedInBy
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvYearToDateLF_SIZE2
        end>
      DataController.Summary.Options = [soNullIgnore]
      DataController.Summary.OnAfterSummary = gvYearToDateDataControllerSummaryAfterSummary
      DataController.OnCompare = gvLastWeekDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmDesEngReport.styOddRow
      OnCustomDrawColumnHeader = gvLastWeekCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvLastWeekCustomDrawGroupCell
      object gvYearToDateJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDateTimeID: TcxGridDBColumn
        Caption = 'Time ID'
        DataBinding.FieldName = 'TimeID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDateScheduleID: TcxGridDBColumn
        Caption = 'Schedule ID'
        DataBinding.FieldName = 'ScheduleID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDateJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDatePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvYearToDateContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvYearToDateJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvYearToDateJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvYearToDateSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDateDepartment: TcxGridDBColumn
        Caption = 'Department Tasks'
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvYearToDateLF_SIZE: TcxGridDBColumn
        Caption = 'Sales LF'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvYearToDateLF_SIZE2: TcxGridDBColumn
        Caption = 'Sales LF 2'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object gvYearToDatebidamount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'bidamount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateApproved_Sales: TcxGridDBColumn
        Caption = 'Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvYearToDateLF_Size_Final: TcxGridDBColumn
        Caption = 'Final LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvYearToDateFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
      object gvYearToDateTaskName: TcxGridDBColumn
        Caption = 'Task'
        DataBinding.FieldName = 'TaskName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object gvYearToDateTimeOnTask: TcxGridDBColumn
        Caption = 'Time On Task'
        DataBinding.FieldName = 'TimeOnTask'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDatePercentComplete: TcxGridDBColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0%'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvYearToDateRequest_Comments: TcxGridDBColumn
        Caption = 'Task Comments'
        DataBinding.FieldName = 'Request_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvYearToDateLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By (User)'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvYearToDateGroupName: TcxGridDBColumn
        Caption = 'Logged In By (Department)'
        DataBinding.FieldName = 'GroupName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvYearToDateComments: TcxGridDBColumn
        Caption = 'Hours on Task Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvYearToDatebidresultdate: TcxGridDBColumn
        Caption = 'Lost Bid Date'
        DataBinding.FieldName = 'bidresultdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDatebidresult: TcxGridDBColumn
        Caption = 'Lost Bid Reason'
        DataBinding.FieldName = 'bidresult'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 75
      end
      object gvYearToDateTask_Cancelled_Date: TcxGridDBColumn
        Caption = 'Task Cancelled Date'
        DataBinding.FieldName = 'Task_Cancelled_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvYearToDateCloseReason: TcxGridDBColumn
        Caption = 'Close Reason'
        DataBinding.FieldName = 'CloseReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvYearToDateRework_Hours: TcxGridDBColumn
        Caption = 'Rework Hours'
        DataBinding.FieldName = 'Rework_Hours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvYearToDateRework_Comments: TcxGridDBColumn
        Caption = 'Rework Comments'
        DataBinding.FieldName = 'Rework_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvYearToDateEst_TimeOnTask: TcxGridDBColumn
        Caption = 'Est Time On Task'
        DataBinding.FieldName = 'Est_TimeOnTask'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvYearToDateJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
    end
    object Level1: TcxGridLevel
      GridView = gvYearToDate
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 1068
    Top = 174
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 1100
    Top = 174
  end
  inherited tmrCheckUpdate: TTimer
    Left = 1036
    Top = 174
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid
    PopupMenus = <>
    Left = 1074
    Top = 6
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 1140
    Top = 7
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = cxGrid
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
        '[Date & Time Printed][Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Task Tracking Report')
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
    Left = 1210
    Top = 8
  end
end
