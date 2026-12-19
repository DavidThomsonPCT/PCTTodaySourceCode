inherited frmVendorList: TfrmVendorList
  Left = 2104
  Top = 53
  Caption = 'Vendors'
  ClientHeight = 810
  ClientWidth = 1585
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 791
    Width = 1585
  end
  object pnlMain: TPanel [1]
    Left = 0
    Top = 41
    Width = 1585
    Height = 750
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 658
    ExplicitHeight = 298
    object grdVendorList: TcxGrid
      Left = 1
      Top = 1
      Width = 1583
      Height = 748
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollMode = scmDefault
      RootLevelOptions.DetailTabsPosition = dtpTop
      OnActiveTabChanged = grdVendorListActiveTabChanged
      ExplicitWidth = 656
      ExplicitHeight = 296
      object tvVendorProductLine: TcxGridDBTableView
        OnDblClick = tvVendorProductLineDblClick
        OnMouseDown = tvVendorProductLineMouseDown
        OnEditing = tvVendorProductLineEditing
        DataController.DataSource = dsVendorProductLines
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'VendorID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvVendorProductLineCompanyName
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvVendorProductLinePOLaborAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvVendorProductLinePOMaterialAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvVendorProductLineTotalPOAmount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvVendorProductLineCompanyName
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvVendorProductLinePOLaborAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvVendorProductLinePOMaterialAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvVendorProductLineTotalPOAmount
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmVendor.styOddRow
        OnCustomDrawColumnHeader = tvVendorProductLineCustomDrawColumnHeader
        object tvVendorProductLineProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLineName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvVendorProductLineProductLineStylesGetContentStyle
          Width = 75
        end
        object tvVendorProductLinePOType: TcxGridDBColumn
          Caption = 'Vendor Type'
          DataBinding.FieldName = 'POType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvVendorProductLineVendorID: TcxGridDBColumn
          Caption = 'Vendor ID'
          DataBinding.FieldName = 'VendorID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvVendorProductLineCreatedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'CreatedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvVendorProductLineCreatedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'CreatedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvVendorProductLineCompanyName: TcxGridDBColumn
          Caption = 'Vendor Name'
          DataBinding.FieldName = 'CompanyName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvVendorProductLineShowroom: TcxGridDBColumn
          Caption = 'Showroom Vendor'
          DataBinding.FieldName = 'Showroom'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvVendorProductLineStreetNumber: TcxGridDBColumn
          Caption = 'Street#'
          DataBinding.FieldName = 'StreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvVendorProductLineContact: TcxGridDBColumn
          Caption = 'Main Contact'
          DataBinding.FieldName = 'MainContact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 140
        end
        object tvVendorProductLineMainPhone: TcxGridDBColumn
          Caption = 'Phone'
          DataBinding.FieldName = 'MainPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvVendorProductLineStreetName: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'StreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvVendorProductLineSuitePOBox: TcxGridDBColumn
          Caption = 'Suite/PO Box'
          DataBinding.FieldName = 'SuitePOBox'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvVendorProductLineCity: TcxGridDBColumn
          DataBinding.FieldName = 'City'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvVendorProductLineState: TcxGridDBColumn
          DataBinding.FieldName = 'State'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvVendorProductLineZipCode: TcxGridDBColumn
          Caption = 'Zip'
          DataBinding.FieldName = 'ZipCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvVendorProductLineNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-Up'
          DataBinding.FieldName = 'NextFollowUp'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvVendorProductLineFollowUpComments: TcxGridDBColumn
          Caption = 'Last Follow-Up Comments'
          DataBinding.FieldName = 'FollowUpComments'
          HeaderAlignmentHorz = taCenter
          Width = 225
        end
        object tvVendorProductLineWebSite: TcxGridDBColumn
          Caption = 'Web Site'
          DataBinding.FieldName = 'WebSite'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          HeaderAlignmentHorz = taCenter
          Width = 215
        end
        object tvVendorProductLinePOMaterialAmount: TcxGridDBColumn
          Caption = 'PO Material Amount'
          DataBinding.FieldName = 'POMaterialAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvVendorProductLinePOLaborAmount: TcxGridDBColumn
          Caption = 'PO Labor Amount'
          DataBinding.FieldName = 'POLaborAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvVendorProductLineTotalPOAmount: TcxGridDBColumn
          Caption = 'PO Total Amount'
          DataBinding.FieldName = 'TotalPOAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 2
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvVendorProductLinePOMaterialCount: TcxGridDBColumn
          Caption = 'PO Material Count'
          DataBinding.FieldName = 'POMaterialCount'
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
        object tvVendorProductLinePOLaborCount: TcxGridDBColumn
          Caption = 'PO Labor Count'
          DataBinding.FieldName = 'POLaborCount'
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
        object tvVendorProductLineTotalPOCount: TcxGridDBColumn
          Caption = 'PO Total Count'
          DataBinding.FieldName = 'TotalPOCount'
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
        object tvVendorProductLineStatus: TcxGridDBColumn
          DataBinding.FieldName = 'Status'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvVendorProductLineLoggedBy: TcxGridDBColumn
          Caption = 'Status By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvVendorProductLineLoggedDate: TcxGridDBColumn
          Caption = 'Status Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvVendorProductLineReason: TcxGridDBColumn
          Caption = 'Status Reason'
          DataBinding.FieldName = 'Reason'
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object tvVendors: TcxGridDBTableView
        OnDblClick = tvVendorsDblClick
        OnMouseDown = tvVendorsMouseDown
        OnEditing = tvVendorsEditing
        DataController.DataSource = dsVendors
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'VendorID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvVendorsCompanyName
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvVendorsPOLaborAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvVendorsPOMaterialAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvVendorsTotalPOAmount
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvVendorsPOLaborCount
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvVendorsPOMaterialCount
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvVendorsTotalPOCount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvVendorsCompletePOAmount
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvVendorsCompletePOCount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvVendorsActivePOAmount
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvVendorsActivePOCount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvVendorsCompanyName
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvVendorsPOLaborAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvVendorsPOMaterialAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvVendorsTotalPOAmount
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvVendorsPOLaborCount
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvVendorsPOMaterialCount
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvVendorsTotalPOCount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvVendorsCompletePOAmount
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvVendorsCompletePOCount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvVendorsActivePOAmount
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvVendorsActivePOCount
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmVendor.styOddRow
        OnCustomDrawColumnHeader = tvVendorProductLineCustomDrawColumnHeader
        object tvVendorsVendorID: TcxGridDBColumn
          Caption = 'Vendor ID'
          DataBinding.FieldName = 'VendorID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvVendorsCreatedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'CreatedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvVendorsCreatedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'CreatedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvVendorsProductLines: TcxGridDBColumn
          Caption = 'Product Lines'
          DataBinding.FieldName = 'ProductLines'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvVendorsVendorType: TcxGridDBColumn
          Caption = 'Vendor Type'
          DataBinding.FieldName = 'VendorType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvVendorsCompanyName: TcxGridDBColumn
          Caption = 'Vendor Name'
          DataBinding.FieldName = 'CompanyName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 150
        end
        object tvVendorsShowroomVendor: TcxGridDBColumn
          Caption = 'Showroom Vendor'
          DataBinding.FieldName = 'ShowroomVendor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvVendorsContact: TcxGridDBColumn
          Caption = 'Main Contact'
          DataBinding.FieldName = 'MainContact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 140
        end
        object tvVendorsMainPhone: TcxGridDBColumn
          Caption = 'Phone'
          DataBinding.FieldName = 'ContactPrimaryPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvVendorsStreetNumber: TcxGridDBColumn
          Caption = 'Street#'
          DataBinding.FieldName = 'StreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 66
        end
        object tvVendorsStreetName: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'StreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvVendorsSuitePOBox: TcxGridDBColumn
          Caption = 'Suite/POBox'
          DataBinding.FieldName = 'SuitePOBox'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvVendorsCity: TcxGridDBColumn
          DataBinding.FieldName = 'City'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvVendorsState: TcxGridDBColumn
          DataBinding.FieldName = 'State'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvVendorsZipCode: TcxGridDBColumn
          Caption = 'Zip'
          DataBinding.FieldName = 'ZipCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvVendorsNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-Up'
          DataBinding.FieldName = 'NextFollowUp'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvVendorsNextFollowUpStylesGetContentStyle
          Width = 68
        end
        object tvVendorsFollowUpComments: TcxGridDBColumn
          Caption = 'Last Follow-Up Comments'
          DataBinding.FieldName = 'FollowUpComments'
          HeaderAlignmentHorz = taCenter
          Width = 225
        end
        object tvVendorsWebSite: TcxGridDBColumn
          Caption = 'Web Site'
          DataBinding.FieldName = 'WebSite'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          HeaderAlignmentHorz = taCenter
          Width = 215
        end
        object tvVendorsPOMaterialAmount: TcxGridDBColumn
          Caption = 'PO Material Amount'
          DataBinding.FieldName = 'POMaterialAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvVendorsPOLaborAmount: TcxGridDBColumn
          Caption = 'PO Labor Amount'
          DataBinding.FieldName = 'POLaborAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvVendorsTotalPOAmount: TcxGridDBColumn
          Caption = 'PO Total Amount'
          DataBinding.FieldName = 'TotalPOAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvVendorsPOMaterialCount: TcxGridDBColumn
          Caption = 'PO Material Count'
          DataBinding.FieldName = 'POMaterialCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvVendorsPOLaborCount: TcxGridDBColumn
          Caption = 'PO Labor Count'
          DataBinding.FieldName = 'POLaborCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvVendorsTotalPOCount: TcxGridDBColumn
          Caption = 'PO Total Count'
          DataBinding.FieldName = 'TotalPOCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvVendorsActivePOAmount: TcxGridDBColumn
          Caption = 'Active PO Amount'
          DataBinding.FieldName = 'ActivePOAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvVendorsActivePOCount: TcxGridDBColumn
          Caption = 'Active PO Count'
          DataBinding.FieldName = 'ActivePOCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvVendorsCompletePOAmount: TcxGridDBColumn
          Caption = 'Complete PO Amount'
          DataBinding.FieldName = 'CompletePOAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvVendorsCompletePOCount: TcxGridDBColumn
          Caption = 'Complete PO Count'
          DataBinding.FieldName = 'CompletePOCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvVendorsStatus: TcxGridDBColumn
          DataBinding.FieldName = 'Status'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvVendorsLoggedBy: TcxGridDBColumn
          Caption = 'Status By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvVendorsLoggedDate: TcxGridDBColumn
          Caption = 'Status Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvVendorsReason: TcxGridDBColumn
          Caption = 'Status Reason'
          DataBinding.FieldName = 'Reason'
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object lvVendors: TcxGridLevel
        Caption = 'Vendors'
        GridView = tvVendors
      end
      object lvVendorProductLine: TcxGridLevel
        Caption = 'Vendor by Product Lines'
        GridView = tvVendorProductLine
      end
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1585
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 658
    DesignSize = (
      1585
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 424
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmVendor.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdVendorList
      end
      object btnReset: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdVendorList
      end
      object ToolButton3: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 94
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdVendorList
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 133
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        GridLink = grdVendorList
      end
      object ToolButton2: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 180
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 219
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintSetup: TPCTPageSetup
        Left = 258
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Print Setup'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton5: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 8
        Style = tbsSeparator
      end
    end
    object btnHelp: TcxButton
      Left = 1534
      Top = 1
      Width = 42
      Height = 39
      Hint = 'Help'
      Anchors = [akTop, akRight]
      OptionsImage.ImageIndex = 0
      OptionsImage.Images = dmVendor.cxImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      Visible = False
      OnClick = btnHelpClick
      ExplicitLeft = 607
    end
    object btnFindAdd: TButton
      Left = 448
      Top = 8
      Width = 121
      Height = 25
      Caption = 'Find / Add Vendor'
      TabOrder = 2
      OnClick = btnFindAddClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 248
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 302
  end
  inherited tmrCheckUpdate: TTimer
    Left = 118
    Top = 204
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 116
    Top = 240
  end
  object qryVendorProductLines: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' VPL.VendorID AS VPLVendorID'#13#10#9',VPL.ProductLineID'#13#10#9',C' +
      'ASE '#13#10#9#9'WHEN ISNULL(V.InstallVendor,0) = 1 THEN '#39'Material'#39#13#10#9#9'WH' +
      'EN ISNULL(V.InstallVendor,0) = 1 THEN '#39'Labor'#39#13#10#9' END AS POType'#13#10 +
      #9',PL.Name AS ProductLineName'#13#10#9',V.VendorID'#13#10#9',V.CompanyName'#13#10#9',V' +
      'A.StreetNumber'#13#10#9',VA.StreetName'#13#10#9',VA.SuitePOBox'#13#10#9',VA.City'#13#10#9',V' +
      'A.State'#13#10#9',VA.ZipCode'#13#10#9',VA.MainPhone'#13#10#9',VA.WebSite'#13#10#9',V.Contact' +
      #13#10#9',V.LicenseNumber'#13#10#9',V.Comment'#13#10#9',V.ProjectType'#13#10#9',V.PricingFi' +
      'lename'#13#10#9',V.InstallVendor'#13#10#9',V.MainContactID'#13#10#9',V.BusinessFolder' +
      'Link'#13#10#9',V.LoggedBy AS CreatedBy'#13#10#9',V.LoggedDate AS CreatedDate'#13#10 +
      #9',VS.TotalPOAmount'#13#10#9',VS.POMaterialAmount'#13#10#9',VS.POLaborAmount'#13#10#9 +
      ',VS.TotalPOCount'#13#10#9',VS.POMaterialCount'#13#10#9',VS.POLaborCount'#13#10#9',VPL' +
      '.Showroom'#13#10#9',ISNULL(LC.First_Name,'#39#39')+'#39' '#39'+ISNULL(LC.Last_Name,'#39#39 +
      ') AS MainContact'#13#10#9',S.Status'#13#10#9',S.LoggedBy'#13#10#9',S.LoggedDate'#13#10#9',S.' +
      'Reason'#13#10'FROM VendorProductLines VPL'#13#10#9'INNER JOIN PCTProductType ' +
      'PL ON PL.ProductTypeID = VPL.ProductLineID'#13#10#9'RIGHT OUTER JOIN Ve' +
      'ndor V ON V.VendorID = VPL.VendorID'#13#10#9'LEFT OUTER JOIN (SELECT TO' +
      'P 1 * FROM VendorAddresses ORDER BY ID) VA ON VA.VendorID = V.Ve' +
      'ndorID'#13#10#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.VendorID = V.Ve' +
      'ndorID AND LC.ID = V.MainContactID'#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT' +
      #13#10#9#9#9' VF.VendorID'#13#10#9#9#9',VF.Comments AS FollowUpComments'#13#10#9#9#9',VF.N' +
      'extFollowUp'#13#10#9#9'FROM Vendor_Followup VF'#13#10#9#9#9'INNER JOIN  '#13#10#9#9#9#9'(SE' +
      'LECT'#13#10#9#9#9#9#9'VG.VendorID'#13#10#9#9#9#9#9',MAX(VG.FollowUpID) AS FollowUpID'#13#10 +
      #9#9#9#9'FROM Vendor_Followup  VG'#13#10#9#9#9#9'GROUP BY VendorID) VL  ON VL.F' +
      'ollowUpID = VF.FollowUpID) LV ON V.VendorID = LV.VendorID'#13#10#9'LEFT' +
      ' OUTER JOIN '#13#10#9#9'(SELECT '#13#10#9#9#9'PO.VendorID'#13#10#9#9#9',PO.ProductLine'#13#10#9#9 +
      #9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 END) AS POMateria' +
      'lCount'#13#10#9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN 1 END) AS' +
      ' POLaborCount'#13#10#9#9#9',COUNT(*) AS TotalPOCount'#13#10#9#9#9',SUM(CASE WHEN I' +
      'SNULL(InstallPO,0) = 0 THEN Amount END) AS POMaterialAmount'#13#10#9#9#9 +
      ',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN Amount END) AS POLab' +
      'orAmount'#13#10#9#9#9',SUM(Amount) AS TotalPOAmount'#13#10#9#9'FROM _MTO_Purchase' +
      'Orders PO'#13#10#9#9'GROUP BY PO.VendorID, PO.ProductLine) VS ON VS.Vend' +
      'orID = V.VendorID  AND VS.ProductLine = PL.Name'#13#10#9'LEFT OUTER JOI' +
      'N '#13#10#9#9'(SELECT'#13#10#9#9#9' H1.VendorID'#13#10#9#9#9',H1.Status'#13#10#9#9#9',H1.LoggedBy'#13#10 +
      #9#9#9',H1.LoggedDate'#13#10#9#9#9',H1.Reason'#13#10#9#9'FROM VendorStatusHistory H1'#13 +
      #10#9#9#9'INNER JOIN  '#13#10#9#9#9#9'(SELECT'#13#10#9#9#9#9#9'H2.VendorID'#13#10#9#9#9#9#9',MAX(H2.ID' +
      ') AS ID'#13#10#9#9#9#9'FROM VendorStatusHistory H2'#13#10#9#9#9#9'GROUP BY VendorID)' +
      ' H ON H.ID = H1.ID) S ON S.VendorID = V.VendorID'#13#10
    Parameters = <>
    Left = 240
    Top = 288
  end
  object dsVendorProductLines: TDataSource
    DataSet = qryVendorProductLines
    Left = 232
    Top = 344
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 416
    Top = 161
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdVendorList
      PageNumberFormat = pnfNumeral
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
      ReportDocument.CreationDate = 45639.443472152780000000
      ReportTitle.Text = 'Vendor List'
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryVendors: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'V.VendorID'#13#10#9',V.CompanyName'#13#10#9',VA.StreetNumber'#13#10#9',VA.S' +
      'treetName'#13#10#9',VA.SuitePOBox'#13#10#9',VA.City'#13#10#9',VA.State'#13#10#9',VA.ZipCode'#13 +
      #10#9',VA.MainPhone'#13#10#9',V.WebSite'#13#10#9',V.Contact'#13#10#9',V.LicenseNumber'#13#10#9',' +
      'V.Comment'#13#10#9',V.ProjectType'#13#10#9',V.PricingFilename'#13#10#9',V.InstallVend' +
      'or'#13#10#9',V.MainContactID'#13#10#9',V.BusinessFolderLink'#13#10#9',V.LoggedBy AS C' +
      'reatedBy'#13#10#9',V.LoggedDate AS CreatedDate'#13#10#9',LV.NextFollowUp'#13#10#9',LV' +
      '.FollowUpComments'#13#10#9',VS.TotalPOAmount'#13#10#9',VS.POMaterialAmount'#13#10#9',' +
      'VS.POLaborAmount'#13#10#9',VS.TotalPOCount'#13#10#9',VS.POMaterialCount'#13#10#9',VS.' +
      'POLaborCount'#13#10#9',PL.ProductLines'#13#10#9',PL.VendorType'#13#10#9',VS.ActivePOA' +
      'mount'#13#10#9',VS.ActivePOCount'#13#10#9',VS.CompletePOAmount'#13#10#9',VS.CompleteP' +
      'OCount'#13#10#9',ISNULL(LC.First_Name,'#39#39')+'#39' '#39'+ISNULL(LC.Last_Name,'#39#39') A' +
      'S MainContact'#13#10#9',LC.Phone AS ContactPrimaryPhone'#13#10#9',(SELECT CASE' +
      ' WHEN COUNT(VendorID) > 0 THEN '#39'Yes'#39' ELSE '#39'No'#39' END '#13#10#9'  FROM Ven' +
      'dorProductLines'#13#10#9'  WHERE VendorID = V.VendorID AND ISNULL(Showr' +
      'oom,0) = 1) AS ShowroomVendor'#13#10#9',S.Status'#13#10#9',S.LoggedBy'#13#10#9',S.Log' +
      'gedDate'#13#10#9',S.Reason'#13#10'FROM Vendor V'#13#10#9'LEFT OUTER JOIN (SELECT TOP' +
      ' 1 * FROM VendorAddresses ORDER BY ID) VA ON VA.VendorID = V.Ven' +
      'dorID'#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT'#13#10#9#9#9' VF.VendorID'#13#10#9#9#9',VF.Com' +
      'ments AS FollowUpComments'#13#10#9#9#9',VF.NextFollowUp'#13#10#9#9'FROM Vendor_Fo' +
      'llowup VF'#13#10#9#9#9'INNER JOIN  '#13#10#9#9#9#9'(SELECT'#13#10#9#9#9#9#9'VG.VendorID'#13#10#9#9#9#9#9 +
      ',MAX(VG.FollowUpID) AS FollowUpID'#13#10#9#9#9#9'FROM Vendor_Followup  VG'#13 +
      #10#9#9#9#9'GROUP BY VendorID) VL  ON VL.FollowUpID = VF.FollowUpID) LV' +
      ' ON V.VendorID = LV.VendorID'#13#10#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT'#13#10#9#9 +
      #9' H1.VendorID'#13#10#9#9#9',H1.Status'#13#10#9#9#9',H1.LoggedBy'#13#10#9#9#9',H1.LoggedDate' +
      #13#10#9#9#9',H1.Reason'#13#10#9#9'FROM VendorStatusHistory H1'#13#10#9#9#9'INNER JOIN  '#13 +
      #10#9#9#9#9'(SELECT'#13#10#9#9#9#9#9'H2.VendorID'#13#10#9#9#9#9#9',MAX(H2.ID) AS ID'#13#10#9#9#9#9'FROM' +
      ' VendorStatusHistory H2'#13#10#9#9#9#9'GROUP BY VendorID) H ON H.ID = H1.I' +
      'D) S ON S.VendorID = V.VendorID'#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT '#13#10 +
      #9#9#9'PO.VendorID'#13#10#9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1' +
      ' END) AS POMaterialCount'#13#10#9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) ' +
      '= 1 THEN 1 END) AS POLaborCount'#13#10#9#9#9',COUNT(*) AS TotalPOCount'#13#10#9 +
      #9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN Amount END) AS POM' +
      'aterialAmount'#13#10#9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN Am' +
      'ount END) AS POLaborAmount'#13#10#9#9#9',SUM(Amount) AS TotalPOAmount'#13#10#9#9 +
      #9',SUM(CASE WHEN LEFT(PO.Stage,2) IN ('#39'01'#39','#39'02'#39','#39'03'#39','#39'04'#39','#39'05'#39','#39'0' +
      '7'#39') THEN 1 END) AS ActivePOCount '#13#10#9#9#9',SUM(CASE WHEN LEFT(PO.Sta' +
      'ge,2) IN ('#39'01'#39','#39'02'#39','#39'03'#39','#39'04'#39','#39'05'#39','#39'07'#39') THEN Amount END) AS Act' +
      'ivePOAmount'#13#10#9#9#9',SUM(CASE WHEN LEFT(PO.Stage,2) IN ('#39'06'#39','#39'08'#39') T' +
      'HEN 1 END) AS CompletePOCount '#13#10#9#9#9',SUM(CASE WHEN LEFT(PO.Stage,' +
      '2) IN ('#39'06'#39','#39'08'#39') THEN Amount END) AS CompletePOAmount'#13#10#9#9'FROM _' +
      'MTO_PurchaseOrders PO'#13#10#9#9'GROUP BY PO.VendorID) VS ON VS.VendorID' +
      ' = V.VendorID'#13#10#9'LEFT OUTER JOIN vVendorProductLines PL ON PL.Ven' +
      'dorID = v.VendorID'#13#10#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.Ven' +
      'dorID = V.VendorID AND LC.ID = V.MainContactID'
    Parameters = <>
    Left = 248
    Top = 169
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 248
    Top = 225
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdVendorList
    PopupMenus = <>
    Left = 616
    Top = 513
  end
  object pmVendors: TPopupMenu
    Left = 112
    Top = 433
    object ShowPOs1: TMenuItem
      Caption = 'Show POs'
      OnClick = ShowPOs1Click
    end
  end
  object pmVendorProductLines: TPopupMenu
    Left = 256
    Top = 465
    object ShowPOs2: TMenuItem
      Caption = 'Show POs'
      OnClick = ShowPOs2Click
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 424
    Top = 321
  end
end
