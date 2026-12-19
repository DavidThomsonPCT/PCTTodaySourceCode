inherited frmLeadsMgt: TfrmLeadsMgt
  Left = 1920
  Top = 45
  Caption = 'Leads Management'
  ClientHeight = 338
  Menu = mReports
  Position = poMainFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 319
    ExplicitTop = 917
  end
  object grdPermits: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 658
    Height = 278
    Align = alClient
    TabOrder = 1
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdPermitsActiveTabChanged
    ExplicitWidth = 1910
    ExplicitHeight = 876
    object tvNonCustomerPermits: TcxGridDBTableView
      OnDblClick = tvNonCustomerPermitsDblClick
      OnMouseDown = tvCustomerPermitsMouseDown
      OnEditing = tvCustomerPermitsEditing
      DataController.DataSource = dsNonCustomers
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '$0,0;($0,0)'
          Kind = skSum
          Position = spFooter
          Column = tvNonCustomerPermitsWorkValuation
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvNonCustomerPermitsReportDate
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '$0,0'
          Kind = skSum
          Column = tvNonCustomerPermitsWorkValuation
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvNonCustomerPermitsReportDate
        end>
      DataController.OnCompare = tvCustomerPermitsDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHiding = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = styCream
      OnCustomDrawColumnHeader = tvCustomerPermitsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvCustomerPermitsCustomDrawGroupCell
      object tvNonCustomerPermitsPermitsID: TcxGridDBColumn
        Caption = 'Permit ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 57
      end
      object tvNonCustomerPermitsLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 57
      end
      object tvNonCustomerPermitsReportDate: TcxGridDBColumn
        Caption = 'Report Date'
        DataBinding.FieldName = 'ReportDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        OnGetFilterValues = tvNonCustomerPermitsReportDateGetFilterValues
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soDescending
        Width = 69
      end
      object tvNonCustomerPermitsAccountManager: TcxGridDBColumn
        Caption = 'Permit. Acct. Mgr.'
        DataBinding.FieldName = 'AccountManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvNonCustomerPermitsContractorAccountManager: TcxGridDBColumn
        Caption = 'Contr. Acct. Mgr.'
        DataBinding.FieldName = 'ContractorAccountManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvNonCustomerPermitsCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvNonCustomerPermitsBuildingDept: TcxGridDBColumn
        Caption = 'Building Dept'
        DataBinding.FieldName = 'BuildingDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvNonCustomerPermitsProposedWork: TcxGridDBColumn
        Caption = 'Proposed Work'
        DataBinding.FieldName = 'ProposedWork'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 98
      end
      object tvNonCustomerPermitsPermitStatus: TcxGridDBColumn
        Caption = 'Permit Status'
        DataBinding.FieldName = 'PermitStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvCustomerPermitsPermitStatusStylesGetContentStyle
        Width = 75
      end
      object tvNonCustomerPermitsNewRemodel: TcxGridDBColumn
        Caption = 'New or Remodel'
        DataBinding.FieldName = 'NewRemodel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvNonCustomerPermitsInIgnoreList: TcxGridDBColumn
        Caption = 'In Ignore List'
        DataBinding.FieldName = 'InIgnoreList'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvNonCustomerPermitsWorkIncludes: TcxGridDBColumn
        Caption = 'Work Includes'
        DataBinding.FieldName = 'WorkIncludes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvNonCustomerPermitsWorkValuation: TcxGridDBColumn
        Caption = 'Work Valuation'
        DataBinding.FieldName = 'WorkValuation'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$0,0;($0,0)'
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvNonCustomerPermitsDateApplied: TcxGridDBColumn
        Caption = 'Date Applied'
        DataBinding.FieldName = 'DateApplied'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvNonCustomerPermitsDatePermitIssued: TcxGridDBColumn
        Caption = 'Date Permit Issued'
        DataBinding.FieldName = 'DatePermitIssued'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvNonCustomerPermitsRanking: TcxGridDBColumn
        Caption = 'Permit Ranking'
        DataBinding.FieldName = 'Ranking'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvNonCustomerPermitsJobsBid: TcxGridDBColumn
        Caption = '# of Jobs Bid'
        DataBinding.FieldName = 'JobsBid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvNonCustomerPermitsPossibleMatches: TcxGridDBColumn
        Caption = 'Possible Matches'
        DataBinding.FieldName = 'PossibleMatches'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvNonCustomerPermitsSiteStreetNumber: TcxGridDBColumn
        Caption = 'Site Street #'
        DataBinding.FieldName = 'SiteStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvNonCustomerPermitsSiteStreetName: TcxGridDBColumn
        Caption = 'Site Street Name'
        DataBinding.FieldName = 'SiteStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvNonCustomerPermitsSiteCity: TcxGridDBColumn
        Caption = 'Site City'
        DataBinding.FieldName = 'SiteCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvNonCustomerPermitsSiteState: TcxGridDBColumn
        Caption = 'Site State'
        DataBinding.FieldName = 'SiteState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 34
      end
      object tvNonCustomerPermitsSiteZip: TcxGridDBColumn
        Caption = 'Site Zip'
        DataBinding.FieldName = 'SiteZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object tvNonCustomerPermitsOwnerLastName: TcxGridDBColumn
        Caption = 'Owner Last Name'
        DataBinding.FieldName = 'OwnerLastName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvNonCustomerPermitsOwnerFirstName: TcxGridDBColumn
        Caption = 'Owner First Name'
        DataBinding.FieldName = 'OwnerFirstName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 103
      end
      object tvNonCustomerPermitsOwnerStreetNumber: TcxGridDBColumn
        Caption = 'Owner Street Number'
        DataBinding.FieldName = 'OwnerStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvNonCustomerPermitsOwnerStreetName: TcxGridDBColumn
        Caption = 'Owner Street Name'
        DataBinding.FieldName = 'OwnerStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 115
      end
      object tvNonCustomerPermitsOwnerCity: TcxGridDBColumn
        Caption = 'Owner City'
        DataBinding.FieldName = 'OwnerCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 113
      end
      object tvNonCustomerPermitsOwnerState: TcxGridDBColumn
        Caption = 'Owner State'
        DataBinding.FieldName = 'OwnerState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 31
      end
      object tvNonCustomerPermitsOwnerZip: TcxGridDBColumn
        Caption = 'Owner Zip'
        DataBinding.FieldName = 'OwnerZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object tvNonCustomerPermitsOwnerPhone: TcxGridDBColumn
        Caption = 'Owner Phone'
        DataBinding.FieldName = 'OwnerPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvNonCustomerPermitsLicense: TcxGridDBColumn
        DataBinding.FieldName = 'License'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvNonCustomerPermitsContractorPermitName: TcxGridDBColumn
        Caption = 'Contractor Permit Name'
        DataBinding.FieldName = 'ContractorPermitName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvNonCustomerPermitsContractorName: TcxGridDBColumn
        Caption = 'Linked Contractor Name'
        DataBinding.FieldName = 'ContractorName'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmJobLeads.styBold
        Width = 125
      end
      object tvNonCustomerPermitsCustomerType: TcxGridDBColumn
        Caption = 'Company Type'
        DataBinding.FieldName = 'Customer_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvNonCustomerPermitsStatusID: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'StatusID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvNonCustomerPermitsStatusDetailID: TcxGridDBColumn
        Caption = 'Status Detail'
        DataBinding.FieldName = 'StatusDetailID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmJobLeads.dsStatusDetail
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
      object tvNonCustomerPermitsPermitCount: TcxGridDBColumn
        Caption = 'No. of Permits'
        DataBinding.FieldName = 'PermitCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
      end
      object tvNonCustomerPermitsContractorID: TcxGridDBColumn
        Caption = 'Link to Contractor'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object tvNonCustomerPermitsColumn1: TcxGridDBColumn
        Caption = 'Contractor Linked Method'
        DataBinding.FieldName = 'ContractorLinkedMethod'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvNonCustomerPermitsContractorLinkedBy: TcxGridDBColumn
        Caption = 'Contractor Linked By'
        DataBinding.FieldName = 'ContractorLinkedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvNonCustomerPermitsContractorLinkedDate: TcxGridDBColumn
        Caption = 'Contractor Linked Date'
        DataBinding.FieldName = 'ContractorLinkedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvNonCustomerPermitsLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvNonCustomerPermitsContractorStreetNumber: TcxGridDBColumn
        Caption = 'Contractor Street Number'
        DataBinding.FieldName = 'ContractorStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvNonCustomerPermitsContractorStreetName: TcxGridDBColumn
        Caption = 'Contractor Street Name'
        DataBinding.FieldName = 'ContractorStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvNonCustomerPermitsContractorCity: TcxGridDBColumn
        Caption = 'Contractor City'
        DataBinding.FieldName = 'ContractorCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvNonCustomerPermitsContractorState: TcxGridDBColumn
        Caption = 'Contractor State'
        DataBinding.FieldName = 'ContractorState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvNonCustomerPermitsContractorZip: TcxGridDBColumn
        Caption = 'Contractor Zip'
        DataBinding.FieldName = 'ContractorZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvNonCustomerPermitsContractorPhone: TcxGridDBColumn
        Caption = 'Contractor Phone'
        DataBinding.FieldName = 'ContractorPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 86
      end
      object tvNonCustomerPermitsEmail: TcxGridDBColumn
        Caption = 'Contractor Email'
        DataBinding.FieldName = 'Email'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvNonCustomerPermitsWebSite: TcxGridDBColumn
        Caption = 'Contractor WebSite'
        DataBinding.FieldName = 'WebSite'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvNonCustomerPermitsDesignerType: TcxGridDBColumn
        Caption = 'Designer Type'
        DataBinding.FieldName = 'DesignerType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 75
      end
      object tvNonCustomerPermitsDesignerCompany: TcxGridDBColumn
        Caption = 'Designer Company'
        DataBinding.FieldName = 'DesignerCompany'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvNonCustomerPermitsArchitect: TcxGridDBColumn
        DataBinding.FieldName = 'Architect'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 119
      end
      object tvNonCustomerPermitsArchitectStreetNumber: TcxGridDBColumn
        Caption = 'Architect Street Number'
        DataBinding.FieldName = 'ArchitectStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvNonCustomerPermitsArchitectStreetName: TcxGridDBColumn
        Caption = 'Architect StreetName'
        DataBinding.FieldName = 'ArchitectStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvNonCustomerPermitsArchitectCity: TcxGridDBColumn
        Caption = 'Architect City'
        DataBinding.FieldName = 'ArchitectCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvNonCustomerPermitsArchitectState: TcxGridDBColumn
        Caption = 'Architect State'
        DataBinding.FieldName = 'ArchitectState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvNonCustomerPermitsArchitectZip: TcxGridDBColumn
        Caption = 'Architect Zip'
        DataBinding.FieldName = 'ArchitectZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvNonCustomerPermitsArchitectPhone: TcxGridDBColumn
        Caption = 'Architect Phone'
        DataBinding.FieldName = 'ArchitectPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 103
      end
      object tvNonCustomerPermitsLastChangeDate: TcxGridDBColumn
        Caption = 'Last Change Date'
        DataBinding.FieldName = 'LastChangeDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvNonCustomerPermitsLastChangeBy: TcxGridDBColumn
        Caption = 'Last Change By'
        DataBinding.FieldName = 'LastChangeBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvNonCustomerPermitsOriginalFileName: TcxGridDBColumn
        Caption = 'Original FileName'
        DataBinding.FieldName = 'OriginalFileName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvNonCustomerPermitsRegion: TcxGridDBColumn
        DataBinding.FieldName = 'Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 41
      end
      object tvNonCustomerPermitsSub_Region: TcxGridDBColumn
        Caption = 'Sub-Region'
        DataBinding.FieldName = 'Sub_Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvNonCustomerPermitsAssignedSalesRep: TcxGridDBColumn
        Caption = 'Cab. Rep'
        DataBinding.FieldName = 'AssignedSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 62
      end
      object tvNonCustomerPermitsPermitsSalesRep: TcxGridDBColumn
        Caption = 'Permits Sales Rep'
        DataBinding.FieldName = 'PermitsSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object tvNonCustomerPermitsContractorSales_Person: TcxGridDBColumn
        Caption = 'Contractor Sales Rep'
        DataBinding.FieldName = 'ContractorSales_Person'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvNonCustomerPermitsLinkedJobID: TcxGridDBColumn
        Caption = 'Linked JobID'
        DataBinding.FieldName = 'LinkedJobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvNonCustomerPermitsJobNum: TcxGridDBColumn
        Caption = 'Linked Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvNonCustomerPermitsPart: TcxGridDBColumn
        Caption = 'Linked Part'
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvNonCustomerPermitsClosedDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'ClosedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvNonCustomerPermitsClosedBy: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'ClosedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 117
      end
      object tvNonCustomerPermitsClosedReason: TcxGridDBColumn
        Caption = 'Closed Reason'
        DataBinding.FieldName = 'ClosedReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvNonCustomerPermitsClosedComments: TcxGridDBColumn
        Caption = 'Closed Comments'
        DataBinding.FieldName = 'ClosedComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 203
      end
      object tvNonCustomerPermitsComments: TcxGridDBColumn
        Caption = 'Permit Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 152
      end
      object tvNonCustomerPermitsNextFollowUpComments: TcxGridDBColumn
        Caption = 'Next FollowUp Comments'
        DataBinding.FieldName = 'NextFollowUpComments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 446
      end
      object tvNonCustomerPermitsFollowupPurpose: TcxGridDBColumn
        Caption = 'Follow-up Purpose'
        DataBinding.FieldName = 'FollowupPurpose'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvNonCustomerPermitsNextFollowupDate: TcxGridDBColumn
        Caption = 'Next FollowUp Date'
        DataBinding.FieldName = 'NextFollowUpDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvNonCustomerPermitsProject_Coord: TcxGridDBColumn
        Caption = 'Project Coordinator'
        DataBinding.FieldName = 'Project_Coord'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmJobLeads.dsProjectCoordinators
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvNonCustomerPermitsAssignedPrjCoord: TcxGridDBColumn
        Caption = 'Assigned Project Coordinator'
        DataBinding.FieldName = 'AssignedPrjCoord'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmJobLeads.dsProjectCoordinators
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvNonCustomerPermitsClass: TcxGridDBColumn
        DataBinding.FieldName = 'Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvNonCustomerPermitsAccountManagerID: TcxGridDBColumn
        Caption = 'Account Manager ID'
        DataBinding.FieldName = 'AccountManagerID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
    end
    object tvCustomerPermits: TcxGridDBTableView
      OnDblClick = tvCustomerPermitsDblClick
      OnMouseDown = tvCustomerPermitsMouseDown
      OnEditing = tvCustomerPermitsEditing
      DataController.DataSource = dsCustomers
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '$0,0;($0,0)'
          Kind = skSum
          Position = spFooter
          Column = tvCustomerPermitsWorkValuation
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvCustomerPermitsReportDate
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '$0,0'
          Kind = skSum
          Column = tvCustomerPermitsWorkValuation
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvCustomerPermitsReportDate
        end>
      DataController.OnCompare = tvCustomerPermitsDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHiding = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = styCream
      OnCustomDrawColumnHeader = tvCustomerPermitsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvCustomerPermitsCustomDrawGroupCell
      object tvCustomerPermitsPermitsID: TcxGridDBColumn
        Caption = 'Permit ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 57
      end
      object tvCustomerPermitsLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 57
      end
      object tvCustomerPermitsReportDate: TcxGridDBColumn
        Caption = 'Report Date'
        DataBinding.FieldName = 'ReportDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        OnGetFilterValues = tvNonCustomerPermitsReportDateGetFilterValues
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soDescending
        Width = 69
      end
      object tvCustomerPermitsAccountManager: TcxGridDBColumn
        Caption = 'Permit Acct. Mgr.'
        DataBinding.FieldName = 'AccountManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvCustomerPermitsContractorAccountManager: TcxGridDBColumn
        Caption = 'Contr. Acct. Mgr.'
        DataBinding.FieldName = 'ContractorAccountManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvCustomerPermitsCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvCustomerPermitsBuildingDept: TcxGridDBColumn
        Caption = 'Building Dept'
        DataBinding.FieldName = 'BuildingDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvCustomerPermitsProposedWork: TcxGridDBColumn
        Caption = 'Proposed Work'
        DataBinding.FieldName = 'ProposedWork'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 98
      end
      object tvCustomerPermitsPermitStatus: TcxGridDBColumn
        Caption = 'Permit Status'
        DataBinding.FieldName = 'PermitStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvCustomerPermitsPermitStatusStylesGetContentStyle
        Width = 75
      end
      object tvCustomerPermitsNewRemodel: TcxGridDBColumn
        Caption = 'New or Remodel'
        DataBinding.FieldName = 'NewRemodel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvCustomerPermitsInIgnoreList: TcxGridDBColumn
        Caption = 'In Ignore List'
        DataBinding.FieldName = 'InIgnoreList'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCustomerPermitsWorkIncludes: TcxGridDBColumn
        Caption = 'Work Includes'
        DataBinding.FieldName = 'WorkIncludes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomerPermitsWorkValuation: TcxGridDBColumn
        Caption = 'Work Valuation'
        DataBinding.FieldName = 'WorkValuation'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$0,0;($0,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvCustomerPermitsDateApplied: TcxGridDBColumn
        Caption = 'Date Applied'
        DataBinding.FieldName = 'DateApplied'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvCustomerPermitsDatePermitIssued: TcxGridDBColumn
        Caption = 'Date Permit Issued'
        DataBinding.FieldName = 'DatePermitIssued'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomerPermitsRanking: TcxGridDBColumn
        Caption = 'Permit Ranking'
        DataBinding.FieldName = 'Ranking'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCustomerPermitsJobsBid: TcxGridDBColumn
        Caption = '# of Jobs Bid'
        DataBinding.FieldName = 'JobsBid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCustomerPermitsPossibleMatches: TcxGridDBColumn
        Caption = 'Possible Matches'
        DataBinding.FieldName = 'PossibleMatches'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCustomerPermitsSiteStreetNumber: TcxGridDBColumn
        Caption = 'Site Street #'
        DataBinding.FieldName = 'SiteStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCustomerPermitsSiteStreetName: TcxGridDBColumn
        Caption = 'Site Street Name'
        DataBinding.FieldName = 'SiteStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomerPermitsSiteCity: TcxGridDBColumn
        Caption = 'Site City'
        DataBinding.FieldName = 'SiteCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomerPermitsSiteState: TcxGridDBColumn
        Caption = 'Site State'
        DataBinding.FieldName = 'SiteState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 34
      end
      object tvCustomerPermitsSiteZip: TcxGridDBColumn
        Caption = 'Site Zip'
        DataBinding.FieldName = 'SiteZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object tvCustomerPermitsOwnerLastName: TcxGridDBColumn
        Caption = 'Owner Last Name'
        DataBinding.FieldName = 'OwnerLastName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomerPermitsOwnerFirstName: TcxGridDBColumn
        Caption = 'Owner First Name'
        DataBinding.FieldName = 'OwnerFirstName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 103
      end
      object tvCustomerPermitsOwnerStreetNumber: TcxGridDBColumn
        Caption = 'Owner Street Number'
        DataBinding.FieldName = 'OwnerStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCustomerPermitsOwnerStreetName: TcxGridDBColumn
        Caption = 'Owner Street Name'
        DataBinding.FieldName = 'OwnerStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 115
      end
      object tvCustomerPermitsOwnerCity: TcxGridDBColumn
        Caption = 'Owner City'
        DataBinding.FieldName = 'OwnerCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 113
      end
      object tvCustomerPermitsOwnerState: TcxGridDBColumn
        Caption = 'Owner State'
        DataBinding.FieldName = 'OwnerState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 31
      end
      object tvCustomerPermitsOwnerZip: TcxGridDBColumn
        Caption = 'Owner Zip'
        DataBinding.FieldName = 'OwnerZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object tvCustomerPermitsOwnerPhone: TcxGridDBColumn
        Caption = 'Owner Phone'
        DataBinding.FieldName = 'OwnerPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvCustomerPermitsContractorName: TcxGridDBColumn
        Caption = 'Linked Contractor Name'
        DataBinding.FieldName = 'ContractorName'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.OnStartClick = tvCustomerPermitsContractorNamePropertiesStartClick
        Properties.Prefix = ''
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmJobLeads.styBold
        Width = 125
      end
      object tvCustomerPermitsCustomerType: TcxGridDBColumn
        Caption = 'Company Type'
        DataBinding.FieldName = 'Customer_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomerPermitsStatusID: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'StatusID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvCustomerPermitsStatusDetailID: TcxGridDBColumn
        Caption = 'Status Detail'
        DataBinding.FieldName = 'StatusDetailID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmJobLeads.dsStatusDetail
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
      object tvCustomerPermitsPermitCount: TcxGridDBColumn
        Caption = 'No. of Permits'
        DataBinding.FieldName = 'PermitCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
      end
      object tvCustomerPermitsLicense: TcxGridDBColumn
        DataBinding.FieldName = 'License'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomerPermitsContractorPermitName: TcxGridDBColumn
        Caption = 'Contractor Permit Name'
        DataBinding.FieldName = 'ContractorPermitName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvCustomerPermitsContractorID: TcxGridDBColumn
        Caption = 'Link to Contractor'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object tvCustomerPermitsContractorLinkedMethod: TcxGridDBColumn
        Caption = 'Contractor Linked Method'
        DataBinding.FieldName = 'ContractorLinkedMethod'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvCustomerPermitsContractorLinkedBy: TcxGridDBColumn
        Caption = 'Contractor Linked By'
        DataBinding.FieldName = 'ContractorLinkedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvCustomerPermitsContractorLinkedDate: TcxGridDBColumn
        Caption = 'Contractor Linked Date'
        DataBinding.FieldName = 'ContractorLinkedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvCustomerPermitsLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomerPermitsContractorStreetNumber: TcxGridDBColumn
        Caption = 'Contractor Street Number'
        DataBinding.FieldName = 'ContractorStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvCustomerPermitsContractorStreetName: TcxGridDBColumn
        Caption = 'Contractor Street Name'
        DataBinding.FieldName = 'ContractorStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomerPermitsContractorCity: TcxGridDBColumn
        Caption = 'Contractor City'
        DataBinding.FieldName = 'ContractorCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCustomerPermitsContractorState: TcxGridDBColumn
        Caption = 'Contractor State'
        DataBinding.FieldName = 'ContractorState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvCustomerPermitsContractorZip: TcxGridDBColumn
        Caption = 'Contractor Zip'
        DataBinding.FieldName = 'ContractorZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCustomerPermitsContractorPhone: TcxGridDBColumn
        Caption = 'Contractor Phone'
        DataBinding.FieldName = 'ContractorPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 86
      end
      object tvCustomerPermitsEmail: TcxGridDBColumn
        Caption = 'Contractor Email'
        DataBinding.FieldName = 'Email'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvCustomerPermitsWebSite: TcxGridDBColumn
        Caption = 'Contractor WebSite'
        DataBinding.FieldName = 'WebSite'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvCustomerPermitsDesignerType: TcxGridDBColumn
        Caption = 'Designer Type'
        DataBinding.FieldName = 'DesignerType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomerPermitsDesignerCompany: TcxGridDBColumn
        Caption = 'Designer Company'
        DataBinding.FieldName = 'DesignerCompany'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomerPermitsArchitect: TcxGridDBColumn
        DataBinding.FieldName = 'Architect'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 119
      end
      object tvCustomerPermitsArchitectStreetNumber: TcxGridDBColumn
        Caption = 'Architect Street Number'
        DataBinding.FieldName = 'ArchitectStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvCustomerPermitsArchitectStreetName: TcxGridDBColumn
        Caption = 'Architect StreetName'
        DataBinding.FieldName = 'ArchitectStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvCustomerPermitsArchitectCity: TcxGridDBColumn
        Caption = 'Architect City'
        DataBinding.FieldName = 'ArchitectCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvCustomerPermitsArchitectState: TcxGridDBColumn
        Caption = 'Architect State'
        DataBinding.FieldName = 'ArchitectState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvCustomerPermitsArchitectZip: TcxGridDBColumn
        Caption = 'Architect Zip'
        DataBinding.FieldName = 'ArchitectZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCustomerPermitsArchitectPhone: TcxGridDBColumn
        Caption = 'Architect Phone'
        DataBinding.FieldName = 'ArchitectPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 103
      end
      object tvCustomerPermitsLastChangeDate: TcxGridDBColumn
        Caption = 'Last Change Date'
        DataBinding.FieldName = 'LastChangeDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvCustomerPermitsLastChangeBy: TcxGridDBColumn
        Caption = 'Last Change By'
        DataBinding.FieldName = 'LastChangeBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCustomerPermitsOriginalFileName: TcxGridDBColumn
        Caption = 'Original FileName'
        DataBinding.FieldName = 'OriginalFileName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvCustomerPermitsRegion: TcxGridDBColumn
        DataBinding.FieldName = 'Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 41
      end
      object tvCustomerPermitsSub_Region: TcxGridDBColumn
        Caption = 'Sub-Region'
        DataBinding.FieldName = 'Sub_Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCustomerPermitsAssignedSalesRep: TcxGridDBColumn
        Caption = 'Cab. Rep'
        DataBinding.FieldName = 'AssignedSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 62
      end
      object tvCustomerPermitsPermitsSalesRep: TcxGridDBColumn
        Caption = 'Permits Sales Rep'
        DataBinding.FieldName = 'PermitsSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object tvCustomerPermitsContractorSales_Person: TcxGridDBColumn
        Caption = 'Contractor Sales Rep'
        DataBinding.FieldName = 'ContractorSales_Person'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvCustomerPermitsLinkedJobID: TcxGridDBColumn
        Caption = 'Linked JobID'
        DataBinding.FieldName = 'LinkedJobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvCustomerPermitsJobNum: TcxGridDBColumn
        Caption = 'Linked Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvCustomerPermitsFinalizedSalesAmount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvCustomerPermitsPercentOfWork: TcxGridDBColumn
        Caption = '% of Work'
        DataBinding.FieldName = 'PercentOfWork'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0 %;(,0) %'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomerPermitsPart: TcxGridDBColumn
        Caption = 'Linked Part'
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvCustomerPermitsClosedDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'ClosedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCustomerPermitsClosedBy: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'ClosedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 117
      end
      object tvCustomerPermitsClosedReason: TcxGridDBColumn
        Caption = 'Closed Reason'
        DataBinding.FieldName = 'ClosedReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvCustomerPermitsClosedComments: TcxGridDBColumn
        Caption = 'Closed Comments'
        DataBinding.FieldName = 'ClosedComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 203
      end
      object tvCustomerPermitsComments: TcxGridDBColumn
        Caption = 'Permit Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 152
      end
      object tvCustomerPermitsNextFollowUpComments: TcxGridDBColumn
        Caption = 'Next FollowUp Comments'
        DataBinding.FieldName = 'NextFollowUpComments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 446
      end
      object tvCustomerPermitsFollowupPurpose: TcxGridDBColumn
        Caption = 'Follow-up Purpose'
        DataBinding.FieldName = 'FollowupPurpose'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvCustomerPermitsNextFollowupDate: TcxGridDBColumn
        Caption = 'Next FollowUp Date'
        DataBinding.FieldName = 'NextFollowUpDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvCustomerPermitsProject_Coord: TcxGridDBColumn
        Caption = 'Project Coordinator'
        DataBinding.FieldName = 'Project_Coord'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmJobLeads.dsProjectCoordinators
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCustomerPermitsAssignedPrjCoord: TcxGridDBColumn
        Caption = 'Assigned Project Coordinator'
        DataBinding.FieldName = 'AssignedPrjCoord'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmJobLeads.dsProjectCoordinators
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCustomerPermitsClass: TcxGridDBColumn
        DataBinding.FieldName = 'Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvCustomerPermitsAccountManagerID: TcxGridDBColumn
        Caption = 'Account Manager ID'
        DataBinding.FieldName = 'AccountManagerID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
    end
    object tvAllPermits: TcxGridDBTableView
      OnDblClick = tvAllPermitsDblClick
      OnMouseDown = tvCustomerPermitsMouseDown
      OnEditing = tvCustomerPermitsEditing
      DataController.DataSource = dsAllPermits
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '$0,0;($0,0)'
          Kind = skSum
          Position = spFooter
          Column = tvAllPermitsWorkValuation
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvAllPermitsReportDate
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '$0,0'
          Kind = skSum
          Column = tvAllPermitsWorkValuation
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvAllPermitsReportDate
        end>
      DataController.OnCompare = tvCustomerPermitsDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHiding = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = styCream
      OnCustomDrawColumnHeader = tvCustomerPermitsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvCustomerPermitsCustomDrawGroupCell
      object tvAllPermitsPermitsID: TcxGridDBColumn
        Caption = 'Permit ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 57
      end
      object tvAllPermitsLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 57
      end
      object tvAllPermitsReportDate: TcxGridDBColumn
        Caption = 'Report Date'
        DataBinding.FieldName = 'ReportDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soDescending
        Width = 69
      end
      object tvAllPermitsAccountManager: TcxGridDBColumn
        Caption = 'Permit. Acct. Mgr.'
        DataBinding.FieldName = 'AccountManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvAllPermitsContractorAccountManager: TcxGridDBColumn
        Caption = 'Contr. Acct. Mgr.'
        DataBinding.FieldName = 'ContractorAccountManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvAllPermitsCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvAllPermitsBuildingDept: TcxGridDBColumn
        Caption = 'Building Dept'
        DataBinding.FieldName = 'BuildingDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvAllPermitsProposedWork: TcxGridDBColumn
        Caption = 'Proposed Work'
        DataBinding.FieldName = 'ProposedWork'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 98
      end
      object tvAllPermitsPermitStatus: TcxGridDBColumn
        Caption = 'Permit Status'
        DataBinding.FieldName = 'PermitStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvCustomerPermitsPermitStatusStylesGetContentStyle
        Width = 75
      end
      object tvAllPermitsNewRemodel: TcxGridDBColumn
        Caption = 'New or Remodel'
        DataBinding.FieldName = 'NewRemodel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvAllPermitsWorkIncludes: TcxGridDBColumn
        Caption = 'Work Includes'
        DataBinding.FieldName = 'WorkIncludes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAllPermitsWorkValuation: TcxGridDBColumn
        Caption = 'Work Valuation'
        DataBinding.FieldName = 'WorkValuation'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$0,0;($0,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvAllPermitsDateApplied: TcxGridDBColumn
        Caption = 'Date Applied'
        DataBinding.FieldName = 'DateApplied'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvAllPermitsDatePermitIssued: TcxGridDBColumn
        Caption = 'Date Permit Issued'
        DataBinding.FieldName = 'DatePermitIssued'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllPermitsRanking: TcxGridDBColumn
        Caption = 'Permit Ranking'
        DataBinding.FieldName = 'Ranking'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvAllPermitsJobsBid: TcxGridDBColumn
        Caption = '# of Jobs Bid'
        DataBinding.FieldName = 'JobsBid'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvAllPermitsPossibleMatches: TcxGridDBColumn
        Caption = 'Possible Matches'
        DataBinding.FieldName = 'PossibleMatches'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvAllPermitsSiteStreetNumber: TcxGridDBColumn
        Caption = 'Site Street #'
        DataBinding.FieldName = 'SiteStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvAllPermitsSiteStreetName: TcxGridDBColumn
        Caption = 'Site Street Name'
        DataBinding.FieldName = 'SiteStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAllPermitsSiteCity: TcxGridDBColumn
        Caption = 'Site City'
        DataBinding.FieldName = 'SiteCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAllPermitsSiteState: TcxGridDBColumn
        Caption = 'Site State'
        DataBinding.FieldName = 'SiteState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 34
      end
      object tvAllPermitsSiteZip: TcxGridDBColumn
        Caption = 'Site Zip'
        DataBinding.FieldName = 'SiteZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object tvAllPermitsOwnerLastName: TcxGridDBColumn
        Caption = 'Owner Last Name'
        DataBinding.FieldName = 'OwnerLastName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAllPermitsOwnerFirstName: TcxGridDBColumn
        Caption = 'Owner First Name'
        DataBinding.FieldName = 'OwnerFirstName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 103
      end
      object tvAllPermitsOwnerStreetNumber: TcxGridDBColumn
        Caption = 'Owner Street Number'
        DataBinding.FieldName = 'OwnerStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvAllPermitsOwnerStreetName: TcxGridDBColumn
        Caption = 'Owner Street Name'
        DataBinding.FieldName = 'OwnerStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 115
      end
      object tvAllPermitsOwnerCity: TcxGridDBColumn
        Caption = 'Owner City'
        DataBinding.FieldName = 'OwnerCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 113
      end
      object tvAllPermitsOwnerState: TcxGridDBColumn
        Caption = 'Owner State'
        DataBinding.FieldName = 'OwnerState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 31
      end
      object tvAllPermitsOwnerZip: TcxGridDBColumn
        Caption = 'Owner Zip'
        DataBinding.FieldName = 'OwnerZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object tvAllPermitsOwnerPhone: TcxGridDBColumn
        Caption = 'Owner Phone'
        DataBinding.FieldName = 'OwnerPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvAllPermitsContractorName: TcxGridDBColumn
        Caption = 'Linked Contractor Name'
        DataBinding.FieldName = 'ContractorName'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmJobLeads.styBold
        Width = 125
      end
      object tvAllPermitsCustomerType: TcxGridDBColumn
        Caption = 'Company Type'
        DataBinding.FieldName = 'Customer_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllPermitsStatusID: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'StatusID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvAllPermitsStatusDetailID: TcxGridDBColumn
        Caption = 'Status Detail'
        DataBinding.FieldName = 'StatusDetailID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmJobLeads.dsStatusDetail
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
      object tvAllPermitsPermitCount: TcxGridDBColumn
        Caption = 'No. of Permits'
        DataBinding.FieldName = 'PermitCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
      end
      object tvAllPermitsLicense: TcxGridDBColumn
        DataBinding.FieldName = 'License'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllPermitsContractorPermitName: TcxGridDBColumn
        Caption = 'Contractor Permit Name'
        DataBinding.FieldName = 'ContractorPermitName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvAllPermitsContractorID: TcxGridDBColumn
        Caption = 'Link to Contractor'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object tvAllPermitsContractorLinkedMethod: TcxGridDBColumn
        Caption = 'Contractor Linked Method'
        DataBinding.FieldName = 'ContractorLinkedMethod'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvAllPermitsContractorLinkedBy: TcxGridDBColumn
        Caption = 'Contractor Linked By'
        DataBinding.FieldName = 'ContractorLinkedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvAllPermitsContractorLinkedDate: TcxGridDBColumn
        Caption = 'Contractor Linked Date'
        DataBinding.FieldName = 'ContractorLinkedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvAllPermitsLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllPermitsContractorStreetNumber: TcxGridDBColumn
        Caption = 'Contractor Street Number'
        DataBinding.FieldName = 'ContractorStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllPermitsContractorStreetName: TcxGridDBColumn
        Caption = 'Contractor Street Name'
        DataBinding.FieldName = 'ContractorStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAllPermitsContractorCity: TcxGridDBColumn
        Caption = 'Contractor City'
        DataBinding.FieldName = 'ContractorCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAllPermitsContractorState: TcxGridDBColumn
        Caption = 'Contractor State'
        DataBinding.FieldName = 'ContractorState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvAllPermitsContractorZip: TcxGridDBColumn
        Caption = 'Contractor Zip'
        DataBinding.FieldName = 'ContractorZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvAllPermitsContractorPhone: TcxGridDBColumn
        Caption = 'Contractor Phone'
        DataBinding.FieldName = 'ContractorPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 86
      end
      object tvAllPermitsEmail: TcxGridDBColumn
        Caption = 'Contractor Email'
        DataBinding.FieldName = 'Email'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAllPermitsWebSite: TcxGridDBColumn
        Caption = 'Contractor WebSite'
        DataBinding.FieldName = 'WebSite'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAllPermitsDesignerType: TcxGridDBColumn
        Caption = 'Designer Type'
        DataBinding.FieldName = 'DesignerType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllPermitsDesignerCompany: TcxGridDBColumn
        Caption = 'Designer Company'
        DataBinding.FieldName = 'DesignerCompany'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllPermitsArchitect: TcxGridDBColumn
        DataBinding.FieldName = 'Architect'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 119
      end
      object tvAllPermitsArchitectStreetNumber: TcxGridDBColumn
        Caption = 'Architect Street Number'
        DataBinding.FieldName = 'ArchitectStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvAllPermitsArchitectStreetName: TcxGridDBColumn
        Caption = 'Architect StreetName'
        DataBinding.FieldName = 'ArchitectStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvAllPermitsArchitectCity: TcxGridDBColumn
        Caption = 'Architect City'
        DataBinding.FieldName = 'ArchitectCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvAllPermitsArchitectState: TcxGridDBColumn
        Caption = 'Architect State'
        DataBinding.FieldName = 'ArchitectState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvAllPermitsArchitectZip: TcxGridDBColumn
        Caption = 'Architect Zip'
        DataBinding.FieldName = 'ArchitectZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAllPermitsArchitectPhone: TcxGridDBColumn
        Caption = 'Architect Phone'
        DataBinding.FieldName = 'ArchitectPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 103
      end
      object tvAllPermitsLastChangeDate: TcxGridDBColumn
        Caption = 'Last Change Date'
        DataBinding.FieldName = 'LastChangeDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvAllPermitsLastChangeBy: TcxGridDBColumn
        Caption = 'Last Change By'
        DataBinding.FieldName = 'LastChangeBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAllPermitsOriginalFileName: TcxGridDBColumn
        Caption = 'Original FileName'
        DataBinding.FieldName = 'OriginalFileName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvAllPermitsRegion: TcxGridDBColumn
        DataBinding.FieldName = 'Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 41
      end
      object tvAllPermitsSub_Region: TcxGridDBColumn
        Caption = 'Sub-Region'
        DataBinding.FieldName = 'Sub_Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAllPermitsAssignedSalesRep: TcxGridDBColumn
        Caption = 'Cab. Rep'
        DataBinding.FieldName = 'AssignedSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 62
      end
      object tvAllPermitsPermitsSalesRep: TcxGridDBColumn
        Caption = 'Permits Sales Rep'
        DataBinding.FieldName = 'PermitsSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object tvAllPermitsContractorSales_Person: TcxGridDBColumn
        Caption = 'Contractor Sales Rep'
        DataBinding.FieldName = 'ContractorSales_Person'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvAllPermitsLinkedJobID: TcxGridDBColumn
        Caption = 'Linked JobID'
        DataBinding.FieldName = 'LinkedJobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvAllPermitsJobNum: TcxGridDBColumn
        Caption = 'Linked Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllPermitsPart: TcxGridDBColumn
        Caption = 'Linked Part'
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvAllPermitsClosedDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'ClosedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllPermitsClosedBy: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'ClosedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 117
      end
      object tvAllPermitsClosedReason: TcxGridDBColumn
        Caption = 'Closed Reason'
        DataBinding.FieldName = 'ClosedReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvAllPermitsClosedComments: TcxGridDBColumn
        Caption = 'Closed Comments'
        DataBinding.FieldName = 'ClosedComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 203
      end
      object tvAllPermitsComments: TcxGridDBColumn
        Caption = 'Permit Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 152
      end
      object tvAllPermitsProject_Coord: TcxGridDBColumn
        Caption = 'Project Coordinator'
        DataBinding.FieldName = 'Project_Coord'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmJobLeads.dsProjectCoordinators
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvAllPermitsAssignedPrjCoord: TcxGridDBColumn
        Caption = 'Assigned Project Coordinator'
        DataBinding.FieldName = 'AssignedPrjCoord'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmJobLeads.dsProjectCoordinators
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvAllPermitsClass: TcxGridDBColumn
        DataBinding.FieldName = 'Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvAllPermitsAccountManagerID: TcxGridDBColumn
        Caption = 'Account Manager ID'
        DataBinding.FieldName = 'AccountManagerID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
    end
    object tvBidLog: TcxGridDBTableView
      OnDblClick = tvBidLogDblClick
      OnMouseDown = tvBidLogMouseDown
      OnEditing = tvBidLogEditing
      DataController.DataSource = dsBidLog
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvBidLogJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvBidLogCabinetBidAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvBidLogCabinetJobStageAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvBidLogWorkValuation
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvBidLogJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvBidLogCabinetBidAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvBidLogCabinetJobStageAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvBidLogWorkValuation
        end>
      DataController.OnCompare = tvBidLogDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmJobLeads.styOddRow
      OnCustomDrawColumnHeader = tvCustomerPermitsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvCustomerPermitsCustomDrawGroupCell
      object tvBidLogJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvBidLogJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 54
      end
      object tvBidLogPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 56
      end
      object tvBidLogContrAcctManager: TcxGridDBColumn
        Caption = 'Contr. Acct. Mgr'
        DataBinding.FieldName = 'ContrAcctManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvBidLogPermtAcctManager: TcxGridDBColumn
        Caption = 'Permit Acct. Mgr.'
        DataBinding.FieldName = 'PermtAcctManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvBidLogContractorID: TcxGridDBColumn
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
      object tvBidLogContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvBidLogArchitect: TcxGridDBColumn
        DataBinding.FieldName = 'Architect'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvBidLogDesigner: TcxGridDBColumn
        DataBinding.FieldName = 'Designer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvBidLogProjectType: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'ProjectType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object tvBidLogCustomerJobStatus: TcxGridDBColumn
        Caption = 'Customer Job Status'
        DataBinding.FieldName = 'CustomerJobStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBidLogCustomerJobStatusStylesGetContentStyle
        Width = 72
      end
      object tvBidLogJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 123
      end
      object tvBidLogJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 134
      end
      object tvBidLogSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvBidLogASLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBidLogCabinetBidDate: TcxGridDBColumn
        Caption = 'Cabinet Bid Date'
        DataBinding.FieldName = 'CabinetBidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 75
      end
      object tvBidLogCabinetBidAmount: TcxGridDBColumn
        Caption = 'Cabinet Bid Amount'
        DataBinding.FieldName = 'CabinetBidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 86
      end
      object tvBidLogCabinetJobStage: TcxGridDBColumn
        Caption = 'Cab. Current Stage'
        DataBinding.FieldName = 'CabinetJobStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 103
      end
      object tvBidLogCabinetJobStageDate: TcxGridDBColumn
        Caption = 'Cab. Current Date'
        DataBinding.FieldName = 'CabinetJobStageDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 92
      end
      object tvBidLogCabinetJobStageAmount: TcxGridDBColumn
        Caption = 'Cab. Current Amount'
        DataBinding.FieldName = 'CabinetJobStageAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 104
      end
      object tvBidLogClosedReason: TcxGridDBColumn
        Caption = 'Closed Reason'
        DataBinding.FieldName = 'ClosedReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidLogClosedDetail: TcxGridDBColumn
        Caption = 'Closed Detail'
        DataBinding.FieldName = 'ClosedDetail'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBidLogPossibleMatches: TcxGridDBColumn
        Caption = 'Possible Matches'
        DataBinding.FieldName = 'PossibleMatches'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
      end
      object tvBidLogPermitID: TcxGridDBColumn
        Caption = 'Permit ID'
        DataBinding.FieldName = 'PermitID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBidLogRanking: TcxGridDBColumn
        Caption = 'Permit Rank'
        DataBinding.FieldName = 'Ranking'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 43
      end
      object tvBidLogWorkValuation: TcxGridDBColumn
        Caption = 'Permit Work Valuation'
        DataBinding.FieldName = 'WorkValuation'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvBidLogReportDate: TcxGridDBColumn
        Caption = 'Permit Report Date'
        DataBinding.FieldName = 'ReportDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBidLogMonthDiff: TcxGridDBColumn
        Caption = 'Permit to Bid (mths)'
        DataBinding.FieldName = 'MonthDiff'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 mths;-,0 mths'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBidLogNewRemodel: TcxGridDBColumn
        Caption = 'New or Remodel'
        DataBinding.FieldName = 'NewRemodel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object tvBidLogPermitArcitect: TcxGridDBColumn
        Caption = 'Permit Arcitect'
        DataBinding.FieldName = 'PermitArcitect'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 140
      end
      object tvBidLogPermitContractor: TcxGridDBColumn
        Caption = 'Permit Contractor'
        DataBinding.FieldName = 'PermitContractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 140
      end
      object tvBidLogOwnerFirstName: TcxGridDBColumn
        Caption = 'Owner First Name'
        DataBinding.FieldName = 'OwnerFirstName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBidLogOwnerLastName: TcxGridDBColumn
        Caption = 'Owner Last Name'
        DataBinding.FieldName = 'OwnerLastName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBidLogWorkIncludes: TcxGridDBColumn
        Caption = 'Work Includes'
        DataBinding.FieldName = 'WorkIncludes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvBidLogPermitStatus: TcxGridDBColumn
        Caption = 'Permit Status'
        DataBinding.FieldName = 'PermitStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBidLogLinkedCount: TcxGridDBColumn
        Caption = 'Dup. Bids'
        DataBinding.FieldName = 'LinkedCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBidLogContractorsMatches: TcxGridDBColumn
        Caption = 'Contractors Match'
        DataBinding.FieldName = 'ContractorsMatches'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvBidLogHasPermit: TcxGridDBColumn
        Caption = 'Has Permit'
        DataBinding.FieldName = 'HasPermit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
    end
    object lvCustomers: TcxGridLevel
      Caption = 'Customer Permits'
      GridView = tvCustomerPermits
    end
    object lvNonCustomers: TcxGridLevel
      Caption = 'Non-Customer Permits'
      GridView = tvNonCustomerPermits
    end
    object lvAllPermits: TcxGridLevel
      Caption = 'All Permits'
      GridView = tvAllPermits
    end
    object lvBidLog: TcxGridLevel
      Caption = 'Bid Log'
      GridView = tvBidLog
    end
  end
  object pnlTop: TPanel [2]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1910
    DesignSize = (
      658
      41)
    object lblDateRange0: TLabel
      Left = 407
      Top = 8
      Width = 104
      Height = 13
      Caption = 'Start Date: 1/1/2007 '
    end
    object lblDateRange1: TLabel
      Left = 407
      Top = 8
      Width = 104
      Height = 13
      Caption = 'Start Date: 1/1/2007 '
    end
    object lblDateRange2: TLabel
      Left = 407
      Top = 8
      Width = 104
      Height = 13
      Caption = 'Start Date: 1/1/2007 '
    end
    object lblDateRange3: TLabel
      Left = 407
      Top = 8
      Width = 104
      Height = 13
      Caption = 'Start Date: 1/1/2007 '
    end
    object tlbrButtons: TToolBar
      Left = 1
      Top = 1
      Width = 391
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'tlbrButtons'
      DrawingStyle = dsGradient
      Images = dmJobLeads.imgLstButtonGlyphs
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPermits
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPermits
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrint: TToolButton
        Left = 86
        Top = 0
        Caption = 'btnPrint'
        ImageIndex = 3
        OnClick = btnPrintClick
      end
      object btnPrintPreview: TToolButton
        Left = 125
        Top = 0
        Caption = 'btnPrintPreview'
        ImageIndex = 4
        OnClick = btnPrintPreviewClick
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'btnPageSetup'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = PCTSecurePrinter
      end
      object Separator2: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'Separator2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapseAll'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPermits
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPermits
      end
      object ToolButton1: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 16
        Style = tbsSeparator
        Visible = False
      end
      object btnExportToExcel: TToolButton
        Left = 297
        Top = 0
        Hint = 'Export to excel'
        Caption = 'Export to excel'
        ImageIndex = 23
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportToExcelClick
      end
      object ToolButton2: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 344
        Top = 0
        Hint = 'Set Date Range'
        Caption = 'Date Range'
        ImageIndex = 21
        OnClick = btnDateRangeClick
      end
      object ToolButton3: TToolButton
        Left = 383
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 22
        Style = tbsSeparator
      end
    end
    object btnRankHelp: TButton
      Left = 628
      Top = 7
      Width = 22
      Height = 25
      Anchors = [akTop, akRight]
      Caption = '?'
      TabOrder = 1
      OnClick = btnRankHelpClick
      ExplicitLeft = 1880
    end
    object btnIncludeRanks: TButton
      Left = 808
      Top = 8
      Width = 137
      Height = 25
      Caption = 'Include Ranks 3 && 4'
      TabOrder = 2
      OnClick = btnIncludeRanksClick
    end
    object btnFindContractor: TButton
      Left = 992
      Top = 8
      Width = 105
      Height = 25
      Caption = 'Find Business'
      TabOrder = 3
      OnClick = btnFindContractorClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 776
    Top = 166
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 664
    Top = 166
  end
  inherited tmrCheckUpdate: TTimer
    Left = 218
    Top = 166
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 108
    Top = 216
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 553
    Top = 166
    PixelsPerInch = 96
    object styCream: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styRequiredField: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 12629242
      TextColor = clBlack
    end
    object styNormalField: TcxStyle
    end
  end
  object grdPermitsPopUp: TcxGridPopupMenu
    Grid = grdPermits
    PopupMenus = <>
    Left = 441
    Top = 166
  end
  object PCTSecurePrinter: TdxComponentPrinter
    CurrentLink = PCTSecurePrinterLink1
    Version = 0
    Left = 329
    Top = 166
    PixelsPerInch = 96
    object PCTSecurePrinterLink1: TdxGridReportLink
      Active = True
      Component = grdPermits
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 300
      PrinterPage.Margins.Right = 300
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45664.440133877320000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 888
    Top = 166
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 96
    Top = 168
  end
  object mReports: TMainMenu
    Left = 72
    Top = 272
    object Reports1: TMenuItem
      Caption = 'Reports'
      object RawPermitsData1: TMenuItem
        Caption = 'Raw Permits Data'
        OnClick = RawPermitsData1Click
      end
      object ClosedAudit1: TMenuItem
        Caption = 'Closed Audit'
        OnClick = ClosedAudit1Click
      end
    end
    object Modules1: TMenuItem
      Caption = 'Modules'
      object PermitClosedReasons1: TMenuItem
        Caption = 'Permit Closed Reasons'
        OnClick = PermitClosedReasons1Click
      end
      object PermitContractorIgnoreList1: TMenuItem
        Caption = 'Permit Contractor Ignore List'
        OnClick = PermitContractorIgnoreList1Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object ContractorAlias1: TMenuItem
        Caption = 'Contractor Alias'
        OnClick = ContractorAlias1Click
      end
    end
  end
  object pmCustomers: TPopupMenu
    Left = 408
    Top = 288
    object SeePermits1: TMenuItem
      Caption = 'See Permits'
      OnClick = SeePermits1Click
    end
    object AssignJob1: TMenuItem
      Caption = 'Assign Job #'
      OnClick = AssignJob1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object AddtoIgnoreList1: TMenuItem
      Caption = 'Add to Ignore List'
      OnClick = AddToIgnoreList1Click
    end
  end
  object pmPeriod: TPopupMenu
    Images = imgLstSortGlyphs
    Left = 226
    Top = 285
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
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 21495880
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
  object qryCustomers: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10'DECLARE @ONLY1 BIT = :Only1'#13#10'DECLARE @ONLY2 BIT ' +
      '= :Only2'#13#10'DECLARE @ONLY3 BIT = :Only3'#13#10'DECLARE @ONLY4 BIT = :Onl' +
      'y4'#13#10#13#10'SELECT P.* '#13#10#9',(SELECT COUNT(*) FROM mpcs.dbo.PCJobData JD' +
      #13#10#9#9'INNER JOIN mpcs.dbo.customteamlog CTL ON CTL.jobnum = JD.ID'#13 +
      #10#9'WHERE JD.Part IN ('#39#39','#39'A'#39') AND (JD.Sales_Initial <> '#39'PD'#39' OR JD.' +
      'ContractorID = 7655) AND'#13#10#9#9'JD.Job_Location = P.SiteCity AND'#13#10#9#9 +
      'CTL.Street_Num = P.SiteStreetNumber AND '#13#10#9#9'LEFT(CTL.Street_Name' +
      ',1) = LEFT(P.SiteStreetName,1) AND'#13#10#9#9'ISNULL(JD.PermitID,0) <> P' +
      '.ID) '#13#10#9'- (SELECT COUNT(*) FROM mpcs.dbo.NotPossibleMatches WHER' +
      'E PermitID = P.ID) AS PossibleMatches'#13#10#9',CNF.NextFollowUpComment' +
      's'#13#10#9',CNF.NextFollowUpDate'#13#10#9',CNF.FollowupPurpose'#13#10#9',(SELECT COUN' +
      'T(*) FROM mpcs.dbo.PCJobData WHERE PermitID = P.ID) AS JobsBid'#13#10 +
      #9',(SELECT CASE WHEN LoggedBy IS NULL THEN 0 ELSE 1 END FROM Igno' +
      'reList WHERE PermitContractorName = P.ContractorPermitName) AS I' +
      'nIgnoreList'#13#10#9',CASE WHEN P.WorkValuation <> 0 THEN (P.Finalized_' +
      'Sales_Amount / P.WorkValuation) * 100 ELSE 0 END AS PercentOfWor' +
      'k'#13#10'FROM vPermits P'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT ContractorID'#13#10#9 +
      #9#9',Comments AS NextFollowUpComments'#13#10#9#9#9',NextFollowUp AS NextFol' +
      'lowUpDate'#13#10#9#9#9',FP.Description AS FollowupPurpose'#13#10#9#9'FROM mpcs.db' +
      'o.Leads_FollowUP AS LF1'#13#10#9#9#9'LEFT OUTER JOIN mpcs.dbo.FollowUpPur' +
      'pose FP ON FP.ID = LF1.PurposeID'#13#10#9#9'WHERE ('#13#10#9#9#9#9'LF1.ID = ('#13#10#9#9#9 +
      #9#9'SELECT MAX(ID) AS MaxLogged'#13#10#9#9#9#9#9'FROM mpcs.dbo.Leads_FollowUP' +
      ' AS LF2'#13#10#9#9#9#9#9'WHERE (LF1.ContractorID = ContractorID)'#13#10#9#9#9#9#9#9'AND' +
      ' FollowUpSource IN ('#39'AM'#39','#39'Admin'#39')'#13#10#9#9#9#9#9'GROUP BY ContractorID'#13#10#9 +
      #9#9#9#9')'#13#10#9#9#9#9')'#13#10#9#9') AS CNF ON P.ContractorID = CNF.ContractorID'#13#10'W' +
      'HERE ISNULL(P.ContractorID,0) <> 0'#13#10#9'AND P.ReportDate BETWEEN @S' +
      'TARTDATE AND @ENDDATE'#13#10#9'AND '#13#10#9#9'((Ranking = CASE WHEN @ONLY1 = 1' +
      ' THEN 1 END) OR'#13#10#9#9' (Ranking = CASE WHEN @ONLY2 = 1 THEN 2 END) ' +
      'OR'#13#10#9#9' (Ranking = CASE WHEN @ONLY3 = 1 THEN 3 END) OR'#13#10#9#9' (Ranki' +
      'ng = CASE WHEN @ONLY4 = 1 THEN 4 END))'
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44562d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 44926d
      end
      item
        Name = 'Only1'
        DataType = ftBoolean
        Size = -1
        Value = True
      end
      item
        Name = 'Only2'
        DataType = ftBoolean
        Size = -1
        Value = True
      end
      item
        Name = 'Only3'
        DataType = ftBoolean
        Size = -1
        Value = False
      end
      item
        Name = 'Only4'
        DataType = ftBoolean
        Size = -1
        Value = False
      end>
    Left = 88
    Top = 472
  end
  object dsCustomers: TDataSource
    DataSet = qryCustomers
    Left = 88
    Top = 528
  end
  object qryAllPermits: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10#13#10'SELECT P.* '#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',(SELECT' +
      ' COUNT(*) FROM mpcs.dbo.PCJobData JD'#13#10#9#9'INNER JOIN mpcs.dbo.cust' +
      'omteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'WHERE JD.Part IN ('#39#39','#39'A'#39') ' +
      'AND (JD.Sales_Initial <> '#39'PD'#39' OR JD.ContractorID = 7655) AND'#13#10#9#9 +
      'JD.Job_Location = P.SiteCity AND'#13#10#9#9'CTL.Street_Num = P.SiteStree' +
      'tNumber AND '#13#10#9#9'LEFT(CTL.Street_Name,1) = LEFT(P.SiteStreetName,' +
      '1) AND'#13#10#9#9'ISNULL(JD.PermitID,0) <> P.ID) '#13#10#9'- (SELECT COUNT(*) F' +
      'ROM mpcs.dbo.NotPossibleMatches WHERE PermitID = P.ID) AS Possib' +
      'leMatches'#13#10#13#10#9',(SELECT COUNT(*) FROM mpcs.dbo.PCJobData WHERE Pe' +
      'rmitID = P.ID) AS JobsBid'#13#10'FROM vAllPermits_New P'#13#10#9'LEFT OUTER J' +
      'OIN (SELECT ID, JobNum, Part FROM mpcs.dbo.PCJobData) JD ON JD.I' +
      'D = P.LinkedJobID'#13#10'WHERE  P.ReportDate BETWEEN @STARTDATE AND @E' +
      'NDDATE --AND JD.JobNum IS NOT NULL'#13#10#13#10
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44562d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 44926d
      end>
    Left = 338
    Top = 472
  end
  object dsAllPermits: TDataSource
    DataSet = qryAllPermits
    Left = 338
    Top = 528
  end
  object qryBidLog: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10'SELECT '#13#10#9'JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part' +
      #13#10#9',JD.ContractorID'#13#10#9',C.Name AS Contractor'#13#10#9',CTL.CustomerJobSt' +
      'atus'#13#10#9',JD.ArchitectID'#13#10#9',A.Name As Arcitect'#13#10#9',JD.DesignerID'#13#10#9 +
      ',D.Name AS Designer'#13#10#9',CTL.bidtype AS ProjectType'#13#10#9',JD.Job_Name' +
      #13#10#9',JD.Job_Location'#13#10#9',JD.Sales_Initial'#13#10#9',CTL.loggedin AS Login' +
      'Date'#13#10#9',CTL.bidsubmitted AS CabinetBidDate'#13#10#9',CTL.bidamount AS C' +
      'abinetBidAmount'#13#10#9',CS.CabinetJobStage'#13#10#9',CS.CabinetJobStageDate'#13 +
      #10#9',CS.CabinetJobStageAmount'#13#10#9',JD.PermitID'#13#10#9',CASE WHEN JD.Permi' +
      'tID IS NULL THEN '#39'No'#39' ELSE '#39'Yes'#39' END  AS HasPermit'#13#10#9',P.Rank_Tes' +
      't AS Ranking'#13#10#9',P.WorkValuation'#13#10#9',P.ReportDate'#13#10#9',(DATEDIFF(dd,' +
      'P.ReportDate, CTL.loggedin)) / 30.0 AS MonthDiff'#13#10#9',P.NewRemodel' +
      #13#10#9',P.Architect AS PermitArcitect'#13#10#9',P.ContractorName AS PermitC' +
      'ontractor'#13#10#9',P.ContractorID AS PermitContractorID'#13#10#9',CASE WHEN P' +
      '.ContractorID  = JD.ContractorID THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS Con' +
      'tractorsMatches'#13#10#9',P.OwnerFirstName'#13#10#9',P.OwnerLastName'#13#10#9',P.Work' +
      'Includes'#13#10#9',P.PermitStatus'#13#10#9',(SELECT COUNT(*) FROM JobLeads.dbo' +
      '.vAllPermits P'#13#10#9'WHERE P.SiteCity = JD.Job_Location AND'#13#10#9#9'P.Sit' +
      'eStreetNumber = CTL.Street_Num AND '#13#10#9#9'LEFT(P.SiteStreetName,1) ' +
      '= LEFT(CTL.Street_Name,1) AND'#13#10#9#9'ISNULL(JD.PermitID,0) <> P.ID) ' +
      #13#10#9'- (SELECT COUNT(*) FROM mpcs.dbo.NotPossibleMatches WHERE Job' +
      'ID = JD.ID) AS PossibleMatches'#13#10#9',(SELECT CASE WHEN COUNT(*) > 1' +
      ' THEN COUNT(*) - 1 END'#13#10#9#9'FROM LinkedJobs'#13#10#9#9'WHERE LinkID IN ('#13#10 +
      #9#9#9#9'SELECT LinkID'#13#10#9#9#9#9'FROM LinkedJobs'#13#10#9#9#9#9'WHERE JobID = JD.ID)' +
      ') AS LinkedCount'#13#10#9',CTL.bidresult AS ClosedReason'#13#10#9',CD.Detail A' +
      'S ClosedDetail'#13#10#9',CAM.UserID AS ContrAcctManager'#13#10#9',PAM.UserID A' +
      'S PermtAcctManager'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN vCabinetStage' +
      ' CS ON CS.ID = JD.ID'#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnu' +
      'm = JD.ID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.Contractor' +
      'ID'#13#10#9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'#13#10#9'LEF' +
      'T OUTER JOIN Contractor D ON D.ID = JD.DesignerID'#13#10#9'LEFT OUTER J' +
      'OIN JobLeads.dbo.Permits P ON P.ID = JD.PermitID'#13#10#9'LEFT OUTER JO' +
      'IN BidCloseDetail CD ON CD.ID = CTL.Close_Detail_ID'#13#10#9'LEFT OUTER' +
      ' JOIN AccountManagers CAM ON CAM.ID = C.AccountManagerID'#13#10#9'LEFT ' +
      'OUTER JOIN JobLeads.dbo.PermitAssignedTo PAT ON PAT.PermitID = P' +
      '.ID'#13#10#9'LEFT OUTER JOIN AccountManagers PAM ON PAM.ID = PAT.Accoun' +
      'tManagerID'#13#10'WHERE JD.Part IN ('#39#39','#39'A'#39') AND (JD.Sales_Initial <> '#39 +
      'PD'#39' OR JD.ContractorID = 7655) '#13#10#9'AND CONVERT(VARCHAR(10),CTL.lo' +
      'ggedin, 120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE, 120) AND CO' +
      'NVERT(VARCHAR(10),@ENDDATE, 120)'
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44197d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 44926d
      end>
    Left = 464
    Top = 472
  end
  object dsBidLog: TDataSource
    DataSet = qryBidLog
    Left = 464
    Top = 528
  end
  object pmBidLog: TPopupMenu
    OnPopup = pmBidLogPopup
    Left = 224
    Top = 336
    object ProductInput1: TMenuItem
      Caption = 'Product Input Form'
      OnClick = ProductInput1Click
    end
    object PermitForm1: TMenuItem
      Caption = 'Permit Form'
      OnClick = PermitForm1Click
    end
    object ShowDupBids1: TMenuItem
      Caption = 'Show Dup. Bids'
      OnClick = ShowDupBids1Click
    end
  end
  object qryNonCustomers: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10'DECLARE @ONLY1 BIT = :Only1'#13#10'DECLARE @ONLY2 BIT ' +
      '= :Only2'#13#10'DECLARE @ONLY3 BIT = :Only3'#13#10'DECLARE @ONLY4 BIT = :Onl' +
      'y4'#13#10#13#10'SELECT P.* '#13#10#9',(SELECT COUNT(*) FROM mpcs.dbo.PCJobData JD' +
      #13#10#9#9'INNER JOIN mpcs.dbo.customteamlog CTL ON CTL.jobnum = JD.ID'#13 +
      #10#9'WHERE JD.Part IN ('#39#39','#39'A'#39') AND (JD.Sales_Initial <> '#39'PD'#39' OR JD.' +
      'ContractorID = 7655) AND'#13#10#9#9'JD.Job_Location = P.SiteCity AND'#13#10#9#9 +
      'CTL.Street_Num = P.SiteStreetNumber AND '#13#10#9#9'LEFT(CTL.Street_Name' +
      ',1) = LEFT(P.SiteStreetName,1) AND'#13#10#9#9'ISNULL(JD.PermitID,0) <> P' +
      '.ID) '#13#10#9'- (SELECT COUNT(*) FROM mpcs.dbo.NotPossibleMatches WHER' +
      'E PermitID = P.ID) AS PossibleMatches'#13#10#9',CNF.NextFollowUpComment' +
      's'#13#10#9',CNF.NextFollowUpDate'#13#10#9',CNF.FollowupPurpose'#13#10#9',(SELECT COUN' +
      'T(*) FROM mpcs.dbo.PCJobData WHERE PermitID = P.ID) AS JobsBid'#13#10 +
      #9',(SELECT CASE WHEN LoggedBy IS NULL THEN 0 ELSE 1 END FROM Igno' +
      'reList WHERE PermitContractorName = P.ContractorPermitName) AS I' +
      'nIgnoreList'#13#10'FROM vPermits P'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT Permi' +
      'tID'#13#10#9#9#9',Comments AS NextFollowUpComments'#13#10#9#9#9',NextFollowUp AS N' +
      'extFollowUpDate'#13#10#9#9#9',FP.Description AS FollowupPurpose'#13#10#9#9'FROM m' +
      'pcs.dbo.Leads_FollowUP AS LF1'#13#10#9#9#9'LEFT OUTER JOIN mpcs.dbo.Follo' +
      'wUpPurpose FP ON FP.ID = LF1.PurposeID'#13#10#9#9'WHERE ('#13#10#9#9#9#9'LF1.ID = ' +
      '('#13#10#9#9#9#9#9'SELECT MAX(ID) AS MaxLogged'#13#10#9#9#9#9#9'FROM mpcs.dbo.Leads_Fo' +
      'llowUP AS LF2'#13#10#9#9#9#9#9'WHERE (LF2.Contractor = LF1.Contractor)'#13#10#9#9#9 +
      #9#9#9'AND FollowUpSource IN ('#39'AM'#39','#39'Admin'#39')'#13#10#9#9#9#9#9'GROUP BY Contracto' +
      'r'#13#10#9#9#9#9#9')'#13#10#9#9#9#9')'#13#10#9#9') AS CNF ON P.ID = CNF.PermitID'#13#10'WHERE P.Con' +
      'tractorID IS NULL'#13#10#9'AND P.ReportDate BETWEEN @STARTDATE AND @END' +
      'DATE'#13#10#9'AND '#13#10#9#9'((Ranking = CASE WHEN @ONLY1 = 1 THEN 1 END) OR'#13#10 +
      #9#9' (Ranking = CASE WHEN @ONLY2 = 1 THEN 2 END) OR'#13#10#9#9' (Ranking =' +
      ' CASE WHEN @ONLY3 = 1 THEN 3 END) OR'#13#10#9#9' (Ranking = CASE WHEN @O' +
      'NLY4 = 1 THEN 4 END))'#13#10#13#10
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44562d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 44926d
      end
      item
        Name = 'Only1'
        DataType = ftBoolean
        Size = -1
        Value = True
      end
      item
        Name = 'Only2'
        DataType = ftBoolean
        Size = -1
        Value = True
      end
      item
        Name = 'Only3'
        DataType = ftBoolean
        Size = -1
        Value = False
      end
      item
        Name = 'Only4'
        DataType = ftBoolean
        Size = -1
        Value = False
      end>
    Left = 213
    Top = 472
  end
  object dsNonCustomers: TDataSource
    DataSet = qryNonCustomers
    Left = 213
    Top = 528
  end
  object pmNonCustomers: TPopupMenu
    Left = 408
    Top = 344
    object MenuItem1: TMenuItem
      Caption = 'See Permits'
      OnClick = SeePermits1Click
    end
    object MenuItem2: TMenuItem
      Caption = 'Assign Job #'
      OnClick = AssignJob1Click
    end
  end
  object cmdInsertIgnoreList: TADOCommand
    CommandText = 
      'DECLARE @NAME VARCHAR(50) = :PermitContractorName'#13#10'DECLARE @USER' +
      ' VARCHAR(50) = :UserID'#13#10'DECLARE @REASON VARCHAR(500) = :Reason'#13#10 +
      #13#10'BEGIN TRY'#13#10#9'INSERT INTO IgnoreList VALUES (@NAME, @USER, GETDA' +
      'TE(), @REASON )'#13#10'END TRY'#13#10'BEGIN CATCH'#13#10#9'-- Nope'#13#10'END CATCH'#13#10
    Connection = dmJobLeads.dbJobLeads
    Parameters = <
      item
        Name = 'PermitContractorName'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Reason'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 504
    Top = 345
  end
end
