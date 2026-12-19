inherited frmITAssets: TfrmITAssets
  Left = 2104
  Top = 53
  Caption = 'IT Assets'
  ClientHeight = 805
  ClientWidth = 1858
  Menu = MainMenu1
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 786
    Width = 1858
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1858
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 658
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 344
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAssetList
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAssetList
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
      end
      object btnPreview: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnSetup: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Printer Page Setup'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton5: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnCollapse: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collaspse'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAssetList
      end
      object btnExpand: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAssetList
      end
      object ToolButton2: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 305
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
    end
    object btnComputer: TButton
      Left = 379
      Top = 2
      Width = 110
      Height = 35
      Caption = 'New Computer'
      ImageIndex = 4
      Images = AssetImages
      TabOrder = 1
      WordWrap = True
      OnClick = btnComputerClick
    end
    object btnMonitor: TButton
      Left = 1472
      Top = 1
      Width = 110
      Height = 35
      Caption = 'New Monitor'
      ImageIndex = 1
      Images = AssetImages
      TabOrder = 2
      Visible = False
      WordWrap = True
      OnClick = btnMonitorClick
    end
    object btnPhoneTablet: TButton
      Left = 500
      Top = 1
      Width = 110
      Height = 35
      Caption = 'New Phone/Tablet'
      ImageIndex = 5
      Images = AssetImages
      TabOrder = 3
      WordWrap = True
      OnClick = btnPhoneTabletClick
    end
    object btnPrinter: TButton
      Left = 743
      Top = 1
      Width = 110
      Height = 35
      Caption = 'New Printer'
      ImageIndex = 3
      Images = AssetImages
      TabOrder = 4
      WordWrap = True
      OnClick = btnPrinterClick
    end
    object btnCamera: TButton
      Left = 864
      Top = 1
      Width = 110
      Height = 35
      Caption = 'New Camera'
      ImageIndex = 0
      Images = AssetImages
      TabOrder = 5
      WordWrap = True
      OnClick = btnCameraClick
    end
    object btnProjector: TButton
      Left = 986
      Top = 1
      Width = 110
      Height = 35
      Caption = 'New Projector'
      ImageIndex = 6
      Images = AssetImages
      TabOrder = 6
      WordWrap = True
      OnClick = btnProjectorClick
    end
    object btnNetwork: TButton
      Left = 621
      Top = 1
      Width = 110
      Height = 35
      Caption = 'Network'
      ImageIndex = 2
      Images = AssetImages
      TabOrder = 7
      WordWrap = True
      OnClick = btnNetworkClick
    end
    object btnConsumables: TButton
      Left = 1107
      Top = 1
      Width = 110
      Height = 35
      Caption = 'Consumables'
      ImageIndex = 7
      Images = AssetImages
      TabOrder = 8
      OnClick = btnConsumablesClick
    end
    object btnLicense: TButton
      Left = 1229
      Top = 1
      Width = 110
      Height = 35
      Caption = 'New License'
      ImageIndex = 8
      Images = AssetImages
      TabOrder = 9
      OnClick = btnLicenseClick
    end
    object btnIPList: TButton
      Left = 1350
      Top = 1
      Width = 110
      Height = 35
      Caption = 'IP List'
      ImageIndex = 9
      Images = AssetImages
      TabOrder = 10
      OnClick = btnIPListClick
    end
  end
  object grdAssetList: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1858
    Height = 745
    Align = alClient
    TabOrder = 2
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdAssetListActiveTabChanged
    ExplicitWidth = 658
    ExplicitHeight = 278
    object tvHardware: TcxGridDBTableView
      FindPanel.Behavior = fcbFilter
      FindPanel.DisplayMode = fpdmAlways
      FindPanel.Location = fplGroupByBox
      OnCellDblClick = tvHardwareCellDblClick
      OnEditing = tvHardwareEditing
      DataController.DataSource = dsHardware
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'grdKey'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvHardwareAssetType
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvHardwareAssetType
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmAssets.styOdd
      Styles.Header = dmAssets.styBold
      object tvHardwaregrdKey: TcxGridDBColumn
        DataBinding.FieldName = 'grdKey'
        Visible = False
        VisibleForCustomization = False
        Width = 75
      end
      object tvHardwareID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvHardwareAssetType: TcxGridDBColumn
        Caption = 'Asset Type'
        DataBinding.FieldName = 'AssetType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvHardwareName: TcxGridDBColumn
        DataBinding.FieldName = 'Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvHardwareMake: TcxGridDBColumn
        DataBinding.FieldName = 'Make'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object tvHardwareModel: TcxGridDBColumn
        DataBinding.FieldName = 'Model'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 103
      end
      object tvHardwareServiceTag: TcxGridDBColumn
        Caption = 'ServiceTag / Serial Number'
        DataBinding.FieldName = 'ServiceTag'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 217
      end
      object tvHardwareMACAddress: TcxGridDBColumn
        Caption = 'MAC Address'
        DataBinding.FieldName = 'MACAddress'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvHardwareStatusID: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'StatusID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmAssets.dsStatus
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvHardwareAssetID: TcxGridDBColumn
        Caption = 'Asset#'
        DataBinding.FieldName = 'AssetID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvHardwareFullName: TcxGridDBColumn
        Caption = 'Assigned To'
        DataBinding.FieldName = 'FullName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 119
      end
      object tvHardwareUserStatus: TcxGridDBColumn
        Caption = 'User Status'
        DataBinding.FieldName = 'UserStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvAssetListUserStatusStylesGetContentStyle
        Width = 75
      end
      object tvHardwareAssignedDate: TcxGridDBColumn
        Caption = 'Assigned Date'
        DataBinding.FieldName = 'AssignedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvHardwareLocation: TcxGridDBColumn
        DataBinding.FieldName = 'Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvHardwareSoftwareInstalled: TcxGridDBColumn
        Caption = 'Software'
        DataBinding.FieldName = 'InstalledSoftware'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvHardwareHasWarranty: TcxGridDBColumn
        Caption = 'Has Warranty'
        DataBinding.FieldName = 'HasWarranty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvHardwareHasImage: TcxGridDBColumn
        Caption = 'Has Image'
        DataBinding.FieldName = 'HasImage'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvHardwareNotes: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvHardwareReceivedDate: TcxGridDBColumn
        Caption = 'Received Date'
        DataBinding.FieldName = 'ReceivedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvHardwareMonthsOld: TcxGridDBColumn
        Caption = 'Months Old'
        DataBinding.FieldName = 'MonthsOld'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Width = 67
      end
      object tvHardwareTerminationDate: TcxGridDBColumn
        Caption = 'Term. Date'
        DataBinding.FieldName = 'TerminationDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvHardwareAssetCount: TcxGridDBColumn
        Caption = 'Total # of Assets'
        DataBinding.FieldName = 'AssetCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvHardwarePossibleIssue: TcxGridDBColumn
        Caption = 'Possible Issue'
        DataBinding.FieldName = 'PossibleIssue'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvHardwareOS: TcxGridDBColumn
        DataBinding.FieldName = 'OS'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
    end
    object tvSoftware: TcxGridDBTableView
      OnDblClick = tvSoftwareDblClick
      FindPanel.Behavior = fcbFilter
      FindPanel.DisplayMode = fpdmAlways
      FindPanel.Location = fplGroupByBox
      OnEditing = tvHardwareEditing
      DataController.DataSource = dsSoftware
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSoftwareAssetID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSoftwareAssetID
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmAssets.styOdd
      Styles.Header = dmAssets.styBold
      object tvSoftwareID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSoftwareAssetID: TcxGridDBColumn
        Caption = 'Asset#'
        DataBinding.FieldName = 'AssetID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvSoftwareServiceTag: TcxGridDBColumn
        Caption = 'Service Tag'
        DataBinding.FieldName = 'ServiceTag'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 111
      end
      object tvSoftwareFullname: TcxGridDBColumn
        Caption = 'User Name'
        DataBinding.FieldName = 'FullName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSoftwareDescription: TcxGridDBColumn
        Caption = 'Software'
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 289
      end
      object tvSoftwareVersionInfo: TcxGridDBColumn
        Caption = 'Version Info'
        DataBinding.FieldName = 'VersionInfo'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSoftwarePublisher: TcxGridDBColumn
        DataBinding.FieldName = 'Publisher'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSoftwareInstallDate: TcxGridDBColumn
        Caption = 'Install Date'
        DataBinding.FieldName = 'InstallDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSoftwareNotes: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxMemoProperties'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 498
      end
      object tvSoftwareCreatedBy: TcxGridDBColumn
        Caption = 'Created By'
        DataBinding.FieldName = 'CreatedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSoftwareCreatedDate: TcxGridDBColumn
        Caption = 'Created Date'
        DataBinding.FieldName = 'CreatedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
    end
    object tvConsumables: TcxGridDBTableView
      OnDblClick = tvConsumablesDblClick
      FindPanel.Behavior = fcbFilter
      FindPanel.DisplayMode = fpdmAlways
      FindPanel.Location = fplGroupByBox
      OnEditing = tvHardwareEditing
      DataController.DataSource = dsConsumables
      DataController.KeyFieldNames = 'ID'
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmAssets.styOdd
      Styles.Header = dmAssets.styBold
      object tvConsumablesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvConsumablesDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvConsumablesOnHandQty: TcxGridDBColumn
        Caption = 'On-Hand Qty'
        DataBinding.FieldName = 'OnHandQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvConsumablesReOrderQty: TcxGridDBColumn
        Caption = 'Re-Order Qty'
        DataBinding.FieldName = 'ReOrderQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvConsumablesLocation: TcxGridDBColumn
        DataBinding.FieldName = 'Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvConsumablesNotes: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 589
      end
    end
    object tvLicenses: TcxGridDBTableView
      FindPanel.Behavior = fcbFilter
      FindPanel.DisplayMode = fpdmAlways
      FindPanel.Location = fplGroupByBox
      OnCellDblClick = tvLicensesCellDblClick
      OnEditing = tvHardwareEditing
      DataController.DataSource = dsLicenses
      DataController.KeyFieldNames = 'ID'
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmAssets.styOdd
      Styles.Header = dmAssets.styBold
      object tvLicensesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLicensesStatusID: TcxGridDBColumn
        Caption = 'Status ID'
        DataBinding.FieldName = 'StatusID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLicensesStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Status'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvLicensesAssetID: TcxGridDBColumn
        Caption = 'Asset ID'
        DataBinding.FieldName = 'AssetID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        Width = 55
      end
      object tvLicensesCompany: TcxGridDBColumn
        DataBinding.FieldName = 'Company'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLicensesProduct: TcxGridDBColumn
        DataBinding.FieldName = 'Product'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLicensesProductKey: TcxGridDBColumn
        Caption = 'Product Key'
        DataBinding.FieldName = 'ProductKey'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 190
      end
      object tvLicensesPurchaseDate: TcxGridDBColumn
        Caption = 'Purchase Date'
        DataBinding.FieldName = 'PurchaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvLicensesPurchasePrice: TcxGridDBColumn
        Caption = 'Purchase Price'
        DataBinding.FieldName = 'PurchasePrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvLicensesPurchaseByName: TcxGridDBColumn
        Caption = 'Purchase By'
        DataBinding.FieldName = 'PurchaseByName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLicensesPurchaseTerm: TcxGridDBColumn
        Caption = 'Purchase Term'
        DataBinding.FieldName = 'PurchaseTerm'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0 mo'
        HeaderAlignmentHorz = taCenter
      end
      object tvLicensesMonthsUntilRenewal: TcxGridDBColumn
        Caption = 'Months Until Renewal'
        DataBinding.FieldName = 'MonthsUntilRenewal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0 mo'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLicensesMonthsUntilRenewalStylesGetContentStyle
      end
      object tvLicensesAssignedTo: TcxGridDBColumn
        Caption = 'Assigned To'
        DataBinding.FieldName = 'AssignedTo'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLicensesUserStatus: TcxGridDBColumn
        Caption = 'User Status'
        DataBinding.FieldName = 'UserStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvAssetListUserStatusStylesGetContentStyle
        Width = 75
      end
      object tvLicensesAssignedDate: TcxGridDBColumn
        Caption = 'Assigned Date'
        DataBinding.FieldName = 'AssignedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvLicensesWebSite: TcxGridDBColumn
        Caption = 'Web Site'
        DataBinding.FieldName = 'WebSite'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 346
      end
      object tvLicensesNotes: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        Width = 514
      end
      object tvLicensesCreatedByName: TcxGridDBColumn
        Caption = 'Created By Name'
        DataBinding.FieldName = 'CreatedByName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLicensesCreatedDate: TcxGridDBColumn
        Caption = 'Created Date'
        DataBinding.FieldName = 'CreatedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvHardware: TcxGridLevel
      Caption = 'Hardware'
      GridView = tvHardware
    end
    object lvSoftware: TcxGridLevel
      Caption = 'Software'
      GridView = tvSoftware
    end
    object lvConsumables: TcxGridLevel
      Caption = 'Consumables'
      GridView = tvConsumables
    end
    object lvLicenses: TcxGridLevel
      Caption = 'Licenses'
      GridView = tvLicenses
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 46
    Top = 256
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 46
    Top = 206
  end
  inherited tmrCheckUpdate: TTimer
    Left = 46
    Top = 308
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 44
  end
  object MainMenu1: TMainMenu
    Left = 128
    Top = 224
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Types: TMenuItem
        Caption = 'Types'
        OnClick = TypesClick
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Audit1: TMenuItem
        Caption = 'Audit'
        OnClick = Audit1Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object AssetsV11: TMenuItem
        Caption = 'Assets V1'
        OnClick = AssetsV11Click
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object Alerts1: TMenuItem
        Caption = 'Alerts'
        OnClick = Alerts1Click
      end
      object N4: TMenuItem
        Caption = '-'
      end
      object MultiReceiving1: TMenuItem
        Caption = 'Multi Receiving'
        OnClick = MultiReceiving1Click
      end
    end
    object Reports1: TMenuItem
      Caption = 'Reports'
      object ApplicationUsage1: TMenuItem
        Caption = 'Application Usage'
        OnClick = ApplicationUsage1Click
      end
    end
  end
  object qryHardware: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT L.*'
      #9',(SELECT COUNT(*) AS AssetCount'
      #9'  FROM vAssetHardwareList AS AL'
      #9'  WHERE (AL.BadgeNumber = L.BadgeNumber)) AS AssetCount'
      #9',CASE '
      
        #9#9'WHEN (RehireDate IS NULL AND TerminationDate IS NOT NULL) OR (' +
        'RehireDate IS NOT NULL AND TerminationDate > RehireDate) THEN '#39'N' +
        'o Longer Work for PCT'#39' '
      
        #9#9'WHEN (SELECT COUNT(*) AS AssetCount FROM vAssetHardwareList AS' +
        ' AL WHERE (AL.BadgeNumber = L.BadgeNumber)) = 1 THEN '#39'Only 1 Ass' +
        'et'#39
      
        #9#9'WHEN StatusID = 1 AND EmployeeID IS NULL AND AssetType NOT IN ' +
        '('#39'Server'#39','#39'Printer'#39','#39'Projector'#39','#39'Switch'#39') THEN '#39'Hardware not Ass' +
        'igned to User'#39
      
        #9#9'WHEN (SELECT COUNT(*) AS AssetAssigned FROM EmployeeAssets WHE' +
        'RE AssetID = L.AssetID GROUP BY AssetID HAVING COUNT(*) > 1) > 1' +
        ' THEN '#39'Asset Assigned to Multiply Users'#39
      #9'END AS PossibleIssue'
      'FROM vAssetHardwareList L')
    Left = 360
    Top = 160
  end
  object dsHardware: TDataSource
    DataSet = qryHardware
    Left = 360
    Top = 208
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link2
    Version = 0
    Left = 228
    Top = 139
    PixelsPerInch = 96
    object dxComponentPrinter1Link2: TdxGridReportLink
      Component = grdAssetList
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'IT Assets')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object imgList: TImageList
    Height = 32
    Width = 32
    Left = 344
    Top = 340
    Bitmap = {
      494C01010C002000040020002000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000800000008000000001002000000000000000
      0100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFCFAFFEBF3EBFFF1F6F1FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFEFFF7FAF7FFE8F0
      E7FFD0E1CFFFB2CEB0FF90B98EFF70A46DFF549351FF77A974FFF3F8F3FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      0000007B00000073000000730000007300000073000000730000007300000073
      0000007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007B7BCE001010AD001010AD005A5AC6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009494DE009494D600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFDFEFDFFF3F7F3FFE0EBDFFFC6DBC5FFA6C7A4FF84B182FF659E62FF4D8E
      49FF3B8338FF327D2EFF2F7B2BFF2F7B2BFF2E7B2AFF498C46FFE7EFE6FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00004AD67B0031C65A0031C65A0031C65A0031C65A0031BD5A0031BD5A0029B5
      5200007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      DE000010BD001042EF001039D6000821BD000000AD005A5ACE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008484DE000008AD000010AD001010A5008C8CD60000000000000000000000
      00000000000000000000000000000000000000000000FFD68C00FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FFD68C0000000000F1F6F1FFD8E6D7FFBCD4BAFF9BBF
      99FF7AAA77FF5C9859FF468A42FF388134FF307C2CFF2F7B2AFF2F7B2BFF307C
      2CFF317D2DFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D48FFE7EFE6FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BE78C0039D66B0039CE6B0039CE6B0039CE630039CE630031CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000808
      B500184AFF00184AFF001842F7001042EF001039D6000818B5001818B5000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      D6000008B5000839F7000839E7000029C6000010AD000000A5004242B5000000
      00000000000000000000000000000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C000000000000639C60FF40863CFF347F30FF2F7B
      2BFF2E7B2AFF2F7B2BFF317C2DFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D48FFE5EDE4FFFFFE
      FEFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFD
      FCFFFDFDFCFFFDFDFCFFFDFDFDFFFEFEFEFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940042D6730039D66B0039D66B0039D66B0039D66B0039CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000009494DE000821
      CE001852FF00184AFF00184AFF00184AFF001842F7001042E7000829BD000000
      AD009494E70000000000000000000000000000000000000000007373D6000008
      B5000842F7000839F7000839EF000839EF000831E7000831D6000010A5004A4A
      B5000000000000000000000000000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C000000000000307C2CFF317C2DFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B46FFDCE3D8FFF4F2
      EFFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1
      EEFFF3F1EEFFF3F1EEFFF3F1EEFFF4F3F1FF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF940042DE730039D66B0039D66B0039D66B0039D66B0039CE6B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003939BD00214A
      F700295AFF002152FF00184AFF00184AFF00184AFF00184AF7001842EF001039
      CE000008AD006B6BD6000000000000000000000000007373D6000008B5001042
      F7001042F7000842F7000839F7000839F7000839EF000831EF000831D6000008
      A5007373CE0000000000000000000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B46FFDBE1D6FFF2F0
      EDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EF
      ECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF9C004ADE730039D66B0039D66B0039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000009494E7000808
      B5002142EF00295AFF002152FF002152FF001852FF001852FF00184AFF00184A
      F7001042D6000010AD005252C600000000006B6BD6000008BD001042FF001042
      F7001042F7001042F7000839F7000839F7000839F7000839EF000831EF000829
      CE0000009C0000000000000000000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B46FFDCE2D7FFF4F1
      EFFFF2F0EDFFF2EFEDFFF1EFECFFF1EFECFFF2EFEDFFF2F0EDFFF2F0EDFFF2EF
      EDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00007BEF9C004ADE7B0042D6730042D6730039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009494
      DE001021CE002963FF00215AFF002152FF002152FF002152FF002152FF00184A
      FF00184AF7001042DE000810AD002121AD000010BD00184AFF001042FF001042
      FF001042FF001042F7001042F7000839F7000839F7000839F7000839EF000831
      E7000018B5008484CE00000000000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF317C2DFF478A43FFC8D7C3FFDDE4
      D8FFDCE3D7FFE7EAE2FFF1EFECFFF1EFECFFE7EAE2FFDCE3D7FFDCE3D7FFE7EA
      E2FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000084F7A50052E77B0042DE730042DE730042D6730042D6730039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006B6B
      D6001839E7002963FF00295AFF00295AFF00215AFF002152FF002152FF002152
      FF002152FF00184AF7001842E7000821CE00184AFF00184AFF00184AFF001042
      FF001042FF001042FF001042F7001042F7000839F7000839F7000839F7000839
      F7000018BD005A5AC600000000000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF317D2DFF317D2DFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF317D2DFF317D2DFF327D2EFF327D2EFF327D2EFF368032FF4D9549FF5199
      4DFF4F984BFF77AE73FFE8EAE3FFE7EAE2FF77AE73FF4F984BFF4F984BFF77AE
      73FFE7E9E2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940052E7840042DE730042DE730042DE730042D6730039D66B0039CE
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000004A4A
      D600315AF700396BFF003163FF00295AFF00295AFF00295AFF00295AFF00295A
      FF002152FF002152FF00184AF700184AF700184AFF00184AFF00184AFF00184A
      FF001042FF001042FF001042FF001042F7001042F7001042F7000839F7000008
      B5004A4AC60000000000000000000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF3D8439FF3D8439FF317C2DFF327D2EFF327D2EFF327D2EFF317C
      2DFF3D8439FF3D8439FF327D2EFF327D2EFF327D2EFF368032FF4D9649FF5199
      4DFF4F984BFF77AE72FFE8EAE3FFE7EAE2FF77AE72FF4F984BFF4F984BFF77AE
      72FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000008C00000084
      000000840000008400000084000000840000008400000084000000840000007B
      00004AE77B004ADE7B0042DE730042DE730042DE730042DE730039D66B0039CE
      6300007300000073000000730000007300000073000000730000007300000073
      0000006B0000006B000000000000000000000000000000000000000000007373
      E7000810C6003963F7004273FF003163FF003163FF00295AFF00295AFF00295A
      FF00295AFF00215AFF002152FF002152FF001852FF00184AFF00184AFF00184A
      FF00184AFF001042FF001042FF001042F7001042FF000839EF000000AD008C8C
      DE000000000000000000000000000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C000000000000327D2EFF327D2EFF327D2EFF317D
      2DFF3D8439FFB9D2B7FFBFD5BEFF478A43FF307C2CFF327D2EFF307C2CFF4B8D
      47FFC1D7BFFFB9D1B7FF3D8439FF317D2DFF317C2DFF478A43FFC9D8C4FFDEE5
      D9FFDDE4D8FFE7EAE2FFF1EFECFFF1EFECFFE8EAE3FFDDE4D8FFDDE4D8FFE7EA
      E2FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000008C000094FF
      B5005AE7840042DE73004ADE730042DE730042DE730042DE730042DE730042DE
      730042DE7B0042DE7B0042DE730042DE730042DE730042DE730042D6730039D6
      6B0039CE6B0039CE630039CE630039CE630039CE630031C6630031C6630031C6
      630029B55200006B000000000000000000000000000000000000000000000000
      0000000000001818BD002139DE00427BFF00396BFF003163FF003163FF00295A
      FF00295AFF00295AFF00295AFF002152FF002152FF001852FF00184AFF00184A
      FF00184AFF00184AFF00104AFF00104AFF000831E7001010AD00000000000000
      00000000000000000000000000000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C000000000000327D2EFF327D2EFF327D2EFF317D
      2DFF3D8439FFC6DAC5FFFFFDFFFFACCAAAFF398135FF307C2CFF41863DFFBBD3
      B9FFFFFEFFFFC4D9C3FF3D8439FF317D2DFF317C2DFF478A43FFC9D8C5FFDFE5
      DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4D8FFDDE4D8FFE8EA
      E3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000008C000094FF
      B5007BEF9C005AE7840052E7840052E7840052E7840052E7840052E77B004AE7
      7B0052E77B004AE77B004ADE7B0042DE730042DE730042DE730042DE730042DE
      730042D66B0039D66B0039D66B0039D66B0039D66B0039D66B0039CE6B0031CE
      630029BD5200006B000000000000000000000000000000000000000000000000
      000000000000000000006363D6000808BD00396BF7004273FF00396BFF003163
      FF002963FF00295AFF00295AFF00295AFF00215AFF002152FF002152FF00184A
      FF00184AFF00184AFF00184AFF000829D6002121B50000000000000000000000
      00000000000000000000000000000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF307C2CFF5E995AFFE3ECE2FFF8F9F8FF8AB488FF3A8337FFA9C8A7FFFDFC
      FDFFD9E5D8FF569453FF307C2CFF327D2EFF327D2EFF368032FF4D9649FF5199
      4DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE73FF50984BFF4F984BFF77AE
      73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000008C000094FF
      B5007BF79C0063EF8C005AEF8C005AEF8C005AEF840052E7840052E7840052E7
      840052E7840052E77B004AE77B004ADE7B0042DE7B0042DE730042DE730042DE
      730042DE730042D6730042D6730042D6730039D66B0039D66B0039D66B0031CE
      630029BD52000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001818BD002139DE004A7BFF00396B
      FF003163FF003163FF00295AFF00295AFF00295AFF002152FF002152FF001852
      FF00184AFF00184AFF000829D6002929B5000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF307C2CFF7BAB78FFF3F6F3FFE9F0E9FFBAD2B8FFF8F9F8FFE4ED
      E4FF649D61FF2F7B2BFF327D2EFF327D2EFF327D2EFF368032FF4D9649FF5199
      4DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE72FF4F984BFF4F984BFF77AE
      73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000008C00009CFF
      B50084F7A50063EF8C0063EF8C0063EF8C005AEF8C005AEF8C005AEF840052E7
      840052E7840052E7840052E77B0052E77B004ADE7B0042DE7B0042DE730042DE
      730042DE730042DE730042D6730039D66B0039D66B0039D66B0039D66B0039CE
      630031BD52000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000005252CE001018C6004273
      FF00396BFF003163FF003163FF00295AFF00295AFF00295AFF00215AFF002152
      FF00184AFF001029D6002121B500000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF347F30FF9BBF99FFFAFAFAFFFDFCFDFFEBF1EBFF74A6
      71FF307C2CFF327D2EFF327D2EFF327D2EFF317C2DFF478A43FFC9D8C5FFDFE5
      DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4D8FFDDE4D8FFE8EA
      E3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000008C00009CFF
      B50084F7A5006BEF940063EF8C0063EF8C0063EF8C0063EF8C005AEF8C005AEF
      8C0052E7840052E7840052E7840052E77B0052E77B004ADE7B0042DE730042DE
      730042DE730042DE730042DE730042D6730039D66B0039D66B0039D66B0039CE
      6B0031BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000810BD004273
      FF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295AFF002152
      FF00184AF7001039D6000000AD00000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF2F7B2BFF7CAC79FFF5F7F5FFFDFCFEFFD0E0CFFF4187
      3EFF307C2CFF327D2EFF327D2EFF327D2EFF317C2DFF478A43FFC9D8C5FFDFE5
      DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4D8FFDDE4D8FFE8EA
      E3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000008C00009CFF
      B5008CF7A50073F794006BF794006BEF94006BEF940063EF940063EF8C0063EF
      8C005AEF8C005AEF840052E7840052E7840052E77B004AE77B004ADE7B0042DE
      730042DE730042DE730042DE730042D6730042D6730039D66B0039D66B0039CE
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004242CE003152EF004273
      FF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295A
      FF002152FF00184AEF001029BD001818B5000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF2F7B2BFF649D61FFE4ECE3FFF8F9F8FFEEF3EEFFFAFAFAFF9CC0
      9AFF347F30FF327D2EFF327D2EFF327D2EFF327D2EFF368032FF4D9649FF5199
      4DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE73FF4F984BFF4F984BFF77AE
      73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000008C00009CFF
      B5008CF7AD008CF7A5008CF7A50084F7A50084F7A50084F7A50084F7A50084F7
      A5007BF79C0063EF8C005AEF840052E7840052E7840052E77B004AE77B004ADE
      7B0052E77B005AE784005AE7840052DE7B004ADE7B004ADE7B0042DE730039D6
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000808C6004A7BFF004273
      FF00396BFF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295A
      FF00215AFF001852FF00184AE7000818B5005252CE0000000000000000000000
      00000000000000000000000000000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF307C2CFF579453FFD9E5D8FFFDFCFDFFA8C7A6FF75A772FFECF1EBFFF3F6
      F3FF7BAB79FF307C2CFF327D2EFF327D2EFF327D2EFF368032FF4D9649FF5199
      4DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE73FF4F984BFF4F984BFF77AE
      73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000008C0000ADFF
      C6009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFF
      B50094F7AD007BF79C005AEF8C0052E7840052E7840052E784004AE77B0042DE
      7B004AE784007BF79C0084F7A50084EFA5007BEF9C0073EF9C0073EF94006BEF
      94004ADE7B000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000005A5ADE00314AE7004A7BFF004273
      FF004273FF003973FF00396BFF00396BFF00396BFF00396BFF003163FF00295A
      FF00295AFF002152FF00184AF7001842DE000008AD009C9CE700000000000000
      00000000000000000000000000000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C000000000000327D2EFF327D2EFF327D2EFF317D
      2DFF3D8439FFC4D9C3FFFFFEFFFFBBD3BAFF41863DFF307C2CFF8CB589FFF9F9
      F9FFE3ECE3FF5E995BFF307C2CFF327D2EFF317C2DFF478A43FFC9D8C5FFDFE5
      DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4D8FFDDE4D8FFE8EA
      E3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000008C0000008C
      0000008C0000008C0000008C0000008C0000008C0000008C0000008400000084
      00009CFFB5007BF79C0063EF8C005AEF8C0052E7840052E784004ADE7B0042DE
      7300007B0000007B0000007B0000007B0000007B0000007B0000007300000073
      0000007300000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000808BD005284FF004A7BFF004273
      FF004273FF004273FF00396BFF00396BFF00294AEF004273FF00396BFF003163
      FF00295AFF00295AFF002152FF00184AF7001031CE000808B500000000000000
      00000000000000000000000000000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C000000000000327D2EFF327D2EFF327D2EFF317D
      2DFF3D8439FFB9D1B7FFC1D6C0FF4B8D47FF307C2CFF317D2DFF398135FFADCA
      ABFFFFFDFFFFC7DAC6FF3D8439FF317D2DFF317C2DFF478A43FFC9D8C4FFDEE5
      D9FFDDE4D8FFE7EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4D8FFDDE4D8FFE8EA
      E3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C005AEF8C005AEF840052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000008C8CE7002139DE005284FF004A7BFF004A7B
      FF004273FF004273FF00396BFF002952F7000808B5000810C6004273FF00396B
      FF00295AFF00295AFF002152FF00184AFF00184AEF000821B5003939C6000000
      00000000000000000000000000000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF3D8439FF3D8439FF317C2DFF327D2EFF327D2EFF307C2CFF478A
      43FFBFD5BEFFB9D2B8FF3D8439FF317D2DFF327D2EFF368032FF4D9649FF5199
      4DFF4F984BFF77AE73FFE8EAE3FFE7EAE2FF77AE72FF4F984BFF4F984BFF77AE
      72FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C0063EF8C005AEF8C0052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000002929CE00527BF7005284FF004A7BFF004A7B
      FF004A7BFF004273FF00396BFF000008BD00000000008484E7000810C6004273
      FF003163FF00295AFF002152FF002152FF00184AF7001842DE000008AD008C8C
      DE000000000000000000000000000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF317D2DFF317D2DFF327D2EFF327D2EFF327D2EFF327D2EFF317C
      2DFF3D8439FF3D8439FF327D2EFF327D2EFF327D2EFF368032FF4D9549FF5199
      4DFF4F984BFF77AE73FFE8EAE3FFE7EAE2FF77AE73FF4F984BFF4F984BFF77AD
      73FFE7E9E2FFF2EFEDFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A50063EF940063EF8C005AEF8C005AEF840052E77B0042D6
      7300007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000810CE006394FF005284FF00527BFF004A7B
      FF004A7BFF004273FF001029D6007B7BDE0000000000000000008484E7000818
      C6004273FF003163FF00295AFF002152FF00184AFF00184AF7001039CE000808
      B5000000000000000000000000000000000000000000FF9C00003963FF00396B
      FF003963FF00295AFF002152FF00396BFF003963FF00295AFF002152FF00396B
      FF003963FF00295AFF002152FF00396BFF003963FF00295AFF002152FF00396B
      FF003963FF00295AFF002152FF00396BFF003963FF00295AFF002152FF00396B
      FF003963FF00295AFF00FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF317D2DFF317D2DFF327D2EFF327D2EFF317C2DFF478A43FFC8D7C3FFDDE4
      D8FFDCE3D7FFE7EAE2FFF1EFECFFF1EFECFFE7EAE2FFDCE3D7FFDCE3D7FFE7E9
      E2FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BEF940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000007B7BE700314AE7006394FF005284FF005284FF00527B
      FF004A7BFF00315AF7002929C600000000000000000000000000000000007373
      DE001021CE003973FF002963FF002152FF002152FF00184AFF001842EF000821
      BD003939C60000000000000000000000000000000000FF9C0000FF9C0800FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B46FFDCE2D7FFF4F1
      EFFFF2F0EDFFF2EFEDFFF1EFECFFF1EFECFFF2EFEDFFF2F0EDFFF2F0EDFFF2EF
      EDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BF7940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002929D6006B94FF006394FF005A8CFF005284FF00527B
      FF004A7BFF000008C60000000000000000000000000000000000000000000000
      00005A5AD6001829D600396BFF00295AFF002152FF00184AFF00184AF7001042
      DE000008B5008C8CDE00000000000000000000000000FF9C0000FFB55200F78C
      0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C
      0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C
      0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C
      0000F78C0000FF940000FF9C000000000000327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B46FFDBE1D6FFF2F0
      EDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EF
      ECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7A50073F794006BEF940063EF940063EF8C0052E7840042D6
      7300008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000005252DE003952E7007BADFF006394FF005A8CFF005284
      FF002142E7005252DE0000000000000000000000000000000000000000000000
      0000000000003939CE001839DE00316BFF002152FF001852FF00184AFF00184A
      FF001039E7001010B500000000000000000000000000FF9C0000FFC67300EF84
      0000EF840000EF840000EF840000EF840000EF840000EF840000EF840000EF84
      0000EF840000EF840000EF840000EF840000EF840000EF840000EF840000EF84
      0000EF840000EF840000EF840000EF840000EF840000EF840000EF840000EF84
      0000EF840000F7940000FF9C000000000000307C2CFF317C2DFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B46FFDCE3D8FFF4F2
      EFFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1
      EEFFF3F1EEFFF3F1EEFFF3F1EEFFF4F3F1FF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7AD008CF7A5008CF7A50084F7A50084F7A5007BEF9C0052DE
      7B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000004242D6002129D6005A7BF700739CFF005284
      FF000808C6000000000000000000000000000000000000000000000000000000
      000000000000000000002929C6002142EF002963FF002152FF00184AFF000821
      DE000808BD006B6BDE00000000000000000000000000FFB53900FFCE9C00FFCE
      9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE
      9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE
      9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE
      9C00FFC67300FFAD3900FFB5390000000000639C60FF40863CFF347F30FF2F7B
      2BFF2E7B2AFF2F7B2BFF317C2DFF327D2EFF327D2EFF327D2EFF327D2EFF327D
      2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D48FFE5EDE4FFFFFE
      FEFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFD
      FCFFFDFDFCFFFDFDFCFFFDFDFDFFFEFEFEFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000ADFFC6009CFFB5009CFFB5009CFFB5009CFFB50094FFB50094FFB50094FF
      AD00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A5A5EF004A4ADE000810CE001821
      D6008484E7000000000000000000000000000000000000000000000000000000
      00000000000000000000000000001818C6001839E7000810CE002121BD008484
      DE00000000000000000000000000000000000000000000000000FFB53900FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FFB539000000000000000000F1F6F1FFD8E6D7FFBCD4BAFF9BBF
      99FF7AAA77FF5C9859FF468A42FF388134FF307C2CFF2F7B2AFF2F7B2BFF307C
      2CFF317D2DFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D48FFE7EFE6FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000008C0000008C0000008C0000008C0000008C000000840000008400000084
      0000008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003131C600ADADE700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFDFEFDFFF3F7F3FFE0EBDFFFC6DBC5FFA6C7A4FF84B182FF659E62FF4D8E
      49FF3B8338FF327D2EFF2F7B2BFF2F7B2BFF2E7B2AFF498C46FFE7EFE6FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFEFFF7FAF7FFE8F0
      E7FFD0E1CFFFB2CEB0FF90B98EFF70A46DFF549351FF77A975FFF3F8F3FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFCFAFFEBF3EBFFF1F6F1FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200A5847B008C8484006363630063636300636363006363
      63006363630063636300636363006363630063636300636363008C848400A58C
      84007B5A4A007B5A4A007B5A4A00000000000000000000000000000000000000
      0000846352008463520084634A0084634A0084634A0084634A0084634A008463
      4A0084634A0084634A00845A4A00845A4A00845A4A00845A4A00845A4A00845A
      4A00845A4A007B5A4A007B5A4A007B5A4A007B5A4A007B5A4A007B5A4A007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFF7EF005A5A5A00DEDEDE00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00D6D6DE00F7FFFF00FFFFFF00FFFFFF00FFFFFF0073737300F7EF
      DE00F7D6BD00F7DEBD007B5A4A00000000000000000000000000000000000000
      000084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      C600F7DEC600F7DEC600F7DEC600F7DEC600F7D6BD00F7D6BD00F7DEBD007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5521000AD4A0800A5420800A5420800A5420800A542
      0800A5420800A5421000A5421000BD5218000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFE7
      AD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFFFFF005A5A5A00E7E7E700FFFFFF00FFFFFF00FFFF
      FF00B55A2100AD948400C6C6CE00FFFFFF00FFFFFF00FFFFFF0073737300FFF7
      EF00FFEFDE00F7DEC6007B5A4A00000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700FFF7E700FFF7E700FFEFDE00FFEFDE00FFEFDE00F7DEC6007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AD420000DE8C2900D67B1800D6730800CE6B0800CE6B
      0000C6630000BD630000AD520000BD4A10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF9C0000FF9C
      0000FFE7AD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFFFFF005A5A5A00E7E7E700FFFFFF00FFFFFF00E7CE
      BD0094210000A5390000ADB5BD00E7E7E700FFFFFF00FFFFFF0073737300FFFF
      F700FFF7E700F7DECE007B5A4A00000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00AD84840094635A00B58C8C00FFF7EF00FFF7EF00FFF7
      E700FFF7E700FFF7E700FFF7E700FFF7E700FFEFE700FFF7DE00F7DEC6007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AD4A0000DE8C3900DE9C5200D6731000D6731000D673
      0800D66B0800D66B0000AD520000C65210000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9C0800FFCE8C00F7BD
      8C00FF9C0000FFE7AD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEDEDE00FFFFFF00FFFFFF00A539
      0000A5390000A5310000AD6B4A00ADB5BD00FFFFFF00FFFFFF0073737300FFFF
      F700FFF7E700F7E7CE007B5A4A00000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00F7EFE700A56B6B00AD7B7B00844A4A00EFDED600FFF7EF00EFDE
      CE009C736B00DEC6BD00FFF7E700FFF7E700FFF7E700FFF7E700F7DECE007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B54A0000DE944200E79C5200D6731000D6731000D673
      1000D6731000D6730800AD5A0000CE5A10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF9C0800FFC68400FFCE9C00FFCE
      9C00E7AD7300FF9C080000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEDEDE00FFFFFF00BD734A00A531
      0000A5390000A5390000AD310000A59C9400B5BDBD00FFFFFF0073737300FFFF
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFF700FFF7EF00FFF7EF00FFF7EF00EFE7DE0094636300A573
      7300E7CEC600CEB5AD00B5848400F7D6D600A5737300946B6B00BD9C9C009463
      6300E7ADAD007B4A4A00E7D6CE00FFF7E700FFF7E700FFF7E700F7E7CE007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD5A0000E7944200E79C5A00D67B1800D67B1800D673
      1800D6731000D6731000AD5A0800CE6310000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF9C0800FFC67B00FFCE9C00FFC68C00FFC6
      8C00FFC68C00D69C6300FF9C0800000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEE7E700DEBDA5009C290000A531
      0000AD735200AD390000AD390000AD4A0000A5ADB500D6D6D6007B7B7B00FFFF
      F700FFF7EF00F7E7D6007B5A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFF7EF00FFF7EF00FFF7EF00AD7B7B00E7C6C6009C63
      63008C5A5A00B57B7B00EFBDBD00E7C6C600CEA5A500A56B6B00B5848400FFCE
      CE00E7BDBD009C737300DECEBD00FFF7E700FFF7E700FFF7E700F7E7CE007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5630000E7944A00E7A55A00DE7B2100D67B2100D67B
      1800D67B1800D67B1800AD5A1000D66310000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF9C0800FFBD7B00FFCE9C00FFC68C00FFBD8400F7BD
      8400FFBD8400F7BD8400CE945200FF9408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084635200846352008463
      4A0084634A0084634A0084634A0084634A00845A4A00845A4A00845A4A00845A
      4A007B5A4A008C635200FFFFFF0063636300CEC6C600A5310000AD390000A542
      0800DEEFFF00D6A58400AD390000AD420000AD6B3900A5ADB50073737300FFFF
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700F7EFE700B58C8C00F7DEDE00E7CE
      CE00CE9C9C00EFC6C600E7C6C600DEBDBD00E7C6C600CEA5A500D6ADAD00DEB5
      B500E7C6C6008C5A5A00F7EFE700FFF7EF00FFF7E700FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD630000E79C5200E7A56300DE842100DE842900DE7B
      2100D67B2100D67B1800AD631000D66B100000000000000000000021E7000021
      E7000021DE000018D6000018D6000018CE000010C6000010BD000010BD000008
      B5000008AD000000A5000000A500000000000000000000000000000000000000
      000000000000FF9C0800FFBD7300FFC69400FFC68C00F7BD8400F7BD8400F7BD
      7B00F7B57B00F7B57B00E7AD7300C68C4A00F78C080000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084635200FFE7D600F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DEC600F7DE
      C600F7DEC600946B5200FFFFFF0063636300AD420000AD390000AD390000BDBD
      B500F7F7FF00F7FFFF00BD632100AD420000B5420000A58C7B005A5A5A00FFF7
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700B58C8C00E7CECE00E7CE
      CE00E7CECE00E7CECE00E7CECE00E7CECE00E7CECE00E7CECE00E7C6C600DEBD
      BD00DEBDBD007B4A4A00CEB5AD00D6C6BD00F7E7DE00FFF7EF00F7E7D6007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DE6B0800E79C5A00E7AD6B00DE842900DE842900DE84
      2900DE842900DE842100AD631800DE6B100000000000000000000029EF00186B
      F700185AF700185AF7001052F700104AF7000842F7000842F7000039F7000031
      F7000029F7000029F7000000A500000000000000000000000000000000000000
      0000FF941000FFBD6B00FFC68C00F7BD8400F7BD8400F7BD7B00F7B57B00F7B5
      7300F7B57300F7B57300F7B57300D69C6300CE8C4200F78C0800000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700946B5200FFFFFF0094421000AD420000B542000094735A00C6CE
      CE00BDBDBD00BDC6C600BDBDBD00B5420000B54A0000BD4A000052525200CEC6
      C600FFFFF700F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700F7EFEF00DEC6C600BD949400A57B7B00EFDE
      DE00E7C6C600E7CECE00E7CECE00E7CECE00E7C6C600DEC6C600E7C6C600E7CE
      CE00DEB5B5009C636300C68C8C00CE949400AD8C8400FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E76B0800E7A55A00EFAD7300DE8C3100DE8C3100DE84
      3100DE842900DE842900AD632100DE73100000000000000000000029EF00298C
      FF00217BFF00186BFF00186BFF001063FF00105AFF000852FF00084AFF000039
      FF000031FF000029F7000008AD0000000000000000000000000000000000FF9C
      1000FFBD7B00FFD6B500FFD6B500FFDEBD00FFCEA500F7B57300F7B57300F7B5
      7300F7AD6B00EFAD6B00CE945A00CE945A00BD845A00C68C4200EF8408000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7E700946B5A00FFFFFF00CE845200B54A00008C4A18005A5A63005A5A
      5A005A5A5A005A5A5A005A6363008C634200BD4A0000BD520000C6631800ADAD
      A500D6D6CE00F7EFDE0084634A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700C69C9C00CE949400AD737300D6B5B500E7CE
      CE00E7D6D600E7D6D600E7D6D600D6ADAD00DEB5B500E7C6C600DEC6C600E7C6
      C600E7C6C600D6ADAD00E7BDBD00DEADAD009C636300FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E7730800E7A56300EFB57B00E78C3900DE8C3900DE8C
      3100DE8C3100DE843100AD6B2100E773100000000000000000000029F700298C
      FF00298CFF002184FF00217BFF00217BFF002173FF00186BFF00186BFF001863
      FF00105AFF000839F7000008AD00000000000000000000000000FF9C1000F78C
      0800F7941800F7941000EF8C0000F7BD8400F7CE9C00F7B56B00F7AD6B00EFAD
      6B00EFAD6B00EFAD6300BD844A00E7840000DE7B0800DE7B1000DE7B0000E784
      0800000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000008C635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00946B5A00FFFFFF00DEAD8C00CE7B4200F7F7F700FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DE945A00BD520000C6520000CE7B
      3100B5ADAD00DED6C60094736300000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700BD8C8C00FFEFEF00EFE7E700EFE7E700E7C6
      C600EFDEDE00EFDEDE00B5848400F7E7E700FFEFEF00EFC6C600E7C6C600DEC6
      C600E7C6C600DEBDBD00E7C6C600EFC6C600A5737300FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EF7B1000EFAD6300EFB57B00E7943900E7944200DE8C
      3900DE8C3900E78C3100B56B2900E773100000000000000000000031FF000029
      F7000029EF000021EF000021E7000021DE000018D6000018D6000018CE000010
      C6000010C6000010BD000008B500000000000000000000000000000000000000
      00000000000000000000F78C1800F7BD8400F7C69C00EFAD6B00EFAD6B00EFAD
      6300EFA56300EFA56300BD844A00EF8410000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF009C6B5A00FFFFFF00FFEFDE00FFFFF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFF7EF00CE732900BD520000C65A
      0000CE844200B5ADA50094736B00000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00BD949400FFFFFF00F7E7E700EFDEDE00E7C6
      C600F7E7E700C6ADAD00DEC6C600FFFFF700FFFFF700FFF7F700D6ADAD00E7C6
      C600E7C6C600E7C6C600AD8484009C736B00E7D6CE00FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F77B1000EFAD6B00EFBD8400E7944200E7944200E794
      4200E7943900E78C3900B5732900EF7B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF942100F7BD8400F7C69400EFAD6300EFAD6300EFA5
      5A00EFA55A00EFA55A00B57B4200FF8C10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00FFF7
      EF00FFF7EF009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFE7D600C6631000C65A
      0000CE630000CE844A008C7B7300000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00E7C6C600CE949400CEA5A500FFEFEF00E7C6
      C600F7E7E700CEADAD00946B6B00F7EFEF00FFF7F700D6B5B500D6B5B500E7CE
      CE00E7C6C600EFCECE00844A4A00CEADAD00FFF7EF00FFF7EF00F7E7D6008463
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F7841000EFAD7300EFBD8C00E7944A00E79C4A00E794
      4A00E7944200E7944200B5733100EF7B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF9C2100F7BD7B00F7C69400EFA55A00EFA55A00EFA5
      5A00EF9C5200E79C5200B57B3900FF8C18000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFF7F700FFF7
      EF00FFF7EF009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00E7DED600DECEC600E7D6CE00E7D6D600EFC69C00C663
      0000C65A0000CE6B18009C948C00000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00CE9C9C00E7D6D600E7C6
      C600F7E7E700F7EFEF00AD7B7B00945A5A00AD7B7B00DEBDBD00EFD6D600E7CE
      CE00E7C6C600E7CECE00B58C8C00945A5A00EFDED600FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF8C1000EFB57300EFC68C00E79C4A00E79C5200E79C
      4A00E79C4A00E79C4A00AD733100F77B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF942100EFB57B00F7BD8C00EFA55200EFA55200E79C
      5200E79C5200E79C4A00B57B3900F78C18000000000000000000000000000000
      0000000000000000000000940000009400000094000000940000009400000000
      00000000000000000000000000000000000000000000946B5200FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700FFFF
      F700FFF7F7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00BDA59400A5847300A58C7B00A5846B00BDA59400E7A5
      6300CE630000D6731000BDBDBD00000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00F7DEDE00CEA5A500FFEFEF00EFE7
      E700E7C6C600F7EFEF00FFEFEF00F7E7E700F7E7E700EFDEDE00E7D6D600E7C6
      C600E7CECE00E7CECE00F7D6D600B5848400EFD6CE00FFFFEF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF8C1000EFB57B00F7C69400EF9C5200EFA55200E79C
      5200E79C5200E79C4A00B5733900F78410000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF8C2100EFB57300EFBD8400E79C4A00E79C5200E79C
      4A00E7944A00E7944A00B5733100F78C18000000000000000000000000000000
      000000000000000000000094000031CE5A0031CE5A0018B53100009400000000
      00000000000000000000000000000000000000000000946B5200FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEB5AD00C6AD9C00FFF7E700FFE7BD00FFD69C00DEC6
      A500E79C5A00EF84210000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00DEB5B500FFFFFF00FFF7F700FFFF
      FF00F7E7E700DEBDBD00EFDEDE00EFE7E700EFDEDE00EFD6D600E7C6C600EFCE
      CE00CEADAD00BD9C9C00D6B5B500B5848400FFF7EF00FFF7EF00F7E7DE008463
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF941000F7BD7B00F7C69C00EFA55A00EFA55A00EFA5
      5A00EF9C5200EF9C5200B57B4200FF8C10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F78C2100EFAD7300EFBD8400E7944A00E79C4A00E794
      4A00E7944200E7944200B5733100EF8418000000000000000000000000000000
      000000000000000000000094000052EF94004AEF8C0029C65200009400000000
      00000000000000000000000000000000000000000000946B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEBDB500BDA58C00F7DEBD00F7CE9400C69C6B009C84
      7300FFFFF700FFC6940000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFEFEF00D6ADAD00DEC6C600CE9C
      9C00D6BDBD00F7F7F700E7CECE00E7C6C600E7CECE00E7C6C600EFD6D600D6B5
      B500BD9C9C00E7D6CE00D6B5B500F7E7DE00FFF7EF00FFF7F700F7E7DE008463
      5200000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF941000F7BD8400F7CEA500EFA56300EFAD6300EFA5
      5A00EFA55A00EFA55A00B57B4200FF8408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F7841800EFAD6B00EFB57B00E7944200E7944200E794
      4200E7943900DE8C3900B5732900EF7B18000000000000000000000000000000
      000000000000000000000094000052EF8C004AE7840029C64A00009400000000
      00000000000000000000000000000000000000000000946B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00D6CEC600B58C7300F7D69C00CE9C6B00A58473000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFEFEF00FFEFEF00FFFF
      FF00DEBDBD00E7CECE00FFF7F700E7CECE00CEADAD00DEC6C600F7E7E700DEC6
      C600D6B5B500FFFFF700FFFFF700FFFFF700FFF7EF00FFF7F700F7E7D6008463
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F78C1000F7BD8C00F7CEAD00EFAD6B00EFAD6B00EFAD
      6300EFA56300EFA56300B5844A00EF8408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EF841800EFAD6B00EFB57300E7943900E7943900DE8C
      3900DE8C3900DE8C3100B56B2100E77B18000000000000000000009400000094
      000000940000009400000094000052EF8C004AE7840029C64200009400000094
      000000940000009400000094000000000000000000009C6B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00D6C6BD00B5946B00CEA56B00A5847300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00F7DEDE00EFDEDE00FFF7F700C69C9C00F7E7E700C69C9C00E7CECE00C69C
      9C00E7C6C600FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700F7E7DE008463
      5200000000000000000000000000000000000000000000000000FF940800F78C
      0800F7940800F78C0000EF840000F7BD7B00F7BD8400F7B57300F7AD6B00EFAD
      6B00EFAD6B00EFAD6300B57B4A00E77B0000DE7B0000DE7B0800DE7B0000E77B
      0000FFD6AD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EF7B1800E7A56300EFAD7300DE8C3900DE8C3900DE8C
      3100DE8C3100DE843100B56B2100E77B210000000000000000000094000042DE
      6B0039D65A0031D65A0039D6630052EF84004AE7840039DE6B0021C6420029C6
      4A0029C64A0018B531000094000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEBDB500A57B5A00A584730000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFEFEF00DEB5B500D6A5A500FFF7F700FFFFFF00FFFFF700CEADAD00F7DE
      DE00FFFFFF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7EF00EFD6CE008C63
      520000000000000000000000000000000000000000000000000000000000FF94
      0000FFC68C00FFD6BD00FFCEA500F7BD7B00F7BD7B00F7B57B00F7B57300F7B5
      7300F7AD6B00EFAD6B00CE945A00D69C6300E7A56B00EFA55A00EF840000FFDE
      AD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E7731000E7A56300E7AD6B00DE8C3100DE8C3100DE84
      3100DE842900DE842900AD631800DE73210000000000000000000094000063FF
      A5005AF7940052EF8C0052EF8C004AEF84004AE784004AE784004AE784004AE7
      84004AE78C0031CE5A000094000000000000000000009C6B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DED600DECE
      C600E7D6CE009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00B5948C00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DE
      D600DECEC600E7D6CE00DECEC600D6C6BD00CEB5AD00BDA59C0094736300AD8C
      8400000000000000000000000000000000000000000000000000000000000000
      0000FF940000FFCE9C00FFDEC600FFBD8400F7BD8400F7BD7B00F7B57B00F7B5
      7300F7B57300F7B57300F7B57300F7B57300EFAD6300EF840000FFDEA5000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DE731000E7A55A00E7A56B00DE842900DE842900DE84
      2900DE842100DE7B2100AD631800DE7321000000000000000000009400006BFF
      AD0063FF9C005AF79C0052F78C0052EF84004AEF840052EF840052EF8C0052EF
      8C0052EF940031CE5A000094000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA59400A584
      7300A58C7B009C735A009C735A009C735A009C735A009C735A009C6B5A00946B
      5A00946B5A00946B5A00AD948400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA5
      9400A5847300A58C7B00A5846B00A57B6300B58C6300946B5200A5847B000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFE7AD00FF940000FFCE9C00FFDEC600FFC68C00F7BD8400F7BD8400F7BD
      7B00F7B57B00F7B57300F7B57B00F7B56B00F78C0000FFDE9C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DE6B1000E79C5200E7A56300DE842100DE842900D67B
      2100D67B2100D67B2100AD631000DE7321000000000000000000009400000094
      00000094000000940000009400005AF7940052EF8C0039D65A00009400000094
      000000940000009400000094000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5AD00C6AD
      9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5
      AD00C6AD9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFE7AD00FF9C0000FFCE9C00FFDEC600FFC68C00FFBD8400F7BD
      8400F7BD7B00F7BD8400F7B57300FF940000FFDE9C0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D6631000E79C5200E79C5A00DE7B2100D67B2100D67B
      1800D67B1800D6731800AD5A1000D66B21000000000000000000000000000000
      000000000000000000000094000063FF9C005AF78C0029CE4A00009400000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBDB500BDA5
      8C00F7DEBD00F7CE9400C69C6B009C7B73000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBD
      B500BDA58C00F7DEBD00F7CE9400C69C6B009C7B730000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFE7A500FF9C0000FFD6A500FFDEC600FFC68C00FFC6
      8400FFC68C00F7BD8400FF940000FFDE9C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000CE5A0800DE944A00E79C5200D67B1800D67B1800D673
      1800D6731000D6731000AD5A0800CE6B21000000000000000000000000000000
      000000000000000000000094000063FF9C005AF7940031CE5200009400000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CEC600B58C
      7300F7D69C00CE9C6B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CE
      C600B58C7300F7D69C00CE9C6B00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFE7A500FF9C0000FFD6AD00FFDEC600FFCE
      A500FFC68C00FF9C0000FFDE9C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD5A0800DE944200DE944A00D6731000D6731000D673
      1000D6731000D6730800AD5A0000CE6321000000000000000000000000000000
      00000000000000000000009400006BFFAD0063FFA50039D65A00009400000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6BD00B594
      6B00CEA56B00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6
      BD00B5946B00CEA56B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFE79C00FF9C0000FFD6B500FFD6
      AD00FF9C0000FFDE940000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD520800DE944200E7A56300DE843100D67B2100D66B
      0800CE6B0000CE6B0000AD520000C65A21000000000000000000000000000000
      0000000000000000000000940000009400000094000000940000009400000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBDB500A57B
      5A00A58473000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFFF00CEBD
      B500A57B5A00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFE79C00FF9C0800FFA5
      0800FFDE8C000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5520800D67B2100DE8C3900DE8C3900DE8C3900DE8C
      3100D67B2100D6731000B55A0000C65A18000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B5948C00A584
      7300000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B594
      8C00A58473000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFDE9400FFDE
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B56B2900B5521800AD4A1000AD4A1000AD4A1000A54A
      1000AD4A1800AD4A1800AD4A1800C66B31000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A009C735A009C73
      5A009C735A009C735A009C6B5A00946B5A00946B5A00946B5A00AD9484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A009C735A009C735A009C735A009C735A009C735A009C735A009C73
      5A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B5A00946B5A00AD94
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E7BD
      9400CE8C4A00BD632100B5521800AD522100BD6B4A00D6AD9C00000000000000
      00000000000000000000000000000000000000000000000000003139CE004A4A
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B5B5B5007B7B7B0063636300636363000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000846352008463520084634A0084634A0084634A0084634A0084634A008463
      4A0084634A0084634A00845A4A00845A4A00845A4A00845A4A00845A4A00845A
      4A00845A4A007B5A4A007B5A4A007B5A4A00AD948C00BDADA5008C8C84008C84
      7B00C6C6C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000EFDEDE00DEBD
      BD00CEADAD00E7D6D600EF8C1000EFB57B00DEC6C600DEA56B00CE6B0800CE63
      0000CE731800D67B2900D67B2900CE732100BD5210009C390000AD5A31000000
      000000000000000000000000000000000000000000003942CE001029D600184A
      FF000000A5008C8CD6000000000000000000000000000008B5000008AD000000
      9C00A5ADEF00EFEFEF007B7B7B009C9C9C00ADADAD009C9C9C006B6B6B009494
      9400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      C600F7DEC600F7DEC600F7DEC600F7DEC600F7E7D6005A7BEF008C94A500CEC6
      C6008C8C8400BDBDBD0000000000000000000000000000000000000000000000
      0000000000000000000000000000FFEFEF00EFBDBD00D6A5A500DEADAD00DEAD
      AD00DEA5A500EFDEDE00F7941000EF840000E78C2100DE730000E7943900EFAD
      6300EFA56300EFA55A00DE8C3900C6631000AD4A0000AD420000BD633100D6A5
      8C0000000000000000000000000000000000000000000808A5002152F7002163
      FF00215AFF000818BD004242AD00000000000000AD001042EF00104AFF00084A
      FF000000A500BDBDBD00E7E7E700DEDEDE00B5B5B500949494006B6B6B008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000D6D6D600949494009494940094949400CECECE0094949400949494007B7B
      7B009C9C9C00D6D6D60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700FFF7E700FFF7E700F7EFDE005A84F7002973FF004AADFF00E7E7
      E700CECEC600B5B5B50000000000000000000000000000000000000000000000
      00000000000000000000E7CECE00E7BDBD00F7CECE00F7CECE00EFBDBD00E7B5
      B500DEADAD00EFDEDE00FF9C1000F79C2900EF840000F7B56B00F7B57B00F7B5
      7300EFAD6B00D67B1800C65A0000CE7B3100CE947B00CEB5AD00EFEFEF000000
      000000000000000000000000000000000000000000008484D6000821CE002963
      FF00215AFF00215AFF000821C60000009C001042EF00104AFF00104AFF001042
      EF000010B500DEDEDE00FFFFFF00CECECE00B5B5B50094949400636363008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009C9C
      9C00A5A5A500E7E7E700CECECE00ADADAD0094949400D6D6D600D6D6D600A5A5
      A50094949400848484008C8C8C00CECECE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      E700FFF7E700FFF7E700F7EFE7005A84F700297BFF0052B5FF006BD6FF005ABD
      FF00ADADAD009C9C9C0000000000000000000000000000000000000000000000
      000000000000EFBDBD00F7CECE00FFDEDE00F7CECE00F7C6C600EFBDBD00E7B5
      B500DEADAD00EFDEDE00FF9C1000FFBD6300FFCE9400FFC68C00F7BD8400F7B5
      7300DE7B0800D6731000DEB59400CEB5B500A57B7B00845252006B3939000000
      00000000000000000000000000000000000000000000000000000808B500184A
      EF002963FF00215AFF00215AFF001842EF001852FF00184AFF001042EF000018
      C6005252AD00EFEFEF00FFFFFF00CECECE00B5B5B500949494006B6B6B008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000ADADAD00A5A5A500DEDE
      DE00F7F7F700F7F7F700C6C6C600A5A5A500ADADAD00EFEFEF00D6D6D6009C9C
      9C00A5A5A500ADADAD009C9C9C008484840084848400C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00F7EFE700527BF700297BFF005AB5FF006BD6FF005AC6FF00398C
      FF004273FF00D6D6CE0000000000000000000000000000000000000000000000
      0000F7DEDE00F7C6C600FFE7E700FFD6D600F7CECE00EFC6C600EFBDBD00E7AD
      AD00DEA5A500EFD6D600FF9C1000FFBD5A00FFCE9C00FFCE9400FFC68C00EF8C
      0800E78C2100E7C6B500BD949400A57B7B00A57373009C7373009C7B7B00B59C
      9C00000000000000000000000000000000000000000000000000000000000808
      9C001839DE002963FF002152FF002152FF001852FF001852FF000008AD005A5A
      BD00C6C6C600EFEFEF00FFFFFF00CECECE00B5B5B500949494006B6B6B008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B5B5B5009C9C9C00DEDEDE00F7F7F700F7F7
      F700F7F7F700F7F7F700ADADAD009C9C9C009C9C9C00EFEFEF00B5B5B5008C8C
      8C00A5A5A500A5A5A500A5A5A500ADADAD00A5A5A500848484007B7B7B00BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00EFE7DE004A6BEF00317BFF005ABDFF006BD6FF005ABDFF00398CFF00295A
      EF00000000000000000000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFE7E700FFD6D600F7D6D600FFDEDE00FFE7E700FFDE
      DE00FFD6D600F7DEDE00FF9C1000FFBD5A00FFD6A500FFCEA500FFC68C00F78C
      0000EF9C3900E7CECE00C6948C00D6AD8C00DEB58400E7AD6B00E7A55A00EFA5
      4A00FFB54A00FFAD3100FFAD3100000000000000000000000000000000000000
      0000212194001842E700295AFF002152FF00215AFF001031DE0029299C000000
      000094949400F7F7F700F7F7F700CECECE00B5B5B500949494006B6B6B007B7B
      7B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BDBDBD009C9C9C00D6D6D600F7F7F700F7F7F700F7F7F700F7F7
      F700D6D6D600DEDEDE00BDBDBD009C9C9C0094949400D6D6D600E7E7E7009494
      94008C8C8C008C8C8C009C9C9C00A5A5A500ADADAD00ADADAD00A5A5A5008C8C
      8C0073737300ADADAD0000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700F7F7
      EF0094948C005A7394004AADF7006BDEFF005ABDFF00398CFF00396BF700BDB5
      BD00000000000000000000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFE7E700FFF7F700EFD6D600D6ADAD00CE9C9C00BD8C
      8C00BD848400E7CECE00FF9C1000FFA52900FFAD3900FFA52100FFA51800FF94
      0000F78C0000E7943900D6BDB500E7943900F78C0000FF940000FFA51800FFA5
      2100FFAD3900FFA52900FFA51800000000000000000000000000000000000000
      000008089400316BFF002963FF002963FF00215AFF00215AFF000000A500A5A5
      DE008C8C8C00FFFFFF00FFFFFF00D6D6D600B5B5B50094949400636363007B7B
      7B00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C6C6
      C600A5A5A500D6D6D600F7F7F700F7F7F700F7F7F700F7F7F700DEDEDE00DEDE
      DE00F7F7F700FFFFFF00BDBDBD00A5A5A5009C9C9C00F7F7F700E7E7E7009494
      94009C9C9C009C9C9C008C8C8C008C8C8C009C9C9C00A5A5A500ADADAD00ADAD
      AD00ADADAD008C8C8C007B7B7B00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFFF
      F700F7F7EF00B5B5B5008C8C8C0084848C0084848C0084848400ADADAD00E7E7
      DE008C8C8C00E7DED6007BA5B5004AB5FF00398CFF004273FF00EFE7E700AD94
      8C00000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFE7E700F7EFEF00E7BDBD00EFC6C600F7C6C600EFC6C600E7B5
      B500DEADAD00EFD6D600FFA52900FFA52900FFAD4200F7B55200F7B56B00F7BD
      7B00EFBD9400DEB59400BD8C8400D6BDBD00E7943100F78C0000FFC68C00FFCE
      A500FFD6A500FFBD5A00FFA51800000000000000000000000000000000000000
      00000818AD003973FF00316BFF001029CE002152FF002963FF002152FF000808
      9C00A5A5BD00FFFFFF00E7E7E700BDBDBD009494940073737300636363006B6B
      6B00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D600A5A5A500CECE
      CE00F7F7F700F7F7F700F7F7F700F7F7F700DEDEDE00DEDEDE00F7F7F700F7F7
      F700F7F7F700FFFFFF00BDBDBD009C9C9C0094949400FFFFFF00E7E7E7009494
      94009C9C9C009C9C9C009C9C9C00A5A5A500949494008C8C8C0094949400ADAD
      AD00ADADAD00B5B5B50073737300000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700DED6
      D6007B7B8400B5AD9400EFCE9C00F7CE8C00F7CE8C00F7D6A500C6B5A5004A52
      5A0094949400EFEFEF00EFE7DE004A73AD003963EF00EFEFEF00FFEFE7007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFDEDE00F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500EFD6D600EFD6D600E7C6C600DEBDBD00D6B5B500CEA5
      A500C69C9C00BD8C8C00BD949400D6BDAD00DE841800EF8C0800FFC68C00FFCE
      9400FFCE9C00FFBD5A00FFA51800000000000000000000000000000000002121
      AD00294AEF003973FF001831D60029299C00000094001842EF002963FF001031
      DE004242A500EFEFEF00D6D6D600CECECE00B5B5B50094949400737373006363
      6300000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C9C9C00F7F7F700F7F7
      F700F7F7F700F7F7F700DEDEDE00DEDEDE00F7F7F700F7F7F700F7F7F700F7F7
      F700F7F7F700FFFFFF00BDBDBD009C9C9C0094949400FFFFFF00E7E7E7009494
      9400949494009C9C9C009C9C9C009C9C9C00A5A5A500A5A5A5009C9C9C008C8C
      8C008C8C8C00A5A5A50073737300000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700DEDEDE008484
      8400E7C69400FFCE8C00F7CE9400EFCE9400F7CE9C00F7D6A500F7CE8C00F7D6
      9C0063636B009C9C9C00949494009C9C8C00EFE7E700FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFD6D600FFE7E700FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEA5A500DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00C69C9C00D6BDBD00DEAD9400D6731000DE7B0800F7B57300F7BD8400FFC6
      8C00FFCE9400FFBD6300FF9C1000000000000000000000000000000000000008
      A5003163EF002952EF0010109C00000000000000000000009C00184AEF00216B
      FF000008A500F7F7F700D6D6D600CECECE00B5B5B5009C9C9C00848484006B6B
      6B006B6B6B000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C9C9C00F7F7F700F7F7
      F700DEDEDE00DEDEDE00EFEFEF00F7F7F700F7F7F700F7F7F700F7F7F700F7F7
      F700F7F7F700FFFFFF00B5B5B5009494940094949400FFFFFF00E7E7E7008C8C
      8C0094949400949494009C9C9C009C9C9C009C9C9C009C9C9C00A5A5A500A5A5
      A500A5A5A5009494940073737300000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700F7F7F700848C8C00E7CE
      9C00F7D69400EFCE9C00EFCE9400EFCE9400EFCE8C00EFC68C00F7D6A500F7D6
      9C00F7CE9C004A525A00DEDED600E7E7D600FFF7EF00FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFDEDE00FFD6D600F7CECE00F7C6C600F7C6C600F7CE
      CE00EFCECE00EFC6C600EFBDBD00E7B5B500DEADAD00E7BDBD00EFCECE00E7CE
      CE00DEAD8C00D67B3900C65A0000D67B1800EFAD6B00F7B57300F7B57B00F7B5
      6B00EF840000F79C2900FF9C1000000000000000000000000000000000005A5A
      BD001831D6001018BD009494DE000000000000000000FFFFFF000008B500184A
      FF000010BD00EFEFEF00CECECE00CECECE00B5B5B500A5A5A5008C8C8C007373
      7300636363007B7B7B0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C9C9C00DEDEDE00DEDE
      DE00EFEFEF00F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700FFFF
      FF00FFFFFF00FFFFFF00B5B5B5008C8C8C0094949400FFFFFF00EFEFEF008C8C
      8C009494940094949400949494009C9C9C009C9C9C009C9C9C009C9C9C00A5A5
      A500A5A5A500A5A5A50073737300000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700CEC6C600B5A58C00FFDE
      A500F7D6A500F7DEA500F7D6A500F7D6A500EFD69C00EFCE9400EFCE8C00F7D6
      A500F7CE9400B5AD9C00C6BDBD00FFFFF700FFF7EF00FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFDEDE00FFDEDE00FFEFEF00FFF7F700E7CECE00DEB5B500CE9C
      9C00C68C8C00BD8C8C00BD848400B5848400C6A5A500C6846B00B5522100AD42
      0000AD4A0000C6631000DE8C3900EFA55A00EFA56300EFAD6300E7943900DE73
      0000EF942900EF840000F7941000000000000000000000000000000000000000
      00008C8CDE003131BD00000000000000000000000000ADADAD00DEDEDE004242
      C6007B7BC600DEDEDE00CECECE00CECECE00BDBDBD00A5A5A500949494007B7B
      7B0073737300636363009C9C9C00000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C9C9C00F7F7F700F7F7
      F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00B5B5B5008C8C8C0094949400FFFFFF00EFEFEF008C8C
      8C00949494009494940094949400949494009C9C9C009C9C9C009C9C9C009C9C
      9C00A5A5A500A5A5A50073737300000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5AD00DECE9C00F7DE
      AD00F7DEAD00F7DEAD00F7DEAD00F7DEAD00F7DEAD00EFD69C00EFCE9C00EFCE
      8C00F7DEB500EFD6A5008C8C9400FFFFF700FFF7EF00FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFE7E700F7F7F700E7CECE00DEADAD00EFBDBD00EFBDBD00E7B5
      B500DEADAD00DEADAD00DEADAD00DEA5A500D6A5A500DEBDBD00A55229009C39
      0000BD521000CE732100D67B2900D67B2900CE731800CE630000CE6B0800D694
      5A0000000000FFCE9400EF8C1000000000000000000000000000000000000000
      000000000000000000000000000000000000D6D6D600ADADAD00F7F7F700EFEF
      EF00E7E7E700D6D6D600CECECE00CECECE00BDBDBD00ADADAD00949494008484
      84007B7B7B006B6B6B005A5A5A00BDBDBD000000000000000000000000000000
      00000000000000000000000000000000000000000000A5A5A500F7F7F700F7F7
      F700F7F7F700F7F7F700F7F7F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00B5B5B5008C8C8C008C8C8C00FFFFFF00E7E7E7007B7B
      7B008C8C8C00949494009494940094949400949494009C9C9C009C9C9C009C9C
      9C009C9C9C00A5A5A5007B7B7B00000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF0094949400F7DEAD00F7E7
      BD00F7E7BD00F7EFC600F7E7BD00F7E7B500F7DEAD00F7DEAD00EFD69C00EFCE
      9400F7D6A500F7D69C008C8C9400FFFFF700FFF7EF00FFF7EF00F7E7D6008463
      4A00000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFEFEF00FFDEDE00FFDEDE00F7D6D600F7C6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE9C9C00E7C6C600C694
      7B00B5633900AD4A1800AD4A1000B55A1800C6733900CE946B00CEB5AD009C7B
      7B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000E7E7E7009C9C9C00F7F7F700EFEFEF00E7E7
      E700DEDEDE00D6D6D600CECECE00CECECE00BDBDBD00ADADAD009C9C9C008C8C
      8C007B7B7B0073737300636363005A5A5A000000000000000000000000000000
      00000000000000000000000000000000000000000000A5A5A500FFFFFF00F7F7
      F700F7F7F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00F7F7F700EFEFEF009C9C9C007373730084848400EFEFEF00E7E7E7007B7B
      7B007B7B7B007B7B7B008C8C8C00949494009494940094949400949494009C9C
      9C009C9C9C009C9C9C0073737300000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF0094949C00FFE7B500FFEF
      CE00FFF7D600FFEFCE00FFEFCE00F7EFC600F7E7BD00F7DEAD00F7DEA500EFD6
      9C00F7D6A500F7D69C008C949400FFFFF700FFF7EF00FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000F7D6D600FFD6D600FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C6949400CEA5
      A500D6BDBD00DEC6C600D6C6C600CEB5B500BD9C9C009C7B7B007B4242007B4A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000A5A5A500EFEFEF00EFEFEF00E7E7E700DEDE
      DE00D6D6D600D6D6D600CECECE00CECECE00BDBDBD00ADADAD00A5A5A5009494
      9400848484007B7B7B006B6B6B00636363006B6B6B0000000000000000000000
      00000000000000000000000000000000000000000000A5A5A500FFFFFF00F7F7
      F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7
      F700EFEFEF00FFFFFF00ADADAD00848484008C8C8C00FFFFFF00EFEFEF007B7B
      7B008C8C8C008C8C8C00848484007B7B7B008484840094949400949494009C9C
      9C009C9C9C009C9C9C007B7B7B00000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00B5B5B500DECEAD00FFF7
      DE00FFF7DE00FFFFEF00FFF7E700FFEFCE00F7EFC600F7E7B500F7DEAD00EFD6
      9C00F7D6A500E7CE9C0094949C00FFF7EF00FFF7EF00FFFFEF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7AD
      AD00DEA5A500D6A5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A00733939007342
      4200000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5B5B500DEDEDE00F7F7F700E7E7E700E7E7E700DEDE
      DE00D6D6D600CECECE00CECECE00CECECE00C6C6C600B5B5B500A5A5A5009494
      94008C8C8C007B7B7B00737373006B6B6B00636363007B7B7B00000000000000
      00000000000000000000000000000000000000000000A5A5A500FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7
      E700FFFFFF00FFFFFF00B5B5B500848484008C8C8C00FFFFFF00F7F7F700CECE
      CE00ADADAD00848484008C8C8C008C8C8C008C8C8C0084848400848484008C8C
      8C009C9C9C009C9C9C007B7B7B00000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEDE00B5AD9C00FFFF
      E700FFFFF700FFFFFF00FFFFF700FFF7D600FFEFCE00F7E7BD00F7DEAD00F7D6
      A500FFDEA500ADA59400C6C6C600FFF7F700FFF7EF00FFF7EF00F7E7DE008463
      4A00000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFDEDE00FFDEDE00FFD6D600F7CECE00F7D6D600F7D6D600F7D6
      D600F7CECE00F7C6C600EFBDBD00E7B5B500E7ADAD00DEA5A500D69C9C00CE9C
      9C00C68C8C00B5848400AD7373009C6363008C5A5A007B4A4A00733939007342
      4200000000000000000000000000000000000000000000000000000000000000
      000000000000C6C6C600CECECE00FFFFFF00EFEFEF00E7E7E700E7E7E700DEDE
      DE00D6D6D600CECECE00CECECE00CECECE00BDBDBD00ADADAD00A5A5A5009494
      94008C8C8C008484840073737300737373006B6B6B005A5A5A009C9C9C000000
      00000000000000000000000000000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00FFFF
      FF00FFFFFF00FFFFFF00ADADAD00A5A5A500A5A5A500EFEFEF00ADADAD009494
      9400B5B5B500D6D6D600C6C6C600A5A5A5008C8C8C008C8C8C00949494009494
      940084848400848484007B7B7B00000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5AD00E7E7
      C600FFFFEF00FFFFF700FFFFEF00FFF7DE00FFEFCE00F7E7BD00F7DEAD00F7DE
      A500E7CE9C007B848C00FFF7EF00FFFFF700FFF7EF00FFF7F700F7E7DE008463
      5200000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFDEDE00FFEFEF00FFFFFF00EFDEDE00DEBDBD00D6ADAD00CE9C
      9C00C68C8C00BD8C8C00BD8C8C00BD848400B57B7B00AD7B7B00AD737300A573
      7300A5737300A56B6B00A56B6B009C6B6B00A56B6B0084525200733939006B39
      3900000000000000000000000000000000000000000000000000000000000000
      0000E7E7E700BDBDBD00FFFFFF00F7F7F700E7E7E700DEDEDE00CECECE00C6C6
      C600BDBDBD00BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600C6C6C600BDBD
      BD00B5B5B5009C9C9C007B7B7B006B6B6B0063636300636363005A5A5A00BDBD
      BD000000000000000000000000000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00FFFF
      FF00FFFFFF00F7F7F700ADADAD00ADADAD00BDBDBD009C9C9C00BDBDBD00FFFF
      FF00D6D6D600A5A5A5009C9C9C00BDBDBD00CECECE00B5B5B5009C9C9C008C8C
      8C0094949400949494007B7B7B00000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F7009C9C
      9C00EFE7CE00FFFFEF00FFFFEF00FFF7DE00FFEFCE00FFE7BD00FFE7AD00E7CE
      A50084848400E7DEDE00FFFFF700FFFFF700FFF7EF00FFF7F700F7E7D6008463
      4A00000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFFFFF00F7DEDE00E7BDBD00EFC6C600F7C6C600EFBDBD00E7B5
      B500DEADAD00DEADAD00DEADAD00DEA5A500D69C9C00CE9C9C00C6949400BD8C
      8C00B5848400B57B7B00A573730094636300844A4A0084525200946363006B39
      3900000000000000000000000000000000000000000000000000000000000000
      0000BDBDBD00DEDEDE00BDBDBD00ADADAD009C9C9C0094949400949494009C9C
      9C00ADADAD00B5B5B500BDBDBD00CECECE00D6D6D600DEDEDE00EFEFEF00F7F7
      F700F7F7F700FFFFFF00F7F7F700DEDEDE00B5B5B500848484005A5A5A005252
      52000000000000000000000000000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E700FFFFFF00FFFF
      FF00FFFFFF00C6CEC6008CF79C00ADD6B5009C9CA500EFEFEF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7F7F700C6C6C600A5A5A500ADADAD00C6C6C600C6C6
      C600B5B5B5009C9C9C007B7B7B00000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7
      F700A5A5A500B5AD9C00E7DEBD00FFF7C600FFEFBD00E7D6AD00B5A59400848C
      8C00DEDEDE00FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700F7E7DE008463
      5200000000000000000000000000000000000000000000000000000000000000
      0000F7D6D600FFD6D600FFDEDE00FFDEDE00F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A00734242007B52
      520000000000000000000000000000000000000000000000000000000000C6C6
      C600B5B5B5009C9C9C00848484007B7B7B008C8C8C00949494009C9C9C00A5A5
      A500ADADAD00B5B5B500C6C6C600CECECE00D6D6D600DEDEDE00E7E7E700EFEF
      EF00F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F700D6D6D6008C8C
      8C006363630000000000000000000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0084AD8C0073DE9400ADB5AD00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00BDBDBD00A5A5
      A500D6D6D600A5A5A500ADADAD00000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00D6D6D600A5A5AD008C8C9400848C8C009C9CA500BDBDBD00F7F7
      F700FFFFFF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7EF00EFD6CE008C63
      5200000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A0073393900734A
      4A00000000000000000000000000000000000000000000000000CECECE00A5A5
      A50073737300737373007B7B7B00848484008C8C8C00949494009C9C9C00A5A5
      A500ADADAD00BDBDBD00C6C6C600CECECE00CECECE00DEDEDE00E7E7E700EFEF
      EF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700F7F7F700F7F7F700F7F7
      F700B5B5B50084848400000000000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7F7F700E7E7E700FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00CECECE00C6BDBD00BDB5BD00E7D6C600FFF7DE00FFF7E700FFF7EF00FFFF
      F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0094949400B5B5B50000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DE
      D600DECEC600E7D6CE00DECEC600D6C6BD00CEB5AD00BDA59C0094736300AD8C
      8400000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A0073424200734A
      4A000000000000000000000000000000000000000000DEDEDE00A5A5A5006B6B
      6B00737373007B7B7B00848484008C8C8C00949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00DEDEDE00E7E7E700E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00F7F7F700F7F7F700EFEFEF00EFEF
      EF00F7F7F700A5A5A500A5A5A5000000000000000000ADADAD00FFFFFF00EFEF
      EF00E7E7E700E7E7E700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDE
      DE00C6C6C600C6C6C600C6BDB500FFEFBD00FFEFC600FFEFCE00FFEFD600FFF7
      DE00FFF7E700FFF7EF00FFFFF700FFFFFF00FFFFFF00FFFFFF00CECECE009494
      9400D6D6D6000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA5
      9400A5847300A58C7B00A5846B00A57B6300B58C6300946B5200A5847B000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00DEAD
      AD00DEA5A500D6A5A500DEA5A500D6A5A500CE9C9C00C6949400BD8C8C00BD84
      8400B57B7B00AD7B7B00A5737300946363008C5A5A007B4A4A0073424200734A
      4A000000000000000000000000000000000000000000CECECE00737373007373
      73007B7B7B0084848400848484008C8C8C00949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700EFEFEF00EFEF
      EF00EFEFEF00EFEFEF006B6B6B000000000000000000ADADAD00EFEFEF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEDE00CECE
      CE00CECECE00C6C6CE00BDAD8C00D6BD9400E7CEA500F7DEAD00FFE7B500FFEF
      BD00FFEFCE00FFF7D600FFEFD600DED6C600B5B5AD008C8C8C00BDBDBD000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5
      AD00C6AD9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFCECE00FFDEDE00FFEFEF00FFEFEF00FFEFEF00FFEFEF00FFE7E700FFE7
      E700FFDEDE00FFDEDE00FFD6D600F7D6D600F7CECE00EFC6C600E7BDBD00E7AD
      AD00D6A5A500C6949400B5848400A573730094636300845252006B3939007B4A
      4A000000000000000000000000000000000000000000CECECE007B7B7B007373
      73007B7B7B00848484008C8C8C0094949400949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700F7F7F700EFEF
      EF00EFEFEF00EFEFEF00737373000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7F7F700EFEFEF00DEDEDE00DEDEDE00D6D6D600D6D6
      D600C6C6C6007B7B7B0073736B00848473009C8C7B00A59C8400AD9C8C00ADA5
      8C00A5A5940094948C00848C8C00ADADAD00D6D6D60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBD
      B500BDA58C00F7DEBD00F7CE9400C69C6B009C7B730000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFCECE00FFFFFF00FFEFEF00FFD6D600F7C6C600F7BDBD00F7BDBD00F7BD
      BD00EFBDBD00EFB5B500EFB5B500E7B5B500E7B5B500E7B5B500E7ADAD00DEAD
      AD00DEADAD00DEADAD00DEADAD00DEA5A500CE9C9C00B58484009C6363007B4A
      4A000000000000000000000000000000000000000000F7F7F700BDBDBD007B7B
      7B007B7B7B00848484008C8C8C00949494009C9C9C00A5A5A500A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700F7F7F700FFFFFF00FFFFFF00F7F7F700F7F7F700F7F7
      F700FFFFFF008C8C8C00BDBDBD000000000000000000B5B5B500DEDEDE00E7E7
      E700EFEFEF00EFEFEF00EFEFEF00EFEFEF00E7E7E700E7E7E700DEDEDE00CECE
      CE00BDBDBD00A5A5A5008C8C8C007B7B7B0063636B006B6B6B00ADADAD009494
      9400ADADAD00D6D6DE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CE
      C600B58C7300F7D69C00CE9C6B00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFEFEF00FFD6D600FFC6C600FFC6C600FFC6C600F7C6C600F7C6C600F7BD
      BD00EFBDBD00EFBDBD00EFBDBD00EFB5B500E7B5B500E7B5B500E7B5B500E7AD
      AD00E7ADAD00DEADAD00DEADAD00DEADAD00DEADAD00DEADAD008C525200A584
      8400000000000000000000000000000000000000000000000000F7F7F700C6C6
      C60094949400848484008C8C8C00949494009C9C9C00A5A5A500ADADAD00ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7
      E7007B7B7B00B5B5B50000000000000000000000000000000000DEDEDE00D6D6
      D600C6C6C600B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDE
      DE00E7E7E700E7E7E700DEDEDE00DEDEDE00D6D6D600D6D6D600CECECE009C9C
      9C00DEDEDE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6
      BD00B5946B00CEA56B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFDEDE00F7C6C600F7BDBD00F7BDBD00F7BDBD00F7BD
      BD00F7BDBD00F7BDBD00EFBDBD00EFBDBD00EFBDBD00EFB5B500E7B5B500E7AD
      AD00DEADAD00D69C9C00C6949400BD848400A5737300A5737300CEB5B5000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFEFEF00CECECE00ADADAD009C9C9C009C9C9C00A5A5A500ADADAD00B5B5
      B500B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00D6D6D600949494008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E7E7E700D6D6D600CECECE00BDBD
      BD00ADADAD00ADADAD00B5B5B500BDBDBD00B5B5B500A5A5A5009C9C9C00BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFFF00CEBD
      B500A57B5A00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7DEDE00EFD6D600EFC6
      C600E7BDBD00DEB5B500DEADAD00D6ADAD00CEA5A500CE9C9C00CE9C9C00C69C
      9C00C6A5A500CEADAD00D6BDBD00DECECE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EFEFEF00CECECE00BDBDBD00B5B5B500B5B5B500B5B5
      B500BDBDBD00C6C6C600CECECE00D6D6D600D6D6D600DEDEDE00DEDEDE00DEDE
      DE00D6D6D600CECECE00B5B5B5009494940084848400B5B5B500000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E7E7E700D6D6D600DEDEDE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B594
      8C00A58473000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E7E7E700D6D6D600CECE
      CE00BDBDBD00B5B5B500ADADAD00A5A5A5009C9C9C009C9C9C009C9C9C00A5A5
      A500ADADAD00BDBDBD00CECECE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A009C735A009C735A009C735A009C735A009C735A009C735A009C73
      5A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B5A00946B5A00AD94
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000800000000100010000000000000800000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFF00000000
      FFFFFFFFFFFFFFFFFFFFFFFF00000000FFE007FFF0FFF9FFFFFFFFFF00000000
      FFE007FFE03FF07F8000000100000000FFE007FFE01FE01F8000000100000000
      FFE007FFC007C00F8000000100000000FFE007FFC00380078000000100000000
      FFE007FFC00100078000000100000000FFE007FFE00000038000000100000000
      FFE007FFE00000038000000100000000FFE007FFE00000078000000100000000
      C0000003E000000F8000000100000000C0000003F800003F8000000100000000
      C0000003FC00007F8000000100000000C0000003FF0000FF8000000100000000
      C0000003FF8001FF8000000100000000C0000003FFC001FF8000000100000000
      C0000003FF8000FF8000000100000000C0000003FF80007F8000000100000000
      C0000003FF00003F8000000100000000C0000003FF00003F8000000100000000
      FFE007FFFE00001F8000000100000000FFE007FFFE00800F8000000100000000
      FFE007FFFE00C00F8000000100000000FFE007FFFC01E0078000000100000000
      FFE007FFFC03F0038000000100000000FFE007FFFC03F8038000000100000000
      FFE007FFFE07FC038000000100000000FFE007FFFF07FE0FC000000300000000
      FFE007FFFFEFFF3FFFFFFFFF00000000FFFFFFFFFFFFFFFFFFFFFFFF00000000
      FFFFFFFFFFFFFFFFFFFFFFFF00000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFF80001F000000FFFFFFFFFFFFFFFFFFFF80001F000000FFC00FFFFFFEFFFFF
      FFF80001F000000FFC00FFFFFFC7FFFFFFF80001F000000FFC00FFFFFF83FFFF
      FFF80001F000000FFC00FFFFFF03FFFFFFF80001F000000FFC00FFFFFE01FFFF
      FFF80001F000000FFC00FFFFFC00FFFF80000001F000000FFC00C001F8007FFF
      80000001F000000FFC00C001F0003FFF80000001F000000FFC00C001E0001FFF
      80000001F000000FFC00C001C0000FFF80000001F000000FFC00C001FC00FFFF
      80000001F000000FFC00FFFFFC00FFFF80000001F000000FFC00FFFFFC00FFFF
      80000001F000000FFC00FFFFFC00FC1F80000001F000000FFC00FFFFFC00FC1F
      80000003F000000FFC00FFFFFC00FC1F80000003F000000FFC00FFFFFC00FC1F
      8000001FF000000FFC00FFFFFC00C0018000003FF000000FC00007FFFC00C001
      8000007FF000000FE0000FFFFC00C001800000FFF000000FF0001FFFFC00C001
      800001FFF000001FF0003FFFFC00C00180007FFFF000003FF8007FFFFC00FC1F
      8000FFFFF000007FFC00FFFFFC00FC1F8001FFFFF00000FFFE01FFFFFC00FC1F
      8003FFFFF00001FFFF03FFFFFC00FC1F8007FFFFF00003FFFF87FFFFFC00FFFF
      800FFFFFF00007FFFFCFFFFFFC00FFFF801FFFFFF0000FFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFE03FCFFE1FFFFFFFFFFFF0000007FFC0001F83800FFFFFFFDFFFF0000003
      FE00000F81000FFFFFF003FFF0000003FC00001F80000FFFFFE000FFF0000003
      F800001FC0000FFFFF80003FF0000003F000000FE0000FFFFE00000FF000000F
      F0000001F0100FFFF8000003F000000FF0000001F0000FFFE0000001F000000F
      F0000001F0000FFF80000001F000000FF0000001E0000FFF80000001F000000F
      F0000001E18007FF80000001F000000FF0000001E18003FF80000001F000000F
      F0000001F38001FF80000001F000000FF0000009FF0000FF80000001F000000F
      F000000FFE0000FF80000001F000000FF000000FFE00007F80000001F000000F
      F000000FFC00003F80000001F000000FF000000FF800001F80000001F000000F
      F000000FF000000F80000001F000000FF000000FF000000F80000001F000000F
      F000000FE000000780000001F000000FF000000FC000000380000003F000000F
      F000000F8000000180000007F000001FF000000F800000018000001FF000003F
      F000000F800000018000007FF000007FF000000F80000001800003FFF00000FF
      F000000FC0000003C00007FFF00001FFFC00001FF000000FFF000FFFF00003FF
      FF8000FFFC00003FFFFC7FFFF00007FFFFFFFFFFFF8001FFFFFFFFFFF0000FFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 208
    Top = 320
  end
  object qrySoftware: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM vAssetSoftwareList')
    Left = 456
    Top = 160
  end
  object dsSoftware: TDataSource
    DataSet = qrySoftware
    Left = 456
    Top = 208
  end
  object AssetImages: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 19464904
    ImageInfo = <
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000002D27
          1E5285775BF58B7C5FFF8B7C5FFF8B7C5FFF8B7C5FFF8B7C5FFF8B7C5FFF8B7C
          5FFF8B7C5FFF8B7C5FFF8B7C5FFF85775BF52C261E5000000000000000005C51
          3FA88B7C5FFF8B7C5FFF8B7C5FFF8B7C5FFF8B7C5FFF807257FF6A6049FF635A
          45FF675D47FF776B51FF8A7C5EFF8B7C5FFF5C513FA800000000000000005D53
          3FAA8B7C5FFF8B7C5FFF8B7C5FFF8B7C5FFF796D53FF766244FFCB8F42FFF0A3
          41FFDD9941FF8F6F43FF6E624BFF8A7C5FFF5D533FAA00000000000000005D53
          3FAA8B7C5FFF8B7C5FFF8B7C5FFF897A5EFF695C45FFDD9941FFF5A541FFF5A5
          41FFF5A541FFF3A341FF826844FF7C6F55FF5D533FAA00000000000000005D53
          3FAA8B7C5FFF8B7C5FFF8B7C5FFF807258FF866B44FFF5A541FFF5A541FFF5A5
          41FFF5A541FFF5A541FFB68543FF72674EFF5D533FAA00000000000000005D53
          3FAA8B7C5FFF8B7C5FFF8B7C5FFF807257FF866B44FFF5A542FFF8BA6DFFF6AD
          51FFF7B664FFF6AD51FFB68543FF72674EFF5D533FAA00000000000000005D53
          3FAA8B7C5FFF8B7C5FFF8B7C5FFF897A5EFF6A5D45FFDD9941FFF6B15AFFF8BF
          78FFF7B869FFF3A443FF826844FF7D7056FF5D533FAA00000000000000005D53
          3FAA988767FFB19B79FFA39170FF8B7C5FFF7B6F55FF766244FFCA8F42FFE99F
          41FFDA9842FF8F6F43FF6F644CFF8A7C5FFF5D533FAA00000000000000005C51
          3FA8A39170FFD6BA94FFBDA682FF8B7C5FFF8B7C5FFF807257FF6A6049FF655B
          45FF685D48FF766951FF8A7B5EFF8B7C5FFF5C513FA800000000000000002D27
          1E5283755AF08B7C5FFF8B7C5FFF8B7C5FFF8B7C5FFF8B7C5FFF8B7C5FFF8B7C
          5FFF8B7C5FFF8B7C5FFF8B7C5FFF83755AF02C261E5000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000110F0B2D1A1712441A1712441A1712441A1712441A17
          12441A171244110F0B2D00000000000000000000000000000000000000000000
          00000000000000000000221F175A494133BB494133BB524938D2524938D24941
          33BB494133BB221E175900000000000000000000000000000000000000000000
          000028241B5528241B5528241B5528241B5528241B55504736C7504736C72824
          1B5528241B5528241B5528241B5528241B550000000000000000000000000000
          000089795FFFA59375FFA59375FFA59375FFA59375FFA59375FFA59375FFA593
          75FFA59375FFA59375FFA59375FF89795FFF0000000000000000000000000000
          0000A59375FFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDE
          BBFFFBDEBBFFFBDEBBFFFBDEBBFFA59375FF0000000000000000000000000000
          0000A59375FFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDE
          BBFFFBDEBBFFFBDEBBFFFBDEBBFFA59375FF0000000000000000000000000000
          0000A59375FFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDE
          BBFFFBDEBBFFFBDEBBFFFBDEBBFFA59375FF0000000000000000000000000000
          0000A59375FFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDE
          BBFFFBDEBBFFFBDEBBFFFBDEBBFFA59375FF0000000000000000000000000000
          0000A59375FFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDE
          BBFFFBDEBBFFFBDEBBFFFBDEBBFFA59375FF0000000000000000000000000000
          0000A59375FFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDE
          BBFFFBDEBBFFFBDEBBFFFBDEBBFFA59375FF0000000000000000000000000000
          000096876AFFD0B999FFD0B999FFD0B999FFD0B999FFD0B999FFD0B999FFD0B9
          99FFD0B999FFD0B999FFD0B999FF96876AFF0000000000000000000000000000
          000028241B5528241B5528241B5528241B5528241B5528241B5528241B552824
          1B5528241B5528241B5528241B5528241B550000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000001C12
          192D5138478065485799513847801C12192D0000000000000000000000000000
          00001C12192D5138478065485799513847801C12192D00000000715B61969273
          7FC2996F85E2B5939BF09E7489E68B6E79BB6D575E910000000000000000715B
          619692737FC2996E85E2B08C95EF9D7388E68B6E79BB6D575E91B0869AFBCAA8
          B1FFCBA8B3FFCAA8B0FFCFAFB7FFE2CBC7FFAE8499F90000000000000000B086
          9AFBCAA8B1FFCBA8B3FFCAA8B0FFCFAFB7FFE2CBC7FFAE8499F9AE8C92E0FCEB
          D4FFFCEBD4FFFEEFDEFFFBE9CFFFFFF2E1FFC6A5AEF70000000000000000AE8C
          92E0FCEBD4FFFCEBD4FFFEEFDEFFFBE9CFFFFFF2E1FFC6A5AEF7AE8C91E0FAE4
          C6FFFCEBD4FFFCEBD4FFFEEFDEFFFBE8CFFFC5A5ACF60000000000000000AE8C
          91E0FAE4C6FFFCEBD4FFFCEBD4FFFEEFDEFFFBE8CFFFC5A5ACF6987481D2AE8E
          91DDAF8E91DDBD9EA3ECBD9DA2EBC5A6ABF39D7B86D700000000000000009874
          81D2AE8E91DDAF8E91DDBD9EA3ECBD9DA2EBC5A6ABF39D7B86D7000000000000
          00000000000030202B4D583C4E8D0704060B0000000000000000000000000000
          00000B0609115F3F54982418203A000000000000000000000000000000000000
          00000000000000000000160E13235C3F5294140E122000000000000000001810
          16275E3F5396100A0E1A00000000000000000000000000000000000000000000
          000000000000674E4A8C7E5D5CAD7F5E5CAF96677FE8815F60B5825F61B69666
          7DE87E5E5CAF7E5D5CAD694E4A8C000000000000000000000000000000000000
          000000000000BC8E7CF2E1B674FFE1B674FFE1B674FFE8BE71FFE8BE71FFE1B6
          74FFE1B674FFE1B674FFBC8E7CF2000000000000000000000000000000000000
          000000000000AD8279E0E7BA86FFE7BA86FFE7BA86FFF0C386FFF0C386FFE7BA
          86FFE7BA86FFE7BA86FFAD8279E0000000000000000000000000000000000000
          000000000000AD8279E0F8CB85FFF7DCB3FFF7D299FFF6DEB9FFF6DEB9FFF6DE
          B9FFF7DCB3FFF8CB85FFAD8279E0000000000000000000000000000000000000
          000000000000AD8279E0F8CB85FFF7DCB3FFF7D299FFF6DEB9FFF6DEB9FFF6DE
          B9FFF7DCB3FFF8CB85FFAD8279E0000000000000000000000000000000000000
          000000000000AD8279E0F8CB85FFF8CB85FFF8CB85FFF8CB85FFF8CB85FFF8CB
          85FFF8CB85FFF8CB85FFAD8279E0000000000000000000000000000000000000
          0000000000009E7188ECB08B91E9B08B91E9B08B91E9B08B91E9B08B91E9B08B
          91E9B08B91E9B08B91E99E7188EC000000000000000000000000000000000000
          00000000000056414C7B715363A6715363A6715363A6715363A6715363A67153
          63A6715363A6715363A656414C7B000000000000000000000000}
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000909
          09124C4C4C98555555AA555555AA555555AA555555AA555555AA555555AA5555
          55AA555555AA555555AA555555AA4A4A4A970707071100000000000000004A4A
          4A947E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E
          7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF4848489300000000040404087777
          77EE7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E
          7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF747474EB030303062B2B2B597E7E
          7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E
          7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF7E7E7EFF2C2C2C58191919354646
          46A13D3D3DDF313131EC313131EC313131EC313131EC313131EC313131EC3131
          31EC313131EC313131EC313131EC3D3D3DDF464646A11A1A1A34000000004141
          41AA353535FF202020FF202020FF202020FF202020FF202020FF202020FF2020
          20FF202020FF202020FF202020FF353535FF414141AA00000000000000004141
          41AA525252FF4B4B4BFF4B4B4BFF4B4B4BFF4B4B4BFF4B4B4BFF4B4B4BFF4B4B
          4BFF4B4B4BFF4B4B4BFF4B4B4BFF525252FF414141AA00000000000000003F3F
          3FA8606060FF606060FF606060FF606060FF606060FF606060FF606060FF6060
          60FF606060FF606060FF606060FF606060FF3F3F3FA800000000000000001E1E
          1E525B5B5BF1606060FF606060FF606060FF606060FF606060FF606060FF6060
          60FF606060FF606060FF606060FF5A5A5AF01E1E1E5000000000000000000000
          0000000000007E6E5BFFF9CA90FFF9CA90FFF9CA90FFF9CA90FFF9CA90FFF9CA
          90FFF9CA90FFF9CA90FF7E6E5BFF000000000000000000000000000000000000
          00000000000053433055F9CA90FFF9CA90FFF9CA90FFF9CA90FFF9CA90FFF9CA
          90FFF9CA90FFF9CA90FF53433055000000000000000000000000000000000000
          000000000000362B2038A68661ABA68661ABA68661ABA68661ABA68661ABA686
          61ABA68661ABA68661AB362B2038000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000006D430F72A26516ABA26516ABA26516ABA26516ABA265
          16ABA26516ABA26516AB00000000000000000000000000000000000000000000
          00000000000000000000A26516ABF39620FFF39620FFF39926FFF4A53FFFF396
          20FFF39620FFF39620FF00000000000000000000000000000000000000000000
          00000000000000000000A26516ABF39620FFF39620FFF5A541FFFAD19FFFF396
          20FFF39620FFF39620FF00000000000000000000000000000000000000000000
          00000000000000000000A26516ABF39620FFF39620FFF39620FFF39620FFF396
          20FFF39620FFF39620FF00000000000000000000000000000000000000000000
          00000000000000000000A26516ABF39620FFF39620FFF39620FFF39620FFF396
          20FFF39620FFF39620FF00000000000000000000000000000000000000000000
          00000000000000000000A26516ABBC7B27FFBC7B27FFBC7B27FFBC7B27FFBC7B
          27FFBC7B27FFE18E22FF00000000000000000000000000000000000000000000
          00000000000000000000A26516AB4E4636FF4E4636FF4E4636FF4E4636FF4E46
          36FF35844BFFBC7B27FF00000000000000000000000000000000000000000000
          00000000000000000000A26516ABBC7B27FFBC7B27FFBC7B27FFBC7B27FFBC7B
          27FFBC7B27FFE18E22FF00000000000000000000000000000000000000000000
          00000000000000000000A26516AB4E4636FF4E4636FF4E4636FF4E4636FF4E46
          36FF35844BFFBC7B27FF00000000000000000000000000000000000000000000
          00000000000000000000A26516ABBC7B27FFBC7B27FFBC7B27FFBC7B27FFBC7B
          27FFBC7B27FFE18E22FF00000000000000000000000000000000000000000000
          00000000000000000000A26516AB4E4636FF4E4636FF4E4636FF4E4636FF4E46
          36FF35844BFFBC7B27FF00000000000000000000000000000000000000000000
          00000000000000000000A26516ABBC7B27FFBC7B27FFBC7B27FFBC7B27FFBC7B
          27FFBC7B27FFE18E22FF00000000000000000000000000000000000000000000
          00000000000000000000A26516AB4E4636FF4E4636FF4E4636FF4E4636FF4E46
          36FF35844BFFBC7B27FF00000000000000000000000000000000000000000000
          000000000000000000006D430F72A26516ABA26516ABA26516ABA26516ABA265
          16ABA26516ABA26516AB00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000101
          010413120D4114120E4414120E4414120E4414120E4414120E442B5C93B83888
          E2FE3786E0FF3177C8FF3889E3FF3684DAF5112B465000000000000000002824
          1B844E4636FF4E4636FF4E4636FF837761FF837761FF4E4636FF3989E1FF62A4
          EAFF64A4E9FF5B9ADEFF65A5EAFF549AE8FF265A96A80000000000000000352F
          25AA6A5F4CFF7C6E59FF7C6E59FF7C6E59FF7C6E59FF7C6E59FF3889E3FFE0F3
          FFFFE0F3FFFFE0F3FFFFE0F3FFFFA8D0F6FF255B97AA0000000000000000352F
          25AAC1AC8FFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFF3889E3FFE0F3
          FFFFE0F3FFFFE0F3FFFFE0F3FFFFA8D0F6FF255B97AA0000000000000000352F
          25AAC1AC8FFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFF3889E3FFE0F3
          FFFFE0F3FFFFE0F3FFFFE0F3FFFFA8D0F6FF255B97AA0000000000000000352F
          25AAC1AC8FFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFF3889E3FFE0F3
          FFFFE0F3FFFFE0F3FFFFE0F3FFFFA8D0F6FF255B97AA0000000000000000352F
          25AAC1AC8FFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFF3889E3FFE0F3
          FFFFE0F3FFFFE0F3FFFFE0F3FFFFA8D0F6FF255B97AA0000000000000000352F
          25AAC1AC8FFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFF3889E3FFE0F3
          FFFFE0F3FFFFE0F3FFFFE0F3FFFFA8D0F6FF255B97AA0000000000000000352F
          25AAC1AC8FFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFF3889E3FFE0F3
          FFFFE0F3FFFFE0F3FFFFE0F3FFFFA8D0F6FF255B97AA0000000000000000352F
          25AAC1AC8FFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFF428DE1FFABD2
          F6FFB3D7F8FFB3D7F8FFB3D7F8FF82B8EFFF22548A9C0000000000000000352F
          25AAC1AC8FFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFBCC3C8FF71A2
          D7FF4E84C0FF316AABD22964A5BB245992A507121E220000000000000000352F
          25AAC1AC8FFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDE
          BBFF897862FF191711550000000000000000000000000000000000000000332E
          24A8BCA78BFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDEBBFFFBDE
          BBFF82735EFF1817115200000000000000000000000000000000000000001817
          11524A4233F04E4636FF4E4636FF4E4636FF4E4636FF4E4636FF4E4636FF4E46
          36FF423B2DD60605051500000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000C0B
          081C28241B551A17113800000000000000000000000000000000000000000000
          000000000000000000001A17113828241B550C0B081C00000000312E26527067
          55BC837962E37A705CD068604FAA68604FAA68604FAA68604FAA68604FAA6860
          4FAA68604FAA68604FAA7A705CD0837962E3706755BC312E2551948971F29C90
          77FF9C9077FF9C9077FF9C9077FF9C9077FF9C9077FF9C9077FF9C9077FF9C90
          77FF988D74FF766D58FF6B614EFF837762FF9C9077FF938870F19C9077FF8B80
          69FF8B8069FF786F5AFF786F5AFF8B8069FF8B8069FF786F5AFF9C9077FF9B8F
          76FF6D4C4DFFD6108FFFF702A5FFB01F76FF776C59FF9C9077FF9C9077FF9488
          70FF948870FF8B8069FF8B8069FF948870FF948870FF8B8069FF9C9077FF8A7E
          68FFB21E76FFFF00AAFFFF00AAFFFF00AAFF7A3D54FF9C9077FF9C9077FF9488
          70FF948870FF8B8069FF8B8069FF948870FF948870FF8B8069FF9C9077FF8A7E
          68FFB11E76FFFD47CEFFFE36C6FFFE31C3FF7A3D53FF9C9077FF9C9077FF8B80
          69FF8B8069FF786F5AFF786F5AFF8B8069FF8B8069FF786F5AFF9C9077FF9B8F
          76FF6D4C4DFFD81A96FFF323B2FFB22179FF776C59FF9C9077FF948971F29C90
          77FF9C9077FF9C9077FF9C9077FF9C9077FF9C9077FF9C9077FF9C9077FF9C90
          77FF988D74FF766D58FF6B614EFF837762FF9C9077FF938870F1312E26526E66
          54B4716A57BB716A57BB716A57BB716A57BB716A57BB716A57BB716A57BB716A
          57BB716A57BB716A57BB716A57BB716A57BB6E6654B4312E2551000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000606041814120E440D0D0A2D000000000000000000000000000000000000
          0000000000000D0D0A2D14120E44070604170000000000000000000000000000
          0000423C2ED94E4636FF352F25AA000000000000000000000000000000000000
          000000000000352F25AA4E4636FF423B2ED70000000000000000000000000000
          00004E4636FF4E4636FF352F25AA000000000000000000000000000000000000
          000000000000352F25AA4E4636FF4E4636FF0000000000000000000000000000
          0000534A33FF4E4636FF352F25AA000000000000000000000000000000000000
          000000000000352F25AA4E4636FF534A33FF0000000000000000000000000000
          00008A7C11FF484027CD27221A7D000000000000000000000000000000000000
          00000000000027221A7D484027CD8B7D10FF0000000000000000000000000000
          0000A79700FF3832005500000000000000000000000000000000000000000000
          0000000000000000000038320055A79700FF0000000000000000000000000000
          0000A79700FF3832005500000000000000000000000000000000000000000000
          0000000000000000000038320055A79700FF0000000000000000000000000000
          0000A49400FA3B35005A00000000000000000000000000000000000000000000
          000000000000000000003C36005BA29300F80000000000000000000000000000
          0000918200DE534B007E00000000000000000000000000000000000000000000
          00000000000000000000544C00818F8200DB0000000000000000000000000000
          0000625800958F8200DB03030005000000000000000000000000000000000000
          00000000000004040006918300DD605600920000000000000000000000000000
          00001412001FA08F00F4645A0098010100010000000000000000000000000000
          000001010002665C009B9D8F00F21310001D0000000000000000000000000000
          000000000000322D004CA29200F77A6E00BA2D2900450C0B00120C0B00122E29
          00467B6F00BCA19200F62F2C004A000000000000000000000000000000000000
          00000000000000000000211E00327B6F00BCA69600FEA79700FFA79700FFA696
          00FE796F00BB1F1C003000000000000000000000000000000000000000000000
          000000000000000000000000000000000000161400212D2800442D2800441614
          0021000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000001F744558745469746C650050726F74656374446F63756D656E743B53
          656375726974793B9C83A6A10000024349444154785E85924D48555B14C77F5B
          6E92392869144150D0282928C23E2C9ED4E0DD8A24903E081E41EF89686019A9
          0882A3A42F84C785A20641A44254A483060F1B98828845886254043568109196
          713FBAE7ACB51EEC730F071DD41F167B73587BADDFF9AFE500D73330F30CE7EA
          CC14535033CCC0FCA9A846F720288CF535ED3D6866454A4A01CEB0BA9E93D5FC
          4E6DB7A7F695DE2C2DA08A57E7DD4912395C59E97470A17E2B1225FAAFCB0A28
          005D27766044F8C9AF188AF9BB8802B8E5055035007A1FBC2496F9CEBEBB8F73
          47AAE33C577BBC03098589C7D723023105A0BD61BB27F040668847C113981A22
          82CF0F955034F1A084C6B547AF88858B08D6AFADA422A5CCBC98626EFA2D3BEB
          CF0F8622FFA8E8A7C403B1C8E563DBE2F1795C23F2A137D3CFA68D1B68FAFB14
          0F8746D20F87FEEB57D13F6282B2D8C4BE27332404B0AE6A2555158EE9D93734
          1C3DC85F8D1D74773633F86078F7ECC8ED4AE7320507AC6AC94C64332DBBF8FC
          ADE03BC68B93CD65C93D6D65C5FC1C1208A10852546FE0F75C3099BEF9F14069
          8C02C0BFC3B34B0856970B87BECE51DD3280491EC20284392CC8327AB5B50628
          4F01F182D07C784B3C774C617E619EF0B54098C7A62F73FFCE18A7CFD4601A7A
          0AC0A50029E4B2CFCFDE18DD1F195732D0E0676E9176097D779390F75F0AFE31
          2A844132C6E2BDAEF49F4079694D5D12ACB97869F33B821C264277DB1ED01053
          418310C05266A640DEC73239E7F20B3F82F1D12B8DB512081228228A8AB09897
          71A098E2D72AA46F7D88E91C890C280285FF011CB16A96C50C414B0000000049
          454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          6100000012744558745469746C65004C6973743B42756C6C65743B51737F3900
          0001C049444154785EA5933F48234114C6BF150BAD2C8463D35A4A9A58A86061
          9A43B18ACD81078245100B15051B4D79C889C82AA4D042F08EA02ED798C6E01F
          10B433165130F14F2459E18E1095A87137D984EC8E99996365B1C842DE63F73D
          16BE99EFFD66562084A09E68A4C5B79CE805B0081EB3008EC2D3ED12004F0D7D
          8C2D50D175F9C7985BCCBE941094939B207051F1E0F08C37A5280021ECE16E69
          054A7A01B7B103EEA0A86AC675F20939AD5CED0B860036567427B4841A11650C
          7A26F7FB41CC0D22344000FC2DE2975D36DF65088A92663B57D3E6A4A8BD2115
          3FE60E422B7D7B6D0D70A54CB0185F88B16AD224266D40D88B8FC03E99150B22
          157C821899F34880C739C485A90E31FBAC43FA9DB0200E7C9BF0D211D896D43D
          4D0E146A3E87BF7767DC81AEAAC6D5CD23728572B5D72C88913F4167103B47C3
          36884DAD2E06B139F90BF769853BB08E11ACBEBD3C21737FCE1DC86B3E1BC491
          C0296F4C2A342CDB5CCF1732896141A4824F104F7E764940975388453918E816
          33B922E6572F2C885F7D7EAF924E7F9C3F38488100AFCF593CFEBBE20E4A6ADE
          885F3FB09B58AA021560324087E1756710DD435B3688046010E3DBDF512BEAFE
          9DDF01B5CF2020C00AEDFF0000000049454E44AE426082}
      end>
  end
  object qryConsumables: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'C.ID'
      #9',C.Description'
      #9',C.OnHandQty'
      #9',C.ReOrderQty'
      
        #9',CASE WHEN L.ID IS NULL THEN C.OtherLocation ELSE L.Description' +
        ' END AS Location'
      #9',C.Notes'
      'FROM Consumables C'
      #9'LEFT OUTER JOIN Location L ON L.ID = C.LocationID')
    Left = 560
    Top = 160
  end
  object dsConsumables: TDataSource
    DataSet = qryConsumables
    Left = 560
    Top = 208
  end
  object qryLicenses: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'L.ID'
      #9',L.StatusID, S.Description AS Status'
      #9',L.AssetID'
      #9',L.Company'
      #9',L.Product'
      #9',L.ProductKey'
      #9',L.PurchaseDate'
      #9',L.PurchasePrice'
      #9',COALESCE(U1.FullName,L.PurchaseBy) AS PurchaseByName'
      #9',U.FullName AS AssignedTo'
      #9',U.EmployeeStatus AS UserStatus'
      #9',UA.AssignedDate'
      #9',L.Notes'
      #9',L.WebSite'
      #9',PurchaseTerm'
      
        #9',DATEDIFF(mm,GETDATE(),DATEADD(mm, PurchaseTerm, PurchaseDate))' +
        ' AS MonthsUntilRenewal'
      #9',COALESCE(U2.FullName,L.CreatedBy) AS CreatedByName'
      #9',L.CreatedDate'
      'FROM Licenses L'
      #9'INNER JOIN LicenseStatus S ON S.ID = L.LicenseStatusID'
      #9'LEFT OUTER JOIN vUsers U1 ON U1.UserID = L.PurchaseBy'
      #9'LEFT OUTER JOIN vUsers U2 ON U2.UserID = L.CreatedBy'
      #9'LEFT OUTER JOIN EmployeeAssets UA ON UA.AssetID = L.AssetID'
      
        #9'LEFT OUTER JOIN HR.dbo.vEmployeeStatus U ON U.ID = UA.EmployeeI' +
        'D')
    Left = 688
    Top = 160
  end
  object dsLicenses: TDataSource
    DataSet = qryLicenses
    Left = 688
    Top = 216
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 344
    Top = 400
  end
  object dxSpellChecker1: TdxSpellChecker
    AutoCorrectOptions.Active = True
    AutoLoadDictionaries = True
    CheckAsYouTypeOptions.Active = True
    DictionaryItems = <
      item
        DictionaryTypeClassName = 'TdxHunspellDictionary'
        DictionaryType.DictionaryPath = '..\Dictionary\en_US.dic'
        DictionaryType.GrammarPath = '..\Dictionary\en_US.aff'
        DictionaryType.Language = 1033
      end
      item
        DictionaryTypeClassName = 'TdxUserSpellCheckerDictionary'
        DictionaryType.DictionaryPath = '..\Dictionary\User.dic'
      end>
    UseThreadedLoad = True
    Left = 344
    Top = 275
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 228
    Top = 196
  end
end
