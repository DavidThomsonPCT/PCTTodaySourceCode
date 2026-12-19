object frmVendorAddressDEF: TfrmVendorAddressDEF
  Left = 0
  Top = 0
  Caption = 'Address DEF'
  ClientHeight = 303
  ClientWidth = 573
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
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 573
    Height = 44
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 280
      Height = 42
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmVendor.imgList
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object tbSeparator1: TToolButton
        Left = 0
        Top = 0
        Width = 10
        Caption = 'tbSeparator1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 10
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 51
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 92
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 100
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlVendorAddress: TJvCaptionPanel
    Left = 0
    Top = 44
    Width = 573
    Height = 259
    Align = alClient
    Buttons = []
    Caption = 'Vendor Address'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label2: TLabel
      Left = 88
      Top = 57
      Width = 40
      Height = 15
      Alignment = taRightJustify
      Caption = 'Street #'
      FocusControl = edtStreetNumber
    end
    object Label3: TLabel
      Left = 208
      Top = 57
      Width = 65
      Height = 15
      Caption = 'Street Name'
      FocusControl = edtStreetName
    end
    object Label4: TLabel
      Left = 52
      Top = 86
      Width = 76
      Height = 15
      Alignment = taRightJustify
      Caption = 'Suite / PO Box'
      FocusControl = edtSuitePOBox
    end
    object Label5: TLabel
      Left = 107
      Top = 115
      Width = 21
      Height = 15
      Alignment = taRightJustify
      Caption = 'City'
    end
    object Label6: TLabel
      Left = 306
      Top = 115
      Width = 26
      Height = 15
      Alignment = taRightJustify
      Caption = 'State'
      FocusControl = edtState
    end
    object Label7: TLabel
      Left = 400
      Top = 115
      Width = 17
      Height = 15
      Alignment = taRightJustify
      Caption = 'Zip'
      FocusControl = edtZip
    end
    object Label8: TLabel
      Left = 82
      Top = 144
      Width = 46
      Height = 15
      Alignment = taRightJustify
      Caption = 'Web Site'
    end
    object Label10: TLabel
      Left = 54
      Top = 173
      Width = 74
      Height = 15
      Alignment = taRightJustify
      Caption = 'Main Phone #'
      FocusControl = edtMainPhone
    end
    object Label15: TLabel
      Left = 72
      Top = 218
      Width = 56
      Height = 15
      Alignment = taRightJustify
      Caption = 'Logged By'
    end
    object Label16: TLabel
      Left = 234
      Top = 218
      Width = 67
      Height = 15
      Alignment = taRightJustify
      Caption = 'Logged Date'
    end
    object Label1: TLabel
      Left = 47
      Top = 28
      Width = 81
      Height = 15
      Alignment = taRightJustify
      Caption = 'Location Name'
      FocusControl = edtLocationName
    end
    object edtStreetNumber: TcxDBTextEdit
      Tag = 1
      Left = 134
      Top = 54
      DataBinding.DataField = 'StreetNumber'
      DataBinding.DataSource = dsAddress
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 57
    end
    object edtStreetName: TcxDBTextEdit
      Tag = 1
      Left = 279
      Top = 54
      DataBinding.DataField = 'StreetName'
      DataBinding.DataSource = dsAddress
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 230
    end
    object edtSuitePOBox: TcxDBTextEdit
      Tag = 1
      Left = 134
      Top = 83
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsAddress
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 83
    end
    object edtState: TcxDBTextEdit
      Tag = 1
      Left = 338
      Top = 112
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsAddress
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      OnExit = edtStateExit
      Width = 44
    end
    object edtZip: TcxDBTextEdit
      Tag = 1
      Left = 423
      Top = 112
      DataBinding.DataField = 'ZipCode'
      DataBinding.DataSource = dsAddress
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 86
    end
    object edtWebSite: TcxDBHyperLinkEdit
      Tag = 3
      Left = 134
      Top = 141
      DataBinding.DataField = 'WebSite'
      DataBinding.DataSource = dsAddress
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Properties.UsePrefix = upNever
      TabOrder = 8
      Width = 375
    end
    object edtMainPhone: TcxDBTextEdit
      Tag = 1
      Left = 134
      Top = 170
      DataBinding.DataField = 'MainPhone'
      DataBinding.DataSource = dsAddress
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 121
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 134
      Top = 215
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsAddress
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 75
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 307
      Top = 215
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsAddress
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 75
    end
    object edtLocationName: TcxDBTextEdit
      Tag = 1
      Left = 134
      Top = 25
      DataBinding.DataField = 'LocationName'
      DataBinding.DataSource = dsAddress
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 375
    end
    object cbCity: TcxDBLookupComboBox
      Left = 134
      Top = 112
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dsAddress
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'City'
      Properties.ListColumns = <
        item
          FieldName = 'City'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCities
      TabOrder = 5
      Width = 155
    end
    object edtCity: TcxDBTextEdit
      Left = 134
      Top = 112
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dsAddress
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      Width = 155
    end
  end
  object datAddress: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    AfterOpen = datAddressAfterOpen
    OnNewRecord = datAddressNewRecord
    CommandText = 
      'SELECT ID'#13#10'      ,VendorID'#13#10'      ,LocationName'#13#10'      ,StreetNu' +
      'mber'#13#10'      ,StreetName'#13#10'      ,SuitePOBox'#13#10'      ,City'#13#10'      ,' +
      'State'#13#10'      ,ZipCode'#13#10'      ,MainPhone'#13#10'      ,WebSite'#13#10'      ,' +
      'Contact'#13#10'      ,Comment'#13#10'      ,LoggedBy'#13#10'      ,LoggedDate'#13#10'FRO' +
      'M VendorAddresses'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    Left = 57
    Top = 101
  end
  object dsAddress: TDataSource
    DataSet = datAddress
    Left = 56
    Top = 136
  end
  object qryCities: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT City '#13#10'FROM Cities '#13#10'ORDER BY City'
    Parameters = <>
    Left = 328
    Top = 8
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 328
    Top = 40
  end
  object alDB: TActionList
    Images = dmVendor.imgList
    OnUpdate = alDBUpdate
    Left = 264
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 12
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 13
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      Enabled = False
      ImageIndex = 1
      OnExecute = acNewExecute
    end
  end
end
