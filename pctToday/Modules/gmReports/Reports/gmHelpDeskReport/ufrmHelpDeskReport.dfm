inherited frmHelpDeskReport: TfrmHelpDeskReport
  Left = 1944
  Top = 24
  Caption = 'Help Desk Report'
  ClientHeight = 993
  ClientWidth = 1805
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1823
  ExplicitHeight = 1034
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 974
    Width = 1805
    ExplicitTop = 974
    ExplicitWidth = 1785
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1805
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clMenuBar
    GradientEndColor = clBtnFace
    Images = dmHelpDeskReport.imgList
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 1785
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
      GridLink = grdHelpdesk
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 47
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdHelpdesk
    end
    object ToolButton3: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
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
    object ToolButton4: TToolButton
      Left = 211
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 5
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
      GridLink = grdHelpdesk
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdHelpdesk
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
      ImageIndex = 15
      OnClick = btnExportClick
    end
    object btnDateRange: TToolButton
      Left = 344
      Top = 0
      Hint = 'Select a specified date range'
      ImageIndex = 10
      ParentShowHint = False
      ShowHint = True
      OnClick = btnDateRangeClick
    end
    object ToolButton5: TToolButton
      Left = 383
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 10
      Style = tbsSeparator
    end
    object lblDateRange: TcxLabel
      Left = 391
      Top = 10
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 0
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1805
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
      '')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ExplicitWidth = 1785
    ClientRectBottom = 24
    ClientRectRight = 1805
    ClientRectTop = 24
  end
  object grdHelpdesk: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1805
    Height = 911
    Align = alClient
    TabOrder = 3
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 1785
    object tvHelpdesk: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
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
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsHelpdesk
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvHelpdeskID
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          Column = tvHelpdeskTimeSpent
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvHelpdeskID
        end
        item
          Format = '0.00'
          Kind = skSum
          Column = tvHelpdeskTimeSpent
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = tvHelpdeskDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmHelpDeskReport.styOddRow
      OnCustomDrawColumnHeader = tvHelpdeskCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvHelpdeskCustomDrawGroupCell
      object tvHelpdeskID: TcxGridDBColumn
        Caption = 'Ticket #'
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvHelpdeskRequestedBy: TcxGridDBColumn
        Caption = 'Requested By'
        DataBinding.FieldName = 'RequestedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvHelpdeskLoggedInBy: TcxGridDBColumn
        DataBinding.FieldName = 'LoggedInBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvHelpdeskRequestedDate: TcxGridDBColumn
        Caption = 'Request Date'
        DataBinding.FieldName = 'RequestedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvHelpdeskHowRequested: TcxGridDBColumn
        Caption = 'How Requested'
        DataBinding.FieldName = 'HowRequested'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvHelpdeskDescription: TcxGridDBColumn
        Caption = 'Request Comments'
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvHelpdeskType: TcxGridDBColumn
        Caption = 'Main Category'
        DataBinding.FieldName = 'Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvHelpdeskCategory: TcxGridDBColumn
        Caption = 'Sub Category'
        DataBinding.FieldName = 'Category'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvHelpdeskRating: TcxGridDBColumn
        Caption = 'Level'
        DataBinding.FieldName = 'Rating'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 138
      end
      object tvHelpdeskAssignedTo: TcxGridDBColumn
        Caption = 'Assigned To'
        DataBinding.FieldName = 'AssignedTo'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvHelpdeskAssignedDate: TcxGridDBColumn
        Caption = 'Assigned Date'
        DataBinding.FieldName = 'AssignedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvHelpdeskProcessBy: TcxGridDBColumn
        Caption = 'Processed By'
        DataBinding.FieldName = 'ProcessBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvHelpdeskProcessDate: TcxGridDBColumn
        Caption = 'Processed Date'
        DataBinding.FieldName = 'ProcessDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvHelpdeskNextFollowUp: TcxGridDBColumn
        Caption = 'Next Follow-Up'
        DataBinding.FieldName = 'NextFollowUp'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvHelpdeskResolution: TcxGridDBColumn
        DataBinding.FieldName = 'Resolution'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 184
      end
      object tvHelpdeskClosedBy: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'ClosedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvHelpdeskCloseDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'CloseDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvHelpdeskStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvHelpdeskTimeSpent: TcxGridDBColumn
        Caption = 'Time Spent'
        DataBinding.FieldName = 'TimeSpent'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvHelpdeskDays_OpenClosed: TcxGridDBColumn
        Caption = 'Days from Request to Closed'
        DataBinding.FieldName = 'Days_OpenClosed'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvHelpdeskProject: TcxGridDBColumn
        DataBinding.FieldName = 'Project'
        DataBinding.IsNullValueType = True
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
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvHelpdeskUserApproved: TcxGridDBColumn
        Caption = 'User Approved'
        DataBinding.FieldName = 'UserApproved'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvHelpdesk: TcxGridLevel
      GridView = tvHelpdesk
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 658
    Top = 0
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 690
    Top = 0
  end
  inherited tmrCheckUpdate: TTimer
    Left = 626
    Top = 0
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 52
    Top = 168
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 800
    Top = 1
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdHelpdesk
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed][Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Help Desk Report')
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
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdHelpdesk
    PopupMenus = <>
    Left = 906
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 1008
  end
  object qryHelpdesk: TFDQuery
    Connection = dmHelpDeskReport.conITAssets
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'SELECT *'
      
        #9',CASE WHEN UserHappy IS NOT NULL THEN '#39'Yes'#39' ELSE NULL END AS Us' +
        'erApproved'
      'FROM HelpDesk'
      
        'WHERE CONVERT(VARCHAR(10),RequestedDate,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      '')
    Left = 200
    Top = 224
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45565d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45571d
      end>
  end
  object dsHelpdesk: TDataSource
    DataSet = qryHelpdesk
    Left = 200
    Top = 280
  end
end
