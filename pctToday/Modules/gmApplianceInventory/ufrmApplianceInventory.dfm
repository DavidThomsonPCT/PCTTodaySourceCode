inherited frmApplianceInventory: TfrmApplianceInventory
  Left = 2104
  Top = 53
  Caption = 'Appliance Inventory'
  ClientHeight = 713
  ClientWidth = 1423
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitLeft = -313
  ExplicitWidth = 1441
  ExplicitHeight = 754
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 694
    Width = 1423
    ExplicitTop = 694
    ExplicitWidth = 1423
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1423
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 258
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmApplianceInventory.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApplianceInventory
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApplianceInventory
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
      object btnExporttoExcel: TToolButton
        Left = 211
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExporttoExcelClick
      end
    end
    object btnPickUpForm: TButton
      Left = 336
      Top = 9
      Width = 105
      Height = 25
      Caption = 'Pick-Up Form'
      TabOrder = 1
      OnClick = btnPickUpFormClick
    end
  end
  object grdApplianceInventory: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1423
    Height = 653
    Align = alClient
    TabOrder = 2
    object tvApplianceInventory: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvApplianceInventoryEditing
      DataController.DataSource = dsItems
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvApplianceInventoryJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvApplianceInventoryOrderQuantity
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvApplianceInventoryJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvApplianceInventoryOrderQuantity
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmApplianceInventory.styOddRow
      OnCustomDrawColumnHeader = tvApplianceInventoryCustomDrawColumnHeader
      object tvApplianceInventoryID: TcxGridDBColumn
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
      object tvApplianceInventoryPO_Num: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PO_Num'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApplianceInventoryVendorID: TcxGridDBColumn
        Caption = 'Vendor ID'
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
      object tvApplianceInventoryVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvApplianceInventoryJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApplianceInventoryPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvApplianceInventoryJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvApplianceInventoryRoom: TcxGridDBColumn
        DataBinding.FieldName = 'Room'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvApplianceInventoryBrand: TcxGridDBColumn
        DataBinding.FieldName = 'Brand'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvApplianceInventoryModelNumber: TcxGridDBColumn
        Caption = 'Model Number'
        DataBinding.FieldName = 'ModelNumber'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvApplianceInventoryPartDescription: TcxGridDBColumn
        Caption = 'Part Description'
        DataBinding.FieldName = 'PartDescription'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvApplianceInventoryPOPrice: TcxGridDBColumn
        Caption = 'PO Price'
        DataBinding.FieldName = 'POPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvApplianceInventoryOrderQuantity: TcxGridDBColumn
        Caption = 'Order Quantity'
        DataBinding.FieldName = 'OrderQuantity'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvApplianceInventoryCatalogDealerCost: TcxGridDBColumn
        Caption = 'Catalog Dealer Cost'
        DataBinding.FieldName = 'CatalogDealerCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvApplianceInventoryMaterialDeliveryDate: TcxGridDBColumn
        Caption = 'Job Schedule Material Delivery'
        DataBinding.FieldName = 'MaterialDeliveryDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvApplianceInventoryExtPrice: TcxGridDBColumn
        Caption = 'Ext. Price'
        DataBinding.FieldName = 'ExtPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvApplianceInventoryOrderDate: TcxGridDBColumn
        Caption = 'Order Date'
        DataBinding.FieldName = 'OrderDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvApplianceInventoryOrderBy: TcxGridDBColumn
        Caption = 'Order By'
        DataBinding.FieldName = 'OrderBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApplianceInventoryInstallPrice: TcxGridDBColumn
        Caption = 'Install Price'
        DataBinding.FieldName = 'InstallPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvApplianceInventoryFreightPrice: TcxGridDBColumn
        Caption = 'Freight Price'
        DataBinding.FieldName = 'FreightPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvApplianceInventoryLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvApplianceInventoryLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApplianceInventoryAvailableFromFactory: TcxGridDBColumn
        Caption = 'Available From Factory'
        DataBinding.FieldName = 'AvailableFromFactory'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvApplianceInventoryScheduledDelivery: TcxGridDBColumn
        Caption = 'Scheduled Delivery'
        DataBinding.FieldName = 'ScheduledDelivery'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvApplianceInventoryDeliveryDate: TcxGridDBColumn
        Caption = 'Delivery Date'
        DataBinding.FieldName = 'DeliveryDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvApplianceInventoryScanInBy: TcxGridDBColumn
        Caption = 'Scan In By'
        DataBinding.FieldName = 'ScanInBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApplianceInventoryScanInDate: TcxGridDBColumn
        Caption = 'Scan In Date'
        DataBinding.FieldName = 'ScanInDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvApplianceInventoryLocationIn: TcxGridDBColumn
        Caption = 'Location In'
        DataBinding.FieldName = 'LocationIn'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvApplianceInventoryScanOutBy: TcxGridDBColumn
        Caption = 'Scan Out By'
        DataBinding.FieldName = 'ScanOutBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApplianceInventoryScanOutDate: TcxGridDBColumn
        Caption = 'Scan Out Date'
        DataBinding.FieldName = 'ScanOutDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvApplianceInventoryLocationOut: TcxGridDBColumn
        Caption = 'Location Out'
        DataBinding.FieldName = 'LocationOut'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvApplianceInventoryDaysInOut: TcxGridDBColumn
        Caption = 'Days Between In / Out'
        DataBinding.FieldName = 'DaysInOut'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvApplianceInventory: TcxGridLevel
      GridView = tvApplianceInventory
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 634
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 671
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 598
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 707
    Top = 4
  end
  object dsItems: TDataSource
    DataSet = qryItems
    Left = 208
    Top = 224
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
    Left = 744
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdApplianceInventory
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
      ReportDocument.CreationDate = 45547.518585219910000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryItems: TFDQuery
    Connection = dmApplianceInventory.conMPCS
    SQL.Strings = (
      'SELECT'
      #9' D.ID'
      #9',D.PO_Num'
      #9',D.VendorID'
      #9',D.ModelNumber'
      #9',D.POPrice'
      #9',D.OrderQuantity'
      #9',ISNULL(D.POPrice,0) * ISNULL(D.OrderQuantity,0) AS ExtPrice'
      #9',D.OrderDate'
      #9',D.OrderBy'
      #9',D.InstallPrice'
      #9',D.FreightPrice'
      #9',D.Brand'
      #9',D.Room'
      #9',D.LoginDate'
      #9',D.LoginBy'
      #9',D.PartDescription'
      #9',D.AvailableFromFactory'
      #9',D.ScheduledDelivery'
      #9',D.DeliveryDate'
      #9',D.ScanInBy'
      #9',D.ScanInDate'
      #9',D.LocationIn'
      #9',D.ScanOutBy'
      #9',D.ScanOutDate'
      #9',D.LocationOut'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',V.CompanyName AS Vendor'
      #9',DC.DealerCost * D.OrderQuantity AS CatalogDealerCost'
      #9',JS.MaterialDeliveryDate'
      
        ' '#9',(SELECT COUNT(ID) AS DaysInOut FROM Calendar WHERE OfficeWork' +
        'days = '#39'WorkDay'#39' AND CalendarDays BETWEEN D.ScanInDate AND ISNUL' +
        'L(ScanOutDate, GETDATE())) AS DaysInOut'
      'FROM _MTO_PurchaseOrders_Items D'
      #9'INNER JOIN _MTO_PurchaseOrders H ON H.PO_Num = D.PO_Num'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part, Job_Name FROM PCJobData) J' +
        'D ON JD.ID = H.JobID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = D.VendorID'
      
        #9'LEFT OUTER JOIN ProductJobSchedule JS ON JS.JobID = H.JobID AND' +
        ' JS.ProductLineID = 2'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT CLG.DealerCost ,AC.Model'
      #9#9' FROM dbo.ApplianceCatalogCost AS CLG'
      
        #9#9#9'INNER JOIN ApplianceCatalog AC ON AC.ID = CLG.ApplianceCatalo' +
        'gID'
      #9#9' WHERE (CLG.ID IN'
      #9#9#9#9'(SELECT MAX(CL2.ID) AS MaxID'
      #9#9#9#9'FROM dbo.ApplianceCatalogCost AS CL2'
      
        #9#9#9#9#9'INNER JOIN ApplianceCatalog AC2 ON AC2.ID = CL2.ApplianceCa' +
        'talogID'
      #9#9#9#9'WHERE (CLG.ApplianceCatalogID = ApplianceCatalogID)'
      
        #9#9#9#9'GROUP BY ApplianceCatalogID))) AS DC ON DC.Model = D.ModelNu' +
        'mber'
      'WHERE H.ProductLineID = 2'
      '')
    Left = 208
    Top = 168
  end
  object SaveDialog1: TSaveDialog
    Left = 320
    Top = 256
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdApplianceInventory
    PopupMenus = <>
    Left = 824
    Top = 488
  end
end
