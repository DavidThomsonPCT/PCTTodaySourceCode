inherited frmContractorHistory: TfrmContractorHistory
  Left = 633
  Top = 72
  Caption = 'Contractor Job History'
  ClientHeight = 890
  ClientWidth = 1169
  WindowState = wsMaximized
  ExplicitWidth = 1183
  ExplicitHeight = 930
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 871
    Width = 1169
    ExplicitTop = 870
    ExplicitWidth = 1165
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1169
    Height = 41
    ButtonHeight = 41
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBackground
    Images = dmWorkorder.imgList
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 1165
    object btnRefreshGrid: TToolButton
      Left = 0
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'Refresh Grid'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      OnClick = btnRefreshGridClick
    end
    object btnResetFilters: TToolButton
      Left = 39
      Top = 0
      Hint = 'Reset Default Filters'
      Caption = 'Reset Default Filters'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      OnClick = btnResetFiltersClick
    end
    object ToolButton4: TToolButton
      Left = 78
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnPrintGrid: TToolButton
      Left = 86
      Top = 0
      Hint = 'Print Grid'
      Caption = 'Print Grid'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPrintGridClick
    end
    object btnPrintPreview: TToolButton
      Left = 125
      Top = 0
      Hint = 'Print Preview'
      Caption = 'Print Preview'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPrintPreviewClick
    end
    object btnPageSetup: TToolButton
      Left = 164
      Top = 0
      Hint = 'Page Setup'
      Caption = 'Page Setup'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPageSetupClick
    end
    object ToolButton9: TToolButton
      Left = 203
      Top = 0
      Width = 8
      Caption = 'ToolButton9'
      ImageIndex = 6
      Style = tbsSeparator
    end
    object btnCollapseGrid: TToolButton
      Left = 211
      Top = 0
      Hint = 'Collapse All'
      Caption = 'Collapse All'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCollapseGridClick
    end
    object btnExpandGrid: TToolButton
      Left = 250
      Top = 0
      Hint = 'Expand All'
      Caption = 'Expand All'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      OnClick = btnExpandGridClick
    end
    object ToolButton1: TToolButton
      Left = 289
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 9
      Style = tbsSeparator
    end
  end
  object grdContractorHistory: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1169
    Height = 830
    Align = alClient
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 1165
    ExplicitHeight = 829
    object grdContractorHistoryDBTableViewContractorHistory: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = grdContractorHistoryDBTableViewContractorHistoryEditing
      DataController.DataSource = dmWorkorder.dsQryPCJobData
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = grdContractorHistoryDBTableViewContractorHistoryLF_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = grdContractorHistoryDBTableViewContractorHistoryFinalized_Sales_Amount
        end
        item
          Format = '0,;(0,)'
          Kind = skCount
          Position = spFooter
          Column = grdContractorHistoryDBTableViewContractorHistoryFinalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = grdContractorHistoryDBTableViewContractorHistorySales_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = grdContractorHistoryDBTableViewContractorHistoryLF_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = grdContractorHistoryDBTableViewContractorHistoryFinalized_Sales_Amount
        end
        item
          Format = '0,;(0,)'
          Kind = skCount
          Column = grdContractorHistoryDBTableViewContractorHistoryFinalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = grdContractorHistoryDBTableViewContractorHistorySales_Amount
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.IncSearch = True
      OptionsBehavior.IncSearchItem = grdContractorHistoryDBTableViewContractorHistoryJobNum
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = frmWorkOrder.styEvenRow
      object grdContractorHistoryDBTableViewContractorHistoryJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        SortIndex = 0
        SortOrder = soAscending
        Width = 60
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        SortIndex = 1
        SortOrder = soAscending
        Width = 61
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistorySales_Class: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'Sales_Class'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 55
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryBidtype: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'bidtype'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 63
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 125
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistorySoldBy: TcxGridDBColumn
        Caption = 'Sold By'
        DataBinding.FieldName = 'Sales_Initial'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryApproved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales'
        DataBinding.FieldName = 'Approved_Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistorySales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryFinalized_Sales: TcxGridDBColumn
        Tag = 3
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taRightJustify
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryLF_Final: TcxGridDBColumn
        Caption = 'LF Final'
        DataBinding.FieldName = 'LF_Size_Final'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistorySales_Process: TcxGridDBColumn
        Caption = 'Sales Process'
        DataBinding.FieldName = 'Sales_Process'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryEvent_Date: TcxGridDBColumn
        Tag = 3
        Caption = 'Event Date'
        DataBinding.FieldName = 'Event_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 150
        OnCustomDrawHeader = grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader
      end
      object grdContractorHistoryDBTableViewContractorHistoryGreenFolderLink: TcxGridDBColumn
        DataBinding.FieldName = 'GreenFolderLink'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = False
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        OnGetDisplayText = grdContractorHistoryDBTableViewContractorHistoryGreenFolderLinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
    end
    object grdContractorHistoryLevel1: TcxGridLevel
      GridView = grdContractorHistoryDBTableViewContractorHistory
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 520
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 564
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 466
    Top = 6
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 408
    Top = 9
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdContractorHistory
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 400
      PrinterPage.Margins.Left = 300
      PrinterPage.Margins.Right = 300
      PrinterPage.Margins.Top = 300
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Contractor History')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45308.421799687500000000
      OptionsSize.AutoWidth = True
      OptionsView.FilterBar = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
