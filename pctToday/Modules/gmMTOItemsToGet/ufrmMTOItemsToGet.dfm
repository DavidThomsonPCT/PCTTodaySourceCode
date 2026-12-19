inherited frmMTOItemsToGet: TfrmMTOItemsToGet
  Left = 2104
  Top = 53
  Caption = 'MTO Items'
  ClientHeight = 832
  ClientWidth = 1733
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1751
  ExplicitHeight = 873
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 813
    Width = 1733
    ExplicitTop = 813
    ExplicitWidth = 1733
  end
  object grdItems: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1733
    Height = 772
    Align = alClient
    TabOrder = 1
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdItemsActiveTabChanged
    object tvItems: TcxGridDBTableView
      PopupMenu = pmHistory
      OnMouseDown = tvItemsMouseDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCellClick = tvItemsCellClick
      OnEditing = tvItemsEditing
      DataController.DataSource = dsItems
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'BarCode'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvItemsBarCode
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvItemsQty
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMTOItemsToGet.styOddRow
      OnCustomDrawColumnHeader = tvItemsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvItemsCustomDrawGroupCell
      object tvItemsID: TcxGridDBColumn
        Caption = 'Job ID'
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
      object tvItemsBarCode: TcxGridDBColumn
        Caption = 'Bar Code'
        DataBinding.FieldName = 'BarCode'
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
      object tvItemsJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvItemsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvItemsMfgStart: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvItemsFAS_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Final Assembly'
        DataBinding.FieldName = 'FAS_Total_PercentComplete'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvItemsFAS_Total_PercentCompleteStylesGetContentStyle
        Width = 65
      end
      object tvItemsCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvItemsCommitted_Delivery_DateStylesGetContentStyle
        Width = 80
      end
      object tvItemsMTONum: TcxGridDBColumn
        Caption = 'MTO #'
        DataBinding.FieldName = 'MTONum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        GroupIndex = 2
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 83
      end
      object tvItemsPartNum: TcxGridDBColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'PartNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvItemsPartDescription: TcxGridDBColumn
        Caption = 'Part Description'
        DataBinding.FieldName = 'PartDescription'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvItemsQty: TcxGridDBColumn
        Caption = 'Ordered Qty'
        DataBinding.FieldName = 'Qty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvItemsReceived_Date: TcxGridDBColumn
        Caption = 'MTO Received Date'
        DataBinding.FieldName = 'Received_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvItemsUOM: TcxGridDBColumn
        DataBinding.FieldName = 'UOM'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvItemsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = tvItemsCommentsPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvItemsLocationCode: TcxGridDBColumn
        Caption = 'Scan In Location'
        DataBinding.FieldName = 'LocationCode'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvItemsItemID: TcxGridDBColumn
        DataBinding.FieldName = 'ItemID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvItemsLastScannedLocation: TcxGridDBColumn
        Caption = 'Last Scanned Location'
        DataBinding.FieldName = 'LastScannedLocation'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 100
      end
      object tvItemsLastScanDate: TcxGridDBColumn
        Caption = 'Last Scan Date'
        DataBinding.FieldName = 'LastScanDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvItemsLastScanQty: TcxGridDBColumn
        Caption = 'Last Scan Qty'
        DataBinding.FieldName = 'LastScanQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvItemsLastScanBy: TcxGridDBColumn
        Caption = 'Last Scan By'
        DataBinding.FieldName = 'LastScanBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvItemsWONum: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WONum'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvItemsFAS_HighLight: TcxGridDBColumn
        DataBinding.FieldName = 'FAS_HighLight'
        DataBinding.IsNullValueType = True
        Visible = False
        VisibleForCustomization = False
        Width = 45
      end
    end
    object tvExceptions: TcxGridDBTableView
      OnMouseDown = tvItemsMouseDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvItemsEditing
      DataController.DataSource = dsExceptions
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'BarCode'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvExceptionsBarCode
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvExceptionsQty
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMTOItemsToGet.styOddRow
      OnCustomDrawColumnHeader = tvItemsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvItemsCustomDrawGroupCell
      object tvExceptionsID: TcxGridDBColumn
        Caption = 'Job ID'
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
      object tvExceptionsBarCode: TcxGridDBColumn
        Caption = 'Bar Code'
        DataBinding.FieldName = 'BarCode'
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
      object tvExceptionsJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvExceptionsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvExceptionsMfgStart: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvExceptionsFAS_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Final Assembly'
        DataBinding.FieldName = 'FAS_Total_PercentComplete'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvExceptionsFAS_Total_PercentCompleteStylesGetContentStyle
        Width = 65
      end
      object tvExceptionsCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvExceptionsCommitted_Delivery_DateStylesGetContentStyle
        Width = 80
      end
      object tvExceptionsMTONum: TcxGridDBColumn
        Caption = 'MTO #'
        DataBinding.FieldName = 'MTONum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        GroupIndex = 2
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 83
      end
      object tvExceptionsPartNum: TcxGridDBColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'PartNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvExceptionsPartDescription: TcxGridDBColumn
        Caption = 'Part Description'
        DataBinding.FieldName = 'PartDescription'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvExceptionsQty: TcxGridDBColumn
        Caption = 'Ordered Qty'
        DataBinding.FieldName = 'Qty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvExceptionsReceived_Date: TcxGridDBColumn
        Caption = 'MTO Received Date'
        DataBinding.FieldName = 'Received_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvExceptionsUOM: TcxGridDBColumn
        DataBinding.FieldName = 'UOM'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvExceptionsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvExceptionsLocationCode: TcxGridDBColumn
        Caption = 'Scan In Location'
        DataBinding.FieldName = 'LocationCode'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvExceptionsReceivedLocationCode: TcxGridDBColumn
        Caption = 'Received Location'
        DataBinding.FieldName = 'ReceivedLocationCode'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 100
      end
      object tvExceptionsReceivedDateTime: TcxGridDBColumn
        Caption = 'Scan In Date/Time'
        DataBinding.FieldName = 'ReceivedDateTime'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvExceptionsReceivedQty: TcxGridDBColumn
        Caption = 'Scan In Qty'
        DataBinding.FieldName = 'ReceivedQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvExceptionsGetLocationCode: TcxGridDBColumn
        Caption = 'Scan Out Location'
        DataBinding.FieldName = 'GetLocationCode'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvExceptionsGetDateTime: TcxGridDBColumn
        Caption = 'Scan Out Date/Time'
        DataBinding.FieldName = 'GetDateTime'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvExceptionsGetQty: TcxGridDBColumn
        Caption = 'Scan Out Qty'
        DataBinding.FieldName = 'GetQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvExceptionsWONum: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WONum'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvExceptionsFAS_HighLight: TcxGridDBColumn
        DataBinding.FieldName = 'FAS_HighLight'
        DataBinding.IsNullValueType = True
        Visible = False
        VisibleForCustomization = False
        Width = 45
      end
    end
    object lvItems: TcxGridLevel
      Caption = 'MTO Inventory'
      GridView = tvItems
    end
    object lvExceptions: TcxGridLevel
      Caption = 'Exceptions'
      GridView = tvExceptions
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1733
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
      Images = dmMTOItemsToGet.ButtonImageList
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
    object btnDailyListFinal: TButton
      Left = 664
      Top = 8
      Width = 155
      Height = 25
      Caption = 'Print Daily List Final Assembly'
      TabOrder = 1
      OnClick = btnDailyListFinalClick
    end
    object btnDailyListStorage: TButton
      Left = 856
      Top = 8
      Width = 155
      Height = 25
      Caption = 'Print Daily List Storage'
      TabOrder = 2
      OnClick = btnDailyListStorageClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 402
    Top = 28
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 431
    Top = 28
  end
  inherited tmrCheckUpdate: TTimer
    Left = 374
    Top = 28
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 459
    Top = 28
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
    Left = 88
    Top = 184
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 488
    Top = 28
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
      ReportDocument.CreationDate = 45757.454174525460000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 224
    Top = 200
  end
  object qryItems: TFDQuery
    CachedUpdates = True
    Connection = dmMTOItemsToGet.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Mfg_Start'
      #9',JD.Committed_Delivery_Date'
      
        #9',MS.FAS_Total_PercentComplete * 100.00 As FAS_Total_PercentComp' +
        'lete'
      ' '#9',CASE '
      #9#9'WHEN MS.FAS_Job_TotalQty = 0'
      #9#9#9'OR FAS_Job_TotalQty IS NULL'
      #9#9#9'OR FAS_Job_CompletedQty / FAS_Job_TotalQty = 1'
      #9#9#9'THEN NULL'
      #9#9'ELSE CASE '
      
        #9#9#9#9'WHEN JobSchedule BETWEEN MS.FAS_Start AND MS.FAS_END THEN '#39'G' +
        'reen'#39
      
        #9#9#9#9'WHEN JobSchedule >= MS.FAS_Late AND JobSchedule <= MS.FAS_St' +
        'art THEN '#39'Yellow'#39
      #9#9#9#9'WHEN JobSchedule < MS.FAS_Late THEN '#39'Red'#39
      #9#9#9#9'END'
      #9#9'END AS FAS_HighLight'
      #9',M.ID AS MTONum'
      #9',M.wonum AS WONum'
      #9',MI.ID AS BarCode'
      #9',MI.PartNum'
      #9',MI.PartDescription'
      #9',MI.Qty AS OrderedQty'
      #9',MI.UOM'
      #9',MI.Received_Date'
      ' '#9',L.LocationCode'
      ' '#9',L.Qty AS LocationQty'
      #9',L.ItemID'
      #9',L.Comments'
      #9',A.LocationCode AS LastScannedLocation'
      #9',A.LoggedBy AS LastScanBy'
      #9',A.LoggedDate AS LastScanDate'
      #9',A.PutGetMove AS LastScanAction'
      #9',A.Qty AS LastScanQty'
      'FROM PCJobData JD'
      #9'INNER JOIN MTO M ON M.JobID = JD.ID'
      
        #9'INNER JOIN MTO_Orders MI ON MI.MTO_ID = M.ID AND MI.Parts_Cance' +
        'lledDate IS NULL'
      #9'LEFT OUTER JOIN MTO_Location L ON L.ItemID = MI.ID'
      'LEFT OUTER JOIN '
      #9'(SELECT *'
      '     FROM MTO_Location_Audit AS LF1'
      '     WHERE (ID = (SELECT MAX(ID) AS MaxID'
      '                 FROM MTO_Location_Audit AS LF2'
      '                 WHERE (LF2.ItemID = LF1.ItemID)'
      '                 GROUP BY ItemID)'
      '            )'
      '    ) AS A ON A.ItemID = MI.ID'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT MTQ.JobID'
      #9#9#9',SUM(MTQ.TotalQty) AS FAS_Job_TotalQty'
      #9#9#9',SUM(MTQ.CompletedQty) AS FAS_Job_CompletedQty'
      #9#9#9',MAX(MSC.Adj_Schedule_Start_Range) AS FAS_Start'
      #9#9#9',MAX(MSC.Adj_Schedule_End_Range) AS FAS_End'
      #9#9#9',MAX(MSC.Running_Late) AS FAS_Late'
      #9#9#9',CASE '
      
        #9#9#9#9'WHEN SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Tota' +
        'lQty / MRL.Baseline_UnitsPerHour END) = 0'
      #9#9#9#9#9'THEN 0'
      #9#9#9#9'ELSE CASE '
      
        #9#9#9#9#9#9'WHEN SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.To' +
        'talQty END) = 0'
      
        #9#9#9#9#9#9#9'OR SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Tot' +
        'alQty END) IS NULL'
      #9#9#9#9#9#9#9'THEN NULL'
      
        #9#9#9#9#9#9'WHEN SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.To' +
        'talQty END) <> 0'
      
        #9#9#9#9#9#9#9'AND SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Co' +
        'mpletedQty END) IS NULL'
      #9#9#9#9#9#9#9'THEN 0'
      
        #9#9#9#9#9#9'ELSE ROUND((SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN' +
        ' MTQ.CompletedQty / MRL.Baseline_UnitsPerHour END) / SUM(CASE WH' +
        'EN MRL.Master_Schedule_ID = 12 THEN MTQ.TotalQty / MRL.Baseline_' +
        'UnitsPerHour END)), 2, 2)'
      #9#9#9#9#9#9'END'
      #9#9#9#9'END AS FAS_Total_PercentComplete'
      #9#9'FROM dbo.Manuf_Task_Quantities AS MTQ'
      
        #9#9#9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborID = ' +
        'MTQ.Task_ID'
      
        #9#9#9'INNER JOIN dbo.Manuf_Master_Schedule_Columns_View AS MSC ON M' +
        'SC.Master_Schedule_ID = MRL.Master_Schedule_ID'
      
        #9#9'WHERE MRL.Master_Schedule_ID IS NOT NULL AND MRL.Master_Schedu' +
        'le_ID = 12'
      #9#9'GROUP BY MTQ.JobID'
      #9#9#9') AS MS ON MS.JobID = JD.ID'
      
        '--WHERE JD.Closed_by_Mfg IS NULL AND CONVERT(VARCHAR(10),JD.Comm' +
        'itted_Delivery_Date,120) > CONVERT(VARCHAR(10), GETDATE(),120)'#9
      '')
    Left = 112
    Top = 296
  end
  object pmPeriod: TPopupMenu
    Left = 600
    Top = 26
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
    DesignInfo = 1573496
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
    Grid = grdItems
    PopupMenus = <>
    Left = 640
    Top = 145
  end
  object qryCalendar: TFDQuery
    Connection = dmMTOItemsToGet.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT TOP(5) CalendarDays '
      'FROM CALENDAR '
      'WHERE ((CalendarDays >= GETDATE()) '
      #9'AND (OfficeWorkdays = '#39'Workday'#39'))')
    Left = 208
    Top = 312
  end
  object styRepository: TcxStyleRepository
    Left = 372
    Top = 212
    PixelsPerInch = 96
    object styRed: TcxStyle
      AssignedValues = [svColor]
      Color = 8421631
    end
    object styYellow: TcxStyle
      AssignedValues = [svColor]
      Color = 7340031
    end
    object styOrange: TcxStyle
      AssignedValues = [svColor]
      Color = 3975408
    end
    object styGrey: TcxStyle
      AssignedValues = [svColor]
      Color = clActiveBorder
    end
    object styBlue: TcxStyle
      AssignedValues = [svColor]
      Color = 13891925
    end
  end
  object qryExceptions: TFDQuery
    Connection = dmMTOItemsToGet.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Mfg_Start'
      #9',JD.Committed_Delivery_Date'
      #9',M.ID AS MTONum'
      #9',M.wonum AS WONum'
      #9',MI.ID AS BarCode'
      #9',MI.PartNum'
      #9',MI.PartDescription'
      #9',MI.Qty'
      #9',MI.UOM'
      #9',MI.Received_Date'
      #9',L.LocationCode'
      #9',PT.LocationCode AS ReceivedLocationCode'
      #9',PT.Qty AS ReceivedQty'
      #9',PT.LoggedDate AS ReceivedDateTime'
      #9',GT.LocationCode AS GetLocationCode'
      #9',GT.Qty AS GetQty'
      #9',GT.LoggedDate AS GetDateTime'
      #9',L.Comments'
      
        #9',MS.FAS_Total_PercentComplete * 100.00 As FAS_Total_PercentComp' +
        'lete'
      ' '#9',CASE '
      #9#9'WHEN MS.FAS_Job_TotalQty = 0'
      #9#9#9'OR FAS_Job_TotalQty IS NULL'
      #9#9#9'OR FAS_Job_CompletedQty / FAS_Job_TotalQty = 1'
      #9#9#9'THEN NULL'
      #9#9'ELSE CASE '
      #9#9#9#9'WHEN JobSchedule BETWEEN MS.FAS_Start'
      #9#9#9#9#9#9'AND MS.FAS_END'
      #9#9#9#9#9'THEN '#39'Green'#39
      #9#9#9#9'WHEN JobSchedule >= MS.FAS_Late'
      #9#9#9#9#9'AND JobSchedule <= MS.FAS_Start'
      #9#9#9#9#9'THEN '#39'Yellow'#39
      #9#9#9#9'WHEN JobSchedule < MS.FAS_Late'
      #9#9#9#9#9'THEN '#39'Red'#39
      #9#9#9#9'END'
      #9#9'END AS FAS_HighLight'
      ' '
      'FROM PCJobData JD'
      #9'INNER JOIN MTO M ON M.JobID = JD.ID'
      
        #9'INNER JOIN MTO_Orders MI ON MI.MTO_ID = M.ID AND MI.Parts_Cance' +
        'lledDate IS NULL'
      #9'LEFT OUTER JOIN MTO_Location L ON L.ItemID = MI.ID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT ItemID'
      #9#9#9',LocationCode'
      #9#9#9',SUM(Qty) AS Qty'
      #9#9#9',MAX(LoggedDate) AS LoggedDate'
      #9#9'FROM MTO_Location_Audit'
      #9#9'WHERE PutGetMove IN ('#39'Put'#39','#39'Move In'#39')'
      #9#9'GROUP BY ItemID'
      
        #9#9#9',LocationCode) PT ON PT.ItemID = MI.ID AND PT.LocationCode = ' +
        'L.LocationCode'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT ItemID'
      #9#9#9',LocationCode'
      #9#9#9',SUM(Qty) AS Qty'
      #9#9#9',MAX(LoggedDate) AS LoggedDate'
      #9#9'FROM MTO_Location_Audit'
      #9#9'WHERE PutGetMove IN  ('#39'Get'#39','#39'Move Out'#39')'
      #9#9'GROUP BY ItemID'
      
        #9#9#9',LocationCode) GT ON GT.ItemID = MI.ID AND GT.LocationCode = ' +
        'L.LocationCode'
      #9'LEFT OUTER JOIN'
      ''
      #9#9'(SELECT MTQ.JobID'
      #9#9#9',SUM(MTQ.TotalQty) AS FAS_Job_TotalQty'
      #9#9#9',SUM(MTQ.CompletedQty) AS FAS_Job_CompletedQty'
      #9#9#9',MAX(MSC.Adj_Schedule_Start_Range) AS FAS_Start'
      #9#9#9',MAX(MSC.Adj_Schedule_End_Range) AS FAS_End'
      #9#9#9',MAX(MSC.Running_Late) AS FAS_Late'
      #9#9#9',CASE '
      
        #9#9#9#9'WHEN SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Tota' +
        'lQty / MRL.Baseline_UnitsPerHour END) = 0'
      #9#9#9#9#9'THEN 0'
      #9#9#9#9'ELSE CASE '
      
        #9#9#9#9#9#9'WHEN SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.To' +
        'talQty END) = 0'
      
        #9#9#9#9#9#9#9'OR SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Tot' +
        'alQty END) IS NULL'
      #9#9#9#9#9#9#9'THEN NULL'
      
        #9#9#9#9#9#9'WHEN SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.To' +
        'talQty END) <> 0'
      
        #9#9#9#9#9#9#9'AND SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Co' +
        'mpletedQty END) IS NULL'
      #9#9#9#9#9#9#9'THEN 0'
      
        #9#9#9#9#9#9'ELSE ROUND((SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN' +
        ' MTQ.CompletedQty / MRL.Baseline_UnitsPerHour END) / SUM(CASE WH' +
        'EN MRL.Master_Schedule_ID = 12 THEN MTQ.TotalQty / MRL.Baseline_' +
        'UnitsPerHour END)), 2, 2)'
      #9#9#9#9#9#9'END'
      #9#9#9#9'END AS FAS_Total_PercentComplete'
      #9#9'FROM dbo.Manuf_Task_Quantities AS MTQ'
      
        #9#9#9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborID = ' +
        'MTQ.Task_ID'
      
        #9#9#9'INNER JOIN dbo.Manuf_Master_Schedule_Columns_View AS MSC ON M' +
        'SC.Master_Schedule_ID = MRL.Master_Schedule_ID'
      
        #9#9'WHERE MRL.Master_Schedule_ID IS NOT NULL AND MRL.Master_Schedu' +
        'le_ID = 12'
      #9#9'GROUP BY MTQ.JobID'
      #9#9#9') AS MS ON MS.JobID = JD.ID'
      'WHERE JD.Closed_by_Mfg IS NULL '
      
        #9'AND CONVERT(VARCHAR(10),JD.Committed_Delivery_Date,120) > CONVE' +
        'RT(VARCHAR(10), GETDATE(),120)'#9
      #9'AND (CASE '
      #9#9'WHEN MS.FAS_Job_TotalQty = 0'
      #9#9#9'OR FAS_Job_TotalQty IS NULL'
      #9#9#9'OR FAS_Job_CompletedQty / FAS_Job_TotalQty = 1'
      #9#9#9'THEN NULL'
      #9#9'ELSE CASE '
      #9#9#9#9'WHEN JobSchedule BETWEEN MS.FAS_Start'
      #9#9#9#9#9#9'AND MS.FAS_END'
      #9#9#9#9#9'THEN '#39'Green'#39
      #9#9#9#9'WHEN JobSchedule >= MS.FAS_Late'
      #9#9#9#9#9'AND JobSchedule <= MS.FAS_Start'
      #9#9#9#9#9'THEN '#39'Yellow'#39
      #9#9#9#9'WHEN JobSchedule < MS.FAS_Late'
      #9#9#9#9#9'THEN '#39'Red'#39
      #9#9#9#9'END'
      #9#9'END) IN ('#39'Green'#39','#39'Red'#39','#39'Yellow'#39') '
      #9'AND GT.LoggedDate IS NULL')
    Left = 112
    Top = 416
  end
  object dsExceptions: TDataSource
    DataSet = qryExceptions
    Left = 112
    Top = 472
  end
  object updLocationComments: TFDCommand
    Connection = dmMTOItemsToGet.conMPCS
    CommandText.Strings = (
      'DECLARE @LOCATIONCODE VARCHAR(50) = :LocationCode'
      'DECLARE @ITEMID INT = :ItemID'
      'DECLARE @COMMENTS VARCHAR(250) = :Comments'
      ''
      'IF LEN(@COMMENTS) = 0'
      'BEGIN'
      ' SET @COMMENTS = NULL'
      'END'
      ''
      'UPDATE MTO_Location '
      #9'SET Comments = @COMMENTS'
      'WHERE LocationCode = @LOCATIONCODE'
      #9'AND ItemID = @ITEMID')
    ParamData = <
      item
        Name = 'LOCATIONCODE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ITEMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMMENTS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 424
    Top = 416
  end
  object pmHistory: TPopupMenu
    Left = 248
    Top = 416
    object ScanHistory1: TMenuItem
      Caption = 'Scan History'
      OnClick = ScanHistory1Click
    end
  end
end
