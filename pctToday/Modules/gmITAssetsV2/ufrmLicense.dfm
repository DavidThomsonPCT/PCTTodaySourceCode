object frmLicense: TfrmLicense
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'License'
  ClientHeight = 702
  ClientWidth = 738
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  DesignSize = (
    738
    702)
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 26
    Width = 738
    Height = 676
    Align = alClient
    Buttons = []
    Caption = 'License'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    DesignSize = (
      732
      670)
    object Label1: TLabel
      Left = 79
      Top = 32
      Width = 45
      Height = 13
      Alignment = taRightJustify
      Caption = 'Company'
    end
    object Label2: TLabel
      Left = 87
      Top = 59
      Width = 37
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product'
    end
    object Label3: TLabel
      Left = 66
      Top = 194
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Key'
    end
    object Label9: TLabel
      Left = 96
      Top = 248
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Notes'
    end
    object Label5: TLabel
      Left = 54
      Top = 86
      Width = 70
      Height = 13
      Alignment = taRightJustify
      Caption = 'Purchase Date'
    end
    object Label6: TLabel
      Left = 273
      Top = 86
      Width = 19
      Height = 13
      Alignment = taRightJustify
      Caption = 'Age'
    end
    object Label7: TLabel
      Left = 71
      Top = 140
      Width = 53
      Height = 13
      Alignment = taRightJustify
      Caption = 'Purchase $'
    end
    object Label11: TLabel
      Left = 65
      Top = 167
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Purchase By'
    end
    object Label8: TLabel
      Left = 41
      Top = 113
      Width = 83
      Height = 13
      Caption = 'Term (In Months)'
    end
    object Label10: TLabel
      Left = 81
      Top = 221
      Width = 43
      Height = 13
      Alignment = taRightJustify
      Caption = 'Web Site'
    end
    object Label13: TLabel
      Left = 251
      Top = 113
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'Renewal'
    end
    object edtProductKey: TcxDBTextEdit
      Left = 130
      Top = 191
      DataBinding.DataField = 'ProductKey'
      DataBinding.DataSource = dsLicense
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 492
    end
    object edtNotes: TcxDBMemo
      Left = 130
      Top = 245
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsLicense
      TabOrder = 9
      Height = 116
      Width = 492
    end
    object GroupBox1: TGroupBox
      Left = 450
      Top = 18
      Width = 262
      Height = 81
      Anchors = [akTop, akRight]
      Caption = 'Asset'
      TabOrder = 11
      object Label4: TLabel
        Left = 15
        Top = 50
        Width = 58
        Height = 13
        Caption = 'Assigned To'
        WordWrap = True
      end
      object btnAssetID: TButton
        Left = 6
        Top = 19
        Width = 67
        Height = 25
        Caption = 'Assigned ID'
        TabOrder = 0
        OnClick = btnAssetIDClick
      end
      object edtAssetID: TcxDBTextEdit
        Left = 79
        Top = 21
        DataBinding.DataField = 'AssetID'
        DataBinding.DataSource = dsLicense
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 125
      end
      object edtAssetUser: TcxDBLookupComboBox
        Left = 79
        Top = 48
        DataBinding.DataField = 'EmployeeID'
        DataBinding.DataSource = dsEmployeeAssets
        Properties.Alignment.Horz = taCenter
        Properties.DropDownWidth = 200
        Properties.KeyFieldNames = 'EmployeeID'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmAssets.dsActiveEmployees
        TabOrder = 2
        Width = 154
      end
      object btnClearUserAsset: TButton
        Left = 233
        Top = 47
        Width = 22
        Height = 23
        Hint = 'Unassign Asset'
        ImageIndex = 2
        Images = cxImageList
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnClick = btnClearUserAssetClick
      end
    end
    object edtPurchaseDate: TcxDBDateEdit
      Left = 130
      Top = 83
      DataBinding.DataField = 'PurchaseDate'
      DataBinding.DataSource = dsLicense
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 2
      Width = 110
    end
    object edtAge: TcxTextEdit
      Left = 298
      Top = 83
      TabStop = False
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 110
    end
    object edtPurchasePrice: TcxDBCurrencyEdit
      Left = 130
      Top = 137
      DataBinding.DataField = 'PurchasePrice'
      DataBinding.DataSource = dsLicense
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 110
    end
    object edtPurchaseBy: TcxDBLookupComboBox
      Left = 130
      Top = 164
      DataBinding.DataField = 'PurchaseBy'
      DataBinding.DataSource = dsLicense
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'UserID'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmAssets.dsActiveUsers
      TabOrder = 6
      Width = 181
    end
    object edtCompany: TcxDBLookupComboBox
      Left = 130
      Top = 29
      DataBinding.DataField = 'Company'
      DataBinding.DataSource = dsLicense
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'Company'
      Properties.ListColumns = <
        item
          FieldName = 'Company'
        end>
      Properties.ListSource = dsCompany
      TabOrder = 0
      Width = 200
    end
    object edtProduct: TcxDBLookupComboBox
      Left = 130
      Top = 56
      DataBinding.DataField = 'Product'
      DataBinding.DataSource = dsLicense
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'Product'
      Properties.ListColumns = <
        item
          FieldName = 'Product'
        end>
      Properties.ListSource = dsProduct
      TabOrder = 1
      Width = 200
    end
    object edtPurchaseTerm: TcxDBCurrencyEdit
      Left = 130
      Top = 110
      DataBinding.DataField = 'PurchaseTerm'
      DataBinding.DataSource = dsLicense
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 4
      Width = 110
    end
    object edtWebSite: TcxDBHyperLinkEdit
      Left = 130
      Top = 218
      DataBinding.DataField = 'WebSite'
      DataBinding.DataSource = dsLicense
      Properties.Alignment.Horz = taCenter
      Properties.UsePrefix = upNever
      TabOrder = 8
      Width = 492
    end
    object pnlLicenseDocs: TJvCaptionPanel
      Left = 41
      Top = 377
      Width = 637
      Height = 264
      Buttons = []
      Caption = 'License Documents'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 10
      object Label12: TLabel
        Left = 9
        Top = 30
        Width = 180
        Height = 13
        Caption = 'Add License Documents (Drag'#39'n'#39'Drop)'
      end
      object btnLicenseDocs: TButton
        Left = 410
        Top = 26
        Width = 169
        Height = 25
        Caption = 'Create License Docs Folder'
        TabOrder = 0
        OnClick = btnLicenseDocsClick
      end
      object cxShellListView1: TcxShellListView
        Left = 1
        Top = 62
        Width = 632
        Height = 190
        DragDropSettings.DefaultDropEffect = deCopy
        Enabled = False
        Root.BrowseFolder = bfCustomPath
        Root.CustomPath = '\\PCT-FS1\IT$\!Applications\ITAssets\WarrantyDocs'
        TabOrder = 1
        ViewStyle = vsReport
        Visible = False
      end
      object pnlDummyListView: TPanel
        Left = 1
        Top = 63
        Width = 632
        Height = 190
        Color = clWhite
        ParentBackground = False
        TabOrder = 2
      end
    end
    object edtRenewal: TcxDateEdit
      Left = 298
      Top = 110
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 110
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 738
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
  object edtStatus: TcxDBLookupComboBox
    Left = 570
    Top = 3
    Anchors = [akTop, akRight]
    DataBinding.DataField = 'LicenseStatusID'
    DataBinding.DataSource = dsLicense
    Properties.Alignment.Horz = taCenter
    Properties.KeyFieldNames = 'ID'
    Properties.ListColumns = <
      item
        FieldName = 'Description'
      end>
    Properties.ListOptions.ShowHeader = False
    Properties.ListSource = dmAssets.dsLicenseStatus
    TabOrder = 2
    Width = 145
  end
  object cxImageList: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 20971576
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
          end>
        ActionBar = ActionToolBar1
      end>
    Images = cxImageList
    OnUpdate = ActionManager1Update
    Left = 552
    Top = 328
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
  end
  object datLicense: TFDQuery
    AfterOpen = datLicenseAfterOpen
    AfterPost = datLicenseAfterOpen
    OnNewRecord = datLicenseNewRecord
    Connection = dmAssets.conAssets
    SQL.Strings = (
      'SELECT *'
      'FROM Licenses'
      'WHERE ID = :ID')
    Left = 208
    Top = 295
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsLicense: TDataSource
    DataSet = datLicense
    Left = 280
    Top = 295
  end
  object datEmployeeAssets: TFDQuery
    AfterOpen = datEmployeeAssetsAfterOpen
    BeforePost = datEmployeeAssetsBeforePost
    AfterPost = datEmployeeAssetsAfterOpen
    OnNewRecord = datEmployeeAssetsNewRecord
    Connection = dmAssets.conAssets
    SQL.Strings = (
      'SELECT *'
      'FROM EmployeeAssets'
      'WHERE AssetID = :AssetID')
    Left = 368
    Top = 288
    ParamData = <
      item
        Name = 'ASSETID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsEmployeeAssets: TDataSource
    DataSet = datEmployeeAssets
    Left = 448
    Top = 288
  end
  object qryCompany: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT Company '
      'FROM Licenses '
      'ORDER BY Company')
    Left = 376
    Top = 146
  end
  object dsCompany: TDataSource
    DataSet = qryCompany
    Left = 408
    Top = 146
  end
  object qryProduct: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT Product '
      'FROM Licenses'
      'ORDER BY Product')
    Left = 520
    Top = 138
  end
  object dsProduct: TDataSource
    DataSet = qryProduct
    Left = 552
    Top = 138
  end
  object qryLicenseDocsPath: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Value '
      'FROM SystemValues'
      'WHERE [Key] = '#39'LicenseDocsPath'#39)
    Left = 184
    Top = 522
  end
end
