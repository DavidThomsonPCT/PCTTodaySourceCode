inherited frmPermitHistory: TfrmPermitHistory
  Left = 1341
  Top = 107
  Caption = 'Permit History for'
  ClientHeight = 653
  ClientWidth = 1233
  ExplicitWidth = 1251
  ExplicitHeight = 693
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 634
    Width = 1233
    ExplicitTop = 634
    ExplicitWidth = 1233
  end
  object grdPermitHistory: TcxGrid [1]
    Left = 0
    Top = 0
    Width = 1233
    Height = 634
    Align = alClient
    TabOrder = 1
    LookAndFeel.NativeStyle = False
    object tvPermitHistory: TcxGridDBTableView
      OnDblClick = tvPermitHistoryDblClick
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
      OnEditing = tvPermitHistoryEditing
      DataController.DataSource = dmJobLeads.dsPermitHistory
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvPermitHistorySiteCity
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvPermitHistoryWorkValuation
        end>
      DataController.Summary.SummaryGroups = <>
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
      Styles.ContentOdd = dmJobLeads.styOddRow
      OnCustomDrawColumnHeader = tvPermitHistoryCustomDrawColumnHeader
      object tvPermitHistoryContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitHistoryID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 49
      end
      object tvPermitHistoryLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvPermitHistoryOriginalFileName: TcxGridDBColumn
        Caption = 'Original File Name'
        DataBinding.FieldName = 'OriginalFileName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 112
      end
      object tvPermitHistoryReportDate: TcxGridDBColumn
        Caption = 'Report Date'
        DataBinding.FieldName = 'ReportDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 63
      end
      object tvPermitHistoryCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 104
      end
      object tvPermitHistoryBuildingDept: TcxGridDBColumn
        Caption = 'Building Dept'
        DataBinding.FieldName = 'BuildingDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 180
      end
      object tvPermitHistoryProposedWork: TcxGridDBColumn
        Caption = 'Proposed Work'
        DataBinding.FieldName = 'ProposedWork'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 174
      end
      object tvPermitHistoryWorkValuation: TcxGridDBColumn
        Caption = 'Work Valuation'
        DataBinding.FieldName = 'WorkValuation'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitHistoryWorkIncludes: TcxGridDBColumn
        Caption = 'Work Includes'
        DataBinding.FieldName = 'WorkIncludes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 174
      end
      object tvPermitHistoryPermitStatus: TcxGridDBColumn
        Caption = 'Permit Status'
        DataBinding.FieldName = 'PermitStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPermitHistoryDateApplied: TcxGridDBColumn
        Caption = 'Date Applied'
        DataBinding.FieldName = 'DateApplied'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object tvPermitHistoryDatePermitIssued: TcxGridDBColumn
        Caption = 'Date Permit Issued'
        DataBinding.FieldName = 'DatePermitIssued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object tvPermitHistorySiteStreetNumber: TcxGridDBColumn
        Caption = 'Site Street Number'
        DataBinding.FieldName = 'SiteStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitHistorySiteStreetName: TcxGridDBColumn
        Caption = 'Site Street Name'
        DataBinding.FieldName = 'SiteStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 113
      end
      object tvPermitHistorySiteCity: TcxGridDBColumn
        Caption = 'Site City'
        DataBinding.FieldName = 'SiteCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 119
      end
      object tvPermitHistorySiteState: TcxGridDBColumn
        Caption = 'Site State'
        DataBinding.FieldName = 'SiteState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 39
      end
      object tvPermitHistorySiteZip: TcxGridDBColumn
        Caption = 'Site Zip'
        DataBinding.FieldName = 'SiteZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitHistoryOwnerFirstName: TcxGridDBColumn
        Caption = 'Owner First Name'
        DataBinding.FieldName = 'OwnerFirstName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvPermitHistoryOwnerLastName: TcxGridDBColumn
        DataBinding.FieldName = 'OwnerLastName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 129
      end
      object tvPermitHistoryOwnerStreetNumber: TcxGridDBColumn
        Caption = 'Owner Street Number'
        DataBinding.FieldName = 'OwnerStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object tvPermitHistoryOwnerStreetName: TcxGridDBColumn
        Caption = 'Owner Street Name'
        DataBinding.FieldName = 'OwnerStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 123
      end
      object tvPermitHistoryOwnerCity: TcxGridDBColumn
        Caption = 'Owner City'
        DataBinding.FieldName = 'OwnerCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 109
      end
      object tvPermitHistoryOwnerState: TcxGridDBColumn
        Caption = 'Owner State'
        DataBinding.FieldName = 'OwnerState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 42
      end
      object tvPermitHistoryOwnerZip: TcxGridDBColumn
        Caption = 'Owner Zip'
        DataBinding.FieldName = 'OwnerZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitHistoryOwnerPhone: TcxGridDBColumn
        Caption = 'Owner Phone'
        DataBinding.FieldName = 'OwnerPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = tvPermitHistoryOwnerPhoneGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 93
      end
      object tvPermitHistoryContractorName: TcxGridDBColumn
        Caption = 'Contractor Name'
        DataBinding.FieldName = 'ContractorName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 129
      end
      object tvPermitHistoryContractorStreetNumber: TcxGridDBColumn
        Caption = 'Contractor Street Number'
        DataBinding.FieldName = 'ContractorStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitHistoryContractorStreetName: TcxGridDBColumn
        Caption = 'Contractor Street Name'
        DataBinding.FieldName = 'ContractorStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 111
      end
      object tvPermitHistoryContractorCity: TcxGridDBColumn
        Caption = 'Contractor City'
        DataBinding.FieldName = 'ContractorCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 118
      end
      object tvPermitHistoryContractorState: TcxGridDBColumn
        Caption = 'Contractor State'
        DataBinding.FieldName = 'ContractorState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object tvPermitHistoryContractorZip: TcxGridDBColumn
        Caption = 'Contractor Zip'
        DataBinding.FieldName = 'ContractorZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvPermitHistoryContractorPhone: TcxGridDBColumn
        Caption = 'Contractor Phone'
        DataBinding.FieldName = 'ContractorPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = tvPermitHistoryOwnerPhoneGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object tvPermitHistoryArchitect: TcxGridDBColumn
        DataBinding.FieldName = 'Architect'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 134
      end
      object tvPermitHistoryArchitectStreetNumber: TcxGridDBColumn
        Caption = 'Architect Street Number'
        DataBinding.FieldName = 'ArchitectStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitHistoryArchitectStreetName: TcxGridDBColumn
        Caption = 'Architect Street Name'
        DataBinding.FieldName = 'ArchitectStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 98
      end
      object tvPermitHistoryArchitectCity: TcxGridDBColumn
        Caption = 'Architect City'
        DataBinding.FieldName = 'ArchitectCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPermitHistoryArchitectState: TcxGridDBColumn
        Caption = 'Architect State'
        DataBinding.FieldName = 'ArchitectState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 54
      end
      object tvPermitHistoryArchitectZip: TcxGridDBColumn
        Caption = 'Architect Zip'
        DataBinding.FieldName = 'ArchitectZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPermitHistoryArchitectPhone: TcxGridDBColumn
        Caption = 'Architect Phone'
        DataBinding.FieldName = 'ArchitectPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = tvPermitHistoryOwnerPhoneGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 93
      end
      object tvPermitHistoryLastChangeDate: TcxGridDBColumn
        Caption = 'Last Change Date'
        DataBinding.FieldName = 'LastChangeDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPermitHistoryLastChangeBy: TcxGridDBColumn
        Caption = 'Last Change By'
        DataBinding.FieldName = 'LastChangeBy'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
      object tvPermitHistoryComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvPermitHistorySalesRep: TcxGridDBColumn
        DataBinding.FieldName = 'SalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPermitHistoryNextFollowupDate: TcxGridDBColumn
        Caption = 'Next Followup Date'
        DataBinding.FieldName = 'NextFollowupDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitHistoryLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object tvPermitHistoryLinkedJobID: TcxGridDBColumn
        Caption = 'JobID'
        DataBinding.FieldName = 'LinkedJobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitHistoryPermitRanking: TcxGridDBColumn
        Caption = 'Permit Ranking'
        DataBinding.FieldName = 'PermitRanking'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPermitHistoryJobNumPart: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNumPart'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupSummaryAlignment = taRightJustify
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPermitHistoryClosedDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'ClosedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvPermitHistoryClosedReason: TcxGridDBColumn
        Caption = 'Closed Reason'
        DataBinding.FieldName = 'ClosedReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPermitHistoryClosedComments: TcxGridDBColumn
        Caption = 'Closed Comments'
        DataBinding.FieldName = 'ClosedComments'
        HeaderAlignmentHorz = taCenter
        Width = 128
      end
    end
    object lvPermitHistory: TcxGridLevel
      GridView = tvPermitHistory
    end
  end
end
