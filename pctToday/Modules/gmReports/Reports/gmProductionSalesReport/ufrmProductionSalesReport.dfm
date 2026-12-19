inherited frmProductionSalesReport: TfrmProductionSalesReport
  Left = 2225
  Top = 60
  Caption = 'Production Sales Report'
  ClientHeight = 948
  ClientWidth = 1786
  Position = poMainFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1804
  ExplicitHeight = 989
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 929
    Width = 1786
    ExplicitTop = 929
    ExplicitWidth = 1786
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1786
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
      'Date Range - By Markets')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1782
    ClientRectTop = 24
  end
  object grdSales: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1786
    Height = 864
    Align = alClient
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    object tvSales: TcxGridDBTableView
      OnMouseDown = tvSalesMouseDown
      FilterBox.Visible = fvAlways
      OnEditing = tvSalesEditing
      DataController.DataSource = dsSales
      DataController.KeyFieldNames = 'JobID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvSalesNoOfUnits
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesFinalized_Sales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesSales_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Column = tvSalesNoOfUnits
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSalesFinalized_Sales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSalesSales_Amount
        end>
      DataController.Summary.Options = [soNullIgnore]
      DataController.Summary.OnAfterSummary = tvSalesDataControllerSummaryAfterSummary
      DataController.OnCompare = tvSalesDataControllerCompare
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
      Styles.ContentOdd = dmProductionSalesReport.styOddRow
      OnCustomDrawColumnHeader = grdSalesByQuarterCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvSalesCustomDrawGroupCell
      object tvSalesctJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSalesJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object tvSalesPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object tvSalesSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        VisibleForCustomization = False
        Width = 40
      end
      object tvSalesConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 80
      end
      object tvSalesContractor: TcxGridDBColumn
        Caption = 'Builder'
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 194
      end
      object tvSalesProjectID: TcxGridDBColumn
        Caption = 'Project ID'
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvSalesMarketingName: TcxGridDBColumn
        Caption = 'Marketing Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSalesProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvSalesJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 159
      end
      object tvSalesPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesBidtype: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 80
      end
      object tvSalesBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        VisibleForCustomization = False
        Width = 100
      end
      object tvSalesLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesstreet_num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'street_num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 50
      end
      object tvSalesstreet_name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'street_name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 100
      end
      object tvSalesJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        VisibleForCustomization = False
        Width = 130
      end
      object tvSalesSMBD: TcxGridDBColumn
        Caption = 'Shwrm Mtg before Decision'
        DataBinding.FieldName = 'SMBD'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 69
      end
      object tvSalesZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 45
      end
      object tvSalesAccountManager: TcxGridDBColumn
        Caption = 'AM Job Rep'
        DataBinding.FieldName = 'AccountManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 57
      end
      object tvSalesDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 100
      end
      object tvSalesteam: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'team'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        VisibleForCustomization = False
        Width = 50
      end
      object tvSalesSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        SortIndex = 0
        SortOrder = soAscending
        VisibleForCustomization = False
        Width = 60
      end
      object tvSalesSalesTimeOnJob: TcxGridDBColumn
        Caption = 'Sales Time on Job (Design Eng)'
        DataBinding.FieldName = 'SalesTimeOnJob'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 60
      end
      object tvSalesTotalTimeOnJob: TcxGridDBColumn
        Caption = 'Total Time on Job (Design Eng)'
        DataBinding.FieldName = 'TotalTimeOnJob'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 60
      end
      object tvSalesTotalTimeOnJobEng: TcxGridDBColumn
        Caption = 'Total Time on Job (Sales Eng)'
        DataBinding.FieldName = 'TotalTimeOnJobEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 60
      end
      object tvSalesbidlogtype: TcxGridDBColumn
        Caption = 'Bid Type'
        DataBinding.FieldName = 'bidlogtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 80
      end
      object tvSalesbidsubmitted: TcxGridDBColumn
        Tag = 1
        Caption = 'Bid Date'
        DataBinding.FieldName = 'bidsubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesbidamount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'bidamount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesLFbid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFbid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesBidPerLF: TcxGridDBColumn
        Caption = 'Bid Price/LF'
        DataBinding.FieldName = 'BidPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesCloset_Bid: TcxGridDBColumn
        Caption = 'Closet Bid'
        DataBinding.FieldName = 'Closet_Bid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taRightJustify
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 48
      end
      object tvSalesCloset_Bid_Amount: TcxGridDBColumn
        Caption = 'Closet Bid Amount'
        DataBinding.FieldName = 'Closet_Bid_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 78
      end
      object tvSalesBuildingNumber: TcxGridDBColumn
        Caption = 'Building Number'
        DataBinding.FieldName = 'BuildingNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesLotStatus: TcxGridDBColumn
        Caption = 'Lot Status'
        DataBinding.FieldName = 'LotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesArchitecturalLayout: TcxGridDBColumn
        Caption = 'Arch. Layout'
        DataBinding.FieldName = 'ArchitecturalLayout'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesGarageLocation: TcxGridDBColumn
        Caption = 'Garage Loc'
        DataBinding.FieldName = 'GarageLocation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalespd_pctPM: TcxGridDBColumn
        Caption = 'Order Processing PM'
        DataBinding.FieldName = 'pd_pctPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalespd_pctDES: TcxGridDBColumn
        Caption = 'PCT Designer'
        DataBinding.FieldName = 'pd_pctDES'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesNoOfUnits: TcxGridDBColumn
        Caption = ' # of Units'
        DataBinding.FieldName = 'NoOfUnits'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesSalesAmount: TcxGridDBColumn
        Caption = 'Sold Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSalesApproved_Sales: TcxGridDBColumn
        Caption = 'Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 60
      end
      object tvSalesSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 84
      end
      object tvSalesLF_SIZE: TcxGridDBColumn
        Caption = 'Sales LF'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 58
      end
      object tvSalesSalesPerLF: TcxGridDBColumn
        Caption = 'Sales Price/LF'
        DataBinding.FieldName = 'SalesPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesTarget_Finalized_Amount: TcxGridDBColumn
        Caption = 'Targeted Finalized Amount'
        DataBinding.FieldName = 'Target_Finalized_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSalespd_POApproval: TcxGridDBColumn
        Caption = 'PO Posted Complete Date'
        DataBinding.FieldName = 'pd_POApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalespd_POAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'pd_POAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSalesFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSalesFinalized_Sales_Amount_Gross: TcxGridDBColumn
        Caption = 'Gross Finalized'
        DataBinding.FieldName = 'Finalized_Sales_Amount_Gross'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesFinalized: TcxGridDBColumn
        Caption = 'Finalized Calculation'
        DataBinding.FieldName = 'FinalizedCalculation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesLF_Size_Final: TcxGridDBColumn
        Caption = 'Finalized LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesFinalPerLF: TcxGridDBColumn
        Caption = 'Final Price/LF'
        DataBinding.FieldName = 'FinalPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesFactor: TcxGridDBColumn
        Caption = 'Cabinet Margin'
        DataBinding.FieldName = 'Factor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 50
      end
      object tvSalesJobMargin: TcxGridDBColumn
        Caption = 'Job Margin'
        DataBinding.FieldName = 'JobMargin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 50
      end
      object tvSalesbidresultdate: TcxGridDBColumn
        Caption = 'Lost Bid Date'
        DataBinding.FieldName = 'bidresultdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesLost_Sales_Date: TcxGridDBColumn
        Caption = 'Lost Sales Date'
        DataBinding.FieldName = 'Lost_Sales_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesCabBidToSalesWks: TcxGridDBColumn
        Caption = 'Bid To Sales Wks'
        DataBinding.FieldName = 'CabBidToSalesWks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvSalesLostReason: TcxGridDBColumn
        Caption = 'Lost Reason'
        DataBinding.FieldName = 'ClosedReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvSalesLostDetail: TcxGridDBColumn
        Caption = 'Lost Detail'
        DataBinding.FieldName = 'ClosedDetail'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 99
      end
      object tvSalesCompetitorAwardedTo: TcxGridDBColumn
        Caption = 'Competitor Name'
        DataBinding.FieldName = 'CompetitorName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 80
      end
      object tvSalesawardedto: TcxGridDBColumn
        Caption = 'Awarded To'
        DataBinding.FieldName = 'awardedto'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 100
      end
      object tvSalesawardreason: TcxGridDBColumn
        Caption = 'Lost Comments'
        DataBinding.FieldName = 'awardreason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 296
      end
      object tvSalesJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvSalesSite_Ready_Date: TcxGridDBColumn
        Caption = 'Customer Expected Delivery'
        DataBinding.FieldName = 'Customer_Expected_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesCity_Region: TcxGridDBColumn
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
        VisibleForCustomization = False
        Width = 50
      end
      object tvSalesSub_Region: TcxGridDBColumn
        Caption = 'Sub Region'
        DataBinding.FieldName = 'Sub_Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvSalesCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesLead_Type: TcxGridDBColumn
        Caption = 'Lead Type'
        DataBinding.FieldName = 'Lead_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSaleslead_category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'lead_category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 150
      end
      object tvSaleslead_source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'lead_source'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 150
      end
      object tvSaleslead_provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'lead_provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 150
      end
      object tvSalesDesign_Deposit_Received: TcxGridDBColumn
        Caption = 'Design Deposit Received'
        DataBinding.FieldName = 'Design_Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesDeposit_Invoiced: TcxGridDBColumn
        Caption = 'Deposit Invoiced'
        DataBinding.FieldName = 'Deposit_Invoiced'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesCut_Job: TcxGridDBColumn
        Caption = 'Cut Date'
        DataBinding.FieldName = 'Cut_Job'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesShipped: TcxGridDBColumn
        Caption = 'Ship Date'
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesDesignAgreementDate: TcxGridDBColumn
        Caption = 'Design Agreement Recv'#39'd Date'
        DataBinding.FieldName = 'DesignAgreementDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 82
      end
      object tvSalesDesignAgreementAmount: TcxGridDBColumn
        Caption = 'Design Agreement Recv'#39'd Amt'
        DataBinding.FieldName = 'DesignAgreementAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 79
      end
      object tvSalesCabClosedByPayment: TcxGridDBColumn
        Caption = 'Closed By Payment'
        DataBinding.FieldName = 'CabClosedByPayment'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesCabClosedByPaymentUser: TcxGridDBColumn
        Caption = 'Closed By Payment User'
        DataBinding.FieldName = 'CabClosedByPaymentUser'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesCabClosedByPaymentDate: TcxGridDBColumn
        Caption = 'Closed By Payment Loggin Date'
        DataBinding.FieldName = 'CabClosedByPaymentDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvSalesContractorStage: TcxGridDBColumn
        Caption = 'Contractor Stage'
        DataBinding.FieldName = 'ContractorStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 125
      end
      object tvSalesContractorStatus: TcxGridDBColumn
        Caption = 'Contractor Status'
        DataBinding.FieldName = 'ContractorStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 125
      end
    end
    object lvSales: TcxGridLevel
      GridView = tvSales
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1786
    Height = 41
    Align = alTop
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 391
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductionSalesReport.imgList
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
        GridLink = grdSales
      end
      object btnResetGrid: TToolButton
        Left = 47
        Top = 0
        Caption = 'btnResetGrid'
        ImageIndex = 0
        OnClick = btnResetGridClick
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
        GridLink = grdSales
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSales
      end
      object btnExport: TToolButton
        Left = 297
        Top = 0
        Caption = 'btnExport'
        ImageIndex = 15
        OnClick = btnExportClick
      end
      object ToolButton2: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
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
    end
    object lblDateRange: TcxLabel
      Left = 410
      Top = 6
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 1
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 152
    Top = 332
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 152
    Top = 381
  end
  inherited tmrCheckUpdate: TTimer
    Left = 152
    Top = 282
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 152
    Top = 233
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdSales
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
        'Sales Report')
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
    Grid = grdSales
    PopupMenus = <>
    Left = 152
    Top = 430
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 152
    Top = 184
  end
  object dsSales: TDataSource
    DataSet = qrySales
    Left = 360
    Top = 264
  end
  object qrySales: TFDQuery
    Connection = dmProductionSalesReport.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT '
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Class'
      #9',JD.ContractorID'
      #9',C.Name AS Contractor'
      #9',JD.Buyer'
      #9',CT.County'
      #9',R.[Desc] AS City_Region'
      #9',CT.Sub_Region'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',JD.Owner'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',CTL.Zip'
      #9',JD.Sales_Initial'
      #9',CTL.team'
      #9',JD.Department'
      #9',CTL.BidSubmitted'
      #9',CTL.BidAmount'
      #9',CTL.LFBid'
      #9',CTL.bidlogtype'
      #9',JD.Customer_Expected_Delivery'
      #9',JD.Approved_Sales'
      #9',JD.Sales_Amount'
      #9',JD.Deposit_Received'
      #9',DS.SalesTaskHours AS SalesTimeonJob'
      #9',(SELECT SUM(dbo.DesEngTime.TimeOnTask) AS TimeOnTask'
      #9#9'FROM dbo.DesEngTime'
      
        #9#9'INNER JOIN dbo.DesEngSchedule ON dbo.DesEngTime.ScheduleID = d' +
        'bo.DesEngSchedule.ScheduleID'
      #9#9'WHERE (dbo.DesEngSchedule.DepartmentID = 7)'
      #9#9#9'AND (dbo.DesEngSchedule.JobID = JD.ID)'
      #9#9') AS TotalTimeonJob'
      #9',JD.TotalTimeOnJobEng'
      #9',JD.Construction_Type'
      #9',JD.LF_SIZE'
      #9',CTL.Number_Of_Units'
      #9',CTL.Lost_Sales_Date'
      #9',CTL.bidtype'
      #9',CTL.Lead_Provider'
      #9',LT.Name AS Lead_Type'
      #9',LC.Name AS Lead_Category'
      #9',CTL.Lead_Source'
      #9',JD.Cut_Job'
      #9',JD.Shipped'
      #9',JD.Deposit_Invoiced'
      #9',JD.Deposit_Received'
      #9',CTL.StaticStatusDetail'
      #9',CTL.StaticStatus'
      #9',JC.Factor'
      #9',CASE '
      #9#9'WHEN JD.Finalized_Sales IS NOT NULL'
      #9#9#9'THEN JC.JobMargin'
      #9#9'ELSE 0'
      #9#9'END AS JobMargin'
      #9',JD.Site_Ready_Date'
      #9',CTL.Bidtype'
      #9',CTL.Close_Detail_ID'
      #9',BCD.Reason AS ClosedReason'
      #9',BCD.Detail AS ClosedDetail'
      #9',CTL.CompetitorID'
      #9',CP.CompanyName AS CompetitorName'
      #9',CTL.awardreason'
      #9',CTL.awardedto'
      #9',CTL.bidresultdate'
      #9',CTL.bidresult'
      ''
      #9',JD.DesignAgreementAmount'
      #9',JD.LF_Size_Final'
      #9',JD.Finalized_Sales_Amount'
      #9',JD.Finalized_Sales_Amount_Gross'
      #9',JD.Finalized_Sales'
      ''
      #9',JD.Design_Deposit_Received'
      #9',CTL.Closet_Bid'
      #9',CTL.Closet_Bid_Amount'
      #9',COALESCE(CTL.bidamount / NULLIF(CTL.LFbid, 0), 0) AS BidPerLF'
      
        #9',COALESCE(JD.Sales_Amount / NULLIF(JD.LF_SIZE, 0), 0) AS SalesP' +
        'erLF'
      
        #9',COALESCE(JD.Finalized_Sales_Amount / NULLIF(JD.LF_Size_Final, ' +
        '0), 0) AS FinalPerLF'
      #9',JD.DesignAgreementDate'
      #9',JD.Closed_by_payment AS CabClosedByPayment'
      #9',JD.ClosedByPaymentUser AS CabClosedByPaymentUser'
      #9',JD.ClosedByPaymentDate AS CabClosedByPaymentDate'
      #9',JD.JobFolderLink'
      #9',CASE'
      #9#9'WHEN SM.Appointment_Start IS NULL THEN '#39'N/A'#39
      
        #9#9'WHEN SM.Appointment_Start > JD.Approved_Sales OR SM.Appointmen' +
        't_Start > CTL.bidresultdate THEN '#39'No'#39
      #9#9'ELSE '#39'Yes'#39
      #9'END AS SMBD'
      
        #9',(SELECT UserID FROM AccountManagers WHERE ID = JD.AccountManag' +
        'erID) AS AccountManager'
      #9',CASE'
      
        #9#9'WHEN CTL.bidresultdate IS NULL THEN ((DATEDIFF(DD,CTL.bidsubmi' +
        'tted,DATEADD(dd,1,JD.Approved_Sales))) / 7) + 1'
      #9#9'ELSE NULL '
      #9'END AS CabBidToSalesWks'
      #9',OC.STATUS AS ContractorOpenClosed'
      #9',CASE '
      
        #9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39')) > 0 AND FB.BidD' +
        'ate IS NULL THEN '#39'Closed Prospect'#39' '
      
        #9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39')) = 0 AND FB.BidD' +
        'ate IS NULL THEN '#39'Prospect'#39' '
      
        #9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39')) > 0 AND JD.Appr' +
        'oved_Sales < FB.BidDate THEN '#39'Closed Prospect'#39' '
      
        #9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39')) = 0 AND JD.Appr' +
        'oved_Sales < FB.BidDate THEN '#39'Prospect'#39' '
      
        #9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39')) > 0 AND JD.Appr' +
        'oved_Sales >= FB.BidDate THEN '#39'Closed Customer'#39' '
      
        #9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39')) = 0 AND JD.Appr' +
        'oved_Sales >= FB.BidDate THEN '#39'Customer'#39' '
      #9'END AS ContractorStatus'
      #9',CASE '
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, FB.FinalizedDate, JD.Approved_Sales)' +
        ') / 365.0), 1, 1) < 1 THEN '#39'New'#39
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, FB.BidDate, JD.Approved_Sales)) / 36' +
        '5.0), 1, 1) < 1 THEN '#39'New'#39
      #9'ELSE'
      #9#9#39'Active'#39
      #9'END AS ContractorStage'
      #9',JD.ProjectID'
      #9',PJ.ProjectName'
      ' '#9',PJ.MarketingName'
      
        #9',CASE WHEN JD.Part IN ('#39#39', '#39'A'#39') AND ISNULL(PD.IgnoreUnitCount,0' +
        ') = 0 THEN 1 ELSE 0 END AS NoOfUnits'
      ''
      #9',JD.Lot_Num'
      #9',PP.[Plan]'
      #9',PD.ArchitecturalLayout'
      '    ,CASE '
      
        '       WHEN PD.ArchitecturalLayout = '#39'Standard'#39' THEN StandardGar' +
        'ageLocation '
      
        '       WHEN PD.ArchitecturalLayout = '#39'Reverse'#39' THEN ReverseGarag' +
        'eLocation '
      '     END AS GarageLocation '
      #9',SH.Description AS LotStatus'
      #9',PD.BuildingNumber '
      #9',JD.pd_pctPM'
      #9',JD.pd_pctDES'
      #9',JD.Target_Finalized_Amount'
      #9',JD.pd_POApproval'
      #9',JD.pd_POAmount'
      #9',CASE '
      
        #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_Sales_Amoun' +
        't'
      #9#9'WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      #9#9'ELSE JD.Target_Finalized_Amount'
      #9' END AS Finalized'
      #9',CASE '
      #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN '#39'Finalized'#39
      #9#9'WHEN JD.pd_POApproval IS NOT NULL THEN '#39'PO Amount'#39
      #9#9'ELSE '#39'Target Finalized'#39
      #9' END AS FinalizedCalculation'
      'FROM dbo.PCJobData AS JD'
      #9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN ContractorFirstBidSoldFinal FB ON FB.Contractor' +
        'ID = JD.ContractorID'
      #9'LEFT OUTER JOIN dbo.ProductLineBids AS PLB ON PLB.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN dbo.NoApplianceBidReasons AS NA ON NA.ID = PLB.' +
        'NoApplianceBidReasonID'
      #9'LEFT OUTER JOIN dbo.Appliance_Jobs AS AJ ON AJ.JobID = JD.ID'
      #9'LEFT OUTER JOIN dbo.CounterTop_Jobs AS CJ ON CJ.JobID = JD.ID'
      #9'LEFT OUTER JOIN dbo.Contractor AS C ON JD.ContractorID = C.ID'
      #9'LEFT OUTER JOIN dbo.Contractor AS A ON JD.ArchitectID = A.ID'
      #9'LEFT OUTER JOIN dbo.Contractor AS D ON JD.DesignerID = D.ID'
      #9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      #9'LEFT OUTER JOIN dbo.Cities AS CT ON JD.Job_Location = CT.City'
      #9'LEFT OUTER JOIN dbo.Regions AS R ON R.RegionID = CT.Region'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT LinkedJobID'
      #9#9#9',MAX(ReportDate) AS ReportDate'
      #9#9#9',MAX(ID) AS ID'
      #9#9'FROM JobLeads.dbo.Permits'
      #9#9'GROUP BY LinkedJobID'
      #9#9') AS P ON JD.ID = P.LinkedJobID'
      
        #9'LEFT OUTER JOIN Competitors.dbo.Competitors AS CP ON CP.ID = CT' +
        'L.CompetitorID'
      
        #9'LEFT OUTER JOIN dbo.BidCloseDetail AS BCD ON BCD.ID = CTL.Close' +
        '_Detail_ID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ExternalID'
      #9#9#9',Last_Edit_Date'
      #9#9'FROM dbo.ContractorStatusStageHistory AS CSSH1'
      #9#9'WHERE ('
      #9#9#9#9'Last_Edit_Date = ('
      #9#9#9#9#9'SELECT MAX(Last_Edit_Date) AS Expr1'
      #9#9#9#9#9'FROM dbo.ContractorStatusStageHistory AS CSSH2'
      #9#9#9#9#9'WHERE (CSSH1.ExternalID = ExternalID)'
      #9#9#9#9#9'GROUP BY ExternalID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS HIS ON C.ID = HIS.ExternalID'
      
        #9'LEFT OUTER JOIN dbo.ContractorOpenClosedReason AS OC ON OC.ID =' +
        ' C.OpenClosedID'
      #9'LEFT OUTER JOIN Lead_Types LT ON LT.TypeID = CTL.Lead_Type'
      
        #9'LEFT OUTER JOIN Lead_Categories LC ON LC.CatID = CTL.Lead_Categ' +
        'ory'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ShowroomMeetingID'
      #9#9#9',Appointment_Start'
      #9#9#9',JobID'
      #9#9'FROM dbo.ShowroomMeeting AS CLG'
      #9#9'WHERE ('
      #9#9#9#9'ShowroomMeetingID IN ('
      #9#9#9#9#9'SELECT MIN(ShowroomMeetingID) AS MinID'
      #9#9#9#9#9'FROM dbo.ShowroomMeeting AS CL2'
      #9#9#9#9#9'WHERE (CLG.JobID = JobID)'
      #9#9#9#9#9#9'AND (CancelledDate IS NULL)'
      #9#9#9#9#9'GROUP BY JobID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS SM ON SM.JobID = JD.ID '
      #9'LEFT OUTER JOIN DesEngSummary DS ON DS.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProductProjects PJ ON PJ.ID = JD.ProjectID'
      
        #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID AND PP.Pro' +
        'jectID = JD.ProjectID'
      #9'LEFT OUTER JOIN SpecHome SH ON SH.ID = JD.SpecHomeID'
      
        'WHERE CONVERT(VARCHAR(10),JD.Approved_Sales,120) BETWEEN CONVERT' +
        '(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,12' +
        '0) '
      #9'AND CONVERT(VARCHAR(10),JD.Qualifying_Close_Date,120) IS NULL'
      #9'AND JD.Sales_Initial = '#39'PD'#39
      ''
      'UNION ALL '
      ''
      'SELECT '
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Class'
      #9',JD.ContractorID'
      #9',C.Name AS Contractor'
      #9',JD.Buyer'
      #9',CT.County'
      #9',R.[Desc] AS City_Region'
      #9',CT.Sub_Region'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',JD.Owner'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',CTL.Zip'
      #9',JD.Sales_Initial'
      #9',CTL.team'
      #9',JD.Department'
      #9',CTL.BidSubmitted'
      #9',CTL.BidAmount'
      #9',CTL.LFBid'
      #9',CTL.bidlogtype'
      #9',JD.Customer_Expected_Delivery'
      
        #9',COALESCE(CTL.Lost_Sales_Date,JD.Approved_Sales) AS Approved_Sa' +
        'les'
      #9',- JD.Sales_Amount'
      #9',JD.Deposit_Received'
      #9',DS.SalesTaskHours AS SalesTimeonJob'
      #9',(SELECT SUM(dbo.DesEngTime.TimeOnTask) AS TimeOnTask'
      #9#9'FROM dbo.DesEngTime'
      
        #9#9'INNER JOIN dbo.DesEngSchedule ON dbo.DesEngTime.ScheduleID = d' +
        'bo.DesEngSchedule.ScheduleID'
      #9#9'WHERE (dbo.DesEngSchedule.DepartmentID = 7)'
      #9#9#9'AND (dbo.DesEngSchedule.JobID = JD.ID)'
      #9#9') AS TotalTimeonJob'
      #9',JD.TotalTimeOnJobEng'
      #9',JD.Construction_Type'
      #9',- JD.LF_SIZE'
      #9',- CTL.Number_Of_Units'
      #9',CTL.Lost_Sales_Date'
      #9',CTL.bidtype'
      #9',CTL.Lead_Provider'
      #9',LT.Name AS Lead_Type'
      #9',LC.Name AS Lead_Category'
      #9',CTL.Lead_Source'
      #9',JD.Cut_Job'
      #9',JD.Shipped'
      #9',JD.Deposit_Invoiced'
      #9',JD.Deposit_Received'
      #9',CTL.StaticStatusDetail'
      #9',CTL.StaticStatus'
      #9',JC.Factor'
      #9',CASE '
      #9#9'WHEN JD.Finalized_Sales IS NOT NULL'
      #9#9#9'THEN JC.JobMargin'
      #9#9'ELSE 0'
      #9#9'END AS JobMargin'
      #9',JD.Site_Ready_Date'
      #9',CTL.Bidtype'
      #9',CTL.Close_Detail_ID'
      #9',BCD.Reason AS ClosedReason'
      #9',BCD.Detail AS ClosedDetail'
      #9',CTL.CompetitorID'
      #9',CP.CompanyName AS CompetitorName'
      #9',CTL.awardreason'
      #9',CTL.awardedto'
      #9',CTL.bidresultdate'
      #9',CTL.bidresult'
      ''
      #9',JD.DesignAgreementAmount'
      #9',- JD.LF_Size_Final'
      #9',- JD.Finalized_Sales_Amount'
      #9',- JD.Finalized_Sales_Amount_Gross'
      #9',JD.Finalized_Sales'
      ''
      #9',JD.Design_Deposit_Received'
      #9',CTL.Closet_Bid'
      #9',CTL.Closet_Bid_Amount'
      #9',COALESCE(CTL.bidamount / NULLIF(CTL.LFbid, 0), 0) AS BidPerLF'
      
        #9',COALESCE(JD.Sales_Amount / NULLIF(JD.LF_SIZE, 0), 0) AS SalesP' +
        'erLF'
      
        #9',COALESCE(JD.Finalized_Sales_Amount / NULLIF(JD.LF_Size_Final, ' +
        '0), 0) AS FinalPerLF'
      #9',JD.DesignAgreementDate'
      #9',JD.Closed_by_payment AS CabClosedByPayment'
      #9',JD.ClosedByPaymentUser AS CabClosedByPaymentUser'
      #9',JD.ClosedByPaymentDate AS CabClosedByPaymentDate'
      #9',JD.JobFolderLink'
      #9',CASE'
      #9#9'WHEN SM.Appointment_Start IS NULL THEN '#39'N/A'#39
      
        #9#9'WHEN SM.Appointment_Start > JD.Approved_Sales OR SM.Appointmen' +
        't_Start > CTL.bidresultdate THEN '#39'No'#39
      #9#9'ELSE '#39'Yes'#39
      #9'END AS SMBD'
      
        #9',(SELECT UserID FROM AccountManagers WHERE ID = JD.AccountManag' +
        'erID) AS AccountManager'
      #9',CASE'
      
        #9#9'WHEN CTL.bidresultdate IS NULL THEN ((DATEDIFF(DD,CTL.bidsubmi' +
        'tted,DATEADD(dd,1,JD.Approved_Sales))) / 7) + 1'
      #9#9'ELSE NULL '
      #9'END AS CabBidToSalesWks'
      #9',OC.STATUS AS ContractorOpenClosed'
      #9',CASE '
      
        #9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39')) > 0 AND FB.BidD' +
        'ate IS NULL THEN '#39'Closed Prospect'#39' '
      
        #9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39')) = 0 AND FB.BidD' +
        'ate IS NULL THEN '#39'Prospect'#39' '
      
        #9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39')) > 0 AND CTL.bid' +
        'resultdate < FB.BidDate THEN '#39'Closed Prospect'#39' '
      
        #9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39')) = 0 AND CTL.bid' +
        'resultdate < FB.BidDate THEN '#39'Prospect'#39' '
      
        #9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39')) > 0 AND CTL.bid' +
        'resultdate >= FB.BidDate THEN '#39'Closed Customer'#39' '
      
        #9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39')) = 0 AND CTL.bid' +
        'resultdate >= FB.BidDate THEN '#39'Customer'#39' '
      #9'END AS ContractorStatus'
      #9',CASE '
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, FB.FinalizedDate, CTL.bidresultdate)' +
        ') / 365.0), 1, 1) < 1 THEN '#39'New'#39
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, FB.BidDate, CTL.bidresultdate)) / 36' +
        '5.0), 1, 1) < 1 THEN '#39'New'#39
      #9'ELSE'
      #9#9#39'Active'#39
      #9'END AS ContractorStage'
      #9',JD.ProjectID'
      #9',JP.ProjectName'
      ' '#9',JP.MarketingName'
      
        #9',CASE WHEN JD.Part IN ('#39#39', '#39'A'#39') AND ISNULL(PD.IgnoreUnitCount,0' +
        ') = 0 THEN -1 ELSE 0 END AS NoOfUnits'
      #9',JD.Lot_Num'
      #9',PP.[Plan]'
      #9',PD.ArchitecturalLayout'
      '    ,CASE '
      
        '       WHEN PD.ArchitecturalLayout = '#39'Standard'#39' THEN StandardGar' +
        'ageLocation '
      
        '       WHEN PD.ArchitecturalLayout = '#39'Reverse'#39' THEN ReverseGarag' +
        'eLocation '
      '     END AS GarageLocation '
      #9',SH.Description AS LotStatus'
      #9',PD.BuildingNumber '
      #9',JD.pd_pctPM'
      #9',JD.pd_pctDES'
      #9',JD.Target_Finalized_Amount'
      #9',JD.pd_POApproval'
      #9',JD.pd_POAmount'
      #9',CASE '
      
        #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN -Finalized_Sales_Amou' +
        'nt'
      #9#9'WHEN JD.pd_POApproval IS NOT NULL THEN -pd_POAmount'
      #9#9'ELSE -JD.Target_Finalized_Amount'
      #9' END AS Finalized'
      #9',CASE '
      #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN '#39'Finalized'#39
      #9#9'WHEN JD.pd_POApproval IS NOT NULL THEN '#39'PO Amount'#39
      #9#9'ELSE '#39'Target Finalized'#39
      #9' END AS FinalizedCalculation'
      'FROM dbo.PCJobData AS JD'
      #9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN ContractorFirstBidSoldFinal FB ON FB.Contractor' +
        'ID = JD.ContractorID'
      #9'LEFT OUTER JOIN dbo.ProductLineBids AS PLB ON PLB.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN dbo.NoApplianceBidReasons AS NA ON NA.ID = PLB.' +
        'NoApplianceBidReasonID'
      #9'LEFT OUTER JOIN dbo.Appliance_Jobs AS AJ ON AJ.JobID = JD.ID'
      #9'LEFT OUTER JOIN dbo.CounterTop_Jobs AS CJ ON CJ.JobID = JD.ID'
      #9'LEFT OUTER JOIN dbo.Contractor AS C ON JD.ContractorID = C.ID'
      #9'LEFT OUTER JOIN dbo.Contractor AS A ON JD.ArchitectID = A.ID'
      #9'LEFT OUTER JOIN dbo.Contractor AS D ON JD.DesignerID = D.ID'
      #9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      #9'LEFT OUTER JOIN dbo.Cities AS CT ON JD.Job_Location = CT.City'
      #9'LEFT OUTER JOIN dbo.Regions AS R ON R.RegionID = CT.Region'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT LinkedJobID'
      #9#9#9',MAX(ReportDate) AS ReportDate'
      #9#9#9',MAX(ID) AS ID'
      #9#9'FROM JobLeads.dbo.Permits'
      #9#9'GROUP BY LinkedJobID'
      #9#9') AS P ON JD.ID = P.LinkedJobID'
      
        #9'LEFT OUTER JOIN Competitors.dbo.Competitors AS CP ON CP.ID = CT' +
        'L.CompetitorID'
      
        #9'LEFT OUTER JOIN dbo.BidCloseDetail AS BCD ON BCD.ID = CTL.Close' +
        '_Detail_ID'
      ''
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ExternalID'
      #9#9#9',Last_Edit_Date'
      #9#9'FROM dbo.ContractorStatusStageHistory AS CSSH1'
      #9#9'WHERE ('
      #9#9#9#9'Last_Edit_Date = ('
      #9#9#9#9#9'SELECT MAX(Last_Edit_Date) AS Expr1'
      #9#9#9#9#9'FROM dbo.ContractorStatusStageHistory AS CSSH2'
      #9#9#9#9#9'WHERE (CSSH1.ExternalID = ExternalID)'
      #9#9#9#9#9'GROUP BY ExternalID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS HIS ON C.ID = HIS.ExternalID'
      
        #9'LEFT OUTER JOIN dbo.ContractorOpenClosedReason AS OC ON OC.ID =' +
        ' C.OpenClosedID'
      #9'LEFT OUTER JOIN Lead_Types LT ON LT.TypeID = CTL.Lead_Type'
      
        #9'LEFT OUTER JOIN Lead_Categories LC ON LC.CatID = CTL.Lead_Categ' +
        'ory'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ShowroomMeetingID'
      #9#9#9',Appointment_Start'
      #9#9#9',JobID'
      #9#9'FROM dbo.ShowroomMeeting AS CLG'
      #9#9'WHERE ('
      #9#9#9#9'ShowroomMeetingID IN ('
      #9#9#9#9#9'SELECT MIN(ShowroomMeetingID) AS MinID'
      #9#9#9#9#9'FROM dbo.ShowroomMeeting AS CL2'
      #9#9#9#9#9'WHERE (CLG.JobID = JobID)'
      #9#9#9#9#9#9'AND (CancelledDate IS NULL)'
      #9#9#9#9#9'GROUP BY JobID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS SM ON SM.JobID = JD.ID '
      #9'LEFT OUTER JOIN DesEngSummary DS ON DS.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProductProjects JP ON JP.ID = JD.ProjectID'
      
        #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID AND PP.Pro' +
        'jectID = JD.ProjectID'
      #9'LEFT OUTER JOIN SpecHome SH ON SH.ID = JD.SpecHomeID'
      
        'WHERE CONVERT(VARCHAR(10),CTL.Lost_Sales_Date,120) BETWEEN CONVE' +
        'RT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,' +
        '120) '
      #9'AND CONVERT(VARCHAR(10),JD.Qualifying_Close_Date,120) IS NULL'
      #9'AND JD.Sales_Initial = '#39'PD'#39
      '')
    Left = 360
    Top = 216
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
end
