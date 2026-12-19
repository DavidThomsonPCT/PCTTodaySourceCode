inherited frmPunchListScoreForm: TfrmPunchListScoreForm
  Left = 2310
  Top = 13
  Caption = 'Punch List Scorecard'
  ClientHeight = 832
  ClientWidth = 916
  Color = clBtnFace
  ExplicitWidth = 934
  ExplicitHeight = 872
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 813
    Width = 916
    ExplicitLeft = -11
    ExplicitTop = 840
    ExplicitWidth = 916
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 916
    Height = 47
    ButtonHeight = 40
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = frmDeliverySchedule.Images
    TabOrder = 1
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 9
      Top = 0
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 48
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
    object ToolButton1: TToolButton
      Left = 87
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 13
      Style = tbsSeparator
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [2]
    Left = 0
    Top = 124
    Width = 306
    Height = 331
    Align = alCustom
    Buttons = []
    Caption = 'Manufacturing Punch List'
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
    object Label25: TLabel
      Left = 66
      Top = 301
      Width = 63
      Height = 13
      Caption = 'Logged In By'
    end
    object Label27: TLabel
      Left = 55
      Top = 274
      Width = 74
      Height = 13
      Caption = 'Logged In Date'
    end
    object edClosedByMfg: TcxDBDateEdit
      Left = 135
      Top = 244
      DataBinding.DataField = 'Punch_Mfg_CompleteDate'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edClosedByCSPropertiesEditValueChanged
      TabOrder = 0
      Width = 80
    end
    object cxLabel3: TcxLabel
      Left = 14
      Top = 244
      AutoSize = False
      Caption = 'Actual Complete Date'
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
      Width = 115
      AnchorX = 129
      AnchorY = 254
    end
    object cxLabel4: TcxLabel
      Left = -11
      Top = 50
      AutoSize = False
      Caption = '100% Complete'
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
      AnchorX = 129
      AnchorY = 60
    end
    object edMfgComplete: TcxDBComboBox
      Left = 135
      Top = 50
      DataBinding.DataField = 'Punch_Mfg_Complete'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Properties.Items.Strings = (
        'Yes'
        'No')
      Properties.OnCloseUp = edMfgCompletePropertiesCloseUp
      TabOrder = 3
      Width = 80
    end
    object cxLabel5: TcxLabel
      Left = 37
      Top = 78
      Caption = '# of Missing Items'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edMfgMissingItems: TcxDBTextEdit
      Left = 135
      Top = 77
      DataBinding.DataField = 'Punch_Mfg_MissingItems'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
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
    object cxLabel6: TcxLabel
      Left = 10
      Top = 104
      Caption = 'Missing Item Description'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object memMfgMissingComments: TcxDBMemo
      Left = 135
      Top = 104
      DataBinding.DataField = 'Punch_Mfg_MissingComments'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.ScrollBars = ssVertical
      TabOrder = 7
      Height = 64
      Width = 160
    end
    object edLoggedInByMfg: TcxDBTextEdit
      Left = 135
      Top = 298
      TabStop = False
      DataBinding.DataField = 'Punch_Mfg_LoggedInBy'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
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
      Width = 80
    end
    object edLoggedInDateMfg: TcxDBDateEdit
      Left = 135
      Top = 271
      TabStop = False
      DataBinding.DataField = 'Punch_Mfg_LoggedInDate'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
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
      Width = 80
    end
    object cxLabel10: TcxLabel
      Left = 14
      Top = 23
      AutoSize = False
      Caption = 'Committed Date'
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
      Width = 115
      AnchorX = 129
      AnchorY = 33
    end
    object edMfgCommit: TcxDBDateEdit
      Left = 135
      Top = 23
      DataBinding.DataField = 'Punch_Mfg_CommitDate'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 11
      Width = 80
    end
    object memMfgMissingReasons: TcxDBMemo
      Left = 135
      Top = 174
      DataBinding.DataField = 'Punch_Mfg_MissingReasons'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.ScrollBars = ssVertical
      TabOrder = 12
      Height = 64
      Width = 160
    end
    object cxLabel21: TcxLabel
      Left = 47
      Top = 175
      Caption = 'Missing Reasons'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [3]
    Left = 305
    Top = 124
    Width = 306
    Height = 331
    Align = alCustom
    Buttons = []
    Caption = 'Delivery Punch List'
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
    object Label1: TLabel
      Left = 66
      Top = 301
      Width = 63
      Height = 13
      Caption = 'Logged In By'
    end
    object Label2: TLabel
      Left = 55
      Top = 274
      Width = 74
      Height = 13
      Caption = 'Logged In Date'
    end
    object edClosedByDel: TcxDBDateEdit
      Left = 135
      Top = 244
      DataBinding.DataField = 'Punch_Del_CompleteDate'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edClosedByCSPropertiesEditValueChanged
      TabOrder = 0
      Width = 80
    end
    object cxLabel1: TcxLabel
      Left = 14
      Top = 244
      AutoSize = False
      Caption = 'Actual Complete Date'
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
      Width = 115
      AnchorX = 129
      AnchorY = 254
    end
    object cxLabel2: TcxLabel
      Left = -11
      Top = 50
      AutoSize = False
      Caption = '100% Complete'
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
      AnchorX = 129
      AnchorY = 60
    end
    object edDelComplete: TcxDBComboBox
      Left = 135
      Top = 50
      DataBinding.DataField = 'Punch_Del_Complete'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Properties.Items.Strings = (
        'Yes'
        'No')
      Properties.OnCloseUp = edDelCompletePropertiesCloseUp
      TabOrder = 3
      Width = 80
    end
    object cxLabel7: TcxLabel
      Left = 37
      Top = 78
      Caption = '# of Missing Items'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edDelMissingItems: TcxDBTextEdit
      Left = 135
      Top = 77
      DataBinding.DataField = 'Punch_Del_MissingItems'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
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
    object memDelMissingComments: TcxDBMemo
      Left = 135
      Top = 104
      DataBinding.DataField = 'Punch_Del_MissingComments'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.ScrollBars = ssVertical
      TabOrder = 6
      Height = 64
      Width = 160
    end
    object edLoggedInByDel: TcxDBTextEdit
      Left = 135
      Top = 298
      TabStop = False
      DataBinding.DataField = 'Punch_Del_LoggedInBy'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 7
      Width = 80
    end
    object edLoggedInDateDel: TcxDBDateEdit
      Left = 135
      Top = 271
      TabStop = False
      DataBinding.DataField = 'Punch_Del_LoggedInDate'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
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
      Width = 80
    end
    object cxLabel9: TcxLabel
      Left = 14
      Top = 23
      AutoSize = False
      Caption = 'Committed Date'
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
      Width = 115
      AnchorX = 129
      AnchorY = 33
    end
    object edDelCommit: TcxDBDateEdit
      Left = 135
      Top = 23
      DataBinding.DataField = 'Punch_Del_CommitDate'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      Width = 80
    end
    object memDelMissingReasons: TcxDBMemo
      Left = 135
      Top = 174
      DataBinding.DataField = 'Punch_Del_MissingReasons'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.ScrollBars = ssVertical
      TabOrder = 11
      Height = 64
      Width = 160
    end
    object cxLabel22: TcxLabel
      Left = 47
      Top = 175
      Caption = 'Missing Reasons'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel8: TcxLabel
      Left = 10
      Top = 104
      Caption = 'Missing Item Description'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel [4]
    Left = 610
    Top = 125
    Width = 306
    Height = 330
    Align = alCustom
    Buttons = []
    Caption = 'Install Punch List'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object Label3: TLabel
      Left = 66
      Top = 301
      Width = 63
      Height = 13
      Caption = 'Logged In By'
    end
    object Label4: TLabel
      Left = 55
      Top = 274
      Width = 74
      Height = 13
      Caption = 'Logged In Date'
    end
    object edClosedByInst: TcxDBDateEdit
      Left = 135
      Top = 244
      DataBinding.DataField = 'Punch_Inst_CompleteDate'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edClosedByCSPropertiesEditValueChanged
      TabOrder = 0
      Width = 80
    end
    object cxLabel11: TcxLabel
      Left = 14
      Top = 244
      AutoSize = False
      Caption = 'Actual Complete Date'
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
      Width = 115
      AnchorX = 129
      AnchorY = 254
    end
    object cxLabel12: TcxLabel
      Left = -11
      Top = 50
      AutoSize = False
      Caption = '100% Complete'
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
      AnchorX = 129
      AnchorY = 60
    end
    object edInstComplete: TcxDBComboBox
      Left = 135
      Top = 50
      DataBinding.DataField = 'Punch_Inst_Complete'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Properties.Items.Strings = (
        'Yes'
        'No')
      Properties.OnCloseUp = edInstCompletePropertiesCloseUp
      TabOrder = 3
      Width = 80
    end
    object cxLabel13: TcxLabel
      Left = 37
      Top = 78
      Caption = '# of Missing Items'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edInstMissingItems: TcxDBTextEdit
      Left = 135
      Top = 77
      DataBinding.DataField = 'Punch_Inst_MissingItems'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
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
    object memInstMissingComments: TcxDBMemo
      Left = 135
      Top = 104
      DataBinding.DataField = 'Punch_Inst_MissingComments'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.ScrollBars = ssVertical
      TabOrder = 6
      Height = 64
      Width = 160
    end
    object edLoggedInByInst: TcxDBTextEdit
      Left = 135
      Top = 298
      TabStop = False
      DataBinding.DataField = 'Punch_Inst_LoggedInBy'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 7
      Width = 80
    end
    object edLoggedInDateInst: TcxDBDateEdit
      Left = 135
      Top = 271
      TabStop = False
      DataBinding.DataField = 'Punch_Inst_LoggedInDate'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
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
      Width = 80
    end
    object cxLabel15: TcxLabel
      Left = 14
      Top = 23
      AutoSize = False
      Caption = 'Committed Date'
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
      Width = 115
      AnchorX = 129
      AnchorY = 33
    end
    object edInstCommit: TcxDBDateEdit
      Left = 135
      Top = 23
      DataBinding.DataField = 'Punch_Inst_CommitDate'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      Width = 80
    end
    object memInstMissingReasons: TcxDBMemo
      Left = 135
      Top = 174
      DataBinding.DataField = 'Punch_Inst_MissingReasons'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.ScrollBars = ssVertical
      TabOrder = 11
      Height = 64
      Width = 160
    end
    object cxLabel23: TcxLabel
      Left = 47
      Top = 175
      Caption = 'Missing Reasons'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel14: TcxLabel
      Left = 10
      Top = 104
      Caption = 'Missing Item Description'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
  end
  object pnlJobInfo: TJvCaptionPanel [5]
    Left = 0
    Top = 47
    Width = 916
    Height = 78
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    object Label5: TLabel
      Left = 735
      Top = 49
      Width = 83
      Height = 13
      Caption = 'Committed Install'
    end
    object edContractor: TcxDBTextEdit
      Left = 96
      Top = 46
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 0
      Width = 200
    end
    object lblJobnum: TcxLabel
      Left = 58
      Top = 23
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 96
      Top = 22
      TabStop = False
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 2
      Width = 54
    end
    object lblPart: TcxLabel
      Left = 153
      Top = 23
      Caption = 'Part'
    end
    object edPart: TcxDBTextEdit
      Left = 177
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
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
      Width = 36
    end
    object lblSalesRep: TcxLabel
      Left = 215
      Top = 23
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblContractor: TcxLabel
      Left = 34
      Top = 47
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblJobName: TcxLabel
      Left = 385
      Top = 23
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 442
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 8
      Width = 200
    end
    object lblJobLocation: TcxLabel
      Left = 369
      Top = 47
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 442
      Top = 46
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 10
      Width = 200
    end
    object edSalesRep: TcxDBTextEdit
      Left = 266
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 11
      Width = 30
    end
    object lblLFSizeFinal: TcxLabel
      Left = 756
      Top = 23
      Caption = 'LF Size Final'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edLFSizeFinal: TcxDBTextEdit
      Left = 824
      Top = 22
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 13
      Width = 46
    end
    object edCommittedInstall: TcxDBDateEdit
      Left = 824
      Top = 46
      DataBinding.DataField = 'Committed_CabInstall'
      DataBinding.DataSource = frmDeliverySchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 14
      Width = 80
    end
  end
  object pnlPartsInfo: TJvCaptionPanel [6]
    Left = 0
    Top = 455
    Width = 916
    Height = 358
    Align = alBottom
    Buttons = []
    Caption = 'Parts Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 6
    object cxGrid1: TcxGrid
      Left = 1
      Top = 22
      Width = 908
      Height = 329
      Align = alClient
      TabOrder = 0
      object gvPartsInfo: TcxGridDBTableView
        OnKeyDown = gvPartsInfoKeyDown
        Navigator.Buttons.CustomButtons = <>
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        OnCanFocusRecord = gvPartsInfoCanFocusRecord
        OnEditing = gvPartsInfoEditing
        OnEditKeyDown = gvPartsInfoEditKeyDown
        DataController.DataSource = frmDeliverySchedule.dsPartsList
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        OnColumnHeaderClick = gvPartsInfoColumnHeaderClick
        object gvPartsInfoID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvPartsInfoJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvPartsInfoJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvPartsInfoPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvPartsInfoQuantity: TcxGridDBColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'Quantity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 28
        end
        object gvPartsInfoCategory: TcxGridDBColumn
          DataBinding.FieldName = 'Category'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Part'
          Properties.ListColumns = <
            item
              FieldName = 'Part'
            end>
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoParts: TcxGridDBColumn
          DataBinding.FieldName = 'Parts'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 194
        end
        object gvPartsInfoInstructions: TcxGridDBColumn
          DataBinding.FieldName = 'Instructions'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 500
        end
        object gvPartsInfoWood_Type: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Wood_Type'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Wood'
          Properties.ListColumns = <
            item
              FieldName = 'Wood'
            end>
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvPartsInfoFinish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'FinishType'
          Properties.ListColumns = <
            item
              FieldName = 'FinishType'
            end>
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvPartsInfoFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Finish_Color'
          Properties.ListColumns = <
            item
              FieldName = 'Finish_Color'
            end>
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvPartsInfoDeliveryCheck: TcxGridDBColumn
          Caption = 'Delivered'
          DataBinding.FieldName = 'DeliveryCheck'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvPartsInfoInstallCheck: TcxGridDBColumn
          Caption = 'Installed'
          DataBinding.FieldName = 'InstallCheck'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvPartsInfoType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 53
        end
        object gvPartsInfoMfgNotes: TcxGridDBColumn
          Caption = 'Mfg Notes'
          DataBinding.FieldName = 'MfgNotes'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvPartsInfoFinishNotes: TcxGridDBColumn
          Caption = 'Finish Notes'
          DataBinding.FieldName = 'FinishNotes'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvPartsInfoMfgDate: TcxGridDBColumn
          Caption = 'Mfg Complete'
          DataBinding.FieldName = 'MfgDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoFinishDate: TcxGridDBColumn
          Caption = 'Finish Complete'
          DataBinding.FieldName = 'FinishDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoMfgPLCom: TcxGridDBColumn
          Caption = 'Mfg PL Commit DT'
          DataBinding.FieldName = 'MfgPLCom'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoDelPLCom: TcxGridDBColumn
          Caption = 'Delivery PL Commit DT'
          DataBinding.FieldName = 'DelPLCom'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoInstallPLCom: TcxGridDBColumn
          Caption = 'Install PL Commit DT'
          DataBinding.FieldName = 'InstallPLCom'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvPartsInfoLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvPartsInfo
      end
    end
  end
end
