object frmSalesRepKPIDEF: TfrmSalesRepKPIDEF
  Left = 2104
  Top = 53
  Caption = 'Sales Rep KPI'
  ClientHeight = 634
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
      Images = dmSalesRepsKPi.ButtonImageList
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
    Height = 294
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
      TabOrder = 48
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
      TabOrder = 49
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
      TabOrder = 50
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
      TabOrder = 51
      Width = 70
    end
    object edtM1Bid: TcxDBCurrencyEdit
      Left = 66
      Top = 45
      DataBinding.DataField = 'M1Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 0
      Width = 70
    end
    object edtM1Sold: TcxDBCurrencyEdit
      Left = 66
      Top = 72
      DataBinding.DataField = 'M1Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 12
      Width = 70
    end
    object edtM1Finalized: TcxDBCurrencyEdit
      Left = 66
      Top = 99
      DataBinding.DataField = 'M1Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 24
      Width = 70
    end
    object edtM1Shipped: TcxDBCurrencyEdit
      Left = 66
      Top = 126
      DataBinding.DataField = 'M1Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 36
      Width = 70
    end
    object edtM2Bid: TcxDBCurrencyEdit
      Left = 140
      Top = 45
      DataBinding.DataField = 'M2Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 1
      Width = 70
    end
    object edtM2Sold: TcxDBCurrencyEdit
      Left = 140
      Top = 72
      DataBinding.DataField = 'M2Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 13
      Width = 70
    end
    object edtM2Finalized: TcxDBCurrencyEdit
      Left = 140
      Top = 99
      DataBinding.DataField = 'M2Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 25
      Width = 70
    end
    object edtM2Shipped: TcxDBCurrencyEdit
      Left = 140
      Top = 126
      DataBinding.DataField = 'M2Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 37
      Width = 70
    end
    object edtM3Bid: TcxDBCurrencyEdit
      Left = 214
      Top = 45
      DataBinding.DataField = 'M3Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 2
      Width = 70
    end
    object edtM3Sold: TcxDBCurrencyEdit
      Left = 214
      Top = 72
      DataBinding.DataField = 'M3Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 14
      Width = 70
    end
    object edtM3Finalized: TcxDBCurrencyEdit
      Left = 214
      Top = 99
      DataBinding.DataField = 'M3Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 26
      Width = 70
    end
    object edtM3Shipped: TcxDBCurrencyEdit
      Left = 214
      Top = 126
      DataBinding.DataField = 'M3Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 38
      Width = 70
    end
    object edtM4Bid: TcxDBCurrencyEdit
      Left = 288
      Top = 45
      DataBinding.DataField = 'M4Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 3
      Width = 70
    end
    object edtM4Sold: TcxDBCurrencyEdit
      Left = 288
      Top = 72
      DataBinding.DataField = 'M4Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 15
      Width = 70
    end
    object edtM4Finalized: TcxDBCurrencyEdit
      Left = 288
      Top = 99
      DataBinding.DataField = 'M4Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 27
      Width = 70
    end
    object edtM4Shipped: TcxDBCurrencyEdit
      Left = 288
      Top = 126
      DataBinding.DataField = 'M4Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 39
      Width = 70
    end
    object cxLabel3: TcxLabel
      Left = 90
      Top = 22
      Caption = 'Jan'
      Properties.Alignment.Horz = taCenter
      TabOrder = 53
      AnchorX = 101
    end
    object cxLabel4: TcxLabel
      Left = 160
      Top = 22
      Caption = 'Feb'
      Properties.Alignment.Horz = taCenter
      TabOrder = 52
      AnchorX = 172
    end
    object cxLabel5: TcxLabel
      Left = 233
      Top = 22
      Caption = 'Mar'
      Properties.Alignment.Horz = taCenter
      TabOrder = 54
      AnchorX = 246
    end
    object cxLabel6: TcxLabel
      Left = 304
      Top = 22
      Caption = 'Apr'
      Properties.Alignment.Horz = taCenter
      TabOrder = 55
      AnchorX = 316
    end
    object cxLabel7: TcxLabel
      Left = 375
      Top = 22
      Caption = 'May'
      Properties.Alignment.Horz = taCenter
      TabOrder = 56
      AnchorX = 389
    end
    object edtM5Bid: TcxDBCurrencyEdit
      Left = 363
      Top = 45
      DataBinding.DataField = 'M5Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 4
      Width = 70
    end
    object edtM5Sold: TcxDBCurrencyEdit
      Left = 363
      Top = 72
      DataBinding.DataField = 'M5Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 16
      Width = 70
    end
    object edtM5Finalized: TcxDBCurrencyEdit
      Left = 361
      Top = 97
      DataBinding.DataField = 'M5Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 28
      Width = 70
    end
    object edtM5Shipped: TcxDBCurrencyEdit
      Left = 363
      Top = 126
      DataBinding.DataField = 'M5Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 40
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
      TabOrder = 66
      Width = 70
    end
    object cxLabel8: TcxLabel
      Left = 451
      Top = 22
      Caption = 'Jun'
      Properties.Alignment.Horz = taCenter
      TabOrder = 57
      AnchorX = 462
    end
    object edtM6Bid: TcxDBCurrencyEdit
      Left = 437
      Top = 45
      DataBinding.DataField = 'M6Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 5
      Width = 70
    end
    object edtM6Sold: TcxDBCurrencyEdit
      Left = 437
      Top = 72
      DataBinding.DataField = 'M6Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 17
      Width = 70
    end
    object edtM6Finalized: TcxDBCurrencyEdit
      Left = 437
      Top = 99
      DataBinding.DataField = 'M6Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 29
      Width = 70
    end
    object edtM6Shipped: TcxDBCurrencyEdit
      Left = 437
      Top = 126
      DataBinding.DataField = 'M6Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 41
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
      TabOrder = 67
      Width = 70
    end
    object cxLabel9: TcxLabel
      Left = 530
      Top = 22
      Caption = 'Jul'
      Properties.Alignment.Horz = taCenter
      TabOrder = 58
      AnchorX = 539
    end
    object edtM7Bid: TcxDBCurrencyEdit
      Left = 511
      Top = 45
      DataBinding.DataField = 'M7Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 6
      Width = 70
    end
    object edtM7Sold: TcxDBCurrencyEdit
      Left = 511
      Top = 72
      DataBinding.DataField = 'M7Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 18
      Width = 70
    end
    object edtM7Finalized: TcxDBCurrencyEdit
      Left = 511
      Top = 99
      DataBinding.DataField = 'M7Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 30
      Width = 70
    end
    object edtM7Shipped: TcxDBCurrencyEdit
      Left = 511
      Top = 126
      DataBinding.DataField = 'M7Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 42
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
      TabOrder = 68
      Width = 70
    end
    object cxLabel10: TcxLabel
      Left = 596
      Top = 22
      Caption = 'Aug'
      Properties.Alignment.Horz = taCenter
      TabOrder = 59
      AnchorX = 609
    end
    object edtM8Bid: TcxDBCurrencyEdit
      Left = 585
      Top = 45
      DataBinding.DataField = 'M8Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 7
      Width = 70
    end
    object edtM8Sold: TcxDBCurrencyEdit
      Left = 585
      Top = 72
      DataBinding.DataField = 'M8Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 19
      Width = 70
    end
    object edtM8Finalized: TcxDBCurrencyEdit
      Left = 585
      Top = 99
      DataBinding.DataField = 'M8Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 31
      Width = 70
    end
    object edtM8Shipped: TcxDBCurrencyEdit
      Left = 585
      Top = 126
      DataBinding.DataField = 'M8Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 43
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
      TabOrder = 69
      Width = 70
    end
    object cxLabel11: TcxLabel
      Left = 676
      Top = 22
      Caption = 'Sep'
      Properties.Alignment.Horz = taCenter
      TabOrder = 60
      AnchorX = 688
    end
    object edtM9Bid: TcxDBCurrencyEdit
      Left = 660
      Top = 45
      DataBinding.DataField = 'M9Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 8
      Width = 70
    end
    object edtM9Sold: TcxDBCurrencyEdit
      Left = 660
      Top = 72
      DataBinding.DataField = 'M9Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 20
      Width = 70
    end
    object edtM9Finalized: TcxDBCurrencyEdit
      Left = 660
      Top = 99
      DataBinding.DataField = 'M9Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 32
      Width = 70
    end
    object edtM9Shipped: TcxDBCurrencyEdit
      Left = 660
      Top = 126
      DataBinding.DataField = 'M9Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 44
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
      TabOrder = 70
      Width = 70
    end
    object cxLabel12: TcxLabel
      Left = 756
      Top = 22
      Caption = 'Oct'
      Properties.Alignment.Horz = taCenter
      TabOrder = 61
      AnchorX = 768
    end
    object edtM10Bid: TcxDBCurrencyEdit
      Left = 734
      Top = 45
      DataBinding.DataField = 'M10Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 9
      Width = 70
    end
    object edtM10Sold: TcxDBCurrencyEdit
      Left = 734
      Top = 72
      DataBinding.DataField = 'M10Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 21
      Width = 70
    end
    object edtM10Finalized: TcxDBCurrencyEdit
      Left = 732
      Top = 97
      DataBinding.DataField = 'M10Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 33
      Width = 70
    end
    object edtM10Shipped: TcxDBCurrencyEdit
      Left = 734
      Top = 126
      DataBinding.DataField = 'M10Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 45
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
      TabOrder = 71
      Width = 70
    end
    object cxLabel13: TcxLabel
      Left = 831
      Top = 22
      Caption = 'Nov'
      Properties.Alignment.Horz = taCenter
      TabOrder = 62
      AnchorX = 844
    end
    object edtM11Bid: TcxDBCurrencyEdit
      Left = 808
      Top = 45
      DataBinding.DataField = 'M11Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 10
      Width = 70
    end
    object edtM11Sold: TcxDBCurrencyEdit
      Left = 808
      Top = 72
      DataBinding.DataField = 'M11Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 22
      Width = 70
    end
    object edtM11Finalized: TcxDBCurrencyEdit
      Left = 808
      Top = 99
      DataBinding.DataField = 'M11Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 34
      Width = 70
    end
    object edtM11Shipped: TcxDBCurrencyEdit
      Left = 808
      Top = 126
      DataBinding.DataField = 'M11Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 46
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
      TabOrder = 72
      Width = 70
    end
    object cxLabel14: TcxLabel
      Left = 902
      Top = 22
      Caption = 'Dec'
      Properties.Alignment.Horz = taCenter
      TabOrder = 63
      AnchorX = 914
    end
    object edtM12Bid: TcxDBCurrencyEdit
      Left = 883
      Top = 45
      DataBinding.DataField = 'M12Bid'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 11
      Width = 70
    end
    object edtM12Sold: TcxDBCurrencyEdit
      Left = 883
      Top = 72
      DataBinding.DataField = 'M12Sold'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 23
      Width = 70
    end
    object edtM12Finalized: TcxDBCurrencyEdit
      Left = 883
      Top = 99
      DataBinding.DataField = 'M12Finalized'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 35
      Width = 70
    end
    object edtM12Shipped: TcxDBCurrencyEdit
      Left = 883
      Top = 126
      DataBinding.DataField = 'M12Shipped'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;-$,0'
      TabOrder = 47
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
      TabOrder = 73
      Width = 70
    end
    object cxLabel16: TcxLabel
      Left = 66
      Top = 196
      Caption = 'Rework Goal'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 64
      AnchorX = 136
    end
    object cxLabel17: TcxLabel
      Left = 46
      Top = 225
      Caption = 'Close Ratio Goal'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 65
      AnchorX = 136
    end
    object edtReworkGoal: TcxDBCurrencyEdit
      Left = 142
      Top = 195
      DataBinding.DataField = 'ReworkGoal'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00%;(,0.00%)'
      TabOrder = 74
      Width = 121
    end
    object edtCloseRatioGoal: TcxDBCurrencyEdit
      Left = 142
      Top = 224
      DataBinding.DataField = 'CloseRatioGoal'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 2
      Properties.DisplayFormat = ',0%;(,0%)'
      TabOrder = 75
      Width = 121
    end
    object cxLabel18: TcxLabel
      Left = 288
      Top = 196
      Caption = 'Active Bids'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 78
      AnchorX = 350
    end
    object edtActiveBids: TcxDBCurrencyEdit
      Left = 356
      Top = 195
      DataBinding.DataField = 'ActiveBids'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 79
      Width = 121
    end
    object cxLabel19: TcxLabel
      Left = 284
      Top = 225
      Caption = 'Active Sales'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 80
      AnchorX = 350
    end
    object edtActiveSales: TcxDBCurrencyEdit
      Left = 356
      Top = 224
      DataBinding.DataField = 'ActiveSales'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 81
      Width = 121
    end
    object cxLabel20: TcxLabel
      Left = 288
      Top = 254
      Caption = 'Ready Ship'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 82
      AnchorX = 350
    end
    object edtReadyShip: TcxDBCurrencyEdit
      Left = 356
      Top = 253
      DataBinding.DataField = 'ReadyShip'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 83
      Width = 121
    end
    object cxLabel21: TcxLabel
      Left = 67
      Top = 254
      Caption = 'Margin Goal'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 76
      AnchorX = 136
    end
    object edtMarginGoal: TcxDBCurrencyEdit
      Left = 142
      Top = 253
      DataBinding.DataField = 'MarginGoal'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 2
      Properties.DisplayFormat = ',0.00%;(,0.00,%)'
      TabOrder = 77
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
      Caption = 'Sales Rep'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 57
    end
    object lblSalesRep: TcxDBTextEdit
      Left = 63
      Top = 25
      DataBinding.DataField = 'SalesRep'
      DataBinding.DataSource = dsRepInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 75
    end
    object edtName: TcxDBTextEdit
      Left = 150
      Top = 25
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsRepInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 195
    end
    object cbSalesRep: TcxDBLookupComboBox
      Left = 84
      Top = 25
      DataBinding.DataField = 'SalesRep'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'SalesRep'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsRepList
      TabOrder = 3
      Width = 75
    end
    object cxLabel2: TcxLabel
      Left = 786
      Top = 26
      Caption = 'Year'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 812
    end
    object lblYear: TcxDBTextEdit
      Left = 818
      Top = 25
      DataBinding.DataField = 'Year'
      DataBinding.DataSource = dsKPI
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 60
    end
    object cbYear: TcxDBLookupComboBox
      Left = 844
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
      TabOrder = 6
      Width = 68
    end
    object cxLabel15: TcxLabel
      Left = 384
      Top = 26
      Caption = 'Product line'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      AnchorX = 452
    end
    object cbProductLineID: TcxDBLookupComboBox
      Left = 458
      Top = 25
      DataBinding.DataField = 'ProductLineID'
      DataBinding.DataSource = dsKPI
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProductLine'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProductLine
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 175
    end
  end
  object pnlHistory: TJvCaptionPanel
    Left = 0
    Top = 396
    Width = 974
    Height = 238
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
      Height = 207
      Align = alClient
      TabOrder = 0
      object tvHistory: TcxGridDBTableView
        OnEditing = tvHistoryEditing
        DataController.DataSource = dsHistory
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        NewItemRow.InfoText = 'Click here to add a Comment'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmSalesRepsKPi.styOddRow
        OnCustomDrawColumnHeader = tvHistoryCustomDrawColumnHeader
        object tvHistoryID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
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
        object tvHistorySalesRep: TcxGridDBColumn
          DataBinding.FieldName = 'SalesRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvHistoryProductlineID: TcxGridDBColumn
          Caption = 'Product line'
          DataBinding.FieldName = 'ProductlineID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'ProductLine'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsHistoryProductline
          HeaderAlignmentHorz = taCenter
          Width = 127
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
          Width = 571
        end
      end
      object lvHistory: TcxGridLevel
        GridView = tvHistory
      end
    end
  end
  object alDB: TActionList
    Images = dmSalesRepsKPi.ButtonImageList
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
    Left = 72
    Top = 504
  end
  object qryRepInfo: TFDQuery
    Connection = dmSalesRepsKPi.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SalesReps'
      'WHERE SalesRep = :SalesRep')
    Left = 376
    Top = 462
    ParamData = <
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = 'JJ'
      end>
  end
  object dsRepInfo: TDataSource
    DataSet = qryRepInfo
    Left = 376
    Top = 496
  end
  object qryRepList: TFDQuery
    Connection = dmSalesRepsKPi.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT SalesRep'
      'FROM SalesReps'
      'WHERE Active = 1')
    Left = 320
    Top = 502
  end
  object dsRepList: TDataSource
    DataSet = qryRepList
    Left = 320
    Top = 536
  end
  object qryDaysCount: TFDQuery
    OnCalcFields = qryDaysCountCalcFields
    Connection = dmSalesRepsKPi.conMPCS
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
    Left = 176
    Top = 510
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
    Left = 176
    Top = 544
  end
  object qryYearList: TFDQuery
    Connection = dmSalesRepsKPi.conMPCS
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
      'IF (SELECT COUNT(*) FROM SalesRepsMonthlyKPI) = 0'
      'BEGIN'
      #9'SET @YEAR = DATEPART(yy, GETDATE())'
      'END'
      'ELSE'
      'BEGIN'
      
        #9'SET @YEAR = (SELECT TOP 1 ISNULL([Year], DATEPART(yy,GETDATE())' +
        ') FROM SalesRepsMonthlyKPI)'
      'END'
      ''
      'WHILE @COUNT <> @YEARCOUNT'
      'BEGIN'
      #9'INSERT INTO @TABLE VALUES(@YEAR)'
      #9'SET @YEAR = @YEAR + 1'
      #9'SET @COUNT = @COUNT + 1'
      'END'
      ''
      'SELECT * FROM @TABLE'
      '')
    Left = 112
    Top = 494
  end
  object dsYearList: TDataSource
    DataSet = qryYearList
    Left = 112
    Top = 528
  end
  object datHistory: TFDQuery
    OnNewRecord = datHistoryNewRecord
    Connection = dmSalesRepsKPi.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT '
      #9'[ID]'
      #9',[Year]'
      #9',[SalesRep]'
      #9',[ProductlineID]'
      #9',[LoggedDate]'
      #9',[LoggedBy]'
      #9',[Comment]'
      'FROM [ChangeLog_SalesRepsKPI]'
      
        'WHERE Year = :Year AND SalesRep = :SalesRep AND ProductlineID = ' +
        ':ProductlineID')
    Left = 264
    Top = 478
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SALESREP'
        DataType = ftString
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
    DataSet = datHistory
    Left = 264
    Top = 536
  end
  object datKPI: TFDQuery
    BeforePost = datKPIBeforePost
    AfterPost = datKPIAfterPost
    Connection = dmSalesRepsKPi.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM SalesRepsMonthlyKPI'
      
        'WHERE Year = :Year AND SalesRep = :SalesRep AND ProductlineID = ' +
        ':ProductlineID')
    Left = 72
    Top = 470
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SALESREP'
        DataType = ftString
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
    Connection = dmSalesRepsKPi.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) As Count'
      'FROM SalesRepsMonthlyKPI'
      
        'WHERE [Year] = :Year AND SalesRep = :SalesRep AND ProductlineID ' +
        '= :ProductlineID')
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
        Name = 'SALESREP'
        DataType = ftString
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
  object qryProductLine: TFDQuery
    Connection = dmSalesRepsKPi.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ProductLine'
      'ORDER BY SortOrder'
      '')
    Left = 760
    Top = 418
  end
  object dsProductLine: TDataSource
    DataSet = qryProductLine
    Left = 792
    Top = 418
  end
  object qryHistoryProductline: TFDQuery
    Connection = dmSalesRepsKPi.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ProductLine'
      'ORDER BY SortOrder'
      '')
    Left = 640
    Top = 482
  end
  object dsHistoryProductline: TDataSource
    DataSet = qryHistoryProductline
    Left = 672
    Top = 482
  end
end
