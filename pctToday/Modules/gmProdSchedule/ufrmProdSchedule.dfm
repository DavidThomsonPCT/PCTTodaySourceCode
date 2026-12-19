inherited frmProdSchedule: TfrmProdSchedule
  Left = 2114
  Top = 29
  Caption = 'Production Schedule'
  ClientHeight = 666
  ClientWidth = 1010
  Color = clBtnFace
  Menu = JvMainMenu1
  PopupMenu = pmExceptions
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 647
    Width = 1010
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 89
    Width = 1010
    Height = 24
    Align = alTop
    TabOrder = 1
    Properties.CustomButtons.Buttons = <>
    Properties.MultiSelect = True
    Properties.TabIndex = 10
    Properties.Tabs.Strings = (
      'Customers'
      'Competitors'
      'Project Log'
      'Project Setup'
      'Lot Status'
      'Master Cabinet Files'
      'Finalize Priority'
      'Delivery Status'
      'Selections Process'
      'Purchase Orders'
      'Misc Charge')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ExplicitWidth = 658
    ClientRectBottom = 24
    ClientRectRight = 1010
    ClientRectTop = 24
  end
  object grdProdSchedule: TcxGrid [2]
    Left = 0
    Top = 113
    Width = 1010
    Height = 534
    Align = alClient
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    ExplicitWidth = 658
    ExplicitHeight = 226
    object tvCustomers: TcxGridDBTableView
      OnDblClick = tvCustomersDblClick
      OnMouseDown = tvCustomersMouseDown
      FilterBox.MRUItemsListDropDownCount = 15
      FilterBox.Visible = fvAlways
      OnCellClick = tvCustomersCellClick
      OnEditing = tvCustomersEditing
      DataController.DataModeController.SmartRefresh = True
      DataController.DataModeController.SyncMode = False
      DataController.DataSource = dsCustomers
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvCustomersName
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersLast_Years_Volume
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2014_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2016_Finalized_Sales
        end
        item
          Kind = skCount
          Position = spFooter
          Column = tvCustomersStatus
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersLast_12_Mo_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersLast_24_mo_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersActive_Bid_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersActive_Sales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersTotal_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersCurrent_Years_Volume
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersPermit_Sum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersPermit_Count
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2015_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2017_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2018_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2019_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2020_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2013_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2012_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2011_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2010_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2009_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2008_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2007_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2006_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2005_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2004_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersTotalBidAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersTotalSalesAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2021_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2022_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersTotal_Lost_Bid
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersPrimary_Const_Type
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersShowroomVisit
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersAreas
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersProjectValues
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersAvgCabCost
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersProjectsPerYear
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersUsesDesigner
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersSubmit_Proposal_To
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersCompanyFit
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersPrevious_Cabinet_Suppliers
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersBuyingProfile_Comments
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersPrimaryContactID
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersYearsInBusiness
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersPermitRanking1
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersPermitRanking2
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersPermitRanking3
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersPermitRanking4
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2023_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomersDBColumn2024_Finalized_Sales
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersLast_Years_Volume
        end
        item
          Kind = skCount
          Column = tvCustomersName
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2014_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2016_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersLast_12_Mo_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersLast_24_mo_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersActive_Bid_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersActive_Sales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersTotal_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersCurrent_Years_Volume
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersPermit_Sum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersPermit_Count
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2015_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2017_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2018_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2019_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2020_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2013_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2012_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2011_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2010_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2009_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2008_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2007_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2006_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2005_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2004_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersTotalBidAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersTotalSalesAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2021_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2022_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersTotal_Lost_Bid
        end
        item
          Format = '0'
          Kind = skSum
          Column = tvCustomersPrimary_Const_Type
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = 'ShowroomVisit_Value'
          Column = tvCustomersShowroomVisit
        end
        item
          Format = '0'
          Kind = skSum
          Column = tvCustomersAreas
        end
        item
          Format = '0'
          Kind = skSum
          Column = tvCustomersProjectValues
        end
        item
          Format = '0'
          Kind = skSum
          Column = tvCustomersAvgCabCost
        end
        item
          Format = '0'
          Kind = skSum
          Column = tvCustomersProjectsPerYear
        end
        item
          Format = '0'
          Kind = skSum
          Column = tvCustomersUsesDesigner
        end
        item
          Format = '0'
          Kind = skSum
          Column = tvCustomersSubmit_Proposal_To
        end
        item
          Format = '0'
          Kind = skSum
          Column = tvCustomersCompanyFit
        end
        item
          Format = '0'
          Kind = skSum
          Column = tvCustomersPrevious_Cabinet_Suppliers
        end
        item
          Format = '0'
          Kind = skSum
          Column = tvCustomersBuyingProfile_Comments
        end
        item
          Format = '0'
          Kind = skSum
          Column = tvCustomersPrimaryContactID
        end
        item
          Format = '0'
          Kind = skSum
          Column = tvCustomersYearsInBusiness
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvCustomersPermitRankingTotal
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvCustomersPermitRanking1
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvCustomersPermitRanking2
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvCustomersPermitRanking3
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvCustomersPermitRanking4
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2023_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCustomersDBColumn2024_Finalized_Sales
        end>
      DataController.Summary.Options = [soNullIgnore]
      DataController.OnCompare = tvCustomersDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.MRUItemsListCount = 15
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.IncSearchItem = tvCustomersName
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvCustomersCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvCustomersCustomDrawGroupCell
      object tvCustomersID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvCustomersName: TcxGridDBColumn
        Caption = 'Company Name'
        DataBinding.FieldName = 'Name'
        PropertiesClassName = 'TcxTextEditProperties'
        BestFitMaxWidth = 165
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 150
      end
      object tvCustomersSales_Person: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Person'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        BestFitMaxWidth = 53
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 45
      end
      object tvCustomersNext_Follow_Up: TcxGridDBColumn
        Caption = 'Next Follow-Up'
        DataBinding.FieldName = 'NextFollowUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = False
        BestFitMaxWidth = 68
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvCustomersNext_Follow_UpStylesGetContentStyle
        Width = 75
      end
      object tvCustomersStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'ContractorStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        SortIndex = 0
        SortOrder = soAscending
        Width = 80
      end
      object tvCustomersStatusDetail: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'ContractorStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        BestFitMaxWidth = 125
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvCustomersOpenClosed: TcxGridDBColumn
        Caption = 'Business Status Open/Closed'
        DataBinding.FieldName = 'OpenClosed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 20
      end
      object tvCustomersLastFollowupComment: TcxGridDBColumn
        Caption = 'Last Follow-Up Comment'
        DataBinding.FieldName = 'LastFollowupComment'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 400
      end
      object tvCustomersPermitRanking1: TcxGridDBColumn
        Caption = 'Open Permits Ranking #1'
        DataBinding.FieldName = 'PermitRanking1'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ','
        OnGetDisplayText = tvCustomersPermitRanking1GetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvCustomersPermitRanking2: TcxGridDBColumn
        Caption = 'Open Permits Ranking #2'
        DataBinding.FieldName = 'PermitRanking2'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        OnGetDisplayText = tvCustomersPermitRanking1GetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvCustomersPermitRanking3: TcxGridDBColumn
        Caption = 'Open Permits Ranking #3'
        DataBinding.FieldName = 'PermitRanking3'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        OnGetDisplayText = tvCustomersPermitRanking1GetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvCustomersPermitRanking4: TcxGridDBColumn
        Caption = 'Open Permits Ranking #4'
        DataBinding.FieldName = 'PermitRanking4'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        OnGetDisplayText = tvCustomersPermitRanking1GetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvCustomersPermitRankingTotal: TcxGridDBColumn
        Caption = 'Total Open Permits'
        DataBinding.FieldName = 'PermitRankingTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvCustomersPermit_Count: TcxGridDBColumn
        Caption = 'Past 6 Months # of Permits'
        DataBinding.FieldName = 'Permit_Count'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCustomersPermit_Sum: TcxGridDBColumn
        Caption = 'Past 6 Months Permit Amount'
        DataBinding.FieldName = 'Permit_Sum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersCustomer_Type: TcxGridDBColumn
        Caption = 'Company Type'
        DataBinding.FieldName = 'Customer_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersTotalBidAmount: TcxGridDBColumn
        Caption = 'Bid History'
        DataBinding.FieldName = 'Total_Bid_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersTotal_Lost_Bid: TcxGridDBColumn
        Caption = 'Lost Bid History'
        DataBinding.FieldName = 'Total_Lost_Bid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersTotalSalesAmount: TcxGridDBColumn
        Caption = 'Sales History'
        DataBinding.FieldName = 'Total_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        BestFitMaxWidth = 105
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvCustomersStreet_Number: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Number'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvCustomersStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvCustomersAddress2: TcxGridDBColumn
        Caption = 'Suite / PO Box'
        DataBinding.FieldName = 'Address2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvCustomersOffice_Location: TcxGridDBColumn
        Caption = 'Office Location'
        DataBinding.FieldName = 'City'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        BestFitMaxWidth = 75
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object tvCustomersZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvCustomersState: TcxGridDBColumn
        DataBinding.FieldName = 'State'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvCustomersPhone: TcxGridDBColumn
        DataBinding.FieldName = 'Phone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCustomersLastAssignedDate: TcxGridDBColumn
        Caption = 'Last Assigned Date'
        DataBinding.FieldName = 'Sales_Person_Last_Assigned_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 65
      end
      object tvCustomersSales_Person_Last_Assigned: TcxGridDBColumn
        Caption = 'Last Assigned To'
        DataBinding.FieldName = 'Sales_Person_Last_Assigned'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCustomersLast_Status_Comment: TcxGridDBColumn
        Caption = 'Last Assignment Comments'
        DataBinding.FieldName = 'Last_Status_Comment'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 292
      end
      object tvCustomersLast_Status_Date: TcxGridDBColumn
        Caption = 'Last Assignment Date'
        DataBinding.FieldName = 'Last_Status_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvCustomersBusinessProfile: TcxGridDBColumn
        Caption = 'Buying Profile'
        DataBinding.FieldName = 'BusinessProfile'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvCustomersPriority: TcxGridDBColumn
        Caption = 'Follow-Up Priority'
        DataBinding.FieldName = 'Priority'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCustomersRanking: TcxGridDBColumn
        DataBinding.FieldName = 'Ranking'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 82
      end
      object tvCustomersLicenseNumber: TcxGridDBColumn
        Caption = 'License #'
        DataBinding.FieldName = 'LicenseNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
      end
      object tvCustomersCurrent_Years_Volume: TcxGridDBColumn
        Caption = '2026 Volume'
        DataBinding.FieldName = 'Current_Years_Volume'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        Properties.UseThousandSeparator = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 90
      end
      object tvCustomersLast_Years_Volume: TcxGridDBColumn
        Caption = '2025 Volume'
        DataBinding.FieldName = 'Last_Years_Volume'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        Properties.UseThousandSeparator = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 90
      end
      object tvCustomersDBColumn2024_Finalized_Sales: TcxGridDBColumn
        Caption = '2024 Volume'
        DataBinding.FieldName = '2024_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2023_Finalized_Sales: TcxGridDBColumn
        Caption = '2023 Volume'
        DataBinding.FieldName = '2023_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2022_Finalized_Sales: TcxGridDBColumn
        Caption = '2022 Volume'
        DataBinding.FieldName = '2022_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2021_Finalized_Sales: TcxGridDBColumn
        Caption = '2021 Volume'
        DataBinding.FieldName = '2021_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2020_Finalized_Sales: TcxGridDBColumn
        Caption = '2020 Volume'
        DataBinding.FieldName = '2020_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2019_Finalized_Sales: TcxGridDBColumn
        Caption = '2019 Volume'
        DataBinding.FieldName = '2019_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 90
      end
      object tvCustomersDBColumn2018_Finalized_Sales: TcxGridDBColumn
        Caption = '2018 Volume'
        DataBinding.FieldName = '2018_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 90
      end
      object tvCustomersDBColumn2017_Finalized_Sales: TcxGridDBColumn
        Caption = '2017 Volume'
        DataBinding.FieldName = '2017_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2016_Finalized_Sales: TcxGridDBColumn
        Caption = '2016 Volume'
        DataBinding.FieldName = '2016_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2015_Finalized_Sales: TcxGridDBColumn
        Caption = '2015 Volume'
        DataBinding.FieldName = '2015_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2014_Finalized_Sales: TcxGridDBColumn
        Caption = '2014 Volume'
        DataBinding.FieldName = '2014_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 90
      end
      object tvCustomersDBColumn2013_Finalized_Sales: TcxGridDBColumn
        Caption = '2013 Volume'
        DataBinding.FieldName = '2013_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2012_Finalized_Sales: TcxGridDBColumn
        Caption = '2012 Volume'
        DataBinding.FieldName = '2012_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2011_Finalized_Sales: TcxGridDBColumn
        Caption = '2011 Volume'
        DataBinding.FieldName = '2011_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2010_Finalized_Sales: TcxGridDBColumn
        Caption = '2010 Volume'
        DataBinding.FieldName = '2010_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2009_Finalized_Sales: TcxGridDBColumn
        Caption = '2009 Volume'
        DataBinding.FieldName = '2009_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2008_Finalized_Sales: TcxGridDBColumn
        Caption = '2008 Volume'
        DataBinding.FieldName = '2008_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2007_Finalized_Sales: TcxGridDBColumn
        Caption = '2007 Volume'
        DataBinding.FieldName = '2007_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2006_Finalized_Sales: TcxGridDBColumn
        Caption = '2006 Volume'
        DataBinding.FieldName = '2006_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2005_Finalized_Sales: TcxGridDBColumn
        Caption = '2005 Volume'
        DataBinding.FieldName = '2005_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersDBColumn2004_Finalized_Sales: TcxGridDBColumn
        Caption = '2004 Volume'
        DataBinding.FieldName = '2004_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersStage_Last_Change_DT: TcxGridDBColumn
        Caption = 'Status/Stage Last Changed Date'
        DataBinding.FieldName = 'Stage_Last_Change_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomersBilling_Terms: TcxGridDBColumn
        Caption = 'Credit Terms'
        DataBinding.FieldName = 'Billing_Terms'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        BestFitMaxWidth = 70
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
      object tvCustomersNotesToAdmin: TcxGridDBColumn
        Caption = 'Notes'
        DataBinding.FieldName = 'NotesToAdmin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Visible = False
        BestFitMaxWidth = 185
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 150
      end
      object tvCustomersLead_Type: TcxGridDBColumn
        Caption = 'Lead Type'
        DataBinding.FieldName = 'Lead_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomersLead_Provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'Lead_Provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomersLead_Category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'Lead_Category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomersLead_Source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'Lead_Source'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomersProject_Coord: TcxGridDBColumn
        Caption = 'Project Coordinator'
        DataBinding.FieldName = 'Project_Coord'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCustomersLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvCustomersLogInDate: TcxGridDBColumn
        Caption = 'Log In Date'
        DataBinding.FieldName = 'LogInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object tvCustomersLastChangedBy: TcxGridDBColumn
        Caption = 'Follow-up Last Changed By'
        DataBinding.FieldName = 'LastUpdateBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvCustomersLastChangeDate: TcxGridDBColumn
        Caption = 'Follow-up Last Changed Date'
        DataBinding.FieldName = 'LastUpdateOn'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
      end
      object tvCustomersJob_Site_Signs_Approved: TcxGridDBColumn
        Caption = 'Job Site Signs Approved'
        DataBinding.FieldName = 'Job_Site_Signs_Approved'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssInactive
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object tvCustomersLast_12_Mo_Finalized_Sales: TcxGridDBColumn
        Caption = 'Past One Year Volume'
        DataBinding.FieldName = 'Last_12_Mo_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersActive_Bid_Amount: TcxGridDBColumn
        Caption = 'Active Bid Amount'
        DataBinding.FieldName = 'Active_Bid_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        OnGetDisplayText = tvCustomersActive_Bid_AmountGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersActive_Sales_Amount: TcxGridDBColumn
        Caption = 'Active Sales Amount'
        DataBinding.FieldName = 'Active_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        OnGetDisplayText = tvCustomersActive_Bid_AmountGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersLast_24_mo_Finalized_Sales: TcxGridDBColumn
        Caption = 'Past Two Years Volume'
        DataBinding.FieldName = 'Last_24_mo_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        OnGetDisplayText = tvCustomersActive_Bid_AmountGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersFirstFinalizedSalesDate: TcxGridDBColumn
        Caption = '1st Finalized Sale Date'
        DataBinding.FieldName = 'First_Finalized_Sale_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 83
      end
      object tvCustomersTotal_Finalized_Sales: TcxGridDBColumn
        Caption = 'Total Finalized Sales'
        DataBinding.FieldName = 'Total_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomersStatus_Note: TcxGridDBColumn
        Caption = 'Status Note'
        DataBinding.FieldName = 'Status_Note'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 218
      end
      object tvCustomersRegion: TcxGridDBColumn
        DataBinding.FieldName = 'Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvCustomersArea_Region: TcxGridDBColumn
        Caption = 'Region Name'
        DataBinding.FieldName = 'Area_Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomersLast_Posted_Status: TcxGridDBColumn
        DataBinding.FieldName = 'Last_Posted_Status'
        Visible = False
        Width = 100
      end
      object tvCustomersLast_Posted_Stage: TcxGridDBColumn
        DataBinding.FieldName = 'Last_Posted_Stage'
        Visible = False
        Width = 100
      end
      object tvCustomersLast_Edit_Date: TcxGridDBColumn
        DataBinding.FieldName = 'Last_Edit_Date'
        Visible = False
        Width = 100
      end
      object tvCustomersYearsInBusiness: TcxGridDBColumn
        Caption = 'Years in Business'
        DataBinding.FieldName = 'YearsInBusiness'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomersPrimary_Const_Type: TcxGridDBColumn
        Caption = 'Primary Project Type'
        DataBinding.FieldName = 'Primary_Const_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvCustomersPrimaryContactID: TcxGridDBColumn
        Caption = 'Primary Contact'
        DataBinding.FieldName = 'PrimaryContactID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomersShowroomVisit: TcxGridDBColumn
        Caption = 'Showroom Visit'
        DataBinding.FieldName = 'ShowroomVisit'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCustomersAreas: TcxGridDBColumn
        Caption = 'Areas Worked In'
        DataBinding.FieldName = 'Areas'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomersProjectValues: TcxGridDBColumn
        Caption = 'Project Values'
        DataBinding.FieldName = 'ProjectValues'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomersAvgCabCost: TcxGridDBColumn
        Caption = 'Average Cabinet Cost'
        DataBinding.FieldName = 'AvgCabCost'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomersProjectsPerYear: TcxGridDBColumn
        Caption = '# of Projects Per Year'
        DataBinding.FieldName = 'ProjectsPerYear'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomersUsesDesigner: TcxGridDBColumn
        Caption = 'Works w/ Designer'
        DataBinding.FieldName = 'UsesDesigner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomersSubmit_Proposal_To: TcxGridDBColumn
        Caption = 'Submit Proposal To'
        DataBinding.FieldName = 'Submit_Proposal_To'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCustomersCompanyFit: TcxGridDBColumn
        Caption = 'Company Fit'
        DataBinding.FieldName = 'CompanyFit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomersPrevious_Cabinet_Suppliers: TcxGridDBColumn
        Caption = 'Previous Cabinet Suppliers'
        DataBinding.FieldName = 'Previous_Cabinet_Suppliers'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvCustomersBuyingProfile_Comments: TcxGridDBColumn
        Caption = 'Buying Profile Comments'
        DataBinding.FieldName = 'BuyingProfile_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvCustomersUsesCabs: TcxGridDBColumn
        Caption = 'Cabs Offered'
        DataBinding.FieldName = 'UsesCabs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCustomersUsesSelections: TcxGridDBColumn
        Caption = 'Selections Offered'
        DataBinding.FieldName = 'UsesSelections'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCustomersUsesCounters: TcxGridDBColumn
        Caption = 'Counters Offered'
        DataBinding.FieldName = 'UsesCounters'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCustomersUsesFlooring: TcxGridDBColumn
        Caption = 'Flooring Offered'
        DataBinding.FieldName = 'UsesFlooring'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCustomersUsesAppliances: TcxGridDBColumn
        Caption = 'Appliances Offered'
        DataBinding.FieldName = 'UsesAppliances'
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object tvCustomersUsesWindowCovers: TcxGridDBColumn
        Caption = 'Window Covers Offered'
        DataBinding.FieldName = 'UsesWindowCovers'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCustomersServiceComments: TcxGridDBColumn
        Caption = 'Services Offered Comments'
        DataBinding.FieldName = 'ServiceComments'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvCustomersPDSTargetCustomer: TcxGridDBColumn
        Caption = 'PDS Target Customer'
        DataBinding.FieldName = 'PDSTargetCustomer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomersPrivateTourDate: TcxGridDBColumn
        Caption = 'Private Tour Date'
        DataBinding.FieldName = 'PrivateTourDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomersJobCount: TcxGridDBColumn
        Caption = 'Job Count'
        DataBinding.FieldName = 'JobCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvCustomersDocsAvailable: TcxGridDBColumn
        Caption = 'Docs Available'
        DataBinding.FieldName = 'DocsAvailable'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
      object tvCustomersBusinessFolderLink: TcxGridDBColumn
        Caption = 'Business Folder Link'
        DataBinding.FieldName = 'BusinessFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        HeaderAlignmentHorz = taCenter
        Width = 285
      end
    end
    object tvDesigners: TcxGridDBTableView
      OnDblClick = tvDesignersDblClick
      FilterBox.MRUItemsListDropDownCount = 15
      FilterBox.Visible = fvAlways
      OnCellClick = tvDesignersCellClick
      DataController.DataModeController.SmartRefresh = True
      DataController.DataModeController.SyncMode = False
      DataController.DataSource = dsDesigners
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvDesignersName
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDesignersLast_Years_Volume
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
          FieldName = '2011_Finalized_Sales'
        end
        item
          Kind = skCount
          Position = spFooter
          Column = tvDesignersStatus
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDesignersLast_12_Mo_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDesignersLast_24_mo_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDesignersActive_Bid_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDesignersActive_Sales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Total_Finalized_Sales'
          Column = tvDesignersTotal_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDesignersCurrent_Years_Volume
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
          Column = tvDesignersTotalBidAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDesignersTotalSalesAmount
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
          Column = tvDesignersTotal_Lost_Bid
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          FieldName = 'Primary_Const_Type_Value'
          Column = tvDesignersPrimary_Const_Type
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          FieldName = 'ShowroomVisit_Value'
          Column = tvDesignersShowroomVisit
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          FieldName = 'Areas_Value'
          Column = tvDesignersAreas
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          FieldName = 'ProjectValues_Value'
          Column = tvDesignersProjectValues
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          FieldName = 'AvgCabCost_Value'
          Column = tvDesignersAvgCabCost
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          FieldName = 'ProjectsPerYear_Value'
          Column = tvDesignersProjectsPerYear
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          FieldName = 'UsesDesigner_Value'
          Column = tvDesignersUsesDesigner
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          FieldName = 'Submit_Proposal_To_Value'
          Column = tvDesignersSubmit_Proposal_To
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          FieldName = 'CompanyFit_Value'
          Column = tvDesignersCompanyFit
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          FieldName = 'Previous_Cabinet_Suppliers_Value'
          Column = tvDesignersPrevious_Cabinet_Suppliers
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          FieldName = 'BuyingProfile_Comments_Value'
          Column = tvDesignersBuyingProfile_Comments
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          FieldName = 'PrimaryContactID_Value'
          Column = tvDesignersPrimaryContactID
        end
        item
          Format = '0'
          Kind = skSum
          Position = spFooter
          FieldName = 'YearsInBusiness_Value'
          Column = tvDesignersYearsInBusiness
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          FieldName = 'PermitRanking1'
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          FieldName = 'PermitRanking2'
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          FieldName = 'PermitRanking3'
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          FieldName = 'PermitRanking4'
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          FieldName = 'PermitRanking5'
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          FieldName = 'PermitRankingTotal'
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDesignersLast_Years_Volume
        end
        item
          Kind = skCount
          Column = tvDesignersName
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = '2011_Finalized_Sales'
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDesignersLast_12_Mo_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDesignersLast_24_mo_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDesignersActive_Bid_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDesignersActive_Sales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDesignersTotal_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDesignersCurrent_Years_Volume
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
          Column = tvDesignersTotalBidAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDesignersTotalSalesAmount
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
          Column = tvDesignersTotal_Lost_Bid
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = 'Primary_Const_Type_Value'
          Column = tvDesignersPrimary_Const_Type
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = 'ShowroomVisit_Value'
          Column = tvDesignersShowroomVisit
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = 'Areas_Value'
          Column = tvDesignersAreas
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = 'ProjectValues_Value'
          Column = tvDesignersProjectValues
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = 'AvgCabCost_Value'
          Column = tvDesignersAvgCabCost
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = 'ProjectsPerYear_Value'
          Column = tvDesignersProjectsPerYear
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = 'UsesDesigner_Value'
          Column = tvDesignersUsesDesigner
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = 'Submit_Proposal_To_Value'
          Column = tvDesignersSubmit_Proposal_To
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = 'CompanyFit_Value'
          Column = tvDesignersCompanyFit
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = 'Previous_Cabinet_Suppliers_Value'
          Column = tvDesignersPrevious_Cabinet_Suppliers
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = 'BuyingProfile_Comments_Value'
          Column = tvDesignersBuyingProfile_Comments
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = 'PrimaryContactID_Value'
          Column = tvDesignersPrimaryContactID
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = 'YearsInBusiness_Value'
          Column = tvDesignersYearsInBusiness
        end
        item
          Format = ',0'
          Kind = skSum
          FieldName = 'PermitRankingTotal'
        end
        item
          Format = ',0'
          Kind = skSum
          FieldName = 'PermitRanking1'
        end
        item
          Format = ',0'
          Kind = skSum
          FieldName = 'PermitRanking2'
        end
        item
          Format = ',0'
          Kind = skSum
          FieldName = 'PermitRanking3'
        end
        item
          Format = ',0'
          Kind = skSum
          FieldName = 'PermitRanking4'
        end
        item
          Format = ',0'
          Kind = skSum
          FieldName = 'PermitRanking5'
        end>
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.MRUItemsListCount = 15
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.IncSearchItem = tvDesignersName
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsSelection.HideFocusRectOnExit = False
      OptionsSelection.UnselectFocusedRecordOnExit = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvCustomersCustomDrawColumnHeader
      object tvDesignersID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesignersName: TcxGridDBColumn
        Caption = 'Company Name'
        DataBinding.FieldName = 'Name'
        PropertiesClassName = 'TcxTextEditProperties'
        BestFitMaxWidth = 165
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 150
      end
      object tvDesignersSales_Person: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Person'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        BestFitMaxWidth = 53
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 45
      end
      object tvDesignersNext_Follow_Up: TcxGridDBColumn
        Caption = 'Next Follow-Up'
        DataBinding.FieldName = 'NextFollowUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = False
        BestFitMaxWidth = 68
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvDesignersNext_Follow_UpStylesGetContentStyle
        Width = 75
      end
      object tvDesignersCurrent_Years_Volume: TcxGridDBColumn
        Caption = '2020 Volume'
        DataBinding.FieldName = 'Current_Years_Volume'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        Properties.UseThousandSeparator = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 90
      end
      object tvDesignersLast_Years_Volume: TcxGridDBColumn
        Caption = '2019 Volume'
        DataBinding.FieldName = 'Last_Years_Volume'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        Properties.UseThousandSeparator = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 90
      end
      object tvDesignersStatusDetail: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'AcctStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        BestFitMaxWidth = 125
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvDesignersLastFollowupComment: TcxGridDBColumn
        Caption = 'Last Follow-Up Comment'
        DataBinding.FieldName = 'LastFollowupComment'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 400
      end
      object tvDesignersCustomer_Type: TcxGridDBColumn
        Caption = 'Company Type'
        DataBinding.FieldName = 'Customer_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvDesignersTotalBidAmount: TcxGridDBColumn
        Caption = 'Bid History'
        DataBinding.FieldName = 'Total_Bid_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvDesignersTotal_Lost_Bid: TcxGridDBColumn
        Caption = 'Lost Bid History'
        DataBinding.FieldName = 'Total_Lost_Bid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvDesignersTotalSalesAmount: TcxGridDBColumn
        Caption = 'Sales History'
        DataBinding.FieldName = 'Total_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvDesignersOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        BestFitMaxWidth = 105
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvDesignersStreet_Number: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Number'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesignersStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvDesignersAddress2: TcxGridDBColumn
        Caption = 'Suite / PO Box'
        DataBinding.FieldName = 'Address2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvDesignersOffice_Location: TcxGridDBColumn
        Caption = 'Office Location'
        DataBinding.FieldName = 'City'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        BestFitMaxWidth = 75
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object tvDesignersZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesignersState: TcxGridDBColumn
        DataBinding.FieldName = 'State'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDesignersPhone: TcxGridDBColumn
        DataBinding.FieldName = 'Phone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvDesignersLastAssignedDate: TcxGridDBColumn
        Caption = 'Last Assigned Date'
        DataBinding.FieldName = 'Sales_Person_Last_Assigned_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 65
      end
      object tvDesignersSales_Person_Last_Assigned: TcxGridDBColumn
        Caption = 'Last Assigned To'
        DataBinding.FieldName = 'Sales_Person_Last_Assigned'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDesignersLast_Status_Comment: TcxGridDBColumn
        Caption = 'Last Assignment Comments'
        DataBinding.FieldName = 'Last_Status_Comment'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 292
      end
      object tvDesignersLast_Status_Date: TcxGridDBColumn
        Caption = 'Last Assignment Date'
        DataBinding.FieldName = 'Last_Status_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDesignersBusinessProfile: TcxGridDBColumn
        Caption = 'Buying Profile'
        DataBinding.FieldName = 'BusinessProfile'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvDesignersPriority: TcxGridDBColumn
        Caption = 'Follow-Up Priority'
        DataBinding.FieldName = 'Priority'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDesignersRanking: TcxGridDBColumn
        DataBinding.FieldName = 'Ranking'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 82
      end
      object tvDesignersLicenseNumber: TcxGridDBColumn
        Caption = 'License #'
        DataBinding.FieldName = 'LicenseNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
      end
      object tvDesignersStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'AcctStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        SortIndex = 0
        SortOrder = soAscending
        Width = 80
      end
      object tvDesignersStage_Last_Change_DT: TcxGridDBColumn
        Caption = 'Status/Stage Last Changed Date'
        DataBinding.FieldName = 'Stage_Last_Change_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesignersBilling_Terms: TcxGridDBColumn
        Caption = 'Credit Terms'
        DataBinding.FieldName = 'Billing_Terms'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        BestFitMaxWidth = 70
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
      object tvDesignersNotesToAdmin: TcxGridDBColumn
        Caption = 'Notes'
        DataBinding.FieldName = 'NotesToAdmin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Visible = False
        BestFitMaxWidth = 185
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 150
      end
      object tvDesignersLead_Type: TcxGridDBColumn
        Caption = 'Lead Type'
        DataBinding.FieldName = 'Lead_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object tvDesignersLead_Provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'Lead_Provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDesignersLead_Category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'Lead_Category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDesignersLead_Source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'Lead_Source'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDesignersProject_Coord: TcxGridDBColumn
        Caption = 'Project Coordinator'
        DataBinding.FieldName = 'Project_Coord'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvDesignersLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvDesignersLogInDate: TcxGridDBColumn
        Caption = 'Log In Date'
        DataBinding.FieldName = 'LogInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object tvDesignersLastChangedBy: TcxGridDBColumn
        Caption = 'Follow-up Last Changed By'
        DataBinding.FieldName = 'LastUpdateBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvDesignersLastChangeDate: TcxGridDBColumn
        Caption = 'Follow-up Last Changed Date'
        DataBinding.FieldName = 'LastUpdateOn'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
      end
      object tvDesignersJob_Site_Signs_Approved: TcxGridDBColumn
        Caption = 'Job Site Signs Approved'
        DataBinding.FieldName = 'Job_Site_Signs_Approved'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssInactive
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object tvDesignersLast_12_Mo_Finalized_Sales: TcxGridDBColumn
        Caption = 'Past One Year Volume'
        DataBinding.FieldName = 'Last_12_Mo_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvDesignersActive_Bid_Amount: TcxGridDBColumn
        Caption = 'Active Bid Amount'
        DataBinding.FieldName = 'Active_Bid_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        OnGetDisplayText = tvCustomersActive_Bid_AmountGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvDesignersActive_Sales_Amount: TcxGridDBColumn
        Caption = 'Active Sales Amount'
        DataBinding.FieldName = 'Active_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvDesignersLast_24_mo_Finalized_Sales: TcxGridDBColumn
        Caption = 'Past Two Years Volume'
        DataBinding.FieldName = 'Last_24_mo_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        OnGetDisplayText = tvCustomersActive_Bid_AmountGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvDesignersFirstFinalizedSalesDate: TcxGridDBColumn
        Caption = '1st Finalized Sale Date'
        DataBinding.FieldName = 'First_Finalized_Sales_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 83
      end
      object tvDesignersTotal_Finalized_Sales: TcxGridDBColumn
        Caption = 'Total Finalized Sales'
        DataBinding.FieldName = 'Total_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvDesignersStatus_Note: TcxGridDBColumn
        Caption = 'Status Note'
        DataBinding.FieldName = 'Status_Note'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 218
      end
      object tvDesignersRegion: TcxGridDBColumn
        DataBinding.FieldName = 'Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvDesignersArea_Region: TcxGridDBColumn
        Caption = 'Region Name'
        DataBinding.FieldName = 'Area_Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDesignersLast_Posted_Status: TcxGridDBColumn
        DataBinding.FieldName = 'Last_Posted_Status'
        Visible = False
        Width = 100
      end
      object tvDesignersLast_Posted_Stage: TcxGridDBColumn
        DataBinding.FieldName = 'Last_Posted_Stage'
        Visible = False
        Width = 100
      end
      object tvDesignersLast_Edit_Date: TcxGridDBColumn
        DataBinding.FieldName = 'Last_Edit_Date'
        Visible = False
        Width = 100
      end
      object tvDesignersYearsInBusiness: TcxGridDBColumn
        Caption = 'Years in Business'
        DataBinding.FieldName = 'YearsInBusiness'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesignersPrimary_Const_Type: TcxGridDBColumn
        Caption = 'Primary Project Type'
        DataBinding.FieldName = 'Primary_Const_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvDesignersPrimaryContactID: TcxGridDBColumn
        Caption = 'Primary Contact'
        DataBinding.FieldName = 'PrimaryContactID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDesignersShowroomVisit: TcxGridDBColumn
        Caption = 'Showroom Visit'
        DataBinding.FieldName = 'ShowroomVisit'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvDesignersAreas: TcxGridDBColumn
        Caption = 'Areas Worked In'
        DataBinding.FieldName = 'Areas'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDesignersProjectValues: TcxGridDBColumn
        Caption = 'Project Values'
        DataBinding.FieldName = 'ProjectValues'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesignersAvgCabCost: TcxGridDBColumn
        Caption = 'Average Cabinet Cost'
        DataBinding.FieldName = 'AvgCabCost'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesignersProjectsPerYear: TcxGridDBColumn
        Caption = '# of Projects Per Year'
        DataBinding.FieldName = 'ProjectsPerYear'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesignersUsesDesigner: TcxGridDBColumn
        Caption = 'Works w/ Designer'
        DataBinding.FieldName = 'UsesDesigner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDesignersSubmit_Proposal_To: TcxGridDBColumn
        Caption = 'Submit Proposal To'
        DataBinding.FieldName = 'Submit_Proposal_To'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvDesignersCompanyFit: TcxGridDBColumn
        Caption = 'Company Fit'
        DataBinding.FieldName = 'CompanyFit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDesignersPrevious_Cabinet_Suppliers: TcxGridDBColumn
        Caption = 'Previous Cabinet Suppliers'
        DataBinding.FieldName = 'Previous_Cabinet_Suppliers'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvDesignersBuyingProfile_Comments: TcxGridDBColumn
        Caption = 'Buying Profile Comments'
        DataBinding.FieldName = 'BuyingProfile_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvDesignersUsesCabs: TcxGridDBColumn
        Caption = 'Cabs Offered'
        DataBinding.FieldName = 'UsesCabs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDesignersUsesSelections: TcxGridDBColumn
        Caption = 'Selections Offered'
        DataBinding.FieldName = 'UsesSelections'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDesignersUsesCounters: TcxGridDBColumn
        Caption = 'Counters Offered'
        DataBinding.FieldName = 'UsesCounters'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDesignersUsesFlooring: TcxGridDBColumn
        Caption = 'Flooring Offered'
        DataBinding.FieldName = 'UsesFlooring'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDesignersUsesAppliances: TcxGridDBColumn
        Caption = 'Appliances Offered'
        DataBinding.FieldName = 'UsesAppliances'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDesignersUsesWindowCovers: TcxGridDBColumn
        Caption = 'Window Covers Offered'
        DataBinding.FieldName = 'UsesWindowCovers'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDesignersServiceComments: TcxGridDBColumn
        Caption = 'Services Offered Comments'
        DataBinding.FieldName = 'ServiceComments'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvDesignersPDSTargetCustomer: TcxGridDBColumn
        Caption = 'PDS Target Customer'
        DataBinding.FieldName = 'PDSTargetCustomer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesignersPrivateTourDate: TcxGridDBColumn
        Caption = 'Private Tour Date'
        DataBinding.FieldName = 'PrivateTourDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDesignersJobCount: TcxGridDBColumn
        Caption = 'Job Count'
        DataBinding.FieldName = 'JobCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvDesignersBusinessFolderLink: TcxGridDBColumn
        Caption = 'Business Folder Link'
        DataBinding.FieldName = 'BusinessFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        HeaderAlignmentHorz = taCenter
        Width = 285
      end
    end
    object tvProjectLog: TcxGridDBTableView
      OnDblClick = tvProjectLogDblClick
      OnMouseDown = tvProjectLogMouseDown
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
      OnEditing = tvProjectLogEditing
      DataController.DataSource = dsProductionBidLog
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvProjectLogJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'bidamount'
          Column = tvProjectLogbidamount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'BidPerLF'
          Column = tvProjectLogBidPerLF
        end
        item
          Format = ',0.0;(,.0)'
          Kind = skSum
          Position = spFooter
          Column = tvProjectLogSMTaskHours
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvProjectLogCurrentBidAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectLogCurrentBidLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvProjectLogCurrentBidPricePerLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvProjectLogEstimatedProjectValue
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvProjectLogJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'bidamount'
          Column = tvProjectLogbidamount
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          FieldName = 'BidPerLF'
          Column = tvProjectLogBidPerLF
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Column = tvProjectLogSMTaskHours
        end
        item
          Format = ',0'
          Kind = skSum
        end
        item
          Format = ',0'
          Kind = skSum
        end
        item
          Format = ',0'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvProjectLogCurrentBidAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectLogCurrentBidLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvProjectLogCurrentBidPricePerLF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvProjectLogEstimatedProjectValue
        end>
      DataController.OnCompare = tvCustomersDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvCustomersCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvProjectLogCustomDrawGroupCell
      object tvProjectLogJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvProjectLogJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvProjectLogPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvProjectLogContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogProjectID: TcxGridDBColumn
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
      object tvProjectLogDesigner: TcxGridDBColumn
        DataBinding.FieldName = 'Designer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProjectLogArchitect: TcxGridDBColumn
        DataBinding.FieldName = 'Architect'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProjectLogProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvProjectLogMarketingName: TcxGridDBColumn
        Caption = 'Project MKTG Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvProjectLogContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvProjectLogJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvProjectLogJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProjectLogPCProjectType: TcxGridDBColumn
        Caption = 'Job Type'
        DataBinding.FieldName = 'PCProjectType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvProjectLogDaysInStage: TcxGridDBColumn
        Caption = 'Days In Stage'
        DataBinding.FieldName = 'DaysInProductionStage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectLogBidMerchPM: TcxGridDBColumn
        Caption = 'Bid & Merch PM'
        DataBinding.FieldName = 'BidMerchPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvProjectLogpd_pctPM: TcxGridDBColumn
        Caption = 'Order Processing PM'
        DataBinding.FieldName = 'pd_pctPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProjectLogSMTaskHours: TcxGridDBColumn
        Caption = 'Sales & Merch. Hours '
        DataBinding.FieldName = 'SMTaskHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvProjectLogBidRevision: TcxGridDBColumn
        Caption = 'Proposal #'
        DataBinding.FieldName = 'BidRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectLogCurrentBidAmount: TcxGridDBColumn
        Caption = 'Current Proposal Amount'
        DataBinding.FieldName = 'CurrentBidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvProjectLogCurrentBidLF: TcxGridDBColumn
        Caption = 'Current Proposal LF'
        DataBinding.FieldName = 'CurrentBidLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectLogCurrentBidPricePerLF: TcxGridDBColumn
        Caption = 'Current Proposal Price / LF'
        DataBinding.FieldName = 'CurrentBidPricePerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectLogAccountManager: TcxGridDBColumn
        Caption = 'Account Manager'
        DataBinding.FieldName = 'AccountManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProjectLogbidsubmitted: TcxGridDBColumn
        Caption = 'Bid Date'
        DataBinding.FieldName = 'bidsubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object tvProjectLogBidBy: TcxGridDBColumn
        Caption = 'Bid By'
        DataBinding.FieldName = 'BidBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProjectLogbidamount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'bidamount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object tvProjectLogLFbid: TcxGridDBColumn
        Caption = 'Bid LF'
        DataBinding.FieldName = 'LFbid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvProjectLogBidPerLF: TcxGridDBColumn
        Caption = 'Bid Price/LF'
        DataBinding.FieldName = 'BidPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvProjectLogOpenPCOs: TcxGridDBColumn
        Caption = '# of Open PCOs'
        DataBinding.FieldName = 'OpenPCOs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProjectLogOpenTasks: TcxGridDBColumn
        Caption = '# of Open Tasks'
        DataBinding.FieldName = 'OpenTasks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvProjectLogStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProjectLogStage_1_Complete: TcxGridDBColumn
        Caption = 'Stage 1 Complete'
        DataBinding.FieldName = 'Stage_1_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvProjectLogStage_2_Complete: TcxGridDBColumn
        Caption = 'Stage 2 Complete'
        DataBinding.FieldName = 'Stage_2_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvProjectLogStage_3_Complete: TcxGridDBColumn
        Caption = 'Stage 3 Complete'
        DataBinding.FieldName = 'Stage_3_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvProjectLogStage_4_Complete: TcxGridDBColumn
        Caption = 'Stage 4 Complete'
        DataBinding.FieldName = 'Stage_4_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvProjectLogStage_5_Complete: TcxGridDBColumn
        Caption = 'Stage 5 Complete'
        DataBinding.FieldName = 'Stage_5_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvProjectLogStage_6_Complete: TcxGridDBColumn
        Caption = 'Stage 6 Complete'
        DataBinding.FieldName = 'Stage_6_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvProjectLogJobsAssignedCount: TcxGridDBColumn
        Caption = '# of Jobs Assigned'
        DataBinding.FieldName = 'JobsAssignedCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvProjectLogJobsNotShippedCount: TcxGridDBColumn
        Caption = '# of Jobs Not Shipped'
        DataBinding.FieldName = 'JobsNotShippedCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvProjectLogNumOfPlans: TcxGridDBColumn
        Caption = '# of Plans'
        DataBinding.FieldName = 'NumOfPlans'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvProjectLogModelHomeStart: TcxGridDBColumn
        Caption = 'Model Home Start Date'
        DataBinding.FieldName = 'ModelHomeStart'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogHomeSqFtRange: TcxGridDBColumn
        Caption = 'Home Sq. Ft. Range'
        DataBinding.FieldName = 'HomeSqFtRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProjectLogSalesPriceRange: TcxGridDBColumn
        Caption = 'Est. Sales Price Range'
        DataBinding.FieldName = 'SalesPriceRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogProposalComments: TcxGridDBColumn
        Caption = 'Project Comments'
        DataBinding.FieldName = 'ProposalComments'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.MaxLength = 4000
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvProjectLogFollowUPComments: TcxGridDBColumn
        Caption = 'Follow-Up Comments'
        DataBinding.FieldName = 'FollowUpComments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvProjectLognextfollowupdate: TcxGridDBColumn
        Caption = 'Next Follow-Up'
        DataBinding.FieldName = 'nextfollowupdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvProjectLognextfollowupdateStylesGetContentStyle
        Width = 75
      end
      object tvProjectLogLinkToMeasure: TcxGridDBColumn
        Caption = 'Link To Measure'
        DataBinding.FieldName = 'LinkToMeasure'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvProjectLogProposalSalesInitial: TcxGridDBColumn
        Caption = 'Project Sales Initial'
        DataBinding.FieldName = 'ProposalSalesInitial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectLogJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvProjectLogGarageLocation: TcxGridDBColumn
        Caption = 'Garage Location'
        DataBinding.FieldName = 'GarageLocation'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogCabOptionsVersion: TcxGridDBColumn
        Caption = 'Cab Options Version'
        DataBinding.FieldName = 'CabOptionsVersion'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogAppSinkCTVersion: TcxGridDBColumn
        Caption = 'App, Sink, CT Version'
        DataBinding.FieldName = 'AppSinkCTVersion'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogCustomerProjectViability: TcxGridDBColumn
        Caption = 'Customer Project Viability'
        DataBinding.FieldName = 'CustomerProjectViability'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogLFAnalyticsTakeoffs: TcxGridDBColumn
        Caption = 'LF Analytics Takeoffs'
        DataBinding.FieldName = 'LFAnalyticsTakeoffs'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogDesignSuggestions: TcxGridDBColumn
        Caption = 'Design Suggestions'
        DataBinding.FieldName = 'DesignSuggestions'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogMerchandisingOpportunities: TcxGridDBColumn
        Caption = 'Merchandising Opportunities'
        DataBinding.FieldName = 'MerchandisingOpportunities'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogQualifyStageCompleteDate: TcxGridDBColumn
        Caption = '1 - Qualify Stage Complete Date'
        DataBinding.FieldName = 'QualifyStageCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogQualifyStageCompleteBy: TcxGridDBColumn
        Caption = '1 - Qualify Stage Complete By'
        DataBinding.FieldName = 'QualifyStageCompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvProjectLogReviseProposal: TcxGridDBColumn
        Caption = 'Revise Proposal'
        DataBinding.FieldName = 'ReviseProposal'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogBaseHouseDrawings: TcxGridDBColumn
        Caption = 'Base House Drawings'
        DataBinding.FieldName = 'BaseHouseDrawings'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogPreliminaryOptionPricing: TcxGridDBColumn
        Caption = 'Preliminary Option Pricing'
        DataBinding.FieldName = 'PreliminaryOptionPricing'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogLetterOfIntent: TcxGridDBColumn
        Caption = 'Letter Of Intent'
        DataBinding.FieldName = 'LetterOfIntent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogBidStageCompleteDate: TcxGridDBColumn
        Caption = '2 - Bid Stage Complete Date'
        DataBinding.FieldName = 'BidStageCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogBidStageCompleteBy: TcxGridDBColumn
        Caption = '2 - Bid Stage Complete By'
        DataBinding.FieldName = 'BidStageCompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvProjectLogApprovedBaseDrawings: TcxGridDBColumn
        Caption = 'Approved Base Drawings'
        DataBinding.FieldName = 'ApprovedBaseDrawings'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogSignContract: TcxGridDBColumn
        Caption = 'Sign Contract'
        DataBinding.FieldName = 'SignContract'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogLoadLotsintoPCTToday: TcxGridDBColumn
        Caption = 'Load Lots into PCTToday'
        DataBinding.FieldName = 'LoadLotsintoPCTToday'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogSpecifyOptionProgram: TcxGridDBColumn
        Caption = 'Specify Option Program'
        DataBinding.FieldName = 'SpecifyOptionProgram'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogMerchandisingDrawings: TcxGridDBColumn
        Caption = 'Merchandising Drawings'
        DataBinding.FieldName = 'MerchandisingDrawings'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogSoldStageCompleteDate: TcxGridDBColumn
        Caption = '3 - Sold Stage Complete Date'
        DataBinding.FieldName = 'SoldStageCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogSoldStageCompleteBy: TcxGridDBColumn
        Caption = '3 - Sold Stage Complete By'
        DataBinding.FieldName = 'SoldStageCompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvProjectLogLotsSpecificDrawings: TcxGridDBColumn
        Caption = 'Lots Specific Drawings'
        DataBinding.FieldName = 'LotsSpecificDrawings'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogModelFrameWalkArchitecturalUpdates: TcxGridDBColumn
        Caption = 'Model Frame Walk Architectural Updates'
        DataBinding.FieldName = 'ModelFrameWalkArchitecturalUpdates'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogApprovedDrawings: TcxGridDBColumn
        Caption = 'Base House Drawings'
        DataBinding.FieldName = 'ApprovedDrawings'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogApprovedPO: TcxGridDBColumn
        Caption = 'Approved PO'
        DataBinding.FieldName = 'ApprovedPO'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogModelStageCompleteDate: TcxGridDBColumn
        Caption = '4 - Model Stage Complete Date'
        DataBinding.FieldName = 'ModelStageCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogModelStageCompleteBy: TcxGridDBColumn
        Caption = '4 - Model Stage Complete By'
        DataBinding.FieldName = 'ModelStageCompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvProjectLogOptionProgramPricingNumbers: TcxGridDBColumn
        Caption = 'Option Program Pricing Numbers'
        DataBinding.FieldName = 'OptionProgramPricingNumbers'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogFinalDrawings: TcxGridDBColumn
        Caption = 'Final Drawings'
        DataBinding.FieldName = 'FinalDrawings'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogASCProgram: TcxGridDBColumn
        Caption = 'ASC Program'
        DataBinding.FieldName = 'ASCProgram'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogOptionProgramSelectors: TcxGridDBColumn
        Caption = 'Option Program Selectors'
        DataBinding.FieldName = 'OptionProgramSelectors'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogCabFiles: TcxGridDBColumn
        Caption = 'Cab Files'
        DataBinding.FieldName = 'CabFiles'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogHandoffMeetingtoBackEnd: TcxGridDBColumn
        Caption = 'Handoff Meeting to BackEnd'
        DataBinding.FieldName = 'HandoffMeetingtoBackEnd'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogFinalMercStageCompleteDate: TcxGridDBColumn
        Caption = '5 - Final Merc Stage Complete Date'
        DataBinding.FieldName = 'FinalMercStageCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogFinalMercStageCompleteBy: TcxGridDBColumn
        Caption = '5 - Final Merc Stage Complete By'
        DataBinding.FieldName = 'FinalMercStageCompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvProjectLogLoadLotReleasesintoPCT: TcxGridDBColumn
        Caption = 'Load Lot Releases into PCT'
        DataBinding.FieldName = 'LoadLotReleasesintoPCT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogProjectFrameWalkArchitecturalUpdates: TcxGridDBColumn
        Caption = 'Project Frame Walk Architectural Updates'
        DataBinding.FieldName = 'ProjectFrameWalkArchitecturalUpdates'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogMerchandisingChanges: TcxGridDBColumn
        Caption = 'Merchandising Changes'
        DataBinding.FieldName = 'MerchandisingChanges'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogPhasePricingUpdates: TcxGridDBColumn
        Caption = 'Phase Pricing Updates'
        DataBinding.FieldName = 'PhasePricingUpdates'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogDrawingRevisions: TcxGridDBColumn
        Caption = 'Drawing Revisions'
        DataBinding.FieldName = 'DrawingRevisions'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogProjectStageCompleteDate: TcxGridDBColumn
        Caption = '6 - Project Stage Complete Date'
        DataBinding.FieldName = 'ProjectStageCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogProjectStageCompleteBy: TcxGridDBColumn
        Caption = '6 - Project Stage Complete By'
        DataBinding.FieldName = 'ProjectStageCompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvProjectLogloggedin: TcxGridDBColumn
        Caption = 'Loggin Date'
        DataBinding.FieldName = 'loggedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvProjectLogProjectCompleteDate: TcxGridDBColumn
        Caption = 'Project Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvProjectLogApprovedSales: TcxGridDBColumn
        Caption = 'Sold Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvProjectLogBidSentDate: TcxGridDBColumn
        Caption = 'Bid Sent Date'
        DataBinding.FieldName = 'biddate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvProjectLogNumber_Of_Units: TcxGridDBColumn
        Caption = '# of Units'
        DataBinding.FieldName = 'Number_Of_Units'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvProjectLogProjectType: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'ProjectType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvProjectLogEstimatedProjectValue: TcxGridDBColumn
        Caption = 'Est. Project Value'
        DataBinding.FieldName = 'EstimatedProjectValue'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvProjectLogSalesProbability: TcxGridDBColumn
        Caption = 'Sales Probability'
        DataBinding.FieldName = 'SalesProbability'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProjectLogUpgradesProgram: TcxGridDBColumn
        Caption = 'Upgrades Program'
        DataBinding.FieldName = 'UpgradesProgram'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvProjectLogFoundationStartDate: TcxGridDBColumn
        Caption = 'Foundation Start Date'
        DataBinding.FieldName = 'FoundationStartDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvProjectLogOfferred: TcxGridDBColumn
        Caption = 'Service Offered'
        DataBinding.FieldName = 'Offered'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProjectLogbidresultdate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'bidresultdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvProjectLogClosed_By: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'Closed_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProjectLogClosedReason: TcxGridDBColumn
        Caption = 'Closed Reason'
        DataBinding.FieldName = 'ClosedReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvProjectLogAwardedTo: TcxGridDBColumn
        Caption = 'Awarded To'
        DataBinding.FieldName = 'AwardedTo'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
    end
    object tvSelectionsProcess: TcxGridDBTableView
      OnDblClick = tvSelectionsProcessDblClick
      OnMouseDown = tvSelectionsProcessMouseDown
      FilterBox.Visible = fvAlways
      OnEditing = tvSelectionsProcessEditing
      DataController.DataSource = dsSelections
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSelectionsProcessJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSelectionsProcessCurrentAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSelectionsProcesspd_CabinetUpgradeQuote
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSelectionsProcessFinalized_Sales_Amount_Gross
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSelectionsProcessPOAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSelectionsProcessCurrentAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSelectionsProcessTotalContractAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSelectionsProcessJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSelectionsProcessCurrentAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSelectionsProcesspd_CabinetUpgradeQuote
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSelectionsProcessFinalized_Sales_Amount_Gross
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSelectionsProcessPOAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSelectionsProcessCurrentAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSelectionsProcessTotalContractAmount
        end>
      DataController.OnCompare = tvCustomersDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvCustomersCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvSelectionsProcessCustomDrawGroupCell
      object tvSelectionsProcessJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsProcessJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsProcessPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSelectionsProcessContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSelectionsProcessJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSelectionsProcessStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSelectionsProcessSuitePOBox: TcxGridDBColumn
        Caption = 'Suite/PO Box'
        DataBinding.FieldName = 'SuitePOBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsProcessJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSelectionsProcessState: TcxGridDBColumn
        DataBinding.FieldName = 'State'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSelectionsProcessZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSelectionsProcessProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSelectionsProcessMarketingName: TcxGridDBColumn
        Caption = 'Project Mktg Name'
        DataBinding.FieldName = 'MarketingName'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSelectionsProcessOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 110
      end
      object tvSelectionsProcessOrderProcessingPM: TcxGridDBColumn
        Caption = 'Order Processing PM'
        DataBinding.FieldName = 'OrderProcessingPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSelectionsProcessPCONumberStatus: TcxGridDBColumn
        Caption = 'PCO # / Status'
        DataBinding.FieldName = 'PCONumberStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSelectionsProcessPCONumberStylesGetContentStyle
        Width = 95
      end
      object tvSelectionsProcessPCONumber: TcxGridDBColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsProcessLateChangeStatus: TcxGridDBColumn
        Caption = 'Late Change Status '
        DataBinding.FieldName = 'LateChangeStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSelectionsProcessElevation: TcxGridDBColumn
        DataBinding.FieldName = 'Elevation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessUnitType: TcxGridDBColumn
        Caption = 'Unit Type'
        DataBinding.FieldName = 'UnitType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSelectionsProcessBuildSequence: TcxGridDBColumn
        Caption = 'Build Seq.'
        DataBinding.FieldName = 'BuildSequence'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSelectionsProcessCustomerName: TcxGridDBColumn
        Caption = 'Customer Name'
        DataBinding.FieldName = 'CustomerName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSelectionsProcesspd_ContractedDate: TcxGridDBColumn
        Caption = 'Contracted Date'
        DataBinding.FieldName = 'pd_ContractedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessPCTDesigner: TcxGridDBColumn
        Caption = 'PCT Designer'
        DataBinding.FieldName = 'PCTDesigner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsProcessBuildingNumber: TcxGridDBColumn
        Caption = 'Building #'
        DataBinding.FieldName = 'BuildingNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsProcesspd_Release: TcxGridDBColumn
        Caption = 'Release'
        DataBinding.FieldName = 'pd_Release'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsProcessLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsProcessSpecHome: TcxGridDBColumn
        Caption = 'Lot Status'
        DataBinding.FieldName = 'SpecHome'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsProcessClosingReportStatus: TcxGridDBColumn
        Caption = 'Closing Report Status'
        DataBinding.FieldName = 'ClosingReportStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSelectionsProcessClosingReportNotes: TcxGridDBColumn
        Caption = 'Closing Report Notes'
        DataBinding.FieldName = 'ClosingReportNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvSelectionsProcessClosingReportDate: TcxGridDBColumn
        Caption = 'Closing Report Date'
        DataBinding.FieldName = 'ClosingReportDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessDaysFromBuyerNotification: TcxGridDBColumn
        Caption = 'Days From Buyer Notification'
        DataBinding.FieldName = 'DaysFromBuyerNotification'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessPlanOverallStatus: TcxGridDBColumn
        Caption = 'Plan Overall Status'
        DataBinding.FieldName = 'PlanOverallStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSelectionsProcessPlanOverallStatusStylesGetContentStyle
        Width = 95
      end
      object tvSelectionsProcessProjectPlanName: TcxGridDBColumn
        Caption = 'Plan Name'
        DataBinding.FieldName = 'ProjectPlanName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessArchitecturalLayout: TcxGridDBColumn
        Caption = 'Arc. Layout'
        DataBinding.FieldName = 'ArchitecturalLayout'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessGarageLocation: TcxGridDBColumn
        Caption = 'Garage Loc.'
        DataBinding.FieldName = 'GarageLocation'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessMeetingRequiredBox: TcxGridDBColumn
        Caption = 'Selections Meeting Needed'
        DataBinding.FieldName = 'pd_MeetingRequiredBox'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcesspd_Specs: TcxGridDBColumn
        Caption = 'Specs'
        DataBinding.FieldName = 'pd_Specs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSelectionsProcesspd_ConstructionReleaseDate: TcxGridDBColumn
        Caption = 'Construction Release Date'
        DataBinding.FieldName = 'pd_ConstructionReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcesspd_ConstructionReleaseBy: TcxGridDBColumn
        Caption = 'Construction Release By'
        DataBinding.FieldName = 'pd_ConstructionReleaseBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcesspd_BuyerNotification: TcxGridDBColumn
        Caption = 'Customer Notification'
        DataBinding.FieldName = 'pd_BuyerNotification'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessCabinetUpgradeProposal: TcxGridDBColumn
        Caption = 'Cabinet Upgrade Proposal'
        DataBinding.FieldName = 'CabinetUpgradeProposal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcesspd_ProposalSent: TcxGridDBColumn
        Caption = 'Proposal Sent'
        DataBinding.FieldName = 'pd_ProposalSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessCustomerCutOff: TcxGridDBColumn
        Caption = 'Customer Cut-Off'
        DataBinding.FieldName = 'pd_SelectionsNeeded'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSelectionsProcessCustomerCutOffStylesGetContentStyle
        Width = 70
      end
      object tvSelectionsProcessContractorSelectionsCutOff: TcxGridDBColumn
        Caption = 'Construction Cut-Off'
        DataBinding.FieldName = 'pd_ConstructionCutOffDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSelectionsProcessContractorSelectionsCutOffStylesGetContentStyle
        Width = 70
      end
      object tvSelectionsProcessDaySinceSelectionsCutOff: TcxGridDBColumn
        Caption = 'Days from Selections Cut-off'
        DataBinding.FieldName = 'DaySinceSelectionsCutOff'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcesspd_CustomerMeeting: TcxGridDBColumn
        Caption = 'Scheduled Meeting Date'
        DataBinding.FieldName = 'pd_CustomerMeeting'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessBetweenMeetingSelections: TcxGridDBColumn
        Caption = 'Between Meeting / Selections Signed'
        DataBinding.FieldName = 'BetweenMeetingSelections'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessSelectionsStage: TcxGridDBColumn
        Caption = 'Selections Stage'
        DataBinding.FieldName = 'SelectionsStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvSelectionsProcessSelectionSigned: TcxGridDBColumn
        Caption = 'Selections Signed'
        DataBinding.FieldName = 'SelectionSigned'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessBetweenSelectionsDrawings: TcxGridDBColumn
        Caption = 'Between Selections / Drawings'
        DataBinding.FieldName = 'BetweenSelectionsDrawings'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessDrawingsSigned: TcxGridDBColumn
        Caption = 'Drawings Signed'
        DataBinding.FieldName = 'DrawingsSigned'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessBetweenProposalDocs: TcxGridDBColumn
        Caption = 'Between Proposal Sent / Docs to Builder'
        DataBinding.FieldName = 'BetweenProposalDocs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessDocSentBuilder: TcxGridDBColumn
        Caption = 'Doc Sent to Builder'
        DataBinding.FieldName = 'DocSentBuilder'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessSalesPacketPM: TcxGridDBColumn
        Caption = 'Sales Packet to PM'
        DataBinding.FieldName = 'SalesPacketPM'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessSalesPacketApproved: TcxGridDBColumn
        Caption = 'Sales Packet Approved by PM'
        DataBinding.FieldName = 'SalesPacketApproved'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessSentPO: TcxGridDBColumn
        Caption = 'Sent PO and Documents'
        DataBinding.FieldName = 'SentPO'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessSelectionsComplete: TcxGridDBColumn
        Caption = 'Selections Complete'
        DataBinding.FieldName = 'SelectionsComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessSelectionsReceived: TcxGridDBColumn
        Caption = 'Selections Received'
        DataBinding.FieldName = 'SelectionsReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessAllSelectionsCompleteDate: TcxGridDBColumn
        Caption = 'All Selections Complete Date'
        DataBinding.FieldName = 'AllSelectionsCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessAllSelectionsCompleteBy: TcxGridDBColumn
        Caption = 'All Selections Complete By'
        DataBinding.FieldName = 'AllSelectionsCompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsProcessFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessFinalized_Sales_Amount_Gross: TcxGridDBColumn
        Caption = 'Gross Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount_Gross'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSelectionsProcessPOAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'POAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSelectionsProcessPOPostedComplete: TcxGridDBColumn
        Caption = 'PO Posted Complete'
        DataBinding.FieldName = 'POPostedComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessSiteReadyWeeks: TcxGridDBColumn
        Caption = 'Site Ready Weeks #'
        DataBinding.FieldName = 'SiteReadyWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 wks;(,0) wks'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessCommittedDeliveryWeek: TcxGridDBColumn
        Caption = 'Committed Delivery Week #'
        DataBinding.FieldName = 'CommittedDeliveryWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 wks;(,0) wks'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessDaysInSelectionsStage: TcxGridDBColumn
        Caption = 'Days In Selections Stage'
        DataBinding.FieldName = 'DaysInSelectionsStage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessRevisionNumber: TcxGridDBColumn
        Caption = 'Proposal Rev. #'
        DataBinding.FieldName = 'RevisionNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsProcessVersionNumber: TcxGridDBColumn
        Caption = 'Version #'
        DataBinding.FieldName = 'VersionNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsProcessRevisionStatus: TcxGridDBColumn
        Caption = 'Proposal Rev. Status'
        DataBinding.FieldName = 'RevisionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSelectionsProcessRevisionStatusStylesGetContentStyle
        Width = 70
      end
      object tvSelectionsProcessRevisionStatusDate: TcxGridDBColumn
        Caption = 'Proposal Rev. Date'
        DataBinding.FieldName = 'RevisionStatusDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSelectionsProcessCurrentAmount: TcxGridDBColumn
        Caption = 'Customer Proposal Amount'
        DataBinding.FieldName = 'UpgradeAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSelectionsProcessTotalContractAmount: TcxGridDBColumn
        Caption = 'PCT Selector Amount'
        DataBinding.FieldName = 'TotalContractAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSelectionsProcesspd_CabinetUpgradeQuote: TcxGridDBColumn
        Caption = 'Cabinet Upgrade Proposal'
        DataBinding.FieldName = 'pd_CabinetUpgradeQuote'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSelectionsProcessCabinetUpgradeSold: TcxGridDBColumn
        Caption = 'Cabinet Upgrade Sold'
        DataBinding.FieldName = 'CabinetUpgradeSold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessGreenFolderCompleted: TcxGridDBColumn
        Caption = 'Green Folder Completed'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessFinalFieldMeasure: TcxGridDBColumn
        Caption = 'Final Field Measure'
        DataBinding.FieldName = 'Final_Field_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSelectionsProcessNotes: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvSelectionsProcessJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvSelectionsProcessScheduledMeeting: TcxGridDBColumn
        Caption = 'Scheduled Meeting'
        DataBinding.FieldName = 'ScheduledMeeting'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessNextFollowUpComments: TcxGridDBColumn
        Caption = 'Next Follow-up Comments'
        DataBinding.FieldName = 'NextFollowUpComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvSelectionsProcessNextFollowUp: TcxGridDBColumn
        Caption = 'Next Follow-up'
        DataBinding.FieldName = 'NextFollowUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSelectionsProcessNextFollowUpStylesGetContentStyle
        Width = 68
      end
      object tvSelectionsProcesspd_COE: TcxGridDBColumn
        Caption = 'Estimated COE'
        DataBinding.FieldName = 'pd_COE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvSelectionsProcessSelectionsStatus: TcxGridDBColumn
        Caption = 'Selection Status'
        DataBinding.FieldName = 'SelectionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSelectionsProcessSelectionsStatusStylesGetContentStyle
        Width = 110
      end
      object tvSelectionsProcessSelectionsStageDate: TcxGridDBColumn
        Caption = 'Stage Date'
        DataBinding.FieldName = 'SelectionsStageDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSelectionsProcessStatus: TcxGridDBColumn
        Caption = 'Project Status'
        DataBinding.FieldName = 'Status'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessloggedin: TcxGridDBColumn
        Caption = 'Job Logged In Date'
        DataBinding.FieldName = 'loggedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessSalesReleaseDate: TcxGridDBColumn
        Caption = 'Sales Release Date'
        DataBinding.FieldName = 'SalesReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcesspd_CustomerApproval: TcxGridDBColumn
        Caption = 'Customer Approval Date'
        DataBinding.FieldName = 'pd_CustomerApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcesspd_SalesPacketApproved: TcxGridDBColumn
        Caption = 'Sales Packet Approved Date'
        DataBinding.FieldName = 'pd_SalesPacketApproved'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcesspd_POApproval: TcxGridDBColumn
        Caption = 'PO Approval Date'
        DataBinding.FieldName = 'pd_POApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessLateChangeRequestDate: TcxGridDBColumn
        Caption = 'Late Change Request Date'
        DataBinding.FieldName = 'LateChangeRequestDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessLateChangeCompleteDate: TcxGridDBColumn
        Caption = 'Late Change Complete Date'
        DataBinding.FieldName = 'LateChangeCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessPlanID: TcxGridDBColumn
        Caption = 'Plan ID'
        DataBinding.FieldName = 'PlanID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsProcessOptionsPricingID: TcxGridDBColumn
        Caption = 'Options Pricing ID'
        DataBinding.FieldName = 'OptionsPricingID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsProcessProjectID: TcxGridDBColumn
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
      object tvSelectionsProcessDaysCustomerCutOff: TcxGridDBColumn
        Caption = 'Days from Customer Cut-Off'
        DataBinding.FieldName = 'DaysCustomerCutOff'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSelectionsProcessCheckReceived: TcxGridDBColumn
        Caption = 'Check Received'
        DataBinding.FieldName = 'pd_CheckReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object tvFinalizePriority: TcxGridDBTableView
      OnDblClick = tvFinalizePriorityDblClick
      OnMouseDown = tvFinalizePriorityMouseDown
      FilterBox.Visible = fvAlways
      OnEditing = tvFinalizePriorityEditing
      DataController.DataSource = dsFinalizePriority
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvFinalizePriorityJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizePriorityFinalized_Sales_Amount
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizePriorityPMTaskHours
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalizePrioritySMTaskHours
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
          Column = tvFinalizePriorityTotalContractAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvFinalizePriorityJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizePriorityFinalized_Sales_Amount
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Column = tvFinalizePriorityPMTaskHours
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Column = tvFinalizePrioritySMTaskHours
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalizePriorityTotalContractAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end>
      DataController.OnCompare = tvCustomersDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvCustomersCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvFinalizePriorityCustomDrawGroupCell
      object tvFinalizePriorityID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFinalizePriorityJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFinalizePriorityPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvFinalizePrioritypd_pctPM: TcxGridDBColumn
        Caption = 'Order Processing PM'
        DataBinding.FieldName = 'pd_pctPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizePriorityPMTaskHours: TcxGridDBColumn
        Caption = 'PM Task Hours'
        DataBinding.FieldName = 'PMTaskHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFinalizePriorityContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvFinalizePriorityProjectID: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFinalizePriorityProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvFinalizePriorityManagedSelfManaged: TcxGridDBColumn
        Caption = 'Managed / Self Managed'
        DataBinding.FieldName = 'ManagedSelfManaged'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvFinalizePriorityMarketingName: TcxGridDBColumn
        Caption = 'Project MKTG Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvFinalizePriorityOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvFinalizePriorityLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvFinalizePriorityProjectPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvFinalizePrioritypd_Release: TcxGridDBColumn
        Caption = 'Release'
        DataBinding.FieldName = 'pd_Release'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvFinalizePriorityBuildingNumber: TcxGridDBColumn
        Caption = 'Building #'
        DataBinding.FieldName = 'BuildingNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFinalizePriorityPlanOverallStatus: TcxGridDBColumn
        Caption = 'Plan Overall Status'
        DataBinding.FieldName = 'PlanOverallStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSelectionsProcessPlanOverallStatusStylesGetContentStyle
        Width = 90
      end
      object tvFinalizePrioritypd_Plan: TcxGridDBColumn
        Caption = 'Plan (Old)'
        DataBinding.FieldName = 'pd_Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvFinalizePriorityProjectPlanName: TcxGridDBColumn
        Caption = 'Plan Name'
        DataBinding.FieldName = 'ProjectPlanName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvFinalizePrioritySpecHome: TcxGridDBColumn
        Caption = 'Lot Status'
        DataBinding.FieldName = 'SpecHome'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFinalizePriorityLayout: TcxGridDBColumn
        Caption = 'Arc. Layout'
        DataBinding.FieldName = 'ArchitecturalLayout'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFinalizePriorityMasterCabinetFile: TcxGridDBColumn
        Caption = 'Master Cabinet File Ver.'
        DataBinding.FieldName = 'MasterCabinetFileVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityGarageLocation: TcxGridDBColumn
        Caption = 'Garage Loc.'
        DataBinding.FieldName = 'GarageLocation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFinalizePriorityPCONumberStatus: TcxGridDBColumn
        Caption = 'PCO # / Status'
        DataBinding.FieldName = 'PCONumberStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryStatusPCONumberStylesGetContentStyle
        Width = 95
      end
      object tvFinalizePriorityPCONumber: TcxGridDBColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFinalizePrioritypd_Priority: TcxGridDBColumn
        Caption = 'Priority'
        DataBinding.FieldName = 'pd_Priority'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityLateChangeStatus: TcxGridDBColumn
        Caption = 'Late Change Status'
        DataBinding.FieldName = 'LateChangeStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvFinalizePriorityLateChangeStatusStylesGetContentStyle
        Width = 70
      end
      object tvFinalizePriorityLateChangeRequestDate: TcxGridDBColumn
        Caption = 'Late Change Request Date'
        DataBinding.FieldName = 'LateChangeRequestDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvFinalizePriorityLateChangeComments: TcxGridDBColumn
        Caption = 'Late Change Request Comments'
        DataBinding.FieldName = 'LateChangeComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 250
      end
      object tvFinalizePriorityActionTakenDate: TcxGridDBColumn
        Caption = 'Late Change Action Taken Date'
        DataBinding.FieldName = 'ActionTakenDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvFinalizePriorityActionTakenComments: TcxGridDBColumn
        Caption = 'Late Request Action Taken Comments'
        DataBinding.FieldName = 'ActionTakenComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 250
      end
      object tvFinalizePriorityLateChangeCompleteDate: TcxGridDBColumn
        Caption = 'Late Change Complete Date'
        DataBinding.FieldName = 'LateChangeCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvFinalizePriorityLateChangeCompleteComments: TcxGridDBColumn
        Caption = 'Late Change Complete Comments'
        DataBinding.FieldName = 'LateChangeCompleteComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 250
      end
      object tvFinalizePriorityLateChangeCategory: TcxGridDBColumn
        Caption = 'Late Change Category'
        DataBinding.FieldName = 'LateChangeCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFinalizePriorityFieldMeasureBooks: TcxGridDBColumn
        Caption = 'Field Measure Books Rev.'
        DataBinding.FieldName = 'FieldMeasureBooksRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityApprovedDrawings: TcxGridDBColumn
        Caption = 'Base House Drawings Ver.'
        DataBinding.FieldName = 'ApprovedDrawingsVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePrioritySelector: TcxGridDBColumn
        Caption = 'Selector Rev.'
        DataBinding.FieldName = 'SelectorRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityBillingSheet: TcxGridDBColumn
        Caption = 'Billing Sheet Rev.'
        DataBinding.FieldName = 'BillingSheetRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityMasterContract: TcxGridDBColumn
        Caption = 'Master Contract Rev.'
        DataBinding.FieldName = 'MasterContractRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityAppliancePlumbingCounters: TcxGridDBColumn
        Caption = 'Appliance Plumbing Counters Rev.'
        DataBinding.FieldName = 'AppliancePlumbingCountersRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityPCOCompleteDate: TcxGridDBColumn
        Caption = 'PCO Complete Date'
        DataBinding.FieldName = 'PCOCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalizePriorityStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'FinalizedStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 95
      end
      object tvFinalizePriorityDaysInFinalizedStage: TcxGridDBColumn
        Caption = 'Days In Stage'
        DataBinding.FieldName = 'DaysInFinalizedStage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFinalizePriorityVersionOld: TcxGridDBColumn
        Caption = 'Contract Amendment # (Old)'
        DataBinding.FieldName = 'VersionOld'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFinalizePrioritySMTaskHours: TcxGridDBColumn
        Caption = 'Sales & Merch. Hours'
        DataBinding.FieldName = 'SMTaskHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFinalizePriorityTotalTaskHours: TcxGridDBColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'TotalTaskHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFinalizePrioritypd_pctDES: TcxGridDBColumn
        Caption = 'PCT Designer'
        DataBinding.FieldName = 'pd_pctDES'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFinalizePrioritypd_BuildSequence: TcxGridDBColumn
        Caption = 'Build Seq.'
        DataBinding.FieldName = 'pd_BuildSequence'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvFinalizePriorityContractAmendmentNumber: TcxGridDBColumn
        Caption = 'Base House Contract #'
        DataBinding.FieldName = 'ContractAmendmentNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizePriorityBaseContractAmount: TcxGridDBColumn
        Caption = 'Base Contract Amount'
        DataBinding.FieldName = 'BaseHouseAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizePriorityHasStructuralOptions: TcxGridDBColumn
        Caption = 'Structural Options'
        DataBinding.FieldName = 'HasStructuralOptions'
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
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLotStatusHasStructuralOptionsStylesGetContentStyle
        Width = 65
      end
      object tvFinalizePriorityStructuralOptions: TcxGridDBColumn
        Caption = 'Structural Options Notes'
        DataBinding.FieldName = 'StructuralOptions'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvFinalizePriorityElevation: TcxGridDBColumn
        DataBinding.FieldName = 'Elevation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFinalizePriorityUnitType: TcxGridDBColumn
        Caption = 'Unit Type'
        DataBinding.FieldName = 'UnitType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizePriorityCabOptionsVersion: TcxGridDBColumn
        Caption = 'Cab. Options Ver.'
        DataBinding.FieldName = 'CabOptionsVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 110
      end
      object tvFinalizePriorityAppSinkCTVersion: TcxGridDBColumn
        Caption = 'App, Sink, CT Ver.'
        DataBinding.FieldName = 'AppSinkCTVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 110
      end
      object tvFinalizePriorityJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFinalizePriorityStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFinalizePriorityStreetName: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFinalizePrioritySuitePOBox: TcxGridDBColumn
        Caption = 'Suite/PO Box'
        DataBinding.FieldName = 'SuitePOBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFinalizePriorityCity: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvFinalizePriorityState: TcxGridDBColumn
        DataBinding.FieldName = 'State'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvFinalizePriorityZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvFinalizePriorityOpenTasks: TcxGridDBColumn
        Caption = '# of Open Tasks'
        DataBinding.FieldName = 'OpenTasks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvFinalizePriorityOpenTaskHours: TcxGridDBColumn
        Caption = 'Open Task Hours'
        DataBinding.FieldName = 'OpenTaskHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 Hrs;(,0.0 Hrs)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvFinalizePriorityCalcScheduledFieldMeasure: TcxGridDBColumn
        Caption = 'Calculated Field Measure'
        DataBinding.FieldName = 'CalcScheduledFieldMeasure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalizePriorityDaysBetweenCalcScheduledFieldMeasure: TcxGridDBColumn
        Caption = 'Days Between Calc Field Measure and Scheduled for Field Measure'
        DataBinding.FieldName = 'DaysBetweenCalcScheduledFieldMeasure'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0); '
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizePriorityScheduled_For_Measure: TcxGridDBColumn
        Caption = 'Scheduled For Measure'
        DataBinding.FieldName = 'Scheduled_For_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePrioritypd_SelectionsStage: TcxGridDBColumn
        Caption = 'Selections Stage'
        DataBinding.FieldName = 'pd_SelectionsStage'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvFinalizePrioritypd_CabinetSelections: TcxGridDBColumn
        Caption = 'Order Complete By'
        DataBinding.FieldName = 'pd_CabinetSelections'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePrioritypd_BuyerNotification: TcxGridDBColumn
        Caption = 'Buyer Notification'
        DataBinding.FieldName = 'pd_BuyerNotification'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePrioritypd_SelectionsAuth: TcxGridDBColumn
        Caption = 'Selections Signed'
        DataBinding.FieldName = 'pd_SelectionsAuth'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePrioritypd_PreEng: TcxGridDBColumn
        Caption = 'Pre Engineer'
        DataBinding.FieldName = 'pd_PreEng'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'FirstName'
        Properties.ListColumns = <
          item
            FieldName = 'FirstName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmProdSchedule.dsPreEng
        Properties.OnInitPopup = tvFinalizePrioritypd_PreEngPropertiesInitPopup
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizePriorityFinal_Field_Measure: TcxGridDBColumn
        Caption = 'Final Field Measure'
        DataBinding.FieldName = 'Final_Field_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePrioritySiteIssuesSentDate: TcxGridDBColumn
        Caption = 'Site Concerns Sent'
        DataBinding.FieldName = 'Site_Issues_Sent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvFinalizePrioritySite_Issues_SentStylesGetContentStyle
        Width = 65
      end
      object tvFinalizePrioritySiteIssuesSentBy: TcxGridDBColumn
        Caption = 'Site Concerns Sent By'
        DataBinding.FieldName = 'Site_Issues_Sent_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityNoSiteIssuesDate: TcxGridDBColumn
        Caption = 'No Site Concerns Date'
        DataBinding.FieldName = 'NoSiteIssuesDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvFinalizePriorityNoSiteIssuesBy: TcxGridDBColumn
        Caption = 'No Site Concerns By'
        DataBinding.FieldName = 'NoSiteIssuesBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePrioritySiteConcernsComplete: TcxGridDBColumn
        Caption = 'Site Concerns Complete'
        DataBinding.FieldName = 'SiteConcernsComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalizePrioritySiteConcernsApprovedDate: TcxGridDBColumn
        Caption = 'Site Concerns Approved Date'
        DataBinding.FieldName = 'SiteConcernsApprovedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvFinalizePrioritySiteConcernsApprovedBy: TcxGridDBColumn
        Caption = 'Site Concerns Approved By'
        DataBinding.FieldName = 'SiteConcernsApprovedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityFieldMeasureRequired: TcxGridDBColumn
        Caption = 'Field Measure Required'
        DataBinding.FieldName = 'FieldMeasureRequired'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityRoleJobSuper: TcxGridDBColumn
        Caption = 'Job Super'
        DataBinding.FieldName = 'Role_JobSuper'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.DropDownWidth = 120
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsAllContacts
        Properties.OnCloseUp = tvFinalizePriorityRoleJobSuperPropertiesCloseUp
        Properties.OnInitPopup = tvFinalizePriorityRoleJobSuperPropertiesInitPopup
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizePrioritySelectionsComplete: TcxGridDBColumn
        Caption = 'Selections Complete'
        DataBinding.FieldName = 'SelectionsComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalizePrioritySelectionsReceived: TcxGridDBColumn
        Caption = 'Selections Received'
        DataBinding.FieldName = 'SelectionsReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalizePriorityFinalVersionDate: TcxGridDBColumn
        Caption = 'Final Rev Date'
        DataBinding.FieldName = 'FinalVersionDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalizePriorityFinalVersionBy: TcxGridDBColumn
        Caption = 'Final Rev By'
        DataBinding.FieldName = 'FinalVersionBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFinalizePrioritypd_POApproval: TcxGridDBColumn
        Caption = 'PO Posted Complete'
        DataBinding.FieldName = 'pd_POApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityWeekFromSelectionCutOff: TcxGridDBColumn
        Caption = 'Week From Selection Cut-Off'
        DataBinding.FieldName = 'WeekFromSelectionCutOff'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 wks;(,0) wks'
        Visible = False
        OnGetDisplayText = tvDeliveryStatusWeekFromSelectionCutOffGetDisplayText
        OnGetFilterValues = tvDeliveryStatusWeekFromSelectionCutOffGetFilterValues
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryStatusWeekFromSelectionCutOffStylesGetContentStyle
        Width = 81
      end
      object tvFinalizePriorityContract_Complete: TcxGridDBColumn
        Caption = 'Contract Complete'
        DataBinding.FieldName = 'Contract_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePrioritypd_SentPODocs: TcxGridDBColumn
        Caption = 'PO Sent to Builder'
        DataBinding.FieldName = 'pd_SentPODocs'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePrioritypd_PODueDate: TcxGridDBColumn
        Caption = 'PO Due Date'
        DataBinding.FieldName = 'pd_PODueDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePrioritypd_PlannedFinalized: TcxGridDBColumn
        Caption = 'Planned GFC'
        DataBinding.FieldName = 'pd_PlannedFinalized'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Week 0'
          'Week 1'
          'Week 2'
          'Week 3'
          'Week 4'
          'Week 5'
          'Week 6')
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Completed'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityDaysBetween_GF_CDD: TcxGridDBColumn
        Caption = 'Days Between GFC & Commit'
        DataBinding.FieldName = 'DaysBetweenGFCandOriCDD'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',#'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFinalizePriorityApproved_Sales: TcxGridDBColumn
        Caption = 'Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePrioritySales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityOCIPAmount: TcxGridDBColumn
        Caption = 'OCIP Amount'
        DataBinding.FieldName = 'OCIPAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalizePriorityUpgradeAmount: TcxGridDBColumn
        Caption = 'Upgrade Amount'
        DataBinding.FieldName = 'UpgradeAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalizePriorityTotalContractAmount: TcxGridDBColumn
        Caption = 'Total Contract Amount'
        DataBinding.FieldName = 'BuilderContractAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0); '
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizePrioritypd_PricingRev: TcxGridDBColumn
        Caption = 'Cabinet Drawing'
        DataBinding.FieldName = 'pd_PricingRev'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvFinalizePriorityFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFinalizePriorityMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvFinalizePriorityMfg_StartStylesGetContentStyle
        Width = 65
      end
      object tvFinalizePrioritypd_DaysStartCommit: TcxGridDBColumn
        Caption = 'Days Between Start & Commit'
        DataBinding.FieldName = 'pd_DaysStartCommit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFinalizePrioritypd_ConstructionReleaseDate: TcxGridDBColumn
        Caption = 'Construction Release'
        DataBinding.FieldName = 'pd_ConstructionReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvFinalizePrioritypd_ConstructionReleaseBy: TcxGridDBColumn
        Caption = 'Construction Release By'
        DataBinding.FieldName = 'pd_ConstructionReleaseBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvFinalizePrioritySite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvFinalizePrioritySite_Ready_DateStylesGetContentStyle
        Width = 65
      end
      object tvFinalizePrioritySiteReadyweeks: TcxGridDBColumn
        Caption = 'Site Ready Week #'
        DataBinding.FieldName = 'SiteReadyweeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 wks;(,0) wks'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalizePriorityPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalizePrioritypd_WeeksTillComm: TcxGridDBColumn
        Caption = 'Committed Delivery Week #  '
        DataBinding.FieldName = 'BusinessWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 wks;(,0) wks'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePriorityTheRealSelectionStatus: TcxGridDBColumn
        Caption = 'Selection Status'
        DataBinding.FieldName = 'SelectionStatusNew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvFinalizePrioritySelectionStatusStylesGetContentStyle
        Width = 77
      end
      object tvFinalizePriorityPMComments: TcxGridDBColumn
        Caption = 'PM Comments'
        DataBinding.FieldName = 'PMComments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvFinalizePriorityPlannedMfgStart: TcxGridDBColumn
        Caption = 'Plan Mfg Start'
        DataBinding.FieldName = 'PlannedMfgStart'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizePrioritySiteComDelvWks: TcxGridDBColumn
        Caption = 'Wks Between Site and Committed '
        DataBinding.FieldName = 'SiteComDelvWks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 wks;-,0.0 wks'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvFinalizePrioritypd_Comments: TcxGridDBColumn
        Caption = 'Scheduling Comments'
        DataBinding.FieldName = 'pd_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvFinalizePrioritypd_SelectorRev: TcxGridDBColumn
        Caption = 'Selector Rev'
        DataBinding.FieldName = 'pd_SelectorRev'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvFinalizePrioritypd_DrawingsRev: TcxGridDBColumn
        Caption = 'Drawings Rev'
        DataBinding.FieldName = 'pd_DrawingsRev'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvFinalizePrioritypd_JobContact: TcxGridDBColumn
        Caption = 'Customer Name'
        DataBinding.FieldName = 'pd_JobContact'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFinalizePrioritypd_CustomerPricingComments: TcxGridDBColumn
        Caption = 'Selections Scheduling Notes'
        DataBinding.FieldName = 'pd_CustomerPricingComments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvFinalizePriorityServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        VisibleForCustomization = False
      end
      object tvFinalizePriorityLogInDate: TcxGridDBColumn
        Caption = 'Last Followed-Up Date'
        DataBinding.FieldName = 'LogInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFinalizePriorityNextFollowUp: TcxGridDBColumn
        Caption = 'FollowUp Date'
        DataBinding.FieldName = 'NextFollowUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFinalizePriorityLastComment: TcxGridDBColumn
        Caption = 'Comment'
        DataBinding.FieldName = 'LastComment'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvFinalizePriorityCADTool: TcxGridDBColumn
        Caption = 'CAD Tool'
        DataBinding.FieldName = 'CADTool'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvFinalizePriorityApplianceStage: TcxGridDBColumn
        Caption = 'Appliance Stage'
        DataBinding.FieldName = 'ApplianceStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvFinalizePriorityApplianceLotStatus: TcxGridDBColumn
        Caption = 'Appliance Lot Status'
        DataBinding.FieldName = 'ApplianceLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvFinalizePriorityCounterTopStage: TcxGridDBColumn
        Caption = 'Solid Surface Stage'
        DataBinding.FieldName = 'CounterTopStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvFinalizePriorityCounterTopLotStatus: TcxGridDBColumn
        Caption = 'Solid Surface Lot Status'
        DataBinding.FieldName = 'CounterTopLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvFinalizePriorityTileStage: TcxGridDBColumn
        Caption = 'Tile Stage'
        DataBinding.FieldName = 'TileStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvFinalizePriorityTileLotStatus: TcxGridDBColumn
        Caption = 'Tile Lot Status'
        DataBinding.FieldName = 'TileLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvFinalizePriorityWoodStage: TcxGridDBColumn
        Caption = 'Wood Stage'
        DataBinding.FieldName = 'WoodStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvFinalizePriorityWoodLotStatus: TcxGridDBColumn
        Caption = 'Wood Lot Status'
        DataBinding.FieldName = 'WoodLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvFinalizePriorityCarpetStage: TcxGridDBColumn
        Caption = 'Carpet Stage'
        DataBinding.FieldName = 'CarpetStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvFinalizePriorityCarpetLotStatus: TcxGridDBColumn
        Caption = 'Carpet Lot Status'
        DataBinding.FieldName = 'CarpetLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvFinalizePriorityWindowStage: TcxGridDBColumn
        Caption = 'Window Stage'
        DataBinding.FieldName = 'WindowStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvFinalizePriorityWindowLotStatus: TcxGridDBColumn
        Caption = 'Window Lot Status'
        DataBinding.FieldName = 'WindowLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvFinalizePriorityContractAddendumID: TcxGridDBColumn
        Caption = 'Base House Contract ID'
        DataBinding.FieldName = 'ContractAddendumID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvFinalizePriorityCabinetJobDescription: TcxGridDBColumn
        Caption = 'Cabinet Job Description'
        DataBinding.FieldName = 'CabinetJobDescription'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvFinalizePrioritypd_LinkToPDF: TcxGridDBColumn
        Caption = 'Link To PO'
        DataBinding.FieldName = 'pd_LinkToPDF'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Visible = False
        OnGetDisplayText = tvFinalizePrioritypd_LinkToPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFinalizePriorityJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        OnGetDisplayText = tvFinalizePriorityJobFolderLinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
    end
    object tvDeliveryStatus: TcxGridDBTableView
      OnMouseDown = tvDeliveryStatusMouseDown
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
      OnCellDblClick = tvDeliveryStatusCellDblClick
      OnEditing = tvDeliveryStatusEditing
      OnEditKeyDown = tvDeliveryStatusEditKeyDown
      OnGetCellHeight = tvDeliveryStatusGetCellHeight
      OnInitEditValue = tvDeliveryStatusInitEditValue
      DataController.DataSource = dsDeliveryStatus
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvDeliveryStatusJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDeliveryStatusFinalized_Sales_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvDeliveryStatusJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDeliveryStatusFinalized_Sales_Amount
        end>
      DataController.OnCompare = tvCustomersDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvCustomersCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvDeliveryStatusCustomDrawGroupCell
      object tvDeliveryStatusID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusDeliveryStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'DeliveryStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 5
        SortOrder = soDescending
        Width = 135
      end
      object tvDeliveryStatusDaysInDeliveryStage: TcxGridDBColumn
        Caption = 'Days In Delivery Stage'
        DataBinding.FieldName = 'DaysInDeliveryStage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDeliveryStatusJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvDeliveryStatusSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvDeliveryStatusRoleJobSuper: TcxGridDBColumn
        Caption = 'Job Super'
        DataBinding.FieldName = 'Role_JobSuper'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.DropDownWidth = 150
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsAllContacts
        Properties.OnCloseUp = tvDeliveryStatusRoleJobSuperPropertiesCloseUp
        Properties.OnInitPopup = tvDeliveryStatusRoleJobSuperPropertiesInitPopup
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDeliveryStatuspd_pctPM: TcxGridDBColumn
        Caption = 'Order Processsing PM'
        DataBinding.FieldName = 'pd_pctPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvDeliveryStatusContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDeliveryStatusContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDeliveryStatusProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 4
        SortOrder = soAscending
        Width = 110
      end
      object tvDeliveryStatusMarketingName: TcxGridDBColumn
        Caption = 'Project MKGT Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvDeliveryStatusBuildingNumber: TcxGridDBColumn
        Caption = 'Building #'
        DataBinding.FieldName = 'BuildingNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDeliveryStatusLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object tvDeliveryStatusPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvDeliveryStatuspd_BuildSequence: TcxGridDBColumn
        Caption = 'Build Sequence'
        DataBinding.FieldName = 'pd_BuildSequence'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDeliveryStatusVersion: TcxGridDBColumn
        Caption = 'Base House Contract #'
        DataBinding.FieldName = 'Version'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvDeliveryStatusVersionOld: TcxGridDBColumn
        Caption = 'Contract Amendment # (Old)'
        DataBinding.FieldName = 'VersionOld'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDeliveryStatusBaseContractAmount: TcxGridDBColumn
        Caption = 'Base Contract Amount'
        DataBinding.FieldName = 'BaseHouseAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvDeliveryStatusBuilderContractAmount: TcxGridDBColumn
        Caption = 'Total Contract Amount'
        DataBinding.FieldName = 'BuilderContractAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvDeliveryStatusHasStructuralOptions: TcxGridDBColumn
        Caption = 'Structural Options'
        DataBinding.FieldName = 'HasStructuralOptions'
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
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLotStatusHasStructuralOptionsStylesGetContentStyle
        Width = 65
      end
      object tvDeliveryStatusStructuralOptions: TcxGridDBColumn
        Caption = 'Structural Options Notes'
        DataBinding.FieldName = 'StructuralOptions'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvDeliveryStatusOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 3
        SortOrder = soAscending
        Width = 105
      end
      object tvDeliveryStatuspd_Release: TcxGridDBColumn
        Caption = 'Release'
        DataBinding.FieldName = 'pd_Release'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 67
      end
      object tvDeliveryStatusProjectedReleaseDate: TcxGridDBColumn
        Caption = 'Projected Release Date'
        DataBinding.FieldName = 'ProjectedReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvDeliveryStatuspd_ConstructionReleaseDate: TcxGridDBColumn
        Caption = 'Construction Release'
        DataBinding.FieldName = 'pd_ConstructionReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvDeliveryStatuspd_ConstructionReleaseBy: TcxGridDBColumn
        Caption = 'Construction Release By'
        DataBinding.FieldName = 'pd_ConstructionReleaseBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvDeliveryStatuspd_Plan: TcxGridDBColumn
        Caption = 'Plan (Old)'
        DataBinding.FieldName = 'pd_Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvDeliveryStatusPlanName: TcxGridDBColumn
        Caption = 'Plan Name'
        DataBinding.FieldName = 'ProjectPlanName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvDeliveryStatusPCONumberStatus: TcxGridDBColumn
        Caption = 'PCO # / Status'
        DataBinding.FieldName = 'PCONumberStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryStatusPCONumberStylesGetContentStyle
        Width = 95
      end
      object tvDeliveryStatusPCONumber: TcxGridDBColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDeliveryStatusPlanOverallStatus: TcxGridDBColumn
        Caption = 'Plan Overall Status'
        DataBinding.FieldName = 'PlanOverallStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvDeliveryStatusFieldMeasureBooks: TcxGridDBColumn
        Caption = 'Field Measure Books Rev.'
        DataBinding.FieldName = 'FieldMeasureBooksRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusApprovedDrawings: TcxGridDBColumn
        Caption = 'Base House Drawings Ver.'
        DataBinding.FieldName = 'ApprovedDrawingsVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusSelector: TcxGridDBColumn
        Caption = 'Selector Rev.'
        DataBinding.FieldName = 'SelectorRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusBillingSheet: TcxGridDBColumn
        Caption = 'Billing Sheet Rev.'
        DataBinding.FieldName = 'BillingSheetRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusMasterCabinetFile: TcxGridDBColumn
        Caption = 'Master Cabinet File Ver.'
        DataBinding.FieldName = 'MasterCabinetFileVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusMasterContract: TcxGridDBColumn
        Caption = 'Master Contract Rev.'
        DataBinding.FieldName = 'MasterContractRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusAppliancePlumbingCounters: TcxGridDBColumn
        Caption = 'Appliance Plumbing Counters Rev.'
        DataBinding.FieldName = 'AppliancePlumbingCountersRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusLateChangeStatus: TcxGridDBColumn
        Caption = 'Late Change Status'
        DataBinding.FieldName = 'LateChangeStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvFinalizePriorityLateChangeStatusStylesGetContentStyle
        Width = 75
      end
      object tvDeliveryStatusPCOCompleteDate: TcxGridDBColumn
        Caption = 'PCO Complete Date'
        DataBinding.FieldName = 'PCOCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeliveryStatusElevation: TcxGridDBColumn
        DataBinding.FieldName = 'Elevation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDeliveryStatusLayout: TcxGridDBColumn
        Caption = 'Arc. Layout'
        DataBinding.FieldName = 'ArchitecturalLayout'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvDeliveryStatusGarageLocation: TcxGridDBColumn
        Caption = 'Garage Loc.'
        DataBinding.FieldName = 'GarageLocation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvDeliveryStatusUnitName: TcxGridDBColumn
        Caption = 'Unit Name'
        DataBinding.FieldName = 'UnitType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatusCabOptionsVersion: TcxGridDBColumn
        Caption = 'Cab Options Ver.'
        DataBinding.FieldName = 'CabOptionsVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 110
      end
      object tvDeliveryStatusAppSinkCTVersion: TcxGridDBColumn
        Caption = 'App, Sink, CT Ver'
        DataBinding.FieldName = 'AppSinkCTVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 110
      end
      object tvDeliveryStatusJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDeliveryStatusStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDeliveryStatusStreetName: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDeliveryStatusSuitePOBox: TcxGridDBColumn
        Caption = 'Suite/PO Box'
        DataBinding.FieldName = 'SuitePOBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDeliveryStatusCity: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvDeliveryStatusState: TcxGridDBColumn
        DataBinding.FieldName = 'State'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvDeliveryStatusZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvDeliveryStatusLot_Status: TcxGridDBColumn
        Caption = 'Lot Status'
        DataBinding.FieldName = 'SpecHome'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvDeliveryStatusJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDeliveryStatusJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDeliveryStatuspd_JobContact: TcxGridDBColumn
        Caption = 'Customer Name'
        DataBinding.FieldName = 'pd_JobContact'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDeliveryStatuspd_BuyerNotification: TcxGridDBColumn
        Caption = 'Buyer Notification'
        DataBinding.FieldName = 'pd_BuyerNotification'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatuspd_SelectionsNeeded: TcxGridDBColumn
        Caption = 'Customer Selections Cut-Off'
        DataBinding.FieldName = 'pd_SelectionsNeeded'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatuspd_ProposalSent: TcxGridDBColumn
        Caption = 'Proposal Sent'
        DataBinding.FieldName = 'pd_ProposalSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatuspd_SelectionsAuth: TcxGridDBColumn
        Caption = 'Selections Signed'
        DataBinding.FieldName = 'pd_SelectionsAuth'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatuspd_DrawingsAuth: TcxGridDBColumn
        Caption = 'Drawings Signed'
        DataBinding.FieldName = 'pd_DrawingsAuth'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatuspd_ApprovedSelSent: TcxGridDBColumn
        Caption = 'Buyer Signed Exhibit B'
        DataBinding.FieldName = 'pd_ApprovedSelSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatuspd_PricingRev: TcxGridDBColumn
        Caption = 'Cabinet Drawing'
        DataBinding.FieldName = 'pd_PricingRev'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvDeliveryStatusDaysBetweenCalcScheduledFieldMeasure: TcxGridDBColumn
        Caption = 'Days Between Calc Field Measure and Scheduled for Field Measure'
        DataBinding.FieldName = 'DaysBetweenCalcScheduledFieldMeasure'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatusCalcScheduledFieldMeasure: TcxGridDBColumn
        Caption = 'Calculated Field Measure'
        DataBinding.FieldName = 'CalcScheduledFieldMeasure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeliveryStatusScheduled_For_Measure: TcxGridDBColumn
        Caption = 'Scheduled For Measure'
        DataBinding.FieldName = 'Scheduled_For_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvDeliveryStatusFinal_Field_Measure: TcxGridDBColumn
        Caption = 'Final Field Measure'
        DataBinding.FieldName = 'Final_Field_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryStatusFinal_Field_MeasureStylesGetContentStyle
        Width = 80
      end
      object tvDeliveryStatusFieldMeasureWeeks: TcxGridDBColumn
        Caption = 'Field Measure Weeks'
        DataBinding.FieldName = 'FieldMeasureWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Completed'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatusLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDeliveryStatusSelectionCutOffWeeks: TcxGridDBColumn
        Caption = 'Selection Cut-Off Weeks'
        DataBinding.FieldName = 'SelectionCutOffWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusCalcScheduledSelectionCutOff: TcxGridDBColumn
        Caption = 'Scheduled Selection Cut-Off'
        DataBinding.FieldName = 'CalcScheduledSelectionCutOff'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeliveryStatusWeekFromSelectionCutOff: TcxGridDBColumn
        Caption = 'Week From Selection Cut-Off'
        DataBinding.FieldName = 'WeekFromSelectionCutOff'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 wks;(,0) wks'
        Visible = False
        OnGetDisplayText = tvDeliveryStatusWeekFromSelectionCutOffGetDisplayText
        OnGetFilterValues = tvDeliveryStatusWeekFromSelectionCutOffGetFilterValues
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryStatusWeekFromSelectionCutOffStylesGetContentStyle
        Width = 75
      end
      object tvDeliveryStatusTheRealSelectionStatus: TcxGridDBColumn
        Caption = 'Selection Status'
        DataBinding.FieldName = 'SelectionStatusNew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryStatusSelectionStatusStylesGetContentStyle
        Width = 75
      end
      object tvDeliveryStatusIgnoreSelectionHold: TcxGridDBColumn
        Caption = 'Ignore Selection Hold'
        DataBinding.FieldName = 'IgnoreSelectionHold'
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
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatuspd_ConstructionStatus: TcxGridDBColumn
        Caption = 'Construction Status'
        DataBinding.FieldName = 'pd_ConstructionStatus'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Framing Hold'
          'Sheetrock Hold')
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvDeliveryStatusFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryStatusFinalized_SalesStylesGetContentStyle
        Width = 75
      end
      object tvDeliveryStatuspd_BuilderApproval: TcxGridDBColumn
        Caption = 'Sales Packet to PM'
        DataBinding.FieldName = 'pd_BuilderApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryStatuspd_BuilderApprovalStylesGetContentStyle
        Width = 70
      end
      object tvDeliveryStatusSelectionsComplete: TcxGridDBColumn
        Caption = 'Selections Complete'
        DataBinding.FieldName = 'SelectionsComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeliveryStatusSelectionsReceived: TcxGridDBColumn
        Caption = 'Selections Received'
        DataBinding.FieldName = 'SelectionsReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeliveryStatusFinalVersionDate: TcxGridDBColumn
        Caption = 'Final Rev Date'
        DataBinding.FieldName = 'FinalVersionDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeliveryStatuspd_POApproval: TcxGridDBColumn
        Caption = 'PO Posted Complete'
        DataBinding.FieldName = 'pd_POApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryStatuspd_POApprovalStylesGetContentStyle
        Width = 80
      end
      object tvDeliveryStatusFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDeliveryStatuspd_ApprovedSiteIssues: TcxGridDBColumn
        Caption = 'Approved Site Concerns'
        DataBinding.FieldName = 'pd_ApprovedSiteIssues'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatuspd_CustomerApproval: TcxGridDBColumn
        Caption = 'Customer Approved'
        DataBinding.FieldName = 'pd_CustomerApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatusCommitted_Delivery_Qualifier: TcxGridDBColumn
        Caption = 'Delivery Status'
        DataBinding.FieldName = 'Committed_Delivery_Qualifier'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditList
        Properties.KeyFieldNames = 'Status'
        Properties.ListColumns = <
          item
            FieldName = 'Status'
          end>
        Properties.ListSource = dmProdSchedule.dsDelStatus
        HeaderAlignmentHorz = taCenter
        Width = 96
      end
      object tvDeliveryStatusRevisedCom_Delivery_Qualifier: TcxGridDBColumn
        Caption = 'Revised Delivery Status'
        DataBinding.FieldName = 'RevisedCom_Delivery_Qualifier'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditList
        Properties.KeyFieldNames = 'Status'
        Properties.ListColumns = <
          item
            FieldName = 'Status'
          end>
        Properties.ListSource = dmProdSchedule.dsDelStatus
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryStatusRevisedCom_Delivery_QualifierStylesGetContentStyle
        VisibleForCustomization = False
        Width = 80
      end
      object tvDeliveryStatusStorageToCommit: TcxGridDBColumn
        Caption = 'Storage To Commit'
        DataBinding.FieldName = 'StorageToCommit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusSite_Ready_Date: TcxGridDBColumn
        Caption = 'Cabinet Site Ready'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvDeliveryStatusSite_Ready_DateStylesGetContentStyle
        Width = 80
      end
      object tvDeliveryStatusDaysBetweenSiteReadyCommitted: TcxGridDBColumn
        Caption = 'Days Between Site Ready & Commit'
        DataBinding.FieldName = 'DaysBetweenSiteReadyCommitted'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryStatusDaysBetweenSiteReadyCommittedStylesGetContentStyle
        VisibleForCustomization = False
        Width = 65
      end
      object tvDeliveryStatusApprovedSales: TcxGridDBColumn
        Caption = 'Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvDeliveryStatusMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatusWeeksFromCommitted: TcxGridDBColumn
        Caption = 'Weeks From Committed Delv. Date'
        DataBinding.FieldName = 'WeeksFromCommitted'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 wks'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatusWeeksFromSiteReady: TcxGridDBColumn
        Caption = 'Weeks From Site Ready Date'
        DataBinding.FieldName = 'WeeksFromSiteReady'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 wks;(,0.0) wks'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatusWeeksFromPOCompleteCommittedDelivery: TcxGridDBColumn
        Caption = 'Weeks from PO Complete & Committed Delivery'
        DataBinding.FieldName = 'WeeksFromPOCompleteCommittedDelivery'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 wks;(,0.0) wks'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusWeeksFromGFCCommittedDelivery: TcxGridDBColumn
        Caption = 'Weeks from GFC & Committed Delivery'
        DataBinding.FieldName = 'WeeksFromGFCCommittedDelivery'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 wks;(,0.0) wks'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusDaysBetween_CommitSite: TcxGridDBColumn
        Caption = 'Days Between Commit & Site'
        DataBinding.FieldName = 'DaysBetween_CommitSite'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDeliveryStatuspd_DaysStartCommit: TcxGridDBColumn
        Caption = 'Days Between Start & Commit'
        DataBinding.FieldName = 'pd_DaysStartCommit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDeliveryStatusRequest_New_CDD: TcxGridDBColumn
        Caption = 'Revised Cabinet Site Ready'
        DataBinding.FieldName = 'Request_New_CDD'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        Properties.DateButtons = [btnClear, btnToday]
        Properties.OnGetDayState = tvDeliveryStatusRequest_New_CDDPropertiesGetDayState
        OnGetDisplayText = tvDeliveryStatusRequest_New_CDDGetDisplayText
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryStatusRequest_New_CDDStylesGetContentStyle
        Width = 80
      end
      object tvDeliveryStatusCabinet_Delivery: TcxGridDBColumn
        Caption = 'Cabinet Delivery'
        DataBinding.FieldName = 'Cabinet_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        OnGetDisplayText = tvDeliveryStatusCabinet_DeliveryGetDisplayText
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatusCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        OnGetDisplayText = tvDeliveryStatusCommitted_Delivery_DateGetDisplayText
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvDeliveryStatusCommitted_Delivery_DateStylesGetContentStyle
        Width = 80
      end
      object tvDeliveryStatusDeliveryDayOfWeek: TcxGridDBColumn
        Caption = 'Delivery Day Of Week'
        DataBinding.FieldName = 'DeliveryDayOfWeek'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusPreSched_Notes: TcxGridDBColumn
        Caption = 'Delivery Status Notes'
        DataBinding.FieldName = 'PreSched_Notes'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvDeliveryStatusPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatusShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatuspd_Comments: TcxGridDBColumn
        Caption = 'Field Comments'
        DataBinding.FieldName = 'pd_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvDeliveryStatuspd_SelectionsStage: TcxGridDBColumn
        Caption = 'Selections Stage'
        DataBinding.FieldName = 'SelectionsStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvDeliveryStatuspd_SelectorRev: TcxGridDBColumn
        Caption = 'Selector Rev'
        DataBinding.FieldName = 'pd_SelectorRev'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvDeliveryStatuspd_DrawingsRev: TcxGridDBColumn
        Caption = 'Drawings Rev'
        DataBinding.FieldName = 'pd_DrawingsRev'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvDeliveryStatusLinkToMeasure: TcxGridDBColumn
        Caption = 'Link To Measure'
        DataBinding.FieldName = 'LinkToMeasure'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvDeliveryStatuspd_WeeksTillComm: TcxGridDBColumn
        Caption = 'Committed Delivery Week #'
        DataBinding.FieldName = 'pd_WeeksTillComm'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        OnGetDisplayText = tvDeliveryStatuspd_WeeksTillCommGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeliveryStatuspd_Scheduling_Comments: TcxGridDBColumn
        Caption = 'Scheduling Comments'
        DataBinding.FieldName = 'pd_Scheduling_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvDeliveryStatusLastLoggedInBy: TcxGridDBColumn
        Caption = 'Date Change Logged In By'
        DataBinding.FieldName = 'LastLoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryStatusServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        VisibleForCustomization = False
      end
      object tvDeliveryStatusLogInDate: TcxGridDBColumn
        Caption = 'Last Followed-Up Date'
        DataBinding.FieldName = 'LogInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeliveryStatusNextFollowUp: TcxGridDBColumn
        Caption = 'FollowUp Date'
        DataBinding.FieldName = 'NextFollowUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        DateTimeGrouping = dtgByDateAndTime
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDeliveryStatusLastComment: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'LastComment'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        Width = 250
      end
      object tvDeliveryStatusJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvDeliveryStatusApplianceStage: TcxGridDBColumn
        Caption = 'Appliance Stage'
        DataBinding.FieldName = 'ApplianceStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvDeliveryStatusApplianceLotStatus: TcxGridDBColumn
        Caption = 'Appliance Lot Status'
        DataBinding.FieldName = 'ApplianceLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusCounterTopStage: TcxGridDBColumn
        Caption = 'Solid Surface Stage'
        DataBinding.FieldName = 'CounterTopStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvDeliveryStatusCounterTopLotStatus: TcxGridDBColumn
        Caption = 'Solid Surface Lot Status'
        DataBinding.FieldName = 'CounterTopLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusTileStage: TcxGridDBColumn
        Caption = 'Tile Stage'
        DataBinding.FieldName = 'TileStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvDeliveryStatusTileLotStatus: TcxGridDBColumn
        Caption = 'Tile Lot Status'
        DataBinding.FieldName = 'TileLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusWoodStage: TcxGridDBColumn
        Caption = 'Wood Stage'
        DataBinding.FieldName = 'WoodStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvDeliveryStatusWoodLotStatus: TcxGridDBColumn
        Caption = 'Wood Lot Status'
        DataBinding.FieldName = 'WoodLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusCarpetStage: TcxGridDBColumn
        Caption = 'Carpet Stage'
        DataBinding.FieldName = 'CarpetStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvDeliveryStatusCarpetLotStatus: TcxGridDBColumn
        Caption = 'Carpet Lot Status'
        DataBinding.FieldName = 'CarpetLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusWindowStage: TcxGridDBColumn
        Caption = 'Window Stage'
        DataBinding.FieldName = 'WindowStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvDeliveryStatusWindowLotStatus: TcxGridDBColumn
        Caption = 'Window Lot Status'
        DataBinding.FieldName = 'WindowLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryStatusContractAddendumID: TcxGridDBColumn
        Caption = 'Base House Contract ID'
        DataBinding.FieldName = 'ContractAddendumID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
    end
    object tvPurchaseOrders: TcxGridDBTableView
      PopupMenu = popProjectLogTT
      OnDblClick = tvPurchaseOrdersDblClick
      OnMouseDown = tvPurchaseOrdersMouseDown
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
      OnEditing = tvPurchaseOrdersEditing
      DataController.DataSource = dmProdSchedule.dsPurchase
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPurchaseOrdersJobNum
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvPurchaseOrderspd_POAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPurchaseOrdersJobNum
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvPurchaseOrderspd_POAmount
        end>
      DataController.OnCompare = tvCustomersDataControllerCompare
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
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvCustomersCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvPurchaseOrdersCustomDrawGroupCell
      object tvPurchaseOrdersID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        Width = 80
      end
      object tvPurchaseOrdersJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPurchaseOrdersPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvPurchaseOrdersContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrdersJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrdersOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPurchaseOrdersProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvPurchaseOrdersMarketingName: TcxGridDBColumn
        Caption = 'Project MKTG Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvPurchaseOrdersBuildingNumber: TcxGridDBColumn
        Caption = 'Building #'
        DataBinding.FieldName = 'BuildingNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPurchaseOrdersLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvPurchaseOrderspd_pctPM: TcxGridDBColumn
        Caption = 'Order Processing PM'
        DataBinding.FieldName = 'pd_pctPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvPurchaseOrderspd_pctDES: TcxGridDBColumn
        Caption = 'PCT Designer'
        DataBinding.FieldName = 'pd_pctDES'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPurchaseOrderspd_FieldManager: TcxGridDBColumn
        Caption = 'Field Manager'
        DataBinding.FieldName = 'pd_FieldManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPurchaseOrderspd_SelectionsStage: TcxGridDBColumn
        Caption = 'Selections Stage'
        DataBinding.FieldName = 'pd_SelectionsStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 170
      end
      object tvPurchaseOrdersScheduled_For_Measure: TcxGridDBColumn
        Caption = 'Scheduled for Measure'
        DataBinding.FieldName = 'Scheduled_For_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrdersFinal_Field_Measure: TcxGridDBColumn
        Caption = 'Final Field Measure'
        DataBinding.FieldName = 'Final_Field_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrdersSite_Issues_Sent: TcxGridDBColumn
        Caption = 'Site Isues Sent'
        DataBinding.FieldName = 'Site_Issues_Sent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrdersContract_Complete: TcxGridDBColumn
        Caption = 'Contract Complete'
        DataBinding.FieldName = 'Contract_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrdersApproved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrderspd_BuyerNotification: TcxGridDBColumn
        Caption = 'Buyer Notification'
        DataBinding.FieldName = 'pd_BuyerNotification'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrderspd_CustomerMeeting: TcxGridDBColumn
        Caption = 'Scheduled Meeting Date'
        DataBinding.FieldName = 'pd_CustomerMeeting'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrderspd_ProposalSent: TcxGridDBColumn
        Caption = 'Proposal Sent'
        DataBinding.FieldName = 'pd_ProposalSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrderspd_SelectionsNeeded: TcxGridDBColumn
        Caption = 'Customer Selections Cut-Off'
        DataBinding.FieldName = 'pd_SelectionsNeeded'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrderspd_SelectionsAuth: TcxGridDBColumn
        Caption = 'Selections Signed'
        DataBinding.FieldName = 'pd_SelectionsAuth'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrderspd_DrawingsAuth: TcxGridDBColumn
        Caption = 'Drawings Signed'
        DataBinding.FieldName = 'pd_DrawingsAuth'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrderspd_CustomerApproval: TcxGridDBColumn
        Caption = 'Docs Sent to Builder'
        DataBinding.FieldName = 'pd_CustomerApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrderspd_ApprovedSelSent: TcxGridDBColumn
        Caption = 'Buyer Signed Exhibit B'
        DataBinding.FieldName = 'pd_ApprovedSelSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrderspd_SIApprovedSales: TcxGridDBColumn
        Caption = 'SI Signed from Sales'
        DataBinding.FieldName = 'pd_SIApprovedSales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrderspd_pctPA: TcxGridDBColumn
        Caption = 'PCT PA'
        DataBinding.FieldName = 'pd_pctPA'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.DropDownListStyle = lsEditList
        Properties.KeyFieldNames = 'pd_pctPA'
        Properties.ListColumns = <
          item
            FieldName = 'pd_pctPA'
          end>
        Properties.ListSource = dmProdSchedule.dsPA
        HeaderAlignmentHorz = taCenter
        Width = 67
      end
      object tvPurchaseOrderspd_BuilderApproval: TcxGridDBColumn
        Caption = 'Sales Packet to PM'
        DataBinding.FieldName = 'pd_BuilderApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object tvPurchaseOrderspd_SalesPacketApproved: TcxGridDBColumn
        Caption = 'Sales Packet Approved by PM'
        DataBinding.FieldName = 'pd_SalesPacketApproved'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrderspd_SentPODocs: TcxGridDBColumn
        Caption = 'PO Sent to Builder'
        DataBinding.FieldName = 'pd_SentPODocs'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPurchaseOrderspd_SIApprovedField: TcxGridDBColumn
        Caption = 'Signed SI from Construction'
        DataBinding.FieldName = 'pd_SIApprovedField'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrderspd_PODueDate: TcxGridDBColumn
        Caption = 'PO Due Date'
        DataBinding.FieldName = 'pd_PODueDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 74
      end
      object tvPurchaseOrdersSelectionsComplete: TcxGridDBColumn
        Caption = 'Selections Complete'
        DataBinding.FieldName = 'SelectionsComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPurchaseOrdersSelectionsReceived: TcxGridDBColumn
        Caption = 'Selections Received'
        DataBinding.FieldName = 'SelectionsReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPurchaseOrdersFinalVersionDate: TcxGridDBColumn
        Caption = 'Final Rev Date'
        DataBinding.FieldName = 'FinalVersionDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPurchaseOrderspd_POApproval: TcxGridDBColumn
        Caption = 'PO Posted Complete'
        DataBinding.FieldName = 'pd_POApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPurchaseOrderspd_POApprovalStylesGetContentStyle
        Width = 71
      end
      object tvPurchaseOrdersFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrdersFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrdersTotal_Job_Finalized: TcxGridDBColumn
        Caption = 'Total Job Finalized Amount'
        DataBinding.FieldName = 'Total_Job_Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 71
      end
      object tvPurchaseOrderspd_POAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'pd_POAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPurchaseOrdersTotalContractAmount: TcxGridDBColumn
        Caption = 'Total Contract Amount'
        DataBinding.FieldName = 'TotalContractAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPurchaseOrderspd_NotifyCM: TcxGridDBColumn
        Caption = 'Notify CM Payment Due'
        DataBinding.FieldName = 'pd_NotifyCM'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPurchaseOrderspd_NotifyCMStylesGetContentStyle
        Width = 80
      end
      object tvPurchaseOrdersCommittedDeliveryWeek: TcxGridDBColumn
        Caption = 'Committed Delivery Week #'
        DataBinding.FieldName = 'pd_WeeksTillComm'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '00'
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrderspd_PO_AR_Comments: TcxGridDBColumn
        Caption = 'PO AR Comments'
        DataBinding.FieldName = 'pd_PO_AR_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvPurchaseOrdersGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Complete'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrdersMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrdersPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrdersLinkToPDF: TcxGridDBColumn
        Caption = 'Link to Purchase Order'
        DataBinding.FieldName = 'pd_LinkToPDF'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = tvPurchaseOrdersLinkToPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 80
        OnHeaderClick = tvPurchaseOrdersLinkToPDFHeaderClick
      end
      object tvPurchaseOrdersCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrdersShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPurchaseOrdersElevation: TcxGridDBColumn
        DataBinding.FieldName = 'Elevation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPurchaseOrdersClosed_by_payment: TcxGridDBColumn
        Caption = 'Closed by Payment'
        DataBinding.FieldName = 'Closed_by_payment'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvLotStatus: TcxGridDBTableView
      OnDblClick = tvLotStatusDblClick
      OnMouseDown = tvCustomersMouseDown
      FilterBox.Visible = fvAlways
      OnEditing = tvLotStatusEditing
      DataController.DataSource = dsLotStatus
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvLotStatusJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Position = spFooter
          Column = tvLotStatusPMTaskHours
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Position = spFooter
          Column = tvLotStatusSMTaskHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvLotStatusJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Column = tvLotStatusPMTaskHours
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Column = tvLotStatusSMTaskHours
        end>
      DataController.OnCompare = tvCustomersDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvCustomersCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvLotStatusCustomDrawGroupCell
      object tvLotStatusID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvLotStatusContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvLotStatusContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvLotStatusProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvLotStatusMarketingName: TcxGridDBColumn
        Caption = 'Project MKTG Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLotStatusLotStatus: TcxGridDBColumn
        Caption = 'Order Processing Stage'
        DataBinding.FieldName = 'LotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvLotStatusDaysInLotStatus: TcxGridDBColumn
        Caption = 'Days In Lot Status'
        DataBinding.FieldName = 'DaysInLotStatus'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusLateChangeStatus: TcxGridDBColumn
        Caption = 'Late Change Status'
        DataBinding.FieldName = 'LateChangeStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotStatusManagedSelfManaged: TcxGridDBColumn
        Caption = 'Managed / Self Managed'
        DataBinding.FieldName = 'ManagedSelfManaged'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvLotStatusJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLotStatusPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvLotStatusOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvLotStatusBuildingNumber: TcxGridDBColumn
        Caption = 'BLD #'
        DataBinding.FieldName = 'BuildingNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 47
      end
      object tvLotStatusLotNum: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvLotStatusProjectPlanName: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvLotStatusElevation: TcxGridDBColumn
        DataBinding.FieldName = 'Elevation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotStatusLayout: TcxGridDBColumn
        Caption = 'Arc. Layout'
        DataBinding.FieldName = 'ArchitecturalLayout'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvLotStatusGarageLocation: TcxGridDBColumn
        Caption = 'Garage Loc.'
        DataBinding.FieldName = 'GarageLocation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object tvLotStatuspdRelease: TcxGridDBColumn
        Caption = 'Release'
        DataBinding.FieldName = 'pd_Release'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvLotStatusStreetNum: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotStatusStreetName: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLotStatusCity: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvLotStatusZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvLotStatusSpecHome: TcxGridDBColumn
        Caption = 'Lot Status'
        DataBinding.FieldName = 'SpecHome'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotStatuspd_pctPM: TcxGridDBColumn
        Caption = 'Order Processing PM'
        DataBinding.FieldName = 'pd_pctPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 95
      end
      object tvLotStatusPMTaskHours: TcxGridDBColumn
        Caption = 'PM Task Hours'
        DataBinding.FieldName = 'PMTaskHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvLotStatusSMTaskHours: TcxGridDBColumn
        Caption = 'Sales & Merch. Hours'
        DataBinding.FieldName = 'SMTaskHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvLotStatusTotalTaskHours: TcxGridDBColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'TotalTaskHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvLotStatuspd_pctDES: TcxGridDBColumn
        Caption = 'PCT Designer'
        DataBinding.FieldName = 'pd_pctDES'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvLotStatuspd_WeeksTillComm: TcxGridDBColumn
        Caption = 'Committed Delivery Week #  '
        DataBinding.FieldName = 'businessweeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 wks; (,0) wks'
        HeaderAlignmentHorz = taCenter
        SortIndex = 3
        SortOrder = soAscending
        Width = 77
      end
      object tvLotStatusSPLastComment: TcxGridDBColumn
        Caption = 'Selections Processing Comment'
        DataBinding.FieldName = 'SPLastComment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 138
      end
      object tvLotStatusPMComments: TcxGridDBColumn
        Caption = 'PM Comments'
        DataBinding.FieldName = 'PMComments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 205
      end
      object tvLotStatusHasStructuralOptions: TcxGridDBColumn
        Caption = 'Structural Options'
        DataBinding.FieldName = 'HasStructuralOptions'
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
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLotStatusHasStructuralOptionsStylesGetContentStyle
        Width = 65
      end
      object tvLotStatusStructuralOptions: TcxGridDBColumn
        Caption = 'Structural Options Notes'
        DataBinding.FieldName = 'StructuralOptions'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvLotStatuspd_Plan: TcxGridDBColumn
        Caption = 'Plan (Old)'
        DataBinding.FieldName = 'pd_Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvLotStatusPlanName: TcxGridDBColumn
        Caption = 'Plan Name'
        DataBinding.FieldName = 'PlanName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLotStatusPCONumber: TcxGridDBColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumberStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLotStatusPCONumberStylesGetContentStyle
        Width = 95
      end
      object tvLotStatusUnitType: TcxGridDBColumn
        Caption = 'Unit Type'
        DataBinding.FieldName = 'UnitType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLotStatusVersion: TcxGridDBColumn
        Caption = 'Base House Contract #'
        DataBinding.FieldName = 'Version'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvLotStatusBaseHouseAmount: TcxGridDBColumn
        Caption = 'Base Contract Amount'
        DataBinding.FieldName = 'BaseHouseAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLotStatusTotalContractAmount: TcxGridDBColumn
        Caption = 'Total Contract Amount'
        DataBinding.FieldName = 'TotalContractAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLotStatusSuitePOBox: TcxGridDBColumn
        Caption = 'Suite/PO Box'
        DataBinding.FieldName = 'SuitePOBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvLotStatusState: TcxGridDBColumn
        DataBinding.FieldName = 'State'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvLotStatusOpenTasks: TcxGridDBColumn
        Caption = '# of Open Tasks'
        DataBinding.FieldName = 'OpenTasks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvLotStatusOpenTaskHours: TcxGridDBColumn
        Caption = 'Open Task Hours'
        DataBinding.FieldName = 'OpenTaskHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 Hrs;(,0.0 Hrs)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvLotStatuspd_SelectionsStage: TcxGridDBColumn
        Caption = 'Selections Stage'
        DataBinding.FieldName = 'SelectionsStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvLotStatuspd_CabinetSelections: TcxGridDBColumn
        Caption = 'Order Complete By'
        DataBinding.FieldName = 'pd_CabinetSelections'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatuspd_BuyerNotification: TcxGridDBColumn
        Caption = 'Buyer Notification'
        DataBinding.FieldName = 'pd_BuyerNotification'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatuspd_SelectionsAuth: TcxGridDBColumn
        Caption = 'Selections Signed'
        DataBinding.FieldName = 'pd_SelectionsAuth'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatuspd_PreEng: TcxGridDBColumn
        Caption = 'Pre Engineer'
        DataBinding.FieldName = 'pd_PreEng'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'FirstName'
        Properties.ListColumns = <
          item
            FieldName = 'FirstName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmProdSchedule.dsPreEng
        Properties.OnInitPopup = tvLotStatuspd_PreEngPropertiesInitPopup
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLotStatusScheduled_For_Measure: TcxGridDBColumn
        Caption = 'Scheduled For Measure'
        DataBinding.FieldName = 'Scheduled_For_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusCalcScheduledFieldMeasure: TcxGridDBColumn
        Caption = 'Calculated Field Measure'
        DataBinding.FieldName = 'CalcScheduledFieldMeasure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotStatusFinal_Field_Measure: TcxGridDBColumn
        Caption = 'Final Field Measure'
        DataBinding.FieldName = 'Final_Field_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusFieldMeasureRequired: TcxGridDBColumn
        Caption = 'Field Measure Required'
        DataBinding.FieldName = 'FieldMeasureRequired'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusRoleJobSuper: TcxGridDBColumn
        Caption = 'Job Super'
        DataBinding.FieldName = 'Role_JobSuper'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.DropDownWidth = 120
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsAllContacts
        Properties.OnCloseUp = tvLotStatusRoleJobSuperPropertiesCloseUp
        Properties.OnInitPopup = tvLotStatusRoleJobSuperPropertiesInitPopup
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLotStatusSite_Issues_Sent: TcxGridDBColumn
        Caption = 'Site Concerns Sent'
        DataBinding.FieldName = 'Site_Issues_Sent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLotStatusSite_Issues_SentStylesGetContentStyle
        Width = 65
      end
      object tvLotStatusContract_Complete: TcxGridDBColumn
        Caption = 'Contract Complete'
        DataBinding.FieldName = 'Contract_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusWeekFromSelectionCutOff: TcxGridDBColumn
        Caption = 'Week From Selection Cut-Off'
        DataBinding.FieldName = 'WeekFromSelectionCutOff'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = tvDeliveryStatusWeekFromSelectionCutOffGetDisplayText
        OnGetFilterValues = tvDeliveryStatusWeekFromSelectionCutOffGetFilterValues
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soDescending
        Styles.OnGetContentStyle = tvDeliveryStatusWeekFromSelectionCutOffStylesGetContentStyle
        Width = 81
      end
      object tvLotStatuspd_SentPODocs: TcxGridDBColumn
        Caption = 'PO Sent to Builder'
        DataBinding.FieldName = 'pd_SentPODocs'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatuspd_PODueDate: TcxGridDBColumn
        Caption = 'PO Due Date'
        DataBinding.FieldName = 'pd_PODueDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatuspd_POApproval: TcxGridDBColumn
        Caption = 'PO Posted Complete'
        DataBinding.FieldName = 'pd_POApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatuspd_POAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'pd_POAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotStatusSelectionsComplete: TcxGridDBColumn
        Caption = 'Selections Complete'
        DataBinding.FieldName = 'SelectionsComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotStatusSelectionsReceived: TcxGridDBColumn
        Caption = 'Selections Received'
        DataBinding.FieldName = 'SelectionsReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotStatusFinalVersionDate: TcxGridDBColumn
        Caption = 'Final Rev Date'
        DataBinding.FieldName = 'FinalVersionDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotStatusGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Completed'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusDaysBetween_GF_CDD: TcxGridDBColumn
        Caption = 'Days Between GFC & Commit'
        DataBinding.FieldName = 'DaysBetweenGFCandOriCDD'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',#'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvLotStatusPlanOverallStatus: TcxGridDBColumn
        Caption = 'Plan Overall Status'
        DataBinding.FieldName = 'PlanOverallStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvLotStatusFieldMeasureBooks: TcxGridDBColumn
        Caption = 'Field Measure Books Rev.'
        DataBinding.FieldName = 'FieldMeasureBooksRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusApprovedDrawings: TcxGridDBColumn
        Caption = 'Base House Drawings Ver.'
        DataBinding.FieldName = 'ApprovedDrawingsVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusSelector: TcxGridDBColumn
        Caption = 'Selector Rev.'
        DataBinding.FieldName = 'SelectorRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusBillingSheet: TcxGridDBColumn
        Caption = 'Billing Sheet Rev.'
        DataBinding.FieldName = 'BillingSheetRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusMasterCabinetFile: TcxGridDBColumn
        Caption = 'Master Cabinet File Ver.'
        DataBinding.FieldName = 'MasterCabinetFile'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvLotStatusMasterContract: TcxGridDBColumn
        Caption = 'Master Contract Rev.'
        DataBinding.FieldName = 'MasterContractRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusAppliancePlumbingCounters: TcxGridDBColumn
        Caption = 'Appliance Plumbing Counters Rev.'
        DataBinding.FieldName = 'AppliancePlumbingCountersRevision'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatuspd_PricingRev: TcxGridDBColumn
        Caption = 'Cabinet Drawing'
        DataBinding.FieldName = 'pd_PricingRev'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvLotStatusLFSIZE: TcxGridDBColumn
        Caption = 'LF Sold'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotStatusSalesAmount: TcxGridDBColumn
        Caption = 'Sold Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvLotStatusLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvLotStatusFinalizedSalesAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvLotStatusFinalized: TcxGridDBColumn
        DataBinding.FieldName = 'Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvLotStatusFinalizedSalesAmountGross: TcxGridDBColumn
        Caption = 'Gross Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount_Gross'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotStatusMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLotStatusMfg_StartStylesGetContentStyle
        Width = 65
      end
      object tvLotStatuspd_DaysStartCommit: TcxGridDBColumn
        Caption = 'Days Between Start & Commit'
        DataBinding.FieldName = 'pd_DaysStartCommit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvLotStatuspd_ConstructionReleaseDate: TcxGridDBColumn
        Caption = 'Construction Release'
        DataBinding.FieldName = 'pd_ConstructionReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvLotStatuspd_ConstructionReleaseBy: TcxGridDBColumn
        Caption = 'Construction Release By'
        DataBinding.FieldName = 'pd_ConstructionReleaseBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvLotStatusCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLotStatusSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLotStatusSite_Ready_DateStylesGetContentStyle
        Width = 65
      end
      object tvLotStatuspd_PlannedFinalized: TcxGridDBColumn
        Caption = 'Planned GFC'
        DataBinding.FieldName = 'pd_PlannedFinalized'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Week 0'
          'Week 1'
          'Week 2'
          'Week 3'
          'Week 4'
          'Week 5'
          'Week 6')
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotStatuspd_Priority: TcxGridDBColumn
        Caption = 'Priority'
        DataBinding.FieldName = 'pd_Priority'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 65
      end
      object tvLotStatusSiteReadyweeks: TcxGridDBColumn
        Caption = 'Site Ready Week #'
        DataBinding.FieldName = 'SiteReadyweeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 wks;(,0) wks'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusPlannedMfgStart: TcxGridDBColumn
        Caption = 'Plan Mfg Start'
        DataBinding.FieldName = 'PlannedMfgStart'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotStatusSiteComDelvWks: TcxGridDBColumn
        Caption = 'Wks Between Site and Committed '
        DataBinding.FieldName = 'SiteComDelvWks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 wks;-,0.0 wks'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvLotStatuspd_Comments: TcxGridDBColumn
        Caption = 'Scheduling Comments'
        DataBinding.FieldName = 'pd_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvLotStatuspd_SelectorRev: TcxGridDBColumn
        Caption = 'Selector Rev'
        DataBinding.FieldName = 'pd_SelectorRev'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotStatuspd_DrawingsRev: TcxGridDBColumn
        Caption = 'Drawings Rev'
        DataBinding.FieldName = 'pd_DrawingsRev'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvLotStatuspd_JobContact: TcxGridDBColumn
        Caption = 'Customer Name'
        DataBinding.FieldName = 'pd_JobContact'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLotStatuspd_CustomerPricingComments: TcxGridDBColumn
        Caption = 'Selections Scheduling Notes'
        DataBinding.FieldName = 'pd_CustomerPricingComments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvLotStatusServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        VisibleForCustomization = False
      end
      object tvLotStatusNextFollowUp: TcxGridDBColumn
        Caption = 'FollowUp Date'
        DataBinding.FieldName = 'NextFollowUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvLotStatusLastComment: TcxGridDBColumn
        Caption = 'Comment'
        DataBinding.FieldName = 'LastComment'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvLotStatusJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        OnGetDisplayText = tvLotStatusJobFolderLinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvLotStatusApplianceStage: TcxGridDBColumn
        Caption = 'Appliance Stage'
        DataBinding.FieldName = 'ApplianceStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvLotStatusApplianceLotStatus: TcxGridDBColumn
        Caption = 'Appliance Lot Status'
        DataBinding.FieldName = 'ApplianceLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvLotStatusCounterTopStage: TcxGridDBColumn
        Caption = 'Solid Surface Stage'
        DataBinding.FieldName = 'CounterTopStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvLotStatusCounterTopLotStatus: TcxGridDBColumn
        Caption = 'Solid Surface Lot Status'
        DataBinding.FieldName = 'CounterTopLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvLotStatusTileStage: TcxGridDBColumn
        Caption = 'Tile Stage'
        DataBinding.FieldName = 'TileStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvLotStatusTileLotStatus: TcxGridDBColumn
        Caption = 'Tile Lot Status'
        DataBinding.FieldName = 'TileLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvLotStatusWoodStage: TcxGridDBColumn
        Caption = 'Wood Stage'
        DataBinding.FieldName = 'WoodStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvLotStatusWoodLotStatus: TcxGridDBColumn
        Caption = 'Wood Lot Status'
        DataBinding.FieldName = 'WoodLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvLotStatusCarpetStage: TcxGridDBColumn
        Caption = 'Carpet Stage'
        DataBinding.FieldName = 'CarpetStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvLotStatusCarpetLotStatus: TcxGridDBColumn
        Caption = 'Carpet Lot Status'
        DataBinding.FieldName = 'CarpetLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvLotStatusWindowStage: TcxGridDBColumn
        Caption = 'Window Stage'
        DataBinding.FieldName = 'WindowStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object tvLotStatusWindowLotStatus: TcxGridDBColumn
        Caption = 'Window Lot Status'
        DataBinding.FieldName = 'WindowLotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvLotStatuspd_LinkToPDF: TcxGridDBColumn
        Caption = 'Link to Purchase Order'
        DataBinding.FieldName = 'pd_LinkToPDF'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDisplayText = tvLotStatuspd_LinkToPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLotStatuspdConstructionReleaseDate: TcxGridDBColumn
        Caption = 'Release Date'
        DataBinding.FieldName = 'pd_ConstructionReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotStatuspdBuildSequence: TcxGridDBColumn
        Caption = 'Build Sequence'
        DataBinding.FieldName = 'pd_BuildSequence'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 56
      end
      object tvLotStatuspdPricingRev: TcxGridDBColumn
        Caption = 'Cabinet Drawing'
        DataBinding.FieldName = 'pd_PricingRev'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvLotStatusCabOptionsVersion: TcxGridDBColumn
        Caption = 'Cab Options Ver.'
        DataBinding.FieldName = 'CabOptionsVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvLotStatusAppSinkCTVersion: TcxGridDBColumn
        Caption = 'App, Sink,CT Ver.'
        DataBinding.FieldName = 'AppSinkCTVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvLotStatusVersionOld: TcxGridDBColumn
        Caption = 'Contract Amendment # (Old)'
        DataBinding.FieldName = 'VersionOld'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotStatusContractAddendumID: TcxGridDBColumn
        Caption = 'Base House Contract ID'
        DataBinding.FieldName = 'ContractAddendumID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvLotStatusSelectionsProcessingStage: TcxGridDBColumn
        Caption = 'Selections Processing Stage'
        DataBinding.FieldName = 'SelectionsProcessingStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvLotStatusSPNextFollowUp: TcxGridDBColumn
        Caption = 'Followup Date'
        DataBinding.FieldName = 'SPNextFollowUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLotStatusSPNextFollowUpStylesGetContentStyle
      end
    end
    object tvMiscCharges: TcxGridDBTableView
      OnDblClick = tvMiscChargesDblClick
      OnMouseDown = tvCustomersMouseDown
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
      OnEditing = tvMiscChargesEditing
      DataController.DataSource = dsMiscCharges
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvMiscChargesJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvMiscChargeswoFinalizedAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvMiscChargesJobNum
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvMiscChargeswoFinalizedAmount
        end>
      DataController.Summary.Options = [soNullIgnore]
      DataController.OnCompare = tvCustomersDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      Styles.OnGetContentStyle = tvMiscChargesStylesGetContentStyle
      OnCustomDrawColumnHeader = tvCustomersCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvMiscChargesCustomDrawGroupCell
      object tvMiscChargesMiscStage: TcxGridDBColumn
        Caption = 'Misc Charge Stage'
        DataBinding.FieldName = 'AllStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvMiscChargesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargeswoJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'woJobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargesStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvMiscChargesJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargesPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvMiscChargesContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargeswonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargesContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvMiscChargesOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMiscChargesProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMiscChargesJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvMiscChargesJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvMiscChargesSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargeswologgedin: TcxGridDBColumn
        Caption = 'WO Logged'
        DataBinding.FieldName = 'wologgedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscChargeswoFinalizedAmount: TcxGridDBColumn
        Caption = 'Billing Amount'
        DataBinding.FieldName = 'woFinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvMiscChargesMiscChargeBillMethod: TcxGridDBColumn
        Caption = 'Billing  Method'
        DataBinding.FieldName = 'MiscChargeBillMethod'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargeswoclass: TcxGridDBColumn
        Caption = 'WO Class'
        DataBinding.FieldName = 'woclass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargeswoLinktoMiscCharges: TcxGridDBColumn
        Caption = 'Misc. Charges Doc'
        DataBinding.FieldName = 'woLinktoMiscCharges'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDisplayText = tvMiscChargeswoLinktoMiscChargesGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargesCustomerServiceStage: TcxGridDBColumn
        Caption = 'Customer Service Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvMiscChargesLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'wologgedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscChargeswoCreatedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'woCreatedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvMiscChargeswoLinktoMiscChargesDate: TcxGridDBColumn
        Caption = 'Misc. Charge Date'
        DataBinding.FieldName = 'woLinktoMiscChargesDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscChargeswoLinkToApprovalDate: TcxGridDBColumn
        Caption = 'Agreement Date'
        DataBinding.FieldName = 'woLinkToApprovalDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscChargespd_LinkToBuilderPODate: TcxGridDBColumn
        Caption = 'Builder PO Date'
        DataBinding.FieldName = 'pd_LinkToBuilderPODate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscChargesStage_1_Complete_DT: TcxGridDBColumn
        Caption = 'Stage 1 Complete Date'
        DataBinding.FieldName = 'Stage_1_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscChargeswoapptdate: TcxGridDBColumn
        Caption = 'Appointment Date'
        DataBinding.FieldName = 'woapptdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscChargeswoappt_completedate: TcxGridDBColumn
        AlternateCaption = 'Appointment Complete Date'
        DataBinding.FieldName = 'woappt_completedate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscChargeswoLinkToApproval: TcxGridDBColumn
        Caption = 'Agreement'
        DataBinding.FieldName = 'woLinkToApproval'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDisplayText = tvMiscChargeswoLinktoMiscChargesGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargespd_LinkToBuilderPO: TcxGridDBColumn
        Caption = 'Builder PO'
        DataBinding.FieldName = 'pd_LinkToBuilderPO'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDisplayText = tvMiscChargeswoLinktoMiscChargesGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargeswoInvoiceDate: TcxGridDBColumn
        Caption = 'Invoice Date'
        DataBinding.FieldName = 'woInvoiceDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscChargeswoPaymentReceived: TcxGridDBColumn
        Caption = 'Payment'
        DataBinding.FieldName = 'woPaymentReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscChargesDaysInStage: TcxGridDBColumn
        Caption = 'Days In Stage'
        DataBinding.FieldName = 'DaysInStage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscChargesFollowUpComments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'FollowUpComments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvMiscChargesFollowUpDate: TcxGridDBColumn
        Caption = 'Follow Up Date'
        DataBinding.FieldName = 'FollowUpDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscChargesJobScoredLoggedDate: TcxGridDBColumn
        Caption = 'Job Scored Logged Date'
        DataBinding.FieldName = 'JobScoredLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object tvProjectViewStage: TcxGridDBTableView
      PopupMenu = pmProjectSetupStage
      OnDblClick = tvProjectViewStageDblClick
      OnEditing = tvProjectViewStageEditing
      DataController.DataSource = dsProjectSetupStage
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ProjectID;PCOID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvProjectViewStageBuilderName
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectViewStageLotsActive
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectViewStageLotsAssigned
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectViewStageLotsShipped
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvProjectViewStageBuilderName
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectViewStageLotsActive
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectViewStageLotsAssigned
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectViewStageLotsShipped
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvProjectViewStageCustomDrawColumnHeader
      object tvProjectViewStageProjectID: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProjectViewStagePCOID: TcxGridDBColumn
        DataBinding.FieldName = 'PCOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProjectViewStageJobID: TcxGridDBColumn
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
      object tvProjectViewStageBuilderName: TcxGridDBColumn
        Caption = 'Builder Name'
        DataBinding.FieldName = 'BuilderName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvProjectViewStageProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvProjectViewStagePCONumber: TcxGridDBColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 55
      end
      object tvProjectViewStageCurrentPCO: TcxGridDBColumn
        Caption = 'Current PCO'
        DataBinding.FieldName = 'CurrentPCO'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProjectViewStageLotsAssigned: TcxGridDBColumn
        Caption = '# of Lots Assigned to PCO'
        DataBinding.FieldName = 'LotsAssigned'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvProjectViewStageLotsShipped: TcxGridDBColumn
        Caption = '# of Lots Shipped'
        DataBinding.FieldName = 'LotsShipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvProjectViewStageLotsActive: TcxGridDBColumn
        Caption = '# of Lots Active'
        DataBinding.FieldName = 'LotsActive'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvProjectViewStagePCOComments: TcxGridDBColumn
        Caption = 'PCO Comments'
        DataBinding.FieldName = 'PCOComments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 400
      end
      object tvProjectViewStageNextFollowUpDate: TcxGridDBColumn
        Caption = 'Next Follow up Date'
        DataBinding.FieldName = 'NextFollowUpDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectLognextfollowupdateStylesGetContentStyle
        Width = 65
      end
      object tvProjectViewStageProposalComments: TcxGridDBColumn
        Caption = 'Project Comments'
        DataBinding.FieldName = 'ProposalComments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvProjectViewStageStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 150
      end
      object tvProjectViewStageApprovedDrawingsVersionStatus: TcxGridDBColumn
        Caption = 'Base House Drawings'
        DataBinding.FieldName = 'ApprovedDrawingsVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewStageApprovedDrawingsVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewStageContractAddendumVersionStatus: TcxGridDBColumn
        Caption = 'Base House Contract'
        DataBinding.FieldName = 'ContractAddendumVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewStageContractAddendumVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewStageOptionsPricingVersionStatus: TcxGridDBColumn
        Caption = 'Options Pricing'
        DataBinding.FieldName = 'OptionsPricingVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewStageOptionsPricingVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewStageMerchandisingDrawingsVersionStatus: TcxGridDBColumn
        Caption = 'Merchandising Drawings'
        DataBinding.FieldName = 'MerchandisingDrawingsVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewStageMerchandisingDrawingsVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewStageBuyerOptionsVersionStatus: TcxGridDBColumn
        Caption = 'Buyer Options Catalog'
        DataBinding.FieldName = 'BuyerOptionsVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewStageBuyerOptionsVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewStageAPCSpecificationsVersionStatus: TcxGridDBColumn
        Caption = 'APC Specifications'
        DataBinding.FieldName = 'APCSpecificationsVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewStageAPCSpecificationsVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewStageMasterContractVersionStatus: TcxGridDBColumn
        Caption = 'Master Contract'
        DataBinding.FieldName = 'MasterContractVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewStageMasterContractVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewStageMasterCabinetFileVersionStatus: TcxGridDBColumn
        Caption = 'Master Cabinet File'
        DataBinding.FieldName = 'MasterCabinetFileVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewStageMasterCabinetFileVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewStageFieldMeasureBooksVersionStatus: TcxGridDBColumn
        Caption = 'Field Measure Books'
        DataBinding.FieldName = 'FieldMeasureBooksVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewStageFieldMeasureBooksVersionStatusStylesGetContentStyle
        Width = 90
      end
    end
    object tvProjectViewProject: TcxGridDBTableView
      PopupMenu = pmProjectSetupProject
      OnDblClick = tvProjectViewProjectDblClick
      OnEditing = tvProjectViewStageEditing
      DataController.DataSource = dsProjectSetupProject
      DataController.KeyFieldNames = 'PCOID;ProjectID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvProjectViewProjectJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectViewProjectLotsActive
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectViewProjectLotsAssigned
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProjectViewProjectLotsShipped
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvProjectViewProjectJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectViewProjectLotsActive
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectViewProjectLotsAssigned
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProjectViewProjectLotsShipped
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvProjectViewStageCustomDrawColumnHeader
      object tvProjectViewProjectProjectID: TcxGridDBColumn
        Caption = 'Project ID'
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectViewProjectPCOID: TcxGridDBColumn
        Caption = 'PCO ID'
        DataBinding.FieldName = 'PCOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectViewProjectJobID: TcxGridDBColumn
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
      object tvProjectViewProjectJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvProjectViewProjectBuilderName: TcxGridDBColumn
        Caption = 'Builder Name'
        DataBinding.FieldName = 'BuilderName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvProjectViewProjectProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 110
      end
      object tvProjectViewProjectPCONumber: TcxGridDBColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 60
      end
      object tvProjectViewProjectCurrentPCO: TcxGridDBColumn
        Caption = 'Current PCO'
        DataBinding.FieldName = 'CurrentPCO'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectViewProjectLotsAssigned: TcxGridDBColumn
        Caption = '# of Lots Assigned to PCO'
        DataBinding.FieldName = 'LotsAssigned'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectViewProjectLotsShipped: TcxGridDBColumn
        Caption = '# of Lots Shipped'
        DataBinding.FieldName = 'LotsShipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectViewProjectLotsActive: TcxGridDBColumn
        Caption = '# of Lots Active'
        DataBinding.FieldName = 'LotsActive'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectViewProjectPCOComments: TcxGridDBColumn
        Caption = 'PCO Comments'
        DataBinding.FieldName = 'PCOComments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvProjectViewProjectNextFollowUpDate: TcxGridDBColumn
        Caption = 'Next Followup Date'
        DataBinding.FieldName = 'NextFollowUpDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectLognextfollowupdateStylesGetContentStyle
        Width = 65
      end
      object tvProjectViewProjectProposalComments: TcxGridDBColumn
        Caption = 'Project Comments'
        DataBinding.FieldName = 'ProposalComments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvProjectViewProjectStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvProjectViewProjectApprovedDrawingsVersionStatus: TcxGridDBColumn
        Caption = 'Base House Drawings'
        DataBinding.FieldName = 'ApprovedDrawingsVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewProjectApprovedDrawingsVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewProjectContractAddendumVersionStatus: TcxGridDBColumn
        Caption = 'Base House Contract'
        DataBinding.FieldName = 'ContractAddendumVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewProjectContractAddendumVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewProjectOptionsPricingVersionStatus: TcxGridDBColumn
        Caption = 'Options Pricing'
        DataBinding.FieldName = 'OptionsPricingVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewProjectOptionsPricingVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewProjectMerchandisingDrawingsVersionStatus: TcxGridDBColumn
        Caption = 'Merchandising Drawings'
        DataBinding.FieldName = 'MerchandisingDrawingsVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewProjectMerchandisingDrawingsVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewProjectBuyerOptionsVersionStatus: TcxGridDBColumn
        Caption = 'Buyer Options Catalog'
        DataBinding.FieldName = 'BuyerOptionsVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewProjectBuyerOptionsVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewProjectAPCSpecificationsVersionStatus: TcxGridDBColumn
        Caption = 'APC Specifications'
        DataBinding.FieldName = 'APCSpecificationsVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewProjectAPCSpecificationsVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewProjectMasterContractVersionStatus: TcxGridDBColumn
        Caption = 'Master Contract'
        DataBinding.FieldName = 'MasterContractVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewProjectMasterContractVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewProjectMasterCabinetFileVersionStatus: TcxGridDBColumn
        Caption = 'Master Cabinet File'
        DataBinding.FieldName = 'MasterCabinetFileVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewProjectMasterCabinetFileVersionStatusStylesGetContentStyle
        Width = 90
      end
      object tvProjectViewProjectFieldMeasureBooksVersionStatus: TcxGridDBColumn
        Caption = 'Field Measure Books'
        DataBinding.FieldName = 'FieldMeasureBooksVersionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProjectViewProjectFieldMeasureBooksVersionStatusStylesGetContentStyle
        Width = 90
      end
    end
    object tvMasterCabinetFiles: TcxGridDBTableView
      OnDblClick = tvMasterCabinetFilesDblClick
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
      OnEditing = tvMasterCabinetFilesEditing
      DataController.DataSource = dsMasterCabinetFiles
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvMasterCabinetFilesProjectName
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvMasterCabinetFilesNoOfPlans
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvMasterCabinetFilesLotsActive
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvMasterCabinetFilesLotsAssigned
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvMasterCabinetFilesLotsShipped
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvMasterCabinetFilesProjectName
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvMasterCabinetFilesNoOfPlans
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvMasterCabinetFilesLotsActive
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvMasterCabinetFilesLotsAssigned
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvMasterCabinetFilesLotsShipped
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvCustomersCustomDrawColumnHeader
      object tvMasterCabinetFilesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMasterCabinetFilesProjectID: TcxGridDBColumn
        Caption = 'Project ID'
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        GroupSummaryAlignment = taRightJustify
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMasterCabinetFilesPCOID: TcxGridDBColumn
        Caption = 'PCO ID'
        DataBinding.FieldName = 'PCOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMasterCabinetFilesPCONumber: TcxGridDBColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvMasterCabinetFilesDescription: TcxGridDBColumn
        Caption = 'PCO Comment'
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvMasterCabinetFilesBuilderName: TcxGridDBColumn
        Caption = 'Builder Name'
        DataBinding.FieldName = 'BuilderName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMasterCabinetFilesProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 150
      end
      object tvMasterCabinetFilesCurrentPCO: TcxGridDBColumn
        Caption = 'Current PCO'
        DataBinding.FieldName = 'CurrentPCO'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvMasterCabinetFilesCurrentVersion: TcxGridDBColumn
        Caption = 'Current Version'
        DataBinding.FieldName = 'CurrentVersion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvMasterCabinetFilesNoOfPlans: TcxGridDBColumn
        Caption = '# of Plans'
        DataBinding.FieldName = 'NoOfPlans'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 65
      end
      object tvMasterCabinetFilesLotsAssigned: TcxGridDBColumn
        Caption = '# of Lots Assigned'
        DataBinding.FieldName = 'LotsAssigned'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMasterCabinetFilesLotsShipped: TcxGridDBColumn
        Caption = '# of Lots Shipped'
        DataBinding.FieldName = 'LotsShipped'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMasterCabinetFilesLotsActive: TcxGridDBColumn
        Caption = '# of Lots Active'
        DataBinding.FieldName = 'LotsActive'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMasterCabinetFilesComments: TcxGridDBColumn
        Caption = 'Version Comment'
        DataBinding.FieldName = 'MasterCabinetFilesComment'
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvMasterCabinetFilesVersionOverallStatus: TcxGridDBColumn
        Caption = 'Version Overall Status'
        DataBinding.FieldName = 'VersionOverallStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMasterCabinetFilesOverallStatus: TcxGridDBColumn
        Caption = 'Overall Status'
        DataBinding.FieldName = 'OverallStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Styles.OnGetContentStyle = tvMasterCabinetFilesOverallStatusStylesGetContentStyle
        Width = 100
      end
      object tvMasterCabinetFilesBaseDrawingsStatus: TcxGridDBColumn
        Caption = 'Base Drawings Status'
        DataBinding.FieldName = 'BaseDrawingsStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMasterCabinetFilesMerchandisingDrawingsStatus: TcxGridDBColumn
        Caption = 'Merch. Drawings Status'
        DataBinding.FieldName = 'MerchandisingDrawingsStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMasterCabinetFilesReverseDrawingsStatus: TcxGridDBColumn
        Caption = 'Reverse Drawings Status'
        DataBinding.FieldName = 'ReverseDrawingsStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMasterCabinetFilesCompleteDate: TcxGridDBColumn
        Caption = 'Project Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object tvCompetitors: TcxGridDBTableView
      OnCellClick = tvCompetitorsCellClick
      OnEditing = tvCompetitorsEditing
      DataController.DataSource = dsCompetitors
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvCompetitorsCompanyName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvCompetitorsCompanyName
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.AlwaysShowEditor = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvCustomersCustomDrawColumnHeader
      object tvCompetitorsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCompetitorsCompanyName: TcxGridDBColumn
        Caption = 'Company Name'
        DataBinding.FieldName = 'CompanyName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 254
      end
      object tvCompetitorsPlantLocations: TcxGridDBColumn
        Caption = 'Locations'
        DataBinding.FieldName = 'PlantLocations'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 207
      end
      object tvCompetitorsWebSiteURL: TcxGridDBColumn
        Caption = 'Web Site'
        DataBinding.FieldName = 'WebSiteURL'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 236
      end
      object tvCompetitorsYearlyRevenue: TcxGridDBColumn
        Caption = 'Yearly Revenue'
        DataBinding.FieldName = 'YearlyRevenue'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 99
      end
      object tvCompetitorsNumberOfEmployees: TcxGridDBColumn
        Caption = '# of Employees'
        DataBinding.FieldName = 'NumberOfEmployees'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCompetitorsPlantSquareFootage: TcxGridDBColumn
        Caption = 'Plant Sq. Footage'
        DataBinding.FieldName = 'PlantSquareFootage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCompetitorsMakeDistributeCabinets: TcxGridDBColumn
        Caption = 'Make / Distribute Cabinets'
        DataBinding.FieldName = 'MakeDistributeCabinets'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCompetitorsPriceComparison: TcxGridDBColumn
        Caption = 'Price Comparison'
        DataBinding.FieldName = 'PriceComparison'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCompetitorsQualityComparison: TcxGridDBColumn
        Caption = 'Quality Comparison'
        DataBinding.FieldName = 'QualityComparison'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCompetitorsOtherBids: TcxGridDBColumn
        Caption = 'Other Bids'
        DataBinding.FieldName = 'OtherBids'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvProdSchedule: TcxGridLevel
      GridView = tvSelectionsProcess
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1010
    Height = 89
    Align = alTop
    TabOrder = 3
    ExplicitWidth = 658
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 213
      Height = 87
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clMenuBar
      DrawingStyle = dsGradient
      GradientEndColor = clBtnFace
      GradientStartColor = clBtnFace
      Images = dmProdSchedule.imgList
      ParentColor = False
      TabOrder = 0
      Transparent = True
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRefreshGridClick
        GridLink = grdProdSchedule
      end
      object btnResetGrid: TPCTResetGrid
        Left = 41
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = btnResetGridClick
        GridLink = grdProdSchedule
      end
      object btnSep1: TToolButton
        Left = 82
        Top = 0
        Width = 8
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 90
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrint'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreView: TPCTPrintPreview
        Left = 131
        Top = 0
        Hint = 'Print Preview'
        Caption = 'btnPrintPreView'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintSetUp: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'btnPrintSetUp'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnSep2: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'btnSep2'
        ImageIndex = 0
        Wrap = True
        Style = tbsSeparator
      end
      object btnCollapse: TPCTCollapseAll
        Left = 0
        Top = 47
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapse'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProdSchedule
      end
      object btnExpand: TPCTExpandAll
        Left = 41
        Top = 47
        Hint = 'Expand All Groups'
        Caption = 'btnExpand'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProdSchedule
      end
      object btnSep3: TToolButton
        Left = 82
        Top = 47
        Width = 8
        Caption = 'btnSep3'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 90
        Top = 47
        Hint = 'Export to Excel'
        Caption = 'btnExport'
        ImageIndex = 34
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportClick
      end
      object btnSep4: TToolButton
        Left = 131
        Top = 47
        Width = 8
        Caption = 'btnSep4'
        ImageIndex = 31
        Style = tbsSeparator
      end
    end
    object btnPostDelivery: TcxButton
      Left = 1062
      Top = 1
      Width = 41
      Height = 87
      Hint = 'Post Delivery'
      Align = alLeft
      OptionsImage.ImageIndex = 11
      OptionsImage.Images = dmProdSchedule.imgList
      TabOrder = 4
      OnClick = btnPostDeliveryClick
    end
    object gbDeliverySchedule: TGroupBox
      Left = 214
      Top = 1
      Width = 408
      Height = 87
      Align = alLeft
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 1
      object Label5: TLabel
        Left = 5
        Top = 13
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = ' Contractor:'
        Color = clActiveBorder
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object Label6: TLabel
        Left = 211
        Top = 13
        Width = 38
        Height = 13
        Alignment = taRightJustify
        Caption = 'Project:'
        Color = clActiveBorder
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object btnResetDelivery: TcxButton
        Left = 381
        Top = 10
        Width = 22
        Height = 19
        Hint = 'Clear Filters'
        LookAndFeel.Kind = lfUltraFlat
        LookAndFeel.SkinName = ''
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D360400000000000036000000280000001000000010000000010020000000
          000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00404040FF606060FF808080FF808080FF808080FF6060
          60FF404040FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00202020FF202060FF20209FFF0000BFFF0000BFFF0000BFFF20209FFF4040
          80FF808080FF606060FF202020FFFFFFFF00FFFFFF00FFFFFF00FFFFFF000000
          20FF20209FFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF20209FFF606080FF808080FF202020FFFFFFFF00FFFFFF00000020FF0000
          DFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000DFFF606080FF606060FFFFFFFF00FFFFFF0000007FFF0000
          FFFF0000FFFF3F3FFFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF3F3F
          FFFF0000FFFF0000FFFF20209FFF808080FF404040FF000040FF0000FFFF0000
          FFFF3F3FFFFFFFFFFF00BFBFFFFF0000FFFF0000FFFF0000FFFFBFBFFFFFFFFF
          FF003F3FFFFF0000FFFF0000FFFF404080FF606060FF00007FFF0000FFFF0000
          FFFF0000FFFFBFBFFFFFFFFFFF00BFBFFFFF0000FFFFBFBFFFFFFFFFFF00BFBF
          FFFF0000FFFF0000FFFF0000FFFF20209FFF808080FF0000BFFF0000FFFF0000
          FFFF0000FFFF0000FFFFBFBFFFFFFFFFFF00FFFFFF00FFFFFF00BFBFFFFF0000
          FFFF0000FFFF0000FFFF0000FFFF0000BFFF808080FF0000BFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF000000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF0000BFFF808080FF0000BFFF0000FFFF0000
          FFFF0000FFFF0000FFFFBFBFFFFFFFFFFF00FFFFFF00FFFFFF00BFBFFFFF0000
          FFFF0000FFFF0000FFFF0000FFFF0000BFFF606060FF00007FFF0000FFFF0000
          FFFF0000FFFFBFBFFFFFFFFFFF00BFBFFFFF0000FFFFBFBFFFFFFFFFFF00BFBF
          FFFF0000FFFF0000FFFF0000FFFF20209FFF404040FF000040FF0000FFFF0000
          FFFF3F3FFFFFFFFFFF00BFBFFFFF0000FFFF0000FFFF0000FFFFBFBFFFFFFFFF
          FF003F3FFFFF0000FFFF0000FFFF202060FFFFFFFF00FFFFFF0000007FFF0000
          FFFF0000FFFF3F3FFFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF3F3F
          FFFF0000FFFF0000FFFF20209FFF202020FFFFFFFF00FFFFFF00000020FF0000
          DFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000DFFF000020FFFFFFFF00FFFFFF00FFFFFF00FFFFFF000000
          20FF00007FFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF00007FFF000020FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00000040FF00007FFF0000BFFF0000BFFF0000BFFF00007FFF0000
          40FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        OptionsImage.Spacing = 0
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Butt'
        Font.Style = []
        ParentFont = False
        OnClick = btnResetDeliveryClick
      end
      object cbContractorDelivery: TcxLookupComboBox
        Left = 70
        Top = 10
        Properties.DropDownWidth = 200
        Properties.KeyFieldNames = 'Contractor'
        Properties.ListColumns = <
          item
            FieldName = 'Contractor'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsContractorList
        Properties.OnChange = cbContractorDeliveryPropertiesChange
        Properties.OnCloseUp = cbContractorDeliveryPropertiesCloseUp
        Properties.OnEditValueChanged = cbContractorDeliveryPropertiesEditValueChanged
        TabOrder = 1
        Width = 132
      end
      object cbProjectList: TcxLookupComboBox
        Left = 252
        Top = 9
        Properties.Alignment.Horz = taCenter
        Properties.DropDownWidth = 200
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'ProjectName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsProjectList
        Properties.OnCloseUp = cbContractorDeliveryPropertiesCloseUp
        Properties.OnEditValueChanged = cbOwnerDeliveryPropertiesEditValueChanged
        TabOrder = 2
        Width = 124
      end
    end
    object gbMasterChangeLog: TGroupBox
      Left = 702
      Top = 1
      Width = 360
      Height = 87
      Align = alLeft
      Caption = 'Weekly Delivery Notes'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 3
      object Label7: TLabel
        Left = 5
        Top = 16
        Width = 42
        Height = 13
        Alignment = taRightJustify
        Caption = 'Contact:'
        Color = clActiveBorder
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object Label8: TLabel
        Left = 107
        Top = 16
        Width = 54
        Height = 13
        Alignment = taRightJustify
        Caption = 'Comments:'
        Color = clActiveBorder
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object edContact: TcxTextEdit
        Left = 48
        Top = 13
        TabOrder = 0
        Width = 56
      end
      object edComments: TcxTextEdit
        Left = 160
        Top = 13
        TabOrder = 1
        Width = 193
      end
    end
    object pnlCopyButton: TPanel
      Left = 622
      Top = 1
      Width = 80
      Height = 87
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 2
      object btnCopySiteReadyDates: TButton
        Left = 4
        Top = 2
        Width = 72
        Height = 35
        Caption = 'Copy Site Ready Dates'
        TabOrder = 0
        WordWrap = True
        OnClick = btnCopySiteReadyDatesClick
      end
    end
    object gbGridView: TGroupBox
      Left = 1103
      Top = 1
      Width = 213
      Height = 87
      Align = alLeft
      Caption = 'Grid View'
      TabOrder = 5
      object cbPCOView: TcxComboBox
        Left = 6
        Top = 13
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'All'
          'Base House Contract'
          'Options Pricing'
          'Base House Drawings'
          'Merchandinsing Drawings'
          'APC Specifications'
          'Buyer Options Catalog'
          'Master Cabinet Files'
          'Master Contract'
          'Field Measure Books')
        TabOrder = 0
        Text = 'cbPCOView'
        Width = 60
      end
      object cbLotStatus: TcxComboBox
        Left = 73
        Top = 13
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Lot Load'
          'Selections Processing')
        Properties.OnChange = cbLotStatusPropertiesChange
        TabOrder = 1
        Text = 'cbLotStatus'
        Visible = False
        Width = 60
      end
      object cbSelectionsView: TcxComboBox
        Left = 141
        Top = 13
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Default View'
          'Selection Meeting'
          'Trumark')
        Properties.OnChange = cbSelectionsViewPropertiesChange
        TabOrder = 2
        Text = 'cbSelectionsView'
        Width = 60
      end
      object cbProjectSetupView: TcxComboBox
        Left = 6
        Top = 40
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Stage View'
          'Project View')
        Properties.OnChange = cbProjectSetupViewPropertiesChange
        TabOrder = 3
        Text = 'cbPCOView'
        Width = 60
      end
    end
    object btnJobAdd: TcxButton
      Left = 1368
      Top = 7
      Width = 100
      Height = 25
      Caption = 'Job Add'
      TabOrder = 6
      OnClick = btnJobAddClick
    end
    object btnExceptions: TcxButton
      Left = 1368
      Top = 34
      Width = 100
      Height = 25
      Caption = 'Exceptions (0)'
      PopupMenu = pmExceptions
      TabOrder = 7
      OnClick = btnExceptionsClick
    end
    object btnJobAudits: TcxButton
      Left = 1474
      Top = 7
      Width = 105
      Height = 25
      Caption = 'Action Needed'
      TabOrder = 8
      OnClick = btnJobAuditsClick
    end
    object btnTaskSchedule: TcxButton
      Left = 1474
      Top = 34
      Width = 105
      Height = 25
      Caption = 'Task Schedule (0)'
      TabOrder = 9
      OnClick = btnTaskScheduleClick
    end
    object btnSchedulingView: TcxButton
      Left = 1585
      Top = 7
      Width = 100
      Height = 25
      Caption = 'Scheduling View'
      TabOrder = 10
      OnClick = btnSchedulingViewClick
    end
    object btnRequestforAction: TcxButton
      Left = 1585
      Top = 34
      Width = 100
      Height = 25
      Caption = 'Request for Action'
      TabOrder = 11
      OnClick = btnRequestforActionClick
    end
    object btnTimeTracking: TcxButton
      Left = 1691
      Top = 7
      Width = 100
      Height = 25
      Caption = 'Time Tracking'
      TabOrder = 12
      OnClick = btnTimeTrackingClick
    end
    object btnPCOs: TcxButton
      Left = 1691
      Top = 34
      Width = 100
      Height = 25
      Caption = 'PCOs'
      TabOrder = 13
      OnClick = btnPCOsClick
    end
    object btnUnAssignedErrors: TcxButton
      Left = 1368
      Top = 61
      Width = 120
      Height = 25
      Caption = 'Unassigned  Errors (0)'
      TabOrder = 14
      Visible = False
      OnClick = btnUnAssignedErrorsClick
    end
    object btnMasterFileEdits: TcxButton
      Left = 1504
      Top = 61
      Width = 120
      Height = 25
      Caption = 'Master File Edits (0)'
      TabOrder = 15
      OnClick = btnMasterFileEditsClick
    end
    object btnPOQtys: TcxButton
      Left = 1640
      Top = 61
      Width = 125
      Height = 25
      Caption = 'PO'#39's Needing Qtys (0)'
      TabOrder = 16
      OnClick = btnPOQtysClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 328
    Top = 220
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 376
    Top = 220
  end
  inherited tmrCheckUpdate: TTimer
    Left = 280
    Top = 220
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 92
    Top = 208
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 408
    Top = 40
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdProdSchedule
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 200
      PrinterPage.Margins.Left = 200
      PrinterPage.Margins.Right = 200
      PrinterPage.Margins.Top = 200
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45768.452643368060000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdProdSchedule
    PopupMenus = <>
    Left = 160
    Top = 758
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 648
    Top = 280
  end
  object JvMainMenu1: TJvMainMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 468
    Top = 197
    object Reports1: TMenuItem
      Caption = 'Reports'
      object BiddingReports1: TMenuItem
        Caption = 'Bidding Reports'
        object ContractorFollowup1: TMenuItem
          Caption = 'Contractor Follow-up'
          OnClick = ContractorFollowup1Click
        end
        object BidReport1: TMenuItem
          Caption = 'Bid Report'
          OnClick = BidReport1Click
        end
        object BidFollowUp1: TMenuItem
          Caption = 'Bid Follow Up'
          OnClick = BidFollowUp1Click
        end
        object ProductionProposalReport1: TMenuItem
          Caption = 'Production Proposal Report'
          OnClick = ProductionProposalReport1Click
        end
        object ArchitecturalandDesignerPlansReport1: TMenuItem
          Caption = 'Architectural and Designer Plans Report'
          OnClick = ArchitecturalandDesignerPlansReport1Click
        end
        object ProjectDesignStandardsReport1: TMenuItem
          Caption = 'Project Design Standards Report'
          OnClick = ProjectDesignStandardsReport1Click
        end
        object ProductionCloseRatioReport1: TMenuItem
          Caption = 'Production Close Ratio Report'
          OnClick = ProductionCloseRatioReport1Click
        end
      end
      object SalesReports1: TMenuItem
        Caption = 'Sales Reports'
        object SalesReport1: TMenuItem
          Caption = 'Sales Report'
          OnClick = SalesReport1Click
        end
        object ProjectChangeOrderReport1: TMenuItem
          Caption = 'Project Change Order Report'
          OnClick = ProjectChangeOrderReport1Click
        end
        object LotStatusReport1: TMenuItem
          Caption = 'Lot Status Report'
          OnClick = LotStatusReport1Click
        end
        object SalesOverviewReport1: TMenuItem
          Caption = 'Sales Overview Report'
          OnClick = SalesOverviewReport1Click
        end
        object SalesActivityReport1: TMenuItem
          Caption = 'Production Sales Activity Report'
          OnClick = SalesActivityReport1Click
        end
        object RetailSales1: TMenuItem
          Caption = 'Retail Sales'
          OnClick = RetailSales1Click
        end
        object ProductionSelectionsReport1: TMenuItem
          Caption = 'Production Selections Report'
          OnClick = ProductionSelectionsReport1Click
        end
        object OptionTakeRateReport1: TMenuItem
          Caption = 'Option Take Rate Report'
          OnClick = OptionTakeRateReport1Click
        end
        object ProductionOptionCategoryPriceReport1: TMenuItem
          Caption = 'Production Option Category Price Report'
          OnClick = ProductionOptionCategoryPriceReport1Click
        end
        object SelectionsCompleteReport1: TMenuItem
          Caption = 'Selections Complete Audit Report'
          OnClick = SelectionsCompleteReport1Click
        end
      end
      object ProcessingReports1: TMenuItem
        Caption = 'Processing Reports'
        object GreenFolderComplete1: TMenuItem
          Caption = 'Green Folder Complete'
          OnClick = GreenFolderComplete1Click
        end
        object FinalizedSalesReport1: TMenuItem
          Caption = 'Finalized Sales'
          OnClick = FinalizedSalesReport1Click
        end
        object BuilderMarginAmountReport1: TMenuItem
          Caption = 'Builder Margin Amount Report'
          OnClick = BuilderMarginAmountReport1Click
        end
        object LateChangesReport1: TMenuItem
          Caption = 'Late Changes Report'
          OnClick = LateChangesReport1Click
        end
        object MasterChangeLogReport1: TMenuItem
          Caption = 'Master Change Log Report'
          OnClick = MasterChangeLogReport1Click
        end
        object ProductionLotsForecastReport1: TMenuItem
          Caption = 'Production Delivery Forecast Report'
          OnClick = ProductionLotsForecastReport1Click
        end
        object SiteIssuesReport1: TMenuItem
          Caption = 'Site Concerns Report'
          OnClick = SiteIssuesReport1Click
        end
        object SiteConcernsSummaryReport1: TMenuItem
          Caption = 'Site Concerns Summary Report'
          OnClick = SiteConcernsSummaryReport1Click
        end
        object ProductionSalesIssueDetailReport1: TMenuItem
          Caption = 'Sales Issue Detail Report'
          OnClick = ProductionSalesIssueDetailReport1Click
        end
        object SalesIssuesSummaryReport1: TMenuItem
          Caption = 'Sales Issues Summary Report'
          OnClick = SalesIssuesSummaryReport1Click
        end
      end
      object ProjectSetupReports1: TMenuItem
        Caption = 'Project Setup Reports'
        object PCOChangelogReport1: TMenuItem
          Caption = 'PCO Changelog Report'
          OnClick = PCOChangelogReport1Click
        end
        object MasterCabinetFileEditReport1: TMenuItem
          Caption = 'Master Cabinet File Edit Report'
          OnClick = MasterCabinetFileEditReport1Click
        end
      end
      object OutsideServicesReport1: TMenuItem
        Caption = 'Outside Services Report'
        object InstallScorecardReport1: TMenuItem
          Caption = 'Install Scorecard'
          OnClick = InstallScorecardReport1Click
        end
        object MISCCharges1: TMenuItem
          Caption = 'MISC Charges'
          OnClick = MISCCharges1Click
        end
      end
      object imetrackingReports1: TMenuItem
        Caption = 'Time Tracking Reports'
        object ProductionTimeAuditReport1: TMenuItem
          Caption = 'Production Time Audit Report'
          OnClick = ProductionTimeAuditReport1Click
        end
        object ProductionTaskTimeReport1: TMenuItem
          Caption = 'Production Task Time Report'
          OnClick = ProductionTaskTimeReport1Click
        end
      end
    end
    object Forms1: TMenuItem
      Caption = 'Tools'
      object NameReferenceTable1: TMenuItem
        Caption = 'Name Reference Table'
        OnClick = NameReferenceTable1Click
      end
      object ProjectContacts1: TMenuItem
        Caption = 'Project Contacts'
        Visible = False
        OnClick = ProjectContacts1Click
      end
      object ProjectSetup1: TMenuItem
        Caption = 'Project Setup'
        OnClick = ProjectSetup1Click
      end
      object Projects1: TMenuItem
        Caption = 'Project Schedule'
        OnClick = Projects1Click
      end
      object OptionsProgramLists1: TMenuItem
        Caption = 'Options Program Lists'
        object CompanyOptions1: TMenuItem
          Caption = 'Company Options'
          OnClick = CompanyOptions1Click
        end
        object BuilderOptionPrograms1: TMenuItem
          Caption = 'Builder Option Programs'
          OnClick = BuilderOptionPrograms1Click
        end
        object WoodType1: TMenuItem
          Caption = 'Wood Type'
          OnClick = WoodType1Click
        end
        object Finish1: TMenuItem
          Caption = 'Finish'
          OnClick = Finish1Click
        end
        object FinishesGroup1: TMenuItem
          Caption = 'Finishes Group'
          OnClick = FinishesGroup1Click
        end
        object DoorStyles1: TMenuItem
          Caption = 'Door Styles'
          OnClick = DoorStyles1Click
        end
        object WoodTypeFinishes1: TMenuItem
          Caption = 'Wood Type / Finishes'
          OnClick = WoodTypeFinishes1Click
        end
        object WoodTypeDoorStyles1: TMenuItem
          Caption = 'Wood Type / Door Styles'
          OnClick = WoodTypeDoorStyles1Click
        end
        object HardwareSKUs1: TMenuItem
          Caption = 'Hardware SKUs'
          OnClick = HardwareSKUs1Click
        end
      end
      object Departments1: TMenuItem
        Caption = 'Departments'
        OnClick = Departments1Click
      end
      object asks1: TMenuItem
        Caption = 'Tasks'
        OnClick = asks1Click
      end
      object PMList1: TMenuItem
        Caption = 'Dept. Employee Pick from List'
        OnClick = PMList1Click
      end
      object ContractAmendments1: TMenuItem
        Caption = 'Base House Contracts'
        OnClick = ContractAmendments1Click
      end
      object ProjectRevisionCategories1: TMenuItem
        Caption = 'Project Revision Categories'
        OnClick = ProjectRevisionCategories1Click
      end
      object PrintSchedules1: TMenuItem
        Caption = 'Print Schedules'
        OnClick = PrintSchedules1Click
      end
      object PCOCategories1: TMenuItem
        Caption = 'PCO Categories'
        OnClick = PCOCategories1Click
      end
      object PCOCategoryItemsTasks1: TMenuItem
        Caption = 'PCO Category Items / Tasks'
        OnClick = PCOCategoryItemsTasks1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object SelectionHoldMoveDates1: TMenuItem
        Caption = 'Selection Hold && Construction Hold Dates'
        OnClick = SelectionHoldMoveDates1Click
      end
      object LotStatus1: TMenuItem
        Caption = 'Lot Status'
        OnClick = LotStatus1Click
      end
      object ClosingReportStatus1: TMenuItem
        Caption = 'Closing Report Status'
        OnClick = ClosingReportStatus1Click
      end
      object BalanceLoadJobs1: TMenuItem
        Caption = 'Balance Load Jobs'
        OnClick = BalanceLoadJobs1Click
      end
      object BuilderBillingProfiles1: TMenuItem
        Caption = 'Builder Billing Profiles'
        OnClick = BuilderBillingProfiles1Click
      end
    end
    object Productlines1: TMenuItem
      Caption = 'Product Lines'
      object Include1: TMenuItem
        Caption = 'Include'
        OnClick = Include1Click
      end
      object Exclude1: TMenuItem
        Caption = 'Exclude'
        Checked = True
        OnClick = Exclude1Click
      end
    end
    object Modules1: TMenuItem
      Caption = 'Modules'
      object FieldMeasureRequired1: TMenuItem
        Caption = 'Field Measure Required'
        OnClick = FieldMeasureRequired1Click
      end
      object SelectionsStages1: TMenuItem
        Caption = 'Selections Stages'
        OnClick = SelectionsStages1Click
      end
      object ProductionCustomerName1: TMenuItem
        Caption = 'Production Customer Name'
        OnClick = ProductionCustomerName1Click
      end
      object ProjectTypes1: TMenuItem
        Caption = 'Project Types'
        OnClick = ProjectTypes1Click
      end
      object UpgradesProgram1: TMenuItem
        Caption = 'Upgrades Program'
        OnClick = UpgradesProgram1Click
      end
      object MerchandizingOpportunities1: TMenuItem
        Caption = 'Merchandizing Opportunities'
        OnClick = MerchandizingOpportunities1Click
      end
      object ProposalChangeOrderStatus1: TMenuItem
        Caption = 'Proposal / Change Order Status'
        OnClick = ProposalChangeOrderStatus1Click
      end
    end
  end
  object spUpdateLinkToPOPDF: TADOStoredProc
    Connection = dmProdSchedule.dbMPCS
    ProcedureName = 'spUpdateLinkToPOPDF;1'
    Parameters = <>
    Left = 404
    Top = 292
  end
  object popProjectLogTT: TPopupMenu
    OnPopup = popProjectLogTTPopup
    Left = 84
    Top = 268
    object PCOs1: TMenuItem
      Caption = 'PCOs'
      OnClick = PCOs1Click
    end
    object ViewTaskTracking: TMenuItem
      Caption = 'View Production Tasks'
      OnClick = ViewTaskTrackingClick
    end
    object askTime2: TMenuItem
      Caption = 'Task Time'
      OnClick = askTime2Click
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Caption = 'Project Comments'
      OnClick = N5Click
    end
  end
  object spUpdateProductionStages: TADOStoredProc
    Connection = dmProdSchedule.dbMPCS
    ProcedureName = 'spUpdateProductionStages;1'
    Parameters = <>
    Left = 404
    Top = 348
  end
  object spProductionDaysBetween: TADOStoredProc
    Connection = dmProdSchedule.dbMPCS
    ProcedureName = 'spProductionDaysBetween;1'
    Parameters = <>
    Left = 404
    Top = 404
  end
  object JvCreateProcess1: TJvCreateProcess
    Left = 744
    Top = 216
  end
  object qryCustomers: TADOQuery
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT '
      #9'C.*'
      #9',BFL.DocsAvailable'
      'FROM vContractorView C'
      
        #9'LEFT OUTER JOIN (SELECT BusinessName, COUNT(*) AS DocsAvailable' +
        ' FROM BusinessFolderLink GROUP BY BusinessName) BFL ON BFL.Busin' +
        'essName = C.Name')
    Left = 335
    Top = 696
  end
  object dsCustomers: TDataSource
    DataSet = qryCustomers
    Left = 344
    Top = 752
  end
  object qryDesigners: TADOQuery
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM vDesignerView')
    Left = 544
    Top = 360
  end
  object dsDesigners: TDataSource
    DataSet = qryDesigners
    Left = 576
    Top = 360
  end
  object qryArchitects: TADOQuery
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM vArchitectView')
    Left = 544
    Top = 424
  end
  object dsArchitects: TDataSource
    DataSet = qryArchitects
    Left = 584
    Top = 424
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 776
    Top = 320
  end
  object qryProductionBidLog: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM vProductionBidLog'
    Parameters = <>
    Left = 431
    Top = 696
  end
  object dsProductionBidLog: TDataSource
    DataSet = qryProductionBidLog
    Left = 432
    Top = 752
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 37749256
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
  object pmPeriod: TPopupMenu
    Images = imgLstSortGlyphs
    Left = 90
    Top = 701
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
  object qryContractorList: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT'#13#10#9'C.Name AS Contractor'#13#10#9',1 As SortBy'#13#10'FROM dbo.' +
      'PCJobData JD'#13#10#9'INNER JOIN dbo.customteamlog CTL ON JD.ID = CTL.j' +
      'obnum'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10 +
      'WHERE (JD.Sales_Initial = '#39'PD'#39')'#13#10#9'AND (JD.Approved_Sales IS NOT ' +
      'NULL)'#13#10#9'AND (JD.Shipped IS NULL)'#13#10#9'AND (CTL.bidresultdate IS NUL' +
      'L)'#13#10#9'AND (CTL.Lost_Sales_Date IS NULL)'#13#10#13#10#9'OR (JD.Sales_Initial ' +
      '= '#39'PD'#39')'#13#10#9'AND (JD.Approved_Sales IS NOT NULL)'#13#10#9'AND (JD.Shipped ' +
      '>= '#39'1/1/21'#39')'#13#10#9'AND (CTL.bidresultdate IS NULL)'#13#10#9'AND (CTL.Lost_S' +
      'ales_Date IS NULL)'#13#10'UNION '#13#10'SELECT '#39'View All'#39', 0'#13#10'ORDER BY SortB' +
      'y, Contractor'
    Parameters = <>
    Left = 688
    Top = 536
  end
  object qryProjectList: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @CONTRACTOR VARCHAR(150) = :Contractor'#13#10'DECLARE @FOUND I' +
      'NT = 0'#13#10#13#10'IF (LEN(ISNULL(@CONTRACTOR,'#39#39')) = 0) OR (@CONTRACTOR =' +
      ' '#39'View All'#39')'#13#10'BEGIN'#13#10#9'SELECT NULL AS ID, '#39'View All'#39' AS ProjectNa' +
      'me, NULL AS Contractor'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'SET @FOUND = '#13#10#9#9'(SEL' +
      'ECT COUNT(PP.ID)'#13#10#9#9' FROM ProductProjects PP'#13#10#9#9#9'INNER JOIN (SEL' +
      'ECT ID, Name FROM Contractor) C ON C.ID = PP.BuilderID'#13#10#9#9' WHERE' +
      ' C.Name LIKE @CONTRACTOR)'#13#10#9'IF @FOUND > 0'#13#10#9'BEGIN'#13#10#9#9'SELECT '#13#10#9#9 +
      #9'PP.ID'#13#10#9#9#9',PP.ProjectName'#13#10#9#9#9',C.Name AS Contractor'#13#10#9#9#9',1 AS S' +
      'ortOrder'#13#10#9#9'FROM ProductProjects PP'#13#10#9#9#9'INNER JOIN (SELECT ID, N' +
      'ame FROM Contractor) C ON C.ID = PP.BuilderID'#13#10#9#9'WHERE C.Name LI' +
      'KE @CONTRACTOR'#13#10#9#9'UNION ALL'#13#10#9#9'SELECT NULL AS ID, '#39'View All'#39' AS ' +
      'ProjectName, NULL AS Contractor, 0 AS SortOrder'#13#10#9#9'ORDER BY Sort' +
      'Order, ProjectName'#13#10#9'END'#13#10#9'ELSE'#13#10#9'BEGIN'#13#10#9#9'SELECT NULL AS ID, '#39'N' +
      'o Projects'#39' AS ProjectName, NULL AS Contractor'#13#10#9'END'#13#10'END'
    Parameters = <
      item
        Name = 'Contractor'
        DataType = ftString
        Size = 150
        Value = 'BrookField'
      end>
    Left = 648
    Top = 608
  end
  object dsContractorList: TDataSource
    DataSet = qryContractorList
    Left = 720
    Top = 536
  end
  object dsProjectList: TDataSource
    DataSet = qryProjectList
    Left = 680
    Top = 608
  end
  object datFinalizePriority: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT TOP 100 PSV.*'#13#10#9',(SELECT COUNT(*) FROM Calendar WHERE Cal' +
      'endarDays BETWEEN ISNULL(PSV.Green_Folder_Completed,GETDATE()) A' +
      'ND PSV.Committed_Delivery_Original) AS DaysBetweenGFCandOriCDD'#13#10 +
      #9',CASE WHEN AJ.ApplianceStage IS NULL THEN '#39'No bid'#39' ELSE AJ.Appl' +
      'ianceStage END AS ApplianceStage'#13#10#9',AJ.ApplianceLotStatus'#13#10#9',CAS' +
      'E WHEN CTJ.CounterTopStage IS NULL THEN '#39'No bid'#39' ELSE CTJ.Counte' +
      'rTopStage END AS CounterTopStage'#13#10#9',CTJ.CounterTopLotStatus'#13#10#9',C' +
      'ASE WHEN TJ.TileStage IS NULL THEN '#39'No bid'#39' ELSE TJ.TileStage EN' +
      'D AS TileStage'#13#10#9',TJ.TileLotStatus'#13#10#9',CASE WHEN WDJ.WoodStage IS' +
      ' NULL THEN '#39'No bid'#39' ELSE WDJ.WoodStage END AS WoodStage'#13#10#9',WDJ.W' +
      'oodLotStatus'#13#10#9',CASE WHEN CJ.CarpetStage IS NULL THEN '#39'No bid'#39' E' +
      'LSE CJ.CarpetStage END AS CarpetStage'#13#10#9',CJ.CarpetLotStatus'#13#10#9',C' +
      'ASE WHEN WJ.WindowStage IS NULL THEN '#39'No bid'#39' ELSE WJ.WindowStag' +
      'e END AS WindowStage'#13#10#9',WJ.WindowLotStatus'#13#10#9',TASK.PMTaskHours'#13#10 +
      #9',TASK.SMTaskHours'#13#10#9',TASK.TotalTaskHours'#13#10#9',DATEDIFF(dd,PSV.Sit' +
      'e_Ready_Date,PSV.Committed_Delivery_Date) AS DaysBetweenSiteRead' +
      'yCommitted'#13#10#9',(SELECT '#13#10#9#9'CASE WHEN DATEDIFF(DAY, GETDATE(), PSV' +
      '.Committed_Delivery_Date) >= 0'#13#10#9#9#9#9#9'THEN FLOOR(DATEDIFF(DAY, GE' +
      'TDATE(), PSV.Committed_Delivery_Date) / 7.0)'#13#10#9#9'ELSE CEILING(DAT' +
      'EDIFF(DAY, GETDATE(), PSV.Committed_Delivery_Date) / 7.0)'#13#10#9#9'END' +
      ' AS weeks'#13#10#9#9') AS WeeksFromCommitted'#13#10#9',(SELECT '#13#10#9#9'CASE WHEN DA' +
      'TEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) >= 0'#13#10#9#9#9#9#9'THEN FLOO' +
      'R(DATEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) / 7.0)'#13#10#9#9'ELSE C' +
      'EILING(DATEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) / 7.0)'#13#10#9#9'E' +
      'ND AS weeks'#13#10#9#9') AS WeeksFromSiteReady'#13#10#9',CASE '#13#10#9#9'WHEN PD.Archi' +
      'tecturalLayout = '#39'Standard'#39' THEN StandardGarageLocation '#13#10#9#9'WHEN' +
      ' PD.ArchitecturalLayout = '#39'Reverse'#39' THEN ReverseGarageLocation '#13 +
      #10#9' END AS GarageLocation'#13#10#9',PD.UnitType'#13#10#9',PD.CabOptionsVersion'#13 +
      #10#9',PD.AppSinkCTVersion'#13#10#9',PD.IgnoreSelectionHold'#13#10#9',PD.BuildingN' +
      'umber'#13#10#9',PD.SelectionsReceived'#13#10#9',PD.SelectionsComplete'#13#10#9',V.Fin' +
      'alVersionDate'#13#10#9',V.FinalVersionBy'#13#10#9',PRD.*'#13#10#9',CASE'#13#10#9#9'WHEN PSV.S' +
      'hipped IS NOT NULL THEN '#39'6 - Shipped'#39#13#10#9#9'WHEN PSV.Finalized_Sale' +
      's IS NOT NULL THEN '#39'5 - Manufacturing'#39#13#10#9#9'WHEN PSV.Green_Folder_' +
      'Completed IS NOT NULL THEN '#39'4 - Green Folder Complete'#39#13#10#9#9'WHEN P' +
      'SV.pd_POApproval IS NOT NULL AND PSV.Final_Field_Measure IS NOT ' +
      'NULL THEN '#39'3 - Order Processing'#39#13#10#9#9'WHEN PSV.pd_ConstructionRele' +
      'aseDate IS NOT NULL THEN '#39'2 - Released'#39#13#10#9#9'WHEN PSV.pd_Construct' +
      'ionReleaseDate IS NULL THEN '#39'1 - Unreleased'#39#13#10#9'ELSE '#39'No Stage'#39' E' +
      'ND AS Stage'#13#10#9',CASE WHEN PD.IgnoreSelectionHold = 1'#13#10#9#9#9'AND PSV.' +
      'pd_POApproval IS NULL THEN '#39'Ignore Selection Hold'#39' ELSE CASE WHE' +
      'N PSV.pd_SelectionHold = '#39'Complete'#39' THEN PSV.pd_SelectionHold WH' +
      'EN PSV.Shipped IS NULL'#13#10#9#9#9#9#9'AND PSV.pd_POApproval IS NULL'#13#10#9#9#9#9 +
      #9'AND PSV.Committed_Delivery_Date < DATEADD(ww, P.SelectionHoldWe' +
      'eks, GETDATE())'#13#10#9#9#9#9#9'AND PSV.PART = '#39#39' THEN '#39'Selection Hold'#39' EN' +
      'D '#13#10#9' END AS SelectionStatusNew'#13#10#9',CASE'#13#10#9#9'WHEN ISNULL(LCD.Order' +
      'Processing,0) = 1 AND ISNULL(LCD.OrderProcessingComplete,0) = 0 ' +
      'THEN '#39'0 - Changes Needed'#39' '#13#10#9#9'WHEN PSV.Shipped IS NOT NULL THEN ' +
      #39'5 - Delivered'#39#13#10#9#9'WHEN PSV.Final_Field_Measure IS NOT NULL THEN' +
      ' '#39'4 - Scheduled for Delivery'#39#13#10#9#9'WHEN PSV.Final_Field_Measure IS' +
      ' NULL AND PSV.Committed_Delivery_Date <= (DATEADD(wk,PSV.FieldMe' +
      'asureEndRange, GETDATE())) THEN '#39'3 - Scheduled for Measure'#39#13#10#9#9'W' +
      'HEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN '#39'2 - Release' +
      'd'#39#13#10#9#9'WHEN PD.ProjectedReleaseDate IS NOT NULL AND PSV.pd_Constr' +
      'uctionReleaseDate IS NULL THEN '#39'1.1 - Projected Release'#39#13#10#9#9'WHEN' +
      ' PSV.pd_ConstructionReleaseDate IS NULL THEN '#39'1 - Unreleased'#39#13#10#9 +
      'ELSE '#39'No Stage'#39' END AS DeliveryStage'#13#10#13#10#9',CASE'#13#10#9#9'WHEN PSV.Shipp' +
      'ed IS NOT NULL THEN DATEDIFF(dd, PSV.Shipped, GETDATE())'#13#10#9#9'WHEN' +
      ' PSV.Final_Field_Measure IS NOT NULL THEN  DATEDIFF(dd,PSV.Final' +
      '_Field_Measure , GETDATE())'#13#10#9#9'WHEN PSV.Final_Field_Measure IS N' +
      'ULL AND PSV.Committed_Delivery_Date <= (DATEADD(wk,PSV.FieldMeas' +
      'ureEndRange, GETDATE())) THEN  DATEDIFF(dd, PSV.Committed_Delive' +
      'ry_Date, GETDATE())'#13#10#9#9'WHEN PSV.pd_ConstructionReleaseDate IS NO' +
      'T NULL THEN  DATEDIFF(dd, PSV.pd_ConstructionReleaseDate, GETDAT' +
      'E())'#13#10#9#9'WHEN PD.ProjectedReleaseDate IS NOT NULL AND PSV.pd_Cons' +
      'tructionReleaseDate IS NULL THEN DATEDIFF(dd, PD.ProjectedReleas' +
      'eDate, GETDATE())'#13#10#9#9'WHEN PSV.pd_ConstructionReleaseDate IS NULL' +
      ' THEN DATEDIFF(dd, PSV.LogInDate, GETDATE())'#13#10#9'END AS DaysInDeli' +
      'veryStage'#13#10#13#10#9',CASE '#13#10#9#9'WHEN ISNULL(LCD.OrderProcessing,0) = 1 A' +
      'ND ISNULL(LCD.OrderProcessingComplete,0) = 0 THEN '#39'0 - Changes N' +
      'eeded'#39#13#10#9#9'WHEN PSV.Shipped IS NOT NULL THEN '#39'7 - Shipped'#39#13#10#9#9'WHE' +
      'N PSV.Finalized_Sales IS NOT NULL THEN '#39'6 - Manufacturing'#39#13#10#9#9'WH' +
      'EN PSV.Green_Folder_Completed IS NOT NULL THEN '#39'5 - Green Folder' +
      ' Complete'#39#13#10#9#9'WHEN PSV.Final_Field_Measure IS NOT NULL AND PD.Se' +
      'lectionsComplete IS NOT NULL THEN '#39'4 - Order Processing'#39#13#10#9#9'WHEN' +
      ' PSV.Final_Field_Measure IS NULL AND PD.SelectionsComplete IS NO' +
      'T NULL THEN '#39'3 - Selections Complete'#39#13#10#9#9'WHEN PSV.pd_Constructio' +
      'nReleaseDate IS NOT NULL THEN '#39'2 - Released'#39#13#10#9#9'WHEN PSV.pd_Cons' +
      'tructionReleaseDate IS NULL THEN '#39'1 - Unreleased'#39#13#10#9'ELSE '#39'No Sta' +
      'ge'#39' END AS FinalizedStage'#13#10#13#10#9',CASE '#13#10#9#9'WHEN PSV.Shipped IS NOT ' +
      'NULL THEN DATEDIFF(dd, PSV.Shipped, GETDATE())'#13#10#9#9'WHEN PSV.Final' +
      'ized_Sales IS NOT NULL THEN DATEDIFF(dd, PSV.Finalized_Sales, GE' +
      'TDATE())'#13#10#9#9'WHEN PSV.Green_Folder_Completed IS NOT NULL THEN DAT' +
      'EDIFF(dd, PD.SelectionsComplete, GETDATE())'#13#10#9#9'WHEN PSV.Final_Fi' +
      'eld_Measure IS NOT NULL AND PD.SelectionsComplete IS NOT NULL TH' +
      'EN DATEDIFF(dd, PD.SelectionsComplete, GETDATE())'#13#10#9#9'WHEN PSV.Fi' +
      'nal_Field_Measure IS NULL AND PD.SelectionsComplete IS NOT NULL ' +
      'THEN DATEDIFF(dd, PD.SelectionsComplete, GETDATE())'#13#10#9#9'WHEN PSV.' +
      'pd_ConstructionReleaseDate IS NOT NULL THEN DATEDIFF(dd, PSV.pd_' +
      'ConstructionReleaseDate, GETDATE())'#13#10#9#9'WHEN PSV.pd_ConstructionR' +
      'eleaseDate IS NULL THEN DATEDIFF(dd, PSV.LogInDate, GETDATE())'#13#10 +
      #9' END AS DaysInFinalizedStage'#13#10#9',PSV.pd_POApproval'#13#10#9',(SELECT '#13#10 +
      #9#9'CASE WHEN DATEDIFF(DAY, PSV.pd_POApproval, PSV.Committed_Deliv' +
      'ery_Date) >= 0'#13#10#9#9#9#9#9'THEN FLOOR(DATEDIFF(DAY, PSV.pd_POApproval,' +
      ' PSV.Committed_Delivery_Date) / 7.0)'#13#10#9#9'ELSE CEILING(DATEDIFF(DA' +
      'Y, PSV.pd_POApproval, PSV.Committed_Delivery_Date) / 7.0)'#13#10#9#9'END' +
      ' AS weeks'#13#10#9#9') AS WeeksFromPOCompleteCommittedDelivery'#13#10#9',(SELEC' +
      'T '#13#10#9#9'CASE WHEN DATEDIFF(DAY, PSV.Green_Folder_Completed, PSV.Co' +
      'mmitted_Delivery_Date) >= 0'#13#10#9#9#9#9#9'THEN FLOOR(DATEDIFF(DAY, PSV.G' +
      'reen_Folder_Completed, PSV.Committed_Delivery_Date) / 7.0)'#13#10#9#9'EL' +
      'SE CEILING(DATEDIFF(DAY, PSV.Green_Folder_Completed, PSV.Committ' +
      'ed_Delivery_Date) / 7.0)'#13#10#9#9'END AS weeks'#13#10#9#9') AS WeeksFromGFCCom' +
      'mittedDelivery'#13#10#9',PD.HasStructuralOptions'#13#10#9',PD.StructuralOption' +
      's'#13#10#9',PSV.pd_DaysStartCommit - 7 AS StorageToCommit'#13#10#9',PP.[Plan]'#13 +
      #10#9',PP.PlanName AS ProjectPlanName'#13#10#9',CASE WHEN PSV.Scheduled_For' +
      '_Measure < PSV.CalcScheduledFieldMeasure THEN '#13#10#9' (SELECT COUNT(' +
      'ID) FROM Calendar WHERE OfficeWorkdays = '#39'workday'#39' AND CalendarD' +
      'ays BETWEEN PSV.Scheduled_For_Measure AND PSV.CalcScheduledField' +
      'Measure) * -1'#13#10#9' ELSE'#13#10#9' (SELECT COUNT(ID) FROM Calendar WHERE O' +
      'fficeWorkdays = '#39'workday'#39' AND CalendarDays BETWEEN PSV.CalcSched' +
      'uledFieldMeasure AND PSV.Scheduled_For_Measure) '#13#10#9' END AS DaysB' +
      'etweenCalcScheduledFieldMeasure'#13#10#9',PD.PlanID'#13#10#9',PCO.PCONumber'#13#10#9 +
      ',CAST(PCO.PCONumber AS VARCHAR(10)) + '#39'-'#39'+ISNULL(SD.Description,' +
      #39#39') AS PCONumberStatus'#13#10#9',PCO.CompleteDate AS PCOCompleteDate'#13#10#9 +
      ',CASE '#13#10#9#9'WHEN PD.LateChangeRequestDate IS NOT NULL AND PD.LateC' +
      'hangeCompleteDate IS NULL THEN '#39'Changes Needed'#39#13#10#9#9'WHEN PD.LateC' +
      'hangeCompleteDate IS NOT NULL THEN '#39'Complete'#39#13#10#9#9'ELSE NULL'#13#10#9' EN' +
      'D AS LateChangeStatus'#13#10#9',SH.FieldMeasureBooks AS FieldMeasureBoo' +
      'ksRevision'#13#10#9',SH.ApprovedDrawings AS ApprovedDrawingsVersion'#13#10#9',' +
      'SH.Selector AS SelectorRevision'#13#10#9',SH.BillingSheet AS BillingShe' +
      'etRevision'#13#10#9',SH.MasterCabinetFile AS MasterCabinetFileVersion'#13#10 +
      #9',SH.MasterContract AS MasterContractRevision'#13#10#9',SH.AppliancePlu' +
      'mbingCounters AS AppliancePlumbingCountersRevision'#13#10#9',SH.Contrac' +
      'tAddendum AS [Version]'#13#10#9',SH.ContractAddendumID'#13#10#9',DATENAME(week' +
      'day, PSV.Committed_Delivery_Date) AS DeliveryDayOfWeek'#13#10#9',PD.Arc' +
      'hitecturalLayout'#13#10#9',PPA.BaseHouseAmount'#13#10#9',TUA.OCIPAmount'#13#10#9',TUA' +
      '.BuilderCost'#13#10#9',TUA.BuilderContractAmount'#13#10#9',PD.LateChangeReques' +
      'tDate'#13#10#9',PD.LateChangeRequestBy'#13#10#9',PD.LateChangeComments'#13#10#9',PD.L' +
      'ateChangeCompleteDate'#13#10#9',PD.LateChangeCompleteBy'#13#10#9',PD.LateChang' +
      'eCompleteComments'#13#10#9',PD.ActionTakenDate'#13#10#9',PD.ActionTakenBy'#13#10#9',P' +
      'D.ActionTakenComments'#13#10#9',LCC.Description AS LateChangeCategory'#13#10 +
      #9',CASE '#13#10#9#9'WHEN ISNULL(LCD.SelectionsProcessing,0) = 1 AND ISNUL' +
      'L(LCD.SelectionsProcessingComplete,0) = 0 THEN (SELECT Descripti' +
      'on FROM [dbo].[SelectionsStage] WHERE ID = 1) -- 0 Late Change'#13#10 +
      #9#9'WHEN PSV.Shipped IS NOT NULL THEN (SELECT Description FROM [db' +
      'o].[SelectionsStage] WHERE ID = 12) -- 7 Shipped'#13#10#9#9'WHEN PSV.Fin' +
      'alized_Sales IS NOT NULL THEN (SELECT Description FROM [dbo].[Se' +
      'lectionsStage] WHERE ID = 11) -- 6 Manufacting'#13#10#9#9'WHEN PSV.Green' +
      '_Folder_Completed IS NOT NULL THEN (SELECT Description FROM [dbo' +
      '].[SelectionsStage] WHERE ID = 10) -- 5 Green Folder Complete'#13#10#9 +
      #9'WHEN PSV.Final_Field_Measure IS NOT NULL AND pd_POApproval IS N' +
      'OT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WH' +
      'ERE ID = 9) -- 4 Order Processing'#9#9#9#13#10#9#9'WHEN PSV.pd_POApproval I' +
      'S NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage]' +
      ' WHERE ID = 8) -- 3 Selections Complete'#13#10#9#9'WHEN PD.SelectionsRec' +
      'eived IS NOT NULL THEN (SELECT Description FROM [dbo].[Selection' +
      'sStage] WHERE ID = 13) -- 2.5 Selections Processing '#13#10#9#9'WHEN PSV' +
      '.pd_CustomerApproval IS NOT NULL THEN (SELECT Description FROM [' +
      'dbo].[SelectionsStage] WHERE ID = 7) -- 2.4 Builder Approval'#13#10#9#9 +
      'WHEN PSV.pd_SelectionsAuth IS NOT NULL THEN (SELECT Description ' +
      'FROM [dbo].[SelectionsStage] WHERE ID = 6) -- 2.3 Customer Drawi' +
      'ng Approval'#13#10#9#9'WHEN PSV.pd_ProposalSent IS NOT NULL THEN (SELECT' +
      ' Description FROM [dbo].[SelectionsStage] WHERE ID = 5) -- 2.2 C' +
      'ustomer Selection Approval'#13#10#9#9'WHEN PSV.pd_BuyerNotification IS N' +
      'OT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WH' +
      'ERE ID = 4) -- 2.1 Customer Meeting'#13#10#9#9'WHEN PSV.pd_ConstructionR' +
      'eleaseDate IS NOT NULL THEN (SELECT Description FROM [dbo].[Sele' +
      'ctionsStage] WHERE ID = 3) -- 2- Sales Release'#13#10#9' ELSE (SELECT D' +
      'escription FROM [dbo].[SelectionsStage] WHERE ID = 2)'#13#10#9' END Sel' +
      'ectionsStage'#13#10#9',PPS.Description AS PlanOverallStatus'#13#10#9',PD.NoSit' +
      'eIssuesDate'#13#10#9',PD.NoSiteIssuesBy'#13#10#9',PD.SiteConcernsApprovedDate'#13 +
      #10#9',PD.SiteConcernsApprovedBy'#13#10#9',CASE WHEN PSV.Site_Issues_Sent I' +
      'S NOT NULL THEN PSV.Site_Issues_Sent ELSE PD.NoSiteIssuesDate EN' +
      'D AS SiteConcernsComplete'#13#10#9',CASE '#13#10#9#9'WHEN PSV.Finalized_Sales I' +
      'S NOT NULL THEN Finalized_Sales_Amount'#13#10#9#9'WHEN PSV.pd_POApproval' +
      ' IS NOT NULL THEN pd_POAmount'#13#10#9#9'ELSE PSV.Target_Finalized_Amoun' +
      't'#13#10#9' END AS Finalized'#13#10#9',PD.ProjectedReleaseDate'#13#10#9',PSV.pd_Relea' +
      'se'#13#10#9',PD.BuildingNumber'#13#10'FROM Prod_Schedule_View PSV'#13#10#9'LEFT OUTE' +
      'R JOIN PCProductionData PD ON PD.JobID = PSV.ID'#13#10#9'LEFT OUTER JOI' +
      'N PCProjectData PRD ON PRD.JobID = PSV.ID'#13#10#9'LEFT OUTER JOIN Proj' +
      'ectPlans PP ON PP.ID = PD.PlanID'#13#10#9'LEFT OUTER JOIN ProductProjec' +
      'ts P ON P.ID = PSV.ProjectID'#13#10#9'LEFT OUTER JOIN PCOs PCO ON PCO.I' +
      'D = PD.PCOID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.Applianc' +
      'eStage, H.Description AS ApplianceLotStatus FROM Appliance_Jobs ' +
      'P INNER JOIN vApplianceStage S ON S.ID = P.ID LEFT OUTER JOIN Sp' +
      'ecHome H ON H.ID = P.SpecHomeID) AJ ON AJ.JobID = PSV.ID'#13#10#9'LEFT ' +
      'OUTER JOIN (SELECT P.ID, P.JobID, S.CounterTopStage, H.Descripti' +
      'on AS CounterTopLotStatus  FROM CounterTop_Jobs P INNER JOIN vCo' +
      'unterTopStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.I' +
      'D = P.SpecHomeID) CTJ ON CTJ.JobID = PSV.ID'#13#10#9'LEFT OUTER JOIN (S' +
      'ELECT P.ID, P.JobID, S.TileStage, H.Description AS TileLotStatus' +
      '  FROM Tile_Jobs P INNER JOIN vTileStage S ON S.ID = P.ID LEFT O' +
      'UTER JOIN SpecHome H ON H.ID = P.SpecHomeID) TJ ON TJ.JobID = PS' +
      'V.ID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.WoodStage, H.Des' +
      'cription AS WoodLotStatus  FROM Wood_Jobs P INNER JOIN vWoodStag' +
      'e S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHo' +
      'meID) WDJ ON WDJ.JobID = PSV.ID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, ' +
      'P.JobID, S.CarpetStage, H.Description AS CarpetLotStatus  FROM C' +
      'arpet_Jobs P INNER JOIN vCarpetStage S ON S.ID = P.ID LEFT OUTER' +
      ' JOIN SpecHome H ON H.ID = P.SpecHomeID) CJ ON CJ.JobID = PSV.ID' +
      #13#10#9'LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.WindowStage, H.Descr' +
      'iption AS WindowLotStatus  FROM Window_Jobs P INNER JOIN vWindow' +
      'Stage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.Sp' +
      'ecHomeID) WJ ON WJ.JobID = PSV.ID'#13#10#9'LEFT OUTER JOIN'#13#10'    (SELECT' +
      ' CASE WHEN TIM.JobID = 0 THEN TIM.ProjectID ELSE TIM.JobID END A' +
      'S JobID'#13#10#9#9#9',SUM(CASE WHEN TAS.DepartmentID = 1 THEN TIM.TimeOnT' +
      'ask END) AS PMTaskHours'#13#10#9#9#9',SUM(CASE WHEN TAS.DepartmentID = 2 ' +
      'THEN TIM.TimeOnTask END) AS SMTaskHours'#13#10#9#9#9',SUM(TIM.TimeOnTask)' +
      ' AS TotalTaskHours'#13#10#9#9' FROM TimeTracking TIM'#13#10#9#9#9'INNER JOIN Time' +
      'Tasks TAS ON TAS.ID = TIM.TaskID'#13#10#9#9' GROUP BY CASE WHEN TIM.JobI' +
      'D = 0 THEN TIM.ProjectID ELSE JobID END) TASK ON CASE WHEN TASK.' +
      'JobID = 0 THEN PSV.ProjectID ELSE TASK.JobID END = PSV.ID'#13#10#9'LEFT' +
      ' OUTER JOIN dbo.PCOProjectStakeHolders SH ON SH.ProjectID = PSV.' +
      'ProjectID AND SH.PCOID = PD.PCOID '#13#10#9'LEFT OUTER JOIN ProjectPlan' +
      'sContractAddendum PPA ON PPA.ProjectID = PSV.ProjectID AND PPA.P' +
      'lanID = PD.PlanID AND PPA.ContractAddendumID = SH.ContractAddend' +
      'umID'#13#10#9'LEFT OUTER JOIN LateChangeCategories LCC ON LCC.ID = PD.L' +
      'ateChangeCategoryID'#13#10#9'LEFT OUTER JOIN CompanyOptions.dbo.LotSele' +
      'ctionVersions V ON V.JobID = PSV.ID AND V.FinalVersionDate IS NO' +
      'T NULL'#13#10#9'LEFT OUTER JOIN mpcs.dbo.Contractor C ON C.ID = PSV.Con' +
      'tractorID'#13#10#9'LEFT OUTER JOIN CompanyOptions.dbo.vTotals TUA ON TU' +
      'A.JobID = PSV.ID AND TUA.VersionID = V.ID'#13#10#9'LEFT OUTER JOIN Proj' +
      'ectPlanOverallStatus OV ON OV.ProjectID = PSV.ProjectID AND OV.P' +
      'COID = PD.PCOID AND OV.PlanID = PD.PlanID'#13#10#9'LEFT OUTER JOIN PCOP' +
      'rojectStatus PPS ON PPS.ID = OV.PCOStatusID'#13#10#9'LEFT OUTER JOIN mp' +
      'cs.dbo.LateChangesByDepartment LCD ON LCD.JobID = PSV.ID'#13#10#9'LEFT ' +
      'OUTER JOIN ProjectPlanOverallStatus S ON S.ProjectID = PSV.Proje' +
      'ctID AND S.PCOID = PD.PCOID AND S.PlanID = PP.ID'#9#13#10#9'LEFT OUTER J' +
      'OIN PCOProjectStatus SD ON SD.ID = S.PCOStatusID'#13#10
    Parameters = <>
    Left = 751
    Top = 696
  end
  object dsFinalizePriority: TDataSource
    DataSet = datFinalizePriority
    Left = 752
    Top = 752
  end
  object qryDays: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(ID) AS [Days]'#13#10'FROM Calendar'#13#10'WHERE WorkorderDays =' +
      ' '#39'Workday'#39' AND '#13#10#9'CalendarDays BETWEEN :Date AND GETDATE()'
    Parameters = <
      item
        Name = 'Date'
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end>
    Left = 768
    Top = 392
  end
  object datDeliveryStatus: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT TOP 100 PSV.*'#13#10#9',(SELECT COUNT(*) FROM Calendar WHERE Cal' +
      'endarDays BETWEEN ISNULL(PSV.Green_Folder_Completed,GETDATE()) A' +
      'ND PSV.Committed_Delivery_Original) AS DaysBetweenGFCandOriCDD'#13#10 +
      #9',CASE WHEN AJ.ApplianceStage IS NULL THEN '#39'No bid'#39' ELSE AJ.Appl' +
      'ianceStage END AS ApplianceStage'#13#10#9',AJ.ApplianceLotStatus'#13#10#9',CAS' +
      'E WHEN CTJ.CounterTopStage IS NULL THEN '#39'No bid'#39' ELSE CTJ.Counte' +
      'rTopStage END AS CounterTopStage'#13#10#9',CTJ.CounterTopLotStatus'#13#10#9',C' +
      'ASE WHEN TJ.TileStage IS NULL THEN '#39'No bid'#39' ELSE TJ.TileStage EN' +
      'D AS TileStage'#13#10#9',TJ.TileLotStatus'#13#10#9',CASE WHEN WDJ.WoodStage IS' +
      ' NULL THEN '#39'No bid'#39' ELSE WDJ.WoodStage END AS WoodStage'#13#10#9',WDJ.W' +
      'oodLotStatus'#13#10#9',CASE WHEN CJ.CarpetStage IS NULL THEN '#39'No bid'#39' E' +
      'LSE CJ.CarpetStage END AS CarpetStage'#13#10#9',CJ.CarpetLotStatus'#13#10#9',C' +
      'ASE WHEN WJ.WindowStage IS NULL THEN '#39'No bid'#39' ELSE WJ.WindowStag' +
      'e END AS WindowStage'#13#10#9',WJ.WindowLotStatus'#13#10#9',TASK.PMTaskHours'#13#10 +
      #9',TASK.SMTaskHours'#13#10#9',TASK.TotalTaskHours'#13#10#9',DATEDIFF(dd,PSV.Sit' +
      'e_Ready_Date,PSV.Committed_Delivery_Date) AS DaysBetweenSiteRead' +
      'yCommitted'#13#10#9',(SELECT '#13#10#9#9'CASE WHEN DATEDIFF(DAY, GETDATE(), PSV' +
      '.Committed_Delivery_Date) >= 0'#13#10#9#9#9#9#9'THEN FLOOR(DATEDIFF(DAY, GE' +
      'TDATE(), PSV.Committed_Delivery_Date) / 7.0)'#13#10#9#9'ELSE CEILING(DAT' +
      'EDIFF(DAY, GETDATE(), PSV.Committed_Delivery_Date) / 7.0)'#13#10#9#9'END' +
      ' AS weeks'#13#10#9#9') AS WeeksFromCommitted'#13#10#9',(SELECT '#13#10#9#9'CASE WHEN DA' +
      'TEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) >= 0'#13#10#9#9#9#9#9'THEN FLOO' +
      'R(DATEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) / 7.0)'#13#10#9#9'ELSE C' +
      'EILING(DATEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) / 7.0)'#13#10#9#9'E' +
      'ND AS weeks'#13#10#9#9') AS WeeksFromSiteReady'#13#10#9',CASE '#13#10#9#9'WHEN PD.Archi' +
      'tecturalLayout = '#39'Standard'#39' THEN StandardGarageLocation '#13#10#9#9'WHEN' +
      ' PD.ArchitecturalLayout = '#39'Reverse'#39' THEN ReverseGarageLocation '#13 +
      #10#9' END AS GarageLocation'#13#10#9',PD.UnitType'#13#10#9',PD.CabOptionsVersion'#13 +
      #10#9',PD.AppSinkCTVersion'#13#10#9',PD.IgnoreSelectionHold'#13#10#9',PD.BuildingN' +
      'umber'#13#10#9',PD.SelectionsReceived'#13#10#9',PD.SelectionsComplete'#13#10#9',V.Fin' +
      'alVersionDate'#13#10#9',V.FinalVersionBy'#13#10#9',PRD.*'#13#10#9',CASE'#13#10#9#9'WHEN PSV.S' +
      'hipped IS NOT NULL THEN '#39'6 - Shipped'#39#13#10#9#9'WHEN PSV.Finalized_Sale' +
      's IS NOT NULL THEN '#39'5 - Manufacturing'#39#13#10#9#9'WHEN PSV.Green_Folder_' +
      'Completed IS NOT NULL THEN '#39'4 - Green Folder Complete'#39#13#10#9#9'WHEN P' +
      'SV.pd_POApproval IS NOT NULL AND PSV.Final_Field_Measure IS NOT ' +
      'NULL THEN '#39'3 - Order Processing'#39#13#10#9#9'WHEN PSV.pd_ConstructionRele' +
      'aseDate IS NOT NULL THEN '#39'2 - Released'#39#13#10#9#9'WHEN PSV.pd_Construct' +
      'ionReleaseDate IS NULL THEN '#39'1 - Unreleased'#39#13#10#9'ELSE '#39'No Stage'#39' E' +
      'ND AS Stage'#13#10#9',CASE WHEN PD.IgnoreSelectionHold = 1'#13#10#9#9#9'AND PSV.' +
      'pd_POApproval IS NULL THEN '#39'Ignore Selection Hold'#39' ELSE CASE WHE' +
      'N PSV.pd_SelectionHold = '#39'Complete'#39' THEN PSV.pd_SelectionHold WH' +
      'EN PSV.Shipped IS NULL'#13#10#9#9#9#9#9'AND PSV.pd_POApproval IS NULL'#13#10#9#9#9#9 +
      #9'AND PSV.Committed_Delivery_Date < DATEADD(ww, P.SelectionHoldWe' +
      'eks, GETDATE())'#13#10#9#9#9#9#9'AND PSV.PART = '#39#39' THEN '#39'Selection Hold'#39' EN' +
      'D '#13#10#9' END AS SelectionStatusNew'#13#10#9',CASE'#13#10#9#9'WHEN ISNULL(LCD.Order' +
      'Processing,0) = 1 AND ISNULL(LCD.OrderProcessingComplete,0) = 0 ' +
      'THEN '#39'0 - Changes Needed'#39' '#13#10#9#9'WHEN PSV.Shipped IS NOT NULL THEN ' +
      #39'5 - Delivered'#39#13#10#9#9'WHEN PSV.Final_Field_Measure IS NOT NULL THEN' +
      ' '#39'4 - Scheduled for Delivery'#39#13#10#9#9'WHEN PSV.Final_Field_Measure IS' +
      ' NULL AND PSV.Committed_Delivery_Date <= (DATEADD(wk,PSV.FieldMe' +
      'asureEndRange, GETDATE())) THEN '#39'3 - Scheduled for Measure'#39#13#10#9#9'W' +
      'HEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN '#39'2 - Release' +
      'd'#39#13#10#9#9'WHEN PD.ProjectedReleaseDate IS NOT NULL AND PSV.pd_Constr' +
      'uctionReleaseDate IS NULL THEN '#39'1.1 - Projected Release'#39#13#10#9#9'WHEN' +
      ' PSV.pd_ConstructionReleaseDate IS NULL THEN '#39'1 - Unreleased'#39#13#10#9 +
      'ELSE '#39'No Stage'#39' END AS DeliveryStage'#13#10#13#10#9',CASE'#13#10#9#9'WHEN PSV.Shipp' +
      'ed IS NOT NULL THEN DATEDIFF(dd, PSV.Shipped, GETDATE())'#13#10#9#9'WHEN' +
      ' PSV.Final_Field_Measure IS NOT NULL THEN  DATEDIFF(dd,PSV.Final' +
      '_Field_Measure , GETDATE())'#13#10#9#9'WHEN PSV.Final_Field_Measure IS N' +
      'ULL AND PSV.Committed_Delivery_Date <= (DATEADD(wk,PSV.FieldMeas' +
      'ureEndRange, GETDATE())) THEN  DATEDIFF(dd, PSV.Committed_Delive' +
      'ry_Date, GETDATE())'#13#10#9#9'WHEN PSV.pd_ConstructionReleaseDate IS NO' +
      'T NULL THEN  DATEDIFF(dd, PSV.pd_ConstructionReleaseDate, GETDAT' +
      'E())'#13#10#9#9'WHEN PD.ProjectedReleaseDate IS NOT NULL AND PSV.pd_Cons' +
      'tructionReleaseDate IS NULL THEN DATEDIFF(dd, PD.ProjectedReleas' +
      'eDate, GETDATE())'#13#10#9#9'WHEN PSV.pd_ConstructionReleaseDate IS NULL' +
      ' THEN DATEDIFF(dd, PSV.LogInDate, GETDATE())'#13#10#9'END AS DaysInDeli' +
      'veryStage'#13#10#13#10#9',CASE '#13#10#9#9'WHEN ISNULL(LCD.OrderProcessing,0) = 1 A' +
      'ND ISNULL(LCD.OrderProcessingComplete,0) = 0 THEN '#39'0 - Changes N' +
      'eeded'#39#13#10#9#9'WHEN PSV.Shipped IS NOT NULL THEN '#39'7 - Shipped'#39#13#10#9#9'WHE' +
      'N PSV.Finalized_Sales IS NOT NULL THEN '#39'6 - Manufacturing'#39#13#10#9#9'WH' +
      'EN PSV.Green_Folder_Completed IS NOT NULL THEN '#39'5 - Green Folder' +
      ' Complete'#39#13#10#9#9'WHEN PSV.Final_Field_Measure IS NOT NULL AND PD.Se' +
      'lectionsComplete IS NOT NULL THEN '#39'4 - Order Processing'#39#13#10#9#9'WHEN' +
      ' PSV.Final_Field_Measure IS NULL AND PD.SelectionsComplete IS NO' +
      'T NULL THEN '#39'3 - Selections Complete'#39#13#10#9#9'WHEN PSV.pd_Constructio' +
      'nReleaseDate IS NOT NULL THEN '#39'2 - Released'#39#13#10#9#9'WHEN PSV.pd_Cons' +
      'tructionReleaseDate IS NULL THEN '#39'1 - Unreleased'#39#13#10#9'ELSE '#39'No Sta' +
      'ge'#39' END AS FinalizedStage'#13#10#13#10#9',CASE '#13#10#9#9'WHEN PSV.Shipped IS NOT ' +
      'NULL THEN DATEDIFF(dd, PSV.Shipped, GETDATE())'#13#10#9#9'WHEN PSV.Final' +
      'ized_Sales IS NOT NULL THEN DATEDIFF(dd, PSV.Finalized_Sales, GE' +
      'TDATE())'#13#10#9#9'WHEN PSV.Green_Folder_Completed IS NOT NULL THEN DAT' +
      'EDIFF(dd, PD.SelectionsComplete, GETDATE())'#13#10#9#9'WHEN PSV.Final_Fi' +
      'eld_Measure IS NOT NULL AND PD.SelectionsComplete IS NOT NULL TH' +
      'EN DATEDIFF(dd, PD.SelectionsComplete, GETDATE())'#13#10#9#9'WHEN PSV.Fi' +
      'nal_Field_Measure IS NULL AND PD.SelectionsComplete IS NOT NULL ' +
      'THEN DATEDIFF(dd, PD.SelectionsComplete, GETDATE())'#13#10#9#9'WHEN PSV.' +
      'pd_ConstructionReleaseDate IS NOT NULL THEN DATEDIFF(dd, PSV.pd_' +
      'ConstructionReleaseDate, GETDATE())'#13#10#9#9'WHEN PSV.pd_ConstructionR' +
      'eleaseDate IS NULL THEN DATEDIFF(dd, PSV.LogInDate, GETDATE())'#13#10 +
      #9' END AS DaysInFinalizedStage'#13#10#9',PSV.pd_POApproval'#13#10#9',(SELECT '#13#10 +
      #9#9'CASE WHEN DATEDIFF(DAY, PSV.pd_POApproval, PSV.Committed_Deliv' +
      'ery_Date) >= 0'#13#10#9#9#9#9#9'THEN FLOOR(DATEDIFF(DAY, PSV.pd_POApproval,' +
      ' PSV.Committed_Delivery_Date) / 7.0)'#13#10#9#9'ELSE CEILING(DATEDIFF(DA' +
      'Y, PSV.pd_POApproval, PSV.Committed_Delivery_Date) / 7.0)'#13#10#9#9'END' +
      ' AS weeks'#13#10#9#9') AS WeeksFromPOCompleteCommittedDelivery'#13#10#9',(SELEC' +
      'T '#13#10#9#9'CASE WHEN DATEDIFF(DAY, PSV.Green_Folder_Completed, PSV.Co' +
      'mmitted_Delivery_Date) >= 0'#13#10#9#9#9#9#9'THEN FLOOR(DATEDIFF(DAY, PSV.G' +
      'reen_Folder_Completed, PSV.Committed_Delivery_Date) / 7.0)'#13#10#9#9'EL' +
      'SE CEILING(DATEDIFF(DAY, PSV.Green_Folder_Completed, PSV.Committ' +
      'ed_Delivery_Date) / 7.0)'#13#10#9#9'END AS weeks'#13#10#9#9') AS WeeksFromGFCCom' +
      'mittedDelivery'#13#10#9',PD.HasStructuralOptions'#13#10#9',PD.StructuralOption' +
      's'#13#10#9',PSV.pd_DaysStartCommit - 7 AS StorageToCommit'#13#10#9',PP.[Plan]'#13 +
      #10#9',PP.PlanName AS ProjectPlanName'#13#10#9',CASE WHEN PSV.Scheduled_For' +
      '_Measure < PSV.CalcScheduledFieldMeasure THEN '#13#10#9' (SELECT COUNT(' +
      'ID) FROM Calendar WHERE OfficeWorkdays = '#39'workday'#39' AND CalendarD' +
      'ays BETWEEN PSV.Scheduled_For_Measure AND PSV.CalcScheduledField' +
      'Measure) * -1'#13#10#9' ELSE'#13#10#9' (SELECT COUNT(ID) FROM Calendar WHERE O' +
      'fficeWorkdays = '#39'workday'#39' AND CalendarDays BETWEEN PSV.CalcSched' +
      'uledFieldMeasure AND PSV.Scheduled_For_Measure) '#13#10#9' END AS DaysB' +
      'etweenCalcScheduledFieldMeasure'#13#10#9',PD.PlanID'#13#10#9',PCO.PCONumber'#13#10#9 +
      ',CAST(PCO.PCONumber AS VARCHAR(10)) + '#39'-'#39'+ISNULL(SD.Description,' +
      #39#39') AS PCONumberStatus'#13#10#9',PCO.CompleteDate AS PCOCompleteDate'#13#10#9 +
      ',CASE '#13#10#9#9'WHEN PD.LateChangeRequestDate IS NOT NULL AND PD.LateC' +
      'hangeCompleteDate IS NULL THEN '#39'Changes Needed'#39#13#10#9#9'WHEN PD.LateC' +
      'hangeCompleteDate IS NOT NULL THEN '#39'Complete'#39#13#10#9#9'ELSE NULL'#13#10#9' EN' +
      'D AS LateChangeStatus'#13#10#9',SH.FieldMeasureBooks AS FieldMeasureBoo' +
      'ksRevision'#13#10#9',SH.ApprovedDrawings AS ApprovedDrawingsVersion'#13#10#9',' +
      'SH.Selector AS SelectorRevision'#13#10#9',SH.BillingSheet AS BillingShe' +
      'etRevision'#13#10#9',SH.MasterCabinetFile AS MasterCabinetFileVersion'#13#10 +
      #9',SH.MasterContract AS MasterContractRevision'#13#10#9',SH.AppliancePlu' +
      'mbingCounters AS AppliancePlumbingCountersRevision'#13#10#9',SH.Contrac' +
      'tAddendum AS [Version]'#13#10#9',SH.ContractAddendumID'#13#10#9',DATENAME(week' +
      'day, PSV.Committed_Delivery_Date) AS DeliveryDayOfWeek'#13#10#9',PD.Arc' +
      'hitecturalLayout'#13#10#9',PPA.BaseHouseAmount'#13#10#9',TUA.OCIPAmount'#13#10#9',TUA' +
      '.BuilderCost'#13#10#9',TUA.BuilderContractAmount'#13#10#9',PD.LateChangeReques' +
      'tDate'#13#10#9',PD.LateChangeRequestBy'#13#10#9',PD.LateChangeComments'#13#10#9',PD.L' +
      'ateChangeCompleteDate'#13#10#9',PD.LateChangeCompleteBy'#13#10#9',PD.LateChang' +
      'eCompleteComments'#13#10#9',PD.ActionTakenDate'#13#10#9',PD.ActionTakenBy'#13#10#9',P' +
      'D.ActionTakenComments'#13#10#9',LCC.Description AS LateChangeCategory'#13#10 +
      #9',CASE '#13#10#9#9'WHEN ISNULL(LCD.SelectionsProcessing,0) = 1 AND ISNUL' +
      'L(LCD.SelectionsProcessingComplete,0) = 0 THEN (SELECT Descripti' +
      'on FROM [dbo].[SelectionsStage] WHERE ID = 1) -- 0 Late Change'#13#10 +
      #9#9'WHEN PSV.Shipped IS NOT NULL THEN (SELECT Description FROM [db' +
      'o].[SelectionsStage] WHERE ID = 12) -- 7 Shipped'#13#10#9#9'WHEN PSV.Fin' +
      'alized_Sales IS NOT NULL THEN (SELECT Description FROM [dbo].[Se' +
      'lectionsStage] WHERE ID = 11) -- 6 Manufacting'#13#10#9#9'WHEN PSV.Green' +
      '_Folder_Completed IS NOT NULL THEN (SELECT Description FROM [dbo' +
      '].[SelectionsStage] WHERE ID = 10) -- 5 Green Folder Complete'#13#10#9 +
      #9'WHEN PSV.Final_Field_Measure IS NOT NULL AND pd_POApproval IS N' +
      'OT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WH' +
      'ERE ID = 9) -- 4 Order Processing'#9#9#9#13#10#9#9'WHEN PSV.pd_POApproval I' +
      'S NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage]' +
      ' WHERE ID = 8) -- 3 Selections Complete'#13#10#9#9'WHEN PD.SelectionsRec' +
      'eived IS NOT NULL THEN (SELECT Description FROM [dbo].[Selection' +
      'sStage] WHERE ID = 13) -- 2.5 Selections Processing '#13#10#9#9'WHEN PSV' +
      '.pd_CustomerApproval IS NOT NULL THEN (SELECT Description FROM [' +
      'dbo].[SelectionsStage] WHERE ID = 7) -- 2.4 Builder Approval'#13#10#9#9 +
      'WHEN PSV.pd_SelectionsAuth IS NOT NULL THEN (SELECT Description ' +
      'FROM [dbo].[SelectionsStage] WHERE ID = 6) -- 2.3 Customer Drawi' +
      'ng Approval'#13#10#9#9'WHEN PSV.pd_ProposalSent IS NOT NULL THEN (SELECT' +
      ' Description FROM [dbo].[SelectionsStage] WHERE ID = 5) -- 2.2 C' +
      'ustomer Selection Approval'#13#10#9#9'WHEN PSV.pd_BuyerNotification IS N' +
      'OT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WH' +
      'ERE ID = 4) -- 2.1 Customer Meeting'#13#10#9#9'WHEN PSV.pd_ConstructionR' +
      'eleaseDate IS NOT NULL THEN (SELECT Description FROM [dbo].[Sele' +
      'ctionsStage] WHERE ID = 3) -- 2- Sales Release'#13#10#9' ELSE (SELECT D' +
      'escription FROM [dbo].[SelectionsStage] WHERE ID = 2)'#13#10#9' END Sel' +
      'ectionsStage'#13#10#9',PPS.Description AS PlanOverallStatus'#13#10#9',PD.NoSit' +
      'eIssuesDate'#13#10#9',PD.NoSiteIssuesBy'#13#10#9',PD.SiteConcernsApprovedDate'#13 +
      #10#9',PD.SiteConcernsApprovedBy'#13#10#9',CASE WHEN PSV.Site_Issues_Sent I' +
      'S NOT NULL THEN PSV.Site_Issues_Sent ELSE PD.NoSiteIssuesDate EN' +
      'D AS SiteConcernsComplete'#13#10#9',CASE '#13#10#9#9'WHEN PSV.Finalized_Sales I' +
      'S NOT NULL THEN Finalized_Sales_Amount'#13#10#9#9'WHEN PSV.pd_POApproval' +
      ' IS NOT NULL THEN pd_POAmount'#13#10#9#9'ELSE PSV.Target_Finalized_Amoun' +
      't'#13#10#9' END AS Finalized'#13#10#9',PD.ProjectedReleaseDate'#13#10#9',PSV.pd_Relea' +
      'se'#13#10#9',PD.BuildingNumber'#13#10'FROM Prod_Schedule_View PSV'#13#10#9'LEFT OUTE' +
      'R JOIN PCProductionData PD ON PD.JobID = PSV.ID'#13#10#9'LEFT OUTER JOI' +
      'N PCProjectData PRD ON PRD.JobID = PSV.ID'#13#10#9'LEFT OUTER JOIN Proj' +
      'ectPlans PP ON PP.ID = PD.PlanID'#13#10#9'LEFT OUTER JOIN ProductProjec' +
      'ts P ON P.ID = PSV.ProjectID'#13#10#9'LEFT OUTER JOIN PCOs PCO ON PCO.I' +
      'D = PD.PCOID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.Applianc' +
      'eStage, H.Description AS ApplianceLotStatus FROM Appliance_Jobs ' +
      'P INNER JOIN vApplianceStage S ON S.ID = P.ID LEFT OUTER JOIN Sp' +
      'ecHome H ON H.ID = P.SpecHomeID) AJ ON AJ.JobID = PSV.ID'#13#10#9'LEFT ' +
      'OUTER JOIN (SELECT P.ID, P.JobID, S.CounterTopStage, H.Descripti' +
      'on AS CounterTopLotStatus  FROM CounterTop_Jobs P INNER JOIN vCo' +
      'unterTopStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.I' +
      'D = P.SpecHomeID) CTJ ON CTJ.JobID = PSV.ID'#13#10#9'LEFT OUTER JOIN (S' +
      'ELECT P.ID, P.JobID, S.TileStage, H.Description AS TileLotStatus' +
      '  FROM Tile_Jobs P INNER JOIN vTileStage S ON S.ID = P.ID LEFT O' +
      'UTER JOIN SpecHome H ON H.ID = P.SpecHomeID) TJ ON TJ.JobID = PS' +
      'V.ID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.WoodStage, H.Des' +
      'cription AS WoodLotStatus  FROM Wood_Jobs P INNER JOIN vWoodStag' +
      'e S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHo' +
      'meID) WDJ ON WDJ.JobID = PSV.ID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, ' +
      'P.JobID, S.CarpetStage, H.Description AS CarpetLotStatus  FROM C' +
      'arpet_Jobs P INNER JOIN vCarpetStage S ON S.ID = P.ID LEFT OUTER' +
      ' JOIN SpecHome H ON H.ID = P.SpecHomeID) CJ ON CJ.JobID = PSV.ID' +
      #13#10#9'LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.WindowStage, H.Descr' +
      'iption AS WindowLotStatus  FROM Window_Jobs P INNER JOIN vWindow' +
      'Stage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.Sp' +
      'ecHomeID) WJ ON WJ.JobID = PSV.ID'#13#10#9'LEFT OUTER JOIN'#13#10'    (SELECT' +
      ' CASE WHEN TIM.JobID = 0 THEN TIM.ProjectID ELSE TIM.JobID END A' +
      'S JobID'#13#10#9#9#9',SUM(CASE WHEN TAS.DepartmentID = 1 THEN TIM.TimeOnT' +
      'ask END) AS PMTaskHours'#13#10#9#9#9',SUM(CASE WHEN TAS.DepartmentID = 2 ' +
      'THEN TIM.TimeOnTask END) AS SMTaskHours'#13#10#9#9#9',SUM(TIM.TimeOnTask)' +
      ' AS TotalTaskHours'#13#10#9#9' FROM TimeTracking TIM'#13#10#9#9#9'INNER JOIN Time' +
      'Tasks TAS ON TAS.ID = TIM.TaskID'#13#10#9#9' GROUP BY CASE WHEN TIM.JobI' +
      'D = 0 THEN TIM.ProjectID ELSE JobID END) TASK ON CASE WHEN TASK.' +
      'JobID = 0 THEN PSV.ProjectID ELSE TASK.JobID END = PSV.ID'#13#10#9'LEFT' +
      ' OUTER JOIN dbo.PCOProjectStakeHolders SH ON SH.ProjectID = PSV.' +
      'ProjectID AND SH.PCOID = PD.PCOID '#13#10#9'LEFT OUTER JOIN ProjectPlan' +
      'sContractAddendum PPA ON PPA.ProjectID = PSV.ProjectID AND PPA.P' +
      'lanID = PD.PlanID AND PPA.ContractAddendumID = SH.ContractAddend' +
      'umID'#13#10#9'LEFT OUTER JOIN LateChangeCategories LCC ON LCC.ID = PD.L' +
      'ateChangeCategoryID'#13#10#9'LEFT OUTER JOIN CompanyOptions.dbo.LotSele' +
      'ctionVersions V ON V.JobID = PSV.ID AND V.FinalVersionDate IS NO' +
      'T NULL'#13#10#9'LEFT OUTER JOIN mpcs.dbo.Contractor C ON C.ID = PSV.Con' +
      'tractorID'#13#10#9'LEFT OUTER JOIN CompanyOptions.dbo.vTotals TUA ON TU' +
      'A.JobID = PSV.ID AND TUA.VersionID = V.ID'#13#10#9'LEFT OUTER JOIN Proj' +
      'ectPlanOverallStatus OV ON OV.ProjectID = PSV.ProjectID AND OV.P' +
      'COID = PD.PCOID AND OV.PlanID = PD.PlanID'#13#10#9'LEFT OUTER JOIN PCOP' +
      'rojectStatus PPS ON PPS.ID = OV.PCOStatusID'#13#10#9'LEFT OUTER JOIN mp' +
      'cs.dbo.LateChangesByDepartment LCD ON LCD.JobID = PSV.ID'#13#10#9'LEFT ' +
      'OUTER JOIN ProjectPlanOverallStatus S ON S.ProjectID = PSV.Proje' +
      'ctID AND S.PCOID = PD.PCOID AND S.PlanID = PP.ID'#9#13#10#9'LEFT OUTER J' +
      'OIN PCOProjectStatus SD ON SD.ID = S.PCOStatusID'#13#10
    Parameters = <>
    Left = 871
    Top = 696
  end
  object dsDeliveryStatus: TDataSource
    DataSet = datDeliveryStatus
    Left = 864
    Top = 752
  end
  object popFinalTT: TPopupMenu
    OnPopup = popFinalTTPopup
    Left = 84
    Top = 382
    object LotProcessingInformation1: TMenuItem
      Caption = 'Lot Processing Information'
      OnClick = LotProcessingInformation1Click
    end
    object LotPCO2: TMenuItem
      Caption = 'Lot PCO'
      OnClick = LotPCO2Click
    end
    object LateChangeInfo1: TMenuItem
      Caption = 'Late Change Info'
      OnClick = LateChangeInfo1Click
    end
    object OptionsProgram1: TMenuItem
      Caption = 'Options Program'
      OnClick = OptionsProgram1Click
    end
    object askTime1: TMenuItem
      Caption = 'Task Time'
      OnClick = askTime1Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object SIteConcerns1: TMenuItem
      Caption = 'Site Concerns'
      OnClick = SIteConcerns1Click
    end
    object ViewSalesIssues2: TMenuItem
      Caption = 'View Sales Issues'
      OnClick = ViewSalesIssues2Click
    end
    object ProjectProcessImprovement1: TMenuItem
      Caption = 'Process Improvement by Project'
      OnClick = ProjectProcessImprovement1Click
    end
  end
  object popCabTT: TPopupMenu
    Left = 84
    Top = 496
    object MenuItem4: TMenuItem
      Caption = 'View Production Tasks'
    end
  end
  object popSelectionTT: TPopupMenu
    OnPopup = popSelectionTTPopup
    Left = 84
    Top = 553
    object ViewProposals1: TMenuItem
      Caption = 'View Proposals'
      OnClick = ViewProposals1Click
    end
    object ViewOptionsProgram1: TMenuItem
      Caption = 'View Options Program'
      OnClick = ViewOptionsProgram1Click
    end
  end
  object popPricingTT: TPopupMenu
    Left = 92
    Top = 602
    object MenuItem10: TMenuItem
      Caption = 'View Production Tasks'
    end
  end
  object popPOTT: TPopupMenu
    Left = 92
    Top = 652
    object MenuItem13: TMenuItem
      Caption = 'View Production Sales Tasks'
      OnClick = MenuItem13Click
    end
  end
  object dsPCTDesigner: TDataSource
    DataSet = qryPCTDesigner
    Left = 1016
    Top = 280
  end
  object qryDoorOrderDate: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT CalcOrderDoors '#13#10'FROM Calendar '#13#10'WHERE CONVERT(VARCHAR(10' +
      '), CalendarDays, 120) = CONVERT(VARCHAR(10), GETDATE(), 120)'
    Parameters = <>
    Left = 880
    Top = 240
  end
  object qryFieldManagersEntry: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT LC.First_Name'#13#10#9',LC.Last_Name'#13#10#9',LC.First_Name+'#39' '#39'+LC.Las' +
      't_Name AS FullName'#13#10#9',LC.ContractorID'#13#10'FROM Leads_Contacts LC'#13#10'W' +
      'HERE LC.ContractorID = :ContractorID AND LC.CloseDate IS NULL '#13#10 +
      'ORDER BY LC.First_Name, LC.Last_Name'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 232
    Top = 600
  end
  object dsFieldManagersEntry: TDataSource
    DataSet = qryFieldManagersEntry
    Left = 232
    Top = 632
  end
  object qryFieldManagersList: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT LC.First_Name'#13#10#9',LC.Last_Name'#13#10#9',LC.First_Name+'#39' '#39'+LC.Las' +
      't_Name AS FullName'#13#10#9',LC.ContractorID'#13#10'FROM Leads_Contacts LC'#13#10'O' +
      'RDER BY LC.First_Name, LC.Last_Name'
    Parameters = <>
    Left = 272
    Top = 600
  end
  object dsFieldManagersList: TDataSource
    DataSet = qryFieldManagersList
    Left = 272
    Top = 632
  end
  object qryGetExceptionCount: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATE = '#39'2024-09-01'#39';'#13#10'DECLARE @ENDDATE DATE =' +
      ' DATEADD(DAY, -1, CAST(GETDATE() AS DATE));'#13#10#13#10'-----------------' +
      '-------------------------------------------'#13#10'-- 1. EMPLOYEE BASE' +
      ' (Employees + vEmployeeList)'#13#10'----------------------------------' +
      '--------------------------'#13#10';WITH EmpBase AS'#13#10'('#13#10'    SELECT '#13#10'  ' +
      '      E.ID,'#13#10'        VE.PCTUserID,'#13#10'        E.FLSA AS InitialFLS' +
      'A'#13#10'    FROM HR.dbo.Employees E'#13#10'    INNER JOIN HR.dbo.vEmployeeL' +
      'ist VE'#13#10'        ON VE.ID = E.ID'#13#10'),'#13#10#13#10'-------------------------' +
      '-----------------------------------'#13#10'-- 2. POINT-IN-TIME FLSA RE' +
      'SOLUTION'#13#10'--    EXACT MATCH TO YOUR ORIGINAL LOGIC:'#13#10'--    If Up' +
      'dateDate > CalendarDay '#8594' OldValue'#13#10'--    If UpdateDate <= Calend' +
      'arDay '#8594' NewValue'#13#10'--    If no audit rows '#8594' InitialFLSA'#13#10'--------' +
      '----------------------------------------------------'#13#10'FLSAByDay ' +
      'AS'#13#10'('#13#10'    SELECT'#13#10'        C.CalendarDays,'#13#10'        EB.PCTUserID' +
      ','#13#10'        FLSAValue ='#13#10'        COALESCE('#13#10'            ('#13#10'      ' +
      '          SELECT TOP 1 '#13#10'                    CASE '#13#10'            ' +
      '            WHEN CAST(A.UpdateDate AS DATE) > C.CalendarDays THE' +
      'N A.OldValue'#13#10'                        ELSE A.NewValue'#13#10'         ' +
      '           END'#13#10'                FROM HR.dbo.[Audit] A'#13#10'         ' +
      '       WHERE A.PK = '#39'<ID='#39'+CAST(EB.ID AS VARCHAR(10))+'#39'>'#39#13#10'     ' +
      '             AND A.FieldName = '#39'FLSA'#39#13#10'                ORDER BY ' +
      'A.UpdateDate DESC'#13#10'            ),'#13#10'            EB.InitialFLSA'#13#10' ' +
      '       )'#13#10'    FROM Calendar C'#13#10'    CROSS JOIN EmpBase EB'#13#10'),'#13#10#13#10 +
      '------------------------------------------------------------'#13#10'--' +
      ' 3. SCHEDULED HOURS BASED ON FLSA AT THAT DATE'#13#10'----------------' +
      '--------------------------------------------'#13#10'EmpSched AS'#13#10'('#13#10'  ' +
      '  SELECT'#13#10'        FBD.PCTUserID,'#13#10'        FBD.CalendarDays,'#13#10'   ' +
      '     FBD.FLSAValue,'#13#10'        CASE WHEN FBD.FLSAValue = '#39'N'#39' THEN ' +
      '7.5 ELSE 8.5 END AS ScheduledHours'#13#10'    FROM FLSAByDay FBD'#13#10'),'#13#10 +
      #13#10'------------------------------------------------------------'#13#10 +
      '-- 4. DAILY TIME TRACKING TOTALS'#13#10'------------------------------' +
      '------------------------------'#13#10'TTDaily AS'#13#10'('#13#10'    SELECT '#13#10'    ' +
      '    UserID,'#13#10'        CAST(DateOfTask AS DATE) AS TaskDate,'#13#10'    ' +
      '    SUM(TimeOnTask) AS TimeOnTask'#13#10'    FROM TimeTracking'#13#10'    GR' +
      'OUP BY UserID, CAST(DateOfTask AS DATE)'#13#10'),'#13#10#13#10'-----------------' +
      '-------------------------------------------'#13#10'-- 5. DAILY TIME EX' +
      'CEPTIONS'#13#10'------------------------------------------------------' +
      '------'#13#10'EXDaily AS'#13#10'('#13#10'    SELECT '#13#10'        UserID,'#13#10'        CAS' +
      'T(DateOfException AS DATE) AS ExDate,'#13#10'        ExceptionResolved' +
      'By,'#13#10'        ExceptionResolvedDate'#13#10'    FROM TimeExceptions'#13#10'),'#13 +
      #10#13#10'------------------------------------------------------------'#13 +
      #10'-- 6. ACTIVE EMPLOYEES IN SALES PRODUCTION'#13#10'-------------------' +
      '-----------------------------------------'#13#10'ActiveEmp AS'#13#10'('#13#10'    ' +
      'SELECT '#13#10'        ID,'#13#10'        PCTUserID,'#13#10'        EmployeeStatus' +
      #13#10'    FROM HR.dbo.vEmployeeList'#13#10'    WHERE Department LIKE '#39'Sale' +
      's Production%'#39#13#10'      AND EmployeeStatus = '#39'Active'#39#13#10')'#13#10#13#10'------' +
      '------------------------------------------------------'#13#10'-- 7. MA' +
      'IN QUERY (FLSAValue INCLUDED)'#13#10'---------------------------------' +
      '---------------------------'#13#10'SELECT '#13#10'    ROW_NUMBER() OVER (ORD' +
      'ER BY C.CalendarDays) AS ID,'#13#10'    AE.PCTUserID AS UserID,'#13#10'    C' +
      '.CalendarDays AS DateOfTask,'#13#10'    TT.TimeOnTask AS TotalTimeOnTa' +
      'sk,'#13#10'    ES.ScheduledHours,'#13#10'    ES.FLSAValue AS FLSAValue,     ' +
      '     -- <<<<<< INCLUDED'#13#10'    EX.ExDate AS DateOfException,'#13#10'    ' +
      'EX.ExceptionResolvedBy,'#13#10'    EX.ExceptionResolvedDate,'#13#10'    CAST' +
      '(CASE WHEN EX.ExDate IS NOT NULL THEN 1 ELSE 0 END AS BIT) AS Ex' +
      'ceptionResolved,'#13#10'    CAST(CASE WHEN TT.TimeOnTask > ES.Schedule' +
      'dHours THEN 1 ELSE 0 END AS BIT) AS CanApprove,'#13#10'    CASE '#13#10'    ' +
      '    WHEN TT.TimeOnTask > ES.ScheduledHours THEN '#39'Overtime'#39#13#10'    ' +
      '    ELSE '#39'Undertime'#39#13#10'    END AS Reason,'#13#10'    ABS(ISNULL(TT.Time' +
      'OnTask,0) - ES.ScheduledHours) AS TheDifference,'#13#10'    C.PCTOffic' +
      'eSchedule,'#13#10'    AE.EmployeeStatus'#13#10'FROM Calendar C'#13#10'JOIN ActiveE' +
      'mp AE '#13#10'    ON C.CalendarDays >= (SELECT MIN(DateOfTask) FROM Ti' +
      'meTracking WHERE UserID = AE.PCTUserID)'#13#10'LEFT JOIN EmpSched ES '#13 +
      #10'    ON ES.PCTUserID = AE.PCTUserID'#13#10'   AND ES.CalendarDays = C.' +
      'CalendarDays'#13#10'LEFT JOIN TTDaily TT '#13#10'    ON TT.UserID = AE.PCTUs' +
      'erID '#13#10'   AND TT.TaskDate = C.CalendarDays'#13#10'LEFT JOIN EXDaily EX' +
      ' '#13#10'    ON EX.UserID = AE.PCTUserID'#13#10'   AND EX.ExDate = C.Calenda' +
      'rDays'#13#10'WHERE C.PCTOfficeSchedule = '#39'WorkDay'#39#13#10'  AND C.CalendarDa' +
      'ys BETWEEN @STARTDATE AND @ENDDATE'#13#10'  AND EX.ExDate IS NULL'#13#10'  A' +
      'ND ('#13#10'        TT.TimeOnTask IS NULL '#13#10'        OR TT.TimeOnTask <' +
      '> ES.ScheduledHours'#13#10'      )'#13#10'ORDER BY C.CalendarDays;'#13#10
    Parameters = <>
    Left = 1496
    Top = 240
  end
  object qryContractorContacts: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT CAST(ID AS VARCHAR(50)) AS ID'#13#10#9',Name'#13#10#9',ContractorID'#13#10'FR' +
      'OM Leads_Contacts'#13#10'WHERE ContractorID = :ContractorID'#13#10'ORDER BY ' +
      'Name'#13#10
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 224
    Top = 472
  end
  object dsContractorContacts: TDataSource
    DataSet = qryContractorContacts
    Left = 224
    Top = 504
  end
  object qryAllContacts: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT CAST(ID AS VARCHAR(50)) AS ID'#13#10#9',Name'#13#10#9',ContractorID'#13#10'FR' +
      'OM Leads_Contacts'#13#10'ORDER BY Name'#13#10
    Parameters = <>
    Left = 400
    Top = 584
  end
  object dsAllContacts: TDataSource
    DataSet = qryAllContacts
    Left = 400
    Top = 616
  end
  object cmdFixDeliveryStatus: TADOCommand
    CommandText = 
      'UPDATE PCJobData SET Committed_Delivery_Qualifier = NF.DeliveryS' +
      'tatus'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteamlog CTL ON CTL.j' +
      'obnum = JD.ID'#13#10#9'INNER JOIN '#13#10#9'(SELECT ID, JobID, DeliveryStatus'#13 +
      #10#9' FROM dbo.ChangeLog_Master AS CLG'#13#10#9' WHERE (ID IN '#13#10#9#9'(SELECT ' +
      'MAX(ID) AS MaxID '#13#10#9#9' FROM dbo.ChangeLog_Master AS CL2'#13#10#9#9' WHERE' +
      ' (CLG.JobID = JobID) '#13#10#9#9'GROUP BY JobID))) AS NF ON NF.JobID = J' +
      'D.ID'#13#10'WHERE (JD.Sales_Initial LIKE '#39'PD%'#39')'#13#10#9'AND (JD.Approved_Sal' +
      'es IS NOT NULL)'#13#10#9'AND (JD.Shipped IS NULL)'#13#10#9'AND (CTL.bidresultd' +
      'ate IS NULL)'#13#10#9'AND (CTL.Lost_Sales_Date IS NULL)'#13#10#9'AND NF.Delive' +
      'ryStatus IS NOT NULL'#13#10#9'AND RTRIM(LTRIM(ISNULL(NF.DeliveryStatus,' +
      #39#39'))) <> RTRIM(LTRIM(ISNULL(JD.Committed_Delivery_Qualifier,'#39#39'))' +
      ')'
    Connection = dmProdSchedule.dbMPCS
    Parameters = <>
    Left = 1176
    Top = 416
  end
  object qryConstructionStatus: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT ID, Description'#13#10'FROM ProductProjectConstructionStatus'#13#10
    Parameters = <>
    Left = 848
    Top = 432
  end
  object dsConstructionStatus: TDataSource
    DataSet = qryConstructionStatus
    Left = 848
    Top = 464
  end
  object datLotStatus: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT'#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.' +
      'Contract_Complete'#13#10#9',JD.ContractorID'#13#10#9',JD.Elevation'#13#10#9',JD.Final' +
      '_Field_Measure'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Finalized_Sales_Amoun' +
      't'#13#10#9',JD.Finalized_Sales_Amount_Gross'#13#10#9',JD.Green_Folder_Complete' +
      'd'#13#10#9',JD.Job_Location'#13#10#9',JD.Job_Name'#13#10#9',JD.JobFolderLink'#13#10#9',JD.LF' +
      '_SIZE'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.Lot_Num'#13#10#9',JD.Owner'#13#10#9',JD.Part'#13#10 +
      #9',JD.Mfg_Start'#13#10#9',JD.pd_BuildSequence'#13#10#9',JD.pd_BuyerNotification' +
      #13#10#9',JD.pd_CabinetSelections'#13#10#9',JD.pd_Comments'#13#10#9',JD.pd_Construct' +
      'ionReleaseBy'#13#10#9',JD.pd_ConstructionReleaseDate'#13#10#9',JD.pd_Construct' +
      'ionReleaseDate'#13#10#9',JD.pd_CustomerPricingComments'#13#10#9',JD.pd_DaysSta' +
      'rtCommit'#13#10#9',JD.pd_DrawingsRev'#13#10#9',JD.pd_JobContact'#13#10#9',JD.pd_LinkT' +
      'oPDF'#13#10#9',JD.pd_pctDES'#13#10#9',JD.pd_pctPM'#13#10#9',JD.pd_Plan'#13#10#9',JD.pd_Plann' +
      'edFinalized'#13#10#9',JD.pd_POAmount'#13#10#9',JD.pd_POApproval'#13#10#9',JD.pd_PODue' +
      'Date'#13#10#9',JD.pd_PreEng'#13#10#9',JD.pd_PricingRev'#13#10#9',JD.pd_PricingRev'#13#10#9',' +
      'JD.pd_Priority'#13#10#9',JD.pd_Release'#13#10#9',JD.pd_SelectionsAuth'#13#10#9',JD.pd' +
      '_SelectorRev'#13#10#9',JD.pd_SentPODocs'#13#10#9',JD.Planned_Install_Date'#13#10#9',J' +
      'D.PlannedMfgStart'#13#10#9',JD.PMComments'#13#10#9',JD.Role_JobSuper'#13#10#9',JD.Sal' +
      'es_Amount'#13#10#9',JD.Scheduled_For_Measure'#13#10#9',JD.Services'#13#10#9',JD.Shipp' +
      'ed'#13#10#9',JD.Site_Issues_Sent'#13#10#9',JD.Site_Ready_Date'#13#10#9',CTL.SuitePOBo' +
      'x'#13#10#9',CTL.Street_Name'#13#10#9',CTL.Street_Num'#13#10#9',CTL.State'#13#10#9',CTL.Zip'#13#10 +
      #9',PD.AppSinkCTVersion'#13#10#9',PD.ArchitecturalLayout'#13#10#9',PD.BuildingNu' +
      'mber'#13#10#9',PD.CabOptionsVersion'#13#10#9',PD.GarageLocation'#13#10#9',PD.HasStruc' +
      'turalOptions'#13#10#9',PD.StructuralOptions'#13#10#9',PD.SelectionsComplete'#13#10#9 +
      ',PD.SelectionsReceived'#13#10#9',PD.UnitType'#13#10#9',SH.FieldMeasureBooks AS' +
      ' FieldMeasureBooksRevision'#13#10#9',SH.ApprovedDrawings AS ApprovedDra' +
      'wingsVersion'#13#10#9',SH.Selector AS SelectorRevision'#13#10#9',SH.BillingShe' +
      'et AS BillingSheetRevision'#13#10#9',SH.MasterCabinetFile AS MasterCabi' +
      'netFileVersion'#13#10#9',SH.MasterContract AS MasterContractRevision'#13#10#9 +
      ',SH.AppliancePlumbingCounters AS AppliancePlumbingCountersRevisi' +
      'on'#13#10#9',SH.ContractAddendum AS [Version]'#13#10#9',SH.ContractAddendumID'#13 +
      #10#9',CASE '#13#10#9#9'WHEN PD.LateChangeRequestDate IS NOT NULL AND PD.Lat' +
      'eChangeCompleteDate IS NULL THEN '#39'0-Changes Needed'#39#13#10#9#9'WHEN JD.S' +
      'hipped IS NOT NULL THEN '#39'7-Shipped'#39#13#10#9#9'WHEN JD.Finalized_Sales I' +
      'S NOT NULL THEN '#39'6-Finalized'#39#13#10#9#9'WHEN JD.pd_POApproval IS NOT NU' +
      'LL THEN '#39'5-Billing Complete'#39#13#10#9#9'WHEN PD.SelectionsComplete IS NO' +
      'T NULL THEN '#39'4-Selections Complete'#39#13#10#9#9'WHEN PD.SelectionsReceive' +
      'd IS NOT NULL THEN '#39'3-Selections Received'#39#13#10#9#9'WHEN JD.pd_Constru' +
      'ctionReleaseDate IS NOT NULL THEN '#39'2-Released'#39#13#10#9#9'WHEN JD.pd_Con' +
      'structionReleaseDate IS NULL THEN '#39'1-Unreleased'#39#13#10#9'ELSE '#39'No Stag' +
      'e'#39#13#10#9'END AS LotStatus'#13#10#13#10#9',CASE '#13#10#9#9'WHEN PD.LateChangeRequestDat' +
      'e IS NOT NULL AND PD.LateChangeCompleteDate IS NULL THEN DATEDIF' +
      'F(dd, PD.LateChangeRequestDate, GETDATE())'#13#10#9#9'WHEN JD.Shipped IS' +
      ' NOT NULL THEN DATEDIFF(dd, JD.Shipped, GETDATE())'#13#10#9#9'WHEN JD.Fi' +
      'nalized_Sales IS NOT NULL THEN DATEDIFF(dd, JD.Finalized_Sales, ' +
      'GETDATE())'#13#10#9#9'WHEN JD.pd_POApproval IS NOT NULL THEN DATEDIFF(dd' +
      ', JD.pd_POApproval, GETDATE())'#13#10#9#9'WHEN PD.SelectionsComplete IS ' +
      'NOT NULL THEN DATEDIFF(dd, PD.SelectionsComplete, GETDATE())'#13#10#9#9 +
      'WHEN PD.SelectionsReceived IS NOT NULL THEN DATEDIFF(dd, PD.Sele' +
      'ctionsReceived, GETDATE())'#13#10#9#9'WHEN JD.pd_ConstructionReleaseDate' +
      ' IS NOT NULL THEN DATEDIFF(dd, JD.pd_ConstructionReleaseDate, GE' +
      'TDATE())'#13#10#9#9'WHEN JD.pd_ConstructionReleaseDate IS NULL THEN DATE' +
      'DIFF(dd, CTL.loggedin, GETDATE())'#13#10#9'ELSE '#39'No Stage'#39#13#10#9'END AS Day' +
      'sInLotStatus'#13#10#13#10#9',CASE '#13#10#9#9'WHEN JD.Finalized_Sales IS NOT NULL T' +
      'HEN Finalized_Sales_Amount'#13#10#9#9'WHEN JD.pd_POApproval IS NOT NULL ' +
      'THEN pd_POAmount'#13#10#9#9'ELSE JD.Target_Finalized_Amount'#13#10#9' END AS Fi' +
      'nalized'#13#10#9',CASE '#13#10#9#9'WHEN PD.MissingLoggedDate IS NOT NULL AND PD' +
      '.MissingCompleteDate IS NULL THEN '#39'0 - Missing Information'#39#13#10#9#9'W' +
      'HEN ISNULL(LCD.SelectionsProcessing,0) = 1 AND ISNULL(LCD.Select' +
      'ionsProcessingComplete,0) = 0 THEN '#39'0- Late Change'#39' -- 0 Late Ch' +
      'ange'#13#10#9#9'WHEN JD.Shipped IS NOT NULL THEN '#39'7- Shipped'#39#13#10#9#9'WHEN JD' +
      '.Finalized_Sales IS NOT NULL THEN '#39'6- Manufacting'#39#13#10#9#9'WHEN JD.Gr' +
      'een_Folder_Completed IS NOT NULL THEN '#39'5- Green Folder Complete'#39 +
      #13#10#9#9'WHEN JD.Final_Field_Measure IS NOT NULL AND pd_POApproval IS' +
      ' NOT NULL THEN '#39'4- Order Processing'#39#13#10#9#9'WHEN JD.pd_POApproval IS' +
      ' NOT NULL THEN '#39'3- Selections Complete'#39#13#10#9#9'WHEN PD.SelectionsRec' +
      'eived IS NOT NULL THEN '#39'2.5- Selections Processing'#39#13#10#9#9'WHEN JD.p' +
      'd_ConstructionReleaseDate IS NOT NULL AND ISNULL(pd_MeetingRequi' +
      'redBox,0) = 0 '#13#10#9#9#9'AND (FLOOR(('#13#10#9#9#9'CASE '#13#10#9#9#9#9'WHEN DATEDIFF(dd,' +
      ' GETDATE(), JD.Committed_Delivery_Date) >= 7'#13#10#9#9#9#9#9'THEN DATEDIFF' +
      '(dd, GETDATE(), JD.Committed_Delivery_Date) - 1'#13#10#9#9#9#9'ELSE DATEDI' +
      'FF(dd, GETDATE(), JD.Committed_Delivery_Date)'#13#10#9#9#9#9'END'#13#10#9#9#9') / 7' +
      '.00)) < = 14 THEN '#39'2- Released'#39#13#10#9' ELSE '#39'1 - Unreleased'#39#13#10#9' END ' +
      'SelectionsProcessingStage'#13#10#9',P.ProjectName'#13#10#9',P.ManagedSelfManag' +
      'ed'#13#10#9',P.MarketingName'#13#10#9',PPA.BaseHouseAmount'#13#10#9',CASE WHEN P.Fiel' +
      'dMeasureDay <> ('#13#10#9#9#9#9'DATENAME(WEEKDAY, CASE WHEN JD.Site_Ready_' +
      'Date > (DATEADD(wk, P.FieldMeasureEndRange, GETDATE()))'#13#10#9#9#9#9#9#9#9 +
      'THEN NULL ELSE (DATEADD(WK, - P.FieldMeasureWeeks, JD.Site_Ready' +
      '_Date)) END)) THEN DATEADD(dd, (7 - ('#13#10#9#9#9#9#9#9#9'(DATEPART(WEEKDAY,' +
      ' CASE '#13#10#9#9#9#9#9#9#9#9#9#9'WHEN JD.Site_Ready_Date > (DATEADD(wk, P.Field' +
      'MeasureEndRange, GETDATE())) THEN NULL'#13#10#9#9#9#9#9#9#9#9#9#9'ELSE (DATEADD(' +
      'WK, - P.FieldMeasureWeeks, JD.Site_Ready_Date)) END)) - '#13#10#9#9#9#9#9#9 +
      #9'(CASE WHEN P.FieldMeasureDay = '#39'Sunday'#39' THEN 1'#13#10#9#9#9#9#9#9#9#9#9'WHEN P' +
      '.FieldMeasureDay = '#39'Monday'#39' THEN 2'#13#10#9#9#9#9#9#9#9#9#9'WHEN P.FieldMeasure' +
      'Day = '#39'Tuesday'#39' THEN 3'#13#10#9#9#9#9#9#9#9#9#9'WHEN P.FieldMeasureDay = '#39'Wedne' +
      'sday'#39' THEN 4'#13#10#9#9#9#9#9#9#9#9#9'WHEN P.FieldMeasureDay = '#39'Thursday'#39' THEN ' +
      '5'#13#10#9#9#9#9#9#9#9#9#9'WHEN P.FieldMeasureDay = '#39'Friday'#39' THEN 6'#13#10#9#9#9#9#9#9#9#9#9'W' +
      'HEN P.FieldMeasureDay = '#39'Saturday'#39' THEN 7 END)))'#13#10#9#9#9#9', (CASE WH' +
      'EN JD.Site_Ready_Date > (DATEADD(wk, P.FieldMeasureEndRange, GET' +
      'DATE())) THEN NULL'#13#10#9#9#9#9#9#9#9'ELSE (DATEADD(WK, - P.FieldMeasureWee' +
      'ks, JD.Site_Ready_Date)) END))'#13#10#9#9'ELSE CASE WHEN JD.Site_Ready_D' +
      'ate > (DATEADD(wk, P.FieldMeasureEndRange, GETDATE())) THEN NULL' +
      ' ELSE (DATEADD(WK, - P.FieldMeasureWeeks, JD.Site_Ready_Date)) E' +
      'ND'#13#10#9#9'END AS CalcScheduledFieldMeasure'#13#10#9',(SELECT COUNT(*) FROM ' +
      'Calendar WHERE CalendarDays BETWEEN ISNULL(JD.Green_Folder_Compl' +
      'eted,GETDATE()) AND JD.Committed_Delivery_Original) AS DaysBetwe' +
      'enGFCandOriCDD'#13#10#9',FM.Description AS FieldMeasureRequired'#13#10#9',V.Fi' +
      'nalVersionDate'#13#10#9',CASE '#13#10#9#9'WHEN PD.LateChangeRequestDate IS NOT ' +
      'NULL AND PD.LateChangeCompleteDate IS NULL THEN '#39'Changes Needed'#39 +
      #13#10#9#9'WHEN PD.LateChangeCompleteDate IS NOT NULL THEN '#39'Complete'#39#13#10 +
      #9#9'ELSE NULL'#13#10#9' END AS LateChangeStatus'#13#10#9',PCO.PCONumber'#13#10#9',CAST(' +
      'PCO.PCONumber AS VARCHAR(10))+'#39'-'#39'+SD.Description AS PCONumberSta' +
      'tus'#13#10#9',PP.[Plan]'#13#10#9',PPS.Description AS PlanOverallStatus'#13#10#9',CASE' +
      ' '#13#10#9#9'WHEN ISNULL(LCD.SelectionsProcessing,0) = 1 AND ISNULL(LCD.' +
      'SelectionsProcessingComplete,0) = 0 THEN (SELECT Description FRO' +
      'M [dbo].[SelectionsStage] WHERE ID = 1) -- 0 Late Change'#13#10#9#9'WHEN' +
      ' JD.Shipped IS NOT NULL THEN (SELECT Description FROM [dbo].[Sel' +
      'ectionsStage] WHERE ID = 12) -- 7 Shipped'#13#10#9#9'WHEN JD.Finalized_S' +
      'ales IS NOT NULL THEN (SELECT Description FROM [dbo].[Selections' +
      'Stage] WHERE ID = 11) -- 6 Manufacting'#13#10#9#9'WHEN JD.Green_Folder_C' +
      'ompleted IS NOT NULL THEN (SELECT Description FROM [dbo].[Select' +
      'ionsStage] WHERE ID = 10) -- 5 Green Folder Complete'#13#10#9#9'WHEN JD.' +
      'Final_Field_Measure IS NOT NULL AND pd_POApproval IS NOT NULL TH' +
      'EN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 9' +
      ') -- 4 Order Processing'#9#9#9#13#10#9#9'WHEN JD.pd_POApproval IS NOT NULL ' +
      'THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID =' +
      ' 8) -- 3 Selections Complete'#13#10#9#9'WHEN PD.SelectionsReceived IS NO' +
      'T NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHE' +
      'RE ID = 13) -- 2.5 Selections Processing '#13#10#9#9'WHEN JD.pd_Customer' +
      'Approval IS NOT NULL THEN (SELECT Description FROM [dbo].[Select' +
      'ionsStage] WHERE ID = 7) -- 2.4 Builder Approval'#13#10#9#9'WHEN JD.pd_S' +
      'electionsAuth IS NOT NULL THEN (SELECT Description FROM [dbo].[S' +
      'electionsStage] WHERE ID = 6) -- 2.3 Customer Drawing Approval'#13#10 +
      #9#9'WHEN JD.pd_ProposalSent IS NOT NULL THEN (SELECT Description F' +
      'ROM [dbo].[SelectionsStage] WHERE ID = 5) -- 2.2 Customer Select' +
      'ion Approval'#13#10#9#9'WHEN JD.pd_BuyerNotification IS NOT NULL THEN (S' +
      'ELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 4) -- ' +
      '2.1 Customer Meeting'#13#10#9#9'WHEN JD.pd_ConstructionReleaseDate IS NO' +
      'T NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHE' +
      'RE ID = 3) -- 2- Sales Release'#13#10#9' ELSE (SELECT Description FROM ' +
      '[dbo].[SelectionsStage] WHERE ID = 2)'#13#10#9' END SelectionsStage'#13#10#9#13 +
      #10#9',(SELECT CASE '#13#10#9#9#9#9'WHEN DATEDIFF(DAY, JD.Site_Ready_Date, JD.' +
      'Committed_Delivery_Date) >= 0'#13#10#9#9#9#9#9'THEN FLOOR(DATEDIFF(DAY, JD.' +
      'Site_Ready_Date, JD.Committed_Delivery_Date) / 7.0)'#13#10#9#9#9#9'ELSE CE' +
      'ILING(DATEDIFF(DAY, GETDATE(), JD.Committed_Delivery_Date) / 7.0' +
      ')'#13#10#9#9#9#9'END AS weeks'#13#10#9') AS SiteComDelvWks'#13#10#9#13#10#9',(SELECT CASE '#13#10#9 +
      #9#9#9'WHEN DATEDIFF(DAY, GETDATE(), JD.Site_Ready_Date) >= 0'#13#10#9#9#9#9#9 +
      'THEN FLOOR(DATEDIFF(DAY, GETDATE(), JD.Site_Ready_Date) / 7.0)'#13#10 +
      #9#9#9#9'ELSE CEILING(DATEDIFF(DAY, GETDATE(), JD.Site_Ready_Date) / ' +
      '7.0)'#13#10#9#9#9#9'END AS weeks'#13#10#9') AS SiteReadyWeeks'#13#10#13#10#9',SPH.Descriptio' +
      'n AS SpecHome'#13#10#9',CLSP.NextFollowUp AS SPNextFollowUp'#13#10#9',CLSP.Las' +
      'tComment AS SPLastComment'#13#10#13#10#9',CASE '#13#10#9#9'WHEN JD.pd_POApproval IS' +
      ' NOT NULL THEN 999'#13#10#9#9'ELSE CAST(DATEDIFF(WK, GETDATE(), DATEADD(' +
      'WK, - P.SelectionCutOffWeeks, JD.Site_Ready_Date)) AS VARCHAR(10' +
      '))'#13#10#9#9'END AS WeekFromSelectionCutOff'#13#10#13#10#9',C.Name AS Contractor'#13#10 +
      #13#10#9',(SELECT CASE '#13#10#9#9#9#9'WHEN DATEDIFF(DAY, GETDATE(), JD.Committe' +
      'd_Delivery_Date) >= 0'#13#10#9#9#9#9#9'THEN FLOOR(DATEDIFF(DAY, GETDATE(), ' +
      'JD.Committed_Delivery_Date) / 7.0)'#13#10#9#9#9#9'ELSE CEILING(DATEDIFF(DA' +
      'Y, GETDATE(), JD.Committed_Delivery_Date) / 7.0)'#13#10#9#9#9#9'END AS wee' +
      'ks'#13#10#9') AS BusinessWeeks'#13#10#13#10#9',TASK.PMTaskHours'#13#10#9',TASK.SMTaskHour' +
      's'#13#10#9',TASK.TotalTaskHours'#13#10#9',TUA.BuilderContractAmount'#13#10'FROM dbo.' +
      'ProductProjects AS P'#13#10#9'INNER JOIN dbo.PCJobData AS JD ON JD.Proj' +
      'ectID = P.ID'#13#10#9'INNER JOIN dbo.customteamlog AS CTL ON CTL.jobnum' +
      ' = JD.ID'#13#10#9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.' +
      'ID'#13#10#9'LEFT OUTER JOIN dbo.PCOProjectStakeHolders SH ON SH.Project' +
      'ID = JD.ProjectID AND SH.PCOID = PD.PCOID '#13#10#9'LEFT OUTER JOIN Pro' +
      'jectPlansContractAddendum PPA ON PPA.ProjectID = JD.ProjectID AN' +
      'D PPA.PlanID = PD.PlanID AND PPA.ContractAddendumID = SH.Contrac' +
      'tAddendumID'#13#10#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.Plan' +
      'ID'#13#10#9'LEFT OUTER JOIN dbo.ProductFieldMeasureRequired AS FM ON FM' +
      '.ID = P.FieldMeasureRequiredID'#13#10#9'LEFT OUTER JOIN CompanyOptions.' +
      'dbo.LotSelectionVersions V ON V.JobID = JD.ID AND V.FinalVersion' +
      'Date IS NOT NULL'#13#10#9'LEFT OUTER JOIN PCOs PCO ON PCO.ID = PD.PCOID' +
      #13#10#9'LEFT OUTER JOIN ProjectPlanOverallStatus POS ON POS.ProjectID' +
      ' = JD.ProjectID AND POS.PCOID = PD.PCOID AND POS.PlanID = PD.Pla' +
      'nID'#13#10#9'LEFT OUTER JOIN PCOProjectStatus PPS ON PPS.ID = POS.PCOSt' +
      'atusID'#13#10#9'LEFT OUTER JOIN dbo.SpecHome SPH ON SPH.ID = JD.SpecHom' +
      'eID'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT JobID_New'#13#10#9#9#9',userlogged AS L' +
      'astLoggedInBy'#13#10#9#9#9',why AS LastComment'#13#10#9#9#9',changeto AS NextFollo' +
      'wUp'#13#10#9#9#9',FollowUpSource'#13#10#9#9'FROM dbo.ChangeLog AS CM'#13#10#9#9'WHERE (ID' +
      ' = ('#13#10#9#9#9#9#9'SELECT MAX(ID) AS MaxID'#13#10#9#9#9#9#9'FROM dbo.ChangeLog AS C' +
      'M2'#13#10#9#9#9#9#9'WHERE (CM.JobID_New = JobID_New)'#13#10#9#9#9#9#9#9'AND (FollowUpSo' +
      'urce = '#39'Selections Processing'#39')))'#13#10#9#9') AS CLSP ON JD.ID = CLSP.J' +
      'obID_New'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorI' +
      'D'#13#10#9'LEFT OUTER JOIN'#13#10'    (SELECT CASE WHEN TIM.JobID = 0 THEN TI' +
      'M.ProjectID ELSE TIM.JobID END AS JobID'#13#10#9#9#9',SUM(CASE WHEN TAS.D' +
      'epartmentID = 1 THEN TIM.TimeOnTask END) AS PMTaskHours'#13#10#9#9#9',SUM' +
      '(CASE WHEN TAS.DepartmentID = 2 THEN TIM.TimeOnTask END) AS SMTa' +
      'skHours'#13#10#9#9#9',SUM(TIM.TimeOnTask) AS TotalTaskHours'#13#10#9#9' FROM Time' +
      'Tracking TIM'#13#10#9#9#9'INNER JOIN TimeTasks TAS ON TAS.ID = TIM.TaskID' +
      #13#10#9#9' GROUP BY CASE WHEN TIM.JobID = 0 THEN TIM.ProjectID ELSE Jo' +
      'bID END) TASK ON CASE WHEN TASK.JobID = 0 THEN JD.ProjectID ELSE' +
      ' TASK.JobID END = JD.ID'#13#10#9'LEFT OUTER JOIN CompanyOptions.dbo.vTo' +
      'tals TUA ON TUA.JobID = JD.ID AND TUA.VersionID = V.ID'#13#10#9'LEFT OU' +
      'TER JOIN mpcs.dbo.LateChangesByDepartment LCD ON LCD.JobID = JD.' +
      'ID'#13#10#9'LEFT OUTER JOIN ProjectPlanOverallStatus S ON S.ProjectID =' +
      ' SH.ProjectID AND S.PCOID = SH.PCOID AND S.PlanID = PP.ID'#9#13#10#9'LEF' +
      'T OUTER JOIN PCOProjectStatus SD ON SD.ID = S.PCOStatusID'#13#10'WHERE' +
      ' (JD.Sales_Initial = '#39'PD'#39')'#13#10#9'AND (JD.Approved_Sales IS NOT NULL)' +
      #13#10#9'AND (CTL.bidresultdate IS NULL)'#13#10#9'AND (CTL.Lost_Sales_Date IS' +
      ' NULL)'#13#10#9'AND NOT(JD.Shipped IS NOT NULL AND P.CompleteDate IS NO' +
      'T NULL) '
    Parameters = <>
    Left = 639
    Top = 696
  end
  object dsLotStatus: TDataSource
    DataSet = datLotStatus
    Left = 640
    Top = 752
  end
  object qryMiscCharges: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (AllStage VARCHAR(50))'#13#10#13#10'INSERT INTO @TABL' +
      'E (AllStage) VALUES'#13#10#9'('#39'8- Payment Received'#39'),'#13#10#9'('#39'7 - Invoiced'#39 +
      '),'#13#10#9'('#39'6- Installed'#39'),'#13#10#9'('#39'5- Processing Order'#39'),'#13#10#9'('#39'4- PO Rece' +
      'ived'#39'),'#13#10#9'('#39'3- WO Approved'#39'),'#13#10#9'('#39'2- Proposal Sent'#39'),'#13#10#9'('#39'1- Req' +
      'uest'#39'),'#13#10#9'('#39' No Stage'#39')'#13#10#13#10'SELECT '#13#10#9'MC.ID'#13#10#9',MC.wonum'#13#10#9',MC.woJ' +
      'obID'#13#10#9',MC.JobNum'#13#10#9',MC.Part'#13#10#9',MC.ContractorID'#13#10#9',MC.Contractor' +
      #13#10#9',MC.Job_Name'#13#10#9',MC.Job_Location'#13#10#9',MC.Sales_Initial'#13#10#9',MC.woF' +
      'inalizedAmount'#13#10#9',MC.MiscChargeBillMethod'#13#10#9',MC.woclass'#13#10#9',MC.St' +
      'age'#13#10#9',MC.woLinktoMiscCharges'#13#10#9',MC.woLinkToApproval'#13#10#9',MC.pd_Li' +
      'nkToBuilderPO'#13#10#9',MC.woInvoiceDate'#13#10#9',MC.woPaymentReceived'#13#10#9',MC.' +
      'wocomments'#13#10#9',MC.FollowUpDate'#13#10#9',MC.FollowUpComments'#13#10#9',MC.JobSc' +
      'oredLoggedDate'#13#10#9',MC.MiscStage'#13#10#9',MC.woLoggedin'#13#10#9',MC.woCreatedB' +
      'y'#13#10#9',MC.Stage_1_Complete_DT'#13#10#9',MC.woapptdate'#13#10#9',MC.woappt_comple' +
      'tedate'#13#10#9',T.AllStage'#13#10#9',MC.ProjectName'#13#10#9',MC.DaysInStage'#13#10'FROM @' +
      'TABLE T'#13#10#9'LEFT OUTER JOIN'#13#10#9'(SELECT '#13#10#9#9'WO.ID'#13#10#9#9',WO.wonum'#13#10#9#9',W' +
      'O.woJobID'#13#10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9',JD.ContractorID'#13#10#9#9',C.Na' +
      'me AS Contractor'#13#10#9#9',JD.Job_Name'#13#10#9#9',JD.Job_Location'#13#10#9#9',JD.Sale' +
      's_Initial'#13#10#9#9',JD.Owner'#13#10#9#9',WO.wologgedin'#13#10#9#9',WO.woCreatedBy'#13#10#9#9',' +
      'WO.woFinalizedAmount'#13#10#9#9',WO.MiscChargeBillMethod'#13#10#9#9',WO.woclass'#13 +
      #10#9#9',WO.Stage'#13#10#9#9',WO.woLinktoMiscCharges'#13#10#9#9',WO.woLinkToApproval'#13 +
      #10#9#9',WO.pd_LinkToBuilderPO'#13#10#9#9',WO.woInvoiceDate'#13#10#9#9',WO.woPaymentR' +
      'eceived'#13#10#9#9',WO.wocomments'#13#10#9#9',NF.NewWorkOrderDate AS FollowUpDat' +
      'e'#13#10#9#9',NF.Comment AS FollowUpComments'#13#10#9#9',WO.woappt_loggedindate ' +
      'AS JobScoredLoggedDate'#13#10#9#9',CASE'#13#10#9#9#9'WHEN WO.woPaymentReceived IS' +
      ' NOT NULL THEN '#39'8- Payment Received'#39#13#10#9#9#9'WHEN WO.pd_LinkToBuilde' +
      'rPODate IS NOT NULL AND WO.woInvoiceDate IS NOT NULL THEN '#39'7 - I' +
      'nvoiced'#39#13#10#9#9#9'WHEN WO.pd_LinkToBuilderPODate IS NOT NULL AND WO.w' +
      'oappt_completedate IS NOT NULL THEN '#39'6- Installed'#39#13#10#9#9#9'WHEN WO.p' +
      'd_LinkToBuilderPODate IS NOT NULL AND WO.Stage_1_Complete_DT IS ' +
      'NOT NULL THEN '#39'5- Processing Order'#39#13#10#9#9#9'WHEN WO.pd_LinkToBuilder' +
      'PODate IS NOT NULL THEN '#39'4- PO Received'#39#13#10#9#9#9'WHEN WO.woLinkToApp' +
      'rovalDate IS NOT NULL THEN '#39'3- WO Approved'#39#13#10#9#9#9'WHEN WO.woLinkto' +
      'MiscChargesDate IS NOT NULL THEN '#39'2- Proposal Sent'#39#13#10#9#9#9'WHEN WO.' +
      'woLoggedin IS NOT NULL THEN '#39'1- Request'#39#13#10#9#9' ELSE '#39' No Stage'#39#13#10#9 +
      #9' END AS MiscStage'#13#10#9#9',CASE'#13#10#9#9#9'WHEN WO.woPaymentReceived IS NOT' +
      ' NULL THEN DATEDIFF(dd,WO.woPaymentReceived, GETDATE())'#13#10#9#9#9'WHEN' +
      ' WO.pd_LinkToBuilderPODate IS NOT NULL AND WO.woInvoiceDate IS N' +
      'OT NULL THEN DATEDIFF(dd,WO.woInvoiceDate, GETDATE())'#13#10#9#9#9'WHEN W' +
      'O.pd_LinkToBuilderPODate IS NOT NULL AND WO.woappt_completedate ' +
      'IS NOT NULL THEN DATEDIFF(dd,WO.woappt_completedate, GETDATE())'#13 +
      #10#9#9#9'WHEN WO.pd_LinkToBuilderPODate IS NOT NULL AND WO.Stage_1_Co' +
      'mplete_DT IS NOT NULL THEN DATEDIFF(dd,WO.Stage_1_Complete_DT, G' +
      'ETDATE())'#13#10#9#9#9'WHEN WO.pd_LinkToBuilderPODate IS NOT NULL THEN DA' +
      'TEDIFF(dd,WO.pd_LinkToBuilderPODate, GETDATE())'#13#10#9#9#9'WHEN WO.woLi' +
      'nkToApprovalDate IS NOT NULL THEN DATEDIFF(dd,WO.woLinkToApprova' +
      'lDate, GETDATE())'#13#10#9#9#9'WHEN WO.woLinktoMiscChargesDate IS NOT NUL' +
      'L THEN DATEDIFF(dd,WO.woLinktoMiscChargesDate, GETDATE())'#13#10#9#9#9'WH' +
      'EN WO.woLoggedin IS NOT NULL THEN DATEDIFF(dd,WO.woLoggedin, GET' +
      'DATE())'#13#10#9#9' ELSE '#39' No Stage'#39#13#10#9#9' END AS DaysInStage'#13#10#9#9',WO.Stage' +
      '_1_Complete_DT'#13#10#9#9',WO.woapptdate'#13#10#9#9',WO.woappt_completedate'#13#10#9#9',' +
      'P.ProjectName'#13#10#9'FROM workorder WO'#13#10#9#9'LEFT OUTER JOIN PCJobData J' +
      'D ON JD.ID = WO.woJobID'#13#10#9#9'LEFT OUTER JOIN Contractor C ON C.ID ' +
      '= JD.ContractorID'#13#10#9#9'LEFT OUTER JOIN'#13#10#9#9#9'(SELECT ID, WONum, NewW' +
      'orkOrderDate, Comment'#13#10#9#9#9' FROM ChangeLog_WorkOrder AS CLG'#13#10#9#9#9' ' +
      'WHERE (ID IN'#13#10#9#9#9#9'(SELECT MAX(ID) AS MaxID'#13#10#9#9#9#9' FROM ChangeLog_' +
      'WorkOrder AS CL2'#13#10#9#9#9#9' WHERE (CLG.WONum = WONum)'#13#10#9#9#9#9' GROUP BY ' +
      'WONum))) AS NF ON NF.WONum = WO.WONum'#13#10#9#9'LEFT OUTER JOIN Product' +
      'Projects P ON P.ID = JD.ProjectID'#13#10#9'WHERE WO.woclass IN ('#39'MISC-D' +
      #39', '#39'MISC'#39','#39'MISC-W'#39') '#13#10#9#9'AND JD.Sales_Initial = '#39'PD'#39#13#10#9#9'AND WO.wo' +
      'Cancel IS NULL) MC ON MC.MiscStage = T.AllStage'#13#10
    Parameters = <>
    Left = 1048
    Top = 696
  end
  object dsMiscCharges: TDataSource
    DataSet = qryMiscCharges
    Left = 1048
    Top = 752
  end
  object qryFindWONum: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ID INT = :ID'#13#10'DECLARE @LOOKFOR VARCHAR(10) = :LookFor'#13#10 +
      #13#10'SELECT DISTINCT '#13#10#9'CASE '#13#10#9#9'WHEN @LOOKFOR = '#39'Job'#39' THEN JobNum'#13 +
      #10#9#9'WHEN @LOOKFOR = '#39'WO'#39' THEN ID'#13#10#9' END AS ID'#13#10#9' ,CASE WHEN @LOOK' +
      'FOR = '#39'WO'#39' THEN woJobID ELSE NULL END AS JobID'#13#10'FROM workorder'#13#10 +
      'WHERE (JobNum = @ID AND @LOOKFOR = '#39'Job'#39') OR'#13#10#9'(WONum = @ID AND ' +
      '@LOOKFOR = '#39'WO'#39')'#13#10
    Parameters = <
      item
        Name = 'ID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'LookFor'
        DataType = ftString
        Size = 10
        Value = Null
      end>
    Left = 232
    Top = 304
  end
  object qryPCTOrderProcess: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    Filter = 'EmployeeStatus = '#39'Active'#39
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'EL.PCTUserID As UserID'#13#10#9',EL.ID AS EmployeeID'#13#10#9',ISNUL' +
      'L(EL.PreferredFirstName, EL.FirstName) AS FirstName'#13#10#9',EL.FullNa' +
      'me'#13#10#9',EL.Department'#13#10#9',EL.JobTitle'#13#10#9',ISNULL(U.ProductionBidandM' +
      'erch,0) AS BidandMerchPM'#13#10#9',ISNULL(U.ProductionOP,0) AS OrderPro' +
      'cessingPM'#13#10#9',ISNULL(U.ProductionDES,0) AS PCTDesigner'#13#10#9',EL.Empl' +
      'oyeeStatus'#13#10'FROM gasBinder.dbo.Users U'#13#10#9'INNER JOIN HR.dbo.vEmpl' +
      'oyeeList EL ON  EL.PCTUserID = U.UserID'#13#10'WHERE ISNULL(U.Producti' +
      'onOP,0)  = 1 AND  EL.ID IN (SELECT EmployeeID FROM DesEngDeptEmp' +
      'loyees WHERE DepartmentID = 11)'#13#10'ORDER BY EL.PCTUserID'
    Parameters = <>
    Left = 216
    Top = 371
  end
  object dsPCTOrderProcess: TDataSource
    DataSet = qryPCTOrderProcess
    Left = 272
    Top = 371
  end
  object qryPCTDesigner: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    Filter = 'EmployeeStatus = '#39'Active'#39
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'EL.PCTUserID As UserID'#13#10#9',EL.ID AS EmployeeID'#13#10#9',EL.Fi' +
      'rstName'#13#10#9',EL.FullName'#13#10#9',EL.Department'#13#10#9',EL.JobTitle'#13#10#9',ISNULL' +
      '(U.ProductionBidandMerch,0) AS BidandMerchPM'#13#10#9',ISNULL(U.Product' +
      'ionOP,0) AS OrderProcessingPM'#13#10#9',ISNULL(U.ProductionDES,0) AS PC' +
      'TDesigner'#13#10#9',EL.EmployeeStatus'#13#10'FROM gasBinder.dbo.Users U'#13#10#9'INN' +
      'ER JOIN HR.dbo.vEmployeeList EL ON  EL.PCTUserID = U.UserID'#13#10'WHE' +
      'RE  EL.ID IN (SELECT EmployeeID FROM DesEngDeptEmployees WHERE D' +
      'epartmentID = 11) AND ISNULL(U.ProductionDES,0) = 1'#13#10'ORDER BY EL' +
      '.PCTUserID'
    Parameters = <>
    Left = 1016
    Top = 216
  end
  object pmLotStatus: TPopupMenu
    OnPopup = pmLotStatusPopup
    Left = 84
    Top = 325
    object LotPCO1: TMenuItem
      Caption = 'Lot PCO'
      OnClick = LotPCO1Click
    end
    object MenuItem2: TMenuItem
      Caption = 'View Production Tasks'
      OnClick = MenuItem2Click
    end
    object MenuItem3: TMenuItem
      Caption = 'Task Time'
      Visible = False
      OnClick = MenuItem3Click
    end
  end
  object popDelivery: TPopupMenu
    OnPopup = popDeliveryPopup
    Left = 84
    Top = 439
    object LotPCO4: TMenuItem
      Caption = 'Lot PCO'
      OnClick = LotPCO4Click
    end
  end
  object pmExceptions: TPopupMenu
    Left = 496
    Top = 504
    object Refresh1: TMenuItem
      Caption = 'Refresh'
      OnClick = Refresh1Click
    end
  end
  object qrySelections: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Shipped'#13#10 +
      #9',JD.ProjectID'#13#10#9',CASE'#13#10#9#9'WHEN ISNULL(LCD.CabinetDesign,0) = 1 A' +
      'ND ISNULL(LCD.CabinetDesignComplete,0) = 0 THEN (SELECT Descript' +
      'ion FROM [dbo].[SelectionsStage] WHERE ID = 1) -- 0 Late Change'#13 +
      #10#9#9'WHEN JD.Shipped IS NOT NULL THEN (SELECT Description FROM [db' +
      'o].[SelectionsStage] WHERE ID = 12) -- 7 Shipped'#13#10#9#9'WHEN JD.Fina' +
      'lized_Sales IS NOT NULL THEN (SELECT Description FROM [dbo].[Sel' +
      'ectionsStage] WHERE ID = 11) -- 6 Manufacting'#13#10#9#9'WHEN JD.Green_F' +
      'older_Completed IS NOT NULL THEN (SELECT Description FROM [dbo].' +
      '[SelectionsStage] WHERE ID = 10) -- 5 Green Folder Complete'#13#10#9#9'W' +
      'HEN JD.Final_Field_Measure IS NOT NULL AND pd_POApproval IS NOT ' +
      'NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE' +
      ' ID = 9) -- 4 Order Processing'#9#9#9#13#10#9#9'WHEN JD.pd_POApproval IS NO' +
      'T NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHE' +
      'RE ID = 8) -- 3 Selections Complete'#13#10#9#9'WHEN PD.SelectionsReceive' +
      'd IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsSta' +
      'ge] WHERE ID = 13) -- 2.5 Selections Processing '#13#10#9#9'WHEN JD.pd_C' +
      'ustomerApproval IS NOT NULL THEN (SELECT Description FROM [dbo].' +
      '[SelectionsStage] WHERE ID = 7) -- 2.4 Builder Approval'#13#10#9#9'WHEN ' +
      'JD.pd_SelectionsAuth IS NOT NULL THEN (SELECT Description FROM [' +
      'dbo].[SelectionsStage] WHERE ID = 6) -- 2.3 Customer Drawing App' +
      'roval'#13#10#9#9'WHEN JD.pd_ProposalSent IS NOT NULL THEN (SELECT Descri' +
      'ption FROM [dbo].[SelectionsStage] WHERE ID = 5) -- 2.2 Customer' +
      ' Selection Approval'#13#10#9#9'WHEN JD.pd_BuyerNotification IS NOT NULL ' +
      'THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID =' +
      ' 4) -- 2.1 Customer Meeting'#13#10#9#9'WHEN JD.pd_ConstructionReleaseDat' +
      'e IS NOT NULL OR PD.SalesReleaseDate IS NOT NULL THEN (SELECT De' +
      'scription FROM [dbo].[SelectionsStage] WHERE ID = 3) -- 2- Sales' +
      ' Release'#13#10#9' ELSE (SELECT Description FROM [dbo].[SelectionsStage' +
      '] WHERE ID = 2)'#13#10#9' END SelectionsStage'#13#10#13#10#9',CASE'#13#10#9#9'WHEN JD.Ship' +
      'ped IS NOT NULL THEN DATEDIFF(dd, JD.Shipped, GETDATE())'#13#10#9#9'WHEN' +
      ' JD.Finalized_Sales IS NOT NULL THEN DATEDIFF(dd, JD.Finalized_S' +
      'ales, GETDATE())'#13#10#9#9'WHEN JD.Green_Folder_Completed IS NOT NULL T' +
      'HEN DATEDIFF(dd, JD.Green_Folder_Completed, GETDATE())'#13#10#9#9'WHEN J' +
      'D.Final_Field_Measure IS NOT NULL AND pd_POApproval IS NOT NULL ' +
      'THEN DATEDIFF(dd,COALESCE(JD.Final_Field_Measure, pd_POApproval)' +
      ', GETDATE())'#9#9#13#10#9#9'WHEN JD.pd_POApproval IS NOT NULL THEN DATEDIF' +
      'F(dd, JD.pd_POApproval, GETDATE())'#13#10#9#9'WHEN PD.SelectionsReceived' +
      ' IS NOT NULL THEN DATEDIFF(dd, PD.SelectionsReceived, GETDATE())' +
      ' '#13#10#9#9'WHEN JD.pd_CustomerApproval IS NOT NULL THEN DATEDIFF(dd, J' +
      'D.pd_CustomerApproval, GETDATE())'#13#10#9#9'WHEN JD.pd_SelectionsAuth I' +
      'S NOT NULL THEN DATEDIFF(dd, JD.pd_SelectionsAuth, GETDATE())'#13#10#9 +
      #9'WHEN JD.pd_ProposalSent IS NOT NULL THEN DATEDIFF(dd, JD.pd_Pro' +
      'posalSent, GETDATE())'#13#10#9#9'WHEN JD.pd_BuyerNotification IS NOT NUL' +
      'L THEN DATEDIFF(dd, JD.pd_BuyerNotification, GETDATE())'#13#10#9#9'WHEN ' +
      'JD.pd_ConstructionReleaseDate IS NOT NULL OR PD.SalesReleaseDate' +
      ' IS NOT NULL THEN DATEDIFF(dd, COALESCE(JD.pd_ConstructionReleas' +
      'eDate,PD.SalesReleaseDate), GETDATE())'#13#10#9' ELSE DATEDIFF(dd, CTL.' +
      'loggedin, GETDATE())'#13#10#9' END DaysInSelectionsStage'#13#10#13#10#9',CASE '#13#10#9#9 +
      'WHEN PD.LateChangeCompleteDate IS NOT NULL THEN DATEDIFF(dd,PD.L' +
      'ateChangeRequestDate,PD.LateChangeCompleteDate)'#13#10#9#9'WHEN PD.LateC' +
      'hangeRequestDate IS NOT NULL THEN DATEDIFF(dd,PD.LateChangeReque' +
      'stDate,GETDATE())'#13#10#9#9'WHEN JD.Shipped IS NOT NULL THEN DATEDIFF(d' +
      'd,JD.Shipped,GETDATE())'#13#10#9#9'WHEN JD.Finalized_Sales IS NOT NULL T' +
      'HEN DATEDIFF(dd,JD.Finalized_Sales,GETDATE())'#13#10#9#9'WHEN JD.Green_F' +
      'older_Completed IS NOT NULL THEN DATEDIFF(dd,JD.Green_Folder_Com' +
      'pleted,GETDATE())'#13#10#9#9'WHEN JD.Final_Field_Measure IS NOT NULL AND' +
      ' JD.pd_POApproval <> '#39#39' THEN DATEDIFF(dd,ISNULL(JD.Final_Field_M' +
      'easure,JD.pd_POApproval),GETDATE())'#13#10#9#9'WHEN JD.pd_POApproval IS ' +
      'NOT NULL AND pd_POApproval <> '#39#39' THEN DATEDIFF(dd,JD.pd_POApprov' +
      'al,GETDATE())'#13#10#9#9'WHEN PD.SelectionsReceived IS NOT NULL THEN  DA' +
      'TEDIFF(dd,PD.SelectionsReceived,GETDATE())'#13#10#9#9'WHEN JD.pd_Custome' +
      'rApproval IS NOT NULL THEN DATEDIFF(dd,JD.pd_CustomerApproval,GE' +
      'TDATE())'#13#10#9#9'WHEN JD.pd_SelectionsAuth IS NOT NULL THEN DATEDIFF(' +
      'dd,JD.pd_SelectionsAuth,GETDATE())'#13#10#9#9'WHEN JD.pd_ProposalSent IS' +
      ' NOT NULL THEN DATEDIFF(dd,JD.pd_ProposalSent,GETDATE())'#13#10#9#9'WHEN' +
      ' JD.pd_BuyerNotification IS NOT NULL THEN DATEDIFF(dd,JD.pd_Buye' +
      'rNotification,GETDATE())'#13#10#9#9'WHEN JD.pd_ConstructionReleaseDate I' +
      'S NOT NULL THEN DATEDIFF(dd,PD.SalesReleaseDate,GETDATE())'#13#10#9#9'WH' +
      'EN JD.pd_ConstructionReleaseDate IS NULL THEN DATEDIFF(dd,CTL.lo' +
      'ggedin,GETDATE())'#13#10#9' END AS SelectionsStageDaysBetween'#13#10#13#10#9',DATE' +
      'DIFF(dd,JD.pd_BuyerNotification, GETDATE()) AS DaysFromBuyerNoti' +
      'fication'#13#10#9',P.ProjectName'#13#10#9',JD.Job_Name'#13#10#9',JD.Owner'#13#10#9',C.Name A' +
      'S Contractor'#13#10#9',JD.pd_JobContact AS CustomerName'#13#10#9',JD.pd_pctDES' +
      ' AS PCTDesigner'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',CTL.Suit' +
      'ePOBox'#13#10#9',JD.Job_Location'#13#10#9',CTL.State'#13#10#9',CTL.Zip'#13#10#9',P.Marketing' +
      'Name'#13#10#9',JD.pd_pctPM AS OrderProcessingPM'#13#10#9',JD.pd_Release'#13#10#9',JD.' +
      'Lot_Num'#13#10#9',PD.BuildingNumber'#13#10#9',PCO.PCONumber'#13#10#9',CAST(PCO.PCONum' +
      'ber AS VARCHAR(10))+'#39'-'#39'+ISNULL(SD.Description,'#39#39') AS PCONumberSt' +
      'atus'#13#10#9',JD.Elevation'#13#10#9',PD.UnitType'#13#10#9',JD.pd_BuildSequence AS Bu' +
      'ildSequence'#13#10#9',JD.pd_Specs'#13#10#9',JD.pd_ConstructionReleaseDate'#13#10#9',J' +
      'D.pd_ConstructionReleaseBy'#13#10#9',JD.Site_Ready_Date'#13#10#9',JD.Mfg_Start' +
      #13#10#9',JD.Committed_Delivery_Date'#13#10#9',(SELECT '#13#10#9#9'CASE WHEN DATEDIFF' +
      '(DAY, GETDATE(), Committed_Delivery_Date) >= 0'#13#10#9#9#9#9#9'THEN FLOOR(' +
      'DATEDIFF(DAY, GETDATE(), Committed_Delivery_Date) / 7.0)'#13#10#9#9'ELSE' +
      ' CEILING(DATEDIFF(DAY, GETDATE(), Committed_Delivery_Date) / 7.0' +
      ')'#13#10#9#9'END AS weeks'#13#10#9#9') AS CommittedDeliveryWeeks'#13#10#9',JD.pd_BuyerN' +
      'otification AS CustomerNotification'#13#10#9',JD.pd_CustomerMeeting'#13#10#9',' +
      'JD.pd_CabinetUpgradeQuote AS CabinetUpgradeProposal'#13#10#9',JD.pd_Pro' +
      'posalSent'#13#10#9',JD.pd_SelectionsNeeded'#13#10#9',JD.pd_ConstructionCutOffD' +
      'ate'#13#10#9',JD.pd_CabinetUpgradeAmount AS CabinetUpgradeSold'#13#10#9',JD.Da' +
      'ysBetween_Meet_Prop AS BetweenMeetingSelections'#13#10#9',JD.pd_Selecti' +
      'onsAuth AS SelectionSigned'#13#10#9',JD.DaysBetween_Sel_Draw AS Between' +
      'SelectionsDrawings'#13#10#9',JD.pd_DrawingsAuth AS DrawingsSigned'#13#10#9',JD' +
      '.DaysBetween_Prop_Sent AS BetweenProposalDocs'#13#10#9',JD.pd_CustomerA' +
      'pproval AS DocSentBuilder'#13#10#9',JD.pd_BuilderApproval AS SalesPacke' +
      'tPM'#13#10#9',JD.pd_SalesPacketApproved AS SalesPacketApproved'#13#10#9',JD.pd' +
      '_SentPODocs AS SentPO'#13#10#9',PD.SelectionsReceived'#13#10#9',PD.SelectionsC' +
      'omplete'#13#10#9',PD.AllSelectionsCompleteDate'#13#10#9',PD.AllSelectionsCompl' +
      'eteBy'#13#10#9',JD.pd_POApproval AS POPostedComplete'#13#10#9',JD.pd_CustomerP' +
      'ricingComments AS Notes'#13#10#9',JD.JobFolderLink'#13#10#9',(SELECT '#13#10#9#9'CASE ' +
      'WHEN DATEDIFF(DAY, GETDATE(), JD.Site_Ready_Date) >= 0'#13#10#9#9#9#9#9'THE' +
      'N FLOOR(DATEDIFF(DAY, GETDATE(), JD.Site_Ready_Date) / 7.0)'#13#10#9#9'E' +
      'LSE CEILING(DATEDIFF(DAY, GETDATE(), JD.Site_Ready_Date) / 7.0)'#13 +
      #10#9#9'END AS weeks'#13#10#9#9') AS SiteReadyweeks'#13#10#9',CASE'#13#10#9#9'WHEN PD.LateCh' +
      'angeRequestDate IS NOT NULL AND PD.LateChangeCompleteDate IS NUL' +
      'L THEN '#39'Late Change'#39#13#10#9#9'WHEN PD.LateChangeCompleteDate IS NOT NU' +
      'LL THEN '#39'Complete'#39#13#10#9' ELSE NULL '#13#10#9' END AS LateChangeStatus'#13#10#9',S' +
      'H.Description AS SpecHome'#13#10#9',PD.PlanID'#13#10#9',PP.[Plan]'#13#10#9',PP.PlanNa' +
      'me AS ProjectPlanName'#13#10#9',PD.ArchitecturalLayout'#13#10#9',CASE '#13#10#9#9'WHEN' +
      ' PD.ArchitecturalLayout = '#39'Standard'#39' THEN StandardGarageLocation' +
      ' '#13#10#9#9'WHEN PD.ArchitecturalLayout = '#39'Reverse'#39' THEN ReverseGarageL' +
      'ocation '#13#10#9'END AS GarageLocation'#13#10#9',JD.pd_CustomerMeeting AS Sch' +
      'eduledMeeting'#13#10#9',JD.pd_SelectionsNeeded AS SelectionCutOff'#13#10#9',CA' +
      'SE WHEN PD.IgnoreSelectionHold = 1 AND pd_POApproval IS NULL THE' +
      'N '#39'Ignore Selection Hold'#39' ELSE '#13#10#9#9'CASE '#13#10#9#9#9'WHEN JD.pd_Selectio' +
      'nHold = '#39'Complete'#39#13#10#9#9#9#9'THEN JD.pd_SelectionHold'#13#10#9#9#9'WHEN JD.Shi' +
      'pped IS NULL'#13#10#9#9#9#9'AND JD.pd_POApproval IS NULL'#13#10#9#9#9#9'AND JD.Commi' +
      'tted_Delivery_Date < DATEADD(ww, P.SelectionHoldWeeks, GETDATE()' +
      ')'#13#10#9#9#9#9'AND JD.PART NOT LIKE '#39'%R%'#39#13#10#9#9#9'THEN '#39'Selection Hold'#39#13#10#9#9'E' +
      'ND END AS SelectionStatus'#13#10#9',JD.pd_WeeksTillComm AS CommittedDel' +
      'iveryWeek'#13#10#9',CASE WHEN ISNULL(JD.pd_MeetingRequiredBox,0) = 0 TH' +
      'EN'#13#10#9#9'(SELECT SUM(Price * ISNULL(Qty,1)) '#13#10#9#9'  FROM CompanyOptio' +
      'ns.dbo.LotOptions '#13#10#9#9'  WHERE JobID = JD.ID '#13#10#9#9#9'AND VersionID =' +
      ' (SELECT TOP 1 ID FROM CompanyOptions.dbo.LotSelectionVersions W' +
      'HERE JobID = JD.ID ORDER BY RevisionStatusDate DESC)'#13#10#9#9#9'AND Pla' +
      'nID = PD.PlanID '#13#10#9#9#9'AND ProjectOptionsPricingProgramID = PSH.Op' +
      'tionsPricingID) '#13#10#9#9'ELSE'#13#10#9' (SELECT SUM(CEILING(LO1.Price + (LO1' +
      '.Price * (P1.MarkUp/100))) * ISNULL(LO1.Qty,1)) '#13#10#9'  FROM Compan' +
      'yOptions.dbo.LotOptions LO1'#13#10#9#9'INNER JOIN CompanyOptions.dbo.Pro' +
      'jectOptions PO1 ON PO1.ID = LO1.ProjectOptionsID'#13#10#9#9'INNER JOIN m' +
      'pcs.dbo.ProductProjects P1 ON P1.ID = PO1.ProjectID'#13#10#9'  WHERE LO' +
      '1.JobID = JD.ID '#13#10#9#9'AND LO1.VersionID = (SELECT TOP 1 ID FROM Co' +
      'mpanyOptions.dbo.LotSelectionVersions WHERE JobID = JD.ID ORDER ' +
      'BY RevisionStatusDate DESC) '#13#10#9#9'AND LO1.PlanID = PD.PlanID '#13#10#9#9'A' +
      'ND LO1.ProjectOptionsPricingProgramID = PSH.OptionsPricingID) EN' +
      'D AS CurrentAmount'#13#10#9',CL.NextFollowUp AS NextFollowUp'#13#10#9',CL.Last' +
      'Comment AS NextFollowUpComments'#13#10#9',JD.pd_CabinetUpgradeQuote'#13#10#9',' +
      'JD.pd_MeetingRequiredBox'#13#10#9',P.Status'#13#10#9',CTL.loggedin'#13#10#9',PD.Sales' +
      'ReleaseDate'#13#10#9',JD.pd_BuyerNotification'#13#10#9',JD.pd_CustomerApproval' +
      #13#10#9',JD.pd_SalesPacketApproved'#13#10#9',JD.pd_POApproval'#13#10#9',PD.LateChan' +
      'geRequestDate'#13#10#9',PD.LateChangeCompleteDate'#13#10#9',DATEDIFF(dd,GETDAT' +
      'E(),JD.pd_SelectionsNeeded) AS DaySinceSelectionsCutOff'#13#10#9',(SELE' +
      'CT TOP 1 VersionNumber FROM CompanyOptions.dbo.LotSelectionVersi' +
      'ons V WHERE V.JobID = JD.ID ORDER BY RevisionStatusDate DESC) AS' +
      ' RevisionNumber '#13#10#9',(SELECT TOP 1 RevisionStatus FROM CompanyOpt' +
      'ions.dbo.LotSelectionVersions V WHERE V.JobID = JD.ID ORDER BY R' +
      'evisionStatusDate DESC) AS RevisionStatus '#13#10#9',(SELECT TOP 1 Revi' +
      'sionStatusDate FROM CompanyOptions.dbo.LotSelectionVersions V WH' +
      'ERE V.JobID = JD.ID ORDER BY RevisionStatusDate DESC) AS Revisio' +
      'nStatusDate '#13#10#9',PSH.OptionsPricingID'#13#10#9',JD.Finalized_Sales'#13#10#9',JD' +
      '.Finalized_Sales_Amount_Gross'#13#10#9',TUA.UpgradeAmount'#13#10#9',TUA.Contra' +
      'ctAmount AS TotalContractAmount'#13#10#9' ,JD.pd_POAmount AS POAmount'#13#10 +
      #9' ,JD.pd_POApproval AS POApproval'#13#10#9',(SELECT TOP 1 ID FROM Compa' +
      'nyOptions.dbo.LotSelectionVersions WHERE JobID = JD.ID ORDER BY ' +
      'RevisionStatusDate DESC) AS VersionNumber'#13#10#9',JD.Green_Folder_Com' +
      'pleted'#13#10#9',JD.Final_Field_Measure'#13#10#9',PPS.Description AS PlanOvera' +
      'llStatus'#13#10#9',CRS.Description AS ClosingReportStatus'#13#10#9',RS.Notes A' +
      'S ClosingReportNotes'#13#10#9',RS.ClosingReportDate'#13#10#9',JD.pd_Contracted' +
      'Date'#13#10#9',JD.pd_COE'#13#10#9',DATEADD(WK, P.CustomerCutOffWeeks, JD.pd_Bu' +
      'yerNotification) AS CustomerCutOff'#13#10#9',DATEDIFF(dd,DATEADD(WK, P.' +
      'CustomerCutOffWeeks, JD.pd_BuyerNotification),GETDATE()) AS Days' +
      'CustomerCutOff'#13#10#9',JD.pd_CheckReceived'#13#10'FROM PCJobData JD'#13#10#9'INNER' +
      ' JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'INNER JOIN Produ' +
      'ctProjects P ON P.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN PCProducti' +
      'onData PD ON PD.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN PCOs PCO ON PCO.' +
      'ID = PD.PCOID '#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.Contr' +
      'actorID'#13#10#9'LEFT OUTER JOIN SpecHome SH ON SH.ID = JD.SpecHomeID'#13#10 +
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'#13#10#9'LEFT OUT' +
      'ER JOIN PCOProjectStakeHolders PSH ON PSH.ProjectID = JD.Project' +
      'ID AND PSH.PCOID = PD.PCOID'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT JobID_' +
      'New'#13#10#9#9#9',userlogged AS LastLoggedInBy'#13#10#9#9#9',why AS LastComment'#13#10#9 +
      #9#9',changeto AS NextFollowUp'#13#10#9#9'FROM dbo.ChangeLog AS CM'#13#10#9#9'WHERE' +
      ' (ID = ('#13#10#9#9#9#9#9'SELECT MAX(ID) AS MaxID'#13#10#9#9#9#9#9'FROM dbo.ChangeLog ' +
      'AS CM2'#13#10#9#9#9#9#9'WHERE (CM.JobID_New = JobID_New)))'#13#10#9#9') AS CL ON CL' +
      '.JobID_New = JD.ID'#13#10#9'LEFT OUTER JOIN ProjectPlansContractAddendu' +
      'm PPA ON PPA.ProjectID = JD.ProjectID AND PPA.PlanID = PD.PlanID' +
      ' AND PPA.ContractAddendumID = PSH.ContractAddendumID'#13#10#9'LEFT OUTE' +
      'R JOIN CompanyOptions.dbo.vTotals TUA ON TUA.JobID = JD.ID AND T' +
      'UA.VersionID = (SELECT TOP 1 ID FROM CompanyOptions.dbo.LotSelec' +
      'tionVersions WHERE JobID = JD.ID ORDER BY RevisionStatusDate DES' +
      'C)'#13#10#9'LEFT OUTER JOIN ProjectPlanOverallStatus OV ON OV.ProjectID' +
      ' = JD.ProjectID AND OV.PCOID = PD.PCOID AND OV.PlanID = PD.PlanI' +
      'D'#13#10#9'LEFT OUTER JOIN PCOProjectStatus PPS ON PPS.ID = OV.PCOStatu' +
      'sID'#13#10#9'LEFT OUTER JOIN ProductionJobClosingReportStatus RS ON RS.' +
      'JobID = JD.ID'#13#10#9'LEFT OUTER JOIN ClosingReportStatus CRS ON CRS.I' +
      'D = RS.StatusID'#13#10#9'LEFT OUTER JOIN mpcs.dbo.LateChangesByDepartme' +
      'nt LCD ON LCD.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN ProjectPlanOverall' +
      'Status S ON S.ProjectID = JD.ProjectID AND S.PCOID = PD.PCOID AN' +
      'D S.PlanID = PP.ID'#9#13#10#9'LEFT OUTER JOIN PCOProjectStatus SD ON SD.' +
      'ID = S.PCOStatusID'#13#10'WHERE ((JD.Sales_Initial = '#39'PD'#39') '#13#10#9'AND (JD.' +
      'Approved_Sales IS NOT NULL) '#13#10#9'AND (CTL.bidresultdate IS NULL) '#13 +
      #10#9'AND (CTL.Lost_Sales_Date IS NULL) '#13#10#9'OR'#13#10#9'(JD.Sales_Initial = ' +
      #39'PD%'#39') '#13#10#9'AND (JD.Approved_Sales IS NOT NULL) '#13#10#9'AND (CTL.bidres' +
      'ultdate IS NULL) '#13#10#9'AND (CTL.Lost_Sales_Date IS NULL) '#13#10#9'AND (JD' +
      '.Shipped >= '#39'1/1/14'#39'))'#13#10#9'AND NOT(JD.Shipped IS NOT NULL AND P.Co' +
      'mpleteDate IS NOT NULL) '#13#10
    Parameters = <>
    Left = 944
    Top = 696
  end
  object dsSelections: TDataSource
    DataSet = qrySelections
    Left = 944
    Top = 752
  end
  object qryHasPricing: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS OptionsCount'#13#10'FROM CompanyOptions.dbo.Project' +
      'Options O'#13#10#9#9'INNER JOIN mpcs.dbo.ProjectOptionsPricingProgram PP' +
      'A ON PPA.ProjectID = O.ProjectID '#13#10'WHERE O.ProjectID = :ProjectI' +
      'D'
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 232
    Top = 704
  end
  object qryPCOStatus: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM PCOProjectStatus'
    Parameters = <>
    Left = 248
    Top = 760
  end
  object qryPCOs: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'PP.BuilderID'#9#13#10#9',B.Name AS Builder'#13#10#9',PP.ID AS ProjectI' +
      'D'#13#10#9',PP.ProjectName'#13#10#9',PP.ManagedSelfManaged'#13#10#9',P.ID AS PCOID'#13#10#9 +
      ',FORMAT(P.PCONumber,'#39'00'#39') + '#39' - '#39' + P.Description AS PCO'#13#10#9',P.PC' +
      'ONumber'#13#10#9',P.Description AS PCODescription'#13#10#9',P.RequestDate AS P' +
      'CORequestedDate'#13#10#9',P.CompleteDate AS PCOCompleteDate'#13#10#13#10#9',PRO.As' +
      'signed AS NumberOfAssignedJobs'#13#10#9',PRO.Processed AS NumberOfProce' +
      'ssedJobs'#13#10#9',PRO.UnProcessed AS NumberOfUnProcessedJobs'#13#10#13#10#9',PLN.' +
      'ID AS PlanID'#13#10#9',PLN.[Plan] AS [Plan]'#13#10#13#10#9',PS.Description AS Plan' +
      'OverallStatus'#13#10#13#10#9',OVS.LastNotes AS OverallStatusComments'#13#10#9',OVS' +
      '.LastLoggedDate AS OverallStatusDate'#13#10#9',OVS.LastLoggedBy AS Over' +
      'allStatusBy'#13#10#9',OVS.PCOStatusID'#13#10#13#10#9',SH.ContractAddendumID'#13#10#9','#39'Ad' +
      'd. '#39'+ISNULL(CAST(SH.ContractAddendum AS VARCHAR(10)),'#39#39')+'#39' - '#39'+I' +
      'SNULL(PCA.PCOStatus,'#39#39') AS ContractAddendum'#13#10#9',PCA.ContractAdden' +
      'dumID'#13#10#9',PCA.ID AS ProjectPlansContractAddendumID'#13#10#9',PCA.CLNotes' +
      ' AS ContractAddendumComments'#13#10#9',SH.ContractAddendumNotes AS PCOC' +
      'ontractAddendumComments'#13#10#9',PCA.LoggedBy AS ContractAddendumLogge' +
      'dBy'#13#10#9',PCA.LoggedDate AS ContractAddendumLoggedDate'#13#10#9',(SELECT P' +
      'PA1.BaseHouseAmount '#13#10#9'  FROM ProjectPlansContractAddendum PPA1'#13 +
      #10#9#9'INNER JOIN ProjectContractAddendum PA1 ON PA1.ProjectID = PPA' +
      '1.ProjectID AND PA1.ID = PPA1.ContractAddendumID'#13#10#9'  WHERE PPA1.' +
      'ProjectID = PP.ID AND PPA1.PlanID = PLN.ID AND PA1.Addendum = (S' +
      'H.ContractAddendum - 1)) AS OldAmount'#13#10#13#10' '#9',PCA.BaseHouseAmount ' +
      '- '#13#10#9#9'(SELECT PPA1.BaseHouseAmount '#13#10#9#9'  FROM ProjectPlansContra' +
      'ctAddendum PPA1'#13#10#9#9#9'INNER JOIN ProjectContractAddendum PA1 ON PA' +
      '1.ProjectID = PPA1.ProjectID AND PA1.ID = PPA1.ContractAddendumI' +
      'D'#13#10#9#9'  WHERE PPA1.ProjectID = PP.ID AND PPA1.PlanID = PLN.ID AND' +
      ' PA1.Addendum = (SH.ContractAddendum - 1))'#13#10#9' AS NetChange'#13#10#13#10#9',' +
      'PCA.BaseHouseAmount'#13#10#9',PCA.CancelledDate'#13#10#13#10#9',SH.OptionsPricingI' +
      'D'#13#10#9','#39'Ver. '#39'+ISNULL(CAST(SH.OptionsPricing AS VARCHAR(10)),'#39#39')+'#39 +
      ' - '#39'+ISNULL(POP.PCOStatus,'#39#39') AS OptionsPricing'#13#10#9',POP.CLNotes A' +
      'S OptionsPricingComments'#13#10#9',SH.OptionsPricingNotes AS PCOOptions' +
      'PricingComments'#13#10#9',POP.LoggedBy AS OptionsPricingLoggedBy'#13#10#9',POP' +
      '.LoggedDate AS OptionsPricingLoggedDate'#13#10#13#10#9',SH.ApprovedDrawings' +
      'ID'#13#10#9','#39'Ver. '#39'+ISNULL(CAST(SH.ApprovedDrawings AS VARCHAR(10)),'#39#39 +
      ')+'#39' - '#39'+ISNULL(PAP.PCOStatus,'#39#39') AS ApprovedDrawings'#13#10#9',PAP.CLNo' +
      'tes AS ApprovedDrawingsComments'#13#10#9',SH.ApprovedDrawingsNotes AS P' +
      'COApprovedDrawingsComments'#13#10#9',PAP.LoggedBy AS ApprovedDrawingsLo' +
      'ggedBy'#13#10#9',PAP.LoggedDate AS ApprovedDrawingsLoggedDate'#13#10#13#10#9',SH.M' +
      'erchandisingDrawingsID'#13#10#9','#39'Ver. '#39'+ISNULL(CAST(SH.MerchandisingDr' +
      'awings AS VARCHAR(10)),'#39#39')+'#39' - '#39'+ISNULL(PMR.PCOStatus,'#39#39') AS Mer' +
      'chandisingDrawings'#13#10#9',PMR.CLNotes AS MerchandisingDrawingsCommen' +
      'ts'#13#10#9',SH.MerchandisingDrawingsNotes AS PCOMerchandisingDrawingsC' +
      'omments'#13#10#9',PMR.LoggedBy AS MerchandisingDrawingsLoggedBy'#13#10#9',PMR.' +
      'LoggedDate AS MerchandisingDrawingsLoggedDate'#13#10#13#10#13#10#9',SH.APCSpeci' +
      'ficationsID'#13#10#9','#39'Ver. '#39'+ISNULL(CAST(SH.APCSpecifications AS VARCH' +
      'AR(10)),'#39#39')+'#39' - '#39'+ISNULL(PAPC.PCOStatus,'#39#39') AS APCSpecifications' +
      #13#10#9',PAPC.CLNotes AS APCSpecificationsComments'#13#10#9',SH.APCSpecifica' +
      'tionsNotes AS PCOAPCSpecificationsComments'#13#10#9',PAPC.LoggedBy AS A' +
      'PCSpecificationsLoggedBy'#13#10#9',PAPC.LoggedDate AS APCSpecifications' +
      'LoggedDate'#13#10#13#10#9',SH.BuyerOptionsProgramID'#13#10#9','#39'Ver. '#39'+ISNULL(CAST(' +
      'SH.BuyerOptionsProgram AS VARCHAR(10)),'#39#39')+'#39' - '#39'+ISNULL(PBO.PCOS' +
      'tatus,'#39#39') AS BuyerOptions'#13#10#9',PBO.CLNotes AS BuyerOptionsComments' +
      #13#10#9',SH.BuyerOptionsProgramNotes AS PCOBuyerOptionsComments'#13#10#9',PB' +
      'O.LoggedBy AS BuyerOptionsLoggedBy'#13#10#9',PBO.LoggedDate AS BuyerOpt' +
      'ionsLoggedDate'#13#10#13#10#9',SH.MasterCabinetFileID'#13#10#9','#39'Ver. '#39'+ISNULL(CAS' +
      'T(SH.MasterCabinetFile AS VARCHAR(10)),'#39#39')+'#39' - '#39'+ISNULL(PMF.PCOS' +
      'tatus,'#39#39') AS MasterCabinetFile'#13#10#9',PMF.CLNotes AS MasterCabinetFi' +
      'leComments'#13#10#9',SH.MasterCabinetFileNotes AS PCOMasterCabinetFileC' +
      'omments'#13#10#9',PMF.LoggedBy AS MasterCabinetFileLoggedBy'#13#10#9',PMF.Logg' +
      'edDate AS MasterCabinetFileLoggedDate'#13#10#13#10#9',SH.MasterContractID'#13#10 +
      #9','#39'Ver. '#39'+ISNULL(CAST(SH.MasterContract AS VARCHAR(10)),'#39#39')+'#39' - ' +
      #39'+ISNULL(PMC.PCOStatus,'#39#39') AS MasterContracts'#13#10#9',PMC.CLNotes AS ' +
      'MasterContractsComments'#13#10#9',SH.MasterContractNotes AS PCOMasterCo' +
      'ntractComments'#13#10#9',PMC.LoggedBy AS MasterContractsLoggedBy'#13#10#9',PMC' +
      '.LoggedDate AS MasterContractsLoggedDate'#13#10#13#10#9',SH.FieldMeasureBoo' +
      'ksID'#13#10#9','#39'Ver. '#39'+ISNULL(CAST(SH.FieldMeasureBooks AS VARCHAR(10))' +
      ','#39#39')+'#39' - '#39'+ISNULL(PFM.PCOStatus,'#39#39') AS FieldMeasureBooks'#13#10#9',PFM.' +
      'CLNotes AS FieldMeasureBooksComments --***'#13#10#9',SH.FieldMeasureBoo' +
      'ksNotes AS PCOFieldMeasureBooksComments'#13#10#9',PFM.LoggedBy AS Field' +
      'MeasureBooksLoggedBy'#13#10#9',PFM.LoggedDate AS FieldMeasureBooksLogge' +
      'dDate'#13#10#13#10#9',(SELECT COUNT(E.ID) '#13#10#9'  FROM ChangeLog_APCSpecificat' +
      'ionsPlanEdits E'#13#10#9#9'INNER JOIN ProjectPlansAPCSpecifications D ON' +
      ' D.ID = E.PlansAPCSpecificationsID AND D.PlanID = PLN.ID'#13#10#9#9'INNE' +
      'R JOIN ProjectAPCSpecifications H ON H.ID = D.APCSpecificationsI' +
      'D AND H.ProjectID = P.ProjectID) +'#13#10#9' (SELECT COUNT(E.ID) '#13#10#9'  F' +
      'ROM ChangeLog_ApprovedDrawingsPlanEdits E'#13#10#9#9'INNER JOIN ProjectP' +
      'lansApprovedDrawings D ON D.ID = E.PlansApprovedDrawingsID AND D' +
      '.PlanID = PLN.ID'#13#10#9#9'INNER JOIN ProjectApprovedDrawings H ON H.ID' +
      ' = D.ApprovedDrawingsID AND H.ProjectID = P.ProjectID) +'#13#10#9' (SEL' +
      'ECT COUNT(E.ID) '#13#10#9'  FROM ChangeLog_BuyerOptionsProgramPlanEdits' +
      ' E'#13#10#9#9'INNER JOIN ProjectPlansBuyerOptionsProgram D ON D.ID = E.P' +
      'lansBuyerOptionsProgramID AND D.PlanID = PLN.ID'#13#10#9#9'INNER JOIN Pr' +
      'ojectBuyerOptionsProgram H ON H.ID = D.BuyerOptionsProgramID AND' +
      ' H.ProjectID = P.ProjectID) +'#13#10#9' (SELECT COUNT(E.ID) '#13#10#9'  FROM C' +
      'hangeLog_ContractAddendumPlanEdits E'#13#10#9#9'INNER JOIN ProjectPlansC' +
      'ontractAddendum D ON D.ID = E.PlansContractAddendumID AND D.Plan' +
      'ID = PLN.ID'#13#10#9#9'INNER JOIN ProjectContractAddendum H ON H.ID = D.' +
      'ContractAddendumID AND H.ProjectID = P.ProjectID) +'#13#10#9' (SELECT C' +
      'OUNT(E.ID) '#13#10#9'  FROM ChangeLog_FieldMeasureBooksPlanEdits E'#13#10#9#9'I' +
      'NNER JOIN ProjectPlansFieldMeasureBooks D ON D.ID = E.PlansField' +
      'MeasureBooksID AND D.PlanID = PLN.ID'#13#10#9#9'INNER JOIN ProjectFieldM' +
      'easureBooks H ON H.ID = D.FieldMeasureBooksID AND H.ProjectID = ' +
      'P.ProjectID) +'#13#10#9' (SELECT COUNT(E.ID) '#13#10#9'  FROM ChangeLog_Master' +
      'CabinetFilePlanEdits E'#13#10#9#9'INNER JOIN ProjectPlansMasterCabinetFi' +
      'le D ON D.ID = E.PlansMasterCabinetFileID AND D.PlanID = PLN.ID'#13 +
      #10#9#9'INNER JOIN ProjectMasterCabinetFile H ON H.ID = D.MasterCabin' +
      'etFileID AND H.ProjectID = P.ProjectID) +'#13#10#9' (SELECT COUNT(E.ID)' +
      ' '#13#10#9'  FROM ChangeLog_MasterContractPlanEdits E'#13#10#9#9'INNER JOIN Pro' +
      'jectPlansMasterContract D ON D.ID = E.PlansMasterContractID AND ' +
      'D.PlanID = PLN.ID'#13#10#9#9'INNER JOIN ProjectMasterContract H ON H.ID ' +
      '= D.MasterContractID AND H.ProjectID = P.ProjectID) +'#13#10#9' (SELECT' +
      ' COUNT(E.ID) '#13#10#9'  FROM ChangeLog_OptionsPricingPlanEdits E'#13#10#9#9'IN' +
      'NER JOIN ProjectPlansOptionsPricingProgram D ON D.ID = E.PlansOp' +
      'tionsPricingID AND D.PlanID = PLN.ID'#13#10#9#9'INNER JOIN ProjectOption' +
      'sPricingProgram H ON H.ID = D.OptionsPricingID AND H.ProjectID =' +
      ' P.ProjectID) AS EditsCount'#13#10'FROM PCOs P'#13#10#9'INNER JOIN PCOProject' +
      'StakeHolders SH ON SH.PCOID = P.ID AND SH.ProjectID = P.ProjectI' +
      'D'#13#10#9'INNER JOIN ProductProjects PP ON PP.ID = P.ProjectID'#13#10#9'INNER' +
      ' JOIN Contractor B ON B.ID = PP.BuilderID'#13#10#9'LEFT OUTER JOIN Proj' +
      'ectPlans PLN ON PLN.ProjectID = P.ProjectID'#13#10#9'LEFT OUTER JOIN Pr' +
      'ojectPlanOverallStatus OVS ON OVS.PCOID = P.ID AND OVS.ProjectID' +
      ' = P.ProjectID AND OVS.PlanID = PLN.ID'#13#10#9'LEFT OUTER JOIN PCOProj' +
      'ectStatus PS ON PS.ID = OVS.PCOStatusID'#13#10#13#10#9'LEFT OUTER JOIN ('#13#10#9 +
      #9'SELECT P.*, S.Description AS PCOStatus, (SELECT TOP 1 Notes FRO' +
      'M ChangeLog_ProjectPlansContractAddendum WHERE PlansContractAdde' +
      'ndumID = P.ID ORDER BY ID DESC) AS CLNotes '#13#10#9#9'FROM ProjectPlans' +
      'ContractAddendum P '#13#10#9#9#9'LEFT OUTER JOIN PCOProjectStatus S ON S.' +
      'ID = P.PCOStatusID) PCA ON PCA.ContractAddendumID = SH.ContractA' +
      'ddendumID AND PCA.ProjectID = P.ProjectID AND PCA.PlanID = PLN.I' +
      'D'#13#10#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT P.*, S.Description AS PCOStatu' +
      's, (SELECT TOP 1 Notes FROM ChangeLog_ProjectPlansOptionsPricing' +
      ' WHERE PlansOptionsPricingID = P.ID ORDER BY ID DESC) AS CLNotes' +
      ' '#13#10#9#9'FROM ProjectPlansOptionsPricingProgram P '#13#10#9#9#9'LEFT OUTER JO' +
      'IN PCOProjectStatus S ON S.ID = P.PCOStatusID ) POP ON POP.Optio' +
      'nsPricingID = SH.OptionsPricingID AND POP.ProjectID = P.ProjectI' +
      'D AND POP.PlanID = PLN.ID'#13#10#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT P.*, S' +
      '.Description AS PCOStatus, (SELECT TOP 1 Notes FROM ChangeLog_Pr' +
      'ojectPlansApprovedDrawings WHERE PlansApprovedDrawingsID = P.ID ' +
      'ORDER BY ID DESC) AS CLNotes '#13#10#9#9'FROM ProjectPlansApprovedDrawin' +
      'gs P '#13#10#9#9#9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStat' +
      'usID) PAP ON PAP.ApprovedDrawingsID = SH.ApprovedDrawingsID AND ' +
      'PAP.ProjectID = P.ProjectID AND PAP.PlanID = PLN.ID'#13#10#13#10#9'LEFT OUT' +
      'ER JOIN ('#13#10#9#9'SELECT P.*, S.Description AS PCOStatus, (SELECT TOP' +
      ' 1 Notes FROM ChangeLog_ProjectPlansMerchandisingDrawings WHERE ' +
      'PlansMerchandisingDrawingsID = P.ID ORDER BY ID DESC) AS CLNotes' +
      ' '#13#10#9#9'FROM ProjectPlansMerchandisingDrawings P '#13#10#9#9#9'LEFT OUTER JO' +
      'IN PCOProjectStatus S ON S.ID = P.PCOStatusID) PMR ON PMR.Mercha' +
      'ndisingDrawingsID = SH.MerchandisingDrawingsID AND PMR.ProjectID' +
      ' = P.ProjectID AND PMR.PlanID = PLN.ID'#13#10#13#10#9'LEFT OUTER JOIN ('#13#10#9#9 +
      'SELECT P.*, S.Description AS PCOStatus, (SELECT TOP 1 Notes FROM' +
      ' ChangeLog_ProjectPlansAPCSpecifications WHERE PlansAPCSpecifica' +
      'tionsID = P.ID ORDER BY ID DESC) AS CLNotes  '#13#10#9#9'FROM ProjectPla' +
      'nsAPCSpecifications P '#13#10#9#9#9'LEFT OUTER JOIN PCOProjectStatus S ON' +
      ' S.ID = P.PCOStatusID) PAPC ON PAPC.APCSpecificationsID = SH.APC' +
      'SpecificationsID AND PAPC.ProjectID = P.ProjectID AND PAPC.PlanI' +
      'D = PLN.ID'#13#10#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT P.*, S.Description AS' +
      ' PCOStatus, (SELECT TOP 1 Notes FROM ChangeLog_ProjectPlansBuyer' +
      'OptionsProgram WHERE PlansBuyerOptionsProgramID = P.ID ORDER BY ' +
      'ID DESC) AS CLNotes '#13#10#9#9'FROM ProjectPlansBuyerOptionsProgram P '#13 +
      #10#9#9#9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) ' +
      'PBO ON PBO.BuyerOptionsProgramID = SH.BuyerOptionsProgramID AND ' +
      'PBO.ProjectID = P.ProjectID AND PBO.PlanID = PLN.ID'#13#10#13#10#9'LEFT OUT' +
      'ER JOIN ('#13#10#9#9'SELECT P.*, S.Description AS PCOStatus, (SELECT TOP' +
      ' 1 Notes FROM ChangeLog_ProjectPlansMasterCabinetFile WHERE Plan' +
      'sMasterCabinetFileID = P.ID ORDER BY ID DESC) AS CLNotes '#13#10#9#9'FRO' +
      'M ProjectPlansMasterCabinetFile P '#13#10#9#9#9'LEFT OUTER JOIN PCOProjec' +
      'tStatus S ON S.ID = P.PCOStatusID) PMF ON PMF.MasterCabinetFileI' +
      'D = SH.MasterCabinetFileID AND PMF.ProjectID = P.ProjectID AND P' +
      'MF.PlanID = PLN.ID'#13#10#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT P.*, S.Descri' +
      'ption AS PCOStatus, (SELECT TOP 1 Notes FROM ChangeLog_ProjectPl' +
      'ansMasterContract WHERE PlansMasterContractID = P.ID ORDER BY ID' +
      ' DESC) AS CLNotes  '#13#10#9#9'FROM ProjectPlansMasterContract P '#13#10#9#9#9'LE' +
      'FT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) PMC ON' +
      ' PMC.MasterContractID = SH.MasterContractID AND PMC.ProjectID = ' +
      'P.ProjectID AND PMC.PlanID = PLN.ID'#13#10#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SEL' +
      'ECT P.*, S.Description AS PCOStatus, (SELECT TOP 1 Notes FROM Ch' +
      'angeLog_ProjectPlansFieldMeasureBooks WHERE PlansFieldMeasureBoo' +
      'ksID = P.ID ORDER BY ID DESC) AS CLNotes '#13#10#9#9'FROM ProjectPlansFi' +
      'eldMeasureBooks P '#13#10#9#9#9'LEFT OUTER JOIN PCOProjectStatus S ON S.I' +
      'D = P.PCOStatusID) PFM ON PFM.FieldMeasureBooksID = SH.FieldMeas' +
      'ureBooksID AND PFM.ProjectID = P.ProjectID AND PFM.PlanID = PLN.' +
      'ID'#13#10#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT PD.PCOID, PD.PlanID, COUNT(JD' +
      '.ID) AS Assigned'#13#10#9#9#9',SUM(ISNULL(CASE WHEN JD.Finalized_Sales IS' +
      ' NULL THEN 1 END,0)) AS UnProcessed'#13#10#9#9#9',SUM(ISNULL(CASE WHEN JD' +
      '.Finalized_Sales IS NOT NULL THEN 1 END,0)) AS Processed'#13#10#9#9'FROM' +
      ' PCJobData JD'#13#10#9#9#9'INNER JOIN PCProductionData PD ON PD.JobID = J' +
      'D.ID'#13#10#9#9'WHERE JD.Part IN ('#39#39', '#39'A'#39')'#13#10#9#9'GROUP BY PD.PCOID, PD.Plan' +
      'ID) PRO ON PRO.PCOID = P.ID AND PRO.PlanID = PLN.ID'#13#10
    Parameters = <>
    Left = 864
    Top = 568
  end
  object dsPCOs: TDataSource
    DataSet = qryPCOs
    Left = 896
    Top = 568
  end
  object pmRooms: TPopupMenu
    Left = 528
    Top = 504
    object Rooms1: TMenuItem
      Caption = 'Rooms'
      OnClick = Rooms1Click
    end
  end
  object qryJobAuditCount: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @USERID VARCHAR(50) = :UserID'#13#10'DECLARE @AUDITTYPE VARCHA' +
      'R(50) = :AuditType'#13#10#13#10'IF (OBJECT_ID('#39'TEMPDB..#tmpAudit'#39') IS NOT ' +
      'NULL)'#13#10'        DROP TABLE #tmpAudit'#13#10#13#10'CREATE TABLE #tmpAudit (J' +
      'obID INT, Missing VARCHAR(50), Extra VARCHAR(150))'#13#10'INSERT INTO ' +
      '#tmpAudit'#13#10'SELECT JobID, Missing, Descrip'#13#10'FROM'#13#10'('#13#10'SELECT PD.Jo' +
      'bID'#13#10#9',CAST(CASE '#13#10#9#9'WHEN (PD.SelectionsComplete IS NOT NULL OR ' +
      'JD.Green_Folder_Completed IS NOT NULL) AND JD.pd_POApproval IS N' +
      'ULL THEN '#39'PO Posted Complete'#39' END AS VARCHAR(50)) AS M0'#13#10#9',CAST(' +
      'CASE '#13#10#9'    WHEN (JD.pd_ConstructionReleaseDate IS NOT NULL OR '#13 +
      #10#9#9#9'   JD.pd_BuyerNotification IS NOT NULL OR '#13#10#9#9#9'    PD.Select' +
      'ionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_Completed IS ' +
      'NOT NULL) AND ISNULL(pd_MeetingRequiredBox,0) = 1 AND JD.pd_pctD' +
      'ES IS NULL THEN '#39'PCT Designer'#39' END AS VARCHAR(50)) AS M1'#13#10#9',CAST' +
      '(CASE '#13#10#9'    WHEN (JD.pd_BuyerNotification IS NOT NULL OR '#13#10#9#9#9' ' +
      '   PD.SelectionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_C' +
      'ompleted IS NOT NULL) AND ISNULL(pd_MeetingRequiredBox,0) = 1 AN' +
      'D JD.pd_SelectionsNeeded IS NULL THEN '#39'Customer Cut_off Missing'#39 +
      ' END AS VARCHAR(50)) AS M2'#13#10#9',CAST(CASE '#13#10#9'    WHEN CAST(JD.pd_C' +
      'onstructionCutOffDate AS DATE) < CAST(GETDATE() AS DATE) AND PD.' +
      'SelectionsReceived IS NULL THEN '#39'Builder Cut_off Date'#39' END AS VA' +
      'RCHAR(50)) AS M3'#13#10#13#10#9',CAST(CASE WHEN ((SELECT COUNT(CalendarDays' +
      ') - 1 '#13#10#9#9#9#9'FROM Calendar'#13#10#9#9#9#9'WHERE OfficeWorkdays = '#39'WorkDay'#39' ' +
      #13#10#9#9#9#9#9'AND CalendarDays BETWEEN CAST(pd_BuyerNotification AS DAT' +
      'E) AND CAST(GETDATE() AS DATE)) >= 3) AND '#13#10#9'  (pd_CustomerMeeti' +
      'ng IS NULL) THEN '#39'Scheduled Meeting Date'#39' END AS VARCHAR(50)) AS' +
      ' M4'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_ConstructionReleaseDate IS N' +
      'OT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR '#13#10#9#9#9#9' ' +
      'JD.Green_Folder_Completed IS NOT NULL) AND JD.Site_Ready_Date IS' +
      ' NULL THEN '#39'Site Ready Date'#39' END AS VARCHAR(50)) AS M5'#13#10#9',CAST(C' +
      'ASE '#13#10#9'    WHEN (JD.pd_ConstructionReleaseDate IS NOT NULL OR '#13#10 +
      #9#9#9'    PD.SelectionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Fold' +
      'er_Completed IS NOT NULL) AND PD.PCOID IS NULL THEN '#39'PCO #'#39' END ' +
      'AS VARCHAR(50)) AS M6'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_Constructi' +
      'onReleaseDate IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS N' +
      'OT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_Completed IS NOT NULL) AND PD.' +
      'PlanID IS NULL THEN '#39'Plan'#39' END AS VARCHAR(50)) AS M7'#13#10#9',CAST(CAS' +
      'E '#13#10#9'    WHEN (JD.pd_ConstructionReleaseDate IS NOT NULL OR '#13#10#9#9 +
      #9'    PD.SelectionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder' +
      '_Completed IS NOT NULL) AND LEN(ISNULL(PD.ArchitecturalLayout,'#39#39 +
      ')) = 0 THEN '#39'Arc. Layout'#39' END AS VARCHAR(50)) AS M8'#13#10#9',CAST(CASE' +
      ' '#13#10#9'    WHEN (JD.pd_ConstructionReleaseDate IS NOT NULL OR '#13#10#9#9#9 +
      '    PD.SelectionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_' +
      'Completed IS NOT NULL) AND LEN(ISNULL(CASE WHEN PD.Architectural' +
      'Layout = '#39'Standard'#39' THEN StandardGarageLocation  WHEN PD.Archite' +
      'cturalLayout = '#39'Reverse'#39' THEN ReverseGarageLocation END,'#39#39')) = 0' +
      ' THEN '#39'Garage Loc.'#39' END AS VARCHAR(50)) AS M9'#13#10#9',CAST(CASE '#13#10#9'  ' +
      '  WHEN (JD.pd_ConstructionReleaseDate IS NOT NULL OR '#13#10#9#9#9'    PD' +
      '.SelectionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_Comple' +
      'ted IS NOT NULL) AND LEN(ISNULL(CTL.Street_Name,'#39#39')) = 0 THEN '#39'S' +
      'treet Name'#39' END AS VARCHAR(50)) AS M10'#13#10#9',CAST(CASE '#13#10#9'    WHEN ' +
      '(JD.pd_ConstructionReleaseDate IS NOT NULL OR '#13#10#9#9#9'    PD.Select' +
      'ionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_Completed IS ' +
      'NOT NULL) AND LEN(ISNULL(JD.Lot_Num,'#39#39')) = 0 THEN '#39'Lot #'#39' END AS' +
      ' VARCHAR(50)) AS M11'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_Constructio' +
      'nReleaseDate IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NO' +
      'T NULL OR '#13#10#9#9#9#9' JD.Green_Folder_Completed IS NOT NULL) AND LEN(' +
      'ISNULL(JD.pd_pctPM,'#39#39')) = 0 THEN '#39'Order Processing PM'#39' END AS VA' +
      'RCHAR(50)) AS M12'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_ConstructionRe' +
      'leaseDate IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT N' +
      'ULL OR '#13#10#9#9#9#9' JD.Green_Folder_Completed IS NOT NULL) AND LEN(ISN' +
      'ULL(JD.pd_BuildSequence,'#39#39')) = 0 THEN '#39'Build Seq #'#39' END AS VARCH' +
      'AR(50)) AS M13'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_ConstructionRelea' +
      'seDate IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL' +
      ' OR '#13#10#9#9#9#9' JD.Green_Folder_Completed IS NOT NULL) AND LEN(ISNULL' +
      '(JD.pd_Release,'#39#39')) = 0 THEN '#39'Release'#39' END AS VARCHAR(50)) AS M1' +
      '4'#13#10#9',CAST(CASE WHEN (JD.Green_Folder_Completed IS NOT NULL) AND ' +
      'JD.Contract_Complete IS NULL THEN '#39'Contract Complete Date'#39' END A' +
      'S VARCHAR(50)) AS M15'#13#10#13#10#9',CAST(CASE '#13#10#9'    WHEN DATEDIFF(dd,JD.' +
      'Final_Field_Measure, GETDATE()) > 1 AND (PD.NoSiteIssuesDate IS ' +
      'NULL AND JD.Site_Issues_Sent IS NULL) THEN '#39'Site Concerns'#39' END A' +
      'S VARCHAR(50)) AS M16'#13#10#13#10#9',CAST(CASE '#13#10#9'    WHEN ISNULL(JD.pd_PO' +
      'Amount,0) <> ISNULL(JD.Finalized_Sales_Amount,0) '#13#10#9#9#9'AND (JD.Ap' +
      'proved_Sales IS NOT NULL)'#13#10#9#9#9'AND (CTL.bidresultdate IS NULL)'#13#10#9 +
      #9#9'AND (CTL.Lost_Sales_Date IS NULL)'#13#10#9#9#9'AND NOT(JD.Shipped IS NO' +
      'T NULL AND P.CompleteDate IS NOT NULL) '#13#10#9'THEN '#39'Finalized Amount' +
      ' does not match PO Amount'#39' END AS VARCHAR(50)) AS M17'#13#10#13#10'FROM PC' +
      'ProductionData PD '#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnum ' +
      '= PD.JobID'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = PD.JobID --AND J' +
      'D.Part IN ('#39#39','#39'A'#39')'#13#10#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = ' +
      'PD.PlanID'#13#10#9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.Proje' +
      'ctID'#13#10'WHERE --JD.pd_POApproval IS NOT NULL AND '#13#10#9'JD.Green_Folde' +
      'r_Completed IS NULL AND '#13#10#9'CTL.BidResultDate IS NULL AND '#13#10#9'CTL.' +
      'Lost_Sales_Date IS NULL'#13#10#9') M'#13#10'UNPIVOT'#13#10'('#13#10'Missing FOR Descrip I' +
      'N (M0,M1,M2,M3,M4,M5,M6,M7,M8,M9,M10,M11,M12,M13,M14,M15,M16, M1' +
      '7)'#13#10') AS UnpivotedTable;'#13#10#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10'SET @SQL ' +
      '='#13#10#39'SELECT COUNT(*) AS AuditCount'#13#10' FROM '#13#10#9'(SELECT '#13#10#9#9'M.JobID'#13 +
      #10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9',C.Name AS Builder'#13#10#9#9',P.ProjectNam' +
      'e'#13#10#9#9',JD.pd_pctPM AS OrderProcessingPM'#13#10#9#9',JD.pd_pctDES AS PCTDe' +
      'signer'#13#10#9#9',CASE '#13#10#9#9#9'WHEN PD.LateChangeRequestDate IS NOT NULL A' +
      'ND PD.LateChangeCompleteDate IS NULL THEN '#39#39'0 - Changes Needed'#39#39 +
      #13#10#9#9#9'WHEN JD.Shipped IS NOT NULL THEN '#39#39'7 - Shipped'#39#39#13#10#9#9#9'WHEN J' +
      'D.Finalized_Sales IS NOT NULL THEN '#39#39'6 - Manufacturing'#39#39#13#10#9#9#9'WHE' +
      'N JD.Green_Folder_Completed IS NOT NULL THEN '#39#39'5 - Green Folder ' +
      'Complete'#39#39#13#10#9#9#9'WHEN JD.Final_Field_Measure IS NOT NULL AND JD.pd' +
      '_POApproval IS NOT NULL THEN '#39#39'4 - Order Processing'#39#39#13#10#9#9#9'WHEN J' +
      'D.Final_Field_Measure IS NULL AND JD.pd_POApproval IS NOT NULL T' +
      'HEN '#39#39'3 - Selections Complete'#39#39#13#10#9#9#9'WHEN JD.pd_ConstructionRelea' +
      'seDate IS NOT NULL THEN '#39#39'2 - Released'#39#39#13#10#9#9#9'WHEN JD.pd_Construc' +
      'tionReleaseDate IS NULL THEN '#39#39'1 - Unreleased'#39#39#13#10#9#9'ELSE '#39#39'No Sta' +
      'ge'#39#39' END AS FinalizedStage'#13#10#9#9',M.Missing'#13#10#9#9',JD.Approved_Sales'#13#10 +
      #9#9',JD.pd_ConstructionReleaseDate AS ReleaseDate'#13#10#9#9',JD.pd_BuyerN' +
      'otification AS BuyerNotificationDate'#13#10#9#9',PD.SelectionsComplete  ' +
      'AS SelectionCompleteDate'#13#10#9#9',JD.Green_Folder_Completed AS GreenF' +
      'olderCompleteDate'#13#10#9#9',JD.pd_SelectionsNeeded AS CustomerCutOffDa' +
      'te'#13#10#9#9',JD.pd_MeetingRequiredBox AS SelectionsMeetingNeeded'#13#10#9#9',J' +
      'D.pd_ConstructionCutOffDate AS ConstructionCutOffDate'#13#10#9#9',CASE '#13 +
      #10#9#9#9'WHEN M.Missing = '#39#39'PO Posted Complete'#39#39' THEN '#39#39'Lot Status'#39#39#13 +
      #10#9#9#9'WHEN M.Missing = '#39#39'Site Ready Date'#39#39' THEN '#39#39'Delivery Status'#39 +
      #39#13#10#9#9#9'WHEN M.Missing = '#39#39'PCT Designer'#39#39' THEN '#39#39'Selections Proces' +
      's'#39#39#13#10#9#9#9'WHEN M.Missing = '#39#39'Customer Cut_off Missing'#39#39' THEN '#39#39'Sel' +
      'ections Process'#39#39#13#10#9#9#9'WHEN M.Missing = '#39#39'Scheduled Meeting Date'#39 +
      #39' THEN '#39#39'Selections Process'#39#39#13#10#9#9#9'WHEN M.Missing = '#39#39'Builder Cut' +
      '_off Date'#39#39' THEN '#39#39'Selections Process'#39#39#13#10#9#9#9'WHEN M.Missing = '#39#39'P' +
      'CO #'#39#39' THEN '#39#39'Finalize Priority'#39#39#13#10#9#9#9'WHEN M.Missing = '#39#39'Plan'#39#39' ' +
      'THEN '#39#39'Finalize Priority'#39#39#13#10#9#9#9'WHEN M.Missing = '#39#39'Arc. Layout'#39#39' ' +
      'THEN '#39#39'Finalize Priority'#39#39#13#10#9#9#9'WHEN M.Missing = '#39#39'Garage Loc.'#39#39' ' +
      'THEN '#39#39'Finalize Priority'#39#39#13#10#9#9#9'WHEN M.Missing = '#39#39'Street Name'#39#39' ' +
      'THEN '#39#39'Finalize Priority'#39#39#13#10#9#9#9'WHEN M.Missing = '#39#39'Lot #'#39#39' THEN '#39 +
      #39'Finalize Priority'#39#39#13#10#9#9#9'WHEN M.Missing = '#39#39'Order Processing PM'#39 +
      #39' THEN '#39#39'Finalize Priority'#39#39#13#10#9#9#9'WHEN M.Missing = '#39#39'Build Seq #'#39 +
      #39' THEN '#39#39'Finalize Priority'#39#39#13#10#9#9#9'WHEN M.Missing = '#39#39'Release'#39#39' TH' +
      'EN '#39#39'Finalize Priority'#39#39#13#10#9#9#9'WHEN M.Missing = '#39#39'Final Field Meas' +
      'ure'#39#39' THEN '#39#39'Finalize Priority'#39#39#13#10#9#9#9'WHEN M.Missing = '#39#39'Contract' +
      ' Complete Date'#39#39' THEN '#39#39'Finalize Priority'#39#39#13#10#9#9#9'WHEN M.Missing =' +
      ' '#39#39'Site Concerns'#39#39' THEN '#39#39'Finalize Priority'#39#39#13#10#9#9#9'WHEN M.Missing' +
      ' = '#39#39'Finalized Amount does not match PO Amount'#39#39' THEN '#39#39'Lot Stat' +
      'us'#39#39#13#10#9#9'END AS AuditType'#13#10#9'FROM #tmpAudit M'#13#10#9#9'INNER JOIN PCJobD' +
      'ata JD ON JD.ID = M.JobID'#13#10#9#9'INNER JOIN PCProductionData PD ON P' +
      'D.JobID = M.JobID'#13#10#9#9'INNER JOIN ProductProjects P ON P.ID = JD.P' +
      'rojectID'#13#10#9#9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'#13#10 +
      #9'WHERE M.Missing IS NOT NULL'#13#10#9' AND CASE '#13#10#9#9'WHEN PD.LateChangeR' +
      'equestDate IS NOT NULL AND PD.LateChangeCompleteDate IS NULL THE' +
      'N '#39#39'0 - Changes Needed'#39#39#13#10#9#9'WHEN JD.Shipped IS NOT NULL THEN '#39#39'7' +
      ' - Shipped'#39#39#13#10#9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN '#39#39'6 - M' +
      'anufacturing'#39#39#13#10#9#9'WHEN JD.Green_Folder_Completed IS NOT NULL THE' +
      'N '#39#39'5 - Green Folder Complete'#39#39#13#10#9#9'WHEN JD.Final_Field_Measure I' +
      'S NOT NULL AND JD.pd_POApproval IS NOT NULL THEN '#39#39'4 - Order Pro' +
      'cessing'#39#39#13#10#9#9'WHEN JD.Final_Field_Measure IS NULL AND JD.pd_POApp' +
      'roval IS NOT NULL THEN '#39#39'3 - Selections Complete'#39#39#13#10#9#9'WHEN JD.pd' +
      '_ConstructionReleaseDate IS NOT NULL THEN '#39#39'2 - Released'#39#39#13#10#9#9'WH' +
      'EN JD.pd_ConstructionReleaseDate IS NULL THEN '#39#39'1 - Unreleased'#39#39 +
      #13#10#9'ELSE '#39#39'No Stage'#39#39' END NOT IN ('#39#39'1 - Unreleased'#39#39','#39#39'2 - Releas' +
      'ed'#39#39')'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9'M.JobID'#13#10#9#9',JD.JobNum'#13#10#9#9',JD.Part' +
      #13#10#9#9',C.Name AS Builder'#13#10#9#9',P.ProjectName'#13#10#9#9',JD.pd_pctPM AS Orde' +
      'rProcessingPM'#13#10#9#9',JD.pd_pctDES AS PCTDesigner'#13#10#9#9',CASE '#13#10#9#9#9'WHEN' +
      ' PD.LateChangeRequestDate IS NOT NULL AND PD.LateChangeCompleteD' +
      'ate IS NULL THEN '#39#39'0 - Changes Needed'#39#39#13#10#9#9#9'WHEN JD.Shipped IS N' +
      'OT NULL THEN '#39#39'7 - Shipped'#39#39#13#10#9#9#9'WHEN JD.Finalized_Sales IS NOT ' +
      'NULL THEN '#39#39'6 - Manufacturing'#39#39#13#10#9#9#9'WHEN JD.Green_Folder_Complet' +
      'ed IS NOT NULL THEN '#39#39'5 - Green Folder Complete'#39#39#13#10#9#9#9'WHEN JD.Fi' +
      'nal_Field_Measure IS NOT NULL AND JD.pd_POApproval IS NOT NULL T' +
      'HEN '#39#39'4 - Order Processing'#39#39#13#10#9#9#9'WHEN JD.Final_Field_Measure IS ' +
      'NULL AND JD.pd_POApproval IS NOT NULL THEN '#39#39'3 - Selections Comp' +
      'lete'#39#39#13#10#9#9#9'WHEN JD.pd_ConstructionReleaseDate IS NOT NULL THEN '#39 +
      #39'2 - Released'#39#39#13#10#9#9#9'WHEN JD.pd_ConstructionReleaseDate IS NULL T' +
      'HEN '#39#39'1 - Unreleased'#39#39#13#10#9#9'ELSE '#39#39'No Stage'#39#39' END AS FinalizedStag' +
      'e'#13#10#9#9',M.Missing'#13#10#9#9',JD.Approved_Sales'#13#10#9#9',JD.pd_ConstructionRele' +
      'aseDate AS ReleaseDate'#13#10#9#9',JD.pd_BuyerNotification AS BuyerNotif' +
      'icationDate'#13#10#9#9',PD.SelectionsComplete  AS SelectionCompleteDate'#13 +
      #10#9#9',JD.Green_Folder_Completed AS GreenFolderCompleteDate'#13#10#9#9',JD.' +
      'pd_SelectionsNeeded AS CustomerCutOffDate'#13#10#9#9',JD.pd_MeetingRequi' +
      'redBox AS SelectionsMeetingNeeded'#13#10#9#9',JD.pd_ConstructionCutOffDa' +
      'te AS ConstructionCutOffDate'#13#10#9#9',CASE '#13#10#9#9#9'WHEN M.Missing = '#39#39'Si' +
      'te Ready Date'#39#39' THEN '#39#39'Finalize Priority'#39#39#13#10#9#9'END AS AuditType'#13#10 +
      #9'FROM #tmpAudit M'#13#10#9#9'INNER JOIN PCJobData JD ON JD.ID = M.JobID'#13 +
      #10#9#9'INNER JOIN PCProductionData PD ON PD.JobID = M.JobID'#13#10#9#9'INNER' +
      ' JOIN ProductProjects P ON P.ID = JD.ProjectID'#13#10#9#9'LEFT OUTER JOI' +
      'N Contractor C ON C.ID = P.BuilderID'#13#10#9'WHERE M.Missing = '#39#39'Site ' +
      'Ready Date'#39#39#13#10#9' AND CASE '#13#10#9#9'WHEN PD.LateChangeRequestDate IS NO' +
      'T NULL AND PD.LateChangeCompleteDate IS NULL THEN '#39#39'0 - Changes ' +
      'Needed'#39#39#13#10#9#9'WHEN JD.Shipped IS NOT NULL THEN '#39#39'7 - Shipped'#39#39#13#10#9#9 +
      'WHEN JD.Finalized_Sales IS NOT NULL THEN '#39#39'6 - Manufacturing'#39#39#13#10 +
      #9#9'WHEN JD.Green_Folder_Completed IS NOT NULL THEN '#39#39'5 - Green Fo' +
      'lder Complete'#39#39#13#10#9#9'WHEN JD.Final_Field_Measure IS NOT NULL AND J' +
      'D.pd_POApproval IS NOT NULL THEN '#39#39'4 - Order Processing'#39#39#13#10#9#9'WHE' +
      'N JD.Final_Field_Measure IS NULL AND JD.pd_POApproval IS NOT NUL' +
      'L THEN '#39#39'3 - Selections Complete'#39#39#13#10#9#9'WHEN JD.pd_ConstructionRel' +
      'easeDate IS NOT NULL THEN '#39#39'2 - Released'#39#39#13#10#9#9'WHEN JD.pd_Constru' +
      'ctionReleaseDate IS NULL THEN '#39#39'1 - Unreleased'#39#39#13#10#9'ELSE '#39#39'No Sta' +
      'ge'#39#39' END NOT IN ('#39#39'1 - Unreleased'#39#39','#39#39'2 - Released'#39#39')'#9#13#10#9') R'#13#10#9#39 +
      #13#10#13#10#13#10'DECLARE @WHERE VARCHAR(MAX) = '#39#39#13#10#13#10'IF @USERID = '#39'KrystenR' +
      #39#13#10'BEGIN'#13#10#9'SET @WHERE = '#39' WHERE R.OrderProcessingPM = '#39#39'Krysten'#39 +
      #39' AND (R.AuditType IN ('#39#39#39'+@AUDITTYPE+'#39#39#39'))'#39#13#10'END'#13#10'ELSE'#13#10'IF @USE' +
      'RID = '#39'PaolaC'#39#13#10'BEGIN'#13#10#9'SET @WHERE = '#39' WHERE R.OrderProcessingPM' +
      ' = '#39#39'Paola'#39#39' AND R.AuditType IN ('#39#39#39'+@AUDITTYPE+'#39#39#39')'#39#13#10'END'#13#10'ELSE' +
      #13#10'IF @USERID = '#39'AshleaD'#39#13#10'BEGIN'#13#10#9'SET @WHERE = '#39' WHERE R.OrderPr' +
      'ocessingPM = '#39#39'Ashlea'#39#39' AND R.AuditType IN ('#39#39#39'+@AUDITTYPE+'#39#39#39')'#39 +
      #13#10'END'#13#10'ELSE'#13#10'IF @USERID = '#39'KirstenA'#39#13#10'BEGIN'#13#10#9'SET @WHERE = '#39' WHE' +
      'RE R.PCTDesigner = '#39#39'Kirsten'#39#39' AND R.AuditType IN ('#39#39#39'+@AUDITTYP' +
      'E+'#39#39#39')'#39#13#10'END'#13#10'ELSE'#13#10'IF @USERID = '#39'CarolinaM'#39#13#10'BEGIN'#13#10#9'SET @WHERE' +
      ' = '#39' WHERE R.PCTDesigner = '#39#39'Carolina'#39#39' AND R.AuditType IN ('#39#39#39'+' +
      '@AUDITTYPE+'#39#39#39')'#39#13#10'END'#13#10'ELSE'#13#10'IF @USERID = '#39'MichelleW'#39#13#10'BEGIN'#13#10#9'S' +
      'ET @WHERE = '#39' WHERE R.AuditType IN ('#39#39#39'+@AUDITTYPE+'#39#39#39')'#39#13#10'END'#13#10'E' +
      'LSE'#13#10'IF @USERID = '#39'NoreenW'#39#13#10'BEGIN'#13#10#9'SET @WHERE = '#39' WHERE R.Audi' +
      'tType IN ('#39#39#39'+@AUDITTYPE+'#39#39#39')'#39#13#10'END'#13#10'ELSE'#13#10'IF @USERID = '#39'Thomas'#39 +
      #13#10'BEGIN'#13#10#9'SET @WHERE = '#39' WHERE R.AuditType IN ('#39#39#39'+@AUDITTYPE+'#39#39 +
      #39')'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'SET @WHERE = '#39' WHERE R.AuditType IN ('#39#39#39 +
      '+@AUDITTYPE+'#39#39#39')'#39#13#10'END'#13#10#13#10'EXEC (@SQL + @WHERE)'#13#10#13#10'IF (OBJECT_ID(' +
      #39'TEMPDB..#tmpAudit'#39') IS NOT NULL)'#13#10'        DROP TABLE #tmpAudit'#13 +
      #10
    Parameters = <
      item
        Name = 'UserID'
        Size = -1
        Value = Null
      end
      item
        Name = 'AuditType'
        Size = -1
        Value = Null
      end>
    Left = 1392
    Top = 240
  end
  object qryUserIDtoPM: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'U.UserID'#13#10#9',EL.PreferredFirstName AS PreferredName'#13#10'FR' +
      'OM gasBinder.dbo.Users U'#13#10#9'INNER JOIN HR.dbo.vEmployeeList EL ON' +
      '  EL.PCTUserID = U.UserID'#13#10'WHERE EL.ID IN (SELECT EmployeeID FRO' +
      'M DesEngDeptEmployees WHERE DepartmentID = 11)'
    Parameters = <>
    Left = 544
    Top = 280
  end
  object qryUnassignedErrorsCount: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS ErrorCount'#13#10'FROM CompanyErrors'#13#10'WHERE MainDep' +
      't = 15'#13#10#9'AND SubDept IS NULL'#13#10#9'AND ErrorEntryCompleteDate BETWEE' +
      'N DATEADD(dd,-365,GETDATE()) AND GETDATE()'
    Parameters = <>
    Left = 1392
    Top = 296
  end
  object qryProjectSetupStage: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'SH.ProjectID'#13#10#9',SH.PCOID'#13#10#9',C.Name AS BuilderName'#13#10#9',P' +
      '.ProjectName'#13#10#9',PCO.PCONumber'#13#10#9',CASE WHEN PCO.PCONumber = (SELE' +
      'CT MAX(PCONumber) FROM PCOs WHERE ProjectID = SH.ProjectID) THEN' +
      ' '#39'Yes'#39' ELSE '#39'No'#39' END AS CurrentPCO'#13#10#9',(SELECT COUNT(PD.JobID)'#13#10#9 +
      '  FROM PCProductionData PD '#13#10#9#9#9'INNER JOIN PCJobData JD ON JD.ID' +
      ' = PD.JobID '#13#10#9#9#9'INNER JOIN customteamlog CTL ON CTL.jobnum = PD' +
      '.JobID'#13#10#9#9#9'INNER JOIN ProductProjects P ON P.ID = JD.ProjectID'#13#10 +
      #9#9#9'INNER JOIN PCOs PCO ON PCO.ID = PD.PCOID'#13#10#9#9#9'INNER JOIN PCOPr' +
      'ojectStakeHolders SHI ON SHI.ProjectID = JD.ProjectID AND SHI.PC' +
      'OID = PD.PCOID'#13#10#9'  WHERE PD.PCOID = SH.PCOID'#13#10#9#9#9'AND JD.Part in ' +
      '('#39'A'#39','#39#39') '#13#10#9#9#9'AND CTL.bidresultdate IS NULL '#13#10#9#9#9'AND CTL.Lost_Sa' +
      'les_Date IS NULL '#13#10#9#9#9'AND JD.Approved_Sales IS NOT NULL'#13#10#9#9#9'AND ' +
      'JD.Sales_Initial = '#39'PD'#39#13#10#9#9#9'AND NOT(JD.Shipped IS NOT NULL AND P' +
      '.CompleteDate IS NOT NULL)'#13#10#9#9#9') AS LotsAssigned'#13#10#9',(SELECT COUN' +
      'T(PD.JobID) FROM PCProductionData PD INNER JOIN PCJobData JD ON ' +
      'JD.ID = PD.JobID WHERE PD.PCOID = SH.PCOID AND JD.Shipped IS NOT' +
      ' NULL AND JD.Part in ('#39'A'#39','#39#39')) AS LotsShipped'#13#10#9',(SELECT COUNT(P' +
      'D.JobID) FROM PCProductionData PD INNER JOIN PCJobData JD ON JD.' +
      'ID = PD.JobID WHERE PD.PCOID = SH.PCOID AND JD.Shipped IS NULL A' +
      'ND JD.Part in ('#39'A'#39','#39#39')) AS LotsActive'#13#10#9',PCO.Description AS PCOC' +
      'omments'#13#10#9',FL.changeto AS NextFollowUpDate'#13#10#9',SH.ContractAddendu' +
      'm +'#39' - '#39'+ ISNULL(PCA.ContractAddendumStatus,'#39#39') AS ContractAdden' +
      'dumVersionStatus'#13#10#9',SH.OptionsPricing +'#39' - '#39'+ ISNULL(POP.Options' +
      'PricingStatus,'#39#39') AS OptionsPricingVersionStatus'#13#10#9',SH.ApprovedD' +
      'rawings +'#39' - '#39'+ ISNULL(PAD.ApprovedDrawingsStatus,'#39#39') AS Approve' +
      'dDrawingsVersionStatus'#13#10#9',SH.MerchandisingDrawings +'#39' - '#39'+ ISNUL' +
      'L(PMD.MerchandisingDrawingsStatus,'#39#39') AS MerchandisingDrawingsVe' +
      'rsionStatus'#13#10#9',SH.APCSpecifications +'#39' - '#39'+ ISNULL(PAP.APCSpecif' +
      'icationsStatus,'#39#39') AS APCSpecificationsVersionStatus'#13#10#9',SH.Buyer' +
      'OptionsProgram +'#39' - '#39'+ ISNULL(PBO.BuyerOptionsStatus,'#39#39') AS Buye' +
      'rOptionsVersionStatus'#13#10#9',SH.MasterCabinetFile +'#39' - '#39'+ ISNULL(PMF' +
      '.MasterCabinetFileStatus,'#39#39') AS MasterCabinetFileVersionStatus'#13#10 +
      #9',SH.MasterContract +'#39' - '#39'+ ISNULL(PMC.MasterContractStatus,'#39#39') ' +
      'AS MasterContractVersionStatus'#13#10#9',SH.FieldMeasureBooks +'#39' - '#39'+ I' +
      'SNULL(PFM.FieldMeasureBooksStatus,'#39#39') AS FieldMeasureBooksVersio' +
      'nStatus'#13#10#9',PCO.Stage'#13#10#9',PP.ProposalComments'#13#10#9',JD.ID AS JobID'#13#10'F' +
      'ROM PCOProjectStakeHolders SH '#13#10#9'INNER JOIN ProductProjects P ON' +
      ' P.ID = SH.ProjectID'#13#10#9'INNER JOIN Contractor C ON C.ID = P.Build' +
      'erID'#13#10#9'INNER JOIN PCOs PCO ON PCO.ID = SH.PCOID'#13#10#9'INNER JOIN (SE' +
      'LECT J.ID, J.JobNum, J.Part, J.ProjectID, J.PCProjectTypeID, C.b' +
      'idresultdate'#13#10#9#9#9#9'FROM PCJobData J INNER JOIN customteamlog C ON' +
      ' C.jobnum = J.ID WHERE J.PCProjectTypeID = 1) JD ON JD.ProjectID' +
      ' = SH.ProjectID'#13#10#9'INNER JOIN vPCOCategoryStatus S ON S.PCOID = S' +
      'H.PCOID AND S.ProjectID = SH.ProjectID'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SE' +
      'LECT ID'#13#10#9#9#9',JobID_New'#13#10#9#9#9',Why'#13#10#9#9#9',changeto'#13#10#9#9'FROM ChangeLog ' +
      'AS LF1'#13#10#9#9'WHERE (ID = (SELECT MAX(ID) AS MaxID'#13#10#9#9#9#9#9' FROM Chang' +
      'eLog AS LF2'#13#10#9#9#9#9#9' WHERE (LF2.JobID_New = LF1.JobID_New)'#13#10#9#9#9#9#9' ' +
      'GROUP BY JobID_New))) AS FL ON FL.JobID_New = JD.ID'#13#10#9'LEFT OUTER' +
      ' JOIN (SELECT P.ID, S.Description AS ContractAddendumStatus FROM' +
      ' ProjectContractAddendum P LEFT OUTER JOIN PCOProjectStatus S ON' +
      ' P.PCOStatusID = S.ID) PCA ON PCA.ID = SH.ContractAddendumID'#13#10#9'L' +
      'EFT OUTER JOIN (SELECT P.ID, S.Description AS OptionsPricingStat' +
      'us FROM ProjectOptionsPricingProgram P LEFT OUTER JOIN PCOProjec' +
      'tStatus S ON P.PCOStatusID = S.ID) POP ON POP.ID = SH.OptionsPri' +
      'cingID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS Approved' +
      'DrawingsStatus FROM ProjectApprovedDrawings P LEFT OUTER JOIN PC' +
      'OProjectStatus S ON P.PCOStatusID = S.ID) PAD ON PAD.ID = SH.App' +
      'rovedDrawingsID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS' +
      ' MerchandisingDrawingsStatus FROM ProjectMerchandisingDrawings P' +
      ' LEFT OUTER JOIN PCOProjectStatus S ON P.PCOStatusID = S.ID) PMD' +
      ' ON PMD.ID = SH.MerchandisingDrawingsID'#13#10#9'LEFT OUTER JOIN (SELEC' +
      'T P.ID, S.Description AS APCSpecificationsStatus FROM ProjectAPC' +
      'Specifications P LEFT OUTER JOIN PCOProjectStatus S ON P.PCOStat' +
      'usID = S.ID) PAP ON PAP.ID = SH.APCSpecificationsID'#13#10#9'LEFT OUTER' +
      ' JOIN (SELECT P.ID, S.Description AS BuyerOptionsStatus FROM Pro' +
      'jectBuyerOptionsProgram P LEFT OUTER JOIN PCOProjectStatus S ON ' +
      'P.PCOStatusID = S.ID) PBO ON PBO.ID = SH.BuyerOptionsProgramID'#13#10 +
      #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS MasterCabinetFil' +
      'eStatus FROM ProjectMasterCabinetFile P LEFT OUTER JOIN PCOProje' +
      'ctStatus S ON P.PCOStatusID = S.ID) PMF ON PMF.ID = SH.MasterCab' +
      'inetFileID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS Mast' +
      'erContractStatus FROM ProjectMasterContract P LEFT OUTER JOIN PC' +
      'OProjectStatus S ON P.PCOStatusID = S.ID) PMC ON PMC.ID = SH.Mas' +
      'terContractID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS F' +
      'ieldMeasureBooksStatus FROM ProjectFieldMeasureBooks P LEFT OUTE' +
      'R JOIN PCOProjectStatus S ON P.PCOStatusID = S.ID) PFM ON PFM.ID' +
      ' = SH.FieldMeasureBooksID'#13#10#9'LEFT OUTER JOIN dbo.Production_Proce' +
      'ss AS PP ON JD.ID = PP.JobID'#13#10'WHERE P.CompleteDate IS NULL AND J' +
      'D.bidresultdate IS NULL'
    Parameters = <>
    Left = 520
    Top = 696
  end
  object dsProjectSetupStage: TDataSource
    DataSet = qryProjectSetupStage
    Left = 552
    Top = 696
  end
  object qryProjectSetupProject: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'SH.ProjectID'#13#10#9',SH.PCOID'#13#10#9',JD.JobNum'#13#10#9',C.Name AS Bui' +
      'lderName'#13#10#9',P.ProjectName'#13#10#9',PCO.PCONumber'#13#10#9',CASE WHEN PCO.PCON' +
      'umber = (SELECT MAX(PCONumber) FROM PCOs WHERE ProjectID = SH.Pr' +
      'ojectID) THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS CurrentPCO'#13#10#9',(SELECT COUNT' +
      '(PD.JobID)'#13#10#9'  FROM PCProductionData PD '#13#10#9#9#9'INNER JOIN PCJobDat' +
      'a JD ON JD.ID = PD.JobID '#13#10#9#9#9'INNER JOIN customteamlog CTL ON CT' +
      'L.jobnum = PD.JobID'#13#10#9#9#9'INNER JOIN ProductProjects P ON P.ID = J' +
      'D.ProjectID'#13#10#9#9#9'INNER JOIN PCOs PCO ON PCO.ID = PD.PCOID'#13#10#9#9#9'INN' +
      'ER JOIN PCOProjectStakeHolders SHI ON SHI.ProjectID = JD.Project' +
      'ID AND SHI.PCOID = PD.PCOID'#13#10#9'  WHERE PD.PCOID = SH.PCOID'#13#10#9#9#9'AN' +
      'D JD.Part in ('#39'A'#39','#39#39') '#13#10#9#9#9'AND CTL.bidresultdate IS NULL '#13#10#9#9#9'AN' +
      'D CTL.Lost_Sales_Date IS NULL '#13#10#9#9#9'AND JD.Approved_Sales IS NOT ' +
      'NULL'#13#10#9#9#9'AND JD.Sales_Initial = '#39'PD'#39#13#10#9#9#9'AND NOT(JD.Shipped IS N' +
      'OT NULL AND P.CompleteDate IS NOT NULL)'#13#10#9#9#9') AS LotsAssigned'#13#10#9 +
      ',(SELECT COUNT(PD.JobID) FROM PCProductionData PD INNER JOIN PCJ' +
      'obData JD ON JD.ID = PD.JobID WHERE PD.PCOID = SH.PCOID AND JD.S' +
      'hipped IS NOT NULL AND JD.Part in ('#39'A'#39','#39#39')) AS LotsShipped'#13#10#9',(S' +
      'ELECT COUNT(PD.JobID) FROM PCProductionData PD INNER JOIN PCJobD' +
      'ata JD ON JD.ID = PD.JobID WHERE PD.PCOID = SH.PCOID AND JD.Ship' +
      'ped IS NULL AND JD.Part in ('#39'A'#39','#39#39')) AS LotsActive'#13#10#9',PCO.Descri' +
      'ption AS PCOComments'#13#10#9',FL.changeto AS NextFollowUpDate'#13#10#9',SH.Co' +
      'ntractAddendum +'#39' - '#39'+ ISNULL(PCA.ContractAddendumStatus,'#39#39') AS ' +
      'ContractAddendumVersionStatus'#13#10#9',SH.OptionsPricing +'#39' - '#39'+ ISNUL' +
      'L(POP.OptionsPricingStatus,'#39#39') AS OptionsPricingVersionStatus'#13#10#9 +
      ',SH.ApprovedDrawings +'#39' - '#39'+ ISNULL(PAD.ApprovedDrawingsStatus,'#39 +
      #39') AS ApprovedDrawingsVersionStatus'#13#10#9',SH.MerchandisingDrawings ' +
      '+'#39' - '#39'+ ISNULL(PMD.MerchandisingDrawingsStatus,'#39#39') AS Merchandis' +
      'ingDrawingsVersionStatus'#13#10#9',SH.APCSpecifications +'#39' - '#39'+ ISNULL(' +
      'PAP.APCSpecificationsStatus,'#39#39') AS APCSpecificationsVersionStatu' +
      's'#13#10#9',SH.BuyerOptionsProgram +'#39' - '#39'+ ISNULL(PBO.BuyerOptionsStatu' +
      's,'#39#39') AS BuyerOptionsVersionStatus'#13#10#9',SH.MasterCabinetFile +'#39' - ' +
      #39'+ ISNULL(PMF.MasterCabinetFileStatus,'#39#39') AS MasterCabinetFileVe' +
      'rsionStatus'#13#10#9',SH.MasterContract +'#39' - '#39'+ ISNULL(PMC.MasterContra' +
      'ctStatus,'#39#39') AS MasterContractVersionStatus'#13#10#9',SH.FieldMeasureBo' +
      'oks +'#39' - '#39'+ ISNULL(PFM.FieldMeasureBooksStatus,'#39#39') AS FieldMeasu' +
      'reBooksVersionStatus'#13#10#9',PCO.Stage'#13#10#9',PP.ProposalComments'#13#10#9',JD.I' +
      'D AS JobID'#13#10'FROM PCOProjectStakeHolders SH '#13#10#9'INNER JOIN Product' +
      'Projects P ON P.ID = SH.ProjectID'#13#10#9'INNER JOIN Contractor C ON C' +
      '.ID = P.BuilderID'#13#10#9'INNER JOIN PCOs PCO ON PCO.ID = SH.PCOID'#13#10#9'I' +
      'NNER JOIN (SELECT J.ID, J.JobNum, J.Part, J.ProjectID, J.PCProje' +
      'ctTypeID, C.bidresultdate'#13#10#9#9#9#9'FROM PCJobData J INNER JOIN custo' +
      'mteamlog C ON C.jobnum = J.ID WHERE J.PCProjectTypeID = 1) JD ON' +
      ' JD.ProjectID = SH.ProjectID'#13#10#9'INNER JOIN vPCOCategoryStatus S O' +
      'N S.PCOID = SH.PCOID AND S.ProjectID = SH.ProjectID'#13#10#9'LEFT OUTER' +
      ' JOIN ('#13#10#9#9'SELECT ID'#13#10#9#9#9',JobID_New'#13#10#9#9#9',Why'#13#10#9#9#9',changeto'#13#10#9#9'FR' +
      'OM ChangeLog AS LF1'#13#10#9#9'WHERE (ID = (SELECT MAX(ID) AS MaxID'#13#10#9#9#9 +
      #9#9' FROM ChangeLog AS LF2'#13#10#9#9#9#9#9' WHERE (LF2.JobID_New = LF1.JobID' +
      '_New)'#13#10#9#9#9#9#9' GROUP BY JobID_New))) AS FL ON FL.JobID_New = JD.ID' +
      #13#10#9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS ContractAddend' +
      'umStatus FROM ProjectContractAddendum P LEFT OUTER JOIN PCOProje' +
      'ctStatus S ON P.PCOStatusID = S.ID) PCA ON PCA.ID = SH.ContractA' +
      'ddendumID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS Optio' +
      'nsPricingStatus FROM ProjectOptionsPricingProgram P LEFT OUTER J' +
      'OIN PCOProjectStatus S ON P.PCOStatusID = S.ID) POP ON POP.ID = ' +
      'SH.OptionsPricingID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, S.Descriptio' +
      'n AS ApprovedDrawingsStatus FROM ProjectApprovedDrawings P LEFT ' +
      'OUTER JOIN PCOProjectStatus S ON P.PCOStatusID = S.ID) PAD ON PA' +
      'D.ID = SH.ApprovedDrawingsID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, S.D' +
      'escription AS MerchandisingDrawingsStatus FROM ProjectMerchandis' +
      'ingDrawings P LEFT OUTER JOIN PCOProjectStatus S ON P.PCOStatusI' +
      'D = S.ID) PMD ON PMD.ID = SH.MerchandisingDrawingsID'#13#10#9'LEFT OUTE' +
      'R JOIN (SELECT P.ID, S.Description AS APCSpecificationsStatus FR' +
      'OM ProjectAPCSpecifications P LEFT OUTER JOIN PCOProjectStatus S' +
      ' ON P.PCOStatusID = S.ID) PAP ON PAP.ID = SH.APCSpecificationsID' +
      #13#10#9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS BuyerOptionsSt' +
      'atus FROM ProjectBuyerOptionsProgram P LEFT OUTER JOIN PCOProjec' +
      'tStatus S ON P.PCOStatusID = S.ID) PBO ON PBO.ID = SH.BuyerOptio' +
      'nsProgramID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS Mas' +
      'terCabinetFileStatus FROM ProjectMasterCabinetFile P LEFT OUTER ' +
      'JOIN PCOProjectStatus S ON P.PCOStatusID = S.ID) PMF ON PMF.ID =' +
      ' SH.MasterCabinetFileID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, S.Descri' +
      'ption AS MasterContractStatus FROM ProjectMasterContract P LEFT ' +
      'OUTER JOIN PCOProjectStatus S ON P.PCOStatusID = S.ID) PMC ON PM' +
      'C.ID = SH.MasterContractID'#13#10#9'LEFT OUTER JOIN (SELECT P.ID, S.Des' +
      'cription AS FieldMeasureBooksStatus FROM ProjectFieldMeasureBook' +
      's P LEFT OUTER JOIN PCOProjectStatus S ON P.PCOStatusID = S.ID) ' +
      'PFM ON PFM.ID = SH.FieldMeasureBooksID'#13#10#9'LEFT OUTER JOIN dbo.Pro' +
      'duction_Process AS PP ON JD.ID = PP.JobID'#13#10'WHERE P.CompleteDate ' +
      'IS NULL AND JD.bidresultdate IS NULL'
    Parameters = <>
    Left = 520
    Top = 752
  end
  object dsProjectSetupProject: TDataSource
    DataSet = qryProjectSetupProject
    Left = 552
    Top = 752
  end
  object stylesCateories: TcxStyleRepository
    Left = 584
    Top = 241
    PixelsPerInch = 96
    object styApproved: TcxStyle
      AssignedValues = [svColor]
      Color = 5296274
    end
    object styRequested: TcxStyle
      AssignedValues = [svColor]
      Color = 49407
    end
    object styComplete: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
  end
  object pmProjectSetupStage: TPopupMenu
    Left = 24
    Top = 712
    object ProjectDetails1: TMenuItem
      Caption = 'Project Details'
      OnClick = ProjectDetails1Click
    end
    object ProjectComments1: TMenuItem
      Caption = 'Project Comments'
      OnClick = ProjectComments1Click
    end
  end
  object pmProjectSetupProject: TPopupMenu
    Left = 80
    Top = 760
    object PCO2: TMenuItem
      Caption = 'Project Details'
      OnClick = PCO2Click
    end
    object ProjectComments2: TMenuItem
      Caption = 'Project Comments'
      OnClick = ProjectComments2Click
    end
  end
  object qryMasterCabinetFiles: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT MCF.ID'#13#10#9',P.ProjectName'#13#10#9',CASE WHEN (SELECT MAX([Version' +
      ']) FROM ProjectMasterCabinetFile V WHERE V.PRojectID = MCF.Proje' +
      'ctID) = MCF.[Version] THEN '#39'Yes'#39' ELSE '#39'No'#39'  END AS CurrentVersio' +
      'n'#13#10#9',CASE WHEN PCO.PCONumber = (SELECT MAX(PCONumber) FROM PCOs ' +
      'WHERE ProjectID = SH.ProjectID) THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS Curr' +
      'entPCO'#9#9#9#9#13#10#9',(SELECT COUNT(*) FROM ProjectPlansMasterCabinetFil' +
      'e WHERE [MasterCabinetFileID] = MCF.ID) AS NoOfPlans'#13#10#9',MCF.Comm' +
      'ents AS MasterCabinetFilesComment'#13#10#9','#39'Ver-'#39'+CAST(MCF.Version AS ' +
      'VARCHAR(3)) + '#39' '#39'+ISNULL(S.Description,'#39'Upcoming'#39') AS VersionOve' +
      'rallStatus'#13#10#9',ISNULL(S.Description,'#39'Upcoming'#39') AS OverallStatus'#13 +
      #10#9',B.Description AS BaseDrawingsStatus'#13#10#9',M.Description AS Merch' +
      'andisingDrawingsStatus'#13#10#9',R.Description AS ReverseDrawingsStatus' +
      #13#10#9',P.CompleteDate'#13#10#9',MCF.ProjectID'#13#10#9',C.Name AS BuilderName'#13#10#9',' +
      'PCO.ID AS PCOID'#13#10#9',PCO.PCONumber'#13#10#9',PCO.Description'#13#10#13#10',('#13#10#9#9'SEL' +
      'ECT COUNT(ID) AS Expr1'#13#10#9#9'FROM dbo.PCJobData'#13#10#9#9'WHERE (ProjectID' +
      ' = SH.ProjectID)'#13#10#9#9#9'AND ('#13#10#9#9#9#9'Part IN ('#13#10#9#9#9#9#9#39'A'#39#13#10#9#9#9#9#9','#39#39#13#10#9 +
      #9#9#9#9')'#13#10#9#9#9#9')'#13#10#9#9') AS LotsAssigned'#13#10#9',('#13#10#9#9'SELECT COUNT(ID) AS Ex' +
      'pr1'#13#10#9#9'FROM dbo.PCJobData AS PCJobData_2'#13#10#9#9'WHERE (ProjectID = S' +
      'H.ProjectID)'#13#10#9#9#9'AND (Shipped IS NOT NULL)'#13#10#9#9#9'AND ('#13#10#9#9#9#9'Part I' +
      'N ('#13#10#9#9#9#9#9#39'A'#39#13#10#9#9#9#9#9','#39#39#13#10#9#9#9#9#9')'#13#10#9#9#9#9')'#13#10#9#9') AS LotsShipped'#13#10#9',('#13 +
      #10#9#9'SELECT COUNT(ID) AS Expr1'#13#10#9#9'FROM dbo.PCJobData AS PCJobData_' +
      '1'#13#10#9#9'WHERE (ProjectID = SH.ProjectID)'#13#10#9#9#9'AND (Shipped IS NULL)'#13 +
      #10#9#9#9'AND ('#13#10#9#9#9#9'Part IN ('#13#10#9#9#9#9#9#39'A'#39#13#10#9#9#9#9#9','#39#39#13#10#9#9#9#9#9')'#13#10#9#9#9#9')'#13#10#9#9')' +
      ' AS LotsActive'#13#10#13#10#13#10'FROM PCOProjectStakeHolders SH '#13#10#9'INNER JOIN' +
      ' ProductProjects P ON P.ID = SH.ProjectID'#13#10#9'INNER JOIN PCOs PCO ' +
      'ON PCO.ID = SH.PCOID'#13#10#9'INNER JOIN ProjectMasterCabinetFile MCF O' +
      'N MCF.ID = SH.MasterCabinetFileID'#13#10#9'LEFT OUTER JOIN PCOProjectSt' +
      'atus S ON S.ID = MCF.PCOStatusID'#13#10#9'LEFT OUTER JOIN PCOProjectSta' +
      'tus B ON B.ID = MCF.BaseDrawingsStatusID'#13#10#9'LEFT OUTER JOIN PCOPr' +
      'ojectStatus M ON M.ID = MCF.MerchDrawingsStatusID'#13#10#9'LEFT OUTER J' +
      'OIN PCOProjectStatus R ON R.ID = MCF.ReverseDrawingsStatusID'#13#10#9'L' +
      'EFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'#13#10'WHERE P.Compl' +
      'eteDate IS NULL '
    Parameters = <>
    Left = 1032
    Top = 624
  end
  object dsMasterCabinetFiles: TDataSource
    DataSet = qryMasterCabinetFiles
    Left = 1064
    Top = 624
  end
  object qryEditsCount: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(ID) AS EditsCount'#13#10'FROM MasterCabinetFileEdits'#13#10'WHE' +
      'RE CompletedDate IS NULL AND CancelledDate IS NULL'
    Parameters = <>
    Left = 1392
    Top = 352
  end
  object qryCompetitors: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',CompanyName'#13#10#9',PlantLocations'#13#10#9',WebSiteURL'#13#10#9',Year' +
      'lyRevenue'#13#10#9',NumberOfEmployees'#13#10#9',PlantSquareFootage'#13#10#9',CabinetS' +
      'ource AS [MakeDistributeCabinets]'#13#10#9',PriceComparison'#13#10#9',QualityC' +
      'omparison'#13#10#9',NULL AS OtherBids'#13#10'FROM Competitors.dbo.Competitors'
    Parameters = <>
    Left = 792
    Top = 648
  end
  object dsCompetitors: TDataSource
    DataSet = qryCompetitors
    Left = 840
    Top = 648
  end
  object qryQtysNeeded: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(H.ID) AS NeedQtys'#13#10'FROM POHeaders H'#13#10#9'INNER JOIN vP' +
      'OStage S ON S.POHeaderID = H.ID'#13#10'WHERE S.Stage = '#39'1 - PO Created' +
      #39
    Parameters = <>
    Left = 1504
    Top = 296
  end
  object qryGetLateTaskCount: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS LateTasks'#13#10'FROM DesEngSchedule'#13#10'WHERE CAST(Ne' +
      'eded_Date AS DATE) < CAST(GETDATE() AS DATE)'#13#10#9'AND Actual_Comple' +
      'te_Date IS NULL'#13#10#9'AND Task_Cancelled_Date IS NULL'#13#10#9'AND Departme' +
      'ntID = 2'#13#10
    Parameters = <>
    Left = 1504
    Top = 352
  end
end
