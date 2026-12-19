inherited frmCabinetPurchaseOrders: TfrmCabinetPurchaseOrders
  Left = 2104
  Top = 53
  Caption = 'Cabinets Purchase Orders'
  ClientHeight = 798
  ClientWidth = 1343
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1361
  ExplicitHeight = 839
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 779
    Width = 1343
    ExplicitTop = 779
    ExplicitWidth = 1343
  end
  object grdPurchaseOrders: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1343
    Height = 738
    Align = alClient
    TabOrder = 1
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdPurchaseOrdersActiveTabChanged
    object tvPurchaseOrders: TcxGridDBTableView
      OnDblClick = tvPurchaseOrdersDblClick
      OnMouseDown = tvPurchaseOrdersMouseDown
      OnEditing = tvPurchaseOrdersEditing
      DataController.DataSource = dsPOs
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'HeaderID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPurchaseOrdersJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPurchaseOrdersPOCost
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPurchaseOrdersJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPurchaseOrdersPOCost
        end>
      DataController.OnCompare = tvPurchaseOrdersDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCabinetPurchaseOrders.styOddRow
      OnCustomDrawColumnHeader = tvPurchaseOrdersCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvPurchaseOrdersCustomDrawGroupCell
      object tvPurchaseOrdersHeaderID: TcxGridDBColumn
        Caption = 'Header ID'
        DataBinding.FieldName = 'HeaderID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPurchaseOrdersPOStage: TcxGridDBColumn
        Caption = 'PO Stage'
        DataBinding.FieldName = 'POStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPurchaseOrdersJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPurchaseOrdersPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPurchaseOrdersContractorID: TcxGridDBColumn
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
      object tvPurchaseOrdersContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPurchaseOrdersJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPurchaseOrdersPONumber: TcxGridDBColumn
        Caption = 'PO #'
        DataBinding.FieldName = 'PONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPurchaseOrdersVendorID: TcxGridDBColumn
        Caption = 'Vendor ID'
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPurchaseOrdersVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPurchaseOrdersCabinetJobStage: TcxGridDBColumn
        Caption = 'Job Stage'
        DataBinding.FieldName = 'CabinetJobStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPurchaseOrdersMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPurchaseOrdersSentDate: TcxGridDBColumn
        Caption = 'Ordered Date'
        DataBinding.FieldName = 'SentDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPurchaseOrdersPORequestedDeliveryDate: TcxGridDBColumn
        Caption = 'PO Requested Delivery Date'
        DataBinding.FieldName = 'PORequestedDeliveryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPurchaseOrdersDaysBetweenDelvStart: TcxGridDBColumn
        Caption = 'Days Between Delivery / Mfg Start'
        DataBinding.FieldName = 'DaysBetweenDelvStart'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvPurchaseOrdersPOCost: TcxGridDBColumn
        Caption = 'PO Cost (incl. Freight)'
        DataBinding.FieldName = 'POCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
    end
    object tvToOrder: TcxGridDBTableView
      OnEditing = tvToOrderEditing
      DataController.DataSource = dsToOrder
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvToOrderJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvToOrderPOCost
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvToOrderJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvToOrderPOCost
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCabinetPurchaseOrders.styOddRow
      OnCustomDrawColumnHeader = tvPurchaseOrdersCustomDrawColumnHeader
      object tvToOrderHeaderID: TcxGridDBColumn
        Caption = 'Header ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvToOrderPOStage: TcxGridDBColumn
        Caption = 'PO Stage'
        DataBinding.FieldName = 'POStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvToOrderJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvToOrderPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvToOrderContractorID: TcxGridDBColumn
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
      object tvToOrderContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvToOrderJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvToOrderPONumber: TcxGridDBColumn
        Caption = 'PO #'
        DataBinding.FieldName = 'PONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvToOrderVendorID: TcxGridDBColumn
        Caption = 'Vendor ID'
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvToOrderVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvToOrderCabinetJobStage: TcxGridDBColumn
        Caption = 'Job Stage'
        DataBinding.FieldName = 'CabinetJobStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvToOrderMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvToOrderSentDate: TcxGridDBColumn
        Caption = 'Ordered Date'
        DataBinding.FieldName = 'SentDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvToOrderPORequestedDeliveryDate: TcxGridDBColumn
        Caption = 'PO Requested Delivery Date'
        DataBinding.FieldName = 'PORequestedDeliveryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvToOrderDaysBetweenDelvStart: TcxGridDBColumn
        Caption = 'Days Between Delivery / Mfg Start'
        DataBinding.FieldName = 'DaysBetweenDelvStart'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvToOrderPOCost: TcxGridDBColumn
        Caption = 'PO Cost (incl. Freight)'
        DataBinding.FieldName = 'POCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvToOrderOrderThis: TcxGridDBColumn
        Caption = 'Select'
        DataBinding.FieldName = 'OrderThis'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 54
      end
    end
    object tvPOSchedule: TcxGridDBTableView
      OnEditing = tvPurchaseOrdersEditing
      DataController.DataSource = dsSchedule
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'HeaderID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPOScheduleVendor
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvPOScheduleTotalAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvPOScheduleTotalQty
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPOScheduleVendor
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPOScheduleTotalAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvPOScheduleTotalQty
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCabinetPurchaseOrders.styOddRow
      OnCustomDrawColumnHeader = tvPurchaseOrdersCustomDrawColumnHeader
      object tvPOScheduleVendorID: TcxGridDBColumn
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOScheduleHeaderID: TcxGridDBColumn
        DataBinding.FieldName = 'HeaderID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOScheduleVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvPOScheduleMfgStartWeek: TcxGridDBColumn
        Caption = 'Mfg Start Week'
        DataBinding.FieldName = 'MfgStartWeek'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Visible = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPOSchedulePONumber: TcxGridDBColumn
        Caption = 'PO #'
        DataBinding.FieldName = 'PONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPOScheduleConfirmedDate: TcxGridDBColumn
        Caption = 'Order Confirmed Date'
        DataBinding.FieldName = 'ConfirmedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPOScheduleMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPOScheduleExpectedReceivedDate: TcxGridDBColumn
        Caption = 'Material Expected'
        DataBinding.FieldName = 'ExpectedReceivedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPOScheduleExpectedReceivedDateStylesGetContentStyle
        Width = 80
      end
      object tvPOScheduleTotalQty: TcxGridDBColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPOScheduleTotalAmount: TcxGridDBColumn
        Caption = 'Total Amount'
        DataBinding.FieldName = 'TotalAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
    end
    object lvPurchaseOrders: TcxGridLevel
      Caption = 'PO Stages'
      GridView = tvPurchaseOrders
    end
    object lvToOrder: TcxGridLevel
      Caption = 'POs to Order'
      GridView = tvToOrder
    end
    object lvPOSchedule: TcxGridLevel
      Caption = 'PO Schedule'
      GridView = tvPOSchedule
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1343
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmCabinetPurchaseOrders.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPurchaseOrders
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPurchaseOrders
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
        GridLink = grdPurchaseOrders
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPurchaseOrders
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
    object btnOrderPO: TcxButton
      Left = 424
      Top = 9
      Width = 100
      Height = 25
      Caption = 'Order POs'
      Enabled = False
      TabOrder = 1
      OnClick = btnOrderPOClick
    end
    object btnSchedule: TcxButton
      Left = 600
      Top = 9
      Width = 193
      Height = 25
      Caption = 'Send Vendor Schedule Update'
      Enabled = False
      TabOrder = 2
      OnClick = btnScheduleClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 890
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 927
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 854
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 963
    Top = 4
  end
  object dsPOs: TDataSource
    DataSet = qryPOs
    Left = 112
    Top = 352
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 184
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 1000
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdPurchaseOrders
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
    Left = 184
    Top = 200
  end
  object qryPOs: TFDQuery
    Connection = dmCabinetPurchaseOrders.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT H.ID AS HeaderID'
      #9',S.Stage AS POStage'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ContractorID'
      #9',C.Name AS Contractor'
      #9',JD.Job_Name'
      #9',H.PONumber'
      #9',H.VendorID'
      #9',V.CompanyName AS Vendor'
      #9',CS.CabinetJobStage'
      #9',JD.Mfg_Start'
      #9',H.SentDate'
      #9',H.ExpectedReceivedDate AS PORequestedDeliveryDate'
      
        #9',DATEDIFF(dd,H.ExpectedReceivedDate, JD.Mfg_Start) AS DaysBetwe' +
        'enDelvStart'
      
        #9',ISNULL(H.FreightCost,0) + (SELECT SUM(ExtCost) FROM POItems WH' +
        'ERE POHeaderID = H.ID) AS POCost'
      'FROM POHeaders H'
      #9'INNER JOIN vPOStage S ON S.POHeaderID = H.ID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = H.VendorID'
      #9'INNER JOIN PCJobData JD ON JD.ID = H.JobID'
      #9'INNER JOIN vCabinetStagewithIdx CS ON CS.ID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      '')
    Left = 112
    Top = 296
  end
  object pmPeriod: TPopupMenu
    Left = 432
    Top = 218
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      OnClick = GroupByDayMeetClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
      OnClick = GroupByWeekMeetClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
      OnClick = GroupByMonthMeetClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
      OnClick = GroupByQuarterMeetClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
      OnClick = GroupYearMeetClick
    end
    object MenuItem1: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object imgSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 14156272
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
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdPurchaseOrders
    PopupMenus = <>
    Left = 400
    Top = 217
  end
  object datToOrder: TFDQuery
    CachedUpdates = True
    Connection = dmCabinetPurchaseOrders.conMPCS
    SQL.Strings = (
      'SELECT H.ID'
      #9',S.Stage AS POStage'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ContractorID'
      #9',C.Name AS Contractor'
      #9',JD.Job_Name'
      #9',H.PONumber'
      #9',H.VendorID'
      #9',V.CompanyName AS Vendor'
      #9',CS.CabinetJobStage'
      #9',JD.Mfg_Start'
      #9',H.SentDate'
      #9',H.SentBy'
      #9',H.ExpectedReceivedDate AS PORequestedDeliveryDate'
      
        #9',DATEDIFF(dd,H.ExpectedReceivedDate, JD.Mfg_Start) AS DaysBetwe' +
        'enDelvStart'
      
        #9',ISNULL(H.FreightCost,0) + (SELECT SUM(ExtCost) FROM POItems WH' +
        'ERE POHeaderID = H.ID) AS POCost'
      'FROM POHeaders H'
      #9'INNER JOIN vPOStage S ON S.POHeaderID = H.ID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = H.VendorID'
      #9'INNER JOIN PCJobData JD ON JD.ID = H.JobID'
      #9'INNER JOIN vCabinetStagewithIdx CS ON CS.ID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE S.Stage = '#39'2 - PO Requested'#39
      '')
    Left = 168
    Top = 296
    object datToOrderID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datToOrderPOStage: TStringField
      FieldName = 'POStage'
      Origin = 'POStage'
      ReadOnly = True
      Size = 21
    end
    object datToOrderJobNum: TFloatField
      FieldName = 'JobNum'
      Origin = 'JobNum'
      Required = True
    end
    object datToOrderPart: TWideStringField
      FieldName = 'Part'
      Origin = 'Part'
      Required = True
      Size = 10
    end
    object datToOrderContractorID: TIntegerField
      FieldName = 'ContractorID'
      Origin = 'ContractorID'
    end
    object datToOrderContractor: TWideStringField
      FieldName = 'Contractor'
      Origin = 'Contractor'
      Size = 50
    end
    object datToOrderJob_Name: TWideStringField
      FieldName = 'Job_Name'
      Origin = 'Job_Name'
      Size = 125
    end
    object datToOrderPONumber: TStringField
      FieldName = 'PONumber'
      Origin = 'PONumber'
      ReadOnly = True
      Size = 25
    end
    object datToOrderVendorID: TIntegerField
      FieldName = 'VendorID'
      Origin = 'VendorID'
      Required = True
    end
    object datToOrderVendor: TStringField
      FieldName = 'Vendor'
      Origin = 'Vendor'
      Size = 100
    end
    object datToOrderCabinetJobStage: TStringField
      FieldName = 'CabinetJobStage'
      Origin = 'CabinetJobStage'
      ReadOnly = True
      Size = 22
    end
    object datToOrderMfg_Start: TSQLTimeStampField
      FieldName = 'Mfg_Start'
      Origin = 'Mfg_Start'
    end
    object datToOrderPORequestedDeliveryDate: TSQLTimeStampField
      FieldName = 'PORequestedDeliveryDate'
      Origin = 'PORequestedDeliveryDate'
    end
    object datToOrderSentDate: TSQLTimeStampField
      FieldName = 'SentDate'
      Origin = 'SentDate'
    end
    object datToOrderSentBy: TStringField
      FieldName = 'SentBy'
      Origin = 'SentBy'
      Size = 50
    end
    object datToOrderDaysBetweenDelvStart: TIntegerField
      FieldName = 'DaysBetweenDelvStart'
      Origin = 'DaysBetweenDelvStart'
      ReadOnly = True
    end
    object datToOrderPOCost: TFMTBCDField
      FieldName = 'POCost'
      Origin = 'POCost'
      ReadOnly = True
      Precision = 38
      Size = 6
    end
    object datToOrderOrderThis: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'OrderThis'
    end
  end
  object dsToOrder: TDataSource
    DataSet = datToOrder
    Left = 168
    Top = 352
  end
  object frxDBToOrder: TfrxDBDataset
    UserName = 'frxDBToOrder'
    CloseDataSource = False
    DataSet = qryToOrderReport
    BCDToCurrency = False
    DataSetOptions = []
    Left = 872
    Top = 352
  end
  object frxToOrder: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection, pbWatermarks]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 46248.365531944400000000
    ReportOptions.LastChange = 46254.398492592590000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 800
    Top = 352
    Datasets = <
      item
        DataSet = frxDBToOrder
        DataSetName = 'frxDBToOrder'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 170.078856520000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Picture1: TfrxPictureView
          AllowVectorExport = True
          Left = -18.897649950000000000
          Width = 270.000000000000000000
          Height = 89.000000000000000000
          AutoSize = True
          Frame.Typ = []
          Picture.Data = {
            0954506E67496D61676589504E470D0A1A0A0000000D494844520000010E0000
            00590806000000CF4DCA5E00000006624B474400FF00FF00FFA0BDA79300001C
            F04944415478DAED5D099814C5D9AEEA995916170F044F76A77B6607C1E01925
            DE114D3C82E2413C12154DBC8D51A324D1A82891F883241E31C6A8F1C02B1A3C
            42C4C46812C5FB249E88C81C3DB3808278846BAFE9AEFFAD995932D3DB5775CF
            EE3E68BDCF03DB535D555DF555D55BD7575F512221212121083AD009909090D8
            F020894342424218923824242484218943424242189238242424842189434242
            4218923824242484218943424242189238242424842189434242421892382424
            2484218943424242189238242424842189434242421892382424248421894342
            4242189238242424842189434242421892382424248421894342424218923824
            24248421894342424218034E1C49551D4F99D2ECD73FA3E64A24FA6316892CC8
            66B3FFF51B4E55D56DA24C992090B40E46E8328575E7D26D6D9920F952983224
            AC7C4C932ECC2EC9BE1B24ACA6698DD4A4FB4514B6AFC9E80885985B31421A51
            ECABF037AF30FA525161FFD275FD0BBF713637370F6E5462357264C4C8640A85
            F922694B24123B2B06DB9F51BA134F17A174100A770561EC1353211F2A86F194
            A8DC539A760831E9A6EB6547CD35D97CFEEF41653F8E90E8124DDB178F0770F9
            11CAB6A48C0DA684A793AC40FD581865C5C717B5B52D0BFA8DB21CC81ED56E66
            84BC92CBE5DE118D0B75EE045A55E7D0563E45FE1F099A36370C3871B4C6B57F
            2015870408DA0DD13C4B29BD29ADEB8F115E7F5D303291F8A669B267032633CF
            18F993D210BD3E9D4E7FE22B5FAAC62B7D32AC7CF0DDE9D9827EA9489891AABA
            BD49E954488437F0C11EDEBBD010E61A0AB90C95759157DCDB35378F3022D125
            B58924B7660AFAD93E92465B35ED4CF8BF00CFDBFBF09F6194DCD4552CDEBA64
            C992762FCF90F902FCF95A95533693D75B4564B73E8F4A740AEAE571F839D4C3
            3BF883BC01829E992EE41E211EF5D08A645CBB985232C3E2BCC2A0646710FAC7
            227121FF3AFEA8EB854DC8DBE9BCBE8B68FEFD6043268E6A3CDDCDCC630A85C2
            E74E1E4212470FBEA08C9E8C0A32D7335F03401CA9546A13B3DBB88E12F603FC
            8C087E0A444CAFCAE473D3F16C38790A4A1CF1787C688CD2D9F8C6B703886119
            EAC8E48CAE3FE8E6292C718CC308A34D55AF441A2FC2CF8D44134919790DFF9D
            9DCEE7DFF41BC68138B84C9F844CC7E3C9F41B97248E6078B3D328EEE3D433D5
            8938384C90C7F1208F875DF3D5CFC43152D3F6301941C324F1909F7C02BDDD44
            F4761D762F8310072734D65D7C068F5F0F95324A6EDC6CD8B09FCE9F3FBFDBEE
            7518E2C094612BC5648FE271EF90F2EB443ACF02C9DDEDC7B323719052D95F82
            B2BFC6EF87BFEAC481A11EFD8FBD6FC67B01DE180739BCBF2993CF9F67F7C69E
            38181A80B2DC261E2E9711F8B79543B2D79168647426936973CC576FE2E095DD
            D1BF33D8CDC8D3B56E3E52AABA2B84F61CE4E6B4A6C2C9F45586FC626AB70E12
            1E8EDFFB38E68F915920821FDABD0A421C493571134641E7DABCCA609C3F0FC2
            D62965516692AD21F93DF0DBA1B2B3348B4476775ADB0A4A1CC96472536A982F
            E2718C839702F2F83455F0B7B4F605B93106BF747FFC8ED92514B23E3D9BCFDF
            E9F96D17E2403445FCB73FCAFF25AF782AF9D7C95798383A51D88D4EFE77DB6D
            B7D8172B57EE8B5E7F062AD9372CAFBBA3848D5A94CFE7ACE1EC8983FE0C43F3
            DF387D6B544BCBB6DD3472062AF5E5F01BAD79C9C82D682CE738E6AB3771BC8F
            7C3955CCC0A834E4574999E8AC5808394D5D57EC7C7CD9B265EBAA5F8C1933A6
            A17DEDDA13918F29A804096B40C8F69CACAEDFE2F03DDFC451E9C99792DAA953
            07CAFC6CF4CAF7119B69516A44AA99C48A67A0F59D8F9F9B559CDB4D85EE95CB
            E5DE76917910E288201C5F231BDF4B0684BC1551E8058B73B9E7EC026A9AB619
            2AC58548E74F49EFA94D1761E6819942E145B78FBB134729116D9D6671178CA4
            3FF3C887240E37E2E8015FDD1F1489F05E76774B967E0E32F8B5D57F10E2E841
            69B59AD0FB2D82FB0C85B22571580FE82FE240C57B1215EF608B3343659E112F
            E857CC23A4E81ABEDCDBF29E716295B38191C02DD97CEEC756FFA2C4D11A4F9C
            8179FF6D35B2A3E4AAB4AE5FE999B772DA66E1F1288C584E4FE7F377B8F90F42
            1C294DE30DFFBA5E2FD031B414F4F3BCE457FA6E4BEB0E44319EC2E33696574B
            317D1EE9B6B0EB491C5C5E843E92CEE78EF14C87240E6FE2288555D50391857F
            57BBA1A79C8B9EF208ABDF30C451FE96F632FEEC59ED861E7017A71EB03F88C3
            2EFF15219C9F29E47E27105504E5F03794C34168300F190A99AAEBFA07761E85
            89435567723957BB8104F60609BCEC336D7C27E6488C4EE678CB438C3876DA6A
            ABA6B58D83B378DCB2363BF46690E6B9440018598DC2C8EA753C6E5C93784A2E
            02495EEF14CE0F7194D2E43002B4E45F279238BC519EB67CCAD9BC7A18FC26C2
            F75A840B4B1CA9B8361D857749AD2B1B8FF9E713B6F9EA1FE2781E79D8B72647
            84DC85CA72AA685CA3478C18D6D9D030C24B7F409438ECD6372A8BCBB3EB298B
            B23CC48823A5AA1781242CEB47EC3D1A8BED9E4EA73B85BFAF693F802CEEB238
            2FA7B1A8EA149F2D71607A82826CA975226B23848D5D9CCF2F74C9BF4E2471F8
            4B3F84C58963FD62A993B0C212070AF84A14F0D46A37C69409D942F671DB7CF5
            3171B4B6B6B690A29127B565B83A56EC4E7CB074E9A7F5FA8E1501461C972189
            BFB2F86F232C323ED39679AF9E6913250E34F4D79096B1D56E20B563BD76CC5C
            C0EBE37B9634F051C7A118753C6917C08E3878BDA2D4FC3DB1EE9031B2383A78
            D06E8B162D5AED907F9D48E2F0462A1EFF1AA3CA826A37CC579FCA16F45EDBBB
            7598AAFC057F8EAA76C354650FF4D0AF39F8EF5BE2D0B4B3F83CBCC6D163C1B6
            1E08401C7B43CE760B845D8CB0D994D2471AD736FD6BC1270BD68496890071A4
            52A92D5877912B5829551959D992CF6F33CFC7BA86731AD4C9C86F4D9DC268E1
            FA6C5EBFC8CEBFFD88C3DC57894422A8AF4F138B3E0E1AEC9D2083D31CF2AF13
            491C3EC26ADA6C94CAB1D56E208E2B411C5759FD86218ED6787C37741BAF5876
            56DA0D4A3677D277E84D1C2CCD8CC8782208336AB6D97D0315F41EA467524DDE
            093B3C9BCFFF4DF41B2208B01D8B5E3881B93FDBCD255A3E8C7F095E9F618C3E
            132F645F9917A0F10A11474BE208A6B0BF5A9C1F85FFEF86914F2291D8493159
            EDBA1725AF6774FD1B76FE9D8883EFC6A08CA721F0E5BD04CAE8248C8AEEB3C9
            BF4E247138A3B4DA5E3467F02D3DCB2B53216C07BB796050E2482512073393F1
            79EBB616C9CD466538DE315F755200735A484C69DA5320C983AADD3A8DE2303F
            DB766110448FA3D298B8EC37F38ABF824F50311F364CFA40AE2DF702F1A9C62D
            421C76BB3D90F614D4875F917050908E2E523D52C0D40CF2B155CC73238E7125
            4DD6C43C38EC531B8AAD31156577EB1181AF3A7118F8EDB6ED361405C1B71F37
            EDFD8ADD9BC9E74FB60BE4A039FA0ABE65BF1888AE8F113AD64119A98B9891DD
            DCE6E87D4D1CE88DDEC5DB1DAA9C44D6860223A8CA79E93097C9FE8CC751625F
            646F603AF3B3B4AECFF3F229441C6A620AE2AE1D9996754B6E0D2B23A4832B15
            56EFD47455CAA61701BA114729AED6D6165A34DE42C0CD6B43D2F93416D9A77A
            D1F5AB4E1C01C1D206A5639D4E7AD651E5DC738BAD94AF3E270E8DF736DB5539
            FD1795D36F8F1E18610EB9954ED646A33F618C61BE4F870B7C966B134FC768E0
            32374F62C4D17B1AC0283935ABEB77919040DC6D88BBFAC4B7897434101B9D1F
            2FE228F951D5895C97C31A163DDB0DE9827E6155FE752289432817AFA3448E70
            3B4D5827E2588DDA353953C8FDD1335F7D4C1CA870CFA2C27DB3C66F2CDA1864
            1B5104214FC796C0B7D1FFFBD9670730834D4406B9CECD367EC24116974116FF
            E7F45E70C4F16324BC56D785918B918F992145C47756F89A544395DB72A4636B
            3BCF7E88A3945E4DBB15E93BD3129C21ECD1E8C4FE5AC9BF4E2471F800238BD1
            FDDF685076BBD322650F4210074377F736BE3507DFB92D9FCF7FE42B5F16E280
            A03F20B1E81E7EC2560344B096D8F454A8487F469A8EAB7633153ADACFD1F830
            A8077158A169DA68859003A8897A50D682753205D0C50C6587EC92EC62BB9742
            8BA3F1C4B1988CD6EA9250721BA62A6785910FA6642AA664BAC5F91DA463673B
            FF7E8983DB568930C28F16EC6489E27394FBAE28F7FC579C38589130C5556B8F
            F2E3EDD47CD74D19C60A07E278068556B39D0A96E00B9E5ACDF7147A483A977B
            4A285F7DBD1DAB2630CC66D36A1CC5354685D117C4518D9236E7E0C113501097
            59D6707A3E362D93CF5F612F13FFC451D1F4B468C7B234E21E1926FD98569C8A
            6945CD1A1D23ECBE6C3E3FC9D6BF4FE2E048C5E3631855B8766A2DB152F23C08
            EF804A9DFBAA1247DF2CF2F9DD5549C693DF0629FDD312BCD0B8AE698C88AE41
            5F1347F9446CED29628C8C5ECDE6F53D83C6E9077D4D1C3DE087F03AD6AEBDD7
            3AAAE22AF628335B9B1EC20A60AA8A910B4DD5648529FB650BD91782A63BA96A
            AFA051D58C2C1925276475FD015BFF02C451F2AF69E750466EB6BAF3F33FE8F4
            4E219238EA0B91ED5854406E97E1E85A57F66BF4463FF79DAFBE5739A7905DDE
            AA9AECA6065F0FF4177170544ED65AD7AD1CE5188038303AA3B507F928790CBD
            F79141D2EB30AAEDA6B1E80827CB71A2C441CA7A3173E1E9B05A677E049F72D3
            0DEB47239238EA0021E2686D6D6145632184D3F43F575654281DBB58D7DFF295
            AFFE38AB124F9C4728BBB1D6952DA9ECF12F17890B73FE49849AC79946E45237
            1BA7418803F3F3AD1542BE875EF706E13CAA1A3707503534A7F35166BB3BF815
            228E643219A786F921B1DA7709B02DCBCFFA7447A36F5976533C0FCC05208ED2
            71FE0823BC1EAAC4059238EA00510530BB7D7E6E1A2E5DD0F7223ECCB9F50771
            9486F36BD62CB00EB779E38A9AC523FC1AD1C5F46C5F4CCFF81ACEE072DED8FD
            06A557E880D56F20CDD1B8F644A98C29B99146A33FF7BBF383E9D85E6878B546
            6C2879088DFA383BFF418ED5236DB7708B5D16E70ECAE8717E4C4472941B329B
            6B3D70588AA7181D995E9A5EE21436087194C395CA6C1E7131112989A30E1025
            8E542A35887517B97258B5AE84AFE3CDA57CF5933D8E94A68DE3E773486F4B54
            4B1961E767F3F9475D822B98339FC5F50148EDF6A1E3903DC05915EBD90DC885
            41EE79BE85E848C07C94825E951F0CABDD4560F4AC4C21779BFDB7C489A33C52
            88BD412C0BE215EB5B331AD70DB9C66D6D2B198F7F8B52852F48F732BE8C72F9
            49B6A0FFD6EDFB4189A312B6D7C1CB6A48E2A80382A89C83D50F07AB5B7B9D55
            51D3D8DEAB37B7218EE5D6C34F7EC0187DC56BB1CE69C1AC92C7F98CB287237C
            07A9585CD2A128EB0651BAB54994C3113BEF69ED1A56A69B9963ED8C3F8B1047
            B239B9238D98BC5136D87C6319E5365223F4090315DC308CAE06A3A189C48A29
            C6D8B7906E3EBCB75A18FF84C6A2298C585639C83C90E9C0CA42336FA836DBC0
            6C2525F43193B0A799A914F0CCAD976DA528E68EA0BDA36CACD095A54EC89FD0
            684FF4FA7618E22065F576BE907FA0431A24718445E0B32AAA3A1795EA708BF3
            8348E3F75DF3D5CFC68A411E97A0215E4D6A4E7B06FAE24ACAD8B874A1B0C0EE
            AD087154740FF8A9E243C3CAA12C0A360923A8FB9D3C8431565CD94DE37A1D5E
            D721F8C1839D46F1543F573A84248E929945162DF2F58E61D6779238EA80C0C4
            D1D2D2CA94083F93529326AF93A803713D42E9722B42F9A9C980959FA589193D
            DAED0C8EE85465DCFFAE1CB898D81BF6F503037298EC35EC0F7B3D423299DC8E
            1A269FDA059D5276F175B14C59BBD5D7C1BCB0C4518A43550FE377E3104B7B96
            C45107843A56AFAA57F193931667BDA9A37D8777962F5F6B1F66602E646A6E6E
            DE7C50247221D2CB0DFD6EE23358376AF94D83D7355DE1A5AB12743BB6649793
            1A9713CABEDBCBF0B31B28791795F4BCB4AE7B6AFDD6E942A6486B3C7122D2C9
            95CC7C86654534DC7BF0DF34BB056537D483384AF1A889DF53C27E542BBA2F31
            71704D3B85D2F50B9098D317D1982F0F13A7ED779A932369D4FC69B59B69D287
            7385DC3FBDC28ED962CC90CEC16B2FC324C0CAE80F3A6DCFA6D4C47D18958CF0
            8ADB0BA80CF77919E9B5CD6F32B92932389E966F73E37360EB55085C8DFD4310
            D39C28316FFFB050C8FA89B77C478A51A3B9C988F9B2DFAB064B8B91B1D804BE
            8E81C6B62B295BB9AAD8E92CE92270EB568BD0989E65A63957A401B5AA095EBE
            EBCF8430CA566675DDD39EA70394919A36D66414F2630790B215797EE295AF83
            AC80DB0A42E9426AD2B951A3EBEF41ADAEF16B2B59ADA168F0AB3153F4FACB6D
            B7DD76A3C1B1419751CAD6EFB29826F9C86B941614034E1C12FD037E3235168B
            C515C318C2CCE8AA0EB363A9F5CA040909BF90C4212121210C491C121212C290
            C4212121210C491C121212C290C4212121218C01278ED3AEBC651A12314424CC
            C6ABD65DBA66E3C6F31955B61609577750B6BC481A6F88B2CEE9C2611979EDF6
            ABCE7E40389C05A3468DDAB8D8D1B1231EB7A28AB296148B19D1AD3C2BF8F6F3
            EAC1AB63854281AB761B2261F9199FAEAEAE8DECDE45A351D3E9A67927F0DDA0
            A6A6A6A8D32544A5F48E19D3B07AF5EA2691F47283416B10AF477A22C964D277
            DD748AABB4352E08C4C5F3E2A944C64FF8468BC568AC7DE315F5B89BC62F069C
            384E9FFA879510CF309130B14EB67977237D11E1B61709D707F840E950F6341B
            CD2FC483B27B6EFFE58F4E09FAE1564D3B14F9E7F641F8894C8B46264BE3BF59
            06A5D77A9954B4A272B8AF0D8F5B20FE0B3205FD4691F0EEE766CA89C3BFC594
            92599B0E1BF69BF9F3E777BBE633AECD422D1D97C9EB9A639A2B660045EE7C4D
            AAEABDA8FC7BBA59FC4A69DAFE8C91797EF3DED4D13EC4AA10583902FFB9DF38
            7A10252CB9289FCFD9CAA4B5754BDA6DFC821B0822B5D6D43F429E9E20CCBCCE
            E9C840BD2089231CFA9D38CA238CCE59789C48097BDC04413045792197CBAD40
            A36F303BCCED48849D8D7767C0CF6216518E46EFF5A1DFF8AB6C717E8A347E84
            86B5A348FA7A8883127A06CAA7A60736A9194385DB9E9FFDE1D74E803CFED9AC
            EBE3E7B95CBE24421C25A9BA58DBAA49A7007194AC6B11F2BE579C195DE75747
            D68C784AF71B7FFAE9C45E9E19DB815B59E7279399425EB1BE6E6A6F7FDC4E2B
            B972470D575ADC04F2BD1B727ED124F423AA98C319A3FBA1DC8F45E44319A553
            4228BF7942124738F42B71F061FBA068F459E47B3463CA094EF7D672F00A464D
            360705DC10E96ED8E5C3651FAEF4F38D8AF5F45D91BE23513D9EC6DF03D1B89E
            F19BC61EE23015BAB58B31A1484AD56E43633C1535F0876870B39CE213248E02
            9FF69A1165579065C1359D62C471809F7B5D44D063A2B262F7E3219FC114C86D
            01E307DA8CC8DE99259974AF3473CDDEAEE24C4CA34F236674D77ADFCFDB0349
            1CE1D0AFC4814A73272ACD49A8C807F93ABBD1DC9A620AD34030FFF2137FE518
            FC3B3DD6BE5BD5C41BA8805927C339B671F8238E9E213C3FB23E279DCF1DE398
            0701E2E046A59969F2D3B37AE39021FB2C58B0A0CB319D1B2071B4C6E3FB10AA
            BCE067543552D376F16BAD2E0824718443BF11476588FA268A6C86D7C5444191
            54133761A87B2E1AFD2E68F46F97AF49346F8E9AA6EADB9A984FE2E0A81C04CC
            83140E74F423421CCCDC0143F43864F43710EC0D4E173D97F3BAE1110764FB7D
            C8F64F0625DBEBBAFE819F307D05491CE1D06FC451B9906752A7516CEE8BFB61
            2B6B274B513117A60B7AC94A77E9AA82C6C14B514DAE05594DF3138F00714440
            1CAB90A77BDD4ED68A12075F144CC5B5EBD12B5F807013315A9A639BCE0D9038
            7A4E7833C24E72B34BD21F90C4110EFD471CAAB61495F8BD6C41AFC3759936F1
            C71367625A722B2AE569A89477F6B8974721E6912DF93CBFFDD8F30679BFC491
            52D57319A1BF5328D90B43EA579DD3254E1C7C41F2F3959F3E8FCABD1D7AE7AF
            DB1D75DF1089631CB76D12D7DE873C36C7B4EC04D1BB7EEA09491CE1D02FC4D1
            B3A587063903A3815FF4454652AAC62F368E634433A2DA72552A1EFF1AA3CA02
            349EA37AAE1A74430F71B08832AA582CF6BA12201289B428A6790CAADE256894
            534084D7B8C51784384A6E65034CFF419E160E1D3E6C3FEBB6AF087130A64C28
            92A2EBF1FE868606C3C9A4A1AD9C822D8E96CC432811F331E46B74C9560963B3
            F816ACC8E564F580248E70E817E2A858A65A44099B9CCEE7AFAB7726D65B13A7
            E4460CED2FB0BE6F55132F10C6D6604AE16902D0871E07470788E852AF8BBB4B
            DF0E481CA5B09A763CEAC8837684DB077A1C8B90C6D17E651E943838C6F19187
            A69D444D720EA664FCAA086E2EB280E6FC90A9907B30D27B4724BE201870E238
            73CAAD7B90889849B9CF170C7D79E898CFF95D9C1B8984EB03AC23ED24D30FC4
            C1EFFFC8A3B8AEF0BBD620825655BD07719FA41036C6AEE7E277AEA061DE8D51
            C4682F9D90F57A1C681026A1358A4F5431A3E8215B2B365C0F45ED9B09A2BA84
            B8684886218EAAF027233D47565F772036E220531542DDF53814B60A44F8A45F
            9987218E6A94ACC19B7402E23A0272E5D3D828F2F5409192C96E97B087C58013
            C7E957FE811BD8155239F78B226DBC3862765E4829EB13D574C6E8C7914E7A73
            5F1347459B731D2AC65DD97CEEF47AE6816B2192A25140E37815D386FDEDFC54
            8C0E2F419AEF4243FB995B7C7ED7382AC695A77B5D7E149638F802EFBAC6C16F
            70DD87A869ECD2B33BB421AE71784155D56D228C9E87F44EC6CF4C5347FB5827
            D3966131F0C41160AAE21798466C8646CDB5F27C0F2105D19FBB2AAFA1120FCF
            E6F5D0764CAB8169CA4520A46B31E4FD45D434673BF933A9320D8DEFDB34168D
            BB5DA824B0ABC29599F81AC4709042B393A7B0C4514A53593F852FC0BE8678BE
            85BFC6979138AAE22E5DEB81B45FE2B58614149238C2A1DF88030DFC5234F0AB
            5162DF410FFD8F7A89A855D5161311A3CA8C9E9229E4EE717A2DA2C701E2B819
            C4710E4602239CF444EA411C9578CE473CBF0509FC122430F5CB4C1CA5F855ED
            4D4AD84AE4EFA07AC7CD2189231CFA8D38E2F1F8D01855B228B1B6F6AEAE3D7D
            DA0BA5957FB637A6F5545E10D21D2084073D23A3E6BDFC001D2AE37E4E7EC414
            C04A6B2B930C4A124ED6C1EB451CA47C15E55F10D704C6944308354EF9321307
            3A847FA31C86F4E8E4D41B9238C2A15F55CED1287F88CA7027BF9EB1A9BDFD04
            AFF92BBFD60115F310A5D87098DD591534A43984B2C368319670BBDFB4076848
            53D190AE24CCDC3D5328CC7748A32FE2E047F73B365ACBB51F9B400AC389C371
            F83A12470FF9BE494A77E4D0F7C0A7EA86441C28CF03F841364C3FAE72F35759
            D72960FAF93846A7814F60BB41124738F4FBE9D8AA3B5EDE471CE7A1E23FDDCB
            0F5FF0EC3666A2744F71BA97259148A88AC93290FDE399827E949F6FF3C5B728
            A1797C7716BE7BA69D1F3FC451D2526DEFFC23D2777C6567E562C7FCD691384A
            F96E49ECA7288C1FDA8B54464F1B0C7160FA711D1AEC858CB0FB9458ECA2743A
            DD4B4FA6741A77E5CA3BF8484E51E8FE8B73B9E7EA99EE1E48E2088701B1C7D1
            AA69DF238CFD1AC5D75CB2BDC1E80B44212BA8491A30824855B6E5D6A0742F44
            A3BCDB360E559D563AD64DC9A122DB8818023FCA08399844941176866BD62B80
            31F21CA5ACD7213334944DD0138EC2E3A648DFECC6A6A6496E87D1EA4D1CA534
            AEBFACD91F71F0BC28947EE2152F89454E745B38AE4D43A0A90A45DAAF40DAF9
            1636BF4DF061847F9D12FA3153200193EC4C3919831FF1760AF276B5CF788521
            89231C06CC900FB77AD5B1762DB7F3F01DC88FDBCCE056A6DA51C997524AE776
            33E37EBB4BA37B503ACF41C866186D9C465C6E8DB702157E5FAA98E783B86E40
            C57CA957BC89C4C18C31D72D6310DC5293288F785DA6CD51BE64C9DC09DF3AD9
            312F9AB627F2721189442667329936AF38C79555B77F0716EB46BCE73BE6B539
            B9A31235AFF55D28D1E804BFC4C12FBA26945E6318745AAE2DF7BCEF6F90D2F6
            B81635C95915433EF1AA575C3BF60593D1E97E2E1A0B8301278ED3AEB8650255
            C8A0BE88BB997C3CA740B638502111BF57210AC124C6AAD50BB6F8F766633E11
            5E80424B5D71C7D473D3A2E12424AAC1D76D1A28D58A94B677757515FAEB92AD
            01270E0909890D0F923824242484218943424242189238242424842189434242
            4218923824242484218943424242189238242424842189434242421892382424
            248421894342424218923824242484F1FF5F0EB859415575D60000000049454E
            44AE426082}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 313.700986070000000000
          Top = 26.456710820000000000
          Width = 381.732561250000000000
          Height = 37.795297860000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -24
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vendor Order Request Form')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559059340000000000
          Top = 79.370126530000000000
          Width = 226.771798830000000000
          Height = 60.472481670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'A Division of PCT Enterprises, Inc'
            '145 Middlefield Court'
            'Brentwood, CA 94513 Lic.# 470191'
            'Tel (925) 634-5552 / Fax (925) 513-4265')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 58.692956520000000000
        Top = 249.448980000000000000
        Width = 740.409927000000000000
        Condition = 'frxDBToOrder."Vendor"'
        StartNewPage = True
        object MemofrxDBToOrderVendor: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 83.149660000000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Vendor'
          DataSet = frxDBToOrder
          DataSetName = 'frxDBToOrder'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBToOrder."Vendor"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779526530000000000
          Top = 0.000000650000000005
          Width = 79.370138360000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'SentDate'
          DataSet = frxDBToOrder
          DataSetName = 'frxDBToOrder'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBToOrder."SentDate"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 3.559056530000000000
          Top = 20.897647220000000000
          Width = 79.370138360000000000
          Height = 18.897659300000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Order Date:')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 404.409710000000000000
          Top = 0.220470000000000000
          Width = 196.535568360000000000
          Height = 18.897659300000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Ship To: 145 Middlefield Court')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 20.897647220000000000
          Width = 139.842618360000000000
          Height = 18.897659300000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Brentwood, CA 94513')
          ParentFont = False
        end
        object MemofrxDBToOrderSentDate: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 82.929190000000000000
          Top = 20.897647220000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'SentDate'
          DataSet = frxDBToOrder
          DataSetName = 'frxDBToOrder'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBToOrder."SentDate"]')
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180500000000000
        Top = 411.968770000000000000
        Width = 740.409927000000000000
        DataSet = frxDBToOrder
        DataSetName = 'frxDBToOrder'
        RowCount = 0
        object MemofrxDBToOrderPartNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 22.677180000000000000
          Top = 0.000000499999999987
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'PartNumber'
          DataSet = frxDBToOrder
          DataSetName = 'frxDBToOrder'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBToOrder."PartNumber"]')
        end
        object MemofrxDBToOrderQty: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 197.535560000000000000
          Top = 0.000000499999999987
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Qty'
          DataSet = frxDBToOrder
          DataSetName = 'frxDBToOrder'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBToOrder."Qty"]')
          ParentFont = False
        end
        object MemofrxDBToOrderCost: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 287.244280000000000000
          Top = 0.000000499999999987
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBToOrder
          DataSetName = 'frxDBToOrder'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBToOrder."Cost"]')
          ParentFont = False
        end
        object MemofrxDBToOrderExtCost: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 423.307360000000000000
          Top = 0.000000499999999987
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBToOrder
          DataSetName = 'frxDBToOrder'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBToOrder."ExtCost"]')
          ParentFont = False
        end
        object MemofrxDBToOrderPORequestedDeliveryDate: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 578.268090000000000000
          Top = 0.000000499999999987
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'PORequestedDeliveryDate'
          DataSet = frxDBToOrder
          DataSetName = 'frxDBToOrder'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBToOrder."PORequestedDeliveryDate"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 254.228512200000000000
          Width = 26.456710730000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Frame.Typ = []
          Memo.UTF8W = (
            'EA')
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 56.692957590000000000
        Top = 332.598640000000000000
        Width = 740.409927000000000000
        Condition = 'frxDBToOrder."PONumber"'
        object MemofrxDBToOrderPONumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 41.574830000000000000
          Top = 18.000011350000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'PONumber'
          DataSet = frxDBToOrder
          DataSetName = 'frxDBToOrder'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBToOrder."PONumber"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779529770000000000
          Top = 18.000000000000000000
          Width = 37.795302640000000000
          Height = 18.897674560000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'PO# ')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 15.118119530000000000
          Top = 36.677180000000000000
          Width = 71.811074550000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Part #')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 194.756030000000000000
          Top = 36.677180000000000000
          Width = 52.913424550000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Qty')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 251.448980000000000000
          Top = 36.677180000000000000
          Width = 34.015774550000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'UOM')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 343.937230000000000000
          Top = 36.677180000000000000
          Width = 64.252014550000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Unit Cost')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 36.677180000000000000
          Width = 45.354364550000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 557.252320000000000000
          Top = 36.677180000000000000
          Width = 158.740264550000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Requested Delivery Date')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 15.118119770000000000
          Top = 36.897659620000000000
          Width = 702.992598010000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 15.118120000000000000
          Top = 54.913420000000000000
          Width = 702.992598010000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 15.118120190000000000
          Top = 36.897645340000000000
          Height = 17.763779530000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 718.110717770000000000
          Top = 36.897645340000000000
          Height = 17.763779527559100000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line5: TfrxLineView
          AllowVectorExport = True
          Left = 192.756030000000000000
          Top = 36.897650000000000000
          Height = 17.763779527559100000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 249.448980000000000000
          Top = 36.897650000000000000
          Height = 17.763779527559100000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line7: TfrxLineView
          AllowVectorExport = True
          Left = 287.244280000000000000
          Top = 36.897650000000000000
          Height = 18.897637795275600000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line8: TfrxLineView
          AllowVectorExport = True
          Left = 415.748300000000000000
          Top = 36.897650000000000000
          Height = 17.763779527559100000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line9: TfrxLineView
          AllowVectorExport = True
          Left = 548.031850000000000000
          Top = 36.897650000000000000
          Height = 17.763779527559100000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
    end
  end
  object frxPDFToOrder: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = False
    Quality = 95
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    Creator = 'FastReport'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    PDFColorSpace = csDeviceRGB
    Left = 800
    Top = 408
  end
  object qryToOrderReport: TFDQuery
    Connection = dmCabinetPurchaseOrders.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @POLIST varchar(100) = :POList;'
      ''
      'SELECT '
      '    H.ID AS HeaderID,'
      '    JD.JobNum,'
      '    JD.Part,'
      '    H.PONumber,'
      '    H.VendorID,'
      '    V.CompanyName AS Vendor,'
      '    H.ExpectedReceivedDate AS PORequestedDeliveryDate,'
      '    H.SentDate,'
      '    I.PartNumber,'
      '    I.Qty,'
      '    I.Cost,'
      '    I.ExtCost'
      'FROM POHeaders H'
      '    INNER JOIN POItems I ON I.POHeaderID = H.ID'
      '    LEFT OUTER JOIN Vendor V ON V.VendorID = H.VendorID'
      '    INNER JOIN PCJobData JD ON JD.ID = H.JobID'
      '    LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE H.ID IN ('
      '    SELECT CAST(value AS INT)'
      '    FROM dbo.SplitString(@POLIST, '#39','#39')'
      ')'
      'ORDER BY H.VendorID, H.PONumber;')
    Left = 800
    Top = 288
    ParamData = <
      item
        Name = 'POLIST'
        DataType = ftString
        ParamType = ptInput
        Value = '1,2,3,4'
      end>
  end
  object qrySchedule: TFDQuery
    Connection = dmCabinetPurchaseOrders.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'H.VendorID'
      #9',H.ID AS HeaderID'
      #9',V.CompanyName AS Vendor'
      
        #9',DATEADD(day,-((DATEDIFF(day, '#39'19000101'#39', JD.Mfg_Start)) % 7),J' +
        'D.Mfg_Start) AS MfgStartWeek'
      #9',H.PONumber'
      #9',H.ConfirmedDate'
      #9',JD.Mfg_Start'
      #9',H.ExpectedReceivedDate'
      #9',I.TotalQty'
      #9',I.TotalAmount'
      'FROM POHeaders H'
      #9'INNER JOIN PCJobData JD ON JD.ID = H.JobID'
      
        #9'INNER JOIN (SELECT POHeaderID, SUM(Qty) AS TotalQty, SUM(ExtCos' +
        't) AS TotalAmount FROM POItems GROUP BY POHeaderID) I ON I.POHea' +
        'derID = H.ID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = H.VendorID'
      'WHERE H.ConfirmedDate IS NOT NULL')
    Left = 224
    Top = 296
  end
  object dsSchedule: TDataSource
    DataSet = qrySchedule
    Left = 224
    Top = 352
  end
  object frxDBSchedule: TfrxDBDataset
    UserName = 'frxDBSchedule'
    CloseDataSource = False
    DataSet = qrySchedule
    BCDToCurrency = False
    DataSetOptions = []
    Left = 528
    Top = 376
  end
  object frxScheduleReport: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection, pbWatermarks]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 46248.555146898200000000
    ReportOptions.LastChange = 46252.379073194450000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 528
    Top = 320
    Datasets = <
      item
        DataSet = frxDBSchedule
        DataSetName = 'frxDBSchedule'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 279.400000000000000000
      PaperHeight = 215.900000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 117.165430000000000000
        Width = 980.410082000000000000
        DataSet = frxDBSchedule
        DataSetName = 'frxDBSchedule'
        RowCount = 0
        object MemofrxDBSchedulePONumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 52.913420000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'PONumber'
          DataSet = frxDBSchedule
          DataSetName = 'frxDBSchedule'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBSchedule."PONumber"]')
          ParentFont = False
        end
        object MemofrxDBScheduleConfirmedDate: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 238.110390000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ConfirmedDate'
          DataSet = frxDBSchedule
          DataSetName = 'frxDBSchedule'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBSchedule."ConfirmedDate"]')
          ParentFont = False
        end
        object MemofrxDBScheduleMfg_Start: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 343.937230000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Mfg_Start'
          DataSet = frxDBSchedule
          DataSetName = 'frxDBSchedule'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBSchedule."Mfg_Start"]')
          ParentFont = False
        end
        object MemofrxDBScheduleExpectedReceivedDate: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBSchedule
          DataSetName = 'frxDBSchedule'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = 
            'DateToStr(<frxDBSchedule."Mfg_Start">) <> DateToStr(<frxDBSchedu' +
            'le."ExpectedReceivedDate">)'#13#10
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 8421631
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBSchedule."ExpectedReceivedDate"]')
          ParentFont = False
        end
        object MemofrxDBScheduleTotalQty: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 619.842920000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'TotalQty'
          DataSet = frxDBSchedule
          DataSetName = 'frxDBSchedule'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBSchedule."TotalQty"]')
          ParentFont = False
        end
        object MemofrxDBScheduleTotalAmount: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 733.228820000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBSchedule
          DataSetName = 'frxDBSchedule'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBSchedule."TotalAmount"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 75.590600000000000000
        Top = 18.897650000000000000
        Width = 980.410082000000000000
        Condition = 'frxDBSchedule."Vendor"'
        StartNewPage = True
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 37.795299100000000000
          Width = 49.133890730000000000
          Height = 18.897659300000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vendor:')
          ParentFont = False
        end
        object MemofrxDBScheduleVendor: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 86.929190000000000000
          Top = 0.000004410000000000
          Width = 207.874150000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Vendor'
          DataSet = frxDBSchedule
          DataSetName = 'frxDBSchedule'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBSchedule."Vendor"]')
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 68.031541590000000000
          Top = 52.913423300000000000
          Width = 94.488243100000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'PO #')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 219.212740000000000000
          Top = 41.574830000000000000
          Width = 109.606363100000000000
          Height = 30.236234040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Order Confirmed Date')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 336.378170000000000000
          Top = 49.133890000000000000
          Width = 94.488243100000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Mfg Start')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 442.205010000000000000
          Top = 49.133890000000000000
          Width = 120.944953100000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Material Expected')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 616.063390000000000000
          Top = 52.913420000000000000
          Width = 94.488243100000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Total Qty')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 725.669760000000000000
          Top = 52.913420000000000000
          Width = 94.488243100000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Total Amount')
          ParentFont = False
        end
      end
    end
  end
  object frxPDFSchedule: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = False
    Quality = 95
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    Creator = 'FastReport'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    PDFColorSpace = csDeviceRGB
    Left = 528
    Top = 440
  end
  object qryScheduleByVendor: TFDQuery
    Connection = dmCabinetPurchaseOrders.conMPCS
    SQL.Strings = (
      'SELECT DISTINCT'
      #9'H.VendorID'
      'FROM POHeaders H'
      'WHERE H.ConfirmedDate IS NOT NULL')
    Left = 224
    Top = 416
  end
end
