object frmProductLinesKPIDEF: TfrmProductLinesKPIDEF
  Left = 2104
  Top = 53
  Caption = 'Product Lines KPI'
  ClientHeight = 687
  ClientWidth = 974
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
    Width = 974
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProductLinesKPi.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
        Visible = False
      end
    end
  end
  object pnlKPI: TJvCaptionPanel
    Left = 0
    Top = 102
    Width = 974
    Height = 298
    Align = alClient
    Buttons = []
    Caption = 'KPI'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label1: TLabel
      Left = 38
      Top = 48
      Width = 22
      Height = 15
      Alignment = taRightJustify
      Caption = 'Bids'
      FocusControl = edtM1Bid
    end
    object Label2: TLabel
      Left = 34
      Top = 75
      Width = 26
      Height = 15
      Alignment = taRightJustify
      Caption = 'Sales'
      FocusControl = edtM1Sold
    end
    object Label3: TLabel
      Left = 14
      Top = 102
      Width = 46
      Height = 15
      Alignment = taRightJustify
      Caption = 'Finalized'
      FocusControl = edtM1Finalized
    end
    object Label4: TLabel
      Left = 17
      Top = 129
      Width = 43
      Height = 15
      Alignment = taRightJustify
      Caption = 'Shipped'
      FocusControl = edtM1Shipped
    end
    object Label5: TLabel
      Left = 4
      Top = 162
      Width = 56
      Height = 15
      Alignment = taRightJustify
      Caption = 'Work Days'
    end
    object Label6: TLabel
      Left = 38
      Top = 198
      Width = 144
      Height = 15
      Alignment = taRightJustify
      Caption = 'Design Engineering Rework'
    end
    object Label7: TLabel
      Left = 114
      Top = 227
      Width = 68
      Height = 15
      Alignment = taRightJustify
      Caption = 'Sales Rework'
    end
    object Label8: TLabel
      Left = 48
      Top = 256
      Width = 134
      Height = 15
      Alignment = taRightJustify
      Caption = 'Sales Engineering Rework'
    end
    object edtM1Days: TcxDBCurrencyEdit
      Left = 66
      Top = 159
      DataBinding.DataField = '1'
      DataBinding.DataSource = dsDaysCount
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 70
    end
    object edtM2Days: TcxDBCurrencyEdit
      Left = 140
      Top = 159
      DataBinding.DataField = '2'
      DataBinding.DataSource = dsDaysCount
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 70
    end
    object edtM3Days: TcxDBCurrencyEdit
      Left = 214
      Top = 159
      DataBinding.DataField = '3'
      DataBinding.DataSource = dsDaysCount
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 70
    end
    object edtM4Days: TcxDBCurrencyEdit
      Left = 288
      Top = 159
      DataBinding.DataField = '4'
      DataBinding.DataSource = dsDaysCount
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 70
    end
    object edtM1Bid: TcxDBCurrencyEdit
      Left = 66
      Top = 45
      DataBinding.DataField = 'M1Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 4
      Width = 70
    end
    object edtM1Sold: TcxDBCurrencyEdit
      Left = 66
      Top = 72
      DataBinding.DataField = 'M1Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 5
      Width = 70
    end
    object edtM1Finalized: TcxDBCurrencyEdit
      Left = 66
      Top = 99
      DataBinding.DataField = 'M1Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 6
      Width = 70
    end
    object edtM1Shipped: TcxDBCurrencyEdit
      Left = 66
      Top = 126
      DataBinding.DataField = 'M1Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 7
      Width = 70
    end
    object edtM2Bid: TcxDBCurrencyEdit
      Left = 140
      Top = 45
      DataBinding.DataField = 'M2Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 8
      Width = 70
    end
    object edtM2Sold: TcxDBCurrencyEdit
      Left = 140
      Top = 72
      DataBinding.DataField = 'M2Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 9
      Width = 70
    end
    object edtM2Finalized: TcxDBCurrencyEdit
      Left = 140
      Top = 99
      DataBinding.DataField = 'M2Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 10
      Width = 70
    end
    object edtM2Shipped: TcxDBCurrencyEdit
      Left = 140
      Top = 126
      DataBinding.DataField = 'M2Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 11
      Width = 70
    end
    object edtM3Bid: TcxDBCurrencyEdit
      Left = 214
      Top = 45
      DataBinding.DataField = 'M3Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 12
      Width = 70
    end
    object edtM3Sold: TcxDBCurrencyEdit
      Left = 214
      Top = 72
      DataBinding.DataField = 'M3Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 13
      Width = 70
    end
    object edtM3Finalized: TcxDBCurrencyEdit
      Left = 214
      Top = 99
      DataBinding.DataField = 'M3Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 14
      Width = 70
    end
    object edtM3Shipped: TcxDBCurrencyEdit
      Left = 214
      Top = 126
      DataBinding.DataField = 'M3Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 15
      Width = 70
    end
    object edtM4Bid: TcxDBCurrencyEdit
      Left = 288
      Top = 45
      DataBinding.DataField = 'M4Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 16
      Width = 70
    end
    object edtM4Sold: TcxDBCurrencyEdit
      Left = 288
      Top = 72
      DataBinding.DataField = 'M4Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 17
      Width = 70
    end
    object edtM4Finalized: TcxDBCurrencyEdit
      Left = 288
      Top = 99
      DataBinding.DataField = 'M4Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 18
      Width = 70
    end
    object edtM4Shipped: TcxDBCurrencyEdit
      Left = 288
      Top = 126
      DataBinding.DataField = 'M4Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 19
      Width = 70
    end
    object cxLabel3: TcxLabel
      Left = 90
      Top = 22
      Caption = 'Jan'
      Properties.Alignment.Horz = taCenter
      TabOrder = 20
      AnchorX = 101
    end
    object cxLabel4: TcxLabel
      Left = 160
      Top = 22
      Caption = 'Feb'
      Properties.Alignment.Horz = taCenter
      TabOrder = 21
      AnchorX = 172
    end
    object cxLabel5: TcxLabel
      Left = 233
      Top = 22
      Caption = 'Mar'
      Properties.Alignment.Horz = taCenter
      TabOrder = 22
      AnchorX = 246
    end
    object cxLabel6: TcxLabel
      Left = 304
      Top = 22
      Caption = 'Apr'
      Properties.Alignment.Horz = taCenter
      TabOrder = 23
      AnchorX = 316
    end
    object cxLabel7: TcxLabel
      Left = 375
      Top = 22
      Caption = 'May'
      Properties.Alignment.Horz = taCenter
      TabOrder = 24
      AnchorX = 389
    end
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 363
      Top = 45
      DataBinding.DataField = 'M5Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 25
      Width = 70
    end
    object cxDBCurrencyEdit2: TcxDBCurrencyEdit
      Left = 363
      Top = 72
      DataBinding.DataField = 'M5Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 26
      Width = 70
    end
    object cxDBCurrencyEdit3: TcxDBCurrencyEdit
      Left = 363
      Top = 99
      DataBinding.DataField = 'M5Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 27
      Width = 70
    end
    object cxDBCurrencyEdit4: TcxDBCurrencyEdit
      Left = 363
      Top = 126
      DataBinding.DataField = 'M5Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 28
      Width = 70
    end
    object cxDBCurrencyEdit5: TcxDBCurrencyEdit
      Left = 363
      Top = 159
      DataBinding.DataField = '5'
      DataBinding.DataSource = dsDaysCount
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 29
      Width = 70
    end
    object cxLabel8: TcxLabel
      Left = 451
      Top = 22
      Caption = 'Jun'
      Properties.Alignment.Horz = taCenter
      TabOrder = 30
      AnchorX = 462
    end
    object cxDBCurrencyEdit6: TcxDBCurrencyEdit
      Left = 437
      Top = 45
      DataBinding.DataField = 'M6Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 31
      Width = 70
    end
    object cxDBCurrencyEdit7: TcxDBCurrencyEdit
      Left = 437
      Top = 72
      DataBinding.DataField = 'M6Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 32
      Width = 70
    end
    object cxDBCurrencyEdit8: TcxDBCurrencyEdit
      Left = 437
      Top = 99
      DataBinding.DataField = 'M6Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 33
      Width = 70
    end
    object cxDBCurrencyEdit9: TcxDBCurrencyEdit
      Left = 437
      Top = 126
      DataBinding.DataField = 'M6Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 34
      Width = 70
    end
    object cxDBCurrencyEdit10: TcxDBCurrencyEdit
      Left = 437
      Top = 159
      DataBinding.DataField = '6'
      DataBinding.DataSource = dsDaysCount
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 35
      Width = 70
    end
    object cxLabel9: TcxLabel
      Left = 530
      Top = 22
      Caption = 'Jul'
      Properties.Alignment.Horz = taCenter
      TabOrder = 36
      AnchorX = 539
    end
    object cxDBCurrencyEdit11: TcxDBCurrencyEdit
      Left = 511
      Top = 45
      DataBinding.DataField = 'M7Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 37
      Width = 70
    end
    object cxDBCurrencyEdit12: TcxDBCurrencyEdit
      Left = 511
      Top = 72
      DataBinding.DataField = 'M7Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 38
      Width = 70
    end
    object cxDBCurrencyEdit13: TcxDBCurrencyEdit
      Left = 511
      Top = 99
      DataBinding.DataField = 'M7Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 39
      Width = 70
    end
    object cxDBCurrencyEdit14: TcxDBCurrencyEdit
      Left = 511
      Top = 126
      DataBinding.DataField = 'M7Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 40
      Width = 70
    end
    object cxDBCurrencyEdit15: TcxDBCurrencyEdit
      Left = 511
      Top = 159
      DataBinding.DataField = '7'
      DataBinding.DataSource = dsDaysCount
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 41
      Width = 70
    end
    object cxLabel10: TcxLabel
      Left = 596
      Top = 22
      Caption = 'Aug'
      Properties.Alignment.Horz = taCenter
      TabOrder = 42
      AnchorX = 609
    end
    object cxDBCurrencyEdit16: TcxDBCurrencyEdit
      Left = 585
      Top = 45
      DataBinding.DataField = 'M8Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 43
      Width = 70
    end
    object cxDBCurrencyEdit17: TcxDBCurrencyEdit
      Left = 585
      Top = 72
      DataBinding.DataField = 'M8Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 44
      Width = 70
    end
    object cxDBCurrencyEdit18: TcxDBCurrencyEdit
      Left = 585
      Top = 99
      DataBinding.DataField = 'M8Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 45
      Width = 70
    end
    object cxDBCurrencyEdit19: TcxDBCurrencyEdit
      Left = 585
      Top = 126
      DataBinding.DataField = 'M8Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 46
      Width = 70
    end
    object cxDBCurrencyEdit20: TcxDBCurrencyEdit
      Left = 585
      Top = 159
      DataBinding.DataField = '8'
      DataBinding.DataSource = dsDaysCount
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 47
      Width = 70
    end
    object cxLabel11: TcxLabel
      Left = 676
      Top = 22
      Caption = 'Sep'
      Properties.Alignment.Horz = taCenter
      TabOrder = 48
      AnchorX = 688
    end
    object cxDBCurrencyEdit21: TcxDBCurrencyEdit
      Left = 660
      Top = 45
      DataBinding.DataField = 'M9Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 49
      Width = 70
    end
    object cxDBCurrencyEdit22: TcxDBCurrencyEdit
      Left = 660
      Top = 72
      DataBinding.DataField = 'M9Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 50
      Width = 70
    end
    object cxDBCurrencyEdit23: TcxDBCurrencyEdit
      Left = 660
      Top = 99
      DataBinding.DataField = 'M9Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 51
      Width = 70
    end
    object cxDBCurrencyEdit24: TcxDBCurrencyEdit
      Left = 660
      Top = 126
      DataBinding.DataField = 'M9Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 52
      Width = 70
    end
    object cxDBCurrencyEdit25: TcxDBCurrencyEdit
      Left = 660
      Top = 159
      DataBinding.DataField = '9'
      DataBinding.DataSource = dsDaysCount
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 53
      Width = 70
    end
    object cxLabel12: TcxLabel
      Left = 756
      Top = 22
      Caption = 'Oct'
      Properties.Alignment.Horz = taCenter
      TabOrder = 54
      AnchorX = 768
    end
    object cxDBCurrencyEdit26: TcxDBCurrencyEdit
      Left = 734
      Top = 45
      DataBinding.DataField = 'M10Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 55
      Width = 70
    end
    object cxDBCurrencyEdit27: TcxDBCurrencyEdit
      Left = 734
      Top = 72
      DataBinding.DataField = 'M10Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 56
      Width = 70
    end
    object cxDBCurrencyEdit28: TcxDBCurrencyEdit
      Left = 734
      Top = 99
      DataBinding.DataField = 'M10Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 57
      Width = 70
    end
    object cxDBCurrencyEdit29: TcxDBCurrencyEdit
      Left = 734
      Top = 126
      DataBinding.DataField = 'M10Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 58
      Width = 70
    end
    object cxDBCurrencyEdit30: TcxDBCurrencyEdit
      Left = 734
      Top = 159
      DataBinding.DataField = '10'
      DataBinding.DataSource = dsDaysCount
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 59
      Width = 70
    end
    object cxLabel13: TcxLabel
      Left = 831
      Top = 22
      Caption = 'Nov'
      Properties.Alignment.Horz = taCenter
      TabOrder = 60
      AnchorX = 844
    end
    object cxDBCurrencyEdit31: TcxDBCurrencyEdit
      Left = 808
      Top = 45
      DataBinding.DataField = 'M11Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 61
      Width = 70
    end
    object cxDBCurrencyEdit32: TcxDBCurrencyEdit
      Left = 808
      Top = 72
      DataBinding.DataField = 'M11Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 62
      Width = 70
    end
    object cxDBCurrencyEdit33: TcxDBCurrencyEdit
      Left = 808
      Top = 99
      DataBinding.DataField = 'M11Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 63
      Width = 70
    end
    object cxDBCurrencyEdit34: TcxDBCurrencyEdit
      Left = 808
      Top = 126
      DataBinding.DataField = 'M11Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 64
      Width = 70
    end
    object cxDBCurrencyEdit35: TcxDBCurrencyEdit
      Left = 808
      Top = 159
      DataBinding.DataField = '11'
      DataBinding.DataSource = dsDaysCount
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 65
      Width = 70
    end
    object cxLabel14: TcxLabel
      Left = 902
      Top = 22
      Caption = 'Dec'
      Properties.Alignment.Horz = taCenter
      TabOrder = 66
      AnchorX = 914
    end
    object cxDBCurrencyEdit36: TcxDBCurrencyEdit
      Left = 883
      Top = 45
      DataBinding.DataField = 'M12Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 67
      Width = 70
    end
    object cxDBCurrencyEdit37: TcxDBCurrencyEdit
      Left = 883
      Top = 72
      DataBinding.DataField = 'M12Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 68
      Width = 70
    end
    object cxDBCurrencyEdit38: TcxDBCurrencyEdit
      Left = 883
      Top = 99
      DataBinding.DataField = 'M12Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 69
      Width = 70
    end
    object cxDBCurrencyEdit39: TcxDBCurrencyEdit
      Left = 883
      Top = 126
      DataBinding.DataField = 'M12Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 70
      Width = 70
    end
    object cxDBCurrencyEdit40: TcxDBCurrencyEdit
      Left = 883
      Top = 159
      DataBinding.DataField = '12'
      DataBinding.DataSource = dsDaysCount
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 71
      Width = 70
    end
    object edtDesignEngineeringRework: TcxDBCurrencyEdit
      Left = 188
      Top = 195
      DataBinding.DataField = 'DesignEngineeringRework'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00%;(,0.00%)'
      TabOrder = 72
      Width = 70
    end
    object edtSalesRework: TcxDBCurrencyEdit
      Left = 188
      Top = 224
      DataBinding.DataField = 'SalesRework'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00%;(,0.00%)'
      TabOrder = 73
      Width = 70
    end
    object edtSalesEngineeringRework: TcxDBCurrencyEdit
      Left = 188
      Top = 253
      DataBinding.DataField = 'SalesEngineeringRework'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00%;(,0.00%)'
      TabOrder = 74
      Width = 70
    end
    object cxLabel16: TcxLabel
      Left = 299
      Top = 196
      Caption = 'Rework Goal'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 75
      AnchorX = 369
    end
    object edtReworkGoal: TcxDBCurrencyEdit
      Left = 375
      Top = 195
      DataBinding.DataField = 'ReworkGoal'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00%;(,0.00%)'
      TabOrder = 76
      Width = 70
    end
    object cxLabel17: TcxLabel
      Left = 279
      Top = 225
      Caption = 'Close Ratio Goal'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 77
      AnchorX = 369
    end
    object edtCloseRatioGoal: TcxDBCurrencyEdit
      Left = 375
      Top = 224
      DataBinding.DataField = 'CloseRatioGoal'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 2
      Properties.DisplayFormat = ',0%;(,0%)'
      TabOrder = 78
      Width = 70
    end
    object cxLabel21: TcxLabel
      Left = 300
      Top = 254
      Caption = 'Margin Goal'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 79
      AnchorX = 369
    end
    object edtMarginGoal: TcxDBCurrencyEdit
      Left = 375
      Top = 253
      DataBinding.DataField = 'MarginGoal'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 2
      Properties.DisplayFormat = ',0.00%;(,0.00,%)'
      TabOrder = 80
      Width = 70
    end
    object cxLabel18: TcxLabel
      Left = 504
      Top = 196
      Caption = 'Active Bids'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 81
      AnchorX = 566
    end
    object edtActiveBids: TcxDBCurrencyEdit
      Left = 572
      Top = 195
      DataBinding.DataField = 'ActiveBids'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 82
      Width = 121
    end
    object cxLabel19: TcxLabel
      Left = 500
      Top = 225
      Caption = 'Active Sales'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 83
      AnchorX = 566
    end
    object edtActiveSales: TcxDBCurrencyEdit
      Left = 572
      Top = 224
      DataBinding.DataField = 'ActiveSales'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 84
      Width = 121
    end
    object cxLabel20: TcxLabel
      Left = 504
      Top = 254
      Caption = 'Ready Ship'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 85
      AnchorX = 566
    end
    object edtReadyShip: TcxDBCurrencyEdit
      Left = 572
      Top = 253
      DataBinding.DataField = 'ReadyShip'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 86
      Width = 121
    end
  end
  object pnlRepInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 974
    Height = 61
    Align = alTop
    Buttons = []
    Caption = 'Rep Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 4
      Top = 26
      Caption = 'Product Line'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 75
    end
    object lblProductLine: TcxDBTextEdit
      Left = 81
      Top = 25
      DataBinding.DataField = 'ProductLine'
      DataBinding.DataSource = dsProductLineInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object cbProductLine: TcxDBLookupComboBox
      Left = 98
      Top = 25
      DataBinding.DataField = 'ProductLineID'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProductLine'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProductLineList
      TabOrder = 2
      Width = 200
    end
    object cxLabel2: TcxLabel
      Left = 415
      Top = 26
      Caption = 'Year'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 441
    end
    object lblYear: TcxDBTextEdit
      Left = 447
      Top = 25
      DataBinding.DataField = 'Year'
      DataBinding.DataSource = dsKPI
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 60
    end
    object cbYear: TcxDBLookupComboBox
      Left = 473
      Top = 25
      DataBinding.DataField = 'Year'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'Year'
      Properties.ListColumns = <
        item
          FieldName = 'Year'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsYearList
      Properties.OnChange = cbYearPropertiesChange
      TabOrder = 5
      Width = 68
    end
  end
  object pnlHistory: TJvCaptionPanel
    Left = 0
    Top = 400
    Width = 974
    Height = 287
    Align = alBottom
    Buttons = []
    Caption = 'History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdHistory: TcxGrid
      Left = 1
      Top = 24
      Width = 966
      Height = 256
      Align = alClient
      TabOrder = 0
      object tvHistory: TcxGridDBTableView
        OnEditing = tvHistoryEditing
        DataController.DataSource = dsHistory
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        NewItemRow.InfoText = 'Click here to add a Comment'
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmProductLinesKPi.styOddRow
        OnCustomDrawColumnHeader = tvHistoryCustomDrawColumnHeader
        object tvHistoryProductLineID: TcxGridDBColumn
          Caption = 'Product Line ID'
          DataBinding.FieldName = 'ProductLineID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 55
        end
        object tvHistoryYear: TcxGridDBColumn
          DataBinding.FieldName = 'Year'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvHistoryProductLine: TcxGridDBColumn
          DataBinding.FieldName = 'ProductLine'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvHistoryLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvHistoryLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvHistoryComment: TcxGridDBColumn
          DataBinding.FieldName = 'Comment'
          PropertiesClassName = 'TcxBlobEditProperties'
          Properties.BlobEditKind = bekMemo
          Properties.BlobPaintStyle = bpsText
          Properties.PopupWidth = 400
          Width = 682
        end
      end
      object lvHistory: TcxGridLevel
        GridView = tvHistory
      end
    end
  end
  object alDB: TActionList
    Images = dmProductLinesKPi.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 408
    Top = 8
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object dsKPI: TDataSource
    DataSet = datKPI
    Left = 32
    Top = 424
  end
  object qryProductLineInfo: TFDQuery
    Connection = dmProductLinesKPi.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductLine'
      'WHERE ID = :ProductLineID')
    Left = 728
    Top = 350
    ParamData = <
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProductLineInfo: TDataSource
    DataSet = qryProductLineInfo
    Left = 728
    Top = 384
  end
  object qryProductLineList: TFDQuery
    Connection = dmProductLinesKPi.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, ProductLine'
      'FROM ProductLine'
      'WHERE Active = 1')
    Left = 400
    Top = 390
  end
  object dsProductLineList: TDataSource
    DataSet = qryProductLineList
    Left = 400
    Top = 424
  end
  object qryDaysCount: TFDQuery
    OnCalcFields = qryDaysCountCalcFields
    Connection = dmProductLinesKPi.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @YEAR INT = :Year'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDYEAR DATETIME'
      ''
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(@YEAR AS VARCHAR(4))'
      'SET @ENDYEAR = '#39'12/31/'#39'+CAST(@YEAR AS VARCHAR(4))'
      ''
      'SELECT * FROM   '
      '('
      #9'SELECT '
      #9#9'DATEPART(MONTH, CalendarDays) AS [Quarter]'
      #9#9',CalendarDays'
      #9'FROM Calendar'
      
        #9'WHERE CalendarDays BETWEEN @STARTYEAR AND @ENDYEAR AND PDSWorkD' +
        'ays = '#39'workday'#39
      '--'#9'GROUP BY DATEPART(QUARTER, CalendarDays)'
      ') t '
      'PIVOT('
      #9'COUNT(CalendarDays)'
      '    FOR [Quarter] IN '
      #9'([1], [2], [3], [4], [5], [6], [7], [8], [9], [10], [11], [12])'
      ' ) AS pivot_table;')
    Left = 240
    Top = 390
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2023
      end>
  end
  object dsDaysCount: TDataSource
    DataSet = qryDaysCount
    Left = 240
    Top = 424
  end
  object qryYearList: TFDQuery
    Connection = dmProductLinesKPi.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @YEARCOUNT INT = 5'
      'DECLARE @YEAR INT '
      'DECLARE @COUNT INT = 0'
      'DECLARE @TABLE TABLE ([Year] INT)'
      ''
      'IF (SELECT COUNT(*) FROM ProductLinesMonthlyKPI) = 0'
      'BEGIN'
      #9'SET @YEAR = DATEPART(yy, GETDATE())'
      'END'
      'ELSE'
      'BEGIN'
      
        #9'SET @YEAR = (SELECT TOP 1 ISNULL([Year], DATEPART(yy,GETDATE())' +
        ') FROM ProductLinesMonthlyKPI)'
      'END'
      'INSERT INTO @TABLE VALUES(2020), (2021), (2022)'
      'WHILE @COUNT <> @YEARCOUNT'
      'BEGIN'
      #9'INSERT INTO @TABLE VALUES(@YEAR)'
      #9'SET @YEAR = @YEAR + 1'
      #9'SET @COUNT = @COUNT + 1'
      'END'
      ''
      'SELECT * FROM @TABLE'
      '')
    Left = 160
    Top = 390
  end
  object dsYearList: TDataSource
    DataSet = qryYearList
    Left = 160
    Top = 424
  end
  object qryHistory: TFDQuery
    Connection = dmProductLinesKPi.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'[ID]'
      #9',[Year]'
      #9',[ProductLineID]'
      #9',[LoggedDate]'
      #9',[LoggedBy]'
      #9',[Comment]'
      'FROM [ChangeLog_ProductLinesKPI]'
      'WHERE Year = :Year AND ProductLineID = :ProductLineID')
    Left = 320
    Top = 390
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsHistory: TDataSource
    DataSet = qryHistory
    Left = 320
    Top = 424
  end
  object datKPI: TFDQuery
    BeforePost = datKPIBeforePost
    AfterPost = datKPIAfterPost
    Connection = dmProductLinesKPi.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ProductLinesMonthlyKPI'
      'WHERE Year = :Year AND ProductLineID = :ProductLineID')
    Left = 32
    Top = 390
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmProductLinesKPi.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) As Count'
      'FROM ProductLinesMonthlyKPI'
      'WHERE [Year] = :Year AND ProductLineID = :ProductLineID')
    Left = 648
    Top = 405
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
