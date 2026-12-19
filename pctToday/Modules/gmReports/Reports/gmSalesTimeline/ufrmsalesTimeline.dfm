inherited frmSalesTimeline: TfrmSalesTimeline
  Left = 1980
  Top = 25
  Caption = 'Sales Timeline Report'
  ClientHeight = 971
  ClientWidth = 1744
  Position = poMainFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 952
    Width = 1744
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1744
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmSalesTimeline.imgList
    ParentColor = False
    TabOrder = 1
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
      GridLink = grdSalesTimeline
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdSalesTimeline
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
      Caption = 'Cost Fields'
      ImageIndex = 16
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
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1744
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
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1740
    ClientRectTop = 24
  end
  object grdSalesTimeline: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1744
    Height = 889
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
    object tvSalesTimeline: TcxGridDBTableView
      OnDblClick = tvSalesTimelineDblClick
      FilterBox.Visible = fvAlways
      DataController.DataSource = dmSalesTimeline.dsSalesTimeline
      DataController.KeyFieldNames = 'ctJobID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesTimelineNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesTimelineLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesTimelinebidamount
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
          Column = tvSalesTimelineJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Sales_Amount'
          Column = tvSalesTimelineSales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Finalized_Sales_Amount'
          Column = tvSalesTimelineFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_Size_Final'
          Column = tvSalesTimelineLF_Size_Final
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnJob'
          Column = tvSalesTimelineTotalTimeOnJob
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Number_Of_Units'
          Column = tvSalesTimelineNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_SIZE'
          Column = tvSalesTimelineLF_SIZE
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnJobEng'
          Column = tvSalesTimelineTotalTimeOnJobEng
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesTimelineCabinetCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesTimelineComputerCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesTimelineTotalCost
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvSalesTimelineFactor
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvSalesTimelineJobMargin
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
          Column = tvSalesTimelineFinalized_Sales_Amount_Gross
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvSalesTimelineTotalTime_Calc_Final_DesEng
        end
        item
          Format = '0.0000'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvSalesTimelineTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText
          Column = tvSalesTimelineTrueJobMargin
        end
        item
          Format = '0,0'
          Kind = skCount
          Position = spFooter
          Column = tvSalesTimelineCloset_Bid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesTimelineCloset_Bid_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesTimelineBidPerLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesTimelineFinalPerLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesTimelineSalesPerLF
        end
        item
          Format = ',0.0'
          Kind = skAverage
          Position = spFooter
          Column = tvSalesTimelineBidToSalesWks
        end
        item
          Format = ',0.0'
          Kind = skAverage
          Position = spFooter
          Column = tvSalesTimelineBidToShipWks
        end
        item
          Format = ',0.0'
          Kind = skAverage
          Position = spFooter
          Column = tvSalesTimelineFinalToMfgStartWks
        end
        item
          Format = ',0.0'
          Kind = skAverage
          Position = spFooter
          Column = tvSalesTimelineGreenToFinalWks
        end
        item
          Format = ',0.0'
          Kind = skAverage
          Position = spFooter
          Column = tvSalesTimelineMfgStartToShipWks
        end
        item
          Format = ',0.0'
          Kind = skAverage
          Position = spFooter
          Column = tvSalesTimelineSoldToGreenWks
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvSalesTimelineNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvSalesTimelineLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSalesTimelinebidamount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Sales_Amount'
          Column = tvSalesTimelineSales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_SIZE'
          Column = tvSalesTimelineLF_SIZE
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = tvSalesTimelineFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
          Column = tvSalesTimelineLF_Size_Final
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          FieldName = 'JobNum'
          Column = tvSalesTimelineJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = tvSalesTimelineFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
          Column = tvSalesTimelineLF_Size_Final
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'TotalTimeOnJob'
          Column = tvSalesTimelineTotalTimeOnJob
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'Number_Of_Units'
          Column = tvSalesTimelineNumber_Of_Units
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'TotalTimeOnJobEng'
          Column = tvSalesTimelineTotalTimeOnJobEng
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSalesTimelineCabinetCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSalesTimelineComputerCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSalesTimelineTotalCost
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvSalesTimelineFactor
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvSalesTimelineJobMargin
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
          Column = tvSalesTimelineFinalized_Sales_Amount_Gross
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvSalesTimelineTotalTime_Calc_Final_DesEng
        end
        item
          Format = '0.0000'
          Kind = skAverage
          OnGetText = tvSalesTimelineTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems21GetText
          Column = tvSalesTimelineTrueJobMargin
        end
        item
          Format = '0,0'
          Kind = skCount
          Column = tvSalesTimelineCloset_Bid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSalesTimelineCloset_Bid_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSalesTimelineBidPerLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSalesTimelineFinalPerLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSalesTimelineSalesPerLF
        end
        item
          Format = ',0.0'
          Kind = skAverage
          Column = tvSalesTimelineBidToSalesWks
        end
        item
          Format = ',0.0'
          Kind = skAverage
          Column = tvSalesTimelineBidToShipWks
        end
        item
          Format = ',0.0'
          Kind = skAverage
          Column = tvSalesTimelineFinalToMfgStartWks
        end
        item
          Format = ',0.0'
          Kind = skAverage
          Column = tvSalesTimelineGreenToFinalWks
        end
        item
          Format = ',0.0'
          Kind = skAverage
          Column = tvSalesTimelineMfgStartToShipWks
        end
        item
          Format = ',0.0'
          Kind = skAverage
          Column = tvSalesTimelineSoldToGreenWks
        end>
      DataController.Summary.OnAfterSummary = tvSalesTimelineDataControllerSummaryAfterSummary
      DataController.OnCompare = tvSalesTimelineDataControllerCompare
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
      Styles.ContentOdd = dmSalesTimeline.styOddRow
      OnCustomDrawColumnHeader = tvSalesTimelineCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvSalesTimelineCustomDrawGroupCell
      object tvSalesTimelineJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object tvSalesTimelinePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object tvSalesTimelineSales_Class: TcxGridDBColumn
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
      object tvSalesTimelineBidtype: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 81
      end
      object tvSalesTimelineConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesTimelineContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 246
      end
      object tvSalesTimelineBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvSalesTimelineOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvSalesTimelineJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 175
      end
      object tvSalesTimelinestreet_num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'street_num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSalesTimelinestreet_name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'street_name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesTimelineJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 125
      end
      object tvSalesTimelineZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSalesTimelineSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object tvSalesTimelineDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesTimelineteam: TcxGridDBColumn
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
      object tvSalesTimelineTotalTimeOnJobEng: TcxGridDBColumn
        Caption = 'Time on Job (Sales Eng)'
        DataBinding.FieldName = 'TotalTimeOnJobEng'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesTimelinebidlogtype: TcxGridDBColumn
        Caption = 'Bid Type'
        DataBinding.FieldName = 'bidlogtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSalesTimelinebidsubmitted: TcxGridDBColumn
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
      object tvSalesTimelinebidamount: TcxGridDBColumn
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
      object tvSalesTimelineLFbid: TcxGridDBColumn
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
      object tvSalesTimelineBidPerLF: TcxGridDBColumn
        Caption = '         Bid            (Price per LF) '
        DataBinding.FieldName = 'BidPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineCloset_Bid: TcxGridDBColumn
        Caption = 'Closet Bid'
        DataBinding.FieldName = 'Closet_Bid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taRightJustify
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvSalesTimelineCloset_Bid_Amount: TcxGridDBColumn
        Caption = 'Closet Bid Amount'
        DataBinding.FieldName = 'Closet_Bid_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineNumber_Of_Units: TcxGridDBColumn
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
      object tvSalesTimelinectJobID: TcxGridDBColumn
        DataBinding.FieldName = 'ctJobID'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesTimelineApproved_Sales: TcxGridDBColumn
        Caption = 'Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesTimelineSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesTimelineLF_SIZE: TcxGridDBColumn
        Caption = 'Sales LF'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineSalesPerLF: TcxGridDBColumn
        Caption = '       Sales          (Price per LF) '
        DataBinding.FieldName = 'SalesPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Complete'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineFinalized_Sales_Amount_Gross: TcxGridDBColumn
        Caption = 'Gross Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount_Gross'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesTimelineTotalTime_Calc_Final_DesEng: TcxGridDBColumn
        Caption = 'Finalized Revenue / Des Eng Time'
        DataBinding.FieldName = 'TotalTime_Calc_Final_DesEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvSalesTimelineTotalTimeOnJob: TcxGridDBColumn
        Caption = 'Time on Job (Design Eng)'
        DataBinding.FieldName = 'TotalTimeOnJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSalesTimelineLF_Size_Final: TcxGridDBColumn
        Caption = 'Finalized LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineFinalPerLF: TcxGridDBColumn
        Caption = '       Final          (Price per LF) '
        DataBinding.FieldName = 'FinalPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineCabinetCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Resulting Cabinet Price'
        DataBinding.FieldName = 'CabinetCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesTimelineComputerCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Computer Cost'
        DataBinding.FieldName = 'ComputerCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesTimelineFactor: TcxGridDBColumn
        Caption = 'Cabinet Markup'
        DataBinding.FieldName = 'Factor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSalesTimelineCabinetsCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Cabinets Cost'
        DataBinding.FieldName = 'CabinetsCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesTimelineOptionsCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Options Cost'
        DataBinding.FieldName = 'OptionsCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesTimelineFinishCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Finish Cost'
        DataBinding.FieldName = 'FinishCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesTimelineDeliveryCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Delivery Cost'
        DataBinding.FieldName = 'DeliveryCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesTimelineInstallCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Install Cost'
        DataBinding.FieldName = 'InstallCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesTimelineTouchUpCost: TcxGridDBColumn
        Tag = 1
        Caption = 'TouchUp Cost'
        DataBinding.FieldName = 'TouchUpCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesTimelineReferralCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Referral Cost'
        DataBinding.FieldName = 'ReferralCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesTimelineTotalCost: TcxGridDBColumn
        Tag = 1
        Caption = 'Total Cost'
        DataBinding.FieldName = 'TotalCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesTimelineJobMargin: TcxGridDBColumn
        Caption = 'Job Markup'
        DataBinding.FieldName = 'JobMargin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSalesTimelineMarkupAmount: TcxGridDBColumn
        Tag = 1
        Caption = 'Markup Amount'
        DataBinding.FieldName = 'MarkupAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSalesTimelinebidresultdate: TcxGridDBColumn
        Caption = 'Lost Bid Date'
        DataBinding.FieldName = 'bidresultdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelinebidresult: TcxGridDBColumn
        Caption = 'Lost Bid Reason'
        DataBinding.FieldName = 'bidresult'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineClose_Detail_ID: TcxGridDBColumn
        Caption = 'Lost Bid Detail'
        DataBinding.FieldName = 'Close_Detail_ID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Detail'
          end>
        Properties.ListSource = dmSalesTimeline.dsCloseDetail
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineawardedto: TcxGridDBColumn
        Caption = 'Awarded To'
        DataBinding.FieldName = 'awardedto'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesTimelineawardreason: TcxGridDBColumn
        Caption = 'Lost Comments'
        DataBinding.FieldName = 'awardreason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvSalesTimelineStaticStatus: TcxGridDBColumn
        Caption = 'Lost Status'
        DataBinding.FieldName = 'StaticStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineStaticStatusDetail: TcxGridDBColumn
        Caption = 'Lost Stage'
        DataBinding.FieldName = 'StaticStatusDetail'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmSalesTimeline.dsLostStage
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineLost_Sales_Date: TcxGridDBColumn
        Caption = 'Lost Sales Date'
        DataBinding.FieldName = 'Lost_Sales_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineSite_Ready_Date: TcxGridDBColumn
        Caption = 'Customer Expected Delivery'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineCity_Region: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'City_Region'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'RegionID'
        Properties.ListColumns = <
          item
            FieldName = 'Desc'
          end>
        Properties.ListSource = dmSalesTimeline.dsRegion
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSalesTimelineSub_Region: TcxGridDBColumn
        Caption = 'Sub Region'
        DataBinding.FieldName = 'Sub_Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesTimelineCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineLead_Type: TcxGridDBColumn
        Caption = 'Lead Type'
        DataBinding.FieldName = 'Lead_Type'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'TypeID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmSalesTimeline.dsLeadTypes
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelinelead_category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'lead_category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSalesTimelinelead_source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'lead_source'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSalesTimelinelead_provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'lead_provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSalesTimelineDesign_Deposit_Received: TcxGridDBColumn
        Caption = 'Design Deposit Received'
        DataBinding.FieldName = 'Design_Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineDeposit_Invoiced: TcxGridDBColumn
        Caption = 'Deposit Invoiced'
        DataBinding.FieldName = 'Deposit_Invoiced'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineQualifying_Close_Date: TcxGridDBColumn
        Caption = 'Qualifying Close Date'
        DataBinding.FieldName = 'Qualifying_Close_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineBidToSalesWks: TcxGridDBColumn
        Caption = 'Bid To Sales Wks'
        DataBinding.FieldName = 'BidToSalesWks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesTimelineSoldToGreenWks: TcxGridDBColumn
        Caption = 'Sold To Green Folder Wks'
        DataBinding.FieldName = 'SoldToGreenWks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesTimelineGreenToFinalWks: TcxGridDBColumn
        Caption = 'Green Folder To Finalized Wks'
        DataBinding.FieldName = 'GreenToFinalWks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesTimelineFinalToMfgStartWks: TcxGridDBColumn
        Caption = 'Finalized To Mfg Start Wks'
        DataBinding.FieldName = 'FinalToMfgStartWks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesTimelineMfgStartToShipWks: TcxGridDBColumn
        Caption = 'Mfg Start To Ship Wks'
        DataBinding.FieldName = 'MfgStartToShipWks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesTimelineShipped: TcxGridDBColumn
        Caption = 'Ship Date'
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesTimelineBidToShipWks: TcxGridDBColumn
        Caption = 'Bid To Ship Wks'
        DataBinding.FieldName = 'BidToShipWks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesTimelineTrueJobMargin: TcxGridDBColumn
        Tag = 1
        Caption = 'Job Margin'
        DataBinding.FieldName = 'TrueJobMargin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = tvSalesTimelineTrueJobMarginGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvSalesTimeline: TcxGridLevel
      GridView = tvSalesTimeline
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
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdSalesTimeline
    PopupMenus = <>
    Left = 468
    Top = 212
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 468
    Top = 267
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdSalesTimeline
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
    Left = 992
    Top = 4
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 1066
    Top = 4
  end
end
