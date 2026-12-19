inherited frmPurchasingItems: TfrmPurchasingItems
  Left = 2104
  Top = 53
  Caption = 'Purchasing Items'
  ClientHeight = 593
  ClientWidth = 1035
  Menu = MainMenu1
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 574
    Width = 1035
  end
  object grdItems: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1035
    Height = 533
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 658
    ExplicitHeight = 278
    object tvItems: TcxGridDBTableView
      OnDblClick = tvItemsDblClick
      OnEditing = tvItemsEditing
      DataController.DataSource = dsItems
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'CVID;VendorID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvItemsPartNumber
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvItemsVendor
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPurchasingItems.styOddRow
      OnCustomDrawColumnHeader = tvItemsCustomDrawColumnHeader
      object tvItemsCVID: TcxGridDBColumn
        DataBinding.FieldName = 'CVID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvItemsManufacturerID: TcxGridDBColumn
        Caption = 'Manufacturer ID'
        DataBinding.FieldName = 'ManufacturerID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvItemsMainCategoryID: TcxGridDBColumn
        Caption = 'Main Category ID'
        DataBinding.FieldName = 'MainCategoryID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvItemsSubCategoryID: TcxGridDBColumn
        Caption = 'Sub Category ID'
        DataBinding.FieldName = 'SubCategoryID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvItemsVendorID: TcxGridDBColumn
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        Width = 55
      end
      object tvItemsVendor: TcxGridDBColumn
        Caption = 'Vendor Name'
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvItemsVendorSKU: TcxGridDBColumn
        Caption = 'Vendor SKU'
        DataBinding.FieldName = 'VendorSKU'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvItemsPrice: TcxGridDBColumn
        DataBinding.FieldName = 'Price'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvItemsMainCategory: TcxGridDBColumn
        Caption = 'Main Category'
        DataBinding.FieldName = 'MainCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvItemsSubCategory: TcxGridDBColumn
        Caption = 'Sub Category'
        DataBinding.FieldName = 'SubCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvItemsPCTStockItem: TcxGridDBColumn
        Caption = 'PCT Stock Item'
        DataBinding.FieldName = 'PCTStockItem'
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
      object tvItemsManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvItemsPartName: TcxGridDBColumn
        Caption = 'Part Name'
        DataBinding.FieldName = 'PartName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvItemsPartNumber: TcxGridDBColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'PartNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvItemsPartDescription: TcxGridDBColumn
        Caption = 'Part Description'
        DataBinding.FieldName = 'PartDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvItemsUOM: TcxGridDBColumn
        DataBinding.FieldName = 'UOM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvItemsVendorItemDescription: TcxGridDBColumn
        Caption = 'Vendor Item Description'
        DataBinding.FieldName = 'VendorItemDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvItemsExpirationDate: TcxGridDBColumn
        Caption = 'Price Expiration Date'
        DataBinding.FieldName = 'ExpirationDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvItemsPriceExpired: TcxGridDBColumn
        Caption = 'Price Expired'
        DataBinding.FieldName = 'PriceExpired'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvItems: TcxGridLevel
      GridView = tvItems
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1035
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 658
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmPurchasingItems.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdItems
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdItems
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
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdItems
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdItems
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 297
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
    end
    object cxButton1: TcxButton
      Left = 864
      Top = 8
      Width = 137
      Height = 25
      Caption = 'Add Items to MTO'
      TabOrder = 1
      Visible = False
      OnClick = cxButton1Click
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 548
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 585
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 511
    Top = 8
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 622
    Top = 8
  end
  object dsItems: TDataSource
    DataSet = qryItems
    Left = 112
    Top = 352
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 474
    Top = 8
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 659
    Top = 8
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdItems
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
      ReportDocument.CreationDate = 45287.601956111110000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 437
    Top = 8
  end
  object qryItems: TFDQuery
    Connection = dmPurchasingItems.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT I.CVID'
      #9',I.ManufacturerID'
      #9',I.MainCategoryID'
      #9',I.SubCategoryID'
      #9',I.PartNumber'
      #9',I.PartName'
      #9',I.PartDescription'
      #9',I.UOM'
      #9',I.PCTStockItem'
      #9',M.Description AS Manufacturer'
      #9',I.TopCategory AS MainCategory'
      #9',I.SubCategory AS SubCategory'
      #9',VI.ItemSKU AS VendorSKU'
      #9',VI.Description AS VendorItemDescription'
      #9',VI.VendorID'
      #9',V.CompanyName AS Vendor'
      #9',VIP.Price'
      #9',VIP.ExpirationDate'
      #9',CASE '
      #9#9'WHEN VIP.ExpirationDate IS NULL THEN NULL'
      
        #9#9'WHEN CAST(VIP.ExpirationDate AS DATE) < CAST(GETDATE() AS DATE' +
        ') THEN '#39'Yes'#39' ELSE '#39'No'#39' '
      #9' END AS PriceExpired '
      'FROM MTOItems I'
      
        #9'LEFT OUTER JOIN MTOItemsManufacturers M ON M.ID = I.Manufacture' +
        'rID'
      
        #9'--LEFT OUTER JOIN MTOItemMainCategories MC ON MC.ID = I.MainCat' +
        'egoryID'
      
        #9'--LEFT OUTER JOIN MTOItemSubCategories SC ON SC.MainCategoryID ' +
        '= I.MainCategoryID AND SC.SubCategoryID = I.SubCategoryID'
      #9'LEFT OUTER JOIN MTOVendorItems VI ON VI.CVID = I.CVID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = VI.VendorID'
      
        #9'LEFT OUTER JOIN MTOVendorItemPrices VIP ON VIP.CVID = I.CVID AN' +
        'D VIP.VendorID = VI.VendorID'
      '')
    Left = 112
    Top = 296
  end
  object MainMenu1: TMainMenu
    Left = 400
    Top = 8
    object Modules1: TMenuItem
      Caption = 'Modules'
      object MainCategories1: TMenuItem
        Caption = 'Main Categories'
        Visible = False
        OnClick = MainCategories1Click
      end
      object SubCategories1: TMenuItem
        Caption = 'Sub Categories'
        Visible = False
        OnClick = SubCategories1Click
      end
      object Manufacturers1: TMenuItem
        Caption = 'Manufacturers'
        OnClick = Manufacturers1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object ImportfromCV1: TMenuItem
        Caption = 'Import from CV'
        OnClick = ImportfromCV1Click
      end
      object ExporttoCV1: TMenuItem
        Caption = 'Export to CV'
        OnClick = ExporttoCV1Click
      end
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdItems
    PopupMenus = <>
    Left = 696
    Top = 8
  end
end
