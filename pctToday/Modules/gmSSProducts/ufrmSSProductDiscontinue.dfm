object frmSSProductDiscontinue: TfrmSSProductDiscontinue
  Left = 0
  Top = 0
  Caption = 'Solid Surface Discontinue Product'
  ClientHeight = 383
  ClientWidth = 607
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 607
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 603
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmSSProducts.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 607
    Height = 342
    Align = alClient
    Buttons = []
    Caption = 'Product Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 603
    ExplicitHeight = 341
    object Label12: TLabel
      Left = 23
      Top = 56
      Width = 77
      Height = 15
      Alignment = taRightJustify
      Caption = 'Product Name'
      FocusControl = edtProductName
    end
    object Label13: TLabel
      Left = 63
      Top = 27
      Width = 37
      Height = 15
      Alignment = taRightJustify
      Caption = 'Vendor'
      FocusControl = edtVendor
    end
    object Label14: TLabel
      Left = 30
      Top = 85
      Width = 70
      Height = 15
      Alignment = taRightJustify
      Caption = 'Material Type'
      FocusControl = edtMaterialType
    end
    object Label15: TLabel
      Left = 328
      Top = 27
      Width = 65
      Height = 15
      Alignment = taRightJustify
      Caption = 'Pattern Type'
      FocusControl = edtPatternType
    end
    object Label16: TLabel
      Left = 329
      Top = 56
      Width = 64
      Height = 15
      Alignment = taRightJustify
      Caption = 'Book Match'
      FocusControl = edtBookMatch
    end
    object Label17: TLabel
      Left = 331
      Top = 85
      Width = 62
      Height = 15
      Alignment = taRightJustify
      Caption = 'Dimensions'
      FocusControl = edtDimension
    end
    object Label3: TLabel
      Left = 43
      Top = 133
      Width = 57
      Height = 15
      Alignment = taRightJustify
      Caption = 'SKU Count'
      FocusControl = edtMaterialType
    end
    object Label4: TLabel
      Left = 18
      Top = 164
      Width = 82
      Height = 15
      Alignment = taRightJustify
      Caption = 'Location Count'
      FocusControl = edtMaterialType
    end
    object Label5: TLabel
      Left = 151
      Top = 210
      Width = 295
      Height = 15
      Caption = 'This will set all SKU'#39's for this Product to Discontinued'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtProductName: TcxDBTextEdit
      Left = 106
      Top = 53
      DataBinding.DataField = 'ProductName'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtVendor: TcxDBTextEdit
      Left = 106
      Top = 24
      DataBinding.DataField = 'Vendor'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
    object edtMaterialType: TcxDBTextEdit
      Left = 106
      Top = 82
      DataBinding.DataField = 'MaterialType'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 200
    end
    object edtPatternType: TcxDBTextEdit
      Left = 399
      Top = 24
      DataBinding.DataField = 'PatternType'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 175
    end
    object edtBookMatch: TcxDBTextEdit
      Left = 399
      Top = 53
      DataBinding.DataField = 'BookMatch'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 175
    end
    object edtDimension: TcxDBTextEdit
      Left = 399
      Top = 82
      DataBinding.DataField = 'Dimension'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 175
    end
    object GroupBox1: TGroupBox
      Left = 130
      Top = 231
      Width = 337
      Height = 89
      Caption = 'Discontinued'
      TabOrder = 0
      object Label11: TLabel
        Left = 23
        Top = 23
        Width = 24
        Height = 15
        Alignment = taRightJustify
        Caption = 'Date'
      end
      object Label1: TLabel
        Left = 193
        Top = 23
        Width = 13
        Height = 15
        Alignment = taRightJustify
        Caption = 'By'
      end
      object Label2: TLabel
        Left = 9
        Top = 52
        Width = 38
        Height = 15
        Alignment = taRightJustify
        Caption = 'Reason'
      end
      object edtDiscontinuedBy: TcxDBTextEdit
        Left = 212
        Top = 20
        DataBinding.DataField = 'DiscontinuedBy'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 102
      end
      object cbDiscontinuedReasonID: TcxDBLookupComboBox
        Left = 53
        Top = 49
        DataBinding.DataField = 'DiscontinuedReasonID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Reason'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsReason
        TabOrder = 2
        Width = 261
      end
      object edtDiscontinued: TcxDBDateEdit
        Left = 53
        Top = 20
        DataBinding.DataField = 'Discontinued'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnChange = edtDiscontinuedPropertiesChange
        TabOrder = 0
        Width = 100
      end
    end
    object edtSKUCount: TcxCurrencyEdit
      Left = 106
      Top = 130
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 71
    end
    object edtLocationCount: TcxCurrencyEdit
      Left = 106
      Top = 159
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 71
    end
  end
  object alDB: TActionList
    Images = dmSSProducts.ButtonImageList
    Left = 232
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object qryReason: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SSDiscontinuedReasons'
      'ORDER BY Reason ')
    Left = 320
    Top = 65
  end
  object dsReason: TDataSource
    DataSet = qryReason
    Left = 320
    Top = 96
  end
  object datProduct: TFDQuery
    BeforePost = datProductBeforePost
    AfterPost = datProductAfterPost
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.VendorID'
      #9',V.CompanyName AS Vendor'
      #9',P.MaterialTypeID'
      #9',MT.Description AS MatertialType'
      #9',DM.Description AS Dimension'
      #9',P.PricingGroupID'
      #9',P.PatternTypeID'
      #9',PT.Description AS PatternType'
      #9',BM.Description AS BookMatch'
      #9',P.ProductName'
      #9',P.Description'
      #9',P.Discontinued'
      #9',P.DiscontinuedBy'
      #9',P.DiscontinuedReasonID'
      'FROM SSProducts P'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN SSMaterialTypes MT ON MT.ID = P.MaterialTypeID'
      #9'LEFT OUTER JOIN SSDimensions DM ON DM.ID = MT.DimensionID'
      #9'LEFT OUTER JOIN SSBookMatches BM ON BM.ID = MT.BookMatchID'
      #9'LEFT OUTER JOIN SSPatternTypes PT ON PT.ID = P.PatternTypeID'
      'WHERE P.ID = :ProductID')
    Left = 216
    Top = 169
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 5
      end>
  end
  object dsProduct: TDataSource
    DataSet = datProduct
    Left = 288
    Top = 168
  end
  object qrySKUCount: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(S.ID) AS SKUCount'
      'FROM SSProducts P'
      
        #9'INNER JOIN SSSKUs S ON S.ProductID = P.ID AND S.Discontinued IS' +
        ' NULL'
      'WHERE P.ID = :ProductID'
      '')
    Left = 424
    Top = 81
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSKUCount: TDataSource
    DataSet = qrySKUCount
    Left = 424
    Top = 113
  end
  object qryLocationCount: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(L.LocationID) AS LocationCount'
      'FROM SSProducts P'
      
        #9'INNER JOIN SSSKUs S ON S.ProductID = P.ID AND S.Discontinued IS' +
        ' NULL'
      
        #9'INNER JOIN PLSKULocation L ON L.SKUID = S.ID AND L.ProductLineI' +
        'D = 3'
      'WHERE P.ID = :ProductID')
    Left = 480
    Top = 81
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsLocationCount: TDataSource
    DataSet = qryLocationCount
    Left = 480
    Top = 113
  end
  object updDiscontinueSKUs: TFDCommand
    Connection = dmSSProducts.conMPCS
    CommandText.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @REASONID INT = :ReasonID'
      'DECLARE @DISCONTINUEDDATE DATETIME = :DiscontinuedDate'
      ''
      'UPDATE SSSKUs '
      
        #9'SET Discontinued = @DISCONTINUEDDATE, DiscontinuedBy = @USERID ' +
        ', DiscontinuedReasonID = @REASONID'
      'FROM SSProducts P'
      
        #9'INNER JOIN SSSKUs S ON S.ProductID = P.ID AND S.Discontinued IS' +
        ' NULL'
      'WHERE P.ID = @PRODUCTID')
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REASONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DISCONTINUEDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    Left = 464
    Top = 185
  end
end
