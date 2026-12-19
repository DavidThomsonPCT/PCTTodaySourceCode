object frmProductSolidSurface: TfrmProductSolidSurface
  Left = 2104
  Top = 53
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Product'
  ClientHeight = 841
  ClientWidth = 646
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 646
    Height = 41
    Align = alTop
    TabOrder = 1
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmProducts.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object Separator1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
    object btnAssignVendor: TButton
      Left = 215
      Top = 7
      Width = 75
      Height = 25
      Caption = 'Add Vendor'
      TabOrder = 1
      OnClick = btnAssignVendorClick
    end
    object btnAssignLocation: TButton
      Left = 383
      Top = 7
      Width = 75
      Height = 25
      Caption = 'Add Location'
      TabOrder = 2
      OnClick = btnAssignLocationClick
    end
  end
  object pnlProduct: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 646
    Height = 800
    Align = alClient
    Buttons = []
    Caption = 'Product - Solid Surface'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 0
    object Label14: TLabel
      Left = 48
      Top = 35
      Width = 73
      Height = 13
      Caption = 'PDS Product ID'
    end
    object gbProductInfo: TGroupBox
      Left = 19
      Top = 59
      Width = 600
      Height = 251
      Caption = 'Product Information'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object Label20: TLabel
        Left = 37
        Top = 31
        Width = 65
        Height = 13
        Caption = 'Manufacturer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label21: TLabel
        Left = 59
        Top = 58
        Width = 43
        Height = 13
        Caption = 'MFG SKU'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label22: TLabel
        Left = 11
        Top = 85
        Width = 91
        Height = 13
        Caption = 'MFG Product Name'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 41
        Top = 112
        Width = 61
        Height = 13
        Caption = 'MFG Process'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label16: TLabel
        Left = 38
        Top = 139
        Width = 64
        Height = 13
        Caption = 'Product Type'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 35
        Top = 166
        Width = 67
        Height = 13
        Alignment = taRightJustify
        Caption = 'Product Name'
        FocusControl = edtManufacturerProductName
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 48
        Top = 193
        Width = 54
        Height = 13
        Caption = 'Finish Type'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label18: TLabel
        Left = 47
        Top = 221
        Width = 55
        Height = 13
        Caption = 'Book Match'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edtManufacturer: TcxDBLookupComboBox
        Left = 108
        Top = 28
        DataBinding.DataField = 'ManufacturerID'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ManufacturerID'
        Properties.ListColumns = <
          item
            FieldName = 'ManufacturerName'
          end>
        Properties.ListSource = dsProductManufacturer
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        OnKeyPress = edtManufacturerKeyPress
        Width = 250
      end
      object edtMfgSKU: TcxDBTextEdit
        Left = 108
        Top = 55
        DataBinding.DataField = 'ManufacturerSKU'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        OnKeyPress = edtManufacturerKeyPress
        Width = 250
      end
      object edtMfgProcess: TcxDBComboBox
        Left = 108
        Top = 109
        DataBinding.DataField = 'MfgProcess'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Man made'
          'Natural')
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 3
        OnKeyPress = edtManufacturerKeyPress
        Width = 145
      end
      object edtProductType: TcxDBLookupComboBox
        Left = 108
        Top = 136
        DataBinding.DataField = 'ProductTypeID'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ProductTypeID'
        Properties.ListColumns = <
          item
            FieldName = 'ProductTypeName'
          end>
        Properties.ListSource = dsProductType
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 4
        OnKeyPress = edtManufacturerKeyPress
        Width = 145
      end
      object edtManufacturerProductName: TcxDBTextEdit
        Left = 108
        Top = 82
        DataBinding.DataField = 'ManufacturerProductName'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 2
        OnKeyPress = edtManufacturerKeyPress
        Width = 250
      end
      object edtFinish: TcxDBLookupComboBox
        Left = 108
        Top = 190
        DataBinding.DataField = 'FinishTypeID'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'FinishTypeID'
        Properties.ListColumns = <
          item
            FieldName = 'FinishType'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsFinish
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 6
        OnKeyPress = edtManufacturerKeyPress
        Width = 145
      end
      object edtBookMatch: TcxDBImageComboBox
        Left = 108
        Top = 217
        DataBinding.DataField = 'BookMatch'
        DataBinding.DataSource = dsProduct
        ParentFont = False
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
            Description = 'N/A'
          end>
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 7
        OnKeyPress = edtManufacturerKeyPress
        Width = 145
      end
      object edtProductName: TcxDBLookupComboBox
        Left = 108
        Top = 163
        DataBinding.DataField = 'ProductNameID'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ProductNameID'
        Properties.ListColumns = <
          item
            FieldName = 'ProductName'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsProductName
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 5
        OnKeyPress = edtManufacturerKeyPress
        Width = 250
      end
    end
    object GroupBox1: TGroupBox
      Left = 19
      Top = 316
      Width = 600
      Height = 220
      Caption = 'Product Size'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      object Label17: TLabel
        Left = 43
        Top = 30
        Width = 59
        Height = 13
        Caption = 'Product Size'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label6: TLabel
        Left = 34
        Top = 83
        Width = 68
        Height = 13
        Caption = 'Width - inches'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 29
        Top = 110
        Width = 73
        Height = 13
        Caption = 'Length - inches'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label7: TLabel
        Left = 33
        Top = 56
        Width = 69
        Height = 13
        Caption = 'Thickness - cm'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label11: TLabel
        Left = 52
        Top = 138
        Width = 50
        Height = 13
        Caption = 'Comments'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edtProductSizeType: TcxDBComboBox
        Left = 108
        Top = 27
        DataBinding.DataField = 'ProductSizeType'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Exact'
          'Average')
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        OnKeyPress = edtManufacturerKeyPress
        Width = 145
      end
      object edtWidth: TcxDBCurrencyEdit
        Left = 108
        Top = 80
        DataBinding.DataField = 'Width'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 2
        OnKeyPress = edtManufacturerKeyPress
        Width = 75
      end
      object edtLength: TcxDBCurrencyEdit
        Left = 108
        Top = 107
        DataBinding.DataField = 'Length'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 '#39#39
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 3
        OnKeyPress = edtManufacturerKeyPress
        Width = 75
      end
      object edtThickness: TcxDBCurrencyEdit
        Left = 108
        Top = 53
        DataBinding.DataField = 'Thickness'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 cm'
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        OnKeyPress = edtManufacturerKeyPress
        Width = 75
      end
      object edtComments: TcxDBMemo
        Left = 108
        Top = 135
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 4
        Height = 70
        Width = 477
      end
    end
    object lbProductID: TcxDBLabel
      Left = 127
      Top = 33
      DataBinding.DataField = 'ProductID'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Height = 21
      Width = 121
      AnchorX = 188
    end
    object GroupBox2: TGroupBox
      Left = 19
      Top = 542
      Width = 600
      Height = 243
      Caption = 'Product Cost and Showroom Location'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      object Label19: TLabel
        Left = 51
        Top = 23
        Width = 51
        Height = 13
        Caption = 'PDS Group'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 36
        Top = 50
        Width = 66
        Height = 13
        Caption = 'Vendor Count'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lbVendorCount: TLabel
        Left = 108
        Top = 50
        Width = 71
        Height = 13
        Caption = 'lbVendorCount'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label12: TLabel
        Left = 49
        Top = 76
        Width = 53
        Height = 13
        Caption = 'Vendor List'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lbVendorList: TLabel
        Left = 108
        Top = 76
        Width = 58
        Height = 13
        Caption = 'lbVendorList'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label10: TLabel
        Left = 41
        Top = 206
        Width = 61
        Height = 26
        Alignment = taRightJustify
        Caption = 'Showroom Discontinued'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        WordWrap = True
      end
      object Label1: TLabel
        Left = 30
        Top = 95
        Width = 72
        Height = 26
        Alignment = taRightJustify
        Caption = 'Showroom Location Count'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        WordWrap = True
      end
      object lbLocationCount: TLabel
        Left = 108
        Top = 103
        Width = 77
        Height = 13
        Caption = 'lbLocationCount'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label23: TLabel
        Left = 43
        Top = 125
        Width = 59
        Height = 26
        Alignment = taRightJustify
        Caption = 'Showroom Location List'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        WordWrap = True
      end
      object lbLocationList: TLabel
        Left = 108
        Top = 131
        Width = 64
        Height = 13
        Caption = 'lbLocationList'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label8: TLabel
        Left = 60
        Top = 158
        Width = 43
        Height = 13
        Caption = 'Brochure'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label13: TLabel
        Left = 62
        Top = 185
        Width = 40
        Height = 13
        Caption = 'WebSite'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edtPriceGroup: TcxDBLookupComboBox
        Left = 108
        Top = 20
        DataBinding.DataField = 'PriceGroupID'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ProductPriceGroupID'
        Properties.ListColumns = <
          item
            FieldName = 'ProductPriceGroupCode'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsProductPriceGroup
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        OnKeyPress = edtManufacturerKeyPress
        Width = 145
      end
      object edtDiscontinued: TcxDBDateEdit
        Left = 108
        Top = 209
        DataBinding.DataField = 'Discontinued'
        DataBinding.DataSource = dsProduct
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 3
        Width = 121
      end
      object hlBrochure: TcxDBHyperLinkEdit
        Left = 108
        Top = 155
        DataBinding.DataField = 'WebSite'
        DataBinding.DataSource = dsProductName
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Style.Color = clBtnFace
        TabOrder = 1
        Width = 481
      end
      object hlWebSite: TcxDBHyperLinkEdit
        Left = 108
        Top = 182
        DataBinding.DataField = 'WebSite'
        DataBinding.DataSource = dsProductName
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Style.Color = clBtnFace
        TabOrder = 2
        Width = 481
      end
    end
  end
  object datProduct: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    AfterPost = datProductAfterPost
    OnNewRecord = datProductNewRecord
    CommandText = 'SELECT *'#13#10'FROM Product'#13#10'WHERE ProductID = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 10
      end>
    Left = 320
    Top = 80
  end
  object dsProduct: TDataSource
    DataSet = datProduct
    Left = 392
    Top = 80
  end
  object alDB: TActionList
    Images = dmProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 304
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save changes'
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New Product'
      Hint = 'New Product'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object qryVendorList: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @VENDORLIST VARCHAR(MAX)'#13#10'SELECT @VENDORLIST = COALESCE(' +
      '@VENDORLIST+'#39','#39' ,'#39#39') + V.CompanyName'#13#10'FROM Product P'#13#10#9'INNER JOI' +
      'N ProductVendors PV ON PV.ProductID = P.ProductID'#13#10#9'INNER JOIN m' +
      'pcs.dbo.Vendor V  ON V.VENDORID = PV.VENDORID'#13#10'WHERE P.ProductID' +
      ' = :ProductID'#13#10'SELECT ISNULL(@VENDORLIST,'#39'None'#39')'
    Parameters = <
      item
        Name = 'ProductID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 335
    Top = 639
  end
  object qryProductPriceGroup: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProductPriceGroup'
    Parameters = <>
    Left = 336
    Top = 585
  end
  object dsProductPriceGroup: TDataSource
    DataSet = qryProductPriceGroup
    Left = 448
    Top = 585
  end
  object qryFinish: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProductFinish'#13#10'ORDER BY FinishType'
    Parameters = <>
    Left = 408
    Top = 320
  end
  object dsFinish: TDataSource
    DataSet = qryFinish
    Left = 472
    Top = 320
  end
  object qryProductManufacturer: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM ProductManufacturer'#13#10'ORDER BY ManufacturerName'
    Parameters = <>
    Left = 404
    Top = 145
  end
  object dsProductManufacturer: TDataSource
    DataSet = qryProductManufacturer
    Left = 472
    Top = 161
  end
  object qryProductType: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM ProductType '#13#10'ORDER BY ProductTypeName'
    Parameters = <>
    Left = 376
    Top = 249
  end
  object dsProductType: TDataSource
    DataSet = qryProductType
    Left = 444
    Top = 249
  end
  object qryVendorCount: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS VendorCount'#13#10'FROM Product P'#13#10#9'INNER JOIN Prod' +
      'uctVendors PV ON PV.ProductID = P.ProductID'#13#10'WHERE P.ProductID =' +
      ' :ProductID'#13#10
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 447
    Top = 631
  end
  object qryLocationList: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @LOCATIONLIST VARCHAR(MAX)'#13#10'SELECT @LOCATIONLIST = COALE' +
      'SCE(@LOCATIONLIST+'#39','#39' ,'#39#39') + PL.ProductLocationName'#13#10'FROM Produc' +
      't P'#13#10#9'INNER JOIN ProductLocations PPL ON PPL.ProductID = P.Produ' +
      'ctID'#13#10#9'INNER JOIN ProductLocation PL ON PL.ProductLocationID = P' +
      'PL.ProductLocationID'#13#10'WHERE P.ProductID = :ProductID'#13#10'SELECT ISN' +
      'ULL(@LOCATIONLIST,'#39'None'#39')'
    Parameters = <
      item
        Name = 'ProductID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 335
    Top = 687
  end
  object qryLocationCount: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS LocationCount'#13#10'FROM Product P'#13#10#9'INNER JOIN Pr' +
      'oductLocations PPL ON PPL.ProductID = P.ProductID'#13#10'WHERE P.Produ' +
      'ctID = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 447
    Top = 676
  end
  object qryProductName: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProductName'#13#10'Order By ProductName'
    Parameters = <>
    Left = 355
    Top = 405
  end
  object dsProductName: TDataSource
    DataSet = qryProductName
    Left = 443
    Top = 405
  end
end
