object frmMaterialsDEF: TfrmMaterialsDEF
  Left = 2130
  Top = 175
  Caption = 'MTO Materials Data Entry Form'
  ClientHeight = 467
  ClientWidth = 643
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object cpProductInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 643
    Height = 426
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Product Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 0
    object lblManufacturer: TLabel
      Left = 46
      Top = 36
      Width = 65
      Height = 13
      Caption = 'Manufacturer'
    end
    object lblPartNum: TLabel
      Left = 25
      Top = 90
      Width = 86
      Height = 13
      Caption = 'SKU/Part/Model #'
    end
    object lblName: TLabel
      Left = 43
      Top = 144
      Width = 68
      Height = 13
      Caption = 'Material Name'
    end
    object lblUoM: TLabel
      Left = 90
      Top = 306
      Width = 21
      Height = 13
      Caption = 'UoM'
    end
    object lblDescription: TLabel
      Left = 58
      Top = 171
      Width = 53
      Height = 13
      Caption = 'Description'
    end
    object lblPrimaryVendor: TLabel
      Left = 38
      Top = 198
      Width = 73
      Height = 13
      Caption = 'Primary Vendor'
    end
    object lblSecondaryVendor: TLabel
      Left = 23
      Top = 225
      Width = 88
      Height = 13
      Caption = 'Secondary Vendor'
    end
    object Label8: TLabel
      Left = 93
      Top = 252
      Width = 18
      Height = 13
      Caption = 'Link'
    end
    object Label1: TLabel
      Left = 321
      Top = 36
      Width = 93
      Height = 13
      Caption = 'Special Instructions'
    end
    object Label2: TLabel
      Left = 60
      Top = 333
      Width = 51
      Height = 13
      Caption = 'Stock Item'
    end
    object Label3: TLabel
      Left = 88
      Top = 279
      Width = 23
      Height = 13
      Caption = 'Price'
    end
    object Label4: TLabel
      Left = 74
      Top = 63
      Width = 37
      Height = 13
      Caption = 'Product'
    end
    object Label5: TLabel
      Left = 43
      Top = 117
      Width = 66
      Height = 13
      Caption = 'Material Class'
    end
    object edSKU: TcxDBTextEdit
      Left = 117
      Top = 87
      DataBinding.DataField = 'SKU'
      DataBinding.DataSource = dsMaterials
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 175
    end
    object edUoM: TcxDBTextEdit
      Left = 117
      Top = 303
      DataBinding.DataField = 'UoM'
      DataBinding.DataSource = dsMaterials
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      Width = 92
    end
    object edDescription: TcxDBTextEdit
      Left = 117
      Top = 168
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsMaterials
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 175
    end
    object hlLink: TcxDBHyperLinkEdit
      Left = 117
      Top = 249
      DataBinding.DataField = 'Link'
      DataBinding.DataSource = dsMaterials
      Properties.Alignment.Horz = taCenter
      Properties.Prefix = ''
      TabOrder = 8
      Width = 501
    end
    object cbSpecialOrder: TcxDBCheckBox
      Left = 43
      Top = 357
      Caption = 'Special Order'
      DataBinding.DataField = 'SpecialOrder'
      DataBinding.DataSource = dsMaterials
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      TabOrder = 12
    end
    object cbManufacturer: TcxDBLookupComboBox
      Left = 117
      Top = 33
      DataBinding.DataField = 'ManufacturerID'
      DataBinding.DataSource = dsMaterials
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ManufacturerID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmOptionsPricing.dsManufacturer
      TabOrder = 0
      Width = 175
    end
    object cbProductType: TcxDBLookupComboBox
      Left = 117
      Top = 142
      DataBinding.DataField = 'ProductTypeID'
      DataBinding.DataSource = dsMaterials
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'ProductTypeID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmOptionsPricing.dsProductType
      Properties.OnNewLookupDisplayText = cbProductTypePropertiesNewLookupDisplayText
      TabOrder = 4
      Width = 175
    end
    object cbPrimaryVendor: TcxDBLookupComboBox
      Left = 117
      Top = 195
      DataBinding.DataField = 'PrimaryVendorID'
      DataBinding.DataSource = dsMaterials
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'VendorID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmOptionsPricing.dsPrimaryVendor
      TabOrder = 6
      Width = 175
    end
    object cbSecondaryVendor: TcxDBLookupComboBox
      Left = 117
      Top = 222
      DataBinding.DataField = 'SecondaryVendorID'
      DataBinding.DataSource = dsMaterials
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'VendorID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmOptionsPricing.dsSecondaryVendor
      TabOrder = 7
      Width = 175
    end
    object mSpecialInstructions: TcxDBMemo
      Left = 321
      Top = 55
      DataBinding.DataField = 'SpecialInstructions'
      DataBinding.DataSource = dsMaterials
      TabOrder = 13
      Height = 161
      Width = 297
    end
    object edPrice: TcxDBCurrencyEdit
      Left = 117
      Top = 276
      DataBinding.DataField = 'Price'
      DataBinding.DataSource = dsMaterials
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 92
    end
    object edProduct: TcxDBLookupComboBox
      Left = 117
      Top = 60
      DataBinding.DataField = 'ProductID'
      DataBinding.DataSource = dsMaterials
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ProductID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmOptionsPricing.dsProduct
      TabOrder = 1
      Width = 174
    end
    object cxDBCheckBox1: TcxDBCheckBox
      Left = 48
      Top = 384
      Caption = 'Discontinued'
      DataBinding.DataField = 'Discontinued'
      DataBinding.DataSource = dsMaterials
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 14
    end
    object cbMaterialClassID: TcxDBLookupComboBox
      Left = 117
      Top = 114
      DataBinding.DataField = 'MaterialClassID'
      DataBinding.DataSource = dsMaterials
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmOptionsPricing.dsMaterialClasses
      Properties.OnNewLookupDisplayText = cbProductTypePropertiesNewLookupDisplayText
      TabOrder = 3
      Width = 175
    end
    object cbStockItem: TcxDBImageComboBox
      Left = 117
      Top = 330
      DataBinding.DataField = 'StockItem'
      DataBinding.DataSource = dsMaterials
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
      TabOrder = 11
      Width = 92
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 643
    Height = 41
    Align = alTop
    TabOrder = 1
    DesignSize = (
      643
      41)
    object lbDiscontinued: TLabel
      Left = 488
      Top = 11
      Width = 128
      Height = 19
      Anchors = [akTop, akRight]
      Caption = 'DISCONTINUED'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmOptionsPricing.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnClear: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object datMaterials: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    AfterPost = datMaterialsAfterPost
    CommandText = 'SELECT * FROM _MTO_Material WHERE MaterialID = :MaterialID'#13#10
    Parameters = <
      item
        Name = 'MaterialID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 384
    Top = 320
  end
  object dsMaterials: TDataSource
    DataSet = datMaterials
    Left = 416
    Top = 320
  end
  object alDB: TActionList
    Images = dmOptionsPricing.imgList
    OnUpdate = alDBUpdate
    Left = 432
    Top = 192
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'acNew'
      ImageIndex = 15
      OnExecute = acNewExecute
    end
  end
  object cmdAddProductType: TADOCommand
    CommandText = 
      'DECLARE @NAME VARCHAR(150) = :Name'#13#10'DECLARE @FOUND INT'#13#10#13#10'SET @F' +
      'OUND = (SELECT COUNT(*) FROM _MTO_ProductType WHERE Name = @NAME' +
      ')'#13#10#13#10'IF @FOUND = 0'#13#10'BEGIN'#13#10#9'INSERT INTO _MTO_ProductType VALUES ' +
      '(@NAME)'#13#10'END'
    Connection = dmOptionsPricing.dbMPCS
    Parameters = <
      item
        Name = 'Name'
        Size = -1
        Value = Null
      end>
    Left = 512
    Top = 321
  end
end
