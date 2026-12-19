object frmRequestsDEF: TfrmRequestsDEF
  Left = 0
  Top = 0
  Caption = 'Requests'
  ClientHeight = 641
  ClientWidth = 1767
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 1767
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 98
    Width = 1383
    Height = 543
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Request Items'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdItems: TcxGrid
      Left = 1
      Top = 24
      Width = 1375
      Height = 512
      Align = alClient
      TabOrder = 0
      object tvItems: TcxGridDBTableView
        OnCanFocusRecord = tvItemsCanFocusRecord
        OnEditing = tvItemsEditing
        OnEditKeyDown = tvItemsEditKeyDown
        DataController.DataSource = dsItems
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',#'
            Kind = skCount
            Column = tvItemsProductID
          end
          item
            Format = ',#'
            Kind = skSum
            Column = tvItemsQty
          end>
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPrecisionMerchandise.styOddRow
        OnColumnHeaderClick = tvItemsColumnHeaderClick
        object tvItemsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvItemsRequestID: TcxGridDBColumn
          Caption = 'Request ID'
          DataBinding.FieldName = 'RequestID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvItemsSKUID: TcxGridDBColumn
          DataBinding.FieldName = 'SKUID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvItemsProductID: TcxGridDBColumn
          Caption = 'Product'
          DataBinding.FieldName = 'ProductID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ProductID'
          Properties.ListColumns = <
            item
              FieldName = 'Product'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsProducts
          Properties.OnChange = tvItemsProductIDPropertiesChange
          Properties.OnInitPopup = tvItemsProductIDPropertiesInitPopup
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvItemsSizeID: TcxGridDBColumn
          Caption = 'Size'
          DataBinding.FieldName = 'SizeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'SizeID'
          Properties.ListColumns = <
            item
              FieldName = 'Size'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsSizes
          Properties.OnChange = tvItemsSizeIDPropertiesChange
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvItemsColorID: TcxGridDBColumn
          Caption = 'Color'
          DataBinding.FieldName = 'ColorID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ColorID'
          Properties.ListColumns = <
            item
              FieldName = 'Color'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsColors
          Properties.OnChange = tvItemsColorIDPropertiesChange
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvItemsQty: TcxGridDBColumn
          DataBinding.FieldName = 'Qty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvItemsLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvItemsLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvItemsRequestReasonID: TcxGridDBColumn
          Caption = 'Request Reason'
          DataBinding.FieldName = 'RequestReasonID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsReasons
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvItemsRequestFor: TcxGridDBColumn
          Caption = 'Request For'
          DataBinding.FieldName = 'RequestFor'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvItemsLocationID: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'LocationID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsLocations
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvItemsAccounting: TcxGridDBColumn
          Caption = 'In Accounting'
          DataBinding.FieldName = 'Accounting'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',#'
          HeaderAlignmentHorz = taCenter
          Styles.Content = dmPrecisionMerchandise.styLightGray
          Width = 80
        end
        object tvItemsHR: TcxGridDBColumn
          Caption = 'In HR'
          DataBinding.FieldName = 'HR'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',#'
          HeaderAlignmentHorz = taCenter
          Styles.Content = dmPrecisionMerchandise.styLightGray
          Width = 80
        end
      end
      object lvItems: TcxGridLevel
        GridView = tvItems
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 1767
    Height = 56
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Requests'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel3: TcxLabel
      Left = 12
      Top = 24
      Caption = 'Request #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 68
    end
    object edtID: TcxDBCurrencyEdit
      Left = 74
      Top = 24
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsRequests
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '#'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 71
    end
    object cxLabel4: TcxLabel
      Left = 165
      Top = 24
      Caption = 'Request Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 238
    end
    object edtRequestDate: TcxDBDateEdit
      Left = 244
      Top = 23
      DataBinding.DataField = 'RequestDate'
      DataBinding.DataSource = dsRequests
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 3
      Width = 121
    end
    object cxLabel5: TcxLabel
      Left = 388
      Top = 24
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 405
    end
    object edtRequestBy: TcxDBTextEdit
      Left = 411
      Top = 23
      DataBinding.DataField = 'RequestBy'
      DataBinding.DataSource = dsRequests
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 93
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 1383
    Top = 98
    Width = 384
    Height = 543
    Align = alRight
    AutoDrag = False
    Buttons = []
    Caption = 'Stock'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdStock: TcxGrid
      Left = 1
      Top = 24
      Width = 376
      Height = 512
      Align = alClient
      TabOrder = 0
      object tvStock: TcxGridDBTableView
        DataController.DataSource = dsStockList
        OptionsView.GroupByBox = False
        object tvStockProductID: TcxGridDBColumn
          DataBinding.FieldName = 'ProductID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          Width = 55
        end
        object tvStockSize: TcxGridDBColumn
          DataBinding.FieldName = 'Size'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 92
        end
        object tvStockColor: TcxGridDBColumn
          DataBinding.FieldName = 'Color'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 106
        end
        object tvStockSizeID: TcxGridDBColumn
          DataBinding.FieldName = 'SizeID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          Width = 55
        end
        object tvStockColorID: TcxGridDBColumn
          DataBinding.FieldName = 'ColorID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          Width = 55
        end
        object tvStockAccounting: TcxGridDBColumn
          DataBinding.FieldName = 'Accounting'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvStockHR: TcxGridDBColumn
          DataBinding.FieldName = 'HR'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvStock: TcxGridLevel
        GridView = tvStock
      end
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmPrecisionMerchandise.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 400
    Top = 160
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object datItems: TFDQuery
    BeforePost = datItemsBeforePost
    AfterPost = datItemsAfterPost
    OnNewRecord = datItemsNewRecord
    Connection = dmPrecisionMerchandise.conMerch
    SQL.Strings = (
      'SELECT *'
      'FROM RequestItems'
      'WHERE RequestID = :RequestID')
    Left = 80
    Top = 248
    ParamData = <
      item
        Name = 'REQUESTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datItemsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datItemsRequestID: TIntegerField
      FieldName = 'RequestID'
      Origin = 'RequestID'
    end
    object datItemsSKUID: TIntegerField
      FieldName = 'SKUID'
      Origin = 'SKUID'
    end
    object datItemsProductID: TIntegerField
      FieldName = 'ProductID'
      Origin = 'ProductID'
    end
    object datItemsSizeID: TIntegerField
      FieldName = 'SizeID'
      Origin = 'SizeID'
    end
    object datItemsColorID: TIntegerField
      FieldName = 'ColorID'
      Origin = 'ColorID'
    end
    object datItemsQty: TIntegerField
      FieldName = 'Qty'
      Origin = 'Qty'
    end
    object datItemsLoggedBy: TStringField
      FieldName = 'LoggedBy'
      Origin = 'LoggedBy'
      Size = 50
    end
    object datItemsLoggedDate: TSQLTimeStampField
      FieldName = 'LoggedDate'
      Origin = 'LoggedDate'
    end
    object datItemsLocationID: TIntegerField
      FieldName = 'LocationID'
      Origin = 'LocationID'
    end
    object datItemsRequestReasonID: TIntegerField
      FieldName = 'RequestReasonID'
      Origin = 'RequestReasonID'
    end
    object datItemsRequestFor: TStringField
      FieldName = 'RequestFor'
      Origin = 'RequestFor'
      Size = 500
    end
    object datItemsCompleteBy: TStringField
      FieldName = 'CompleteBy'
      Origin = 'CompleteBy'
      Size = 50
    end
    object datItemsCompleteDate: TSQLTimeStampField
      FieldName = 'CompleteDate'
      Origin = 'CompleteDate'
    end
    object datItemsAccounting: TIntegerField
      FieldKind = fkLookup
      FieldName = 'Accounting'
      LookupDataSet = qryStock
      LookupKeyFields = 'SKUID'
      LookupResultField = 'Accounting'
      KeyFields = 'SKUID'
      ProviderFlags = []
      ReadOnly = True
      Lookup = True
    end
    object datItemsHR: TIntegerField
      FieldKind = fkLookup
      FieldName = 'HR'
      LookupDataSet = qryStock
      LookupKeyFields = 'SKUID'
      LookupResultField = 'HR'
      KeyFields = 'SKUID'
      ProviderFlags = []
      ReadOnly = True
      Lookup = True
    end
  end
  object dsItems: TDataSource
    DataSet = datItems
    Left = 112
    Top = 248
  end
  object qryReasons: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM RequestReasons'
      'ORDER BY Description')
    Left = 696
    Top = 264
  end
  object dsReasons: TDataSource
    DataSet = qryReasons
    Left = 728
    Top = 264
  end
  object qryLocations: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Locations'
      'ORDER BY Description')
    Left = 696
    Top = 320
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 728
    Top = 320
  end
  object qryProducts: TFDQuery
    DetailFields = 'ProductID'
    Connection = dmPrecisionMerchandise.conMerch
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT'
      #9'ProductID'
      #9',Product'
      'FROM vProducts'
      '')
    Left = 296
    Top = 257
  end
  object dsProducts: TDataSource
    DataSet = qryProducts
    Left = 328
    Top = 257
  end
  object qrySizes: TFDQuery
    Filtered = True
    DetailFields = 'ProductID;SizeID'
    Connection = dmPrecisionMerchandise.conMerch
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT'
      #9'ProductID'
      #9',SizeID'
      #9',Size'
      'FROM vProducts'
      '')
    Left = 296
    Top = 305
  end
  object dsSizes: TDataSource
    DataSet = qrySizes
    Left = 328
    Top = 305
  end
  object qryColors: TFDQuery
    Filtered = True
    DetailFields = 'ProductID;ColorID'
    Connection = dmPrecisionMerchandise.conMerch
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ColorID'
      #9',Color'
      #9',ProductID'
      #9',SizeID'
      'FROM vProducts'
      '')
    Left = 296
    Top = 361
  end
  object dsColors: TDataSource
    DataSet = qryColors
    Left = 328
    Top = 361
  end
  object qryLookupSKUID: TFDQuery
    Filtered = True
    DetailFields = 'ProductID;ColorID'
    Connection = dmPrecisionMerchandise.conMerch
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ColorID'
      #9',ProductID'
      #9',SizeID'
      #9',SKUID'
      'FROM vProducts'
      '')
    Left = 536
    Top = 265
  end
  object qryGetLocationID: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT CASE '
      #9'WHEN Department = '#39'Accounting'#39' THEN 1  '
      #9'WHEN Department = '#39'HR'#39' THEN 2'
      #9'ELSE 0 END AS LocationID'
      'FROM HR.dbo.vEmployeeList '
      'WHERE PCTUserID = :UserID')
    Left = 528
    Top = 322
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = 'BrandieS'
      end>
  end
  object updSKULocationQty: TFDCommand
    Connection = dmPrecisionMerchandise.conMerch
    CommandText.Strings = (
      'DECLARE @SKUID INT = :SKUID'
      'DECLARE @LOCATIONID INT = :LocationID'
      'DECLARE @QTY INT = :Qty'
      ''
      'UPDATE SKULocations SET Qty = Qty - @QTY'
      'WHERE SKUID = @SKUID AND LocationID = @LOCATIONID')
    ParamData = <
      item
        Name = 'SKUID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOCATIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'QTY'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 528
    Top = 410
  end
  object datRequests: TFDQuery
    AfterPost = datRequestsAfterPost
    OnNewRecord = datRequestsNewRecord
    Connection = dmPrecisionMerchandise.conMerch
    SQL.Strings = (
      'SELECT *'
      'FROM Requests'
      'WHERE ID = :RequestID')
    Left = 64
    Top = 178
    ParamData = <
      item
        Name = 'REQUESTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsRequests: TDataSource
    DataSet = datRequests
    Left = 96
    Top = 178
  end
  object qryStockList: TFDQuery
    Filtered = True
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ProductID, P.SizeID, P.ColorID, P.Size, P.Color'
      #9',SUM(CASE WHEN S.LocationID = 1 THEN Qty END) AS Accounting'#9
      #9',SUM(CASE WHEN S.LocationID = 2 THEN Qty END) AS HR'#9
      'FROM SKULocations S'
      #9'INNER JOIN vProducts P ON P.SKUID = S.SKUID'
      'GROUP BY P.ProductID, P.SizeID, P.ColorID, P.Size, P.Color')
    Left = 1511
    Top = 298
  end
  object dsStockList: TDataSource
    DataSet = qryStockList
    Left = 1511
    Top = 354
  end
  object qryStock: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT S.SKUID'
      #9',SUM(CASE WHEN S.LocationID = 1 THEN Qty END) AS Accounting'#9
      #9',SUM(CASE WHEN S.LocationID = 2 THEN Qty END) AS HR'#9
      'FROM SKULocations S'
      'GROUP BY SKUID'
      '')
    Left = 104
    Top = 426
  end
  object dsStock: TDataSource
    DataSet = qryStock
    Left = 104
    Top = 482
  end
end
