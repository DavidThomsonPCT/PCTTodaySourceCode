inherited frmWIP: TfrmWIP
  Left = 1989
  Top = 11
  Caption = 'Work In Process'
  ClientHeight = 962
  ClientWidth = 1322
  Menu = JvMainMenu1
  Position = poMainFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  OnResize = nil
  ExplicitWidth = 1340
  ExplicitHeight = 1023
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 943
    Width = 1322
    ExplicitTop = 943
    ExplicitWidth = 1322
  end
  object cxGrid1: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1322
    Height = 902
    Align = alClient
    TabOrder = 1
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    object gvWIP: TcxGridDBTableView
      OnDblClick = gvWIPDblClick
      OnMouseDown = gvWIPMouseDown
      OnMouseMove = gvWIPMouseMove
      DataController.DataSource = dmWIP.dsGrid
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvWIPJobNum
        end
        item
          Format = '$0,.00'
          Kind = skSum
          Position = spFooter
          Column = gvWIPWIPAmount
        end
        item
          Format = '$0,'
          Kind = skSum
          Position = spFooter
          Column = gvWIPFinalized_Sales_Amount
        end
        item
          Format = '$0,'
          Kind = skSum
          Position = spFooter
          Column = gvWIPNewWIPCalc
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          FieldName = 'JobNum'
          Column = gvWIPJobNum
        end
        item
          Format = '$0,.00'
          Kind = skSum
          FieldName = 'WIPAmount'
          Column = gvWIPWIPAmount
        end
        item
          Format = '$0,'
          Kind = skSum
          Column = gvWIPFinalized_Sales_Amount
        end
        item
          Format = '$0,'
          Kind = skSum
          Column = gvWIPNewWIPCalc
        end>
      DataController.OnCompare = gvWIPDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.DragDropText = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsSelection.MultiSelect = True
      OptionsSelection.CellMultiSelect = True
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmWIP.styOddRow
      OnCustomDrawColumnHeader = gvWIPCustomDrawColumnHeader
      object gvWIPctJobID: TcxGridDBColumn
        Caption = 'JobID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 4
        SortOrder = soAscending
        Width = 50
      end
      object gvWIPJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWIPPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvWIPSales_Class: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvWIPContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvWIPJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvWIPJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWIPSalesInitial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvWIPFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        OnGetDisplayText = gvWIPFinalized_SalesGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWIPLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWIPMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvWIPFinalized_SalesGetDisplayText
        HeaderAlignmentHorz = taCenter
        SortIndex = 3
        SortOrder = soAscending
        Width = 65
      end
      object gvWIPorders: TcxGridDBColumn
        Caption = 'Order'
        DataBinding.FieldName = 'orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvWIPClosed_by_Mfg: TcxGridDBColumn
        Caption = 'Closed By Mfg'
        DataBinding.FieldName = 'Closed_by_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvWIPFinalized_SalesGetDisplayText
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 65
      end
      object gvWIPShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvWIPFinalized_SalesGetDisplayText
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 65
      end
      object gvWIPCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvWIPFinalized_SalesGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWIPFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWIPWIPPercent: TcxGridDBColumn
        Caption = 'Last Posted WIP %'
        DataBinding.FieldName = 'WIPPercent'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvWIPWIPPercentGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvWIPWIP_Mfg_Total_WIP2: TcxGridDBColumn
        Caption = 'Mfg WIP %'
        DataBinding.FieldName = 'WIP_Mfg_Total_WIP2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvWIPMaster_Total_WIPGetDisplayText
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 60
      end
      object gvWIPOverallWIP: TcxGridDBColumn
        Caption = 'Current Calc WIP %'
        DataBinding.FieldName = 'OverallWIP'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvWIPMaster_Total_WIPGetDisplayText
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soDescending
      end
      object gvWIPWIPAmount: TcxGridDBColumn
        Caption = 'WIP $'
        DataBinding.FieldName = 'WIPAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taRightJustify
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWIPWIP_LF: TcxGridDBColumn
        Caption = 'WIP LF'
        DataBinding.FieldName = 'WIP_LF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWIPNewWIPCalc: TcxGridDBColumn
        Caption = 'New WIP Calc.'
        DataBinding.FieldName = 'NewWIPCalc'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvWIPNewWIPCalcStylesGetContentStyle
        VisibleForCustomization = False
        Width = 80
      end
      object gvWIPCalcColor: TcxGridDBColumn
        DataBinding.FieldName = 'CalcColor'
        Visible = False
        VisibleForCustomization = False
        Width = 55
      end
    end
    object Level1: TcxGridLevel
      GridView = gvWIP
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1322
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 615
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBackground
      GradientEndColor = clBtnFace
      Images = dmWIP.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefreshGrid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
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
        GridLink = cxGrid1
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object ToolButton4: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnLoadAll: TToolButton
        Left = 319
        Top = 0
        Caption = 'btnLoadAll'
        ImageIndex = 2
        Style = tbsCheck
        OnClick = btnLoadAllClick
      end
      object ToolButton5: TToolButton
        Left = 360
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnCheckResult: TToolButton
        Left = 368
        Top = 0
        Hint = 'Check WIP %'
        Caption = 'btnCheckResult'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCheckResultClick
      end
      object ToolButton7: TToolButton
        Left = 409
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 4
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 417
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'btnExport'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportClick
      end
      object ToolButton8: TToolButton
        Left = 458
        Top = 0
        Width = 8
        Caption = 'ToolButton8'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object gbDate: TGroupBox
        Left = 466
        Top = 0
        Width = 149
        Height = 38
        Color = clBtnFace
        ParentBackground = False
        ParentColor = False
        TabOrder = 0
        object Label1: TLabel
          Left = 11
          Top = 12
          Width = 46
          Height = 13
          Alignment = taRightJustify
          Caption = 'WIP Date'
          Color = clBtnFace
          ParentColor = False
          Layout = tlCenter
        end
        object dbWIPDate: TcxDateEdit
          Left = 63
          Top = 9
          TabOrder = 0
          Width = 75
        end
      end
    end
    object btnPM: TButton
      Left = 968
      Top = 8
      Width = 80
      Height = 25
      Caption = 'Run PM WIP'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      Visible = False
      OnClick = btnPMClick
    end
    object btnAM: TButton
      Left = 1168
      Top = 8
      Width = 80
      Height = 25
      Caption = 'Run AM WIP'
      TabOrder = 2
      Visible = False
      OnClick = btnAMClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 195
    Top = 261
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 195
    Top = 201
  end
  inherited tmrCheckUpdate: TTimer
    Left = 88
    Top = 201
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Work In Process'
    Version = 0
    Left = 306
    Top = 152
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Work In Process')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -13
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Work In Process'
      ReportDocument.CreationDate = 45600.340620949070000000
      ReportDocument.Creator = 'PCT'
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog2: TSaveDialog
    Left = 195
    Top = 152
  end
  object PCTSecureGridPopUp: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 85
    Top = 152
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 192
    Top = 320
  end
  object JvMainMenu1: TJvMainMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 54
    Top = 276
    object mitmReports: TMenuItem
      Caption = '&Reports'
      object ManufacturingRevenueReport1: TMenuItem
        Caption = 'Manufacturing Revenue Report'
        OnClick = ManufacturingRevenueReport1Click
      end
    end
  end
end
