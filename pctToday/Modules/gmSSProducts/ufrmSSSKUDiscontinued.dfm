object frmSSSKUDiscontinued: TfrmSSSKUDiscontinued
  Left = 0
  Top = 0
  Caption = 'Solid Surface SKU Discontinued'
  ClientHeight = 404
  ClientWidth = 701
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
    Width = 701
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 910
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
    Width = 701
    Height = 117
    Align = alTop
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
    ExplicitWidth = 910
    object Label12: TLabel
      Left = 47
      Top = 56
      Width = 77
      Height = 15
      Alignment = taRightJustify
      Caption = 'Product Name'
      FocusControl = edtProductName
    end
    object Label13: TLabel
      Left = 87
      Top = 27
      Width = 37
      Height = 15
      Alignment = taRightJustify
      Caption = 'Vendor'
      FocusControl = edtVendor
    end
    object Label14: TLabel
      Left = 54
      Top = 85
      Width = 70
      Height = 15
      Alignment = taRightJustify
      Caption = 'Material Type'
      FocusControl = edtMaterialType
    end
    object Label15: TLabel
      Left = 352
      Top = 27
      Width = 65
      Height = 15
      Alignment = taRightJustify
      Caption = 'Pattern Type'
      FocusControl = edtPatternType
    end
    object Label16: TLabel
      Left = 353
      Top = 56
      Width = 64
      Height = 15
      Alignment = taRightJustify
      Caption = 'Book Match'
      FocusControl = edtBookMatch
    end
    object Label17: TLabel
      Left = 355
      Top = 85
      Width = 62
      Height = 15
      Alignment = taRightJustify
      Caption = 'Dimensions'
      FocusControl = edtDimension
    end
    object edtProductName: TcxDBTextEdit
      Left = 130
      Top = 53
      DataBinding.DataField = 'ProductName'
      DataBinding.DataSource = dsProducts
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edtVendor: TcxDBTextEdit
      Left = 130
      Top = 24
      DataBinding.DataField = 'Vendor'
      DataBinding.DataSource = dsProducts
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtMaterialType: TcxDBTextEdit
      Left = 130
      Top = 82
      DataBinding.DataField = 'MaterialType'
      DataBinding.DataSource = dsProducts
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
    object edtPatternType: TcxDBTextEdit
      Left = 423
      Top = 24
      DataBinding.DataField = 'PatternType'
      DataBinding.DataSource = dsProducts
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 175
    end
    object edtBookMatch: TcxDBTextEdit
      Left = 423
      Top = 53
      DataBinding.DataField = 'BookMatch'
      DataBinding.DataSource = dsProducts
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 175
    end
    object edtDimension: TcxDBTextEdit
      Left = 423
      Top = 82
      DataBinding.DataField = 'Dimension'
      DataBinding.DataSource = dsProducts
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 175
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 158
    Width = 701
    Height = 246
    Align = alClient
    Buttons = []
    Caption = 'SKU Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitLeft = 25
    ExplicitTop = 164
    ExplicitWidth = 881
    ExplicitHeight = 253
    object Label3: TLabel
      Left = 41
      Top = 27
      Width = 31
      Height = 15
      Alignment = taRightJustify
      Caption = 'Finish'
    end
    object Label7: TLabel
      Left = 35
      Top = 56
      Width = 37
      Height = 15
      Alignment = taRightJustify
      Caption = 'Length'
      FocusControl = edtLength
    end
    object Label9: TLabel
      Left = 165
      Top = 56
      Width = 51
      Height = 15
      Alignment = taRightJustify
      Caption = 'Thickness'
      FocusControl = edtThickness
    end
    object Label8: TLabel
      Left = 40
      Top = 83
      Width = 32
      Height = 15
      Alignment = taRightJustify
      Caption = 'Width'
      FocusControl = edtWidth
    end
    object Label10: TLabel
      Left = 4
      Top = 111
      Width = 68
      Height = 15
      Alignment = taRightJustify
      Caption = 'Waste Factor'
      FocusControl = edtWasteFactor
    end
    object Label6: TLabel
      Left = 13
      Top = 141
      Width = 59
      Height = 15
      Caption = 'Comments'
      FocusControl = mComments
    end
    object edtFinish: TcxDBTextEdit
      Left = 78
      Top = 24
      DataBinding.DataField = 'Finish'
      DataBinding.DataSource = dsSKU
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 219
    end
    object edtLength: TcxDBCurrencyEdit
      Left = 78
      Top = 53
      DataBinding.DataField = 'Length'
      DataBinding.DataSource = dsSKU
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 75
    end
    object edtThickness: TcxDBTextEdit
      Left = 222
      Top = 53
      DataBinding.DataField = 'Thickness'
      DataBinding.DataSource = dsSKU
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 75
    end
    object edtWidth: TcxDBCurrencyEdit
      Left = 78
      Top = 80
      DataBinding.DataField = 'Width'
      DataBinding.DataSource = dsSKU
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 75
    end
    object edtWasteFactor: TcxDBCurrencyEdit
      Left = 78
      Top = 109
      DataBinding.DataField = 'WasteFactor'
      DataBinding.DataSource = dsSKU
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 75
    end
    object mComments: TcxDBMemo
      Left = 78
      Top = 138
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsSKU
      TabOrder = 5
      Height = 80
      Width = 572
    end
    object GroupBox1: TGroupBox
      Left = 313
      Top = 31
      Width = 337
      Height = 89
      Caption = 'Discontinued'
      TabOrder = 6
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
        DataBinding.DataSource = dsSKU
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 102
      end
      object cbDiscontinuedReasonID: TcxDBLookupComboBox
        Left = 53
        Top = 49
        DataBinding.DataField = 'DiscontinuedReasonID'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Reason'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsReason
        TabOrder = 1
        Width = 261
      end
      object edtDiscontinued: TcxDBDateEdit
        Left = 53
        Top = 20
        DataBinding.DataField = 'Discontinued'
        DataBinding.DataSource = dsSKU
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnChange = edtDiscontinuedPropertiesChange
        TabOrder = 2
        Width = 100
      end
    end
  end
  object alDB: TActionList
    Images = dmSSProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 288
    Top = 312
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
  object datSKU: TFDQuery
    BeforePost = datSKUBeforePost
    Connection = dmSSProducts.conMPCS
    SQL.Strings = (
      'SELECT S.ID'
      #9',S.ProductID'
      #9',S.VendorID'
      #9',S.FinishID'
      #9',F.Description AS Finish'
      #9',S.PatternTypeID'
      #9',S.BookMatchID'
      #9',S.Comments'
      #9',S.Length'
      #9',S.Width'
      #9',S.Thickness'
      #9',S.WasteFactor'
      #9',S.Discontinued'
      #9',S.DiscontinuedBy'
      #9',S.DiscontinuedReasonID'
      'FROM SSSKUs S'
      #9'LEFT OUTER JOIN SSFinishes F ON F.ID = S.FinishID'
      'WHERE S.ID = :SKUID')
    Left = 256
    Top = 65
    ParamData = <
      item
        Name = 'SKUID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 213
      end>
  end
  object dsSKU: TDataSource
    DataSet = datSKU
    Left = 256
    Top = 96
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
  object qryProducts: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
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
      #9',P.Brochure'
      #9',P.WebSite'
      'FROM SSProducts P'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN SSMaterialTypes MT ON MT.ID = P.MaterialTypeID'
      #9'LEFT OUTER JOIN SSDimensions DM ON DM.ID = MT.DimensionID'
      #9'LEFT OUTER JOIN SSBookMatches BM ON BM.ID = MT.BookMatchID'
      #9'LEFT OUTER JOIN SSPatternTypes PT ON PT.ID = P.PatternTypeID'
      'WHERE P.ID = :ProductID')
    Left = 376
    Top = 65
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 5
      end>
  end
  object dsProducts: TDataSource
    DataSet = qryProducts
    Left = 376
    Top = 96
  end
end
