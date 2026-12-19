inherited frmQualifiedLeadReport: TfrmQualifiedLeadReport
  Left = 2197
  Top = 133
  Caption = 'Qualified Lead Report'
  ClientHeight = 756
  ClientWidth = 1088
  Position = poMainFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1106
  ExplicitHeight = 797
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 737
    Width = 1088
    ExplicitTop = 737
    ExplicitWidth = 1088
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
    ClientRectBottom = 24
    ClientRectRight = 1088
    ClientRectTop = 24
  end
  object grdQualifiedLeads: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1088
    Height = 672
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvQualifiedLeads: TcxGridDBTableView
      OnDblClick = tvQualifiedLeadsDblClick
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
      OnEditing = tvNewJobsEditing
      DataController.DataSource = dsQualifiedLeads
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvQualifiedLeadsJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvQualifiedLeadsLFBid
        end
        item
          Format = '$,0;(-,0)'
          Kind = skSum
          Position = spFooter
          Column = tvQualifiedLeadsBidAmount
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvQualifiedLeadsBidPerLF
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvQualifiedLeadsJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvQualifiedLeadsLFBid
        end
        item
          Format = '$,0;(-$,0)'
          Kind = skSum
          Column = tvQualifiedLeadsBidAmount
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvQualifiedLeadsBidPerLF
        end>
      DataController.Summary.OnAfterSummary = tvQualifiedLeadsDataControllerSummaryAfterSummary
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
      Styles.ContentOdd = dmQualifiedLeadReport.styOddRow
      OnCustomDrawColumnHeader = tvNewJobsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvNewJobsCustomDrawGroupCell
      object tvQualifiedLeadsJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvQualifiedLeadsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 51
      end
      object tvQualifiedLeadsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 43
      end
      object tvQualifiedLeadsSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object tvQualifiedLeadsBidType: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'BidType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvQualifiedLeadsBusinessType: TcxGridDBColumn
        Caption = 'Business Type'
        DataBinding.FieldName = 'BusinessType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvQualifiedLeadsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvQualifiedLeadsArchitect: TcxGridDBColumn
        DataBinding.FieldName = 'Architect'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvQualifiedLeadsDesigner: TcxGridDBColumn
        DataBinding.FieldName = 'Designer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvQualifiedLeadsOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvQualifiedLeadsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvQualifiedLeadsStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvQualifiedLeadsStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvQualifiedLeadsCity: TcxGridDBColumn
        DataBinding.FieldName = 'City'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvQualifiedLeadsDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvQualifiedLeadsTeam: TcxGridDBColumn
        DataBinding.FieldName = 'Team'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvQualifiedLeadsSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvQualifiedLeadsSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvQualifiedLeadsNextFollowupDate: TcxGridDBColumn
        Caption = 'Next Followup Date'
        DataBinding.FieldName = 'NextFollowupDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvQualifiedLeadsBidLogType: TcxGridDBColumn
        Caption = 'Bid Type'
        DataBinding.FieldName = 'BidLogType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvQualifiedLeadsBidDate: TcxGridDBColumn
        Caption = 'Bid Date'
        DataBinding.FieldName = 'BidSubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvQualifiedLeadsBidAmount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'BidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 88
      end
      object tvQualifiedLeadsNumber_of_Units: TcxGridDBColumn
        Caption = '# Units'
        DataBinding.FieldName = 'Number_of_Units'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object tvQualifiedLeadsLeadLoginBy: TcxGridDBColumn
        Caption = 'Lead Login By'
        DataBinding.FieldName = 'LeadLoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvQualifiedLeadsLeadLoginDate: TcxGridDBColumn
        Caption = 'Lead Login Date'
        DataBinding.FieldName = 'LeadLoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsLeadCompleteBy: TcxGridDBColumn
        Caption = 'Lead Complete By'
        DataBinding.FieldName = 'LeadCompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvQualifiedLeadsLeadCompleteDate: TcxGridDBColumn
        Caption = 'Lead Complete Date'
        DataBinding.FieldName = 'LeadCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsLFBid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFBid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvQualifiedLeadsBidPerLF: TcxGridDBColumn
        Caption = 'Bid Price / LF'
        DataBinding.FieldName = 'BidPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvQualifiedLeadsLead_Provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'Lead_Provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvQualifiedLeadsLeadType: TcxGridDBColumn
        Caption = 'Lead Type'
        DataBinding.FieldName = 'Lead_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvQualifiedLeadsLead_Category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'Lead_Category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvQualifiedLeadsLead_Source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'Lead_Source'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvQualifiedLeadsLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvQualifiedLeadsLoggedIn: TcxGridDBColumn
        Caption = 'Date Logged In'
        DataBinding.FieldName = 'LoggedIn'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvQualifiedLeadsContractorOpenClosed: TcxGridDBColumn
        Caption = 'Contr. Status Open / Closed'
        DataBinding.FieldName = 'ContractorOpenClosed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvQualifiedLeadsTimeInOpenClosed: TcxGridDBColumn
        Caption = 'Time In Open / Closed'
        DataBinding.FieldName = 'TimeInOpenClosed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = tvQualifiedLeadsTimeInOpenClosedGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvQualifiedLeadsContractorStatus: TcxGridDBColumn
        Caption = 'Calc. Contr. Status'
        DataBinding.FieldName = 'ContractorStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvQualifiedLeadsTimeInStatus: TcxGridDBColumn
        Caption = 'Time In Status'
        DataBinding.FieldName = 'TimeInStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = tvQualifiedLeadsTimeInOpenClosedGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvQualifiedLeadsContractorStage: TcxGridDBColumn
        Caption = 'Calc. Contr. Stage'
        DataBinding.FieldName = 'ContractorStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvQualifiedLeadsTimeInStage: TcxGridDBColumn
        Caption = 'Time In Stage'
        DataBinding.FieldName = 'TimeInStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = tvQualifiedLeadsTimeInOpenClosedGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvQualifiedLeadsAppSalesRep: TcxGridDBColumn
        Caption = 'App. Sales Rep'
        DataBinding.FieldName = 'AppSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvQualifiedLeadsRequestApplianceBid: TcxGridDBColumn
        Caption = 'Appliance Bid Y/N'
        DataBinding.FieldName = 'RequestApplianceBid'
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
        Width = 55
      end
      object tvQualifiedLeadsNoApplianceBidReason: TcxGridDBColumn
        Caption = 'Appliance not Bid Reason'
        DataBinding.FieldName = 'NoApplianceBidReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvQualifiedLeadsApplianceBidComment: TcxGridDBColumn
        Caption = 'Appliance not Bid Comments'
        DataBinding.FieldName = 'ApplianceBidComment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvQualifiedLeadsLoggedInDate: TcxGridDBColumn
        Caption = 'Appliance LogIn Date'
        DataBinding.FieldName = 'LoggedIn_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsApplianceStage: TcxGridDBColumn
        Caption = 'Appliance Stage'
        DataBinding.FieldName = 'ApplianceStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvQualifiedLeadsApplianceStageDate: TcxGridDBColumn
        Caption = 'Appliance Stage Date'
        DataBinding.FieldName = 'ApplianceStageDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsApplianceStageAmount: TcxGridDBColumn
        Caption = 'Appliance Stage Amount'
        DataBinding.FieldName = 'ApplianceStageAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvQualifiedLeadsBidSentDate: TcxGridDBColumn
        Caption = 'Appliance Bid Date'
        DataBinding.FieldName = 'BidSent_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsBidSentAmount: TcxGridDBColumn
        Caption = 'Appliance Bid Amount'
        DataBinding.FieldName = 'BidSent_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvQualifiedLeadsSoldDate: TcxGridDBColumn
        Caption = 'Appliance Sold Date'
        DataBinding.FieldName = 'Sold_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsSoldAmount: TcxGridDBColumn
        Caption = 'Appliance Sold Amount'
        DataBinding.FieldName = 'Sold_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvQualifiedLeadsFinalizedDate: TcxGridDBColumn
        Caption = 'Appliance Finalized Date'
        DataBinding.FieldName = 'Finalized_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsFinalizedAmount: TcxGridDBColumn
        Caption = 'Appliance Finalized Amount'
        DataBinding.FieldName = 'Finalized_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvQualifiedLeadsLostBidDate: TcxGridDBColumn
        Caption = 'Appliance Lost Bid Date'
        DataBinding.FieldName = 'LostBid_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsLostSaleDate: TcxGridDBColumn
        Caption = 'Appliance Lost Sales Date'
        DataBinding.FieldName = 'LostSale_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsSSSalesRep: TcxGridDBColumn
        Caption = 'SS. Sales Rep'
        DataBinding.FieldName = 'SSSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvQualifiedLeadsRequestCounterTopBid: TcxGridDBColumn
        Caption = 'Solid Surface Bid Y/N'
        DataBinding.FieldName = 'RequestCounterTopBid'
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
        Width = 55
      end
      object tvQualifiedLeadsNoCounterTopBidReason: TcxGridDBColumn
        Caption = 'Solid Surface not Bid Reason'
        DataBinding.FieldName = 'NoCounterTopBidReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvQualifiedLeadsCounterTopBidComment: TcxGridDBColumn
        Caption = 'Solid Surface not Bid Comments'
        DataBinding.FieldName = 'CounterTopBidComment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvQualifiedLeadsSSLoggedInDate: TcxGridDBColumn
        Caption = 'Solid Surface LogIn Date'
        DataBinding.FieldName = 'SSLoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsCounterTopStage: TcxGridDBColumn
        Caption = 'Solid Surface Stage'
        DataBinding.FieldName = 'CounterTopStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvQualifiedLeadsCounterTopStageDate: TcxGridDBColumn
        Caption = 'Solid Surface Stage Date'
        DataBinding.FieldName = 'CounterTopStageDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsCounterTopStageAmount: TcxGridDBColumn
        Caption = 'Solid Surface Stage Amount'
        DataBinding.FieldName = 'CounterTopStageAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvQualifiedLeadsSSBidSentDate: TcxGridDBColumn
        Caption = 'Solid Surface Bid Date'
        DataBinding.FieldName = 'SSBidSentDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsSSBidSentAmount: TcxGridDBColumn
        Caption = 'Solid Surface Bid Amount'
        DataBinding.FieldName = 'SSBidSentAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvQualifiedLeadsSSSoldDate: TcxGridDBColumn
        Caption = 'Solid Surface Sold Date'
        DataBinding.FieldName = 'SSSoldDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsSSSoldAmount: TcxGridDBColumn
        Caption = 'Solid Surface Sold Amount'
        DataBinding.FieldName = 'SSSoldAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvQualifiedLeadsSSFinalizedDate: TcxGridDBColumn
        Caption = 'Solid Surface Finalized Date'
        DataBinding.FieldName = 'SSFinalizedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsSSFinalizedAmount: TcxGridDBColumn
        Caption = 'Solid Surface Finalized Amount'
        DataBinding.FieldName = 'SSFinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvQualifiedLeadsSSLostBidDate: TcxGridDBColumn
        Caption = 'Solid Surface Lost Bid Date'
        DataBinding.FieldName = 'SSLostBidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvQualifiedLeadsSSLostSaleDate: TcxGridDBColumn
        Caption = 'Solid Surface Lost Sales Date'
        DataBinding.FieldName = 'SSLostSaleDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
    end
    object lvQualifiedLeads: TcxGridLevel
      GridView = tvQualifiedLeads
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1088
    Height = 41
    Align = alTop
    TabOrder = 3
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
      Images = dmQualifiedLeadReport.imgList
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
        GridLink = grdQualifiedLeads
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdQualifiedLeads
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
        GridLink = grdQualifiedLeads
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdQualifiedLeads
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
      TabOrder = 1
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
      Component = grdQualifiedLeads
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
    Grid = grdQualifiedLeads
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
  object dsQualifiedLeads: TDataSource
    DataSet = qryQualifiedLeads
    Left = 176
    Top = 360
  end
  object qryQualifiedLeads: TFDQuery
    Connection = dmQualifiedLeadReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'SELECT '
      #9'JD.ID As JobID'
      #9',JD.JobNum '
      #9',JD.Part '
      #9',JD.Sales_Class '
      #9',JD.ContractorID'
      #9',C.Name AS Contractor'
      #9',BT.Description AS BusinessType'
      #9',JD.Job_Name '
      #9',JD.Job_Location AS City '
      #9',JD.Sales_Initial '
      #9',JD.Site_Ready_Date '
      #9',JD.Department '
      #9',JD.Finalized_Sales '
      #9',JD.ArchitectID'
      #9',AC.Name AS Architect'
      #9',JD.DesignerID'
      #9',DC.Name AS Designer'
      #9',CTL.BidType '
      #9',CTL.StreetAdress '
      #9',CTL.Street_Num '
      #9',CTL.Street_Name '
      #9',CTL.Team '
      #9',CTL.BidLogType '
      #9',CTL.LFBid '
      #9',CTL.BidSubmitted '
      #9',CTL.BidAmount '
      #9',CTL.Number_of_Units '
      #9',LT.Name AS Lead_Type'
      #9',CTL.Lead_Provider'
      #9',CTL.Lead_Source'
      #9',CTL.LoggedInBy '
      #9',CTL.LoggedIn'
      #9',CTL.LeadLoginBy'
      #9',CTL.LeadLoginDate'
      #9',CTL.LeadCompleteBy'
      #9',CTL.LeadCompleteDate'
      #9',COALESCE(CTL.bidamount / NULLIF(CTL.LFbid, 0), 0) AS BidPerLF'
      #9',FL.NextFollowupDate '
      #9',LC.Name AS Lead_Category'
      #9',CS.FirstBidDate'
      #9',CS.LastBidDate'
      #9',CS.FirstFinalizedDate'
      #9',CS.LastFinalizedDate'
      #9',CS.CustomerStatus'
      #9',CS.ContractorOpenClosed'
      #9',CS.ContractorStatus'
      #9',CS.Last_Edit_Date'
      
        #9',ROUND(ISNULL(DATEDIFF(DD, C.LogInDate, CTL.LoggedIn), 0) / 365' +
        '.0, 1, 1) AS SinceLogInDate'
      
        #9',ROUND(ISNULL(DATEDIFF(DD, CS.FirstBidDate, CTL.LoggedIn), 0) /' +
        ' 365.0, 1, 1) AS SinceFirstBid'
      
        #9',ROUND(ISNULL(DATEDIFF(DD, CS.LastBidDate, CTL.LoggedIn), 0) / ' +
        '365.0, 1, 1) AS SinceLastBid'
      
        #9',ROUND(ISNULL(DATEDIFF(DD, CS.FirstFinalizedDate, CTL.LoggedIn)' +
        ', 0) / 365.0, 1, 1) AS SinceFirstFinalized'
      
        #9',ROUND(ISNULL(DATEDIFF(DD, CS.LastFinalizedDate, CTL.LoggedIn),' +
        ' 0) / 365.0, 1, 1) AS SinceLastFinalized'
      
        #9',ROUND(DATEDIFF(DD, CASE WHEN CHARINDEX('#39'closed'#39', CS.Contractor' +
        'Status) > 0 THEN CS.Last_Edit_Date ELSE C.LogInDate END, CTL.Log' +
        'gedIn) / 365.0, 1, 1) AS TimeInOpenClosed'
      
        #9',ROUND(DATEDIFF(DD, CASE WHEN CS.FirstFinalizedDate IS NULL THE' +
        'N C.LogInDate ELSE CS.FirstFinalizedDate END, CTL.LoggedIn) / 36' +
        '5.0, 1, 1) AS TimeInStatus'
      
        #9',ROUND(ISNULL(DATEDIFF(DD, C.LogInDate, CTL.LoggedIn), 0) / 365' +
        '.0, 1, 1) AS SinceLogInDate'
      
        #9',ROUND(ISNULL(DATEDIFF(DD, CS.FirstBidDate, CTL.LoggedIn), 0) /' +
        ' 365.0, 1, 1) AS SinceFirstBid'
      
        #9',ROUND(ISNULL(DATEDIFF(DD, CS.LastBidDate, CTL.LoggedIn), 0) / ' +
        '365.0, 1, 1) AS SinceLastBid'
      
        #9',ROUND(ISNULL(DATEDIFF(DD, CS.FirstFinalizedDate, CTL.LoggedIn)' +
        ', 0) / 365.0, 1, 1) AS SinceFirstFinalized'
      
        #9',ROUND(ISNULL(DATEDIFF(DD, CS.LastFinalizedDate, CTL.LoggedIn),' +
        ' 0) / 365.0, 1, 1) AS SinceLastFinalized'
      
        #9',ROUND(DATEDIFF(DD, CASE WHEN CHARINDEX('#39'closed'#39', CS.Contractor' +
        'Status) > 0 THEN CS.Last_Edit_Date ELSE C.LogInDate END, CTL.Log' +
        'gedIn) / 365.0, 1, 1) AS TimeInOpenClosed'
      
        #9',ROUND(DATEDIFF(DD, CASE WHEN CS.FirstFinalizedDate IS NULL THE' +
        'N C.LogInDate ELSE CS.FirstFinalizedDate END, CTL.LoggedIn) / 36' +
        '5.0, 1, 1) AS TimeInStatus'
      #9',CASE '
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.FirstFinalizedDate, CTL.LoggedIn)' +
        ') / 365.0), 1, 1) < 1 THEN ROUND(((ISNULL(DATEDIFF(DD, CS.FirstF' +
        'inalizedDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastFinalizedDate, CTL.LoggedIn))' +
        ' / 365.0), 1, 1) BETWEEN 0 AND 3 THEN ROUND(((ISNULL(DATEDIFF(DD' +
        ', CS.LastFinalizedDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastFinalizedDate, CTL.LoggedIn))' +
        ' / 365.0), 1, 1) > 3 THEN ROUND(((ISNULL(DATEDIFF(DD, CS.LastFin' +
        'alizedDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.FirstBidDate, CTL.LoggedIn)) / 36' +
        '5.0), 1, 1) < 1 THEN ROUND(((ISNULL(DATEDIFF(DD, CS.LastBidDate,' +
        ' CTL.LoggedIn), 0)) / 365.0), 1, 1)'
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastBidDate, CTL.LoggedIn)) / 365' +
        '.0), 1, 1) BETWEEN 0 AND 3 THEN ROUND(((ISNULL(DATEDIFF(DD, CS.L' +
        'astBidDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastBidDate, CTL.LoggedIn)) / 365' +
        '.0), 1, 1) > 3 THEN ROUND(((ISNULL(DATEDIFF(DD, CS.LastBidDate, ' +
        'CTL.LoggedIn), 0)) / 365.0), 1, 1)'
      
        #9#9'WHEN CS.FirstBidDate IS NULL THEN ROUND(((ISNULL(DATEDIFF(DD, ' +
        'C.LogInDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'
      #9#9'END AS TimeInStage'
      #9',CASE '
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.FirstFinalizedDate, CTL.LoggedIn)' +
        ') / 365.0), 1, 1) < 1 THEN ROUND(((ISNULL(DATEDIFF(DD, CS.FirstF' +
        'inalizedDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastFinalizedDate, CTL.LoggedIn))' +
        ' / 365.0), 1, 1) BETWEEN 0 AND 3 THEN ROUND(((ISNULL(DATEDIFF(DD' +
        ', CS.LastFinalizedDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastFinalizedDate, CTL.LoggedIn))' +
        ' / 365.0), 1, 1) > 3 THEN ROUND(((ISNULL(DATEDIFF(DD, CS.LastFin' +
        'alizedDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.FirstBidDate, CTL.LoggedIn)) / 36' +
        '5.0), 1, 1) < 1 THEN ROUND(((ISNULL(DATEDIFF(DD, CS.FirstBidDate' +
        ', CTL.LoggedIn), 0)) / 365.0), 1, 1)'
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastBidDate, CTL.LoggedIn)) / 365' +
        '.0), 1, 1) BETWEEN 0 AND 3 THEN ROUND(((ISNULL(DATEDIFF(DD, CS.L' +
        'astBidDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastBidDate, CTL.LoggedIn)) / 365' +
        '.0), 1, 1) > 3 THEN ROUND(((ISNULL(DATEDIFF(DD, CS.LastBidDate, ' +
        'CTL.LoggedIn), 0)) / 365.0), 1, 1)'
      
        #9#9'WHEN CS.FirstBidDate IS NULL THEN ROUND(((ISNULL(DATEDIFF(DD, ' +
        'C.LogInDate, CTL.LoggedIn), 0)) / 365.0), 1, 1)'
      #9#9'END AS ContractorStageDate'
      #9',CASE '
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.FirstFinalizedDate, CTL.LoggedIn)' +
        ') / 365.0), 1, 1) < 1 THEN '#39'New'#39
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastFinalizedDate, CTL.LoggedIn))' +
        ' / 365.0), 1, 1) BETWEEN 0 AND 3 THEN '#39'Active'#39
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastFinalizedDate, CTL.LoggedIn))' +
        ' / 365.0), 1, 1) > 3 THEN '#39'InActive'#39
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.FirstBidDate, CTL.LoggedIn)) / 36' +
        '5.0), 1, 1) < 1 THEN '#39'New'#39
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastBidDate, CTL.LoggedIn)) / 365' +
        '.0), 1, 1) BETWEEN 0 AND 3 THEN '#39'Active'#39
      
        #9#9'WHEN ROUND(((DATEDIFF(DD, CS.LastBidDate, CTL.LoggedIn)) / 365' +
        '.0), 1, 1) > 3 THEN '#39'InActive'#39
      #9#9'WHEN CS.FirstBidDate IS NULL THEN '#39'Qualifying'#39
      #9#9'END AS ContractorStage'
      ''
      #9',PLB.RequestApplianceBid'
      #9',PLB.ApplianceBidComment'
      #9',AJ.SalesRep AS AppSalesRep'
      #9',NAR.NoApplianceBidReason'
      #9',AJ.LoggedIn_Date'
      #9',AST.ApplianceStage'
      #9',AST.ApplianceStageDate'
      #9',AST.ApplianceStageAmount'
      #9',AJ.BidSent_Date'
      #9',AJ.BidSent_Amount'
      #9',AJ.Sold_Date'
      #9',AJ.Sold_Amount'
      #9',AJ.Finalized_Date'
      #9',AJ.Finalized_Amount'
      #9',AJ.LostBid_Date'
      #9',AJ.LostSale_Date'
      #9',PLB.RequestCounterTopBid'
      #9',PLB.CounterTopBidComment'
      #9',CJ.SalesRep AS SSSalesRep'
      #9',NCR.NoCounterTopBidReason'
      #9',CJ.LoggedIn_Date AS SSLoggedInDate'
      #9',CST.CounterTopStage'
      #9',CST.CounterTopStageDate'
      #9',CST.CounterTopStageAmount'
      #9',CJ.BidSent_Date AS SSBidSentDate'
      #9',CJ.BidSent_Amount AS SSBidSentAmount'
      #9',CJ.Sold_Date AS SSSoldDate'
      #9',CJ.Sold_Amount AS SSSoldAmount'
      #9',CJ.Finalized_Date AS SSFinalizedDate'
      #9',CJ.Finalized_Amount AS SSFinalizedAmount'
      #9',CJ.LostBid_Date AS SSLostBidDate'
      #9',CJ.LostSale_Date AS SSLostSaleDate'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      
        #9'LEFT OUTER JOIN Lead_Categories LC ON LC.CatID = CTL.Lead_Categ' +
        'ory'
      #9'LEFT OUTER JOIN Lead_Types LT ON LT.TypeID = LC.TypeID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor AC ON AC.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor DC ON DC.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN BusinessType BT ON BT.ID = C.BusinessTypeID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ID'
      #9#9#9',ContractorID'
      #9#9#9',NextFollowUp AS NextFollowupDate'
      #9#9'FROM dbo.Leads_FollowUP AS LF1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxLogged'
      #9#9#9#9#9'FROM dbo.Leads_FollowUP AS LF2'
      #9#9#9#9#9'WHERE (LF1.ContractorID = ContractorID)'
      #9#9#9#9#9#9'AND (FollowUpSource IN ('#39'Cab'#39'))'
      #9#9#9#9#9#9'AND (NextFollowUp IS NOT NULL)'
      #9#9#9#9#9'GROUP BY ContractorID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS FL ON JD.ContractorID = FL.ContractorID'
      ''
      #9'INNER JOIN '
      #9#9'(SELECT C.ID AS ContractorID'
      #9#9#9',S.FirstBidDate'
      #9#9#9',S.LastBidDate'
      #9#9#9',S.FirstFinalizedDate'
      #9#9#9',S.LastFinalizedDate'
      #9#9#9',S.CustomerStatus'
      #9#9#9',OC.Status AS ContractorOpenClosed'
      #9#9#9',CASE '
      
        #9#9#9#9'WHEN (S.ContractorID IS NULL) AND (CHARINDEX('#39'closed'#39', OC.St' +
        'atus) > 0) THEN '#39'Closed Prospect'#39
      #9#9#9#9'WHEN (S.ContractorID IS NULL) THEN '#39'Prospect'#39
      
        #9#9#9#9'WHEN CHARINDEX('#39'closed'#39', OC.Status) > 0 THEN '#39'Closed '#39' + S.C' +
        'ustomerStatus'
      #9#9#9#9'WHEN LastFinalizedDate IS NULL THEN '#39'Prospect'#39
      #9#9#9#9'ELSE '#39'Customer'#39
      #9#9#9#9'END AS ContractorStatus'
      #9#9#9',HIS.Last_Edit_Date'
      #9#9'FROM dbo.Contractor AS C'
      #9#9'LEFT OUTER JOIN ('
      #9#9#9'SELECT JD.ContractorID'
      #9#9#9#9',COUNT(*) AS JobCount'
      #9#9#9#9',MIN(CTL.bidsubmitted) AS FirstBidDate'
      #9#9#9#9',MAX(CTL.bidsubmitted) AS LastBidDate'
      #9#9#9#9',MIN(JD.Finalized_Sales) AS FirstFinalizedDate'
      #9#9#9#9',MAX(JD.Finalized_Sales) AS LastFinalizedDate'
      
        #9#9#9#9',CASE WHEN MAX(JD.Finalized_Sales) IS NULL THEN '#39'Prospect'#39' E' +
        'LSE '#39'Customer'#39' END AS CustomerStatus'
      #9#9#9'FROM dbo.PCJobData AS JD'
      #9#9#9'INNER JOIN dbo.customteamlog AS CTL ON CTL.jobnum = JD.ID'
      #9#9#9'GROUP BY JD.ContractorID'
      #9#9#9') AS S ON S.ContractorID = C.ID'
      #9#9'LEFT OUTER JOIN ('
      #9#9#9'SELECT ExternalID'
      #9#9#9#9',Last_Edit_Date'
      #9#9#9'FROM dbo.ContractorStatusStageHistory AS CSSH1'
      #9#9#9'WHERE ('
      #9#9#9#9#9'Last_Edit_Date = ('
      #9#9#9#9#9#9'SELECT MAX(Last_Edit_Date) AS Expr1'
      #9#9#9#9#9#9'FROM dbo.ContractorStatusStageHistory AS CSSH2'
      #9#9#9#9#9#9'WHERE (CSSH1.ExternalID = ExternalID)'
      #9#9#9#9#9#9'GROUP BY ExternalID'
      #9#9#9#9#9#9')'
      #9#9#9#9#9')'
      #9#9#9') AS HIS ON C.ID = HIS.ExternalID'
      
        #9#9'LEFT OUTER JOIN ContractorOpenClosedReason OC ON OC.ID = C.Ope' +
        'nClosedID'
      #9#9') CS ON CS.ContractorID = JD.ContractorID'
      #9'LEFT OUTER JOIN ProductLineBids PLB ON PLB.JobID = JD.ID'
      #9'LEFT OUTER JOIN Appliance_Jobs AJ ON AJ.JobID = JD.ID'
      #9'LEFT OUTER JOIN vApplianceStage AST ON AST.ID = AJ.ID'
      
        #9'LEFT OUTER JOIN NoApplianceBidReasons NAR ON NAR.ID = PLB.NoApp' +
        'lianceBidReasonID'
      #9'LEFT OUTER JOIN CounterTop_Jobs CJ ON CJ.JobID = JD.ID'
      #9'LEFT OUTER JOIN vCountertopStage CST ON CST.ID = AJ.ID'
      
        #9'LEFT OUTER JOIN NoCounterTopBidReasons NCR ON NCR.ID = PLB.NoCo' +
        'unterTopBidReasonID'
      'WHERE CTL.LeadLoginDate BETWEEN @STARTDATE AND @ENDDATE'
      '')
    Left = 176
    Top = 312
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
