inherited frmShopHoursForm: TfrmShopHoursForm
  Left = 2069
  Top = 41
  Caption = 'Load Jobs Data Entry Form'
  ClientHeight = 393
  ClientWidth = 404
  ExplicitLeft = 2069
  ExplicitTop = 41
  ExplicitWidth = 414
  ExplicitHeight = 422
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Top = 39
    Width = 404
    Height = 335
    ExplicitLeft = 2
    ExplicitTop = 39
    ExplicitWidth = 349
    ExplicitHeight = 313
  end
  object Label7: TLabel [1]
    Left = 20
    Top = 236
    Width = 78
    Height = 13
    Caption = 'Site Ready Date'
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 374
    Width = 404
    ExplicitTop = 352
    ExplicitWidth = 354
  end
  object ToolBar1: TToolBar [3]
    Left = 0
    Top = 0
    Width = 404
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
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 13
      Style = tbsSeparator
    end
  end
  object pnlJobInfo: TJvCaptionPanel [4]
    Left = 0
    Top = 39
    Width = 404
    Height = 335
    Align = alClient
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
    ExplicitWidth = 340
    ExplicitHeight = 289
    object Label15: TLabel
      Left = 223
      Top = 303
      Width = 55
      Height = 13
      Caption = 'Shop Hours'
    end
    object Label1: TLabel
      Left = 207
      Top = 249
      Width = 71
      Height = 13
      Caption = 'Mfg Start Date'
    end
    object Label2: TLabel
      Left = 250
      Top = 276
      Width = 28
      Height = 13
      Caption = 'Order'
    end
    object Label5: TLabel
      Left = 204
      Top = 150
      Width = 78
      Height = 13
      Alignment = taRightJustify
      Caption = 'Site Ready Date'
    end
    object Label6: TLabel
      Left = 207
      Top = 175
      Width = 75
      Height = 13
      Caption = 'Comm. Delivery'
    end
    object Label8: TLabel
      Left = 212
      Top = 202
      Width = 70
      Height = 13
      Caption = 'Planned Install'
    end
    object Label9: TLabel
      Left = 24
      Top = 147
      Width = 50
      Height = 26
      Alignment = taRightJustify
      Caption = 'Delivery Comments'
      WordWrap = True
    end
    object lblJobnum: TcxLabel
      Left = 42
      Top = 29
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 80
      Top = 28
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 4
      Width = 71
    end
    object lblPart: TcxLabel
      Left = 174
      Top = 31
      Caption = 'Part'
    end
    object lblSalesRep: TcxLabel
      Left = 277
      Top = 31
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edSalesRep: TcxDBTextEdit
      Left = 334
      Top = 28
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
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
      Width = 50
    end
    object lblContractor: TcxLabel
      Left = 18
      Top = 55
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 80
      Top = 54
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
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
      Width = 304
    end
    object lblJobName: TcxLabel
      Left = 23
      Top = 81
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 80
      Top = 81
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 12
      Width = 304
    end
    object lblJobLocation: TcxLabel
      Left = 7
      Top = 107
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 80
      Top = 106
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 14
      Width = 304
    end
    object edPart: TcxDBTextEdit
      Left = 204
      Top = 28
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 15
      Width = 47
    end
    object edShopHours: TcxDBTextEdit
      Left = 284
      Top = 300
      DataBinding.DataField = 'HoursPerJob'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edShopHoursPropertiesEditValueChanged
      TabOrder = 18
      Width = 100
    end
    object edStartDate: TcxDBDateEdit
      Left = 284
      Top = 246
      TabStop = False
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Properties.DateButtons = [btnToday]
      TabOrder = 0
      OnEditing = edStartDateEditing
      OnEnter = edStartDateEnter
      Width = 100
    end
    object edOrder: TcxDBTextEdit
      Left = 284
      Top = 273
      DataBinding.DataField = 'Orders'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edShopHoursPropertiesEditValueChanged
      TabOrder = 17
      Width = 100
    end
    object edSiteReady: TcxDBDateEdit
      Left = 284
      Top = 147
      TabStop = False
      DataBinding.DataField = 'Site_Ready_Date'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Properties.DateButtons = [btnToday]
      TabOrder = 3
      OnEditing = edStartDateEditing
      OnEnter = edStartDateEnter
      Width = 100
    end
    object edPlannedShipped: TcxDBDateEdit
      Left = 284
      Top = 172
      TabStop = False
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Properties.DateButtons = [btnToday]
      TabOrder = 2
      OnEditing = edStartDateEditing
      OnEnter = edStartDateEnter
      Width = 100
    end
    object edPlannedInstall: TcxDBDateEdit
      Left = 284
      Top = 199
      TabStop = False
      DataBinding.DataField = 'Planned_Install_Date'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Properties.DateButtons = [btnToday]
      TabOrder = 1
      OnEditing = edStartDateEditing
      OnEnter = edStartDateEnter
      Width = 100
    end
    object memDeliveryComments: TcxDBMemo
      Left = 80
      Top = 147
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      TabOrder = 16
      Height = 73
      Width = 118
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 244
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 276
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 212
    Top = 6
  end
end
