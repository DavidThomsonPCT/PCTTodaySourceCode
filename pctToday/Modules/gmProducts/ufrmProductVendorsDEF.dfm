object frmProductVendorsDEF: TfrmProductVendorsDEF
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Products and Vendors'
  ClientHeight = 338
  ClientWidth = 499
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 499
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmProducts.ButtonImageList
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
    object ToolButton2: TToolButton
      Left = 94
      Top = 0
      Caption = 'ToolButton2'
      ImageIndex = 2
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 129
    Width = 499
    Height = 209
    Align = alClient
    Buttons = []
    Caption = 'Product Vendors'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label3: TLabel
      Left = 128
      Top = 32
      Width = 34
      Height = 13
      Caption = 'Vendor'
    end
    object Label5: TLabel
      Left = 140
      Top = 59
      Width = 22
      Height = 13
      Caption = 'Cost'
      FocusControl = edtCost
    end
    object Label6: TLabel
      Left = 96
      Top = 86
      Width = 66
      Height = 13
      Caption = 'EffectiveDate'
      FocusControl = edtEffectiveDate
    end
    object Label8: TLabel
      Left = 106
      Top = 113
      Width = 56
      Height = 13
      Caption = 'Vendor SKU'
      FocusControl = edtVendorSKU
    end
    object Label10: TLabel
      Left = 22
      Top = 140
      Width = 140
      Height = 13
      Caption = 'Showroom Discontinued Date'
      FocusControl = edtDiscontinuedDate
    end
    object Label11: TLabel
      Left = 96
      Top = 168
      Width = 66
      Height = 13
      Caption = 'Vendor Group'
    end
    object edtCost: TcxDBCurrencyEdit
      Left = 168
      Top = 56
      DataBinding.DataField = 'Cost'
      DataBinding.DataSource = dsProductVendor
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 121
    end
    object edtEffectiveDate: TcxDBDateEdit
      Left = 168
      Top = 83
      DataBinding.DataField = 'EffectiveDate'
      DataBinding.DataSource = dsProductVendor
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 1
      Width = 121
    end
    object edtVendorSKU: TcxDBTextEdit
      Left = 168
      Top = 110
      DataBinding.DataField = 'VendorSKU'
      DataBinding.DataSource = dsProductVendor
      TabOrder = 2
      Width = 200
    end
    object edtDiscontinuedDate: TcxDBDateEdit
      Left = 168
      Top = 137
      DataBinding.DataField = 'VendorDiscontinuedDate'
      DataBinding.DataSource = dsProductVendor
      TabOrder = 3
      Width = 121
    end
    object cbVendorGroup: TcxDBImageComboBox
      Left = 168
      Top = 164
      DataBinding.DataField = 'VendorGroupID'
      DataBinding.DataSource = dsProductVendor
      Properties.Alignment.Horz = taCenter
      Properties.Items = <>
      Properties.OnInitPopup = cbVendorGroupPropertiesInitPopup
      TabOrder = 4
      Width = 121
    end
    object cbVendor: TcxDBImageComboBox
      Left = 168
      Top = 29
      DataBinding.DataField = 'VendorID'
      DataBinding.DataSource = dsProductVendor
      Properties.Alignment.Horz = taCenter
      Properties.Items = <>
      Properties.OnCloseUp = cbVendorPropertiesCloseUp
      TabOrder = 5
      Width = 200
    end
  end
  object pnlProduct: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 499
    Height = 90
    Align = alTop
    Buttons = []
    Caption = 'Product'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 2
    object Label1: TLabel
      Left = 61
      Top = 34
      Width = 41
      Height = 13
      Caption = 'PDS SKU'
      FocusControl = edtProductID
    end
    object Label2: TLabel
      Left = 35
      Top = 60
      Width = 67
      Height = 13
      Caption = 'Product Name'
      FocusControl = edtPCTProductDesc
    end
    object edtProductID: TcxDBTextEdit
      Left = 108
      Top = 31
      DataBinding.DataField = 'ProductID'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 100
    end
    object edtPCTProductDesc: TcxDBTextEdit
      Left = 108
      Top = 58
      DataBinding.DataField = 'ProductName'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 345
    end
  end
  object alDB: TActionList
    Images = dmProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 304
    Top = 112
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
  end
  object datProductVendor: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    OnNewRecord = datProductVendorNewRecord
    CommandText = 
      'SELECT  PS.*'#13#10'FROM ProductVendors PS'#13#10'WHERE PS.ProductID = :Prod' +
      'uctID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 312
    Top = 200
  end
  object dsProductVendor: TDataSource
    DataSet = datProductVendor
    Left = 312
    Top = 256
  end
  object qryVendors: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT V.* '#13#10'FROM mpcs.dbo.Vendor V'#13#10'ORDER BY CompanyName'
    Parameters = <>
    Left = 408
    Top = 197
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 416
    Top = 245
  end
  object qryProduct: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT P.ProductID, PN.ProductName'#13#10'FROM Product P'#13#10#9'INNER JOIN ' +
      'ProductName PN ON PN.ProductNameID = P.ProductNameID'#13#10'WHERE P.Pr' +
      'oductID = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 10
      end>
    Left = 184
    Top = 77
  end
  object dsProduct: TDataSource
    DataSet = qryProduct
    Left = 232
    Top = 77
  end
  object qryVendorGroup: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' VG.VendorGroupID'#13#10#9',VG.VendorGroupName'#13#10#9',VG.VendorID' +
      #13#10#9',V.CompanyName'#13#10'FROM VendorGroup VG'#13#10#9'INNER JOIN mpcs.dbo.Ven' +
      'dor V ON V.VendorID = VG.VendorID'#13#10'ORDER BY V.CompanyName, VG.Ve' +
      'ndorGroupName'
    Parameters = <>
    Left = 40
    Top = 146
  end
  object dspVendorGroup: TDataSetProvider
    DataSet = qryVendorGroup
    Left = 40
    Top = 193
  end
  object cdsVendorGroup: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspVendorGroup'
    Left = 40
    Top = 240
  end
  object dsVendorGroup: TDataSource
    DataSet = cdsVendorGroup
    Left = 40
    Top = 288
  end
end
