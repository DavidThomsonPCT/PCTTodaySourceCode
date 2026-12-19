object frmFloorBidSoldFinalized: TfrmFloorBidSoldFinalized
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Bid / Sold / Finalized'
  ClientHeight = 603
  ClientWidth = 803
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlMain: TPanel
    Left = 0
    Top = 0
    Width = 803
    Height = 603
    Align = alClient
    TabOrder = 0
    object pnlFLBid: TJvCaptionPanel
      Left = 1
      Top = 105
      Width = 801
      Height = 163
      Align = alTop
      Buttons = []
      Caption = 'Bid Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object cxLabel1: TcxLabel
        Left = 85
        Top = 76
        Caption = 'Tile'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taRightJustify
        AnchorX = 105
      end
      object cxLabel2: TcxLabel
        Left = 73
        Top = 103
        Caption = 'Wood'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taRightJustify
        AnchorX = 105
      end
      object cxLabel3: TcxLabel
        Left = 68
        Top = 130
        Caption = 'Carpet'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taRightJustify
        AnchorX = 105
      end
      object edtTLBidSentAmount: TcxDBCurrencyEdit
        Left = 135
        Top = 75
        DataBinding.DataField = 'BidSent_Amount'
        DataBinding.DataSource = dsTile
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        Properties.OnChange = edtTLBidSentAmountPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 85
      end
      object edtWDBidSentAmount: TcxDBCurrencyEdit
        Left = 135
        Top = 102
        DataBinding.DataField = 'BidSent_Amount'
        DataBinding.DataSource = dsWood
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        Properties.OnChange = edtTLBidSentAmountPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 85
      end
      object edtCPBidSentAmount: TcxDBCurrencyEdit
        Left = 135
        Top = 129
        DataBinding.DataField = 'BidSent_Amount'
        DataBinding.DataSource = dsCarpet
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        Properties.OnChange = edtTLBidSentAmountPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 15
        Width = 85
      end
      object edtTLBidSentDate: TcxDBDateEdit
        Left = 570
        Top = 75
        DataBinding.DataField = 'BidSent_Date'
        DataBinding.DataSource = dsTile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 90
      end
      object edtWDBidSentDate: TcxDBDateEdit
        Left = 570
        Top = 102
        DataBinding.DataField = 'BidSent_Date'
        DataBinding.DataSource = dsWood
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 90
      end
      object edtCPBidSentDate: TcxDBDateEdit
        Left = 570
        Top = 129
        DataBinding.DataField = 'BidSent_Date'
        DataBinding.DataSource = dsCarpet
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 19
        Width = 90
      end
      object cxLabel13: TcxLabel
        Left = 157
        Top = 30
        Caption = 'Amount'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        AnchorX = 178
      end
      object cxLabel14: TcxLabel
        Left = 586
        Top = 30
        Caption = 'Bid Date'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        AnchorX = 608
      end
      object edtTLBidSquareFoot: TcxDBCurrencyEdit
        Left = 226
        Top = 75
        DataBinding.DataField = 'BidSent_SquareFoot'
        DataBinding.DataSource = dsTile
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 50
      end
      object edtWDBidSquareFoot: TcxDBCurrencyEdit
        Left = 226
        Top = 102
        DataBinding.DataField = 'BidSent_SquareFoot'
        DataBinding.DataSource = dsWood
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 50
      end
      object edtCPBidSquareFoot: TcxDBCurrencyEdit
        Left = 226
        Top = 129
        DataBinding.DataField = 'BidSent_SquareFoot'
        DataBinding.DataSource = dsCarpet
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 16
        Width = 50
      end
      object edtBidSentByTL: TcxDBTextEdit
        Left = 666
        Top = 75
        DataBinding.DataField = 'BidSent_By'
        DataBinding.DataSource = dsTile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 85
      end
      object edtBidSentByWD: TcxDBTextEdit
        Left = 666
        Top = 102
        DataBinding.DataField = 'BidSent_By'
        DataBinding.DataSource = dsWood
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 85
      end
      object edtBidSentByCP: TcxDBTextEdit
        Left = 666
        Top = 129
        DataBinding.DataField = 'BidSent_By'
        DataBinding.DataSource = dsCarpet
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 20
        Width = 85
      end
      object cxLabel22: TcxLabel
        Left = 692
        Top = 30
        Caption = 'Bid By'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        AnchorX = 709
      end
      object edtTLBidMargin: TcxDBCurrencyEdit
        Left = 282
        Top = 75
        DataBinding.DataField = 'BidSent_Margin'
        DataBinding.DataSource = dsTile
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 45
      end
      object edtWDBidMargin: TcxDBCurrencyEdit
        Left = 282
        Top = 102
        DataBinding.DataField = 'BidSent_Margin'
        DataBinding.DataSource = dsWood
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 45
      end
      object edtCPBidMargin: TcxDBCurrencyEdit
        Left = 282
        Top = 129
        DataBinding.DataField = 'BidSent_Margin'
        DataBinding.DataSource = dsCarpet
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 17
        Width = 45
      end
      object cxLabel19: TcxLabel
        Left = 287
        Top = 17
        Caption = 'Bid Margin'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        Properties.WordWrap = True
        Width = 36
        AnchorX = 305
      end
      object edtTLBidRevision: TcxDBCurrencyEdit
        Left = 333
        Top = 75
        DataBinding.DataField = 'BidSent_Revision'
        DataBinding.DataSource = dsTile
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 35
      end
      object cxLabel20: TcxLabel
        Left = 334
        Top = 30
        Caption = 'Rev #'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        AnchorX = 351
      end
      object edtWDBidRevision: TcxDBCurrencyEdit
        Left = 333
        Top = 102
        DataBinding.DataField = 'BidSent_Revision'
        DataBinding.DataSource = dsWood
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 35
      end
      object edtCPBidRevision: TcxDBCurrencyEdit
        Left = 333
        Top = 129
        DataBinding.DataField = 'BidSent_Revision'
        DataBinding.DataSource = dsCarpet
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 18
        Width = 35
      end
      object cbTLBid: TcxCheckBox
        Left = 109
        Top = 76
        Style.TransparentBorder = False
        TabOrder = 0
        OnClick = cbTLBidClick
      end
      object cbWDBid: TcxCheckBox
        Left = 109
        Top = 103
        Style.TransparentBorder = False
        TabOrder = 7
        OnClick = cbWDBidClick
      end
      object cbCPBid: TcxCheckBox
        Left = 109
        Top = 130
        Style.TransparentBorder = False
        TabOrder = 14
        OnClick = cbCPBidClick
      end
      object Label2: TcxLabel
        Left = 235
        Top = 30
        Caption = 'Sq. Ft'
        StyleDisabled.TextColor = clWindowText
        Transparent = True
      end
      object lbTLBidClosed: TcxLabel
        Left = 757
        Top = 76
        Caption = 'Lost'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clRed
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clRed
      end
      object lbWDBidClosed: TcxLabel
        Left = 757
        Top = 103
        Caption = 'Lost'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clRed
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clRed
      end
      object lbCPBidClosed: TcxLabel
        Left = 757
        Top = 130
        Caption = 'Lost'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clRed
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clRed
      end
      object cxLabel10: TcxLabel
        Left = 46
        Top = 49
        Caption = 'Countertop'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taRightJustify
        AnchorX = 105
      end
      object cbSSBid: TcxCheckBox
        Left = 109
        Top = 49
        Style.TransparentBorder = False
        TabOrder = 34
        OnClick = cbSSBidClick
      end
      object edtSSBidSentAmount: TcxDBCurrencyEdit
        Left = 135
        Top = 48
        DataBinding.DataField = 'BidSent_Amount'
        DataBinding.DataSource = dsSolidSurface
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        Properties.OnChange = edtTLBidSentAmountPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 35
        Width = 85
      end
      object edtSSBidSquareFoot: TcxDBCurrencyEdit
        Left = 226
        Top = 48
        DataBinding.DataField = 'BidSent_SquareFoot'
        DataBinding.DataSource = dsSolidSurface
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 36
        Width = 50
      end
      object edtSSBidMargin: TcxDBCurrencyEdit
        Left = 282
        Top = 48
        DataBinding.DataField = 'BidSent_Margin'
        DataBinding.DataSource = dsSolidSurface
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 37
        Width = 45
      end
      object edtSSBidRevision: TcxDBCurrencyEdit
        Left = 333
        Top = 48
        DataBinding.DataField = 'BidSent_Revision'
        DataBinding.DataSource = dsSolidSurface
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 38
        Width = 35
      end
      object edtSSBidSentDate: TcxDBDateEdit
        Left = 570
        Top = 48
        DataBinding.DataField = 'BidSent_Date'
        DataBinding.DataSource = dsSolidSurface
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 39
        Width = 90
      end
      object edtBidSentBySS: TcxDBTextEdit
        Left = 666
        Top = 48
        DataBinding.DataField = 'BidSent_By'
        DataBinding.DataSource = dsSolidSurface
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 40
        Width = 85
      end
      object lbSSBidClosed: TcxLabel
        Left = 757
        Top = 49
        Caption = 'Lost'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clRed
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clRed
      end
      object cxLabel37: TcxLabel
        Left = 378
        Top = 30
        Caption = 'Complete Date'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        AnchorX = 416
      end
      object cxLabel38: TcxLabel
        Left = 477
        Top = 30
        Caption = 'Complete By'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        AnchorX = 509
      end
      object edtSSCompleteDate: TcxDBDateEdit
        Left = 374
        Top = 48
        DataBinding.DataField = 'Complete_Date'
        DataBinding.DataSource = dsSolidSurface
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtSSCompleteDatePropertiesCloseUp
        Properties.OnValidate = edtSSCompleteDatePropertiesValidate
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 44
        OnExit = edtSSCompleteDatePropertiesCloseUp
        Width = 90
      end
      object edtSSCompleteBy: TcxDBTextEdit
        Left = 470
        Top = 48
        DataBinding.DataField = 'Complete_By'
        DataBinding.DataSource = dsSolidSurface
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 45
        Width = 85
      end
      object edtTLCompleteDate: TcxDBDateEdit
        Left = 374
        Top = 75
        DataBinding.DataField = 'Complete_Date'
        DataBinding.DataSource = dsTile
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnValidate = edtSSCompleteDatePropertiesValidate
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 46
        Width = 90
      end
      object edtTLCompleteBy: TcxDBTextEdit
        Left = 470
        Top = 75
        DataBinding.DataField = 'BidSent_By'
        DataBinding.DataSource = dsTile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 47
        Width = 85
      end
      object edtWDCompleteDate: TcxDBDateEdit
        Left = 374
        Top = 102
        DataBinding.DataField = 'Complete_Date'
        DataBinding.DataSource = dsWood
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnValidate = edtSSCompleteDatePropertiesValidate
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 48
        Width = 90
      end
      object edtWDCompleteBy: TcxDBTextEdit
        Left = 470
        Top = 102
        DataBinding.DataField = 'BidSent_By'
        DataBinding.DataSource = dsWood
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 49
        Width = 85
      end
      object edtCPCompleteDate: TcxDBDateEdit
        Left = 374
        Top = 128
        DataBinding.DataField = 'Complete_Date'
        DataBinding.DataSource = dsCarpet
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnValidate = edtSSCompleteDatePropertiesValidate
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 50
        Width = 90
      end
      object edtCPCompleteBy: TcxDBTextEdit
        Left = 470
        Top = 128
        DataBinding.DataField = 'BidSent_By'
        DataBinding.DataSource = dsCarpet
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 51
        Width = 85
      end
    end
    object pnlToolBar: TPanel
      Left = 1
      Top = 1
      Width = 801
      Height = 41
      Align = alTop
      TabOrder = 1
      object ToolBar1: TToolBar
        Left = 1
        Top = 1
        Width = 200
        Height = 39
        Align = alLeft
        ButtonHeight = 39
        ButtonWidth = 41
        Caption = 'ToolBar1'
        Images = dmProductLines.imgLstNavButtons
        TabOrder = 0
        object ToolButton1: TToolButton
          Left = 0
          Top = 0
          Action = acSave
        end
        object ToolButton2: TToolButton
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
        object btnSilver: TToolButton
          Left = 90
          Top = 0
          Caption = 'btnSilver'
          ImageIndex = 18
          Style = tbsCheck
          OnClick = btnGoldClick
        end
        object ToolButton4: TToolButton
          Left = 131
          Top = 0
          Width = 8
          Caption = 'ToolButton4'
          ImageIndex = 12
          Style = tbsSeparator
        end
        object btnGold: TToolButton
          Left = 139
          Top = 0
          Caption = 'Gold'
          ImageIndex = 11
          Style = tbsCheck
          OnClick = btnGoldClick
        end
      end
    end
    object pnlFLSold: TJvCaptionPanel
      Left = 1
      Top = 268
      Width = 801
      Height = 165
      Align = alTop
      Buttons = []
      Caption = 'Sold Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object cxLabel4: TcxLabel
        Left = 85
        Top = 77
        Caption = 'Tile'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taRightJustify
        AnchorX = 105
      end
      object cxLabel5: TcxLabel
        Left = 73
        Top = 104
        Caption = 'Wood'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taRightJustify
        AnchorX = 105
      end
      object cxLabel6: TcxLabel
        Left = 68
        Top = 131
        Caption = 'Carpet'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taRightJustify
        AnchorX = 105
      end
      object edtTLSoldAmount: TcxDBCurrencyEdit
        Left = 135
        Top = 75
        DataBinding.DataField = 'Sold_Amount'
        DataBinding.DataSource = dsTile
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        Properties.OnChange = edtTLSoldAmountPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 85
      end
      object edtWDSoldAmount: TcxDBCurrencyEdit
        Left = 135
        Top = 102
        DataBinding.DataField = 'Sold_Amount'
        DataBinding.DataSource = dsWood
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        Properties.OnChange = edtTLSoldAmountPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 85
      end
      object edtCPSoldAmount: TcxDBCurrencyEdit
        Left = 135
        Top = 129
        DataBinding.DataField = 'Sold_Amount'
        DataBinding.DataSource = dsCarpet
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        Properties.OnChange = edtTLSoldAmountPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 85
      end
      object edtTLSoldDate: TcxDBDateEdit
        Left = 374
        Top = 75
        DataBinding.DataField = 'Sold_Date'
        DataBinding.DataSource = dsTile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 90
      end
      object edtWDSoldDate: TcxDBDateEdit
        Left = 374
        Top = 102
        DataBinding.DataField = 'Sold_Date'
        DataBinding.DataSource = dsWood
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 90
      end
      object edtCPSoldDate: TcxDBDateEdit
        Left = 374
        Top = 129
        DataBinding.DataField = 'Sold_Date'
        DataBinding.DataSource = dsCarpet
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 17
        Width = 90
      end
      object cxLabel15: TcxLabel
        Left = 157
        Top = 30
        Caption = 'Amount'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        AnchorX = 178
      end
      object cxLabel16: TcxLabel
        Left = 386
        Top = 30
        Caption = 'Sold Date'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        AnchorX = 411
      end
      object edtTLSoldSquareFoot: TcxDBCurrencyEdit
        Left = 226
        Top = 75
        DataBinding.DataField = 'Sold_SquareFoot'
        DataBinding.DataSource = dsTile
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 50
      end
      object edtWDSoldSquareFoot: TcxDBCurrencyEdit
        Left = 226
        Top = 102
        DataBinding.DataField = 'Sold_SquareFoot'
        DataBinding.DataSource = dsWood
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 50
      end
      object edtCPSoldSquareFoot: TcxDBCurrencyEdit
        Left = 226
        Top = 129
        DataBinding.DataField = 'Sold_SquareFoot'
        DataBinding.DataSource = dsCarpet
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 14
        Width = 50
      end
      object edtSoldByTL: TcxDBTextEdit
        Left = 470
        Top = 76
        DataBinding.DataField = 'Sold_By'
        DataBinding.DataSource = dsTile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 23
        Width = 85
      end
      object edtSoldByWD: TcxDBTextEdit
        Left = 470
        Top = 102
        DataBinding.DataField = 'Sold_By'
        DataBinding.DataSource = dsWood
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 24
        Width = 85
      end
      object edtSoldByCP: TcxDBTextEdit
        Left = 470
        Top = 129
        DataBinding.DataField = 'Sold_By'
        DataBinding.DataSource = dsCarpet
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 25
        Width = 85
      end
      object cxLabel23: TcxLabel
        Left = 493
        Top = 30
        Caption = 'Sold By'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        AnchorX = 513
      end
      object cxLabel11: TcxLabel
        Left = 287
        Top = 18
        Caption = 'Sold Margin'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        Properties.WordWrap = True
        Width = 36
        AnchorX = 305
      end
      object cxLabel25: TcxLabel
        Left = 334
        Top = 30
        Caption = 'Rev #'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        AnchorX = 351
      end
      object edtTLSoldMargin: TcxDBCurrencyEdit
        Left = 282
        Top = 75
        DataBinding.DataField = 'Sold_Margin'
        DataBinding.DataSource = dsTile
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 45
      end
      object edtTLSoldRevision: TcxDBCurrencyEdit
        Left = 333
        Top = 75
        DataBinding.DataField = 'Sold_Revision'
        DataBinding.DataSource = dsTile
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 35
      end
      object edtWDSoldMargin: TcxDBCurrencyEdit
        Left = 282
        Top = 102
        DataBinding.DataField = 'Sold_Margin'
        DataBinding.DataSource = dsWood
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 45
      end
      object edtWDSoldRevision: TcxDBCurrencyEdit
        Left = 333
        Top = 102
        DataBinding.DataField = 'Sold_Revision'
        DataBinding.DataSource = dsWood
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 35
      end
      object edtCPSoldMargin: TcxDBCurrencyEdit
        Left = 282
        Top = 129
        DataBinding.DataField = 'Sold_Margin'
        DataBinding.DataSource = dsCarpet
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 15
        Width = 45
      end
      object edtCPSoldRevision: TcxDBCurrencyEdit
        Left = 333
        Top = 129
        DataBinding.DataField = 'Sold_Revision'
        DataBinding.DataSource = dsCarpet
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 16
        Width = 35
      end
      object cbTLSold: TcxCheckBox
        Left = 109
        Top = 77
        Enabled = False
        Style.TransparentBorder = False
        TabOrder = 0
        OnClick = cbTLSoldClick
      end
      object cbWDSold: TcxCheckBox
        Left = 109
        Top = 104
        Enabled = False
        Style.TransparentBorder = False
        TabOrder = 6
        OnClick = cbWDSoldClick
      end
      object cbCPSold: TcxCheckBox
        Left = 109
        Top = 131
        Enabled = False
        Style.TransparentBorder = False
        TabOrder = 12
        OnClick = cbCPSoldClick
      end
      object Label3: TcxLabel
        Left = 235
        Top = 30
        Caption = 'Sq. Ft'
        StyleDisabled.TextColor = clWindowText
        Transparent = True
      end
      object lbTLSoldClosed: TcxLabel
        Left = 561
        Top = 77
        Caption = 'Lost'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clRed
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clRed
      end
      object lbWDSoldClosed: TcxLabel
        Left = 561
        Top = 104
        Caption = 'Lost'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clRed
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clRed
      end
      object lbCPSoldClosed: TcxLabel
        Left = 561
        Top = 131
        Caption = 'Lost'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clRed
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clRed
      end
      object cxLabel26: TcxLabel
        Left = 41
        Top = 50
        Caption = 'Counter Top'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taRightJustify
        AnchorX = 105
      end
      object cbSSSold: TcxCheckBox
        Left = 109
        Top = 50
        Enabled = False
        Style.TransparentBorder = False
        TabOrder = 34
        OnClick = cbSSSoldClick
      end
      object edtSSSoldAmount: TcxDBCurrencyEdit
        Left = 135
        Top = 48
        DataBinding.DataField = 'Sold_Amount'
        DataBinding.DataSource = dsSolidSurface
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        Properties.OnChange = edtTLSoldAmountPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 35
        Width = 85
      end
      object edtSSSoldSquareFoot: TcxDBCurrencyEdit
        Left = 226
        Top = 48
        DataBinding.DataField = 'Sold_SquareFoot'
        DataBinding.DataSource = dsSolidSurface
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 36
        Width = 50
      end
      object edtSSSoldMargin: TcxDBCurrencyEdit
        Left = 282
        Top = 48
        DataBinding.DataField = 'Sold_Margin'
        DataBinding.DataSource = dsSolidSurface
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 37
        Width = 45
      end
      object edtSSSoldRevision: TcxDBCurrencyEdit
        Left = 333
        Top = 48
        DataBinding.DataField = 'Sold_Revision'
        DataBinding.DataSource = dsSolidSurface
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 38
        Width = 35
      end
      object edtSSSoldDate: TcxDBDateEdit
        Left = 374
        Top = 48
        DataBinding.DataField = 'Sold_Date'
        DataBinding.DataSource = dsSolidSurface
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 39
        Width = 90
      end
      object edtSoldBySS: TcxDBTextEdit
        Left = 470
        Top = 48
        DataBinding.DataField = 'Sold_By'
        DataBinding.DataSource = dsSolidSurface
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 40
        Width = 85
      end
      object lbSSSoldClosed: TcxLabel
        Left = 561
        Top = 50
        Caption = 'Lost'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clRed
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clRed
      end
    end
    object pnlFLFinal: TJvCaptionPanel
      Left = 1
      Top = 433
      Width = 801
      Height = 169
      Align = alTop
      Buttons = []
      Caption = 'Finalized Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 3
      object cxLabel7: TcxLabel
        Left = 85
        Top = 75
        Caption = 'Tile'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taRightJustify
        AnchorX = 105
      end
      object cxLabel8: TcxLabel
        Left = 73
        Top = 103
        Caption = 'Wood'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taRightJustify
        AnchorX = 105
      end
      object cxLabel9: TcxLabel
        Left = 68
        Top = 130
        Caption = 'Carpet'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taRightJustify
        AnchorX = 105
      end
      object edtTLFinalAmount: TcxDBCurrencyEdit
        Left = 135
        Top = 75
        DataBinding.DataField = 'Finalized_Amount'
        DataBinding.DataSource = dsTile
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        Properties.OnChange = edtTLFinalAmountPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 85
      end
      object edtWDFinalAmount: TcxDBCurrencyEdit
        Left = 135
        Top = 102
        DataBinding.DataField = 'Finalized_Amount'
        DataBinding.DataSource = dsWood
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        Properties.OnChange = edtTLFinalAmountPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 85
      end
      object edtCPFinalAmount: TcxDBCurrencyEdit
        Left = 135
        Top = 129
        DataBinding.DataField = 'Finalized_Amount'
        DataBinding.DataSource = dsCarpet
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        Properties.OnChange = edtTLFinalAmountPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 15
        Width = 85
      end
      object edtTLFinalDate: TcxDBDateEdit
        Left = 374
        Top = 75
        DataBinding.DataField = 'Finalized_Date'
        DataBinding.DataSource = dsTile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 90
      end
      object edtWDFinalDate: TcxDBDateEdit
        Left = 374
        Top = 102
        DataBinding.DataField = 'Finalized_Date'
        DataBinding.DataSource = dsWood
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 90
      end
      object edtCPFinalDate: TcxDBDateEdit
        Left = 374
        Top = 129
        DataBinding.DataField = 'Finalized_Date'
        DataBinding.DataSource = dsCarpet
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 19
        Width = 90
      end
      object cxLabel17: TcxLabel
        Left = 157
        Top = 25
        Caption = 'Amount'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        AnchorX = 178
      end
      object cxLabel18: TcxLabel
        Left = 374
        Top = 26
        Caption = 'Finalized Date'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        AnchorX = 410
      end
      object edtTLFinalSquareFoot: TcxDBCurrencyEdit
        Left = 226
        Top = 75
        DataBinding.DataField = 'Finalized_SquareFoot'
        DataBinding.DataSource = dsTile
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 50
      end
      object edtWDFinalSquareFoot: TcxDBCurrencyEdit
        Left = 226
        Top = 102
        DataBinding.DataField = 'Finalized_SquareFoot'
        DataBinding.DataSource = dsWood
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Properties.OnChange = edtTLFinalAmountPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 50
      end
      object edtCPFinalSquareFoot: TcxDBCurrencyEdit
        Left = 226
        Top = 129
        DataBinding.DataField = 'Finalized_SquareFoot'
        DataBinding.DataSource = dsCarpet
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 16
        Width = 50
      end
      object edtFinalByTL: TcxDBTextEdit
        Left = 470
        Top = 75
        DataBinding.DataField = 'Finalized_By'
        DataBinding.DataSource = dsTile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 85
      end
      object edtFinalByWD: TcxDBTextEdit
        Left = 470
        Top = 102
        DataBinding.DataField = 'Finalized_By'
        DataBinding.DataSource = dsWood
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 85
      end
      object edtFinalByCP: TcxDBTextEdit
        Left = 470
        Top = 129
        DataBinding.DataField = 'Finalized_By'
        DataBinding.DataSource = dsCarpet
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 20
        Width = 85
      end
      object cxLabel24: TcxLabel
        Left = 492
        Top = 26
        Caption = 'Final By'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        AnchorX = 513
      end
      object cxLabel21: TcxLabel
        Left = 286
        Top = 18
        Caption = 'Final Margin'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        Properties.WordWrap = True
        Width = 36
        AnchorX = 304
      end
      object edtTLFinalMargin: TcxDBCurrencyEdit
        Left = 282
        Top = 75
        DataBinding.DataField = 'Finalized_Margin'
        DataBinding.DataSource = dsTile
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 45
      end
      object edtWDFinalMargin: TcxDBCurrencyEdit
        Left = 282
        Top = 102
        DataBinding.DataField = 'Finalized_Margin'
        DataBinding.DataSource = dsWood
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 45
      end
      object edtCPFinalMargin: TcxDBCurrencyEdit
        Left = 282
        Top = 129
        DataBinding.DataField = 'Finalized_Margin'
        DataBinding.DataSource = dsCarpet
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 17
        Width = 45
      end
      object cxLabel12: TcxLabel
        Left = 334
        Top = 26
        Caption = 'Rev #'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taCenter
        AnchorX = 351
      end
      object edtTLFinalRevision: TcxDBCurrencyEdit
        Left = 333
        Top = 75
        DataBinding.DataField = 'Finalized_Revision'
        DataBinding.DataSource = dsTile
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 35
      end
      object edtWDFinalRevision: TcxDBCurrencyEdit
        Left = 333
        Top = 102
        DataBinding.DataField = 'Finalized_Revision'
        DataBinding.DataSource = dsWood
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 35
      end
      object edtCPFinalRevision: TcxDBCurrencyEdit
        Left = 333
        Top = 129
        DataBinding.DataField = 'Finalized_Revision'
        DataBinding.DataSource = dsCarpet
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 18
        Width = 35
      end
      object cbTLFinal: TcxCheckBox
        Left = 109
        Top = 75
        Enabled = False
        Style.TransparentBorder = False
        TabOrder = 0
        OnClick = cbTLFinalClick
      end
      object cbWDFinal: TcxCheckBox
        Left = 109
        Top = 103
        Enabled = False
        Style.TransparentBorder = False
        TabOrder = 7
        OnClick = cbWDFinalClick
      end
      object cbCPFinal: TcxCheckBox
        Left = 109
        Top = 130
        Enabled = False
        Style.TransparentBorder = False
        TabOrder = 14
        OnClick = cbCPFinalClick
      end
      object Label4: TcxLabel
        Left = 235
        Top = 25
        Caption = 'Sq. Ft'
        StyleDisabled.TextColor = clWindowText
        Transparent = True
      end
      object lbTLFinalClosed: TcxLabel
        Left = 561
        Top = 75
        Caption = 'Lost'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clRed
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clRed
      end
      object lbWDFinalClosed: TcxLabel
        Left = 561
        Top = 103
        Caption = 'Lost'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clRed
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clRed
      end
      object lbCPFinalClosed: TcxLabel
        Left = 561
        Top = 130
        Caption = 'Lost'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clRed
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clRed
      end
      object cxLabel28: TcxLabel
        Left = 41
        Top = 49
        Caption = 'Counter Top'
        StyleDisabled.TextColor = clWindowText
        Properties.Alignment.Horz = taRightJustify
        AnchorX = 105
      end
      object cbSSFinal: TcxCheckBox
        Left = 109
        Top = 49
        Enabled = False
        Style.TransparentBorder = False
        TabOrder = 34
        OnClick = cbSSFinalClick
      end
      object edtSSFinalAmount: TcxDBCurrencyEdit
        Left = 135
        Top = 48
        DataBinding.DataField = 'Finalized_Amount'
        DataBinding.DataSource = dsSolidSurface
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        Properties.OnChange = edtTLFinalAmountPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 35
        Width = 85
      end
      object edtSSFinalSquareFoot: TcxDBCurrencyEdit
        Left = 226
        Top = 48
        DataBinding.DataField = 'Finalized_SquareFoot'
        DataBinding.DataSource = dsSolidSurface
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 36
        Width = 50
      end
      object edtSSFinalMargin: TcxDBCurrencyEdit
        Left = 282
        Top = 48
        DataBinding.DataField = 'Finalized_Margin'
        DataBinding.DataSource = dsSolidSurface
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 37
        Width = 45
      end
      object edtSSFinalRevision: TcxDBCurrencyEdit
        Left = 333
        Top = 48
        DataBinding.DataField = 'Finalized_Revision'
        DataBinding.DataSource = dsSolidSurface
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 38
        Width = 35
      end
      object edtSSFinalDate: TcxDBDateEdit
        Left = 374
        Top = 48
        DataBinding.DataField = 'Finalized_Date'
        DataBinding.DataSource = dsSolidSurface
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 39
        Width = 90
      end
      object edtFinalBySS: TcxDBTextEdit
        Left = 470
        Top = 48
        DataBinding.DataField = 'Finalized_By'
        DataBinding.DataSource = dsSolidSurface
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 40
        Width = 85
      end
      object lbSSFinalClosed: TcxLabel
        Left = 561
        Top = 49
        Caption = 'Lost'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clRed
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clRed
      end
    end
    object pnlEstimates: TPanel
      Left = 1
      Top = 42
      Width = 801
      Height = 63
      Align = alTop
      TabOrder = 4
      object pnlFLEstmate: TJvCaptionPanel
        Left = 326
        Top = 1
        Width = 474
        Height = 61
        Align = alClient
        Buttons = []
        Caption = 'Flooring Estimate'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object edtFLPriceScheduleID: TcxDBLookupComboBox
          Left = 88
          Top = 26
          DataBinding.DataField = 'PriceScheduleID'
          DataBinding.DataSource = dsFloor
          Properties.Alignment.Horz = taCenter
          Properties.ClearKey = 46
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ColumnSorting = False
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsFLPriceSchedule
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 220
        end
        object Label353: TcxLabel
          Left = 9
          Top = 27
          Caption = 'Price Schedule'
          StyleDisabled.TextColor = clWindowText
          Transparent = True
        end
      end
      object pnlCounterTopEst: TJvCaptionPanel
        Left = 1
        Top = 1
        Width = 325
        Height = 61
        Align = alLeft
        Buttons = []
        Caption = 'Countertop Estimate'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object edtSSPriceScheduleID: TcxDBLookupComboBox
          Left = 87
          Top = 24
          DataBinding.DataField = 'PriceScheduleID'
          DataBinding.DataSource = dsSolidSurface
          Properties.Alignment.Horz = taCenter
          Properties.ClearKey = 46
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ColumnSorting = False
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsSSPriceSchedule
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 220
        end
        object cxLabel27: TcxLabel
          Left = 8
          Top = 25
          Caption = 'Price Schedule'
          StyleDisabled.TextColor = clWindowText
          Transparent = True
        end
      end
    end
  end
  object cmdProductLineBids: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @TILEBIDAMOUNT MONEY = :Til' +
      'eBidAmount'#13#10'DECLARE @WOODBIDAMOUNT MONEY = :WoodBidAmount'#13#10'DECLA' +
      'RE @CARPETBIDAMOUNT MONEY = :CarpetBidAmount'#13#10'DECLARE @SOLIDSURF' +
      'ACEBIDAMOUNT MONEY = :SolidSurfaceBidAmount'#13#10#13#10'IF ISNULL(@TILEBI' +
      'DAMOUNT,0) <> 0'#13#10'BEGIN'#13#10#9'BEGIN TRY'#13#10#9#9'INSERT INTO ProductLineBid' +
      's (JobID, RequestTileBid) VALUES (@JOBID, 1)'#13#10#9'END TRY'#13#10#9'BEGIN C' +
      'ATCH'#13#10#9#9'UPDATE ProductLineBids SET RequestTileBid = 1 WHERE JobI' +
      'D = @JOBID'#13#10#9'END CATCH'#13#10'END'#13#10#13#10'IF ISNULL(@WOODBIDAMOUNT,0) <> 0'#13 +
      #10'BEGIN'#13#10#9'BEGIN TRY'#13#10#9#9'INSERT INTO ProductLineBids (JobID, Reques' +
      'tWoodBid) VALUES (@JOBID, 1)'#13#10#9'END TRY'#13#10#9'BEGIN CATCH'#13#10#9#9'UPDATE P' +
      'roductLineBids SET RequestWoodBid = 1 WHERE JobID = @JOBID'#13#10#9'END' +
      ' CATCH'#13#10'END'#13#10#13#10'IF ISNULL(@CARPETBIDAMOUNT,0) <> 0'#13#10'BEGIN'#13#10#9'BEGIN' +
      ' TRY'#13#10#9#9'INSERT INTO ProductLineBids (JobID, RequestCarpetBid) VA' +
      'LUES (@JOBID, 1)'#13#10#9'END TRY'#13#10#9'BEGIN CATCH'#13#10#9#9'UPDATE ProductLineBi' +
      'ds SET RequestCarpetBid = 1 WHERE JobID = @JOBID'#13#10#9'END CATCH'#13#10'EN' +
      'D'#13#10#13#10'IF ISNULL(@SOLIDSURFACEBIDAMOUNT,0) <> 0'#13#10'BEGIN'#13#10#9'BEGIN TRY' +
      #13#10#9#9'INSERT INTO ProductLineBids (JobID, RequestCounterTopBid) VA' +
      'LUES (@JOBID, 1)'#13#10#9'END TRY'#13#10#9'BEGIN CATCH'#13#10#9#9'UPDATE ProductLineBi' +
      'ds SET RequestCounterTopBid = 1 WHERE JobID = @JOBID'#13#10#9'END CATCH' +
      #13#10'END'
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'TileBidAmount'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'WoodBidAmount'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'CarpetBidAmount'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'SolidSurfaceBidAmount'
        DataType = ftFloat
        Size = -1
        Value = Null
      end>
    Left = 503
  end
  object datTile: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datTileBeforePost
    OnNewRecord = datTileNewRecord
    CommandText = 'SELECT *'#13#10'FROM Tile_Jobs'#13#10'WHERE JobID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 15
    Top = 264
  end
  object dsTile: TDataSource
    DataSet = datTile
    Left = 44
    Top = 264
  end
  object datWood: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datWoodBeforePost
    OnNewRecord = datTileNewRecord
    CommandText = 'SELECT *'#13#10'FROM Wood_Jobs'#13#10'WHERE JobID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 16
    Top = 304
  end
  object dsWood: TDataSource
    DataSet = datWood
    Left = 44
    Top = 304
  end
  object datCarpet: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datCarpetBeforePost
    OnNewRecord = datTileNewRecord
    CommandText = 'SELECT *'#13#10'FROM Carpet_Jobs'#13#10'WHERE JobID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 392912
      end>
    Left = 16
    Top = 336
  end
  object dsCarpet: TDataSource
    DataSet = datCarpet
    Left = 45
    Top = 336
  end
  object ActionList1: TActionList
    Images = dmProductLines.imgLstNavButtons
    OnUpdate = ActionList1Update
    Left = 464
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
  object qryJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',CASE WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR' +
      '(10)) ELSE CAST(Jobnum AS VARCHAR(10)) +'#39'-'#39'+Part END JobNumPart'#13 +
      #10#9',Job_Name'#13#10#9',AccountManagerID'#13#10#9',Sales_Initial '#13#10'FROM PCJobDat' +
      'a '#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 376
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 408
  end
  object datFloor: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    OnNewRecord = datTileNewRecord
    CommandText = 'SELECT *'#13#10'FROM Floor_Jobs'#13#10'WHERE JobID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 8
    Top = 424
  end
  object dsFloor: TDataSource
    DataSet = datFloor
    Left = 37
    Top = 424
  end
  object qryFLPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Floor_Price_Schedule'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 409
    Top = 465
  end
  object dsFLPriceSchedule: TDataSource
    DataSet = qryFLPriceSchedule
    Left = 409
    Top = 497
  end
  object qryFLCurrentPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT TOP 1 ID'#13#10'FROM Floor_Price_Schedule'#13#10'ORDER BY ID DESC'
    Parameters = <>
    Left = 312
    Top = 462
  end
  object datSolidSurface: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datSolidSurfaceBeforePost
    OnNewRecord = datSolidSurfaceNewRecord
    CommandText = 'SELECT *'#13#10'FROM CounterTop_Jobs'#13#10'WHERE JobID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 16
    Top = 232
  end
  object dsSolidSurface: TDataSource
    DataSet = datSolidSurface
    Left = 45
    Top = 232
  end
  object qrySSCurrentPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 ID'#13#10'FROM CounterTop_Price_Schedule'#13#10'ORDER BY ID DES' +
      'C'
    Parameters = <>
    Left = 656
    Top = 446
  end
  object qrySSPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM CounterTop_Price_Schedule'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 161
    Top = 441
  end
  object dsSSPriceSchedule: TDataSource
    DataSet = qrySSPriceSchedule
    Left = 161
    Top = 473
  end
  object qrySilverGold: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT UserID'#13#10#9',ISNULL(AllowPLSilver,0) AS AllowPLSilver'#13#10#9',ISN' +
      'ULL(AllowPLGold,0) AS AllowPLGold'#13#10'FROM gasBinder.dbo.Users'#13#10'WHE' +
      'RE UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 625
    Top = 448
  end
end
