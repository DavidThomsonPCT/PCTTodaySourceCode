object frmContractorCompare: TfrmContractorCompare
  Left = 0
  Top = 0
  Caption = 'Compare Contractors'
  ClientHeight = 635
  ClientWidth = 1490
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1490
    Height = 92
    Align = alTop
    Buttons = []
    Caption = 'PCT Contractor Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 1379
    object Label1: TLabel
      Left = 104
      Top = 22
      Width = 27
      Height = 13
      Alignment = taCenter
      Caption = 'Name'
    end
    object Label2: TLabel
      Left = 21
      Top = 65
      Width = 32
      Height = 13
      Alignment = taCenter
      Caption = 'Owner'
    end
    object Label3: TLabel
      Left = 250
      Top = 22
      Width = 41
      Height = 13
      Alignment = taCenter
      Caption = 'Street #'
    end
    object Label4: TLabel
      Left = 341
      Top = 22
      Width = 60
      Height = 13
      Alignment = taCenter
      Caption = 'Street Name'
    end
    object Label5: TLabel
      Left = 477
      Top = 22
      Width = 19
      Height = 13
      Alignment = taCenter
      Caption = 'City'
    end
    object Label6: TLabel
      Left = 541
      Top = 22
      Width = 26
      Height = 13
      Alignment = taCenter
      Caption = 'State'
    end
    object Label7: TLabel
      Left = 603
      Top = 22
      Width = 14
      Height = 13
      Alignment = taCenter
      Caption = 'Zip'
    end
    object Label8: TLabel
      Left = 679
      Top = 22
      Width = 30
      Height = 13
      Alignment = taCenter
      Caption = 'Phone'
    end
    object Label9: TLabel
      Left = 1023
      Top = 22
      Width = 31
      Height = 13
      Alignment = taCenter
      Caption = 'Status'
    end
    object Label10: TLabel
      Left = 895
      Top = 22
      Width = 50
      Height = 13
      Alignment = taCenter
      Caption = 'Acct. Mgr.'
    end
    object Label11: TLabel
      Left = 775
      Top = 22
      Width = 46
      Height = 13
      Alignment = taCenter
      Caption = 'License #'
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 5
      Top = 37
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsPCTContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 225
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 59
      Top = 62
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsPCTContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 171
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 230
      Top = 37
      DataBinding.DataField = 'Street_Number'
      DataBinding.DataSource = dsPCTContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 81
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 311
      Top = 37
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsPCTContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 133
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 444
      Top = 37
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dsPCTContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 89
    end
    object cxDBTextEdit6: TcxDBTextEdit
      Left = 533
      Top = 37
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsPCTContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 41
    end
    object cxDBTextEdit7: TcxDBTextEdit
      Left = 574
      Top = 37
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsPCTContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 72
    end
    object cxDBTextEdit8: TcxDBTextEdit
      Left = 647
      Top = 37
      DataBinding.DataField = 'Phone'
      DataBinding.DataSource = dsPCTContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 99
    end
    object cxDBTextEdit9: TcxDBTextEdit
      Left = 979
      Top = 37
      DataBinding.DataField = 'AcctStatus'
      DataBinding.DataSource = dsPCTContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 121
    end
    object cxDBTextEdit11: TcxDBTextEdit
      Left = 866
      Top = 37
      DataBinding.DataField = 'UserID'
      DataBinding.DataSource = dsPCTContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 109
    end
    object cxDBTextEdit10: TcxDBTextEdit
      Left = 747
      Top = 37
      DataBinding.DataField = 'LicenseNumber'
      DataBinding.DataSource = dsPCTContractor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 104
    end
    object btnUnassign: TButton
      Left = 1244
      Top = 35
      Width = 105
      Height = 25
      Caption = 'UnLink'
      TabOrder = 11
      OnClick = btnUnassignClick
    end
    object btnSearchlicense: TButton
      Left = 1125
      Top = 35
      Width = 105
      Height = 25
      Hint = 'Go to CA State website'
      Caption = 'Search License #'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 12
      OnClick = btnSearchlicenseClick
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 92
    Width = 1490
    Height = 543
    Align = alClient
    Buttons = []
    Caption = 'Permit History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 1379
    object grdPermitHistory: TcxGrid
      Left = 1
      Top = 24
      Width = 1482
      Height = 512
      Align = alClient
      TabOrder = 0
      LookAndFeel.NativeStyle = False
      ExplicitTop = 26
      ExplicitWidth = 1565
      ExplicitHeight = 647
      object tvPermitHistory: TcxGridDBTableView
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
        OnEditing = tvPermitHistoryEditing
        DataController.DataModeController.SmartRefresh = True
        DataController.DataSource = dsPermitHistory
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '$,0;(-$,0)'
            Kind = skSum
            Column = tvPermitHistoryWorkValuation
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvPermitHistoryContractorName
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
        OptionsView.FooterMultiSummaries = True
        OptionsView.GroupFooterMultiSummaries = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmcontacts.styOddRow
        Styles.Header = dmLeads.styBold
        OnCustomDrawColumnHeader = tvPermitHistoryCustomDrawColumnHeader
        object tvPermitHistoryID: TcxGridDBColumn
          Caption = 'Permit ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryContractorName: TcxGridDBColumn
          Caption = 'Contractor Name'
          DataBinding.FieldName = 'ContractorName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 212
        end
        object tvPermitHistorySiteStreetNumber: TcxGridDBColumn
          Caption = 'Site Street Number'
          DataBinding.FieldName = 'SiteStreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 83
        end
        object tvPermitHistorySiteStreetName: TcxGridDBColumn
          Caption = 'Site Street Name'
          DataBinding.FieldName = 'SiteStreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvPermitHistorySiteCity: TcxGridDBColumn
          Caption = 'Site City'
          DataBinding.FieldName = 'SiteCity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvPermitHistorySiteState: TcxGridDBColumn
          Caption = 'Site State'
          DataBinding.FieldName = 'SiteState'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistorySiteZip: TcxGridDBColumn
          Caption = 'Site Zip'
          DataBinding.FieldName = 'SiteZip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 91
        end
        object tvPermitHistoryContractorStreetNumber: TcxGridDBColumn
          Caption = 'Contractor Street#'
          DataBinding.FieldName = 'ContractorStreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvPermitHistoryContractorStreetName: TcxGridDBColumn
          Caption = 'Contractor Street Name'
          DataBinding.FieldName = 'ContractorStreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 134
        end
        object tvPermitHistoryContractorCity: TcxGridDBColumn
          Caption = 'Contractor City'
          DataBinding.FieldName = 'ContractorCity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvPermitHistoryContractorState: TcxGridDBColumn
          Caption = 'Contr State'
          DataBinding.FieldName = 'ContractorState'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 37
        end
        object tvPermitHistoryContractorZip: TcxGridDBColumn
          Caption = 'Contractor Zip'
          DataBinding.FieldName = 'ContractorZip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 73
        end
        object tvPermitHistoryContractorPhone: TcxGridDBColumn
          Caption = 'Contractor Phone'
          DataBinding.FieldName = 'ContractorPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 103
        end
        object tvPermitHistoryLicense: TcxGridDBColumn
          Caption = 'License #'
          DataBinding.FieldName = 'License'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 103
        end
        object tvPermitHistoryReportDate: TcxGridDBColumn
          Caption = 'Report Date'
          DataBinding.FieldName = 'ReportDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPermitHistoryWorkValuation: TcxGridDBColumn
          Caption = 'Work Valuation'
          DataBinding.FieldName = 'WorkValuation'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 103
        end
        object tvPermitHistoryProposedWork: TcxGridDBColumn
          Caption = 'Proposed Work'
          DataBinding.FieldName = 'ProposedWork'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 143
        end
        object tvPermitHistoryCounty: TcxGridDBColumn
          DataBinding.FieldName = 'County'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryBuildingDept: TcxGridDBColumn
          Caption = 'Building Dept'
          DataBinding.FieldName = 'BuildingDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryPermitStatus: TcxGridDBColumn
          Caption = 'Permit Status'
          DataBinding.FieldName = 'PermitStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryDateApplied: TcxGridDBColumn
          Caption = 'Date Applied'
          DataBinding.FieldName = 'DateApplied'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryDatePermitIssued: TcxGridDBColumn
          Caption = 'Date Permit Issued'
          DataBinding.FieldName = 'DatePermitIssued'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerFirstName: TcxGridDBColumn
          Caption = 'Owner First Name'
          DataBinding.FieldName = 'OwnerFirstName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerLastName: TcxGridDBColumn
          Caption = 'Owner Last Name'
          DataBinding.FieldName = 'OwnerLastName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerStreetNumber: TcxGridDBColumn
          Caption = 'Owner Street Number'
          DataBinding.FieldName = 'OwnerStreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerStreetName: TcxGridDBColumn
          Caption = 'Owner Street Name'
          DataBinding.FieldName = 'OwnerStreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerCity: TcxGridDBColumn
          Caption = 'Owner City'
          DataBinding.FieldName = 'OwnerCity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerState: TcxGridDBColumn
          Caption = 'Owner State'
          DataBinding.FieldName = 'OwnerState'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerZip: TcxGridDBColumn
          Caption = 'Owner Zip'
          DataBinding.FieldName = 'OwnerZip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerPhone: TcxGridDBColumn
          Caption = 'Owner Phone'
          DataBinding.FieldName = 'OwnerPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryPermitRanking: TcxGridDBColumn
          Caption = 'Permit Ranking'
          DataBinding.FieldName = 'PermitRanking'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 73
        end
        object tvPermitHistoryWorkIncludes: TcxGridDBColumn
          Caption = 'Work Includes'
          DataBinding.FieldName = 'WorkIncludes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPermitHistoryPossibleJobMatches: TcxGridDBColumn
          Caption = 'Possible Job Matches'
          DataBinding.FieldName = 'PossibleJobMatches'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPermitHistoryLinkedCount: TcxGridDBColumn
          Caption = '# of Jobs Linked'
          DataBinding.FieldName = 'LinkedCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPermitHistoryArchitect: TcxGridDBColumn
          DataBinding.FieldName = 'Architect'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryArchitectStreetNumber: TcxGridDBColumn
          Caption = 'Architect Street Number'
          DataBinding.FieldName = 'ArchitectStreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryArchitectCity: TcxGridDBColumn
          Caption = 'Architect City'
          DataBinding.FieldName = 'ArchitectCity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryArchitectStreetName: TcxGridDBColumn
          Caption = 'Architect Street Name'
          DataBinding.FieldName = 'ArchitectStreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryArchitectState: TcxGridDBColumn
          Caption = 'Architect State'
          DataBinding.FieldName = 'ArchitectState'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryArchitectZip: TcxGridDBColumn
          Caption = 'Architect Zip'
          DataBinding.FieldName = 'ArchitectZip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryArchitectPhone: TcxGridDBColumn
          Caption = 'Architect Phone'
          DataBinding.FieldName = 'ArchitectPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistorySalesRep: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'SalesRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryNextFollowupDate: TcxGridDBColumn
          Caption = 'Next Followup Date'
          DataBinding.FieldName = 'NextFollowupDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPermitHistoryLinkedJobID: TcxGridDBColumn
          Caption = 'JobID'
          DataBinding.FieldName = 'LinkedJobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvPermitHistoryJobNumPart: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNumPart'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPermitHistoryClosedDate: TcxGridDBColumn
          Caption = 'Closed Date'
          DataBinding.FieldName = 'ClosedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPermitHistoryClosedReason: TcxGridDBColumn
          Caption = 'Closed Reason'
          DataBinding.FieldName = 'ClosedReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 116
        end
        object tvPermitHistoryClosedComments: TcxGridDBColumn
          Caption = 'Closed Comments'
          DataBinding.FieldName = 'ClosedComments'
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          Width = 161
        end
        object tvPermitHistoryClosedBy: TcxGridDBColumn
          Caption = 'Closed By'
          DataBinding.FieldName = 'ClosedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 93
        end
        object tvPermitHistoryLastChangeDate: TcxGridDBColumn
          DataBinding.FieldName = 'LastChangeDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPermitHistoryLastChangeBy: TcxGridDBColumn
          DataBinding.FieldName = 'LastChangeBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryLoginDate: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LoginDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 66
        end
        object tvPermitHistoryLoginBy: TcxGridDBColumn
          Caption = 'Login By'
          DataBinding.FieldName = 'LoginBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOriginalFileName: TcxGridDBColumn
          Caption = 'Original File Name'
          DataBinding.FieldName = 'OriginalFileName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
      end
      object lvPermitsHistory: TcxGridLevel
        GridView = tvPermitHistory
      end
    end
  end
  object qryPCTContractor: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'C.ID'#13#10#9',C.Name'#13#10#9',C.Owner'#13#10#9',C.Street_Number'#13#10#9',C.Stre' +
      'et_Name'#13#10#9',C.City'#13#10#9',C.State'#13#10#9',C.Zip'#13#10#9',C.Phone'#13#10#9',C.AcctStatus' +
      #13#10#9',C.Sales_Person'#13#10#9',C.AccountManagerID'#13#10#9',C.LicenseNumber'#13#10#9',A' +
      'M.UserID'#13#10'FROM mpcs.dbo.Contractor C'#13#10#9'LEFT OUTER JOIN mpcs.dbo.' +
      'AccountManagers AM ON AM.ID = C.AccountManagerID'#13#10'WHERE C.ID = :' +
      'ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 92400000c
      end>
    Left = 56
    Top = 233
  end
  object qryPermitHistory: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'P.*'#13#10#9',CASE WHEN LEN(JD.Part) > 0 THEN CAST(JD.JobNum ' +
      'AS VARCHAR(20)) + '#39'-'#39' + CAST(JD.Part AS VARCHAR(10)) ELSE CAST(J' +
      'D.JobNum AS VARCHAR(20)) END AS JobNumPart'#13#10#9',P.Rank_Test AS Per' +
      'mitRanking'#13#10#9',PCR.Description AS ClosedReason'#13#10#9',(SELECT COUNT(*' +
      ') FROM mpcs.dbo.PCJobData JD'#13#10#9#9'INNER JOIN mpcs.dbo.customteamlo' +
      'g CTL ON CTL.jobnum = JD.ID'#13#10#9'WHERE JD.Part IN ('#39#39','#39'A'#39') AND JD.S' +
      'ales_Initial <> '#39'PD'#39' AND'#13#10#9#9'JD.Job_Location = P.SiteCity AND'#13#10#9#9 +
      'CTL.Street_Num = P.SiteStreetNumber AND '#13#10#9#9'LEFT(CTL.Street_Name' +
      ',1) = LEFT(P.SiteStreetName,1) AND '#13#10#9#9'ISNULL(JD.PermitID,0) <> ' +
      'P.ID) '#13#10#9'- (SELECT COUNT(*) FROM mpcs.dbo.NotPossibleMatches WHE' +
      'RE PermitID = P.ID) AS PossibleJobMatches'#13#10#9',(SELECT COUNT(ID) F' +
      'ROM mpcs.dbo.PCJobData WHERE PermitID = P.ID) AS LinkedCount'#13#10'FR' +
      'OM Permits P'#13#10#9'LEFT OUTER JOIN mpcs.dbo.PCJobData JD ON JD.ID = ' +
      'P.LinkedJobID'#13#10#9'LEFT OUTER JOIN PermitClosedReason PCR ON PCR.Pe' +
      'rmitClosedReasonID = ClosedReasonID'#13#10'WHERE P.ContractorName = :P' +
      'ermitContractor'
    Parameters = <
      item
        Name = 'PermitContractor'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = 'Shane Maier'
      end>
    Left = 184
    Top = 256
  end
  object dsPCTContractor: TDataSource
    DataSet = qryPCTContractor
    Left = 56
    Top = 281
  end
  object dsPermitHistory: TDataSource
    DataSet = qryPermitHistory
    Left = 184
    Top = 304
  end
  object cmdResetContractorID: TADOCommand
    CommandText = 
      'UPDATE Permits SET ContractorID = NULL'#13#10#9',ContractorLinkedMethod' +
      ' = NULL'#13#10#9',ContractorLinkedBy = NULL'#13#10#9',ContractorLinkedDate = N' +
      'ULL'#13#10'WHERE ContractorName = :ContractorName'#13#10
    Connection = dmJobLeads.dbJobLeads
    Parameters = <
      item
        Name = 'ContractorName'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 280
    Top = 279
  end
  object qryCSLB: TADODataSet
    Connection = dmJobLeads.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT Value'#13#10'FROM SystemValues'#13#10'WHERE Name = '#39'LicenseSite'#39
    Parameters = <>
    Left = 280
    Top = 340
  end
end
