object frmITCheckList: TfrmITCheckList
  Left = 0
  Top = 0
  Caption = 'IT Checklist'
  ClientHeight = 746
  ClientWidth = 1267
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 289
    Top = 41
    Height = 705
    ExplicitLeft = 208
    ExplicitTop = 152
    ExplicitHeight = 100
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 289
    Height = 705
    Align = alLeft
    Buttons = []
    Caption = 'Checklist'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdChecklist: TcxGrid
      Left = 1
      Top = 24
      Width = 281
      Height = 674
      Align = alClient
      Images = imageList16
      TabOrder = 0
      object tvChecklist: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        FindPanel.Behavior = fcbSearch
        FindPanel.DisplayMode = fpdmAlways
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsChecklist
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'ChecklistDescription'
            Column = tvChecklistChecklistDescription
          end>
        DataController.Summary.SummaryGroups = <>
        Images = imageList32
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = styOdd
        Styles.Header = styHeader
        object tvChecklistID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvChecklistChecklistDescription: TcxGridDBColumn
          Caption = 'Checklist'
          DataBinding.FieldName = 'ChecklistDescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 205
        end
        object tvChecklistPrint: TcxGridDBColumn
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Default = True
              ImageIndex = 0
              Kind = bkGlyph
            end>
          Properties.Images = imageList16
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvChecklistColumn1PropertiesButtonClick
          Width = 36
        end
      end
      object lvChecklist: TcxGridLevel
        GridView = tvChecklist
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 292
    Top = 41
    Width = 975
    Height = 705
    Align = alClient
    Buttons = []
    Caption = 'Items'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdItems: TcxGrid
      Left = 1
      Top = 24
      Width = 967
      Height = 674
      Align = alClient
      TabOrder = 0
      object tvItems: TcxGridDBTableView
        PopupMenu = PopupMenu1
        Navigator.Buttons.CustomButtons = <>
        FindPanel.Behavior = fcbSearch
        FindPanel.DisplayMode = fpdmAlways
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvItemsEditing
        DataController.DataSource = dsChecklistItems
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvItemsItemDescription
          end>
        DataController.Summary.SummaryGroups = <>
        EditForm.DefaultStretch = fsHorizontal
        Images = imageList32
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = styOdd
        Styles.Header = styHeader
        object tvItemsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvItemsChecklistID: TcxGridDBColumn
          Caption = 'Checklist ID'
          DataBinding.FieldName = 'ChecklistID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvItemsItemDescription: TcxGridDBColumn
          Caption = 'Item Description'
          DataBinding.FieldName = 'ItemDescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 292
        end
        object tvItemsInstructions: TcxGridDBColumn
          DataBinding.FieldName = 'Instructions'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          OnGetDisplayText = tvItemsInstructionsGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 431
        end
        object tvItemsRequired: TcxGridDBColumn
          DataBinding.FieldName = 'Required'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end
            item
              Description = 'Maybe'
            end>
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvItemsSortOrder: TcxGridDBColumn
          Caption = 'Sort Order'
          DataBinding.FieldName = 'SortOrder'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 67
        end
        object tvItemsGetDocs: TcxGridDBColumn
          Caption = 'Get Doc'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Get Doc'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvItemsGetDocsPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvItems: TcxGridLevel
        GridView = tvItems
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1267
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 192
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clMenuBar
      GradientEndColor = clLime
      Images = imageList32
      ParentColor = False
      TabOrder = 0
      Transparent = False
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
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrint: TToolButton
        Left = 94
        Top = 0
        Caption = 'Print Checklist'
        ImageIndex = 2
        OnClick = btnPrintClick
      end
    end
  end
  object datChecklist: TFDQuery
    BeforeDelete = datChecklistBeforeDelete
    AfterScroll = datChecklistAfterScroll
    Connection = dmHelpDesk.conITAssets
    SQL.Strings = (
      'SELECT *'
      'FROM Checklist')
    Left = 392
    Top = 200
  end
  object dsChecklist: TDataSource
    DataSet = datChecklist
    Left = 392
    Top = 248
  end
  object datChecklistItems: TFDQuery
    OnNewRecord = datChecklistItemsNewRecord
    Connection = dmHelpDesk.conITAssets
    SQL.Strings = (
      'SELECT *'
      'FROM ChecklistItem'
      'WHERE ChecklistID = :ChecklistID')
    Left = 456
    Top = 216
    ParamData = <
      item
        Name = 'CHECKLISTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsChecklistItems: TDataSource
    DataSet = datChecklistItems
    Left = 456
    Top = 264
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 121
    Top = 192
    PixelsPerInch = 96
    object styHeader: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
  object OpenDialog1: TOpenDialog
    Left = 121
    Top = 240
  end
  object imageList32: TcxImageList
    SourceDPI = 96
    Height = 32
    Width = 32
    FormatVersion = 1
    DesignInfo = 21496169
    ImageInfo = <
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
          F400000015744558745469746C6500436865636B3B4D61726B3B5469636B0B00
          C7240000061249444154785EB5977D8C945715C67F77BED9016469619765172A
          6B10B410B45B8C80690B3129316D2CD062253168D29A96A409698D41636CEC87
          9AB424B4D834454D459BC6DA58AC465AB595046DAC103E6AC5A604975DBA0BB3
          DD7567D9DD997766DE7B8E66F7E6BD937D6762F8833B99C99D33F3CEF39CE739
          F7CC790D8D97E1EA2D8D01FDF4CD3BF8DAC6570C60AE80C0957DC7038BDB2BF5
          80CF1EBEEDE6543AF94363B8F1FFD357D0C69FC5833E6A458F97276A7B766F7D
          EDCF38222947C2FC0FFCC55B56DDD3B670DE32FC520F58FFDEBF7868B4213945
          50075228F6F61C79E7F95F005D8E00298794C0D0969F9DA5B7F8B2C3AA87543C
          AEFA38E03167C475C6B50A0BF39F0268031280710A78A9423B8188AD87437D46
          3E169188C79A13502AB6888AB7BE5E01A30AA216AB210EC5538829E2761A271A
          C1AAC6485BA92151DC1388605442ACC40938B56259AACEB446A3FD7B670779FB
          D8FBDC71FB67989DCFA128D6D6506DA68028969AB3209E65DC7F45BD2A91E497
          C7CABCFAFB93B4CFBD89554B3ECB2BAFFE9C3BB7AE25954A104A0D895B80892C
          881450B4098178DCD7C8B9DE21DEF8E305B66DFA3E9F5CFE69128CF1E6533F62
          607084CEC5F3B05A43AC80C3AC57002B424DAA533E7910E292D7C755220BCE9C
          19E0E4DF2DBBEE3AC8D2AE0E5A72551E7EE601767E690B73E70704E165AA6185
          D04AC31A3013930113C125825A895432E3FD55418DCB1E0368E4B738158E1FEF
          E3FD7FA6B96FFB335CD7B9885CA6CA9E7D3BD878F3725A3E32CE44659CD0D618
          3305CAA56AC31A20AC5942A9305A2A9049CD62563A8F3149140571591B505130
          0A6A1084BF1C3D47A1BF955D77EFA773511BE954856FEEDDCEDAB59DCCBDA6CC
          78A548502D51B50199E41CC2501A17A1288808224A509D9C7AA65359B0694E9F
          BA484F4F178964C27BAFCAA9931F70A97F3EF76FDFCFE28E05B464933CFDC2B7
          E8E84AD3BE14862706A68055C118B02A8868630BC40AA21651EFD16469923F1C
          EE23231FE3FCF977F9FCE625B4CCCA0186FEBE51CEBCA33CB0632F1D8B169034
          098EBDFB3BFE7DF12DBEB8650D85B15E57B806350AE28EB9D558119AE818AAA0
          AED2C50A47DEB840DBEC757CF90B8F72F6FC090E1DFA36EB37B5128696A3478A
          DCB3E5277475740050AD0DF1DCCB0F73E75D37303CD9EF0B15010198FE7D2B8D
          2DC00AA87805828AE53FC3015FDF791F8BDBAF61FEBC9B9895DDC70B8777530D
          27B9FBD67DACEC5E893190CB181E7FEE41D6AFEFA6A4838808BE2302380212FA
          3ED0C8022B12B5CA39F93CDBB76E64FFAF76F1C4EEDF90CBB5B2EA1337F0D5EC
          01FA2EFE839EEBD7914C25499804478FBFC878F51CED4B9771B95489352DB745
          C422962635306541384D40A12C25F22DA36CBA6505DF7D76078FEC7A894C3ACF
          8AEE155CD7D94D3A9346145446F8D96F7FC0B66D3D8C4D0EB8BC71804A74729D
          05629B5960155541C5F7F4F1A0C89C56C3EA35D7F2D8819D7CEFFE9718D3042D
          C92CAA4A369DE2F9438FB37A75176586A6008CE2FB06A0E25B99B5365E84DE02
          C5BA1A50C02808CA587984F9ED0BE82C2579E2E0BD3CF8951F333A6101280C9F
          E6F4B93F71DBED6B280683DE7355C4DBE06731B5CDFF0B4404F1E734FA4B5503
          C55281AEEE0EDE2B1738F0EB6F70EFD6BD54AA214F1EFA0E9FDB703DC5E012A2
          DE6B50F7309112A86245B0A136AB01B0E26AC00F21EE3D0C8F7FC0CA554B3871
          EC14BF7CFD113A172E87D408B97929268210C029A7E8CCF9607AEB12ACAF018C
          AF8150B0E2FA00EA3D745D4C55192AF6D1D3F351FEFAD6EBBCF6B7836CDE7C23
          E3E5012F733DB8CB3E8AA8417C238A1F432BEA1410D7F7751A1C10F153D140B1
          970D1B3E4E3EBB96DE0FFF855A05884D417E247311F51637ED03AAD64964D07A
          F9660CA5FD2367BDBCF8E515F0591BA7022E11A700B179400442910850519F09
          78406340FCB029DE7C50E329A91FC91D19D709052F932760C3D01646862EB7B5
          5EDB0E0A8280A827A312C92CAAD316894631AF96A0EA6AC8E0F7C0E848155B93
          0260EB2D10A03A3C58DE7DE2ED817D46130B1405666413A96120360D1BC0C744
          C1CCBCCE005687870BC1434000D8FA8E94043240D6ED1357702F68AEE0DE3004
          024F008D2C70C1AA277555963AC525C6B031E8D5BF45FF2F78E87AD17B7EBBE5
          0000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
          F400000023744558745469746C650043616E63656C3B53746F703B457869743B
          426172733B526962626F6E3B4C9696B2000009AA49444154785E8D96097054D7
          9946CF7DBD6869ADAD1648AC025B8AC35694C106EC84C910E2B552C626768D17
          927126953126D86106B298941D3B4E4219882B95C2E5D8659C541687C5186C27
          98D8C090106C30036637C8C6420809099044AB97F7FADD25AF6EF54B75854A25
          57F5EBEB5BAA7AE7FB37BD165D2B9E020460E5CA63C00840DB0BA3BFFBB8E01F
          1F3A9E586E0C06A30D020255F633068CD14198E25DD3B6FAA744D186E6871610
          3A305C79A2C996102A4AE34AABD0F2E40F0D60C3EF395E2483556D306830868F
          57BD0440545B57DAC229C50B1180C785100710FB962D995253563E2FE2389F17
          980A4730C56883D2EA089ABC2BFD1D17B3D9CD739E7BE130A063CD13B435D27D
          D4A035C69AB181560A6BC028EBE8CAAC1BC68759460E7D67E99D8978FCE9584D
          756BA2ED2ACAC78EC089C5890F6B000C5EEFC5A9DAF3C87774CDAA3AD1BEFCF8
          D225ED97F3F92767AD797E23A0622326E942D7618D36802D3F4A692C474985D1
          BAA4C286D8B03601383B163DD432B2AEEE378991CD33EA6E9846D9F006E4E020
          EAF265D4904FA6F323301AA722018E43D55523A9BB6E326EEFA5D6F23FEDFDF5
          A1C58B1E3D70AEFBCB0F6E7AED747CD4140918AF63BFB11590B2D802A5213400
          C49AAEB159BFF7E8E27F4F5627D6A566CFAC4FB4B550E83E47F683330060DB66
          15B4467A0356FDBEF3D650A4A696E6DBFE8DC4C933D74D7BE7CF7BB6DCFB1F0F
          DCF1CAEFB6037E59CB74BCF6778D94AA68404A821B08417CE4440BDFFDF0C239
          C9DA9A379ABE38371E118ADCD143608A6C0CA258CA709AB193AD8350A034FE85
          3E0AE7CF53317A0CA3EFB9BD5EADFFFDE64D5F9A3FEFAE8DAF5A135A29A38B06
          C489258F32FE9B0F523676AA2DFBE6FF5CD0DA3A7CF8EED1F36F6D3099016450
          EED2F10C81188A6A570BAC81623B95C2DE038DD62711A966DA7FB5A57F5F67E7
          E716BFFDF64940EEB9F73E7DC32BBF255AB89C06290907AEA5BA766DEAC6E90D
          7AE042001FF8BBD5B4E0A2DA08E1816A9BBD3514A8D1D2DEBDA01231AFC08839
          B392535ECFBD08CC057400B72938856C9EB2ABA6DBEC777DEDAB775734266755
          D49653B8D887F16510BE0D7730CDBEF56FF187956B39F8C6FF21F36EF837A4EB
          72F0CD3FF1FAAA5FB267C31F71D343185FA17D89917ED08E6E2A130E95C31B66
          BC72CB6D7703514060B74029C2EC134EF489E4B409E43B3B402A8C1000F83997
          FD01544D9A49E382A50CFE7E3DFB376FE7DADB3E0BC6F0FE9BBB709BAE66C4D3
          4BC8ECDCCABB9B7670FDED3752561643DB762872A73E64C48CC9F4779C5B0EBC
          0A48C08810BEE1E65BE7B64D6CDB3A6AF654BCDE1E848563F5E05B7BF0DAA691
          BAEB7E9A5235F852717CF50AE2E74E5903B9003EFCBFBEC1F0C65A9C489413CF
          FD0C3ED8CDB573A75938520722291F398A8F769FE0E0F153772C7EFFDD6D801F
          05009C84706E8E2562648E7C40A4B61E1171084B933E7F91D9CFFE377911A3BE
          B60A84C159F65D8EAEFC315269863DB888A6A624A9861A6B68F6D247D93C770B
          F805B432D8E194926C7B3B895435754EE426603B209D22C38918737D141FB7E3
          1332C70E2107FA318502DAF71976750BA75F584373633560D01A1A1AEB98B8EC
          31C62E5C4273006FA8AFB66B99288B7078D533345D3D06E54BB45F406632B83D
          3D76AEE2514D0C311D8800FCAD0228FD29BC1CD22F8067C89CFC9068A28A6843
          8AB6191338B6F3001FACF81153BFF318195701D010649C0C02C000D5017CFF53
          DF277DF400533E772D7E4F376A68085570ED7A8220EA7B08655A8B0644388D42
          6A5D433E87F61438B6F7F84369FCCC106E572757B58EE1E4FB7BD8F7E4F7B9E6
          5BCB01A7F41D82569AF77EFC14E9FD7B98785D1BD96347304A85AB6A0D0442D4
          CBA095AA0EB9610584F25500CBDA61C1080402843562F73ADB711AE3BAF4F70F
          71E14286C692CC35964376286FFB9E3DD381830583213460CDF8D92C526ACB2C
          6D014AC9B497F71A1C5DFCC7220442601504672FE429B44DA7E6FE8731029431
          166EF106C061F423DFE6D4CA1FF0F1F1BD8C1B596D096883C15805819BF19052
          0E855C073080710BEA9497F7D15A61DF904AA203D552D2D3EFE15F731DD50F2C
          64585392645D0263347595116A2B6318FB7C4D32594DEBFF2EC74C9C41674F06
          2D354A29B4AFB0AA35D94C81BC941F87850B2BA0B385C2FE4C363A2B562940FA
          48276C8320EFC3E4FF5946D644B17008E0B1600D7F64E193826DE8CFF800D427
          6B98F9F813ECBAF3566BDE846F4E6D6CC3D3699F21AF700050941AE875F3EFD4
          A5A38B6BE2805416AE1D70105426AA70B7BF4ECB82AF9175253515514EAC5E41
          FF5F76D9FE1E133061E963A4733E5515713E59BB96EA9A4A942C20B4C1983060
          60C0A5CF7377961A30805A7EEAC8AEB59F9E763A1D33E3AB2B44F125031A8761
          C3CAE97C6D0300E3EF9CCFB155CF7369CF2E4635558380AEDD3B396E0C931E5A
          48FBCB1BE8D8B88E31236BF12EF4DACC2DD97118E8CF3230A43A56F77EB21390
          80717E71CDB47090FDEE7C7E45DFA0414A85B2FD0F5449DCBEF334A712F4BCB1
          8977EEBD9BF4FBBB696AA820DBDD4DEE5C37231A135CDEBB9BADF3EFA27BCB46
          468F08E07D7D685F15E748E37B92AE8B8AB36E6E15E002B2F832D2E136F9DFEB
          38BE61CDF8C95FAFECD7D31BAA852D3F8E00A9C805B0D4B01491541299CB920F
          C0DA1800B2E77A48A5523407215D975C4F8F5D6761849D01AD0D3DFD3E035973
          68F5C5331B008F70089552EC9833DDCCD9B15F01DEFFA707160B5DFB878828D4
          D7C4238888C0FE488FA1B3DD200CE28A6FE5866C770F082C102300835D55A519
          C848BA07C5E0DE5CFA112017660F209E1B3B91D66601C017DE3B1A05CA97348E
          BDB9B5BCF295E15585586D854324E2E0005A08AB06AC6A4A8F097F833156A52F
          83AC15E70622FE312FF7959786CE6F05B2805C59DF62960D7410B5BBEAC9F061
          B60ACF5E38F3F6A2E4E8FB0B7EC58BAE57A8ADAB8078DCC1118E3541291C1366
          5C1461E7C79392FE0C9CCF88F4875E66E1CBD9BE6D61F69B278D33273BC3AFE5
          5A53F02518C22381FC9AFEB36FCDAB4ADD34D3AFF9F9E5BC999A2CF7A98C1B9C
          88433C0810441C0703282DC1807D9654643DB8948D30503087F714D20BB7B983
          C78B701F40157C947100103F69BC9AF1F52E1A8363605EFBB9B0B911A00CA85C
          5C33E29EE648FC5B15113326115354C634424059545BB02705DA0872BE20E339
          E42567BB7461E5F3D9DE0D40B674EAD78F6B366068EF8BB13C7B16B1AA613C2D
          355944883530FF93DEF0E600D1A2918AFB2A1BAF1F1589DD5249E4330EA23C26
          68C340C1E853DAE0668CFA4B00DEB6CEBDB40FC8978015C0BA318D619DF9E852
          5960A00BF14CFDB87068AC2208BF72F3ED7467A99108102B8948D120802E865F
          12AA18FC3031CA70E5C11AE05F3BA2449DA28601604A421715ABFFE4FC153983
          B3D2BAD003AD0000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
          F40000000C744558745469746C65005072696E743BC83632EA0000060E494441
          54785EA5575D885655177EF63967DEF9719A19474B25132C8B4253340AEBD31C
          6FA22ECAFA2C2F0A2A90BAC8E0B32E02454292309A1B2914FAA5FAAE0215ED2A
          A48B52502B27C902514C4AC2149CE6CF99F7ECFF662DF739FBBC338C32B45F16
          FBBCFBACB39F673D6B9DF5EE5778EF511D42089E0024FFFFEAE43789487A00A0
          F4F23EDCF6FC2987033C2F476F7235D61CDEF8F4038F00D0E435112FC3D423F1
          1E3DCF3EBE14FF667CB2EFC4C301C7C4D51B136005AC7130E3A6ADE77062EC31
          C24ABCE142A08832CB048C62DC946E4C83009BD0C6C23AC0398702CA5614F425
          8B08EA4B221E894B417B503000307D02DAC27B22C1092E01194408A002CA9785
          22E42380D479286510A39F660A9431701EB01CB60F51062270013F824E54C50A
          571048A64C8110626A05A481731ED64559F9D3081C5411D55A60BF3401A45255
          05C4F8F0D753403428A00D835BEB0248008D05588245E048D0A6099434054E1A
          1E7561F65502822D4AD504A04549CDE0C63A5E74938B0E40883EBEFFC5353F27
          39059811FA800260825972CA0AE0B7777DB960DEFC85BD499A3E74B2EFE8BC2C
          4D906B4D05185210A078765172462B6A44444504F8592935FEB775D739E53C96
          2C79E09256F90FA7FA8E6CF974F7F6F3442A23F077DEDFBF78E1ED771CBE7FE9
          6D9D7366B5E3E8B1EFB072CDA3F8B5EF34AC454841D1E97CB80E33A222824994
          3A700AB4D6B877E51A7CFFED213CFFE47D73FFBA32F24447477B4FEB8C8EC776
          BFFB7A1FE7A6AB7BCE5BF72DB9B573F6CC36B4B664503287CCC748BE52010672
          00A7A290BF943E10E49548D4596E64BC5F2EEB68AE659879532BFEB37C61C7E5
          CBFD6F02788609382FD6D69A520C8DD4D1DED60C994B68A970FEF471BCF4CA31
          DE3144DC303C1AAA718ACE082C5BB108B22E916529864773348DCF495A5B0DA0
          C629D0D677E4B96686843238308081FE2B58D9B3B652A395DD85C06436C14F54
          FDC063A0BF1F4383039C26671C7265A08D6BA3E0B908294FCA58A469C28D4778
          87F3674E23A3DB2241ADB9B944C9B20C69C68F4594CA30C6C01A53DE564A722A
          ACD19C3A6D1D943665836205B46646686AF2ECB46CF19D3871F22CB2A65A0CB4
          6CBFF1BBE0B28B5D398AC5BE10A1414955C78A65F7502DB129E3A075242094B6
          30E3A633CB15FFC273EB70E2A79DA88F198E5888099D34961BE2989416EEA25A
          4B24C260E30BEBB9204B2C6523015A90E39666AC04E6CC9D8B8FF7ECC07B7BBE
          C0A95FCEA2FFEF01C0314678DD62C40DFDB1580BBD607677D778E47763F3AB2F
          A2B3AB93D24CF23396368659730AE80B31CBB2849C98694BDB0C6CDBB2096992
          909AD31C9188751435171EAF694D249840AC01564019A444403928BE09D46514
          55548B7D8A122C1510D552684C9854960B90300B0584739E19266982BAD2CC10
          55A0384F7F343E4B386CCEFB58032453AE2D92D420CF0DA4B131E2881CC98809
          D106867E821F8212A8DCCF35EF0FEF7CAC0147795296F35D57865F93DD1F1CC4
          D9737FDE30F2C9E9996C772D9A8F4D2FAF2347C2E1343BEFA2028E9B033722D4
          254B84EEEE0E2C5FBA18BB766CC087C7FBD1DE928640A85780BB9A711E170715
          45C692F26F86A319181ED1E8FDEF02BCBAE5337475B66234B462C221730EA502
          CCC6180B651202E782DCF0D42AEC3DF02388A8B216D288B2B01CCF1E57256D14
          081138EF4514F9C3EBAD2D2D58BFEE418C49CD7EFC96595B1C747D0250973443
          63B9E64621B56532172E0FD2CC9129EDB8854AE383919FC7685E9C9A598140C6
          C3B385C0ACC3854B833C33B8F1A8E70ACE99E1E23C90FFF1DB2FAF8DD5EBBD02
          C92C78C038032973B4B6B5C107023273C50184A264F9A58E6B0CD8609ED51B1A
          18C6A71F1D44ADB90D2211EC6BAD19B872F1CC3600578940FDD0FEDEFD00BE06
          500BC7325A6FDDBC7DEFCF14A1A4E8875579D47200A474C8397CC20F469F4010
          81C8CDB7CCC281CF37AF0230128E62FC387D27CBC2E25522523917A6005AB4E1
          1CE38D35F318189573A1AD9C4C7DE517C9230E1FD202E0F780618940304B4604
          7C5C2C0693704AE547B6EEDCB7BAE10F072AC064AE7218291DCB53228C564703
          F868C068E078BD7FC744AE2958FC399C304FBD560AA601E4D3FD77EC2BF95211
          609209DC78B818F9E4F10F4824A6D94EC853CD0000000049454E44AE426082}
      end>
  end
  object MainMenu1: TMainMenu
    Images = imageList32
    Left = 121
    Top = 296
    object File1: TMenuItem
      Caption = 'File'
      object Print1: TMenuItem
        Caption = '&Print'
        ImageIndex = 1
        OnClick = Print1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object ReSequenceSort1: TMenuItem
        Caption = 'Re-Sequence Sort'
        OnClick = ReSequenceSort1Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object Exit1: TMenuItem
        Caption = 'E&xit'
        OnClick = Exit1Click
      end
    end
  end
  object qryChecklistPrint: TFDQuery
    Connection = dmHelpDesk.conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT CL.*'
      #9',CLI.*'
      'FROM Checklist CL'
      #9'INNER JOIN ChecklistItem CLI ON CLI.ChecklistID = CL.ID'
      'WHERE CL.ID = :ChecklistID'
      
        'ORDER BY CL.ChecklistDescription, CLI.SortOrder, CLI.ItemDescrip' +
        'tion')
    Left = 553
    Top = 200
    ParamData = <
      item
        Name = 'CHECKLISTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end>
  end
  object frxCheckList: TfrxReport
    Version = '2023.3.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 44155.507205081000000000
    ReportOptions.LastChange = 44721.394783819440000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 721
    Top = 240
    Datasets = <
      item
        DataSet = frxDBCheckListPrint
        DataSetName = 'frxDBCheckListPrint'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 279.400000000000000000
      PaperHeight = 215.900000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 154.960730000000000000
        Top = 18.897650000000000000
        Width = 980.410082000000000000
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 122.165430000000000000
          Width = 975.118740000000000000
          Height = 34.015770000000000000
          Frame.Typ = []
        end
        object frxDBCheckListPrintChecklistDescription: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 7.559060000000000000
          Top = 3.779530000000000000
          Width = 687.874460000000000000
          Height = 64.252010000000000000
          DataField = 'ChecklistDescription'
          DataSet = frxDBCheckListPrint
          DataSetName = 'frxDBCheckListPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBCheckListPrint."ChecklistDescription"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 778.583180000000000000
          Top = 18.897650000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Date')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 737.008350000000000000
          Top = 45.354360000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Request By')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 812.598950000000000000
          Top = 34.015770000000000000
          Width = 136.063080000000000000
          Color = clBlack
          Frame.Typ = []
          Diagonal = True
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 812.598950000000000000
          Top = 60.472480000000000000
          Width = 136.063080000000000000
          Color = clBlack
          Frame.Typ = []
          Diagonal = True
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 132.063080000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Done')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 41.149660000000000000
          Top = 132.063080000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Work to do')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 371.055350000000000000
          Top = 124.944960000000000000
          Width = 37.795270710000000000
          Height = 26.456710000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'IT'
            'Initials')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 132.063080000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Comments')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 928.528140000000000000
          Top = 124.944960000000000000
          Width = 49.133860710000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Sign-Off'
            'Initials')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 737.008350000000000000
          Top = 71.811070000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Assigned To')
          ParentFont = False
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 812.598950000000000000
          Top = 86.929190000000000000
          Width = 136.063080000000000000
          Color = clBlack
          Frame.Typ = []
          Diagonal = True
        end
        object Line12: TfrxLineView
          AllowVectorExport = True
          Left = 36.811070000000000000
          Top = 121.944960000000000000
          Height = 34.015752910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line13: TfrxLineView
          AllowVectorExport = True
          Left = 370.275820000000000000
          Top = 121.944960000000000000
          Height = 34.015752910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line14: TfrxLineView
          AllowVectorExport = True
          Left = 410.527830000000000000
          Top = 122.724490000000000000
          Height = 34.015752910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line15: TfrxLineView
          AllowVectorExport = True
          Left = 927.969080000000000000
          Top = 122.165430000000000000
          Height = 34.015752910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 27.212598425196900000
        Top = 234.330860000000000000
        Width = 980.410082000000000000
        DataSet = frxDBCheckListPrint
        DataSetName = 'frxDBCheckListPrint'
        RowCount = 0
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Width = 975.118740000000000000
          Height = 26.456710000000000000
          Frame.Typ = []
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = 11.559060000000000000
          Top = 5.779530000000000000
          Width = 13.228346460000000000
          Height = 13.228346460000000000
          Frame.Typ = []
        end
        object frxDBCheckListPrintItemDescription: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 41.149660000000000000
          Top = -0.220470000000000000
          Width = 325.039580000000000000
          Height = 24.566929130000000000
          DataSet = frxDBCheckListPrint
          DataSetName = 'frxDBCheckListPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clBlack
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = [fsBold]
          Highlight.Condition = '<frxDBCheckListPrint."Required"> = True'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBCheckListPrint."ItemDescription"]')
          ParentFont = False
        end
        object Line8: TfrxLineView
          AllowVectorExport = True
          Left = 36.811070000000000000
          Top = 0.440940000000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line9: TfrxLineView
          AllowVectorExport = True
          Left = 370.275820000000000000
          Top = 0.220470000000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 410.527830000000000000
          Top = 0.220470000000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = 927.969080000000000000
          Top = 0.220470000000000000
          Height = 26.456692913385800000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 321.260050000000000000
        Width = 980.410082000000000000
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 797.480830000000000000
          Top = 9.220470000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Page')
          ParentFont = False
        end
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 831.496600000000000000
          Top = 9.559060000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PAGE#] of [TOTALPAGES#]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBCheckListPrint: TfrxDBDataset
    UserName = 'frxDBCheckListPrint'
    CloseDataSource = False
    DataSet = qryChecklistPrint
    BCDToCurrency = False
    DataSetOptions = []
    Left = 721
    Top = 288
  end
  object frxPDFExport1: TfrxPDFExport
    FileName = 'ChecklistV4.pdf'
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    CreationTime = 44721.394199606480000000
    DataOnly = False
    EmbedFontsIfProtected = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = False
    HTMLTags = True
    Quality = 95
    Transparency = False
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    Creator = 'FastReport'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    Left = 720
    Top = 336
  end
  object PopupMenu1: TPopupMenu
    Left = 116
    Top = 352
    object ClearInstructions1: TMenuItem
      Caption = 'Clear Instructions'
      OnClick = ClearInstructions1Click
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object ResequenceSort2: TMenuItem
      Caption = 'Re-sequence Sort'
    end
  end
  object cmdReSequenceSort: TFDCommand
    CommandText.Strings = (
      'DECLARE @ID INT = :CheckListID;'
      ''
      'WITH tmpSortOrder (ID, NewSortOrder) AS'
      
        #9'(SELECT ID ,(ROW_NUMBER() OVER(PARTITION BY ChecklistID ORDER B' +
        'Y SortOrder) * 10) AS NewSortOrder'
      #9' FROM ChecklistItem'
      #9' WHERE ChecklistID = @ID)'
      ''
      'UPDATE ChecklistItem SET SortOrder = TCLI.NewSortOrder'
      'FROM ChecklistItem CLI'
      #9'INNER JOIN tmpSortOrder TCLI ON TCLI.ID = CLI.ID')
    ParamData = <
      item
        Name = 'CHECKLISTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    Left = 556
    Top = 248
  end
  object alDB: TActionList
    Images = imageList32
    OnUpdate = alDBUpdate
    Left = 528
    Top = 336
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
  end
  object imageList16: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 24707432
    ImageInfo = <
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000000C744558745469746C65005072696E743BC83632EA00000267494441
          54785E7D93CB6B135114C6BF99C434A60F05698B1B5716752582E84AAD2822B6
          88B8101F50B45441210BEBC285150591A250A326462AA218F20FB810178A482C
          AD165AD0958216051F68D1966426F3B82FCFDCCC0C71512F7C73EE3DDCEF77EE
          DC87A19442D40C6AB74A332F4CD3EC05745E7FA33982F1CAF0E0D65D34E69127
          897F9B49EA3D7374A376AA901041F2E5D9ED0012A4A5019C0B28092C5A5E58D9
          808244476B0B38135111C4005AB55E7D587D191712928C147579052308908272
          5C03D2E4610064A0C0648E8E5776DF2EBF7D33385CB0BF7C7E0F2915494288C0
          28C0833E69EEE33B1C3E35FA67ECE1CCF4C5DCD33D0012C9E0B33CD3513EB477
          6DD744E54930D4D5852008240CD55807A3B1EB3AB0EC1A8EF4ADDF547A2C4B00
          D66880E0AAAB7B550675CB42329186904A5754A119000125015C38561DAB3B33
          604C75462B303D5F5042229D4AE0E78FEF3878EC4274046150210C686F4BE8B9
          9EC7D00460700832347000378B252C2C542145E0931AA1A4D23BBC72453B4E0F
          1D87C3380138026F03E032D409D2B3A107C5FC95C6A1C8F0084D8A8D0C744602
          B6CB41459B003E47CDE1A8D7194E666FE07FED5EFE2C7C9102F385E60600C3F7
          04AA1643D576B0BFBF0FD981CD284CCDEBCD6402641038BFA31BC5F22C7E2FDA
          A03F81CF1A0013009BFFF5753277E719EE8E3F070FCFDD63244E002E29070DE3
          D4B976BD8C91CB0FF0E9C3E46B10C708EF762BA985D43632F6722E7B628BDE79
          4087F846161E4DE3EAB99DEB0054490EC94E2AA54490085FA3655BD6ABDCFDA9
          6DF1B6A9F8ADC2756B1300BE91C75EEA31F9B94BFDFB00A44866EC44FCB23D92
          DB6CF80BF54A6944F3A08E160000000049454E44AE426082}
      end>
  end
end
