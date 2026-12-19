object frmVendorInstallCostDEF: TfrmVendorInstallCostDEF
  Left = 0
  Top = 0
  Caption = 'Vendor Install Cost Data Entry'
  ClientHeight = 217
  ClientWidth = 370
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 370
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 624
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmApplianceCatalog.ButtonImageList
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlVendorInstallCost: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 370
    Height = 176
    Align = alClient
    Buttons = []
    Caption = 'Vendor Install Cost'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 47
    ExplicitWidth = 601
    ExplicitHeight = 370
    object cbVendorID: TcxDBLookupComboBox
      Left = 96
      Top = 24
      DataBinding.DataField = 'VendorID'
      DataBinding.DataSource = dsInstallCost
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'VendorID'
      Properties.ListColumns = <
        item
          FieldName = 'CompanyName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsVendors
      TabOrder = 0
      Width = 200
    end
    object cxLabel1: TcxLabel
      Left = 49
      Top = 25
      Caption = 'Vendor'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 90
    end
    object cxLabel2: TcxLabel
      Left = 55
      Top = 54
      Caption = 'Brand'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 90
    end
    object cbBrand: TcxDBLookupComboBox
      Left = 96
      Top = 53
      DataBinding.DataField = 'BrandID'
      DataBinding.DataSource = dsInstallCost
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'BrandID'
      Properties.ListColumns = <
        item
          FieldName = 'Brand'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBrand
      TabOrder = 3
      Width = 200
    end
    object cxLabel3: TcxLabel
      Left = 62
      Top = 83
      Caption = 'Type'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 90
    end
    object cbType: TcxDBLookupComboBox
      Left = 96
      Top = 82
      DataBinding.DataField = 'TypeID'
      DataBinding.DataSource = dsInstallCost
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'TypeID'
      Properties.ListColumns = <
        item
          FieldName = 'ApplianceType'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsType
      TabOrder = 5
      Width = 200
    end
    object cxLabel4: TcxLabel
      Left = 66
      Top = 112
      Caption = 'Size'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 90
    end
    object cbSize: TcxDBLookupComboBox
      Left = 96
      Top = 111
      DataBinding.DataField = 'Size'
      DataBinding.DataSource = dsInstallCost
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'Size'
      Properties.ListColumns = <
        item
          FieldName = 'Size'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSize
      TabOrder = 7
      Width = 97
    end
    object edtInstallCost: TcxDBCurrencyEdit
      Left = 96
      Top = 140
      DataBinding.DataField = 'Cost'
      DataBinding.DataSource = dsInstallCost
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      Width = 97
    end
    object cxLabel5: TcxLabel
      Left = 62
      Top = 141
      Caption = 'Cost'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 90
    end
  end
  object alDB: TActionList
    Images = dmApplianceCatalog.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 224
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object qryVendors: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'V.VendorID'
      #9',V.CompanyName'
      'FROM Vendor V'
      #9'INNER JOIN VendorProductLines VPL ON VPL.VendorID = V.VendorID '
      #9#9'AND VPL.ProductLineID = 2 '
      #9#9'AND ISNULL(VPL.Labor,0) = 1')
    Left = 112
    Top = 72
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 136
    Top = 72
  end
  object datInstallCost: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'VendorID'
      #9',BrandID'
      #9',TypeID'
      #9',Size'
      #9',Cost'
      'FROM ApplianceVendorInstallCost'
      'WHERE VendorID = :VendorID AND'
      #9'  BrandID = :BrandID AND'
      #9'  TypeID = :TypeID AND'
      #9'  Size = :Size')
    Left = 32
    Top = 120
    ParamData = <
      item
        Name = 'VENDORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BRANDID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SIZE'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsInstallCost: TDataSource
    DataSet = datInstallCost
    Left = 32
    Top = 152
  end
  object qryBrand: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT'
      #9' B.ID AS BrandID'
      #9',B.Brand'
      'FROM ApplianceCatalogBrand B'
      #9'INNER JOIN ApplianceCatalog C ON C.BrandID = B.ID'
      'ORDER BY B.Brand')
    Left = 171
    Top = 102
  end
  object dsBrand: TDataSource
    DataSet = qryBrand
    Left = 195
    Top = 102
  end
  object qryType: TFDQuery
    MasterSource = dsBrand
    MasterFields = 'BrandID'
    Connection = dmApplianceCatalog.conMPCS
    SQL.Strings = (
      'SELECT DISTINCT '
      #9' B.ID AS BrandID'
      #9',T.ID AS TypeID'
      #9',T.ApplianceType'
      'FROM ApplianceCatalog C'
      #9'INNER JOIN ApplianceCatalogBrand B ON B.ID = C.BrandID'
      #9'INNER JOIN ApplianceCatalogType T ON T.ID = C.TypeID'
      'WHERE C.BrandID = :BrandID')
    Left = 243
    Top = 126
    ParamData = <
      item
        Name = 'BRANDID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsType: TDataSource
    DataSet = qryType
    Left = 267
    Top = 126
  end
  object qrySize: TFDQuery
    MasterSource = dsType
    MasterFields = 'TypeID;BrandID'
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT '
      #9' B.ID AS BrandID'
      #9',T.ID AS TypeID'
      #9',C.Size'
      'FROM ApplianceCatalog C'
      #9'INNER JOIN ApplianceCatalogBrand B ON B.ID = C.BrandID'
      #9'INNER JOIN ApplianceCatalogType T ON T.ID = C.TypeID'
      'WHERE B.ID = :BrandID AND T.ID = :TypeID')
    Left = 123
    Top = 150
    ParamData = <
      item
        Name = 'BRANDID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSize: TDataSource
    DataSet = qrySize
    Left = 155
    Top = 150
  end
end
