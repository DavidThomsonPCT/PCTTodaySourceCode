inherited frmDeliveryScorecard: TfrmDeliveryScorecard
  Left = 2060
  Top = 38
  Caption = 'Delivery Scorecard'
  Position = poMainFormCenter
  TextHeight = 13
  object grdScoreCard: TcxGrid [1]
    Left = 0
    Top = 65
    Width = 658
    Height = 274
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1621
    ExplicitHeight = 731
    object tvDeliveryScorecard: TcxGridDBTableView
      Tag = 1
      OnDblClick = tvDeliveryScorecardDblClick
      DataController.DataSource = dsDelivery
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvDeliveryScorecardJobNum
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvDeliveryScorecardCompletePercent
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvDeliveryScorecardPercent_Sales
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvDeliveryScorecardPercent_Mfg
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvDeliveryScorecardPercent_OS
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvInstallScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems13GetText
          FieldName = 'CompletePercent'
          Column = tvDeliveryScorecardComplete
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvDeliveryScorecardJobNum
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvDeliveryScorecardCompletePercent
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvDeliveryScorecardPercent_Sales
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvDeliveryScorecardPercent_Mfg
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvDeliveryScorecardPercent_OS
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = tvInstallScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems13GetText
          FieldName = 'CompletePercent'
          Column = tvDeliveryScorecardComplete
        end>
      DataController.Summary.Options = [soNullIgnore]
      DataController.OnCompare = tvDeliveryScorecardDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.UseLongDateFormat = False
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
      Styles.ContentOdd = dmScorecard.styOddRow
      OnCustomDrawColumnHeader = tvDeliveryScorecardCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvDeliveryScorecardCustomDrawGroupCell
      object tvDeliveryScorecardJobID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeliveryScorecardType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvDeliveryScorecardJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeliveryScorecardPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvDeliveryScorecardSales_Class: TcxGridDBColumn
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvDeliveryScorecardContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvDeliveryScorecardJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDeliveryScorecardJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDeliveryScorecardSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvDeliveryScorecardInstallCrew: TcxGridDBColumn
        Caption = 'Install Foreman'
        DataBinding.FieldName = 'InstallCrew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvDeliveryScorecardLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvDeliveryScorecardSite_Ready_Date: TcxGridDBColumn
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeliveryScorecardMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeliveryScorecardCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeliveryScorecardCommitted_Delivery_Complete: TcxGridDBColumn
        Caption = 'Delivery Complete Date'
        DataBinding.FieldName = 'Closed_by_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeliveryScorecardCommitted_CabInstall: TcxGridDBColumn
        Caption = 'Committed Install Date'
        DataBinding.FieldName = 'Committed_CabInstall'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryScorecardInstallScorecardDate: TcxGridDBColumn
        Caption = 'Install Scorecard Date'
        DataBinding.FieldName = 'InstallScorecardDate'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryScorecardComplete: TcxGridDBColumn
        Caption = 'Company Delivery Complete (Yes/No)'
        DataBinding.FieldName = 'Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryScorecardCompleteStylesGetContentStyle
        Width = 70
      end
      object tvDeliveryScorecardCompletePercent: TcxGridDBColumn
        Caption = 'Company % Delivery Complete'
        DataBinding.FieldName = 'CompletePercent'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDeliveryScorecardCompleteStylesGetContentStyle
        Width = 70
      end
      object tvDeliveryScorecardMissing_Items: TcxGridDBColumn
        Caption = '# of Missing Items'
        DataBinding.FieldName = 'Missing_Items'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDeliveryScorecardMissing_Comments: TcxGridDBColumn
        Caption = 'Missing Comments'
        DataBinding.FieldName = 'Missing_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvDeliveryScorecardMissing_Reasons: TcxGridDBColumn
        Caption = 'Missing Reasons'
        DataBinding.FieldName = 'Missing_Reasons'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDeliveryScorecardCheck_Sales: TcxGridDBColumn
        Caption = 'Missed Delivery - Sales'
        DataBinding.FieldName = 'Check_Sales'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDeliveryScorecardCheck_Mfg: TcxGridDBColumn
        Caption = 'Missed Delivery - Mfg'
        DataBinding.FieldName = 'Check_Mfg'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvDeliveryScorecardCheck_OS: TcxGridDBColumn
        Caption = 'Missed Delivery - OS'
        DataBinding.FieldName = 'Check_OS'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvDeliveryScorecardPercent_Sales: TcxGridDBColumn
        Caption = 'Sales Delivery % Complete'
        DataBinding.FieldName = 'Percent_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        OnGetFilterDisplayText = tvInstallScorecardPercent_SalesGetFilterDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryScorecardPercent_Mfg: TcxGridDBColumn
        Caption = 'Mfg Delivery % Complete'
        DataBinding.FieldName = 'Percent_Mfg'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        OnGetFilterDisplayText = tvInstallScorecardPercent_SalesGetFilterDisplayText
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryScorecardPercent_OS: TcxGridDBColumn
        Caption = 'OS Delivery % Complete'
        DataBinding.FieldName = 'Percent_OS'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        OnGetFilterDisplayText = tvInstallScorecardPercent_SalesGetFilterDisplayText
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryScorecardScore_LoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'Score_LoggedInBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryScorecardScore_LoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'Score_LoggedInDate'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDeliveryScorecardErrorCount: TcxGridDBColumn
        Caption = '# of PL Rework'
        DataBinding.FieldName = 'ErrorCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
    end
    object tvInstallScorecard: TcxGridDBTableView
      OnDblClick = tvInstallScorecardDblClick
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
      DataController.DataSource = dsInstall
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvInstallScorecardJobNum
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvInstallScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems13GetText
          FieldName = 'CompletePercent'
          Column = tvInstallScorecardComplete
        end
        item
          Format = '0.0'
          Kind = skAverage
          Position = spFooter
          Column = tvInstallScorecardCompletePercent
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvInstallScorecardPercent_Mfg
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvInstallScorecardPercent_OS
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvInstallScorecardPercent_Sales
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvInstallScorecardPercent_Mfg_Punchlist
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvInstallScorecardPercent_Sales_Punchlist
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvInstallScorecardPercent_OS_Punchlist
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvInstallScorecardPercent_Vendor
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallScorecardYesCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallScorecardRecordCount
        end
        item
          Format = ',0 %'
          Kind = skSum
          Position = spFooter
          Column = tvInstallScorecardCompletePercent_Punchlist
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvInstallScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems13GetText
          FieldName = 'CompletePercent_Punchlist'
          Column = tvInstallScorecardComplete_Punchlist
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvInstallScorecardJobNum
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvInstallScorecardCompletePercent
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvInstallScorecardPercent_Sales
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvInstallScorecardPercent_Mfg
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvInstallScorecardPercent_OS
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = tvInstallScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems13GetText
          FieldName = 'CompletePercent'
          Column = tvInstallScorecardComplete
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvInstallScorecardPercent_Mfg_Punchlist
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvInstallScorecardPercent_OS_Punchlist
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvInstallScorecardPercent_Sales_Punchlist
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvInstallScorecardPercent_Vendor
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallScorecardYesCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallScorecardRecordCount
        end
        item
          Format = ',0 %'
          Kind = skSum
          Column = tvInstallScorecardCompletePercent_Punchlist
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = tvInstallScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems13GetText
          FieldName = 'CompletePercent_Punchlist'
          Column = tvInstallScorecardComplete_Punchlist
        end>
      DataController.Summary.OnAfterSummary = tvInstallScorecardDataControllerSummaryAfterSummary
      DataController.OnCompare = tvDeliveryScorecardDataControllerCompare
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
      Styles.ContentOdd = dmScorecard.styOddRow
      OnCustomDrawColumnHeader = tvInstallScorecardCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvDeliveryScorecardCustomDrawGroupCell
      object tvInstallScorecardID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallScorecardType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvInstallScorecardJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallScorecardPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvInstallScorecardConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvInstallScorecardSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvInstallScorecardJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvInstallScorecardSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvInstallScorecardSalesRepRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'SalesRepRegion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInstallScorecardInstallCrew: TcxGridDBColumn
        Caption = 'Install Foreman'
        DataBinding.FieldName = 'InstallCrew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvInstallScorecardLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvInstallScorecardSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallScorecardMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallScorecardCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallScorecardCommitted_CabInstall: TcxGridDBColumn
        Caption = 'Committed Install Date'
        DataBinding.FieldName = 'Committed_CabInstall'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallScorecardInstallScorecardDate: TcxGridDBColumn
        Caption = 'Install Scorecard Date'
        DataBinding.FieldName = 'InstallScorecardDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallScorecardDeliveryComplete: TcxGridDBColumn
        Caption = 'Delivery Complete (Yes/No)'
        DataBinding.FieldName = 'DeliveryComplete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallScorecardDeliveryCompletePrecent: TcxGridDBColumn
        Caption = '% Delivery Complete'
        DataBinding.FieldName = 'DeliveryCompletePrecent'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallScorecardComplete: TcxGridDBColumn
        Caption = 'Company Install Complete (Yes/No)'
        DataBinding.FieldName = 'Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvInstallScorecardCompletePercentStylesGetContentStyle
        Width = 75
      end
      object tvInstallScorecardCompletePercent: TcxGridDBColumn
        Caption = 'Company % Install Complete'
        DataBinding.FieldName = 'CompletePercent'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvInstallScorecardCompletePercentStylesGetContentStyle
        Width = 70
      end
      object tvInstallScorecardComplete_Punchlist: TcxGridDBColumn
        Caption = 'Company Punchlist Complete (Yes/No)'
        DataBinding.FieldName = 'Complete_Punchlist'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallScorecardCompletePercent_Punchlist: TcxGridDBColumn
        Caption = 'Company % Punchlist Complete'
        DataBinding.FieldName = 'CompletePercent_Punchlist'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        HeaderAlignmentHorz = taCenter
      end
      object tvInstallScorecardMissing_Items: TcxGridDBColumn
        Caption = '# of Missing Items'
        DataBinding.FieldName = 'Missing_Items'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInstallScorecardMissing_Comments: TcxGridDBColumn
        Caption = 'Missing Comments'
        DataBinding.FieldName = 'Missing_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvInstallScorecardAllSubDept: TcxGridDBColumn
        Caption = 'All Mfg Sub Depts'
        DataBinding.FieldName = 'AllSubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvInstallScorecardTotalErrorCost: TcxGridDBColumn
        Caption = 'Total Mfg Error Cost'
        DataBinding.FieldName = 'TotalErrorCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvInstallScorecardMissing_Reasons: TcxGridDBColumn
        Caption = 'Missing Reasons'
        DataBinding.FieldName = 'Missing_Reasons'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvInstallScorecardCheck_Sales: TcxGridDBColumn
        Caption = 'Missed Install - Sales'
        DataBinding.FieldName = 'Check_Sales'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInstallScorecardCheck_Mfg: TcxGridDBColumn
        Caption = 'Missed Install - Mfg'
        DataBinding.FieldName = 'Check_Mfg'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInstallScorecardCheck_OS: TcxGridDBColumn
        Caption = 'Missed Install - OS'
        DataBinding.FieldName = 'Check_OS'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInstallScorecardPercent_Sales: TcxGridDBColumn
        Caption = 'Sales Install % Complete'
        DataBinding.FieldName = 'Percent_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        OnGetFilterDisplayText = tvInstallScorecardPercent_SalesGetFilterDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallScorecardPercent_Mfg: TcxGridDBColumn
        Caption = 'Mfg Install % Complete'
        DataBinding.FieldName = 'Percent_Mfg'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallScorecardPercent_OS: TcxGridDBColumn
        Caption = 'OS Install % Complete'
        DataBinding.FieldName = 'Percent_OS'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallScorecardPercent_Vendor: TcxGridDBColumn
        Caption = 'Vendor Install % Complete'
        DataBinding.FieldName = 'Percent_Vendor'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallScorecardInstallScoredBy: TcxGridDBColumn
        Caption = 'Install Scored By'
        DataBinding.FieldName = 'InstallScoredBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallScorecardInstallScoredDate: TcxGridDBColumn
        Caption = 'Install Scored Date'
        DataBinding.FieldName = 'InstallScoredDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallScorecardPunchlistScoredBy: TcxGridDBColumn
        Caption = 'Punchlist Scored By'
        DataBinding.FieldName = 'PunchlistScoredBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallScorecardPunchlistScoredDate: TcxGridDBColumn
        Caption = 'Punchlist Scored Date'
        DataBinding.FieldName = 'PunchlistScoredDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallScorecardPercent_Sales_Punchlist: TcxGridDBColumn
        Caption = 'Sales Punchlist % Complete'
        DataBinding.FieldName = 'Percent_Sales_Punchlist'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallScorecardPercent_Mfg_Punchlist: TcxGridDBColumn
        Caption = 'Mfg Punchlist % Complete'
        DataBinding.FieldName = 'Percent_Mfg_Punchlist'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallScorecardPercent_OS_Punchlist: TcxGridDBColumn
        Caption = 'OS Punchlist % Complete'
        DataBinding.FieldName = 'Percent_OS_Punchlist'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallScorecardErrorCount: TcxGridDBColumn
        Caption = '# of PL Rework'
        DataBinding.FieldName = 'ErrorCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvInstallScorecardRecordCount: TcxGridDBColumn
        Caption = 'Record Count'
        DataBinding.FieldName = 'RecordCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvInstallScorecardYesCount: TcxGridDBColumn
        Caption = 'Yes Count'
        DataBinding.FieldName = 'YesCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
    end
    object tvPunchlistScorecard: TcxGridDBTableView
      OnDblClick = tvPunchlistScorecardDblClick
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
      DataController.DataSource = dsPunchlist
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPunchlistScorecardJobNum
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvInstallScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems13GetText
          FieldName = 'CompletePercent'
          Column = tvPunchlistScorecardComplete
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvPunchlistScorecardPercent_Mfg
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvPunchlistScorecardPercent_OS
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvPunchlistScorecardPercent_Sales
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvPunchlistScorecardPercent_Cust
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvPunchlistScorecardPercent_Vendor
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvPunchlistScorecardYesCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvPunchlistScorecardRecordCount
        end
        item
          Format = ',0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvInstallScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems13GetText
          Column = tvPunchlistScorecardCompletePercent
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPunchlistScorecardJobNum
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = tvInstallScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems13GetText
          FieldName = 'CompletePercent'
          Column = tvPunchlistScorecardComplete
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvPunchlistScorecardPercent_Mfg
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvPunchlistScorecardPercent_OS
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvPunchlistScorecardPercent_Sales
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvPunchlistScorecardPercent_Cust
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvPunchlistScorecardPercent_Vendor
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvPunchlistScorecardYesCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvPunchlistScorecardRecordCount
        end
        item
          Format = ',0.00'
          Kind = skAverage
          OnGetText = tvInstallScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems13GetText
          Column = tvPunchlistScorecardCompletePercent
        end>
      DataController.Summary.OnAfterSummary = tvPunchlistScorecardDataControllerSummaryAfterSummary
      DataController.OnCompare = tvDeliveryScorecardDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationSorted = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmScorecard.styOddRow
      OnCustomDrawColumnHeader = tvInstallScorecardCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvDeliveryScorecardCustomDrawGroupCell
      object tvPunchlistScorecardID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPunchlistScorecardType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPunchlistScorecardPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 44
      end
      object tvPunchlistScorecardSales_Class: TcxGridDBColumn
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvPunchlistScorecardContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPunchlistScorecardJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvPunchlistScorecardAddress: TcxGridDBColumn
        DataBinding.FieldName = 'Address'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPunchlistScorecardJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPunchlistScorecardSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvPunchlistScorecardInstallCrew: TcxGridDBColumn
        Caption = 'Install Foreman'
        DataBinding.FieldName = 'InstallCrew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvPunchlistScorecardLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvPunchlistScorecardCommitted_Delivery_Date: TcxGridDBColumn
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardClosed_by_Delivery: TcxGridDBColumn
        DataBinding.FieldName = 'Closed_by_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardCommitted_CabInstall: TcxGridDBColumn
        DataBinding.FieldName = 'Committed_CabInstall'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardInstallScorecardDate: TcxGridDBColumn
        DataBinding.FieldName = 'InstallScorecardDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardPunch_Inst_CommitDate: TcxGridDBColumn
        Caption = 'Punchlist Commited Date'
        DataBinding.FieldName = 'Punch_Inst_CommitDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        Width = 75
      end
      object tvPunchlistScorecardPunch_Inst_CompleteDate: TcxGridDBColumn
        Caption = 'Punchlist Complete Date'
        DataBinding.FieldName = 'Punch_Inst_CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardComplete: TcxGridDBColumn
        Caption = 'Company Punchlist Complete (Yes/No)'
        DataBinding.FieldName = 'Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPunchlistScorecardCompleteStylesGetContentStyle
        Width = 62
      end
      object tvPunchlistScorecardCompletePercent: TcxGridDBColumn
        Caption = 'Company Punchlist Complete'
        DataBinding.FieldName = 'CompletePercent'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardMissing_Items_Install: TcxGridDBColumn
        Caption = 'Install # of Missing Items'
        DataBinding.FieldName = 'Missing_Items_Install'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvPunchlistScorecardMissing_Comments_Install: TcxGridDBColumn
        Caption = 'Install Missing Comments'
        DataBinding.FieldName = 'Missing_Comments_Install'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvPunchlistScorecardAllSubDept: TcxGridDBColumn
        Caption = 'All Mfg Sub Depts'
        DataBinding.FieldName = 'AllSubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 150
      end
      object tvPunchlistScorecardMissing_Reasons_Install: TcxGridDBColumn
        Caption = 'Install Missing Reasons'
        DataBinding.FieldName = 'Missing_Reasons_Install'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPunchlistScorecardMissing_Items: TcxGridDBColumn
        Caption = 'Punchlist # of Missing Items'
        DataBinding.FieldName = 'Missing_Items'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPunchlistScorecardMissing_Comments: TcxGridDBColumn
        Caption = 'Punchlist Missing Comments'
        DataBinding.FieldName = 'Missing_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvPunchlistScorecardMissing_Reasons: TcxGridDBColumn
        Caption = 'Punchlist Missing Reasons'
        DataBinding.FieldName = 'Missing_Reasons'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPunchlistScorecardCheck_Sales: TcxGridDBColumn
        DataBinding.FieldName = 'Check_Sales'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardCheck_Mfg: TcxGridDBColumn
        DataBinding.FieldName = 'Check_Mfg'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardCheck_OS: TcxGridDBColumn
        DataBinding.FieldName = 'Check_OS'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardCheck_Customer: TcxGridDBColumn
        DataBinding.FieldName = 'Check_Customer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardLast_WO_Completed: TcxGridDBColumn
        Caption = 'Last WO Completed'
        DataBinding.FieldName = 'Last_WO_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPunchlistScorecardLast_WO_Delivered: TcxGridDBColumn
        Caption = 'Last WO Delivered'
        DataBinding.FieldName = 'Last_WO_Delivered'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPunchlistScorecardPercent_Sales: TcxGridDBColumn
        Caption = 'Sales Punchlist % Complete'
        DataBinding.FieldName = 'Percent_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        OnGetFilterDisplayText = tvInstallScorecardPercent_SalesGetFilterDisplayText
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPunchlistScorecardPercent_Mfg: TcxGridDBColumn
        Caption = 'Mfg Punchlist % Complete'
        DataBinding.FieldName = 'Percent_Mfg'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        OnGetFilterDisplayText = tvInstallScorecardPercent_SalesGetFilterDisplayText
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPunchlistScorecardPercent_OS: TcxGridDBColumn
        Caption = 'OS Punchlist % Complete'
        DataBinding.FieldName = 'Percent_OS'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        OnGetFilterDisplayText = tvInstallScorecardPercent_SalesGetFilterDisplayText
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPunchlistScorecardPercent_Cust: TcxGridDBColumn
        Caption = 'Customer Punchlist % Complete'
        DataBinding.FieldName = 'Percent_Cust'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        OnGetFilterDisplayText = tvInstallScorecardPercent_SalesGetFilterDisplayText
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPunchlistScorecardPercent_Vendor: TcxGridDBColumn
        Caption = 'Vendor Punchlist % Complete'
        DataBinding.FieldName = 'Percent_Vendor'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = tvInstallScorecardPercent_SalesGetDisplayText
        OnGetFilterDisplayText = tvInstallScorecardPercent_SalesGetFilterDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPunchlistScorecardInstallScoredBy: TcxGridDBColumn
        Caption = 'Install Scored By'
        DataBinding.FieldName = 'InstallScoredBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardInstallScoredDate: TcxGridDBColumn
        Caption = 'Install Scored Date'
        DataBinding.FieldName = 'InstallScoredDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardPunchlistScoredBy: TcxGridDBColumn
        Caption = 'Punchlist Scored By'
        DataBinding.FieldName = 'PunchlistScoredBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardPunchlistScoredDate: TcxGridDBColumn
        Caption = 'Punchlist Scored Date'
        DataBinding.FieldName = 'PunchlistScoredDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPunchlistScorecardErrorCount: TcxGridDBColumn
        Caption = '# of PL Rework'
        DataBinding.FieldName = 'ErrorCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPunchlistScorecardWO_Completed: TcxGridDBColumn
        Caption = 'WOs Complete'
        DataBinding.FieldName = 'WO_Completed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPunchlistScorecardWO_Delivered: TcxGridDBColumn
        Caption = 'WOs Delivered'
        DataBinding.FieldName = 'WO_Delivered'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPunchlistScorecardYesCount: TcxGridDBColumn
        Caption = 'Yes Count'
        DataBinding.FieldName = 'YesCount'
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
      object tvPunchlistScorecardRecordCount: TcxGridDBColumn
        Caption = 'Record Count'
        DataBinding.FieldName = 'RecordCount'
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
    end
    object lvDelivery: TcxGridLevel
      GridView = tvInstallScorecard
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 41
    Width = 658
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 5
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year'
      'Process View')
    OnChange = cxTabControl1Change
    ExplicitWidth = 1621
    ClientRectBottom = 24
    ClientRectRight = 658
    ClientRectTop = 24
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 3
    ExplicitWidth = 1621
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 624
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmScorecard.imgLstButtonGlyphs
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
        GridLink = grdScoreCard
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdScoreCard
      end
      object ToolButton4: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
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
        OnClick = PCTPrint1Click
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
      object ToolButton9: TToolButton
        Left = 221
        Top = 0
        Width = 8
        Caption = 'ToolButton9'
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
        GridLink = grdScoreCard
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdScoreCard
      end
      object btnUpload: TToolButton
        Left = 311
        Top = 0
        Hint = 'Upload'
        Caption = 'Upload Docs'
        ImageIndex = 18
        ParentShowHint = False
        ShowHint = True
        OnClick = btnUploadClick
      end
      object ToolButton2: TToolButton
        Left = 352
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnViewDocs: TToolButton
        Left = 360
        Top = 0
        Hint = 'View Docs'
        Caption = 'View Pictures'
        ImageIndex = 20
        ParentShowHint = False
        ShowHint = True
        OnClick = btnViewDocsClick
      end
      object btnDateRange: TToolButton
        Left = 401
        Top = 0
        Hint = 'Date Range'
        Caption = 'btnDateRange'
        ImageIndex = 13
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
      object btnExportToExcel: TToolButton
        Left = 442
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'btnExportToExcel'
        ImageIndex = 22
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportToExcelClick
      end
      object ToolButton6: TToolButton
        Left = 483
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 11
        Style = tbsSeparator
      end
      object lblDateRange: TcxLabel
        Left = 491
        Top = 0
        AutoSize = False
        Caption = 'Start Date: 1/1/2007 '
        ParentColor = False
        Style.Color = clBtnFace
        Style.LookAndFeel.Kind = lfUltraFlat
        StyleDisabled.LookAndFeel.Kind = lfUltraFlat
        StyleFocused.LookAndFeel.Kind = lfUltraFlat
        StyleHot.LookAndFeel.Kind = lfUltraFlat
        TabOrder = 0
        Height = 38
        Width = 117
      end
      object ToolButton5: TToolButton
        Left = 608
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 10
        Style = tbsSeparator
      end
    end
    object cbScorecard: TcxComboBox
      Left = 626
      Top = 11
      Properties.Items.Strings = (
        'Delivery Scorecard'
        'Install Scorecard'
        'Punchlist Scorecard')
      Properties.OnEditValueChanged = cbDepartmentPropertiesEditValueChanged
      TabOrder = 1
      Width = 136
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 968
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 1000
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 936
    Top = 4
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 1142
    Top = 3
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdScoreCard
      DateFormat = 1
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
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        '')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Bid Report'
      ReportDocument.CreationDate = 45680.425218344910000000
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
  object grdScoreCardPopupMenu1: TcxGridPopupMenu
    Grid = grdScoreCard
    PopupMenus = <>
    Left = 1100
    Top = 4
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 1182
    Top = 4
    PixelsPerInch = 96
    object styOddRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object cxStyle1: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 856
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 536
    Top = 304
  end
  object qryDelivery: TADODataSet
    Connection = dmScorecard.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales' +
      '_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.' +
      'Sales_Initial'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Closed_by_Deli' +
      'very'#13#10#9',JD.Committed_CabInstall'#13#10#9',JD.InstallScorecardDate'#13#10#9',DS' +
      '.Complete'#13#10#9',DS.CompletePercent'#13#10#9',DS.Missing_Items'#13#10#9',DS.Missin' +
      'g_Comments'#13#10#9',DS.Missing_Reasons'#13#10#9',DS.Score_LoggedInBy'#13#10#9',DS.Sc' +
      'ore_LoggedInDate'#13#10#9',DS.Check_Sales'#13#10#9',DS.Check_Mfg'#13#10#9',DS.Check_O' +
      'S'#13#10#9',DS.Percent_Sales'#13#10#9',DS.Percent_Mfg'#13#10#9',DS.Percent_OS'#13#10#9',JD.P' +
      'ercent_Finish'#13#10#9',JD.LF_Size_Final'#13#10#9',DS.Type'#13#10#9',JD.Site_Ready_Da' +
      'te'#13#10#9',JD.Planned_Install_Date'#13#10#9',JD.Shipped'#13#10#9',JD.Mfg_Start'#13#10#9',C' +
      'TL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',JD.tr_Driver'#13#10#9',JD.Delivery_' +
      'Comments'#13#10#9',JD.MasterSchedule_Comment'#13#10#9',JD.ProjectSuper'#13#10#9',JD.O' +
      'fficePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.Installed'#13#10#9',JD.Driver'#13#10#9',JD.Co' +
      'mments'#13#10#9',JD.JobSiteComments'#13#10#9',JD.Incomplete_Delivery'#13#10#9',JD.Inc' +
      'omplete_Delivery_Comments'#13#10#9',JD.InstallComments'#13#10#9',JD.Region'#13#10#9',' +
      'JD.Finish_Type'#13#10#9',CTL.streetadress'#13#10#9',JD.Construction_Type'#13#10#9',CI' +
      'T.Miles_From_Shop'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Finalized_Sales_Am' +
      'ount'#13#10#9',JD.Wood_Type_Final'#13#10#9',CTL.SuitePOBox'#13#10#9',JD.PreBill_Sent'#13 +
      #10#9',JD.ID AS JobID'#13#10#9',JD.MfgStage'#13#10#9',JD.Mfg_Days'#13#10#9',JD.Mfg_Comple' +
      'te'#13#10#9',JD.pd_DaysStartCommit'#13#10#9',JD.Committed_Delivery_Qualifier'#13#10 +
      #9',JD.Delivery_Missing_LoggedInBy'#13#10#9',JD.Delivery_Missing_LoggedIn' +
      'Date'#13#10#9',JD.Shipped_Complete'#13#10#9',JD.Delivery_Complete'#13#10#9',JD.Closed' +
      '_by_Mfg'#13#10#9',JD.DelInst_SentToCS'#13#10#9',JD.DeliveryStage'#13#10#9',JD.CabPL_M' +
      'issing_Comments'#13#10#9',JD.Punch_Del_Complete'#13#10#9',JD.Punch_Del_Complet' +
      'eDate'#13#10#9',JD.ComDel_Confirmed'#13#10#9',JD.Three_Week_Call'#13#10#9',JD.Two_Wee' +
      'k_Call'#13#10#9',JD.One_Week_Call'#13#10#9',JD.Two_Day_Call'#13#10#9',LC.Email'#13#10#9',JD.' +
      'tr_CKatDel'#13#10#9',JD.CabMfg_Missing_Comments'#13#10#9',CTL.Lost_Sales_Date'#13 +
      #10#9',CTL.bidresultdate'#13#10#9',JD.InstallCrew'#13#10#9',JD.ErrorCount'#13#10#9',DS.Ch' +
      'eck_Vendor'#13#10'FROM dbo.PCJobData JD'#13#10#9'LEFT OUTER JOIN dbo.customte' +
      'amlog CTL ON JD.ID = CTL.jobnum'#13#10#9'LEFT OUTER JOIN dbo.Leads_Cont' +
      'acts LC ON JD.Role_JobSuper = LC.ID'#13#10#9'LEFT OUTER JOIN dbo.Cities' +
      ' CIT ON JD.Job_Location = CIT.City'#13#10#9'LEFT OUTER JOIN dbo.Calenda' +
      'r CAL ON JD.Committed_Delivery_Date = CAL.CalendarDays'#13#10#9'LEFT OU' +
      'TER JOIN dbo.Scorecards DS ON JD.ID = DS.KeyID AND DS.Type = '#39'De' +
      'livery'#39#13#10'WHERE JD.JobNum <> '#39'888'#39' AND'#13#10#9'(((ISNULL(JD.Sales_Class' +
      ','#39#39') NOT LIKE '#39'CC'#39')'#13#10#9#9'AND (JD.JobNum NOT LIKE '#39'999'#39')'#13#10#9#9'AND (CA' +
      'L.WeekDays NOT LIKE '#39'Sunday'#39')'#13#10#9#9'AND (CTL.bidresultdate IS NULL)' +
      #13#10#9#9'AND (CTL.Lost_Sales_Date IS NULL)'#13#10#9#9'AND (JD.Committed_Deliv' +
      'ery_Date BETWEEN @STARTDATE AND @ENDDATE)'#13#10#9#9'AND (ISNULL(JD.Sale' +
      's_Class,'#39#39') NOT LIKE '#39'Repair'#39'))'#13#10#9'OR'#13#10#9#9'(ISNULL(JD.Sales_Class,'#39 +
      #39') NOT LIKE '#39'CC'#39')'#13#10#9#9'AND (JD.JobNum NOT LIKE '#39'999'#39')'#13#10#9#9'AND (CAL.' +
      'WeekDays NOT LIKE '#39'Sunday'#39')'#13#10#9#9'AND (CTL.bidresultdate IS NULL)'#13#10 +
      #9#9'AND (CTL.Lost_Sales_Date IS NULL)'#13#10#9#9'AND (JD.Committed_Deliver' +
      'y_Date BETWEEN @STARTDATE AND @ENDDATE)'#13#10#9#9'AND (ISNULL(JD.Sales_' +
      'Class,'#39#39') LIKE '#39'Repair'#39')'#13#10#9#9'AND (JD.Committed_Delivery_Date > '#39'0' +
      '1/01/2024'#39'))'#13#10
    Parameters = <
      item
        Name = 'StartDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'EndDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end>
    Left = 64
    Top = 232
  end
  object dsDelivery: TDataSource
    DataSet = qryDelivery
    Left = 64
    Top = 288
  end
  object qryInstall: TADODataSet
    Connection = dmScorecard.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10#13#10'SELECT ISV.*'#13#10#9',SUBSTRING(('#13#10#9#9#9'SELECT ISNULL(' +
      'ESB.Description, '#39#39') + '#39', '#39#13#10#9#9#9'FROM CompanyErrors CE'#13#10#9#9#9'LEFT O' +
      'UTER JOIN ErrorSubDepartments ESB ON ESB.DeptID = CE.MainDept'#13#10#9 +
      #9#9#9'AND ESB.SubDeptID = CE.SubDept'#13#10#9#9#9'WHERE CE.pcJobDataID = ISV' +
      '.ID'#13#10#9#9#9#9'AND LEN(ESB.Description) > 0'#13#10#9#9#9#9'AND CE.MainDept = 2'#13#10 +
      #9#9#9'GROUP BY ISNULL(ESB.Description, '#39#39')'#13#10#9#9#9'FOR XML PATH('#39#39')'#13#10#9#9 +
      #9'), 1, LEN(('#13#10#9#9#9#9'SELECT ISNULL(ESB.Description, '#39#39') + '#39', '#39#13#10#9#9#9 +
      #9'FROM CompanyErrors CE'#13#10#9#9#9#9'LEFT OUTER JOIN ErrorSubDepartments ' +
      'ESB ON ESB.DeptID = CE.MainDept'#13#10#9#9#9#9#9'AND ESB.SubDeptID = CE.Sub' +
      'Dept'#13#10#9#9#9#9'WHERE CE.pcJobDataID = ISV.ID'#13#10#9#9#9#9#9'AND LEN(ESB.Descri' +
      'ption) > 0'#13#10#9#9#9#9#9'AND CE.MainDept = 2'#13#10#9#9#9#9'GROUP BY ISNULL(ESB.De' +
      'scription, '#39#39')'#13#10#9#9#9#9'FOR XML PATH('#39#39')'#13#10#9#9#9#9')) - 1) AS AllSubDept'#13 +
      #10#9',('#13#10#9#9'SELECT SUM(CE.ErrorCost) AS TotalErrorCost'#13#10#9#9'FROM Compa' +
      'nyErrors CE'#13#10#9#9'WHERE CE.pcJobDataID = ISV.ID'#13#10#9#9#9'AND CE.MainDept' +
      ' = 2'#13#10#9#9'GROUP BY CE.pcJobDataID'#13#10#9#9') AS TotalErrorCost'#13#10'FROM Ins' +
      'tall_Scorecards_View ISV'#13#10'WHERE ISV.JobNum <> '#39'888'#39' AND Committe' +
      'd_CabInstall BETWEEN @STARTDATE'#13#10#9#9'AND @ENDDATE'#13#10
    Parameters = <
      item
        Name = 'StartDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = 44599d
      end
      item
        Name = 'EndDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = 44605d
      end>
    Left = 156
    Top = 232
  end
  object dsInstall: TDataSource
    DataSet = qryInstall
    Left = 156
    Top = 288
  end
  object qryPunchlist: TADODataSet
    Connection = dmScorecard.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10#13#10'SELECT JD.*'#13#10#9',RTRIM(ISNULL(JD.Street_Num,'#39#39'))' +
      ' + '#39' '#39',LTRIM(ISNULL(JD.Street_Name,'#39#39')) AS [Address]'#13#10#9',PLS.Comp' +
      'lete'#13#10#9',PLS.CompletePercent'#13#10#9',CASE WHEN PLS.CompletePercent = 1' +
      ' THEN 1 ELSE 0 END AS YesCount'#13#10#9',1 AS RecordCount'#13#10#9',PLS.Score_' +
      'LoggedInBy'#13#10#9',PLS.Score_LoggedInDate'#13#10#9',PLS.Check_Sales'#13#10#9',PLS.C' +
      'heck_Mfg'#13#10#9',PLS.Check_OS'#13#10#9',PLS.Check_Customer'#13#10#9',PLS.Percent_Sa' +
      'les'#13#10#9',PLS.Percent_Mfg'#13#10#9',PLS.Percent_OS'#13#10#9',PLS.Percent_Vendor'#13#10 +
      #9',PLS.Missing_Items'#13#10#9',PLS.Missing_Comments'#13#10#9',PLS.Missing_Reaso' +
      'ns'#13#10#9',PLS.Type'#13#10#9',INS.Missing_Items AS Missing_Items_Install'#13#10#9',' +
      'INS.Missing_Comments AS Missing_Comments_Install'#13#10#9',INS.Missing_' +
      'Reasons AS Missing_Reasons_Install'#13#10#9',INS.Complete AS Complete_I' +
      'nstall'#13#10#9',INS.CompletePercent AS CompletePercent_Install'#13#10#9',PLS.' +
      'Percent_Cust'#13#10#9',WOComplete.Last_WO_Completed'#13#10#9',WOComplete.WO_Co' +
      'mpleted'#13#10#9',WOComplete.Last_WO_Delivered'#13#10#9',WOComplete.WO_Deliver' +
      'ed'#13#10#9',PLS.Check_Vendor'#13#10#9',PLS.Score_LoggedInBy AS PunchlistScore' +
      'dBy'#13#10#9',PLS.Score_LoggedInDate AS PunchlistScoredDate'#13#10#9',INS.Scor' +
      'e_LoggedInBy AS InstallScoredBy'#13#10#9',INS.Score_LoggedInDate AS Ins' +
      'tallScoredDate'#13#10'FROM '#13#10#9'(SELECT JDI.ID'#13#10#9#9',JDI.JobNum'#13#10#9#9',JDI.Pa' +
      'rt'#13#10#9#9',JDI.Sales_Class'#13#10#9#9',JDI.Contractor'#13#10#9#9',JDI.Job_Name'#13#10#9#9',J' +
      'DI.Job_Location'#13#10#9#9',JDI.Sales_Initial'#13#10#9#9',JDI.Committed_Delivery' +
      '_Date'#13#10#9#9',JDI.Closed_by_Delivery'#13#10#9#9',JDI.Committed_CabInstall'#13#10#9 +
      #9',JDI.InstallScorecardDate'#13#10#9#9',JDI.Percent_Finish'#13#10#9#9',JDI.LF_Siz' +
      'e_Final'#13#10#9#9',JDI.Punch_Inst_CommitDate'#13#10#9#9',JDI.Punch_Inst_Complet' +
      'eDate'#13#10#9#9',JDI.InstallCrew'#13#10#9#9',JDI.ErrorCount'#13#10#9#9',CTL.Street_Num'#13 +
      #10#9#9',CTL.Street_Name'#13#10#9'FROM dbo.PCJobData JDI'#13#10#9#9'INNER JOIN dbo.c' +
      'ustomteamlog CTL ON JDI.ID = CTL.jobnum'#13#10#9#9'LEFT OUTER JOIN dbo.C' +
      'alendar C ON JDI.Punch_Inst_CommitDate = C.CalendarDays'#13#10#9'WHERE ' +
      '(JDI.JobNum NOT IN ('#39'888'#39','#39'999'#39'))'#13#10#9#9'AND (CAST(JDI.Punch_Inst_Co' +
      'mmitDate AS DATE) BETWEEN CAST(@STARTDATE AS DATE) AND CAST(@END' +
      'DATE AS DATE))'#13#10#9#9'AND (ISNULL(JDI.Sales_Class,'#39#39') NOT LIKE '#39'CC'#39')' +
      #13#10#9#9'AND (JDI.CabInstall_Complete LIKE '#39'No'#39')'#13#10#9#9'AND (C.WeekDays N' +
      'OT LIKE '#39'Sunday'#39')) JD'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT JobID'#13#10#9#9#9',C' +
      'ASE WHEN MAX(CASE WHEN Completed IS NULL THEN 1 ELSE 0 END) = 0 ' +
      'THEN MAX(COMPLETED) END AS Last_WO_Completed'#13#10#9#9#9',CASE '#13#10#9#9#9#9'WHE' +
      'N JobID IS NOT NULL AND CASE '#13#10#9#9#9#9#9#9'WHEN MAX(CASE WHEN Complete' +
      'd IS NULL THEN 1 ELSE 0 END) = 0 THEN MAX(Completed)'#13#10#9#9#9#9#9#9'END ' +
      'IS NOT NULL'#13#10#9#9#9#9#9'THEN '#39'Complete'#39#13#10#9#9#9#9'WHEN JobID IS NOT NULL'#13#10#9 +
      #9#9#9#9'AND MAX(Completed) IS NULL'#13#10#9#9#9#9#9'THEN '#39'Incomplete'#39#13#10#9#9#9#9'END ' +
      'AS WO_Completed'#13#10#9#9#9',CASE '#13#10#9#9#9#9'WHEN MAX(CASE WHEN WO_Delivery_C' +
      'omplete IS NULL THEN 1 ELSE 0 END) = 0'#13#10#9#9#9#9#9'THEN MAX(WO_Deliver' +
      'y_Complete)'#13#10#9#9#9#9'END AS Last_WO_Delivered'#13#10#9#9#9',CASE '#13#10#9#9#9#9'WHEN J' +
      'obID IS NOT NULL'#13#10#9#9#9#9#9'AND CASE '#13#10#9#9#9#9#9#9'WHEN MAX(CASE WHEN WO_De' +
      'livery_Complete IS NULL THEN 1 ELSE 0 END) = 0'#13#10#9#9#9#9#9#9#9'THEN MAX(' +
      'WO_Delivery_Complete)'#13#10#9#9#9#9#9#9'END IS NOT NULL'#13#10#9#9#9#9#9'THEN '#39'Complet' +
      'e'#39#13#10#9#9#9#9'WHEN JobID IS NOT NULL AND MAX(WO_Delivery_Complete) IS ' +
      'NULL THEN '#39'Incomplete'#39#13#10#9#9#9#9'END AS WO_Delivered'#13#10#9#9'FROM dbo.Work' +
      'orders'#13#10#9#9'GROUP BY JobID'#13#10#9#9') AS WOComplete ON JD.ID = WOComplet' +
      'e.JobID'#13#10#9'LEFT OUTER JOIN dbo.Scorecards PLS ON JD.ID = PLS.KeyI' +
      'D AND PLS.Type = '#39'Punchlist'#39#13#10#9'LEFT OUTER JOIN dbo.Scorecards IN' +
      'S ON JD.ID = INS.KeyID AND INS.Type LIKE '#39'Install'#39#13#10
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 248
    Top = 232
  end
  object dsPunchlist: TDataSource
    DataSet = qryPunchlist
    Left = 248
    Top = 288
  end
  object qryPunchListwithAllSubDepts: TADODataSet
    Connection = dmScorecard.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10#13#10'SELECT TOP (100) PERCENT JD.ID'#13#10#9',JD.JobNum'#13#10#9 +
      ',JD.Part'#13#10#9',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD' +
      '.Job_Location'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Committed_Delivery_Date'#13 +
      #10#9',JD.Closed_by_Delivery'#13#10#9',JD.Committed_CabInstall'#13#10#9',JD.Closed' +
      '_by_CabInstall'#13#10#9',JD.Percent_Finish'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.Pu' +
      'nch_Inst_CommitDate'#13#10#9',JD.Punch_Inst_CompleteDate'#13#10#9',PLS.Complet' +
      'e'#13#10#9',PLS.CompletePercent'#13#10#9',PLS.Score_LoggedInBy'#13#10#9',PLS.Score_Lo' +
      'ggedInDate'#13#10#9',PLS.Check_Sales'#13#10#9',PLS.Check_Mfg'#13#10#9',PLS.Check_OS'#13#10 +
      #9',PLS.Check_Customer'#13#10#9',PLS.Percent_Sales'#13#10#9',PLS.Percent_Mfg'#13#10#9',' +
      'PLS.Percent_OS'#13#10#9',PLS.Percent_Vendor'#13#10#9',PLS.Missing_Items'#13#10#9',PLS' +
      '.Missing_Comments'#13#10#9',PLS.Missing_Reasons'#13#10#9',PLS.Type'#13#10#9',JD.Insta' +
      'llCrew'#13#10#9',INS.Missing_Items AS Missing_Items_Install'#13#10#9',INS.Miss' +
      'ing_Comments AS Missing_Comments_Install'#13#10#9',INS.Missing_Reasons ' +
      'AS Missing_Reasons_Install'#13#10#9',INS.Complete AS Complete_Install'#13#10 +
      #9',INS.CompletePercent AS CompletePercent_Install'#13#10#9',PLS.Percent_' +
      'Cust'#13#10#9',JD.ErrorCount'#13#10#9',WOComplete.Last_WO_Completed'#13#10#9',WOCompl' +
      'ete.WO_Completed'#13#10#9',WOComplete.Last_WO_Delivered'#13#10#9',WOComplete.W' +
      'O_Delivered'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',RTRIM(ISNULL' +
      '(CTL.Street_Num,'#39#39')) + '#39' '#39',LTRIM(ISNULL(CTL.Street_Name,'#39#39')) AS ' +
      'Address'#13#10#9',PLS.Check_Vendor'#13#10#9',(SELECT STUFF(('#13#10#9#9'SELECT '#39', '#39' + ' +
      'ESB.Description'#13#10#9#9'FROM CompanyErrors CE'#13#10#9#9'LEFT JOIN ErrorSubDe' +
      'partments ESB '#13#10#9#9#9'ON ESB.DeptID = CE.MainDept '#13#10#9#9'   AND ESB.Su' +
      'bDeptID = CE.SubDept'#13#10#9#9'WHERE CE.pcJobDataID = JD.ID'#13#10#9#9'  AND CE' +
      '.MainDept = 2'#13#10#9#9'  AND LEN(ESB.Description) > 0'#13#10#9#9'GROUP BY ESB.' +
      'Description'#13#10#9#9'FOR XML PATH('#39#39'), TYPE'#13#10#9').value('#39'.'#39', '#39'NVARCHAR(M' +
      'AX)'#39'), 1, 2, '#39#39')) AS AllSubDept'#13#10#9',PLS.Score_LoggedInBy AS Punch' +
      'listScoredBy'#13#10#9',PLS.Score_LoggedInDate AS PunchlistScoredDate'#13#10#9 +
      ',INS.Score_LoggedInBy AS InstallScoredBy'#13#10#9',INS.Score_LoggedInDa' +
      'te AS InstallScoredDate'#13#10'FROM dbo.PCJobData JD'#13#10#9'INNER JOIN dbo.' +
      'customteamlog CTL ON JD.ID = CTL.jobnum'#13#10'LEFT OUTER JOIN ('#13#10#9'SEL' +
      'ECT JobID'#13#10#9#9',CASE '#13#10#9#9#9'WHEN MAX(CASE '#13#10#9#9#9#9#9#9'WHEN Completed IS ' +
      'NULL'#13#10#9#9#9#9#9#9#9'THEN 1'#13#10#9#9#9#9#9#9'ELSE 0'#13#10#9#9#9#9#9#9'END) = 0'#13#10#9#9#9#9'THEN MAX(' +
      'COMPLETED)'#13#10#9#9#9'END AS Last_WO_Completed'#13#10#9#9',CASE '#13#10#9#9#9'WHEN JobID' +
      ' IS NOT NULL'#13#10#9#9#9#9'AND CASE '#13#10#9#9#9#9#9'WHEN MAX(CASE '#13#10#9#9#9#9#9#9#9#9'WHEN C' +
      'ompleted IS NULL'#13#10#9#9#9#9#9#9#9#9#9'THEN 1'#13#10#9#9#9#9#9#9#9#9'ELSE 0'#13#10#9#9#9#9#9#9#9#9'END) ' +
      '= 0'#13#10#9#9#9#9#9#9'THEN MAX(Completed)'#13#10#9#9#9#9#9'END IS NOT NULL'#13#10#9#9#9#9'THEN '#39 +
      'Complete'#39#13#10#9#9#9'WHEN JobID IS NOT NULL'#13#10#9#9#9#9'AND MAX(Completed) IS ' +
      'NULL'#13#10#9#9#9#9'THEN '#39'Incomplete'#39#13#10#9#9#9'END AS WO_Completed'#13#10#9#9',CASE '#13#10#9 +
      #9#9'WHEN MAX(CASE '#13#10#9#9#9#9#9#9'WHEN WO_Delivery_Complete IS NULL'#13#10#9#9#9#9#9 +
      #9#9'THEN 1'#13#10#9#9#9#9#9#9'ELSE 0'#13#10#9#9#9#9#9#9'END) = 0'#13#10#9#9#9#9'THEN MAX(WO_Delivery' +
      '_Complete)'#13#10#9#9#9'END AS Last_WO_Delivered'#13#10#9#9',CASE '#13#10#9#9#9'WHEN JobID' +
      ' IS NOT NULL'#13#10#9#9#9#9'AND CASE '#13#10#9#9#9#9#9'WHEN MAX(CASE '#13#10#9#9#9#9#9#9#9#9'WHEN W' +
      'O_Delivery_Complete IS NULL'#13#10#9#9#9#9#9#9#9#9#9'THEN 1'#13#10#9#9#9#9#9#9#9#9'ELSE 0'#13#10#9#9 +
      #9#9#9#9#9#9'END) = 0'#13#10#9#9#9#9#9#9'THEN MAX(WO_Delivery_Complete)'#13#10#9#9#9#9#9'END I' +
      'S NOT NULL'#13#10#9#9#9#9'THEN '#39'Complete'#39#13#10#9#9#9'WHEN JobID IS NOT NULL'#13#10#9#9#9#9 +
      'AND MAX(WO_Delivery_Complete) IS NULL'#13#10#9#9#9#9'THEN '#39'Incomplete'#39#13#10#9#9 +
      #9'END AS WO_Delivered'#13#10#9'FROM dbo.Workorders'#13#10#9'GROUP BY JobID'#13#10#9') ' +
      'AS WOComplete ON JD.ID = WOComplete.JobID'#13#10#9'LEFT OUTER JOIN dbo.' +
      'Scorecards PLS ON JD.ID = PLS.KeyID AND PLS.Type = '#39'Punchlist'#39#13#10 +
      #9'LEFT OUTER JOIN dbo.Scorecards INS ON JD.ID = INS.KeyID AND INS' +
      '.Type LIKE '#39'Install'#39#13#10#9'LEFT OUTER JOIN dbo.Calendar C ON JD.Punc' +
      'h_Inst_CommitDate = C.CalendarDays'#13#10'WHERE JD.JobNum <> '#39'888'#39' AND' +
      ' (((ISNULL(JD.Sales_Class,'#39#39') NOT LIKE '#39'CC'#39')'#13#10#9'AND (JD.JobNum NO' +
      'T LIKE '#39'999'#39')'#13#10#9'AND (C.WeekDays NOT LIKE '#39'Sunday'#39')'#13#10#9'AND (JD.Cab' +
      'Install_Complete LIKE '#39'No'#39')'#13#10#9'AND (JD.Punch_Inst_CommitDate BETW' +
      'EEN @STARTDATE AND @ENDDATE)))'
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 160
    Top = 368
  end
end
