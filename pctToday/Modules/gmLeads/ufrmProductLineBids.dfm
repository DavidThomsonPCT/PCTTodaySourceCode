object frmProductLineBids: TfrmProductLineBids
  Left = 0
  Top = 0
  Caption = 'Product Line Bids'
  ClientHeight = 759
  ClientWidth = 386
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
    Width = 386
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 193
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmProductLines.imgLstNavButtons
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 41
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 82
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
    end
  end
  object pnlApp: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 386
    Height = 120
    Align = alTop
    Buttons = []
    Caption = 'Appliance'
    CaptionColor = clMoneyGreen
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object lbAppRequestBy: TLabel
      Left = 33
      Top = 27
      Width = 58
      Height = 15
      Alignment = taRightJustify
      Caption = 'Request by'
    end
    object lbAppRequestDate: TLabel
      Left = 242
      Top = 27
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object lbAppCompleteBy: TLabel
      Left = 23
      Top = 56
      Width = 68
      Height = 15
      Alignment = taRightJustify
      Caption = 'Complete by'
    end
    object lbAppCompleteDate: TLabel
      Left = 242
      Top = 56
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object lbAppBidSendBy: TLabel
      Left = 29
      Top = 85
      Width = 62
      Height = 15
      Alignment = taRightJustify
      Caption = 'Bid Send by'
    end
    object lbAppBidSendDate: TLabel
      Left = 242
      Top = 85
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object edtAppRequestedBy: TcxDBTextEdit
      Left = 97
      Top = 24
      DataBinding.DataField = 'Requested_By'
      DataBinding.DataSource = dsAppliance
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 110
    end
    object edtAppCompleteBy: TcxDBTextEdit
      Left = 97
      Top = 53
      DataBinding.DataField = 'Complete_By'
      DataBinding.DataSource = dsAppliance
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 110
    end
    object edtAppBidSentBy: TcxDBTextEdit
      Left = 97
      Top = 82
      DataBinding.DataField = 'BidSent_By'
      DataBinding.DataSource = dsAppliance
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 110
    end
    object edtAppRequestedDate: TcxDBDateEdit
      Left = 272
      Top = 24
      DataBinding.DataField = 'Requested_Date'
      DataBinding.DataSource = dsAppliance
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtAppRequestedDatePropertiesCloseUp
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      OnExit = edtAppRequestedDatePropertiesCloseUp
      Width = 90
    end
    object edtAppCompleteDate: TcxDBDateEdit
      Left = 272
      Top = 53
      DataBinding.DataField = 'Complete_Date'
      DataBinding.DataSource = dsAppliance
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtAppCompleteDatePropertiesCloseUp
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      OnExit = edtAppCompleteDatePropertiesCloseUp
      Width = 90
    end
    object edtAppBidSentDate: TcxDBDateEdit
      Left = 272
      Top = 82
      DataBinding.DataField = 'BidSent_Date'
      DataBinding.DataSource = dsAppliance
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtAppBidSentDatePropertiesCloseUp
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      OnExit = edtAppBidSentDatePropertiesCloseUp
      Width = 90
    end
  end
  object pnlSS: TJvCaptionPanel
    Left = 0
    Top = 161
    Width = 386
    Height = 120
    Align = alTop
    Buttons = []
    Caption = 'Solid Surface'
    CaptionColor = clYellow
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object lbSSRequestBy: TLabel
      Left = 33
      Top = 27
      Width = 58
      Height = 15
      Alignment = taRightJustify
      Caption = 'Request by'
    end
    object lbSSRequestDate: TLabel
      Left = 242
      Top = 27
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object lbSSCompleteBy: TLabel
      Left = 23
      Top = 56
      Width = 68
      Height = 15
      Alignment = taRightJustify
      Caption = 'Complete by'
    end
    object lbSSCompleteDate: TLabel
      Left = 242
      Top = 56
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object lbSSBidSendBy: TLabel
      Left = 29
      Top = 85
      Width = 62
      Height = 15
      Alignment = taRightJustify
      Caption = 'Bid Send by'
    end
    object lbSSBidSendDate: TLabel
      Left = 242
      Top = 85
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object edtSSRequestedBy: TcxDBTextEdit
      Left = 97
      Top = 24
      DataBinding.DataField = 'Requested_By'
      DataBinding.DataSource = dsCounterTop
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 110
    end
    object edtSSCompleteBy: TcxDBTextEdit
      Left = 97
      Top = 53
      DataBinding.DataField = 'Complete_By'
      DataBinding.DataSource = dsCounterTop
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 110
    end
    object edtSSBidSentBy: TcxDBTextEdit
      Left = 97
      Top = 82
      DataBinding.DataField = 'BidSent_By'
      DataBinding.DataSource = dsCounterTop
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 110
    end
    object edtSSRequestedDate: TcxDBDateEdit
      Left = 272
      Top = 24
      DataBinding.DataField = 'Requested_Date'
      DataBinding.DataSource = dsCounterTop
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtAppRequestedDatePropertiesCloseUp
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      OnExit = edtAppRequestedDatePropertiesCloseUp
      Width = 90
    end
    object edtSSCompleteDate: TcxDBDateEdit
      Left = 272
      Top = 53
      DataBinding.DataField = 'Complete_Date'
      DataBinding.DataSource = dsCounterTop
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtAppCompleteDatePropertiesCloseUp
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      OnExit = edtAppCompleteDatePropertiesCloseUp
      Width = 90
    end
    object edtSSBidSentDate: TcxDBDateEdit
      Left = 272
      Top = 82
      DataBinding.DataField = 'BidSent_Date'
      DataBinding.DataSource = dsCounterTop
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtAppBidSentDatePropertiesCloseUp
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      OnExit = edtAppBidSentDatePropertiesCloseUp
      Width = 90
    end
  end
  object pnlTL: TJvCaptionPanel
    Left = 0
    Top = 281
    Width = 386
    Height = 120
    Align = alTop
    Buttons = []
    Caption = 'Tile'
    CaptionColor = 33603839
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object lbTLRequestBy: TLabel
      Left = 33
      Top = 27
      Width = 58
      Height = 15
      Alignment = taRightJustify
      Caption = 'Request by'
    end
    object lbTLRequestDate: TLabel
      Left = 242
      Top = 27
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object lbTLCompleteBy: TLabel
      Left = 23
      Top = 56
      Width = 68
      Height = 15
      Alignment = taRightJustify
      Caption = 'Complete by'
    end
    object lbTLCompleteDate: TLabel
      Left = 242
      Top = 56
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object lbTLBidSendBy: TLabel
      Left = 29
      Top = 85
      Width = 62
      Height = 15
      Alignment = taRightJustify
      Caption = 'Bid Send by'
    end
    object lbTLBidSendDate: TLabel
      Left = 242
      Top = 85
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object edtTLRequestedBy: TcxDBTextEdit
      Left = 97
      Top = 24
      DataBinding.DataField = 'Requested_By'
      DataBinding.DataSource = dsTile
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 110
    end
    object edtTLCompleteBy: TcxDBTextEdit
      Left = 97
      Top = 53
      DataBinding.DataField = 'Complete_By'
      DataBinding.DataSource = dsTile
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 110
    end
    object edtTLBidSentBy: TcxDBTextEdit
      Left = 97
      Top = 82
      DataBinding.DataField = 'BidSent_By'
      DataBinding.DataSource = dsTile
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 110
    end
    object edtTLRequestedDate: TcxDBDateEdit
      Left = 272
      Top = 24
      DataBinding.DataField = 'Requested_Date'
      DataBinding.DataSource = dsTile
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtAppRequestedDatePropertiesCloseUp
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      OnExit = edtAppRequestedDatePropertiesCloseUp
      Width = 90
    end
    object edtTLCompleteDate: TcxDBDateEdit
      Left = 272
      Top = 53
      DataBinding.DataField = 'Complete_Date'
      DataBinding.DataSource = dsTile
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      OnExit = edtAppCompleteDatePropertiesCloseUp
      Width = 90
    end
    object edtTLBidSentDate: TcxDBDateEdit
      Left = 272
      Top = 82
      DataBinding.DataField = 'BidSent_Date'
      DataBinding.DataSource = dsTile
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      OnExit = edtAppBidSentDatePropertiesCloseUp
      Width = 90
    end
  end
  object pnlWD: TJvCaptionPanel
    Left = 0
    Top = 401
    Width = 386
    Height = 120
    Align = alTop
    Buttons = []
    Caption = 'Wood'
    CaptionColor = 551207116
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    object lbWDRequestBy: TLabel
      Left = 33
      Top = 27
      Width = 58
      Height = 15
      Alignment = taRightJustify
      Caption = 'Request by'
    end
    object lbWDRequestDate: TLabel
      Left = 242
      Top = 27
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object lbWDCompleteBy: TLabel
      Left = 23
      Top = 56
      Width = 68
      Height = 15
      Alignment = taRightJustify
      Caption = 'Complete by'
    end
    object lbWDCompleteDate: TLabel
      Left = 242
      Top = 56
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object lbWDBidSendBy: TLabel
      Left = 29
      Top = 85
      Width = 62
      Height = 15
      Alignment = taRightJustify
      Caption = 'Bid Send by'
    end
    object lbWDBidSendDate: TLabel
      Left = 242
      Top = 85
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object edtWDRequestedBy: TcxDBTextEdit
      Left = 97
      Top = 24
      DataBinding.DataField = 'Requested_By'
      DataBinding.DataSource = dsWood
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 110
    end
    object edtWDCompleteBy: TcxDBTextEdit
      Left = 97
      Top = 53
      DataBinding.DataField = 'Complete_By'
      DataBinding.DataSource = dsWood
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 110
    end
    object edtWDBidSentBy: TcxDBTextEdit
      Left = 97
      Top = 82
      DataBinding.DataField = 'BidSent_By'
      DataBinding.DataSource = dsWood
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 110
    end
    object edtWDRequestedDate: TcxDBDateEdit
      Left = 272
      Top = 24
      DataBinding.DataField = 'Requested_Date'
      DataBinding.DataSource = dsWood
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtAppRequestedDatePropertiesCloseUp
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      OnExit = edtAppRequestedDatePropertiesCloseUp
      Width = 90
    end
    object edtWDCompleteDate: TcxDBDateEdit
      Left = 272
      Top = 53
      DataBinding.DataField = 'Complete_Date'
      DataBinding.DataSource = dsWood
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      OnExit = edtAppCompleteDatePropertiesCloseUp
      Width = 90
    end
    object edtWDBidSentDate: TcxDBDateEdit
      Left = 272
      Top = 82
      DataBinding.DataField = 'BidSent_Date'
      DataBinding.DataSource = dsWood
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      OnExit = edtAppBidSentDatePropertiesCloseUp
      Width = 90
    end
  end
  object pnlCP: TJvCaptionPanel
    Left = 0
    Top = 521
    Width = 386
    Height = 120
    Align = alTop
    Buttons = []
    Caption = 'Carpet'
    CaptionColor = 542411668
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 6
    object lbCPRequestBy: TLabel
      Left = 33
      Top = 27
      Width = 58
      Height = 15
      Alignment = taRightJustify
      Caption = 'Request by'
    end
    object lbCPRequestDate: TLabel
      Left = 242
      Top = 27
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object lbCPCompleteBy: TLabel
      Left = 23
      Top = 56
      Width = 68
      Height = 15
      Alignment = taRightJustify
      Caption = 'Complete by'
    end
    object lbCPCompleteDate: TLabel
      Left = 242
      Top = 56
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object lbCPBidSendBy: TLabel
      Left = 29
      Top = 85
      Width = 62
      Height = 15
      Alignment = taRightJustify
      Caption = 'Bid Send by'
    end
    object lbCPBidSendDate: TLabel
      Left = 242
      Top = 85
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object edtCPRequestedBy: TcxDBTextEdit
      Left = 97
      Top = 24
      DataBinding.DataField = 'Requested_By'
      DataBinding.DataSource = dsCarpet
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 110
    end
    object edtCPCompleteBy: TcxDBTextEdit
      Left = 97
      Top = 53
      DataBinding.DataField = 'Complete_By'
      DataBinding.DataSource = dsCarpet
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 110
    end
    object edtCPBidSentBy: TcxDBTextEdit
      Left = 97
      Top = 82
      DataBinding.DataField = 'BidSent_By'
      DataBinding.DataSource = dsCarpet
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 110
    end
    object edtCPRequestedDate: TcxDBDateEdit
      Left = 272
      Top = 24
      DataBinding.DataField = 'Requested_Date'
      DataBinding.DataSource = dsCarpet
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtAppRequestedDatePropertiesCloseUp
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      OnExit = edtAppRequestedDatePropertiesCloseUp
      Width = 90
    end
    object edtCPCompleteDate: TcxDBDateEdit
      Left = 272
      Top = 53
      DataBinding.DataField = 'Complete_Date'
      DataBinding.DataSource = dsCarpet
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      OnExit = edtAppCompleteDatePropertiesCloseUp
      Width = 90
    end
    object edtCPBidSentDate: TcxDBDateEdit
      Left = 272
      Top = 82
      DataBinding.DataField = 'BidSent_Date'
      DataBinding.DataSource = dsCarpet
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      OnExit = edtAppBidSentDatePropertiesCloseUp
      Width = 90
    end
  end
  object pnlWC: TJvCaptionPanel
    Left = 0
    Top = 641
    Width = 386
    Height = 118
    Align = alClient
    Buttons = []
    Caption = 'Window'
    CaptionColor = 546815685
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lbWCRequestBy: TLabel
      Left = 33
      Top = 27
      Width = 58
      Height = 15
      Alignment = taRightJustify
      Caption = 'Request by'
    end
    object lbWCRequestDate: TLabel
      Left = 242
      Top = 27
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object lbWCCompleteBy: TLabel
      Left = 23
      Top = 56
      Width = 68
      Height = 15
      Alignment = taRightJustify
      Caption = 'Complete by'
    end
    object lbWCCompleteDate: TLabel
      Left = 242
      Top = 56
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object lbWCBidSendBy: TLabel
      Left = 29
      Top = 85
      Width = 62
      Height = 15
      Alignment = taRightJustify
      Caption = 'Bid Send by'
    end
    object lbWCBidSendDate: TLabel
      Left = 242
      Top = 85
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object edtWCRequestedBy: TcxDBTextEdit
      Left = 97
      Top = 24
      DataBinding.DataField = 'Requested_By'
      DataBinding.DataSource = dsWindow
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 110
    end
    object edtWCCompleteBy: TcxDBTextEdit
      Left = 97
      Top = 53
      DataBinding.DataField = 'Complete_By'
      DataBinding.DataSource = dsWindow
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 110
    end
    object edtWCBidSentBy: TcxDBTextEdit
      Left = 97
      Top = 82
      DataBinding.DataField = 'BidSent_By'
      DataBinding.DataSource = dsWindow
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 110
    end
    object edtWCRequestedDate: TcxDBDateEdit
      Left = 272
      Top = 24
      DataBinding.DataField = 'Requested_Date'
      DataBinding.DataSource = dsWindow
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtAppRequestedDatePropertiesCloseUp
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      OnExit = edtAppRequestedDatePropertiesCloseUp
      Width = 90
    end
    object edtWCCompleteDate: TcxDBDateEdit
      Left = 272
      Top = 53
      DataBinding.DataField = 'Complete_Date'
      DataBinding.DataSource = dsWindow
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      OnExit = edtAppCompleteDatePropertiesCloseUp
      Width = 90
    end
    object edtWCBidSentDate: TcxDBDateEdit
      Left = 272
      Top = 82
      DataBinding.DataField = 'BidSent_Date'
      DataBinding.DataSource = dsWindow
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      OnExit = edtAppBidSentDatePropertiesCloseUp
      Width = 90
    end
  end
  object ActionList1: TActionList
    Images = dmProductLines.imgLstNavButtons
    OnUpdate = ActionList1Update
    Left = 224
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 10
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 9
      OnExecute = acCancelExecute
    end
  end
  object datAppliance: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    AfterOpen = datApplianceAfterOpen
    BeforePost = datApplianceBeforePost
    OnNewRecord = datApplianceNewRecord
    CommandText = 
      'SELECT ID'#13#10#9',JobID'#13#10#9',LoggedIn_By'#13#10#9',LoggedIn_Date'#13#10#9',Requested_' +
      'By'#13#10#9',Requested_Date'#13#10#9',Complete_By'#13#10#9',Complete_Date'#13#10#9',BidSent_' +
      'By'#13#10#9',BidSent_Date'#13#10#9',AccountManagerID'#13#10#9',PriceScheduleID'#13#10'FROM ' +
      'Appliance_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 56
    Top = 80
  end
  object datCounterTop: TADODataSet
    Connection = dmProductLines.conMPCS
    AfterOpen = datCounterTopAfterOpen
    BeforePost = datApplianceBeforePost
    OnNewRecord = datApplianceNewRecord
    CommandText = 
      'SELECT ID'#13#10#9',JobID'#13#10#9',LoggedIn_By'#13#10#9',LoggedIn_Date'#13#10#9',Requested_' +
      'By'#13#10#9',Requested_Date'#13#10#9',Complete_By'#13#10#9',Complete_Date'#13#10#9',BidSent_' +
      'By'#13#10#9',BidSent_Date'#13#10#9',AccountManagerID'#13#10#9',PriceScheduleID'#13#10'FROM ' +
      'CounterTop_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 56
    Top = 192
  end
  object datTile: TADODataSet
    Connection = dmProductLines.conMPCS
    AfterOpen = datTileAfterOpen
    BeforePost = datApplianceBeforePost
    OnNewRecord = datApplianceNewRecord
    CommandText = 
      'SELECT ID'#13#10#9',JobID'#13#10#9',LoggedIn_By'#13#10#9',LoggedIn_Date'#13#10#9',Requested_' +
      'By'#13#10#9',Requested_Date'#13#10#9',Complete_By'#13#10#9',Complete_Date'#13#10#9',BidSent_' +
      'By'#13#10#9',BidSent_Date'#13#10#9',AccountManagerID'#13#10#9',PriceScheduleID'#13#10'FROM ' +
      'Tile_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 56
    Top = 320
  end
  object datWood: TADODataSet
    Connection = dmProductLines.conMPCS
    AfterOpen = datWoodAfterOpen
    BeforePost = datApplianceBeforePost
    OnNewRecord = datApplianceNewRecord
    CommandText = 
      'SELECT ID'#13#10#9',JobID'#13#10#9',LoggedIn_By'#13#10#9',LoggedIn_Date'#13#10#9',Requested_' +
      'By'#13#10#9',Requested_Date'#13#10#9',Complete_By'#13#10#9',Complete_Date'#13#10#9',BidSent_' +
      'By'#13#10#9',BidSent_Date'#13#10#9',AccountManagerID'#13#10#9',PriceScheduleID'#13#10'FROM ' +
      'Wood_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 56
    Top = 440
  end
  object datCarpet: TADODataSet
    Connection = dmProductLines.conMPCS
    AfterOpen = datCarpetAfterOpen
    BeforePost = datApplianceBeforePost
    OnNewRecord = datApplianceNewRecord
    CommandText = 
      'SELECT ID'#13#10#9',JobID'#13#10#9',LoggedIn_By'#13#10#9',LoggedIn_Date'#13#10#9',Requested_' +
      'By'#13#10#9',Requested_Date'#13#10#9',Complete_By'#13#10#9',Complete_Date'#13#10#9',BidSent_' +
      'By'#13#10#9',BidSent_Date'#13#10#9',AccountManagerID'#13#10#9',PriceScheduleID'#13#10'FROM ' +
      'Carpet_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 56
    Top = 568
  end
  object datWindow: TADODataSet
    Connection = dmProductLines.conMPCS
    AfterOpen = datWindowAfterOpen
    BeforePost = datApplianceBeforePost
    OnNewRecord = datApplianceNewRecord
    CommandText = 
      'SELECT ID'#13#10#9',JobID'#13#10#9',LoggedIn_By'#13#10#9',LoggedIn_Date'#13#10#9',Requested_' +
      'By'#13#10#9',Requested_Date'#13#10#9',Complete_By'#13#10#9',Complete_Date'#13#10#9',BidSent_' +
      'By'#13#10#9',BidSent_Date'#13#10#9',AccountManagerID'#13#10#9',PriceScheduleID'#13#10'FROM ' +
      'Window_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 56
    Top = 696
  end
  object dsAppliance: TDataSource
    DataSet = datAppliance
    Left = 88
    Top = 80
  end
  object dsCounterTop: TDataSource
    DataSet = datCounterTop
    Left = 88
    Top = 192
  end
  object dsTile: TDataSource
    DataSet = datTile
    Left = 88
    Top = 320
  end
  object dsWood: TDataSource
    DataSet = datWood
    Left = 88
    Top = 440
  end
  object dsCarpet: TDataSource
    DataSet = datCarpet
    Left = 88
    Top = 568
  end
  object dsWindow: TDataSource
    DataSet = datWindow
    Left = 88
    Top = 696
  end
  object qryJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT ID, AccountManagerID'#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 120
  end
  object qrySSCurrentPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 ID'#13#10'FROM CounterTop_Price_Schedule'#13#10'ORDER BY ID DES' +
      'C'
    Parameters = <>
    Left = 172
  end
end
