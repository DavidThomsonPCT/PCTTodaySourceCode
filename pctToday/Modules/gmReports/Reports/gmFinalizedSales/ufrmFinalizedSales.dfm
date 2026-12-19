inherited frmFinalizedSales: TfrmFinalizedSales
  Left = 1980
  Top = 25
  Caption = 'Finalized Sales Report'
  ClientHeight = 829
  ClientWidth = 1358
  Position = poMainFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 810
    Width = 1358
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1358
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmFinalizedSales.imgList
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 658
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
    object ToolButton5: TToolButton
      Left = 211
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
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
      GridLink = grdFinalizedSales
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdFinalizedSales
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
      ImageIndex = 14
      OnClick = btnExportClick
    end
    object btnDateRange: TToolButton
      Left = 344
      Top = 0
      Hint = 'Select a specified date range'
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      OnClick = btnDateRangeClick
    end
    object ToolButton3: TToolButton
      Left = 383
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 10
      Style = tbsSeparator
    end
    object lblDateRange: TcxLabel
      Left = 391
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
      AnchorX = 450
      AnchorY = 19
    end
    object ToolButton7: TToolButton
      Left = 508
      Top = 0
      Width = 8
      Caption = 'ToolButton7'
      ImageIndex = 11
      Style = tbsSeparator
    end
    object btnCost: TToolButton
      Left = 516
      Top = 0
      Hint = 'Show Cost Fields'
      Caption = 'Cost Fields'
      ImageIndex = 15
      ParentShowHint = False
      ShowHint = True
      Style = tbsCheck
      OnClick = btnCostClick
    end
    object ToolButton8: TToolButton
      Left = 555
      Top = 0
      Width = 8
      Caption = 'ToolButton8'
      ImageIndex = 17
      Style = tbsSeparator
    end
    object btnShipped: TToolButton
      Left = 563
      Top = 0
      Hint = 'Sort by Ship Date'
      Caption = 'Shipped Report'
      ImageIndex = 16
      ParentShowHint = False
      ShowHint = True
      Style = tbsCheck
      OnClick = btnShippedClick
    end
    object ToolButton9: TToolButton
      Left = 602
      Top = 0
      Width = 8
      Caption = 'ToolButton9'
      ImageIndex = 18
      Style = tbsSeparator
    end
    object btnMFGStart: TToolButton
      Left = 610
      Top = 0
      Hint = 'Sort by MFG Start Date'
      Caption = 'Sort by MFG Start Date'
      ImageIndex = 17
      ParentShowHint = False
      ShowHint = True
      Style = tbsCheck
      OnClick = btnMFGStartClick
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1358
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
      'Date Range - By Market')
    OnChange = cxTabControl1Change
    ExplicitWidth = 658
    ClientRectBottom = 24
    ClientRectRight = 1358
    ClientRectTop = 24
  end
  object grdFinalizedSales: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1358
    Height = 747
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    ExplicitWidth = 658
    ExplicitHeight = 276
    object tvFinalizedSales: TcxGridDBTableView
      OnDblClick = tvFinalizedSalesDblClick
      OnMouseDown = tvFinalizedSalesMouseDown
      OnMouseMove = tvFinalizedSalesMouseMove
      FilterBox.Visible = fvAlways
      OnEditing = tvFinalizedSalesEditing
      DataController.DataSource = dsFinalizedSales
      DataController.KeyFieldNames = 'ctJobID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesbidamount
        end
        item
          Format = '0.00%;(0.00%)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '0.00%;(0.00%)'
          Kind = skSum
          Position = spFooter
        end
        item
          Kind = skCount
          Position = spFooter
          FieldName = 'ctJobID'
          Column = tvFinalizedSalesJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Sales_Amount'
          Column = tvFinalizedSalesSales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Finalized_Sales_Amount'
          Column = tvFinalizedSalesFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_Size_Final'
          Column = tvFinalizedSalesLF_Size_Final
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnJob'
          Column = tvFinalizedSalesTotalTimeOnJob
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Number_Of_Units'
          Column = tvFinalizedSalesNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_SIZE'
          Column = tvFinalizedSalesLF_SIZE
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnJobEng'
          Column = tvFinalizedSalesTotalTimeOnJobEng
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesCabinetCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesComputerCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesCabinetsCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesOptionsCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesFinishCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesDeliveryCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesInstallCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesTouchUpCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesReferralCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesTotalCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesOutsideSevicesTotalCost
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvFinalizedSalesFactor
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvFinalizedSalesJobMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'AmountPerTime'
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Finalized_Sales_Amount_Gross'
          Column = tvFinalizedSalesFinalized_Sales_Amount_Gross
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvFinalizedSalesTotalTime_Calc_Final_DesEng
        end
        item
          Format = '0.0000'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvFinalizedSalesTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText
          Column = tvFinalizedSalesTrueJobMargin
        end
        item
          Format = '0,0'
          Kind = skCount
          Position = spFooter
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesBidPerLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesFinalPerLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesSalesPerLF
        end
        item
          Format = ',0.00'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesFinalTimeonJob
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesGrossProfit
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizedSalesAdjustedLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvFinalizedSalesGrossFinalPricePerLF
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvFinalizedSalesNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvFinalizedSalesLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesbidamount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Sales_Amount'
          Column = tvFinalizedSalesSales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_SIZE'
          Column = tvFinalizedSalesLF_SIZE
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = tvFinalizedSalesFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
          Column = tvFinalizedSalesLF_Size_Final
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          FieldName = 'JobNum'
          Column = tvFinalizedSalesJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = tvFinalizedSalesFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
          Column = tvFinalizedSalesLF_Size_Final
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          FieldName = 'TotalTimeOnJob'
          Column = tvFinalizedSalesTotalTimeOnJob
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'Number_Of_Units'
          Column = tvFinalizedSalesNumber_Of_Units
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          FieldName = 'TotalTimeOnJobEng'
          Column = tvFinalizedSalesTotalTimeOnJobEng
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesCabinetCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesComputerCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesCabinetsCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesOptionsCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesFinishCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesDeliveryCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesInstallCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesTouchUpCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesReferralCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesTotalCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesOutsideSevicesTotalCost
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvFinalizedSalesFactor
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvFinalizedSalesJobMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'AmountPerTime'
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount_Gross'
          Column = tvFinalizedSalesFinalized_Sales_Amount_Gross
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvFinalizedSalesTotalTime_Calc_Final_DesEng
        end
        item
          Format = '0.0000'
          Kind = skAverage
          OnGetText = tvFinalizedSalesTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText
          Column = tvFinalizedSalesTrueJobMargin
        end
        item
          Format = '0,0'
          Kind = skCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesBidPerLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesFinalPerLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesSalesPerLF
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = tvFinalizedSalesFinalTimeonJob
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizedSalesGrossProfit
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvFinalizedSalesAdjustedLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvFinalizedSalesGrossFinalPricePerLF
        end>
      DataController.Summary.OnAfterSummary = tvFinalizedSalesDataControllerSummaryAfterSummary
      DataController.OnCompare = tvFinalizedSalesDataControllerCompare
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
      Styles.ContentOdd = dmFinalizedSales.styOddRow
      OnCustomDrawColumnHeader = tvFinalizedSalesCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvFinalizedSalesCustomDrawGroupCell
      object tvFinalizedSalesctJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'ctJobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFinalizedSalesJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object tvFinalizedSalesPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object tvFinalizedSalesSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object tvFinalizedSalesBidtype: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalizedSalesConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalizedSalesContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 246
      end
      object tvFinalizedSalesArchitect: TcxGridDBColumn
        DataBinding.FieldName = 'Architect'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFinalizedSalesDesigner: TcxGridDBColumn
        DataBinding.FieldName = 'Designer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFinalizedSalespd_pctDES: TcxGridDBColumn
        Caption = 'PCT Designer'
        DataBinding.FieldName = 'pd_pctDES'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvFinalizedSalesOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvFinalizedSalesJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 175
      end
      object tvFinalizedSalesstreet_num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'street_num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFinalizedSalesstreet_name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'street_name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFinalizedSalesJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 125
      end
      object tvFinalizedSalesZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFinalizedSalesSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object tvFinalizedSalesDepartment: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'CustomProduction'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFinalizedSalesteam: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'team'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object tvFinalizedSalesFinalTimeonJob: TcxGridDBColumn
        Caption = 'Final Time on Job (Design Eng)'
        DataBinding.FieldName = 'FinalTimeonJob'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvFinalizedSalesTotalTimeOnJob: TcxGridDBColumn
        Caption = 'Total Time on Job (Design Eng)'
        DataBinding.FieldName = 'TotalTimeOnJob'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 73
      end
      object tvFinalizedSalesTotalTimeOnJobEng: TcxGridDBColumn
        Caption = 'Total Time on Job (Sales Eng)'
        DataBinding.FieldName = 'TotalTimeOnJobEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvFinalizedSalesbidlogtype: TcxGridDBColumn
        Caption = 'Bid Type'
        DataBinding.FieldName = 'bidlogtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvFinalizedSalesbidsubmitted: TcxGridDBColumn
        Caption = 'Bid Date'
        DataBinding.FieldName = 'bidsubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
      end
      object tvFinalizedSalesbidamount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'bidamount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
      end
      object tvFinalizedSalesLFbid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFbid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
      end
      object tvFinalizedSalesBidPerLF: TcxGridDBColumn
        Caption = 'Bid (Price per LF) '
        DataBinding.FieldName = 'BidPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesNumber_Of_Units: TcxGridDBColumn
        Caption = '# Of Units'
        DataBinding.FieldName = 'Number_Of_Units'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object tvFinalizedSalesApproved_Sales: TcxGridDBColumn
        Caption = 'Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFinalizedSalesBaseHouseAmount: TcxGridDBColumn
        Caption = 'Base House Amount'
        DataBinding.FieldName = 'BaseHouseAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvFinalizedSalesSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFinalizedSalesLF_SIZE: TcxGridDBColumn
        Caption = 'Sales LF'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesSalesPerLF: TcxGridDBColumn
        Caption = 'Sales (Price per LF) '
        DataBinding.FieldName = 'SalesPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Complete'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesFinalizedSalesComments: TcxGridDBColumn
        Caption = 'Finalized Sales Comments'
        DataBinding.FieldName = 'FinalizedSalesComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvFinalizedSalesLF_Size_Final: TcxGridDBColumn
        Caption = 'Finalized LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taRightJustify
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesFinalPerLF: TcxGridDBColumn
        Caption = '    Final     (Price / LF) '
        DataBinding.FieldName = 'FinalPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesFactor: TcxGridDBColumn
        Caption = 'Cabinet Markup'
        DataBinding.FieldName = 'Factor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taRightJustify
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFinalizedSalesFinalized_Sales_Amount_Gross: TcxGridDBColumn
        Caption = 'Gross Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount_Gross'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvFinalizedSalesAdjustedLF: TcxGridDBColumn
        Caption = 'Gross Final LF'
        DataBinding.FieldName = 'AdjustedLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFinalizedSalesGrossFinalPricePerLF: TcxGridDBColumn
        Caption = 'Gross Final (Price / LF)'
        DataBinding.FieldName = 'GrossFinalPricePerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizedSalesGrossProfit: TcxGridDBColumn
        Caption = 'Gross Profit'
        DataBinding.FieldName = 'GrossProfit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesTrueJobMargin: TcxGridDBColumn
        Tag = 1
        Caption = 'Job Margin'
        DataBinding.FieldName = 'TrueJobMargin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = tvFinalizedSalesTrueJobMarginGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalizedSalesTotalCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Total Cost'
        DataBinding.FieldName = 'TotalCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizedSalesCabinetCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Resulting Cabinet Price'
        DataBinding.FieldName = 'CabinetCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizedSalesTotalTime_Calc_Final_DesEng: TcxGridDBColumn
        Caption = 'Finalized Revenue / Des Eng Time'
        DataBinding.FieldName = 'TotalTime_Calc_Final_DesEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvFinalizedSalesComputerCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Computer Cost'
        DataBinding.FieldName = 'ComputerCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizedSalesCabinetsCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Cabinets Cost'
        DataBinding.FieldName = 'CabinetsCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizedSalesOptionsCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Options Cost'
        DataBinding.FieldName = 'OptionsCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizedSalesFinishCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Finish Cost'
        DataBinding.FieldName = 'FinishCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizedSalesDeliveryCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Delivery Cost'
        DataBinding.FieldName = 'DeliveryCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizedSalesInstallCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Install Cost'
        DataBinding.FieldName = 'InstallCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizedSalesTouchUpCost: TcxGridDBColumn
        Tag = 1
        Caption = 'TouchUp Cost'
        DataBinding.FieldName = 'TouchUpCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizedSalesReferralCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Referral Cost'
        DataBinding.FieldName = 'ReferralCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizedSalesOutsideSevicesTotalCost: TcxGridDBColumn
        Caption = 'Outside Sevices Total Cost'
        DataBinding.FieldName = 'OutsideSevicesTotalCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taRightJustify
      end
      object tvFinalizedSalesJobMargin: TcxGridDBColumn
        Caption = 'Job Markup'
        DataBinding.FieldName = 'JobMargin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFinalizedSalesMarkupAmount: TcxGridDBColumn
        Tag = 1
        Caption = 'Markup Amount'
        DataBinding.FieldName = 'MarkupAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFinalizedSalesbidresultdate: TcxGridDBColumn
        Caption = 'Lost Bid Date'
        DataBinding.FieldName = 'bidresultdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesbidresult: TcxGridDBColumn
        Caption = 'Lost Bid Reason'
        DataBinding.FieldName = 'bidresult'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesClose_Detail_ID: TcxGridDBColumn
        Caption = 'Lost Bid Detail'
        DataBinding.FieldName = 'Close_Detail_ID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Detail'
          end>
        Properties.ListSource = dmFinalizedSales.dsCloseDetail
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesawardedto: TcxGridDBColumn
        Caption = 'Awarded To'
        DataBinding.FieldName = 'awardedto'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFinalizedSalesawardreason: TcxGridDBColumn
        Caption = 'Lost Comments'
        DataBinding.FieldName = 'awardreason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvFinalizedSalesStaticStatus: TcxGridDBColumn
        Caption = 'Lost Status'
        DataBinding.FieldName = 'StaticStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesStaticStatusDetail: TcxGridDBColumn
        Caption = 'Lost Stage'
        DataBinding.FieldName = 'StaticStatusDetail'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmFinalizedSales.dsLostStage
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesLost_Sales_Date: TcxGridDBColumn
        Caption = 'Lost Sales Date'
        DataBinding.FieldName = 'Lost_Sales_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesSite_Ready_Date: TcxGridDBColumn
        Caption = 'Customer Expected Delivery'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalizedSalesCity_Region: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'City_Region'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'RegionID'
        Properties.ListColumns = <
          item
            FieldName = 'Desc'
          end>
        Properties.ListSource = dmFinalizedSales.dsRegion
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFinalizedSalesSub_Region: TcxGridDBColumn
        Caption = 'Sub Region'
        DataBinding.FieldName = 'Sub_Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizedSalesCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesLead_Type: TcxGridDBColumn
        Caption = 'Lead Type'
        DataBinding.FieldName = 'Lead_Type'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'TypeID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmFinalizedSales.dsLeadTypes
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSaleslead_category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'lead_category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFinalizedSaleslead_source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'lead_source'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFinalizedSaleslead_provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'lead_provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFinalizedSalesDesign_Deposit_Received: TcxGridDBColumn
        Caption = 'Design Deposit Received'
        DataBinding.FieldName = 'Design_Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesDeposit_Invoiced: TcxGridDBColumn
        Caption = 'Deposit Invoiced'
        DataBinding.FieldName = 'Deposit_Invoiced'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesQualifying_Close_Date: TcxGridDBColumn
        Caption = 'Qualifying Close Date'
        DataBinding.FieldName = 'Qualifying_Close_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesShipped: TcxGridDBColumn
        Caption = 'Ship Date'
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesWood_Type_Final: TcxGridDBColumn
        Caption = 'Wood Type Final'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizedSalesFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFinalizedSalesJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        HeaderAlignmentHorz = taCenter
        Width = 225
      end
      object tvFinalizedSalesBusinessFolderLink: TcxGridDBColumn
        Caption = 'Business Folder Link'
        DataBinding.FieldName = 'BusinessFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 225
      end
    end
    object lvFinalizedSales: TcxGridLevel
      GridView = tvFinalizedSales
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 882
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 914
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 850
    Top = 6
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 84
    Top = 152
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdFinalizedSales
    PopupMenus = <>
    Left = 660
    Top = 4
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 724
    Top = 3
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdFinalizedSales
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
    Left = 552
    Top = 260
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 554
    Top = 228
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 88
    Top = 208
  end
  object cxHintStyleController1: TcxHintStyleController
    HintStyleClassName = 'TcxHintStyle'
    HintStyle.CaptionFont.Charset = DEFAULT_CHARSET
    HintStyle.CaptionFont.Color = clWindowText
    HintStyle.CaptionFont.Height = -12
    HintStyle.CaptionFont.Name = 'Segoe UI'
    HintStyle.CaptionFont.Style = []
    HintStyle.Font.Charset = DEFAULT_CHARSET
    HintStyle.Font.Color = clWindowText
    HintStyle.Font.Height = -12
    HintStyle.Font.Name = 'Segoe UI'
    HintStyle.Font.Style = []
    Left = 1008
    Top = 256
  end
  object pmPeriod: TPopupMenu
    Left = 114
    Top = 301
    object GroupThisColumnByDay1: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      ImageIndex = 0
      OnClick = GroupThisColumnByDay1Click
    end
    object GroupThisColumnByWeek1: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 1
      OnClick = GroupThisColumnByWeek1Click
    end
    object GroupThisColumnByMonth1: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 2
      OnClick = GroupThisColumnByMonth1Click
    end
    object GroupByQuarter1: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 4
      OnClick = GroupByQuarter1Click
    end
    object GroupThisColumnByYear1: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 3
      OnClick = GroupThisColumnByYear1Click
    end
    object N3: TMenuItem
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
    DesignInfo = 15728880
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
  object qryFinalShipped: TADODataSet
    Connection = dmFinalizedSales.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10#13#10'SELECT JD.JobNum'#13#10#9',C.Name AS Contractor'#13#10#9',JD' +
      '.Sales_Class'#13#10#9',JD.Job_Name'#13#10#9',JD.Buyer'#13#10#9',JD.OWNER'#13#10#9',JD.Part'#13#10 +
      #9',JD.Approved_Sales'#13#10#9',JD.Sales_Amount'#13#10#9',JD.Sales_Initial'#13#10#9',JD' +
      '.LF_SIZE'#13#10#9',JD.Job_Location'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Finalize' +
      'd_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.TotalTimeOnJobEng'#13#10#9',JD' +
      '.Department'#13#10#9',CTL.Street_Name'#13#10#9',CTL.Street_Num'#13#10#9',CTL.LFbid'#13#10#9 +
      ',CTL.bidsubmitted'#13#10#9',CTL.bidamount'#13#10#9',CTL.bidresult'#13#10#9',CTL.Numbe' +
      'r_Of_Units'#13#10#9',CTL.bidresultdate'#13#10#9',CTL.awardedto'#13#10#9',CTL.awardrea' +
      'son'#13#10#9',CTL.Lost_Sales_Date'#13#10#9',CTL.Lead_Category'#13#10#9',CTL.Lead_Sour' +
      'ce'#13#10#9',CTL.Lead_Provider'#13#10#9',CTL.Close_Detail_ID'#13#10#9',BCD.Reason AS ' +
      'BidClosedReason'#13#10#9',BCD.Detail AS BidClosedDetail'#13#10#9',CTL.team'#13#10#9',' +
      'CTL.bidtype'#13#10#9',CTL.bidlogtype'#13#10#9',JD.ID AS ctjobid'#13#10#9',CTL.nextfol' +
      'lowupdate'#13#10#9',CTL.loggedin'#13#10#9',JD.Site_Ready_Date'#13#10#9',CTL.Lead_Type' +
      #13#10#9',JD.Region'#13#10#9',CT.County'#13#10#9',CT.Region AS City_Region'#13#10#9',CT.Sub' +
      '_Region'#13#10#9',CASE '#13#10#9#9'WHEN JD.Finalized_Sales IS NOT NULL'#13#10#9#9#9'THEN' +
      ' JC.JobMargin'#13#10#9#9'ELSE 0'#13#10#9#9'END AS JobMargin'#13#10#9',JC.Factor'#13#10#9',JD.F' +
      'inalized_Sales_Amount_Gross - JC.TotalCost AS GrossProfit'#13#10#9',ISN' +
      'ULL(JC.DeliveryCost, 0) + ISNULL(JC.InstallCost, 0) + ISNULL(JC.' +
      'TouchUpCost, 0) AS OutsideSevicesTotalCost'#13#10#9',JC.AdjustedLF'#13#10#9',C' +
      'ASE '#13#10#9#9'WHEN JD.LF_Size_Final_Gross = 0'#13#10#9#9#9'THEN 0'#13#10#9#9'WHEN JC.Ad' +
      'justedLF = 0'#13#10#9#9#9'THEN 0'#13#10#9#9'ELSE JD.Finalized_Sales_Amount_Gross ' +
      '/ JC.AdjustedLF'#13#10#9#9'END AS GrossFinalPricePerLF'#13#10#9',CTL.StaticStat' +
      'us'#13#10#9',CTL.StaticStatusDetail'#13#10#9',JD.Deposit_Received'#13#10#9',JD.Deposi' +
      't_Invoiced'#13#10#9',JD.Cut_Job'#13#10#9',JD.Shipped'#13#10#9',JC.CabinetCost'#13#10#9',JC.C' +
      'omputerCost'#13#10#9',JC.TotalCost'#13#10#9',JD.AmountPerTime'#13#10#9',JD.Customer_E' +
      'xpected_Delivery'#13#10#9',CTL.LoggedInBy'#13#10#9',JD.Committed_Delivery_Date' +
      #13#10#9',JD.Qualifying_Close_Date'#13#10#9',JD.Qualifying_Close_Comments'#13#10#9',' +
      'JD.Qualifying_Close_Reason'#13#10#9',JD.Percent_Complete_of_Job'#13#10#9',JD.M' +
      'fgJobCompleteAmount'#13#10#9',JD.MfgJobCompleteLF'#13#10#9',JD.MfgJobCompleteD' +
      'ate'#13#10#9',CS.CabinetJobStage AS JobStage'#13#10#9',JD.Orders'#13#10#9',JD.Mfg_Sta' +
      'rt'#13#10#9',JD.Percent_Complete_Nailing'#13#10#9',JD.Percent_Complete_Finish'#13 +
      #10#9',JD.Planned_Shipped_Date'#13#10#9',JD.Planned_Install_Date'#13#10#9',JD.Desi' +
      'gn_Deposit_Received'#13#10#9',JD.Construction_Type'#13#10#9',JD.Finalized_Sale' +
      's_Amount_Gross'#13#10#9',JD.TotalTime_Calc_Final_DesEng'#13#10#9',JC.TrueJobMa' +
      'rgin'#13#10#9',JC.MarkupAmount'#13#10#9',JC.CabinetsCost'#13#10#9',JC.OptionsCost'#13#10#9',' +
      'JC.FinishCost'#13#10#9',JC.DeliveryCost'#13#10#9',JC.InstallCost'#13#10#9',JC.TouchUp' +
      'Cost'#13#10#9',JC.ReferralCost'#13#10#9',JC.ExternalID'#13#10#9',JD.Green_Folder_Comp' +
      'leted'#13#10#9',JD.Total_SalesIssues'#13#10#9',JD.Pending_SalesIssues'#13#10#9',JD.pd' +
      '_SelectionsStage'#13#10#9',CTL.Zip'#13#10#9',CTL.Closet_Bid'#13#10#9',CTL.Closet_Bid_' +
      'Amount'#13#10#9',COALESCE(CTL.bidamount / NULLIF(CTL.LFbid, 0), 0) AS B' +
      'idPerLF'#13#10#9',COALESCE(JD.Sales_Amount / NULLIF(JD.LF_SIZE, 0), 0) ' +
      'AS SalesPerLF'#13#10#9',COALESCE(JD.Finalized_Sales_Amount / NULLIF(JD.' +
      'LF_Size_Final, 0), 0) AS FinalPerLF'#13#10#9',C.AcctStage'#13#10#9',C.Active_B' +
      'id_Amount'#13#10#9',C.Active_Sales_Amount'#13#10#9',C.Total_Bid_Amount'#13#10#9',C.To' +
      'tal_Sales_Amount'#13#10#9',C.Total_Finalized_Sales'#13#10#9',C.AcctStatus'#13#10#9',F' +
      'S.First_Finalized_Sales AS First_Finalized_Sale_DT'#13#10#9',CTL.Lost_B' +
      'id_Status'#13#10#9',CTL.Lost_Bid_Stage'#13#10#9',C.ID AS ContractorID'#13#10#9',C.ID ' +
      'AS BusinessID'#13#10#9',JD.DesignAgreementDate'#13#10#9',JD.DesignAgreementAmo' +
      'unt'#13#10#9',CTL.comments'#13#10#9',DATEDIFF(dd, CTL.bidsubmitted, CTL.bidres' +
      'ultdate) AS BidToLostDays'#13#10#9',DATEDIFF(dd, CTL.bidsubmitted, JD.A' +
      'pproved_Sales) AS BidToSalesDays'#13#10#9',DATEDIFF(dd, JD.Finalized_Sa' +
      'les, CTL.Lost_Sales_Date) AS SoldToLostSalesDays'#13#10#9',DATEDIFF(dd,' +
      ' JD.Approved_Sales, JD.Green_Folder_Completed) AS SoldToGreenDay' +
      's'#13#10#9',DATEDIFF(dd, JD.Green_Folder_Completed, JD.Finalized_Sales)' +
      ' AS GreenToFinalDays'#13#10#9',DATEDIFF(dd, JD.Finalized_Sales, JD.Ship' +
      'ped) AS FinalToShipDays'#13#10#9',DATEDIFF(dd, CTL.bidsubmitted, JD.Shi' +
      'pped) AS BidToShipDays'#13#10#9',DATEDIFF(wk, CTL.bidsubmitted, CTL.bid' +
      'resultdate) AS BidToLostWks'#13#10#9',DATEDIFF(wk, CTL.bidsubmitted, JD' +
      '.Approved_Sales) AS BidToSalesWks'#13#10#9',DATEDIFF(wk, JD.Finalized_S' +
      'ales, CTL.Lost_Sales_Date) AS SoldToLostSalesWks'#13#10#9',DATEDIFF(wk,' +
      ' JD.Finalized_Sales, JD.Mfg_Start) AS FinalToMfgStartWks'#13#10#9',DATE' +
      'DIFF(wk, JD.Approved_Sales, JD.Green_Folder_Completed) AS SoldTo' +
      'GreenWks'#13#10#9',DATEDIFF(wk, JD.Green_Folder_Completed, JD.Finalized' +
      '_Sales) AS GreenToFinalWks'#13#10#9',DATEDIFF(wk, JD.Mfg_Start, JD.Ship' +
      'ped) AS MfgStartToShipWks'#13#10#9',DATEDIFF(wk, CTL.bidsubmitted, JD.S' +
      'hipped) AS BidToShipWks'#13#10#9',YEAR(JD.Finalized_Sales) AS TimelineY' +
      'ear'#13#10#9',JD.ArchitectID'#13#10#9',JD.DesignerID'#13#10#9',JD.JobStatus'#13#10#9',JD.Cab' +
      'inetBudget'#13#10#9',JD.ShowroomLastVisit'#13#10#9',CTL.CustomerJobStatus'#13#10#9',C' +
      'TL.StreetNum'#13#10#9',JD.Wood_Type_Final'#13#10#9',JD.Finish_Type'#13#10#9',P.Report' +
      'Date'#13#10#9',P.ID AS PermitID'#13#10#9',JD.JobFolderLink'#13#10#9',C.BusinessFolder' +
      'Link'#13#10#9',NA.NoApplianceBidReason AS ReasonForNoApplianceBid'#13#10#9',PL' +
      'B.RequestApplianceBid'#13#10#9',JD.Closed_by_payment AS CabClosedByPaym' +
      'ent'#13#10#9',JD.ClosedByPaymentUser AS CabClosedByPaymentUser'#13#10#9',JD.Cl' +
      'osedByPaymentDate AS CabClosedByPaymentDate'#13#10#9','#13#10#9'-- appliance f' +
      'ields from OUTER APPLY (AStat)'#13#10#9'AStat.ApplianceActionNeeded AS ' +
      'ActionNeeded'#13#10#9',AStat.ApplianceLogginDate'#13#10#9',AStat.ApplianceRequ' +
      'estDate'#13#10#9',AStat.ApplianceBidDate'#13#10#9',AStat.ApplianceBidAmount'#13#10#9 +
      ',AStat.ApplianceStage'#13#10#9',AStat.ApplicationCurrentPrice'#13#10#9',AStat.' +
      'ApplicationCurrentDate'#13#10#9',AStat.AppClosedByPayment'#13#10#9',AStat.AppC' +
      'losedByPaymentUser'#13#10#9',AStat.AppClosedByPaymentDate'#13#10#9','#13#10#9'-- coun' +
      'tertop fields from OUTER APPLY (CStat)'#13#10#9'CStat.CounterTopActionN' +
      'eeded'#13#10#9',CStat.CounterTopLogginDate'#13#10#9',CStat.CounterTopRequestDa' +
      'te'#13#10#9',CStat.CounterTopBidDate'#13#10#9',CStat.CounterTopBidAmount'#13#10#9',CS' +
      'tat.CounterTopStage'#13#10#9',CStat.CounterTopCurrentPrice'#13#10#9',CStat.Cou' +
      'nterTopCurrentDate'#13#10#9',CStat.CttClosedByPayment'#13#10#9',CStat.CttClose' +
      'dByPaymentUser'#13#10#9',CStat.CttClosedByPaymentDate'#13#10#9',CTL.GreenFolde' +
      'rLink'#13#10#9',JD.AccountManagerID'#13#10#9',CTL.CompetitorID'#13#10#9',CP.CompanyNa' +
      'me AS CompetitorName'#13#10#9',JD.Comments AS FinalizedSalesComments'#13#10#9 +
      ',COALESCE(JD.Finalized_Sales_Amount_Gross, 0) - COALESCE(JC.Tota' +
      'lCost, 0) AS grossprofitTest'#13#10#9',JD.pd_pctDES'#13#10#9',JD.CustomProduct' +
      'ion'#13#10#9',B.BaseHouseAmount'#13#10#9',A.Name AS Architect'#13#10#9',D.Name AS Des' +
      'igner'#13#10'FROM dbo.PCJobData AS JD'#13#10'INNER JOIN dbo.customteamlog AS' +
      ' CTL ON JD.ID = CTL.jobnum'#13#10'INNER JOIN dbo.vCabinetStagewithIdx ' +
      'AS CS ON CS.ID = JD.ID'#13#10'LEFT JOIN dbo.ProductLineBids AS PLB ON ' +
      'PLB.JobID = JD.ID'#13#10'LEFT JOIN dbo.NoApplianceBidReasons AS NA ON ' +
      'NA.ID = PLB.NoApplianceBidReasonID'#13#10'LEFT JOIN dbo.NoCounterTopBi' +
      'dReasons AS NCT ON NCT.ID = PLB.NoCounterTopBidReasonID'#13#10'LEFT JO' +
      'IN dbo.Appliance_Jobs AS AJ ON AJ.JobID = JD.ID'#13#10'LEFT JOIN dbo.C' +
      'ounterTop_Jobs AS CJ ON CJ.JobID = JD.ID'#13#10'LEFT JOIN ('#13#10#9'SELECT C' +
      'ontractor'#13#10#9#9',MIN(Finalized_Sales) AS First_Finalized_Sales'#13#10#9'FR' +
      'OM dbo.PCJobData'#13#10#9'GROUP BY Contractor'#13#10#9') AS FS ON JD.Contracto' +
      'r = FS.Contractor'#13#10'LEFT JOIN dbo.Contractor AS C ON JD.Contracto' +
      'rID = C.ID'#13#10'LEFT JOIN dbo.JobCosting AS JC ON JD.ID = JC.Externa' +
      'lID'#13#10'LEFT JOIN dbo.Cities AS CT ON JD.Job_Location = CT.City'#13#10'LE' +
      'FT JOIN ('#13#10#9'SELECT LinkedJobID'#13#10#9#9',MAX(ReportDate) AS ReportDate' +
      #13#10#9#9',MAX(ID) AS ID'#13#10#9'FROM JobLeads.dbo.Permits'#13#10#9'GROUP BY Linked' +
      'JobID'#13#10#9') AS P ON JD.ID = P.LinkedJobID'#13#10'LEFT JOIN Competitors.d' +
      'bo.Competitors AS CP ON CP.ID = CTL.CompetitorID'#13#10'LEFT JOIN dbo.' +
      'BidCloseDetail AS BCD ON BCD.ID = CTL.Close_Detail_ID'#13#10'LEFT JOIN' +
      ' dbo.PCProductionData AS PD ON PD.JobID = JD.ID'#13#10'LEFT JOIN dbo.P' +
      'COs AS PCO ON PCO.ID = PD.PCOID'#13#10'LEFT JOIN dbo.PCOProjectStakeHo' +
      'lders AS PSH ON PSH.PCOID = PD.PCOID'#13#10'LEFT JOIN dbo.ProjectPlans' +
      'ContractAddendum AS B ON B.PlanID = PD.PlanID'#13#10#9'AND B.ContractAd' +
      'dendumID = PSH.ContractAddendumID'#13#10'LEFT JOIN Contractor A ON A.I' +
      'D = JD.ArchitectID'#13#10'LEFT JOIN Contractor D ON D.ID = JD.Designer' +
      'ID'#13#10'OUTER APPLY ('#13#10#9'SELECT CASE '#13#10#9#9#9'WHEN AJ.App_Job_ID IS NULL'#13 +
      #10#9#9#9#9'THEN '#39'No Appliance Bid'#39#13#10#9#9#9'WHEN AJ.LostBid_Date IS NOT NUL' +
      'L'#13#10#9#9#9#9'OR AJ.LostSale_Date IS NOT NULL'#13#10#9#9#9#9'THEN '#39'No Action - Lo' +
      'st'#39#13#10#9#9#9'WHEN PLB.RequestApplianceBid = 0'#13#10#9#9#9#9'THEN '#39'No Appliance' +
      ' Bid - '#39' + ISNULL(NA.NoApplianceBidReason, '#39'No Reason'#39')'#13#10#9#9#9'WHEN' +
      ' AJ.Requested_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Request Bid'#39#13#10#9#9#9'WHEN AJ.R' +
      'equested_Date IS NOT NULL'#13#10#9#9#9#9'AND AJ.Bid_Date IS NULL'#13#10#9#9#9#9'THEN' +
      ' '#39'Complete Bid'#39#13#10#9#9#9'WHEN AJ.Bid_Date IS NOT NULL'#13#10#9#9#9#9'AND AJ.Bid' +
      'Sent_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Send Bid'#39#13#10#9#9#9'WHEN AJ.BidSent_Date ' +
      'IS NOT NULL'#13#10#9#9#9#9'AND AJ.Sold_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Bid Follow-' +
      'Up'#39#13#10#9#9#9'WHEN AJ.Sold_Date IS NOT NULL'#13#10#9#9#9#9'AND AJ.Finalized_Date' +
      ' IS NULL'#13#10#9#9#9#9'THEN '#39'Sales Follow'#39#13#10#9#9#9'WHEN AJ.Finalized_Date IS ' +
      'NOT NULL'#13#10#9#9#9#9'THEN '#39'Finalized Sales'#39#13#10#9#9#9'END AS ApplianceActionN' +
      'eeded'#13#10#9#9',AJ.LoggedIn_Date AS ApplianceLogginDate'#13#10#9#9',AJ.Request' +
      'ed_Date AS ApplianceRequestDate'#13#10#9#9',AJ.BidSent_Date AS Appliance' +
      'BidDate'#13#10#9#9',AJ.BidSent_Amount AS ApplianceBidAmount'#13#10#9#9',AJ.Stage' +
      ' AS ApplianceStage'#13#10#9#9',CASE '#13#10#9#9#9'WHEN AJ.Finalized_Amount IS NOT' +
      ' NULL'#13#10#9#9#9#9'THEN AJ.Finalized_Amount'#13#10#9#9#9'WHEN AJ.Sold_Amount IS N' +
      'OT NULL'#13#10#9#9#9#9'THEN AJ.Sold_Amount'#13#10#9#9#9'WHEN AJ.BidSent_Amount IS N' +
      'OT NULL'#13#10#9#9#9#9'THEN AJ.BidSent_Amount'#13#10#9#9#9'END AS ApplicationCurren' +
      'tPrice'#13#10#9#9',CASE '#13#10#9#9#9'WHEN AJ.Finalized_Date IS NOT NULL'#13#10#9#9#9#9'THE' +
      'N AJ.Finalized_Date'#13#10#9#9#9'WHEN AJ.Sold_Date IS NOT NULL'#13#10#9#9#9#9'THEN ' +
      'AJ.Sold_Date'#13#10#9#9#9'WHEN AJ.BidSent_Date IS NOT NULL'#13#10#9#9#9#9'THEN AJ.B' +
      'idSent_Date'#13#10#9#9#9'END AS ApplicationCurrentDate'#13#10#9#9',AJ.Closed_By_P' +
      'ayment AS AppClosedByPayment'#13#10#9#9',AJ.ClosedByPaymentUser AS AppCl' +
      'osedByPaymentUser'#13#10#9#9',AJ.ClosedByPaymentDate AS AppClosedByPayme' +
      'ntDate'#13#10#9') AS AStat'#13#10'OUTER APPLY ('#13#10#9'SELECT CASE '#13#10#9#9#9'WHEN CJ.Jo' +
      'bID IS NULL'#13#10#9#9#9#9'THEN '#39'No CounterTop Bid'#39#13#10#9#9#9'WHEN CJ.LostBid_Da' +
      'te IS NOT NULL'#13#10#9#9#9#9'OR CJ.LostSale_Date IS NOT NULL'#13#10#9#9#9#9'THEN '#39'N' +
      'o Action - Lost'#39#13#10#9#9#9'WHEN PLB.RequestCounterTopBid = 0'#13#10#9#9#9#9'THEN' +
      ' '#39'No CounterTop Bid - '#39' + ISNULL(NCT.NoCounterTopBidReason, '#39'No ' +
      'Reason'#39')'#13#10#9#9#9'WHEN CJ.Requested_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Request B' +
      'id'#39#13#10#9#9#9'WHEN CJ.Requested_Date IS NOT NULL'#13#10#9#9#9#9'AND CJ.Bid_Date ' +
      'IS NULL'#13#10#9#9#9#9'THEN '#39'Complete Bid'#39#13#10#9#9#9'WHEN CJ.Bid_Date IS NOT NUL' +
      'L'#13#10#9#9#9#9'AND CJ.BidSent_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Send Bid'#39#13#10#9#9#9'WHEN' +
      ' CJ.BidSent_Date IS NOT NULL'#13#10#9#9#9#9'AND CJ.Sold_Date IS NULL'#13#10#9#9#9#9 +
      'THEN '#39'Bid Follow-Up'#39#13#10#9#9#9'WHEN CJ.Sold_Date IS NOT NULL'#13#10#9#9#9#9'AND ' +
      'CJ.Finalized_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Sales Follow'#39#13#10#9#9#9'WHEN CJ.F' +
      'inalized_Date IS NOT NULL'#13#10#9#9#9#9'THEN '#39'Finalized Sales'#39#13#10#9#9#9'END AS' +
      ' CounterTopActionNeeded'#13#10#9#9',CJ.LoggedIn_Date AS CounterTopLoggin' +
      'Date'#13#10#9#9',CJ.Requested_Date AS CounterTopRequestDate'#13#10#9#9',CJ.BidSe' +
      'nt_Date AS CounterTopBidDate'#13#10#9#9',CJ.BidSent_Amount AS CounterTop' +
      'BidAmount'#13#10#9#9',CJ.Stage AS CounterTopStage'#13#10#9#9',CASE '#13#10#9#9#9'WHEN CJ.' +
      'Finalized_Amount IS NOT NULL'#13#10#9#9#9#9'THEN CJ.Finalized_Amount'#13#10#9#9#9'W' +
      'HEN CJ.Sold_Amount IS NOT NULL'#13#10#9#9#9#9'THEN CJ.Sold_Amount'#13#10#9#9#9'WHEN' +
      ' CJ.BidSent_Amount IS NOT NULL'#13#10#9#9#9#9'THEN CJ.BidSent_Amount'#13#10#9#9#9'E' +
      'ND AS CounterTopCurrentPrice'#13#10#9#9',CASE '#13#10#9#9#9'WHEN CJ.Finalized_Dat' +
      'e IS NOT NULL'#13#10#9#9#9#9'THEN CJ.Finalized_Date'#13#10#9#9#9'WHEN CJ.Sold_Date ' +
      'IS NOT NULL'#13#10#9#9#9#9'THEN CJ.Sold_Date'#13#10#9#9#9'WHEN CJ.BidSent_Date IS N' +
      'OT NULL'#13#10#9#9#9#9'THEN CJ.BidSent_Date'#13#10#9#9#9'END AS CounterTopCurrentDa' +
      'te'#13#10#9#9',CJ.Closed_By_Payment AS CttClosedByPayment'#13#10#9#9',CJ.ClosedB' +
      'yPaymentUser AS CttClosedByPaymentUser'#13#10#9#9',CJ.ClosedByPaymentDat' +
      'e AS CttClosedByPaymentDate'#13#10#9') AS CStat'#13#10'WHERE COALESCE(JD.Sale' +
      's_Initial, N'#39#39') NOT LIKE '#39'IT'#39#13#10#9'AND JD.JobNum <> 888'#13#10#9'AND CAST(' +
      'JD.Shipped AS DATE) BETWEEN CAST(@STARTDATE AS DATE)'#13#10#9#9'AND CAST' +
      '(@ENDDATE AS DATE)'#13#10
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 248
    Top = 400
  end
  object qryMfgStartFinal: TADODataSet
    Connection = dmFinalizedSales.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10#13#10'SELECT JD.JobNum'#13#10#9',C.Name AS Contractor'#13#10#9',JD' +
      '.Sales_Class'#13#10#9',JD.Job_Name'#13#10#9',JD.Buyer'#13#10#9',JD.OWNER'#13#10#9',JD.Part'#13#10 +
      #9',JD.Approved_Sales'#13#10#9',JD.Sales_Amount'#13#10#9',JD.Sales_Initial'#13#10#9',JD' +
      '.LF_SIZE'#13#10#9',JD.Job_Location'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Finalize' +
      'd_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.TotalTimeOnJobEng'#13#10#9',JD' +
      '.Department'#13#10#9',CTL.Street_Name'#13#10#9',CTL.Street_Num'#13#10#9',CTL.LFbid'#13#10#9 +
      ',CTL.bidsubmitted'#13#10#9',CTL.bidamount'#13#10#9',CTL.bidresult'#13#10#9',CTL.Numbe' +
      'r_Of_Units'#13#10#9',CTL.bidresultdate'#13#10#9',CTL.awardedto'#13#10#9',CTL.awardrea' +
      'son'#13#10#9',CTL.Lost_Sales_Date'#13#10#9',CTL.Lead_Category'#13#10#9',CTL.Lead_Sour' +
      'ce'#13#10#9',CTL.Lead_Provider'#13#10#9',CTL.Close_Detail_ID'#13#10#9',BCD.Reason AS ' +
      'BidClosedReason'#13#10#9',BCD.Detail AS BidClosedDetail'#13#10#9',CTL.team'#13#10#9',' +
      'CTL.bidtype'#13#10#9',CTL.bidlogtype'#13#10#9',JD.ID AS ctjobid'#13#10#9',CTL.nextfol' +
      'lowupdate'#13#10#9',CTL.loggedin'#13#10#9',JD.Site_Ready_Date'#13#10#9',CTL.Lead_Type' +
      #13#10#9',JD.Region'#13#10#9',CT.County'#13#10#9',CT.Region AS City_Region'#13#10#9',CT.Sub' +
      '_Region'#13#10#9',CASE '#13#10#9#9'WHEN JD.Finalized_Sales IS NOT NULL'#13#10#9#9#9'THEN' +
      ' JC.JobMargin'#13#10#9#9'ELSE 0'#13#10#9#9'END AS JobMargin'#13#10#9',JC.Factor'#13#10#9',JD.F' +
      'inalized_Sales_Amount_Gross - JC.TotalCost AS GrossProfit'#13#10#9',ISN' +
      'ULL(JC.DeliveryCost, 0) + ISNULL(JC.InstallCost, 0) + ISNULL(JC.' +
      'TouchUpCost, 0) AS OutsideSevicesTotalCost'#13#10#9',JC.AdjustedLF'#13#10#9',C' +
      'ASE '#13#10#9#9'WHEN JD.LF_Size_Final_Gross = 0'#13#10#9#9#9'THEN 0'#13#10#9#9'WHEN JC.Ad' +
      'justedLF = 0'#13#10#9#9#9'THEN 0'#13#10#9#9'ELSE JD.Finalized_Sales_Amount_Gross ' +
      '/ JC.AdjustedLF'#13#10#9#9'END AS GrossFinalPricePerLF'#13#10#9',CTL.StaticStat' +
      'us'#13#10#9',CTL.StaticStatusDetail'#13#10#9',JD.Deposit_Received'#13#10#9',JD.Deposi' +
      't_Invoiced'#13#10#9',JD.Cut_Job'#13#10#9',JD.Shipped'#13#10#9',JC.CabinetCost'#13#10#9',JC.C' +
      'omputerCost'#13#10#9',JC.TotalCost'#13#10#9',JD.AmountPerTime'#13#10#9',JD.Customer_E' +
      'xpected_Delivery'#13#10#9',CTL.LoggedInBy'#13#10#9',JD.Committed_Delivery_Date' +
      #13#10#9',JD.Qualifying_Close_Date'#13#10#9',JD.Qualifying_Close_Comments'#13#10#9',' +
      'JD.Qualifying_Close_Reason'#13#10#9',JD.Percent_Complete_of_Job'#13#10#9',JD.M' +
      'fgJobCompleteAmount'#13#10#9',JD.MfgJobCompleteLF'#13#10#9',JD.MfgJobCompleteD' +
      'ate'#13#10#9',CS.CabinetJobStage AS JobStage'#13#10#9',JD.Orders'#13#10#9',JD.Mfg_Sta' +
      'rt'#13#10#9',JD.Percent_Complete_Nailing'#13#10#9',JD.Percent_Complete_Finish'#13 +
      #10#9',JD.Planned_Shipped_Date'#13#10#9',JD.Planned_Install_Date'#13#10#9',JD.Desi' +
      'gn_Deposit_Received'#13#10#9',JD.Construction_Type'#13#10#9',JD.Finalized_Sale' +
      's_Amount_Gross'#13#10#9',JD.TotalTime_Calc_Final_DesEng'#13#10#9',JC.TrueJobMa' +
      'rgin'#13#10#9',JC.MarkupAmount'#13#10#9',JC.CabinetsCost'#13#10#9',JC.OptionsCost'#13#10#9',' +
      'JC.FinishCost'#13#10#9',JC.DeliveryCost'#13#10#9',JC.InstallCost'#13#10#9',JC.TouchUp' +
      'Cost'#13#10#9',JC.ReferralCost'#13#10#9',JC.ExternalID'#13#10#9',JD.Green_Folder_Comp' +
      'leted'#13#10#9',JD.Total_SalesIssues'#13#10#9',JD.Pending_SalesIssues'#13#10#9',JD.pd' +
      '_SelectionsStage'#13#10#9',CTL.Zip'#13#10#9',CTL.Closet_Bid'#13#10#9',CTL.Closet_Bid_' +
      'Amount'#13#10#9',COALESCE(CTL.bidamount / NULLIF(CTL.LFbid, 0), 0) AS B' +
      'idPerLF'#13#10#9',COALESCE(JD.Sales_Amount / NULLIF(JD.LF_SIZE, 0), 0) ' +
      'AS SalesPerLF'#13#10#9',COALESCE(JD.Finalized_Sales_Amount / NULLIF(JD.' +
      'LF_Size_Final, 0), 0) AS FinalPerLF'#13#10#9',C.AcctStage'#13#10#9',C.Active_B' +
      'id_Amount'#13#10#9',C.Active_Sales_Amount'#13#10#9',C.Total_Bid_Amount'#13#10#9',C.To' +
      'tal_Sales_Amount'#13#10#9',C.Total_Finalized_Sales'#13#10#9',C.AcctStatus'#13#10#9',F' +
      'S.First_Finalized_Sales AS First_Finalized_Sale_DT'#13#10#9',CTL.Lost_B' +
      'id_Status'#13#10#9',CTL.Lost_Bid_Stage'#13#10#9',C.ID AS ContractorID'#13#10#9',C.ID ' +
      'AS BusinessID'#13#10#9',JD.DesignAgreementDate'#13#10#9',JD.DesignAgreementAmo' +
      'unt'#13#10#9',CTL.comments'#13#10#9',DATEDIFF(dd, CTL.bidsubmitted, CTL.bidres' +
      'ultdate) AS BidToLostDays'#13#10#9',DATEDIFF(dd, CTL.bidsubmitted, JD.A' +
      'pproved_Sales) AS BidToSalesDays'#13#10#9',DATEDIFF(dd, JD.Finalized_Sa' +
      'les, CTL.Lost_Sales_Date) AS SoldToLostSalesDays'#13#10#9',DATEDIFF(dd,' +
      ' JD.Approved_Sales, JD.Green_Folder_Completed) AS SoldToGreenDay' +
      's'#13#10#9',DATEDIFF(dd, JD.Green_Folder_Completed, JD.Finalized_Sales)' +
      ' AS GreenToFinalDays'#13#10#9',DATEDIFF(dd, JD.Finalized_Sales, JD.Ship' +
      'ped) AS FinalToShipDays'#13#10#9',DATEDIFF(dd, CTL.bidsubmitted, JD.Shi' +
      'pped) AS BidToShipDays'#13#10#9',DATEDIFF(wk, CTL.bidsubmitted, CTL.bid' +
      'resultdate) AS BidToLostWks'#13#10#9',DATEDIFF(wk, CTL.bidsubmitted, JD' +
      '.Approved_Sales) AS BidToSalesWks'#13#10#9',DATEDIFF(wk, JD.Finalized_S' +
      'ales, CTL.Lost_Sales_Date) AS SoldToLostSalesWks'#13#10#9',DATEDIFF(wk,' +
      ' JD.Finalized_Sales, JD.Mfg_Start) AS FinalToMfgStartWks'#13#10#9',DATE' +
      'DIFF(wk, JD.Approved_Sales, JD.Green_Folder_Completed) AS SoldTo' +
      'GreenWks'#13#10#9',DATEDIFF(wk, JD.Green_Folder_Completed, JD.Finalized' +
      '_Sales) AS GreenToFinalWks'#13#10#9',DATEDIFF(wk, JD.Mfg_Start, JD.Ship' +
      'ped) AS MfgStartToShipWks'#13#10#9',DATEDIFF(wk, CTL.bidsubmitted, JD.S' +
      'hipped) AS BidToShipWks'#13#10#9',YEAR(JD.Finalized_Sales) AS TimelineY' +
      'ear'#13#10#9',JD.ArchitectID'#13#10#9',JD.DesignerID'#13#10#9',JD.JobStatus'#13#10#9',JD.Cab' +
      'inetBudget'#13#10#9',JD.ShowroomLastVisit'#13#10#9',CTL.CustomerJobStatus'#13#10#9',C' +
      'TL.StreetNum'#13#10#9',JD.Wood_Type_Final'#13#10#9',JD.Finish_Type'#13#10#9',P.Report' +
      'Date'#13#10#9',P.ID AS PermitID'#13#10#9',JD.JobFolderLink'#13#10#9',C.BusinessFolder' +
      'Link'#13#10#9',NA.NoApplianceBidReason AS ReasonForNoApplianceBid'#13#10#9',PL' +
      'B.RequestApplianceBid'#13#10#9',JD.Closed_by_payment AS CabClosedByPaym' +
      'ent'#13#10#9',JD.ClosedByPaymentUser AS CabClosedByPaymentUser'#13#10#9',JD.Cl' +
      'osedByPaymentDate AS CabClosedByPaymentDate'#13#10#9','#13#10#9'-- appliance f' +
      'ields from OUTER APPLY (AStat)'#13#10#9'AStat.ApplianceActionNeeded AS ' +
      'ActionNeeded'#13#10#9',AStat.ApplianceLogginDate'#13#10#9',AStat.ApplianceRequ' +
      'estDate'#13#10#9',AStat.ApplianceBidDate'#13#10#9',AStat.ApplianceBidAmount'#13#10#9 +
      ',AStat.ApplianceStage'#13#10#9',AStat.ApplicationCurrentPrice'#13#10#9',AStat.' +
      'ApplicationCurrentDate'#13#10#9',AStat.AppClosedByPayment'#13#10#9',AStat.AppC' +
      'losedByPaymentUser'#13#10#9',AStat.AppClosedByPaymentDate'#13#10#9','#13#10#9'-- coun' +
      'tertop fields from OUTER APPLY (CStat)'#13#10#9'CStat.CounterTopActionN' +
      'eeded'#13#10#9',CStat.CounterTopLogginDate'#13#10#9',CStat.CounterTopRequestDa' +
      'te'#13#10#9',CStat.CounterTopBidDate'#13#10#9',CStat.CounterTopBidAmount'#13#10#9',CS' +
      'tat.CounterTopStage'#13#10#9',CStat.CounterTopCurrentPrice'#13#10#9',CStat.Cou' +
      'nterTopCurrentDate'#13#10#9',CStat.CttClosedByPayment'#13#10#9',CStat.CttClose' +
      'dByPaymentUser'#13#10#9',CStat.CttClosedByPaymentDate'#13#10#9',CTL.GreenFolde' +
      'rLink'#13#10#9',JD.AccountManagerID'#13#10#9',CTL.CompetitorID'#13#10#9',CP.CompanyNa' +
      'me AS CompetitorName'#13#10#9',JD.Comments AS FinalizedSalesComments'#13#10#9 +
      ',COALESCE(JD.Finalized_Sales_Amount_Gross, 0) - COALESCE(JC.Tota' +
      'lCost, 0) AS grossprofitTest'#13#10#9',JD.pd_pctDES'#13#10#9',JD.CustomProduct' +
      'ion'#13#10#9',B.BaseHouseAmount'#13#10#9',A.Name AS Architect'#13#10#9',D.Name AS Des' +
      'igner'#13#10'FROM dbo.PCJobData AS JD'#13#10'INNER JOIN dbo.customteamlog AS' +
      ' CTL ON JD.ID = CTL.jobnum'#13#10'INNER JOIN dbo.vCabinetStagewithIdx ' +
      'AS CS ON CS.ID = JD.ID'#13#10'LEFT JOIN dbo.ProductLineBids AS PLB ON ' +
      'PLB.JobID = JD.ID'#13#10'LEFT JOIN dbo.NoApplianceBidReasons AS NA ON ' +
      'NA.ID = PLB.NoApplianceBidReasonID'#13#10'LEFT JOIN dbo.NoCounterTopBi' +
      'dReasons AS NCT ON NCT.ID = PLB.NoCounterTopBidReasonID'#13#10'LEFT JO' +
      'IN dbo.Appliance_Jobs AS AJ ON AJ.JobID = JD.ID'#13#10'LEFT JOIN dbo.C' +
      'ounterTop_Jobs AS CJ ON CJ.JobID = JD.ID'#13#10'LEFT JOIN ('#13#10#9'SELECT C' +
      'ontractor'#13#10#9#9',MIN(Finalized_Sales) AS First_Finalized_Sales'#13#10#9'FR' +
      'OM dbo.PCJobData'#13#10#9'GROUP BY Contractor'#13#10#9') AS FS ON JD.Contracto' +
      'r = FS.Contractor'#13#10'LEFT JOIN dbo.Contractor AS C ON JD.Contracto' +
      'rID = C.ID'#13#10'LEFT JOIN dbo.JobCosting AS JC ON JD.ID = JC.Externa' +
      'lID'#13#10'LEFT JOIN dbo.Cities AS CT ON JD.Job_Location = CT.City'#13#10'LE' +
      'FT JOIN ('#13#10#9'SELECT LinkedJobID'#13#10#9#9',MAX(ReportDate) AS ReportDate' +
      #13#10#9#9',MAX(ID) AS ID'#13#10#9'FROM JobLeads.dbo.Permits'#13#10#9'GROUP BY Linked' +
      'JobID'#13#10#9') AS P ON JD.ID = P.LinkedJobID'#13#10'LEFT JOIN Competitors.d' +
      'bo.Competitors AS CP ON CP.ID = CTL.CompetitorID'#13#10'LEFT JOIN dbo.' +
      'BidCloseDetail AS BCD ON BCD.ID = CTL.Close_Detail_ID'#13#10'LEFT JOIN' +
      ' dbo.PCProductionData AS PD ON PD.JobID = JD.ID'#13#10'LEFT JOIN dbo.P' +
      'COs AS PCO ON PCO.ID = PD.PCOID'#13#10'LEFT JOIN dbo.PCOProjectStakeHo' +
      'lders AS PSH ON PSH.PCOID = PD.PCOID'#13#10'LEFT JOIN dbo.ProjectPlans' +
      'ContractAddendum AS B ON B.PlanID = PD.PlanID'#13#10#9'AND B.ContractAd' +
      'dendumID = PSH.ContractAddendumID'#13#10'LEFT JOIN Contractor A ON A.I' +
      'D = JD.ArchitectID'#13#10'LEFT JOIN Contractor D ON D.ID = JD.Designer' +
      'ID'#13#10'OUTER APPLY ('#13#10#9'SELECT CASE '#13#10#9#9#9'WHEN AJ.App_Job_ID IS NULL'#13 +
      #10#9#9#9#9'THEN '#39'No Appliance Bid'#39#13#10#9#9#9'WHEN AJ.LostBid_Date IS NOT NUL' +
      'L'#13#10#9#9#9#9'OR AJ.LostSale_Date IS NOT NULL'#13#10#9#9#9#9'THEN '#39'No Action - Lo' +
      'st'#39#13#10#9#9#9'WHEN PLB.RequestApplianceBid = 0'#13#10#9#9#9#9'THEN '#39'No Appliance' +
      ' Bid - '#39' + ISNULL(NA.NoApplianceBidReason, '#39'No Reason'#39')'#13#10#9#9#9'WHEN' +
      ' AJ.Requested_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Request Bid'#39#13#10#9#9#9'WHEN AJ.R' +
      'equested_Date IS NOT NULL'#13#10#9#9#9#9'AND AJ.Bid_Date IS NULL'#13#10#9#9#9#9'THEN' +
      ' '#39'Complete Bid'#39#13#10#9#9#9'WHEN AJ.Bid_Date IS NOT NULL'#13#10#9#9#9#9'AND AJ.Bid' +
      'Sent_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Send Bid'#39#13#10#9#9#9'WHEN AJ.BidSent_Date ' +
      'IS NOT NULL'#13#10#9#9#9#9'AND AJ.Sold_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Bid Follow-' +
      'Up'#39#13#10#9#9#9'WHEN AJ.Sold_Date IS NOT NULL'#13#10#9#9#9#9'AND AJ.Finalized_Date' +
      ' IS NULL'#13#10#9#9#9#9'THEN '#39'Sales Follow'#39#13#10#9#9#9'WHEN AJ.Finalized_Date IS ' +
      'NOT NULL'#13#10#9#9#9#9'THEN '#39'Finalized Sales'#39#13#10#9#9#9'END AS ApplianceActionN' +
      'eeded'#13#10#9#9',AJ.LoggedIn_Date AS ApplianceLogginDate'#13#10#9#9',AJ.Request' +
      'ed_Date AS ApplianceRequestDate'#13#10#9#9',AJ.BidSent_Date AS Appliance' +
      'BidDate'#13#10#9#9',AJ.BidSent_Amount AS ApplianceBidAmount'#13#10#9#9',AJ.Stage' +
      ' AS ApplianceStage'#13#10#9#9',CASE '#13#10#9#9#9'WHEN AJ.Finalized_Amount IS NOT' +
      ' NULL'#13#10#9#9#9#9'THEN AJ.Finalized_Amount'#13#10#9#9#9'WHEN AJ.Sold_Amount IS N' +
      'OT NULL'#13#10#9#9#9#9'THEN AJ.Sold_Amount'#13#10#9#9#9'WHEN AJ.BidSent_Amount IS N' +
      'OT NULL'#13#10#9#9#9#9'THEN AJ.BidSent_Amount'#13#10#9#9#9'END AS ApplicationCurren' +
      'tPrice'#13#10#9#9',CASE '#13#10#9#9#9'WHEN AJ.Finalized_Date IS NOT NULL'#13#10#9#9#9#9'THE' +
      'N AJ.Finalized_Date'#13#10#9#9#9'WHEN AJ.Sold_Date IS NOT NULL'#13#10#9#9#9#9'THEN ' +
      'AJ.Sold_Date'#13#10#9#9#9'WHEN AJ.BidSent_Date IS NOT NULL'#13#10#9#9#9#9'THEN AJ.B' +
      'idSent_Date'#13#10#9#9#9'END AS ApplicationCurrentDate'#13#10#9#9',AJ.Closed_By_P' +
      'ayment AS AppClosedByPayment'#13#10#9#9',AJ.ClosedByPaymentUser AS AppCl' +
      'osedByPaymentUser'#13#10#9#9',AJ.ClosedByPaymentDate AS AppClosedByPayme' +
      'ntDate'#13#10#9') AS AStat'#13#10'OUTER APPLY ('#13#10#9'SELECT CASE '#13#10#9#9#9'WHEN CJ.Jo' +
      'bID IS NULL'#13#10#9#9#9#9'THEN '#39'No CounterTop Bid'#39#13#10#9#9#9'WHEN CJ.LostBid_Da' +
      'te IS NOT NULL'#13#10#9#9#9#9'OR CJ.LostSale_Date IS NOT NULL'#13#10#9#9#9#9'THEN '#39'N' +
      'o Action - Lost'#39#13#10#9#9#9'WHEN PLB.RequestCounterTopBid = 0'#13#10#9#9#9#9'THEN' +
      ' '#39'No CounterTop Bid - '#39' + ISNULL(NCT.NoCounterTopBidReason, '#39'No ' +
      'Reason'#39')'#13#10#9#9#9'WHEN CJ.Requested_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Request B' +
      'id'#39#13#10#9#9#9'WHEN CJ.Requested_Date IS NOT NULL'#13#10#9#9#9#9'AND CJ.Bid_Date ' +
      'IS NULL'#13#10#9#9#9#9'THEN '#39'Complete Bid'#39#13#10#9#9#9'WHEN CJ.Bid_Date IS NOT NUL' +
      'L'#13#10#9#9#9#9'AND CJ.BidSent_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Send Bid'#39#13#10#9#9#9'WHEN' +
      ' CJ.BidSent_Date IS NOT NULL'#13#10#9#9#9#9'AND CJ.Sold_Date IS NULL'#13#10#9#9#9#9 +
      'THEN '#39'Bid Follow-Up'#39#13#10#9#9#9'WHEN CJ.Sold_Date IS NOT NULL'#13#10#9#9#9#9'AND ' +
      'CJ.Finalized_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Sales Follow'#39#13#10#9#9#9'WHEN CJ.F' +
      'inalized_Date IS NOT NULL'#13#10#9#9#9#9'THEN '#39'Finalized Sales'#39#13#10#9#9#9'END AS' +
      ' CounterTopActionNeeded'#13#10#9#9',CJ.LoggedIn_Date AS CounterTopLoggin' +
      'Date'#13#10#9#9',CJ.Requested_Date AS CounterTopRequestDate'#13#10#9#9',CJ.BidSe' +
      'nt_Date AS CounterTopBidDate'#13#10#9#9',CJ.BidSent_Amount AS CounterTop' +
      'BidAmount'#13#10#9#9',CJ.Stage AS CounterTopStage'#13#10#9#9',CASE '#13#10#9#9#9'WHEN CJ.' +
      'Finalized_Amount IS NOT NULL'#13#10#9#9#9#9'THEN CJ.Finalized_Amount'#13#10#9#9#9'W' +
      'HEN CJ.Sold_Amount IS NOT NULL'#13#10#9#9#9#9'THEN CJ.Sold_Amount'#13#10#9#9#9'WHEN' +
      ' CJ.BidSent_Amount IS NOT NULL'#13#10#9#9#9#9'THEN CJ.BidSent_Amount'#13#10#9#9#9'E' +
      'ND AS CounterTopCurrentPrice'#13#10#9#9',CASE '#13#10#9#9#9'WHEN CJ.Finalized_Dat' +
      'e IS NOT NULL'#13#10#9#9#9#9'THEN CJ.Finalized_Date'#13#10#9#9#9'WHEN CJ.Sold_Date ' +
      'IS NOT NULL'#13#10#9#9#9#9'THEN CJ.Sold_Date'#13#10#9#9#9'WHEN CJ.BidSent_Date IS N' +
      'OT NULL'#13#10#9#9#9#9'THEN CJ.BidSent_Date'#13#10#9#9#9'END AS CounterTopCurrentDa' +
      'te'#13#10#9#9',CJ.Closed_By_Payment AS CttClosedByPayment'#13#10#9#9',CJ.ClosedB' +
      'yPaymentUser AS CttClosedByPaymentUser'#13#10#9#9',CJ.ClosedByPaymentDat' +
      'e AS CttClosedByPaymentDate'#13#10#9') AS CStat'#13#10'WHERE COALESCE(JD.Sale' +
      's_Initial, N'#39#39') NOT LIKE '#39'IT'#39#13#10#9'AND JD.JobNum <> 888'#13#10#9'AND CAST(' +
      'JD.Mfg_Start AS DATE) BETWEEN CAST(@STARTDATE AS DATE)'#13#10#9#9'AND CA' +
      'ST(@ENDDATE AS DATE)'#13#10
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 248
    Top = 464
  end
  object qryFinal: TADODataSet
    Connection = dmFinalizedSales.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10#13#10'SELECT JD.JobNum'#13#10#9',C.Name AS Contractor'#13#10#9',JD' +
      '.Sales_Class'#13#10#9',JD.Job_Name'#13#10#9',JD.Buyer'#13#10#9',JD.OWNER'#13#10#9',JD.Part'#13#10 +
      #9',JD.Approved_Sales'#13#10#9',JD.Sales_Amount'#13#10#9',JD.Sales_Initial'#13#10#9',JD' +
      '.LF_SIZE'#13#10#9',JD.Job_Location'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Finalize' +
      'd_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.TotalTimeOnJobEng'#13#10#9',JD' +
      '.Department'#13#10#9',CTL.Street_Name'#13#10#9',CTL.Street_Num'#13#10#9',CTL.LFbid'#13#10#9 +
      ',CTL.bidsubmitted'#13#10#9',CTL.bidamount'#13#10#9',CTL.bidresult'#13#10#9',CTL.Numbe' +
      'r_Of_Units'#13#10#9',CTL.bidresultdate'#13#10#9',CTL.awardedto'#13#10#9',CTL.awardrea' +
      'son'#13#10#9',CTL.Lost_Sales_Date'#13#10#9',CTL.Lead_Category'#13#10#9',CTL.Lead_Sour' +
      'ce'#13#10#9',CTL.Lead_Provider'#13#10#9',CTL.Close_Detail_ID'#13#10#9',BCD.Reason AS ' +
      'BidClosedReason'#13#10#9',BCD.Detail AS BidClosedDetail'#13#10#9',CTL.team'#13#10#9',' +
      'CTL.bidtype'#13#10#9',CTL.bidlogtype'#13#10#9',JD.ID AS ctjobid'#13#10#9',CTL.nextfol' +
      'lowupdate'#13#10#9',CTL.loggedin'#13#10#9',JD.Site_Ready_Date'#13#10#9',CTL.Lead_Type' +
      #13#10#9',JD.Region'#13#10#9',CT.County'#13#10#9',CT.Region AS City_Region'#13#10#9',CT.Sub' +
      '_Region'#13#10#9',CASE '#13#10#9#9'WHEN JD.Finalized_Sales IS NOT NULL'#13#10#9#9#9'THEN' +
      ' JC.JobMargin'#13#10#9#9'ELSE 0'#13#10#9#9'END AS JobMargin'#13#10#9',JC.Factor'#13#10#9',JD.F' +
      'inalized_Sales_Amount_Gross - JC.TotalCost AS GrossProfit'#13#10#9',ISN' +
      'ULL(JC.DeliveryCost, 0) + ISNULL(JC.InstallCost, 0) + ISNULL(JC.' +
      'TouchUpCost, 0) AS OutsideSevicesTotalCost'#13#10#9',JC.AdjustedLF'#13#10#9',C' +
      'ASE '#13#10#9#9'WHEN JD.LF_Size_Final_Gross = 0'#13#10#9#9#9'THEN 0'#13#10#9#9'WHEN JC.Ad' +
      'justedLF = 0'#13#10#9#9#9'THEN 0'#13#10#9#9'ELSE JD.Finalized_Sales_Amount_Gross ' +
      '/ JC.AdjustedLF'#13#10#9#9'END AS GrossFinalPricePerLF'#13#10#9',CTL.StaticStat' +
      'us'#13#10#9',CTL.StaticStatusDetail'#13#10#9',JD.Deposit_Received'#13#10#9',JD.Deposi' +
      't_Invoiced'#13#10#9',JD.Cut_Job'#13#10#9',JD.Shipped'#13#10#9',JC.CabinetCost'#13#10#9',JC.C' +
      'omputerCost'#13#10#9',JC.TotalCost'#13#10#9',JD.AmountPerTime'#13#10#9',JD.Customer_E' +
      'xpected_Delivery'#13#10#9',CTL.LoggedInBy'#13#10#9',JD.Committed_Delivery_Date' +
      #13#10#9',JD.Qualifying_Close_Date'#13#10#9',JD.Qualifying_Close_Comments'#13#10#9',' +
      'JD.Qualifying_Close_Reason'#13#10#9',JD.Percent_Complete_of_Job'#13#10#9',JD.M' +
      'fgJobCompleteAmount'#13#10#9',JD.MfgJobCompleteLF'#13#10#9',JD.MfgJobCompleteD' +
      'ate'#13#10#9',CS.CabinetJobStage AS JobStage'#13#10#9',JD.Orders'#13#10#9',JD.Mfg_Sta' +
      'rt'#13#10#9',JD.Percent_Complete_Nailing'#13#10#9',JD.Percent_Complete_Finish'#13 +
      #10#9',JD.Planned_Shipped_Date'#13#10#9',JD.Planned_Install_Date'#13#10#9',JD.Desi' +
      'gn_Deposit_Received'#13#10#9',JD.Construction_Type'#13#10#9',JD.Finalized_Sale' +
      's_Amount_Gross'#13#10#9',JD.TotalTime_Calc_Final_DesEng'#13#10#9',JC.TrueJobMa' +
      'rgin'#13#10#9',JC.MarkupAmount'#13#10#9',JC.CabinetsCost'#13#10#9',JC.OptionsCost'#13#10#9',' +
      'JC.FinishCost'#13#10#9',JC.DeliveryCost'#13#10#9',JC.InstallCost'#13#10#9',JC.TouchUp' +
      'Cost'#13#10#9',JC.ReferralCost'#13#10#9',JC.ExternalID'#13#10#9',JD.Green_Folder_Comp' +
      'leted'#13#10#9',JD.Total_SalesIssues'#13#10#9',JD.Pending_SalesIssues'#13#10#9',JD.pd' +
      '_SelectionsStage'#13#10#9',CTL.Zip'#13#10#9',CTL.Closet_Bid'#13#10#9',CTL.Closet_Bid_' +
      'Amount'#13#10#9',COALESCE(CTL.bidamount / NULLIF(CTL.LFbid, 0), 0) AS B' +
      'idPerLF'#13#10#9',COALESCE(JD.Sales_Amount / NULLIF(JD.LF_SIZE, 0), 0) ' +
      'AS SalesPerLF'#13#10#9',COALESCE(JD.Finalized_Sales_Amount / NULLIF(JD.' +
      'LF_Size_Final, 0), 0) AS FinalPerLF'#13#10#9',C.AcctStage'#13#10#9',C.Active_B' +
      'id_Amount'#13#10#9',C.Active_Sales_Amount'#13#10#9',C.Total_Bid_Amount'#13#10#9',C.To' +
      'tal_Sales_Amount'#13#10#9',C.Total_Finalized_Sales'#13#10#9',C.AcctStatus'#13#10#9',F' +
      'S.First_Finalized_Sales AS First_Finalized_Sale_DT'#13#10#9',CTL.Lost_B' +
      'id_Status'#13#10#9',CTL.Lost_Bid_Stage'#13#10#9',C.ID AS ContractorID'#13#10#9',C.ID ' +
      'AS BusinessID'#13#10#9',JD.DesignAgreementDate'#13#10#9',JD.DesignAgreementAmo' +
      'unt'#13#10#9',CTL.comments'#13#10#9',DATEDIFF(dd, CTL.bidsubmitted, CTL.bidres' +
      'ultdate) AS BidToLostDays'#13#10#9',DATEDIFF(dd, CTL.bidsubmitted, JD.A' +
      'pproved_Sales) AS BidToSalesDays'#13#10#9',DATEDIFF(dd, JD.Finalized_Sa' +
      'les, CTL.Lost_Sales_Date) AS SoldToLostSalesDays'#13#10#9',DATEDIFF(dd,' +
      ' JD.Approved_Sales, JD.Green_Folder_Completed) AS SoldToGreenDay' +
      's'#13#10#9',DATEDIFF(dd, JD.Green_Folder_Completed, JD.Finalized_Sales)' +
      ' AS GreenToFinalDays'#13#10#9',DATEDIFF(dd, JD.Finalized_Sales, JD.Ship' +
      'ped) AS FinalToShipDays'#13#10#9',DATEDIFF(dd, CTL.bidsubmitted, JD.Shi' +
      'pped) AS BidToShipDays'#13#10#9',DATEDIFF(wk, CTL.bidsubmitted, CTL.bid' +
      'resultdate) AS BidToLostWks'#13#10#9',DATEDIFF(wk, CTL.bidsubmitted, JD' +
      '.Approved_Sales) AS BidToSalesWks'#13#10#9',DATEDIFF(wk, JD.Finalized_S' +
      'ales, CTL.Lost_Sales_Date) AS SoldToLostSalesWks'#13#10#9',DATEDIFF(wk,' +
      ' JD.Finalized_Sales, JD.Mfg_Start) AS FinalToMfgStartWks'#13#10#9',DATE' +
      'DIFF(wk, JD.Approved_Sales, JD.Green_Folder_Completed) AS SoldTo' +
      'GreenWks'#13#10#9',DATEDIFF(wk, JD.Green_Folder_Completed, JD.Finalized' +
      '_Sales) AS GreenToFinalWks'#13#10#9',DATEDIFF(wk, JD.Mfg_Start, JD.Ship' +
      'ped) AS MfgStartToShipWks'#13#10#9',DATEDIFF(wk, CTL.bidsubmitted, JD.S' +
      'hipped) AS BidToShipWks'#13#10#9',YEAR(JD.Finalized_Sales) AS TimelineY' +
      'ear'#13#10#9',JD.ArchitectID'#13#10#9',JD.DesignerID'#13#10#9',JD.JobStatus'#13#10#9',JD.Cab' +
      'inetBudget'#13#10#9',JD.ShowroomLastVisit'#13#10#9',CTL.CustomerJobStatus'#13#10#9',C' +
      'TL.StreetNum'#13#10#9',JD.Wood_Type_Final'#13#10#9',JD.Finish_Type'#13#10#9',P.Report' +
      'Date'#13#10#9',P.ID AS PermitID'#13#10#9',JD.JobFolderLink'#13#10#9',C.BusinessFolder' +
      'Link'#13#10#9',NA.NoApplianceBidReason AS ReasonForNoApplianceBid'#13#10#9',PL' +
      'B.RequestApplianceBid'#13#10#9',JD.Closed_by_payment AS CabClosedByPaym' +
      'ent'#13#10#9',JD.ClosedByPaymentUser AS CabClosedByPaymentUser'#13#10#9',JD.Cl' +
      'osedByPaymentDate AS CabClosedByPaymentDate'#13#10#9','#13#10#9'-- appliance f' +
      'ields from OUTER APPLY (AStat)'#13#10#9'AStat.ApplianceActionNeeded AS ' +
      'ActionNeeded'#13#10#9',AStat.ApplianceLogginDate'#13#10#9',AStat.ApplianceRequ' +
      'estDate'#13#10#9',AStat.ApplianceBidDate'#13#10#9',AStat.ApplianceBidAmount'#13#10#9 +
      ',AStat.ApplianceStage'#13#10#9',AStat.ApplicationCurrentPrice'#13#10#9',AStat.' +
      'ApplicationCurrentDate'#13#10#9',AStat.AppClosedByPayment'#13#10#9',AStat.AppC' +
      'losedByPaymentUser'#13#10#9',AStat.AppClosedByPaymentDate'#13#10#9','#13#10#9'-- coun' +
      'tertop fields from OUTER APPLY (CStat)'#13#10#9'CStat.CounterTopActionN' +
      'eeded'#13#10#9',CStat.CounterTopLogginDate'#13#10#9',CStat.CounterTopRequestDa' +
      'te'#13#10#9',CStat.CounterTopBidDate'#13#10#9',CStat.CounterTopBidAmount'#13#10#9',CS' +
      'tat.CounterTopStage'#13#10#9',CStat.CounterTopCurrentPrice'#13#10#9',CStat.Cou' +
      'nterTopCurrentDate'#13#10#9',CStat.CttClosedByPayment'#13#10#9',CStat.CttClose' +
      'dByPaymentUser'#13#10#9',CStat.CttClosedByPaymentDate'#13#10#9',CTL.GreenFolde' +
      'rLink'#13#10#9',JD.AccountManagerID'#13#10#9',CTL.CompetitorID'#13#10#9',CP.CompanyNa' +
      'me AS CompetitorName'#13#10#9',JD.Comments AS FinalizedSalesComments'#13#10#9 +
      ',COALESCE(JD.Finalized_Sales_Amount_Gross, 0) - COALESCE(JC.Tota' +
      'lCost, 0) AS grossprofitTest'#13#10#9',JD.pd_pctDES'#13#10#9',JD.CustomProduct' +
      'ion'#13#10#9',B.BaseHouseAmount'#13#10#9',A.Name AS Architect'#13#10#9',D.Name AS Des' +
      'igner'#13#10'FROM dbo.PCJobData AS JD'#13#10'INNER JOIN dbo.customteamlog AS' +
      ' CTL ON JD.ID = CTL.jobnum'#13#10'INNER JOIN dbo.vCabinetStagewithIdx ' +
      'AS CS ON CS.ID = JD.ID'#13#10'LEFT JOIN dbo.ProductLineBids AS PLB ON ' +
      'PLB.JobID = JD.ID'#13#10'LEFT JOIN dbo.NoApplianceBidReasons AS NA ON ' +
      'NA.ID = PLB.NoApplianceBidReasonID'#13#10'LEFT JOIN dbo.NoCounterTopBi' +
      'dReasons AS NCT ON NCT.ID = PLB.NoCounterTopBidReasonID'#13#10'LEFT JO' +
      'IN dbo.Appliance_Jobs AS AJ ON AJ.JobID = JD.ID'#13#10'LEFT JOIN dbo.C' +
      'ounterTop_Jobs AS CJ ON CJ.JobID = JD.ID'#13#10'LEFT JOIN ('#13#10#9'SELECT C' +
      'ontractor'#13#10#9#9',MIN(Finalized_Sales) AS First_Finalized_Sales'#13#10#9'FR' +
      'OM dbo.PCJobData'#13#10#9'GROUP BY Contractor'#13#10#9') AS FS ON JD.Contracto' +
      'r = FS.Contractor'#13#10'LEFT JOIN dbo.Contractor AS C ON JD.Contracto' +
      'rID = C.ID'#13#10'LEFT JOIN dbo.JobCosting AS JC ON JD.ID = JC.Externa' +
      'lID'#13#10'LEFT JOIN dbo.Cities AS CT ON JD.Job_Location = CT.City'#13#10'LE' +
      'FT JOIN ('#13#10#9'SELECT LinkedJobID'#13#10#9#9',MAX(ReportDate) AS ReportDate' +
      #13#10#9#9',MAX(ID) AS ID'#13#10#9'FROM JobLeads.dbo.Permits'#13#10#9'GROUP BY Linked' +
      'JobID'#13#10#9') AS P ON JD.ID = P.LinkedJobID'#13#10'LEFT JOIN Competitors.d' +
      'bo.Competitors AS CP ON CP.ID = CTL.CompetitorID'#13#10'LEFT JOIN dbo.' +
      'BidCloseDetail AS BCD ON BCD.ID = CTL.Close_Detail_ID'#13#10'LEFT JOIN' +
      ' dbo.PCProductionData AS PD ON PD.JobID = JD.ID'#13#10'LEFT JOIN dbo.P' +
      'COs AS PCO ON PCO.ID = PD.PCOID'#13#10'LEFT JOIN dbo.PCOProjectStakeHo' +
      'lders AS PSH ON PSH.PCOID = PD.PCOID'#13#10'LEFT JOIN dbo.ProjectPlans' +
      'ContractAddendum AS B ON B.PlanID = PD.PlanID'#13#10#9'AND B.ContractAd' +
      'dendumID = PSH.ContractAddendumID'#13#10'LEFT JOIN Contractor A ON A.I' +
      'D = JD.ArchitectID'#13#10'LEFT JOIN Contractor D ON D.ID = JD.Designer' +
      'ID'#13#10'OUTER APPLY ('#13#10#9'SELECT CASE '#13#10#9#9#9'WHEN AJ.App_Job_ID IS NULL'#13 +
      #10#9#9#9#9'THEN '#39'No Appliance Bid'#39#13#10#9#9#9'WHEN AJ.LostBid_Date IS NOT NUL' +
      'L'#13#10#9#9#9#9'OR AJ.LostSale_Date IS NOT NULL'#13#10#9#9#9#9'THEN '#39'No Action - Lo' +
      'st'#39#13#10#9#9#9'WHEN PLB.RequestApplianceBid = 0'#13#10#9#9#9#9'THEN '#39'No Appliance' +
      ' Bid - '#39' + ISNULL(NA.NoApplianceBidReason, '#39'No Reason'#39')'#13#10#9#9#9'WHEN' +
      ' AJ.Requested_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Request Bid'#39#13#10#9#9#9'WHEN AJ.R' +
      'equested_Date IS NOT NULL'#13#10#9#9#9#9'AND AJ.Bid_Date IS NULL'#13#10#9#9#9#9'THEN' +
      ' '#39'Complete Bid'#39#13#10#9#9#9'WHEN AJ.Bid_Date IS NOT NULL'#13#10#9#9#9#9'AND AJ.Bid' +
      'Sent_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Send Bid'#39#13#10#9#9#9'WHEN AJ.BidSent_Date ' +
      'IS NOT NULL'#13#10#9#9#9#9'AND AJ.Sold_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Bid Follow-' +
      'Up'#39#13#10#9#9#9'WHEN AJ.Sold_Date IS NOT NULL'#13#10#9#9#9#9'AND AJ.Finalized_Date' +
      ' IS NULL'#13#10#9#9#9#9'THEN '#39'Sales Follow'#39#13#10#9#9#9'WHEN AJ.Finalized_Date IS ' +
      'NOT NULL'#13#10#9#9#9#9'THEN '#39'Finalized Sales'#39#13#10#9#9#9'END AS ApplianceActionN' +
      'eeded'#13#10#9#9',AJ.LoggedIn_Date AS ApplianceLogginDate'#13#10#9#9',AJ.Request' +
      'ed_Date AS ApplianceRequestDate'#13#10#9#9',AJ.BidSent_Date AS Appliance' +
      'BidDate'#13#10#9#9',AJ.BidSent_Amount AS ApplianceBidAmount'#13#10#9#9',AJ.Stage' +
      ' AS ApplianceStage'#13#10#9#9',CASE '#13#10#9#9#9'WHEN AJ.Finalized_Amount IS NOT' +
      ' NULL'#13#10#9#9#9#9'THEN AJ.Finalized_Amount'#13#10#9#9#9'WHEN AJ.Sold_Amount IS N' +
      'OT NULL'#13#10#9#9#9#9'THEN AJ.Sold_Amount'#13#10#9#9#9'WHEN AJ.BidSent_Amount IS N' +
      'OT NULL'#13#10#9#9#9#9'THEN AJ.BidSent_Amount'#13#10#9#9#9'END AS ApplicationCurren' +
      'tPrice'#13#10#9#9',CASE '#13#10#9#9#9'WHEN AJ.Finalized_Date IS NOT NULL'#13#10#9#9#9#9'THE' +
      'N AJ.Finalized_Date'#13#10#9#9#9'WHEN AJ.Sold_Date IS NOT NULL'#13#10#9#9#9#9'THEN ' +
      'AJ.Sold_Date'#13#10#9#9#9'WHEN AJ.BidSent_Date IS NOT NULL'#13#10#9#9#9#9'THEN AJ.B' +
      'idSent_Date'#13#10#9#9#9'END AS ApplicationCurrentDate'#13#10#9#9',AJ.Closed_By_P' +
      'ayment AS AppClosedByPayment'#13#10#9#9',AJ.ClosedByPaymentUser AS AppCl' +
      'osedByPaymentUser'#13#10#9#9',AJ.ClosedByPaymentDate AS AppClosedByPayme' +
      'ntDate'#13#10#9') AS AStat'#13#10'OUTER APPLY ('#13#10#9'SELECT CASE '#13#10#9#9#9'WHEN CJ.Jo' +
      'bID IS NULL'#13#10#9#9#9#9'THEN '#39'No CounterTop Bid'#39#13#10#9#9#9'WHEN CJ.LostBid_Da' +
      'te IS NOT NULL'#13#10#9#9#9#9'OR CJ.LostSale_Date IS NOT NULL'#13#10#9#9#9#9'THEN '#39'N' +
      'o Action - Lost'#39#13#10#9#9#9'WHEN PLB.RequestCounterTopBid = 0'#13#10#9#9#9#9'THEN' +
      ' '#39'No CounterTop Bid - '#39' + ISNULL(NCT.NoCounterTopBidReason, '#39'No ' +
      'Reason'#39')'#13#10#9#9#9'WHEN CJ.Requested_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Request B' +
      'id'#39#13#10#9#9#9'WHEN CJ.Requested_Date IS NOT NULL'#13#10#9#9#9#9'AND CJ.Bid_Date ' +
      'IS NULL'#13#10#9#9#9#9'THEN '#39'Complete Bid'#39#13#10#9#9#9'WHEN CJ.Bid_Date IS NOT NUL' +
      'L'#13#10#9#9#9#9'AND CJ.BidSent_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Send Bid'#39#13#10#9#9#9'WHEN' +
      ' CJ.BidSent_Date IS NOT NULL'#13#10#9#9#9#9'AND CJ.Sold_Date IS NULL'#13#10#9#9#9#9 +
      'THEN '#39'Bid Follow-Up'#39#13#10#9#9#9'WHEN CJ.Sold_Date IS NOT NULL'#13#10#9#9#9#9'AND ' +
      'CJ.Finalized_Date IS NULL'#13#10#9#9#9#9'THEN '#39'Sales Follow'#39#13#10#9#9#9'WHEN CJ.F' +
      'inalized_Date IS NOT NULL'#13#10#9#9#9#9'THEN '#39'Finalized Sales'#39#13#10#9#9#9'END AS' +
      ' CounterTopActionNeeded'#13#10#9#9',CJ.LoggedIn_Date AS CounterTopLoggin' +
      'Date'#13#10#9#9',CJ.Requested_Date AS CounterTopRequestDate'#13#10#9#9',CJ.BidSe' +
      'nt_Date AS CounterTopBidDate'#13#10#9#9',CJ.BidSent_Amount AS CounterTop' +
      'BidAmount'#13#10#9#9',CJ.Stage AS CounterTopStage'#13#10#9#9',CASE '#13#10#9#9#9'WHEN CJ.' +
      'Finalized_Amount IS NOT NULL'#13#10#9#9#9#9'THEN CJ.Finalized_Amount'#13#10#9#9#9'W' +
      'HEN CJ.Sold_Amount IS NOT NULL'#13#10#9#9#9#9'THEN CJ.Sold_Amount'#13#10#9#9#9'WHEN' +
      ' CJ.BidSent_Amount IS NOT NULL'#13#10#9#9#9#9'THEN CJ.BidSent_Amount'#13#10#9#9#9'E' +
      'ND AS CounterTopCurrentPrice'#13#10#9#9',CASE '#13#10#9#9#9'WHEN CJ.Finalized_Dat' +
      'e IS NOT NULL'#13#10#9#9#9#9'THEN CJ.Finalized_Date'#13#10#9#9#9'WHEN CJ.Sold_Date ' +
      'IS NOT NULL'#13#10#9#9#9#9'THEN CJ.Sold_Date'#13#10#9#9#9'WHEN CJ.BidSent_Date IS N' +
      'OT NULL'#13#10#9#9#9#9'THEN CJ.BidSent_Date'#13#10#9#9#9'END AS CounterTopCurrentDa' +
      'te'#13#10#9#9',CJ.Closed_By_Payment AS CttClosedByPayment'#13#10#9#9',CJ.ClosedB' +
      'yPaymentUser AS CttClosedByPaymentUser'#13#10#9#9',CJ.ClosedByPaymentDat' +
      'e AS CttClosedByPaymentDate'#13#10#9') AS CStat'#13#10'WHERE COALESCE(JD.Sale' +
      's_Initial, N'#39#39') NOT LIKE '#39'IT'#39#13#10#9'AND JD.JobNum <> 888'#13#10#9'AND CAST(' +
      'JD.Finalized_Sales AS DATE) BETWEEN CAST(@STARTDATE AS DATE)'#13#10#9#9 +
      'AND CAST(@ENDDATE AS DATE)'#13#10
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 248
    Top = 536
  end
  object dsFinalizedSales: TDataSource
    DataSet = qryFinal
    Left = 352
    Top = 472
  end
end
