inherited frmApplianceCatalog: TfrmApplianceCatalog
  Left = 2104
  Top = 53
  Caption = 'Appliance Catalog'
  ClientHeight = 823
  ClientWidth = 1646
  Menu = MainMenu1
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1664
  ExplicitHeight = 884
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 804
    Width = 1646
    ExplicitTop = 804
    ExplicitWidth = 1646
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1646
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmApplianceCatalog.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApplianceCatalog
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApplianceCatalog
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
      object btnCollapse: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApplianceCatalog
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApplianceCatalog
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 297
        Top = 0
        Hint = 'Create a New Permit P F L'
        Caption = 'New Reason'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewClick
      end
    end
    object btnImportModels: TButton
      Left = 392
      Top = 8
      Width = 155
      Height = 25
      Caption = 'Import Models/Pricing'
      TabOrder = 1
      OnClick = btnImportModelsClick
    end
    object btnImportAccessories: TButton
      Left = 624
      Top = 8
      Width = 155
      Height = 25
      Caption = 'Import Model Accessories'
      TabOrder = 2
      OnClick = btnImportAccessoriesClick
    end
  end
  object grdApplianceCatalog: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1646
    Height = 763
    Align = alClient
    TabOrder = 2
    object tvApplianceCatalog: TcxGridDBTableView
      OnDblClick = tvApplianceCatalogDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvApplianceCatalogEditing
      DataController.DataSource = dsCatalog
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvApplianceCatalogCompanyName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvApplianceCatalogCompanyName
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmApplianceCatalog.styOddRow
      OnCustomDrawColumnHeader = tvApplianceCatalogCustomDrawColumnHeader
      object tvApplianceCatalogID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApplianceCatalogVendorID: TcxGridDBColumn
        DataBinding.FieldName = 'VendorID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApplianceCatalogBrandID: TcxGridDBColumn
        DataBinding.FieldName = 'BrandID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApplianceCatalogTypeID: TcxGridDBColumn
        DataBinding.FieldName = 'TypeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApplianceCatalogCostID: TcxGridDBColumn
        Caption = 'Cost ID'
        DataBinding.FieldName = 'CostID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApplianceCatalogCompanyName: TcxGridDBColumn
        Caption = 'Vendor'
        DataBinding.FieldName = 'CompanyName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvApplianceCatalogBrand: TcxGridDBColumn
        DataBinding.FieldName = 'Brand'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvApplianceCatalogModel: TcxGridDBColumn
        Caption = 'Model#'
        DataBinding.FieldName = 'Model'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvApplianceCatalogApplianceType: TcxGridDBColumn
        Caption = 'Appliance Type'
        DataBinding.FieldName = 'ApplianceType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvApplianceCatalogSize: TcxGridDBColumn
        DataBinding.FieldName = 'Size'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvApplianceCatalogDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvApplianceCatalogUMRP: TcxGridDBColumn
        DataBinding.FieldName = 'UMRP'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvApplianceCatalogPrecisionCost: TcxGridDBColumn
        Caption = 'Dealer Cost'
        DataBinding.FieldName = 'DealerCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvApplianceCatalogInstall: TcxGridDBColumn
        DataBinding.FieldName = 'Install'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvApplianceCatalogDelivery: TcxGridDBColumn
        DataBinding.FieldName = 'Delivery'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvApplianceCatalogFreight: TcxGridDBColumn
        DataBinding.FieldName = 'Freight'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvApplianceCatalogCostStart: TcxGridDBColumn
        Caption = 'Cost Start Date'
        DataBinding.FieldName = 'CostStart'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvApplianceCatalogCostEnd: TcxGridDBColumn
        Caption = 'Cost Expiration Date'
        DataBinding.FieldName = 'CostEnd'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvApplianceCatalogAccessoryCount: TcxGridDBColumn
        Caption = '# of Accessories'
        DataBinding.FieldName = 'AccessoryCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvApplianceCatalogModelCount: TcxGridDBColumn
        Caption = '# of Models'
        DataBinding.FieldName = 'ModelCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvApplianceCatalogWebSite: TcxGridDBColumn
        DataBinding.FieldName = 'WebSite'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvApplianceCatalogLoggedBy: TcxGridDBColumn
        DataBinding.FieldName = 'LoggedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApplianceCatalogLoggedDate: TcxGridDBColumn
        DataBinding.FieldName = 'LoggedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
    end
    object lvApplianceCatalog: TcxGridLevel
      GridView = tvApplianceCatalog
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 754
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 791
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 718
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 827
    Top = 4
  end
  object dsCatalog: TDataSource
    DataSet = qryCatalog
    Left = 136
    Top = 232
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
    Left = 864
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdApplianceCatalog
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
      ReportDocument.CreationDate = 45096.638757453700000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryCatalog: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'A.ID'
      #9',A.Model'
      #9',A.VendorID'
      #9',A.BrandID'
      #9',A.TypeID'
      #9',A.Size'
      #9',A.Description'
      #9',A.WebSite'
      #9',A.LoggedBy'
      #9',A.LoggedDate'
      #9',B.Brand'
      #9',T.ApplianceType'
      #9',C.ID AS CostID'
      #9',C.UMRP'
      #9',C.PrecisionCost'
      #9',C.DealerCost'
      #9',C.CostStart'
      #9',C.CostEnd'
      #9',C.Freight'
      #9',C.Delivery'
      #9',C.Install'
      #9',V.CompanyName'
      
        #9',(SELECT COUNT(*) FROM ApplianceModelAccessory WHERE Model = A.' +
        'Model) AS AccessoryCount'
      
        #9',(SELECT COUNT(*) FROM ApplianceModelAccessory WHERE Accessory ' +
        '= A.Model) AS ModelCount'
      'FROM ApplianceCatalog A'
      #9'LEFT OUTER JOIN ApplianceCatalogBrand B ON B.ID = A.BrandID'
      #9'LEFT OUTER JOIN ApplianceCatalogType T ON T.ID = A.TypeID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = A.VendorID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ID'
      #9#9'  ,ApplianceCatalogID'
      #9#9'  ,UMRP'
      #9#9'  ,PrecisionCost'
      #9#9'  ,DealerCost'
      #9#9'  ,Freight'
      #9#9'  ,Delivery'
      #9#9'  ,Install'
      #9#9'  ,CostStart'
      #9#9'  ,CostEnd'
      #9#9'FROM ApplianceCatalogCost AS CL1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM ApplianceCatalogCost AS CL2'
      #9#9#9#9#9'WHERE (CL1.ApplianceCatalogID = ApplianceCatalogID)'
      #9#9#9#9#9'GROUP BY ApplianceCatalogID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS C ON C.ApplianceCatalogID = A.ID'
      '')
    Left = 136
    Top = 176
  end
  object MainMenu1: TMainMenu
    Left = 104
    Top = 360
    object Modules1: TMenuItem
      Caption = 'Modules'
      object ApplianceBrand1: TMenuItem
        Caption = 'Appliance Catalog Brand'
        OnClick = ApplianceBrand1Click
      end
      object ApplianceType1: TMenuItem
        Caption = 'Appliance Catalog Type'
        OnClick = ApplianceType1Click
      end
      object ApplianceBrand2: TMenuItem
        Caption = 'Vendor'
        OnClick = ApplianceBrand2Click
      end
      object VendorInstallCost1: TMenuItem
        Caption = 'Vendor Install Cost'
        OnClick = VendorInstallCost1Click
      end
    end
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 898
    Top = 3
  end
end
