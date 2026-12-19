object frmPossiblePermitMatches: TfrmPossiblePermitMatches
  Left = 0
  Top = 0
  Caption = 'Link Permit to Job'
  ClientHeight = 815
  ClientWidth = 1737
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 545
    Width = 1737
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitLeft = -40
    ExplicitTop = 635
    ExplicitWidth = 1474
  end
  object Splitter2: TSplitter
    Left = 0
    Top = 273
    Width = 1737
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 593
    ExplicitWidth = 222
  end
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1737
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar2: TToolBar
      Left = 1
      Top = 1
      Width = 392
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmLeads.imgLstNavButtons
      TabOrder = 0
      Transparent = False
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefreshGrid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMatches
      end
      object btnResetFilters: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetFilters'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMatches
        FileLocation = '\\pctshare\pcti$\Applications\File Streams\gmLeads\'
        StoredLocation = soFile
      end
      object btnPrint: TPCTPrint
        Left = 78
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object Separator1: TToolButton
        Left = 117
        Top = 0
        Width = 8
        Caption = 'Separator1'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'btnPageSetup'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMatches
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMatches
      end
      object ToolButton4: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
    object btnLinkPermit: TcxButton
      Left = 800
      Top = 9
      Width = 155
      Height = 25
      Caption = 'Link Permit to Job'
      Colors.Default = clMoneyGreen
      TabOrder = 1
      OnClick = btnLinkPermitClick
    end
    object btnUnLink: TcxButton
      Left = 1032
      Top = 9
      Width = 155
      Height = 25
      Caption = 'UnLink Permit from Job'
      Colors.Default = 33603839
      TabOrder = 2
      OnClick = btnUnlinkClick
    end
    object btnNotPossible: TcxButton
      Left = 1265
      Top = 9
      Width = 155
      Height = 25
      Caption = 'Mark as Not Possible Match'
      Colors.Default = clYellow
      TabOrder = 3
      OnClick = btnNotPossibleClick
    end
  end
  object pnlPossible: TJvCaptionPanel
    Left = 0
    Top = 276
    Width = 1737
    Height = 269
    Align = alTop
    Buttons = []
    Caption = 'Possible Matches'
    CaptionColor = 33603839
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clBlack
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdMatches: TcxGrid
      Left = 1
      Top = 24
      Width = 1729
      Height = 238
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvMatches: TcxGridDBTableView
        PopupMenu = pmPermit
        OnDblClick = tvMatchesDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellClick = tvLinkedCellClick
        OnEditing = tvMatchesEditing
        DataController.DataSource = dsPossible
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'PermitID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvMatchesReportDate
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvMatchesWorkValuation
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvMatchesReportDate
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvMatchesWorkValuation
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsSelection.MultiSelect = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmLeads.styOddRowColor
        OnColumnPosChanged = tvMatchesColumnPosChanged
        OnCustomDrawColumnHeader = tvMatchesCustomDrawColumnHeader
        object tvMatchesPermitID: TcxGridDBColumn
          Caption = 'Permit ID'
          DataBinding.FieldName = 'PermitID'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 51
        end
        object tvMatchesJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMatchesSiteCity: TcxGridDBColumn
          Caption = 'Site City'
          DataBinding.FieldName = 'SiteCity'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object tvMatchesSiteStreetNumber: TcxGridDBColumn
          Caption = 'Site Str #'
          DataBinding.FieldName = 'SiteStreetNumber'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvMatchesSiteStreetName: TcxGridDBColumn
          Caption = 'Site Street Name'
          DataBinding.FieldName = 'SiteStreetName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 130
        end
        object tvMatchesReportDate: TcxGridDBColumn
          Caption = 'Report Date'
          DataBinding.FieldName = 'ReportDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Styles.OnGetContentStyle = tvMatchesReportDateStylesGetContentStyle
          Width = 83
        end
        object tvMatchesAccountManagerID: TcxGridDBColumn
          DataBinding.FieldName = 'AccountManagerID'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 79
        end
        object tvMatchesNewRemodel: TcxGridDBColumn
          Caption = 'New or Remodel'
          DataBinding.FieldName = 'NewRemodel'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
        object tvMatchesContractorName: TcxGridDBColumn
          Caption = 'Permit Contractor Name'
          DataBinding.FieldName = 'ContractorPermitName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 185
        end
        object tvMatchesOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 213
        end
        object tvMatchesOwnerFirstName: TcxGridDBColumn
          Caption = 'Owner First Name'
          DataBinding.FieldName = 'OwnerFirstName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
        object tvMatchesOwnerLastName: TcxGridDBColumn
          Caption = 'Owner Last Name'
          DataBinding.FieldName = 'OwnerLastName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvMatchesWorkIncludes: TcxGridDBColumn
          Caption = 'Work Includes'
          DataBinding.FieldName = 'WorkIncludes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvMatchesWorkValuation: TcxGridDBColumn
          Caption = 'Work Valuation'
          DataBinding.FieldName = 'WorkValuation'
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
        object tvMatchesRanking: TcxGridDBColumn
          Caption = 'Rank'
          DataBinding.FieldName = 'Ranking'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvMatchesContractorID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ContractorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvMatchesUserID: TcxGridDBColumn
          Caption = 'Acct. Mgr'
          DataBinding.FieldName = 'UserID'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvMatchesPermitStatus: TcxGridDBColumn
          Caption = 'Permit Status'
          DataBinding.FieldName = 'PermitStatus'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvLinkedPermitStatusStylesGetContentStyle
          Width = 125
        end
        object tvMatchesLinkedContractor: TcxGridDBColumn
          Caption = 'PCT Business'
          DataBinding.FieldName = 'LinkedContractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 185
        end
        object tvMatchesAssignedSalesRep: TcxGridDBColumn
          Caption = 'Assigned Sales Rep'
          DataBinding.FieldName = 'AssignedSalesRep'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvMatchesClosedDate: TcxGridDBColumn
          Caption = 'Closed Date'
          DataBinding.FieldName = 'ClosedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMatchesClosedReason: TcxGridDBColumn
          Caption = 'Closed Reason'
          DataBinding.FieldName = 'ClosedReason'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvMatchesClosedComments: TcxGridDBColumn
          DataBinding.FieldName = 'Closed Comments'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvMatchesJobsLinkedCount: TcxGridDBColumn
          Caption = '# Jobs Linked'
          DataBinding.FieldName = 'JobsLinkedCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
        end
        object tvMatchesContractorLinkedMethod: TcxGridDBColumn
          Caption = 'Contractor Linked Method'
          DataBinding.FieldName = 'ContractorLinkedMethod'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvMatches: TcxGridLevel
        GridView = tvMatches
      end
    end
  end
  object pnlNotPossible: TJvCaptionPanel
    Left = 0
    Top = 548
    Width = 1737
    Height = 267
    Align = alClient
    Buttons = []
    Caption = 'Not Possible Matches'
    CaptionColor = clYellow
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clBlack
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdNotMatches: TcxGrid
      Left = 1
      Top = 24
      Width = 1729
      Height = 236
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvNotMatches: TcxGridDBTableView
        PopupMenu = pmPermit
        OnDblClick = tvNotMatchesDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellClick = tvLinkedCellClick
        OnEditing = tvMatchesEditing
        DataController.DataSource = dsNotPossible
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'PermitID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvNotMatchesReportDate
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvNotMatchesWorkValuation
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvNotMatchesReportDate
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvNotMatchesWorkValuation
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsSelection.MultiSelect = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmLeads.styOddRowColor
        OnColumnPosChanged = tvNotMatchesColumnPosChanged
        OnCustomDrawColumnHeader = tvMatchesCustomDrawColumnHeader
        object tvNotMatchesPermitID: TcxGridDBColumn
          Caption = 'Permit ID'
          DataBinding.FieldName = 'PermitID'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 51
        end
        object tvNotMatchesJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvNotMatchesSiteCity: TcxGridDBColumn
          Caption = 'Site City'
          DataBinding.FieldName = 'SiteCity'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object tvNotMatchesSiteStreetNumber: TcxGridDBColumn
          Caption = 'Site Str #'
          DataBinding.FieldName = 'SiteStreetNumber'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvNotMatchesSiteStreetName: TcxGridDBColumn
          Caption = 'Site Street Name'
          DataBinding.FieldName = 'SiteStreetName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 130
        end
        object tvNotMatchesReportDate: TcxGridDBColumn
          Caption = 'Report Date'
          DataBinding.FieldName = 'ReportDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 83
        end
        object tvNotMatchesAccountManagerID: TcxGridDBColumn
          DataBinding.FieldName = 'AccountManagerID'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 79
        end
        object tvNotMatchesNewRemodel: TcxGridDBColumn
          Caption = 'New or Remodel'
          DataBinding.FieldName = 'NewRemodel'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
        object tvNotMatchesContractorName: TcxGridDBColumn
          Caption = 'Permit Contractor Name'
          DataBinding.FieldName = 'ContractorPermitName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 185
        end
        object tvNotMatchesOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 213
        end
        object tvNotMatchesOwnerFirstName: TcxGridDBColumn
          Caption = 'Owner First Name'
          DataBinding.FieldName = 'OwnerFirstName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
        object tvNotMatchesOwnerLastName: TcxGridDBColumn
          Caption = 'Owner Last Name'
          DataBinding.FieldName = 'OwnerLastName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvNotMatchesWorkIncludes: TcxGridDBColumn
          Caption = 'Work Includes'
          DataBinding.FieldName = 'WorkIncludes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvNotMatchesWorkValuation: TcxGridDBColumn
          Caption = 'Work Valuation'
          DataBinding.FieldName = 'WorkValuation'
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
        object tvNotMatchesRanking: TcxGridDBColumn
          Caption = 'Rank'
          DataBinding.FieldName = 'Ranking'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvNotMatchesContractorID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ContractorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvNotMatchesUserID: TcxGridDBColumn
          Caption = 'Acct. Mgr'
          DataBinding.FieldName = 'UserID'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvNotMatchesPermitStatus: TcxGridDBColumn
          Caption = 'Permit Status'
          DataBinding.FieldName = 'PermitStatus'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvLinkedPermitStatusStylesGetContentStyle
          Width = 125
        end
        object tvNotMatchesLinkedContractor: TcxGridDBColumn
          Caption = 'PCT Business'
          DataBinding.FieldName = 'LinkedContractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 185
        end
        object tvNotMatchesAssignedSalesRep: TcxGridDBColumn
          Caption = 'Assigned Sales Rep'
          DataBinding.FieldName = 'AssignedSalesRep'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvNotMatchesClosedDate: TcxGridDBColumn
          Caption = 'Closed Date'
          DataBinding.FieldName = 'ClosedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvNotMatchesClosedReason: TcxGridDBColumn
          Caption = 'Closed Reason'
          DataBinding.FieldName = 'ClosedReason'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvNotMatchesClosedComments: TcxGridDBColumn
          DataBinding.FieldName = 'Closed Comments'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvNotMatchesJobsLinkedCount: TcxGridDBColumn
          Caption = '# Jobs Linked'
          DataBinding.FieldName = 'JobsLinkedCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
        end
        object tvNotMatchesContractorLinkedMethod: TcxGridDBColumn
          Caption = 'Contractor Linked Method'
          DataBinding.FieldName = 'ContractorLinkedMethod'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvNotMatches: TcxGridLevel
        GridView = tvNotMatches
      end
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1737
    Height = 118
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clBlack
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label5: TLabel
      Left = 19
      Top = 25
      Width = 25
      Height = 13
      Caption = 'Job#'
    end
    object Label6: TLabel
      Left = 17
      Top = 47
      Width = 27
      Height = 13
      Caption = 'Name'
    end
    object Label7: TLabel
      Left = 134
      Top = 24
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object Label9: TLabel
      Left = 572
      Top = 71
      Width = 52
      Height = 13
      Caption = 'Contractor'
    end
    object Label10: TLabel
      Left = 147
      Top = 72
      Width = 29
      Height = 13
      Caption = 'Str. #'
    end
    object Label11: TLabel
      Left = 235
      Top = 72
      Width = 48
      Height = 13
      Caption = 'Str. Name'
    end
    object Label12: TLabel
      Left = 63
      Top = 71
      Width = 19
      Height = 13
      Caption = 'City'
    end
    object Label13: TLabel
      Left = 778
      Top = 71
      Width = 32
      Height = 13
      Caption = 'Owner'
    end
    object Label1: TLabel
      Left = 332
      Top = 71
      Width = 48
      Height = 13
      Caption = 'Logged In'
    end
    object Label2: TLabel
      Left = 425
      Top = 71
      Width = 61
      Height = 13
      Caption = 'Project Type'
    end
    object Label3: TLabel
      Left = 1156
      Top = 23
      Width = 45
      Height = 13
      Caption = 'Dup. Bids'
    end
    object Label4: TLabel
      Left = 324
      Top = 23
      Width = 43
      Height = 13
      Caption = 'Architect'
    end
    object Label8: TLabel
      Left = 643
      Top = 23
      Width = 42
      Height = 13
      Caption = 'Designer'
    end
    object Label14: TLabel
      Left = 1184
      Top = 72
      Width = 54
      Height = 13
      Caption = 'Bid Amount'
    end
    object Label15: TLabel
      Left = 910
      Top = 47
      Width = 79
      Height = 13
      Caption = 'Cab. Description'
    end
    object Label16: TLabel
      Left = 1354
      Top = 71
      Width = 54
      Height = 13
      Caption = 'Cab. Stage'
    end
    object edtJobNum: TcxDBTextEdit
      Left = 50
      Top = 22
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 65
    end
    object edtPart: TcxDBTextEdit
      Left = 160
      Top = 22
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 33
    end
    object edtJobName: TcxDBTextEdit
      Left = 50
      Top = 45
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 228
    end
    object edtStreetNum: TcxDBTextEdit
      Left = 131
      Top = 88
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 61
    end
    object edtStreetName: TcxDBTextEdit
      Left = 192
      Top = 88
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 134
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 11
      Top = 88
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 120
    end
    object edtOwner: TcxDBTextEdit
      Left = 697
      Top = 88
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 214
    end
    object edtContractor: TcxDBTextEdit
      Left = 512
      Top = 88
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 184
    end
    object edtBidType: TcxDBTextEdit
      Left = 405
      Top = 88
      DataBinding.DataField = 'bidtype'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 107
    end
    object edtLinkedCount: TcxDBTextEdit
      Left = 1207
      Top = 20
      DataBinding.DataField = 'LinkedCount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 33
    end
    object btnShowDups: TButton
      Left = 1246
      Top = 20
      Width = 75
      Height = 21
      Caption = 'Show Dups'
      TabOrder = 10
      OnClick = btnShowDupsClick
    end
    object edtArchitect: TcxDBTextEdit
      Left = 373
      Top = 21
      DataBinding.DataField = 'Architect'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 228
    end
    object edtDesigner: TcxDBTextEdit
      Left = 691
      Top = 20
      DataBinding.DataField = 'Designer'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 229
    end
    object edtBidAmount: TcxDBCurrencyEdit
      Left = 1160
      Top = 88
      DataBinding.DataField = 'bidamount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 97
    end
    object edtLoggedIn: TcxDBDateEdit
      Left = 327
      Top = 88
      DataBinding.DataField = 'LoggedIn'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 78
    end
    object btnShowProducts: TButton
      Left = 944
      Top = 20
      Width = 169
      Height = 21
      Caption = 'Product Input Form'
      TabOrder = 15
      OnClick = btnShowProductsClick
    end
    object edtDescription: TcxDBMemo
      Left = 910
      Top = 66
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.ScrollBars = ssVertical
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Height = 43
      Width = 247
    end
    object edtStage: TcxDBTextEdit
      Left = 1275
      Top = 88
      DataBinding.DataField = 'CabinetJobStage'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 214
    end
  end
  object pnlLinked: TJvCaptionPanel
    Left = 0
    Top = 159
    Width = 1737
    Height = 114
    Align = alTop
    Buttons = []
    Caption = 'Linked Permit (Select Only 1)'
    CaptionColor = clMoneyGreen
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clBlack
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object grdLinked: TcxGrid
      Left = 1
      Top = 24
      Width = 1729
      Height = 83
      Align = alClient
      TabOrder = 0
      object tvLinked: TcxGridDBTableView
        PopupMenu = pmPermit
        OnDblClick = tvLinkedDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellClick = tvLinkedCellClick
        DataController.DataSource = dsLinked
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'PermitID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvLinkedReportDate
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvLinkedWorkValuation
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvLinkedReportDate
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvLinkedWorkValuation
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsSelection.MultiSelect = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmLeads.styOddRowColor
        OnColumnPosChanged = tvLinkedColumnPosChanged
        object tvLinkedPermitID: TcxGridDBColumn
          Caption = 'Permit ID'
          DataBinding.FieldName = 'PermitID'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 51
        end
        object tvLinkedJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedSiteCity: TcxGridDBColumn
          Caption = 'Site City'
          DataBinding.FieldName = 'SiteCity'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object tvLinkedSiteStreetNumber: TcxGridDBColumn
          Caption = 'Site Str #'
          DataBinding.FieldName = 'SiteStreetNumber'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvLinkedSiteStreetName: TcxGridDBColumn
          Caption = 'Site Street Name'
          DataBinding.FieldName = 'SiteStreetName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 130
        end
        object tvLinkedReportDate: TcxGridDBColumn
          Caption = 'Report Date'
          DataBinding.FieldName = 'ReportDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 83
        end
        object tvLinkedAccountManagerID: TcxGridDBColumn
          DataBinding.FieldName = 'AccountManagerID'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 79
        end
        object tvLinkedNewRemodel: TcxGridDBColumn
          Caption = 'New or Remodel'
          DataBinding.FieldName = 'NewRemodel'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
        object tvLinkedContractorName: TcxGridDBColumn
          Caption = 'Permit Contractor Name'
          DataBinding.FieldName = 'ContractorPermitName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 185
        end
        object tvLinkedOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 213
        end
        object tvLinkedOwnerFirstName: TcxGridDBColumn
          Caption = 'Owner First Name'
          DataBinding.FieldName = 'OwnerFirstName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
        object tvLinkedOwnerLastName: TcxGridDBColumn
          Caption = 'Owner Last Name'
          DataBinding.FieldName = 'OwnerLastName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvLinkedWorkIncludes: TcxGridDBColumn
          Caption = 'Work Includes'
          DataBinding.FieldName = 'WorkIncludes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvLinkedWorkValuation: TcxGridDBColumn
          Caption = 'Work Valuation'
          DataBinding.FieldName = 'WorkValuation'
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
        object tvLinkedRanking: TcxGridDBColumn
          Caption = 'Rank'
          DataBinding.FieldName = 'Ranking'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvLinkedContractorID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ContractorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvLinkedUserID: TcxGridDBColumn
          Caption = 'Acct. Mgr'
          DataBinding.FieldName = 'UserID'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvLinkedPermitStatus: TcxGridDBColumn
          Caption = 'Permit Status'
          DataBinding.FieldName = 'PermitStatus'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvLinkedPermitStatusStylesGetContentStyle
          Width = 125
        end
        object tvLinkedLinkedContractor: TcxGridDBColumn
          Caption = 'PCT Business'
          DataBinding.FieldName = 'LinkedContractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 185
        end
        object tvLinkedAssignedSalesRep: TcxGridDBColumn
          Caption = 'Assigned Sales Rep'
          DataBinding.FieldName = 'AssignedSalesRep'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvLinkedClosedDate: TcxGridDBColumn
          Caption = 'Closed Date'
          DataBinding.FieldName = 'ClosedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvLinkedClosedReason: TcxGridDBColumn
          Caption = 'Closed Reason'
          DataBinding.FieldName = 'ClosedReason'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvLinkedClosedComments: TcxGridDBColumn
          DataBinding.FieldName = 'Closed Comments'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvLinkedJobsLinkedCount: TcxGridDBColumn
          Caption = '# Jobs Linked'
          DataBinding.FieldName = 'JobsLinkedCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
        end
        object tvLinkedContractorLinkedMethod: TcxGridDBColumn
          Caption = 'Contractor Linked Method'
          DataBinding.FieldName = 'ContractorLinkedMethod'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvLinked: TcxGridLevel
        GridView = tvLinked
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 352
    Top = 65535
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 300
      PrinterPage.Margins.Left = 300
      PrinterPage.Margins.Right = 400
      PrinterPage.Margins.Top = 300
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44566.353069803240000000
      OptionsSize.AutoWidth = True
      OptionsView.FilterBar = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object datPCJobData: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT ID, PermitID '#13#10'FROM PCJobData WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Prepared = True
    Left = 664
    Top = 72
    object datPCJobDataID: TBCDField
      FieldName = 'ID'
      KeyFields = 'ID'
      ProviderFlags = [pfInKey]
      ReadOnly = True
      Precision = 19
      Size = 0
    end
    object datPCJobDataPermitID: TIntegerField
      FieldName = 'PermitID'
    end
  end
  object dsPCJobData: TDataSource
    DataSet = datPCJobData
    Left = 664
    Top = 104
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 584
    Top = 81
  end
  object qryJobInfo: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name' +
      #13#10#9',JD.Job_Location'#13#10#9',JD.Description'#13#10#9',CTL.Street_Num'#13#10#9',CTL.S' +
      'treet_Name'#13#10#9',CTL.LoggedIn'#13#10#9',CTL.bidtype'#13#10#9',CTL.bidamount'#13#10#9',JD' +
      '.ContractorID'#13#10#9',C.Name AS Contractor'#13#10#9',A.Name AS Architect'#13#10#9',' +
      'D.Name AS Designer'#13#10#9',JD.Owner'#13#10#9',JD.PermitID'#13#10#9',(SELECT CASE WH' +
      'EN COUNT(*) > 1 THEN COUNT(*) - 1 END'#13#10#9#9'FROM LinkedJobs'#13#10#9#9'WHER' +
      'E LinkID IN ('#13#10#9#9#9#9'SELECT LinkID'#13#10#9#9#9#9'FROM LinkedJobs'#13#10#9#9#9#9'WHERE' +
      ' JobID = JD.ID)) AS LinkedCount'#13#10#9',CS.CabinetJobStage'#13#10'FROM PCJo' +
      'bData JD'#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9 +
      'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'#13#10#9'LEFT OUTER JOIN C' +
      'ontractor C ON C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN Contract' +
      'or A ON A.ID = JD.ArchitectID'#13#10#9'LEFT OUTER JOIN Contractor D ON ' +
      'D.ID = JD.DesignerID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4024270000c
      end>
    Left = 544
    Top = 81
  end
  object qryPermitClosedReason: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM PermitClosedReason'
    Parameters = <>
    Left = 280
    Top = 425
  end
  object dsPermitClosedReason: TDataSource
    DataSet = qryPermitClosedReason
    Left = 312
    Top = 425
  end
  object qryPossible: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'SELECT '#13#10#9'P.ID AS PermitID'#13#10#9',@JOBI' +
      'D AS JobID'#13#10#9',P.ReportDate'#13#10#9',PA.AccountManagerID'#13#10#9',AM.UserID'#13#10 +
      #9',P.NewRemodel'#13#10#9',P.ProposedWork'#13#10#9',P.WorkIncludes'#13#10#9',P.WorkValu' +
      'ation'#13#10#9',P.Ranking'#13#10#9',P.ContractorPermitName'#13#10#9',P.OwnerFirstName' +
      #13#10#9',P.OwnerLastName'#13#10#9',RTRIM(P.OwnerFirstName+'#39' '#39'+P.OwnerLastNam' +
      'e) AS Owner'#13#10#9',P.SiteStreetNumber'#13#10#9',P.SiteStreetName'#13#10#9',P.SiteC' +
      'ity'#13#10#9',P.PermitStatus'#13#10#9',C.Name AS LinkedContractor'#13#10#9',P.Assigne' +
      'dSalesRep'#13#10#9',P.ClosedDate'#13#10#9',P.ClosedReason'#13#10#9',P.ClosedComments'#13 +
      #10#9',P.ContractorID'#13#10#9',P.ContractorLinkedMethod'#13#10#9',(SELECT COUNT(*' +
      ') FROM mpcs.dbo.PCJobData WHERE PermitID = P.ID) AS JobsLinkedCo' +
      'unt'#13#10#9',(SELECT COUNT(*) FROM mpcs.dbo.NotPossibleMatches WHERE J' +
      'obID = @JobID AND PermitID = P.ID) AS PermitNotMatched'#13#10'FROM Job' +
      'Leads.dbo.vAllPermits P'#13#10#9'LEFT OUTER JOIN JobLeads.dbo.PermitAss' +
      'ignedTo PA ON PA.PermitID = P.ID'#13#10#9'LEFT OUTER JOIN mpcs.dbo.Acco' +
      'untManagers AM ON AM.ID = PA.AccountManagerID'#13#10#9'LEFT OUTER JOIN ' +
      'mpcs.dbo.Contractor C ON C.ID = P.ContractorID'#13#10'WHERE '#13#10#9'(SELECT' +
      ' COUNT(*) FROM PCJobData WHERE ID = @JOBID AND PermitID = P.ID) ' +
      '= 0 AND'#13#10#9'(SELECT COUNT(*) FROM mpcs.dbo.NotPossibleMatches WHER' +
      'E JobID = @JobID AND PermitID = P.ID) = 0 AND'#13#10#9'P.SiteCity = :Ci' +
      'ty AND'#13#10#9'P.SiteStreetNumber = :StreetNumber'#13#10#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 404971
      end
      item
        Name = 'City'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = 'Orinda'
      end
      item
        Name = 'StreetNumber'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = '4'
      end>
    Left = 40
    Top = 369
  end
  object dsPossible: TDataSource
    DataSet = qryPossible
    Left = 104
    Top = 369
  end
  object datNotMatches: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CommandText = 'SELECT *'#13#10'FROM NotPossibleMatches'
    Parameters = <>
    Left = 464
    Top = 409
  end
  object dsNotMatches: TDataSource
    DataSet = datNotMatches
    Left = 496
    Top = 409
  end
  object qryNotPossible: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'NPM.JobID '#13#10#9',P.ID AS PermitID'#13#10#9',P.ReportDate'#13#10#9',PA.Ac' +
      'countManagerID'#13#10#9',AM.UserID'#13#10#9',P.NewRemodel'#13#10#9',P.ProposedWork'#13#10#9 +
      ',P.WorkIncludes'#13#10#9',P.WorkValuation'#13#10#9',P.Ranking'#13#10#9',P.ContractorP' +
      'ermitName'#13#10#9',P.OwnerFirstName'#13#10#9',P.OwnerLastName'#13#10#9',RTRIM(P.Owne' +
      'rFirstName+'#39' '#39'+P.OwnerLastName) AS Owner'#13#10#9',P.SiteStreetNumber'#13#10 +
      #9',P.SiteStreetName'#13#10#9',P.SiteCity'#13#10#9',P.PermitStatus'#13#10#9',C.Name AS ' +
      'LinkedContractor'#13#10#9',P.AssignedSalesRep'#13#10#9',P.ClosedDate'#13#10#9',P.Clos' +
      'edReason'#13#10#9',P.ClosedComments'#13#10#9',P.ContractorID'#13#10#9',P.ContractorLi' +
      'nkedMethod'#13#10#9',(SELECT TOP 1 ID FROM mpcs.dbo.PCJobData WHERE Per' +
      'mitID = P.ID) AS JobID'#13#10#9',(SELECT COUNT(*) FROM mpcs.dbo.PCJobDa' +
      'ta WHERE PermitID = P.ID) AS JobsLinkedCount'#13#10'FROM mpcs.dbo.NotP' +
      'ossibleMatches NPM '#13#10#9'INNER JOIN JobLeads.dbo.vAllPermits P ON P' +
      '.ID = NPM.PermitID'#13#10#9'LEFT OUTER JOIN JobLeads.dbo.PermitAssigned' +
      'To PA ON PA.PermitID = P.ID'#13#10#9'LEFT OUTER JOIN mpcs.dbo.AccountMa' +
      'nagers AM ON AM.ID = PA.AccountManagerID'#13#10#9'LEFT OUTER JOIN mpcs.' +
      'dbo.Contractor C ON C.ID = P.ContractorID'#13#10'WHERE NPM.JobID = :Jo' +
      'bID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 40
    Top = 601
  end
  object dsNotPossible: TDataSource
    DataSet = qryNotPossible
    Left = 112
    Top = 601
  end
  object cmdNotPossible: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PERMITID INT = :PermitID'#13#10 +
      'DECLARE @TABLE TABLE (JobID INT, PermitID INT)'#13#10#13#10'INSERT INTO @T' +
      'ABLE VALUES (@JOBID, @PERMITID);'#13#10#13#10'MERGE NotPossibleMatches su'#13 +
      #10'USING @TABLE sa'#13#10#9'ON su.JobID = sa.JobID AND su.PermitID = sa.P' +
      'ermitID'#13#10' '#13#10' WHEN NOT MATCHED BY TARGET THEN'#13#10#9'INSERT (JobID, Pe' +
      'rmitID)'#13#10#9'VALUES (sa.JobID, sa.PermitID);'
    Connection = dmJobLeads.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'PermitID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 616
    Top = 353
  end
  object updPCJobData: TADOCommand
    CommandText = 'UPDATE PCJobData SET PermitID = :PermitID'#13#10'WHERE ID = :JobID'
    Connection = dmJobLeads.dbMPCS
    Parameters = <
      item
        Name = 'PermitID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 472
    Top = 224
  end
  object updPermitClosed: TADOCommand
    CommandText = 
      'UPDATE Permits'#9#13#10#9'SET LinkedJobID = :JobID'#13#10#9#9',ClosedDate = GetD' +
      'ate()'#13#10#9#9',ClosedReasonID = 1'#13#10#9#9',ClosedBy = :UserID'#13#10#9#9',ClosedCo' +
      'mments = :ClosedComments'#13#10'WHERE ID = :PermitID'
    Connection = dmJobLeads.dbJobLeads
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'UserID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'ClosedComments'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 500
        Value = Null
      end
      item
        Name = 'PermitID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 616
    Top = 443
  end
  object updClearPermitClosed: TADOCommand
    CommandText = 
      'UPDATE Permits'#9#13#10#9'SET LinkedJobID = NULL'#13#10#9#9',ClosedDate = NULL'#13#10 +
      #9#9',CLosedReasonID = NULL'#13#10#9#9',ClosedBy = NULL'#13#10#9#9',ClosedComments ' +
      '= NULL'#13#10'WHERE ID = :PermitID'
    Connection = dmJobLeads.dbJobLeads
    Parameters = <
      item
        Name = 'PermitID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 616
    Top = 395
  end
  object cmdMakePossible: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PERMITID INT = :PermitID'#13#10 +
      #13#10'DELETE FROM NotPossibleMatches WHERE JobID = @JOBID AND Permit' +
      'ID = @PERMITID'#13#10
    Connection = dmJobLeads.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'PermitID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 592
    Top = 689
  end
  object qryLinked: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' P.ID AS PermitID'#13#10#9',P.ReportDate'#13#10#9',PA.AccountManager' +
      'ID'#13#10#9',AM.UserID'#13#10#9',P.NewRemodel'#13#10#9',P.ProposedWork'#13#10#9',P.WorkInclu' +
      'des'#13#10#9',P.WorkValuation'#13#10#9',P.Ranking'#13#10#9',P.ContractorPermitName'#13#10#9 +
      ',P.OwnerFirstName'#13#10#9',P.OwnerLastName'#13#10#9',RTRIM(P.OwnerFirstName+'#39 +
      ' '#39'+P.OwnerLastName) AS Owner'#13#10#9',P.SiteStreetNumber'#13#10#9',P.SiteStre' +
      'etName'#13#10#9',P.SiteCity'#13#10#9',P.PermitStatus'#13#10#9',C.Name AS LinkedContra' +
      'ctor'#13#10#9',P.AssignedSalesRep'#13#10#9',P.ClosedDate'#13#10#9',P.ClosedReason'#13#10#9',' +
      'P.ClosedComments'#13#10#9',P.ClosedComments'#13#10#9',P.ContractorID'#13#10#9',P.Cont' +
      'ractorLinkedMethod'#13#10#9',(SELECT TOP 1 ID FROM mpcs.dbo.PCJobData W' +
      'HERE PermitID = P.ID) AS JobID'#13#10#9',(SELECT COUNT(*) FROM mpcs.dbo' +
      '.PCJobData WHERE PermitID = P.ID) AS JobsLinkedCount'#13#10'FROM mpcs.' +
      'dbo.PCJobData JD'#13#10#9'INNER JOIN JobLeads.dbo.vAllPermits P ON P.ID' +
      ' = JD.PermitID'#13#10#9'LEFT OUTER JOIN JobLeads.dbo.PermitAssignedTo P' +
      'A ON PA.PermitID = P.ID'#13#10#9'LEFT OUTER JOIN mpcs.dbo.AccountManage' +
      'rs AM ON AM.ID = PA.AccountManagerID'#13#10#9'LEFT OUTER JOIN mpcs.dbo.' +
      'Contractor C ON C.ID = P.ContractorID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 56
    Top = 196
  end
  object dsLinked: TDataSource
    DataSet = qryLinked
    Left = 120
    Top = 196
  end
  object pmPermit: TPopupMenu
    Left = 200
    Top = 364
    object ViewPermit1: TMenuItem
      Caption = 'View Permit'
      OnClick = ViewPermit1Click
    end
  end
  object updMakePossible: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PERMITID INT = :PermitID'#13#10 +
      #13#10'DELETE FROM NotPossibleMatches '#13#10'WHERE JobID = @JOBID AND Perm' +
      'itID = @PERMITID'
    Connection = dmJobLeads.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'PermitID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 728
    Top = 349
  end
  object updUnLinkPermit: TADOCommand
    CommandText = 'UPDATE PCJobData SET PermitID = NULL'#13#10'WHERE PermitID = :PermitID'
    Connection = dmJobLeads.dbMPCS
    Parameters = <
      item
        Name = 'PermitID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 728
    Top = 392
  end
  object cmdAddToAlias: TADOCommand
    CommandText = 
      'DECLARE @PERMITCONTRACTOR VARCHAR(150) = :PermitContractor'#13#10'DECL' +
      'ARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @USERID VARCHAR(5' +
      '0) = :UserID'#13#10#13#10'DECLARE @FOUND INT'#13#10#13#10'SELECT @FOUND = COUNT(*) F' +
      'ROM JobLeads.dbo.vPermitPCTContractor WHERE PermitContractor = @' +
      'PERMITCONTRACTOR '#13#10#13#10'IF @FOUND = 0'#13#10'BEGIN'#13#10#9'UPDATE JobLeads.dbo.' +
      'Permits '#13#10#9#9'SET ContractorID = @CONTRACTORID'#13#10#9#9'   ,ContractorLi' +
      'nkedDate = GETDATE()'#13#10#9#9'   ,ContractorLinkedBy = @USERID '#13#10#9#9'   ' +
      ',ContractorLinkedMethod = '#39'Alias Name Match'#39#39' '#13#10#9'WHERE Contracto' +
      'rName = @PERMITCONTRACTOR'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'PRINT '#39'Already'#39#13#10'E' +
      'ND'
    Connection = dmJobLeads.dbJobLeads
    Parameters = <
      item
        Name = 'PermitContractor'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 728
    Top = 441
  end
  object qryAlreadyAlias: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'COUNT(*) AS AlreadyAlias'#13#10'FROM JobLeads.dbo.vPermitPCT' +
      'Contractor'#13#10'WHERE PermitContractor = :PermitContractor'
    Parameters = <
      item
        Name = 'PermitContractor'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 872
    Top = 644
  end
end
