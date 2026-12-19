object frmProductNameDEF: TfrmProductNameDEF
  Left = 0
  Top = 0
  Caption = 'Product Name'
  ClientHeight = 306
  ClientWidth = 700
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
    Width = 700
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
    object btnNew: TToolButton
      Left = 94
      Top = 0
      Action = acNew
    end
  end
  object pnlProduct: TJvCaptionPanel
    Left = 0
    Top = 121
    Width = 700
    Height = 185
    Align = alClient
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
    TabOrder = 1
    object Label2: TLabel
      Left = 35
      Top = 88
      Width = 67
      Height = 13
      Caption = 'Product Name'
    end
    object Label7: TLabel
      Left = 59
      Top = 115
      Width = 43
      Height = 13
      Caption = 'Brochure'
    end
    object Label8: TLabel
      Left = 62
      Top = 142
      Width = 40
      Height = 13
      Caption = 'WebSite'
    end
    object btnClearBrochure: TSpeedButton
      Left = 555
      Top = 112
      Width = 23
      Height = 21
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000020000000C05031A46110852AB190C76E31D0E89FF1C0E89FF190C
        76E4120852AD06031B4D0000000E000000030000000000000000000000000000
        000301010519130A55A9211593FF2225AEFF2430C2FF2535CBFF2535CCFF2430
        C3FF2225AFFF211594FF140B58B20101051E0000000400000000000000020101
        03151C1270CD2522A6FF2D3DCCFF394BD3FF3445D1FF2939CDFF2839CDFF3344
        D0FF394AD4FF2D3CCDFF2523A8FF1C1270D20101051D00000003000000091912
        5BA72A27AAFF2F41D0FF3541C7FF2726ABFF3137BCFF384AD3FF384BD3FF3137
        BCFF2726ABFF3540C7FF2E40D0FF2927ACFF1A115EB10000000D08061C3D3129
        A2FD2C3CCCFF3842C6FF5F5DBDFFEDEDF8FF8B89CEFF3337B9FF3437B9FF8B89
        CEFFEDEDF8FF5F5DBDFF3741C6FF2B3ACDFF3028A4FF0907204A1E185F9F373B
        BCFF3042D0FF2621A5FFECE7ECFFF5EBE4FFF8F2EEFF9491D1FF9491D1FFF8F1
        EDFFF3E9E2FFECE6EBFF2621A5FF2E3FCFFF343ABEFF201A66B0312A92E03542
        CBFF3446D1FF2C2FB5FF8070ADFFEBDBD3FFF4EAE4FFF7F2EDFFF8F1EDFFF4E9
        E2FFEADAD1FF7F6FACFF2B2EB5FF3144D0FF3040CBFF312A95E53E37AEFA3648
        D0FF374AD3FF3A4ED5FF3234B4FF8A7FB9FFF6ECE7FFF5ECE6FFF4EBE5FFF6EB
        E5FF897DB8FF3233B4FF384BD3FF3547D2FF3446D1FF3E37AEFA453FB4FA4557
        D7FF3B50D5FF4C5FDAFF4343B7FF9189C7FFF7EFE9FFF6EEE9FFF6EFE8FFF7ED
        E8FF9087C5FF4242B7FF495DD8FF394CD4FF3F52D4FF443FB3FA403DA1DC5967
        DAFF5B6EDDFF4F4DBAFF8F89CAFFFBF6F4FFF7F1ECFFEDE1D9FFEDE0D9FFF7F0
        EAFFFAF5F2FF8F89CAFF4E4DB9FF576ADCFF5765D9FF403EA4E12E2D70987C85
        DDFF8798E8FF291D9BFFE5DADEFFF6EEEBFFEDDFDAFF816EA9FF816EA9FFEDDF
        D8FFF4ECE7FFE5D9DCFF291D9BFF8494E7FF7A81DDFF33317BAC111125356768
        D0FC9EACEDFF686FCEFF5646A1FFCCB6BCFF7A68A8FF4C4AB6FF4D4BB7FF7A68
        A8FFCBB5BCFF5646A1FF666DCCFF9BAAEEFF696CD0FD1212273F000000043B3B
        79977D84DFFFA5B6F1FF6D74D0FF2D219BFF5151B9FF8EA2ECFF8EA1ECFF5252
        BBFF2D219BFF6B72D0FFA2B3F0FF8086E0FF404183A700000008000000010303
        050C4E509DBC8087E2FFAEBDF3FFA3B6F1FF9DAFF0FF95A9EEFF95A8EEFF9BAD
        EFFFA2B3F0FFACBCF3FF838AE3FF4F52A0C10303051100000002000000000000
        000100000005323464797378D9F8929CEAFFA1AEEFFFB0BFF3FFB0BFF4FFA2AE
        EFFF939DE9FF7479DAF83234647D000000080000000200000000000000000000
        000000000000000000031213232D40437D935D61B5D07378DFFC7378DFFC5D61
        B5D040437D951212223000000004000000010000000000000000}
      OnClick = btnClearBrochureClick
    end
    object Label16: TLabel
      Left = 38
      Top = 61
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
    object Label1: TLabel
      Left = 21
      Top = 35
      Width = 81
      Height = 13
      Caption = 'Prodyct Name ID'
    end
    object edtProductName: TcxDBTextEdit
      Left = 108
      Top = 85
      DataBinding.DataField = 'ProductName'
      DataBinding.DataSource = dsProductName
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 200
    end
    object btnGetBrochure: TButton
      Left = 596
      Top = 112
      Width = 75
      Height = 21
      Caption = 'Get Brochure'
      TabOrder = 3
      OnClick = btnGetBrochureClick
    end
    object hlBrochure: TcxDBHyperLinkEdit
      Left = 108
      Top = 112
      DataBinding.DataField = 'Brochure'
      DataBinding.DataSource = dsProductName
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Properties.SingleClick = True
      Properties.Prefix = ''
      Style.Color = clBtnFace
      TabOrder = 2
      Width = 450
    end
    object edtWebSite: TcxDBHyperLinkEdit
      Left = 108
      Top = 139
      DataBinding.DataField = 'WebSite'
      DataBinding.DataSource = dsProductName
      Properties.Alignment.Horz = taCenter
      Properties.Prefix = ''
      TabOrder = 4
      Width = 450
    end
    object edtProductType: TcxDBLookupComboBox
      Left = 108
      Top = 58
      DataBinding.DataField = 'ProductTypeID'
      DataBinding.DataSource = dsProductName
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ProductTypeID'
      Properties.ListColumns = <
        item
          FieldName = 'ProductTypeName'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProductType
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Width = 200
    end
    object edtProductNameID: TcxDBTextEdit
      Left = 108
      Top = 31
      DataBinding.DataField = 'ProductNameID'
      DataBinding.DataSource = dsProductName
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 69
    end
  end
  object pnlMFG: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 700
    Height = 82
    Align = alTop
    Buttons = []
    Caption = 'Manufacturer'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 2
    object Label3: TLabel
      Left = 13
      Top = 40
      Width = 65
      Height = 13
      Caption = 'Manufacturer'
    end
    object Label4: TLabel
      Left = 259
      Top = 40
      Width = 46
      Height = 13
      Caption = 'Collection'
    end
    object Label5: TLabel
      Left = 481
      Top = 40
      Width = 29
      Height = 13
      Caption = 'Group'
    end
    object edtManufacturer: TcxDBLookupComboBox
      Left = 84
      Top = 37
      DataBinding.DataField = 'ManufacturerID'
      DataBinding.DataSource = dsMFGProductCollection
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ManufacturerID'
      Properties.ListColumns = <
        item
          FieldName = 'ManufacturerName'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMFG
      Properties.OnChange = cxDBLookupComboBox1PropertiesChange
      TabOrder = 0
      Width = 145
    end
    object edtCollection: TcxDBLookupComboBox
      Left = 311
      Top = 37
      DataBinding.DataField = 'CollectionID'
      DataBinding.DataSource = dsMFGProductCollection
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'CollectionID'
      Properties.ListColumns = <
        item
          FieldName = 'CollectionName'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMFGCollection
      TabOrder = 1
      Width = 145
    end
    object edtGroup: TcxDBLookupComboBox
      Left = 518
      Top = 37
      DataBinding.DataField = 'GroupID'
      DataBinding.DataSource = dsMFGProductGroup
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'GroupID'
      Properties.ListColumns = <
        item
          FieldName = 'GroupName'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMFGGroup
      TabOrder = 2
      Width = 145
    end
  end
  object alDB: TActionList
    Images = dmProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 496
    Top = 72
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
      Caption = 'New Product Name'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datProductName: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM ProductName'#13#10'WHERE ProductNameID = :ProductNameID'
    Parameters = <
      item
        Name = 'ProductNameID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    Left = 128
    Top = 128
  end
  object dsProductName: TDataSource
    DataSet = datProductName
    Left = 320
    Top = 128
  end
  object OpenDialog1: TOpenDialog
    Filter = 'PDF|*.PDF'
    Left = 568
    Top = 73
  end
  object qryProductType: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM ProductType '#13#10'ORDER BY ProductTypeName'
    Parameters = <>
    Left = 368
    Top = 73
  end
  object dsProductType: TDataSource
    DataSet = qryProductType
    Left = 444
    Top = 89
  end
  object datMFGProductCollection: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    CommandText = 
      'SELECT *'#13#10'FROM ManufacturerProductCollection'#13#10'WHERE ProductNameI' +
      'D = :ProductNameID'
    Parameters = <
      item
        Name = 'ProductNameID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 256
    Top = 79
  end
  object dsMFGProductCollection: TDataSource
    DataSet = cdsMFGProductCollection
    Left = 256
    Top = 223
  end
  object qryMFG: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Manufacturer'#13#10'ORDER BY ManufacturerName'
    Parameters = <>
    Left = 392
    Top = 63
  end
  object dsMFG: TDataSource
    DataSet = qryMFG
    Left = 392
    Top = 119
  end
  object qryMFGCollection: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'MC.ManufacturerID'#13#10#9',MC.CollectionID'#13#10#9',C.CollectionNa' +
      'me'#13#10'FROM ManufacturerCollections MC'#13#10#9'INNER JOIN Collections C O' +
      'N C.CollectionID = MC.CollectionID'#13#10'WHERE MC.ManufacturerID = :M' +
      'anufacturerID'
    Parameters = <
      item
        Name = 'ManufacturerID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Value = 1
      end>
    Left = 392
    Top = 191
  end
  object dsMFGCollection: TDataSource
    DataSet = qryMFGCollection
    Left = 392
    Top = 247
  end
  object cdsMFGProductCollection: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspMFGProductCollection'
    OnNewRecord = cdsMFGProductCollectionNewRecord
    Left = 256
    Top = 175
  end
  object dspMFGProductCollection: TDataSetProvider
    DataSet = datMFGProductCollection
    Left = 256
    Top = 127
  end
  object qryMFGGroup: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'MG.ManufacturerID'#13#10#9',MG.GroupID'#13#10#9',G.GroupName'#13#10'FROM M' +
      'anufacturerGroups MG'#13#10#9'INNER JOIN Groups G ON G.GroupID = MG.Gro' +
      'upID'#13#10'WHERE MG.ManufacturerID = :ManufacturerID'
    Parameters = <
      item
        Name = 'ManufacturerID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    Left = 480
    Top = 143
  end
  object dsMFGGroup: TDataSource
    DataSet = qryMFGGroup
    Left = 480
    Top = 199
  end
  object datMFGProductGroup: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    CommandText = 
      'SELECT *'#13#10'FROM ManufacturerProductGroup'#13#10'WHERE ProductNameID = :' +
      'ProductNameID'
    Parameters = <
      item
        Name = 'ProductNameID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 192
    Top = 79
  end
  object dspMFGProductGroup: TDataSetProvider
    DataSet = datMFGProductGroup
    Left = 192
    Top = 127
  end
  object cdsMFGProductGroup: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspMFGProductGroup'
    OnNewRecord = cdsMFGProductGroupNewRecord
    Left = 192
    Top = 175
  end
  object dsMFGProductGroup: TDataSource
    DataSet = cdsMFGProductGroup
    Left = 192
    Top = 223
  end
end
