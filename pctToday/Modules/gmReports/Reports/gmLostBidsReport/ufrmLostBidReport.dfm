inherited frmLostBidReport: TfrmLostBidReport
  Left = 2174
  Top = 12
  Caption = 'Lost Bid Report'
  ClientHeight = 778
  ClientWidth = 1178
  Position = poMainFormCenter
  ExplicitWidth = 1196
  ExplicitHeight = 819
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 759
    Width = 1178
    ExplicitTop = 759
    ExplicitWidth = 1178
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1178
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmLostBidReport.imgList
    ParentColor = False
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 11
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
      GridLink = grdLostBidReport
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 47
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdLostBidReport
    end
    object Separator1: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'Separator1'
      ImageIndex = 9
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
    object Separator2: TToolButton
      Left = 211
      Top = 0
      Width = 8
      Caption = 'Separator2'
      ImageIndex = 9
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
      GridLink = grdLostBidReport
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdLostBidReport
    end
    object Separator3: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'Separator3'
      ImageIndex = 9
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 305
      Top = 0
      Hint = 'Export to Excel...'
      Caption = 'btnExport'
      ImageIndex = 15
      ParentShowHint = False
      ShowHint = True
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
      Properties.Alignment.Vert = taVCenter
      Height = 39
      Width = 121
      AnchorY = 20
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1178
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
    ClientRectBottom = 24
    ClientRectRight = 1178
    ClientRectTop = 24
  end
  object grdLostBidReport: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1178
    Height = 696
    Align = alClient
    TabOrder = 3
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    object grdLostBidReportYearToDate: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = grdLostBidReportYearToDateEditing
      DataController.DataSource = dmLostBidReport.dsLostBid
      DataController.KeyFieldNames = 'ctJobID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = grdLostBidReportYearToDateNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = grdLostBidReportYearToDateLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = grdLostBidReportYearToDatebidamount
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
          Column = grdLostBidReportYearToDateJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Sales_Amount'
          Column = grdLostBidReportYearToDateSales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Finalized_Sales_Amount'
          Column = grdLostBidReportYearToDateFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_Size_Final'
          Column = grdLostBidReportYearToDateLF_Size_Final
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnJob'
          Column = grdLostBidReportYearToDateTotalTimeOnJob
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Number_Of_Units'
          Column = grdLostBidReportYearToDateNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_SIZE'
          Column = grdLostBidReportYearToDateLF_SIZE
        end
        item
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnJobEng'
          Column = grdLostBidReportYearToDateTotalTimeOnJobEng
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = grdLostBidReportYearToDateBidPerLF
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          Column = grdLostBidReportYearToDateLostBidTimeonJob
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = grdLostBidReportYearToDateNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = grdLostBidReportYearToDateLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = grdLostBidReportYearToDatebidamount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Sales_Amount'
          Column = grdLostBidReportYearToDateSales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_SIZE'
          Column = grdLostBidReportYearToDateLF_SIZE
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = grdLostBidReportYearToDateFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
          Column = grdLostBidReportYearToDateLF_Size_Final
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          FieldName = 'ctJobID'
          Column = grdLostBidReportYearToDateJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = grdLostBidReportYearToDateFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
          Column = grdLostBidReportYearToDateLF_Size_Final
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'TotalTimeOnJob'
          Column = grdLostBidReportYearToDateTotalTimeOnJob
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'Number_Of_Units'
          Column = grdLostBidReportYearToDateNumber_Of_Units
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'TotalTimeOnJobEng'
          Column = grdLostBidReportYearToDateTotalTimeOnJobEng
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = grdLostBidReportYearToDateBidPerLF
        end
        item
          Format = '0.00'
          Kind = skSum
          Column = grdLostBidReportYearToDateLostBidTimeonJob
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = grdLostBidReportYearToDateDataControllerCompare
      DateTimeHandling.DateFormat = 'mm/dd/yy'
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
      OptionsView.ShowColumnFilterButtons = sfbWhenSelected
      Styles.ContentOdd = dmLostBidReport.styOddRow
      OnCustomDrawColumnHeader = grdLostBidReportCurrentWeekCustomDrawColumnHeader
      OnCustomDrawGroupCell = grdLostBidReportYearToDateCustomDrawGroupCell
      object grdLostBidReportYearToDateJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object grdLostBidReportYearToDatePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object grdLostBidReportYearToDateSales_Class: TcxGridDBColumn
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
      object grdLostBidReportYearToDateBidtype: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object grdLostBidReportYearToDateContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 155
      end
      object grdLostBidReportYearToDateArchitectID: TcxGridDBColumn
        Caption = 'Architect'
        DataBinding.FieldName = 'ArchitectID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmLostBidReport.dsBusiness
        HeaderAlignmentHorz = taCenter
        Width = 155
      end
      object grdLostBidReportYearToDateDesignerID: TcxGridDBColumn
        Caption = 'Designer'
        DataBinding.FieldName = 'DesignerID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmLostBidReport.dsBusiness
        HeaderAlignmentHorz = taCenter
        Width = 155
      end
      object grdLostBidReportYearToDateBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object grdLostBidReportYearToDateOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object grdLostBidReportYearToDateJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 131
      end
      object grdLostBidReportYearToDatestreet_num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'street_num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object grdLostBidReportYearToDatestreet_name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'street_name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object grdLostBidReportYearToDateJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 125
      end
      object grdLostBidReportYearToDateZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object grdLostBidReportYearToDateSales_Initial: TcxGridDBColumn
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
      object grdLostBidReportYearToDateDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object grdLostBidReportYearToDateteam: TcxGridDBColumn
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
      object grdLostBidReportYearToDateLostBidTimeonJob: TcxGridDBColumn
        Caption = 'Lost Bid Time on Job (Design Eng)'
        DataBinding.FieldName = 'LostBidTimeonJob'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object grdLostBidReportYearToDateTotalTimeOnJob: TcxGridDBColumn
        Caption = 'Total Time on Job (Design Eng)'
        DataBinding.FieldName = 'TotalTimeOnJob'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object grdLostBidReportYearToDateTotalTimeOnJobEng: TcxGridDBColumn
        Caption = 'Total Time on Job (Sales Eng)'
        DataBinding.FieldName = 'TotalTimeOnJobEng'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object grdLostBidReportYearToDatebidlogtype: TcxGridDBColumn
        Caption = 'Bid Type'
        DataBinding.FieldName = 'bidlogtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object grdLostBidReportYearToDatebidsubmitted: TcxGridDBColumn
        Tag = 1
        Caption = 'Bid Date'
        DataBinding.FieldName = 'bidsubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 63
      end
      object grdLostBidReportYearToDatebidamount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'bidamount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 67
      end
      object grdLostBidReportYearToDateLFbid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFbid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 60
      end
      object grdLostBidReportYearToDateNumber_Of_Units: TcxGridDBColumn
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
      object grdLostBidReportYearToDatectJobID: TcxGridDBColumn
        DataBinding.FieldName = 'ctJobID'
        Visible = False
        VisibleForCustomization = False
      end
      object grdLostBidReportYearToDateApproved_Sales: TcxGridDBColumn
        Caption = 'Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object grdLostBidReportYearToDateSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object grdLostBidReportYearToDateLF_SIZE: TcxGridDBColumn
        Caption = 'Sales LF'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDateFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object grdLostBidReportYearToDateFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object grdLostBidReportYearToDateLF_Size_Final: TcxGridDBColumn
        Caption = 'Finalized LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDateFactor: TcxGridDBColumn
        Caption = 'Cabinet Margin'
        DataBinding.FieldName = 'Factor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object grdLostBidReportYearToDateJobMargin: TcxGridDBColumn
        Caption = 'Job Margin'
        DataBinding.FieldName = 'JobMargin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object grdLostBidReportYearToDateBidPerLF: TcxGridDBColumn
        Caption = 'Bid Price/LF'
        DataBinding.FieldName = 'BidPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 67
      end
      object grdLostBidReportYearToDatebidresultdate: TcxGridDBColumn
        Caption = 'Lost Bid Date'
        DataBinding.FieldName = 'bidresultdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDatebidresult: TcxGridDBColumn
        Caption = 'Lost Bid Reason'
        DataBinding.FieldName = 'bidresult'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDateClose_Detail_ID: TcxGridDBColumn
        Caption = 'Lost Bid Detail'
        DataBinding.FieldName = 'Close_Detail_ID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Detail'
          end>
        Properties.ListSource = dmLostBidReport.dsBidCloseDetail
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDateawardedto: TcxGridDBColumn
        Caption = 'Awarded To'
        DataBinding.FieldName = 'awardedto'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDateCustomerJobStatus: TcxGridDBColumn
        Caption = 'Contractor Job Status'
        DataBinding.FieldName = 'CustomerJobStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object grdLostBidReportYearToDateJobStatus: TcxGridDBColumn
        Caption = 'Job Status'
        DataBinding.FieldName = 'JobStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object grdLostBidReportYearToDateShowroomLastVisit: TcxGridDBColumn
        Caption = 'Showroom Last Visit'
        DataBinding.FieldName = 'ShowroomLastVisit'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object grdLostBidReportYearToDateawardreason: TcxGridDBColumn
        Caption = 'Lost Comments'
        DataBinding.FieldName = 'awardreason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object grdLostBidReportYearToDateStaticStatus: TcxGridDBColumn
        Caption = 'Lost Status'
        DataBinding.FieldName = 'StaticStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDateStaticStatusDetail: TcxGridDBColumn
        Caption = 'Lost Stage'
        DataBinding.FieldName = 'StaticStatusDetail'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmLostBidReport.dsLostStage
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDateLost_Sales_Date: TcxGridDBColumn
        Caption = 'Lost Sales Date'
        DataBinding.FieldName = 'Lost_Sales_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDateSite_Ready_Date: TcxGridDBColumn
        Caption = 'Customer Expected Delivery'
        DataBinding.FieldName = 'Customer_Expected_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDateCity_Region: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'City_Region'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'RegionID'
        Properties.ListColumns = <
          item
            FieldName = 'Desc'
          end>
        Properties.ListSource = dmLostBidReport.dsRegion
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object grdLostBidReportYearToDateSub_Region: TcxGridDBColumn
        Caption = 'Sub Region'
        DataBinding.FieldName = 'Sub_Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object grdLostBidReportYearToDateCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDateLead_Type: TcxGridDBColumn
        Caption = 'Lead Type'
        DataBinding.FieldName = 'Lead_Type'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'TypeID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmLostBidReport.dsLeadType
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDatelead_category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'lead_category'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'CatID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmLostBidReport.dsLeadCategory
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object grdLostBidReportYearToDatelead_source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'lead_source'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object grdLostBidReportYearToDatelead_provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'lead_provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object grdLostBidReportYearToDateDeposit_Invoiced: TcxGridDBColumn
        Caption = 'Deposit Invoiced'
        DataBinding.FieldName = 'Deposit_Invoiced'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDateDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDateCut_Job: TcxGridDBColumn
        Caption = 'Cut Date'
        DataBinding.FieldName = 'Cut_Job'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDateShipped: TcxGridDBColumn
        Caption = 'Ship Date'
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object grdLostBidReportYearToDateStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'AcctStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 83
      end
      object grdLostBidReportYearToDateAcctStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'AcctStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object grdLostBidReportYearToDateActive_Bid_Amount: TcxGridDBColumn
        Caption = 'Active Bid Amount'
        DataBinding.FieldName = 'Active_Bid_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object grdLostBidReportYearToDateActive_Sales_Amount: TcxGridDBColumn
        Caption = 'Active Sales Amount'
        DataBinding.FieldName = 'Active_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object grdLostBidReportYearToDateFirst_Finalized_Sale_DT: TcxGridDBColumn
        Caption = '1st Finalized Sales Date'
        DataBinding.FieldName = 'First_Finalized_Sale_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object grdLostBidReportYearToDateTotal_Bid_Amount: TcxGridDBColumn
        Caption = 'Bid History'
        DataBinding.FieldName = 'Total_Bid_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 81
      end
      object grdLostBidReportYearToDateTotal_Sales_Amount: TcxGridDBColumn
        Caption = 'Sales History'
        DataBinding.FieldName = 'Total_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object grdLostBidReportYearToDateTotal_Finalized_Amount: TcxGridDBColumn
        Caption = 'Total Finalized'
        DataBinding.FieldName = 'Total_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 81
      end
      object grdLostBidReportYearToDateLost_Bid_Status: TcxGridDBColumn
        Caption = 'Lost Bid Status'
        DataBinding.FieldName = 'Lost_Bid_Status'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 122
      end
      object grdLostBidReportYearToDateLost_Bid_Stage: TcxGridDBColumn
        Caption = 'Lost Bid Stage'
        DataBinding.FieldName = 'Lost_Bid_Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object grdLostBidReportYearToDateJobFolderLink: TcxGridDBColumn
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
      object grdLostBidReportYearToDateBusinessFolderLink: TcxGridDBColumn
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
    object grdLostBidReportLevel1: TcxGridLevel
      GridView = grdLostBidReportYearToDate
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 876
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 908
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 844
    Top = 4
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdLostBidReport
    PopupMenus = <>
    Left = 614
    Top = 2
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 718
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdLostBidReport
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]  [Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Lost Bids Report')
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
    Left = 1010
    Top = 10
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 320
    Top = 288
  end
end
