object frmFinalizedSalesReport: TfrmFinalizedSalesReport
  Left = 25
  Top = 73
  Caption = 'Finalized Sales Report'
  ClientHeight = 738
  ClientWidth = 1199
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object grdFinalizedSalesReport: TcxGrid
    Left = 0
    Top = 73
    Width = 1199
    Height = 665
    Align = alClient
    TabOrder = 0
    object grdFinalizedSalesReportLastWeek: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      OnCellDblClick = grdFinalizedSalesReportYearToDateCellDblClick
      DataController.DataSource = dmFinalizedSalesReport.dsReport
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = grdFinalizedSalesReportLastWeekNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = grdFinalizedSalesReportLastWeekLF_Size_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = grdFinalizedSalesReportLastWeekFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          Position = spFooter
          Column = grdFinalizedSalesReportLastWeekFinalized_Sales
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          FieldName = 'Factor'
          Column = grdFinalizedSalesReportLastWeekFactor
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'cabinetcost'
          Column = grdFinalizedSalesReportLastWeekCabinetCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = grdFinalizedSalesReportLastWeekComputerCost
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = grdFinalizedSalesReportLastWeekNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = grdFinalizedSalesReportLastWeekLF_Size_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = grdFinalizedSalesReportLastWeekFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          Column = grdFinalizedSalesReportLastWeekFinalized_Sales
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = grdFinalizedSalesReportLastWeekFactor
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = grdFinalizedSalesReportLastWeekCabinetCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = grdFinalizedSalesReportLastWeekComputerCost
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.Options = [soNullIgnore]
      DataController.Summary.OnAfterSummary = grdFinalizedSalesReportYearToDateDataControllerSummaryAfterSummary
      DataController.OnCompare = grdFinalizedSalesReportYearToDateDataControllerCompare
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
      Styles.ContentEven = frmLeads.cxStyle1
      OnCustomDrawColumnHeader = grdFinalizedSalesReportYearToDateCustomDrawColumnHeader
      object grdFinalizedSalesReportLastWeekJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 54
      end
      object grdFinalizedSalesReportLastWeekPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 45
      end
      object grdFinalizedSalesReportLastWeekSales_Class: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 50
      end
      object grdFinalizedSalesReportLastWeekBidtype: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 63
      end
      object grdFinalizedSalesReportLastWeekContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 143
      end
      object grdFinalizedSalesReportLastWeekBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 129
      end
      object grdFinalizedSalesReportLastWeekOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 149
      end
      object grdFinalizedSalesReportLastWeekJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 124
      end
      object grdFinalizedSalesReportLastWeekJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 89
      end
      object grdFinalizedSalesReportLastWeekSales_Initial: TcxGridDBColumn
        Caption = 'Sold By'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 58
      end
      object grdFinalizedSalesReportLastWeekteam: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'team'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 49
      end
      object grdFinalizedSalesReportLastWeekFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 74
      end
      object grdFinalizedSalesReportLastWeekFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 87
      end
      object grdFinalizedSalesReportLastWeekLF_Size_Final: TcxGridDBColumn
        Caption = 'LF FINAL'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 63
      end
      object grdFinalizedSalesReportLastWeekNumber_Of_Units: TcxGridDBColumn
        Caption = '# Of Units'
        DataBinding.FieldName = 'Number_Of_Units'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 54
      end
      object grdFinalizedSalesReportLastWeekLost_Finalized_Date: TcxGridDBColumn
        Caption = 'Lost Finalized Date'
        DataBinding.FieldName = 'Lost_Finalized_Date'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
      end
      object grdFinalizedSalesReportLastWeekFactor: TcxGridDBColumn
        Caption = 'Margin'
        DataBinding.FieldName = 'Factor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 44
      end
      object grdFinalizedSalesReportLastWeekCabinetCost: TcxGridDBColumn
        Caption = 'Cabinet Cost'
        DataBinding.FieldName = 'CabinetCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taBottomJustify
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        HeaderGlyphAlignmentVert = vaBottom
        Options.Editing = False
        Width = 95
      end
      object grdFinalizedSalesReportLastWeekComputerCost: TcxGridDBColumn
        Caption = 'Computer Cost'
        DataBinding.FieldName = 'computercost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taBottomJustify
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        HeaderGlyphAlignmentVert = vaBottom
        Options.Editing = False
        Width = 92
      end
      object grdFinalizedSalesReportLastWeekComments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Vert = taVCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 200
      end
      object grdFinalizedSalesReportLastWeekcounty: TcxGridDBColumn
        Caption = 'County'
        DataBinding.FieldName = 'county'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 109
      end
      object grdFinalizedSalesReportLastWeekcity_region: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'city_region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 59
      end
      object grdFinalizedSalesReportLastWeeksub_region: TcxGridDBColumn
        Caption = 'Sub-Region'
        DataBinding.FieldName = 'sub_region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 153
      end
      object grdFinalizedSalesReportLastWeekApproved_Sales: TcxGridDBColumn
        Caption = 'Date Sold'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 71
      end
      object grdFinalizedSalesReportLastWeekLF_Size: TcxGridDBColumn
        Caption = 'LF Size'
        DataBinding.FieldName = 'LF_Size'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 44
      end
      object grdFinalizedSalesReportLastWeekBidSubmitted: TcxGridDBColumn
        Caption = 'Bid Submit Date'
        DataBinding.FieldName = 'BidSubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 77
      end
      object grdFinalizedSalesReportLastWeekBidAmount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'BidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0.00;(-$,0.00)'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 85
      end
      object grdFinalizedSalesReportLastWeekLFBid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFBid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 44
      end
      object grdFinalizedSalesReportLastWeekJobID: TcxGridDBColumn
        DataBinding.FieldName = 'expr1'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        VisibleForCustomization = False
      end
      object grdFinalizedSalesReportLastWeekID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
      end
      object grdFinalizedSalesReportLastWeekLead_Category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'Lead_Category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 150
      end
      object grdFinalizedSalesReportLastWeekLead_Source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'Lead_Source'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 150
      end
      object grdFinalizedSalesReportLastWeekLead_Provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'Lead_Provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 150
      end
    end
    object grdFinalizedSalesReportCurrentWeek: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      OnCellDblClick = grdFinalizedSalesReportYearToDateCellDblClick
      DataController.DataSource = dmFinalizedSalesReport.dsReport
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = grdFinalizedSalesReportCurrentWeekNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = grdFinalizedSalesReportCurrentWeekLF_Size_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = grdFinalizedSalesReportCurrentWeekFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          Position = spFooter
          Column = grdFinalizedSalesReportCurrentWeekFinalized_Sales
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = grdFinalizedSalesReportCurrentWeekFactor
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          Column = grdFinalizedSalesReportCurrentWeekCabinetCost
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          Column = grdFinalizedSalesReportCurrentWeekComputerCost
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = grdFinalizedSalesReportCurrentWeekNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = grdFinalizedSalesReportCurrentWeekLF_Size_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = grdFinalizedSalesReportCurrentWeekFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          Column = grdFinalizedSalesReportCurrentWeekFinalized_Sales
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = grdFinalizedSalesReportCurrentWeekFactor
        end
        item
          Kind = skSum
          Column = grdFinalizedSalesReportCurrentWeekCabinetCost
        end
        item
          Column = grdFinalizedSalesReportCurrentWeekComputerCost
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.Options = [soNullIgnore]
      DataController.Summary.OnAfterSummary = grdFinalizedSalesReportYearToDateDataControllerSummaryAfterSummary
      DataController.OnCompare = grdFinalizedSalesReportYearToDateDataControllerCompare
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
      Styles.ContentEven = frmLeads.cxStyle1
      OnCustomDrawColumnHeader = grdFinalizedSalesReportYearToDateCustomDrawColumnHeader
      object grdFinalizedSalesReportCurrentWeekJobNum: TcxGridDBColumn
        Caption = 'Jobnum'
        DataBinding.FieldName = 'JobNum'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
      end
      object grdFinalizedSalesReportCurrentWeekPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 45
      end
      object grdFinalizedSalesReportCurrentWeekSales_Class: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 50
      end
      object grdFinalizedSalesReportCurrentWeekBidtype: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 76
      end
      object grdFinalizedSalesReportCurrentWeekContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 198
      end
      object grdFinalizedSalesReportCurrentWeekBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 174
      end
      object grdFinalizedSalesReportCurrentWeekOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 97
      end
      object grdFinalizedSalesReportCurrentWeekJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 120
      end
      object grdFinalizedSalesReportCurrentWeekJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 94
      end
      object grdFinalizedSalesReportCurrentWeekSales_Initial: TcxGridDBColumn
        Caption = 'Sold By'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 58
      end
      object grdFinalizedSalesReportCurrentWeekteam: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'team'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 64
      end
      object grdFinalizedSalesReportCurrentWeekFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 73
      end
      object grdFinalizedSalesReportCurrentWeekFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;(-$,0)'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 91
      end
      object grdFinalizedSalesReportCurrentWeekLF_Size_Final: TcxGridDBColumn
        Caption = 'LF FINAL'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 58
      end
      object grdFinalizedSalesReportCurrentWeekNumber_Of_Units: TcxGridDBColumn
        Caption = '# Of Units'
        DataBinding.FieldName = 'Number_Of_Units'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 72
      end
      object grdFinalizedSalesReportCurrentWeekLost_Finalized_Date: TcxGridDBColumn
        Caption = 'Lost Finalized Date'
        DataBinding.FieldName = 'Lost_Finalized_Date'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
      end
      object grdFinalizedSalesReportCurrentWeekFactor: TcxGridDBColumn
        Caption = 'Margin'
        DataBinding.FieldName = 'Factor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 52
      end
      object grdFinalizedSalesReportCurrentWeekCabinetCost: TcxGridDBColumn
        Caption = 'Cabinet Cost'
        DataBinding.FieldName = 'CabinetCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.Alignment.Vert = taBottomJustify
        Properties.DisplayFormat = '$,0.00;(-$,0.00)'
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 81
      end
      object grdFinalizedSalesReportCurrentWeekComputerCost: TcxGridDBColumn
        Caption = 'Computer Cost'
        DataBinding.FieldName = 'computercost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.Alignment.Vert = taBottomJustify
        Properties.DisplayFormat = '$,0.00;(-$,0.00)'
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 81
      end
      object grdFinalizedSalesReportCurrentWeekComments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 184
      end
      object grdFinalizedSalesReportCurrentWeekCounty: TcxGridDBColumn
        Caption = 'County'
        DataBinding.FieldName = 'county'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 136
      end
      object grdFinalizedSalesReportCurrentWeekRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'city_region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 52
      end
      object grdFinalizedSalesReportCurrentWeekSub_Region: TcxGridDBColumn
        Caption = 'Sub-Region'
        DataBinding.FieldName = 'sub_region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 137
      end
      object grdFinalizedSalesReportCurrentWeekApproved_Sales: TcxGridDBColumn
        Caption = 'Date Sold'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 70
      end
      object grdFinalizedSalesReportCurrentWeekLF_Size: TcxGridDBColumn
        Caption = 'LF Size'
        DataBinding.FieldName = 'LF_Size'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 49
      end
      object grdFinalizedSalesReportCurrentWeekBidSubmitted: TcxGridDBColumn
        Caption = 'Bid Submit Date'
        DataBinding.FieldName = 'BidSubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 85
      end
      object grdFinalizedSalesReportCurrentWeekBidAmount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'BidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0.00;(-$,0.00)'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 81
      end
      object grdFinalizedSalesReportCurrentWeekLFBid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFBid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 48
      end
      object grdFinalizedSalesReportCurrentWeekID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
      end
      object grdFinalizedSalesReportCurrentWeekJobID: TcxGridDBColumn
        DataBinding.FieldName = 'expr1'
        Visible = False
        VisibleForCustomization = False
      end
      object grdFinalizedSalesReportCurrentWeekLead_Category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'Lead_Category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 150
      end
      object grdFinalizedSalesReportCurrentWeekLead_Source: TcxGridDBColumn
        Caption = 'Lead Souce'
        DataBinding.FieldName = 'Lead_Souce'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 150
      end
      object grdFinalizedSalesReportCurrentWeekLead_Provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'Lead_Provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 150
      end
    end
    object grdFinalizedSalesReportYearToDate: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      OnCellDblClick = grdFinalizedSalesReportYearToDateCellDblClick
      DataController.DataSource = dmFinalizedSalesReport.dsReport
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = grdFinalizedSalesReportYearToDateNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = grdFinalizedSalesReportYearToDateLF_Size_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = grdFinalizedSalesReportYearToDateFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          Position = spFooter
          Column = grdFinalizedSalesReportYearToDateFinalized_Sales
        end
        item
          Format = ',0.00;(,0.00)'
          Position = spFooter
          FieldName = 'Factor'
          Column = grdFinalizedSalesReportYearToDateFactor
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'cabinetcost'
          Column = grdFinalizedSalesReportYearToDateCabinetCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'computercost'
          Column = grdFinalizedSalesReportYearToDateComputerCost
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = grdFinalizedSalesReportYearToDateNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = grdFinalizedSalesReportYearToDateLF_Size_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = grdFinalizedSalesReportYearToDateFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          Column = grdFinalizedSalesReportYearToDateFinalized_Sales
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = grdFinalizedSalesReportYearToDateFactor
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = grdFinalizedSalesReportYearToDateCabinetCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = grdFinalizedSalesReportYearToDateComputerCost
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.Options = [soNullIgnore]
      DataController.Summary.OnAfterSummary = grdFinalizedSalesReportYearToDateDataControllerSummaryAfterSummary
      DataController.OnCompare = grdFinalizedSalesReportYearToDateDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentEven = frmLeads.cxStyle1
      OnCustomDrawColumnHeader = grdFinalizedSalesReportYearToDateCustomDrawColumnHeader
      OnCustomDrawGroupCell = grdFinalizedSalesReportYearToDateCustomDrawGroupCell
      object grdFinalizedSalesReportYearToDateJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 50
      end
      object grdFinalizedSalesReportYearToDatePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 35
      end
      object grdFinalizedSalesReportYearToDateSales_Class: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 48
      end
      object grdFinalizedSalesReportYearToDateBidtype: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 63
      end
      object grdFinalizedSalesReportYearToDateContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 159
      end
      object grdFinalizedSalesReportYearToDateBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 150
      end
      object grdFinalizedSalesReportYearToDateOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 131
      end
      object grdFinalizedSalesReportYearToDateJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 133
      end
      object grdFinalizedSalesReportYearToDateJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 85
      end
      object grdFinalizedSalesReportYearToDateSales_Initial: TcxGridDBColumn
        Caption = 'Sold By'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 52
      end
      object grdFinalizedSalesReportYearToDateteam: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'team'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 50
      end
      object grdFinalizedSalesReportYearToDateFinalized_Sales: TcxGridDBColumn
        Tag = 1
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 78
      end
      object grdFinalizedSalesReportYearToDateFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 95
      end
      object grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmount: TcxGridDBColumn
        Caption = '% Finalized Amount'
        DataBinding.FieldName = 'PcntFinal'
        PropertiesClassName = 'TcxCalcEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = ',0.00%;(,0.00)%'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
      end
      object grdFinalizedSalesReportYearToDateLF_Size_Final: TcxGridDBColumn
        Caption = 'LF FINAL'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 68
      end
      object grdFinalizedSalesReportYearToDatePercentOfTotal_LFFinalized: TcxGridDBColumn
        Caption = '% LF Finalized'
        DataBinding.FieldName = 'PcntLF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
      end
      object grdFinalizedSalesReportYearToDateNumber_Of_Units: TcxGridDBColumn
        Caption = '# Of Units'
        DataBinding.FieldName = 'Number_Of_Units'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 46
      end
      object grdFinalizedSalesReportYearToDateLost_Finalized_Date: TcxGridDBColumn
        Caption = 'Lost Finalized Date'
        DataBinding.FieldName = 'Lost_Finalized_Date'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
      end
      object grdFinalizedSalesReportYearToDateFactor: TcxGridDBColumn
        Caption = 'Margin'
        DataBinding.FieldName = 'Factor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 54
      end
      object grdFinalizedSalesReportYearToDateCabinetCost: TcxGridDBColumn
        Caption = 'Cabinet Cost'
        DataBinding.FieldName = 'cabinetcost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 87
      end
      object grdFinalizedSalesReportYearToDateComputerCost: TcxGridDBColumn
        Caption = 'Computer Cost'
        DataBinding.FieldName = 'computercost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.Alignment.Vert = taBottomJustify
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 88
      end
      object grdFinalizedSalesReportYearToDateComments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 200
      end
      object grdFinalizedSalesReportYearToDatecounty: TcxGridDBColumn
        Caption = 'County'
        DataBinding.FieldName = 'county'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 140
      end
      object grdFinalizedSalesReportYearToDatecity_region: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'city_region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 51
      end
      object grdFinalizedSalesReportYearToDatesub_region: TcxGridDBColumn
        Caption = 'Sub-Region'
        DataBinding.FieldName = 'sub_region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 155
      end
      object grdFinalizedSalesReportYearToDateApproved_Sales: TcxGridDBColumn
        Caption = 'Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 87
      end
      object grdFinalizedSalesReportYearToDateLF_Size: TcxGridDBColumn
        Caption = 'LF Size'
        DataBinding.FieldName = 'LF_Size'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 51
      end
      object grdFinalizedSalesReportYearToDateBidSubmitted: TcxGridDBColumn
        Caption = 'Bid Submit Date'
        DataBinding.FieldName = 'BidSubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
      end
      object grdFinalizedSalesReportYearToDateBidAmount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'BidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0.00;(-$,0.00)'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
      end
      object grdFinalizedSalesReportYearToDateLFBid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFBid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 53
      end
      object grdFinalizedSalesReportYearToDateJobID: TcxGridDBColumn
        DataBinding.FieldName = 'ctJobID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        VisibleForCustomization = False
      end
      object grdFinalizedSalesReportYearToDateLead_Category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'Lead_Category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 150
      end
      object grdFinalizedSalesReportYearToDateLead_Source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'Lead_Source'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        Width = 150
      end
      object grdFinalizedSalesReportYearToDateLead_Provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'Lead_Provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 150
      end
    end
    object grdFinalizedSalesReportByQuarter: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      NavigatorButtons.First.Visible = True
      NavigatorButtons.PriorPage.Visible = True
      NavigatorButtons.Prior.Visible = True
      NavigatorButtons.Next.Visible = True
      NavigatorButtons.NextPage.Visible = True
      NavigatorButtons.Last.Visible = True
      NavigatorButtons.Insert.Visible = True
      NavigatorButtons.Append.Visible = False
      NavigatorButtons.Delete.Visible = True
      NavigatorButtons.Edit.Visible = True
      NavigatorButtons.Post.Visible = True
      NavigatorButtons.Cancel.Visible = True
      NavigatorButtons.Refresh.Visible = True
      NavigatorButtons.SaveBookmark.Visible = True
      NavigatorButtons.GotoBookmark.Visible = True
      NavigatorButtons.Filter.Visible = True
      DataController.DataSource = dmFinalizedSalesReport.dsReport
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.Options = [soNullIgnore]
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      object grdFinalizedSalesReportByQuarterJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 56
      end
      object grdFinalizedSalesReportByQuarterPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
      end
      object grdFinalizedSalesReportByQuarterSales_Class: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdFinalizedSalesReportByQuarterbidtype: TcxGridDBColumn
        Caption = 'Bit Type'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdFinalizedSalesReportByQuarterContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 150
      end
      object grdFinalizedSalesReportByQuarterBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 150
      end
      object grdFinalizedSalesReportByQuarterOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 125
      end
      object grdFinalizedSalesReportByQuarterJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 125
      end
      object grdFinalizedSalesReportByQuarterJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 125
      end
      object grdFinalizedSalesReportByQuarterSales_Initial: TcxGridDBColumn
        Caption = 'Sold By'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdFinalizedSalesReportByQuarterteam: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'team'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
      end
      object grdFinalizedSalesReportByQuarterFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdFinalizedSalesReportByQuarterFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 91
      end
      object grdFinalizedSalesReportByQuarterPercentOfTotal_FinalizedAmount: TcxGridDBColumn
        Caption = '% Finalized Amount'
        DataBinding.FieldName = 'PcntFinal'
        PropertiesClassName = 'TcxCalcEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
      end
      object grdFinalizedSalesReportByQuarterLF_SIZE_Final: TcxGridDBColumn
        Caption = 'LF Final'
        DataBinding.FieldName = 'LF_SIZE_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
      end
      object grdFinalizedSalesReportByQuarterPercentOfTotal_LFFinalized: TcxGridDBColumn
        Caption = '% LF Finalized'
        DataBinding.FieldName = 'PcntLF'
        PropertiesClassName = 'TcxCalcEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
      end
      object grdFinalizedSalesReportByQuarterNumber_Of_Units: TcxGridDBColumn
        Caption = '# Of Units'
        DataBinding.FieldName = 'Number_Of_Units'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
      end
      object grdFinalizedSalesReportByQuarterLost_Finalized_Date: TcxGridDBColumn
        Caption = 'Lost Finalized Date'
        DataBinding.FieldName = 'Lost_Finalized_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object grdFinalizedSalesReportByQuarterFactor: TcxGridDBColumn
        DataBinding.FieldName = 'Factor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
      end
      object grdFinalizedSalesReportByQuartercabinetcost: TcxGridDBColumn
        Caption = 'Cabinet Cost'
        DataBinding.FieldName = 'cabinetcost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 82
      end
      object grdFinalizedSalesReportByQuartercomputercost: TcxGridDBColumn
        Caption = 'Computer Cost'
        DataBinding.FieldName = 'computercost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object grdFinalizedSalesReportByQuartercomments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 200
      end
      object grdFinalizedSalesReportByQuartercounty: TcxGridDBColumn
        Caption = 'County'
        DataBinding.FieldName = 'county'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 125
      end
      object grdFinalizedSalesReportByQuartercity_region: TcxGridDBColumn
        Caption = 'City Region'
        DataBinding.FieldName = 'city_region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object grdFinalizedSalesReportByQuartersub_region: TcxGridDBColumn
        Caption = 'Sub-Region'
        DataBinding.FieldName = 'sub_region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
      end
      object grdFinalizedSalesReportByQuarterApproved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdFinalizedSalesReportByQuarterLF_Size: TcxGridDBColumn
        Caption = 'LF Size'
        DataBinding.FieldName = 'LF_Size'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
      end
      object grdFinalizedSalesReportByQuarterBidSubmitted: TcxGridDBColumn
        Caption = 'Bid Submitted'
        DataBinding.FieldName = 'BidSubmitted'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
      end
      object grdFinalizedSalesReportByQuarterBidAmount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'BidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
      end
      object grdFinalizedSalesReportByQuarterLFBid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFBid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object grdFinalizedSalesReportByQuarterJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'ctjobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 70
      end
      object grdFinalizedSalesReportByQuarterLead_Category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'Lead_Category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 150
      end
      object grdFinalizedSalesReportByQuarterLead_Source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'Lead_Source'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 150
      end
      object grdFinalizedSalesReportByQuarterLead_Provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'Lead_Provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 150
      end
    end
    object grdFinalizedSalesReportLevel1: TcxGridLevel
      GridView = grdFinalizedSalesReportYearToDate
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1199
    Height = 49
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Images = dmFinalizedSalesReport.imgLstButtonGlyphs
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
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Height = 38
      Width = 117
    end
  end
  object cxTabControl1: TcxTabControl
    Left = 0
    Top = 49
    Width = 1199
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
      'Date Range - By Market')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1199
    ClientRectTop = 24
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdFinalizedSalesReport
    PopupMenus = <>
    Left = 642
    Top = 4
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 714
    Top = 3
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdFinalizedSalesReport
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
      ReportDocument.Caption = 'Bid Report'
      ReportTitle.Font.Charset = ANSI_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -19
      ReportTitle.Font.Name = 'Tahoma'
      ReportTitle.Font.Style = [fsBold]
      ReportTitle.Text = 'Finalized Sales Report'
      ShrinkToPageWidth = True
      AssignedFormatValues = [fvDate]
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 804
    Top = 2
  end
end
