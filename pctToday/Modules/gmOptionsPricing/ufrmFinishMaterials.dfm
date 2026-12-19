object frmFinishMaterials: TfrmFinishMaterials
  Left = 0
  Top = 0
  Caption = 'Finishing Materials'
  ClientHeight = 527
  ClientWidth = 827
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 827
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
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
      object btnCancel: TToolButton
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlFinishMaterials: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 827
    Height = 486
    Align = alClient
    Buttons = []
    Caption = 'Finishing Materials'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 83
      Top = 32
      Width = 11
      Height = 13
      Alignment = taRightJustify
      Caption = 'ID'
    end
    object Label2: TLabel
      Left = 60
      Top = 59
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'Vendor'
    end
    object Label3: TLabel
      Left = 41
      Top = 86
      Width = 53
      Height = 13
      Alignment = taRightJustify
      Caption = 'Description'
      FocusControl = edtDescription
    end
    object Label7: TLabel
      Left = 392
      Top = 86
      Width = 70
      Height = 13
      Caption = 'Additional Info'
      FocusControl = edtAdditionalInfo
    end
    object Label4: TLabel
      Left = 17
      Top = 113
      Width = 77
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Number'
      FocusControl = edtProductNumber
    end
    object Label11: TLabel
      Left = 438
      Top = 113
      Width = 24
      Height = 13
      Caption = 'SMIS'
      FocusControl = edtSMIS
    end
    object Label5: TLabel
      Left = 49
      Top = 140
      Width = 45
      Height = 13
      Alignment = taRightJustify
      Caption = 'Unit Price'
      FocusControl = edtUnitPrice
    end
    object Label6: TLabel
      Left = 248
      Top = 140
      Width = 23
      Height = 13
      Caption = 'UOM'
    end
    object Label12: TLabel
      Left = 39
      Top = 167
      Width = 55
      Height = 13
      Alignment = taRightJustify
      Caption = 'Price of SW'
      FocusControl = edtSWPrice
    end
    object Label13: TLabel
      Left = 42
      Top = 194
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Price of FC'
      FocusControl = edtFCPrice
    end
    object Label9: TLabel
      Left = 53
      Top = 221
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'Min. Qty'
      FocusControl = edtMinQty
    end
    object Label10: TLabel
      Left = 34
      Top = 248
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Reorder Qty'
    end
    object Label8: TLabel
      Left = 66
      Top = 275
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Notes'
    end
    object edtID: TcxDBTextEdit
      Left = 100
      Top = 29
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsFinishMaterials
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 61
    end
    object edtVendor: TcxDBLookupComboBox
      Left = 100
      Top = 56
      DataBinding.DataField = 'Vendor'
      DataBinding.DataSource = dsFinishMaterials
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'Vendor'
      Properties.ListColumns = <
        item
          FieldName = 'Vendor'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsVendor
      TabOrder = 1
      Width = 250
    end
    object edtDescription: TcxDBTextEdit
      Left = 100
      Top = 83
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsFinishMaterials
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 250
    end
    object edtAdditionalInfo: TcxDBTextEdit
      Left = 468
      Top = 83
      DataBinding.DataField = 'AdditionalInfo'
      DataBinding.DataSource = dsFinishMaterials
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 250
    end
    object edtProductNumber: TcxDBTextEdit
      Left = 100
      Top = 110
      DataBinding.DataField = 'ProductNumber'
      DataBinding.DataSource = dsFinishMaterials
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 250
    end
    object edtSMIS: TcxDBTextEdit
      Left = 468
      Top = 110
      DataBinding.DataField = 'SMIS'
      DataBinding.DataSource = dsFinishMaterials
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 250
    end
    object edtUnitPrice: TcxDBCurrencyEdit
      Left = 100
      Top = 137
      DataBinding.DataField = 'UnitPrice'
      DataBinding.DataSource = dsFinishMaterials
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      Width = 121
    end
    object edtUOM: TcxDBLookupComboBox
      Left = 277
      Top = 137
      DataBinding.DataField = 'UOM'
      DataBinding.DataSource = dsFinishMaterials
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'UOM'
      Properties.ListColumns = <
        item
          FieldName = 'UOM'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsUOM
      TabOrder = 7
      Width = 73
    end
    object edtSWPrice: TcxDBCurrencyEdit
      Left = 100
      Top = 164
      DataBinding.DataField = 'SWPrice'
      DataBinding.DataSource = dsFinishMaterials
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      Width = 121
    end
    object edtFCPrice: TcxDBCurrencyEdit
      Left = 100
      Top = 191
      DataBinding.DataField = 'FCPrice'
      DataBinding.DataSource = dsFinishMaterials
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 121
    end
    object edtMinQty: TcxDBTextEdit
      Left = 100
      Top = 218
      DataBinding.DataField = 'MinQty'
      DataBinding.DataSource = dsFinishMaterials
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      Width = 121
    end
    object edtReorderQty: TcxDBCurrencyEdit
      Left = 100
      Top = 245
      DataBinding.DataField = 'ReorderQty'
      DataBinding.DataSource = dsFinishMaterials
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 11
      Width = 121
    end
    object edtNotes: TcxDBMemo
      Left = 100
      Top = 272
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsFinishMaterials
      TabOrder = 12
      Height = 180
      Width = 618
    end
  end
  object datFinishMaterials: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT * '#13#10'FROM FinishingMaterials'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 528
    Top = 280
  end
  object dsFinishMaterials: TDataSource
    DataSet = datFinishMaterials
    Left = 528
    Top = 344
  end
  object alDB: TActionList
    Images = dmOptionsPricing.imgList
    OnUpdate = alDBUpdate
    Left = 424
    Top = 328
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
  object qryVendor: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT Vendor '#13#10'FROM FinishingMaterials '#13#10'ORDER BY Vend' +
      'or'
    Parameters = <>
    Left = 216
    Top = 377
  end
  object dsVendor: TDataSource
    DataSet = qryVendor
    Left = 216
    Top = 441
  end
  object qryUOM: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT UOM '#13#10'FROM FinishingMaterials '#13#10'ORDER BY UOM'
    Parameters = <>
    Left = 592
    Top = 233
  end
  object dsUOM: TDataSource
    DataSet = qryUOM
    Left = 664
    Top = 233
  end
end
