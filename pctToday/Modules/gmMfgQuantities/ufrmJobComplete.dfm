inherited frmJobComplete: TfrmJobComplete
  Left = 834
  Top = 272
  Caption = 'Job Complete Data Entry Form'
  ClientHeight = 366
  ClientWidth = 851
  ExplicitWidth = 869
  ExplicitHeight = 406
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 347
    Width = 851
    ExplicitTop = 446
    ExplicitWidth = 326
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 851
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
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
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
  object pnlJobInfo: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 851
    Height = 138
    Align = alTop
    Buttons = []
    Caption = 'Job Information:'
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
    ExplicitWidth = 664
    object Label5: TLabel
      Left = 416
      Top = 53
      Width = 83
      Height = 13
      Caption = 'Committed Install'
    end
    object lblCommittedMfg: TLabel
      Left = 616
      Top = 26
      Width = 72
      Height = 13
      Caption = 'Committed Mfg'
    end
    object lblJobnum: TcxLabel
      Left = 55
      Top = 24
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 93
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 0
      Width = 65
    end
    object lblPart: TcxLabel
      Left = 179
      Top = 24
      Caption = 'Part'
    end
    object lblContractor: TcxLabel
      Left = 31
      Top = 51
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 93
      Top = 50
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 4
      Width = 260
    end
    object lblJobName: TcxLabel
      Left = 36
      Top = 78
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 93
      Top = 77
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 6
      Width = 260
    end
    object edPart: TcxDBTextEdit
      Left = 209
      Top = 23
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 7
      Width = 46
    end
    object lblJobLocation: TcxLabel
      Left = 20
      Top = 104
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 93
      Top = 103
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 9
      Width = 260
    end
    object cxLabel1: TcxLabel
      Left = 394
      Top = 22
      AutoSize = False
      Caption = 'Committed Delivery'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Height = 21
      Width = 105
      AnchorX = 499
      AnchorY = 33
    end
    object edCommitted: TcxDBDateEdit
      Left = 505
      Top = 23
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 11
      Width = 80
    end
    object cxLabel6: TcxLabel
      Left = 405
      Top = 71
      AutoSize = False
      Caption = 'Master Schedule Comments'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Properties.WordWrap = True
      Height = 36
      Width = 95
      AnchorX = 500
      AnchorY = 89
    end
    object memComments: TcxDBMemo
      Left = 505
      Top = 77
      DataBinding.DataField = 'MasterSchedule_Comment'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Properties.OnEditValueChanged = memCommentsPropertiesEditValueChanged
      TabOrder = 13
      Height = 47
      Width = 326
    end
    object edCommittedInstall: TcxDBDateEdit
      Left = 505
      Top = 50
      DataBinding.DataField = 'Committed_CabInstall'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 14
      Width = 80
    end
    object edMfgCommit: TcxDBDateEdit
      Left = 694
      Top = 23
      DataBinding.DataField = 'Punch_Mfg_CommitDate'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 15
      Width = 80
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [3]
    Left = 0
    Top = 177
    Width = 851
    Height = 170
    Align = alTop
    Buttons = []
    Caption = 'Mfg Complete:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label25: TLabel
      Left = 468
      Top = 132
      Width = 63
      Height = 13
      Caption = 'Logged In By'
    end
    object Label27: TLabel
      Left = 141
      Top = 132
      Width = 74
      Height = 13
      Caption = 'Logged In Date'
    end
    object edClosedByMfg: TcxDBDateEdit
      Left = 537
      Top = 22
      DataBinding.DataField = 'Closed_by_Mfg'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edClosedByMfgPropertiesEditValueChanged
      TabOrder = 0
      Width = 100
    end
    object cxLabel2: TcxLabel
      Left = 441
      Top = 22
      AutoSize = False
      Caption = 'Closed by Mfg  '
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Height = 19
      Width = 90
      AnchorX = 531
      AnchorY = 32
    end
    object cxLabel3: TcxLabel
      Left = -7
      Top = 22
      AutoSize = False
      Caption = 'Shipped 100% Complete?'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Height = 19
      Width = 140
      AnchorX = 133
      AnchorY = 32
    end
    object edComplete: TcxDBComboBox
      Left = 139
      Top = 22
      DataBinding.DataField = 'Shipped_Complete'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Properties.Items.Strings = (
        'Yes'
        'No')
      Properties.OnCloseUp = edCompletePropertiesCloseUp
      TabOrder = 3
      Width = 80
    end
    object cxLabel4: TcxLabel
      Left = 41
      Top = 50
      Caption = '# of Missing Items'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edMissingItems: TcxDBTextEdit
      Left = 139
      Top = 49
      DataBinding.DataField = 'Missing_Items'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 5
      Width = 46
    end
    object cxLabel5: TcxLabel
      Left = 23
      Top = 73
      Caption = 'Incomplete Comments'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object memIncomplete: TcxDBMemo
      Left = 139
      Top = 76
      DataBinding.DataField = 'Missing_Comments'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Enabled = False
      TabOrder = 7
      Height = 47
      Width = 498
    end
    object edLoggedInBy: TcxDBTextEdit
      Left = 537
      Top = 129
      TabStop = False
      DataBinding.DataField = 'Missing_LoggedInBy'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 8
      Width = 100
    end
    object edLoggedInDate: TcxDBDateEdit
      Left = 221
      Top = 129
      TabStop = False
      DataBinding.DataField = 'Missing_LoggedInDate'
      DataBinding.DataSource = dmMfgQuantities.dsJobComplete
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 9
      Width = 100
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 240
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 272
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 208
    Top = 4
  end
end
