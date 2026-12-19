inherited frmPrecisionMerchandise: TfrmPrecisionMerchandise
  Left = 2104
  Top = 53
  Caption = 'Precision Merchandise'
  ClientHeight = 338
  Menu = MainMenu1
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 319
    ExplicitTop = 757
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 993
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 256
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmPrecisionMerchandise.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 78
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object ToolButton1: TToolButton
        Left = 117
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnExpandAll: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object ToolButton2: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 172
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 219
        Top = 0
        Caption = 'New'
        ImageIndex = 2
        OnClick = btnNewClick
      end
    end
  end
  object grdProducts: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 658
    Height = 278
    Align = alClient
    TabOrder = 2
    RootLevelOptions.DetailTabsPosition = dtpTop
    ExplicitWidth = 993
    ExplicitHeight = 716
    object tvOrders: TcxGridDBTableView
      OnDblClick = tvOrdersDblClick
      OnEditing = tvProductsEditing
      DataController.DataSource = dsOrders
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvOrdersID
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvOrdersCost
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvOrdersTotalQty
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvOrdersID
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvOrdersCost
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvOrdersTotalQty
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.ShowEditButtons = gsebAlways
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPrecisionMerchandise.styOddRow
      OnCustomDrawColumnHeader = tvOrdersCustomDrawColumnHeader
      object tvOrdersID: TcxGridDBColumn
        Caption = 'Order #'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOrdersItemCount: TcxGridDBColumn
        Caption = '# of Items'
        DataBinding.FieldName = 'ItemCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvOrdersTotalQty: TcxGridDBColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOrdersCost: TcxGridDBColumn
        Caption = 'Order Cost'
        DataBinding.FieldName = 'Cost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOrdersOrderedBy: TcxGridDBColumn
        Caption = 'Ordered By'
        DataBinding.FieldName = 'OrderedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOrdersOrderedDate: TcxGridDBColumn
        Caption = 'Ordered Date'
        DataBinding.FieldName = 'OrderedDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOrdersCompleteBy: TcxGridDBColumn
        Caption = 'Complete By'
        DataBinding.FieldName = 'CompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOrdersCompleteDate: TcxGridDBColumn
        Caption = 'Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOrdersReceivedBy: TcxGridDBColumn
        Caption = 'Received By'
        DataBinding.FieldName = 'ReceivedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOrdersReceivedDate: TcxGridDBColumn
        Caption = 'Received Date'
        DataBinding.FieldName = 'ReceivedDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOrdersAllocations: TcxGridDBColumn
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Caption = 'Allocations'
            Default = True
            Kind = bkText
          end>
        Properties.ViewStyle = vsButtonsAutoWidth
        Properties.OnButtonClick = tvOrdersAllocationsPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
    end
    object tvRequests: TcxGridDBTableView
      OnDblClick = tvRequestsDblClick
      OnEditing = tvProductsEditing
      DataController.DataSource = dsRequests
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvRequestsLoggedBy
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvRequestsTotalQty
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvRequestsLoggedBy
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvRequestsTotalQty
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPrecisionMerchandise.styOddRow
      OnCustomDrawColumnHeader = tvOrdersCustomDrawColumnHeader
      object tvRequestsID: TcxGridDBColumn
        Caption = 'Request #'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvRequestsLoggedBy: TcxGridDBColumn
        Caption = 'Request By'
        DataBinding.FieldName = 'RequestBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsLoggedDate: TcxGridDBColumn
        Caption = 'Request Date'
        DataBinding.FieldName = 'RequestDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRequestsItemCount: TcxGridDBColumn
        Caption = '# of Items'
        DataBinding.FieldName = 'ItemCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvRequestsTotalQty: TcxGridDBColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRequestsCompleteBy: TcxGridDBColumn
        Caption = 'Complete By'
        DataBinding.FieldName = 'CompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsCompleteDate: TcxGridDBColumn
        Caption = 'Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvInventory: TcxGridDBTableView
      OnEditing = tvProductsEditing
      DataController.DataSource = dsInventory
      DataController.KeyFieldNames = 'SKUID;LocationID'
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPrecisionMerchandise.styOddRow
      OnCustomDrawColumnHeader = tvOrdersCustomDrawColumnHeader
      object tvInventorySKUID: TcxGridDBColumn
        Caption = 'SKU ID'
        DataBinding.FieldName = 'SKUID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInventoryProduct: TcxGridDBColumn
        DataBinding.FieldName = 'Product'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 190
      end
      object tvInventoryLocationID: TcxGridDBColumn
        Caption = 'Loc. ID'
        DataBinding.FieldName = 'LocationID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInventoryDescription: TcxGridDBColumn
        Caption = 'Location'
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object tvInventoryColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 93
      end
      object tvInventoryID1: TcxGridDBColumn
        DataBinding.FieldName = 'ID-1'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInventoryID2: TcxGridDBColumn
        DataBinding.FieldName = 'ID-2'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInventoryID3: TcxGridDBColumn
        DataBinding.FieldName = 'ID-3'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInventoryID4: TcxGridDBColumn
        DataBinding.FieldName = 'ID-4'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInventoryID5: TcxGridDBColumn
        DataBinding.FieldName = 'ID-5'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInventoryID6: TcxGridDBColumn
        DataBinding.FieldName = 'ID-6'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInventoryID7: TcxGridDBColumn
        DataBinding.FieldName = 'ID-7'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInventoryID8: TcxGridDBColumn
        DataBinding.FieldName = 'ID-8'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInventoryID9: TcxGridDBColumn
        DataBinding.FieldName = 'ID-9'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvOrders: TcxGridLevel
      Caption = 'Orders'
      GridView = tvOrders
    end
    object lvRequests: TcxGridLevel
      Caption = 'Requests'
      GridView = tvRequests
    end
    object lvInventory: TcxGridLevel
      Caption = 'Inventory'
      GridView = tvInventory
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 368
    Top = 0
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 400
    Top = 0
  end
  inherited tmrCheckUpdate: TTimer
    Left = 336
    Top = 0
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 432
    Top = 0
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 304
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 464
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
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
      ReportDocument.CreationDate = 45503.431883402780000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 496
  end
  object MainMenu1: TMainMenu
    Left = 40
    Top = 280
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Products1: TMenuItem
        Caption = 'Products'
        OnClick = Products1Click
      end
      object Colors1: TMenuItem
        Caption = 'Colors'
        OnClick = Colors1Click
      end
      object Sizes1: TMenuItem
        Caption = 'Sizes'
        OnClick = Sizes1Click
      end
      object Locations1: TMenuItem
        Caption = 'Locations'
        OnClick = Locations1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object SKUs1: TMenuItem
        Caption = 'SKUs'
        OnClick = SKUs1Click
      end
    end
  end
  object qryOrders: TFDQuery
    OnNewRecord = qryOrdersNewRecord
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT O.ID'
      
        #9',(SELECT COUNT(ID) FROM OrderItems WHERE OrderID = O.ID) AS Ite' +
        'mCount'
      
        #9',(SELECT SUM(OrderedQty) FROM OrderItems WHERE OrderID = O.ID) ' +
        'AS TotalQty'
      #9',O.Cost'
      #9',O.OrderedBy'
      #9',CAST(O.OrderedDate AS DATE) AS OrderedDate'
      #9',O.CompleteBy'
      #9',CAST(O.CompleteDate AS DATE) AS CompleteDate'
      #9',CAST(O.ReceivedDate AS DATE) AS ReceivedDate'
      #9',O.ReceivedBy'
      'FROM Orders O'
      '')
    Left = 152
    Top = 200
  end
  object dsOrders: TDataSource
    DataSet = qryOrders
    Left = 224
    Top = 200
  end
  object qryRequests: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT R.ID'
      
        #9',(SELECT COUNT(ID) FROM RequestItems WHERE RequestID = R.ID) AS' +
        ' ItemCount'
      
        #9',(SELECT SUM(Qty) FROM RequestItems WHERE RequestID = R.ID) AS ' +
        'TotalQty'
      #9',R.RequestBy'
      #9',R.RequestDate'
      #9',R.CompleteBy'
      #9',R.CompleteDate'
      #9',R.ReceivedDate'
      #9',R.ReceivedBy'
      'FROM Requests R'
      '')
    Left = 152
    Top = 256
  end
  object dsRequests: TDataSource
    DataSet = qryRequests
    Left = 224
    Top = 256
  end
  object qryInventory: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @RECORDS INT = 0'
      'SET @RECORDS = (SELECT COUNT(*) FROM SKULocations)'
      ''
      'IF @RECORDS > 0'
      'BEGIN'
      ''
      #9'DECLARE @SQL NVARCHAR(MAX)'
      #9'DECLARE @SIZES NVARCHAR(MAX) ='
      ''
      #9'STUFF('
      #9'('
      
        #9#9'SELECT '#39',SUM(CASE WHEN SizeID = '#39'+FORMAT(ID,'#39'##'#39')+'#39' THEN Qty E' +
        'ND) AS [ID-'#39'+FORMAT(ID,'#39'##'#39')+'#39'] '#39' '
      #9#9'FROM Sizes FOR XML PATH('#39#39')),1,1,'#39#39');'
      ''
      #9'SET @SQL = '
      
        #9#9#39'SELECT SL.SKUID,SL.LocationID,L.Description,P.Product,P.Color' +
        ', '#39
      #9#9#9'+ISNULL(@SIZES,'#39#39')+'
      #9#9#39'FROM SKULocations SL'
      #9#9#9'INNER JOIN vProducts P ON P.SKUID = SL.SKUID'
      #9#9#9'INNER JOIN Locations L ON L.ID = SL.LocationID'
      
        #9#9#9'GROUP BY SL.SKUID,SL.LocationID,L.Description,P.Product,P.Col' +
        'or,P.SizeID'#39
      ''
      #9'--PRINT @SQL'
      #9'EXEC (@SQL)'
      'END'
      'ELSE'
      'BEGIN'
      #9'SELECT NULL'
      'END')
    Left = 152
    Top = 312
  end
  object dsInventory: TDataSource
    DataSet = qryInventory
    Left = 224
    Top = 312
  end
  object qrySizes: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Sizes')
    Left = 152
    Top = 384
  end
end
