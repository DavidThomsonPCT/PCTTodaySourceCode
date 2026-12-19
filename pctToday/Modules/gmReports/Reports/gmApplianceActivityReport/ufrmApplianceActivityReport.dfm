inherited frmApplianceActivityReport: TfrmApplianceActivityReport
  Left = 2104
  Top = 53
  Caption = 'Appliance Activity Report'
  ClientHeight = 818
  ClientWidth = 1299
  Position = poOwnerFormCenter
  ExplicitWidth = 1313
  ExplicitHeight = 858
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 799
    Width = 1299
    ExplicitTop = 798
    ExplicitWidth = 1295
  end
  object pnlMain: TPanel [1]
    Left = 0
    Top = 41
    Width = 1299
    Height = 758
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1295
    ExplicitHeight = 757
    object grdSalesActive: TcxGrid
      Left = 1
      Top = 1
      Width = 1297
      Height = 756
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      OnActiveTabChanged = grdSalesActiveActiveTabChanged
      ExplicitWidth = 1293
      ExplicitHeight = 755
      object tvActiveFinalized: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsActiveFinalized
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveFinalizedBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveFinalizedFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveFinalizedSaleAmount
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiveFinalizedBidDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiveFinalizedFinalizedDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiveFinalizedSaleDate
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skAverage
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
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveFinalizedBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveFinalizedFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveFinalizedSaleAmount
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiveFinalizedBidDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiveFinalizedFinalizedDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiveFinalizedSaleDate
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skAverage
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmApplianceActivityReport.styOddRow
        OnCustomDrawColumnHeader = tvActiveBidsCustomDrawColumnHeader
        object tvActiveFinalizedJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvActiveFinalizedJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveFinalizedPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvActiveFinalizedTotalTimeOnJob: TcxGridDBColumn
          Caption = 'Time on Job (Design Eng)'
          DataBinding.FieldName = 'TotalTimeOnJob'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveFinalizedTotalTimeOnJobEng: TcxGridDBColumn
          Caption = 'Time on Job (Sales Eng)'
          DataBinding.FieldName = 'TotalTimeOnJobEng'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveFinalizedSales_Class: TcxGridDBColumn
          Caption = 'Sales Class'
          DataBinding.FieldName = 'Sales_Class'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvActiveFinalizedbidtype: TcxGridDBColumn
          Caption = 'Markets'
          DataBinding.FieldName = 'bidtype'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveFinalizedContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedArchitect: TcxGridDBColumn
          Caption = 'Architect'
          DataBinding.FieldName = 'ArchitectID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBusiness
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedDesigner: TcxGridDBColumn
          Caption = 'Designer'
          DataBinding.FieldName = 'DesignerID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBusiness
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedSales_Initial: TcxGridDBColumn
          Caption = 'Sales Initial'
          DataBinding.FieldName = 'Sales_Initial'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveFinalizedBuyer: TcxGridDBColumn
          DataBinding.FieldName = 'Buyer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedJobStage: TcxGridDBColumn
          Caption = 'Appliance Stage'
          DataBinding.FieldName = 'ApplianceStage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveFinalizedBidDate: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'BidDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveFinalizedBidAmount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'BidAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveFinalizedSaleDate: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'SaleDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveFinalizedSaleAmount: TcxGridDBColumn
          Caption = 'Sales Amount'
          DataBinding.FieldName = 'SaleAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          Width = 75
        end
        object tvActiveFinalizedFinalizedDate: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'FinalizedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveFinalizedFinalizedAmount: TcxGridDBColumn
          Caption = 'Finalized Amount'
          DataBinding.FieldName = 'FinalizedAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvActiveFinalizedShippedDate: TcxGridDBColumn
          Caption = 'Shipped Date'
          DataBinding.FieldName = 'ShippedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveFinalizedLostBidDate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'LostBidDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveFinalizedLostBidReason: TcxGridDBColumn
          Caption = 'Lost Bid Reason'
          DataBinding.FieldName = 'LostBidReason'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedawardedto: TcxGridDBColumn
          Caption = 'Awarded To'
          DataBinding.FieldName = 'LostBid_AwardedTo'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedLostSaleDate: TcxGridDBColumn
          Caption = 'Lost Sale Date'
          DataBinding.FieldName = 'LostSaleDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object tvActiveBids: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsActiveBids
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveBidsBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveBidsFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveBidsSaleAmount
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiveBidsBidDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiveBidsFinalizedDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiveBidsSaleDate
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveBidsBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveBidsFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveBidsSaleAmount
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiveBidsBidDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiveBidsFinalizedDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiveBidsSaleDate
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmApplianceActivityReport.styOddRow
        OnCustomDrawColumnHeader = tvActiveBidsCustomDrawColumnHeader
        object tvActiveBidsJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvActiveBidsJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveBidsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvActiveBidsTotalTimeOnJob: TcxGridDBColumn
          Caption = 'Time on Job (Design Eng)'
          DataBinding.FieldName = 'TotalTimeOnJob'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveBidsTotalTimeOnJobEng: TcxGridDBColumn
          Caption = 'Time on Job (Sales Eng)'
          DataBinding.FieldName = 'TotalTimeOnJobEng'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveBidsSales_Class: TcxGridDBColumn
          Caption = 'Sales Class'
          DataBinding.FieldName = 'Sales_Class'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvActiveBidsbidtype: TcxGridDBColumn
          Caption = 'Markets'
          DataBinding.FieldName = 'bidtype'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveBidsContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsArchitect: TcxGridDBColumn
          Caption = 'Architect'
          DataBinding.FieldName = 'ArchitectID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBusiness
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsDesigner: TcxGridDBColumn
          Caption = 'Designer'
          DataBinding.FieldName = 'DesignerID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBusiness
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsSales_Initial: TcxGridDBColumn
          Caption = 'Sales Initial'
          DataBinding.FieldName = 'Sales_Initial'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveBidsBuyer: TcxGridDBColumn
          DataBinding.FieldName = 'Buyer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsJobStage: TcxGridDBColumn
          Caption = 'Appliance Stage'
          DataBinding.FieldName = 'ApplianceStage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveBidsBidDate: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'BidDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveBidsBidAmount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'BidAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvActiveBidsSaleDate: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'SaleDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveBidsSaleAmount: TcxGridDBColumn
          Caption = 'Sales Amount'
          DataBinding.FieldName = 'SaleAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          Width = 75
        end
        object tvActiveBidsFinalizedDate: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'FinalizedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveBidsFinalizedAmount: TcxGridDBColumn
          Caption = 'Finalized Amount'
          DataBinding.FieldName = 'FinalizedAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveBidsLostBidDate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'LostBidDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveBidsLostBidReason: TcxGridDBColumn
          Caption = 'Lost Bid Reason'
          DataBinding.FieldName = 'LostBidReason'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsawardedto: TcxGridDBColumn
          Caption = 'Awarded To'
          DataBinding.FieldName = 'LostBid_AwardedTo'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsLostSaleDate: TcxGridDBColumn
          Caption = 'Lost Sale Date'
          DataBinding.FieldName = 'LostSaleDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object tvActiveSales: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsActiveSales
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveSalesBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveSalesFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveSalesSaleAmount
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiveSalesBidDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiveSalesFinalizedDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiveSalesSaleDate
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveSalesBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveSalesFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveSalesSaleAmount
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiveSalesBidDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiveSalesFinalizedDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiveSalesSaleDate
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmApplianceActivityReport.styOddRow
        OnCustomDrawColumnHeader = tvActiveBidsCustomDrawColumnHeader
        object tvActiveSalesJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvActiveSalesJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveSalesPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvActiveSalesTotalTimeOnJob: TcxGridDBColumn
          Caption = 'Time on Job (Design Eng)'
          DataBinding.FieldName = 'TotalTimeOnJob'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveSalesTotalTimeOnJobEng: TcxGridDBColumn
          Caption = 'Time on Job (Sales Eng)'
          DataBinding.FieldName = 'TotalTimeOnJobEng'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveSalesSales_Class: TcxGridDBColumn
          Caption = 'Sales Class'
          DataBinding.FieldName = 'Sales_Class'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvActiveSalesbidtype: TcxGridDBColumn
          Caption = 'Markets'
          DataBinding.FieldName = 'bidtype'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveSalesContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesArchitect: TcxGridDBColumn
          Caption = 'Architect'
          DataBinding.FieldName = 'ArchitectID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBusiness
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesDesigner: TcxGridDBColumn
          Caption = 'Designer'
          DataBinding.FieldName = 'DesignerID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBusiness
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesSales_Initial: TcxGridDBColumn
          Caption = 'Sales Initial'
          DataBinding.FieldName = 'Sales_Initial'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveSalesBuyer: TcxGridDBColumn
          DataBinding.FieldName = 'Buyer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesJobStage: TcxGridDBColumn
          Caption = 'Appliance Stage'
          DataBinding.FieldName = 'ApplianceStage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveSalesBidDate: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'BidDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveSalesBidAmount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'BidAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveSalesSaleDate: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'SaleDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveSalesSaleAmount: TcxGridDBColumn
          Caption = 'Sales Amount'
          DataBinding.FieldName = 'SaleAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          Width = 90
        end
        object tvActiveSalesFinalizedDate: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'FinalizedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveSalesFinalizedAmount: TcxGridDBColumn
          Caption = 'Finalized Amount'
          DataBinding.FieldName = 'FinalizedAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveSalesLostBidDate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'LostBidDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveSalesLostBidReason: TcxGridDBColumn
          Caption = 'Lost Bid Reason'
          DataBinding.FieldName = 'LostBidReason'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesawardedto: TcxGridDBColumn
          Caption = 'Awarded To'
          DataBinding.FieldName = 'LostBid_AwardedTo'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesLostSaleDate: TcxGridDBColumn
          Caption = 'Lost Sale Date'
          DataBinding.FieldName = 'LostSaleDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object tvActiveStage: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsActiveStage
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveStageStageAmount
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
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiveStageStageDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveStageStageAmount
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
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiveStageStageDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmApplianceActivityReport.styOddRow
        OnCustomDrawColumnHeader = tvActiveBidsCustomDrawColumnHeader
        object tvActiveStageReportStage: TcxGridDBColumn
          Caption = 'Stage'
          DataBinding.FieldName = 'ReportStage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveStageJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvActiveStageJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveStagePart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvActiveStageStageDate: TcxGridDBColumn
          Caption = 'Stage Date'
          DataBinding.FieldName = 'StageDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageStageAmount: TcxGridDBColumn
          Caption = 'Stage Amount'
          DataBinding.FieldName = 'StageAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageSales_Class: TcxGridDBColumn
          Caption = 'Sales Class'
          DataBinding.FieldName = 'Sales_Class'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvActiveStageLead_Provider: TcxGridDBColumn
          Caption = 'Lead Provider'
          DataBinding.FieldName = 'Lead_Provider'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActiveStageLead_Type: TcxGridDBColumn
          Caption = 'Lead Type'
          DataBinding.FieldName = 'Lead_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActiveStageLead_Category: TcxGridDBColumn
          Caption = 'Lead Category'
          DataBinding.FieldName = 'Lead_Category'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActiveStageLead_Source: TcxGridDBColumn
          Caption = 'Lead Source'
          DataBinding.FieldName = 'Lead_Source'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActiveStageContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageArchitect: TcxGridDBColumn
          Caption = 'Architect'
          DataBinding.FieldName = 'ArchitectID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBusiness
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageDesigner: TcxGridDBColumn
          Caption = 'Designer'
          DataBinding.FieldName = 'DesignerID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBusiness
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageSales_Initial: TcxGridDBColumn
          Caption = 'Cab. Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveStageAppSalesRep: TcxGridDBColumn
          Caption = 'App. Sales Rep'
          DataBinding.FieldName = 'AppSalesRep'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 1
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvActiveStageBuyer: TcxGridDBColumn
          DataBinding.FieldName = 'Buyer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageJobStage: TcxGridDBColumn
          Caption = 'Appliance Stage'
          DataBinding.FieldName = 'ApplianceStage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageBidSentDate: TcxGridDBColumn
          Caption = 'Bid Sent Date'
          DataBinding.FieldName = 'BidSentDate'
          DataBinding.IsNullValueType = True
          Visible = False
        end
        object tvActiveStageBidSentAmount: TcxGridDBColumn
          Caption = 'Bid Sent Amount'
          DataBinding.FieldName = 'BidSentAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageSoldDate: TcxGridDBColumn
          Caption = 'Sold Date'
          DataBinding.FieldName = 'SoldDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageSoldAmount: TcxGridDBColumn
          Caption = 'Sold Amount'
          DataBinding.FieldName = 'SoldAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageFinalizedDate: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'FinalizedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageFinalizeAmount: TcxGridDBColumn
          Caption = 'Finalize Amount'
          DataBinding.FieldName = 'FinalizeAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageMfg_Start: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'Mfg_Start'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageShippedDate: TcxGridDBColumn
          Caption = 'Shipped Date'
          DataBinding.FieldName = 'DeliveryInstall_Complete'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageInstallDate: TcxGridDBColumn
          Caption = 'Install Date'
          DataBinding.FieldName = 'InstallInspected_Complete'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageLostBidDate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'LostBidDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageLostSaleDate: TcxGridDBColumn
          Caption = 'Lost Sale Date'
          DataBinding.FieldName = 'LostSaleDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageLostBidReason: TcxGridDBColumn
          Caption = 'Lost Bid Reason'
          DataBinding.FieldName = 'LostBidReason'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageawardedto: TcxGridDBColumn
          Caption = 'Awarded To'
          DataBinding.FieldName = 'LostBid_AwardedTo'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object lvActiveBids: TcxGridLevel
        Caption = 'Active Bids'
        GridView = tvActiveBids
        Visible = False
      end
      object lvActiveSales: TcxGridLevel
        Caption = 'Active Sales'
        GridView = tvActiveSales
        Visible = False
      end
      object lvActiveFinalized: TcxGridLevel
        Caption = 'Active Finalized'
        GridView = tvActiveFinalized
        Visible = False
      end
      object lvActiveStage: TcxGridLevel
        Caption = 'Active Stage'
        GridView = tvActiveStage
      end
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1299
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 2
    ExplicitWidth = 1295
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 416
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      GradientEndColor = clBtnFace
      Images = dmApplianceActivityReport.imgList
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
        GridLink = grdSalesActive
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesActive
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
        GridLink = grdSalesActive
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesActive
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
        Caption = 'Export to Excel'
        ImageIndex = 15
        OnClick = btnExportClick
      end
      object btnDateRange: TToolButton
        Left = 360
        Top = 0
        Caption = 'Date Range'
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 423
      Top = 10
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
    end
    object Panel1: TPanel
      Left = 1081
      Top = 1
      Width = 217
      Height = 39
      Align = alRight
      Caption = 'Appliance'
      Color = clMoneyGreen
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 2
      ExplicitLeft = 1077
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 374
    Top = 312
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 374
    Top = 366
  end
  inherited tmrCheckUpdate: TTimer
    Left = 374
    Top = 252
  end
  object qryActiveFinalized: TADODataSet
    Connection = dmApplianceActivityReport.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @DATE DATETIME = :Date'#13#10'DECLARE @TOMORROW DATETIME'#13#10#13#10'SE' +
      'T @TOMORROW = DATEADD(dd, 1, @DATE)'#13#10#13#10'SELECT'#13#10#9' JD.ID AS JobID'#13 +
      #10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.TotalTimeOnJob'#13#10#9',JD.TotalTimeOnJo' +
      'bEng'#13#10#9',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.ArchitectID'#13#10#9',JD.' +
      'DesignerID'#13#10#9',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Loca' +
      'tion'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Department'#13#10#9',JD.Mfg_Start'#13#10#9',APS' +
      '.ApplianceStage'#13#10#9',AJ.BidSent_Date AS BidDate'#13#10#9',AJ.BidSent_Amou' +
      'nt AS BidAmount'#13#10#9',AJ.Sold_Date AS SoldDate'#13#10#9',AJ.Sold_Amount So' +
      'ldAmount'#13#10#9',AJ.Finalized_Date AS FinalizedDate'#13#10#9',AJ.Finalized_A' +
      'mount AS FinalizedAmount'#13#10#9',AJ.LostBid_Date AS LostBidDate'#13#10#9',AJ' +
      '.LostBid_Reason AS LostBidReason'#13#10#9',AJ.LostBid_AwardedTo'#13#10#9',AJ.L' +
      'ostSale_Date AS LostSaleDate'#13#10#9',AJ.DeliveryInstall_Complete'#13#10#9',A' +
      'J.InstallInspected_Complete'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Appl' +
      'iance_Jobs AJ ON AJ.JobID = JD.ID'#13#10#9'INNER JOIN vApplianceStage A' +
      'PS ON APS.App_Job_ID = AJ.App_Job_ID'#13#10'WHERE (COALESCE (JD.Sales_' +
      'Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '#13#10'    AND (CONVERT(VARCHAR(10),A' +
      'J.Finalized_Date,120) <= CONVERT(VARCHAR(10),@DATE,120) AND AJ.F' +
      'inalized_Date IS NOT NULL)'#13#10'    AND (CONVERT(VARCHAR(10),AJ.Deli' +
      'veryInstall_Complete,120) > CONVERT(VARCHAR(10),@DATE,120) OR AJ' +
      '.DeliveryInstall_Complete IS NULL)'#13#10'    AND ((NOT CONVERT(VARCHA' +
      'R(10),AJ.LostSale_Date,120) <= CONVERT(VARCHAR(10),@DATE,120)) O' +
      'R AJ.LostSale_Date IS NULL)'#13#10'    AND ((NOT CONVERT(VARCHAR(10),A' +
      'J.LostBid_Date,120) <= CONVERT(VARCHAR(10),@DATE,120)) OR AJ.Los' +
      'tBid_Date IS NULL)'#13#10
    Parameters = <
      item
        Name = 'Date'
        DataType = ftWideString
        Size = 10
        Value = '03/18/2020'
      end>
    Prepared = True
    Left = 800
    Top = 320
  end
  object dsActiveFinalized: TDataSource
    DataSet = qryActiveFinalized
    Left = 800
    Top = 368
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 376
    Top = 424
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Active Bids for Week Ending'
    Version = 0
    Left = 230
    Top = 251
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdSalesActive
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Sales Active Report'
      ReportDocument.CreationDate = 45215.331695439820000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdSalesActive
    PopupMenus = <>
    Left = 230
    Top = 202
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 230
    Top = 298
  end
  object qryBusiness: TADODataSet
    Connection = dmApplianceActivityReport.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT ID, Name FROM Contractor'
    Parameters = <>
    Left = 224
    Top = 385
  end
  object dsBusiness: TDataSource
    DataSet = qryBusiness
    Left = 224
    Top = 441
  end
  object qryActiveSales: TADODataSet
    Connection = dmApplianceActivityReport.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @DATE DATETIME = :Date'#13#10'DECLARE @TOMORROW DATETIME'#13#10#13#10'SE' +
      'T @TOMORROW = DATEADD(dd, 1, @DATE)'#13#10#13#10'SELECT'#13#10#9' JD.ID AS JobID'#13 +
      #10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.TotalTimeOnJob'#13#10#9',JD.TotalTimeOnJo' +
      'bEng'#13#10#9',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.ArchitectID'#13#10#9',JD.' +
      'DesignerID'#13#10#9',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Loca' +
      'tion'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Department'#13#10#9',JD.Mfg_Start'#13#10#9',APS' +
      '.ApplianceStage'#13#10#9',AJ.BidSent_Date AS BidDate'#13#10#9',AJ.BidSent_Amou' +
      'nt AS BidAmount'#13#10#9',AJ.Sold_Date AS SoldDate'#13#10#9',AJ.Sold_Amount So' +
      'ldAmount'#13#10#9',AJ.Finalized_Date AS FinalizedDate'#13#10#9',AJ.Finalized_A' +
      'mount AS FinalizedAmount'#13#10#9',AJ.LostBid_Date AS LostBidDate'#13#10#9',AJ' +
      '.LostBid_Reason AS LostBidReason'#13#10#9',AJ.LostBid_AwardedTo'#13#10#9',AJ.L' +
      'ostSale_Date AS LostSaleDate'#13#10#9',AJ.DeliveryInstall_Complete'#13#10#9',A' +
      'J.InstallInspected_Complete'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Appl' +
      'iance_Jobs AJ ON AJ.JobID = JD.ID'#13#10#9'INNER JOIN vApplianceStage A' +
      'PS ON APS.App_Job_ID = AJ.App_Job_ID'#13#10'WHERE (COALESCE (JD.Sales_' +
      'Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '#13#10'    AND (CONVERT(VARCHAR(10),A' +
      'J.Sold_Date,120) <= CONVERT(VARCHAR(10),@DATE,120) AND AJ.Sold_D' +
      'ate IS NOT NULL)'#13#10'    AND (CONVERT(VARCHAR(10),AJ.Finalized_Date' +
      ',120) > CONVERT(VARCHAR(10),@DATE,120) OR AJ.Finalized_Date IS N' +
      'ULL)'#13#10'    AND ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <=' +
      ' CONVERT(VARCHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'#13#10' ' +
      '   AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVERT' +
      '(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS NULL)'#13#10
    Parameters = <
      item
        Name = 'Date'
        DataType = ftWideString
        Size = 10
        Value = '02/18/2020'
      end>
    Prepared = True
    Left = 604
    Top = 320
  end
  object dsActiveSales: TDataSource
    DataSet = qryActiveSales
    Left = 604
    Top = 368
  end
  object qryActiveBids: TADODataSet
    Connection = dmApplianceActivityReport.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @DATE DATETIME = :Date'#13#10'DECLARE @TOMORROW DATETIME'#13#10#13#10'SE' +
      'T @TOMORROW = DATEADD(dd, 1, @DATE)'#13#10#13#10'SELECT'#13#10#9' JD.ID AS JobID'#13 +
      #10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.TotalTimeOnJob'#13#10#9',JD.TotalTimeOnJo' +
      'bEng'#13#10#9',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.ArchitectID'#13#10#9',JD.' +
      'DesignerID'#13#10#9',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Loca' +
      'tion'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Department'#13#10#9',JD.Mfg_Start'#13#10#9',APS' +
      '.ApplianceStage'#13#10#9',AJ.BidSent_Date AS BidDate'#13#10#9',AJ.BidSent_Amou' +
      'nt AS BidAmount'#13#10#9',AJ.Sold_Date AS SoldDate'#13#10#9',AJ.Sold_Amount So' +
      'ldAmount'#13#10#9',AJ.Finalized_Date AS FinalizedDate'#13#10#9',AJ.Finalized_A' +
      'mount AS FinalizedAmount'#13#10#9',AJ.LostBid_Date AS LostBidDate'#13#10#9',AJ' +
      '.LostBid_Reason AS LostBidReason'#13#10#9',AJ.LostBid_AwardedTo'#13#10#9',AJ.L' +
      'ostSale_Date AS LostSaleDate'#13#10#9',AJ.DeliveryInstall_Complete'#13#10#9',A' +
      'J.InstallInspected_Complete'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Appl' +
      'iance_Jobs AJ ON AJ.JobID = JD.ID'#13#10#9'INNER JOIN vApplianceStage A' +
      'PS ON APS.App_Job_ID = AJ.App_Job_ID'#13#10'WHERE (COALESCE (JD.Sales_' +
      'Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '#13#10#9'AND (CONVERT(VARCHAR(10),AJ.B' +
      'idSent_Date,120) <= CONVERT(VARCHAR(10),@DATE,120) AND AJ.BidSen' +
      't_Date IS NOT NULL)'#13#10#9'AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120)' +
      ' > CONVERT(VARCHAR(10),@DATE,120) OR AJ.Sold_Date IS NULL)'#13#10#9'AND' +
      ' (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VARCHAR(1' +
      '0),@DATE,120)  OR AJ.Finalized_Date IS NULL)'#13#10#9'AND (CONVERT(VARC' +
      'HAR(10),AJ.LostBid_Date,120) >= CONVERT(VARCHAR(10),@TOMORROW,12' +
      '0) OR AJ.LostBid_Date IS NULL)'#13#10#13#10#13#10
    Parameters = <
      item
        Name = 'Date'
        DataType = ftWideString
        Size = 10
        Value = '03/18/2020'
      end>
    Prepared = True
    Left = 488
    Top = 320
  end
  object dsActiveBids: TDataSource
    DataSet = qryActiveBids
    Left = 488
    Top = 376
  end
  object qryActiveStage: TADODataSet
    Connection = dmApplianceActivityReport.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @DATE DATETIME = :Date'#13#10'DECLARE @TOMORROW DATETIME'#13#10#13#10'SE' +
      'T @TOMORROW = DATEADD(dd, 1, @DATE)'#13#10#13#10'SELECT'#13#10#9' JD.ID AS JobID'#13 +
      #10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.TotalTimeOnJob'#13#10#9',JD.TotalTimeOnJo' +
      'bEng'#13#10#9',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.ArchitectID'#13#10#9',JD.' +
      'DesignerID'#13#10#9',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Loca' +
      'tion'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Department'#13#10#9',JD.Mfg_Start'#13#10#9',APS' +
      '.ApplianceStage'#13#10#9','#39'1 - Active Bids'#39' AS ReportStage'#13#10#9',AJ.BidSen' +
      't_Date AS StageDate'#13#10#9',AJ.BidSent_Amount AS StageAmount'#13#10#9',AJ.Bi' +
      'dSent_Date AS BidSentDate'#13#10#9',AJ.BidSent_Amount AS BidSentAmount'#13 +
      #10#9',AJ.Sold_Date AS SoldDate'#13#10#9',AJ.Sold_Amount SoldAmount'#13#10#9',AJ.F' +
      'inalized_Date AS FinalizedDate'#13#10#9',ISNULL(AJ.Finalized_Amount,0) ' +
      '- ISNULL(AJ.DiscountAmount,0) AS FinalizedAmount'#13#10#9',AJ.LostBid_D' +
      'ate AS LostBidDate'#13#10#9',AJ.LostBid_Reason AS LostBidReason'#13#10#9',AJ.L' +
      'ostBid_AwardedTo'#13#10#9',AJ.LostSale_Date AS LostSaleDate'#13#10#9',AJ.Deliv' +
      'eryInstall_Complete'#13#10#9',AJ.InstallInspected_Complete'#13#10#9',AJ.SalesR' +
      'ep AS AppSalesRep'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Appliance_Jobs' +
      ' AJ ON AJ.JobID = JD.ID'#13#10#9'INNER JOIN vApplianceStage APS ON APS.' +
      'App_Job_ID = AJ.App_Job_ID'#13#10'WHERE (COALESCE (JD.Sales_Initial, N' +
      #39#39') NOT LIKE '#39'IT'#39')    '#13#10#9'AND (CONVERT(VARCHAR(10),AJ.BidSent_Dat' +
      'e,120) <= CONVERT(VARCHAR(10),@DATE,120) AND AJ.BidSent_Date IS ' +
      'NOT NULL)'#13#10#9'AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) > CONVERT' +
      '(VARCHAR(10),@DATE,120) OR AJ.Sold_Date IS NULL)'#13#10#9'AND (CONVERT(' +
      'VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VARCHAR(10),@DATE,1' +
      '20)  OR AJ.Finalized_Date IS NULL)'#13#10#9'AND (CONVERT(VARCHAR(10),AJ' +
      '.LostBid_Date,120) >= CONVERT(VARCHAR(10),@TOMORROW,120) OR AJ.L' +
      'ostBid_Date IS NULL)'#13#10#13#10'UNION ALL'#13#10#13#10'SELECT'#13#10#9' JD.ID AS JobID'#13#10#9 +
      ',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.TotalTimeOnJob'#13#10#9',JD.TotalTimeOnJobE' +
      'ng'#13#10#9',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.ArchitectID'#13#10#9',JD.De' +
      'signerID'#13#10#9',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Locati' +
      'on'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Department'#13#10#9',JD.Mfg_Start'#13#10#9',APS.A' +
      'pplianceStage'#13#10#9','#39'2 - Active Sales'#39' AS ReportStage'#13#10#9',AJ.Sold_Da' +
      'te AS StageDate'#13#10#9',AJ.Sold_Amount StageAmount'#13#10#9',AJ.BidSent_Date' +
      ' AS BidSentDate'#13#10#9',AJ.BidSent_Amount AS BidSentAmount'#13#10#9',AJ.Sold' +
      '_Date AS SoldDate'#13#10#9',AJ.Sold_Amount SoldAmount'#13#10#9',AJ.Finalized_D' +
      'ate AS FinalizedDate'#13#10#9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(A' +
      'J.DiscountAmount,0) AS FinalizedAmount'#13#10#9',AJ.LostBid_Date AS Los' +
      'tBidDate'#13#10#9',AJ.LostBid_Reason AS LostBidReason'#13#10#9',AJ.LostBid_Awa' +
      'rdedTo'#13#10#9',AJ.LostSale_Date AS LostSaleDate'#13#10#9',AJ.DeliveryInstall' +
      '_Complete'#13#10#9',AJ.InstallInspected_Complete'#13#10#9',AJ.SalesRep AS AppS' +
      'alesRep'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Appliance_Jobs AJ ON AJ.' +
      'JobID = JD.ID'#13#10#9'INNER JOIN vApplianceStage APS ON APS.App_Job_ID' +
      ' = AJ.App_Job_ID'#13#10'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LI' +
      'KE '#39'IT'#39')    '#13#10'    AND (CONVERT(VARCHAR(10),AJ.Sold_Date,120) <= ' +
      'CONVERT(VARCHAR(10),@DATE,120) AND AJ.Sold_Date IS NOT NULL)'#13#10'  ' +
      '  AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,120) > CONVERT(VARC' +
      'HAR(10),@DATE,120) OR AJ.Finalized_Date IS NULL)'#13#10'    AND ((NOT ' +
      'CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVERT(VARCHAR(10)' +
      ',@DATE,120)) OR AJ.LostSale_Date IS NULL)'#13#10'    AND ((NOT CONVERT' +
      '(VARCHAR(10),AJ.LostBid_Date,120) <= CONVERT(VARCHAR(10),@DATE,1' +
      '20)) OR AJ.LostBid_Date IS NULL)'#13#10#13#10'UNION ALL'#13#10#13#10'SELECT'#13#10#9' JD.ID' +
      ' AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.TotalTimeOnJob'#13#10#9',JD.Tot' +
      'alTimeOnJobEng'#13#10#9',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Architec' +
      'tID'#13#10#9',JD.DesignerID'#13#10#9',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Job_Name'#13#10#9',J' +
      'D.Job_Location'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Department'#13#10#9',JD.Mfg_St' +
      'art'#13#10#9',APS.ApplianceStage'#13#10#9','#39'3 - Active Orders'#39' AS ReportStage'#13 +
      #10#9',AJ.Finalized_Date AS StageDate'#13#10#9',ISNULL(AJ.Finalized_Amount,' +
      '0) - ISNULL(AJ.DiscountAmount,0) AS StageAmount'#13#10#9',AJ.BidSent_Da' +
      'te AS BidSendDate'#13#10#9',AJ.BidSent_Amount AS BidSendAmount'#13#10#9',AJ.So' +
      'ld_Date AS SoldDate'#13#10#9',AJ.Sold_Amount SoldAmount'#13#10#9',AJ.Finalized' +
      '_Date AS FinalizedDate'#13#10#9',ISNULL(AJ.Finalized_Amount,0) - ISNULL' +
      '(AJ.DiscountAmount,0) AS FinalizedAmount'#13#10#9',AJ.LostBid_Date AS L' +
      'ostBidDate'#13#10#9',AJ.LostBid_Reason AS LostBidReason'#13#10#9',AJ.LostBid_A' +
      'wardedTo'#13#10#9',AJ.LostSale_Date AS LostSaleDate'#13#10#9',AJ.DeliveryInsta' +
      'll_Complete'#13#10#9',AJ.InstallInspected_Complete'#13#10#9',AJ.SalesRep AS Ap' +
      'pSalesRep'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Appliance_Jobs AJ ON A' +
      'J.JobID = JD.ID'#13#10#9'INNER JOIN vApplianceStage APS ON APS.App_Job_' +
      'ID = AJ.App_Job_ID'#13#10'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT ' +
      'LIKE '#39'IT'#39')    '#13#10'    AND (CONVERT(VARCHAR(10),AJ.Finalized_Date,1' +
      '20) <= CONVERT(VARCHAR(10),@DATE,120) AND AJ.Finalized_Date IS N' +
      'OT NULL)'#13#10'    AND (CONVERT(VARCHAR(10),COALESCE(AJ.OrderComplete' +
      '_Date,AJ.DeliveryInstall_Complete,AJ.InstallStart_Date,AJ.Instal' +
      'lInspected_Complete),120) > '#13#10#9#9'CONVERT(VARCHAR(10),@DATE,120) O' +
      'R COALESCE(AJ.OrderComplete_Date,AJ.DeliveryInstall_Complete,AJ.' +
      'InstallStart_Date,AJ.InstallInspected_Complete) IS NULL)'#13#10'    AN' +
      'D ((NOT CONVERT(VARCHAR(10),AJ.LostSale_Date,120) <= CONVERT(VAR' +
      'CHAR(10),@DATE,120)) OR AJ.LostSale_Date IS NULL)'#13#10'    AND ((NOT' +
      ' CONVERT(VARCHAR(10),AJ.LostBid_Date,120) <= CONVERT(VARCHAR(10)' +
      ',@DATE,120)) OR AJ.LostBid_Date IS NULL)'#13#10#13#10'UNION ALL'#13#10#13#10'SELECT'#13 +
      #10#9' JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.TotalTimeOnJob'#13#10 +
      #9',JD.TotalTimeOnJobEng'#13#10#9',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.' +
      'ArchitectID'#13#10#9',JD.DesignerID'#13#10#9',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Job_N' +
      'ame'#13#10#9',JD.Job_Location'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Department'#13#10#9',J' +
      'D.Mfg_Start'#13#10#9',APS.ApplianceStage'#13#10#9','#39'4 - Ordered'#39' AS ReportStag' +
      'e'#13#10#9',AJ.Finalized_Date AS StageDate'#13#10#9',ISNULL(AJ.Finalized_Amoun' +
      't,0) - ISNULL(AJ.DiscountAmount,0) AS StageAmount'#13#10#9',AJ.BidSent_' +
      'Date AS BidSendDate'#13#10#9',AJ.BidSent_Amount AS BidSendAmount'#13#10#9',AJ.' +
      'Sold_Date AS SoldDate'#13#10#9',AJ.Sold_Amount SoldAmount'#13#10#9',AJ.Finaliz' +
      'ed_Date AS FinalizedDate'#13#10#9',ISNULL(AJ.Finalized_Amount,0) - ISNU' +
      'LL(AJ.DiscountAmount,0) AS FinalizedAmount'#13#10#9',AJ.LostBid_Date AS' +
      ' LostBidDate'#13#10#9',AJ.LostBid_Reason AS LostBidReason'#13#10#9',AJ.LostBid' +
      '_AwardedTo'#13#10#9',AJ.LostSale_Date AS LostSaleDate'#13#10#9',AJ.DeliveryIns' +
      'tall_Complete'#13#10#9',AJ.InstallInspected_Complete'#13#10#9',AJ.SalesRep AS ' +
      'AppSalesRep'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Appliance_Jobs AJ ON' +
      ' AJ.JobID = JD.ID'#13#10#9'INNER JOIN vApplianceStage APS ON APS.App_Jo' +
      'b_ID = AJ.App_Job_ID'#13#10'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NO' +
      'T LIKE '#39'IT'#39')    '#13#10'    AND (CONVERT(VARCHAR(10),AJ.OrderComplete_' +
      'Date,120) <= CONVERT(VARCHAR(10),@DATE,120) AND AJ.OrderComplete' +
      '_Date IS NOT NULL)'#13#10'    AND (CONVERT(VARCHAR(10),COALESCE(AJ.Del' +
      'iveryInstall_Complete,AJ.InstallStart_Date,AJ.InstallInspected_C' +
      'omplete),120) > '#13#10#9#9'CONVERT(VARCHAR(10),@DATE,120) OR COALESCE(A' +
      'J.DeliveryInstall_Complete,AJ.InstallStart_Date,AJ.InstallInspec' +
      'ted_Complete) IS NULL)'#13#10'    AND ((NOT CONVERT(VARCHAR(10),AJ.Los' +
      'tSale_Date,120) <= CONVERT(VARCHAR(10),@DATE,120)) OR AJ.LostSal' +
      'e_Date IS NULL)'#13#10'    AND ((NOT CONVERT(VARCHAR(10),AJ.LostBid_Da' +
      'te,120) <= CONVERT(VARCHAR(10),@DATE,120)) OR AJ.LostBid_Date IS' +
      ' NULL)'
    Parameters = <
      item
        Name = 'Date'
        DataType = ftDateTime
        Size = -1
        Value = 44166d
      end>
    Left = 920
    Top = 313
  end
  object dsActiveStage: TDataSource
    DataSet = qryActiveStage
    Left = 920
    Top = 369
  end
end
