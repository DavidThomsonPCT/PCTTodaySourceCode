inherited frmJobNumberLogInReport: TfrmJobNumberLogInReport
  Left = 2197
  Top = 133
  Caption = 'New Job Records Report'
  ClientHeight = 756
  ClientWidth = 1088
  Position = poMainFormCenter
  ExplicitWidth = 1102
  ExplicitHeight = 796
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 737
    Width = 1088
    ExplicitTop = 736
    ExplicitWidth = 1084
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1088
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
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ExplicitWidth = 1084
    ClientRectBottom = 24
    ClientRectRight = 1088
    ClientRectTop = 24
  end
  object grdNewJobs: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1088
    Height = 672
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 1084
    ExplicitHeight = 671
    object tvDateRange: TcxGridDBTableView
      OnDblClick = tvDateRangeDblClick
      Navigator.Buttons.CustomButtons = <>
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
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvNewJobsEditing
      DataController.DataSource = dsNewJobRecords
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvDateRangeJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvDateRangeLFBid
        end
        item
          Format = '$,0;(-,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDateRangeBidAmount
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvDateRangeBidPerLF
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvDateRangeJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvDateRangeLFBid
        end
        item
          Format = '$,0;(-$,0)'
          Kind = skSum
          Column = tvDateRangeBidAmount
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvDateRangeBidPerLF
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.OnAfterSummary = tvDateRangeDataControllerSummaryAfterSummary
      DataController.OnCompare = tvNewJobsDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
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
      Styles.ContentOdd = dmJobNumberLogInReport.styOddRow
      OnCustomDrawColumnHeader = tvNewJobsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvNewJobsCustomDrawGroupCell
      object tvDateRangeJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDateRangeJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 51
      end
      object tvDateRangePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 43
      end
      object tvDateRangeSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object tvDateRangeBidType: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'BidType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDateRangeBusinessType: TcxGridDBColumn
        Caption = 'Business Type'
        DataBinding.FieldName = 'BusinessType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDateRangeContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDateRangeArchitect: TcxGridDBColumn
        DataBinding.FieldName = 'Architect'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvDateRangeDesigner: TcxGridDBColumn
        DataBinding.FieldName = 'Designer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvDateRangeOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDateRangeJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDateRangeStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDateRangeStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvDateRangeCity: TcxGridDBColumn
        DataBinding.FieldName = 'City'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDateRangeDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDateRangeTeam: TcxGridDBColumn
        DataBinding.FieldName = 'Team'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDateRangeSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDateRangeSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDateRangeNextFollowupDate: TcxGridDBColumn
        Caption = 'Next Followup Date'
        DataBinding.FieldName = 'NextFollowupDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDateRangeBidLogType: TcxGridDBColumn
        Caption = 'Bid Type'
        DataBinding.FieldName = 'BidLogType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDateRangeBidDate: TcxGridDBColumn
        Caption = 'Bid Date'
        DataBinding.FieldName = 'BidSubmitted'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDateRangeBidAmount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'BidAmount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 88
      end
      object tvDateRangeNumber_of_Units: TcxGridDBColumn
        Caption = '# Units'
        DataBinding.FieldName = 'Number_of_Units'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object tvDateRangeLFBid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFBid'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvDateRangeLeadLoginDate: TcxGridDBColumn
        Caption = 'Lead Login Date'
        DataBinding.FieldName = 'LeadLoginDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvDateRangeLeadLoginBy: TcxGridDBColumn
        Caption = 'Lead Login By'
        DataBinding.FieldName = 'LeadLoginBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDateRangeLeadCompleteDate: TcxGridDBColumn
        Caption = 'Lead Complete Date'
        DataBinding.FieldName = 'LeadCompleteDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvDateRangeLeadCompleteBy: TcxGridDBColumn
        Caption = 'Lead Complete By'
        DataBinding.FieldName = 'LeadCompleteBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDateRangeBidPerLF: TcxGridDBColumn
        Caption = 'Bid Price / LF'
        DataBinding.FieldName = 'BidPerLF'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvDateRangeLead_Provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'Lead_Provider'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDateRangeLead_Category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'Lead_Category'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDateRangeLead_Source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'Lead_Source'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDateRangeLoggedInBy: TcxGridDBColumn
        Caption = 'Job # LogIn By'
        DataBinding.FieldName = 'LoggedInBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDateRangeLoggedIn: TcxGridDBColumn
        Caption = 'Job # LogIn Date'
        DataBinding.FieldName = 'LoggedIn'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvDateRangeContractorOpenClosed: TcxGridDBColumn
        Caption = 'Contr. Status Open / Closed'
        DataBinding.FieldName = 'ContractorOpenClosed'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDateRangeTimeInOpenClosed: TcxGridDBColumn
        Caption = 'Time In Open / Closed'
        DataBinding.FieldName = 'TimeInOpenClosed'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = tvDateRangeTimeInOpenClosedGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDateRangeContractorStatus: TcxGridDBColumn
        Caption = 'Calc. Contr. Status'
        DataBinding.FieldName = 'ContractorStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDateRangeTimeInStatus: TcxGridDBColumn
        Caption = 'Time In Status'
        DataBinding.FieldName = 'TimeInStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = tvDateRangeTimeInOpenClosedGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDateRangeContractorStage: TcxGridDBColumn
        Caption = 'Calc. Contr. Stage'
        DataBinding.FieldName = 'ContractorStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDateRangeTimeInStage: TcxGridDBColumn
        Caption = 'Time In Stage'
        DataBinding.FieldName = 'TimeInStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = tvDateRangeTimeInOpenClosedGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDateRangeAppSalesRep: TcxGridDBColumn
        Caption = 'App. Sales Rep'
        DataBinding.FieldName = 'AppSalesRep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDateRangeRequestApplianceBid: TcxGridDBColumn
        Caption = 'Appliance Bid Y/N'
        DataBinding.FieldName = 'RequestApplianceBid'
        DataBinding.IsNullValueType = True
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
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDateRangeNoApplianceBidReason: TcxGridDBColumn
        Caption = 'Appliance not Bid Reason'
        DataBinding.FieldName = 'NoApplianceBidReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDateRangeApplianceBidComment: TcxGridDBColumn
        Caption = 'Appliance not Bid Comment'
        DataBinding.FieldName = 'ApplianceBidComment'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDateRangeLoggedInDate: TcxGridDBColumn
        Caption = 'Appliance LoggIn Date'
        DataBinding.FieldName = 'LoggedIn_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvDateRangeApplianceStage: TcxGridDBColumn
        Caption = 'Appliance Stage'
        DataBinding.FieldName = 'ApplianceStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDateRangeApplianceStageDate: TcxGridDBColumn
        Caption = 'Appliance Stage Date'
        DataBinding.FieldName = 'ApplianceStageDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvDateRangeApplianceStageAmount: TcxGridDBColumn
        Caption = 'Appliance Stage Amount'
        DataBinding.FieldName = 'ApplianceStageAmount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvDateRangeBidSentDate: TcxGridDBColumn
        Caption = 'Appliance Bid Date'
        DataBinding.FieldName = 'BidSent_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvDateRangeBidSentAmount: TcxGridDBColumn
        Caption = 'Appliance Bid Amount'
        DataBinding.FieldName = 'BidSent_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvDateRangeSold_Date: TcxGridDBColumn
        Caption = 'Appliance Sold Date'
        DataBinding.FieldName = 'Sold_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvDateRangeSoldAmount: TcxGridDBColumn
        Caption = 'Appliance Sold Amount'
        DataBinding.FieldName = 'Sold_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvDateRangeFinalizedDate: TcxGridDBColumn
        Caption = 'Appliance Finalized Date'
        DataBinding.FieldName = 'Finalized_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvDateRangeFinalizedAmount: TcxGridDBColumn
        Caption = 'Appliance Finalized Amount'
        DataBinding.FieldName = 'Finalized_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvDateRangeLostBidDate: TcxGridDBColumn
        Caption = 'Appliance Lost Bid Date'
        DataBinding.FieldName = 'LostBid_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvDateRangeLostSaleDate: TcxGridDBColumn
        Caption = 'Appliance Lost Sales Date'
        DataBinding.FieldName = 'LostSale_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
    end
    object lvNewJobs: TcxGridLevel
      GridView = tvDateRange
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1088
    Height = 41
    Align = alTop
    TabOrder = 3
    ExplicitWidth = 1084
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
      Images = dmJobNumberLogInReport.imgList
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
        GridLink = grdNewJobs
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdNewJobs
      end
      object ToolButton2: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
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
        GridLink = grdNewJobs
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdNewJobs
      end
      object ToolButton3: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 319
        Top = 0
        Hint = 'Export To Excel...'
        Caption = 'btnExport'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportClick
      end
      object btnDateRange: TToolButton
        Left = 360
        Top = 0
        Caption = 'btnDateRange'
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 432
      Top = 7
      Caption = 'Start Date: 1/1/2008 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 408
    Top = 246
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 408
    Top = 296
  end
  inherited tmrCheckUpdate: TTimer
    Left = 408
    Top = 196
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 92
    Top = 136
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 408
    Top = 346
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdNewJobs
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
        '[Date & Time Printed][Page #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'New Job Records Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportTitle.Font.Charset = DEFAULT_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -16
      ReportTitle.Font.Name = 'Times New Roman'
      ReportTitle.Font.Style = [fsBold]
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdNewJobs
    PopupMenus = <>
    Left = 408
    Top = 396
  end
  object SaveDialog1: TSaveDialog
    Left = 408
    Top = 146
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 664
    Top = 304
  end
  object qryNewJobRecords: TADODataSet
    Connection = dmJobNumberLogInReport.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10'SELECT '#13#10#9'JD.ID As JobID'#13#10#9',JD.JobNum '#13#10#9',JD.Par' +
      't '#13#10#9',JD.Sales_Class '#13#10#9',JD.ContractorID'#13#10#9',C.Name AS Contractor' +
      #13#10#9',BT.Description AS BusinessType'#13#10#9',JD.Job_Name '#13#10#9',JD.Job_Loc' +
      'ation AS City '#13#10#9',JD.Sales_Initial '#13#10#9',JD.Site_Ready_Date '#13#10#9',JD' +
      '.Department '#13#10#9',JD.Finalized_Sales '#13#10#9',JD.ArchitectID'#13#10#9',AC.Name' +
      ' AS Architect'#13#10#9',JD.DesignerID'#13#10#9',DC.Name AS Designer'#13#10#9',CTL.Bid' +
      'Type '#13#10#9',CTL.StreetAdress '#13#10#9',CTL.Street_Num '#13#10#9',CTL.Street_Name' +
      ' '#13#10#9',CTL.Team '#13#10#9',CTL.BidLogType '#13#10#9',CTL.LFBid '#13#10#9',CTL.BidSubmit' +
      'ted '#13#10#9',CTL.BidAmount '#13#10#9',CTL.Number_of_Units '#13#10#9',CTL.Lead_Provi' +
      'der'#13#10#9',CTL.Lead_Source'#13#10#9',CTL.LoggedInBy '#13#10#9',CTL.loggedin'#13#10#9',CTL' +
      '.LeadCompleteBy'#13#10#9',CTL.LeadCompleteDate'#13#10#9',CTL.LeadLoginBy'#13#10#9',CT' +
      'L.LeadLoginDate'#13#10#9',COALESCE(CTL.bidamount / NULLIF(CTL.LFbid, 0)' +
      ', 0) AS BidPerLF'#13#10#9',CONVERT(VARCHAR(10),CTL.LoggedIn,120) As Log' +
      'gedIn '#13#10#9',FL.NextFollowupDate '#13#10#9',LC.Name AS Lead_Category'#13#10#9',CS' +
      '.FirstBidDate'#13#10#9',CS.LastBidDate'#13#10#9',CS.FirstFinalizedDate'#13#10#9',CS.L' +
      'astFinalizedDate'#13#10#9',CS.CustomerStatus'#13#10#9',CS.ContractorOpenClosed' +
      #13#10#9',CS.ContractorStatus'#13#10#9',CS.Last_Edit_Date'#13#10#9',ROUND(ISNULL(DAT' +
      'EDIFF(DD, C.LogInDate, CTL.LoggedIn), 0) / 365.0, 1, 1) AS Since' +
      'LogInDate'#13#10#9',ROUND(ISNULL(DATEDIFF(DD, CS.FirstBidDate, CTL.Logg' +
      'edIn), 0) / 365.0, 1, 1) AS SinceFirstBid'#13#10#9',ROUND(ISNULL(DATEDI' +
      'FF(DD, CS.LastBidDate, CTL.LoggedIn), 0) / 365.0, 1, 1) AS Since' +
      'LastBid'#13#10#9',ROUND(ISNULL(DATEDIFF(DD, CS.FirstFinalizedDate, CTL.' +
      'LoggedIn), 0) / 365.0, 1, 1) AS SinceFirstFinalized'#13#10#9',ROUND(ISN' +
      'ULL(DATEDIFF(DD, CS.LastFinalizedDate, CTL.LoggedIn), 0) / 365.0' +
      ', 1, 1) AS SinceLastFinalized'#13#10#9',ROUND(DATEDIFF(DD, CASE WHEN CH' +
      'ARINDEX('#39'closed'#39', CS.ContractorStatus) > 0 THEN CS.Last_Edit_Dat' +
      'e ELSE C.LogInDate END, CTL.LoggedIn) / 365.0, 1, 1) AS TimeInOp' +
      'enClosed'#13#10#9',ROUND(DATEDIFF(DD, CASE WHEN CS.FirstFinalizedDate I' +
      'S NULL THEN C.LogInDate ELSE CS.FirstFinalizedDate END, CTL.Logg' +
      'edIn) / 365.0, 1, 1) AS TimeInStatus'#13#10#9',ROUND(ISNULL(DATEDIFF(DD' +
      ', C.LogInDate, CTL.LoggedIn), 0) / 365.0, 1, 1) AS SinceLogInDat' +
      'e'#13#10#9',ROUND(ISNULL(DATEDIFF(DD, CS.FirstBidDate, CTL.LoggedIn), 0' +
      ') / 365.0, 1, 1) AS SinceFirstBid'#13#10#9',ROUND(ISNULL(DATEDIFF(DD, C' +
      'S.LastBidDate, CTL.LoggedIn), 0) / 365.0, 1, 1) AS SinceLastBid'#13 +
      #10#9',ROUND(ISNULL(DATEDIFF(DD, CS.FirstFinalizedDate, CTL.LoggedIn' +
      '), 0) / 365.0, 1, 1) AS SinceFirstFinalized'#13#10#9',ROUND(ISNULL(DATE' +
      'DIFF(DD, CS.LastFinalizedDate, CTL.LoggedIn), 0) / 365.0, 1, 1) ' +
      'AS SinceLastFinalized'#13#10#9',ROUND(DATEDIFF(DD, CASE WHEN CHARINDEX(' +
      #39'closed'#39', CS.ContractorStatus) > 0 THEN CS.Last_Edit_Date ELSE C' +
      '.LogInDate END, CTL.LoggedIn) / 365.0, 1, 1) AS TimeInOpenClosed' +
      #13#10#9',ROUND(DATEDIFF(DD, CASE WHEN CS.FirstFinalizedDate IS NULL T' +
      'HEN C.LogInDate ELSE CS.FirstFinalizedDate END, CTL.LoggedIn) / ' +
      '365.0, 1, 1) AS TimeInStatus'#13#10#9',CASE '#13#10#9#9'WHEN ROUND(((DATEDIFF(D' +
      'D, CS.FirstFinalizedDate, CTL.LoggedIn)) / 365.0), 1, 1) < 1 THE' +
      'N ROUND(((ISNULL(DATEDIFF(DD, CS.FirstFinalizedDate, CTL.LoggedI' +
      'n), 0)) / 365.0), 1, 1)'#13#10#9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastFina' +
      'lizedDate, CTL.LoggedIn)) / 365.0), 1, 1) BETWEEN 0 AND 3 THEN R' +
      'OUND(((ISNULL(DATEDIFF(DD, CS.LastFinalizedDate, CTL.LoggedIn), ' +
      '0)) / 365.0), 1, 1)'#13#10#9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastFinalize' +
      'dDate, CTL.LoggedIn)) / 365.0), 1, 1) > 3 THEN ROUND(((ISNULL(DA' +
      'TEDIFF(DD, CS.LastFinalizedDate, CTL.LoggedIn), 0)) / 365.0), 1,' +
      ' 1)'#13#10#9#9'WHEN ROUND(((DATEDIFF(DD, CS.FirstBidDate, CTL.LoggedIn))' +
      ' / 365.0), 1, 1) < 1 THEN ROUND(((ISNULL(DATEDIFF(DD, CS.LastBid' +
      'Date, CTL.LoggedIn), 0)) / 365.0), 1, 1)'#13#10#9#9'WHEN ROUND(((DATEDIF' +
      'F(DD, CS.LastBidDate, CTL.LoggedIn)) / 365.0), 1, 1) BETWEEN 0 A' +
      'ND 3 THEN ROUND(((ISNULL(DATEDIFF(DD, CS.LastBidDate, CTL.Logged' +
      'In), 0)) / 365.0), 1, 1)'#13#10#9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastBid' +
      'Date, CTL.LoggedIn)) / 365.0), 1, 1) > 3 THEN ROUND(((ISNULL(DAT' +
      'EDIFF(DD, CS.LastBidDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'#13#10#9#9 +
      'WHEN CS.FirstBidDate IS NULL THEN ROUND(((ISNULL(DATEDIFF(DD, C.' +
      'LogInDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'#13#10#9#9'END AS TimeInSt' +
      'age'#13#10#9',CASE '#13#10#9#9'WHEN ROUND(((DATEDIFF(DD, CS.FirstFinalizedDate,' +
      ' CTL.LoggedIn)) / 365.0), 1, 1) < 1 THEN ROUND(((ISNULL(DATEDIFF' +
      '(DD, CS.FirstFinalizedDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'#13#10 +
      #9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastFinalizedDate, CTL.LoggedIn))' +
      ' / 365.0), 1, 1) BETWEEN 0 AND 3 THEN ROUND(((ISNULL(DATEDIFF(DD' +
      ', CS.LastFinalizedDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'#13#10#9#9'WH' +
      'EN ROUND(((DATEDIFF(DD, CS.LastFinalizedDate, CTL.LoggedIn)) / 3' +
      '65.0), 1, 1) > 3 THEN ROUND(((ISNULL(DATEDIFF(DD, CS.LastFinaliz' +
      'edDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'#13#10#9#9'WHEN ROUND(((DATED' +
      'IFF(DD, CS.FirstBidDate, CTL.LoggedIn)) / 365.0), 1, 1) < 1 THEN' +
      ' ROUND(((ISNULL(DATEDIFF(DD, CS.FirstBidDate, CTL.LoggedIn), 0))' +
      ' / 365.0), 1, 1)'#13#10#9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastBidDate, CT' +
      'L.LoggedIn)) / 365.0), 1, 1) BETWEEN 0 AND 3 THEN ROUND(((ISNULL' +
      '(DATEDIFF(DD, CS.LastBidDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)' +
      #13#10#9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastBidDate, CTL.LoggedIn)) / 3' +
      '65.0), 1, 1) > 3 THEN ROUND(((ISNULL(DATEDIFF(DD, CS.LastBidDate' +
      ', CTL.LoggedIn), 0)) / 365.0), 1, 1)'#13#10#9#9'WHEN CS.FirstBidDate IS ' +
      'NULL THEN ROUND(((ISNULL(DATEDIFF(DD, C.LogInDate, CTL.LoggedIn)' +
      ', 0)) / 365.0), 1, 1)'#13#10#9#9'END AS ContractorStageDate'#13#10#9',CASE '#13#10#9#9 +
      'WHEN ROUND(((DATEDIFF(DD, CS.FirstFinalizedDate, CTL.LoggedIn)) ' +
      '/ 365.0), 1, 1) < 1 THEN '#39'New'#39#13#10#9#9'WHEN ROUND(((DATEDIFF(DD, CS.L' +
      'astFinalizedDate, CTL.LoggedIn)) / 365.0), 1, 1) BETWEEN 0 AND 3' +
      ' THEN '#39'Active'#39#13#10#9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastFinalizedDate' +
      ', CTL.LoggedIn)) / 365.0), 1, 1) > 3 THEN '#39'InActive'#39#13#10#9#9'WHEN ROU' +
      'ND(((DATEDIFF(DD, CS.FirstBidDate, CTL.LoggedIn)) / 365.0), 1, 1' +
      ') < 1 THEN '#39'New'#39#13#10#9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastBidDate, CT' +
      'L.LoggedIn)) / 365.0), 1, 1) BETWEEN 0 AND 3 THEN '#39'Active'#39#13#10#9#9'WH' +
      'EN ROUND(((DATEDIFF(DD, CS.LastBidDate, CTL.LoggedIn)) / 365.0),' +
      ' 1, 1) > 3 THEN '#39'InActive'#39#13#10#9#9'WHEN CS.FirstBidDate IS NULL THEN ' +
      #39'Qualifying'#39#13#10#9#9'END AS ContractorStage'#13#10#9',AJ.SalesRep AS AppSale' +
      'sRep'#13#10#9',PLB.RequestApplianceBid'#13#10#9',NAR.NoApplianceBidReason'#13#10#9',P' +
      'LB.ApplianceBidComment'#13#10#9',AJ.LoggedIn_Date'#13#10#9',AST.ApplianceStage' +
      #13#10#9',AST.ApplianceStageDate'#13#10#9',AST.ApplianceStageAmount'#13#10#9',AJ.Bid' +
      'Sent_Date'#13#10#9',AJ.BidSent_Amount'#13#10#9',AJ.Sold_Date'#13#10#9',AJ.Sold_Amount' +
      #13#10#9',AJ.Finalized_Date'#13#10#9',AJ.Finalized_Amount'#13#10#9',AJ.LostBid_Date'#13 +
      #10#9',AJ.LostSale_Date'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteamlo' +
      'g CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN Lead_Categories LC' +
      ' ON LC.CatID = CTL.Lead_Category'#13#10#9'LEFT OUTER JOIN Lead_Types LT' +
      ' ON LT.TypeID = LC.TypeID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID' +
      ' = JD.ContractorID'#13#10#9'LEFT OUTER JOIN Contractor AC ON AC.ID = JD' +
      '.ArchitectID'#13#10#9'LEFT OUTER JOIN Contractor DC ON DC.ID = JD.Desig' +
      'nerID'#13#10#9'LEFT OUTER JOIN BusinessType BT ON BT.ID = C.BusinessTyp' +
      'eID'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT ID'#13#10#9#9#9',ContractorID'#13#10#9#9#9',Next' +
      'FollowUp AS NextFollowupDate'#13#10#9#9'FROM dbo.Leads_FollowUP AS LF1'#13#10 +
      #9#9'WHERE ('#13#10#9#9#9#9'ID = ('#13#10#9#9#9#9#9'SELECT MAX(ID) AS MaxLogged'#13#10#9#9#9#9#9'FR' +
      'OM dbo.Leads_FollowUP AS LF2'#13#10#9#9#9#9#9'WHERE (LF1.ContractorID = Con' +
      'tractorID)'#13#10#9#9#9#9#9#9'AND (FollowUpSource IN ('#39'Cab'#39'))'#13#10#9#9#9#9#9#9'AND (Ne' +
      'xtFollowUp IS NOT NULL)'#13#10#9#9#9#9#9'GROUP BY ContractorID'#13#10#9#9#9#9#9')'#13#10#9#9#9 +
      #9')'#13#10#9#9') AS FL ON JD.ContractorID = FL.ContractorID'#13#10#13#10#9'INNER JOI' +
      'N '#13#10#9#9'(SELECT C.ID AS ContractorID'#13#10#9#9#9',S.FirstBidDate'#13#10#9#9#9',S.La' +
      'stBidDate'#13#10#9#9#9',S.FirstFinalizedDate'#13#10#9#9#9',S.LastFinalizedDate'#13#10#9#9 +
      #9',S.CustomerStatus'#13#10#9#9#9',OC.Status AS ContractorOpenClosed'#13#10#9#9#9',C' +
      'ASE '#13#10#9#9#9#9'WHEN (S.ContractorID IS NULL) AND (CHARINDEX('#39'closed'#39',' +
      ' OC.Status) > 0) THEN '#39'Closed Prospect'#39#13#10#9#9#9#9'WHEN (S.ContractorI' +
      'D IS NULL) THEN '#39'Prospect'#39#13#10#9#9#9#9'WHEN CHARINDEX('#39'closed'#39', OC.Stat' +
      'us) > 0 THEN '#39'Closed '#39' + S.CustomerStatus'#13#10#9#9#9#9'WHEN LastFinalize' +
      'dDate IS NULL THEN '#39'Prospect'#39#13#10#9#9#9#9'ELSE '#39'Customer'#39#13#10#9#9#9#9'END AS C' +
      'ontractorStatus'#13#10#9#9#9',HIS.Last_Edit_Date'#13#10#9#9'FROM dbo.Contractor A' +
      'S C'#13#10#9#9'LEFT OUTER JOIN ('#13#10#9#9#9'SELECT JD.ContractorID'#13#10#9#9#9#9',COUNT(' +
      '*) AS JobCount'#13#10#9#9#9#9',MIN(CTL.bidsubmitted) AS FirstBidDate'#13#10#9#9#9#9 +
      ',MAX(CTL.bidsubmitted) AS LastBidDate'#13#10#9#9#9#9',MIN(JD.Finalized_Sal' +
      'es) AS FirstFinalizedDate'#13#10#9#9#9#9',MAX(JD.Finalized_Sales) AS LastF' +
      'inalizedDate'#13#10#9#9#9#9',CASE WHEN MAX(JD.Finalized_Sales) IS NULL THE' +
      'N '#39'Prospect'#39' ELSE '#39'Customer'#39' END AS CustomerStatus'#13#10#9#9#9'FROM dbo.' +
      'PCJobData AS JD'#13#10#9#9#9'INNER JOIN dbo.customteamlog AS CTL ON CTL.j' +
      'obnum = JD.ID'#13#10#9#9#9'GROUP BY JD.ContractorID'#13#10#9#9#9') AS S ON S.Contr' +
      'actorID = C.ID'#13#10#9#9'LEFT OUTER JOIN ('#13#10#9#9#9'SELECT ExternalID'#13#10#9#9#9#9',' +
      'Last_Edit_Date'#13#10#9#9#9'FROM dbo.ContractorStatusStageHistory AS CSSH' +
      '1'#13#10#9#9#9'WHERE ('#13#10#9#9#9#9#9'Last_Edit_Date = ('#13#10#9#9#9#9#9#9'SELECT MAX(Last_Ed' +
      'it_Date) AS Expr1'#13#10#9#9#9#9#9#9'FROM dbo.ContractorStatusStageHistory A' +
      'S CSSH2'#13#10#9#9#9#9#9#9'WHERE (CSSH1.ExternalID = ExternalID)'#13#10#9#9#9#9#9#9'GROU' +
      'P BY ExternalID'#13#10#9#9#9#9#9#9')'#13#10#9#9#9#9#9')'#13#10#9#9#9') AS HIS ON C.ID = HIS.Exte' +
      'rnalID'#13#10#9#9'LEFT OUTER JOIN ContractorOpenClosedReason OC ON OC.ID' +
      ' = C.OpenClosedID'#13#10#9#9') CS ON CS.ContractorID = JD.ContractorID'#13#10 +
      #9'LEFT OUTER JOIN Appliance_Jobs AJ ON AJ.JobID = JD.ID'#13#10#9'LEFT OU' +
      'TER JOIN vApplianceStage AST ON AST.ID = AJ.ID'#13#10#9'LEFT OUTER JOIN' +
      ' ProductLineBids PLB ON PLB.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN NoAp' +
      'plianceBidReasons NAR ON NAR.ID = PLB.NoApplianceBidReasonID'#13#10'WH' +
      'ERE CTL.LoggedIn BETWEEN @STARTDATE AND @ENDDATE'#13#10
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44669d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 44673d
      end>
    Left = 176
    Top = 296
  end
  object dsNewJobRecords: TDataSource
    DataSet = qryNewJobRecords
    Left = 176
    Top = 360
  end
end
