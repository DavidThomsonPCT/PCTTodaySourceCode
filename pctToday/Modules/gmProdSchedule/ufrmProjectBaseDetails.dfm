object frmProjectBaseDetails: TfrmProjectBaseDetails
  Left = 0
  Top = 0
  Caption = 'Project Base Details'
  ClientHeight = 528
  ClientWidth = 608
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
    Width = 608
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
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
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 608
    Height = 487
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Project Base House Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitTop = 46
    ExplicitHeight = 610
    object cxLabel1: TcxLabel
      Left = 65
      Top = 24
      Caption = 'Bid Revision'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 133
    end
    object cxLabel2: TcxLabel
      Left = 45
      Top = 53
      Caption = 'Interior Material'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 133
    end
    object edtBidRevision: TcxDBTextEdit
      Left = 139
      Top = 23
      DataBinding.DataField = 'FileName'
      DataBinding.DataSource = dsBidRevision
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 310
    end
    object cxLabel3: TcxLabel
      Left = 43
      Top = 82
      Caption = 'Exterior Material'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 133
    end
    object cxLabel4: TcxLabel
      Left = 55
      Top = 111
      Caption = 'Exterior Finish'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 133
    end
    object cxLabel5: TcxLabel
      Left = 75
      Top = 140
      Caption = 'Door Style'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 133
    end
    object cxLabel6: TcxLabel
      Left = 46
      Top = 169
      Caption = 'Hinges && Slides'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 133
    end
    object cxLabel7: TcxLabel
      Left = 78
      Top = 198
      Caption = 'Hardware'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 133
    end
    object cxLabel8: TcxLabel
      Left = 46
      Top = 227
      Caption = 'Crown Molding'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      AnchorX = 133
    end
    object cxLabel9: TcxLabel
      Left = 58
      Top = 256
      Caption = 'Drawer Boxes'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 133
    end
    object cxLabel10: TcxLabel
      Left = 28
      Top = 343
      Caption = 'Features Comment'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 9
      AnchorX = 133
    end
    object cbInteriorMaterial: TcxDBComboBox
      Left = 139
      Top = 52
      DataBinding.DataField = 'InteriorMaterial'
      DataBinding.DataSource = dsBaseInfo
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'White Melamine'
        'Maple Melamine'
        'Prefinished Maple')
      TabOrder = 13
      Width = 310
    end
    object cbExteriorMaterial: TcxDBLookupComboBox
      Left = 139
      Top = 81
      DataBinding.DataField = 'ExteriorMaterial'
      DataBinding.DataSource = dsBaseInfo
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'Description'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsWoodTypes
      Properties.OnChange = cbExteriorFinishPropertiesChange
      TabOrder = 14
      Width = 310
    end
    object edtApplication: TcxDBTextEdit
      Left = 139
      Top = 110
      DataBinding.DataField = 'ExteriorFinish'
      DataBinding.DataSource = dsBaseInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 310
    end
    object cbDoorStyle: TcxDBLookupComboBox
      Left = 139
      Top = 139
      DataBinding.DataField = 'DoorStyle'
      DataBinding.DataSource = dsBaseInfo
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'Description'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsDoorStyles
      TabOrder = 16
      Width = 310
    end
    object cbHingesSlides: TcxDBComboBox
      Left = 139
      Top = 168
      DataBinding.DataField = 'HingesSlides'
      DataBinding.DataSource = dsBaseInfo
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Soft-Close'
        'Non Soft-Close')
      TabOrder = 17
      Width = 310
    end
    object cbCrownMolding: TcxDBComboBox
      Left = 139
      Top = 226
      DataBinding.DataField = 'CrownMolding'
      DataBinding.DataSource = dsBaseInfo
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        '* None'
        'Traditional'
        'Contemporary'
        'Cove'
        'Flat'
        '2 Piece'
        '3 Piece'
        'Custom')
      TabOrder = 19
      Width = 310
    end
    object cbDrawerBoxes: TcxDBComboBox
      Left = 139
      Top = 255
      DataBinding.DataField = 'DrawerBoxes'
      DataBinding.DataSource = dsBaseInfo
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        '* None'
        '5/8 " White Melamine'
        '5/8" Prefinished Maple'
        '5/8" Maple Dove Tail')
      TabOrder = 20
      Width = 310
    end
    object mFreatures: TcxDBMemo
      Left = 139
      Top = 342
      DataBinding.DataField = 'FeaturesComment'
      DataBinding.DataSource = dsBaseInfo
      TabOrder = 23
      Height = 133
      Width = 450
    end
    object cbHardware: TcxDBComboBox
      Left = 139
      Top = 197
      DataBinding.DataField = 'Hardware'
      DataBinding.DataSource = dsBaseInfo
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Knobs'
        'Pulls'
        'Knobs & Pulls')
      TabOrder = 18
      Width = 310
    end
    object cxLabel11: TcxLabel
      Left = 10
      Top = 285
      Caption = 'Kitchen Ceiling Height'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 133
    end
    object cbKitchenCeilingHeight: TcxDBComboBox
      Left = 139
      Top = 284
      DataBinding.DataField = 'KitchenCeilingHeight'
      DataBinding.DataSource = dsBaseInfo
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        '8 ft'
        '9 ft'
        '10 ft'
        '10+ ft ')
      TabOrder = 21
      Width = 310
    end
    object cxLabel12: TcxLabel
      Left = 92
      Top = 314
      Caption = 'Uppers'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 11
      AnchorX = 133
    end
    object cbUppers: TcxDBComboBox
      Left = 139
      Top = 313
      DataBinding.DataField = 'Uppers'
      DataBinding.DataSource = dsBaseInfo
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Non-Stacked'
        'Stacked'
        '')
      TabOrder = 22
      Width = 310
    end
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 332
    Top = 104
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datBaseInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datBaseInfoNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM ProjectBidBaseHouseInfo'#13#10'WHERE BidRevisionID = :B' +
      'idRevisionID'
    Parameters = <
      item
        Name = 'BidRevisionID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 368
    Top = 145
  end
  object dsBaseInfo: TDataSource
    DataSet = datBaseInfo
    Left = 416
    Top = 161
  end
  object qryBidRevision: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProjectBidRevisions'#13#10'WHERE ID = :BidRevisionID'
    Parameters = <
      item
        Name = 'BidRevisionID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 312
    Top = 393
  end
  object dsBidRevision: TDataSource
    DataSet = qryBidRevision
    Left = 360
    Top = 393
  end
  object qryWoodTypes: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM ChoiceWoodTypes'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 176
    Top = 121
  end
  object dsWoodTypes: TDataSource
    DataSet = qryWoodTypes
    Left = 208
    Top = 121
  end
  object qryDoorStyles: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ChoiceDoorStyles'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 152
    Top = 177
  end
  object dsDoorStyles: TDataSource
    DataSet = qryDoorStyles
    Left = 184
    Top = 177
  end
end
