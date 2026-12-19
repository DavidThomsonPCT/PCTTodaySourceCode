inherited frmProductionSalesActivityReport: TfrmProductionSalesActivityReport
  Left = 2104
  Top = 53
  Caption = 'Production Sales Activity Report'
  Position = poOwnerFormCenter
  TextHeight = 13
  object pnlMain: TPanel [1]
    Left = 0
    Top = 41
    Width = 658
    Height = 298
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1085
    ExplicitHeight = 709
    object grdSalesActive: TcxGrid
      Left = 1
      Top = 1
      Width = 656
      Height = 296
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      OnActiveTabChanged = grdSalesActiveActiveTabChanged
      ExplicitWidth = 1083
      ExplicitHeight = 707
      object tvActiveFinalized: TcxGridDBTableView
        DataController.DataSource = dsActiveFinalized
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveFinalizedBidLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveFinalizedFinalLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveFinalizedSalesLF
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
            Column = tvActiveFinalizedFactor
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveFinalizedCabinetCost
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveFinalizedComputerCost
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvActiveFinalizedBidLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvActiveFinalizedFinalLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvActiveFinalizedSalesLF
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
            Column = tvActiveFinalizedFactor
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveFinalizedCabinetCost
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveFinalizedComputerCost
          end>
        DataController.Summary.OnAfterSummary = tvActiveFinalizedDataControllerSummaryAfterSummary
        Filtering.ColumnFilteredItemsList = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductionSalesActivityReport.styOddRow
        OnCustomDrawColumnHeader = tvActiveBidsCustomDrawColumnHeader
        object tvActiveFinalizedJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvActiveFinalizedJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveFinalizedPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvActiveFinalizedTotalTimeOnJob: TcxGridDBColumn
          Caption = 'Time on Job (Design Eng)'
          DataBinding.FieldName = 'TotalTimeOnJob'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveFinalizedTotalTimeOnJobEng: TcxGridDBColumn
          Caption = 'Time on Job (Sales Eng)'
          DataBinding.FieldName = 'TotalTimeOnJobEng'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveFinalizedSales_Class: TcxGridDBColumn
          Caption = 'Sales Class'
          DataBinding.FieldName = 'Sales_Class'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvActiveFinalizedbidtype: TcxGridDBColumn
          Caption = 'Markets'
          DataBinding.FieldName = 'bidtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveFinalizedContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedArchitect: TcxGridDBColumn
          Caption = 'Architect'
          DataBinding.FieldName = 'ArchitectID'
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
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedSales_Initial: TcxGridDBColumn
          Caption = 'Sales Initial'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveFinalizedBuyer: TcxGridDBColumn
          DataBinding.FieldName = 'Buyer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedteam: TcxGridDBColumn
          Caption = 'Team'
          DataBinding.FieldName = 'team'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveFinalizedNumber_Of_Units: TcxGridDBColumn
          Caption = '# of Units'
          DataBinding.FieldName = 'Number_Of_Units'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveFinalizedJobStage: TcxGridDBColumn
          Caption = 'Job Stage'
          DataBinding.FieldName = 'JobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveFinalizedBidDate: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'BidDate'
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
        object tvActiveFinalizedBidLF: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'BidLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveFinalizedBidPerLF: TcxGridDBColumn
          Caption = 'Bid / LF'
          DataBinding.FieldName = 'BidPerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveFinalizedSaleDate: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'SaleDate'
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
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          Width = 75
        end
        object tvActiveFinalizedSalesLF: TcxGridDBColumn
          Caption = 'Sales LF'
          DataBinding.FieldName = 'SalesLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveFinalizedSalesPerLF: TcxGridDBColumn
          Caption = 'Sales / LF'
          DataBinding.FieldName = 'SalesPerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveFinalizedFinalizedDate: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'FinalizedDate'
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
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvActiveFinalizedFinalLF: TcxGridDBColumn
          Caption = 'Final LF'
          DataBinding.FieldName = 'FinalLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveFinalizedShippedDate: TcxGridDBColumn
          Caption = 'Shipped Date'
          DataBinding.FieldName = 'ShippedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveFinalizedFinalPerLF: TcxGridDBColumn
          Caption = 'Final / LF'
          DataBinding.FieldName = 'FinalPerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveFinalizedFactor: TcxGridDBColumn
          Caption = 'Finalized Margin'
          DataBinding.FieldName = 'Factor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveFinalizedbidlogtype: TcxGridDBColumn
          Caption = 'Bid Type'
          DataBinding.FieldName = 'bidlogtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveFinalizedLostBidDate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'LostBidDate'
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
          DataBinding.FieldName = 'awardedto'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveFinalizedawardreason: TcxGridDBColumn
          Caption = 'Award Reason'
          DataBinding.FieldName = 'awardreason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvActiveFinalizedLostSaleDate: TcxGridDBColumn
          Caption = 'Lost Sale Date'
          DataBinding.FieldName = 'LostSaleDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveFinalizedComputerCost: TcxGridDBColumn
          Caption = 'Computer Cost'
          DataBinding.FieldName = 'ComputerCost'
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
        object tvActiveFinalizedCabinetCost: TcxGridDBColumn
          Caption = 'Cabinet Cost'
          DataBinding.FieldName = 'CabinetCost'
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
      end
      object tvActiveBids: TcxGridDBTableView
        DataController.DataSource = dsActiveBids
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveBidsBidLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveBidsFinalLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveBidsSalesLF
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
            Column = tvActiveBidsBidLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvActiveBidsFinalLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvActiveBidsSalesLF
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
        Filtering.ColumnFilteredItemsList = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductionSalesActivityReport.styOddRow
        OnCustomDrawColumnHeader = tvActiveBidsCustomDrawColumnHeader
        object tvActiveBidsJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvActiveBidsJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveBidsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvActiveBidsTotalTimeOnJob: TcxGridDBColumn
          Caption = 'Time on Job (Design Eng)'
          DataBinding.FieldName = 'TotalTimeOnJob'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveBidsTotalTimeOnJobEng: TcxGridDBColumn
          Caption = 'Time on Job (Sales Eng)'
          DataBinding.FieldName = 'TotalTimeOnJobEng'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveBidsSales_Class: TcxGridDBColumn
          Caption = 'Sales Class'
          DataBinding.FieldName = 'Sales_Class'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvActiveBidsbidtype: TcxGridDBColumn
          Caption = 'Markets'
          DataBinding.FieldName = 'bidtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveBidsContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsArchitect: TcxGridDBColumn
          Caption = 'Architect'
          DataBinding.FieldName = 'ArchitectID'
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
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsSales_Initial: TcxGridDBColumn
          Caption = 'Sales Initial'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveBidsBuyer: TcxGridDBColumn
          DataBinding.FieldName = 'Buyer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsteam: TcxGridDBColumn
          Caption = 'Team'
          DataBinding.FieldName = 'team'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveBidsNumber_Of_Units: TcxGridDBColumn
          Caption = '# of Units'
          DataBinding.FieldName = 'Number_Of_Units'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveBidsJobStage: TcxGridDBColumn
          Caption = 'Job Stage'
          DataBinding.FieldName = 'JobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveBidsBidDate: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'BidDate'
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
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvActiveBidsBidLF: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'BidLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveBidsBidPerLF: TcxGridDBColumn
          Caption = 'Bid / LF'
          DataBinding.FieldName = 'BidPerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveBidsSaleDate: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'SaleDate'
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
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          Width = 75
        end
        object tvActiveBidsSalesLF: TcxGridDBColumn
          Caption = 'Sales LF'
          DataBinding.FieldName = 'SalesLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveBidsSalesPerLF: TcxGridDBColumn
          Caption = 'Sales / LF'
          DataBinding.FieldName = 'SalesPerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveBidsFinalizedDate: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'FinalizedDate'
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
        object tvActiveBidsFinalLF: TcxGridDBColumn
          Caption = 'Final LF'
          DataBinding.FieldName = 'FinalLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveBidsFinalPerLF: TcxGridDBColumn
          Caption = 'Final / LF'
          DataBinding.FieldName = 'FinalPerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveBidsFactor: TcxGridDBColumn
          Caption = 'Finalized Margin'
          DataBinding.FieldName = 'Factor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveBidsbidlogtype: TcxGridDBColumn
          Caption = 'Bid Type'
          DataBinding.FieldName = 'bidlogtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveBidsLostBidDate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'LostBidDate'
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
          DataBinding.FieldName = 'awardedto'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveBidsawardreason: TcxGridDBColumn
          Caption = 'Award Reason'
          DataBinding.FieldName = 'awardreason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvActiveBidsLostSaleDate: TcxGridDBColumn
          Caption = 'Lost Sale Date'
          DataBinding.FieldName = 'LostSaleDate'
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
        DataController.DataSource = dsActiveSales
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveSalesBidLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveSalesFinalLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveSalesSalesLF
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
            Column = tvActiveSalesBidLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvActiveSalesFinalLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvActiveSalesSalesLF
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
        Filtering.ColumnFilteredItemsList = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductionSalesActivityReport.styOddRow
        OnCustomDrawColumnHeader = tvActiveBidsCustomDrawColumnHeader
        object tvActiveSalesJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvActiveSalesJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveSalesPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvActiveSalesTotalTimeOnJob: TcxGridDBColumn
          Caption = 'Time on Job (Design Eng)'
          DataBinding.FieldName = 'TotalTimeOnJob'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveSalesTotalTimeOnJobEng: TcxGridDBColumn
          Caption = 'Time on Job (Sales Eng)'
          DataBinding.FieldName = 'TotalTimeOnJobEng'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveSalesSales_Class: TcxGridDBColumn
          Caption = 'Sales Class'
          DataBinding.FieldName = 'Sales_Class'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvActiveSalesbidtype: TcxGridDBColumn
          Caption = 'Markets'
          DataBinding.FieldName = 'bidtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveSalesContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesArchitect: TcxGridDBColumn
          Caption = 'Architect'
          DataBinding.FieldName = 'ArchitectID'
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
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesSales_Initial: TcxGridDBColumn
          Caption = 'Sales Initial'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveSalesBuyer: TcxGridDBColumn
          DataBinding.FieldName = 'Buyer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesteam: TcxGridDBColumn
          Caption = 'Team'
          DataBinding.FieldName = 'team'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveSalesNumber_Of_Units: TcxGridDBColumn
          Caption = '# of Units'
          DataBinding.FieldName = 'Number_Of_Units'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveSalesJobStage: TcxGridDBColumn
          Caption = 'Job Stage'
          DataBinding.FieldName = 'JobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveSalesBidDate: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'BidDate'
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
        object tvActiveSalesBidLF: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'BidLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveSalesBidPerLF: TcxGridDBColumn
          Caption = 'Bid / LF'
          DataBinding.FieldName = 'BidPerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveSalesSaleDate: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'SaleDate'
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
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          Width = 90
        end
        object tvActiveSalesSalesLF: TcxGridDBColumn
          Caption = 'Sales LF'
          DataBinding.FieldName = 'SalesLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveSalesSalesPerLF: TcxGridDBColumn
          Caption = 'Sales / LF'
          DataBinding.FieldName = 'SalesPerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveSalesFinalizedDate: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'FinalizedDate'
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
        object tvActiveSalesFinalLF: TcxGridDBColumn
          Caption = 'Final LF'
          DataBinding.FieldName = 'FinalLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveSalesFinalPerLF: TcxGridDBColumn
          Caption = 'Final / LF'
          DataBinding.FieldName = 'FinalPerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveSalesFactor: TcxGridDBColumn
          Caption = 'Finalized Margin'
          DataBinding.FieldName = 'Factor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveSalesbidlogtype: TcxGridDBColumn
          Caption = 'Bid Type'
          DataBinding.FieldName = 'bidlogtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveSalesLostBidDate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'LostBidDate'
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
          DataBinding.FieldName = 'awardedto'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveSalesawardreason: TcxGridDBColumn
          Caption = 'Award Reason'
          DataBinding.FieldName = 'awardreason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvActiveSalesLostSaleDate: TcxGridDBColumn
          Caption = 'Lost Sale Date'
          DataBinding.FieldName = 'LostSaleDate'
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
      object tvActiveGreen: TcxGridDBTableView
        DataController.DataSource = dsActiveGreen
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiceGreenBidLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiceGreenFinalLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiceGreenSalesLF
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiceGreenBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiceGreenFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiceGreenSaleAmount
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiceGreenBidDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiceGreenFinalizedDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiceGreenSaleDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiveGreenGreen_Folder_Completed
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvActiceGreenBidLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvActiceGreenFinalLF
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvActiceGreenSalesLF
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiceGreenBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiceGreenFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiceGreenSaleAmount
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiceGreenBidDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiceGreenFinalizedDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiceGreenSaleDate
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiveGreenGreen_Folder_Completed
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductionSalesActivityReport.styOddRow
        OnCustomDrawColumnHeader = tvActiveBidsCustomDrawColumnHeader
        object tvActiceGreenJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvActiveGreenProjectName: TcxGridDBColumn
          Caption = 'Project Name'
          DataBinding.FieldName = 'ProjectName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvActiceGreenJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvActiceGreenPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvActiveGreenProductionCustom: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'ProductionCustom'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvActiceGreenTotalTimeOnJob: TcxGridDBColumn
          Caption = 'Time on Job (Design Eng)'
          DataBinding.FieldName = 'TotalTimeOnJob'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiceGreenTotalTimeOnJobEng: TcxGridDBColumn
          Caption = 'Time on Job (Sales Eng)'
          DataBinding.FieldName = 'TotalTimeOnJobEng'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiceGreenSales_Class: TcxGridDBColumn
          Caption = 'Sales Class'
          DataBinding.FieldName = 'Sales_Class'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvActiceGreenbidtype: TcxGridDBColumn
          Caption = 'Markets'
          DataBinding.FieldName = 'bidtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiceGreenContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiceGreenArchitect: TcxGridDBColumn
          Caption = 'Architect'
          DataBinding.FieldName = 'ArchitectID'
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
        object tvActiceGreenDesigner: TcxGridDBColumn
          Caption = 'Designer'
          DataBinding.FieldName = 'DesignerID'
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
        object tvActiceGreenJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiceGreenJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiceGreenSales_Initial: TcxGridDBColumn
          Caption = 'Sales Initial'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiceGreenBuyer: TcxGridDBColumn
          DataBinding.FieldName = 'Buyer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiceGreenOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiceGreenDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiceGreenteam: TcxGridDBColumn
          Caption = 'Team'
          DataBinding.FieldName = 'team'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiceGreenNumber_Of_Units: TcxGridDBColumn
          Caption = '# of Units'
          DataBinding.FieldName = 'Number_Of_Units'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiceGreenJobStage: TcxGridDBColumn
          Caption = 'Job Stage'
          DataBinding.FieldName = 'JobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiceGreenBidDate: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'BidDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiceGreenBidAmount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'BidAmount'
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
        object tvActiceGreenBidLF: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'BidLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiceGreenBidPerLF: TcxGridDBColumn
          Caption = 'Bid / LF'
          DataBinding.FieldName = 'BidPerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveGreenGreen_Folder_Completed: TcxGridDBColumn
          Caption = 'Green Folder Completed'
          DataBinding.FieldName = 'Green_Folder_Completed'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvActiceGreenSaleDate: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'SaleDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiceGreenSaleAmount: TcxGridDBColumn
          Caption = 'Sales Amount'
          DataBinding.FieldName = 'SaleAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          Width = 90
        end
        object tvActiceGreenSalesLF: TcxGridDBColumn
          Caption = 'Sales LF'
          DataBinding.FieldName = 'SalesLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiceGreenSalesPerLF: TcxGridDBColumn
          Caption = 'Sales / LF'
          DataBinding.FieldName = 'SalesPerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiceGreenFinalizedDate: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'FinalizedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiceGreenFinalizedAmount: TcxGridDBColumn
          Caption = 'Finalized Amount'
          DataBinding.FieldName = 'FinalizedAmount'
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
        object tvActiceGreenFinalLF: TcxGridDBColumn
          Caption = 'Final LF'
          DataBinding.FieldName = 'FinalLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiceGreenFinalPerLF: TcxGridDBColumn
          Caption = 'Final / LF'
          DataBinding.FieldName = 'FinalPerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiceGreenFactor: TcxGridDBColumn
          Caption = 'Finalized Margin'
          DataBinding.FieldName = 'Factor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiceGreenbidlogtype: TcxGridDBColumn
          Caption = 'Bid Type'
          DataBinding.FieldName = 'bidlogtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiceGreenLostBidDate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'LostBidDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiceGreenLostBidReason: TcxGridDBColumn
          Caption = 'Lost Bid Reason'
          DataBinding.FieldName = 'LostBidReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiceGreenawardedto: TcxGridDBColumn
          Caption = 'Awarded To'
          DataBinding.FieldName = 'awardedto'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiceGreenawardreason: TcxGridDBColumn
          Caption = 'Award Reason'
          DataBinding.FieldName = 'awardreason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvActiceGreenLostSaleDate: TcxGridDBColumn
          Caption = 'Lost Sale Date'
          DataBinding.FieldName = 'LostSaleDate'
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
        OnEditing = tvActiveStageEditing
        DataController.DataSource = dsActiveStage
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveStageStageLF
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveStageStagePerLF
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvActiveStageStageAmount
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Position = spFooter
            Column = tvActiveStageStageDate
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvActiveStageStageLF
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveStageStagePerLF
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvActiveStageStageAmount
          end
          item
            Format = ',0;(,0)'
            Kind = skCount
            Column = tvActiveStageStageDate
          end>
        DataController.Summary.OnAfterSummary = tvActiveStageDataControllerSummaryAfterSummary
        Filtering.ColumnFilteredItemsList = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductionSalesActivityReport.styOddRow
        OnCustomDrawColumnHeader = tvActiveBidsCustomDrawColumnHeader
        object tvActiveStageReportStage: TcxGridDBColumn
          Caption = 'Stage'
          DataBinding.FieldName = 'ReportStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveStageJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvActiveStageJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveStagePart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvActiveStageProductionCustom: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'ProductionCustom'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveStageTotalTimeOnJob: TcxGridDBColumn
          Caption = 'Time on Job (Design Eng)'
          DataBinding.FieldName = 'TotalTimeOnJob'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveStageTotalTimeOnJobEng: TcxGridDBColumn
          Caption = 'Time on Job (Sales Eng)'
          DataBinding.FieldName = 'TotalTimeOnJobEng'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveStageStageDate: TcxGridDBColumn
          Caption = 'Stage Date'
          DataBinding.FieldName = 'StageDate'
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
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageStageLF: TcxGridDBColumn
          Caption = 'Stage LF'
          DataBinding.FieldName = 'StageLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageStagePerLF: TcxGridDBColumn
          Caption = 'Stage Price Per LF'
          DataBinding.FieldName = 'StagePerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 2
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvActiveStageSales_Class: TcxGridDBColumn
          Caption = 'Sales Class'
          DataBinding.FieldName = 'Sales_Class'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvActiveStageLead_Provider: TcxGridDBColumn
          Caption = 'Lead Provider'
          DataBinding.FieldName = 'Lead_Provider'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActiveStageLead_Type: TcxGridDBColumn
          Caption = 'Lead Type'
          DataBinding.FieldName = 'Lead_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActiveStageLead_Category: TcxGridDBColumn
          Caption = 'Lead Category'
          DataBinding.FieldName = 'Lead_Category'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActiveStageLead_Source: TcxGridDBColumn
          Caption = 'Lead Source'
          DataBinding.FieldName = 'Lead_Source'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActiveStagebidtype: TcxGridDBColumn
          Caption = 'Markets'
          DataBinding.FieldName = 'bidtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveStageContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageProjectName: TcxGridDBColumn
          Caption = 'Project Name'
          DataBinding.FieldName = 'ProjectName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveStageArchitect: TcxGridDBColumn
          Caption = 'Architect'
          DataBinding.FieldName = 'ArchitectID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBusiness
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageDesigner: TcxGridDBColumn
          Caption = 'Designer'
          DataBinding.FieldName = 'DesignerID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBusiness
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageJobType: TcxGridDBColumn
          Caption = 'Job Type'
          DataBinding.FieldName = 'JobType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveStageJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStagePlan: TcxGridDBColumn
          DataBinding.FieldName = 'Plan'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveStageLot_Num: TcxGridDBColumn
          Caption = 'Lot #'
          DataBinding.FieldName = 'Lot_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveStageBuildingNumber: TcxGridDBColumn
          Caption = 'Building #'
          DataBinding.FieldName = 'BuildingNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveStagepd_Release: TcxGridDBColumn
          Caption = 'Release'
          DataBinding.FieldName = 'pd_Release'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveStagepd_BuildSequence: TcxGridDBColumn
          Caption = 'Build Sequence'
          DataBinding.FieldName = 'pd_BuildSequence'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveStageSales_Initial: TcxGridDBColumn
          Caption = 'Sales Initial'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 1
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActiveStageBuyer: TcxGridDBColumn
          DataBinding.FieldName = 'Buyer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageteam: TcxGridDBColumn
          Caption = 'Team'
          DataBinding.FieldName = 'team'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveStageNumber_Of_Units: TcxGridDBColumn
          Caption = '# of Units'
          DataBinding.FieldName = 'Number_Of_Units'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveStageJobStage: TcxGridDBColumn
          Caption = 'Job Stage'
          DataBinding.FieldName = 'JobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageBidDate: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'BidDate'
          Visible = False
        end
        object tvActiveStageBidAmount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'BidAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageBidLF: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'BidLF'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveStageSoldDate: TcxGridDBColumn
          Caption = 'Sold Date'
          DataBinding.FieldName = 'SoldDate'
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
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageSoldLF: TcxGridDBColumn
          Caption = 'Sold LF'
          DataBinding.FieldName = 'SoldLF'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveStageFinalizedDate: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'FinalizedDate'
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
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageFinalizedLF: TcxGridDBColumn
          Caption = 'Finalized LF'
          DataBinding.FieldName = 'FinalizedLF'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveStageFactor: TcxGridDBColumn
          Caption = 'Finalized Margin'
          DataBinding.FieldName = 'Factor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveStageMfg_Start: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'Mfg_Start'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageShippedDate: TcxGridDBColumn
          Caption = 'Shipped Date'
          DataBinding.FieldName = 'ShippedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStageInstallDate: TcxGridDBColumn
          Caption = 'Install Scorecard Date'
          DataBinding.FieldName = 'InstallDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveStagebidlogtype: TcxGridDBColumn
          Caption = 'Bid Type'
          DataBinding.FieldName = 'bidlogtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActiveStageLostBidDate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'LostBidDate'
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
          DataBinding.FieldName = 'awardedto'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvActiveStageawardreason: TcxGridDBColumn
          Caption = 'Award Reason'
          DataBinding.FieldName = 'awardreason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvActiveStageDecisionBy: TcxGridDBColumn
          Caption = 'Decision By'
          DataBinding.FieldName = 'DecisionBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveStageDecisionDate: TcxGridDBColumn
          Caption = 'Decision Date'
          DataBinding.FieldName = 'DecisionDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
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
      object lvActiveGreen: TcxGridLevel
        Caption = 'Active Green Folder'
        GridView = tvActiveGreen
      end
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1085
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
      Images = dmProductionSalesActivityReport.imgList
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
      TabOrder = 1
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 526
    Top = 155
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 563
    Top = 155
  end
  inherited tmrCheckUpdate: TTimer
    Left = 488
    Top = 155
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 451
    Top = 155
  end
  object dsActiveFinalized: TDataSource
    DataSet = qryActiveFinalized
    Left = 632
    Top = 376
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 600
    Top = 155
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Active Bids for Week Ending'
    Version = 0
    Left = 414
    Top = 155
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
      ReportDocument.CreationDate = 45565.340436168980000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdSalesActive
    PopupMenus = <>
    Left = 150
    Top = 202
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 638
    Top = 155
  end
  object dsBusiness: TDataSource
    DataSet = qryBusiness
    Left = 304
    Top = 377
  end
  object dsActiveSales: TDataSource
    DataSet = qryActiveSales
    Left = 536
    Top = 376
  end
  object dsActiveBids: TDataSource
    DataSet = qryActiveBids
    Left = 488
    Top = 376
  end
  object dsActiveGreen: TDataSource
    DataSet = qryActiveGreen
    Left = 440
    Top = 584
  end
  object dsActiveStage: TDataSource
    DataSet = qryActiveStage
    Left = 296
    Top = 584
  end
  object qryBusiness: TFDQuery
    Connection = dmProductionSalesActivityReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, Name '
      'FROM Contractor')
    Left = 304
    Top = 329
  end
  object qryActiveBids: TFDQuery
    Connection = dmProductionSalesActivityReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :Date'
      'DECLARE @TOMORROW DATETIME'
      ''
      'SET @TOMORROW = DATEADD(dd, 1, @DATE)'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.TotalTimeOnJob'
      #9',JD.TotalTimeOnJobEng'
      #9',JD.Sales_Class'
      #9',JD.Contractor'
      #9',JD.ArchitectID'
      #9',JD.DesignerID'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial'
      #9',JD.Department'
      #9',CTL.team'
      #9',CTL.Number_Of_Units'
      #9',JD.JobStage'
      #9',CTL.bidsubmitted AS BidDate'
      #9',CTL.bidamount AS BidAmount'
      #9',CTL.LFbid AS BidLF'
      #9',CTL.bidtype'
      #9',COALESCE(CTL.bidamount / NULLIF(CTL.LFbid, 0), 0) AS BidPerLF'
      #9',JD.Approved_Sales AS SaleDate'
      #9',JD.Sales_Amount AS SaleAmount'
      #9',LF_SIZE As SalesLF'
      
        #9',COALESCE(JD.Sales_Amount / NULLIF(JD.LF_SIZE, 0), 0) AS SalesP' +
        'erLF'
      #9',Finalized_Sales AS FinalizedDate'
      #9',Finalized_Sales_Amount AS FinalizedAmount'
      #9',LF_Size_Final AS FinalLF'
      
        #9',COALESCE(JD.Finalized_Sales_Amount / NULLIF(JD.LF_Size_Final, ' +
        '0), 0) AS FinalPerLF'
      #9',CTL.bidlogtype'
      #9',CTL.bidresultdate AS LostBidDate'
      #9',CTL.bidresult AS LostBidReason'
      #9',CTL.awardedto'
      #9',CTL.awardreason'
      #9',CTL.Lost_Sales_Date AS LostSaleDate'
      #9',JC.Factor'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        #9'AND (CONVERT(VARCHAR(10),bidsubmitted,120) <= CONVERT(VARCHAR(1' +
        '0),@DATE,120) AND bidsubmitted IS NOT NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),Approved_Sales,120) > CONVERT(VARCHAR(' +
        '10),@DATE,120) OR Approved_Sales IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),Finalized_Sales,120) > CONVERT(VARCHAR' +
        '(10),@DATE,120)  OR Finalized_Sales IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),bidresultdate,120) >= CONVERT(VARCHAR(' +
        '10),@TOMORROW,120) OR bidresultdate IS NULL)'
      #9'AND (Qualifying_Close_Date IS NULL) '
      'ORDER BY bidsubmitted')
    Left = 488
    Top = 321
    ParamData = <
      item
        Name = 'DATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryActiveSales: TFDQuery
    Connection = dmProductionSalesActivityReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :Date'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.TotalTimeOnJob'
      #9',JD.TotalTimeOnJobEng'
      #9',JD.Sales_Class'
      #9',JD.Contractor'
      #9',JD.ArchitectID'
      #9',JD.DesignerID'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial'
      #9',JD.Department'
      #9',CTL.team'
      #9',CTL.Number_Of_Units'
      #9',JD.JobStage'
      #9',CTL.bidsubmitted AS BidDate'
      #9',CTL.bidamount AS BidAmount'
      #9',CTL.LFbid AS BidLF'
      #9',CTL.bidtype'
      #9',COALESCE(CTL.bidamount / NULLIF(CTL.LFbid, 0), 0) AS BidPerLF'
      #9',JD.Approved_Sales AS SaleDate'
      #9',JD.Sales_Amount AS SaleAmount'
      #9',LF_SIZE As SalesLF'
      
        #9',COALESCE(JD.Sales_Amount / NULLIF(JD.LF_SIZE, 0), 0) AS SalesP' +
        'erLF'
      #9',Finalized_Sales AS FinalizedDate'
      #9',Finalized_Sales_Amount AS FinalizedAmount'
      #9',LF_Size_Final AS FinalLF'
      
        #9',COALESCE(JD.Finalized_Sales_Amount / NULLIF(JD.LF_Size_Final, ' +
        '0), 0) AS FinalPerLF'
      #9',CTL.bidlogtype'
      #9',CTL.bidresultdate AS LostBidDate'
      #9',CTL.bidresult AS LostBidReason'
      #9',CTL.awardedto'
      #9',CTL.awardreason'
      #9',CTL.Lost_Sales_Date AS LostSaleDate'
      #9',JC.Factor'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),Approved_Sales,120) <= CONVERT(VARC' +
        'HAR(10),@DATE,120) AND Approved_Sales IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),Finalized_Sales,120) > CONVERT(VARC' +
        'HAR(10),@DATE,120) OR Finalized_Sales IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),Lost_Sales_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),BidResultDate,120) <= CONVERT(' +
        'VARCHAR(10),@DATE,120)) OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)'
      'ORDER BY Approved_Sales')
    Left = 536
    Top = 329
    ParamData = <
      item
        Name = 'DATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryActiveGreen: TFDQuery
    Connection = dmProductionSalesActivityReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :Date'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.TotalTimeOnJob'
      #9',JD.TotalTimeOnJobEng'
      #9',JD.Sales_Class'
      #9',JD.Contractor'
      #9',JD.ArchitectID'
      #9',JD.DesignerID'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial'
      #9',JD.Department'
      #9',CTL.team'
      #9',CTL.Number_Of_Units'
      #9',JD.JobStage'
      #9',CTL.bidsubmitted AS BidDate'
      #9',CTL.bidamount AS BidAmount'
      #9',CTL.LFbid AS BidLF'
      #9',CTL.bidtype'
      #9',COALESCE(CTL.bidamount / NULLIF(CTL.LFbid, 0), 0) AS BidPerLF'
      #9',JD.Approved_Sales AS SaleDate'
      #9',JD.Green_Folder_Completed'
      #9',JD.Sales_Amount AS SaleAmount'
      #9',LF_SIZE As SalesLF'
      
        #9',COALESCE(JD.Sales_Amount / NULLIF(JD.LF_SIZE, 0), 0) AS SalesP' +
        'erLF'
      #9',Finalized_Sales AS FinalizedDate'
      #9',Finalized_Sales_Amount AS FinalizedAmount'
      #9',LF_Size_Final AS FinalLF'
      
        #9',COALESCE(JD.Finalized_Sales_Amount / NULLIF(JD.LF_Size_Final, ' +
        '0), 0) AS FinalPerLF'
      #9',CTL.bidlogtype'
      #9',CTL.bidresultdate AS LostBidDate'
      #9',CTL.bidresult AS LostBidReason'
      #9',CTL.awardedto'
      #9',CTL.awardreason'
      #9',CTL.Lost_Sales_Date AS LostSaleDate'
      #9',JC.Factor'
      #9',P.ProjectName'
      
        #9',CASE WHEN JD.Sales_Initial = '#39'PD'#39' THEN '#39'Production'#39' ELSE '#39'Cust' +
        'om'#39' END AS ProductionCustom'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),Green_Folder_Completed,120) <= CONV' +
        'ERT(VARCHAR(10),@DATE,120) AND Green_Folder_Completed IS NOT NUL' +
        'L)'
      
        '    AND (CONVERT(VARCHAR(10),Finalized_Sales,120) > CONVERT(VARC' +
        'HAR(10),@DATE,120) OR Finalized_Sales IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),Lost_Sales_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),BidResultDate,120) <= CONVERT(' +
        'VARCHAR(10),@DATE,120)) OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)'
      'ORDER BY Green_Folder_Completed')
    Left = 440
    Top = 505
    ParamData = <
      item
        Name = 'DATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46023d
      end>
  end
  object qryActiveFinalized: TFDQuery
    Connection = dmProductionSalesActivityReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :Date'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.TotalTimeOnJob'
      #9',JD.TotalTimeOnJobEng'
      #9',JD.Sales_Class'
      #9',JD.Contractor'
      #9',JD.ArchitectID'
      #9',JD.DesignerID'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial'
      #9',JD.Department'
      #9',CTL.team'
      #9',CTL.Number_Of_Units'
      #9',JD.JobStage'
      #9',CTL.bidsubmitted AS BidDate'
      #9',CTL.bidamount AS BidAmount'
      #9',CTL.LFbid AS BidLF'
      #9',CTL.bidtype'
      #9',COALESCE(CTL.bidamount / NULLIF(CTL.LFbid, 0), 0) AS BidPerLF'
      #9',JD.Approved_Sales AS SaleDate'
      #9',JD.Sales_Amount AS SaleAmount'
      #9',LF_SIZE As SalesLF'
      
        #9',COALESCE(JD.Sales_Amount / NULLIF(JD.LF_SIZE, 0), 0) AS SalesP' +
        'erLF'
      #9',Finalized_Sales AS FinalizedDate'
      #9',JD.Shipped AS ShippedDate'
      #9',Finalized_Sales_Amount AS FinalizedAmount'
      #9',LF_Size_Final AS FinalLF'
      
        #9',COALESCE(JD.Finalized_Sales_Amount / NULLIF(JD.LF_Size_Final, ' +
        '0), 0) AS FinalPerLF'
      #9',CTL.bidlogtype'
      #9',CTL.bidresultdate AS LostBidDate'
      #9',CTL.bidresult AS LostBidReason'
      #9',CTL.awardedto'
      #9',CTL.awardreason'
      #9',CTL.Lost_Sales_Date AS LostSaleDate'
      #9',JC.Factor'
      #9',JC.ComputerCost'
      #9',JC.CabinetCost'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CONVERT(VARCHAR(10),Finalized_Sales,120) <= CONVERT(VAR' +
        'CHAR(10),@DATE,120) AND Finalized_Sales IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),Shipped,120) > CONVERT(VARCHAR(10),' +
        '@DATE,120) OR Shipped IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),Lost_Sales_Date,120) <= CONVER' +
        'T(VARCHAR(10),@DATE,120)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),BidResultDate,120) <= CONVERT(' +
        'VARCHAR(10),@DATE,120)) OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)'
      'ORDER BY Finalized_Sales'
      ''
      '')
    Left = 632
    Top = 329
    ParamData = <
      item
        Name = 'DATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryActiveStage: TFDQuery
    Connection = dmProductionSalesActivityReport.conMPCS
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :Date'
      'DECLARE @TOMORROW DATETIME'
      ''
      'SET @TOMORROW = DATEADD(dd, 1, @DATE)'
      ''
      'SET @TOMORROW = DATEADD(dd, 1, @DATE) '
      'SELECT JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',CustomProduction AS ProductionCustom'
      #9',JD.TotalTimeOnJob'
      #9',JD.TotalTimeOnJobEng'
      #9',JD.Sales_Class'
      #9',C.Name AS Contractor'
      #9',JD.ArchitectID'
      #9',JD.DesignerID'
      #9',JD.Buyer'
      #9',JD.OWNER'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial'
      #9',JD.Department'
      #9',JD.Mfg_Start'
      #9',JD.Shipped AS ShippedDate'
      #9',JD.InstallScorecardDate AS InstallDate'
      #9',CTL.team'
      #9',CTL.Number_Of_Units'
      #9',CS.CabinetJobStage AS JobStage'
      #9',CTL.bidtype'
      #9',CTL.bidsubmitted AS StageDate'
      #9',CTL.bidamount AS StageAmount'
      #9',CTL.LFbid AS StageLF'
      
        #9',COALESCE(CTL.bidamount / NULLIF(CTL.LFbid, 0), 0) AS StagePerL' +
        'F'
      #9',CTL.bidsubmitted AS BidDate'
      #9',CTL.bidamount AS BidAmount'
      #9',CTL.LFbid AS BidLF'
      #9',JD.Approved_Sales AS SoldDate'
      #9',JD.Sales_Amount AS SoldAmount'
      #9',LF_SIZE AS SoldLF'
      #9',Finalized_Sales AS FinalizedDate'
      #9',Finalized_Sales_Amount AS FinalizeAmount'
      #9',LF_Size_Final AS FinalizedLF'
      #9',CTL.bidlogtype'
      #9',CTL.bidresultdate AS LostBidDate'
      #9',CTL.bidresult AS LostBidReason'
      #9',CTL.awardedto'
      #9',CTL.awardreason'
      #9',CTL.Lost_Sales_Date AS LostSaleDate'
      #9',JC.Factor'
      #9',JC.ComputerCost'
      #9',JC.CabinetCost'
      #9','#39'1 - Active Bids'#39' AS ReportStage'
      #9',LS.Lead_Provider'
      #9',LS.Lead_Type'
      #9',LS.Lead_Category'
      #9',LS.Lead_Source'
      #9',P.ProjectName'
      #9',PT.Description AS JobType'
      #9',PP.[Plan]'
      #9',JD.Lot_Num'
      #9',PD.BuildingNumber'
      #9',JD.pd_Release'
      #9',JD.pd_BuildSequence'
      #9',PRD.DecisionBy'
      #9',PRD.DecisionDate'
      'FROM PCJobData JD'
      'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD.ID'
      'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      'LEFT OUTER JOIN PCProjectType PT ON PT.ID = JD.PCProjectTypeID'
      'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      'LEFT OUTER JOIN PCProjectData PRD ON PRD.JobID = JD.ID'
      'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE CAST(bidsubmitted AS DATE) <= CAST(@DATE AS DATE)'
      
        #9'AND (CAST(Approved_Sales AS DATE) > CAST(@DATE AS DATE) OR Appr' +
        'oved_Sales IS NULL)'
      
        #9'AND (CAST(Finalized_Sales AS DATE) > CAST(@DATE AS DATE) OR Fin' +
        'alized_Sales IS NULL)'
      
        #9'AND (CAST(Shipped AS DATE) > CAST(@DATE AS DATE) OR Shipped IS ' +
        'NULL)'
      
        #9'AND (CAST(bidresultdate AS DATE) >= CAST(@TOMORROW AS DATE) OR ' +
        'bidresultdate IS NULL)'
      
        #9'AND (CAST(PRD.DecisionDate AS DATE) > CAST(@DATE AS DATE) OR PR' +
        'D.DecisionDate IS NULL)'
      #9'AND JD.Sales_Initial = '#39'PD'#39' '
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CASE WHEN JD.Sales_Initial = '#39'PD'#39' THEN '#39'Production'#39' ELSE '#39'Cust' +
        'om'#39' END AS ProductionCustom'
      #9',JD.TotalTimeOnJob'
      #9',JD.TotalTimeOnJobEng'
      #9',JD.Sales_Class'
      #9',C.Name AS Contractor'
      #9',JD.ArchitectID'
      #9',JD.DesignerID'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial'
      #9',JD.Department'
      #9',JD.Mfg_Start'
      #9',JD.Shipped AS ShippedDate'
      #9',JD.InstallScorecardDate'
      ''
      #9',CTL.team'
      #9',CTL.Number_Of_Units'
      #9',CS.CabinetJobStage AS JobStage'
      #9',CTL.bidtype'
      ''
      #9',JD.Approved_Sales AS StageDate'
      #9',JD.Finalized_Sales_Amount AS StageAmount'
      #9',LF_SIZE As StageLF'
      
        #9',COALESCE(JD.Sales_Amount / NULLIF(JD.LF_SIZE, 0), 0) AS StageP' +
        'erLF'
      ''
      #9',CTL.bidsubmitted AS BidDate'
      #9',CTL.bidamount AS BidAmount'
      #9',CTL.LFbid AS BidLF'
      ''
      #9',JD.Approved_Sales AS SoldDate'
      #9',JD.Sales_Amount AS SoldAmount'
      #9',JD.LF_SIZE As SoldLF'
      ''
      #9',JD.Finalized_Sales AS FinalizedDate'
      #9',JD.Finalized_Sales_Amount AS FinalizeAmount'
      #9',JD.LF_Size_Final AS FinalizedLF'
      ''
      #9',CTL.bidlogtype'
      #9',CTL.bidresultdate AS LostBidDate'
      #9',CTL.bidresult AS LostBidReason'
      #9',CTL.awardedto'
      #9',CTL.awardreason'
      #9',CTL.Lost_Sales_Date AS LostSaleDate'
      #9',JC.Factor'
      #9',JC.ComputerCost'
      #9',JC.CabinetCost'
      #9','#39'2 - Active Sales'#39' AS ReportStage'
      #9',LS.Lead_Provider'
      #9',LS.Lead_Type'
      #9',LS.Lead_Category'
      #9',LS.Lead_Source'
      #9',P.ProjectName'
      #9',PT.Description AS JobType'
      #9',PP.[Plan]'
      #9',JD.Lot_Num'
      #9',PD.BuildingNumber'
      #9',JD.pd_Release'
      #9',JD.pd_BuildSequence'
      ''
      #9',PRD.DecisionBy'
      #9',PRD.DecisionDate'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD .ID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProjectType PT ON PT.ID = JD.PCProjectTypeID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      #9'LEFT OUTER JOIN PCProjectData PRD ON PRD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CAST(Approved_Sales AS DATE) <= CAST(@DATE AS DATE) AND' +
        ' Approved_Sales IS NOT NULL)'
      
        '    AND (CAST(Finalized_Sales AS DATE) > CAST(@DATE AS DATE) OR ' +
        'Finalized_Sales IS NULL)'
      
        '    AND ((NOT CAST(Lost_Sales_Date AS DATE) <= CAST(@DATE AS DAT' +
        'E)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CAST(BidResultDate AS DATE) <= CAST(@DATE AS DATE)' +
        ') OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CASE WHEN JD.Sales_Initial = '#39'PD'#39' THEN '#39'Production'#39' ELSE '#39'Cust' +
        'om'#39' END AS ProductionCustom'
      #9',JD.TotalTimeOnJob'
      #9',JD.TotalTimeOnJobEng'
      #9',JD.Sales_Class'
      #9',C.Name AS Contractor'
      #9',JD.ArchitectID'
      #9',JD.DesignerID'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial'
      #9',JD.Department'
      #9',JD.Mfg_Start'
      #9',JD.Shipped AS ShippedDate'
      #9',JD.InstallScorecardDate'
      ''
      #9',CTL.team'
      #9',CTL.Number_Of_Units'
      #9',CS.CabinetJobStage AS JobStage'
      #9',CTL.bidtype'
      ''
      #9',Finalized_Sales AS StageDate'
      #9',Finalized_Sales_Amount AS StageAmount'
      #9',LF_Size_Final AS StageLF'
      
        #9',COALESCE(JD.Finalized_Sales_Amount / NULLIF(JD.LF_Size_Final, ' +
        '0), 0) AS StagePerLF'
      ''
      #9',CTL.bidsubmitted AS BidDate'
      #9',CTL.bidamount AS BidAmount'
      #9',CTL.LFbid AS BidLF'
      ''
      #9',JD.Approved_Sales AS SoldDate'
      #9',JD.Sales_Amount AS SoldAmount'
      #9',LF_SIZE As SoldLF'
      ''
      #9',Finalized_Sales AS FinalizedDate'
      #9',Finalized_Sales_Amount AS FinalizeAmount'
      #9',LF_Size_Final AS FinalizedLF'
      ''
      #9',CTL.bidlogtype'
      #9',CTL.bidresultdate AS LostBidDate'
      #9',CTL.bidresult AS LostBidReason'
      #9',CTL.awardedto'
      #9',CTL.awardreason'
      #9',CTL.Lost_Sales_Date AS LostSaleDate'
      #9',JC.Factor'
      #9',JC.ComputerCost'
      #9',JC.CabinetCost'
      #9','#39'3 - MFG/Storage'#39' AS ReportStage'
      #9',LS.Lead_Provider'
      #9',LS.Lead_Type'
      #9',LS.Lead_Category'
      #9',LS.Lead_Source'
      #9',P.ProjectName'
      #9',PT.Description AS JobType'
      #9',PP.[Plan]'
      #9',JD.Lot_Num'
      #9',PD.BuildingNumber'
      #9',JD.pd_Release'
      #9',JD.pd_BuildSequence'
      ''
      #9',PRD.DecisionBy'
      #9',PRD.DecisionDate'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      #9'LEFT OUTER JOIN vLeadsStuff LS ON LS.JobID = JD .ID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProjectType PT ON PT.ID = JD.PCProjectTypeID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      #9'LEFT OUTER JOIN PCProjectData PRD ON PRD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE (COALESCE (JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')    '
      
        '    AND (CAST(Finalized_Sales AS DATE) <= CAST(@DATE AS DATE) AN' +
        'D Finalized_Sales IS NOT NULL)'
      
        '    AND (CAST(Shipped AS DATE) > CAST(@DATE AS DATE) OR Shipped ' +
        'IS NULL)'
      
        '    AND ((NOT CAST(Lost_Sales_Date AS DATE) <= CAST(@DATE AS DAT' +
        'E)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CAST(BidResultDate AS DATE) <= CAST(@DATE AS DATE)' +
        ') OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)')
    Left = 296
    Top = 505
    ParamData = <
      item
        Name = 'DATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46023d
      end>
  end
end
