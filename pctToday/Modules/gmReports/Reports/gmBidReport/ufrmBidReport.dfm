inherited frmBidReport: TfrmBidReport
  Left = 2027
  Top = 56
  Caption = 'Bid Report'
  ClientHeight = 926
  ClientWidth = 1655
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1673
  ExplicitHeight = 967
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 907
    Width = 1655
    ExplicitTop = 907
    ExplicitWidth = 1655
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1655
    Height = 24
    Align = alTop
    TabOrder = 1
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
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1655
    ClientRectTop = 24
  end
  object grdBidReport: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1655
    Height = 842
    Align = alClient
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    object tvBidReport: TcxGridDBTableView
      FilterBox.Visible = fvAlways
      OnCellDblClick = tvBidReportCellDblClick
      OnEditing = tvBidReportEditing
      DataController.DataSource = dsReport
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvBidReportNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvBidReportLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvBidReportbidamount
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
          Column = tvBidReportJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Sales_Amount'
          Column = tvBidReportSales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Finalized_Sales_Amount'
          Column = tvBidReportFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_Size_Final'
          Column = tvBidReportLF_Size_Final
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnJob'
          Column = tvBidReportTotalTimeOnJob
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Number_Of_Units'
          Column = tvBidReportNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_SIZE'
          Column = tvBidReportLF_SIZE
        end
        item
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnJobEng'
          Column = tvBidReportTotalTimeOnJobEng
        end
        item
          Format = '0,0'
          Kind = skCount
          Position = spFooter
          Column = tvBidReportCloset_Bid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvBidReportCloset_Bid_Amount
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvBidReportBidPerLF
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvBidReportSalesPerLF
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvBidReportFinalPerLF
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          Column = tvBidReportBidTimeonJob
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvBidReportNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvBidReportLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvBidReportbidamount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Sales_Amount'
          Column = tvBidReportSales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_SIZE'
          Column = tvBidReportLF_SIZE
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = tvBidReportFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
          Column = tvBidReportLF_Size_Final
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          FieldName = 'ctJobID'
          Column = tvBidReportJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = tvBidReportFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
          Column = tvBidReportLF_Size_Final
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'TotalTimeOnJob'
          Column = tvBidReportTotalTimeOnJob
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'Number_Of_Units'
          Column = tvBidReportNumber_Of_Units
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'TotalTimeOnJobEng'
          Column = tvBidReportTotalTimeOnJobEng
        end
        item
          Format = '0,0'
          Kind = skCount
          Column = tvBidReportCloset_Bid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvBidReportCloset_Bid_Amount
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvBidReportBidPerLF
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvBidReportSalesPerLF
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvBidReportFinalPerLF
        end
        item
          Format = '0.00'
          Kind = skSum
          Column = tvBidReportBidTimeonJob
        end>
      DataController.Summary.OnAfterSummary = tvBidReportDataControllerSummaryAfterSummary
      DataController.OnCompare = grdBidReporYearToDateDataControllerCompare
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
      Styles.ContentOdd = dmBidReport.styOddRow
      OnCustomDrawColumnHeader = tvBidReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvBidReportCustomDrawGroupCell
      object tvBidReportJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBidReportloggedin: TcxGridDBColumn
        Caption = 'Log In Date'
        DataBinding.FieldName = 'loggedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object tvBidReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object tvBidReportSales_Class: TcxGridDBColumn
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
      object tvBidReportBidtype: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBidReportContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 246
      end
      object tvBidReportBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvBidReportOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvBidReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 200
      end
      object tvBidReportstreet_num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'street_num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvBidReportstreet_name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'street_name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBidReportJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 145
      end
      object tvBidReportZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvBidReportSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object tvBidReportDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBidReportteam: TcxGridDBColumn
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
      object tvBidReportProjectType: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'ProjectType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBidReportBidTimeonJob: TcxGridDBColumn
        Caption = 'Bid Time on Job (Design Eng)'
        DataBinding.FieldName = 'BidTimeonJob'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvBidReportTotalTimeOnJob: TcxGridDBColumn
        Caption = 'Total Time on Job (Design Eng)'
        DataBinding.FieldName = 'TotalTimeOnJob'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvBidReportTotalTimeOnJobEng: TcxGridDBColumn
        Caption = 'Total Time on Job (Sales Eng)'
        DataBinding.FieldName = 'TotalTimeOnJobEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvBidReportbidlogtype: TcxGridDBColumn
        Caption = 'Bid Type'
        DataBinding.FieldName = 'bidlogtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvBidReportbidsubmitted: TcxGridDBColumn
        Tag = 1
        Caption = 'Bid Date'
        DataBinding.FieldName = 'bidsubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
      end
      object tvBidReportbidamount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'bidamount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
      end
      object tvBidReportBidJobMargin: TcxGridDBColumn
        Caption = 'Bid Margin'
        DataBinding.FieldName = 'BidMargin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBidReportBidLF: TcxGridDBColumn
        Caption = 'Bid LF'
        DataBinding.FieldName = 'LF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBidReportBidRevision: TcxGridDBColumn
        Caption = 'Bid Revision'
        DataBinding.FieldName = 'Revision'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBidReportBidCabinets: TcxGridDBColumn
        Caption = 'Bid Cabinets Cost'
        DataBinding.FieldName = 'Cabinets'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvBidReportBidFeatures: TcxGridDBColumn
        Caption = 'Bid Features Cost'
        DataBinding.FieldName = 'Features'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvBidReportBidHandling: TcxGridDBColumn
        Caption = 'Bid Handling Cost'
        DataBinding.FieldName = 'Handling'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvBidReportBidFactoryFinish: TcxGridDBColumn
        Caption = 'Bid Factory Finish Cost'
        DataBinding.FieldName = 'FactoryFinish'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvBidReportBidTotalAmount: TcxGridDBColumn
        Caption = 'Bid Total Amount'
        DataBinding.FieldName = 'TotalAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvBidReportLFbid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFbid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
      end
      object tvBidReportBidPerLF: TcxGridDBColumn
        Caption = 'Bid Price/LF'
        DataBinding.FieldName = 'BidPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportBidToLostDays: TcxGridDBColumn
        Caption = 'Bid To Lost Days'
        DataBinding.FieldName = 'BidToLostDays'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvBidReportbidresultdate: TcxGridDBColumn
        Caption = 'Lost Bid Date'
        DataBinding.FieldName = 'bidresultdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportBidToSalesDays: TcxGridDBColumn
        Caption = 'Bid To Sales Days'
        DataBinding.FieldName = 'BidToSalesDays'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvBidReportCloset_Bid: TcxGridDBColumn
        Caption = 'Closet Bid'
        DataBinding.FieldName = 'Closet_Bid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taRightJustify
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvBidReportCloset_Bid_Amount: TcxGridDBColumn
        Caption = 'Closet Bid Amount'
        DataBinding.FieldName = 'Closet_Bid_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object tvBidReportNumber_Of_Units: TcxGridDBColumn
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
      object tvBidReportApproved_Sales: TcxGridDBColumn
        Caption = 'Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBidReportSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBidReportLF_SIZE: TcxGridDBColumn
        Caption = 'Sales LF'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportSalesPerLF: TcxGridDBColumn
        Caption = 'Sales Price/LF'
        DataBinding.FieldName = 'SalesPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportSoldToLostSalesDays: TcxGridDBColumn
        Caption = 'Sold To Lost Sales Days'
        DataBinding.FieldName = 'SoldToLostSalesDays'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvBidReportFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBidReportFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBidReportLF_Size_Final: TcxGridDBColumn
        Caption = 'Finalized LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportFinalPerLF: TcxGridDBColumn
        Caption = 'Finalized Price/LF'
        DataBinding.FieldName = 'FinalPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportFactor: TcxGridDBColumn
        Caption = 'Cabinet Margin'
        DataBinding.FieldName = 'Factor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvBidReportJobMargin: TcxGridDBColumn
        Caption = 'Job Margin'
        DataBinding.FieldName = 'JobMargin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvBidReportbidresult: TcxGridDBColumn
        Caption = 'Lost Bid Reason'
        DataBinding.FieldName = 'bidresult'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportClose_Detail_ID: TcxGridDBColumn
        Caption = 'Lost Bid Detail'
        DataBinding.FieldName = 'Close_Detail_ID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Detail'
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportawardedto: TcxGridDBColumn
        Caption = 'Awarded To'
        DataBinding.FieldName = 'awardedto'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBidReportawardreason: TcxGridDBColumn
        Caption = 'Lost Comments'
        DataBinding.FieldName = 'awardreason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvBidReportStaticStatus: TcxGridDBColumn
        Caption = 'Lost Status'
        DataBinding.FieldName = 'StaticStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportStaticStatusDetail: TcxGridDBColumn
        Caption = 'Lost Stage'
        DataBinding.FieldName = 'StaticStatusDetail'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportLost_Sales_Date: TcxGridDBColumn
        Caption = 'Lost Sales Date'
        DataBinding.FieldName = 'Lost_Sales_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportSoldToGreenDays: TcxGridDBColumn
        Caption = 'Sold To Green Folder Complete Days'
        DataBinding.FieldName = 'SoldToGreenDays'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvBidReportGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Complete Date'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvBidReportGreenToFinalDays: TcxGridDBColumn
        Caption = 'Green Folder To Finalized Days'
        DataBinding.FieldName = 'GreenToFinalDays'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvBidReportSite_Ready_Date: TcxGridDBColumn
        Caption = 'Customer Expected Delivery'
        DataBinding.FieldName = 'Customer_Expected_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportCity_Region: TcxGridDBColumn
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
      object tvBidReportSub_Region: TcxGridDBColumn
        Caption = 'Sub Region'
        DataBinding.FieldName = 'Sub_Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBidReportCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportLead_Type: TcxGridDBColumn
        Caption = 'Lead Type'
        DataBinding.FieldName = 'Lead_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportlead_category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'lead_category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvBidReportlead_source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'lead_source'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvBidReportlead_provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'lead_provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvBidReportDeposit_Invoiced: TcxGridDBColumn
        Caption = 'Deposit Invoiced'
        DataBinding.FieldName = 'Deposit_Invoiced'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportCut_Job: TcxGridDBColumn
        Caption = 'Cut Date'
        DataBinding.FieldName = 'Cut_Job'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportShipped: TcxGridDBColumn
        Caption = 'Ship Date'
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportFinalToShipDays: TcxGridDBColumn
        Caption = 'Finalized To Ship Days'
        DataBinding.FieldName = 'FinalToShipDays'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvBidReportcomments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        Width = 150
      end
      object tvBidReportReportDate: TcxGridDBColumn
        Caption = 'Permit Date'
        DataBinding.FieldName = 'ReportDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidReportPermitID: TcxGridDBColumn
        Caption = 'Permit ID'
        DataBinding.FieldName = 'PermitID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvBidReportJobFolderLink: TcxGridDBColumn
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
      object tvBidReportBusinessFolderLink: TcxGridDBColumn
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
      object tvBidReportProjectID: TcxGridDBColumn
        Caption = 'Project ID'
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBidReportProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBidReportProjectSoldDate: TcxGridDBColumn
        Caption = 'Project Sold Date'
        DataBinding.FieldName = 'ProjectSoldDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvBidReport: TcxGridLevel
      GridView = tvBidReport
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1655
    Height = 41
    Align = alTop
    TabOrder = 3
    object lbSpacer: TLabel
      Left = 510
      Top = 1
      Width = 6
      Height = 39
      Align = alLeft
      Caption = '  '
      ExplicitHeight = 13
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 401
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      GradientEndColor = clBtnFace
      Images = dmBidReport.imgList
      ParentColor = False
      TabOrder = 0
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
        OnClick = PCTRefreshButton1Click
        GridLink = grdBidReport
      end
      object btnResetGrid: TToolButton
        Left = 49
        Top = 0
        Caption = 'btnResetGrid'
        ImageIndex = 0
        OnClick = btnResetGridClick
      end
      object ToolButton3: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 1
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
      object ToolButton4: TToolButton
        Left = 221
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 5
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
        GridLink = grdBidReport
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdBidReport
      end
      object ToolButton2: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 319
        Top = 0
        Caption = 'btnExport'
        ImageIndex = 15
        OnClick = btnExportClick
      end
      object btnDateRange: TToolButton
        Left = 360
        Top = 0
        Hint = 'Select a specified date range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 402
      Top = 1
      Align = alLeft
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorX = 456
      AnchorY = 21
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 1032
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 1064
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 1000
    Top = 6
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 68
    Top = 200
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 810
    Top = 65535
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdBidReport
      DateFormat = 1
      PrinterPage.CenterOnPageH = True
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 300
      PrinterPage.Margins.Right = 300
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed][Page #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Bid Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Bid Report'
      ReportDocument.CreationDate = 45756.285622418980000000
      ReportTitle.Font.Charset = ANSI_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -19
      ReportTitle.Font.Name = 'Tahoma'
      ReportTitle.Font.Style = [fsBold]
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdBidReport
    PopupMenus = <>
    Left = 656
    Top = 4
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 908
    Top = 65534
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 558
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 1208
    Top = 472
  end
  object qryReport: TFDQuery
    Connection = dmBidReport.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT BID.JobID'
      #9',BID.loggedin'
      #9',BID.LoggedInBy'
      #9',BID.JobNum'
      #9',BID.Part'
      #9',BID.Sales_Class'
      #9',BID.bidtype'
      #9',BID.Contractor'
      #9',BID.Buyer'
      #9',BID.OWNER'
      #9',BID.Job_Name'
      #9',BID.Street_Num'
      #9',BID.Street_Name'
      #9',BID.Job_Location'
      #9',BID.Zip'
      #9',BID.Sales_Initial'
      #9',BID.Department'
      #9',BID.team'
      #9',DS.BidTaskHours AS BidTimeonJob'
      #9',Bid.TotalTimeOnJob'
      #9',BID.TotalTimeOnJobEng'
      #9',BID.bidlogtype'
      #9',BID.bidsubmitted'
      #9',BID.bidamount'
      #9',BBD.JobMargin AS BidMargin'
      #9',BBD.LF'
      #9',BBD.Revision'
      #9',BBD.Cabinets'
      #9',BBD.Features'
      #9',BBD.Handling'
      #9',BBD.FactoryFinish'
      #9',BBD.TotalAmount'
      #9',BID.LFbid'
      #9',BID.BidPerLF'
      #9',BID.BidToLostDays'
      #9',BID.bidresultdate'
      #9',BID.BidToSalesDays'
      #9',BID.Closet_Bid'
      #9',BID.Closet_Bid_Amount'
      #9',BID.Number_Of_Units'
      #9',BID.Approved_Sales'
      #9',BID.Sales_Amount'
      #9',BID.LF_SIZE'
      #9',BID.SalesPerLF'
      #9',BID.SoldToLostSalesDays'
      #9',BID.Finalized_Sales'
      #9',BID.Finalized_Sales_Amount'
      #9',BID.LF_Size_Final'
      #9',BID.FinalPerLF'
      #9',BID.Factor'
      #9',BID.JobMargin'
      #9',BID.bidresult'
      #9',BID.Close_Detail_ID'
      #9',BID.awardedto'
      #9',BID.awardreason'
      #9',BID.StaticStatus'
      #9',BID.StaticStatusDetail'
      #9',BID.Lost_Sales_Date'
      #9',BID.SoldToGreenDays'
      #9',BID.Green_Folder_Completed'
      #9',BID.GreenToFinalDays'
      #9',BID.Customer_Expected_Delivery'
      #9',BID.City_Region'
      #9',BID.Sub_Region'
      #9',BID.County'
      #9',BID.Lead_Type'
      #9',BID.Lead_Category'
      #9',BID.Lead_Source'
      #9',BID.Lead_Provider'
      #9',BID.Deposit_Received'
      #9',BID.Deposit_Invoiced'
      #9',BID.Cut_Job'
      #9',BID.Shipped'
      #9',BID.FinalToShipDays'
      #9',BID.comments'
      #9',P.ReportDate'
      #9',P.ID AS PermitID'
      #9',BID.JobFolderLink'
      #9',BID.BusinessFolderLink'
      #9',BID.ProjectID'
      #9',BID.ProjectName'
      #9',BID.ProjectSoldDate'
      #9',BID.ProjectType'
      'FROM'
      #9'(SELECT CTL.jobnum AS JobID'
      #9#9',CTL.loggedin'
      #9#9',CTL.LoggedInBy'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Sales_Class'
      #9#9',CTL.bidtype'
      #9#9',C.Name AS Contractor'
      #9#9',JD.Buyer'
      #9#9',JD.OWNER'
      #9#9',JD.Job_Name'
      #9#9',CTL.Street_Num'
      #9#9',CTL.Street_Name'
      #9#9',JD.Job_Location'
      #9#9',CTL.Zip'
      #9#9',JD.Sales_Initial'
      #9#9',JD.Department'
      #9#9',CTL.team'
      #9#9',JD.TotalTimeOnJobEng'
      #9#9',CTL.bidlogtype'
      #9#9',CTL.bidsubmitted'
      #9#9',CTL.bidamount'
      #9#9',CTL.LFbid'
      #9#9',COALESCE(CTL.bidamount / NULLIF(CTL.LFbid, 0), 0) AS BidPerLF'
      
        #9#9',DATEDIFF(dd, CTL.bidsubmitted, CTL.bidresultdate) AS BidToLos' +
        'tDays'
      #9#9',CTL.bidresultdate'
      
        #9#9',DATEDIFF(dd, CTL.bidsubmitted, JD.Approved_Sales) AS BidToSal' +
        'esDays'
      #9#9',CTL.Closet_Bid'
      #9#9',CTL.Closet_Bid_Amount'
      #9#9',CTL.Number_Of_Units'
      #9#9',JD.Approved_Sales'
      #9#9',JD.Sales_Amount'
      #9#9',JD.LF_SIZE'
      
        #9#9',COALESCE(JD.Sales_Amount / NULLIF(JD.LF_SIZE, 0), 0) AS Sales' +
        'PerLF'
      
        #9#9',DATEDIFF(dd, JD.Finalized_Sales, CTL.Lost_Sales_Date) AS Sold' +
        'ToLostSalesDays'
      #9#9',JD.Finalized_Sales'
      #9#9',JD.Finalized_Sales_Amount'
      #9#9',JD.LF_Size_Final'
      
        #9#9',COALESCE(JD.Finalized_Sales_Amount / NULLIF(JD.LF_Size_Final,' +
        ' 0), 0) AS FinalPerLF'
      #9#9',JC.Factor'
      
        #9#9',CASE WHEN JD.Finalized_Sales IS NOT NULL THEN JC.JobMargin EL' +
        'SE 0 END AS JobMargin'
      #9#9',JD.TotalTimeOnJob'
      #9#9',CTL.bidresult'
      #9#9',CTL.Close_Detail_ID'
      #9#9',CTL.awardedto'
      #9#9',CTL.awardreason'
      #9#9',CTL.StaticStatus'
      #9#9',CTL.StaticStatusDetail'
      #9#9',CTL.Lost_Sales_Date'
      
        #9#9',DATEDIFF(dd, JD.Approved_Sales, JD.Green_Folder_Completed) AS' +
        ' SoldToGreenDays'
      #9#9',JD.Green_Folder_Completed'
      
        #9#9',DATEDIFF(dd, JD.Green_Folder_Completed, JD.Finalized_Sales) A' +
        'S GreenToFinalDays'
      #9#9',JD.Customer_Expected_Delivery'
      #9#9',CT.Region AS City_Region'
      #9#9',CT.Sub_Region'
      #9#9',CT.County'
      #9#9',LS.Lead_Type'
      #9#9',LS.Lead_Category'
      #9#9',LS.Lead_Source'
      #9#9',LS.Lead_Provider'
      #9#9',JD.Deposit_Received'
      #9#9',JD.Deposit_Invoiced'
      #9#9',JD.Cut_Job'
      #9#9',JD.Shipped'
      
        #9#9',DATEDIFF(dd, JD.Finalized_Sales, JD.Shipped) AS FinalToShipDa' +
        'ys'
      #9#9',CTL.comments'
      #9#9',JD.JobFolderLink'
      #9#9',C.BusinessFolderLink'
      #9#9',JD.ProjectID'
      #9#9',PP.ProjectName '
      
        #9#9',CASE WHEN JD.Approved_Sales IS NOT NULL THEN JD.Approved_Sale' +
        's ELSE'
      #9#9'CASE '
      #9#9#9'WHEN CTL.bidresultdate IS NOT NULL THEN NULL '
      #9#9#9'ELSE '
      #9#9'(SELECT MIN(pc2.Approved_Sales)'
      #9#9'  FROM pcjobdata pc2'
      #9#9'  WHERE pc2.OWNER = JD.owner '
      
        #9#9#9'AND pc2.Approved_Sales IS NOT NULL) END END AS ProjectSoldDat' +
        'e'
      #9#9',JD.PCProjectTypeID'
      #9#9',PT.Description AS ProjectType'
      #9'FROM customteamlog CTL'
      #9#9'INNER JOIN PCJobData JD ON JD.ID = CTL.jobnum'
      #9#9'INNER JOIN dbo.vCabinetStagewithIdx CS ON CS.ID = CTL.jobnum'
      #9#9'LEFT OUTER JOIN dbo.Contractor AS C ON JD.ContractorID = C.ID'
      
        #9#9'LEFT OUTER JOIN dbo.BidCloseDetail AS BCD ON BCD.ID = CTL.Clos' +
        'e_Detail_ID'
      #9#9'LEFT OUTER JOIN dbo.Cities AS CT ON JD.Job_Location = CT.City'
      #9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      #9#9'LEFT OUTER JOIN ('
      #9#9#9'SELECT Contractor'
      #9#9#9#9',MIN(Finalized_Sales) AS First_Finalized_Sales'
      #9#9#9'FROM dbo.PCJobData AS PCJobData_1'
      #9#9#9'GROUP BY Contractor'
      #9#9#9') AS FS ON JD.Contractor = FS.Contractor'
      
        #9#9'LEFT OUTER JOIN Competitors.dbo.Competitors AS CP ON CP.ID = C' +
        'TL.CompetitorID'
      #9#9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9#9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = CTL.jobnum'
      #9#9'LEFT OUTER JOIN PCProjectType PT ON PT.ID = JD.PCProjectTypeID'
      #9'WHERE CTL.bidsubmitted BETWEEN @STARTDATE AND @ENDDATE'
      #9#9'AND (COALESCE(JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')'
      #9#9'AND (JD.JobNum <> 888)'
      #9#9'AND (JD.Qualifying_Close_Date IS NULL)) AS BID'
      ''
      
        #9'LEFT OUTER JOIN dbo.ProductLineBids AS PLB ON PLB.JobID = BID.J' +
        'obID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT LinkedJobID'
      #9#9#9',MAX(ReportDate) AS ReportDate'
      #9#9#9',MAX(ID) AS ID'
      #9#9'FROM JobLeads.dbo.Permits'
      #9#9'GROUP BY LinkedJobID'
      #9#9') AS P ON P.LinkedJobID = BID.JobID'
      #9'LEFT OUTER JOIN DesEngSummary DS ON DS.JobID = BID.JobID'
      #9'LEFT OUTER JOIN BidBreakdown BBD ON BBD.JobID = BID.JobID'
      '')
    Left = 80
    Top = 272
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46023d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46387d
      end>
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 80
    Top = 336
  end
end
