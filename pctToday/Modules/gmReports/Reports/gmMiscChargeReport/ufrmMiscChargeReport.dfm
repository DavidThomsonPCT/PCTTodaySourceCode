inherited frmMiscChargeReport: TfrmMiscChargeReport
  Left = 2104
  Top = 53
  Caption = 'Misc Charge Report'
  ClientHeight = 805
  ClientWidth = 1503
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1521
  ExplicitHeight = 846
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 786
    Width = 1503
    ExplicitTop = 786
    ExplicitWidth = 1503
  end
  object grdMisc: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1503
    Height = 745
    Align = alClient
    TabOrder = 1
    OnActiveTabChanged = grdMiscActiveTabChanged
    object tvMiscSent: TcxGridDBTableView
      OnMouseDown = tvMiscSentMouseDown
      OnEditing = tvMiscSentEditing
      DataController.DataSource = dsMiscSent
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvMiscSentContractor
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvMiscSentwoFinalizedAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvMiscSentContractor
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvMiscSentwoFinalizedAmount
        end>
      DataController.OnCompare = tvMiscChargeReportGridFDDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMiscChargeReport.styOddRow
      OnCustomDrawColumnHeader = tvMiscSentCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvMiscSentCustomDrawGroupCell
      object tvMiscSentID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscSentwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscSentJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscSentPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvMiscSentContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvMiscSentJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvMiscSentSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscSentServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMiscSentwoclass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woclass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscSentwoFinalizedAmount: TcxGridDBColumn
        Caption = 'Billing Amount'
        DataBinding.FieldName = 'woFinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvMiscSentwoPaymentReceived: TcxGridDBColumn
        Caption = 'Payment Received'
        DataBinding.FieldName = 'woPaymentReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscSentwoRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'woRegion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscSentwologgedin: TcxGridDBColumn
        Caption = 'Logged in Date'
        DataBinding.FieldName = 'wologgedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscSentwoLinktoMiscChargesDate: TcxGridDBColumn
        Caption = 'Misc Charge Sent Date'
        DataBinding.FieldName = 'woLinktoMiscChargesDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscSentwoLinktoMiscChargesBy: TcxGridDBColumn
        Caption = 'Misc Charge Sent By'
        DataBinding.FieldName = 'woLinktoMiscChargesBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscSentStage_1_Complete_DT: TcxGridDBColumn
        Caption = '1 Customer Request'
        DataBinding.FieldName = 'Stage_1_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscSentDaysBetween1and2: TcxGridDBColumn
        Caption = 'Days Between Stage 1 & 2'
        DataBinding.FieldName = 'DaysBetween1and2'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscSentStage_2_Complete_DT: TcxGridDBColumn
        Caption = '2 Processing Complete'
        DataBinding.FieldName = 'Stage_2_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscSentDaysBetween2and3: TcxGridDBColumn
        Caption = 'Days  Between 2 & 3'
        DataBinding.FieldName = 'DaysBetween2and3'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscSentStage_3_Complete_DT: TcxGridDBColumn
        DataBinding.FieldName = 'Stage_3_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvMiscSentStage_5_Complete_DT: TcxGridDBColumn
        Caption = '5 Scoring Complete'
        DataBinding.FieldName = 'Stage_5_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscSentwoCancel: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'woCancel'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object tvMiscPaid: TcxGridDBTableView
      OnMouseDown = tvMiscSentMouseDown
      OnEditing = tvMiscSentEditing
      DataController.DataSource = dsMiscPaid
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvMiscPaidContractor
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvMiscPaidwoFinalizedAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvMiscPaidContractor
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvMiscPaidwoFinalizedAmount
        end>
      DataController.OnCompare = tvMiscChargeReportGridFDDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMiscChargeReport.styOddRow
      OnCustomDrawColumnHeader = tvMiscSentCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvMiscSentCustomDrawGroupCell
      object tvMiscPaidID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscPaidwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscPaidJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscPaidPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvMiscPaidContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvMiscPaidJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvMiscPaidSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscPaidServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMiscPaidwoclass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woclass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscPaidwoFinalizedAmount: TcxGridDBColumn
        Caption = 'Billing Amount'
        DataBinding.FieldName = 'woFinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvMiscPaidwoPaymentReceived: TcxGridDBColumn
        Caption = 'Payment Received'
        DataBinding.FieldName = 'woPaymentReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscPaidwoRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'woRegion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscPaidwologgedin: TcxGridDBColumn
        Caption = 'Logged in Date'
        DataBinding.FieldName = 'wologgedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscPaidwoInvoiceDate: TcxGridDBColumn
        Caption = 'Misc Charge Sent Date'
        DataBinding.FieldName = 'woLinktoMiscChargesDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscPaidwoLinktoMiscChargesBy: TcxGridDBColumn
        Caption = 'Misc Charge Sent By'
        DataBinding.FieldName = 'woLinktoMiscChargesBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscPaidStage_1_Complete_DT: TcxGridDBColumn
        Caption = '1 Customer Request'
        DataBinding.FieldName = 'Stage_1_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscPaidDaysBetween1and2: TcxGridDBColumn
        Caption = 'Days Between Stage 1 & 2'
        DataBinding.FieldName = 'DaysBetween1and2'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscPaidStage_2_Complete_DT: TcxGridDBColumn
        Caption = '2 Processing Complete'
        DataBinding.FieldName = 'Stage_2_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscPaidDaysBetween2and3: TcxGridDBColumn
        Caption = 'Days  Between 2 & 3'
        DataBinding.FieldName = 'DaysBetween2and3'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscPaidStage_3_Complete_DT: TcxGridDBColumn
        DataBinding.FieldName = 'Stage_3_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvMiscPaidStage_5_Complete_DT: TcxGridDBColumn
        Caption = '5 Scoring Complete'
        DataBinding.FieldName = 'Stage_5_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscPaidwoCancel: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'woCancel'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object tvMiscCancel: TcxGridDBTableView
      OnMouseDown = tvMiscSentMouseDown
      OnEditing = tvMiscSentEditing
      DataController.DataSource = dsMiscCancel
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvMiscCancelContractor
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvMiscCancelwoFinalizedAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvMiscCancelContractor
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvMiscCancelwoFinalizedAmount
        end>
      DataController.OnCompare = tvMiscChargeReportGridFDDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMiscChargeReport.styOddRow
      OnCustomDrawColumnHeader = tvMiscSentCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvMiscSentCustomDrawGroupCell
      object tvMiscCancelID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscCancelwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscCancelJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscCancelPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvMiscCancelContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvMiscCancelJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvMiscCancelSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscCancelServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMiscCancelwoclass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woclass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscCancelwoFinalizedAmount: TcxGridDBColumn
        Caption = 'Billing Amount'
        DataBinding.FieldName = 'woFinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMiscCancelwoPaymentReceived: TcxGridDBColumn
        Caption = 'Payment Received'
        DataBinding.FieldName = 'woPaymentReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscCancelwoRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'woRegion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscCancelwologgedin: TcxGridDBColumn
        Caption = 'Logged in Date'
        DataBinding.FieldName = 'wologgedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscCancelwoInvoiceDate: TcxGridDBColumn
        Caption = 'Misc Charge Sent Date'
        DataBinding.FieldName = 'woLinktoMiscChargesDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscCancelwoLinktoMiscChargesBy: TcxGridDBColumn
        Caption = 'Misc Charge Sent By'
        DataBinding.FieldName = 'woLinktoMiscChargesBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscCancelStage_1_Complete_DT: TcxGridDBColumn
        Caption = '1 Customer Request'
        DataBinding.FieldName = 'Stage_1_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscCancelDaysBetween1and2: TcxGridDBColumn
        Caption = 'Days Between Stage 1 & 2'
        DataBinding.FieldName = 'DaysBetween1and2'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscCancelStage_2_Complete_DT: TcxGridDBColumn
        Caption = '2 Processing Complete'
        DataBinding.FieldName = 'Stage_2_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscCancelDaysBetween2and3: TcxGridDBColumn
        Caption = 'Days  Between 2 & 3'
        DataBinding.FieldName = 'DaysBetween2and3'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscCancelStage_3_Complete_DT: TcxGridDBColumn
        DataBinding.FieldName = 'Stage_3_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvMiscCancelStage_5_Complete_DT: TcxGridDBColumn
        Caption = '5 Scoring Complete'
        DataBinding.FieldName = 'Stage_5_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMiscCancelwoCancel: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'woCancel'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object tvShipped: TcxGridDBTableView
      OnMouseDown = tvMiscSentMouseDown
      OnEditing = tvMiscSentEditing
      DataController.DataSource = dsShipped
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvShippedContractor
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvShippedwoFinalizedAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvShippedContractor
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvShippedwoFinalizedAmount
        end>
      DataController.OnCompare = tvMiscChargeReportGridFDDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMiscChargeReport.styOddRow
      OnCustomDrawColumnHeader = tvMiscSentCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvMiscSentCustomDrawGroupCell
      object tvShippedID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvShippedwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvShippedJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvShippedPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvShippedContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvShippedJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvShippedSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvShippedServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvShippedwoclass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woclass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShippedwoFinalizedAmount: TcxGridDBColumn
        Caption = 'Billing Amount'
        DataBinding.FieldName = 'woFinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvShippedwoPaymentReceived: TcxGridDBColumn
        Caption = 'Payment Received'
        DataBinding.FieldName = 'woPaymentReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvShippedwoRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'woRegion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvShippedwologgedin: TcxGridDBColumn
        Caption = 'Logged in Date'
        DataBinding.FieldName = 'wologgedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvShippedwoInvoiceDate: TcxGridDBColumn
        Caption = 'Misc Charge Sent Date'
        DataBinding.FieldName = 'woLinktoMiscChargesDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvShippedwoLinktoMiscChargesBy: TcxGridDBColumn
        Caption = 'Misc Charge Sent By'
        DataBinding.FieldName = 'woLinktoMiscChargesBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvShippedStage_1_Complete_DT: TcxGridDBColumn
        Caption = '1 Customer Request'
        DataBinding.FieldName = 'Stage_1_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvShippedDaysBetween1and2: TcxGridDBColumn
        Caption = 'Days Between Stage 1 & 2'
        DataBinding.FieldName = 'DaysBetween1and2'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvShippedStage_2_Complete_DT: TcxGridDBColumn
        Caption = '2 Processing Complete'
        DataBinding.FieldName = 'Stage_2_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvShippedDaysBetween2and3: TcxGridDBColumn
        Caption = 'Days  Between 2 & 3'
        DataBinding.FieldName = 'DaysBetween2and3'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvShippedStage_3_Complete_DT: TcxGridDBColumn
        DataBinding.FieldName = 'Stage_3_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvShippedStage_5_Complete_DT: TcxGridDBColumn
        Caption = '5 Scoring Complete'
        DataBinding.FieldName = 'Stage_5_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvShippedwoCancel: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'woCancel'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvShippedApptCompleteDate: TcxGridDBColumn
        Caption = 'Appt. Complete Date'
        DataBinding.FieldName = 'woappt_completedate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvMiscSent: TcxGridLevel
      Caption = 'Sent'
      GridView = tvMiscSent
      Visible = False
    end
    object lvMiscPaid: TcxGridLevel
      Caption = 'Paid'
      GridView = tvMiscPaid
    end
    object lvShipped: TcxGridLevel
      Caption = 'Shipped'
      GridView = tvShipped
      Visible = False
    end
    object lvMiscCancel: TcxGridLevel
      Caption = 'Cancelled'
      GridView = tvMiscCancel
      Visible = False
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1503
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 512
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMiscChargeReport.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMisc
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMisc
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMisc
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMisc
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 297
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
      object btnSentRange: TToolButton
        Left = 336
        Top = 0
        Hint = 'Enter Sent Date Range'
        Caption = 'Date Range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnSentRangeClick
      end
      object ToolButton4: TToolButton
        Left = 375
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnPaidRange: TToolButton
        Left = 383
        Top = 0
        Hint = 'Enter Paid Date Range'
        Caption = 'btnPaidRange'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnPaidRangeClick
      end
      object btnShippedRange: TToolButton
        Left = 422
        Top = 0
        Hint = 'Enter Shipped Date Range'
        Caption = 'btnShippedRange'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnShippedRangeClick
      end
      object btnCancelledRange: TToolButton
        Left = 461
        Top = 0
        Hint = 'Enter Cancelled Date Range'
        Caption = 'btnCancelledRange'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnCancelledRangeClick
      end
    end
    object lblSentRange: TcxLabel
      Left = 632
      Top = 7
      Hint = 'Sent'
      Caption = 'Start Date: 1/1/2007 '
      ParentShowHint = False
      ShowHint = True
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      Visible = False
      AnchorX = 686
      AnchorY = 16
    end
    object lblPaidRange: TcxLabel
      Left = 760
      Top = 7
      Hint = 'Paid'
      Caption = 'Start Date: 1/1/2007 '
      ParentShowHint = False
      ShowHint = True
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 2
      Visible = False
      AnchorX = 814
      AnchorY = 16
    end
    object lblCancelledRange: TcxLabel
      Left = 874
      Top = 7
      Hint = 'Cancelled'
      Caption = 'Start Date: 1/1/2007 '
      ParentShowHint = False
      ShowHint = True
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 3
      Visible = False
      AnchorX = 928
      AnchorY = 16
    end
    object lblShippedRange: TcxLabel
      Left = 1002
      Top = 7
      Hint = 'Cancelled'
      Caption = 'Start Date: 1/1/2007 '
      ParentShowHint = False
      ShowHint = True
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 4
      Visible = False
      AnchorX = 1056
      AnchorY = 16
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 618
    Top = 172
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 639
    Top = 220
  end
  inherited tmrCheckUpdate: TTimer
    Left = 590
    Top = 124
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 667
    Top = 268
  end
  object dsMiscSent: TDataSource
    DataSet = qryMiscSent
    Left = 80
    Top = 352
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 696
    Top = 316
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdMisc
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
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45530.332305023150000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 224
    Top = 200
  end
  object qryMiscSent: TFDQuery
    Connection = dmMiscChargeReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :DateStart'
      'DECLARE @ENDDATE DATETIME = :DateEnd'
      'SELECT '
      #9'W.ID'
      #9',W.wonum '
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial'
      #9',JD.Services'
      #9',W.woclass'
      #9',W.woFinalizedAmount'
      #9',W.woPaymentReceived'
      #9',W.woRegion'
      #9',W.wologgedin'
      #9',W.woLinktoMiscChargesDate'
      #9',W.woLinktoMiscChargesBy'
      #9',W.Stage_1_Complete_DT'
      
        #9',DATEDIFF(dd,W.Stage_1_Complete_DT,W.Stage_2_Complete_DT) AS Da' +
        'ysBetween1and2 '
      #9',W.Stage_2_Complete_DT'
      
        #9',DATEDIFF(dd,W.Stage_2_Complete_DT,W.Stage_3_Complete_DT) AS Da' +
        'ysBetween2and3 '
      #9',W.Stage_3_Complete_DT'
      #9',W.Stage_5_Complete_DT'
      #9',W.woCancel'
      'FROM workorder W'
      
        #9'LEFT OUTER JOIN (SELECT JD.ID, JD.JobNum, JD.Part, JD.Job_Name,' +
        ' JD.Sales_Initial, C.Name AS Contractor, JD.Services FROM PCJobD' +
        'ata JD LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID) J' +
        'D ON JD.ID = W.woJobID'
      'WHERE W.woclass IN ('#39'Misc'#39','#39'Misc-D'#39')'
      
        #9'AND CAST(W.woLinktoMiscChargesDate AS DATE) BETWEEN CAST(@START' +
        'DATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      '')
    Left = 80
    Top = 296
    ParamData = <
      item
        Name = 'DATESTART'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATEEND'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object pmPeriod: TPopupMenu
    Left = 432
    Top = 258
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      OnClick = GroupByDayMeetClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
      OnClick = GroupByWeekMeetClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
      OnClick = GroupByMonthMeetClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
      OnClick = GroupByQuarterMeetClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
      OnClick = GroupYearMeetClick
    end
    object MenuItem1: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object imgSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 16908752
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
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdMisc
    PopupMenus = <>
    Left = 496
    Top = 258
  end
  object qryMiscPaid: TFDQuery
    Connection = dmMiscChargeReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :DateStart'
      'DECLARE @ENDDATE DATETIME = :DateEnd'
      'SELECT '
      #9'W.ID'
      #9',W.wonum '
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial'
      #9',JD.Services'
      #9',W.woclass'
      #9',W.woFinalizedAmount'
      #9',W.woPaymentReceived'
      #9',W.woRegion'
      #9',W.wologgedin'
      #9',W.woLinktoMiscChargesDate'
      ' '#9',W.woLinktoMiscChargesBy'
      #9',W.Stage_1_Complete_DT'
      
        #9',DATEDIFF(dd,W.Stage_1_Complete_DT,W.Stage_2_Complete_DT) AS Da' +
        'ysBetween1and2 '
      #9',W.Stage_2_Complete_DT'
      
        #9',DATEDIFF(dd,W.Stage_2_Complete_DT,W.Stage_3_Complete_DT) AS Da' +
        'ysBetween2and3 '
      #9',W.Stage_3_Complete_DT'
      #9',W.Stage_5_Complete_DT'
      #9',W.woCancel'
      'FROM workorder W'
      
        #9'LEFT OUTER JOIN (SELECT JD.ID, JD.JobNum, JD.Part, JD.Job_Name,' +
        ' JD.Sales_Initial, C.Name AS Contractor, JD.Services FROM PCJobD' +
        'ata JD LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID) J' +
        'D ON JD.ID = W.woJobID'
      'WHERE --W.woclass IN ('#39'Misc'#39','#39'Misc-D'#39') AND '
      
        #9'CAST(W.woPaymentReceived AS DATE) BETWEEN CAST(@STARTDATE AS DA' +
        'TE) AND CAST(@ENDDATE AS DATE) AND '
      #9'woFinalizedDate IS NOT NULL AND'
      #9'W.woCancel IS NULL AND '
      #9'(JD.JobNum <> '#39'999'#39') AND'
      #9'(JD.JobNum <> '#39'1000'#39')')
    Left = 154
    Top = 296
    ParamData = <
      item
        Name = 'DATESTART'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATEEND'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsMiscPaid: TDataSource
    DataSet = qryMiscPaid
    Left = 154
    Top = 352
  end
  object qryMiscCancel: TFDQuery
    Connection = dmMiscChargeReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :DateStart'
      'DECLARE @ENDDATE DATETIME = :DateEnd'
      'SELECT '
      #9'W.ID'
      #9',W.wonum '
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial'
      #9',JD.Services'
      #9',W.woclass'
      #9',W.woFinalizedAmount'
      #9',W.woPaymentReceived'
      #9',W.woRegion'
      #9',W.wologgedin'
      #9',W.woLinktoMiscChargesDate'
      #9',W.woLinktoMiscChargesBy'
      #9',W.Stage_1_Complete_DT'
      
        #9',DATEDIFF(dd,W.Stage_1_Complete_DT,W.Stage_2_Complete_DT) AS Da' +
        'ysBetween1and2 '
      #9',W.Stage_2_Complete_DT'
      
        #9',DATEDIFF(dd,W.Stage_2_Complete_DT,W.Stage_3_Complete_DT) AS Da' +
        'ysBetween2and3 '
      #9',W.Stage_3_Complete_DT'
      #9',W.Stage_5_Complete_DT'
      #9',W.woCancel'
      'FROM workorder W'
      
        #9'LEFT OUTER JOIN (SELECT JD.ID, JD.JobNum, JD.Part, JD.Job_Name,' +
        ' JD.Sales_Initial, C.Name AS Contractor, JD.Services FROM PCJobD' +
        'ata JD LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID) J' +
        'D ON JD.ID = W.woJobID'
      'WHERE W.woclass IN ('#39'Misc'#39','#39'Misc-D'#39')'
      #9'AND W.woCancel BETWEEN @STARTDATE AND @ENDDATE'
      '')
    Left = 304
    Top = 296
    ParamData = <
      item
        Name = 'DATESTART'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATEEND'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsMiscCancel: TDataSource
    DataSet = qryMiscCancel
    Left = 304
    Top = 352
  end
  object qryShipped: TFDQuery
    Connection = dmMiscChargeReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :DateStart'
      'DECLARE @ENDDATE DATETIME = :DateEnd'
      'SELECT '
      #9'W.ID'
      #9',W.wonum '
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial'
      #9',JD.Services'
      #9',W.woclass'
      #9',W.woFinalizedAmount'
      #9',W.woPaymentReceived'
      #9',W.woRegion'
      #9',W.wologgedin'
      #9',W.woLinktoMiscChargesDate'
      #9',W.woLinktoMiscChargesBy'
      #9',W.Stage_1_Complete_DT'
      
        #9',DATEDIFF(dd,W.Stage_1_Complete_DT,W.Stage_2_Complete_DT) AS Da' +
        'ysBetween1and2 '
      #9',W.Stage_2_Complete_DT'
      
        #9',DATEDIFF(dd,W.Stage_2_Complete_DT,W.Stage_3_Complete_DT) AS Da' +
        'ysBetween2and3 '
      #9',W.Stage_3_Complete_DT'
      #9',W.Stage_5_Complete_DT'
      #9',W.woCancel'
      #9',W.woappt_completedate'
      
        ' '#9',CASE WHEN ISNULL(W.woNoBilling,0) = 0 THEN '#39'Yes'#39' ELSE '#39'No'#39' EN' +
        'D AS woNoBilling'
      'FROM workorder W'
      
        #9'LEFT OUTER JOIN (SELECT JD.ID, JD.JobNum, JD.Part, JD.Job_Name,' +
        ' JD.Sales_Initial, C.Name AS Contractor, JD.Services FROM PCJobD' +
        'ata JD LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID) J' +
        'D ON JD.ID = W.woJobID'
      'WHERE W.woappt_completedate BETWEEN @STARTDATE AND @ENDDATE AND '
      #9'ISNULL(W.woNoBilling,0) = 0'
      '')
    Left = 229
    Top = 296
    ParamData = <
      item
        Name = 'DATESTART'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATEEND'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsShipped: TDataSource
    DataSet = qryShipped
    Left = 229
    Top = 352
  end
end
