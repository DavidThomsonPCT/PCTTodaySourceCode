object frmIPAddress: TfrmIPAddress
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'IP Address'
  ClientHeight = 583
  ClientWidth = 908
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 26
    Width = 908
    Height = 557
    Align = alClient
    Buttons = []
    Caption = 'IP Address List'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 29
      Top = 26
      Width = 53
      Height = 13
      Alignment = taRightJustify
      Caption = 'Description'
    end
    object Label2: TLabel
      Left = 45
      Top = 72
      Width = 37
      Height = 13
      Alignment = taRightJustify
      Caption = 'IP Start'
    end
    object Label3: TLabel
      Left = 205
      Top = 72
      Width = 18
      Height = 13
      Alignment = taRightJustify
      Caption = 'End'
    end
    object Label4: TLabel
      Left = 19
      Top = 126
      Width = 63
      Height = 13
      Alignment = taRightJustify
      Caption = 'Service Code'
    end
    object Label5: TLabel
      Left = 346
      Top = 72
      Width = 16
      Height = 13
      Alignment = taRightJustify
      Caption = 'Old'
    end
    object Label6: TLabel
      Left = 18
      Top = 99
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'MAC Address'
    end
    object Label7: TLabel
      Left = 62
      Top = 153
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'DNS'
    end
    object Label8: TLabel
      Left = 26
      Top = 207
      Width = 56
      Height = 13
      Alignment = taRightJustify
      Caption = 'Service Tag'
    end
    object Label9: TLabel
      Left = 47
      Top = 234
      Width = 35
      Height = 13
      Alignment = taRightJustify
      Caption = 'System'
    end
    object Label10: TLabel
      Left = 528
      Top = 93
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Notes'
    end
    object Label11: TLabel
      Left = 51
      Top = 287
      Width = 31
      Height = 13
      Alignment = taRightJustify
      Caption = 'Switch'
    end
    object Label12: TLabel
      Left = 147
      Top = 287
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'Port'
    end
    object Label13: TLabel
      Left = 55
      Top = 314
      Width = 27
      Height = 13
      Alignment = taRightJustify
      Caption = 'Patch'
    end
    object Label14: TLabel
      Left = 283
      Top = 126
      Width = 18
      Height = 13
      Alignment = taRightJustify
      Caption = 'MIB'
    end
    object Label17: TLabel
      Left = 250
      Top = 153
      Width = 51
      Height = 13
      Alignment = taRightJustify
      Caption = 'PCT NSVer'
    end
    object Label27: TLabel
      Left = 30
      Top = 180
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'User Name'
    end
    object edtDescriptionID: TcxDBLookupComboBox
      Left = 88
      Top = 23
      DataBinding.DataField = 'DescriptionID'
      DataBinding.DataSource = dsIPAddressList
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmAssets.dsIPDescription
      TabOrder = 0
      Width = 297
    end
    object edtIPStart: TcxDBTextEdit
      Left = 88
      Top = 69
      DataBinding.DataField = 'IPStart'
      DataBinding.DataSource = dsIPAddressList
      PopupMenu = pmCheckStartIP
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 95
    end
    object edtIPEnd: TcxDBTextEdit
      Left = 229
      Top = 69
      DataBinding.DataField = 'IPEnd'
      DataBinding.DataSource = dsIPAddressList
      PopupMenu = pmCheckEndIP
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 95
    end
    object edtIPOld: TcxDBTextEdit
      Left = 368
      Top = 69
      DataBinding.DataField = 'IPOld'
      DataBinding.DataSource = dsIPAddressList
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 95
    end
    object edtServiceCode: TcxDBTextEdit
      Left = 88
      Top = 123
      DataBinding.DataField = 'ServiceCode'
      DataBinding.DataSource = dsIPAddressList
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 135
    end
    object edtDNS: TcxDBTextEdit
      Left = 88
      Top = 150
      DataBinding.DataField = 'DNS'
      DataBinding.DataSource = dsIPAddressList
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      Width = 135
    end
    object edtServiceTag: TcxDBTextEdit
      Left = 88
      Top = 204
      DataBinding.DataField = 'ServiceTag'
      DataBinding.DataSource = dsIPAddressList
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      Width = 135
    end
    object edtSYSTEM: TcxDBTextEdit
      Left = 88
      Top = 231
      DataBinding.DataField = 'SYSTEM'
      DataBinding.DataSource = dsIPAddressList
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 135
    end
    object edtSwitch: TcxDBCurrencyEdit
      Left = 88
      Top = 284
      DataBinding.DataField = 'Switch'
      DataBinding.DataSource = dsIPAddressList
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 10
      Width = 40
    end
    object edtPort: TcxDBCurrencyEdit
      Left = 173
      Top = 284
      DataBinding.DataField = 'Port'
      DataBinding.DataSource = dsIPAddressList
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 11
      Width = 50
    end
    object edtPatch: TcxDBTextEdit
      Left = 88
      Top = 311
      DataBinding.DataField = 'Patch'
      DataBinding.DataSource = dsIPAddressList
      Properties.Alignment.Horz = taCenter
      TabOrder = 12
      Width = 135
    end
    object edtMIB: TcxDBTextEdit
      Left = 307
      Top = 123
      DataBinding.DataField = 'MIB'
      DataBinding.DataSource = dsIPAddressList
      Properties.Alignment.Horz = taCenter
      TabOrder = 13
      Width = 135
    end
    object edtPCTNSVer: TcxDBTextEdit
      Left = 307
      Top = 150
      DataBinding.DataField = 'PCTNSVer'
      DataBinding.DataSource = dsIPAddressList
      Properties.Alignment.Horz = taCenter
      TabOrder = 14
      Width = 135
    end
    object gbPrint: TGroupBox
      Left = 33
      Top = 353
      Width = 227
      Height = 83
      Caption = 'Print Servers'
      TabOrder = 16
      object Label18: TLabel
        Left = 43
        Top = 20
        Width = 6
        Height = 13
        Alignment = taRightJustify
        Caption = '1'
        FocusControl = edtPRNSRV1
      end
      object Label19: TLabel
        Left = 43
        Top = 47
        Width = 6
        Height = 13
        Alignment = taRightJustify
        Caption = '2'
        FocusControl = edtPRNSRV2
      end
      object edtPRNSRV1: TcxDBTextEdit
        Left = 55
        Top = 17
        DataBinding.DataField = 'PRNSRV1'
        DataBinding.DataSource = dsIPAddressList
        Properties.Alignment.Horz = taCenter
        TabOrder = 0
        Width = 135
      end
      object edtPRNSRV2: TcxDBTextEdit
        Left = 55
        Top = 44
        DataBinding.DataField = 'PRNSRV2'
        DataBinding.DataSource = dsIPAddressList
        Properties.Alignment.Horz = taCenter
        TabOrder = 1
        Width = 135
      end
    end
    object gbAPC: TGroupBox
      Left = 33
      Top = 442
      Width = 393
      Height = 91
      Caption = 'APC'
      TabOrder = 15
      object Label15: TLabel
        Left = 20
        Top = 20
        Width = 29
        Height = 13
        Alignment = taRightJustify
        Caption = 'APC 1'
        FocusControl = edtAPC
      end
      object Label16: TLabel
        Left = 18
        Top = 44
        Width = 31
        Height = 13
        Alignment = taRightJustify
        Caption = 'Time 1'
      end
      object Label20: TLabel
        Left = 215
        Top = 14
        Width = 29
        Height = 13
        Alignment = taRightJustify
        Caption = 'APC 2'
        FocusControl = edtAPCList2
      end
      object Label21: TLabel
        Left = 213
        Top = 44
        Width = 31
        Height = 13
        Alignment = taRightJustify
        Caption = 'Time 2'
      end
      object Bevel1: TBevel
        Left = 196
        Top = 13
        Width = 3
        Height = 71
      end
      object edtAPC: TcxDBTextEdit
        Left = 55
        Top = 14
        DataBinding.DataField = 'APC'
        DataBinding.DataSource = dsIPAddressList
        Properties.Alignment.Horz = taCenter
        TabOrder = 0
        Width = 125
      end
      object edtAPCTime1: TcxDBCurrencyEdit
        Left = 55
        Top = 41
        DataBinding.DataField = 'APCTime1'
        DataBinding.DataSource = dsIPAddressList
        Properties.Alignment.Horz = taCenter
        TabOrder = 1
        Width = 125
      end
      object cxDBCheckBox1: TcxDBCheckBox
        Left = 22
        Top = 68
        BiDiMode = bdRightToLeft
        Caption = ' Off 1'
        DataBinding.DataField = 'APCoff1'
        DataBinding.DataSource = dsIPAddressList
        ParentBiDiMode = False
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 2
      end
      object edtAPCList2: TcxDBTextEdit
        Left = 251
        Top = 14
        DataBinding.DataField = 'APCList2'
        DataBinding.DataSource = dsIPAddressList
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 125
      end
      object edtAPCTime2: TcxDBCurrencyEdit
        Left = 251
        Top = 41
        DataBinding.DataField = 'APCTime2'
        DataBinding.DataSource = dsIPAddressList
        Properties.Alignment.Horz = taCenter
        TabOrder = 4
        Width = 125
      end
      object cxDBCheckBox2: TcxDBCheckBox
        Left = 217
        Top = 68
        BiDiMode = bdRightToLeft
        Caption = '  Off 2'
        DataBinding.DataField = 'APCoff2'
        DataBinding.DataSource = dsIPAddressList
        ParentBiDiMode = False
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 5
      end
    end
    object edtNotes: TcxDBMemo
      Left = 528
      Top = 112
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsIPAddressList
      TabOrder = 17
      Height = 284
      Width = 345
    end
    object pnlDupIP: TJvCaptionPanel
      Left = 490
      Top = 77
      Width = 361
      Height = 167
      Buttons = [capClose]
      Caption = 'IP List Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 18
      Visible = False
      OnButtonClick = pnlDupIPButtonClick
      object Label22: TLabel
        Left = 12
        Top = 35
        Width = 53
        Height = 13
        Caption = 'Description'
        FocusControl = cxDBTextEdit1
      end
      object Label23: TLabel
        Left = 78
        Top = 78
        Width = 34
        Height = 13
        Caption = 'IPStart'
        FocusControl = cxDBTextEdit2
      end
      object Label24: TLabel
        Left = 51
        Top = 108
        Width = 61
        Height = 13
        Caption = 'MACAddress'
        FocusControl = cxDBTextEdit3
      end
      object Label25: TLabel
        Left = 81
        Top = 135
        Width = 31
        Height = 13
        Caption = 'Switch'
      end
      object Label26: TLabel
        Left = 185
        Top = 135
        Width = 20
        Height = 13
        Caption = 'Port'
      end
      object Bevel2: TBevel
        Left = 23
        Top = 62
        Width = 313
        Height = 5
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 71
        Top = 32
        DataBinding.DataField = 'Description'
        DataBinding.DataSource = dsIPListInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 234
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 118
        Top = 75
        DataBinding.DataField = 'IPStart'
        DataBinding.DataSource = dsIPListInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 139
      end
      object cxDBTextEdit3: TcxDBTextEdit
        Left = 118
        Top = 105
        DataBinding.DataField = 'MACAddress'
        DataBinding.DataSource = dsIPListInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 139
      end
      object cxDBCurrencyEdit1: TcxDBCurrencyEdit
        Left = 118
        Top = 132
        DataBinding.DataField = 'Switch'
        DataBinding.DataSource = dsIPListInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 48
      end
      object cxDBCurrencyEdit2: TcxDBCurrencyEdit
        Left = 211
        Top = 132
        DataBinding.DataField = 'Port'
        DataBinding.DataSource = dsIPListInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 46
      end
    end
    object edtUserName: TcxDBTextEdit
      Left = 88
      Top = 177
      DataBinding.DataField = 'UserName'
      DataBinding.DataSource = dsIPAddressList
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 353
    end
    object edtMACAddress: TcxDBTextEdit
      Left = 88
      Top = 96
      DataBinding.DataField = 'MACAddress'
      DataBinding.DataSource = dsIPAddressList
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 135
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 908
    Height = 26
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object cxImageList: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 21496376
    ImageInfo = <
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          00020000000A0000000F00000011000000110000001200000012000000130000
          00130000001300000014000000130000000D0000000300000000000000000000
          0009624338C1B37A66FFB27A65FFB27965FFB27763FFB17864FFB17864FFB176
          64FFB17662FFB07563FFB07563FF604137C50000000C00000000000000000000
          000DB57C6AFFFDFBF9FFFBF6F2FFFBF5F2FFFAF5F1FFFBF4EFFFF9F3EEFFF9F2
          EEFFFAF2ECFFF8F0EBFFF9F0EAFFB17765FF0000001200000000000000000000
          000DB7816CFFFDFBFAFFF7EEE7FFF8EDE7FFF7EDE7FFF7EDE6FFF6ECE5FFF6EC
          E5FFF8EBE4FFF6EBE4FFF9F1ECFFB37967FF0000001300000000000000000000
          000DB98471FFFDFCFBFFF8EFE8FFF7EEE8FFF7EEE8FFF8EEE7FFF7EEE7FFF7EC
          E6FFF7ECE5FFF6ECE5FFFAF2EEFFB57C6AFF0000001200000000000000000000
          000CBB8774FFFEFCFBFFF9F0EAFFF8F0EAFFF8EFE9FFF8EFE8FFF8EEE9FFF8EE
          E7FFF8EEE7FFF8EDE7FFFAF4EFFFB7816DFF0000001100000000000000000000
          000BBE8A78FFFEFDFCFFF9F2EDFFF9F2EDFFF9F0EBFFF9F0EAFFF8F0EAFFF8F0
          E9FFF8EFE9FFF8EFE8FFFAF5F1FFBA8570FF0000001000000000000000000000
          000AC08F7DFFFEFDFDFFFAF3EFFFFAF4EEFFFAF3EEFFFAF1ECFFF9F1EBFFF9F0
          EBFFF9F1EBFFF8F0EAFFFBF6F3FFBB8974FF0000000F00000000000000000000
          0009C49380FFFEFEFDFFFBF5F1FFFBF5F0FFFBF4F0FFFAF3EFFFFAF3EFFFF9F3
          EDFFF9F2EDFFF9F1EBFFFCF7F4FFBE8B78FF0000000F00000000000000000000
          0009C69686FFFEFEFDFFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
          EFFFFAF4EEFFFAF3EFFFFDF9F7FFC18E7CFF0000000E00000000000000000000
          0008C99B8AFFFEFEFEFFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
          F1FFFBF5F0FFFAF5F0FFFDFAF8FFC39382FF0000000D00000000000000000000
          0007C99E8DFFFFFEFEFFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
          F3FFFCF6F2FFFBF6F1FFFDFBF9FFC69786FF0000000C00000000000000000000
          0006CEA190FFFFFFFEFFFDF9F7FFFDF9F7FFFCF8F7FFFCF8F6FFFCF7F5FFFBF7
          F5FFFBF7F4FFFCF7F3FFFDFCFAFFC89B8AFF0000000B00000000000000000000
          0006CEA393FFFFFFFFFFFDFAF9FFFDFAF8FFFDFAF8FFFDF9F7FFFCF8F7FFFBF8
          F6FFFBF7F6FFFCF7F5FFFEFCFCFFCB9D8DFF0000000B00000000000000000000
          0005D0A696FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFEFEFFFEFEFEFFFFFE
          FEFFFEFEFEFFFEFEFEFFFEFEFDFFCDA191FF0000000900000000000000000000
          0003755D54C0D2A898FFD1A897FFD1A897FFD1A797FFD0A696FFD0A696FFD0A6
          95FFD0A595FFCFA595FFCFA494FF735B53C20000000600000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000040000
          00130000001E0000002000000020000000200000002100000021000000210000
          0022000000220000002200000023000000210000001600000005000000121F17
          11CB36281DFF453930FFBD814FFFBC7D4CFFB97848FFB67545FFB37040FFB06C
          3CFFAD6738FFAB6434FF41352DFF3C2F25FF1C140FCE00000015000000193A2B
          20FF675B53FF473B33FFE8C28BFFE7C088FFE6BD85FFE5BB81FFE4B87BFFE3B5
          78FFE2B275FFE2B272FF433830FF504239FF33251CFF0000001E000000183D2E
          23FF6B5F56FF493E36FFD9B27CFFD8B07AFFD7AE76FFD7AB73FFD6A96FFFD5A6
          6CFFD4A569FFD4A267FF463A32FF5A4E46FF36281DFF0000001D000000163F30
          25FF6E635BFF4B3F37FFFFFFFFFFF7F1EBFFF7F0EBFFF7F0EBFFF7EFEBFFF6EF
          EAFFF6EFEAFFF6EFE9FF453A33FF5C5148FF392B20FF0000001B000000144333
          28FF72665EFF4E433BFFFFFFFFFFF8F2EDFFF8F1EDFFF7F1EDFFF7F0EDFFF8F1
          EBFFF7F0EBFFF7F0ECFF493F36FF5E524AFF3C2D22FF00000019000000124536
          2BFF766A62FF4F443CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFF4D423AFF60534BFF3F3025FF00000017000000104839
          2EFF786D65FF4F443CFF60554DFF5F554DFF5F544CFF5E534BFF5D534BFF5D52
          4AFF5C5149FF5B5148FF5A5048FF60544CFF423328FF000000150000000E4B3C
          31FF7B6F69FF664D43FF644A41FF624940FF60463EFF5E463DFF5B433BFF5A42
          39FF584038FF573F37FF563E36FF62564EFF45352CFF000000130000000D4D3E
          34FF80736CFF6A5147FFF4ECE6FFE9DACEFFE9D8CDFFE9D8CCFFE9D8CBFFE8D7
          CAFFF3EAE2FFF3E9E2FF594038FF63574FFF47392EFF000000110000000B5041
          35FF82766FFF6F554CFFF9F5F2FFF4EAE4FFF1E6DEFFEBDCD2FFE9D9CCFF4D40
          3CFF5F524BFFF3EAE3FF5C443BFF645850FF4B3C31FF0000000F000000095243
          38FF857972FF74594FFFFAF6F3FFF5EDE7FFF4EDE6FFF4ECE6FFEFE2DAFF483C
          37FF594C45FFF4EBE4FF5F473EFF645951FF4E3E33FF0000000D000000075444
          39FF887C75FF785D53FFFAF6F4FFF5EEE9FFF5EDE7FFF4EDE7FFF4ECE6FF4639
          35FF473C35FFE9D9CDFF634B42FF665951FF504036FF0000000B000000065647
          3CFF898078FF7B6056FFFAF7F4FFFAF6F4FFFAF6F4FFFAF6F3FFFAF6F3FFFAF5
          F2FFF5EEE9FFF4ECE6FF684F45FF82766EFF524338FF00000009000000033127
          22C057483CFF7E6359FF998177FF967E74FF937971FF8E776CFF8B7168FF866D
          63FF82685EFF7C635AFF6D5349FF55443AFF2F2620C200000005000000000000
          0002000000030000000400000004000000040000000400000005000000050000
          0005000000050000000500000006000000060000000400000001}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000020000000A00000010000000090000000200000000000000000000
          00020000000A000000120000000C000000030000000000000000000000000000
          00020000000F080325921B0E75EF0201187A0000000E00000002000000020000
          000F0301197C1B0E76F008042594000000120000000200000000000000000000
          00080A0628923132AFFF3547CCFF1C1DA5FF0201197A0000000F0000000F0301
          197C1E1FA5FF3646CCFF2C2EAEFF0A0628950000000B00000000000000000000
          000C251A85F1586BD8FF3A50D3FF394ED2FF1D21A6FF0200197D02001A7E1F21
          A6FF394FD3FF394FD3FF4B5ED4FF261B84F10000001000000000000000000000
          000608061A734C4EBAFF657DE0FF4059D6FF4059D7FF1E23A7FF2428A8FF4059
          D7FF4059D7FF5A71DEFF4749B8FF08071C790000000900000000000000000000
          00010000000A09081C73575BC1FF748DE6FF4963DBFF4964DBFF4964DBFF4963
          DBFF6883E3FF5255C0FF0A081D780000000C0000000200000000000000000000
          0000000000010000000A0B0A1E755C62C7FF6683E5FF5673E2FF5673E2FF5673
          E2FF555BC6FF0B0A1F7A0000000D000000020000000000000000000000000000
          0000000000010000000907061B73494FBEFF7392EBFF6283E7FF6383E7FF6283
          E7FF373FB6FF05031A780000000C000000020000000000000000000000000000
          00010000000708081B6E545BC5FF85A1EFFF7797EDFF9CB6F4FF9DB7F5FF7897
          EEFF7696EDFF4049BCFF06051A730000000A0000000100000000000000000000
          00040A0A1C6B626BCFFF93AFF3FF83A1F1FFA6BFF7FF666CCAFF7D87DDFFAFC7
          F8FF83A3F2FF83A1F1FF4F57C4FF07071C710000000600000000000000000000
          00065153B6EFAFC6F6FF8EADF4FFABC4F8FF6E75D0FF0A091D6F0F0F2270868E
          E1FFB5CCF9FF8DACF4FFA1B8F4FF5152B6EF0000000900000000000000000000
          0003191A388695A0EAFFC0D3F9FF7780D7FF0B0B1E6B00000006000000070F10
          226C8B93E6FFC1D3F9FF949EE9FF191936870000000500000000000000000000
          00010000000418193682565ABCEC0C0D1F680000000500000001000000010000
          00051010226B565ABCEC19193583000000070000000100000000000000000000
          0000000000000000000200000004000000020000000100000000000000000000
          0001000000030000000500000004000000010000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000E0070000F00F
          0000F81F0000FC3F0000FE7F0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF
          0000}
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000001974455874536F6674776172650041646F626520496D616765526561
          647971C9653C0000000C744558745469746C650054726173683B649A356D0000
          024249444154785E75924F6BD44018C69FD9CC36E976975D28A52DDA562DB1C5
          2FE021C52FE04128C52A28BD7810912E5814113D78F0E4A907BD0852C4434FF5
          50B4071145DB83081E2C45BBBBAD8AF51F8B6CDBD5CD6EE69F99A181B0A40F09
          79923CEFF07BDF19AA94429BC8D9A96B6FFA7ABB3DC7B10128B45A0C3F7E5657
          E61FDD1D439B28122484F06AB5DDD9B907776E025053176EDC9652CE2041D475
          5D63CAE532C6CF14970921DED0E14184CFE2E973578A1A7060E8204252FD5FE3
          AE2CCCCF8EE9BA38013935397DFFD8E8B037E21E427F5F0F0AF91CD21D142CE0
          A8FFFD87ED9D3A46DD419437BE7961F61E80CB9A8EEA62002925E5C542EF01EC
          0629A4EB01489AC39104CD264775BB893FB526FC264177FF004AA5CD4B00A601
          C888C0924262F9C54B8D0E4A2DA42905491128A9C03807E7C2B4111BBA151118
          ADAF3ECF1F3F31BE3331711241AB85ADEFBF313A321C12F82855BEE2A87B04BE
          DFC0D2D22BBC7DBD5068DF05012050522293C982520A100BD95C0E969582440A
          99AE2C0801A410D0598D1F23302F4C2A820EDB41486E2663DBB62E306D394E67
          E83974265A2022507BDB2826CFCF98FE95A4900A86C40A6F2194FEAE7D442012
          0F92101C003197E01ACA583D40E3A24C5C541FA04882F3A8084CA3EF2DC6431F
          CF542A15E3955271021D94918D500D03E73C2193D402E7D50FAB6B3D9D8E6D82
          1B9B9FC1183733F8F8691D8D860FC1D9D6BE0B1025E79E3E59BCDA95CDA090CF
          E3D7970A1817085A0C6BEFDF210818A8957EBC2FC1B3C587D701DC8A9D0D2BC1
          33C4F41F3E8F1596C01C0CF00000000049454E44AE426082}
        FileName = 'Images\Actions\Trash_16x16.png'
        Keywords = 'Actions;Trash'
      end>
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 0
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 0
          end
          item
            Caption = '-'
          end
          item
            Action = acDelete
            Caption = '&Delete'
            ImageIndex = 4
          end>
        ActionBar = ActionToolBar1
      end>
    Images = cxImageList
    OnUpdate = ActionManager1Update
    Left = 568
    Top = 280
    StyleName = 'Platform Default'
    object acNew: TAction
      Caption = 'New'
      ImageIndex = 0
      OnExecute = acNewExecute
    end
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 1
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 2
      OnExecute = acCancelExecute
    end
    object acDelete: TAction
      Caption = 'Delete'
      Hint = 'Delete From IPList'
      ImageIndex = 4
      OnExecute = acDeleteExecute
    end
  end
  object datIPAddressList: TFDQuery
    Connection = dmAssets.conAssets
    SQL.Strings = (
      'SELECT *'
      'FROM IPAddressList'
      'WHERE ID = :ID')
    Left = 760
    Top = 279
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsIPAddressList: TDataSource
    DataSet = datIPAddressList
    Left = 760
    Top = 327
  end
  object qryDupIP: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @ID INT = :ID'
      'DECLARE @IPADDRESS VARCHAR(20) = :IPAddress'
      ''
      
        'SELECT CASE WHEN COUNT(ID) = 0 THEN 0 ELSE 1 END AS IPAddressFou' +
        'nd'
      'FROM IPAddressList '
      'WHERE (IPStart = @IPADDRESS OR IPEnd = @IPADDRESS) AND ID <> @ID')
    Left = 568
    Top = 370
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'IPADDRESS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryDupMAC: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @ID INT =  :ID'
      'DECLARE @MACADDRESS VARCHAR(20) = :MACAddress'
      ''
      
        'SELECT CASE WHEN COUNT(ID) = 0 THEN 0 ELSE 1 END AS MACAddressFo' +
        'und'
      'FROM IPAddressList '
      'WHERE (MACAddress = @MACADDRESS) AND ID <> @ID')
    Left = 640
    Top = 370
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MACADDRESS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryIPListInfo: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT A.ID'
      '      ,A.DescriptionID, D.Description'
      '      ,A.IPStart'
      '      ,A.IPEnd'
      '      ,A.ServiceCode'
      '      ,A.MACAddress'
      '      ,A.DNS'
      '      ,A.ServiceTag'
      '      ,A.SYSTEM'
      '      ,A.Switch'
      '      ,A.Port'
      '  FROM IPAddressList A'
      #9'INNER JOIN IPListDescription D ON D.ID = A.DescriptionID'
      '  WHERE A.IPStart = :IPAddress')
    Left = 664
    Top = 274
    ParamData = <
      item
        Name = 'IPADDRESS'
        DataType = ftString
        ParamType = ptInput
        Value = '10.10.0.6'
      end>
  end
  object dsIPListInfo: TDataSource
    DataSet = qryIPListInfo
    Left = 664
    Top = 322
  end
  object pmCheckStartIP: TPopupMenu
    Left = 128
    Top = 74
    object CheckIPAddress1: TMenuItem
      Caption = 'Check IP Address'
      OnClick = CheckIPAddress1Click
    end
  end
  object pmCheckEndIP: TPopupMenu
    Left = 256
    Top = 74
    object CheckIPAddress2: TMenuItem
      Caption = 'Check IP Address'
      OnClick = CheckIPAddress2Click
    end
  end
  object delIPList: TFDCommand
    Connection = dmAssets.conAssets
    CommandText.Strings = (
      'DELETE'
      'FROM IPAddressList'
      'WHERE ID = :ID')
    ParamData = <
      item
        Name = 'ID'
        ParamType = ptInput
      end>
    Left = 352
    Top = 290
  end
end
