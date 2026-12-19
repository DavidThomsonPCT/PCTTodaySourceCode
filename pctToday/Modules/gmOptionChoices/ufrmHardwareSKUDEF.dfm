object frmHardwareSKUDEF: TfrmHardwareSKUDEF
  Left = 0
  Top = 0
  Caption = 'Hardware SKU DEF'
  ClientHeight = 323
  ClientWidth = 951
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
    Width = 951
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
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 473
    Height = 281
    Align = alLeft
    AutoDrag = False
    Buttons = []
    Caption = 'SKU'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 24
      Top = 24
      Caption = 'Hardware Choice'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 119
    end
    object cxLabel2: TcxLabel
      Left = 30
      Top = 82
      Caption = 'Hardware Finish'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 119
    end
    object cxLabel3: TcxLabel
      Left = 56
      Top = 111
      Caption = 'Part # (old)'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      AnchorX = 119
    end
    object cxLabel4: TcxLabel
      Left = 89
      Top = 198
      Caption = 'Price'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 119
    end
    object edtSKU: TcxDBTextEdit
      Left = 125
      Top = 110
      DataBinding.DataField = 'SKU'
      DataBinding.DataSource = dsSKU
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 164
    end
    object edtPrice: TcxDBCurrencyEdit
      Left = 125
      Top = 197
      DataBinding.DataField = 'Price'
      DataBinding.DataSource = dsSKU
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 121
    end
    object cbHardwareChoiceID: TcxDBLookupComboBox
      Left = 125
      Top = 23
      DataBinding.DataField = 'HardwareChoiceID'
      DataBinding.DataSource = dsSKU
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'StyleSizeCenter'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsChoices
      TabOrder = 0
      Width = 308
    end
    object cbHardwareFinishID: TcxDBLookupComboBox
      Left = 125
      Top = 81
      DataBinding.DataField = 'HardwareFinishID'
      DataBinding.DataSource = dsSKU
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsFinishes
      TabOrder = 2
      Width = 308
    end
    object cxLabel5: TcxLabel
      Left = 15
      Top = 227
      Caption = 'Standard / Custom'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 9
      AnchorX = 119
    end
    object cbStandardCustom: TcxDBComboBox
      Left = 125
      Top = 226
      DataBinding.DataField = 'StandardCustom'
      DataBinding.DataSource = dsSKU
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Standard'
        'Custom')
      TabOrder = 10
      Width = 121
    end
    object cxLabel6: TcxLabel
      Left = 66
      Top = 140
      Caption = '1st Part #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 11
      AnchorX = 119
    end
    object cxLabel7: TcxLabel
      Left = 61
      Top = 169
      Caption = '2nd Part #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
      AnchorX = 119
    end
    object cbHardwareID1: TcxDBLookupComboBox
      Left = 125
      Top = 139
      DataBinding.DataField = 'HardwareID1'
      DataBinding.DataSource = dsSKU
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'PartNumber'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsHardware1
      Properties.OnChange = cbHardwareID1PropertiesChange
      TabOrder = 13
      Width = 164
    end
    object cbHardwareID2: TcxDBLookupComboBox
      Left = 125
      Top = 168
      DataBinding.DataField = 'HardwareID2'
      DataBinding.DataSource = dsSKU
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'PartNumber'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsHardware2
      TabOrder = 14
      Width = 164
    end
    object cxLabel8: TcxLabel
      Left = 30
      Top = 53
      Caption = 'Hardware Finish'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 119
    end
    object edtPCTFinishType: TcxDBTextEdit
      Left = 125
      Top = 52
      DataBinding.DataField = 'PCTFinishType'
      DataBinding.DataSource = dsSKU
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 308
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 473
    Top = 42
    Width = 478
    Height = 281
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Vendor Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel9: TcxLabel
      Left = 78
      Top = 24
      Caption = 'Vendor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 119
    end
    object edtVendor: TcxDBTextEdit
      Left = 125
      Top = 23
      DataBinding.DataField = 'Vendor'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 308
    end
    object cxLabel10: TcxLabel
      Left = 38
      Top = 53
      Caption = 'Product Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 119
    end
    object edtProductName: TcxDBTextEdit
      Left = 125
      Top = 52
      DataBinding.DataField = 'ProductName'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 308
    end
    object cxLabel11: TcxLabel
      Left = 55
      Top = 82
      Caption = 'Description'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 119
    end
    object cxLabel12: TcxLabel
      Left = 91
      Top = 140
      Caption = 'Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 119
    end
    object edtHardwareType: TcxDBTextEdit
      Left = 125
      Top = 139
      DataBinding.DataField = 'HardwareType'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 308
    end
    object cxLabel13: TcxLabel
      Left = 84
      Top = 169
      Caption = 'Finish'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      AnchorX = 119
    end
    object edtHardwareFinish: TcxDBTextEdit
      Left = 125
      Top = 168
      DataBinding.DataField = 'HardwareFinish'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 308
    end
    object cxLabel14: TcxLabel
      Left = 28
      Top = 198
      Caption = 'Center to Center'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 9
      AnchorX = 119
    end
    object edtCenterToCenter: TcxDBTextEdit
      Left = 125
      Top = 197
      DataBinding.DataField = 'CenterToCenter'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 308
    end
    object cxLabel15: TcxLabel
      Left = 78
      Top = 228
      Caption = 'Overall'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 11
      AnchorX = 119
    end
    object edtOverall: TcxDBTextEdit
      Left = 125
      Top = 227
      DataBinding.DataField = 'Overall'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 308
    end
    object mProductDescription: TcxDBMemo
      Left = 125
      Top = 81
      DataBinding.DataField = 'ProductDescription'
      DataBinding.DataSource = dsVendorInfo
      Properties.ScrollBars = ssVertical
      Style.Color = clBtnFace
      Style.ReadOnly = True
      TabOrder = 13
      Height = 52
      Width = 308
    end
  end
  object datSKU: TFDQuery
    AfterOpen = datSKUAfterOpen
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      'SELECT S.*'
      #9',G.Description AS PCTFinishType'
      'FROM mpcs.dbo.ChoiceHardwareSKUs S'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareFinishes F ON F.ID = S.H' +
        'ardwareFinishID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareFinishesGroup G ON G.ID ' +
        '= F.GroupID'
      'WHERE S.ID = :ID')
    Left = 312
    Top = 128
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSKU: TDataSource
    DataSet = datSKU
    Left = 336
    Top = 128
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 10
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 11
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 13
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 10
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 10
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 11
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 13
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 10
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 11
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 13
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmOptions.imgList
    OnUpdate = ActionManager1Update
    Left = 280
    Top = 16
    StyleName = 'Platform Default'
    object acNew: TAction
      Caption = 'New'
      ImageIndex = 13
      OnExecute = acNewExecute
    end
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 10
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 11
      OnExecute = acCancelExecute
    end
  end
  object qryChoices: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT SSC.ID'
      #9',ISNULL(ST.Description,'#39'No Style'#39')+'#39' - '#39
      #9'  + ISNULL(A.Description,'#39'No Knob/Pull'#39')+'#39' - '#39
      #9'   + ISNULL(SZ.Description,'#39'No Size'#39')+'#39' - '#39
      #9'    + ISNULL(CT.Description,'#39'No Center'#39') AS StyleSizeCenter'
      'FROM mpcs.dbo.ChoiceHardwareStyleSizeCenter SSC'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareStyles ST ON ST.ID = SSC' +
        '.StyleID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareSizes SZ ON SZ.ID = SSC.' +
        'SizeID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareCenters CT ON CT.ID = SS' +
        'C.CenterID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareApplications'#9'A ON A.ID =' +
        ' ST.HardwareApplicationID'
      'ORDER BY '
      #9'ISNULL(ST.Description,'#39'No Style'#39')+'#39' - '#39
      #9'  + ISNULL(A.Description,'#39'No Knob/Pull'#39')+'#39' - '#39
      #9'   + ISNULL(SZ.Description,'#39'No Size'#39')+'#39' - '#39
      #9'    + ISNULL(CT.Description,'#39'No Center'#39')')
    Left = 312
    Top = 258
  end
  object dsChoices: TDataSource
    DataSet = qryChoices
    Left = 344
    Top = 258
  end
  object qryFinishes: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ChoiceHardwareFinishes'
      'ORDER BY Description')
    Left = 344
    Top = 90
  end
  object dsFinishes: TDataSource
    DataSet = qryFinishes
    Left = 376
    Top = 90
  end
  object qryHardware1: TFDQuery
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      ' SELECT ID'
      #9',PartNumber'
      'FROM Hardware.dbo.SKUs'
      'ORDER BY PartNumber')
    Left = 416
    Top = 138
  end
  object dsHardware1: TDataSource
    DataSet = qryHardware1
    Left = 416
    Top = 194
  end
  object qryHardware2: TFDQuery
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      ' SELECT ID'
      #9',PartNumber'
      'FROM Hardware.dbo.SKUs'
      'ORDER BY PartNumber')
    Left = 472
    Top = 138
  end
  object dsHardware2: TDataSource
    DataSet = qryHardware2
    Left = 472
    Top = 194
  end
  object qryVendorInfo: TFDQuery
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      'SELECT HS.ID'
      #9',V.CompanyName AS Vendor'
      #9',P.ProductName'
      #9',P.ProductDescription'
      #9',HT.Description AS HardwareType'
      #9',HF.Description AS HardwareFinish'
      #9',PC.CenterToCenter'
      #9',PC.Overall'
      'FROM Hardware.dbo.SKUs HS'
      #9'LEFT OUTER JOIN Hardware.dbo.Products P ON P.ID = HS.ProductID'
      #9'LEFT OUTER JOIN mpcs.dbo.Vendor V ON V.VendorID = HS.VendorID'
      
        #9'LEFT OUTER JOIN Hardware.dbo.ProductChoices PC ON PC.ProductID ' +
        '= HS.ProductID AND PC.ID = HS.ProductChoiceID'
      
        #9'LEFT OUTER JOIN Hardware.dbo.HardwareTypes HT ON HT.ID = PC.Har' +
        'dwareTypeID'
      
        #9'LEFT OUTER JOIN Hardware.dbo.HardwareFinishes HF ON HF.ID = HS.' +
        'ProductFinishID'
      'WHERE HS.ID = :HardwareID1')
    Left = 760
    Top = 170
    ParamData = <
      item
        Name = 'HARDWAREID1'
        DataType = ftInteger
        ParamType = ptInput
        Value = 219
      end>
  end
  object dsVendorInfo: TDataSource
    DataSet = qryVendorInfo
    Left = 752
    Top = 218
  end
end
