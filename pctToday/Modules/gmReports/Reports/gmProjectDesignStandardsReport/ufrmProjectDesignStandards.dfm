object frmProjectDesignStandards: TfrmProjectDesignStandards
  Left = 0
  Top = 0
  Caption = 'Project Design Standards'
  ClientHeight = 913
  ClientWidth = 586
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 586
    Height = 78
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Project Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 81
      Top = 21
      Caption = 'Builder'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 122
    end
    object cxLabel2: TcxLabel
      Left = 46
      Top = 47
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 122
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 128
      Top = 20
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 295
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 128
      Top = 46
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 295
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 119
    Width = 586
    Height = 360
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Base House Kitchen'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 180
      Top = 25
      Width = 35
      Height = 15
      Alignment = taRightJustify
      Caption = 'Crown'
    end
    object Label2: TLabel
      Left = 185
      Top = 46
      Width = 30
      Height = 15
      Alignment = taRightJustify
      Caption = 'Slides'
    end
    object Label3: TLabel
      Left = 128
      Top = 68
      Width = 87
      Height = 15
      Alignment = taRightJustify
      Caption = 'Base Cab Height'
    end
    object Label4: TLabel
      Left = 120
      Top = 90
      Width = 95
      Height = 15
      Alignment = taRightJustify
      Caption = 'Upper Cab Height'
    end
    object Label5: TLabel
      Left = 76
      Top = 112
      Width = 139
      Height = 15
      Alignment = taRightJustify
      Caption = 'Upper Distance from Floor'
    end
    object Label6: TLabel
      Left = 157
      Top = 134
      Width = 58
      Height = 15
      Alignment = taRightJustify
      Caption = 'Full Height'
    end
    object Label7: TLabel
      Left = 133
      Top = 156
      Width = 82
      Height = 15
      Alignment = taRightJustify
      Caption = 'Toe Kick Height'
    end
    object Label8: TLabel
      Left = 166
      Top = 178
      Width = 49
      Height = 15
      Alignment = taRightJustify
      Caption = 'Light Rail'
    end
    object Label9: TLabel
      Left = 143
      Top = 200
      Width = 72
      Height = 15
      Alignment = taRightJustify
      Caption = 'Fridge Height'
    end
    object Label10: TLabel
      Left = 147
      Top = 222
      Width = 68
      Height = 15
      Alignment = taRightJustify
      Caption = 'Fridge Width'
    end
    object Label11: TLabel
      Left = 108
      Top = 266
      Width = 107
      Height = 15
      Alignment = taRightJustify
      Caption = 'Island Plug Location'
    end
    object Label12: TLabel
      Left = 123
      Top = 288
      Width = 92
      Height = 15
      Alignment = taRightJustify
      Caption = 'Kitchen Sink Type'
    end
    object Label13: TLabel
      Left = 114
      Top = 310
      Width = 101
      Height = 15
      Alignment = taRightJustify
      Caption = 'Std Sink Cab Width'
    end
    object Label14: TLabel
      Left = 111
      Top = 332
      Width = 104
      Height = 15
      Alignment = taRightJustify
      Caption = 'Soffit / Hood Chase'
    end
    object Label15: TLabel
      Left = 6
      Top = 245
      Width = 209
      Height = 15
      Alignment = taRightJustify
      Caption = 'Oven/Pantry 1-1/2 Applied end to Floor'
      WordWrap = True
    end
    object cxDBComboBox1: TcxDBComboBox
      Left = 221
      Top = 21
      DataBinding.DataField = 'BaseHouseKitchenCrown'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Cove'
        'Flat Stock')
      TabOrder = 0
      Width = 150
    end
    object cxDBComboBox2: TcxDBComboBox
      Left = 221
      Top = 43
      DataBinding.DataField = 'BaseHouseKitchenSlides'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Soft Close'
        'Non Soft Close')
      TabOrder = 1
      Width = 150
    end
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 221
      Top = 65
      DataBinding.DataField = 'BaseHouseKitchenBaseCabHeight'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000;(,0.0000)'
      TabOrder = 2
      Width = 150
    end
    object cxDBCurrencyEdit2: TcxDBCurrencyEdit
      Left = 221
      Top = 87
      DataBinding.DataField = 'BaseHouseKitchenUpperCabHeight'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000;(,0.0000)'
      TabOrder = 3
      Width = 150
    end
    object cxDBCurrencyEdit3: TcxDBCurrencyEdit
      Left = 221
      Top = 109
      DataBinding.DataField = 'BaseHouseKitchenUpperDistanceFromFloor'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000;(,0.0000)'
      TabOrder = 4
      Width = 150
    end
    object cxDBCurrencyEdit4: TcxDBCurrencyEdit
      Left = 221
      Top = 131
      DataBinding.DataField = 'BaseHouseKitchenFullHeight'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000;(,0.0000)'
      TabOrder = 5
      Width = 150
    end
    object cxDBCurrencyEdit5: TcxDBCurrencyEdit
      Left = 221
      Top = 153
      DataBinding.DataField = 'BaseHouseKitchenToeKickHeight'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000;(,0.0000)'
      TabOrder = 6
      Width = 150
    end
    object cxDBComboBox3: TcxDBComboBox
      Left = 221
      Top = 175
      DataBinding.DataField = 'BaseHouseKitchenLightRail'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Exposed Light Rails'
        'Hidden 1.5"')
      TabOrder = 7
      Width = 150
    end
    object cxDBCurrencyEdit6: TcxDBCurrencyEdit
      Left = 221
      Top = 197
      DataBinding.DataField = 'BaseHouseKitchenFridgeHeight'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000;(,0.0000)'
      TabOrder = 8
      Width = 150
    end
    object cxDBCurrencyEdit7: TcxDBCurrencyEdit
      Left = 221
      Top = 219
      DataBinding.DataField = 'BaseHouseKitchenFridgeWidth'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000;(,0.0000)'
      TabOrder = 9
      Width = 150
    end
    object cxDBImageComboBox1: TcxDBImageComboBox
      Left = 221
      Top = 241
      DataBinding.DataField = 'BaseHouseKitchenOvenPantryAppliedendtoFloor'
      DataBinding.DataSource = dsStandards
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
        end>
      TabOrder = 10
      Width = 150
    end
    object cxDBComboBox4: TcxDBComboBox
      Left = 221
      Top = 263
      DataBinding.DataField = 'BaseHouseKitchenIslandPlugLocation'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Face'
        'Sides'
        'Back'
        'Sides & Front')
      TabOrder = 11
      Width = 150
    end
    object cxDBComboBox5: TcxDBComboBox
      Left = 221
      Top = 285
      DataBinding.DataField = 'BaseHouseKitchenKitchenSinkType'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Full Ht Doors'
        'False Front')
      TabOrder = 12
      Width = 150
    end
    object cxDBCurrencyEdit8: TcxDBCurrencyEdit
      Left = 221
      Top = 307
      DataBinding.DataField = 'BaseHouseKitchenStdSinkCabWidth'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000;(,0.0000)'
      TabOrder = 13
      Width = 150
    end
    object cxDBComboBox6: TcxDBComboBox
      Left = 221
      Top = 329
      DataBinding.DataField = 'BaseHouseKitchenSoffitHoodChase'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Soffit'
        'Hood Chase')
      TabOrder = 14
      Width = 150
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 586
    Height = 41
    Align = alTop
    TabOrder = 2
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
      Images = dmProjectDesignStandardsReport.ButtonImageList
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
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 479
    Width = 586
    Height = 74
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Primary Bath'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label16: TLabel
      Left = 63
      Top = 25
      Width = 152
      Height = 15
      Alignment = taRightJustify
      Caption = 'Full Height Doors Under Sink'
    end
    object Label17: TLabel
      Left = 99
      Top = 46
      Width = 116
      Height = 15
      Alignment = taRightJustify
      Caption = 'Drawer Banks per Sink'
    end
    object cxDBImageComboBox2: TcxDBImageComboBox
      Left = 221
      Top = 21
      DataBinding.DataField = 'PrimaryBathFullHeightDoorsUnderSink'
      DataBinding.DataSource = dsStandards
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
        end>
      TabOrder = 0
      Width = 150
    end
    object cxDBCurrencyEdit9: TcxDBCurrencyEdit
      Left = 221
      Top = 43
      DataBinding.DataField = 'PrimaryBathDrawerBanksPerSink'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 1
      Width = 150
    end
  end
  object JvCaptionPanel4: TJvCaptionPanel
    Left = 0
    Top = 553
    Width = 586
    Height = 74
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Secondary Bath'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object Label18: TLabel
      Left = 68
      Top = 25
      Width = 147
      Height = 15
      Alignment = taRightJustify
      Caption = 'Full Height Door Under Sink'
    end
    object Label19: TLabel
      Left = 99
      Top = 46
      Width = 116
      Height = 15
      Alignment = taRightJustify
      Caption = 'Drawer Banks per Sink'
    end
    object cxDBImageComboBox3: TcxDBImageComboBox
      Left = 221
      Top = 21
      DataBinding.DataField = 'SecondaryBathFullHeightDoorsUnderSink'
      DataBinding.DataSource = dsStandards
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
        end>
      TabOrder = 0
      Width = 150
    end
    object cxDBCurrencyEdit10: TcxDBCurrencyEdit
      Left = 221
      Top = 43
      DataBinding.DataField = 'SecondaryBathDrawerBanksPerSink'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 1
      Width = 150
    end
  end
  object JvCaptionPanel5: TJvCaptionPanel
    Left = 0
    Top = 627
    Width = 586
    Height = 96
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Laundry Design'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    object Label20: TLabel
      Left = 159
      Top = 24
      Width = 56
      Height = 15
      Alignment = taRightJustify
      Caption = 'Upper Cab'
    end
    object Label21: TLabel
      Left = 76
      Top = 47
      Width = 139
      Height = 15
      Alignment = taRightJustify
      Caption = 'False Front at Sink Cabinet'
    end
    object Label22: TLabel
      Left = 145
      Top = 69
      Width = 70
      Height = 15
      Alignment = taRightJustify
      Caption = 'Hanging Rod'
    end
    object cxDBComboBox7: TcxDBComboBox
      Left = 221
      Top = 21
      DataBinding.DataField = 'LaundryDesignUpperCab'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Standard'
        'Optional'
        'N/A')
      TabOrder = 0
      Width = 150
    end
    object cxDBImageComboBox5: TcxDBImageComboBox
      Left = 221
      Top = 43
      DataBinding.DataField = 'LaundryDesignFalseFrontatSinkCabinet'
      DataBinding.DataSource = dsStandards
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
        end>
      TabOrder = 1
      Width = 150
    end
    object cxDBImageComboBox6: TcxDBImageComboBox
      Left = 221
      Top = 65
      DataBinding.DataField = 'LaundryDesignHangingRod'
      DataBinding.DataSource = dsStandards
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
        end>
      TabOrder = 2
      Width = 150
    end
  end
  object JvCaptionPanel6: TJvCaptionPanel
    Left = 0
    Top = 723
    Width = 586
    Height = 117
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Linen(s) Design'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 6
    object Label23: TLabel
      Left = 159
      Top = 25
      Width = 56
      Height = 15
      Alignment = taRightJustify
      Caption = 'Cab Depth'
    end
    object Label24: TLabel
      Left = 63
      Top = 46
      Width = 152
      Height = 15
      Alignment = taRightJustify
      Caption = 'Full Height Doors Under Sink'
    end
    object Label25: TLabel
      Left = 161
      Top = 68
      Width = 54
      Height = 15
      Alignment = taRightJustify
      Caption = 'Wood Top'
    end
    object Label26: TLabel
      Left = 125
      Top = 89
      Width = 90
      Height = 15
      Alignment = taRightJustify
      Caption = 'Upper (STD/OPT)'
    end
    object cxDBCurrencyEdit11: TcxDBCurrencyEdit
      Left = 221
      Top = 20
      DataBinding.DataField = 'LinenDesignCabDepth'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 0
      Width = 150
    end
    object cxDBImageComboBox4: TcxDBImageComboBox
      Left = 221
      Top = 42
      DataBinding.DataField = 'LinenDesignFullHeightDoorsUnderSink'
      DataBinding.DataSource = dsStandards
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
        end>
      TabOrder = 1
      Width = 150
    end
    object cxDBImageComboBox7: TcxDBImageComboBox
      Left = 221
      Top = 64
      DataBinding.DataField = 'LinenDesignWoodTop'
      DataBinding.DataSource = dsStandards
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
        end>
      TabOrder = 2
      Width = 150
    end
    object cxDBComboBox9: TcxDBComboBox
      Left = 221
      Top = 86
      DataBinding.DataField = 'LinenDesignUpperSTDOPT'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Standard'
        'Optional'
        'N/A')
      TabOrder = 3
      Width = 150
    end
  end
  object JvCaptionPanel7: TJvCaptionPanel
    Left = 0
    Top = 840
    Width = 586
    Height = 73
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Butlers Pantry / Drop Zone Design'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 7
    object Label27: TLabel
      Left = 68
      Top = 24
      Width = 147
      Height = 15
      Alignment = taRightJustify
      Caption = 'Full Height Door Under Sink'
    end
    object Label28: TLabel
      Left = 154
      Top = 46
      Width = 61
      Height = 15
      Alignment = taRightJustify
      Caption = 'Upper Cabs'
    end
    object cxDBImageComboBox8: TcxDBImageComboBox
      Left = 221
      Top = 20
      DataBinding.DataField = 'ButlersPantryDropZoneDesignDrawerandDoors'
      DataBinding.DataSource = dsStandards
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
        end>
      TabOrder = 0
      Width = 150
    end
    object cxDBComboBox10: TcxDBComboBox
      Left = 221
      Top = 43
      DataBinding.DataField = 'ButlersPantryDropZoneDesignUpperCabs'
      DataBinding.DataSource = dsStandards
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Standard'
        'Optional'
        'N/A')
      TabOrder = 1
      Width = 150
    end
  end
  object ActionList1: TActionList
    Images = dmProjectDesignStandardsReport.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 108
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 216
    Top = 72
  end
  object dsStandards: TDataSource
    DataSet = datStandards
    Left = 32
    Top = 256
  end
  object qryProjectInfo: TFDQuery
    Connection = dmProjectDesignStandardsReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID AS ProjectID'
      #9',ProjectName'
      #9',C.Name AS Builder'
      'FROM ProductProjects P'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID '
      'WHERE P.ID = :ProjectID'
      #9)
    Left = 184
    Top = 73
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datStandards: TFDQuery
    OnNewRecord = datStandardsNewRecord
    Connection = dmProjectDesignStandardsReport.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ProjectDesignStandards'
      'WHERE ProjectID = :ProjectID')
    Left = 32
    Top = 199
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
