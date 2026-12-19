inherited frmCustomFinishProcess: TfrmCustomFinishProcess
  Caption = 'Mfg Custom Finish Data Entry'
  ClientHeight = 208
  ClientWidth = 590
  ExplicitWidth = 608
  ExplicitHeight = 248
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 189
    Width = 590
    ExplicitTop = 189
    ExplicitWidth = 590
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 590
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMfgQuantities.imgList
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object ToolButton2: TToolButton
      Left = 8
      Top = 0
      Action = acSave
      ImageIndex = 11
    end
    object ToolButton3: TToolButton
      Left = 47
      Top = 0
      Action = acCancel
      ImageIndex = 12
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 590
    Height = 150
    Align = alClient
    Buttons = []
    Caption = 'Manufacturing Custom Finish Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    ExplicitHeight = 133
    object Label1: TLabel
      Left = 40
      Top = 48
      Width = 106
      Height = 13
      Caption = 'Board Spray Out Date'
    end
    object Label2: TLabel
      Left = 21
      Top = 75
      Width = 125
      Height = 13
      Caption = 'Board Approved by Admin'
    end
    object Label3: TLabel
      Left = 325
      Top = 48
      Width = 101
      Height = 13
      Caption = 'Door Spray Out Date'
    end
    object Label4: TLabel
      Left = 306
      Top = 75
      Width = 120
      Height = 13
      Caption = 'Door Approved by Admin'
    end
    object Label5: TLabel
      Left = 74
      Top = 103
      Width = 72
      Height = 13
      Caption = 'Link to Formula'
    end
    object dbSprayOutDate: TcxDBDateEdit
      Left = 152
      Top = 45
      DataBinding.DataField = 'SprayOut_Date'
      DataBinding.DataSource = dmManufQuantities.dsCustomFinishDEF
      TabOrder = 0
      Width = 121
    end
    object dbApprovedByAdmin: TcxDBDateEdit
      Left = 152
      Top = 72
      DataBinding.DataField = 'SprayOut_Approved'
      DataBinding.DataSource = dmManufQuantities.dsCustomFinishDEF
      Enabled = False
      TabOrder = 1
      Width = 121
    end
    object dbDoorSprayOut: TcxDBDateEdit
      Left = 432
      Top = 45
      DataBinding.DataField = 'DoorSpray_Date'
      DataBinding.DataSource = dmManufQuantities.dsCustomFinishDEF
      TabOrder = 2
      Width = 121
    end
    object dbDoorApproved: TcxDBDateEdit
      Left = 432
      Top = 72
      DataBinding.DataField = 'DoorSpray_Approved'
      DataBinding.DataSource = dmManufQuantities.dsCustomFinishDEF
      Enabled = False
      TabOrder = 3
      Width = 121
    end
    object cxDBHyperLinkEdit1: TcxDBHyperLinkEdit
      Left = 152
      Top = 100
      DataBinding.DataField = 'Formula_Link'
      DataBinding.DataSource = dmManufQuantities.dsCustomFinishDEF
      TabOrder = 4
      Width = 401
    end
  end
  object alDB: TActionList
    OnUpdate = alDBUpdate
    Left = 124
    Top = 4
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
  end
end
