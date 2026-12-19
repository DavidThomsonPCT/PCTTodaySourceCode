inherited frmGFCReport: TfrmGFCReport
  Left = 2001
  Top = 43
  Caption = 'Green Folder Complete Report'
  Color = clBtnFace
  Position = poMainFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 658
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmGFCReport.ButtonImageList
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 1274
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
      ImageIndex = 23
      ParentShowHint = False
      ShowHint = True
      OnClick = btnRefreshClick
    end
    object btnResetFilters: TToolButton
      Left = 47
      Top = 0
      Hint = 'Reset Grid to Default Settings'
      Caption = 'btnResetFilters'
      ImageIndex = 24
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
      ImageIndex = 26
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 133
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 25
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 172
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 27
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
      ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      GridLink = grdGreenFolder
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      GridLink = grdGreenFolder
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
      ImageIndex = 29
      OnClick = btnExportClick
    end
    object btnDateRange: TToolButton
      Left = 344
      Top = 0
      Hint = 'Select a specified date range'
      ImageIndex = 28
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
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 658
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
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ExplicitWidth = 1274
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 654
    ClientRectTop = 24
  end
  object grdGreenFolder: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 658
    Height = 276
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
    LookAndFeel.SkinName = ''
    ExplicitWidth = 1274
    ExplicitHeight = 917
    object gvGreenFolder: TcxGridDBTableView
      FilterBox.Visible = fvAlways
      OnEditing = gvGreenFolderEditing
      DataController.DataSource = dmGFCReport.dsGreenFolder
      DataController.KeyFieldNames = 'ctJobID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvGreenFolderNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvGreenFolderLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvGreenFolderbidamount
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
          Column = gvGreenFolderJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Sales_Amount'
          Column = gvGreenFolderSales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Finalized_Sales_Amount'
          Column = gvGreenFolderFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_Size_Final'
          Column = gvGreenFolderLF_Size_Final
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnJob'
          Column = gvGreenFolderTotalTimeOnJob
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Number_Of_Units'
          Column = gvGreenFolderNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_SIZE'
          Column = gvGreenFolderLF_SIZE
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnJobEng'
          Column = gvGreenFolderTotalTimeOnJobEng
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
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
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
          Column = gvGreenFolderFinalized_Sales_Amount_Gross
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = gvGreenFolderTotalTime_Calc_Final_DesEng
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = grdFinalizedSalesReportYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText
        end
        item
          Format = '0,0'
          Kind = skCount
          Position = spFooter
          Column = gvGreenFolderCloset_Bid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvGreenFolderCloset_Bid_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvGreenFolderNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvGreenFolderLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvGreenFolderbidamount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Sales_Amount'
          Column = gvGreenFolderSales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_SIZE'
          Column = gvGreenFolderLF_SIZE
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = gvGreenFolderFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
          Column = gvGreenFolderLF_Size_Final
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          FieldName = 'JobNum'
          Column = gvGreenFolderJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = gvGreenFolderFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
          Column = gvGreenFolderLF_Size_Final
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'TotalTimeOnJob'
          Column = gvGreenFolderTotalTimeOnJob
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'Number_Of_Units'
          Column = gvGreenFolderNumber_Of_Units
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'TotalTimeOnJobEng'
          Column = gvGreenFolderTotalTimeOnJobEng
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '0.00'
          Kind = skAverage
        end
        item
          Format = '0.00'
          Kind = skAverage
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
          Column = gvGreenFolderFinalized_Sales_Amount_Gross
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = gvGreenFolderTotalTime_Calc_Final_DesEng
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = grdFinalizedSalesReportYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText
        end
        item
          Format = '0,0'
          Kind = skCount
          Column = gvGreenFolderCloset_Bid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvGreenFolderCloset_Bid_Amount
        end>
      DataController.Summary.OnAfterSummary = grdFinalizedSalesReportYearToDateDataControllerSummaryAfterSummary
      DataController.OnCompare = grdFinalizedSalesReportYearToDateDataControllerCompare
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
      Styles.ContentOdd = dmGFCReport.styOddRow
      OnCustomDrawColumnHeader = gvGreenFolderCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvGreenFolderCustomDrawGroupCell
      object gvGreenFolderJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object gvGreenFolderPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object gvGreenFolderSales_Class: TcxGridDBColumn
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
      object gvGreenFolderBidtype: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvGreenFolderConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvGreenFolderContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 180
      end
      object gvGreenFolderBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object gvGreenFolderOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object gvGreenFolderJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 180
      end
      object gvGreenFolderstreet_num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'street_num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvGreenFolderstreet_name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'street_name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvGreenFolderJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 125
      end
      object gvGreenFolderZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvGreenFolderSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object gvGreenFolderDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvGreenFolderteam: TcxGridDBColumn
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
      object gvGreenFolderTotalTimeOnJobEng: TcxGridDBColumn
        Caption = 'Time on Job (Sales Eng)'
        DataBinding.FieldName = 'TotalTimeOnJobEng'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvGreenFolderbidlogtype: TcxGridDBColumn
        Caption = 'Bid Type'
        DataBinding.FieldName = 'bidlogtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvGreenFolderbidsubmitted: TcxGridDBColumn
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
      object gvGreenFolderbidamount: TcxGridDBColumn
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
      object gvGreenFolderLFbid: TcxGridDBColumn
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
      object gvGreenFolderNumber_Of_Units: TcxGridDBColumn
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
      object gvGreenFolderctJobID: TcxGridDBColumn
        DataBinding.FieldName = 'ctJobID'
        Visible = False
        VisibleForCustomization = False
      end
      object gvGreenFolderCloset_Bid: TcxGridDBColumn
        Caption = 'Closet Bid'
        DataBinding.FieldName = 'Closet_Bid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taRightJustify
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object gvGreenFolderCloset_Bid_Amount: TcxGridDBColumn
        Caption = 'Closet Bid Amount'
        DataBinding.FieldName = 'Closet_Bid_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taRightJustify
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object gvGreenFolderApproved_Sales: TcxGridDBColumn
        Caption = 'Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvGreenFolderSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvGreenFolderLF_SIZE: TcxGridDBColumn
        Caption = 'Sales LF'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvGreenFolderGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Complete'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvGreenFolderFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvGreenFolderFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvGreenFolderFinalized_Sales_Amount_Gross: TcxGridDBColumn
        Caption = 'Gross Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount_Gross'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvGreenFolderTotalTime_Calc_Final_DesEng: TcxGridDBColumn
        Caption = 'Finalized Revenue / Des Eng Time'
        DataBinding.FieldName = 'TotalTime_Calc_Final_DesEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvGreenFolderTotalTimeOnJob: TcxGridDBColumn
        Caption = 'Time on Job (Design Eng)'
        DataBinding.FieldName = 'TotalTimeOnJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvGreenFolderLF_Size_Final: TcxGridDBColumn
        Caption = 'Finalized LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvGreenFolderSite_Ready_Date: TcxGridDBColumn
        Caption = 'Customer Expected Delivery'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvGreenFolderCity_Region: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'City_Region'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'RegionID'
        Properties.ListColumns = <
          item
            FieldName = 'Desc'
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvGreenFolderSub_Region: TcxGridDBColumn
        Caption = 'Sub Region'
        DataBinding.FieldName = 'Sub_Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvGreenFolderCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvGreenFolderDesign_Deposit_Received: TcxGridDBColumn
        Caption = 'Design Deposit Received'
        DataBinding.FieldName = 'Design_Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvGreenFolderDeposit_Invoiced: TcxGridDBColumn
        Caption = 'Deposit Invoiced'
        DataBinding.FieldName = 'Deposit_Invoiced'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvGreenFolderDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvGreenFolderMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvGreenFolderShipped: TcxGridDBColumn
        Caption = 'Ship Date'
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvGreenFolderLost_Sales_Date: TcxGridDBColumn
        Caption = 'Lost Sales Date'
        DataBinding.FieldName = 'Lost_Sales_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvGreenFolderGreenFolderLink: TcxGridDBColumn
        Caption = 'Green Folder Link'
        DataBinding.FieldName = 'GreenFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object gvGreenFolderJobLinkFolder: TcxGridDBColumn
        Caption = 'Job Link Folder'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
    end
    object grdGreenFolderLevel1: TcxGridLevel
      GridView = gvGreenFolder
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
    Grid = grdGreenFolder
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
      Active = True
      Component = grdGreenFolder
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
        'Green Folder Complete')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44159.596267349540000000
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
