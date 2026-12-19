inherited frmDoorOrdering: TfrmDoorOrdering
  Left = 383
  Top = 528
  Caption = 'Door Ordering Information'
  ClientHeight = 207
  ClientWidth = 481
  ExplicitLeft = 383
  ExplicitTop = 528
  ExplicitWidth = 491
  ExplicitHeight = 236
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Top = 39
    Width = 481
    Height = 149
    ExplicitTop = 39
    ExplicitWidth = 481
    ExplicitHeight = 154
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 188
    Width = 481
    ExplicitTop = 193
    ExplicitWidth = 481
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 481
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
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnPost'
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 12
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
  object JvCaptionPanel1: TJvCaptionPanel [3]
    Left = 0
    Top = 39
    Width = 481
    Height = 149
    Align = alClient
    Buttons = []
    Caption = 'Door Ordering'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    ExplicitHeight = 154
    object Label1: TLabel
      Left = 54
      Top = 90
      Width = 37
      Height = 13
      Caption = 'Pullouts'
    end
    object Label2: TLabel
      Left = 26
      Top = 63
      Width = 66
      Height = 13
      Caption = 'Drawer Faces'
    end
    object Label3: TLabel
      Left = 63
      Top = 36
      Width = 28
      Height = 13
      Caption = 'Doors'
    end
    object Label4: TLabel
      Left = 36
      Top = 117
      Width = 55
      Height = 13
      Caption = 'DDP (Total)'
    end
    object Label5: TLabel
      Left = 256
      Top = 36
      Width = 80
      Height = 13
      Caption = 'Door Order Date'
    end
    object Label6: TLabel
      Left = 265
      Top = 63
      Width = 71
      Height = 13
      Caption = 'Door Due Date'
    end
    object Label7: TLabel
      Left = 276
      Top = 90
      Width = 60
      Height = 13
      Caption = 'Door Vendor'
    end
    object edDoors: TcxDBTextEdit
      Left = 97
      Top = 33
      DataBinding.DataField = 'Doors'
      DataBinding.DataSource = dmMfgQuantities.dsDoorQuantities
      TabOrder = 0
      OnEditing = edDoorsEditing
      OnExit = edDoorsExit
      OnKeyDown = edDoorsKeyDown
      Width = 100
    end
    object edDrawerFaces: TcxDBTextEdit
      Left = 97
      Top = 60
      DataBinding.DataField = 'DrawerFaces'
      DataBinding.DataSource = dmMfgQuantities.dsDoorQuantities
      TabOrder = 1
      OnEditing = edDoorsEditing
      OnExit = edDoorsExit
      OnKeyDown = edDoorsKeyDown
      Width = 100
    end
    object edPullouts: TcxDBTextEdit
      Left = 97
      Top = 87
      DataBinding.DataField = 'PullOutShelves'
      DataBinding.DataSource = dmMfgQuantities.dsDoorQuantities
      TabOrder = 2
      OnEditing = edDoorsEditing
      OnExit = edDoorsExit
      OnKeyDown = edDoorsKeyDown
      Width = 100
    end
    object dbDoorOrderDate: TcxDBDateEdit
      Left = 342
      Top = 33
      DataBinding.DataField = 'Doors_Needed'
      DataBinding.DataSource = dmMfgQuantities.dsDoorOrdering
      TabOrder = 4
      OnEditing = edDoorsEditing
      OnKeyDown = edDoorsKeyDown
      Width = 100
    end
    object dbDoorDueDate: TcxDBDateEdit
      Left = 342
      Top = 60
      DataBinding.DataField = 'Doors_Due'
      DataBinding.DataSource = dmMfgQuantities.dsDoorOrdering
      TabOrder = 5
      OnEditing = edDoorsEditing
      OnKeyDown = edDoorsKeyDown
      Width = 100
    end
    object edDDP: TcxDBTextEdit
      Left = 97
      Top = 114
      DataBinding.DataField = 'DoorAndDrawerFaces'
      DataBinding.DataSource = dmMfgQuantities.dsDoorQuantities
      Enabled = False
      TabOrder = 3
      OnKeyDown = edDoorsKeyDown
      Width = 100
    end
    object edDoorVendor: TcxDBTextEdit
      Left = 342
      Top = 87
      DataBinding.DataField = 'Door_Vendor'
      DataBinding.DataSource = dmMfgQuantities.dsDoorOrdering
      TabOrder = 6
      OnEditing = edDoorsEditing
      OnKeyDown = edDoorsKeyDown
      Width = 100
    end
  end
end
