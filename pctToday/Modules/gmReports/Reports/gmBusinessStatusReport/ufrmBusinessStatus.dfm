inherited frmBusinessStatus: TfrmBusinessStatus
  Left = 2104
  Top = 53
  Caption = 'Business Status'
  ClientHeight = 821
  ClientWidth = 1560
  Position = poOwnerFormCenter
  ExplicitWidth = 1574
  ExplicitHeight = 861
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 802
    Width = 1560
    ExplicitTop = 801
    ExplicitWidth = 1556
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1560
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1556
    object ToolBar2: TToolBar
      Left = 1
      Top = 1
      Width = 1558
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      GradientEndColor = clBtnFace
      Images = dmBusinessStatus.imgList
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
        Caption = 'Refresh Data'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdStatus
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdStatus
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
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 139
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 180
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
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
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdStatus
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdStatus
      end
      object ToolButton2: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 319
        Top = 0
        Hint = 'Extract to Excel'
        Caption = 'Excel'
        ImageIndex = 15
        OnClick = btnExcelClick
      end
    end
  end
  object grdStatus: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1560
    Height = 761
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 1556
    ExplicitHeight = 760
    object tvStatus: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvStatusEditing
      DataController.DataSource = dsStatus
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvStatusID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvStatusName
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmBusinessStatus.styOddRow
      OnCustomDrawColumnHeader = tvStatusCustomDrawColumnHeader
      object tvStatusContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvStatusName: TcxGridDBColumn
        Caption = 'Business Name'
        DataBinding.FieldName = 'Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 166
      end
      object tvStatusStreet_Number: TcxGridDBColumn
        Caption = 'Street# '
        DataBinding.FieldName = 'Street_Number'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 127
      end
      object tvStatusAddress2: TcxGridDBColumn
        Caption = 'PO Box / Suite'
        DataBinding.FieldName = 'Address2'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 98
      end
      object tvStatusCity: TcxGridDBColumn
        DataBinding.FieldName = 'City'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 102
      end
      object tvStatusState: TcxGridDBColumn
        Caption = 'St'
        DataBinding.FieldName = 'State'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 32
      end
      object tvStatusZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object tvStatusPhone: TcxGridDBColumn
        DataBinding.FieldName = 'Phone'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
      object tvStatusOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 96
      end
      object tvStatusCustomer_Type: TcxGridDBColumn
        Caption = 'Business Type'
        DataBinding.FieldName = 'Customer_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 131
      end
      object tvStatusUserID: TcxGridDBColumn
        Caption = 'Acct. Mgr.'
        DataBinding.FieldName = 'UserID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object tvStatusClosedReason: TcxGridDBColumn
        Caption = 'Closed Reason'
        DataBinding.FieldName = 'ClosedReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 66
      end
      object tvStatusClosedDescription: TcxGridDBColumn
        Caption = 'Closed Description'
        DataBinding.FieldName = 'ClosedDescription'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 129
      end
      object tvStatusAcctStatus: TcxGridDBColumn
        Caption = 'Contr.  Status'
        DataBinding.FieldName = 'ContractorStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvStatusAcctStage: TcxGridDBColumn
        Caption = 'Contr. Stage'
        DataBinding.FieldName = 'ContractorStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvStatusLogInDate: TcxGridDBColumn
        Caption = 'Log In Date'
        DataBinding.FieldName = 'LogInDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
      object tvStatusLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusLicenseNumber: TcxGridDBColumn
        Caption = 'License#'
        DataBinding.FieldName = 'LicenseNumber'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusBClassLicense: TcxGridDBColumn
        Caption = 'B Class Lic.'
        DataBinding.FieldName = 'BClassLicense'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 54
      end
      object tvStatusLicenseActive: TcxGridDBColumn
        Caption = 'Lic. Active'
        DataBinding.FieldName = 'LicenseActive'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 44
      end
      object tvStatusActive_Bid_Amount: TcxGridDBColumn
        Caption = 'Active Bid Amount'
        DataBinding.FieldName = 'Active_Bid_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvStatusActive_Sales_Amount: TcxGridDBColumn
        Caption = 'Active Sales Amount'
        DataBinding.FieldName = 'Active_Sales_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvStatusLast_36_Mo_Finalized_Sales: TcxGridDBColumn
        Caption = 'Last 36 Mon  Finalized'
        DataBinding.FieldName = 'Last_36_Mo_Finalized_Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 71
      end
      object tvStatusID: TcxGridDBColumn
        Caption = 'CSSH ID'
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusExternalID: TcxGridDBColumn
        Caption = 'External ID (Contr.ID)'
        DataBinding.FieldName = 'ExternalID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusStatusID: TcxGridDBColumn
        Caption = 'CL Status ID'
        DataBinding.FieldName = 'StatusID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 136
      end
      object tvStatusOld_Status: TcxGridDBColumn
        Caption = 'CL Old Status'
        DataBinding.FieldName = 'Old_Status'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 103
      end
      object tvStatusNew_Status: TcxGridDBColumn
        Caption = 'CL New Status'
        DataBinding.FieldName = 'New_Status'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 128
      end
      object tvStatusOld_Stage: TcxGridDBColumn
        Caption = 'CL Old Stage'
        DataBinding.FieldName = 'Old_Stage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 116
      end
      object tvStatusNew_Stage: TcxGridDBColumn
        Caption = 'CL New Stage'
        DataBinding.FieldName = 'New_Stage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 134
      end
      object tvStatusOld_Rep: TcxGridDBColumn
        Caption = 'CL Old Rep'
        DataBinding.FieldName = 'Old_Rep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvStatusNew_Rep: TcxGridDBColumn
        Caption = 'CL New Rep'
        DataBinding.FieldName = 'New_Rep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvStatusPDS_Old_Rep: TcxGridDBColumn
        Caption = 'PDS Old Rep'
        DataBinding.FieldName = 'PDS_Old_Rep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 81
      end
      object tvStatusPDS_New_Rep: TcxGridDBColumn
        Caption = 'PDS New Rep'
        DataBinding.FieldName = 'PDS_New_Rep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 74
      end
      object tvStatusComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 470
      end
      object tvStatusLast_Edit_Date: TcxGridDBColumn
        Caption = 'Last Edit Date'
        DataBinding.FieldName = 'Last_Edit_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object tvStatusLast_Edit_User: TcxGridDBColumn
        Caption = 'Last Edit User'
        DataBinding.FieldName = 'Last_Edit_User'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusFax: TcxGridDBColumn
        DataBinding.FieldName = 'Fax'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusEmail: TcxGridDBColumn
        DataBinding.FieldName = 'Email'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusSales_Person: TcxGridDBColumn
        DataBinding.FieldName = 'Sales_Person'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusSales_Person_Last_Assigned_DT: TcxGridDBColumn
        DataBinding.FieldName = 'Sales_Person_Last_Assigned_DT'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusSales_Person_Last_Assigned: TcxGridDBColumn
        DataBinding.FieldName = 'Sales_Person_Last_Assigned'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusBilling_Terms: TcxGridDBColumn
        DataBinding.FieldName = 'Billing_Terms'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusStatusDetail: TcxGridDBColumn
        DataBinding.FieldName = 'StatusDetail'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusPrimaryContactID: TcxGridDBColumn
        DataBinding.FieldName = 'PrimaryContactID'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusLastUpdateOn: TcxGridDBColumn
        DataBinding.FieldName = 'LastUpdateOn'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusLastUpdateBy: TcxGridDBColumn
        DataBinding.FieldName = 'LastUpdateBy'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusNext_Follow_Up: TcxGridDBColumn
        DataBinding.FieldName = 'Next_Follow_Up'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusRanking: TcxGridDBColumn
        DataBinding.FieldName = 'Ranking'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusLast_Years_Volume: TcxGridDBColumn
        DataBinding.FieldName = 'Last_Years_Volume'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusCurrent_Years_Volume: TcxGridDBColumn
        DataBinding.FieldName = 'Current_Years_Volume'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusPercent_New_Construction: TcxGridDBColumn
        DataBinding.FieldName = 'Percent_New_Construction'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusPercent_Remodel: TcxGridDBColumn
        DataBinding.FieldName = 'Percent_Remodel'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusDBColumn36MonthAvg: TcxGridDBColumn
        DataBinding.FieldName = '36MonthAvg'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusNextYearTotal: TcxGridDBColumn
        DataBinding.FieldName = 'NextYearTotal'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusNextYearQ1Estimate: TcxGridDBColumn
        DataBinding.FieldName = 'NextYearQ1Estimate'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusNextYearQ2Estimate: TcxGridDBColumn
        DataBinding.FieldName = 'NextYearQ2Estimate'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusNextYearQ3Estimate: TcxGridDBColumn
        DataBinding.FieldName = 'NextYearQ3Estimate'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusNextYearQ4Estimate: TcxGridDBColumn
        DataBinding.FieldName = 'NextYearQ4Estimate'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusNextYearQ5Estimate: TcxGridDBColumn
        DataBinding.FieldName = 'NextYearQ5Estimate'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusNextYearQ6Estimate: TcxGridDBColumn
        DataBinding.FieldName = 'NextYearQ6Estimate'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusDBColumn2024_Sales_Forecast: TcxGridDBColumn
        DataBinding.FieldName = '2024 Sales Forecast'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2023_Sales_Forecast: TcxGridDBColumn
        DataBinding.FieldName = '2023 Sales Forecast'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2022_Sales_Forecast: TcxGridDBColumn
        DataBinding.FieldName = '2022 Sales Forecast'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2021_Sales_Forecast: TcxGridDBColumn
        DataBinding.FieldName = '2021 Sales Forecast'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2020_Sales_Forecast: TcxGridDBColumn
        DataBinding.FieldName = '2020 Sales Forecast'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2019_Sales_Forecast: TcxGridDBColumn
        Caption = '2019  Sales Forecast'
        DataBinding.FieldName = '2019 Sales Forecast'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2018_Sales_Forecast: TcxGridDBColumn
        DataBinding.FieldName = '2018 Sales Forecast'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2017_Sales_Forecast: TcxGridDBColumn
        DataBinding.FieldName = '2017 Sales Forecast'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2016_Sales_Forecast: TcxGridDBColumn
        DataBinding.FieldName = '2016 Sales Forecast'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2015_Sales_Forecast: TcxGridDBColumn
        DataBinding.FieldName = '2015 Sales Forecast'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2014_Sales_Forecast: TcxGridDBColumn
        DataBinding.FieldName = '2014 Sales Forecast'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2024_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2024 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2023_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2023 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2022_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2022 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2021_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2021 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2020_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2020 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2019_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2019 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2018_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2018 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2017_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2017 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2016_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2016 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2015_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2015 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2014_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2014 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2013_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2013 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2012_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2012 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2011_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2011 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2010_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2010 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2009_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2009 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2008_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2008 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2007_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2007 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2006_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2006 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2005_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2005 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusDBColumn2004_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = '2004 Finalized Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusLast_12_Mo_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = 'Last_12_Mo_Finalized_Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusLast_24_Mo_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = 'Last_24_Mo_Finalized_Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvStatusNotesToAdmin: TcxGridDBColumn
        DataBinding.FieldName = 'NotesToAdmin'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusLead_Provider: TcxGridDBColumn
        DataBinding.FieldName = 'Lead_Provider'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusLead_Type: TcxGridDBColumn
        DataBinding.FieldName = 'Lead_Type'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusLead_Category: TcxGridDBColumn
        DataBinding.FieldName = 'Lead_Category'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusLead_Source: TcxGridDBColumn
        DataBinding.FieldName = 'Lead_Source'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusJob_Site_Signs_Approved: TcxGridDBColumn
        DataBinding.FieldName = 'Job_Site_Signs_Approved'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusFirst_Finalized_Sale_DT: TcxGridDBColumn
        DataBinding.FieldName = 'First_Finalized_Sale_DT'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusTotal_Bid_Amount: TcxGridDBColumn
        DataBinding.FieldName = 'Total_Bid_Amount'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusTotal_Sales_Amount: TcxGridDBColumn
        DataBinding.FieldName = 'Total_Sales_Amount'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusWeb_Site: TcxGridDBColumn
        DataBinding.FieldName = 'Web_Site'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusProject_Coord: TcxGridDBColumn
        DataBinding.FieldName = 'Project_Coord'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusTotal_Finalized_Sales: TcxGridDBColumn
        DataBinding.FieldName = 'Total_Finalized_Sales'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusStatus_Note: TcxGridDBColumn
        DataBinding.FieldName = 'Status_Note'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusArea_Region: TcxGridDBColumn
        DataBinding.FieldName = 'Area_Region'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusStage_Last_Change_DT: TcxGridDBColumn
        DataBinding.FieldName = 'Stage_Last_Change_DT'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusPriority: TcxGridDBColumn
        DataBinding.FieldName = 'Priority'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusPermit_Count: TcxGridDBColumn
        DataBinding.FieldName = 'Permit_Count'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusPermit_Sum: TcxGridDBColumn
        DataBinding.FieldName = 'Permit_Sum'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusNextYearQ1Forecast: TcxGridDBColumn
        DataBinding.FieldName = 'NextYearQ1Forecast'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusNextYearQ2Forecast: TcxGridDBColumn
        DataBinding.FieldName = 'NextYearQ2Forecast'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusNextYearQ3Forecast: TcxGridDBColumn
        DataBinding.FieldName = 'NextYearQ3Forecast'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusNextYearQ4Forecast: TcxGridDBColumn
        DataBinding.FieldName = 'NextYearQ4Forecast'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusNextYearQ5Forecast: TcxGridDBColumn
        DataBinding.FieldName = 'NextYearQ5Forecast'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusNextYearQ6Forecast: TcxGridDBColumn
        DataBinding.FieldName = 'NextYearQ6Forecast'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusActiveJobs: TcxGridDBColumn
        DataBinding.FieldName = 'ActiveJobs'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusBusinessProfile: TcxGridDBColumn
        DataBinding.FieldName = 'BusinessProfile'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusStatusDetailName: TcxGridDBColumn
        DataBinding.FieldName = 'StatusDetailName'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusDBColumn2011SalesForecastComment: TcxGridDBColumn
        DataBinding.FieldName = '2011SalesForecastComment'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusTotal_Lost_Bid: TcxGridDBColumn
        DataBinding.FieldName = 'Total_Lost_Bid'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusPrimary_Const_Type: TcxGridDBColumn
        DataBinding.FieldName = 'Primary_Const_Type'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusAreas: TcxGridDBColumn
        DataBinding.FieldName = 'Areas'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusProjectValues: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectValues'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusProjectsPerYear: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectsPerYear'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusUsesDesigner: TcxGridDBColumn
        DataBinding.FieldName = 'UsesDesigner'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusCompanyFit: TcxGridDBColumn
        DataBinding.FieldName = 'CompanyFit'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusBuyingProfile_Comments: TcxGridDBColumn
        DataBinding.FieldName = 'BuyingProfile_Comments'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusSubmit_Proposal_To: TcxGridDBColumn
        DataBinding.FieldName = 'Submit_Proposal_To'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusPrevious_Cabinet_Suppliers: TcxGridDBColumn
        DataBinding.FieldName = 'Previous_Cabinet_Suppliers'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusYearsInBusiness: TcxGridDBColumn
        DataBinding.FieldName = 'YearsInBusiness'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusShowroomVisit: TcxGridDBColumn
        DataBinding.FieldName = 'ShowroomVisit'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusAvgCabCost: TcxGridDBColumn
        DataBinding.FieldName = 'AvgCabCost'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusPDSSalesRep: TcxGridDBColumn
        DataBinding.FieldName = 'PDSSalesRep'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusBusinessFolderLink: TcxGridDBColumn
        DataBinding.FieldName = 'BusinessFolderLink'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusLeadTimeRank: TcxGridDBColumn
        DataBinding.FieldName = 'LeadTimeRank'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusSpecialLeadTimeRank: TcxGridDBColumn
        DataBinding.FieldName = 'SpecialLeadTimeRank'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusAccountManagerID: TcxGridDBColumn
        DataBinding.FieldName = 'AccountManagerID'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusStatusDetailID: TcxGridDBColumn
        DataBinding.FieldName = 'StatusDetailID'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusComments_1: TcxGridDBColumn
        DataBinding.FieldName = 'Comments_1'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvStatusMatch: TcxGridDBColumn
        DataBinding.FieldName = 'Match'
        DataBinding.IsNullValueType = True
        Visible = False
      end
    end
    object lvStatus: TcxGridLevel
      GridView = tvStatus
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 60
  end
  object qryStatus: TADODataSet
    Connection = dmBusinessStatus.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'C.ID AS ContractorID'#13#10#9',C.Name'#13#10#9',C.Owner'#13#10#9',C.Street_' +
      'Number'#13#10#9',C.Street_Name'#13#10#9',C.Address2'#13#10#9',C.City'#13#10#9',C.State'#13#10#9',C.' +
      'Zip'#13#10#9',C.Phone'#13#10#9',C.Fax'#13#10#9',C.Email'#13#10#9',C.Sales_Person'#13#10#9',C.Sales_' +
      'Person_Last_Assigned_DT'#13#10#9',C.Sales_Person_Last_Assigned'#13#10#9',C.Bil' +
      'ling_Terms'#13#10#9',CR.Status AS ClosedReason'#13#10#9',CR.Description AS Clo' +
      'sedDescription'#13#10#9',CSS.ContractorStatus AS ContractorStatus'#13#10#9',C.' +
      'StatusDetail'#13#10#9',CSS.ContractorStage ContractorStage'#13#10#9',C.Primary' +
      'ContactID'#13#10#9',C.LastUpdateOn'#13#10#9',C.LastUpdateBy'#13#10#9',C.Next_Follow_U' +
      'p'#13#10#9',C.Ranking'#13#10#9',C.Last_Years_Volume'#13#10#9',C.Current_Years_Volume'#13 +
      #10#9',C.Percent_New_Construction'#13#10#9',C.Percent_Remodel'#13#10#9',C.Comments' +
      #13#10#9',C.[36MonthAvg]'#13#10#9',C.NextYearTotal'#13#10#9',C.NextYearQ1Estimate'#13#10#9 +
      ',C.NextYearQ2Estimate'#13#10#9',C.NextYearQ3Estimate'#13#10#9',C.NextYearQ4Est' +
      'imate'#13#10#9',C.NextYearQ5Estimate'#13#10#9',C.NextYearQ6Estimate'#13#10#9',C.[2021' +
      '_Sales_Forecast]'#13#10#9',C.[2020_Sales_Forecast]'#13#10#9',C.[2019_Sales_For' +
      'ecast]'#13#10#9',C.[2018_Sales_Forecast]'#13#10#9',C.[2017_Sales_Forecast]'#13#10#9',' +
      'C.[2016_Sales_Forecast]'#13#10#9',C.[2007_Sales_Forecast]'#13#10#9',C.[2008_Sa' +
      'les_Forecast]'#13#10#9',C.[2009_Sales_Forecast]'#13#10#9',C.[2010_Sales_Foreca' +
      'st]'#13#10#9',C.[2011_Sales_Forecast]'#13#10#9',C.[2019_Finalized_Sales]'#13#10#9',C.' +
      '[2018_Finalized_Sales]'#13#10#9',C.[2022_Finalized_Sales]'#13#10#9',C.[2016_Fi' +
      'nalized_Sales]'#13#10#9',C.[2020_Finalized_Sales]'#13#10#9',C.[2014_Finalized_' +
      'Sales]'#13#10#9',C.[2018_Finalized_Sales]'#13#10#9',C.[2017_Finalized_Sales]'#13#10 +
      #9',C.[2016_Finalized_Sales]'#13#10#9',C.[2015_Finalized_Sales]'#13#10#9',C.[200' +
      '9_Finalized_Sales]'#13#10#9',C.[2013_Finalized_Sales]'#13#10#9',C.[2007_Finali' +
      'zed_Sales]'#13#10#9',C.[2011_Finalized_Sales]'#13#10#9',C.[2005_Finalized_Sale' +
      's]'#13#10#9',C.[2009_Finalized_Sales]'#13#10#9',C.[2008_Finalized_Sales]'#13#10#9',C.' +
      '[2007_Finalized_Sales]'#13#10#9',C.[2006_Finalized_Sales]'#13#10#9',C.[2000_Fi' +
      'nalized_Sales]'#13#10#9',C.[2004_Finalized_Sales]'#13#10#9',C.Last_12_Mo_Final' +
      'ized_Sales'#13#10#9',C.Last_24_Mo_Finalized_Sales'#13#10#9',C.Last_36_Mo_Final' +
      'ized_Sales'#13#10#9',C.Active_Bid_Amount'#13#10#9',C.Active_Sales_Amount'#13#10#9',C.' +
      'NotesToAdmin'#13#10#9',C.LicenseNumber'#13#10#9',C.Lead_Provider'#13#10#9',C.Lead_Typ' +
      'e'#13#10#9',C.Lead_Category'#13#10#9',C.Lead_Source'#13#10#9',C.Customer_Type'#13#10#9',C.Jo' +
      'b_Site_Signs_Approved'#13#10#9',C.First_Finalized_Sale_DT'#13#10#9',C.Total_Bi' +
      'd_Amount'#13#10#9',C.Total_Sales_Amount'#13#10#9',C.Web_Site'#13#10#9',C.Project_Coor' +
      'd'#13#10#9',C.LoggedInBy'#13#10#9',C.LogInDate'#13#10#9',C.Total_Finalized_Sales'#13#10#9',C' +
      '.Status_Note'#13#10#9',C.Area_Region'#13#10#9',C.Stage_Last_Change_DT'#13#10#9',C.Pri' +
      'ority'#13#10#9',C.Permit_Count'#13#10#9',C.Permit_Sum'#13#10#9',C.Trade'#13#10#9',C.NextYear' +
      'Q1Forecast'#13#10#9',C.NextYearQ2Forecast'#13#10#9',C.NextYearQ3Forecast'#13#10#9',C.' +
      'NextYearQ4Forecast'#13#10#9',C.NextYearQ5Forecast'#13#10#9',C.NextYearQ6Foreca' +
      'st'#13#10#9',C.ActiveJobs'#13#10#9',C.BusinessProfile'#13#10#9',C.StatusDetailName'#13#10#9 +
      ',C.[2011SalesForecastComment]'#13#10#9',C.Total_Lost_Bid'#13#10#9',C.Primary_C' +
      'onst_Type'#13#10#9',C.Areas'#13#10#9',C.ProjectValues'#13#10#9',C.ProjectsPerYear'#13#10#9',' +
      'C.UsesDesigner'#13#10#9',C.CompanyFit'#13#10#9',C.BuyingProfile_Comments'#13#10#9',C.' +
      'Submit_Proposal_To'#13#10#9',C.Previous_Cabinet_Suppliers'#13#10#9',C.YearsInB' +
      'usiness'#13#10#9',C.ShowroomVisit'#13#10#9',C.AvgCabCost'#13#10#9',C.PDSSalesRep'#13#10#9',C' +
      '.BusinessFolderLink'#13#10#9',C.LeadTimeRank'#13#10#9',C.SpecialLeadTimeRank'#13#10 +
      #9',C.AccountManagerID'#13#10#9',C.BClassLicense'#13#10#9',C.LicenseActive'#13#10#9',AM' +
      '.UserID'#13#10#9',H.*'#13#10'FROM Contractor C'#13#10#9'LEFT OUTER JOIN vContractorS' +
      'tatusStage CSS ON CSS.ContractorID = C.ID'#13#10#9'LEFT OUTER JOIN Cont' +
      'ractorStatusStageHistory H ON H.ExternalID = C.ID'#13#10#9'LEFT OUTER J' +
      'OIN AccountManagers AM ON AM.ID = C.AccountManagerID'#13#10#9'LEFT OUTE' +
      'R JOIN ContractorOpenClosedReason CR ON CR.ID = C.OpenClosedID'#13#10
    Parameters = <>
    Left = 480
    Top = 216
  end
  object dsStatus: TDataSource
    DataSet = qryStatus
    Left = 480
    Top = 272
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    Left = 568
    Top = 216
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 328
    Top = 160
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdStatus
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Business Status')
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
    Left = 190
    Top = 202
  end
end
