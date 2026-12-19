inherited frmServices: TfrmServices
  Left = 1387
  Top = 109
  Caption = 'Order Services Form'
  ClientHeight = 355
  ClientWidth = 233
  ExplicitWidth = 247
  ExplicitHeight = 395
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 336
    Width = 233
    ExplicitTop = 335
    ExplicitWidth = 229
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 233
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmJobDataEntry.ButtonImageList
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 229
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
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 0
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 1
      OnClick = btnCancelClick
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
  object pnlServices: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 233
    Height = 297
    Align = alClient
    Buttons = []
    Caption = 'Available Services:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 229
    ExplicitHeight = 296
    object Label1: TLabel
      Left = 18
      Top = 35
      Width = 54
      Height = 13
      Caption = 'WO Region'
    end
    object cbFinalTouchUp: TcxDBCheckBox
      Left = 38
      Top = 64
      TabStop = False
      Caption = 'Final Touch-Up and Adjustment'
      DataBinding.DataField = 'FinalTouchUp'
      DataBinding.DataSource = dmJobDataEntry.dsJobServices
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = cbFinalTouchUpPropertiesEditValueChanged
      TabOrder = 0
    end
    object cbReturnTrip: TcxDBCheckBox
      Left = 102
      Top = 118
      TabStop = False
      Caption = 'Return Install Trip'
      DataBinding.DataField = 'ReturnTrip'
      DataBinding.DataSource = dmJobDataEntry.dsJobServices
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = cbReturnTripPropertiesEditValueChanged
      TabOrder = 1
    end
    object cbAppliancePanelMeasure: TcxDBCheckBox
      Left = 14
      Top = 145
      TabStop = False
      Caption = 'Integrated Appliance Panel Measure'
      DataBinding.DataField = 'AppliancePanelMeasure'
      DataBinding.DataSource = dmJobDataEntry.dsJobServices
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = cbAppliancePanelMeasurePropertiesEditValueChanged
      TabOrder = 2
    end
    object cbAppliancePanelInstall: TcxDBCheckBox
      Left = 17
      Top = 172
      TabStop = False
      Caption = 'Appliance Panels Installed (On-Site)'
      DataBinding.DataField = 'AppliancePanelInstall'
      DataBinding.DataSource = dmJobDataEntry.dsJobServices
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = cbAppliancePanelInstallPropertiesEditValueChanged
      TabOrder = 3
    end
    object cbWORegion: TcxDBComboBox
      Left = 78
      Top = 32
      DataBinding.DataField = 'woRegion'
      DataBinding.DataSource = dmJobDataEntry.dsJobServices
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
      TabOrder = 4
      Width = 59
    end
    object cbKnobsPulls: TcxDBCheckBox
      Left = 30
      Top = 91
      TabStop = False
      Caption = 'Knobs && Pulls (Drill && Install Only)'
      DataBinding.DataField = 'KnobsPulls'
      DataBinding.DataSource = dmJobDataEntry.dsJobServices
      Enabled = False
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = cbKnobsPullsPropertiesEditValueChanged
      TabOrder = 5
    end
    object cbInstallFinishedFloor: TcxDBCheckBox
      Left = 61
      Top = 201
      TabStop = False
      Caption = 'Install on Finished Flooring'
      DataBinding.DataField = 'InstallFinishedFloor'
      DataBinding.DataSource = dmJobDataEntry.dsJobServices
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = cbInstallFinishedFloorPropertiesEditValueChanged
      TabOrder = 6
    end
    object cbTrashPickUp: TcxDBCheckBox
      Left = 68
      Top = 230
      TabStop = False
      Caption = 'Trash Pick-Up Requested'
      DataBinding.DataField = 'TrashPickUpRequest'
      DataBinding.DataSource = dmJobDataEntry.dsJobServices
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = cbTrashPickUpPropertiesEditValueChanged
      TabOrder = 7
    end
    object cbFarmhouse: TcxDBCheckBox
      Left = 113
      Top = 258
      TabStop = False
      Caption = 'Farmhouse Sink'
      DataBinding.DataField = 'FarmSink'
      DataBinding.DataSource = dmJobDataEntry.dsJobServices
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = cbFarmhousePropertiesEditValueChanged
      TabOrder = 8
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 170
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 202
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 138
    Top = 8
  end
  object ADOStoredProc1: TADOStoredProc
    Parameters = <>
    Left = 16
    Top = 279
  end
end
