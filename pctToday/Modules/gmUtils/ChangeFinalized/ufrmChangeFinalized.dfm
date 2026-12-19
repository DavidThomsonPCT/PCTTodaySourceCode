object frmChangeFinalized: TfrmChangeFinalized
  Left = 0
  Top = 0
  Caption = 'Change Finalized'
  ClientHeight = 801
  ClientWidth = 1380
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1380
    Height = 58
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 27
      Width = 25
      Height = 15
      Alignment = taRightJustify
      Caption = 'Job#'
    end
    object Label2: TLabel
      Left = 188
      Top = 27
      Width = 21
      Height = 15
      Alignment = taRightJustify
      Caption = 'Part'
    end
    object Label3: TLabel
      Left = 297
      Top = 27
      Width = 32
      Height = 15
      Alignment = taRightJustify
      Caption = 'Job ID'
    end
    object edtJobSearch: TEdit
      Left = 55
      Top = 24
      Width = 78
      Height = 23
      Alignment = taCenter
      TabOrder = 0
      OnKeyDown = edtJobSearchKeyDown
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 215
      Top = 24
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobinfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 58
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 335
      Top = 24
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsJobinfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 58
    Width = 1380
    Height = 662
    Align = alTop
    TabOrder = 1
    Properties.ActivePage = cxTabSheet3
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 658
    ClientRectLeft = 4
    ClientRectRight = 1376
    ClientRectTop = 26
    object cxTabSheet1: TcxTabSheet
      Caption = 'Bid'
      ImageIndex = 0
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 1372
        Height = 41
        Align = alTop
        TabOrder = 0
        object Label4: TLabel
          Left = 38
          Top = 22
          Width = 11
          Height = 15
          Alignment = taRightJustify
          Caption = 'ID'
        end
        object Label5: TLabel
          Left = 101
          Top = 22
          Width = 32
          Height = 15
          Alignment = taRightJustify
          Caption = 'Job ID'
        end
        object Label6: TLabel
          Left = 180
          Top = 22
          Width = 44
          Height = 15
          Alignment = taRightJustify
          Caption = 'Amount'
        end
        object Label7: TLabel
          Left = 273
          Top = 22
          Width = 13
          Height = 15
          Alignment = taRightJustify
          Caption = 'By'
        end
        object Label8: TLabel
          Left = 351
          Top = 22
          Width = 24
          Height = 15
          Alignment = taRightJustify
          Caption = 'Date'
        end
        object Label9: TLabel
          Left = 430
          Top = 22
          Width = 38
          Height = 15
          Alignment = taRightJustify
          Caption = 'Margin'
        end
        object Label10: TLabel
          Left = 496
          Top = 22
          Width = 44
          Height = 15
          Alignment = taRightJustify
          Caption = 'Revision'
        end
        object Label11: TLabel
          Left = 566
          Top = 22
          Width = 29
          Height = 15
          Alignment = taRightJustify
          Caption = 'Sq. Ft'
        end
        object Label12: TLabel
          Left = 629
          Top = 22
          Width = 89
          Height = 15
          Alignment = taRightJustify
          Caption = 'Product Amount'
        end
        object Label13: TLabel
          Left = 739
          Top = 22
          Width = 78
          Height = 15
          Alignment = taRightJustify
          Caption = 'Install Amount'
        end
        object Label14: TLabel
          Left = 837
          Top = 22
          Width = 84
          Height = 15
          Alignment = taRightJustify
          Caption = 'Freight Amount'
        end
        object Label15: TLabel
          Left = 934
          Top = 22
          Width = 93
          Height = 15
          Alignment = taRightJustify
          Caption = 'Sales Tax Amount'
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = 'Sold'
      ImageIndex = 1
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 1372
        Height = 41
        Align = alTop
        TabOrder = 0
        object Label28: TLabel
          Left = 38
          Top = 22
          Width = 11
          Height = 15
          Alignment = taRightJustify
          Caption = 'ID'
        end
        object Label29: TLabel
          Left = 101
          Top = 22
          Width = 32
          Height = 15
          Alignment = taRightJustify
          Caption = 'Job ID'
        end
        object Label30: TLabel
          Left = 180
          Top = 22
          Width = 44
          Height = 15
          Alignment = taRightJustify
          Caption = 'Amount'
        end
        object Label31: TLabel
          Left = 273
          Top = 22
          Width = 13
          Height = 15
          Alignment = taRightJustify
          Caption = 'By'
        end
        object Label32: TLabel
          Left = 351
          Top = 22
          Width = 24
          Height = 15
          Alignment = taRightJustify
          Caption = 'Date'
        end
        object Label33: TLabel
          Left = 430
          Top = 22
          Width = 38
          Height = 15
          Alignment = taRightJustify
          Caption = 'Margin'
        end
        object Label34: TLabel
          Left = 496
          Top = 22
          Width = 44
          Height = 15
          Alignment = taRightJustify
          Caption = 'Revision'
        end
        object Label35: TLabel
          Left = 566
          Top = 22
          Width = 29
          Height = 15
          Alignment = taRightJustify
          Caption = 'Sq. Ft'
        end
      end
      object JvCaptionPanel9: TJvCaptionPanel
        Left = 0
        Top = 41
        Width = 1372
        Height = 67
        Align = alTop
        Buttons = []
        Caption = 'Appliance'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        DesignSize = (
          1366
          61)
        object cxDBCurrencyEdit60: TcxDBCurrencyEdit
          Left = 16
          Top = 27
          DataBinding.DataField = 'ID'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 49
        end
        object cxDBCurrencyEdit61: TcxDBCurrencyEdit
          Left = 151
          Top = 27
          DataBinding.DataField = 'Sold_Amount'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 95
        end
        object cxDBCurrencyEdit62: TcxDBCurrencyEdit
          Left = 88
          Top = 27
          DataBinding.DataField = 'JobID'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 57
        end
        object cxDBTextEdit10: TcxDBTextEdit
          Left = 252
          Top = 27
          DataBinding.DataField = 'Sold_By'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 3
          Width = 65
        end
        object Button15: TButton
          Left = 1160
          Top = 26
          Width = 100
          Height = 25
          Action = acSaveApp
          Anchors = [akTop, akRight]
          TabOrder = 4
        end
        object Button16: TButton
          Left = 1266
          Top = 26
          Width = 100
          Height = 25
          Action = acCancelApp
          Anchors = [akTop, akRight]
          TabOrder = 5
        end
        object cxDBDateEdit8: TcxDBDateEdit
          Left = 323
          Top = 27
          DataBinding.DataField = 'Sold_Date'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          TabOrder = 6
          Width = 80
        end
      end
      object JvCaptionPanel10: TJvCaptionPanel
        Left = 0
        Top = 108
        Width = 1372
        Height = 67
        Align = alTop
        Buttons = []
        Caption = 'Solid Surface'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 2
        DesignSize = (
          1366
          61)
        object cxDBCurrencyEdit63: TcxDBCurrencyEdit
          Left = 16
          Top = 27
          DataBinding.DataField = 'ID'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 49
        end
        object cxDBCurrencyEdit64: TcxDBCurrencyEdit
          Left = 151
          Top = 27
          DataBinding.DataField = 'Sold_Amount'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 95
        end
        object cxDBCurrencyEdit65: TcxDBCurrencyEdit
          Left = 88
          Top = 27
          DataBinding.DataField = 'JobID'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 57
        end
        object cxDBCurrencyEdit66: TcxDBCurrencyEdit
          Left = 422
          Top = 27
          DataBinding.DataField = 'Sold_Margin'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          TabOrder = 3
          Width = 72
        end
        object cxDBCurrencyEdit67: TcxDBCurrencyEdit
          Left = 500
          Top = 27
          DataBinding.DataField = 'Sold_Revision'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          TabOrder = 4
          Width = 49
        end
        object cxDBTextEdit11: TcxDBTextEdit
          Left = 252
          Top = 27
          DataBinding.DataField = 'Sold_By'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 65
        end
        object cxDBCurrencyEdit68: TcxDBCurrencyEdit
          Left = 555
          Top = 27
          DataBinding.DataField = 'Sold_SquareFoot'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          TabOrder = 6
          Width = 72
        end
        object Button17: TButton
          Left = 1160
          Top = 26
          Width = 100
          Height = 25
          Action = acSaveSS
          Anchors = [akTop, akRight]
          TabOrder = 7
        end
        object Button18: TButton
          Left = 1266
          Top = 26
          Width = 100
          Height = 25
          Action = acCancelSS
          Anchors = [akTop, akRight]
          TabOrder = 8
        end
        object cxDBDateEdit9: TcxDBDateEdit
          Left = 323
          Top = 27
          DataBinding.DataField = 'Sold_Date'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          TabOrder = 9
          Width = 80
        end
      end
      object JvCaptionPanel11: TJvCaptionPanel
        Left = 0
        Top = 175
        Width = 1372
        Height = 67
        Align = alTop
        Buttons = []
        Caption = 'Tile'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 3
        DesignSize = (
          1366
          61)
        object cxDBCurrencyEdit69: TcxDBCurrencyEdit
          Left = 16
          Top = 27
          DataBinding.DataField = 'ID'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 49
        end
        object cxDBCurrencyEdit70: TcxDBCurrencyEdit
          Left = 151
          Top = 27
          DataBinding.DataField = 'Sold_Amount'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 95
        end
        object cxDBCurrencyEdit71: TcxDBCurrencyEdit
          Left = 88
          Top = 27
          DataBinding.DataField = 'JobID'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 57
        end
        object cxDBCurrencyEdit72: TcxDBCurrencyEdit
          Left = 422
          Top = 27
          DataBinding.DataField = 'Sold_Margin'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          TabOrder = 3
          Width = 72
        end
        object cxDBCurrencyEdit73: TcxDBCurrencyEdit
          Left = 500
          Top = 27
          DataBinding.DataField = 'Sold_Revision'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          TabOrder = 4
          Width = 49
        end
        object cxDBTextEdit12: TcxDBTextEdit
          Left = 252
          Top = 27
          DataBinding.DataField = 'Sold_By'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 65
        end
        object cxDBCurrencyEdit74: TcxDBCurrencyEdit
          Left = 555
          Top = 27
          DataBinding.DataField = 'Sold_SquareFoot'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          TabOrder = 6
          Width = 72
        end
        object Button19: TButton
          Left = 1160
          Top = 26
          Width = 100
          Height = 25
          Action = acSaveTL
          Anchors = [akTop, akRight]
          TabOrder = 7
        end
        object Button20: TButton
          Left = 1266
          Top = 26
          Width = 100
          Height = 25
          Action = acCancelTL
          Anchors = [akTop, akRight]
          TabOrder = 8
        end
        object cxDBDateEdit10: TcxDBDateEdit
          Left = 323
          Top = 27
          DataBinding.DataField = 'Sold_Date'
          DataBinding.DataSource = dsTile
          Enabled = False
          TabOrder = 9
          Width = 80
        end
      end
      object JvCaptionPanel12: TJvCaptionPanel
        Left = 0
        Top = 242
        Width = 1372
        Height = 67
        Align = alTop
        Buttons = []
        Caption = 'Wood'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 4
        DesignSize = (
          1366
          61)
        object cxDBCurrencyEdit75: TcxDBCurrencyEdit
          Left = 16
          Top = 27
          DataBinding.DataField = 'ID'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 49
        end
        object cxDBCurrencyEdit76: TcxDBCurrencyEdit
          Left = 151
          Top = 27
          DataBinding.DataField = 'Sold_Amount'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 95
        end
        object cxDBCurrencyEdit77: TcxDBCurrencyEdit
          Left = 88
          Top = 27
          DataBinding.DataField = 'JobID'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 57
        end
        object cxDBCurrencyEdit78: TcxDBCurrencyEdit
          Left = 422
          Top = 27
          DataBinding.DataField = 'Sold_Margin'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          TabOrder = 3
          Width = 72
        end
        object cxDBCurrencyEdit79: TcxDBCurrencyEdit
          Left = 500
          Top = 27
          DataBinding.DataField = 'Sold_Revision'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          TabOrder = 4
          Width = 49
        end
        object cxDBTextEdit13: TcxDBTextEdit
          Left = 252
          Top = 27
          DataBinding.DataField = 'Sold_By'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 65
        end
        object cxDBCurrencyEdit80: TcxDBCurrencyEdit
          Left = 555
          Top = 27
          DataBinding.DataField = 'Sold_SquareFoot'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          TabOrder = 6
          Width = 72
        end
        object Button21: TButton
          Left = 1160
          Top = 26
          Width = 100
          Height = 25
          Action = acSaveWD
          Anchors = [akTop, akRight]
          TabOrder = 7
        end
        object Button22: TButton
          Left = 1266
          Top = 26
          Width = 100
          Height = 25
          Action = acCancelWD
          Anchors = [akTop, akRight]
          TabOrder = 8
        end
        object cxDBDateEdit11: TcxDBDateEdit
          Left = 323
          Top = 27
          DataBinding.DataField = 'Sold_Date'
          DataBinding.DataSource = dsWood
          Enabled = False
          TabOrder = 9
          Width = 80
        end
      end
      object JvCaptionPanel13: TJvCaptionPanel
        Left = 0
        Top = 309
        Width = 1372
        Height = 67
        Align = alTop
        Buttons = []
        Caption = 'Carpet'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 5
        DesignSize = (
          1366
          61)
        object cxDBCurrencyEdit81: TcxDBCurrencyEdit
          Left = 16
          Top = 27
          DataBinding.DataField = 'ID'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 49
        end
        object cxDBCurrencyEdit82: TcxDBCurrencyEdit
          Left = 151
          Top = 27
          DataBinding.DataField = 'Sold_Amount'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 95
        end
        object cxDBCurrencyEdit83: TcxDBCurrencyEdit
          Left = 88
          Top = 27
          DataBinding.DataField = 'JobID'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 57
        end
        object cxDBCurrencyEdit84: TcxDBCurrencyEdit
          Left = 422
          Top = 27
          DataBinding.DataField = 'Sold_Margin'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          TabOrder = 3
          Width = 72
        end
        object cxDBCurrencyEdit85: TcxDBCurrencyEdit
          Left = 500
          Top = 27
          DataBinding.DataField = 'Sold_Revision'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          TabOrder = 4
          Width = 49
        end
        object cxDBTextEdit14: TcxDBTextEdit
          Left = 252
          Top = 27
          DataBinding.DataField = 'Sold_By'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 65
        end
        object cxDBCurrencyEdit86: TcxDBCurrencyEdit
          Left = 555
          Top = 27
          DataBinding.DataField = 'Sold_SquareFoot'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          TabOrder = 6
          Width = 72
        end
        object Button23: TButton
          Left = 1160
          Top = 26
          Width = 100
          Height = 25
          Action = acSaveCP
          Anchors = [akTop, akRight]
          TabOrder = 7
        end
        object Button24: TButton
          Left = 1266
          Top = 26
          Width = 100
          Height = 25
          Action = acCancelCP
          Anchors = [akTop, akRight]
          TabOrder = 8
        end
        object cxDBDateEdit12: TcxDBDateEdit
          Left = 323
          Top = 27
          DataBinding.DataField = 'Sold_Date'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          TabOrder = 9
          Width = 80
        end
      end
      object JvCaptionPanel14: TJvCaptionPanel
        Left = 0
        Top = 376
        Width = 1372
        Height = 67
        Align = alTop
        Buttons = []
        Caption = 'Window'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 6
        DesignSize = (
          1366
          61)
        object cxDBCurrencyEdit87: TcxDBCurrencyEdit
          Left = 16
          Top = 27
          DataBinding.DataField = 'ID'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 49
        end
        object cxDBCurrencyEdit88: TcxDBCurrencyEdit
          Left = 151
          Top = 27
          DataBinding.DataField = 'Sold_Amount'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 95
        end
        object cxDBCurrencyEdit89: TcxDBCurrencyEdit
          Left = 88
          Top = 27
          DataBinding.DataField = 'JobID'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 57
        end
        object cxDBTextEdit15: TcxDBTextEdit
          Left = 252
          Top = 27
          DataBinding.DataField = 'Sold_By'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 3
          Width = 65
        end
        object Button25: TButton
          Left = 1160
          Top = 26
          Width = 100
          Height = 25
          Action = acSaveWC
          Anchors = [akTop, akRight]
          TabOrder = 4
        end
        object Button26: TButton
          Left = 1266
          Top = 26
          Width = 100
          Height = 25
          Action = acCancelWC
          Anchors = [akTop, akRight]
          TabOrder = 5
        end
        object cxDBDateEdit13: TcxDBDateEdit
          Left = 323
          Top = 27
          DataBinding.DataField = 'Sold_Date'
          DataBinding.DataSource = dsWindow
          Enabled = False
          TabOrder = 6
          Width = 80
        end
      end
      object JvCaptionPanel15: TJvCaptionPanel
        Left = 0
        Top = 443
        Width = 1372
        Height = 67
        Align = alTop
        Buttons = []
        Caption = 'Design'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 7
        DesignSize = (
          1366
          61)
        object cxDBCurrencyEdit90: TcxDBCurrencyEdit
          Left = 16
          Top = 27
          DataBinding.DataField = 'ID'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 49
        end
        object cxDBCurrencyEdit91: TcxDBCurrencyEdit
          Left = 151
          Top = 27
          DataBinding.DataField = 'Sold_Amount'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 95
        end
        object cxDBCurrencyEdit92: TcxDBCurrencyEdit
          Left = 88
          Top = 27
          DataBinding.DataField = 'JobID'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 57
        end
        object cxDBCurrencyEdit93: TcxDBCurrencyEdit
          Left = 422
          Top = 27
          DataBinding.DataField = 'Sold_Margin'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          TabOrder = 3
          Width = 72
        end
        object cxDBCurrencyEdit94: TcxDBCurrencyEdit
          Left = 500
          Top = 27
          DataBinding.DataField = 'Sold_Revision'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          TabOrder = 4
          Width = 49
        end
        object cxDBTextEdit16: TcxDBTextEdit
          Left = 252
          Top = 27
          DataBinding.DataField = 'Sold_By'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 65
        end
        object cxDBCurrencyEdit95: TcxDBCurrencyEdit
          Left = 555
          Top = 27
          DataBinding.DataField = 'Sold_SquareFoot'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          TabOrder = 6
          Width = 72
        end
        object Button27: TButton
          Left = 1160
          Top = 26
          Width = 100
          Height = 25
          Action = acSaveDS
          Anchors = [akTop, akRight]
          TabOrder = 7
        end
        object Button28: TButton
          Left = 1266
          Top = 26
          Width = 100
          Height = 25
          Action = acCancelDS
          Anchors = [akTop, akRight]
          TabOrder = 8
        end
        object cxDBDateEdit14: TcxDBDateEdit
          Left = 323
          Top = 27
          DataBinding.DataField = 'Sold_Date'
          DataBinding.DataSource = dsDesign
          Enabled = False
          TabOrder = 9
          Width = 80
        end
      end
    end
    object cxTabSheet3: TcxTabSheet
      Caption = 'Final'
      ImageIndex = 2
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 1372
        Height = 41
        Align = alTop
        TabOrder = 0
        object Label16: TLabel
          Left = 38
          Top = 22
          Width = 11
          Height = 15
          Alignment = taRightJustify
          Caption = 'ID'
        end
        object Label17: TLabel
          Left = 101
          Top = 22
          Width = 32
          Height = 15
          Alignment = taRightJustify
          Caption = 'Job ID'
        end
        object Label18: TLabel
          Left = 180
          Top = 22
          Width = 44
          Height = 15
          Alignment = taRightJustify
          Caption = 'Amount'
        end
        object Label19: TLabel
          Left = 273
          Top = 22
          Width = 13
          Height = 15
          Alignment = taRightJustify
          Caption = 'By'
        end
        object Label20: TLabel
          Left = 351
          Top = 22
          Width = 24
          Height = 15
          Alignment = taRightJustify
          Caption = 'Date'
        end
        object Label21: TLabel
          Left = 430
          Top = 22
          Width = 38
          Height = 15
          Alignment = taRightJustify
          Caption = 'Margin'
        end
        object Label22: TLabel
          Left = 496
          Top = 22
          Width = 44
          Height = 15
          Alignment = taRightJustify
          Caption = 'Revision'
        end
        object Label23: TLabel
          Left = 566
          Top = 22
          Width = 29
          Height = 15
          Alignment = taRightJustify
          Caption = 'Sq. Ft'
        end
        object Label24: TLabel
          Left = 629
          Top = 22
          Width = 89
          Height = 15
          Alignment = taRightJustify
          Caption = 'Product Amount'
        end
        object Label25: TLabel
          Left = 739
          Top = 22
          Width = 78
          Height = 15
          Alignment = taRightJustify
          Caption = 'Install Amount'
        end
        object Label26: TLabel
          Left = 837
          Top = 22
          Width = 84
          Height = 15
          Alignment = taRightJustify
          Caption = 'Freight Amount'
        end
        object Label27: TLabel
          Left = 934
          Top = 22
          Width = 93
          Height = 15
          Alignment = taRightJustify
          Caption = 'Sales Tax Amount'
        end
        object Label36: TLabel
          Left = 1041
          Top = 22
          Width = 94
          Height = 15
          Alignment = taRightJustify
          Caption = 'Discount Amount'
        end
      end
      object JvCaptionPanel4: TJvCaptionPanel
        Left = 0
        Top = 41
        Width = 1372
        Height = 67
        Align = alTop
        Buttons = []
        Caption = 'Appliance'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        DesignSize = (
          1366
          61)
        object cxDBCurrencyEdit1: TcxDBCurrencyEdit
          Left = 16
          Top = 30
          DataBinding.DataField = 'ID'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 49
        end
        object cxDBCurrencyEdit3: TcxDBCurrencyEdit
          Left = 88
          Top = 30
          DataBinding.DataField = 'JobID'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 57
        end
        object cxDBCurrencyEdit2: TcxDBCurrencyEdit
          Left = 151
          Top = 30
          DataBinding.DataField = 'Finalized_Amount'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 2
          Width = 95
        end
        object cxDBTextEdit3: TcxDBTextEdit
          Left = 252
          Top = 30
          DataBinding.DataField = 'Finalized_By'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 3
          Width = 65
        end
        object cxDBDateEdit1: TcxDBDateEdit
          Left = 323
          Top = 30
          DataBinding.DataField = 'Finalized_Date'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          TabOrder = 4
          Width = 80
        end
        object cxDBCurrencyEdit31: TcxDBCurrencyEdit
          Left = 633
          Top = 30
          DataBinding.DataField = 'ProductAmount'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 95
        end
        object cxDBCurrencyEdit44: TcxDBCurrencyEdit
          Left = 734
          Top = 30
          DataBinding.DataField = 'InstallAmount'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 6
          Width = 95
        end
        object cxDBCurrencyEdit51: TcxDBCurrencyEdit
          Left = 835
          Top = 30
          DataBinding.DataField = 'FreightAmount'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 7
          Width = 95
        end
        object cxDBCurrencyEdit53: TcxDBCurrencyEdit
          Left = 936
          Top = 30
          DataBinding.DataField = 'SalesTaxAmount'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 8
          Width = 95
        end
        object Button1: TButton
          Left = 1160
          Top = 29
          Width = 100
          Height = 25
          Action = acSaveApp
          Anchors = [akTop, akRight]
          TabOrder = 9
        end
        object Button2: TButton
          Left = 1258
          Top = 29
          Width = 100
          Height = 25
          Action = acCancelApp
          Anchors = [akTop, akRight]
          TabOrder = 10
        end
        object cxDBCurrencyEdit102: TcxDBCurrencyEdit
          Left = 1037
          Top = 30
          DataBinding.DataField = 'DiscountAmount'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 11
          Width = 95
        end
      end
      object JvCaptionPanel2: TJvCaptionPanel
        Left = 0
        Top = 108
        Width = 1372
        Height = 67
        Align = alTop
        Buttons = []
        Caption = 'Solid Surface'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 2
        DesignSize = (
          1366
          61)
        object cxDBCurrencyEdit7: TcxDBCurrencyEdit
          Left = 16
          Top = 30
          DataBinding.DataField = 'ID'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 49
        end
        object cxDBCurrencyEdit9: TcxDBCurrencyEdit
          Left = 88
          Top = 30
          DataBinding.DataField = 'JobID'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 57
        end
        object cxDBCurrencyEdit8: TcxDBCurrencyEdit
          Left = 151
          Top = 30
          DataBinding.DataField = 'Finalized_Amount'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 2
          Width = 95
        end
        object cxDBTextEdit4: TcxDBTextEdit
          Left = 252
          Top = 30
          DataBinding.DataField = 'Finalized_By'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 3
          Width = 65
        end
        object cxDBDateEdit2: TcxDBDateEdit
          Left = 323
          Top = 30
          DataBinding.DataField = 'Finalized_Date'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          TabOrder = 4
          Width = 80
        end
        object cxDBCurrencyEdit10: TcxDBCurrencyEdit
          Left = 422
          Top = 30
          DataBinding.DataField = 'Finalized_Margin'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          TabOrder = 5
          Width = 72
        end
        object cxDBCurrencyEdit11: TcxDBCurrencyEdit
          Left = 500
          Top = 30
          DataBinding.DataField = 'Finalized_Revision'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          TabOrder = 6
          Width = 49
        end
        object cxDBCurrencyEdit12: TcxDBCurrencyEdit
          Left = 555
          Top = 30
          DataBinding.DataField = 'Finalized_SquareFoot'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          TabOrder = 7
          Width = 72
        end
        object cxDBCurrencyEdit32: TcxDBCurrencyEdit
          Left = 633
          Top = 30
          DataBinding.DataField = 'ProductAmount'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 8
          Width = 95
        end
        object cxDBCurrencyEdit45: TcxDBCurrencyEdit
          Left = 734
          Top = 30
          DataBinding.DataField = 'InstallAmount'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 9
          Width = 95
        end
        object cxDBCurrencyEdit54: TcxDBCurrencyEdit
          Left = 936
          Top = 30
          DataBinding.DataField = 'SalesTaxAmount'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 10
          Width = 95
        end
        object Button3: TButton
          Left = 1160
          Top = 29
          Width = 100
          Height = 25
          Action = acSaveSS
          Anchors = [akTop, akRight]
          TabOrder = 11
        end
        object Button4: TButton
          Left = 1258
          Top = 29
          Width = 100
          Height = 25
          Action = acCancelSS
          Anchors = [akTop, akRight]
          TabOrder = 12
        end
        object cxDBCurrencyEdit101: TcxDBCurrencyEdit
          Left = 1037
          Top = 30
          DataBinding.DataField = 'DiscountAmount'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 13
          Width = 95
        end
      end
      object JvCaptionPanel3: TJvCaptionPanel
        Left = 0
        Top = 175
        Width = 1372
        Height = 67
        Align = alTop
        Buttons = []
        Caption = 'Tile'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 3
        DesignSize = (
          1366
          61)
        object cxDBCurrencyEdit4: TcxDBCurrencyEdit
          Left = 16
          Top = 27
          DataBinding.DataField = 'ID'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 49
        end
        object cxDBCurrencyEdit5: TcxDBCurrencyEdit
          Left = 151
          Top = 27
          DataBinding.DataField = 'Finalized_Amount'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 95
        end
        object cxDBCurrencyEdit6: TcxDBCurrencyEdit
          Left = 88
          Top = 27
          DataBinding.DataField = 'JobID'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 57
        end
        object cxDBCurrencyEdit13: TcxDBCurrencyEdit
          Left = 422
          Top = 27
          DataBinding.DataField = 'Finalized_Margin'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          TabOrder = 3
          Width = 72
        end
        object cxDBCurrencyEdit14: TcxDBCurrencyEdit
          Left = 500
          Top = 27
          DataBinding.DataField = 'Finalized_Revision'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          TabOrder = 4
          Width = 49
        end
        object cxDBTextEdit5: TcxDBTextEdit
          Left = 252
          Top = 27
          DataBinding.DataField = 'Finalized_By'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 65
        end
        object cxDBCurrencyEdit15: TcxDBCurrencyEdit
          Left = 555
          Top = 27
          DataBinding.DataField = 'Finalized_SquareFoot'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          TabOrder = 6
          Width = 72
        end
        object Button5: TButton
          Left = 1160
          Top = 26
          Width = 100
          Height = 25
          Action = acSaveTL
          Anchors = [akTop, akRight]
          TabOrder = 7
        end
        object Button6: TButton
          Left = 1266
          Top = 26
          Width = 100
          Height = 25
          Action = acCancelTL
          Anchors = [akTop, akRight]
          TabOrder = 8
        end
        object cxDBCurrencyEdit33: TcxDBCurrencyEdit
          Left = 633
          Top = 27
          DataBinding.DataField = 'ProductAmount'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 9
          Width = 95
        end
        object cxDBCurrencyEdit46: TcxDBCurrencyEdit
          Left = 734
          Top = 27
          DataBinding.DataField = 'InstallAmount'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 10
          Width = 95
        end
        object cxDBCurrencyEdit55: TcxDBCurrencyEdit
          Left = 936
          Top = 27
          DataBinding.DataField = 'SalesTaxAmount'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 11
          Width = 95
        end
        object cxDBDateEdit3: TcxDBDateEdit
          Left = 323
          Top = 27
          DataBinding.DataField = 'Finalized_Date'
          DataBinding.DataSource = dsTile
          Enabled = False
          TabOrder = 12
          Width = 80
        end
        object cxDBCurrencyEdit100: TcxDBCurrencyEdit
          Left = 1037
          Top = 27
          DataBinding.DataField = 'DiscountAmount'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 13
          Width = 95
        end
      end
      object JvCaptionPanel5: TJvCaptionPanel
        Left = 0
        Top = 242
        Width = 1372
        Height = 67
        Align = alTop
        Buttons = []
        Caption = 'Wood'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 4
        DesignSize = (
          1366
          61)
        object cxDBCurrencyEdit16: TcxDBCurrencyEdit
          Left = 16
          Top = 27
          DataBinding.DataField = 'ID'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 49
        end
        object cxDBCurrencyEdit17: TcxDBCurrencyEdit
          Left = 151
          Top = 27
          DataBinding.DataField = 'Finalized_Amount'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 95
        end
        object cxDBCurrencyEdit18: TcxDBCurrencyEdit
          Left = 88
          Top = 27
          DataBinding.DataField = 'JobID'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 57
        end
        object cxDBCurrencyEdit19: TcxDBCurrencyEdit
          Left = 422
          Top = 27
          DataBinding.DataField = 'Finalized_Margin'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          TabOrder = 3
          Width = 72
        end
        object cxDBCurrencyEdit20: TcxDBCurrencyEdit
          Left = 500
          Top = 27
          DataBinding.DataField = 'Finalized_Revision'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          TabOrder = 4
          Width = 49
        end
        object cxDBTextEdit6: TcxDBTextEdit
          Left = 252
          Top = 27
          DataBinding.DataField = 'Finalized_By'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 65
        end
        object cxDBCurrencyEdit21: TcxDBCurrencyEdit
          Left = 555
          Top = 27
          DataBinding.DataField = 'Finalized_SquareFoot'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          TabOrder = 6
          Width = 72
        end
        object Button7: TButton
          Left = 1160
          Top = 26
          Width = 100
          Height = 25
          Action = acSaveWD
          Anchors = [akTop, akRight]
          TabOrder = 7
        end
        object Button8: TButton
          Left = 1266
          Top = 26
          Width = 100
          Height = 25
          Action = acCancelWD
          Anchors = [akTop, akRight]
          TabOrder = 8
        end
        object cxDBCurrencyEdit40: TcxDBCurrencyEdit
          Left = 633
          Top = 27
          DataBinding.DataField = 'ProductAmount'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 9
          Width = 95
        end
        object cxDBCurrencyEdit47: TcxDBCurrencyEdit
          Left = 734
          Top = 27
          DataBinding.DataField = 'InstallAmount'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 10
          Width = 95
        end
        object cxDBCurrencyEdit56: TcxDBCurrencyEdit
          Left = 936
          Top = 27
          DataBinding.DataField = 'SalesTaxAmount'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 11
          Width = 95
        end
        object cxDBDateEdit4: TcxDBDateEdit
          Left = 323
          Top = 27
          DataBinding.DataField = 'Finalized_Date'
          DataBinding.DataSource = dsWood
          Enabled = False
          TabOrder = 12
          Width = 80
        end
        object cxDBCurrencyEdit99: TcxDBCurrencyEdit
          Left = 1037
          Top = 27
          DataBinding.DataField = 'DiscountAmount'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 13
          Width = 95
        end
      end
      object JvCaptionPanel6: TJvCaptionPanel
        Left = 0
        Top = 309
        Width = 1372
        Height = 67
        Align = alTop
        Buttons = []
        Caption = 'Carpet'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 5
        DesignSize = (
          1366
          61)
        object cxDBCurrencyEdit22: TcxDBCurrencyEdit
          Left = 16
          Top = 27
          DataBinding.DataField = 'ID'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 49
        end
        object cxDBCurrencyEdit23: TcxDBCurrencyEdit
          Left = 151
          Top = 27
          DataBinding.DataField = 'Finalized_Amount'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 95
        end
        object cxDBCurrencyEdit24: TcxDBCurrencyEdit
          Left = 88
          Top = 27
          DataBinding.DataField = 'JobID'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 57
        end
        object cxDBCurrencyEdit25: TcxDBCurrencyEdit
          Left = 422
          Top = 27
          DataBinding.DataField = 'Finalized_Margin'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          TabOrder = 3
          Width = 72
        end
        object cxDBCurrencyEdit26: TcxDBCurrencyEdit
          Left = 500
          Top = 27
          DataBinding.DataField = 'Finalized_Revision'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          TabOrder = 4
          Width = 49
        end
        object cxDBTextEdit7: TcxDBTextEdit
          Left = 252
          Top = 27
          DataBinding.DataField = 'Finalized_By'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 65
        end
        object cxDBCurrencyEdit27: TcxDBCurrencyEdit
          Left = 555
          Top = 27
          DataBinding.DataField = 'Finalized_SquareFoot'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          TabOrder = 6
          Width = 72
        end
        object Button9: TButton
          Left = 1160
          Top = 26
          Width = 100
          Height = 25
          Action = acSaveCP
          Anchors = [akTop, akRight]
          TabOrder = 7
        end
        object Button10: TButton
          Left = 1266
          Top = 26
          Width = 100
          Height = 25
          Action = acCancelCP
          Anchors = [akTop, akRight]
          TabOrder = 8
        end
        object cxDBCurrencyEdit41: TcxDBCurrencyEdit
          Left = 633
          Top = 27
          DataBinding.DataField = 'ProductAmount'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 9
          Width = 95
        end
        object cxDBCurrencyEdit48: TcxDBCurrencyEdit
          Left = 734
          Top = 27
          DataBinding.DataField = 'InstallAmount'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 10
          Width = 95
        end
        object cxDBCurrencyEdit57: TcxDBCurrencyEdit
          Left = 936
          Top = 27
          DataBinding.DataField = 'SalesTaxAmount'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 11
          Width = 95
        end
        object cxDBDateEdit5: TcxDBDateEdit
          Left = 323
          Top = 27
          DataBinding.DataField = 'Finalized_Date'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          TabOrder = 12
          Width = 80
        end
        object cxDBCurrencyEdit98: TcxDBCurrencyEdit
          Left = 1037
          Top = 27
          DataBinding.DataField = 'DiscountAmount'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 13
          Width = 95
        end
      end
      object JvCaptionPanel7: TJvCaptionPanel
        Left = 0
        Top = 376
        Width = 1372
        Height = 67
        Align = alTop
        Buttons = []
        Caption = 'Window'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 6
        DesignSize = (
          1366
          61)
        object cxDBCurrencyEdit28: TcxDBCurrencyEdit
          Left = 16
          Top = 27
          DataBinding.DataField = 'ID'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 49
        end
        object cxDBCurrencyEdit29: TcxDBCurrencyEdit
          Left = 151
          Top = 27
          DataBinding.DataField = 'Finalized_Amount'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 95
        end
        object cxDBCurrencyEdit30: TcxDBCurrencyEdit
          Left = 88
          Top = 27
          DataBinding.DataField = 'JobID'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 57
        end
        object cxDBTextEdit8: TcxDBTextEdit
          Left = 252
          Top = 27
          DataBinding.DataField = 'Finalized_By'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 3
          Width = 65
        end
        object Button11: TButton
          Left = 1160
          Top = 26
          Width = 100
          Height = 25
          Action = acSaveWC
          Anchors = [akTop, akRight]
          TabOrder = 4
        end
        object Button12: TButton
          Left = 1266
          Top = 26
          Width = 100
          Height = 25
          Action = acCancelWC
          Anchors = [akTop, akRight]
          TabOrder = 5
        end
        object cxDBCurrencyEdit42: TcxDBCurrencyEdit
          Left = 633
          Top = 27
          DataBinding.DataField = 'ProductAmount'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 6
          Width = 95
        end
        object cxDBCurrencyEdit49: TcxDBCurrencyEdit
          Left = 734
          Top = 27
          DataBinding.DataField = 'InstallAmount'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 7
          Width = 95
        end
        object cxDBCurrencyEdit52: TcxDBCurrencyEdit
          Left = 835
          Top = 27
          DataBinding.DataField = 'FreightAmount'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 8
          Width = 95
        end
        object cxDBCurrencyEdit58: TcxDBCurrencyEdit
          Left = 936
          Top = 27
          DataBinding.DataField = 'SalesTaxAmount'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 9
          Width = 95
        end
        object cxDBDateEdit6: TcxDBDateEdit
          Left = 323
          Top = 27
          DataBinding.DataField = 'Finalized_Date'
          DataBinding.DataSource = dsWindow
          Enabled = False
          TabOrder = 10
          Width = 80
        end
        object cxDBCurrencyEdit96: TcxDBCurrencyEdit
          Left = 1037
          Top = 27
          DataBinding.DataField = 'DiscountAmount'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 11
          Width = 95
        end
      end
      object JvCaptionPanel8: TJvCaptionPanel
        Left = 0
        Top = 443
        Width = 1372
        Height = 67
        Align = alTop
        Buttons = []
        Caption = 'Design'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 7
        DesignSize = (
          1366
          61)
        object cxDBCurrencyEdit34: TcxDBCurrencyEdit
          Left = 16
          Top = 27
          DataBinding.DataField = 'ID'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 49
        end
        object cxDBCurrencyEdit35: TcxDBCurrencyEdit
          Left = 151
          Top = 27
          DataBinding.DataField = 'Finalized_Amount'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 95
        end
        object cxDBCurrencyEdit36: TcxDBCurrencyEdit
          Left = 88
          Top = 27
          DataBinding.DataField = 'JobID'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 57
        end
        object cxDBCurrencyEdit37: TcxDBCurrencyEdit
          Left = 422
          Top = 27
          DataBinding.DataField = 'Finalized_Margin'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          TabOrder = 3
          Width = 72
        end
        object cxDBCurrencyEdit38: TcxDBCurrencyEdit
          Left = 500
          Top = 27
          DataBinding.DataField = 'Finalized_Revision'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          TabOrder = 4
          Width = 49
        end
        object cxDBTextEdit9: TcxDBTextEdit
          Left = 252
          Top = 27
          DataBinding.DataField = 'Finalized_By'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 65
        end
        object cxDBCurrencyEdit39: TcxDBCurrencyEdit
          Left = 555
          Top = 27
          DataBinding.DataField = 'Finalized_SquareFoot'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          TabOrder = 6
          Width = 72
        end
        object Button13: TButton
          Left = 1160
          Top = 26
          Width = 100
          Height = 25
          Action = acSaveDS
          Anchors = [akTop, akRight]
          TabOrder = 7
        end
        object Button14: TButton
          Left = 1266
          Top = 26
          Width = 100
          Height = 25
          Action = acCancelDS
          Anchors = [akTop, akRight]
          TabOrder = 8
        end
        object cxDBCurrencyEdit43: TcxDBCurrencyEdit
          Left = 633
          Top = 27
          DataBinding.DataField = 'ProductAmount'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 9
          Width = 95
        end
        object cxDBCurrencyEdit50: TcxDBCurrencyEdit
          Left = 734
          Top = 27
          DataBinding.DataField = 'InstallAmount'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 10
          Width = 95
        end
        object cxDBCurrencyEdit59: TcxDBCurrencyEdit
          Left = 936
          Top = 27
          DataBinding.DataField = 'SalesTaxAmount'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 11
          Width = 95
        end
        object cxDBDateEdit7: TcxDBDateEdit
          Left = 323
          Top = 27
          DataBinding.DataField = 'Finalized_Date'
          DataBinding.DataSource = dsDesign
          Enabled = False
          TabOrder = 12
          Width = 80
        end
        object cxDBCurrencyEdit97: TcxDBCurrencyEdit
          Left = 1037
          Top = 27
          DataBinding.DataField = 'DiscountAmount'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 13
          Width = 95
        end
      end
    end
  end
  object qryJobInfo: TFDQuery
    AfterOpen = qryJobInfoAfterOpen
    Connection = dmChangeFinalized.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, JobNum, Part '
      'FROM PCJobData '
      'WHERE ID = :JobID')
    Left = 848
    Top = 176
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobinfo: TDataSource
    DataSet = qryJobInfo
    Left = 848
    Top = 240
  end
  object ActionList1: TActionList
    OnUpdate = ActionList1Update
    Left = 640
    Top = 24
    object acSaveApp: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      OnExecute = acSaveAppExecute
    end
    object acCancelApp: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      OnExecute = acCancelAppExecute
    end
    object acSaveTL: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      OnExecute = acSaveTLExecute
    end
    object acCancelTL: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cance Changes'
      OnExecute = acCancelTLExecute
    end
    object acSaveSS: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      OnExecute = acSaveSSExecute
    end
    object acCancelSS: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      OnExecute = acCancelSSExecute
    end
    object acSaveWD: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      OnExecute = acSaveWDExecute
    end
    object acCancelWD: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      OnExecute = acCancelWDExecute
    end
    object acSaveCP: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      OnExecute = acSaveCPExecute
    end
    object acCancelCP: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      OnExecute = acCancelCPExecute
    end
    object acSaveWC: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      OnExecute = acSaveWCExecute
    end
    object acCancelWC: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      OnExecute = acCancelWCExecute
    end
    object acSaveDS: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      OnExecute = acSaveDSExecute
    end
    object acCancelDS: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      OnExecute = acCancelDSExecute
    end
  end
  object datAppliance: TFDQuery
    BeforePost = datApplianceBeforePost
    Connection = dmChangeFinalized.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',JobID'
      #9',BidSent_Amount'
      #9',BidSent_By'
      #9',BidSent_Date'
      #9',Sold_Amount'
      #9',Sold_By'
      #9',Sold_Date'
      #9',Finalized_Amount'
      #9',Finalized_By'
      #9',Finalized_Date'
      #9',ProductAmount'
      #9',InstallAmount'
      #9',FreightAmount'
      #9',SalesTaxAmount'
      #9',DiscountAmount'
      'FROM Appliance_Jobs'
      'WHERE JobID = :JobID')
    Left = 680
    Top = 280
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsAppliance: TDataSource
    DataSet = datAppliance
    Left = 680
    Top = 336
  end
  object datTile: TFDQuery
    BeforePost = datApplianceBeforePost
    Connection = dmChangeFinalized.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',JobID'
      #9',BidSent_Amount'
      #9',BidSent_By'
      #9',BidSent_Date'
      #9',BidSent_Margin'
      #9',BidSent_Revision'
      #9',BidSent_SquareFoot'
      #9',Sold_Amount'
      #9',Sold_By'
      #9',Sold_Date'
      #9',Sold_Margin'
      #9',Sold_Revision'
      #9',Sold_SquareFoot'
      #9',Finalized_Amount'
      #9',Finalized_By'
      #9',Finalized_Date'
      #9',Finalized_Margin'
      #9',Finalized_Revision'
      #9',Finalized_SquareFoot'
      ' '#9',ProductAmount'
      #9',InstallAmount'
      ' '#9',SalesTaxAmount'
      ' '#9',DiscountAmount'
      'FROM Tile_Jobs'
      'WHERE JobID = :JobID')
    Left = 744
    Top = 280
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 405034
      end>
  end
  object dsTile: TDataSource
    DataSet = datTile
    Left = 744
    Top = 336
  end
  object datCounterTop: TFDQuery
    BeforePost = datApplianceBeforePost
    Connection = dmChangeFinalized.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',JobID'
      #9',BidSent_Amount'
      #9',BidSent_By'
      #9',BidSent_Date'
      #9',BidSent_Margin'
      #9',BidSent_Revision'
      #9',BidSent_SquareFoot'
      #9',Sold_Amount'
      #9',Sold_By'
      #9',Sold_Date'
      #9',Sold_Margin'
      #9',Sold_Revision'
      #9',Sold_SquareFoot'
      #9',Finalized_Amount'
      #9',Finalized_By'
      #9',Finalized_Date'
      #9',Finalized_Margin'
      #9',Finalized_Revision'
      #9',Finalized_SquareFoot'
      ' '#9',ProductAmount'
      #9',InstallAmount'
      ' '#9',SalesTaxAmount'
      ' '#9',DiscountAmount'
      'FROM CounterTop_Jobs'
      'WHERE JobID = :JobID')
    Left = 712
    Top = 280
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 405034
      end>
  end
  object dsCounterTop: TDataSource
    DataSet = datCounterTop
    Left = 712
    Top = 336
  end
  object datWood: TFDQuery
    BeforePost = datApplianceBeforePost
    Connection = dmChangeFinalized.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',JobID'
      #9',BidSent_Amount'
      #9',BidSent_By'
      #9',BidSent_Date'
      #9',BidSent_Margin'
      #9',BidSent_Revision'
      #9',BidSent_SquareFoot'
      #9',Sold_Amount'
      #9',Sold_By'
      #9',Sold_Date'
      #9',Sold_Margin'
      #9',Sold_Revision'
      #9',Sold_SquareFoot'
      #9',Finalized_Amount'
      #9',Finalized_By'
      #9',Finalized_Date'
      #9',Finalized_Margin'
      #9',Finalized_Revision'
      #9',Finalized_SquareFoot'
      ' '#9',ProductAmount'
      #9',InstallAmount'
      ' '#9',SalesTaxAmount'
      ' '#9',DiscountAmount'
      'FROM Wood_Jobs'
      'WHERE JobID = :JobID')
    Left = 776
    Top = 280
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 405034
      end>
  end
  object dsWood: TDataSource
    DataSet = datWood
    Left = 776
    Top = 336
  end
  object datCarpet: TFDQuery
    BeforePost = datApplianceBeforePost
    Connection = dmChangeFinalized.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',JobID'
      #9',BidSent_Amount'
      #9',BidSent_By'
      #9',BidSent_Date'
      #9',BidSent_Margin'
      #9',BidSent_Revision'
      #9',BidSent_SquareFoot'
      #9',Sold_Amount'
      #9',Sold_By'
      #9',Sold_Date'
      #9',Sold_Margin'
      #9',Sold_Revision'
      #9',Sold_SquareFoot'
      #9',Finalized_Amount'
      #9',Finalized_By'
      #9',Finalized_Date'
      #9',Finalized_Margin'
      #9',Finalized_Revision'
      #9',Finalized_SquareFoot'
      ' '#9',ProductAmount'
      #9',InstallAmount'
      ' '#9',SalesTaxAmount'
      ' '#9',DiscountAmount'
      'FROM Carpet_Jobs'
      'WHERE JobID = :JobID')
    Left = 808
    Top = 280
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 405034
      end>
  end
  object dsCarpet: TDataSource
    DataSet = datCarpet
    Left = 808
    Top = 336
  end
  object datWindow: TFDQuery
    BeforePost = datApplianceBeforePost
    Connection = dmChangeFinalized.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',JobID'
      ' '#9',BidSent_Amount'
      #9',BidSent_By'
      #9',BidSent_Date'
      ' '#9',Sold_Amount'
      #9',Sold_By'
      #9',Sold_Date'
      #9',Finalized_Amount'
      #9',Finalized_By'
      #9',Finalized_Date'
      ' '#9',ProductAmount'
      #9',InstallAmount'
      #9',FreightAmount'
      #9',SalesTaxAmount'
      #9',DiscountAmount'
      'FROM Window_Jobs'
      'WHERE JobID = :JobID')
    Left = 840
    Top = 280
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 405034
      end>
  end
  object dsWindow: TDataSource
    DataSet = datWindow
    Left = 840
    Top = 336
  end
  object datDesign: TFDQuery
    BeforePost = datApplianceBeforePost
    Connection = dmChangeFinalized.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',JobID'
      #9',BidSent_Amount'
      #9',BidSent_By'
      #9',BidSent_Date'
      #9',BidSent_Margin'
      #9',BidSent_Revision'
      #9',BidSent_SquareFoot'
      #9',Sold_Amount'
      #9',Sold_By'
      #9',Sold_Date'
      #9',Sold_Margin'
      #9',Sold_Revision'
      #9',Sold_SquareFoot'
      #9',Finalized_Amount'
      #9',Finalized_By'
      #9',Finalized_Date'
      #9',Finalized_Margin'
      #9',Finalized_Revision'
      #9',Finalized_SquareFoot'
      ' '#9',ProductAmount'
      #9',InstallAmount'
      ' '#9',SalesTaxAmount'
      '  '#9',DiscountAmount'
      'FROM Design_Jobs'
      'WHERE JobID = :JobID')
    Left = 872
    Top = 280
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 405034
      end>
  end
  object dsDesign: TDataSource
    DataSet = datDesign
    Left = 872
    Top = 336
  end
end
