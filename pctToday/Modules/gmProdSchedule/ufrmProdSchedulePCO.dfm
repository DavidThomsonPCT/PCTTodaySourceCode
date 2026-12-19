object frmProdSchedulePCO: TfrmProdSchedulePCO
  Left = 0
  Top = 0
  Caption = 'Prod Schedule PCO'
  ClientHeight = 767
  ClientWidth = 1758
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1758
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 360
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clMenuBar
      DrawingStyle = dsGradient
      GradientEndColor = clBtnFace
      GradientStartColor = clBtnFace
      Images = dmProdSchedule.imgList
      ParentColor = False
      TabOrder = 0
      Transparent = True
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPCOs
      end
      object btnResetGrid: TPCTResetGrid
        Left = 41
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPCOs
      end
      object btnSep1: TToolButton
        Left = 82
        Top = 0
        Width = 8
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 90
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrint'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreView: TPCTPrintPreview
        Left = 131
        Top = 0
        Hint = 'Print Preview'
        Caption = 'btnPrintPreView'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintSetUp: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'btnPrintSetUp'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnSep2: TToolButton
        Left = 213
        Top = 0
        Width = 8
        Caption = 'btnSep2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapse: TPCTCollapseAll
        Left = 221
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapse'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPCOs
      end
      object btnExpand: TPCTExpandAll
        Left = 262
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpand'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPCOs
      end
      object btnSep3: TToolButton
        Left = 303
        Top = 0
        Width = 8
        Caption = 'btnSep3'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 311
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'btnExport'
        ImageIndex = 34
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportClick
      end
      object btnSep4: TToolButton
        Left = 352
        Top = 0
        Width = 8
        Caption = 'btnSep4'
        ImageIndex = 31
        Style = tbsSeparator
      end
    end
  end
  object grdPCOs: TcxGrid
    Left = 0
    Top = 41
    Width = 1758
    Height = 726
    Align = alClient
    TabOrder = 1
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    object tvPCOs: TcxGridDBTableView
      OnDblClick = tvPCOsDblClick
      OnCellClick = tvPCOsCellClick
      OnEditing = tvPCOsEditing
      DataController.DataSource = dsPCOs
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PlanID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvPCOsNumberOfAssignedJobs
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvPCOsNumberOfProcessedJobs
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvPCOsNumberOfUnProcessedJobs
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Column = tvPCOsNumberOfAssignedJobs
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvPCOsNumberOfProcessedJobs
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvPCOsNumberOfUnProcessedJobs
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsSelection.HideFocusRectOnExit = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentEven = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvPCOsCustomDrawColumnHeader
      object tvPCOsBuilderID: TcxGridDBColumn
        DataBinding.FieldName = 'BuilderID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 150
      end
      object tvPCOsProjectID: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 150
      end
      object tvPCOsManagedSelfManaged: TcxGridDBColumn
        Caption = 'Managed / Self-Managed'
        DataBinding.FieldName = 'ManagedSelfManaged'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsPCOID: TcxGridDBColumn
        DataBinding.FieldName = 'PCOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsPCO: TcxGridDBColumn
        Caption = 'PCO - PCO Description'
        DataBinding.FieldName = 'PCO'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 2
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 250
      end
      object tvPCOsPCONumber: TcxGridDBColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsPCODescription: TcxGridDBColumn
        Caption = 'PCO Description'
        DataBinding.FieldName = 'PCODescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsPCORequestedDate: TcxGridDBColumn
        Caption = 'PCO Requested Date'
        DataBinding.FieldName = 'PCORequestedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPCOsPlanID: TcxGridDBColumn
        DataBinding.FieldName = 'PlanID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 3
        SortOrder = soAscending
        Width = 55
      end
      object tvPCOsNumberOfAssignedJobs: TcxGridDBColumn
        Caption = '# of Assigned Jobs'
        DataBinding.FieldName = 'NumberOfAssignedJobs'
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
      object tvPCOsNumberOfProcessedJobs: TcxGridDBColumn
        Caption = '#  of Processed Jobs'
        DataBinding.FieldName = 'NumberOfProcessedJobs'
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
      object tvPCOsNumberOfUnProcessedJobs: TcxGridDBColumn
        Caption = '# of UnProcessed Jobs'
        DataBinding.FieldName = 'NumberOfUnProcessedJobs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPCOsPlanOverAllStatus: TcxGridDBColumn
        Caption = 'Plan Overall Status'
        DataBinding.FieldName = 'PlanOverAllStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvPCOsOverallStatusComments: TcxGridDBColumn
        Caption = 'Overall Status Comments'
        DataBinding.FieldName = 'OverallStatusComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvPCOsOverallStatusBy: TcxGridDBColumn
        Caption = 'Overall Status By'
        DataBinding.FieldName = 'OverallStatusBy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCOsOverallStatusDate: TcxGridDBColumn
        Caption = 'Overall Status Date'
        DataBinding.FieldName = 'OverallStatusDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPCOsPCOStatusID: TcxGridDBColumn
        DataBinding.FieldName = 'PCOStatusID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsContractAddendumID: TcxGridDBColumn
        Caption = 'Base House Contract ID'
        DataBinding.FieldName = 'ContractAddendumID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsProjectPlansContractAddendumID: TcxGridDBColumn
        Caption = 'Project Plans Contract Addendum ID'
        DataBinding.FieldName = 'ProjectPlansContractAddendumID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsPCOContractAddendumComments: TcxGridDBColumn
        Caption = 'PCO Base House Contract'
        DataBinding.FieldName = 'PCOContractAddendumComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsOldAmount: TcxGridDBColumn
        Caption = 'Old Base House Amount'
        DataBinding.FieldName = 'OldAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPCOsNetChange: TcxGridDBColumn
        Caption = 'Net Change'
        DataBinding.FieldName = 'NetChange'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPCOsBaseHouseAmount: TcxGridDBColumn
        Caption = 'New Base House Amount'
        DataBinding.FieldName = 'BaseHouseAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPCOsApprovedDrawings: TcxGridDBColumn
        Caption = 'Base House Drawings'
        DataBinding.FieldName = 'ApprovedDrawings'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPCOsContractAddendumStylesGetContentStyle
        Width = 110
      end
      object tvPCOsContractAddendum: TcxGridDBColumn
        Caption = 'CO. Base House Contract'
        DataBinding.FieldName = 'ContractAddendum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPCOsContractAddendumStylesGetContentStyle
        Width = 110
      end
      object tvPCOsContractAddendumComments: TcxGridDBColumn
        Caption = 'Base House Contract Status Instructions'
        DataBinding.FieldName = 'ContractAddendumComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsContractAddendumLoggedBy: TcxGridDBColumn
        Caption = 'Base House Contract Logged By'
        DataBinding.FieldName = 'ContractAddendumLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCOsContractAddendumLoggedDate: TcxGridDBColumn
        Caption = 'Base House Contract Logged Date'
        DataBinding.FieldName = 'ContractAddendumLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPCOsCancelledDate: TcxGridDBColumn
        Caption = 'Base House Contract Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPCOsOptionsPricingID: TcxGridDBColumn
        Caption = 'Options Pricing ID'
        DataBinding.FieldName = 'OptionsPricingID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsPCOOptionsPricingComments: TcxGridDBColumn
        Caption = 'PCO Options Pricing Instructions'
        DataBinding.FieldName = 'PCOOptionsPricingComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsOptionsPricing: TcxGridDBColumn
        Caption = 'Options Pricing'
        DataBinding.FieldName = 'OptionsPricing'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPCOsContractAddendumStylesGetContentStyle
        Width = 110
      end
      object tvPCOsOptionsPricingComments: TcxGridDBColumn
        Caption = 'Options Pricing Status Instructions'
        DataBinding.FieldName = 'OptionsPricingComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsOptionsPricingLoggedBy: TcxGridDBColumn
        Caption = 'Options Pricing Logged By'
        DataBinding.FieldName = 'OptionsPricingLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCOsOptionsPricingLoggedDate: TcxGridDBColumn
        Caption = 'Options Pricing Logged Date'
        DataBinding.FieldName = 'OptionsPricingLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPCOsApprovedDrawingsID: TcxGridDBColumn
        Caption = 'Base House Drawings ID'
        DataBinding.FieldName = 'ApprovedDrawingsID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsPCOApprovedDrawingsComments: TcxGridDBColumn
        Caption = 'PCO Base House Drawings Instructions'
        DataBinding.FieldName = 'PCOApprovedDrawingsComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsApprovedDrawingsComments: TcxGridDBColumn
        Caption = 'Base House Drawings Status Instructions'
        DataBinding.FieldName = 'ApprovedDrawingsComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsApprovedDrawingsLoggedBy: TcxGridDBColumn
        Caption = 'Base House Drawings Logged By'
        DataBinding.FieldName = 'ApprovedDrawingsLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCOsApprovedDrawingsLoggedDate: TcxGridDBColumn
        Caption = 'Base House Drawings Logged Date'
        DataBinding.FieldName = 'ApprovedDrawingsLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPCOsMerchandisingDrawingsID: TcxGridDBColumn
        Caption = 'Merchandising Drawings ID'
        DataBinding.FieldName = 'MerchandisingDrawingsID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsPCOMerchandisingDrawingsComments: TcxGridDBColumn
        Caption = 'PCO Merchandising Drawings Instructions'
        DataBinding.FieldName = 'PCOMerchandisingDrawingsComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsMerchandisingDrawings: TcxGridDBColumn
        Caption = 'Merchandising Drawings'
        DataBinding.FieldName = 'MerchandisingDrawings'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPCOsContractAddendumStylesGetContentStyle
        Width = 110
      end
      object tvPCOsMerchandisingDrawingsComments: TcxGridDBColumn
        Caption = 'Merchandising Drawings Status Instructions'
        DataBinding.FieldName = 'MerchandisingDrawingsComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsMerchandisingDrawingsLoggedBy: TcxGridDBColumn
        Caption = 'Merchandising Drawings Logged By'
        DataBinding.FieldName = 'MerchandisingDrawingsLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCOsMerchandisingDrawingsLoggedDate: TcxGridDBColumn
        Caption = 'Merchandising Drawings Logged Date'
        DataBinding.FieldName = 'MerchandisingDrawingsLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPCOsAPCSpecificationsID: TcxGridDBColumn
        Caption = 'APC Specifications ID'
        DataBinding.FieldName = 'APCSpecificationsID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsPCOAPCSpecificationsComments: TcxGridDBColumn
        Caption = 'PCO APC Specifications Instructions'
        DataBinding.FieldName = 'PCOAPCSpecificationsComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsBuyerOptions: TcxGridDBColumn
        Caption = 'Buyer Options Catalog'
        DataBinding.FieldName = 'BuyerOptions'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPCOsContractAddendumStylesGetContentStyle
        Width = 110
      end
      object tvPCOsAPCSpecifications: TcxGridDBColumn
        Caption = 'APC Specifications'
        DataBinding.FieldName = 'APCSpecifications'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPCOsContractAddendumStylesGetContentStyle
        Width = 110
      end
      object tvPCOsAPCSpecificationsComments: TcxGridDBColumn
        Caption = 'APC Specifications Status Instructions'
        DataBinding.FieldName = 'APCSpecificationsComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsAPCSpecificationsLoggedBy: TcxGridDBColumn
        Caption = 'APC Specifications Logged By'
        DataBinding.FieldName = 'APCSpecificationsLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCOsAPCSpecificationsLoggedDate: TcxGridDBColumn
        Caption = 'APC Specifications Logged Date'
        DataBinding.FieldName = 'APCSpecificationsLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPCOsBuyerOptionsProgramID: TcxGridDBColumn
        Caption = 'Buyer Options Catalog ID'
        DataBinding.FieldName = 'BuyerOptionsProgramID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsPCOBuyerOptionsComments: TcxGridDBColumn
        Caption = 'PCO Buyer Options Instructions'
        DataBinding.FieldName = 'PCOBuyerOptionsComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsBuyerOptionsComments: TcxGridDBColumn
        Caption = 'Buyer Options Catalog Status Instructions'
        DataBinding.FieldName = 'BuyerOptionsComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsBuyerOptionsLoggedBy: TcxGridDBColumn
        Caption = 'Buyer Options  Catalog Logged By'
        DataBinding.FieldName = 'BuyerOptionsLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCOsBuyerOptionsLoggedDate: TcxGridDBColumn
        Caption = 'Buyer Options  Catalog Logged Date'
        DataBinding.FieldName = 'BuyerOptionsLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPCOsMasterCabinetFileID: TcxGridDBColumn
        Caption = 'Master Cabinet File ID'
        DataBinding.FieldName = 'MasterCabinetFileID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsPCOMasterCabinetFileComments: TcxGridDBColumn
        Caption = 'PCO Master Cabinet File Instructions'
        DataBinding.FieldName = 'PCOMasterCabinetFileComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsMasterContracts: TcxGridDBColumn
        Caption = 'Master Contracts'
        DataBinding.FieldName = 'MasterContracts'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPCOsContractAddendumStylesGetContentStyle
        Width = 110
      end
      object tvPCOsMasterCabinetFile: TcxGridDBColumn
        Caption = 'Master Cabinet File'
        DataBinding.FieldName = 'MasterCabinetFile'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPCOsContractAddendumStylesGetContentStyle
        Width = 110
      end
      object tvPCOsMasterCabinetFileComments: TcxGridDBColumn
        Caption = 'Master Cabinet File Status Instructions'
        DataBinding.FieldName = 'MasterCabinetFileComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsMasterCabinetFileLoggedBy: TcxGridDBColumn
        Caption = 'Master Cabinet File Logged By'
        DataBinding.FieldName = 'MasterCabinetFileLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCOsMasterCabinetFileLoggedDate: TcxGridDBColumn
        Caption = 'Master Cabinet File Logged Date'
        DataBinding.FieldName = 'MasterCabinetFileLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPCOsMasterContractID: TcxGridDBColumn
        Caption = 'Master Contract ID'
        DataBinding.FieldName = 'MasterContractID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsPCOMasterContractComments: TcxGridDBColumn
        Caption = 'PCO Master Contract Instructions'
        DataBinding.FieldName = 'PCOMasterContractComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsMasterContractsComments: TcxGridDBColumn
        Caption = 'Master Contracts Status Instructions'
        DataBinding.FieldName = 'MasterContractsComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsMasterContractsLoggedBy: TcxGridDBColumn
        Caption = 'Master Contracts Logged By'
        DataBinding.FieldName = 'MasterContractsLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCOsMasterContractsLoggedDate: TcxGridDBColumn
        Caption = 'Master Contracts Logged Date'
        DataBinding.FieldName = 'MasterContractsLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPCOsFieldMeasureBooksID: TcxGridDBColumn
        Caption = 'Field Measure Books ID'
        DataBinding.FieldName = 'FieldMeasureBooksID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCOsPCOFieldMeasureBooksComments: TcxGridDBColumn
        Caption = 'PCO Field Measure Books Instructions'
        DataBinding.FieldName = 'PCOFieldMeasureBooksComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsFieldMeasureBooks: TcxGridDBColumn
        Caption = 'Field Measure Books'
        DataBinding.FieldName = 'FieldMeasureBooks'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPCOsContractAddendumStylesGetContentStyle
        Width = 110
      end
      object tvPCOsFieldMeasureBooksComments: TcxGridDBColumn
        Caption = 'Field Measure Books Status Instructions'
        DataBinding.FieldName = 'FieldMeasureBooksComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCOsFieldMeasureBooksLoggedBy: TcxGridDBColumn
        Caption = 'Field Measure Books Logged By'
        DataBinding.FieldName = 'FieldMeasureBooksLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCOsFieldMeasureBooksLoggedDate: TcxGridDBColumn
        Caption = 'Field Measure Books Logged Date'
        DataBinding.FieldName = 'FieldMeasureBooksLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPCOsEditsCount: TcxGridDBColumn
        Caption = '# of Edits'
        DataBinding.FieldName = 'EditsCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',#'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPCOsPCOCompleteDate: TcxGridDBColumn
        Caption = 'PCO Complete Date'
        DataBinding.FieldName = 'PCOCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvPCOs: TcxGridLevel
      GridView = tvPCOs
    end
  end
  object qryPCOs: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'PP.BuilderID'#9#13#10#9',B.Name AS Builder'#13#10#9',PP.ID AS ProjectI' +
      'D'#13#10#9',PP.ProjectName'#13#10#9',PP.ManagedSelfManaged'#13#10#9',P.ID AS PCOID'#13#10#9 +
      ',FORMAT(P.PCONumber,'#39'00'#39') + '#39' - '#39' + P.Description AS PCO'#13#10#9',P.PC' +
      'ONumber'#13#10#9',P.Description AS PCODescription'#13#10#9',P.RequestDate AS P' +
      'CORequestedDate'#13#10#9',P.CompleteDate AS PCOCompleteDate'#13#10#13#10#9',PRO.As' +
      'signed AS NumberOfAssignedJobs'#13#10#9',PRO.Processed AS NumberOfProce' +
      'ssedJobs'#13#10#9',PRO.UnProcessed AS NumberOfUnProcessedJobs'#13#10#13#10#9',PLN.' +
      'ID AS PlanID'#13#10#9',PLN.[Plan] AS [Plan]'#13#10#13#10#9',PS.Description AS Plan' +
      'OverallStatus'#13#10#13#10#9',OVS.LastNotes AS OverallStatusComments'#13#10#9',OVS' +
      '.LastLoggedDate AS OverallStatusDate'#13#10#9',OVS.LastLoggedBy AS Over' +
      'allStatusBy'#13#10#9',OVS.PCOStatusID'#13#10#13#10#9',SH.ContractAddendumID'#13#10#9','#39'CO' +
      '. '#39'+ISNULL(CAST(SH.ContractAddendum AS VARCHAR(10)),'#39#39')+'#39' - '#39'+IS' +
      'NULL(PCA.PCOStatus,'#39#39') AS ContractAddendum'#13#10#9',PCA.ContractAddend' +
      'umID'#13#10#9',PCA.ID AS ProjectPlansContractAddendumID'#13#10#9',PCA.CLNotes ' +
      'AS ContractAddendumComments'#13#10#9',SH.ContractAddendumNotes AS PCOCo' +
      'ntractAddendumComments'#13#10#9',PCA.LoggedBy AS ContractAddendumLogged' +
      'By'#13#10#9',PCA.LoggedDate AS ContractAddendumLoggedDate'#13#10#9',(SELECT PP' +
      'A1.BaseHouseAmount '#13#10#9'  FROM ProjectPlansContractAddendum PPA1'#13#10 +
      #9#9'INNER JOIN ProjectContractAddendum PA1 ON PA1.ProjectID = PPA1' +
      '.ProjectID AND PA1.ID = PPA1.ContractAddendumID'#13#10#9'  WHERE PPA1.P' +
      'rojectID = PP.ID AND PPA1.PlanID = PLN.ID AND PA1.Addendum = (SH' +
      '.ContractAddendum - 1)) AS OldAmount'#13#10#13#10' '#9',PCA.BaseHouseAmount -' +
      ' '#13#10#9#9'(SELECT PPA1.BaseHouseAmount '#13#10#9#9'  FROM ProjectPlansContrac' +
      'tAddendum PPA1'#13#10#9#9#9'INNER JOIN ProjectContractAddendum PA1 ON PA1' +
      '.ProjectID = PPA1.ProjectID AND PA1.ID = PPA1.ContractAddendumID' +
      #13#10#9#9'  WHERE PPA1.ProjectID = PP.ID AND PPA1.PlanID = PLN.ID AND ' +
      'PA1.Addendum = (SH.ContractAddendum - 1))'#13#10#9' AS NetChange'#13#10#13#10#9',P' +
      'CA.BaseHouseAmount'#13#10#9',PCA.CancelledDate'#13#10#13#10#9',SH.OptionsPricingID' +
      #13#10#9','#39'Ver. '#39'+ISNULL(CAST(SH.OptionsPricing AS VARCHAR(10)),'#39#39')+'#39' ' +
      '- '#39'+ISNULL(POP.PCOStatus,'#39#39') AS OptionsPricing'#13#10#9',POP.CLNotes AS' +
      ' OptionsPricingComments'#13#10#9',SH.OptionsPricingNotes AS PCOOptionsP' +
      'ricingComments'#13#10#9',POP.LoggedBy AS OptionsPricingLoggedBy'#13#10#9',POP.' +
      'LoggedDate AS OptionsPricingLoggedDate'#13#10#13#10#9',SH.ApprovedDrawingsI' +
      'D'#13#10#9','#39'Ver. '#39'+ISNULL(CAST(SH.ApprovedDrawings AS VARCHAR(10)),'#39#39')' +
      '+'#39' - '#39'+ISNULL(PAP.PCOStatus,'#39#39') AS ApprovedDrawings'#13#10#9',PAP.CLNot' +
      'es AS ApprovedDrawingsComments'#13#10#9',SH.ApprovedDrawingsNotes AS PC' +
      'OApprovedDrawingsComments'#13#10#9',PAP.LoggedBy AS ApprovedDrawingsLog' +
      'gedBy'#13#10#9',PAP.LoggedDate AS ApprovedDrawingsLoggedDate'#13#10#13#10#9',SH.Me' +
      'rchandisingDrawingsID'#13#10#9','#39'Ver. '#39'+ISNULL(CAST(SH.MerchandisingDra' +
      'wings AS VARCHAR(10)),'#39#39')+'#39' - '#39'+ISNULL(PMR.PCOStatus,'#39#39') AS Merc' +
      'handisingDrawings'#13#10#9',PMR.CLNotes AS MerchandisingDrawingsComment' +
      's'#13#10#9',SH.MerchandisingDrawingsNotes AS PCOMerchandisingDrawingsCo' +
      'mments'#13#10#9',PMR.LoggedBy AS MerchandisingDrawingsLoggedBy'#13#10#9',PMR.L' +
      'oggedDate AS MerchandisingDrawingsLoggedDate'#13#10#13#10#13#10#9',SH.APCSpecif' +
      'icationsID'#13#10#9','#39'Ver. '#39'+ISNULL(CAST(SH.APCSpecifications AS VARCHA' +
      'R(10)),'#39#39')+'#39' - '#39'+ISNULL(PAPC.PCOStatus,'#39#39') AS APCSpecifications'#13 +
      #10#9',PAPC.CLNotes AS APCSpecificationsComments'#13#10#9',SH.APCSpecificat' +
      'ionsNotes AS PCOAPCSpecificationsComments'#13#10#9',PAPC.LoggedBy AS AP' +
      'CSpecificationsLoggedBy'#13#10#9',PAPC.LoggedDate AS APCSpecificationsL' +
      'oggedDate'#13#10#13#10#9',SH.BuyerOptionsProgramID'#13#10#9','#39'Ver. '#39'+ISNULL(CAST(S' +
      'H.BuyerOptionsProgram AS VARCHAR(10)),'#39#39')+'#39' - '#39'+ISNULL(PBO.PCOSt' +
      'atus,'#39#39') AS BuyerOptions'#13#10#9',PBO.CLNotes AS BuyerOptionsComments'#13 +
      #10#9',SH.BuyerOptionsProgramNotes AS PCOBuyerOptionsComments'#13#10#9',PBO' +
      '.LoggedBy AS BuyerOptionsLoggedBy'#13#10#9',PBO.LoggedDate AS BuyerOpti' +
      'onsLoggedDate'#13#10#13#10#9',SH.MasterCabinetFileID'#13#10#9','#39'Ver. '#39'+ISNULL(CAST' +
      '(SH.MasterCabinetFile AS VARCHAR(10)),'#39#39')+'#39' - '#39'+ISNULL(PMF.PCOSt' +
      'atus,'#39#39') AS MasterCabinetFile'#13#10#9',PMF.CLNotes AS MasterCabinetFil' +
      'eComments'#13#10#9',SH.MasterCabinetFileNotes AS PCOMasterCabinetFileCo' +
      'mments'#13#10#9',PMF.LoggedBy AS MasterCabinetFileLoggedBy'#13#10#9',PMF.Logge' +
      'dDate AS MasterCabinetFileLoggedDate'#13#10#13#10#9',SH.MasterContractID'#13#10#9 +
      ','#39'Ver. '#39'+ISNULL(CAST(SH.MasterContract AS VARCHAR(10)),'#39#39')+'#39' - '#39 +
      '+ISNULL(PMC.PCOStatus,'#39#39') AS MasterContracts'#13#10#9',PMC.CLNotes AS M' +
      'asterContractsComments'#13#10#9',SH.MasterContractNotes AS PCOMasterCon' +
      'tractComments'#13#10#9',PMC.LoggedBy AS MasterContractsLoggedBy'#13#10#9',PMC.' +
      'LoggedDate AS MasterContractsLoggedDate'#13#10#13#10#9',SH.FieldMeasureBook' +
      'sID'#13#10#9','#39'Ver. '#39'+ISNULL(CAST(SH.FieldMeasureBooks AS VARCHAR(10)),' +
      #39#39')+'#39' - '#39'+ISNULL(PFM.PCOStatus,'#39#39') AS FieldMeasureBooks'#13#10#9',PFM.C' +
      'LNotes AS FieldMeasureBooksComments --***'#13#10#9',SH.FieldMeasureBook' +
      'sNotes AS PCOFieldMeasureBooksComments'#13#10#9',PFM.LoggedBy AS FieldM' +
      'easureBooksLoggedBy'#13#10#9',PFM.LoggedDate AS FieldMeasureBooksLogged' +
      'Date'#13#10#13#10#9',(SELECT COUNT(E.ID) '#13#10#9'  FROM ChangeLog_APCSpecificati' +
      'onsPlanEdits E'#13#10#9#9'INNER JOIN ProjectPlansAPCSpecifications D ON ' +
      'D.ID = E.PlansAPCSpecificationsID AND D.PlanID = PLN.ID'#13#10#9#9'INNER' +
      ' JOIN ProjectAPCSpecifications H ON H.ID = D.APCSpecificationsID' +
      ' AND H.ProjectID = P.ProjectID) +'#13#10#9' (SELECT COUNT(E.ID) '#13#10#9'  FR' +
      'OM ChangeLog_ApprovedDrawingsPlanEdits E'#13#10#9#9'INNER JOIN ProjectPl' +
      'ansApprovedDrawings D ON D.ID = E.PlansApprovedDrawingsID AND D.' +
      'PlanID = PLN.ID'#13#10#9#9'INNER JOIN ProjectApprovedDrawings H ON H.ID ' +
      '= D.ApprovedDrawingsID AND H.ProjectID = P.ProjectID) +'#13#10#9' (SELE' +
      'CT COUNT(E.ID) '#13#10#9'  FROM ChangeLog_BuyerOptionsProgramPlanEdits ' +
      'E'#13#10#9#9'INNER JOIN ProjectPlansBuyerOptionsProgram D ON D.ID = E.Pl' +
      'ansBuyerOptionsProgramID AND D.PlanID = PLN.ID'#13#10#9#9'INNER JOIN Pro' +
      'jectBuyerOptionsProgram H ON H.ID = D.BuyerOptionsProgramID AND ' +
      'H.ProjectID = P.ProjectID) +'#13#10#9' (SELECT COUNT(E.ID) '#13#10#9'  FROM Ch' +
      'angeLog_ContractAddendumPlanEdits E'#13#10#9#9'INNER JOIN ProjectPlansCo' +
      'ntractAddendum D ON D.ID = E.PlansContractAddendumID AND D.PlanI' +
      'D = PLN.ID'#13#10#9#9'INNER JOIN ProjectContractAddendum H ON H.ID = D.C' +
      'ontractAddendumID AND H.ProjectID = P.ProjectID) +'#13#10#9' (SELECT CO' +
      'UNT(E.ID) '#13#10#9'  FROM ChangeLog_FieldMeasureBooksPlanEdits E'#13#10#9#9'IN' +
      'NER JOIN ProjectPlansFieldMeasureBooks D ON D.ID = E.PlansFieldM' +
      'easureBooksID AND D.PlanID = PLN.ID'#13#10#9#9'INNER JOIN ProjectFieldMe' +
      'asureBooks H ON H.ID = D.FieldMeasureBooksID AND H.ProjectID = P' +
      '.ProjectID) +'#13#10#9' (SELECT COUNT(E.ID) '#13#10#9'  FROM ChangeLog_MasterC' +
      'abinetFilePlanEdits E'#13#10#9#9'INNER JOIN ProjectPlansMasterCabinetFil' +
      'e D ON D.ID = E.PlansMasterCabinetFileID AND D.PlanID = PLN.ID'#13#10 +
      #9#9'INNER JOIN ProjectMasterCabinetFile H ON H.ID = D.MasterCabine' +
      'tFileID AND H.ProjectID = P.ProjectID) +'#13#10#9' (SELECT COUNT(E.ID) ' +
      #13#10#9'  FROM ChangeLog_MasterContractPlanEdits E'#13#10#9#9'INNER JOIN Proj' +
      'ectPlansMasterContract D ON D.ID = E.PlansMasterContractID AND D' +
      '.PlanID = PLN.ID'#13#10#9#9'INNER JOIN ProjectMasterContract H ON H.ID =' +
      ' D.MasterContractID AND H.ProjectID = P.ProjectID) +'#13#10#9' (SELECT ' +
      'COUNT(E.ID) '#13#10#9'  FROM ChangeLog_OptionsPricingPlanEdits E'#13#10#9#9'INN' +
      'ER JOIN ProjectPlansOptionsPricingProgram D ON D.ID = E.PlansOpt' +
      'ionsPricingID AND D.PlanID = PLN.ID'#13#10#9#9'INNER JOIN ProjectOptions' +
      'PricingProgram H ON H.ID = D.OptionsPricingID AND H.ProjectID = ' +
      'P.ProjectID) AS EditsCount'#13#10'FROM PCOs P'#13#10#9'INNER JOIN PCOProjectS' +
      'takeHolders SH ON SH.PCOID = P.ID AND SH.ProjectID = P.ProjectID' +
      #13#10#9'INNER JOIN ProductProjects PP ON PP.ID = P.ProjectID'#13#10#9'INNER ' +
      'JOIN Contractor B ON B.ID = PP.BuilderID'#13#10#9'LEFT OUTER JOIN Proje' +
      'ctPlans PLN ON PLN.ProjectID = P.ProjectID'#13#10#9'LEFT OUTER JOIN Pro' +
      'jectPlanOverallStatus OVS ON OVS.PCOID = P.ID AND OVS.ProjectID ' +
      '= P.ProjectID AND OVS.PlanID = PLN.ID'#13#10#9'LEFT OUTER JOIN PCOProje' +
      'ctStatus PS ON PS.ID = OVS.PCOStatusID'#13#10#13#10#9'LEFT OUTER JOIN ('#13#10#9#9 +
      'SELECT P.*, S.Description AS PCOStatus, (SELECT TOP 1 Notes FROM' +
      ' ChangeLog_ProjectPlansContractAddendum WHERE PlansContractAdden' +
      'dumID = P.ID ORDER BY ID DESC) AS CLNotes '#13#10#9#9'FROM ProjectPlansC' +
      'ontractAddendum P '#13#10#9#9#9'LEFT OUTER JOIN PCOProjectStatus S ON S.I' +
      'D = P.PCOStatusID) PCA ON PCA.ContractAddendumID = SH.ContractAd' +
      'dendumID AND PCA.ProjectID = P.ProjectID AND PCA.PlanID = PLN.ID' +
      #13#10#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT P.*, S.Description AS PCOStatus' +
      ', (SELECT TOP 1 Notes FROM ChangeLog_ProjectPlansOptionsPricing ' +
      'WHERE PlansOptionsPricingID = P.ID ORDER BY ID DESC) AS CLNotes ' +
      #13#10#9#9'FROM ProjectPlansOptionsPricingProgram P '#13#10#9#9#9'LEFT OUTER JOI' +
      'N PCOProjectStatus S ON S.ID = P.PCOStatusID ) POP ON POP.Option' +
      'sPricingID = SH.OptionsPricingID AND POP.ProjectID = P.ProjectID' +
      ' AND POP.PlanID = PLN.ID'#13#10#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT P.*, S.' +
      'Description AS PCOStatus, (SELECT TOP 1 Notes FROM ChangeLog_Pro' +
      'jectPlansApprovedDrawings WHERE PlansApprovedDrawingsID = P.ID O' +
      'RDER BY ID DESC) AS CLNotes '#13#10#9#9'FROM ProjectPlansApprovedDrawing' +
      's P '#13#10#9#9#9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatu' +
      'sID) PAP ON PAP.ApprovedDrawingsID = SH.ApprovedDrawingsID AND P' +
      'AP.ProjectID = P.ProjectID AND PAP.PlanID = PLN.ID'#13#10#13#10#9'LEFT OUTE' +
      'R JOIN ('#13#10#9#9'SELECT P.*, S.Description AS PCOStatus, (SELECT TOP ' +
      '1 Notes FROM ChangeLog_ProjectPlansMerchandisingDrawings WHERE P' +
      'lansMerchandisingDrawingsID = P.ID ORDER BY ID DESC) AS CLNotes ' +
      #13#10#9#9'FROM ProjectPlansMerchandisingDrawings P '#13#10#9#9#9'LEFT OUTER JOI' +
      'N PCOProjectStatus S ON S.ID = P.PCOStatusID) PMR ON PMR.Merchan' +
      'disingDrawingsID = SH.MerchandisingDrawingsID AND PMR.ProjectID ' +
      '= P.ProjectID AND PMR.PlanID = PLN.ID'#13#10#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'S' +
      'ELECT P.*, S.Description AS PCOStatus, (SELECT TOP 1 Notes FROM ' +
      'ChangeLog_ProjectPlansAPCSpecifications WHERE PlansAPCSpecificat' +
      'ionsID = P.ID ORDER BY ID DESC) AS CLNotes  '#13#10#9#9'FROM ProjectPlan' +
      'sAPCSpecifications P '#13#10#9#9#9'LEFT OUTER JOIN PCOProjectStatus S ON ' +
      'S.ID = P.PCOStatusID) PAPC ON PAPC.APCSpecificationsID = SH.APCS' +
      'pecificationsID AND PAPC.ProjectID = P.ProjectID AND PAPC.PlanID' +
      ' = PLN.ID'#13#10#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT P.*, S.Description AS ' +
      'PCOStatus, (SELECT TOP 1 Notes FROM ChangeLog_ProjectPlansBuyerO' +
      'ptionsProgram WHERE PlansBuyerOptionsProgramID = P.ID ORDER BY I' +
      'D DESC) AS CLNotes '#13#10#9#9'FROM ProjectPlansBuyerOptionsProgram P '#13#10 +
      #9#9#9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) P' +
      'BO ON PBO.BuyerOptionsProgramID = SH.BuyerOptionsProgramID AND P' +
      'BO.ProjectID = P.ProjectID AND PBO.PlanID = PLN.ID'#13#10#13#10#9'LEFT OUTE' +
      'R JOIN ('#13#10#9#9'SELECT P.*, S.Description AS PCOStatus, (SELECT TOP ' +
      '1 Notes FROM ChangeLog_ProjectPlansMasterCabinetFile WHERE Plans' +
      'MasterCabinetFileID = P.ID ORDER BY ID DESC) AS CLNotes '#13#10#9#9'FROM' +
      ' ProjectPlansMasterCabinetFile P '#13#10#9#9#9'LEFT OUTER JOIN PCOProject' +
      'Status S ON S.ID = P.PCOStatusID) PMF ON PMF.MasterCabinetFileID' +
      ' = SH.MasterCabinetFileID AND PMF.ProjectID = P.ProjectID AND PM' +
      'F.PlanID = PLN.ID'#13#10#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT P.*, S.Descrip' +
      'tion AS PCOStatus, (SELECT TOP 1 Notes FROM ChangeLog_ProjectPla' +
      'nsMasterContract WHERE PlansMasterContractID = P.ID ORDER BY ID ' +
      'DESC) AS CLNotes  '#13#10#9#9'FROM ProjectPlansMasterContract P '#13#10#9#9#9'LEF' +
      'T OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) PMC ON ' +
      'PMC.MasterContractID = SH.MasterContractID AND PMC.ProjectID = P' +
      '.ProjectID AND PMC.PlanID = PLN.ID'#13#10#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELE' +
      'CT P.*, S.Description AS PCOStatus, (SELECT TOP 1 Notes FROM Cha' +
      'ngeLog_ProjectPlansFieldMeasureBooks WHERE PlansFieldMeasureBook' +
      'sID = P.ID ORDER BY ID DESC) AS CLNotes '#13#10#9#9'FROM ProjectPlansFie' +
      'ldMeasureBooks P '#13#10#9#9#9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID' +
      ' = P.PCOStatusID) PFM ON PFM.FieldMeasureBooksID = SH.FieldMeasu' +
      'reBooksID AND PFM.ProjectID = P.ProjectID AND PFM.PlanID = PLN.I' +
      'D'#13#10#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT PD.PCOID, PD.PlanID, COUNT(JD.' +
      'ID) AS Assigned'#13#10#9#9#9',SUM(ISNULL(CASE WHEN JD.Finalized_Sales IS ' +
      'NULL THEN 1 END,0)) AS UnProcessed'#13#10#9#9#9',SUM(ISNULL(CASE WHEN JD.' +
      'Finalized_Sales IS NOT NULL THEN 1 END,0)) AS Processed'#13#10#9#9'FROM ' +
      'PCJobData JD'#13#10#9#9#9'INNER JOIN PCProductionData PD ON PD.JobID = JD' +
      '.ID'#13#10#9#9'WHERE JD.Part IN ('#39#39', '#39'A'#39')'#13#10#9#9'GROUP BY PD.PCOID, PD.PlanI' +
      'D) PRO ON PRO.PCOID = P.ID AND PRO.PlanID = PLN.ID'#13#10
    Parameters = <>
    Left = 592
    Top = 262
  end
  object dsPCOs: TDataSource
    DataSet = qryPCOs
    Left = 624
    Top = 262
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 88
    Top = 152
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdPCOs
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 200
      PrinterPage.Margins.Left = 200
      PrinterPage.Margins.Right = 200
      PrinterPage.Margins.Top = 200
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45768.452643368060000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 88
    Top = 208
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 288
    Top = 192
    PixelsPerInch = 96
    object styPCOStatus: TcxStyle
    end
  end
  object qryPCOStatus: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM PCOProjectStatus'
    Parameters = <>
    Left = 376
    Top = 376
  end
end
