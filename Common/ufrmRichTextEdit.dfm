object frmRichTextEdit: TfrmRichTextEdit
  Left = 0
  Top = 0
  Caption = 'Application Form'
  ClientHeight = 797
  ClientWidth = 999
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  TextHeight = 15
  object dxRibbon1: TdxRibbon
    Left = 0
    Top = 0
    Width = 999
    Height = 132
    BarManager = dxBarManager1
    Style = rsOffice365
    ColorSchemeAccent = rcsaBlue
    ColorSchemeName = 'Colorful'
    SupportNonClientDrawing = True
    Contexts = <>
    CaptionAreaSearchToolbar.Toolbar = CaptionAreaToolbar
    TabOrder = 0
    TabStop = False
    object dxRibbonTabFile: TdxRibbonTab
      Caption = 'File'
      Groups = <
        item
          Caption = 'Common'
          ToolbarName = 'dxBarCommon'
        end
        item
          Caption = 'Print'
          ToolbarName = 'dxBarPrint'
        end>
      Index = 0
    end
    object dxRibbonTabHome: TdxRibbonTab
      Active = True
      Caption = 'Home'
      Groups = <
        item
          Caption = 'Clipboard'
          ToolbarName = 'dxBarClipboard'
        end
        item
          Caption = 'Font'
          ToolbarName = 'dxBarFont'
        end
        item
          Caption = 'Paragraph'
          ToolbarName = 'dxBarParagraph'
        end
        item
          Caption = 'Styles'
          ToolbarName = 'dxBarStyles'
        end
        item
          Caption = 'Editing'
          ToolbarName = 'dxBarEditing'
        end>
      Index = 1
    end
    object dxRibbonTabInsert: TdxRibbonTab
      Caption = 'Insert'
      Groups = <
        item
          Caption = 'Pages'
          ToolbarName = 'dxBarPages'
        end
        item
          Caption = 'Tables'
          ToolbarName = 'dxBarTables'
        end
        item
          Caption = 'Illustrations'
          ToolbarName = 'dxBarIllustrations'
        end
        item
          Caption = 'Links'
          ToolbarName = 'dxBarLinks'
        end
        item
          Caption = 'Header & Footer'
          ToolbarName = 'dxBarHeaderFooter'
        end
        item
          Caption = 'Text'
          ToolbarName = 'dxBarText'
        end
        item
          Caption = 'Symbols'
          ToolbarName = 'dxBarSymbols'
        end>
      Index = 2
    end
    object dxRibbonTabPageLayout: TdxRibbonTab
      Caption = 'Page Layout'
      Groups = <
        item
          Caption = 'Page Setup'
          ToolbarName = 'dxBarPageSetup'
        end
        item
          Caption = 'Background'
          ToolbarName = 'dxBarBackground'
        end>
      Index = 3
    end
    object dxRibbonTabReferences: TdxRibbonTab
      Caption = 'References'
      Groups = <
        item
          Caption = 'Table of Contents'
          ToolbarName = 'dxBarTableOfContents'
        end
        item
          Caption = 'Captions'
          ToolbarName = 'dxBarCaptions'
        end>
      Index = 4
    end
    object dxRibbonTabMailMerge: TdxRibbonTab
      Caption = 'Mail Merge'
      Groups = <
        item
          Caption = 'Mail Merge'
          ToolbarName = 'dxBarMailMerge'
        end>
      Index = 5
    end
    object dxRibbonTabReview: TdxRibbonTab
      Caption = 'Review'
      Groups = <
        item
          Caption = 'Proofing'
          ToolbarName = 'dxBarProofing'
        end
        item
          Caption = 'Protect'
          ToolbarName = 'dxBarProtect'
        end>
      Index = 6
    end
    object dxRibbonTabView: TdxRibbonTab
      Caption = 'View'
      Groups = <
        item
          Caption = 'Document Views'
          ToolbarName = 'dxBarDocumentViews'
        end
        item
          Caption = 'Show'
          ToolbarName = 'dxBarShow'
        end
        item
          Caption = 'Zoom'
          ToolbarName = 'dxBarZoom'
        end>
      Index = 7
    end
    object dxRibbonTabHeaderFooterDesign: TdxRibbonTab
      Caption = 'Header & Footer Design'
      Groups = <
        item
          Caption = 'Navigation'
          ToolbarName = 'dxBarNavigation'
        end
        item
          Caption = 'Options'
          ToolbarName = 'dxBarOptions'
        end
        item
          Caption = 'Close'
          ToolbarName = 'dxBarClose'
        end>
      Index = 8
    end
    object dxRibbonTabTableLayout: TdxRibbonTab
      Caption = 'Table Layout'
      Groups = <
        item
          Caption = 'Table'
          ToolbarName = 'dxBarTable'
        end
        item
          Caption = 'Row & Columns'
          ToolbarName = 'dxBarRowColumns'
        end
        item
          Caption = 'Merge'
          ToolbarName = 'dxBarMerge'
        end
        item
          Caption = 'Cell Size'
          ToolbarName = 'dxBarCellSize'
        end
        item
          Caption = 'Alignment'
          ToolbarName = 'dxBarAlignment'
        end>
      Index = 9
    end
    object dxRibbonTabTableDesign: TdxRibbonTab
      Caption = 'Table Design'
      Groups = <
        item
          Caption = 'Table Styles'
          ToolbarName = 'dxBarTableStyles'
        end>
      Index = 10
    end
    object dxRibbonTabFormat: TdxRibbonTab
      Caption = 'Format'
      Groups = <
        item
          Caption = 'Shape Styles'
          ToolbarName = 'dxBarShapeStyles'
        end
        item
          Caption = 'Arrange'
          ToolbarName = 'dxBarArrange'
        end>
      Index = 11
    end
  end
  object dxRibbonStatusBar1: TdxRibbonStatusBar
    Left = 0
    Top = 774
    Width = 999
    Height = 23
    Color = clBtnFace
    Panels = <>
    Ribbon = dxRibbon1
  end
  object dxLayoutControl1: TdxLayoutControl
    Left = 0
    Top = 132
    Width = 999
    Height = 642
    Align = alClient
    TabOrder = 2
    RoundedMode = bTrue
    object dxRichEditControl1: TdxRichEditControl
      Left = 13
      Top = 13
      Width = 973
      Height = 616
      BorderStyle = cxcbsNone
      TabOrder = 0
    end
    object dxLayoutControl1Group_Root: TdxLayoutGroup
      AlignHorz = ahClient
      AlignVert = avClient
      Hidden = True
      ShowBorder = False
      Index = -1
    end
    object dxLayoutItem1: TdxLayoutItem
      Parent = dxLayoutControl1Group_Root
      AlignHorz = ahClient
      AlignVert = avClient
      CaptionOptions.Text = 'dxRichEditControl1'
      CaptionOptions.Visible = False
      Control = dxRichEditControl1
      ControlOptions.AutoColor = True
      ControlOptions.OriginalHeight = 264
      ControlOptions.OriginalWidth = 999
      Index = 0
    end
  end
  object dxBarManager1: TdxBarManager
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Categories.Strings = (
      'Default'
      'File | Common'
      'Home | Clipboard'
      'Home | Font'
      'Home | Paragraph'
      'Home | Styles'
      'Home | Editing'
      'Insert | Pages'
      'Insert | Tables'
      'Insert | Illustrations'
      'Insert | Links'
      'Insert | Header & Footer'
      'Insert | Text'
      'Insert | Symbols'
      'Page Layout | Page Setup'
      'Page Layout | Background'
      'References | Table of Contents'
      'References | Captions'
      'Mail Merge | Mail Merge'
      'Review | Proofing'
      'Review | Protect'
      'View | Document Views'
      'View | Show'
      'View | Zoom'
      'Header & Footer Design | Navigation'
      'Header & Footer Design | Options'
      'Header & Footer Design | Close'
      'Table Layout | Table'
      'Table Layout | Row & Columns'
      'Table Layout | Merge'
      'Table Layout | Cell Size'
      'Table Layout | Alignment'
      'Table Design | Table Styles'
      'Format | Shape Styles'
      'Format | Arrange'
      'File | Print')
    Categories.ItemsVisibles = (
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2)
    Categories.Visibles = (
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True)
    ImageOptions.Images = cxImageList1
    PopupMenuLinks = <>
    UseSystemFont = True
    Left = 560
    Top = 152
    PixelsPerInch = 96
    object dxBarCommon: TdxBar
      Caption = 'Common'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
        6176652220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F3230
        30302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E
        77332E6F72672F313939392F786C696E6B2220783D223070782220793D223070
        78220D0A092076696577426F783D2230203020333220333222207374796C653D
        22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
        3B2220786D6C3A73706163653D227072657365727665223E0D0A3C7374796C65
        20747970653D22746578742F637373223E0D0A092E426C61636B7B66696C6C3A
        233732373237323B7D0D0A3C2F7374796C653E0D0A3C7061746820636C617373
        3D22426C61636B2220643D224D32372C34682D3376313048385634483543342E
        342C342C342C342E342C342C3576323263302C302E362C302E342C312C312C31
        68323263302E362C302C312D302E342C312D3156354332382C342E342C32372E
        362C342C32372C347A204D32342C32344838762D360D0A096831365632347A20
        4D31302C34763868313056344831307A204D31342C3130682D32563668325631
        307A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonNew'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonOpen'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonSave'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonSaveAs'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarClipboard: TdxBar
      Caption = 'Clipboard'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
        617374652220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F32
        3030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F777777
        2E77332E6F72672F313939392F786C696E6B2220783D223070782220793D2230
        7078220D0A092076696577426F783D2230203020333220333222207374796C65
        3D22656E61626C652D6261636B67726F756E643A6E6577203020302033322033
        323B2220786D6C3A73706163653D227072657365727665223E0D0A3C7374796C
        6520747970653D22746578742F637373223E0D0A092E426C61636B7B66696C6C
        3A233732373237323B7D0D0A092E59656C6C6F777B66696C6C3A234646423131
        353B7D0D0A3C2F7374796C653E0D0A3C7061746820636C6173733D2259656C6C
        6F772220643D224D31322C323476344835632D302E362C302D312D302E342D31
        2D31563363302D302E362C302E342D312C312D3168337632324831327A204D32
        352C32682D337638683456322E384332362C322E342C32352E362C322C32352C
        327A222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32
        392C3132483135632D302E362C302D312C302E342D312C3176313663302C302E
        362C302E342C312C312C3168313463302E362C302C312D302E342C312D315631
        334333302C31322E342C32392E362C31322C32392C31327A204D32382C323848
        31365631340D0A096831325632387A204D32362C3230682D38762D3268385632
        307A204D32362C3234682D38762D3268385632347A222F3E0D0A3C7061746820
        636C6173733D22426C61636B2220643D224D31382C32563163302D302E362D30
        2E342D312D312D31682D34632D302E362C302D312C302E342D312C317631682D
        32763363302C302E362C302E342C312C312C31683863302E362C302C312D302E
        342C312D3156324831387A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonPaste'
        end
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonCut'
        end
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonCopy'
        end
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonSelectAll'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarFont: TdxBar
      Caption = 'Font'
      CaptionButtons = <>
      DockedLeft = 141
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032322E312E302C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
        6F6E745F436F6C6F722220786D6C6E733D22687474703A2F2F7777772E77332E
        6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
        2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
        20793D22307078220D0A092076696577426F783D223020302033322033322220
        7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
        2033322033323B2220786D6C3A73706163653D227072657365727665223E0D0A
        3C7374796C6520747970653D22746578742F637373223E0D0A092E426C61636B
        7B66696C6C3A233732373237323B7D0D0A092E7374307B66696C6C3A6E6F6E65
        3B7D0D0A092E7374317B6F7061636974793A302E32353B7D0D0A3C2F7374796C
        653E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32342C32
        32682D332E316C2D312E352D342E36682D362E374C31312E312C323248386C36
        2E342D313868332E324C32342C32327A204D31382E362C31356C2D322E342D37
        2E32632D302E312D302E322D302E312D302E362D302E322D312E316C302C300D
        0A09632D302E312C302E352D302E322C302E392D302E322C312E314C31332E33
        2C31354831382E367A222F3E0D0A3C726563742069643D22496E64696361746F
        722220793D2232342220636C6173733D22737430222077696474683D22333222
        206865696768743D2238222F3E0D0A3C6720636C6173733D22737431223E0D0A
        093C7061746820636C6173733D22426C61636B2220643D224D302C3234563332
        68333256323448307A204D33302C33304832762D346832385633307A222F3E0D
        0A3C2F673E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          UserDefine = [udWidth]
          UserWidth = 120
          ViewLevels = [ivlControlOnly]
          Visible = True
          ItemName = 'cxBarEditItemFont'
        end
        item
          Position = ipContinuesRow
          UserDefine = [udWidth]
          UserWidth = 40
          ViewLevels = [ivlControlOnly]
          Visible = True
          ItemName = 'cxBarEditItemFontSize'
        end
        item
          ButtonGroup = bgpStart
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonGrowFont'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonShrinkFont'
        end
        item
          ButtonGroup = bgpStart
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarSubItem1'
        end
        item
          ButtonGroup = bgpStart
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonBold'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonItalic'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonUnderline'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonDoubleUnderline'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonStrikethrough'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonDoubleStrikethrough'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonSubscript'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonSuperscript'
        end
        item
          ButtonGroup = bgpStart
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxRibbonColorGalleryItemTextHighlightColor'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxRibbonColorGalleryItemFontColor'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarParagraph: TdxBar
      Caption = 'Paragraph'
      CaptionButtons = <>
      DockedLeft = 432
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
        6C69676E5F43656E7465722220786D6C6E733D22687474703A2F2F7777772E77
        332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474
        703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070
        78220D0A0920793D22307078222076696577426F783D22302030203332203332
        22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
        20302033322033323B2220786D6C3A73706163653D227072657365727665223E
        0D0A3C7374796C6520747970653D22746578742F637373223E0D0A092E426C61
        636B7B66696C6C3A233732373237323B7D0D0A3C2F7374796C653E0D0A3C7061
        74682069643D22416C69676E5F43656E7465725F315F2220636C6173733D2242
        6C61636B2220643D224D32382C384834563668323456387A204D32342C313048
        3876326831365631307A204D32382C3134483476326832345631347A204D3238
        2C3232483476326832345632327A204D32342C3138483876326831360D0A0956
        31387A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          ButtonGroup = bgpStart
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonBullets'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonNumbering'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonMultiLevelList'
        end
        item
          ButtonGroup = bgpStart
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonDecreaseIndent'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonIncreaseIndent'
        end
        item
          ButtonGroup = bgpStart
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonShowHide'
        end
        item
          ButtonGroup = bgpStart
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonAlignTextLeft'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonCenter'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonAlignTextRight'
        end
        item
          ButtonGroup = bgpMember
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonJustify'
        end
        item
          ButtonGroup = bgpStart
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarSubItem2'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarStyles: TdxBar
      Caption = 'Styles'
      CaptionButtons = <>
      DockedLeft = 604
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032332E302E312C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
        617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
        2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
        77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
        22307078220D0A092076696577426F783D223020302033322033322220737479
        6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
        2033323B2220786D6C3A73706163653D227072657365727665223E0D0A3C7374
        796C6520747970653D22746578742F637373223E0D0A092E5265647B66696C6C
        3A234431314331433B7D0D0A092E426C61636B7B66696C6C3A23373237323732
        3B7D0D0A092E426C75657B66696C6C3A233131373744373B7D0D0A092E59656C
        6C6F777B66696C6C3A234646423131353B7D0D0A3C2F7374796C653E0D0A3C70
        61746820636C6173733D22426C75652220643D224D372E36362C313868372E37
        346C302E32332D302E32336C302C306C322E35352D322E35354C31332E35352C
        3248392E374C322C323468332E38354C372E36362C31387A204D31312E36332C
        362E31326C322E392C382E383848382E37310D0A0943382E37312C31352C3131
        2E34392C362E36372C31312E36332C362E31327A222F3E0D0A3C706174682063
        6C6173733D2259656C6C6F772220643D224D31342E36312C32322E333163332E
        30382C332E30382C302C302C332E30382C332E30384331362E31352C33302C31
        312E36322C33302C382C33304331312E34362C32362E35342C31312E37372C32
        322E33312C31342E36312C32322E33317A222F3E0D0A3C7061746820636C6173
        733D225265642220643D224D32392E37372C31322E39326C2D322E36392D322E
        3639632D302E33312D302E33312D302E37372D302E33312D312E30382C306C2D
        372E35342C372E35346C332E37372C332E37374C32392E37372C31340D0A0943
        33302E30372C31332E37372C33302E30372C31332E32332C32392E37372C3132
        2E39327A222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D22
        4D31372E33382C31382E38356C2D312E34362C312E3436632D302E33312C302E
        33312D302E33312C302E37372C302C312E30386C322E36392C322E363963302E
        33312C302E33312C302E37372C302E33312C312E30382C306C312E34362D312E
        34360D0A094C31372E33382C31382E38357A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxRibbonGalleryItemQuickStyles'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarEditing: TdxBar
      Caption = 'Editing'
      CaptionButtons = <>
      DockedLeft = 726
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
        696E642220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F3230
        30302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E
        77332E6F72672F313939392F786C696E6B2220783D223070782220793D223070
        78220D0A092076696577426F783D2230203020333220333222207374796C653D
        22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
        3B2220786D6C3A73706163653D227072657365727665223E0D0A3C7374796C65
        20747970653D22746578742F637373223E0D0A092E426C61636B7B66696C6C3A
        233732373237323B7D0D0A3C2F7374796C653E0D0A3C7061746820636C617373
        3D22426C61636B2220643D224D32392E352C31392E374C32392E352C31392E37
        4C32392E352C31392E374332392E352C31392E372C32392E352C31392E372C32
        392E352C31392E374C32332E382C366C302C30632D302E342D312E322D312E35
        2D322D322E382D320D0A09632D312E372C302D332C312E332D332C337633682D
        34563763302D312E372D312E332D332D332D3343392E372C342C382E362C342E
        392C382E322C366C302C304C322E352C31392E3763302C302C302C302C302C30
        6C302C30683043322E322C32302E342C322C32312E322C322C32320D0A096330
        2C332E332C322E372C362C362C3673362D322E372C362D36762D346834763463
        302C332E332C322E372C362C362C3673362D322E372C362D364333302C32312E
        322C32392E382C32302E342C32392E352C31392E377A204D382C3236632D322E
        322C302D342D312E382D342D3473312E382D342C342D340D0A0973342C312E38
        2C342C345331302E322C32362C382C32367A204D32342C3236632D322E322C30
        2D342D312E382D342D3473312E382D342C342D3473342C312E382C342C345332
        362E322C32362C32342C32367A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonFind'
        end
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonReplace'
        end
        item
          ViewLevels = [ivlLargeControlOnly, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarLargeButtonUndo'
        end
        item
          ViewLevels = [ivlLargeControlOnly, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarLargeButtonRedo'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarPages: TdxBar
      Caption = 'Pages'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E312E302C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
        617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
        2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
        77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
        22307078220D0A092076696577426F783D223020302033322033322220737479
        6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
        2033323B2220786D6C3A73706163653D227072657365727665223E0D0A3C7374
        796C6520747970653D22746578742F637373223E0D0A092E59656C6C6F777B66
        696C6C3A234646423131353B7D0D0A092E5265647B66696C6C3A234431314331
        433B7D0D0A092E426C61636B7B66696C6C3A233732373237323B7D0D0A092E42
        6C75657B66696C6C3A233131373744373B7D0D0A092E57686974657B66696C6C
        3A234646464646463B7D0D0A092E477265656E7B66696C6C3A23303339433233
        3B7D0D0A092E7374307B6F7061636974793A302E37353B7D0D0A092E7374317B
        6F7061636974793A302E353B7D0D0A092E7374327B6F7061636974793A302E32
        353B7D0D0A092E7374337B66696C6C3A234646423131353B7D0D0A3C2F737479
        6C653E0D0A3C672069643D2254657874426F78223E0D0A093C7061746820636C
        6173733D22426C61636B2220643D224D32332E332C31352E34632D302E352D30
        2E342D312E312D302E372D312E382D302E3863302E362D302E322C312E312D30
        2E352C312E352D302E3963302E342D302E342C302E362D302E392C302E362D31
        2E340D0A090963302D302E372D302E332D312E332D302E392D312E37632D302E
        362D302E342D312E352D302E362D322E382D302E3648313676392E3956323068
        3463312E322C302C322E322D302E322C322E392D302E384332332E372C31382E
        362C32342C31382C32342C31370D0A09094332342C31362E342C32332E382C31
        352E392C32332E332C31352E347A204D31382E342C31312E3768302E3963312E
        312C302C312E372C302E342C312E372C312E3163302C302E342D302E312C302E
        372D302E342C302E394332302E342C31332E392C32302C31342C31392E352C31
        34682D312E315631312E377A0D0A0909204D32312C31372E38632D302E332C30
        2E322D302E382C302E342D312E332C302E34682D312E33762D322E3668312E33
        63302E352C302C302E392C302E312C312E332C302E3363302E332C302E322C30
        2E352C302E362C302E352C302E394332312E352C31372E332C32312E342C3137
        2E362C32312C31372E387A0D0A0909204D392E342C31304C362E312C32306832
        2E326C302E362D322E3368332E326C302E362C322E334831356C2D332E322D31
        3048392E347A204D392E342C31366C312D332E3363302E312D302E332C302E31
        2D302E362C302E312D302E3968302E3163302C302E332C302E312C302E362C30
        2E312C302E396C312C332E330D0A090948392E347A204D32372C30483343322E
        352C302C322C302E352C322C3176323863302C302E352C302E352C312C312C31
        68323463302E352C302C312D302E352C312D3156314332382C302E352C32372E
        352C302C32372C307A204D32362C3238483456326832325632387A222F3E0D0A
        3C2F673E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonPage'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarTables: TdxBar
      Caption = 'Tables'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E312E302C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
        617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
        2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
        77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
        22307078220D0A092076696577426F783D223020302033322033322220737479
        6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
        2033323B2220786D6C3A73706163653D227072657365727665223E0D0A3C7374
        796C6520747970653D22746578742F637373223E0D0A092E59656C6C6F777B66
        696C6C3A234646423131353B7D0D0A092E5265647B66696C6C3A234431314331
        433B7D0D0A092E426C61636B7B66696C6C3A233732373237323B7D0D0A092E42
        6C75657B66696C6C3A233131373744373B7D0D0A092E57686974657B66696C6C
        3A234646464646463B7D0D0A092E477265656E7B66696C6C3A23303339433233
        3B7D0D0A092E7374307B6F7061636974793A302E37353B7D0D0A092E7374317B
        6F7061636974793A302E353B7D0D0A092E7374327B6F7061636974793A302E32
        353B7D0D0A092E7374337B66696C6C3A234646423131353B7D0D0A3C2F737479
        6C653E0D0A3C673E0D0A3C2F673E0D0A3C672069643D2247726964223E0D0A09
        3C6720636C6173733D22737431223E0D0A09093C7061746820636C6173733D22
        426C61636B2220643D224D32322C313268387636682D385631327A204D31322C
        313276366838762D364831327A204D31302C3138762D36483276364831307A20
        4D32322C32366838762D36682D385632367A204D31322C323076366838762D36
        4831327A204D31302C3236762D3648320D0A09090976364831307A222F3E0D0A
        093C2F673E0D0A093C7265637420783D22322220793D22342220636C6173733D
        22426C7565222077696474683D22323822206865696768743D2236222F3E0D0A
        3C2F673E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonTable'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarIllustrations: TdxBar
      Caption = 'Illustrations'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032342E312E332C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
        617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
        2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
        77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
        22307078220D0A092076696577426F783D223020302033322033322220737479
        6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
        2033323B2220786D6C3A73706163653D227072657365727665223E0D0A3C7374
        796C6520747970653D22746578742F637373223E0D0A092E426C61636B7B6669
        6C6C3A233733373337343B7D0D0A092E59656C6C6F777B66696C6C3A23464342
        3031423B7D0D0A092E477265656E7B66696C6C3A233132394334393B7D0D0A09
        2E426C75657B66696C6C3A233338374342373B7D0D0A092E5265647B66696C6C
        3A234430323132373B7D0D0A092E57686974657B66696C6C3A23464646464646
        3B7D0D0A092E7374307B6F7061636974793A302E353B7D0D0A092E7374317B6F
        7061636974793A302E37353B7D0D0A092E7374327B6F7061636974793A302E32
        353B7D0D0A092E7374337B646973706C61793A6E6F6E653B66696C6C3A233733
        373337343B7D0D0A3C2F7374796C653E0D0A3C7061746820636C6173733D2242
        6C75652220643D224D31382C31302E34563363302D302E352D302E352D312D31
        2D31483343322E352C322C322C322E352C322C3376313463302C302E352C302E
        352C312C312C3168372E344331312E352C31342E332C31342E332C31312E352C
        31382C31302E347A222F3E0D0A3C636972636C6520636C6173733D2247726565
        6E222063783D223231222063793D2232312220723D2239222F3E0D0A3C2F7376
        673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonInlinePicture'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonPicture'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarLinks: TdxBar
      Caption = 'Links'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2248
        797065726C696E6B5F315F2220786D6C6E733D22687474703A2F2F7777772E77
        332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474
        703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070
        78220D0A0920793D22307078222076696577426F783D22302030203332203332
        22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
        20302033322033323B2220786D6C3A73706163653D227072657365727665223E
        0D0A3C7374796C6520747970653D22746578742F637373223E0D0A092E426C61
        636B7B66696C6C3A233732373237323B7D0D0A3C2F7374796C653E0D0A3C7061
        74682069643D2248797065726C696E6B2220636C6173733D22426C61636B2220
        643D224D31362E382C313863312E332C312E392C312E312C342E362D302E362C
        362E336C2D342E322C342E32632D322C322D352E312C322D372E312C306C2D31
        2E342D312E34632D322D322D322D352E312C302D372E310D0A096C342E322D34
        2E3263312E372D312E372C342E332D312E392C362E332D302E366C2D312E352C
        312E35632D312E312D302E352D322E352D302E332D332E342C302E366C2D342E
        322C342E32632D312E322C312E322D312E322C332E312C302C342E326C312E34
        2C312E340D0A0963312E322C312E322C332E312C312E322C342E322C306C342E
        322D342E3263302E392D302E392C312E312D322E332C302E362D332E344C3136
        2E382C31387A204D32382E352C342E396C2D312E342D312E34632D322D322D35
        2E312D322D372E312C306C2D342E322C342E320D0A09632D312E372C312E372D
        312E392C342E332D302E362C362E336C312E352D312E35632D302E352D312E31
        2D302E332D322E352C302E362D332E346C342E322D342E3263312E322D312E32
        2C332E312D312E322C342E322C306C312E342C312E3463312E322C312E322C31
        2E322C332E312C302C342E326C2D342E322C342E320D0A09632D302E392C302E
        392D322E332C312E312D332E342C302E364C31382C31362E3863312E392C312E
        332C342E362C312E312C362E332D302E366C342E322D342E324333302E352C31
        302C33302E352C362E382C32382E352C342E397A204D32312E372C31312E3763
        302E342D302E342C302E342D312C302D312E346C302C300D0A09632D302E342D
        302E342D312D302E342D312E342C306C2D31302C3130632D302E342C302E342D
        302E342C312C302C312E346C302C3063302E342C302E342C312C302E342C312E
        342C304C32312E372C31312E377A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonBookmark'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonHyperlink'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarHeaderFooter: TdxBar
      Caption = 'Header & Footer'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032332E302E312C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
        617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
        2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
        77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
        22307078220D0A092076696577426F783D223020302033322033322220737479
        6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
        2033323B2220786D6C3A73706163653D227072657365727665223E0D0A3C7374
        796C6520747970653D22746578742F637373223E0D0A092E426C61636B7B6669
        6C6C3A233733373337343B7D0D0A092E5265647B66696C6C3A23443032303237
        3B7D0D0A092E426C75657B66696C6C3A233335373542423B7D0D0A092E59656C
        6C6F777B66696C6C3A234643423031423B7D0D0A092E57686974657B66696C6C
        3A234646464646463B7D0D0A092E477265656E7B66696C6C3A23313539433439
        3B7D0D0A092E7374307B6F7061636974793A302E37353B7D0D0A092E7374317B
        6F7061636974793A302E353B7D0D0A3C2F7374796C653E0D0A3C706174682063
        6C6173733D22426C61636B2220643D224D32372C32483543342E352C322C342C
        322E352C342C3376323663302C302E352C302E352C312C312C3168323263302E
        352C302C312D302E352C312D3156334332382C322E352C32372E352C322C3237
        2C327A204D32362C3238483656346832305632387A222F3E0D0A3C7265637420
        783D22382220793D22362220636C6173733D22526564222077696474683D2231
        3622206865696768743D2236222F3E0D0A3C7265637420783D22382220793D22
        32302220636C6173733D22477265656E222077696474683D2231362220686569
        6768743D2236222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonHeader'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonFooter'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonPageNumber'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonPageCount'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarText: TdxBar
      Caption = 'Text'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
        6F6E742220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F3230
        30302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E
        77332E6F72672F313939392F786C696E6B2220783D223070782220793D223070
        78220D0A092076696577426F783D2230203020333220333222207374796C653D
        22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
        3B2220786D6C3A73706163653D227072657365727665223E0D0A3C7374796C65
        20747970653D22746578742F637373223E0D0A092E426C75657B66696C6C3A23
        3131373744373B7D0D0A3C2F7374796C653E0D0A3C7061746820636C6173733D
        22426C75652220643D224D32312E372C32384832364C31372E332C34682D302E
        34682D332E39682D302E344C342C323868342E336C322E322D3668392E314C32
        312E372C32387A204D31312E392C31384C31352C392E346C332E312C382E3648
        31312E397A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonTextBox'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarSymbols: TdxBar
      Caption = 'Symbols'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
        796D626F6C2220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F
        323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777
        772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D22
        307078220D0A092076696577426F783D2230203020333220333222207374796C
        653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
        33323B2220786D6C3A73706163653D227072657365727665223E0D0A3C737479
        6C6520747970653D22746578742F637373223E0D0A092E426C75657B66696C6C
        3A233131373744373B7D0D0A3C2F7374796C653E0D0A3C7061746820636C6173
        733D22426C75652220643D224D32382C313463302D362E362D352E342D31322D
        31322D313243392E342C322C342C372E342C342C313463302C322E392C322E33
        2C362E372C342E382C31304834763468382E32483134762D34762D302E31632D
        322E342D322E362D362D372D362D392E390D0A0963302D342E342C332E362D38
        2C382D3863342E342C302C382C332E362C382C3863302C332D332E362C372E34
        2D362C392E39563234763468312E38483238762D34682D342E384332352E372C
        32302E372C32382C31362E392C32382C31347A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonSymbol'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarPageSetup: TdxBar
      Caption = 'Page Setup'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C7376672069643D224C617965725F342220646174612D6E616D653D224C6179
        657220342220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F32
        3030302F737667222076696577426F783D22302030203332203332223E3C6465
        66733E3C7374796C653E2E426C61636B7B66696C6C3A233732373237323B7D2E
        426C75657B66696C6C3A233131373764373B7D3C2F7374796C653E3C2F646566
        733E3C7061746820636C6173733D22426C61636B2220643D224D32362C345632
        38483656344832366D312D32483541312C312C302C302C302C342C3356323961
        312C312C302C302C302C312C3148323761312C312C302C302C302C312D315633
        61312C312C302C302C302D312D315A222F3E3C7265637420636C6173733D2242
        6C75652220783D2231302220793D2234222077696474683D2232222068656967
        68743D223234222F3E3C7265637420636C6173733D22426C75652220783D2236
        2220793D2238222077696474683D22323022206865696768743D2232222F3E3C
        2F7376673E}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxRibbonMarginsGalleryItemMargins'
        end
        item
          ViewLevels = [ivlLargeControlOnly, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarSubItem3'
        end
        item
          Visible = True
          ItemName = 'dxRibbonGalleryItemSize'
        end
        item
          ViewLevels = [ivlLargeControlOnly, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarSubItem4'
        end
        item
          ViewLevels = [ivlLargeControlOnly, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarSubItem5'
        end
        item
          ViewLevels = [ivlLargeControlOnly, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarSubItem6'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarBackground: TdxBar
      Caption = 'Background'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
        696C6C5F4261636B67726F756E642220786D6C6E733D22687474703A2F2F7777
        772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
        687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
        22307078220D0A0920793D22307078222076696577426F783D22302030203332
        20333222207374796C653D22656E61626C652D6261636B67726F756E643A6E65
        77203020302033322033323B2220786D6C3A73706163653D2270726573657276
        65223E0D0A3C7374796C6520747970653D22746578742F637373223E0D0A092E
        426C61636B7B66696C6C3A233732373237323B7D0D0A092E426C75657B66696C
        6C3A233131373744373B7D0D0A3C2F7374796C653E0D0A3C7061746820636C61
        73733D22426C61636B2220643D224D31392C30483743362E342C302C362C302E
        342C362C3176352E366C322D325632683130763563302C302E362C302E342C31
        2C312C3168357631344838762D312E31632D302E372D302E312D312E342D302E
        352D312E392D314C362C31392E385632330D0A0963302C302E362C302E342C31
        2C312C3168313863302E362C302C312D302E342C312D3156374C31392C307A22
        2F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D31302E38
        2C31392E32632D312E312C312E312D322E392C312E312D342C306C2D342D3463
        2D312E312D312E312D312E312D322E392C302D344C382C366C382C384C31302E
        382C31392E327A222F3E0D0A3C7061746820636C6173733D22426C7565222064
        3D224D31342C313063322E322C302C342C332E362C342C3863302C312E312C30
        2E392C322C322C3263312E312C302C322D302E392C322D324332322C31332E36
        2C31382E342C31302C31342C31307A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxRibbonColorGalleryItemPageColor'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarTableOfContents: TdxBar
      Caption = 'Table of Contents'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonTableOfContents'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonUpdateTable'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonAddText'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarCaptions: TdxBar
      Caption = 'Captions'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonInsertCaption'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonInsertTableOfFigures'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonUpdateTable1'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarMailMerge: TdxBar
      Caption = 'Mail Merge'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D224D
        61696C4D657267652220786D6C6E733D22687474703A2F2F7777772E77332E6F
        72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
        2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
        793D22307078220D0A092076696577426F783D22302030203332203332222073
        74796C653D22656E61626C652D6261636B67726F756E643A6E65772030203020
        33322033323B2220786D6C3A73706163653D227072657365727665223E0D0A3C
        7374796C6520747970653D22746578742F637373223E0D0A092E477265656E7B
        66696C6C3A233033394332333B7D0D0A092E426C61636B7B66696C6C3A233732
        373237323B7D0D0A092E59656C6C6F777B66696C6C3A234646423131353B7D0D
        0A3C2F7374796C653E0D0A3C7061746820636C6173733D2259656C6C6F772220
        643D224D32382C3232483138762D326831305632327A204D31302C3663302D31
        2E312C302E392D322C322D326834563363302D312E372D332E362D332D382D33
        53302C312E332C302C3376313463302C312E312C312E362C322E312C342C322E
        365631350D0A0963302D302E352C302E352D312C312D31683368312E3168306C
        302E392C302E3656367A222F3E0D0A3C7061746820636C6173733D22426C6163
        6B2220643D224D31362C313668313276324831365631367A204D33312C364831
        33632D302E352C302D312C302E352D312C3176382E396C322C312E3356386831
        36763232483134762D352E336C2D322C312E3356333163302C302E352C302E35
        2C312C312C316831380D0A0963302E352C302C312D302E352C312D3156374333
        322C362E352C33312E352C362C33312C367A204D32382C313248313676326831
        325631327A204D31362C3236683132762D324831365632367A222F3E0D0A3C70
        61746820636C6173733D22477265656E2220643D224D31302C32304838762D34
        4836763563302C302E362C302E342C312C312C31683376336C362D346C2D362D
        345632307A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonInsertMergeField'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonShowAllFieldCodes'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonShowAllFieldResults'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonViewMergedData'
        end>
      OneOnRow = True
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarProofing: TdxBar
      Caption = 'Proofing'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
        70656C6C436865636B2220786D6C6E733D22687474703A2F2F7777772E77332E
        6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
        2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
        20793D22307078220D0A092076696577426F783D223020302033322033322220
        7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
        2033322033323B2220786D6C3A73706163653D227072657365727665223E0D0A
        3C7374796C6520747970653D22746578742F637373223E0D0A092E426C61636B
        7B66696C6C3A233732373237323B7D0D0A092E426C75657B66696C6C3A233131
        373744373B7D0D0A3C2F7374796C653E0D0A3C706F6C79676F6E20636C617373
        3D22426C75652220706F696E74733D2232372C372031322C323220372C313720
        342C32302031322C32382033302C313020222F3E0D0A3C7061746820636C6173
        733D22426C61636B2220643D224D372E392C313048364C352E342C382E324832
        2E364C322C3130682D324C332C3268322E314C372E392C31307A204D352C362E
        384C342E312C342E3143342E312C332E392C342C332E372C342C332E34683063
        302C302E322D302E312C302E352D302E312C302E370D0A094C332C362E384835
        7A204D382E392C3130563268322E3963302E392C302C312E362C302E322C322E
        312C302E3563302E352C302E332C302E372C302E382C302E372C312E3463302C
        302E342D302E312C302E382D302E342C312E31632D302E332C302E332D302E37
        2C302E352D312E312C302E3776300D0A0963302E362C302E312C312C302E332C
        312E342C302E365331352C372E312C31352C372E3663302C302E372D302E332C
        312E332D302E382C312E374331332E362C392E382C31322E392C31302C31322C
        313048382E397A204D31302E372C332E3376312E3968302E3863302E342C302C
        302E372D302E312C302E392D302E330D0A0973302E332D302E342C302E332D30
        2E3763302D302E362D302E342D302E392D312E332D302E394831302E377A204D
        31302E372C362E3676322E31683163302E342C302C302E372D302E312C312D30
        2E3363302E322D302E322C302E342D302E352C302E342D302E3863302D302E33
        2D302E312D302E362D302E332D302E380D0A09632D302E322D302E322D302E36
        2D302E332D312D302E334831302E377A204D32322C392E37632D302E362C302E
        332D312E332C302E342D322E332C302E34632D312E322C302D322E322D302E34
        2D322E392D312E31632D302E372D302E372D312E312D312E372D312E312D322E
        390D0A0963302D312E332C302E342D322E332C312E322D332E3163302E382D30
        2E382C312E382D312E322C332E312D312E3263302E382C302C312E342C302E31
        2C322C302E3376312E37632D302E352D302E332D312E312D302E352D312E382D
        302E35632D302E382C302D312E342C302E322D312E382C302E370D0A09632D30
        2E352C302E352D302E372C312E312D302E372C312E3963302C302E382C302E32
        2C312E342C302E372C312E3873312C302E372C312E382C302E3763302E372C30
        2C312E332D302E322C312E392D302E3556392E377A222F3E0D0A3C2F7376673E
        0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonSpelling'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarProtect: TdxBar
      Caption = 'Protect'
      CaptionButtons = <>
      DockedLeft = 71
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2245
        64697452616E67655065726D697373696F6E2220786D6C6E733D22687474703A
        2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C69
        6E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B
        220D0A0920783D223070782220793D22307078222076696577426F783D223020
        3020333220333222207374796C653D22656E61626C652D6261636B67726F756E
        643A6E6577203020302033322033323B2220786D6C3A73706163653D22707265
        7365727665223E0D0A3C7374796C6520747970653D22746578742F637373223E
        0D0A092E59656C6C6F777B66696C6C3A234646423131353B7D0D0A092E426C61
        636B7B66696C6C3A233732373237323B7D0D0A3C2F7374796C653E0D0A3C7061
        746820636C6173733D2259656C6C6F772220643D224D33312C3234682D31762D
        3363302D312E372D312E332D332D332D33682D32632D312E372C302D332C312E
        332D332C337633682D31632D302E362C302D312C302E342D312C31763663302C
        302E362C302E342C312C312C316831300D0A0963302E362C302C312D302E342C
        312D31762D364333322C32342E342C33312E362C32342C33312C32347A204D32
        342C323163302D302E362C302E342D312C312D31683263302E362C302C312C30
        2E342C312C317633682D345632317A222F3E0D0A3C7061746820636C6173733D
        22426C61636B2220643D224D31302C323268313076302E32632D302E392C302E
        332D312E352C312D312E382C312E384831305632327A204D32372C344831322E
        3363302C302C302C302C302C3063302C302E312C302E312C302E322C302E312C
        302E340D0A094331322E362C352C31322E352C352E362C31322E332C36483236
        763130683163302E332C302C302E372C302C312C302E3156354332382C342E34
        2C32372E362C342C32372C347A204D31302C313876326831302E3163302E322D
        302E372C302E352D312E342C302E392D32682D354831307A204D362C31384834
        7631310D0A0963302C302E362C302E342C312C312C31683133762D3248365631
        387A204D31362C31352E315631366836762D32682D362E314331362C31342E33
        2C31362C31342E372C31362C31352E317A204D31352E342C3132483232762D32
        682D382E364331342E312C31302E342C31342E392C31312C31352E342C31327A
        222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D332E37
        2C352E3743332E362C352E342C332E342C352E322C332E352C342E3863302D30
        2E312C302E322D302E322C302E332D302E3243332E312C322E342C332E382C30
        2E322C362E332C3043392D302E322C392E352C312E382C392E352C312E380D0A
        0973312E342D302E312C302E362C322E3963302E312C302C302E332C302C302E
        332C302E3263302E312C302E332C302C302E362D302E322C302E39632D302E31
        2C302E332C302E312C312D302E352C3163302C302C302C302E312C302C302E31
        632D302E332C312E342D312E322C332D322E382C330D0A09632D312E362C302D
        322E342D312E362D322E382D3363302C302C302D302E312C302D302E3143332E
        372C362E372C332E392C362C332E372C352E377A204D392E332C392E39632D30
        2E352C302E392D312E322C322E352D322E332C322E35632D312E312C302D312E
        382D312E362D322E332D322E360D0A0943332E342C31322E312C302C31302E35
        2C302C31352E31563136683134762D302E394331342C31302E352C31302E372C
        31322C392E332C392E397A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonProtectDocument'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonUnprotectDocument'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonRangeEditingPermissions'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonEncryptWithPassword'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarDocumentViews: TdxBar
      Caption = 'Document Views'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
        696D706C65566965772220786D6C6E733D22687474703A2F2F7777772E77332E
        6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
        2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
        20793D22307078220D0A092076696577426F783D223020302033322033322220
        7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
        2033322033323B2220786D6C3A73706163653D227072657365727665223E0D0A
        3C7374796C6520747970653D22746578742F637373223E0D0A092E426C61636B
        7B66696C6C3A233732373237323B7D0D0A092E426C75657B66696C6C3A233131
        373744373B7D0D0A3C2F7374796C653E0D0A3C7061746820636C6173733D2242
        6C61636B2220643D224D32342C384836563668313856387A204D32342C313048
        3676326831385631307A204D32342C3134483676326831385631347A204D3234
        2C3138483676326831385631387A204D32342C3232483676326831385632327A
        222F3E0D0A3C7061746820636C6173733D22426C75652220643D224D322C3068
        347632483276344830563048327A204D382C3268365630483856327A204D3136
        2C3268365630682D3656327A204D32342C307632683476346832563256304832
        347A204D32382C313468325638682D325631347A204D32382C32326832762D36
        682D320D0A095632327A204D32382C3238682D34763268346832762D36682D32
        5632387A204D382C33306836762D3248385633307A204D31362C33306836762D
        32682D365633307A204D322C3848307636683256387A204D322C313648307636
        68325631367A204D322C32344830763476326836762D3248325632347A222F3E
        0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonSimpleView'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonDraftView'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonPrintLayout'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarShow: TdxBar
      Caption = 'Show'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2252
        756C6572486F72697A6F6E74616C2220786D6C6E733D22687474703A2F2F7777
        772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
        687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
        22307078220D0A0920793D22307078222076696577426F783D22302030203332
        20333222207374796C653D22656E61626C652D6261636B67726F756E643A6E65
        77203020302033322033323B2220786D6C3A73706163653D2270726573657276
        65223E0D0A3C7374796C6520747970653D22746578742F637373223E0D0A092E
        426C61636B7B66696C6C3A233732373237323B7D0D0A092E59656C6C6F777B66
        696C6C3A234646423131353B7D0D0A3C2F7374796C653E0D0A3C706174682063
        6C6173733D2259656C6C6F772220643D224D32392C32324831632D302E362C30
        2D312D302E352D312D31563963302D302E362C302E342D312C312D3168323863
        302E352C302C312C302E342C312C317631324333302C32312E352C32392E352C
        32322C32392C32327A222F3E0D0A3C7061746820636C6173733D22426C61636B
        2220643D224D342C32324832762D3668325632327A204D382C31384836763468
        325631387A204D31322C3136682D32763668325631367A204D31362C3138682D
        32763468325631387A204D32302C3136682D32763668325631367A204D32342C
        3138682D32763468325631387A0D0A09204D32382C3136682D32763668325631
        367A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonHorizontalRuler'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonVerticalRuler'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarZoom: TdxBar
      Caption = 'Zoom'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E312E302C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
        617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
        2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
        77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
        22307078220D0A092076696577426F783D223020302033322033322220737479
        6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
        2033323B2220786D6C3A73706163653D227072657365727665223E0D0A3C7374
        796C6520747970653D22746578742F637373223E0D0A092E426C75657B66696C
        6C3A233131373744373B7D0D0A092E59656C6C6F777B66696C6C3A2346464231
        31353B7D0D0A092E426C61636B7B66696C6C3A233732373237323B7D0D0A092E
        477265656E7B66696C6C3A233033394332333B7D0D0A092E5265647B66696C6C
        3A234431314331433B7D0D0A092E7374307B6F7061636974793A302E37353B7D
        0D0A092E7374317B6F7061636974793A302E353B7D0D0A3C2F7374796C653E0D
        0A3C672069643D225A6F6F6D223E0D0A093C7061746820636C6173733D22426C
        61636B2220643D224D32372E372C32352E334C32302E352C313863312D312E34
        2C312E352D332E322C312E352D3563302D352D342D392D392D39732D392C342D
        392C3963302C352C342C392C392C3963312E392C302C332E362D302E362C352D
        312E356C372E332C372E330D0A090963302E332C302E332C302E392C302E332C
        312E322C306C312E322D312E324332382E312C32362E322C32382E312C32352E
        362C32372E372C32352E337A204D362C313363302D332E392C332E312D372C37
        2D3773372C332E312C372C3763302C332E392D332E312C372D372C3753362C31
        362E392C362C31337A222F3E0D0A3C2F673E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonZoomOut'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonZoomIn'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarNavigation: TdxBar
      Caption = 'Navigation'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2247
        6F546F466F6F7465722220786D6C6E733D22687474703A2F2F7777772E77332E
        6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
        2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
        20793D22307078220D0A092076696577426F783D223020302033322033322220
        7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
        2033322033323B2220786D6C3A73706163653D227072657365727665223E0D0A
        3C7374796C6520747970653D22746578742F637373223E0D0A092E426C61636B
        7B66696C6C3A233732373237323B7D0D0A092E59656C6C6F777B66696C6C3A23
        4646423131353B7D0D0A092E7374307B6F7061636974793A302E37353B7D0D0A
        3C2F7374796C653E0D0A3C6720636C6173733D22737430223E0D0A093C706174
        6820636C6173733D22426C61636B2220643D224D32382C313048313056346831
        385631307A204D31382C3132483876326831305631327A204D31382C31384838
        762D326831305631387A204D31382C32324838762D326831305632327A222F3E
        0D0A3C2F673E0D0A3C7265637420783D2231302220793D2232342220636C6173
        733D2259656C6C6F77222077696474683D22313822206865696768743D223622
        2F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D362C3236
        683476324835632D302E352C302D312D302E352D312D31563763302D302E352C
        302E352D312C312D316835763248365632367A204D32302C3130763134683256
        31304832307A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonGotoHeader'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonGotoFooter'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonShowNext'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonShowPrevious'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonLinkToPrevious'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarOptions: TdxBar
      Caption = 'Options'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2244
        6966666572656E744669727374506167652220786D6C6E733D22687474703A2F
        2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E
        6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B22
        20783D22307078220D0A0920793D22307078222076696577426F783D22302030
        20333220333222207374796C653D22656E61626C652D6261636B67726F756E64
        3A6E6577203020302033322033323B2220786D6C3A73706163653D2270726573
        65727665223E0D0A3C7374796C6520747970653D22746578742F637373223E0D
        0A092E426C61636B7B66696C6C3A233732373237323B7D0D0A092E477265656E
        7B66696C6C3A233033394332333B7D0D0A3C2F7374796C653E0D0A3C70617468
        20636C6173733D22477265656E2220643D224D31392C31324833632D302E352C
        302D312C302E352D312C3176313863302C302E352C302E352C312C312C316831
        3663302E352C302C312D302E352C312D315631334332302C31322E352C31392E
        352C31322C31392C31327A204D31322C3236682D32762D352E320D0A09483876
        2D312E3263302E332C302C302E362C302C302E382D302E3163302E332C302C30
        2E352D302E312C302E372D302E3363302E322D302E312C302E342D302E332C30
        2E352D302E3563302E312D302E322C302E322D302E352C302E332D302E384831
        325632367A222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D
        224D33312C30483135632D302E352C302D312C302E352D312C317633682D3363
        2D302E352C302D312C302E352D312C317633483743362E352C382C362C382E35
        2C362C3976336832762D32683134763136682D327632683363302E352C302C31
        2D302E352C312D310D0A09762D33683363302E352C302C312D302E352C312D31
        762D33683363302E352C302C312D302E352C312D3156314333322C302E352C33
        312E352C302C33312C307A204D32362C3232682D32563963302D302E352D302E
        352D312D312D3148313256366831345632327A204D33302C3138682D3256350D
        0A0963302D302E352D302E352D312D312D3148313656326831345631387A222F
        3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonDifferentFirstPage'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonDifferentOddEvenPages'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarClose: TdxBar
      Caption = 'Close'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E312E302C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
        617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
        2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
        77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
        22307078220D0A092076696577426F783D223020302033322033322220737479
        6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
        2033323B2220786D6C3A73706163653D227072657365727665223E0D0A3C7374
        796C6520747970653D22746578742F637373223E0D0A092E59656C6C6F777B66
        696C6C3A234646423131353B7D0D0A092E5265647B66696C6C3A234431314331
        433B7D0D0A092E426C75657B66696C6C3A233131373744373B7D0D0A092E4772
        65656E7B66696C6C3A233033394332333B7D0D0A092E426C61636B7B66696C6C
        3A233732373237323B7D0D0A092E57686974657B66696C6C3A23464646464646
        3B7D0D0A092E7374307B6F7061636974793A302E353B7D0D0A092E7374317B64
        6973706C61793A6E6F6E653B7D0D0A092E7374327B646973706C61793A696E6C
        696E653B66696C6C3A233033394332333B7D0D0A092E7374337B646973706C61
        793A696E6C696E653B66696C6C3A234431314331433B7D0D0A092E7374347B64
        6973706C61793A696E6C696E653B66696C6C3A233732373237323B7D0D0A3C2F
        7374796C653E0D0A3C672069643D22436C6F7365223E0D0A093C706174682063
        6C6173733D225265642220643D224D31362C3243382E332C322C322C382E332C
        322C313673362E332C31342C31342C31347331342D362E332C31342D31345332
        332E372C322C31362C327A204D32332E372C32312E3763302E342C302E342C30
        2E342C312C302C312E346C2D302E362C302E360D0A0909632D302E342C302E34
        2D312C302E342D312E342C304C31362C31386C2D352E372C352E37632D302E34
        2C302E342D312C302E342D312E342C306C2D302E362D302E36632D302E342D30
        2E342D302E342D312C302D312E344C31342C31366C2D352E372D352E37632D30
        2E342D302E342D302E342D312C302D312E340D0A09096C302E362D302E366330
        2E342D302E342C312D302E342C312E342C304C31362C31346C352E372D352E37
        63302E342D302E342C312D302E342C312E342C306C302E362C302E3663302E34
        2C302E342C302E342C312C302C312E344C31382C31364C32332E372C32312E37
        7A222F3E0D0A3C2F673E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonCloseHeaderAndFooter'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarTable: TdxBar
      Caption = 'Table'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
        61626C6550726F706572746965732220786D6C6E733D22687474703A2F2F7777
        772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
        687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
        22307078220D0A0920793D22307078222076696577426F783D22302030203332
        20333222207374796C653D22656E61626C652D6261636B67726F756E643A6E65
        77203020302033322033323B2220786D6C3A73706163653D2270726573657276
        65223E0D0A3C7374796C6520747970653D22746578742F637373223E0D0A092E
        426C61636B7B66696C6C3A233732373237323B7D0D0A092E426C75657B66696C
        6C3A233131373744373B7D0D0A092E59656C6C6F777B66696C6C3A2346464231
        31353B7D0D0A092E7374307B6F7061636974793A302E353B7D0D0A3C2F737479
        6C653E0D0A3C6720636C6173733D22737430223E0D0A093C7061746820636C61
        73733D22426C61636B2220643D224D31302C31382E315632324832762D366834
        2E3263302E322C302E352C302E342C302E392C302E372C312E3263302E362C30
        2E362C312E342C302E392C322E332C302E3943392E352C31382E322C392E382C
        31382E312C31302C31382E317A204D31322C333068380D0A0909762D36682D38
        5633307A204D322C33306838762D3648325633307A204D32372E332C31366C2D
        332C33632D302E362C302E362D312E342C312D322E332C3176326838762D3668
        2D314832372E337A204D32322C33306838762D36682D385633307A204D31392E
        362C31390D0A0909632D302E342D302E342D302E372D312D302E392D312E3563
        2D302E362D302E312D312E312D302E342D312E352D302E39632D302E322D302E
        322D302E332D302E342D302E352D302E36682D332E394C31322C31362E385632
        326838762D322E374331392E392C31392E322C31392E372C31392E312C31392E
        362C31397A220D0A09092F3E0D0A3C2F673E0D0A3C7061746820636C6173733D
        2259656C6C6F772220643D224D32392C32682D377630632D312C302D322C302E
        342D322E382C312E314C31362C362E344C382E342C3134632D302E352C302E35
        2D302E352C312E332C302C312E3863302E352C302E352C312E332C302E352C31
        2E382C306C372E372D372E370D0A0963302E362D302E362C312E322C302C302E
        362C302E364C31362E322C3131632D302E352C302E352D302E352C312E332C30
        2C312E3863302E352C302E352C312E332C302E352C312E382C306C322E332D32
        2E3363302E362D302E362C312E322C302C302E362C302E366C2D322E332C322E
        330D0A09632D302E352C302E352D302E352C312E332C302C312E3873312E332C
        302E352C312E382C306C322E332D322E3363302E362D302E362C312E322C302C
        302E362C302E364C32312C31352E38632D302E352C302E352D302E352C312E33
        2C302C312E3863302E352C302E352C312E332C302E352C312E382C300D0A096C
        332E362D332E3648323963312E372C302C332D312E342C332D3356354333322C
        332E332C33302E372C322C32392C327A222F3E0D0A3C7061746820636C617373
        3D22426C75652220643D224D362E392C31322E364C31302C392E355638483276
        3668342E3143362E332C31332E352C362E362C31332C362E392C31322E367A22
        2F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonViewGridlines'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonTableProperties'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarRowColumns: TdxBar
      Caption = 'Row & Columns'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
        6E736572745461626C65526F777341626F76652220786D6C6E733D2268747470
        3A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C
        696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E
        6B220D0A0920783D223070782220793D22307078222076696577426F783D2230
        203020333220333222207374796C653D22656E61626C652D6261636B67726F75
        6E643A6E6577203020302033322033323B2220786D6C3A73706163653D227072
        657365727665223E0D0A3C7374796C6520747970653D22746578742F63737322
        3E0D0A092E426C61636B7B66696C6C3A233732373237323B7D0D0A092E59656C
        6C6F777B66696C6C3A234646423131353B7D0D0A092E426C75657B66696C6C3A
        233131373744373B7D0D0A092E7374307B6F7061636974793A302E353B7D0D0A
        3C2F7374796C653E0D0A3C6720636C6173733D22737430223E0D0A093C706174
        6820636C6173733D22426C61636B2220643D224D31302C313048325634683856
        31307A204D32302C3230682D38763668385632307A204D33302C34682D387636
        683856347A204D31302C32304832763668385632307A204D33302C3230682D38
        763668385632307A222F3E0D0A3C2F673E0D0A3C7061746820636C6173733D22
        59656C6C6F772220643D224D33302C3132483276366832385631327A222F3E0D
        0A3C706F6C79676F6E20636C6173733D22426C75652220706F696E74733D2232
        302C362031362C322031322C362031342C362031342C31302031382C31302031
        382C3620222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          ViewLevels = [ivlLargeControlOnly, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarSubItem7'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonInsertAbove'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonInsertBelow'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonInsertLeft'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonInsertRight'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarMerge: TdxBar
      Caption = 'Merge'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D224D
        657267655F43656C6C732220786D6C6E733D22687474703A2F2F7777772E7733
        2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
        3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
        220D0A0920793D22307078222076696577426F783D2230203020333220333222
        207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
        302033322033323B2220786D6C3A73706163653D227072657365727665223E0D
        0A3C7374796C6520747970653D22746578742F637373223E0D0A092E426C6163
        6B7B66696C6C3A233732373237323B7D0D0A092E477265656E7B66696C6C3A23
        3033394332333B7D0D0A092E7374307B6F7061636974793A302E353B7D0D0A3C
        2F7374796C653E0D0A3C6720636C6173733D22737430223E0D0A093C70617468
        20636C6173733D22426C61636B2220643D224D32322C3068387636682D385630
        7A204D31322C307636683856304831327A204D31302C36563048327636483130
        7A204D31302C31345638483276364831307A204D31302C3232762D3648327636
        4831307A204D33302C3330762D36682D3876364833307A0D0A0909204D32302C
        3330762D36682D3876364832307A204D31302C3330762D36483276364831307A
        222F3E0D0A3C2F673E0D0A3C7265637420783D2231322220793D22382220636C
        6173733D22477265656E222077696474683D22313822206865696768743D2231
        34222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonMergeCells'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonSplitCells'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonSplitTable'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarCellSize: TdxBar
      Caption = 'Cell Size'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
        61626C654175746F466974436F6E74656E74732220786D6C6E733D2268747470
        3A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C
        696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E
        6B220D0A0920783D223070782220793D22307078222076696577426F783D2230
        203020333220333222207374796C653D22656E61626C652D6261636B67726F75
        6E643A6E6577203020302033322033323B2220786D6C3A73706163653D227072
        657365727665223E0D0A3C7374796C6520747970653D22746578742F63737322
        3E0D0A092E426C61636B7B66696C6C3A233732373237323B7D0D0A092E426C75
        657B66696C6C3A233131373744373B7D0D0A092E7374307B6F7061636974793A
        302E353B7D0D0A3C2F7374796C653E0D0A3C7061746820636C6173733D22426C
        75652220643D224D31302C32324832762D3668385632327A204D32302C313668
        2D38763668385631367A204D33302C3136682D38763668385631367A222F3E0D
        0A3C6720636C6173733D22737430223E0D0A093C7061746820636C6173733D22
        426C61636B2220643D224D31302C33304832762D3668385633307A204D32302C
        3234682D38763668385632347A204D33302C3234682D38763668385632347A20
        4D342C3868347632483476344832762D3456385634683256387A204D32382C34
        7634682D347632683476346832762D3456380D0A090956344832387A222F3E0D
        0A3C2F673E0D0A3C706F6C79676F6E20636C6173733D22426C61636B2220706F
        696E74733D2232302E372C342E372032322C362032322C322031382C32203139
        2E332C332E332031362C362E362031322E372C332E332031342C322031302C32
        2031302C362031312E332C342E372031342E362C382031312E332C31312E3320
        31302C3130200D0A0931302C31342031342C31342031322E372C31322E372031
        362C392E342031392E332C31322E372031382C31342032322C31342032322C31
        302032302E372C31312E332031372E342C3820222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          ViewLevels = [ivlLargeControlOnly, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarSubItem8'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarAlignment: TdxBar
      Caption = 'Alignment'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
        6C69676E4D6964646C6543656E7465722220786D6C6E733D22687474703A2F2F
        7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B
        3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220
        783D22307078220D0A0920793D22307078222076696577426F783D2230203020
        333220333222207374796C653D22656E61626C652D6261636B67726F756E643A
        6E6577203020302033322033323B2220786D6C3A73706163653D227072657365
        727665223E0D0A3C7374796C6520747970653D22746578742F637373223E0D0A
        092E426C61636B7B66696C6C3A233732373237323B7D0D0A092E426C75657B66
        696C6C3A233131373744373B7D0D0A3C2F7374796C653E0D0A3C706174682063
        6C6173733D22426C61636B2220643D224D32392C30483143302E352C302C302C
        302E352C302C3176323863302C302E352C302E352C312C312C3168323863302E
        352C302C312D302E352C312D3156314333302C302E352C32392E352C302C3239
        2C307A204D32382C3238483256326832365632387A222F3E0D0A3C7061746820
        636C6173733D22426C75652220643D224D32302C313048313076326831305631
        307A204D32342C3134483676326831385631347A204D32302C31384831307632
        6831305631387A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonAlignTopLeft'
        end
        item
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonAlignTopCenter'
        end
        item
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonAlignTopRight'
        end
        item
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonAlignCenterLeft'
        end
        item
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonAlignCenter'
        end
        item
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonAlignCenterRight'
        end
        item
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonAlignBottomLeft'
        end
        item
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonAlignBottomCenter'
        end
        item
          Position = ipContinuesRow
          ViewLevels = [ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarButtonAlignBottomRight'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarTableStyles: TdxBar
      Caption = 'Table Styles'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
        6F726D61745F41735F5461626C652220786D6C6E733D22687474703A2F2F7777
        772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
        687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
        22307078220D0A0920793D22307078222076696577426F783D22302030203332
        20333222207374796C653D22656E61626C652D6261636B67726F756E643A6E65
        77203020302033322033323B2220786D6C3A73706163653D2270726573657276
        65223E0D0A3C7374796C6520747970653D22746578742F637373223E0D0A092E
        59656C6C6F777B66696C6C3A234646423131353B7D0D0A092E426C61636B7B66
        696C6C3A233732373237323B7D0D0A092E5265647B66696C6C3A234431314331
        433B7D0D0A092E426C75657B66696C6C3A233131373744373B7D0D0A092E7374
        307B6F7061636974793A302E353B7D0D0A3C2F7374796C653E0D0A3C70617468
        20636C6173733D22426C75652220643D224D31302C313268387636682D385631
        327A204D31302C347636683856344831307A204D382C31305634483076364838
        7A204D382C3138762D364830763648387A222F3E0D0A3C6720636C6173733D22
        737430223E0D0A093C7061746820636C6173733D22426C61636B2220643D224D
        31302C32352E3463312D312E352C322E322D322E392C342D332E3363302E312D
        302E372C302E342D312E332C302E382D312E386C302E332D302E334831305632
        352E347A204D32302C34763668352E326C312E312D312E310D0A09094332362E
        382C382E342C32372E342C382E312C32382C3856344832307A204D32302C3132
        76332E326C332E322D332E324832307A204D302C32366838762D364830563236
        7A204D32382C3236762D352E324C32322E382C32364832387A222F3E0D0A3C2F
        673E0D0A3C7061746820636C6173733D225265642220643D224D32332C32336C
        382E372D382E3763302E342D302E342C302E342D312C302D312E336C2D322E37
        2D322E37632D302E342D302E342D312D302E342D312E332C304C31392C31394C
        32332C32337A222F3E0D0A3C7061746820636C6173733D22426C61636B222064
        3D224D31382C32306C2D312E372C312E37632D302E342C302E342D302E342C31
        2C302C312E336C322E372C322E3763302E342C302E342C312C302E342C312E33
        2C304C32322C32344C31382C32307A222F3E0D0A3C7061746820636C6173733D
        2259656C6C6F772220643D224D31352C323463332C332C302C302C332C33632D
        332C352D362C352D31302C354331312C32392C31312E382C32342C31352C3234
        7A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxRibbonGalleryItemTableStyles'
        end
        item
          ViewLevels = [ivlLargeControlOnly, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarSubItem9'
        end>
      OneOnRow = True
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarShapeStyles: TdxBar
      Caption = 'Shape Styles'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
        6C6F6174696E674F626A6563744F75746C696E65436F6C6F722220786D6C6E73
        3D22687474703A2F2F7777772E77332E6F72672F323030302F7376672220786D
        6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939
        392F786C696E6B220D0A0920783D223070782220793D22307078222076696577
        426F783D2230203020333220333222207374796C653D22656E61626C652D6261
        636B67726F756E643A6E6577203020302033322033323B2220786D6C3A737061
        63653D227072657365727665223E0D0A3C7374796C6520747970653D22746578
        742F637373223E0D0A092E426C61636B7B66696C6C3A233732373237323B7D0D
        0A092E426C75657B66696C6C3A233131373744373B7D0D0A3C2F7374796C653E
        0D0A3C706F6C79676F6E20636C6173733D22426C61636B2220706F696E74733D
        2231372E322C31302031392E322C3820322C3820322C32322031302C32322031
        302C323020342C323020342C313020222F3E0D0A3C7061746820636C6173733D
        22426C75652220643D224D32372C31314C31372C32316C2D342D344C32332C37
        4C32372C31317A204D32382C31306C312E372D312E3763302E342D302E342C30
        2E342D312C302D312E336C2D322E372D322E37632D302E342D302E342D312D30
        2E342D312E332C304C32342C364C32382C31307A0D0A09204D31322C31387634
        68344C31322C31387A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxRibbonColorGalleryItemShapeFill'
        end
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxRibbonColorGalleryItemShapeOutline'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarArrange: TdxBar
      Caption = 'Arrange'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2242
        72696E675F746F5F46726F6E742220786D6C6E733D22687474703A2F2F777777
        2E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268
        7474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22
        307078220D0A0920793D22307078222076696577426F783D2230203020333220
        333222207374796C653D22656E61626C652D6261636B67726F756E643A6E6577
        203020302033322033323B2220786D6C3A73706163653D227072657365727665
        223E0D0A3C7374796C6520747970653D22746578742F637373223E0D0A092E42
        6C61636B7B66696C6C3A233732373237323B7D0D0A092E59656C6C6F777B6669
        6C6C3A234646423131353B7D0D0A3C2F7374796C653E0D0A3C7061746820636C
        6173733D2259656C6C6F772220643D224D32362C323563302C302E362D302E34
        2C312D312C314837632D302E362C302D312D302E342D312D31563763302D302E
        362C302E342D312C312D3168313863302E362C302C312C302E342C312C315632
        357A222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D33
        322C313976313263302C302E362D302E342C312D312C31483139632D302E362C
        302D312D302E342D312D31762D3368327632683130563230682D32762D326833
        4333312E362C31382C33322C31382E342C33322C31397A204D312C3134683376
        2D32483256320D0A0968313076326832563163302D302E362D302E342D312D31
        2D31483143302E342C302C302C302E342C302C3176313243302C31332E362C30
        2E342C31342C312C31347A222F3E0D0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          ViewLevels = [ivlLargeControlOnly, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarSubItem10'
        end
        item
          ViewLevels = [ivlLargeControlOnly, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarSubItem11'
        end
        item
          ViewLevels = [ivlLargeControlOnly, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarSubItem12'
        end
        item
          ViewLevels = [ivlLargeControlOnly, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarSubItem13'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarPrint: TdxBar
      Caption = 'Print'
      CaptionButtons = <>
      DockedLeft = 199
      DockedTop = 0
      FloatLeft = 652
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Glyph.SourceDPI = 96
      Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227574
        662D38223F3E0D0A3C212D2D2047656E657261746F723A2041646F626520496C
        6C7573747261746F722032312E302E322C20535647204578706F727420506C75
        672D496E202E205356472056657273696F6E3A20362E3030204275696C642030
        2920202D2D3E0D0A3C7376672076657273696F6E3D22312E31222069643D2251
        7569636B5F5072696E742220786D6C6E733D22687474703A2F2F7777772E7733
        2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
        3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
        220D0A0920793D22307078222076696577426F783D2230203020333220333222
        207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
        302033322033323B2220786D6C3A73706163653D227072657365727665223E0D
        0A3C7374796C6520747970653D22746578742F637373223E0D0A092E426C6163
        6B7B66696C6C3A233732373237323B7D0D0A3C2F7374796C653E0D0A3C706174
        6820636C6173733D22426C61636B2220643D224D31302C326831327638683256
        304838763130683256327A204D32382C38682D32763363302C302E362D302E34
        2C312D312C314837632D302E362C302D312D302E342D312D3156384834632D31
        2E312C302D322C302E392D322C327631320D0A0963302C312E312C302E392C32
        2C322C3268347636683136762D36683463312E312C302C322D302E392C322D32
        5631304333302C382E392C32392E312C382C32382C387A204D32322C32327632
        7634483130762D34762D32762D346831325632327A204D32302C3234682D3876
        3268385632347A204D32302C3230682D3876320D0A0968385632307A222F3E0D
        0A3C2F7376673E0D0A}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonPrint'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonPrintPreview'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonPageSetup'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object CaptionAreaToolbar: TdxBar
      Caption = 'Custom 1'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 1037
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <
        item
          Visible = True
          ItemName = 'cxBarEditItemSearchBox'
        end>
      OneOnRow = True
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object cxBarEditItemSearchBox: TcxBarEditItem
      Caption = 'New Item'
      Category = 0
      Hint = 'New Item'
      Visible = ivAlways
      PropertiesClassName = 'TdxOfficeSearchBoxProperties'
      Properties.BarManager = dxBarManager1
      Properties.Glyph.SourceDPI = 96
      Properties.Glyph.SourceHeight = 16
      Properties.Glyph.SourceWidth = 16
      Properties.Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
        462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
        617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
        2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
        77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
        22307078222076696577426F783D223020302032332032332220656E61626C65
        2D6261636B67726F756E643D226E6577203020302032332032332220786D6C3A
        73706163653D227072657365727665223E262331333B262331303B3C70617468
        20643D224D32302E372C31382E366C2D342E392D352E3163302E382D312E322C
        312E322D322E362C312E322D344331372C352E342C31332E362C322C392E352C
        3253322C352E342C322C392E3553352E342C31372C392E352C313763312E352C
        302C332D302E352C342E322D312E336C342E392C342E3920202623393B63302E
        342C302E342C312E312C302E342C312E352C306C302E362D302E364332312E31
        2C31392E372C32312E312C31392C32302E372C31382E367A204D342C392E3543
        342C362E352C362E352C342C392E352C3463332C302C352E352C322E352C352E
        352C352E3563302C332D322E352C352E352D352E352C352E3520202623393B43
        362E352C31352C342C31322E352C342C392E357A222F3E0D0A3C2F7376673E0D
        0A}
      Properties.Nullstring = 'Search'
      Properties.Ribbon = dxRibbon1
      Properties.SearchSource = dxRibbon1
      Properties.UseNullString = True
    end
    object dxBarLargeButtonNew: TdxBarLargeButton
      Action = dxRichEditControlNewDocument
      Category = 1
      SyncImageIndex = False
      ImageIndex = 0
    end
    object dxBarLargeButtonOpen: TdxBarLargeButton
      Action = dxRichEditControlLoadDocument
      Category = 1
      SyncImageIndex = False
      ImageIndex = 1
    end
    object dxBarLargeButtonSave: TdxBarLargeButton
      Action = dxRichEditControlSaveDocument
      Category = 1
      SyncImageIndex = False
      ImageIndex = 2
    end
    object dxBarLargeButtonSaveAs: TdxBarLargeButton
      Action = dxRichEditControlSaveDocumentAs
      Category = 1
      SyncImageIndex = False
      ImageIndex = 3
    end
    object dxBarLargeButtonPaste: TdxBarLargeButton
      Action = dxRichEditControlPasteSelection
      Category = 2
      SyncImageIndex = False
      ImageIndex = 4
    end
    object dxBarButtonCut: TdxBarButton
      Action = dxRichEditControlCutSelection
      Category = 2
    end
    object dxBarButtonCopy: TdxBarButton
      Action = dxRichEditControlCopySelection
      Category = 2
    end
    object dxBarButtonSelectAll: TdxBarButton
      Action = dxRichEditControlSelectAll
      Category = 2
    end
    object cxBarEditItemFont: TcxBarEditItem
      Action = dxRichEditControlChangeFontName
      Category = 3
      PropertiesClassName = 'TcxFontNameComboBoxProperties'
      Properties.FontPreview.Visible = False
      Properties.FontTypes = [cxftTTF]
    end
    object cxBarEditItemFontSize: TcxBarEditItem
      Action = dxRichEditControlChangeFontSize
      Category = 3
      PropertiesClassName = 'TcxComboBoxProperties'
      Properties.DropDownRows = 12
      Properties.Items.Strings = (
        '8'
        '9'
        '10'
        '11'
        '12'
        '14'
        '16'
        '18'
        '20'
        '22'
        '24'
        '26'
        '28'
        '36'
        '48'
        '72')
    end
    object dxBarButtonGrowFont: TdxBarButton
      Action = dxRichEditControlIncreaseFontSize
      Category = 3
    end
    object dxBarButtonShrinkFont: TdxBarButton
      Action = dxRichEditControlDecreaseFontSize
      Category = 3
    end
    object dxBarSubItem1: TdxBarSubItem
      Caption = 'Change Case'
      Category = 3
      Visible = ivAlways
      ImageIndex = 12
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonUPPERCASE'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonLowerCase'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonToggleCase'
        end>
    end
    object dxBarLargeButtonUPPERCASE: TdxBarLargeButton
      Action = dxRichEditControlTextUpperCase
      Category = 3
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonLowerCase: TdxBarLargeButton
      Action = dxRichEditControlTextLowerCase
      Category = 3
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonToggleCase: TdxBarLargeButton
      Action = dxRichEditControlToggleTextCase
      Category = 3
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarButtonBold: TdxBarButton
      Action = dxRichEditControlToggleFontBold
      Category = 3
      ButtonStyle = bsChecked
    end
    object dxBarButtonItalic: TdxBarButton
      Action = dxRichEditControlToggleFontItalic
      Category = 3
      ButtonStyle = bsChecked
    end
    object dxBarButtonUnderline: TdxBarButton
      Action = dxRichEditControlToggleFontUnderline
      Category = 3
      ButtonStyle = bsChecked
    end
    object dxBarButtonDoubleUnderline: TdxBarButton
      Action = dxRichEditControlToggleFontDoubleUnderline
      Category = 3
      ButtonStyle = bsChecked
    end
    object dxBarButtonStrikethrough: TdxBarButton
      Action = dxRichEditControlToggleFontStrikeout
      Category = 3
      ButtonStyle = bsChecked
    end
    object dxBarButtonDoubleStrikethrough: TdxBarButton
      Action = dxRichEditControlToggleFontDoubleStrikeout
      Category = 3
      ButtonStyle = bsChecked
    end
    object dxBarButtonSubscript: TdxBarButton
      Action = dxRichEditControlToggleFontSubscript
      Category = 3
      ButtonStyle = bsChecked
    end
    object dxBarButtonSuperscript: TdxBarButton
      Action = dxRichEditControlToggleFontSuperscript
      Category = 3
      ButtonStyle = bsChecked
    end
    object dxRibbonColorGalleryItemTextHighlightColor: TdxRibbonColorGalleryItem
      Action = dxRichEditControlTextHighlight
      Category = 3
    end
    object dxRibbonColorGalleryItemFontColor: TdxRibbonColorGalleryItem
      Action = dxRichEditControlChangeFontColor
      Category = 3
    end
    object dxBarButtonBullets: TdxBarButton
      Action = dxRichEditControlToggleBulletedList
      Category = 4
      ButtonStyle = bsChecked
    end
    object dxBarButtonNumbering: TdxBarButton
      Action = dxRichEditControlToggleSimpleNumberingList
      Category = 4
      ButtonStyle = bsChecked
    end
    object dxBarButtonMultiLevelList: TdxBarButton
      Action = dxRichEditControlToggleMultiLevelList
      Category = 4
      ButtonStyle = bsChecked
    end
    object dxBarButtonDecreaseIndent: TdxBarButton
      Action = dxRichEditControlDecrementIndent
      Category = 4
    end
    object dxBarButtonIncreaseIndent: TdxBarButton
      Action = dxRichEditControlIncrementIndent
      Category = 4
    end
    object dxBarButtonShowHide: TdxBarButton
      Action = dxRichEditControlToggleShowWhitespace
      Category = 4
      ButtonStyle = bsChecked
    end
    object dxBarButtonAlignTextLeft: TdxBarButton
      Action = dxRichEditControlToggleParagraphAlignmentLeft
      Category = 4
      ButtonStyle = bsChecked
    end
    object dxBarButtonCenter: TdxBarButton
      Action = dxRichEditControlToggleParagraphAlignmentCenter
      Category = 4
      ButtonStyle = bsChecked
    end
    object dxBarButtonAlignTextRight: TdxBarButton
      Action = dxRichEditControlToggleParagraphAlignmentRight
      Category = 4
      ButtonStyle = bsChecked
    end
    object dxBarButtonJustify: TdxBarButton
      Action = dxRichEditControlToggleParagraphAlignmentJustify
      Category = 4
      ButtonStyle = bsChecked
    end
    object dxBarSubItem2: TdxBarSubItem
      Caption = 'Line Spacing'
      Category = 4
      Visible = ivAlways
      ImageIndex = 33
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButton10'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButton15'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButton20'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'dxBarLargeButtonParagraph'
        end>
    end
    object dxBarLargeButton10: TdxBarLargeButton
      Action = dxRichEditControlSetSingleParagraphSpacing
      Category = 4
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButton15: TdxBarLargeButton
      Action = dxRichEditControlSetSesquialteralParagraphSpacing
      Category = 4
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButton20: TdxBarLargeButton
      Action = dxRichEditControlSetDoubleParagraphSpacing
      Category = 4
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonParagraph: TdxBarLargeButton
      Action = dxRichEditControlShowParagraphForm
      Category = 4
      SyncImageIndex = False
      ImageIndex = 34
    end
    object dxRibbonGalleryItemQuickStyles: TdxRibbonGalleryItem
      Action = dxRichEditControlQuickStylesGallery
      Category = 5
      GalleryOptions.ColumnCount = 4
      GalleryFilter.Categories = <>
      GalleryInMenuOptions.CollapsedInSubmenu = False
      GalleryInMenuOptions.DropDownGalleryResizing = gsrHeight
      GalleryInMenuOptions.ItemTextKind = itkNone
      ItemLinks = <>
      object dxRibbonGalleryItemQuickStylesGroup1: TdxRibbonGalleryGroup
      end
    end
    object dxBarButtonFind: TdxBarButton
      Action = dxRichEditControlSearchFind
      Category = 6
    end
    object dxBarButtonReplace: TdxBarButton
      Action = dxRichEditControlSearchReplace
      Category = 6
    end
    object dxBarLargeButtonUndo: TdxBarLargeButton
      Action = dxRichEditControlUndo
      Category = 6
      SyncImageIndex = False
      ImageIndex = 38
    end
    object dxBarLargeButtonRedo: TdxBarLargeButton
      Action = dxRichEditControlRedo
      Category = 6
      SyncImageIndex = False
      ImageIndex = 39
    end
    object dxBarLargeButtonPage: TdxBarLargeButton
      Action = dxRichEditControlInsertPageBreak
      Category = 7
      SyncImageIndex = False
      ImageIndex = 40
    end
    object dxBarLargeButtonTable: TdxBarLargeButton
      Action = dxRichEditControlShowInsertTableForm
      Category = 8
      SyncImageIndex = False
      ImageIndex = 41
    end
    object dxBarLargeButtonInlinePicture: TdxBarLargeButton
      Action = dxRichEditControlInsertPicture
      Category = 9
      SyncImageIndex = False
      ImageIndex = 42
    end
    object dxBarLargeButtonPicture: TdxBarLargeButton
      Action = dxRichEditControlInsertFloatingObjectPicture
      Category = 9
      SyncImageIndex = False
      ImageIndex = 43
    end
    object dxBarLargeButtonBookmark: TdxBarLargeButton
      Action = dxRichEditControlShowBookmarkForm
      Category = 10
      SyncImageIndex = False
      ImageIndex = 44
    end
    object dxBarLargeButtonHyperlink: TdxBarLargeButton
      Action = dxRichEditControlShowHyperlinkForm
      Category = 10
      SyncImageIndex = False
      ImageIndex = 45
    end
    object dxBarLargeButtonHeader: TdxBarLargeButton
      Action = dxRichEditControlEditPageHeader
      Category = 11
      SyncImageIndex = False
      ImageIndex = 46
    end
    object dxBarLargeButtonFooter: TdxBarLargeButton
      Action = dxRichEditControlEditPageFooter
      Category = 11
      SyncImageIndex = False
      ImageIndex = 47
    end
    object dxBarLargeButtonPageNumber: TdxBarLargeButton
      Action = dxRichEditControlInsertPageNumberField
      Category = 11
      SyncImageIndex = False
      ImageIndex = 48
    end
    object dxBarLargeButtonPageCount: TdxBarLargeButton
      Action = dxRichEditControlInsertPageCountField
      Category = 11
      SyncImageIndex = False
      ImageIndex = 49
    end
    object dxBarLargeButtonTextBox: TdxBarLargeButton
      Action = dxRichEditControlInsertTextBox
      Category = 12
      SyncImageIndex = False
      ImageIndex = 50
    end
    object dxBarLargeButtonSymbol: TdxBarLargeButton
      Action = dxRichEditControlShowSymbolForm
      Category = 13
      SyncImageIndex = False
      ImageIndex = 51
    end
    object dxRibbonMarginsGalleryItemMargins: TdxRibbonMarginsGalleryItem
      Action = dxRichEditControlPageMarginsGallery
      Category = 14
      GalleryOptions.ColumnCount = 1
      GalleryFilter.Categories = <>
      GalleryInRibbonOptions.Collapsed = True
      GalleryInRibbonOptions.MinColumnCount = 1
      GalleryInMenuOptions.DropDownGalleryResizing = gsrNone
      GalleryInMenuOptions.ItemTextKind = itkCaptionAndDescription
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonCustomMargins'
        end>
      object dxRibbonMarginsGalleryItemMarginsGroup1: TdxRibbonGalleryGroup
        object dxRibbonMarginsGalleryItemMarginsGroup1Item1: TdxRibbonGalleryGroupItem
          Caption = 'Normal'
          Description = 'Top:'#9'0,79 "'#9'Bottom:'#9'0,79 "'#13#10'Left:'#9'1,18 "'#9'Right:'#9'0,59 "'
          ActionIndex = 0
        end
        object dxRibbonMarginsGalleryItemMarginsGroup1Item2: TdxRibbonGalleryGroupItem
          Caption = 'Narrow'
          Description = 'Top:'#9'0,50 "'#9'Bottom:'#9'0,50 "'#13#10'Left:'#9'0,50 "'#9'Right:'#9'0,50 "'
          ActionIndex = 1
        end
        object dxRibbonMarginsGalleryItemMarginsGroup1Item3: TdxRibbonGalleryGroupItem
          Caption = 'Moderate'
          Description = 'Top:'#9'1,00 "'#9'Bottom:'#9'1,00 "'#13#10'Left:'#9'0,75 "'#9'Right:'#9'0,75 "'
          ActionIndex = 2
        end
        object dxRibbonMarginsGalleryItemMarginsGroup1Item4: TdxRibbonGalleryGroupItem
          Caption = 'Wide'
          Description = 'Top:'#9'1,00 "'#9'Bottom:'#9'1,00 "'#13#10'Left:'#9'2,00 "'#9'Right:'#9'2,00 "'
          ActionIndex = 3
        end
      end
    end
    object dxBarLargeButtonCustomMargins: TdxBarLargeButton
      Action = dxRichEditControlShowPageMarginsSetupForm
      Category = 14
      SyncImageIndex = False
      ImageIndex = 53
    end
    object dxBarSubItem3: TdxBarSubItem
      Caption = 'Orientation'
      Category = 14
      Visible = ivAlways
      ImageIndex = 54
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonPortrait'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonLandscape'
        end>
    end
    object dxBarLargeButtonPortrait: TdxBarLargeButton
      Action = dxRichEditControlSetPortraitPageOrientation
      Category = 14
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = 55
    end
    object dxBarLargeButtonLandscape: TdxBarLargeButton
      Action = dxRichEditControlSetLandscapePageOrientation
      Category = 14
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = 56
    end
    object dxRibbonGalleryItemSize: TdxRibbonGalleryItem
      Action = dxRichEditControlPaperSizeGallery
      Category = 14
      GalleryOptions.ColumnCount = 1
      GalleryOptions.LongDescriptionDefaultRowCount = 1
      GalleryFilter.Categories = <>
      GalleryInRibbonOptions.Collapsed = True
      GalleryInRibbonOptions.MinColumnCount = 1
      GalleryInMenuOptions.DropDownGalleryResizing = gsrNone
      GalleryInMenuOptions.ItemTextKind = itkCaptionAndDescription
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonMorePaperSizes'
        end>
      object dxRibbonGalleryItemSizeGroup1: TdxRibbonGalleryGroup
        object dxRibbonGalleryItemSizeGroup1Item1: TdxRibbonGalleryGroupItem
          Caption = 'Letter'
          Description = '8,50 " x 11,00 "'
          ActionIndex = 1
        end
        object dxRibbonGalleryItemSizeGroup1Item2: TdxRibbonGalleryGroupItem
          Caption = 'Tabloid'
          Description = '11,00 " x 17,00 "'
          ActionIndex = 3
        end
        object dxRibbonGalleryItemSizeGroup1Item3: TdxRibbonGalleryGroupItem
          Caption = 'Legal'
          Description = '8,50 " x 14,00 "'
          ActionIndex = 5
        end
        object dxRibbonGalleryItemSizeGroup1Item4: TdxRibbonGalleryGroupItem
          Caption = 'Statement'
          Description = '5,50 " x 8,50 "'
          ActionIndex = 6
        end
        object dxRibbonGalleryItemSizeGroup1Item5: TdxRibbonGalleryGroupItem
          Caption = 'Executive'
          Description = '7,25 " x 10,50 "'
          ActionIndex = 7
        end
        object dxRibbonGalleryItemSizeGroup1Item6: TdxRibbonGalleryGroupItem
          Caption = 'A3'
          Description = '11,69 " x 16,54 "'
          ActionIndex = 8
        end
        object dxRibbonGalleryItemSizeGroup1Item7: TdxRibbonGalleryGroupItem
          Caption = 'A4'
          Description = '8,27 " x 11,69 "'
          ActionIndex = 9
        end
        object dxRibbonGalleryItemSizeGroup1Item8: TdxRibbonGalleryGroupItem
          Caption = 'A5'
          Description = '5,83 " x 8,27 "'
          ActionIndex = 11
        end
        object dxRibbonGalleryItemSizeGroup1Item9: TdxRibbonGalleryGroupItem
          Caption = 'B4'
          Description = '9,84 " x 13,94 "'
          ActionIndex = 12
        end
        object dxRibbonGalleryItemSizeGroup1Item10: TdxRibbonGalleryGroupItem
          Caption = 'B5'
          Description = '7,17 " x 10,12 "'
          ActionIndex = 13
        end
      end
    end
    object dxBarLargeButtonMorePaperSizes: TdxBarLargeButton
      Action = dxRichEditControlShowPagePaperSetupForm
      Category = 14
      SyncImageIndex = False
      ImageIndex = 58
    end
    object dxBarSubItem4: TdxBarSubItem
      Caption = 'Columns'
      Category = 14
      Visible = ivAlways
      ImageIndex = 59
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonOne'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonTwo'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonThree'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'dxBarLargeButtonMoreColumns'
        end>
    end
    object dxBarLargeButtonOne: TdxBarLargeButton
      Action = dxRichEditControlSetSectionOneColumn
      Category = 14
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = 60
    end
    object dxBarLargeButtonTwo: TdxBarLargeButton
      Action = dxRichEditControlSetSectionTwoColumns
      Category = 14
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = 61
    end
    object dxBarLargeButtonThree: TdxBarLargeButton
      Action = dxRichEditControlSetSectionThreeColumns
      Category = 14
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = 62
    end
    object dxBarLargeButtonMoreColumns: TdxBarLargeButton
      Action = dxRichEditControlShowColumnsSetupForm
      Category = 14
      SyncImageIndex = False
      ImageIndex = 63
    end
    object dxBarSubItem5: TdxBarSubItem
      Caption = 'Breaks'
      Category = 14
      Visible = ivAlways
      ImageIndex = 64
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonPage'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonColumn'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonSectionNextPage'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonSectionEvenPage'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonSectionOddPage'
        end>
    end
    object dxBarLargeButtonColumn: TdxBarLargeButton
      Action = dxRichEditControlInsertColumnBreak
      Category = 14
      SyncImageIndex = False
      ImageIndex = 65
    end
    object dxBarLargeButtonSectionNextPage: TdxBarLargeButton
      Action = dxRichEditControlInsertSectionBreakNextPage
      Category = 14
      SyncImageIndex = False
      ImageIndex = 66
    end
    object dxBarLargeButtonSectionEvenPage: TdxBarLargeButton
      Action = dxRichEditControlInsertSectionBreakEvenPage
      Category = 14
      SyncImageIndex = False
      ImageIndex = 67
    end
    object dxBarLargeButtonSectionOddPage: TdxBarLargeButton
      Action = dxRichEditControlInsertSectionBreakOddPage
      Category = 14
      SyncImageIndex = False
      ImageIndex = 68
    end
    object dxBarSubItem6: TdxBarSubItem
      Caption = 'Line Numbers'
      Category = 14
      Visible = ivAlways
      ImageIndex = 69
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonNone'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonContinuous'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonRestartEachPage'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonRestartEachSection'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'dxBarLargeButtonLineNumberingOptions'
        end>
    end
    object dxBarLargeButtonNone: TdxBarLargeButton
      Action = dxRichEditControlSetSectionLineNumberingNone
      Category = 14
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonContinuous: TdxBarLargeButton
      Action = dxRichEditControlSetSectionLineNumberingContinuous
      Category = 14
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonRestartEachPage: TdxBarLargeButton
      Action = dxRichEditControlSetSectionLineNumberingRestartNewPage
      Category = 14
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonRestartEachSection: TdxBarLargeButton
      Action = dxRichEditControlSetSectionLineNumberingRestartNewSection
      Category = 14
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonLineNumberingOptions: TdxBarLargeButton
      Action = dxRichEditControlShowLineNumberingForm
      Category = 14
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxRibbonColorGalleryItemPageColor: TdxRibbonColorGalleryItem
      Action = dxRichEditControlChangePageColor
      Category = 15
    end
    object dxBarLargeButtonTableOfContents: TdxBarLargeButton
      Action = dxRichEditControlInsertTableOfContents
      Category = 16
      SyncImageIndex = False
      ImageIndex = 71
    end
    object dxBarLargeButtonUpdateTable: TdxBarLargeButton
      Action = dxRichEditControlUpdateTableOfContents
      Category = 16
      SyncImageIndex = False
      ImageIndex = 72
    end
    object dxBarLargeButtonAddText: TdxBarLargeButton
      Action = dxRichEditControlAddParagraphsToTableOfContentsPlaceholder
      Category = 16
      ButtonStyle = bsDropDown
      DropDownMenu = dxRibbonPopupMenu1
      SyncImageIndex = False
      ImageIndex = 73
    end
    object dxBarLargeButtonDoNotShowInTableOfContents: TdxBarLargeButton
      Action = dxRichEditControlTableOfContentsSetParagraphBodyTextLevel
      Category = 16
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonLevel1: TdxBarLargeButton
      Action = dxRichEditControlTableOfContentsSetParagraphHeading1Level
      Category = 16
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonLevel2: TdxBarLargeButton
      Action = dxRichEditControlTableOfContentsSetParagraphHeading2Level
      Category = 16
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonLevel3: TdxBarLargeButton
      Action = dxRichEditControlTableOfContentsSetParagraphHeading3Level
      Category = 16
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonLevel4: TdxBarLargeButton
      Action = dxRichEditControlTableOfContentsSetParagraphHeading4Level
      Category = 16
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonLevel5: TdxBarLargeButton
      Action = dxRichEditControlTableOfContentsSetParagraphHeading5Level
      Category = 16
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonLevel6: TdxBarLargeButton
      Action = dxRichEditControlTableOfContentsSetParagraphHeading6Level
      Category = 16
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonLevel7: TdxBarLargeButton
      Action = dxRichEditControlTableOfContentsSetParagraphHeading7Level
      Category = 16
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonLevel8: TdxBarLargeButton
      Action = dxRichEditControlTableOfContentsSetParagraphHeading8Level
      Category = 16
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonLevel9: TdxBarLargeButton
      Action = dxRichEditControlTableOfContentsSetParagraphHeading9Level
      Category = 16
      SyncImageIndex = False
      ImageIndex = -1
    end
    object dxBarLargeButtonInsertCaption: TdxBarLargeButton
      Action = dxRichEditControlInsertCaptionPlaceholder
      Category = 17
      ButtonStyle = bsDropDown
      DropDownMenu = dxRibbonPopupMenu2
      SyncImageIndex = False
      ImageIndex = 74
    end
    object dxBarLargeButtonFiguresCaption: TdxBarLargeButton
      Action = dxRichEditControlInsertFigureCaption
      Category = 17
      SyncImageIndex = False
      ImageIndex = 75
    end
    object dxBarLargeButtonTablesCaption: TdxBarLargeButton
      Action = dxRichEditControlInsertTableCaption
      Category = 17
      SyncImageIndex = False
      ImageIndex = 76
    end
    object dxBarLargeButtonEquationsCaption: TdxBarLargeButton
      Action = dxRichEditControlInsertEquationCaption
      Category = 17
      SyncImageIndex = False
      ImageIndex = 77
    end
    object dxBarLargeButtonInsertTableOfFigures: TdxBarLargeButton
      Action = dxRichEditControlInsertTableOfFiguresPlaceholder
      Category = 17
      ButtonStyle = bsDropDown
      DropDownMenu = dxRibbonPopupMenu3
      SyncImageIndex = False
      ImageIndex = 78
    end
    object dxBarLargeButtonTableOfFigures: TdxBarLargeButton
      Action = dxRichEditControlInsertTableOfFigures
      Category = 17
      SyncImageIndex = False
      ImageIndex = 79
    end
    object dxBarLargeButtonTableOfTables: TdxBarLargeButton
      Action = dxRichEditControlInsertTableOfTables
      Category = 17
      SyncImageIndex = False
      ImageIndex = 80
    end
    object dxBarLargeButtonTableOfEquations: TdxBarLargeButton
      Action = dxRichEditControlInsertTableOfEquations
      Category = 17
      SyncImageIndex = False
      ImageIndex = 81
    end
    object dxBarLargeButtonUpdateTable1: TdxBarLargeButton
      Action = dxRichEditControlUpdateTableOfFigures
      Category = 17
      SyncImageIndex = False
      ImageIndex = 82
    end
    object dxBarLargeButtonInsertMergeField: TdxBarLargeButton
      Action = dxRichEditControlShowInsertMergeFieldForm
      Category = 18
      SyncImageIndex = False
      ImageIndex = 83
    end
    object dxBarLargeButtonShowAllFieldCodes: TdxBarLargeButton
      Action = dxRichEditControlShowAllFieldCodes
      Category = 18
      SyncImageIndex = False
      ImageIndex = 84
    end
    object dxBarLargeButtonShowAllFieldResults: TdxBarLargeButton
      Action = dxRichEditControlShowAllFieldResults
      Category = 18
      SyncImageIndex = False
      ImageIndex = 85
    end
    object dxBarLargeButtonViewMergedData: TdxBarLargeButton
      Action = dxRichEditControlToggleViewMergedData
      Category = 18
      SyncImageIndex = False
      ImageIndex = 86
    end
    object dxBarLargeButtonSpelling: TdxBarLargeButton
      Action = dxRichEditControlCheckSpelling
      Category = 19
      SyncImageIndex = False
      ImageIndex = 87
    end
    object dxBarLargeButtonProtectDocument: TdxBarLargeButton
      Action = dxRichEditControlProtectDocument
      Category = 20
      SyncImageIndex = False
      ImageIndex = 88
    end
    object dxBarLargeButtonUnprotectDocument: TdxBarLargeButton
      Action = dxRichEditControlUnprotectDocument
      Category = 20
      SyncImageIndex = False
      ImageIndex = 89
    end
    object dxBarLargeButtonRangeEditingPermissions: TdxBarLargeButton
      Action = dxRichEditControlShowRangeEditingPermissions
      Category = 20
      SyncImageIndex = False
      ImageIndex = 90
    end
    object dxBarLargeButtonEncryptWithPassword: TdxBarLargeButton
      Action = dxRichEditControlEncryptDocument
      Category = 20
      SyncImageIndex = False
      ImageIndex = 91
    end
    object dxBarLargeButtonSimpleView: TdxBarLargeButton
      Action = dxRichEditControlSwitchToSimpleView
      Category = 21
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = 92
    end
    object dxBarLargeButtonDraftView: TdxBarLargeButton
      Action = dxRichEditControlSwitchToDraftView
      Category = 21
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = 93
    end
    object dxBarLargeButtonPrintLayout: TdxBarLargeButton
      Action = dxRichEditControlSwitchToPrintLayoutView
      Category = 21
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = 94
    end
    object dxBarLargeButtonHorizontalRuler: TdxBarLargeButton
      Action = dxRichEditControlToggleShowHorizontalRuler
      Category = 22
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = 95
    end
    object dxBarLargeButtonVerticalRuler: TdxBarLargeButton
      Action = dxRichEditControlToggleShowVerticalRuler
      Category = 22
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = 96
    end
    object dxBarLargeButtonZoomOut: TdxBarLargeButton
      Action = dxRichEditControlZoomOut
      Category = 23
      SyncImageIndex = False
      ImageIndex = 97
    end
    object dxBarLargeButtonZoomIn: TdxBarLargeButton
      Action = dxRichEditControlZoomIn
      Category = 23
      SyncImageIndex = False
      ImageIndex = 98
    end
    object dxBarLargeButtonGotoHeader: TdxBarLargeButton
      Action = dxRichEditControlGoToPageHeader
      Category = 24
      SyncImageIndex = False
      ImageIndex = 99
    end
    object dxBarLargeButtonGotoFooter: TdxBarLargeButton
      Action = dxRichEditControlGoToPageFooter
      Category = 24
      SyncImageIndex = False
      ImageIndex = 100
    end
    object dxBarLargeButtonShowNext: TdxBarLargeButton
      Action = dxRichEditControlGoToNextPageHeaderFooter
      Category = 24
      SyncImageIndex = False
      ImageIndex = 101
    end
    object dxBarLargeButtonShowPrevious: TdxBarLargeButton
      Action = dxRichEditControlGoToPreviousPageHeaderFooter
      Category = 24
      SyncImageIndex = False
      ImageIndex = 102
    end
    object dxBarLargeButtonLinkToPrevious: TdxBarLargeButton
      Action = dxRichEditControlToggleHeaderFooterLinkToPrevious
      Category = 24
      SyncImageIndex = False
      ImageIndex = 103
    end
    object dxBarLargeButtonDifferentFirstPage: TdxBarLargeButton
      Action = dxRichEditControlToggleDifferentFirstPage
      Category = 25
      SyncImageIndex = False
      ImageIndex = 104
    end
    object dxBarLargeButtonDifferentOddEvenPages: TdxBarLargeButton
      Action = dxRichEditControlToggleDifferentOddAndEvenPages
      Category = 25
      SyncImageIndex = False
      ImageIndex = 105
    end
    object dxBarLargeButtonCloseHeaderAndFooter: TdxBarLargeButton
      Action = dxRichEditControlClosePageHeaderFooter
      Category = 26
      SyncImageIndex = False
      ImageIndex = 106
    end
    object dxBarLargeButtonViewGridlines: TdxBarLargeButton
      Action = dxRichEditControlToggleShowTableGridLines
      Category = 27
      ButtonStyle = bsChecked
      SyncImageIndex = False
      ImageIndex = 107
    end
    object dxBarLargeButtonTableProperties: TdxBarLargeButton
      Action = dxRichEditControlShowTablePropertiesForm
      Category = 27
      SyncImageIndex = False
      ImageIndex = 108
    end
    object dxBarSubItem7: TdxBarSubItem
      Caption = 'Delete'
      Category = 28
      Visible = ivAlways
      ImageIndex = 109
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonDeleteCells'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonDeleteColumns'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonDeleteRows'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonDeleteTable'
        end>
    end
    object dxBarLargeButtonDeleteCells: TdxBarLargeButton
      Action = dxRichEditControlShowDeleteTableCellsForm
      Category = 28
      SyncImageIndex = False
      ImageIndex = 110
    end
    object dxBarLargeButtonDeleteColumns: TdxBarLargeButton
      Action = dxRichEditControlDeleteTableColumns
      Category = 28
      SyncImageIndex = False
      ImageIndex = 111
    end
    object dxBarLargeButtonDeleteRows: TdxBarLargeButton
      Action = dxRichEditControlDeleteTableRows
      Category = 28
      SyncImageIndex = False
      ImageIndex = 112
    end
    object dxBarLargeButtonDeleteTable: TdxBarLargeButton
      Action = dxRichEditControlDeleteTable
      Category = 28
      SyncImageIndex = False
      ImageIndex = 113
    end
    object dxBarLargeButtonInsertAbove: TdxBarLargeButton
      Action = dxRichEditControlInsertTableRowAbove
      Category = 28
      SyncImageIndex = False
      ImageIndex = 114
    end
    object dxBarLargeButtonInsertBelow: TdxBarLargeButton
      Action = dxRichEditControlInsertTableRowBelow
      Category = 28
      SyncImageIndex = False
      ImageIndex = 115
    end
    object dxBarLargeButtonInsertLeft: TdxBarLargeButton
      Action = dxRichEditControlInsertTableColumnToTheLeft
      Category = 28
      SyncImageIndex = False
      ImageIndex = 116
    end
    object dxBarLargeButtonInsertRight: TdxBarLargeButton
      Action = dxRichEditControlInsertTableColumnToTheRight
      Category = 28
      SyncImageIndex = False
      ImageIndex = 117
    end
    object dxBarLargeButtonMergeCells: TdxBarLargeButton
      Action = dxRichEditControlMergeTableCells
      Category = 29
      SyncImageIndex = False
      ImageIndex = 118
    end
    object dxBarLargeButtonSplitCells: TdxBarLargeButton
      Action = dxRichEditControlShowSplitTableCellsForm
      Category = 29
      SyncImageIndex = False
      ImageIndex = 119
    end
    object dxBarLargeButtonSplitTable: TdxBarLargeButton
      Action = dxRichEditControlSplitTable
      Category = 29
      SyncImageIndex = False
      ImageIndex = 120
    end
    object dxBarSubItem8: TdxBarSubItem
      Caption = 'AutoFit'
      Category = 30
      Visible = ivAlways
      ImageIndex = 121
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonAutoFitContents'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonAutoFitWindow'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonFixedColumnWidth'
        end>
    end
    object dxBarLargeButtonAutoFitContents: TdxBarLargeButton
      Action = dxRichEditControlToggleTableAutoFitContents
      Category = 30
      SyncImageIndex = False
      ImageIndex = 122
    end
    object dxBarLargeButtonAutoFitWindow: TdxBarLargeButton
      Action = dxRichEditControlToggleTableAutoFitWindow
      Category = 30
      SyncImageIndex = False
      ImageIndex = 123
    end
    object dxBarLargeButtonFixedColumnWidth: TdxBarLargeButton
      Action = dxRichEditControlToggleTableFixedColumnWidth
      Category = 30
      SyncImageIndex = False
      ImageIndex = 124
    end
    object dxBarButtonAlignTopLeft: TdxBarButton
      Action = dxRichEditControlToggleTableCellsTopLeftAlignment
      Category = 31
    end
    object dxBarButtonAlignTopCenter: TdxBarButton
      Action = dxRichEditControlToggleTableCellsTopCenterAlignment
      Category = 31
    end
    object dxBarButtonAlignTopRight: TdxBarButton
      Action = dxRichEditControlToggleTableCellsTopRightAlignment
      Category = 31
    end
    object dxBarButtonAlignCenterLeft: TdxBarButton
      Action = dxRichEditControlToggleTableCellsMiddleLeftAlignment
      Category = 31
    end
    object dxBarButtonAlignCenter: TdxBarButton
      Action = dxRichEditControlToggleTableCellsMiddleCenterAlignment
      Category = 31
    end
    object dxBarButtonAlignCenterRight: TdxBarButton
      Action = dxRichEditControlToggleTableCellsMiddleRightAlignment
      Category = 31
    end
    object dxBarButtonAlignBottomLeft: TdxBarButton
      Action = dxRichEditControlToggleTableCellsBottomLeftAlignment
      Category = 31
    end
    object dxBarButtonAlignBottomCenter: TdxBarButton
      Action = dxRichEditControlToggleTableCellsBottomCenterAlignment
      Category = 31
    end
    object dxBarButtonAlignBottomRight: TdxBarButton
      Action = dxRichEditControlToggleTableCellsBottomRightAlignment
      Category = 31
    end
    object dxRibbonGalleryItemTableStyles: TdxRibbonGalleryItem
      Action = dxRichEditControlTableStylesGallery
      Category = 32
      GalleryOptions.ColumnCount = 7
      GalleryFilter.Categories = <>
      GalleryInMenuOptions.CollapsedInSubmenu = False
      GalleryInMenuOptions.DropDownGalleryResizing = gsrHeight
      GalleryInMenuOptions.ItemTextKind = itkNone
      ItemLinks = <>
      object dxRibbonGalleryItemTableStylesGroup1: TdxRibbonGalleryGroup
      end
    end
    object dxBarSubItem9: TdxBarSubItem
      Caption = 'Borders'
      Category = 32
      Visible = ivAlways
      ImageIndex = 135
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonBottomBorder'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonTopBorder'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonLeftBorder'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonRightBorder'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonNoBorder'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonAllBorders'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonOutsideBorders'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonInsideBorders'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonInsideHorizontalBorder'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonInsideVerticalBorder'
        end>
    end
    object dxBarLargeButtonBottomBorder: TdxBarLargeButton
      Action = dxRichEditControlToggleTableCellsBottomBorder
      Category = 32
      SyncImageIndex = False
      ImageIndex = 136
    end
    object dxBarLargeButtonTopBorder: TdxBarLargeButton
      Action = dxRichEditControlToggleTableCellsTopBorder
      Category = 32
      SyncImageIndex = False
      ImageIndex = 137
    end
    object dxBarLargeButtonLeftBorder: TdxBarLargeButton
      Action = dxRichEditControlToggleTableCellsLeftBorder
      Category = 32
      SyncImageIndex = False
      ImageIndex = 138
    end
    object dxBarLargeButtonRightBorder: TdxBarLargeButton
      Action = dxRichEditControlToggleTableCellsRightBorder
      Category = 32
      SyncImageIndex = False
      ImageIndex = 139
    end
    object dxBarLargeButtonNoBorder: TdxBarLargeButton
      Action = dxRichEditControlResetTableCellsBorders
      Category = 32
      SyncImageIndex = False
      ImageIndex = 140
    end
    object dxBarLargeButtonAllBorders: TdxBarLargeButton
      Action = dxRichEditControlToggleTableCellsAllBorders
      Category = 32
      SyncImageIndex = False
      ImageIndex = 141
    end
    object dxBarLargeButtonOutsideBorders: TdxBarLargeButton
      Action = dxRichEditControlToggleTableCellsOutsideBorder
      Category = 32
      SyncImageIndex = False
      ImageIndex = 142
    end
    object dxBarLargeButtonInsideBorders: TdxBarLargeButton
      Action = dxRichEditControlToggleTableCellsInsideBorder
      Category = 32
      SyncImageIndex = False
      ImageIndex = 143
    end
    object dxBarLargeButtonInsideHorizontalBorder: TdxBarLargeButton
      Action = dxRichEditControlToggleTableCellsInsideHorizontalBorder
      Category = 32
      SyncImageIndex = False
      ImageIndex = 144
    end
    object dxBarLargeButtonInsideVerticalBorder: TdxBarLargeButton
      Action = dxRichEditControlToggleTableCellsInsideVerticalBorder
      Category = 32
      SyncImageIndex = False
      ImageIndex = 145
    end
    object dxRibbonColorGalleryItemShapeFill: TdxRibbonColorGalleryItem
      Action = dxRichEditControlChangeFloatingObjectFillColor
      Category = 33
    end
    object dxRibbonColorGalleryItemShapeOutline: TdxRibbonColorGalleryItem
      Action = dxRichEditControlChangeFloatingObjectOutlineColor
      Category = 33
    end
    object dxBarSubItem10: TdxBarSubItem
      Caption = 'Wrap Text'
      Category = 34
      Visible = ivAlways
      ImageIndex = 148
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonSquare'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonTight'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonThrough'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonTopAndBottom'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonBehindText'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonInFrontOfText'
        end>
    end
    object dxBarLargeButtonSquare: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectSquareTextWrapType
      Category = 34
      SyncImageIndex = False
      ImageIndex = 149
    end
    object dxBarLargeButtonTight: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectTightTextWrapType
      Category = 34
      SyncImageIndex = False
      ImageIndex = 150
    end
    object dxBarLargeButtonThrough: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectThroughTextWrapType
      Category = 34
      SyncImageIndex = False
      ImageIndex = 151
    end
    object dxBarLargeButtonTopAndBottom: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectTopAndBottomTextWrapType
      Category = 34
      SyncImageIndex = False
      ImageIndex = 152
    end
    object dxBarLargeButtonBehindText: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectBehindTextWrapType
      Category = 34
      SyncImageIndex = False
      ImageIndex = 153
    end
    object dxBarLargeButtonInFrontOfText: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectInFrontOfTextWrapType
      Category = 34
      SyncImageIndex = False
      ImageIndex = 154
    end
    object dxBarSubItem11: TdxBarSubItem
      Caption = 'Position'
      Category = 34
      Visible = ivAlways
      ImageIndex = 155
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonTopLeft'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonTopCenter'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonTopRight'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonMiddleLeft'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonMiddleCenter'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonMiddleRight'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonBottomLeft'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonBottomCenter'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonBottomRight'
        end>
    end
    object dxBarLargeButtonTopLeft: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectTopLeftAlignment
      Category = 34
      SyncImageIndex = False
      ImageIndex = 156
    end
    object dxBarLargeButtonTopCenter: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectTopCenterAlignment
      Category = 34
      SyncImageIndex = False
      ImageIndex = 157
    end
    object dxBarLargeButtonTopRight: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectTopRightAlignment
      Category = 34
      SyncImageIndex = False
      ImageIndex = 158
    end
    object dxBarLargeButtonMiddleLeft: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectMiddleLeftAlignment
      Category = 34
      SyncImageIndex = False
      ImageIndex = 159
    end
    object dxBarLargeButtonMiddleCenter: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectMiddleCenterAlignment
      Category = 34
      SyncImageIndex = False
      ImageIndex = 160
    end
    object dxBarLargeButtonMiddleRight: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectMiddleRightAlignment
      Category = 34
      SyncImageIndex = False
      ImageIndex = 161
    end
    object dxBarLargeButtonBottomLeft: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectBottomLeftAlignment
      Category = 34
      SyncImageIndex = False
      ImageIndex = 162
    end
    object dxBarLargeButtonBottomCenter: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectBottomCenterAlignment
      Category = 34
      SyncImageIndex = False
      ImageIndex = 163
    end
    object dxBarLargeButtonBottomRight: TdxBarLargeButton
      Action = dxRichEditControlSetFloatingObjectBottomRightAlignment
      Category = 34
      SyncImageIndex = False
      ImageIndex = 164
    end
    object dxBarSubItem12: TdxBarSubItem
      Caption = 'Bring To Front'
      Category = 34
      Visible = ivAlways
      ImageIndex = 165
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonBringForward'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonBringToFront'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonBringInFrontOfText'
        end>
    end
    object dxBarLargeButtonBringForward: TdxBarLargeButton
      Action = dxRichEditControlFloatingObjectBringForward
      Category = 34
      SyncImageIndex = False
      ImageIndex = 166
    end
    object dxBarLargeButtonBringToFront: TdxBarLargeButton
      Action = dxRichEditControlFloatingObjectBringToFront
      Category = 34
      SyncImageIndex = False
      ImageIndex = 167
    end
    object dxBarLargeButtonBringInFrontOfText: TdxBarLargeButton
      Action = dxRichEditControlFloatingObjectBringInFrontOfText
      Category = 34
      SyncImageIndex = False
      ImageIndex = 168
    end
    object dxBarSubItem13: TdxBarSubItem
      Caption = 'Send To Back'
      Category = 34
      Visible = ivAlways
      ImageIndex = 169
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButtonSendBackward'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonSendToBack'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButtonSendBehindText'
        end>
    end
    object dxBarLargeButtonSendBackward: TdxBarLargeButton
      Action = dxRichEditControlFloatingObjectSendBackward
      Category = 34
      SyncImageIndex = False
      ImageIndex = 170
    end
    object dxBarLargeButtonSendToBack: TdxBarLargeButton
      Action = dxRichEditControlFloatingObjectSendToBack
      Category = 34
      SyncImageIndex = False
      ImageIndex = 171
    end
    object dxBarLargeButtonSendBehindText: TdxBarLargeButton
      Action = dxRichEditControlFloatingObjectSendBehindText
      Category = 34
      SyncImageIndex = False
      ImageIndex = 172
    end
    object dxBarLargeButtonPrint: TdxBarLargeButton
      Action = dxRichEditControlShowPrintForm
      Category = 35
      SyncImageIndex = False
      ImageIndex = 173
    end
    object dxBarLargeButtonPrintPreview: TdxBarLargeButton
      Action = dxRichEditControlShowPrintPreviewForm
      Category = 35
      SyncImageIndex = False
      ImageIndex = 174
    end
    object dxBarLargeButtonPageSetup: TdxBarLargeButton
      Action = dxRichEditControlShowPageSetupForm
      Category = 35
      SyncImageIndex = False
      ImageIndex = 175
    end
  end
  object ActionList1: TActionList
    Images = cxImageList1
    Left = 512
    Top = 152
    object dxRichEditControlNewDocument: TdxRichEditControlNewDocument
      Category = 'DevExpress RichEdit Control.File.Common'
      ImageIndex = 0
    end
    object dxRichEditControlLoadDocument: TdxRichEditControlLoadDocument
      Category = 'DevExpress RichEdit Control.File.Common'
      ImageIndex = 1
    end
    object dxRichEditControlSaveDocument: TdxRichEditControlSaveDocument
      Category = 'DevExpress RichEdit Control.File.Common'
      ImageIndex = 2
    end
    object dxRichEditControlSaveDocumentAs: TdxRichEditControlSaveDocumentAs
      Category = 'DevExpress RichEdit Control.File.Common'
      ImageIndex = 3
    end
    object dxRichEditControlPasteSelection: TdxRichEditControlPasteSelection
      Category = 'DevExpress RichEdit Control.Home.Clipboard'
      ImageIndex = 4
    end
    object dxRichEditControlCutSelection: TdxRichEditControlCutSelection
      Category = 'DevExpress RichEdit Control.Home.Clipboard'
      ImageIndex = 5
    end
    object dxRichEditControlCopySelection: TdxRichEditControlCopySelection
      Category = 'DevExpress RichEdit Control.Home.Clipboard'
      ImageIndex = 6
    end
    object dxRichEditControlSelectAll: TdxRichEditControlSelectAll
      Category = 'DevExpress RichEdit Control.Home.Clipboard'
      ImageIndex = 7
    end
    object dxRichEditControlChangeFontName: TdxRichEditControlChangeFontName
      Category = 'DevExpress RichEdit Control.Home.Font'
      ImageIndex = 8
    end
    object dxRichEditControlChangeFontSize: TdxRichEditControlChangeFontSize
      Category = 'DevExpress RichEdit Control.Home.Font'
      ImageIndex = 9
    end
    object dxRichEditControlIncreaseFontSize: TdxRichEditControlIncreaseFontSize
      Category = 'DevExpress RichEdit Control.Home.Font'
      ImageIndex = 10
    end
    object dxRichEditControlDecreaseFontSize: TdxRichEditControlDecreaseFontSize
      Category = 'DevExpress RichEdit Control.Home.Font'
      ImageIndex = 11
    end
    object dxRichEditControlTextUpperCase: TdxRichEditControlTextUpperCase
      Category = 'DevExpress RichEdit Control.Home.Font'
    end
    object dxRichEditControlTextLowerCase: TdxRichEditControlTextLowerCase
      Category = 'DevExpress RichEdit Control.Home.Font'
    end
    object dxRichEditControlToggleTextCase: TdxRichEditControlToggleTextCase
      Category = 'DevExpress RichEdit Control.Home.Font'
    end
    object dxRichEditControlToggleFontBold: TdxRichEditControlToggleFontBold
      Category = 'DevExpress RichEdit Control.Home.Font'
      ImageIndex = 13
    end
    object dxRichEditControlToggleFontItalic: TdxRichEditControlToggleFontItalic
      Category = 'DevExpress RichEdit Control.Home.Font'
      ImageIndex = 14
    end
    object dxRichEditControlToggleFontUnderline: TdxRichEditControlToggleFontUnderline
      Category = 'DevExpress RichEdit Control.Home.Font'
      ImageIndex = 15
    end
    object dxRichEditControlToggleFontDoubleUnderline: TdxRichEditControlToggleFontDoubleUnderline
      Category = 'DevExpress RichEdit Control.Home.Font'
      ImageIndex = 16
    end
    object dxRichEditControlToggleFontStrikeout: TdxRichEditControlToggleFontStrikeout
      Category = 'DevExpress RichEdit Control.Home.Font'
      ImageIndex = 17
    end
    object dxRichEditControlToggleFontDoubleStrikeout: TdxRichEditControlToggleFontDoubleStrikeout
      Category = 'DevExpress RichEdit Control.Home.Font'
      ImageIndex = 18
    end
    object dxRichEditControlToggleFontSubscript: TdxRichEditControlToggleFontSubscript
      Category = 'DevExpress RichEdit Control.Home.Font'
      ImageIndex = 19
    end
    object dxRichEditControlToggleFontSuperscript: TdxRichEditControlToggleFontSuperscript
      Category = 'DevExpress RichEdit Control.Home.Font'
      ImageIndex = 20
    end
    object dxRichEditControlTextHighlight: TdxRichEditControlTextHighlight
      Category = 'DevExpress RichEdit Control.Home.Font'
      ImageIndex = 21
    end
    object dxRichEditControlChangeFontColor: TdxRichEditControlChangeFontColor
      Category = 'DevExpress RichEdit Control.Home.Font'
      ImageIndex = 22
    end
    object dxRichEditControlToggleBulletedList: TdxRichEditControlToggleBulletedList
      Category = 'DevExpress RichEdit Control.Home.Paragraph'
      ImageIndex = 23
    end
    object dxRichEditControlToggleSimpleNumberingList: TdxRichEditControlToggleSimpleNumberingList
      Category = 'DevExpress RichEdit Control.Home.Paragraph'
      ImageIndex = 24
    end
    object dxRichEditControlToggleMultiLevelList: TdxRichEditControlToggleMultiLevelList
      Category = 'DevExpress RichEdit Control.Home.Paragraph'
      ImageIndex = 25
    end
    object dxRichEditControlDecrementIndent: TdxRichEditControlDecrementIndent
      Category = 'DevExpress RichEdit Control.Home.Paragraph'
      ImageIndex = 26
    end
    object dxRichEditControlIncrementIndent: TdxRichEditControlIncrementIndent
      Category = 'DevExpress RichEdit Control.Home.Paragraph'
      ImageIndex = 27
    end
    object dxRichEditControlToggleShowWhitespace: TdxRichEditControlToggleShowWhitespace
      Category = 'DevExpress RichEdit Control.Home.Paragraph'
      ImageIndex = 28
    end
    object dxRichEditControlToggleParagraphAlignmentLeft: TdxRichEditControlToggleParagraphAlignmentLeft
      Category = 'DevExpress RichEdit Control.Home.Paragraph'
      ImageIndex = 29
    end
    object dxRichEditControlToggleParagraphAlignmentCenter: TdxRichEditControlToggleParagraphAlignmentCenter
      Category = 'DevExpress RichEdit Control.Home.Paragraph'
      ImageIndex = 30
    end
    object dxRichEditControlToggleParagraphAlignmentRight: TdxRichEditControlToggleParagraphAlignmentRight
      Category = 'DevExpress RichEdit Control.Home.Paragraph'
      ImageIndex = 31
    end
    object dxRichEditControlToggleParagraphAlignmentJustify: TdxRichEditControlToggleParagraphAlignmentJustify
      Category = 'DevExpress RichEdit Control.Home.Paragraph'
      ImageIndex = 32
    end
    object dxRichEditControlSetSingleParagraphSpacing: TdxRichEditControlSetSingleParagraphSpacing
      Category = 'DevExpress RichEdit Control.Home.Paragraph'
    end
    object dxRichEditControlSetSesquialteralParagraphSpacing: TdxRichEditControlSetSesquialteralParagraphSpacing
      Category = 'DevExpress RichEdit Control.Home.Paragraph'
    end
    object dxRichEditControlSetDoubleParagraphSpacing: TdxRichEditControlSetDoubleParagraphSpacing
      Category = 'DevExpress RichEdit Control.Home.Paragraph'
    end
    object dxRichEditControlShowParagraphForm: TdxRichEditControlShowParagraphForm
      Category = 'DevExpress RichEdit Control.Home.Paragraph'
      ImageIndex = 34
    end
    object dxRichEditControlQuickStylesGallery: TdxRichEditControlQuickStylesGallery
      Category = 'DevExpress RichEdit Control.Home.Styles'
      ImageIndex = 35
      GalleryGroup = dxRibbonGalleryItemQuickStylesGroup1
    end
    object dxRichEditControlSearchFind: TdxRichEditControlSearchFind
      Category = 'DevExpress RichEdit Control.Home.Editing'
      ImageIndex = 36
    end
    object dxRichEditControlSearchReplace: TdxRichEditControlSearchReplace
      Category = 'DevExpress RichEdit Control.Home.Editing'
      ImageIndex = 37
    end
    object dxRichEditControlUndo: TdxRichEditControlUndo
      Category = 'DevExpress RichEdit Control.Home.Editing'
      ImageIndex = 38
    end
    object dxRichEditControlRedo: TdxRichEditControlRedo
      Category = 'DevExpress RichEdit Control.Home.Editing'
      ImageIndex = 39
    end
    object dxRichEditControlInsertPageBreak: TdxRichEditControlInsertPageBreak
      Category = 'DevExpress RichEdit Control.Insert.Pages'
      ImageIndex = 40
    end
    object dxRichEditControlShowInsertTableForm: TdxRichEditControlShowInsertTableForm
      Category = 'DevExpress RichEdit Control.Insert.Tables'
      ImageIndex = 41
    end
    object dxRichEditControlInsertPicture: TdxRichEditControlInsertPicture
      Category = 'DevExpress RichEdit Control.Insert.Illustrations'
      ImageIndex = 42
    end
    object dxRichEditControlInsertFloatingObjectPicture: TdxRichEditControlInsertFloatingObjectPicture
      Category = 'DevExpress RichEdit Control.Insert.Illustrations'
      ImageIndex = 43
    end
    object dxRichEditControlShowBookmarkForm: TdxRichEditControlShowBookmarkForm
      Category = 'DevExpress RichEdit Control.Insert.Links'
      ImageIndex = 44
    end
    object dxRichEditControlShowHyperlinkForm: TdxRichEditControlShowHyperlinkForm
      Category = 'DevExpress RichEdit Control.Insert.Links'
      ImageIndex = 45
    end
    object dxRichEditControlEditPageHeader: TdxRichEditControlEditPageHeader
      Category = 'DevExpress RichEdit Control.Insert.Header & Footer'
      ImageIndex = 46
    end
    object dxRichEditControlEditPageFooter: TdxRichEditControlEditPageFooter
      Category = 'DevExpress RichEdit Control.Insert.Header & Footer'
      ImageIndex = 47
    end
    object dxRichEditControlInsertPageNumberField: TdxRichEditControlInsertPageNumberField
      Category = 'DevExpress RichEdit Control.Insert.Header & Footer'
      ImageIndex = 48
    end
    object dxRichEditControlInsertPageCountField: TdxRichEditControlInsertPageCountField
      Category = 'DevExpress RichEdit Control.Insert.Header & Footer'
      ImageIndex = 49
    end
    object dxRichEditControlInsertTextBox: TdxRichEditControlInsertTextBox
      Category = 'DevExpress RichEdit Control.Insert.Text'
      ImageIndex = 50
    end
    object dxRichEditControlShowSymbolForm: TdxRichEditControlShowSymbolForm
      Category = 'DevExpress RichEdit Control.Insert.Symbols'
      ImageIndex = 51
    end
    object dxRichEditControlPageMarginsGallery: TdxRichEditControlPageMarginsGallery
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
      ImageIndex = 52
      GalleryGroup = dxRibbonMarginsGalleryItemMarginsGroup1
    end
    object dxRichEditControlShowPageMarginsSetupForm: TdxRichEditControlShowPageMarginsSetupForm
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
      ImageIndex = 53
    end
    object dxRichEditControlSetPortraitPageOrientation: TdxRichEditControlSetPortraitPageOrientation
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
      ImageIndex = 55
    end
    object dxRichEditControlSetLandscapePageOrientation: TdxRichEditControlSetLandscapePageOrientation
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
      ImageIndex = 56
    end
    object dxRichEditControlPaperSizeGallery: TdxRichEditControlPaperSizeGallery
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
      ImageIndex = 57
      GalleryGroup = dxRibbonGalleryItemSizeGroup1
    end
    object dxRichEditControlShowPagePaperSetupForm: TdxRichEditControlShowPagePaperSetupForm
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
      ImageIndex = 58
    end
    object dxRichEditControlSetSectionOneColumn: TdxRichEditControlSetSectionOneColumn
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
      ImageIndex = 60
    end
    object dxRichEditControlSetSectionTwoColumns: TdxRichEditControlSetSectionTwoColumns
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
      ImageIndex = 61
    end
    object dxRichEditControlSetSectionThreeColumns: TdxRichEditControlSetSectionThreeColumns
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
      ImageIndex = 62
    end
    object dxRichEditControlShowColumnsSetupForm: TdxRichEditControlShowColumnsSetupForm
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
      ImageIndex = 63
    end
    object dxRichEditControlInsertColumnBreak: TdxRichEditControlInsertColumnBreak
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
      ImageIndex = 65
    end
    object dxRichEditControlInsertSectionBreakNextPage: TdxRichEditControlInsertSectionBreakNextPage
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
      ImageIndex = 66
    end
    object dxRichEditControlInsertSectionBreakEvenPage: TdxRichEditControlInsertSectionBreakEvenPage
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
      ImageIndex = 67
    end
    object dxRichEditControlInsertSectionBreakOddPage: TdxRichEditControlInsertSectionBreakOddPage
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
      ImageIndex = 68
    end
    object dxRichEditControlSetSectionLineNumberingNone: TdxRichEditControlSetSectionLineNumberingNone
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
    end
    object dxRichEditControlSetSectionLineNumberingContinuous: TdxRichEditControlSetSectionLineNumberingContinuous
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
    end
    object dxRichEditControlSetSectionLineNumberingRestartNewPage: TdxRichEditControlSetSectionLineNumberingRestartNewPage
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
    end
    object dxRichEditControlSetSectionLineNumberingRestartNewSection: TdxRichEditControlSetSectionLineNumberingRestartNewSection
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
    end
    object dxRichEditControlShowLineNumberingForm: TdxRichEditControlShowLineNumberingForm
      Category = 'DevExpress RichEdit Control.Page Layout.Page Setup'
    end
    object dxRichEditControlChangePageColor: TdxRichEditControlChangePageColor
      Category = 'DevExpress RichEdit Control.Page Layout.Background'
      ImageIndex = 70
    end
    object dxRichEditControlInsertTableOfContents: TdxRichEditControlInsertTableOfContents
      Category = 'DevExpress RichEdit Control.References.Table of Contents'
      ImageIndex = 71
    end
    object dxRichEditControlUpdateTableOfContents: TdxRichEditControlUpdateTableOfContents
      Category = 'DevExpress RichEdit Control.References.Table of Contents'
      ImageIndex = 72
    end
    object dxRichEditControlAddParagraphsToTableOfContentsPlaceholder: TdxRichEditControlAddParagraphsToTableOfContentsPlaceholder
      Category = 'DevExpress RichEdit Control.References.Table of Contents'
      ImageIndex = 73
    end
    object dxRichEditControlTableOfContentsSetParagraphBodyTextLevel: TdxRichEditControlTableOfContentsSetParagraphBodyTextLevel
      Category = 'DevExpress RichEdit Control.References.Table of Contents'
    end
    object dxRichEditControlTableOfContentsSetParagraphHeading1Level: TdxRichEditControlTableOfContentsSetParagraphHeading1Level
      Category = 'DevExpress RichEdit Control.References.Table of Contents'
    end
    object dxRichEditControlTableOfContentsSetParagraphHeading2Level: TdxRichEditControlTableOfContentsSetParagraphHeading2Level
      Category = 'DevExpress RichEdit Control.References.Table of Contents'
    end
    object dxRichEditControlTableOfContentsSetParagraphHeading3Level: TdxRichEditControlTableOfContentsSetParagraphHeading3Level
      Category = 'DevExpress RichEdit Control.References.Table of Contents'
    end
    object dxRichEditControlTableOfContentsSetParagraphHeading4Level: TdxRichEditControlTableOfContentsSetParagraphHeading4Level
      Category = 'DevExpress RichEdit Control.References.Table of Contents'
    end
    object dxRichEditControlTableOfContentsSetParagraphHeading5Level: TdxRichEditControlTableOfContentsSetParagraphHeading5Level
      Category = 'DevExpress RichEdit Control.References.Table of Contents'
    end
    object dxRichEditControlTableOfContentsSetParagraphHeading6Level: TdxRichEditControlTableOfContentsSetParagraphHeading6Level
      Category = 'DevExpress RichEdit Control.References.Table of Contents'
    end
    object dxRichEditControlTableOfContentsSetParagraphHeading7Level: TdxRichEditControlTableOfContentsSetParagraphHeading7Level
      Category = 'DevExpress RichEdit Control.References.Table of Contents'
    end
    object dxRichEditControlTableOfContentsSetParagraphHeading8Level: TdxRichEditControlTableOfContentsSetParagraphHeading8Level
      Category = 'DevExpress RichEdit Control.References.Table of Contents'
    end
    object dxRichEditControlTableOfContentsSetParagraphHeading9Level: TdxRichEditControlTableOfContentsSetParagraphHeading9Level
      Category = 'DevExpress RichEdit Control.References.Table of Contents'
    end
    object dxRichEditControlInsertCaptionPlaceholder: TdxRichEditControlInsertCaptionPlaceholder
      Category = 'DevExpress RichEdit Control.References.Captions'
      ImageIndex = 74
    end
    object dxRichEditControlInsertFigureCaption: TdxRichEditControlInsertFigureCaption
      Category = 'DevExpress RichEdit Control.References.Captions'
      ImageIndex = 75
    end
    object dxRichEditControlInsertTableCaption: TdxRichEditControlInsertTableCaption
      Category = 'DevExpress RichEdit Control.References.Captions'
      ImageIndex = 76
    end
    object dxRichEditControlInsertEquationCaption: TdxRichEditControlInsertEquationCaption
      Category = 'DevExpress RichEdit Control.References.Captions'
      ImageIndex = 77
    end
    object dxRichEditControlInsertTableOfFiguresPlaceholder: TdxRichEditControlInsertTableOfFiguresPlaceholder
      Category = 'DevExpress RichEdit Control.References.Captions'
      ImageIndex = 78
    end
    object dxRichEditControlInsertTableOfFigures: TdxRichEditControlInsertTableOfFigures
      Category = 'DevExpress RichEdit Control.References.Captions'
      ImageIndex = 79
    end
    object dxRichEditControlInsertTableOfTables: TdxRichEditControlInsertTableOfTables
      Category = 'DevExpress RichEdit Control.References.Captions'
      ImageIndex = 80
    end
    object dxRichEditControlInsertTableOfEquations: TdxRichEditControlInsertTableOfEquations
      Category = 'DevExpress RichEdit Control.References.Captions'
      ImageIndex = 81
    end
    object dxRichEditControlUpdateTableOfFigures: TdxRichEditControlUpdateTableOfFigures
      Category = 'DevExpress RichEdit Control.References.Captions'
      ImageIndex = 82
    end
    object dxRichEditControlShowInsertMergeFieldForm: TdxRichEditControlShowInsertMergeFieldForm
      Category = 'DevExpress RichEdit Control.Mail Merge.Mail Merge'
      ImageIndex = 83
    end
    object dxRichEditControlShowAllFieldCodes: TdxRichEditControlShowAllFieldCodes
      Category = 'DevExpress RichEdit Control.Mail Merge.Mail Merge'
      ImageIndex = 84
    end
    object dxRichEditControlShowAllFieldResults: TdxRichEditControlShowAllFieldResults
      Category = 'DevExpress RichEdit Control.Mail Merge.Mail Merge'
      ImageIndex = 85
    end
    object dxRichEditControlToggleViewMergedData: TdxRichEditControlToggleViewMergedData
      Category = 'DevExpress RichEdit Control.Mail Merge.Mail Merge'
      ImageIndex = 86
    end
    object dxRichEditControlCheckSpelling: TdxRichEditControlCheckSpelling
      Category = 'DevExpress RichEdit Control.Review.Proofing'
      ImageIndex = 87
    end
    object dxRichEditControlProtectDocument: TdxRichEditControlProtectDocument
      Category = 'DevExpress RichEdit Control.Review.Protect'
      ImageIndex = 88
    end
    object dxRichEditControlUnprotectDocument: TdxRichEditControlUnprotectDocument
      Category = 'DevExpress RichEdit Control.Review.Protect'
      ImageIndex = 89
    end
    object dxRichEditControlShowRangeEditingPermissions: TdxRichEditControlShowRangeEditingPermissions
      Category = 'DevExpress RichEdit Control.Review.Protect'
      ImageIndex = 90
    end
    object dxRichEditControlEncryptDocument: TdxRichEditControlEncryptDocument
      Category = 'DevExpress RichEdit Control.Review.Protect'
      ImageIndex = 91
    end
    object dxRichEditControlSwitchToSimpleView: TdxRichEditControlSwitchToSimpleView
      Category = 'DevExpress RichEdit Control.View.Document Views'
      ImageIndex = 92
    end
    object dxRichEditControlSwitchToDraftView: TdxRichEditControlSwitchToDraftView
      Category = 'DevExpress RichEdit Control.View.Document Views'
      ImageIndex = 93
    end
    object dxRichEditControlSwitchToPrintLayoutView: TdxRichEditControlSwitchToPrintLayoutView
      Category = 'DevExpress RichEdit Control.View.Document Views'
      ImageIndex = 94
    end
    object dxRichEditControlToggleShowHorizontalRuler: TdxRichEditControlToggleShowHorizontalRuler
      Category = 'DevExpress RichEdit Control.View.Show'
      ImageIndex = 95
    end
    object dxRichEditControlToggleShowVerticalRuler: TdxRichEditControlToggleShowVerticalRuler
      Category = 'DevExpress RichEdit Control.View.Show'
      ImageIndex = 96
    end
    object dxRichEditControlZoomOut: TdxRichEditControlZoomOut
      Category = 'DevExpress RichEdit Control.View.Zoom'
      ImageIndex = 97
    end
    object dxRichEditControlZoomIn: TdxRichEditControlZoomIn
      Category = 'DevExpress RichEdit Control.View.Zoom'
      ImageIndex = 98
    end
    object dxRichEditControlGoToPageHeader: TdxRichEditControlGoToPageHeader
      Category = 'DevExpress RichEdit Control.Header & Footer Design.Navigation'
      ImageIndex = 99
    end
    object dxRichEditControlGoToPageFooter: TdxRichEditControlGoToPageFooter
      Category = 'DevExpress RichEdit Control.Header & Footer Design.Navigation'
      ImageIndex = 100
    end
    object dxRichEditControlGoToNextPageHeaderFooter: TdxRichEditControlGoToNextPageHeaderFooter
      Category = 'DevExpress RichEdit Control.Header & Footer Design.Navigation'
      ImageIndex = 101
    end
    object dxRichEditControlGoToPreviousPageHeaderFooter: TdxRichEditControlGoToPreviousPageHeaderFooter
      Category = 'DevExpress RichEdit Control.Header & Footer Design.Navigation'
      ImageIndex = 102
    end
    object dxRichEditControlToggleHeaderFooterLinkToPrevious: TdxRichEditControlToggleHeaderFooterLinkToPrevious
      Category = 'DevExpress RichEdit Control.Header & Footer Design.Navigation'
      ImageIndex = 103
    end
    object dxRichEditControlToggleDifferentFirstPage: TdxRichEditControlToggleDifferentFirstPage
      Category = 'DevExpress RichEdit Control.Header & Footer Design.Options'
      ImageIndex = 104
    end
    object dxRichEditControlToggleDifferentOddAndEvenPages: TdxRichEditControlToggleDifferentOddAndEvenPages
      Category = 'DevExpress RichEdit Control.Header & Footer Design.Options'
      ImageIndex = 105
    end
    object dxRichEditControlClosePageHeaderFooter: TdxRichEditControlClosePageHeaderFooter
      Category = 'DevExpress RichEdit Control.Header & Footer Design.Close'
      ImageIndex = 106
    end
    object dxRichEditControlToggleShowTableGridLines: TdxRichEditControlToggleShowTableGridLines
      Category = 'DevExpress RichEdit Control.Table Layout.Table'
      ImageIndex = 107
    end
    object dxRichEditControlShowTablePropertiesForm: TdxRichEditControlShowTablePropertiesForm
      Category = 'DevExpress RichEdit Control.Table Layout.Table'
      ImageIndex = 108
    end
    object dxRichEditControlShowDeleteTableCellsForm: TdxRichEditControlShowDeleteTableCellsForm
      Category = 'DevExpress RichEdit Control.Table Layout.Row & Columns'
      ImageIndex = 110
    end
    object dxRichEditControlDeleteTableColumns: TdxRichEditControlDeleteTableColumns
      Category = 'DevExpress RichEdit Control.Table Layout.Row & Columns'
      ImageIndex = 111
    end
    object dxRichEditControlDeleteTableRows: TdxRichEditControlDeleteTableRows
      Category = 'DevExpress RichEdit Control.Table Layout.Row & Columns'
      ImageIndex = 112
    end
    object dxRichEditControlDeleteTable: TdxRichEditControlDeleteTable
      Category = 'DevExpress RichEdit Control.Table Layout.Row & Columns'
      ImageIndex = 113
    end
    object dxRichEditControlInsertTableRowAbove: TdxRichEditControlInsertTableRowAbove
      Category = 'DevExpress RichEdit Control.Table Layout.Row & Columns'
      ImageIndex = 114
    end
    object dxRichEditControlInsertTableRowBelow: TdxRichEditControlInsertTableRowBelow
      Category = 'DevExpress RichEdit Control.Table Layout.Row & Columns'
      ImageIndex = 115
    end
    object dxRichEditControlInsertTableColumnToTheLeft: TdxRichEditControlInsertTableColumnToTheLeft
      Category = 'DevExpress RichEdit Control.Table Layout.Row & Columns'
      ImageIndex = 116
    end
    object dxRichEditControlInsertTableColumnToTheRight: TdxRichEditControlInsertTableColumnToTheRight
      Category = 'DevExpress RichEdit Control.Table Layout.Row & Columns'
      ImageIndex = 117
    end
    object dxRichEditControlMergeTableCells: TdxRichEditControlMergeTableCells
      Category = 'DevExpress RichEdit Control.Table Layout.Merge'
      ImageIndex = 118
    end
    object dxRichEditControlShowSplitTableCellsForm: TdxRichEditControlShowSplitTableCellsForm
      Category = 'DevExpress RichEdit Control.Table Layout.Merge'
      ImageIndex = 119
    end
    object dxRichEditControlSplitTable: TdxRichEditControlSplitTable
      Category = 'DevExpress RichEdit Control.Table Layout.Merge'
      ImageIndex = 120
    end
    object dxRichEditControlToggleTableAutoFitContents: TdxRichEditControlToggleTableAutoFitContents
      Category = 'DevExpress RichEdit Control.Table Layout.Cell Size'
      ImageIndex = 122
    end
    object dxRichEditControlToggleTableAutoFitWindow: TdxRichEditControlToggleTableAutoFitWindow
      Category = 'DevExpress RichEdit Control.Table Layout.Cell Size'
      ImageIndex = 123
    end
    object dxRichEditControlToggleTableFixedColumnWidth: TdxRichEditControlToggleTableFixedColumnWidth
      Category = 'DevExpress RichEdit Control.Table Layout.Cell Size'
      ImageIndex = 124
    end
    object dxRichEditControlToggleTableCellsTopLeftAlignment: TdxRichEditControlToggleTableCellsTopLeftAlignment
      Category = 'DevExpress RichEdit Control.Table Layout.Alignment'
      ImageIndex = 125
    end
    object dxRichEditControlToggleTableCellsTopCenterAlignment: TdxRichEditControlToggleTableCellsTopCenterAlignment
      Category = 'DevExpress RichEdit Control.Table Layout.Alignment'
      ImageIndex = 126
    end
    object dxRichEditControlToggleTableCellsTopRightAlignment: TdxRichEditControlToggleTableCellsTopRightAlignment
      Category = 'DevExpress RichEdit Control.Table Layout.Alignment'
      ImageIndex = 127
    end
    object dxRichEditControlToggleTableCellsMiddleLeftAlignment: TdxRichEditControlToggleTableCellsMiddleLeftAlignment
      Category = 'DevExpress RichEdit Control.Table Layout.Alignment'
      ImageIndex = 128
    end
    object dxRichEditControlToggleTableCellsMiddleCenterAlignment: TdxRichEditControlToggleTableCellsMiddleCenterAlignment
      Category = 'DevExpress RichEdit Control.Table Layout.Alignment'
      ImageIndex = 129
    end
    object dxRichEditControlToggleTableCellsMiddleRightAlignment: TdxRichEditControlToggleTableCellsMiddleRightAlignment
      Category = 'DevExpress RichEdit Control.Table Layout.Alignment'
      ImageIndex = 130
    end
    object dxRichEditControlToggleTableCellsBottomLeftAlignment: TdxRichEditControlToggleTableCellsBottomLeftAlignment
      Category = 'DevExpress RichEdit Control.Table Layout.Alignment'
      ImageIndex = 131
    end
    object dxRichEditControlToggleTableCellsBottomCenterAlignment: TdxRichEditControlToggleTableCellsBottomCenterAlignment
      Category = 'DevExpress RichEdit Control.Table Layout.Alignment'
      ImageIndex = 132
    end
    object dxRichEditControlToggleTableCellsBottomRightAlignment: TdxRichEditControlToggleTableCellsBottomRightAlignment
      Category = 'DevExpress RichEdit Control.Table Layout.Alignment'
      ImageIndex = 133
    end
    object dxRichEditControlTableStylesGallery: TdxRichEditControlTableStylesGallery
      Category = 'DevExpress RichEdit Control.Table Design.Table Styles'
      ImageIndex = 134
      GalleryGroup = dxRibbonGalleryItemTableStylesGroup1
    end
    object dxRichEditControlToggleTableCellsBottomBorder: TdxRichEditControlToggleTableCellsBottomBorder
      Category = 'DevExpress RichEdit Control.Table Design.Table Styles'
      ImageIndex = 136
    end
    object dxRichEditControlToggleTableCellsTopBorder: TdxRichEditControlToggleTableCellsTopBorder
      Category = 'DevExpress RichEdit Control.Table Design.Table Styles'
      ImageIndex = 137
    end
    object dxRichEditControlToggleTableCellsLeftBorder: TdxRichEditControlToggleTableCellsLeftBorder
      Category = 'DevExpress RichEdit Control.Table Design.Table Styles'
      ImageIndex = 138
    end
    object dxRichEditControlToggleTableCellsRightBorder: TdxRichEditControlToggleTableCellsRightBorder
      Category = 'DevExpress RichEdit Control.Table Design.Table Styles'
      ImageIndex = 139
    end
    object dxRichEditControlResetTableCellsBorders: TdxRichEditControlResetTableCellsBorders
      Category = 'DevExpress RichEdit Control.Table Design.Table Styles'
      ImageIndex = 140
    end
    object dxRichEditControlToggleTableCellsAllBorders: TdxRichEditControlToggleTableCellsAllBorders
      Category = 'DevExpress RichEdit Control.Table Design.Table Styles'
      ImageIndex = 141
    end
    object dxRichEditControlToggleTableCellsOutsideBorder: TdxRichEditControlToggleTableCellsOutsideBorder
      Category = 'DevExpress RichEdit Control.Table Design.Table Styles'
      ImageIndex = 142
    end
    object dxRichEditControlToggleTableCellsInsideBorder: TdxRichEditControlToggleTableCellsInsideBorder
      Category = 'DevExpress RichEdit Control.Table Design.Table Styles'
      ImageIndex = 143
    end
    object dxRichEditControlToggleTableCellsInsideHorizontalBorder: TdxRichEditControlToggleTableCellsInsideHorizontalBorder
      Category = 'DevExpress RichEdit Control.Table Design.Table Styles'
      ImageIndex = 144
    end
    object dxRichEditControlToggleTableCellsInsideVerticalBorder: TdxRichEditControlToggleTableCellsInsideVerticalBorder
      Category = 'DevExpress RichEdit Control.Table Design.Table Styles'
      ImageIndex = 145
    end
    object dxRichEditControlChangeFloatingObjectFillColor: TdxRichEditControlChangeFloatingObjectFillColor
      Category = 'DevExpress RichEdit Control.Format.Shape Styles'
      ImageIndex = 146
    end
    object dxRichEditControlChangeFloatingObjectOutlineColor: TdxRichEditControlChangeFloatingObjectOutlineColor
      Category = 'DevExpress RichEdit Control.Format.Shape Styles'
      ImageIndex = 147
    end
    object dxRichEditControlSetFloatingObjectSquareTextWrapType: TdxRichEditControlSetFloatingObjectSquareTextWrapType
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 149
    end
    object dxRichEditControlSetFloatingObjectTightTextWrapType: TdxRichEditControlSetFloatingObjectTightTextWrapType
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 150
    end
    object dxRichEditControlSetFloatingObjectThroughTextWrapType: TdxRichEditControlSetFloatingObjectThroughTextWrapType
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 151
    end
    object dxRichEditControlSetFloatingObjectTopAndBottomTextWrapType: TdxRichEditControlSetFloatingObjectTopAndBottomTextWrapType
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 152
    end
    object dxRichEditControlSetFloatingObjectBehindTextWrapType: TdxRichEditControlSetFloatingObjectBehindTextWrapType
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 153
    end
    object dxRichEditControlSetFloatingObjectInFrontOfTextWrapType: TdxRichEditControlSetFloatingObjectInFrontOfTextWrapType
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 154
    end
    object dxRichEditControlSetFloatingObjectTopLeftAlignment: TdxRichEditControlSetFloatingObjectTopLeftAlignment
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 156
    end
    object dxRichEditControlSetFloatingObjectTopCenterAlignment: TdxRichEditControlSetFloatingObjectTopCenterAlignment
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 157
    end
    object dxRichEditControlSetFloatingObjectTopRightAlignment: TdxRichEditControlSetFloatingObjectTopRightAlignment
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 158
    end
    object dxRichEditControlSetFloatingObjectMiddleLeftAlignment: TdxRichEditControlSetFloatingObjectMiddleLeftAlignment
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 159
    end
    object dxRichEditControlSetFloatingObjectMiddleCenterAlignment: TdxRichEditControlSetFloatingObjectMiddleCenterAlignment
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 160
    end
    object dxRichEditControlSetFloatingObjectMiddleRightAlignment: TdxRichEditControlSetFloatingObjectMiddleRightAlignment
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 161
    end
    object dxRichEditControlSetFloatingObjectBottomLeftAlignment: TdxRichEditControlSetFloatingObjectBottomLeftAlignment
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 162
    end
    object dxRichEditControlSetFloatingObjectBottomCenterAlignment: TdxRichEditControlSetFloatingObjectBottomCenterAlignment
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 163
    end
    object dxRichEditControlSetFloatingObjectBottomRightAlignment: TdxRichEditControlSetFloatingObjectBottomRightAlignment
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 164
    end
    object dxRichEditControlFloatingObjectBringForward: TdxRichEditControlFloatingObjectBringForward
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 166
    end
    object dxRichEditControlFloatingObjectBringToFront: TdxRichEditControlFloatingObjectBringToFront
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 167
    end
    object dxRichEditControlFloatingObjectBringInFrontOfText: TdxRichEditControlFloatingObjectBringInFrontOfText
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 168
    end
    object dxRichEditControlFloatingObjectSendBackward: TdxRichEditControlFloatingObjectSendBackward
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 170
    end
    object dxRichEditControlFloatingObjectSendToBack: TdxRichEditControlFloatingObjectSendToBack
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 171
    end
    object dxRichEditControlFloatingObjectSendBehindText: TdxRichEditControlFloatingObjectSendBehindText
      Category = 'DevExpress RichEdit Control.Format.Arrange'
      ImageIndex = 172
    end
    object dxRichEditControlShowPrintForm: TdxRichEditControlShowPrintForm
      Category = 'DevExpress RichEdit Control.File.Print'
      ImageIndex = 173
    end
    object dxRichEditControlShowPrintPreviewForm: TdxRichEditControlShowPrintPreviewForm
      Category = 'DevExpress RichEdit Control.File.Print'
      ImageIndex = 174
    end
    object dxRichEditControlShowPageSetupForm: TdxRichEditControlShowPageSetupForm
      Category = 'DevExpress RichEdit Control.File.Print'
      ImageIndex = 175
    end
  end
  object cxImageList1: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    Left = 608
    Top = 152
    Bitmap = {
      494C0101B000B800040010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      000000000000360000002800000040000000D0020000010020000000000000D0
      0200000000000000000000000000000000000000000000000000000000000000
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
      0000000000000000000300000000000000000000000000000000000000000000
      00000000000000000000000000000000000B3B200486A95D0DE2D77610FFAD5F
      0DE53F23048B0000000E00000000000000000000000000000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000371E0482B1610DE800000000000000000000000000000000000000000000
      000000000000000000000000000B864A0ACAD77610FFD77610FFD77610FFD776
      10FFD77610FF8F4E0BD00000000E000000000000000000000000000000007171
      71FF0000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000666666F27171
      71FF717171FF717171FF717171FF717171FF717171FF676767F40606063F1D10
      025EA85C0DE20000000000000000000000000000000000000000000000006666
      66F2717171FF717171FF717171FF717171FF717171FF606060EC0303032F391F
      0484D77610FF311B037B00000000000000000000000000000000000000000000
      00000000000000000000391F0484D77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FF3F23048B000000000000000000000000000000007171
      71FF00000000717171FF717171FF717171FF00000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      00000000000000000000000000000000000000000000000000001D10025ECF72
      10FA1D10025E0000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000391F0484D776
      10FF321C037C0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000704
      0031D77610FFD77610FFAD5F0DE500000000444444C6717171FF717171FF7171
      71FF0000000000000000000000000000000000000000717171FF717171FF7171
      71FF4A4A4ACE0000000000000000000000000000000000000000717171FF0000
      0000000000000000000747270593C36B0FF3C56C0FF4673908B1CF7210FA1D10
      025E0606063F0000000000000000000000000000000000000000000000007171
      71FF00000000000000000402002584480AC8D47410FDA3590DDED77610FF321C
      037C0303032F000000000000000000000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF666666F20000
      0000D77610FFD77610FFD77610FF00000000717171FF717171FF717171FF7171
      71FF00000000717171FF717171FF717171FF00000000717171FF717171FF7171
      71FF717171FF0000000000000000000000000000000000000000717171FF0000
      00000000000044250590653808AF01000014010000125E3407A9663808B00000
      0000676767F40000000000000000000000000000000000000000000000007171
      71FF00000000000000007E4509C3D77610FFCD7010F9D77610FF9F570CDB0000
      0000606060EC000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000D77610FFD77610FFA85C0DE200000000717171FF717171FF717171FF7171
      71FF0000000000000000000000000000000000000000717171FF717171FF7171
      71FF717171FF0000000000000000000000000000000000000000717171FF0000
      000000000000B9650EED0201001A000000000000000001000013C36C0FF30000
      0000717171FF0000000000000000000000000000000000000000000000007171
      71FF0000000000000000BE690FF0160C015301000014D17310FCD37410FD0000
      0000717171FF000000000000000000000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF00000000717171FF0000
      0000D77610FFD77610FF3A20048500000000717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF0000000000000000000000000000000000000000717171FF0000
      000000000000B6640DEB0201001D000000000000000001000015C36B0FF30000
      0000717171FF0000000000000000000000000000000000000000000000007171
      71FF00000000000000000804003200000000160C0153D77610FF84480AC80000
      0000717171FF000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000D77610FF83480AC70000000A00000000717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF676767F41A1A1A7B0101
      011F000000010000000000000000000000000000000000000000717171FF0000
      0000000000004023048B6C3C08B50201001C0201001A653808AF472705930000
      0000717171FF0000000000000000000000000000000000000000000000007171
      71FF00000000000000000000000008040032BE690FF07E4509C3040200250000
      0000717171FF000000000000000000000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF00000000717171FF0000
      0000361E0481000000090000000000000000717171FF717171FF0000000D0000
      00000000000000000000000000000000000000000000000000000414005C1972
      02DA229B02FE197402DC04160062000000000000000000000000717171FF0000
      000000000000000000054023048BB6640EEBB8650EEC44250590000000070000
      0000717171FF0000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000717171FF000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000003F3F3FBE717171FF000000007171
      71FF00000000000000000000000000000000000000000413005A229C02FF229C
      02FF00000000229C02FF229C02FF041600620000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000007171
      71FF0000000000000000000000000000000000000000666666F2717171FF7171
      71FF555555DD000000000000000000000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF00000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF0000000000000000000000000000000000000000186C02D4229C02FF229C
      02FF0A30018F229C02FF229C02FF197402DC0000000000000000717171FF0000
      00000000000000000000000000000000000000000000666666F2717171FF7171
      71FF555555DD0000000000000000000000000000000000000000000000007171
      71FF0000000000000000000000000000000000000000717171FF717171FF5555
      55DD0101011E000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF0000000000000000000000000000000000000000209202F7229C02FF229C
      02FF030E004F09280183229C02FF229B02FE0000000000000000717171FF0000
      00000000000000000000000000000000000000000000717171FF717171FF5555
      55DD0101011E0000000000000000000000000000000000000000000000007171
      71FF0000000000000000000000000000000000000000717171FF555555DD0101
      011E00000000000000000000000000000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF00000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF0000000000000000000000000000000000000000176902D2229C02FF0A30
      018E1F8B02F100000006229C02FF197102D90000000000000000717171FF0000
      00000000000000000000000000000000000000000000717171FF555555DD0101
      011E000000000000000000000000000000000000000000000000000000006262
      62EE717171FF717171FF717171FF717171FF717171FF555555DD0101011E0000
      000000000000000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF717171FF717171FF717171FF717171FF1D1D1D8103110055229B02FE0721
      007600030028061C006D229C02FF0414005C0000000000000000626262EE7171
      71FF717171FF717171FF717171FF717171FF717171FF555555DD0101011E0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF636363EE0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000031100551769
      01D2209202F6186B02D40413005A000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000666666F2717171FF7171
      71FF717171FF717171FF717171FF696969F60000000000000000000000000000
      00000000000000000000000000000000000B3A200485A85C0DE2D77610FFAB5E
      0DE43E2204890000000D00000000000000000000000000000000000000000000
      0000000000000000000000000000666666F2717171FF717171FF717171FF7171
      71FF717171FF717171FF696969F6000000000000000000000000000000000000
      0000000000000000000000000000666666F2717171FF717171FF717171FF7171
      71FF717171FF717171FF696969F6000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000000000000000000A85490AC9D77610FFD77610FFD77610FFD776
      10FFD77610FF8C4D0BCE0000000D000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      00000000000000000000361E0481D77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FF3E220489000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      00000000000000000000717171FF00000000000000000000000000000000129F
      E5F214B1FFFF14B1FFFF14B1FFFF14B1FFFF00000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000000000009F580CDCD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFAB5E0DE4000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      00000000000000000000717171FF0000000000000000000000000000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF00000000717171FF000000000000
      0000000000000000000000000000717171FF636363EF717171FF717171FF7171
      71FF717171FF00000008C96E0FF7D77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FF0000000000000000129FE5F214B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000717171FF0000000000000000000000000000
      00000000000000000000717171FF0000000000000000129FE5F214B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000717171FF0000000000000000000000000000
      00000000000000000000717171FF0000000000000000000000000000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF00000000717171FF000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      000000000000000000009D560BDAD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFA85C0DE2000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000717171FF0000000000000000000000000000
      00000000000000000000717171FF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000717171FF0000000000000000000000000000
      00000000000000000000717171FF0000000000000000000000000000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF00000000626262EE717171FF7171
      71FF717171FF717171FF717171FF666666F2717171FF00000000717171FF7171
      71FF717171FF13131368331C037DD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FF3A200485000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000717171FF0000000000000000000000000000
      00000000000000000000717171FF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000717171FF0000000000000000000000000000
      00000000000000000000717171FF0000000000000000000000000000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF010B104100000000000000000000
      000000000000000000000000000000000000717171FF00000000000000000000
      00000000000000000000000000087E4509C3D77610FFD77610FFD77610FFD776
      10FFD77610FF85490AC90000000B000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000626262EE717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F2000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000626262EE717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F2000000000000000000000000000000000000
      00000000000000000000000000000006093114B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF000000000000000000000000717171FF00000000717171FF7171
      71FF717171FF717171FF3C3C3CBA01000017331C037D9C560CDAC96E0FF79F58
      0CDC361E04810000000A00000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF010B1041000000000000000000000000000000000000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF010B1041000000000000000000000000000000000000
      000000000000000000000000000000000000666666F2717171FF717171FF7171
      71FF717171FF717171FF696969F60000000014B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000090000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      000000000000000000000000000000000000717171FF00000000000000000000
      00000000000000000000717171FF0000000014B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF000000000000000000000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF00000000717171FF0000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      000000000000000000000000000000000000717171FF00000000000000000000
      00000000000000000000717171FF0000000014B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      000000000000000000000000000000000000717171FF00000000000000000000
      00000000000000000000717171FF0000000014B1FFFF14B1FFFF14B1FFFF14B1
      FFFF129FE5F2000000000000000000000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF00000000717171FF0000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      000000000000000000000000000000000000717171FF00000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      000000000000000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      00000000000000000000000000000000000000000000129ADEEE14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF129FE5F20000
      00000000000000000000000000000000000000000000129ADEEE14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF129FE5F20000
      000000000000000000000000000000000000717171FF00000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      000000000000000000000000000000000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF636363EE0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000626262EE717171FF717171FF7171
      71FF717171FF717171FF666666F2000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000666666F2717171FF7171
      71FF717171FF717171FF717171FF696969F6636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F2000000000000000000000000000000000000
      0000000000000000000000000000666666F2717171FF717171FF717171FF7171
      71FF717171FF717171FF696969F6000000000000000000000000000000000000
      0000000000000000000000000000666666F2717171FF717171FF717171FF7171
      71FF717171FF717171FF696969F6000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      00000000000000000000717171FF00000000000000000000000000000000129F
      E5F214B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF13A5EDF60000000000000000717171FF717171FF00000000000000000000
      000000000000000000000000000000000000000000000000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000000000000000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF0000000000000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF0000000000000000129FE5F214B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF13A5EDF60000
      00000000000000000000717171FF0000000000000000129FE5F214B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF13A5EDF60000
      00000000000000000000717171FF0000000000000000000000000000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF0000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      00000000000000000000717171FF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      00000000000000000000717171FF0000000000000000000000000000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF00000000717171FF666666F2717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      00000000000000000000717171FF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      00000000000000000000717171FF0000000000000000000000000000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000717171FF717171FF666666F2000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000717171FF717171FF666666F20000000000000000000000000000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF000000000000000000000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      000000000000000000000000000000000000666666F2717171FF0000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      000000000000000000000000000000000000717171FF000000000000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF000000000000000000000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      000000000000000000000000000000000000717171FF000000000000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      000000000000000000000000000000000000717171FF0000000000000000129A
      DEEE14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF129FE5F2000000000000000000000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      000000000000000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000129ADEEE14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF129FE5F20000
      00000000000000000000000000000000000000000000129ADEEE14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF129FE5F20000
      000000000000000000000000000000000000717171FF00000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      000000000000000000000000000000000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000626262EE717171FF717171FF7171
      71FF717171FF717171FF666666F2000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF0000000014B1FFFF14B1FFFF14B1FFFF00000000717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000014B1FFFF14B1FFFF14B1FFFF00000000000000000000
      00000000000000000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF0000000014B1FFFF14B1FFFF14B1FFFF00000000717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF0000000014B1FFFF14B1FFFF14B1FFFF00000000717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000014B1FFFF14B1FFFF14B1FFFF00000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      000000000000000000000000000000000000000000000000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF0000000014B1FFFF14B1FFFF14B1FFFF00000000717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF0000000014B1FFFF14B1FFFF14B1FFFF00000000717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000014B1FFFF14B1FFFF14B1FFFF00000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      000000000000000000000000000000000000000000000000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF0000000014B1FFFF14B1FFFF14B1FFFF00000000717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF666666F2636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF666666F2636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF666666F2636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF000000001C1C1C7F1C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F1C1C1C7F00000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000004224058ED17310FC492805954224058ED17310FC492805950000
      0000000000000000000000000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF000000001C1C1C7F1C1C
      1C7F1C1C1C7F70461BC6D37411FD76491ACA70461BC6D37411FD76491ACA1C1C
      1C7F1C1C1C7F1C1C1C7F00000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      000000000000C36C0FF3D77610FFD57510FECF7210FAD77610FFD07210FB0000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      000000000000301A0379351D037F341D037E321C037C351D037F331C037D0000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      000000000000C36C0FF3D77610FFD57510FECF7210FAD77610FFD07210FB0000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      000000000000391F0484D77610FFD77610FFD77610FFD77610FF4023048C0000
      0000000000000000000000000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF000000001C1C1C7F1C1C
      1C7F1C1C1C7F69431BC1D77610FFD77610FFD77610FFD77610FF6F461AC51C1C
      1C7F1C1C1C7F1C1C1C7F00000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      00000000000048270594D77610FFD77610FFD77610FFD77610FF512C069C0000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000001109014A351D037F351D037F351D037F351D037F140A014E0000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      00000000000048270594D77610FFD77610FFD77610FFD77610FF512C069C0000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      000010090146D77610FFD77610FF81460AC5764109BDD77610FFD77610FF140A
      014E000000000000000000000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF000000001C1C1C7F1C1C
      1C7F3F2E1DA2D77610FFD77610FF9E5C16E2975917DED77610FFD77610FF4431
      1DA61C1C1C7F1C1C1C7F00000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000717171FF00000000000000000000
      0000713E08B9D77610FFBC670EEF0603002B04020027B8650EECD77610FF7B43
      09C1000000000000000000000000717171FF717171FF00000000000000000000
      00001C0F025C351D037F2E19037701000016010000132D190375351D037F1E10
      0260000000000000000000000000717171FF717171FF00000000000000000000
      0000713E08B9D77610FFBC670EEF0603002B04020027B8650EECD77610FF7B43
      09C1000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000A95D0DE2673808B005020028000000000000000004020024633608ADB463
      0DE9000000000000000000000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF000000001C1C1C7F1C1C
      1C7FBA6914F18C5418D82F261D931C1C1C7F1C1C1C7F2C251C91895219D6C16C
      13F41C1C1C7F1C1C1C7F00000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      000000000000000000000000000000000000000000000000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF00000000717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF000000001C1C1C7F1C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F1C1C1C7F00000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF636363EE606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF636363EE606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF636363EE606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF666666F2636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF666666F2636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF666666F2636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF666666F2717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000717171FF7171
      71FF000000004224058ED17310FC492805954224058ED17310FC492805950000
      0000717171FF717171FF00000000717171FF717171FF00000000717171FF0000
      0000000000004224058ED17310FC492805954224058ED17310FC492805950000
      000000000000717171FF00000000717171FF717171FF00000000717171FF7171
      71FF000000004224058ED17310FC492805954224058ED17310FC492805950000
      0000717171FF717171FF00000000717171FF717171FF00000000717171FF7171
      71FF000000004224058ED17310FC492805954224058ED17310FC492805950000
      0000717171FF717171FF00000000717171FF717171FF00000000000000000000
      000000000000C36C0FF3D77610FFD57510FECF7210FAD77610FFD07210FB0000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      000000000000C36C0FF3D77610FFD57510FECF7210FAD77610FFD07210FB0000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      000000000000C36C0FF3D77610FFD57510FECF7210FAD77610FFD07210FB0000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      000000000000C36C0FF3D77610FFD57510FECF7210FAD77610FFD07210FB0000
      0000000000000000000000000000717171FF717171FF00000000717171FF7171
      71FF00000000391F0484D77610FFD77610FFD77610FFD77610FF4023048C0000
      0000717171FF717171FF00000000717171FF717171FF00000000717171FF0000
      000000000000391F0484D77610FFD77610FFD77610FFD77610FF4023048C0000
      000000000000717171FF00000000717171FF717171FF00000000717171FF7171
      71FF00000000391F0484D77610FFD77610FFD77610FFD77610FF4023048C0000
      0000717171FF717171FF00000000717171FF717171FF00000000717171FF7171
      71FF00000000391F0484D77610FFD77610FFD77610FFD77610FF4023048C0000
      0000717171FF717171FF00000000717171FF717171FF00000000000000000000
      00000000000048270594D77610FFD77610FFD77610FFD77610FF512C069C0000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      00000000000048270594D77610FFD77610FFD77610FFD77610FF512C069C0000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      00000000000048270594D77610FFD77610FFD77610FFD77610FF512C069C0000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      00000000000048270594D77610FFD77610FFD77610FFD77610FF512C069C0000
      0000000000000000000000000000717171FF717171FF00000000717171FF0000
      000010090146D77610FFD77610FF81460AC5764109BDD77610FFD77610FF140A
      014E00000000717171FF00000000717171FF717171FF00000000717171FF0000
      000010090146D77610FFD77610FF81460AC5764109BDD77610FFD77610FF140A
      014E00000000717171FF00000000717171FF717171FF00000000717171FF0000
      000010090146D77610FFD77610FF81460AC5764109BDD77610FFD77610FF140A
      014E00000000717171FF00000000717171FF717171FF00000000717171FF0000
      000010090146D77610FFD77610FF81460AC5764109BDD77610FFD77610FF140A
      014E00000000717171FF00000000717171FF717171FF00000000000000000000
      0000713E08B9D77610FFBC670EEF0603002B04020027B8650EECD77610FF7B43
      09C1000000000000000000000000717171FF717171FF00000000000000000000
      0000713E08B9D77610FFBC670EEF0603002B04020027B8650EECD77610FF7B43
      09C1000000000000000000000000717171FF717171FF00000000000000000000
      0000713E08B9D77610FFBC670EEF0603002B04020027B8650EECD77610FF7B43
      09C1000000000000000000000000717171FF717171FF00000000000000000000
      0000713E08B9D77610FFBC670EEF0603002B04020027B8650EECD77610FF7B43
      09C1000000000000000000000000717171FF717171FF00000000717171FF0000
      0000A95D0DE2673808B005020028000000000000000004020024633608ADB463
      0DE900000000717171FF00000000717171FF717171FF00000000717171FF0000
      0000A95D0DE2673808B005020028000000000000000004020024633608ADB463
      0DE900000000717171FF00000000717171FF717171FF00000000717171FF0000
      0000A95D0DE2673808B005020028000000000000000004020024633608ADB463
      0DE900000000717171FF00000000717171FF717171FF00000000717171FF0000
      0000A95D0DE2673808B005020028171717741A1A1A7C04020024633608ADB463
      0DE900000000717171FF00000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF00000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF636363EE606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF636363EE606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF636363EE606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF636363EE0000000000000000000000000000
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
      000000000000000000000000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F0000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F00000000717171FF000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F0000000000000000000000001C1C1C7F000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000001C1C1C7F00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000500000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF717171FF7171
      71FF717171FF00000000D77610FF321C037C0F08014400000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F0000000000000000000000001C1C1C7F000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000001C1C1C7F00000000000000000000000000000000000000000000
      0014434343C46F6F6FFD2B2B2B9E000000040000000000000000000000000502
      0028B6640EEB6E3C08B6000000000000000000000000717171FF000000000000
      00000000000000000000321C037C391F0484D77610FF391F0484000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000144B4B
      4BD0717171FF717171FF717171FF313131A80000000400000000000000002012
      0264D77610FFD37410FD000000000000000000000000717171FF000000000000
      000000000000000000000D070140D77610FFD77610FFD77610FF391F04840000
      00000000000000000000000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF0000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F00000000717171FF000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000000000000000000000000000144B4B4BD07171
      71FF717171FF717171FF717171FF717171FF313131A80000000400000000321C
      037CD77610FF90500BD1000000000000000000000000717171FF000000000000
      0000000000000000000000000000321C037CD77610FFD77610FFD77610FF391F
      0484000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000000000000000000000000000000000003D3D3DBB717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF2F2F2FA5000000006839
      08B1D77610FF23130267000000000000000000000000717171FF000000000000
      000000000000000000000000000000000000321C037CD77610FFD77610FFD776
      10FF391F0484000000000000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F0000000000000000000000001C1C1C7F000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000001C1C1C7F000000000000000000000000606060EB717171FF7171
      71FF717171FF1818187600000004111111656B6B6BF90F0F0F5E0201001ACB70
      0FF85B3207A600000002000000000000000000000000717171FF000000000000
      00000000000000000000000000000000000000000000321C037CD77610FFD776
      10FFD77610FF0D07014000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000000000000000000019191979717171FF7171
      71FF717171FF0000000B505050D6080808450101011E0000000E3D2104882011
      02640000000100000000000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF636363EF04040434321C037CD776
      10FF321C037C391F04843E22048A00000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F0000000000000000000000001C1C1C7F000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000001C1C1C7F000000000000000000000000000000002121218B7171
      71FF717171FF1515156E0505053A5E5E5EE80808084500000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000B06
      003C391F0484D77610FF864A0ACA000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000002525
      2592717171FF6D6D6DFB020202240505053A5E5E5EE808080845000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00002C18037481470AC60000001100000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F0000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F00000000717171FF000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F00000000000000000000000000000000000000000000
      0001272727970F0F0F5E00000000000000000505053A434343C5000000000000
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
      000000000000000000000000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF0000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F00000000717171FF000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      000000000000717171FF0000000000000000000000001C1C1C7F000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000001C1C1C7F00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      000000000000717171FF0000000000000000000000001C1C1C7F000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000001C1C1C7F00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF000000000000000000000000717171FF000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F00000000717171FF000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      000000000000717171FF0000000000000000000000001C1C1C7F000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000001C1C1C7F00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      000000000000717171FF0000000000000000000000001C1C1C7F000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000001C1C1C7F00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF0000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F00000000717171FF000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F00000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF0000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000000000000000000000717171FF000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F0000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F00000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F0000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F000000000000000000000000717171FF000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F0000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F0000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F000000000000000000000000717171FF000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F0000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F0000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000000000000000000000717171FF000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F0000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F00000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F0000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F000000000000000000000000717171FF000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F0000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F0000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F000000000000000000000000717171FF000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      0000000000001C1C1C7F0000000000000000000000001C1C1C7F000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF000000000000000000000000717171FF000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F0000000000000000000000001C1C1C7F000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F00000000717171FF00000000000000000000000000000000000000000000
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
      000006354E8D13A4EDF60C6793C2010C11430000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F2000000000000000000000000000000000000
      0000000000070F80B8D914B1FFFF14ADF9FC0211195100000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      000000000000010F154B14B1FFFF14B1FFFF0D71A3CC00000000000000000000
      00000000000000000000000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF0000000000000000717171FF00000000000000000000
      000000000000D77610FFD77610FFD77610FFD77610FFD77610FF000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      000000000000000000000000000000000000D77610FFD77610FFD77610FFD776
      10FFD77610FF00000000717171FF000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F0000000001010119052F45850F7DB5D70105062F474747CA2121218A0000
      0015171717741C1C1C7F000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F00000000161616720202022300000000444444C6717171FF1A1A1A7C0202
      10470000001617171774000000000000000000000000717171FF000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      000000000000717171FF0000000000000000717171FF0000000000000000D776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FF0000000000000000717171FF00000000717171FF00000000000000000000
      000000000000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FF00000000717171FF000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F000000001C1C1C7F1C1C1C7F0101011E171717741A1A1A7C070737841B1B
      D1FF08083D8B00000016000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000001010B3C1B1BD1FF1B1B
      D1FF1B1BD1FF08083D8B000000000000000000000000717171FF000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      000000000000D77610FFD77610FFD77610FFD77610FFD77610FF000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      000000000000000000000000000000000000D77610FFD77610FFD77610FFD776
      10FFD77610FF00000000717171FF00000000D77610FFD77610FFD77610FFD776
      10FF00000000D77610FFD77610FFD77610FFD77610FF0000000005052B741B1B
      D1FF1B1BD1FF1B1BD1FF08083D8B0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000D77610FFD77610FFD77610FFD776
      10FF00000000D77610FFD77610FFD77610FFD77610FF000000000101011A0505
      2B741B1BD1FF1B1BD1FF1B1BD1FF08083C8A00000000717171FF000000001C1C
      1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C1C7F000000001C1C
      1C7F00000000717171FF0000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000D77610FFD77610FFD77610FFD776
      10FF00000000D77610FFD77610FFD77610FFD77610FF00000000181818770101
      011A05052B741B1BD1FF1B1BD1FF111183CA00000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000005052B7411117EC60000001100000000717171FF000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000D77610FFD77610FFD77610FFD776
      10FF00000000D77610FFD77610FFD77610FFD77610FF000000001C1C1C7F1C1C
      1C7F1818187701010120000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000D77610FFD77610FFD77610FFD776
      10FF00000000D77610FFD77610FFD77610FFD77610FF000000001C1C1C7F1C1C
      1C7F1C1C1C7F1C1C1C7F000000000000000000000000717171FF000000000000
      00000000000000000000000000001C1C1C7F0000000000000000000000000000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000D77610FFD77610FFD77610FFD776
      10FF00000000D77610FFD77610FFD77610FFD77610FF000000001C1C1C7F1C1C
      1C7F1C1C1C7F1C1C1C7F000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF0000000000000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE000000000000000000000000000000000000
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
      000000000000000000000000000000000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000D77610FFD776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000D77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FF000000000000
      00000000000000000000717171FF00000000717171FF00000000D77610FFD776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      000000000000D77610FFD77610FFD77610FFD77610FFD77610FF000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      000000000000000000000000000000000000D77610FFD77610FFD77610FFD776
      10FFD77610FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000D77610FFD776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000D77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FF000000000000
      00000000000000000000717171FF00000000717171FF0000000000000000D776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FF0000000000000000717171FF00000000717171FF00000000000000000000
      000000000000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000D77610FFD776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      000000000000D77610FFD77610FFD77610FFD77610FFD77610FF000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      000000000000000000000000000000000000D77610FFD77610FFD77610FFD776
      10FFD77610FF00000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000D77610FFD77610FFD776
      10FFD77610FF00000000D77610FFD77610FFD77610FFD77610FF00000000D776
      10FFD77610FFD77610FFD77610FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000D77610FFD77610FFD776
      10FFD77610FF00000000D77610FFD77610FFD77610FFD77610FF00000000D776
      10FFD77610FFD77610FFD77610FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000D77610FFD77610FFD776
      10FFD77610FF00000000D77610FFD77610FFD77610FFD77610FF00000000D776
      10FFD77610FFD77610FFD77610FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000000000001C1C1C7F000000000000
      000000000000666666F2717171FF717171FF717171FF717171FF696969F60000
      000000000000000000001C1C1C7F00000000717171FF00000000D77610FFD776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      000000000000D77610FFD77610FFD77610FFD77610FFD77610FF000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      000000000000000000000000000000000000D77610FFD77610FFD77610FFD776
      10FFD77610FF00000000717171FF00000000000000001C1C1C7F000000000000
      000000000000717171FF717171FF717171FF717171FF717171FF717171FF0000
      000000000000000000001C1C1C7F00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F00000000717171FF717171FF717171FF717171FF717171FF717171FF0000
      00001C1C1C7F1C1C1C7F1C1C1C7F00000000717171FF00000000D77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FF000000000000
      00000000000000000000717171FF00000000717171FF0000000000000000D776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FF0000000000000000717171FF00000000717171FF00000000000000000000
      000000000000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FF00000000717171FF00000000000000001C1C1C7F000000000000
      000000000000626262EE717171FF717171FF717171FF717171FF666666F20000
      000000000000000000001C1C1C7F00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000000000001C1C1C7F000000000000
      00000000000000000000717171FF0000000000000000717171FF000000000000
      000000000000000000001C1C1C7F00000000717171FF00000000D77610FFD776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      000000000000D77610FFD77610FFD77610FFD77610FFD77610FF000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      000000000000000000000000000000000000D77610FFD77610FFD77610FFD776
      10FFD77610FF00000000717171FF000000000000000000000000000000000000
      000000000000000000006B6B6BF9000000110000000D6F6F6FFD000000000000
      000000000000000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      000000000000000000001F1F1F866B6B6BF96D6D6DFA2222228E000000000000
      000000000000000000000000000000000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F0000000000000000D77610FFD77610FFD776
      10FFD77610FF00000000D77610FFD77610FFD77610FFD77610FF00000000D776
      10FFD77610FFD77610FFD77610FF0000000000000000D77610FFD77610FFD776
      10FFD77610FF00000000D77610FFD77610FFD77610FFD77610FF00000000D776
      10FFD77610FFD77610FFD77610FF0000000000000000D77610FFD77610FFD776
      10FFD77610FF00000000D77610FFD77610FFD77610FFD77610FF00000000D776
      10FFD77610FFD77610FFD77610FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F0000000000000000D77610FFD77610FFD776
      10FFD77610FF00000000D77610FFD77610FFD77610FFD77610FF00000000D776
      10FFD77610FFD77610FFD77610FF0000000000000000D77610FFD77610FFD776
      10FFD77610FF00000000D77610FFD77610FFD77610FFD77610FF00000000D776
      10FFD77610FFD77610FFD77610FF0000000000000000D77610FFD77610FFD776
      10FFD77610FF00000000D77610FFD77610FFD77610FFD77610FF00000000D776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D77610FFD77610FFD776
      10FFD77610FF00000000D77610FFD77610FFD77610FFD77610FF00000000D776
      10FFD77610FFD77610FFD77610FF0000000000000000D77610FFD77610FFD776
      10FFD77610FF00000000D77610FFD77610FFD77610FFD77610FF00000000D776
      10FFD77610FFD77610FFD77610FF0000000000000000D77610FFD77610FFD776
      10FFD77610FF00000000D77610FFD77610FFD77610FFD77610FF00000000D776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F000000000000
      000000000000717171FF2C2C2C9F000000000000000028282897717171FF0000
      000000000000000000001C1C1C7F00000000000000001C1C1C7F000000000000
      000000000000717171FF2C2C2C9F000000000000000028282897717171FF0000
      000000000000000000001C1C1C7F00000000000000001C1C1C7F000000000000
      00000000000000000000313131A90606063D0F0F0F5F363636B22D2D2DA00000
      000000000000000000001C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F000000000000
      0000000000002929299A5E5E5EE8080808450606063F5E5E5EE9282828970000
      000000000000000000001C1C1C7F00000000000000001C1C1C7F000000000000
      0000000000002929299A5E5E5EE8080808450606063F5E5E5EE9282828970000
      000000000000000000001C1C1C7F00000000000000001C1C1C7F000000000000
      000000000000000000000101011A444444C62929299B0A0A0A4C474747CA0000
      000000000000000000001C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F00000000000000000505053A5E5E5EE85E5E5EE90606063F000000000000
      00001C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F00000000000000000505053A5E5E5EE85E5E5EE90606063F000000000000
      00001C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F000000000909094A1F1F1F861F1F1F86242424911B1B1B7D0909094B0000
      00001C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F000000000000
      000000000000000000000606063F5E5E5EE95E5E5EE808080845000000000000
      000000000000000000001C1C1C7F00000000000000001C1C1C7F000000000000
      000000000000000000000606063F5E5E5EE95E5E5EE808080845000000000000
      000000000000000000001C1C1C7F00000000000000001C1C1C7F000000000000
      0000000000004B4B4BCF0606063E2C2C2C9F404040C101010122000000000000
      000000000000000000001C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F000000000000
      000000000000303030A75E5E5EE90606063F0505053A5E5E5EE82E2E2EA40000
      000000000000000000001C1C1C7F00000000000000001C1C1C7F000000000000
      000000000000303030A75E5E5EE90606063F0505053A5E5E5EE82E2E2EA40000
      000000000000000000001C1C1C7F00000000000000001C1C1C7F000000000000
      0000000000002E2E2EA3353535AF1111116404040432373737B3000000000000
      000000000000000000001C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      000000000000717171FF303030A700000000000000002C2C2C9F717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF303030A700000000000000002C2C2C9F717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F00000000229C02FF229C02FF229C02FF229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F00000000229C02FF229C02FF229C02FF229C02FF00000000229C
      02FF229C02FF229C02FF229C02FF000000000000000000000000030200220000
      0000000000000000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000000000
      000000000000030200220000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F00000000229C02FF229C02FF229C02FF229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F00000000229C02FF229C02FF229C02FF229C02FF00000000229C
      02FF229C02FF229C02FF229C02FF000000000000000003020022A75C0DE1361E
      0480361E04800000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF00000000361E
      0480361E0480A75C0DE10302002200000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F00000000229C02FF229C02FF229C02FF229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F00000000229C02FF229C02FF229C02FF229C02FF00000000229C
      02FF229C02FF229C02FF229C02FF0000000000000000784209BFD77610FFD776
      10FFD77610FF0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF00000000D776
      10FFD77610FFD77610FF784209BF000000000000000000000000000000000000
      00000000000000000000229C02FF229C02FF229C02FF229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000201001EA1580CDD361E
      0480361E04800000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF00000000361E
      0480361E0480A1580CDD0201001E00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F00000000229C02FF229C02FF229C02FF229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F00000000229C02FF229C02FF229C02FF229C02FF00000000229C
      02FF229C02FF229C02FF229C02FF0000000000000000000000000201001E0000
      0000000000000000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000000000
      0000000000000201001E0000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F00000000229C02FF229C02FF229C02FF229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F00000000229C02FF229C02FF229C02FF229C02FF00000000229C
      02FF229C02FF229C02FF229C02FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F00000000229C02FF229C02FF229C02FF229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F00000000229C02FF229C02FF229C02FF229C02FF00000000229C
      02FF229C02FF229C02FF229C02FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000070737840707
      3784000000000000000007073784070737840000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000606307C1B1B
      D1FF07073784070737841B1BD1FF0606307C0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000391F0484391F048400000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000606
      307C1B1BD1FF1B1BD1FF0606307C00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F00000000391F0484D77610FFD77610FF391F0484000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      000000000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000000707
      37841B1BD1FF1B1BD1FF0707378400000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000000000000D77610FFD77610FF00000000000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000070737841B1B
      D1FF0606307C0606307C1B1BD1FF07073784000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000000000000D77610FFD77610FF00000000000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000070737840000
      000000000000000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000606307C0606
      307C00000000000000000606307C0606307C0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000070737841B1BD1FF1B1B
      D1FF1B1BD1FF000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF1B1BD1FF1B1BD1FF1B1BD1FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF00000000000000000606307C1B1BD1FF1B1B
      D1FF1B1BD1FF000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C1C7F1C1C
      1C7F1C1C1C7F1C1C1C7F00000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF0000000000000000000000000606307C0000
      000000000000000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C1C7F1C1C
      1C7F1C1C1C7F1C1C1C7F00000000000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF000000000000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C1C7F1C1C
      1C7F1C1C1C7F1C1C1C7F00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000000000000D77610FFD77610FF00000000000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      000000000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000D77610FFD77610FFD77610FFD776
      10FF00000000D77610FFD77610FFD77610FFD77610FF00000000D77610FFD776
      10FFD77610FFD77610FF0000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000000000000D77610FFD77610FF00000000000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      000000000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000D77610FFD77610FFD77610FFD776
      10FF00000000D77610FFD77610FFD77610FFD77610FF00000000D77610FFD776
      10FFD77610FFD77610FF0000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F00000000321C037CD77610FFD77610FF321C037C000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D77610FFD77610FFD77610FFD776
      10FF00000000D77610FFD77610FFD77610FFD77610FF00000000D77610FFD776
      10FFD77610FFD77610FF00000000000000000000000000000000000000000000
      0000000000000000000000000000321C037C321C037C00000000000000000000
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
      0000000000000000000000000000070737840707378400000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000070737840707378400000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000070737840707
      3784000000000000000007073784070737840000000000000000000000000000
      00000000000000000000070737841B1BD1FF1B1BD1FF07073784000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000070737841B1BD1FF1B1BD1FF07073784000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000606307C1B1B
      D1FF07073784070737841B1BD1FF0606307C0000000000000000000000000000
      00000000000000000000000000001B1BD1FF1B1BD1FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000001B1BD1FF1B1BD1FF00000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000606
      307C1B1BD1FF1B1BD1FF0606307C000000000000000000000000000000000000
      00000000000000000000000000001B1BD1FF1B1BD1FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000001B1BD1FF1B1BD1FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000000707
      37841B1BD1FF1B1BD1FF07073784000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000070737841B1B
      D1FF0606307C0606307C1B1BD1FF07073784000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F19191978000000001C1C1C7F1C1C1C7F1C1C1C7F11111165000000000000
      000D101010621C1C1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000606307C0606
      307C00000000000000000606307C0606307C000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F0505
      05380000000C00000000171717741C1C1C7F101010610000000F063952910A56
      7CB20000000E101010621C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000108FCDE505344C8B00000000000000000000000007415E9B052C41811192
      D3E80A577FB40000000700000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C1C7F1C1C
      1C7F1C1C1C7F1C1C1C7F00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF000000000000
      00000000000000000000000000000000000000000000D77610FFD77610FF1E10
      0260010F154B13A7F1F805344C8B00000003052F45850531488814ABF7FB0951
      75AD14B1FFFF14B1FFFF14AEFBFD063952911C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C1C7F1C1C
      1C7F1C1C1C7F1C1C1C7F0000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F0000000000000000D77610FFD77610FFCF72
      10FA150C0151010F154B13A7F1F80637508F0D70A1CB0E7AB0D40A557BB114B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14AEFBFD1C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C1C7F1C1C
      1C7F1C1C1C7F1C1C1C7F0000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F0000000000000000D77610FFD77610FFD776
      10FFCF7210FA00000000010F154B13A7F1F807415F9C0E7BB2D514B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000010F154B13A7F1F814ADF9FC14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFFD77610FFD77610FFD77610FFD776
      10FF00000000D77610FFD77610FFD77610FFD77610FF00000000D77610FFD776
      10FFD77610FFD77610FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000210184F14A9F5FA14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14AEFBFDD77610FFD77610FFD77610FFD776
      10FF00000000D77610FFD77610FFD77610FFD77610FF00000000D77610FFD776
      10FFD77610FFD77610FF0000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      000000000000000000000000000000000000000000000210184F108BC8E214B1
      FFFF14B1FFFF14B1FFFF14A9F5FA06364F8ED77610FFD77610FFD77610FFD776
      10FF00000000D77610FFD77610FFD77610FFD77610FF00000000D77610FFD776
      10FFD77610FFD77610FF0000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F00000000000000001E8902EF229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF1F8C02F2000000000000
      000000000000000000000000000000000000000000001E8902EF229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF1F8C02F2000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF229C02FF000000000000
      00000000000000000000000000000000000000000000229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF229C02FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000021A08083B89141494D71B1BCAFB1B1BCBFC141496D808083E8C0000
      021D000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF229C02FF717171FF6666
      66F20000000000000000000000000000000000000000229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF229C02FF717171FF6666
      66F2000000000000000000000000000000000000000000000000000000000303
      19591919BCF21B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1919
      BFF403031C5F00000000000000000000000000000000636363EF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F2000000000000000000000000229C02FF229C02FF229C
      02FF229C02FF00000000229C02FF229C02FF229C02FF229C02FF000000007171
      71FF0000000000000000000000000000000000000000229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF229C02FF000000007171
      71FF000000000000000000000000000000000000000000000000030318571B1B
      CFFE1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF1B1BCFFE03031C5F000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000229C02FF229C02FF229C
      02FF229C02FF00000000229C02FF229C02FF229C02FF229C02FF000000007171
      71FF717171FF666666F2000000000000000000000000229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF229C02FF000000007171
      71FF229C02FF1F8C02F2000000000000000000000000000001181818BAF11B1B
      D1FF0101083505052B751B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF0606317D0000
      062D1B1BD1FF1919BFF40000021D0000000000000000717171FF000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      000000000000717171FF000000000000000000000000229C02FF229C02FF229C
      02FF0C36019700000000229C02FF229C02FF229C02FF229C02FF000000007171
      71FF00000000717171FF000000000000000000000000229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF229C02FF000000007171
      71FF229C02FF229C02FF000000000000000000000000070737841B1BD1FF1B1B
      D1FF08083D8B0000000005052B741B1BD1FF1B1BD1FF0606307C000000000707
      37841B1BD1FF1B1BD1FF08083E8C0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000229C02FF229C02FF229C
      02FF114D01B500000008229C02FF229C02FF229C02FF229C02FF000000007171
      71FF00000000717171FF717171FF666666F200000000229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF229C02FF000000007171
      71FF229C02FF229C02FF717171FF666666F20000000012128BD01B1BD1FF1B1B
      D1FF1B1BD1FF08083D8B0000000005052B740606307C00000000070737841B1B
      D1FF1B1BD1FF1B1BD1FF141496D80000000000000000717171FF000000007171
      71FF00000000717171FF00000000717171FF00000000717171FF000000007171
      71FF00000000717171FF000000000000000000000000229C02FF229C02FF229C
      02FF229C02FF209402F8229C02FF229C02FF229C02FF229C02FF000000007171
      71FF00000000717171FF00000000717171FF00000000229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF229C02FF000000007171
      71FF229C02FF229C02FF00000000717171FF000000001919BFF41B1BD1FF1B1B
      D1FF1B1BD1FF1B1BD1FF08083D8B0000000000000000070737841B1BD1FF1B1B
      D1FF1B1BD1FF1B1BD1FF1B1BCBFC0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF229C02FF000000007171
      71FF00000000717171FF00000000717171FF00000000229C02FF229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF229C02FF000000007171
      71FF229C02FF229C02FF00000000717171FF000000001919BEF41B1BD1FF1B1B
      D1FF1B1BD1FF1B1BD1FF0606307C000000000000000005052B741B1BD1FF1B1B
      D1FF1B1BD1FF1B1BD1FF1B1BCAFB0000000000000000717171FF000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      000000000000717171FF0000000000000000000000001D8502EB229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF1E8802EE000000007171
      71FF00000000717171FF00000000717171FF000000001E8702ED229C02FF229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF1F8B02F1000000007171
      71FF229C02FF229C02FF00000000717171FF00000000121289CF1B1BD1FF1B1B
      D1FF1B1BD1FF0606307C000000000707378408083D8B0000000005052B741B1B
      D1FF1B1BD1FF1B1BD1FF141494D70000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000007171
      71FF00000000717171FF00000000717171FF0000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000007171
      71FF229C02FF229C02FF00000000717171FF00000000070735811B1BD1FF1B1B
      D1FF0606327D00000000070737841B1BD1FF1B1BD1FF08083D8B000000000505
      2B751B1BD1FF1B1BD1FF08083B890000000000000000717171FF000000007171
      71FF00000000717171FF00000000717171FF00000000717171FF000000007171
      71FF00000000717171FF00000000000000000000000000000000000000006060
      60EB717171FF717171FF717171FF717171FF717171FF717171FF717171FF6363
      63EE00000000717171FF00000000717171FF0000000000000000000000006060
      60EB717171FF717171FF717171FF717171FF717171FF717171FF717171FF6C74
      6AFF229C02FF229C02FF00000000717171FF00000000000001161818B7EF1B1B
      D1FF01010B3C070737841B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF08083D8B0101
      08351B1BD1FF1919BCF20000021A0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      000000000000717171FF00000000717171FF0000000000000000000000000000
      000000000000229C02FF229C02FF229C02FF229C02FF229C02FF229C02FF229C
      02FF229C02FF229C02FF00000000717171FF0000000000000000020215521B1B
      CDFD1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF1B1BCFFE03031959000000000000000000000000717171FF000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      000000000000606060EB717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF636363EE00000000717171FF0000000000000000000000000000
      0000000000001D8502EB229C02FF229C02FF229C02FF229C02FF229C02FF229C
      02FF229C02FF1E8802EE00000000717171FF0000000000000000000000000202
      15521818B7EF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1818
      BAF10303185700000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      00000000011607073581121289CF1919BDF31919BFF412128BD0070737840000
      01180000000000000000000000000000000000000000606060EB717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF636363EE00000000000000000000000000000000000000000000
      0000000000000000000000000000606060EB717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF636363EE0000000000000000000000000000
      0000000000000000000000000000606060EB717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF636363EE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000092901840000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000009290184000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000229C02FF0929018400000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000009290184229C02FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000636363EF7171
      71FF717171FF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000000000000000000000000000636363EF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF666666F20000
      0000229C02FF229C02FF09290184000000000000000000000000636363EF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF666666F20000
      000009290184229C02FF229C02FF0000000000000000636363EF717171FF7171
      71FF717171FF717171FF666666F20000000000000000636363EF717171FF7171
      71FF717171FF717171FF666666F2000000000000000000000000717171FF0000
      00000000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000229C02FF229C02FF0824007C000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      00000824007C229C02FF229C02FF0000000000000000717171FF000000000000
      00000000000000000000717171FF0000000000000000717171FF000000000000
      00000000000000000000717171FF000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000229C02FF0824007C00000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000824007C229C02FF0000000000000000717171FF000000000000
      00000000000000000000717171FF0000000000000000717171FF000000000000
      00000000000000000000717171FF000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF00000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF00000000717171FF0000
      00000824007C0000000000000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF00000000717171FF0000
      000000000000000000000824007C0000000000000000717171FF000000000000
      00000000000000000000717171FF0000000000000000717171FF000000000000
      00000000000000000000717171FF000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      00000000000000000000000000000000000000000000717171FF000000000000
      00000000000000000000717171FF0000000000000000717171FF000000000000
      00000000000000000000717171FF000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF00000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF00000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF00000000717171FF0000
      00000000000000000000000000000000000000000000717171FF000000000000
      00000000000000000000717171FF0000000000000000717171FF000000000000
      00000000000000000000717171FF000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      00000000000000000000000000000000000000000000717171FF0000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF00000000717171FF0000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF00000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF00000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF00000000717171FF0000
      00000000000000000000000000000000000000000000606060EB717171FF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF00000000606060EB717171FF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      00000000000000000000000000000000000000000000000000000000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF00000000000000000000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000000000000000717171FF0000
      0000000000003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F
      3FBF3F3F3FBF3F3F3FBF00000000000000000000000000000000717171FF0000
      00000000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000000000000000000000000000717171FF0000
      00000000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000606060EB7171
      71FF717171FF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F
      3FBF3F3F3FBF3F3F3FBF00000000000000000000000000000000606060EB7171
      71FF717171FF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000000000000000000000000000606060EB7171
      71FF717171FF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000000000000000000000000000000000000000
      0000D77610FFD77610FFD77610FF321C037C0000000000000000000000000000
      0000160C015281460AC500000000000000000000000000000000000000000000
      0000000000003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F
      3FBF3F3F3FBF3F3F3FBF00000000000000000000000000000000000000000000
      00000000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000000000000000000000000000000000000000
      00000000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000000000000000000000000000000000000000
      0000D77610FFD77610FF3D220489000000000000000000000000000000000100
      00149E570CDB170C015400000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000D77610FF7C4409C2A65B0DE0180D02560000001100000010160C01539D56
      0CDA4024048C0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000321C037C00000000140A014E774209BEC16A0FF2C16A0FF2774209BE140B
      014F000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000100000001000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000129EE3F114B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF129FE5F20000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000005353535AE373737B3000000010000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000005333333AC2B2B2B9E000000000000000000000000000000000000
      0000000000003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F
      3FBF3F3F3FBF3F3F3FBF00000000000000000000000000000000000000000000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF717171FF717171FF717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0005353535AE717171FF353535AE000000010000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0005353535AE717171FF353535AE000000000000000000000000636363EF7171
      71FF717171FF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F
      3FBF3F3F3FBF3F3F3FBF00000000000000000000000000000000000000000000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000053535
      35AE717171FF353535AE00000005000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000053535
      35AE717171FF353535AE00000005000000000000000000000000717171FF0000
      0000000000003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F
      3FBF3F3F3FBF3F3F3FBF00000000000000000000000000000000000000000000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF717171FF717171FF0000
      0000000000000000000000000000000000000000000000000000000000000202
      02252C2C2CA05E5E5EE9717171FF5E5E5EE92C2C2CA00303032D353535AE7171
      71FF353535AE0000000500000000000000000000000000000000000000000202
      02252C2C2CA05E5E5EE9717171FF5E5E5EE92E2E2EA20303032E353535AE7171
      71FF353535AE0000000500000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      00000000000000000000000000000000000000000000000000000A0A0A4C5F5F
      5FEA191919780101011C000000000101011A17171774656565F1717171FF3535
      35AE0000000500000000000000000000000000000000000000000A0A0A4C5F5F
      5FEA191919780101011C000000000101011A17171774656565F1717171FF3535
      35AE000000050000000000000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF00000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF717171FF717171FF717171FF0000
      00000000000000000000000000000000000000000000020202235F5F5FEA0404
      043400000000000000000000000000000000000000000303032F646464F00101
      01210000000000000000000000000000000000000000020202235F5F5FEA0404
      043400000000000000000000000000000000000000000303032F656565F10303
      032F000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      000000000000000000000000000000000000000000002929299B1B1B1B7C0000
      0000000000000000000000000000000000000000000000000000171717742525
      259200000000000000000000000000000000000000002929299B1B1B1B7C0000
      00000000000000000000D77610FF000000000000000000000000171717742E2E
      2EA2000000000000000000000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF00000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF717171FF717171FF0000
      00000000000000000000000000000000000000000000595959E3020202230000
      00000000000000000000000000000000000000000000000000000101011B5454
      54DC0000000000000000000000000000000000000000595959E3020202230000
      00000000000000000000D77610FF0000000000000000000000000101011B5E5E
      5EE9000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      000000000000000000000000000000000000000000006A6A6AF7000000080000
      0000D77610FFD77610FFD77610FFD77610FFD77610FF00000000000000006868
      68F500000000000000000000000000000000000000006A6A6AF7000000080000
      0000D77610FFD77610FFD77610FFD77610FFD77610FF00000000000000007171
      71FF000000000000000000000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF00000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF717171FF717171FF717171FF0000
      00000000000000000000000000000000000000000000585858E1020202250000
      00000000000000000000000000000000000000000000000000000101011D5757
      57DF0000000000000000000000000000000000000000585858E1020202250000
      00000000000000000000D77610FF0000000000000000000000000101011D5E5E
      5EE9000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      00000000000000000000000000000000000000000000282828981C1C1C800000
      0000000000000000000000000000000000000000000000000000191919782828
      28970000000000000000000000000000000000000000282828981C1C1C800000
      00000000000000000000D77610FF000000000000000000000000191919782C2C
      2C9F000000000000000000000000000000000000000000000000717171FF0000
      00000000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000000000000000000000000000000000000000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF717171FF717171FF0000
      00000000000000000000000000000000000000000000010101205F5F5FEA0505
      053A0000000000000000000000000000000000000000040404355E5E5EE90101
      01220000000000000000000000000000000000000000010101205F5F5FEA0505
      053A0000000000000000000000000000000000000000040404355F5F5FEA0202
      0225000000000000000000000000000000000000000000000000606060EB7171
      71FF717171FF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000000000000000000000000000000000000000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000000000000000000000000000000000000000000000000000090909486060
      60EB1C1C1C800202022500000008010101221B1B1B7C606060EB0A0A0A4C0000
      0000000000000000000000000000000000000000000000000000080808455F5F
      5FEA1C1C1C800202022500000008010101221B1B1B7C5F5F5FEA0A0A0A4C0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000000000000000000000000000000000000000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF717171FF717171FF717171FF0000
      0000000000000000000000000000000000000000000000000000000000000202
      02242D2D2DA0606060EB717171FF626262ED2D2D2DA202020226000000000000
      0000000000000000000000000000000000000000000000000000000000000101
      012028282898585858E16A6A6AF7595959E32929299B02020223000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000129ADEEE14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF129EE3F10000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000006000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000008040034A75C0DE1150C
      0151000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D77610FFD77610FFD776
      10FFD77610FFD77610FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D77610FFD77610FFD77610FF0000
      0000D77610FFD77610FFD77610FF00000000D77610FFD77610FFD77610FF0000
      0000D77610FFD77610FFD77610FF000000000000000000000000000000000000
      00000000000000000000000000000000000008040034BC670EEFD77610FFCA6E
      0FF70201001D0000000000000000000000000000000000000000000000000000
      000000000000000000000000000081470AC6D77610FFD77610FF000000000000
      000000000000D77610FFD77610FF8C4D0BCE0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D77610FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D77610FF000000000000000000000000000000000000
      000000000000000000000000000000000000AB5E0DE4D77610FFD37410FD2012
      05670E0E6DB90404206500000000000000000000000000000000000000000000
      0000000000000000000000000000D77610FFD77610FFD77610FF000000000000
      000000000000D77610FFD77610FFD77610FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D77610FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D77610FF00000000636363EF717171FF717171FF7171
      71FF717171FF717171FF717171FF0F0F0F5D190D0257CD7010F9201205670F0F
      6FBA1B1BD1FF1B1BCFFE0404206500000000636363EF717171FF717171FF7171
      71FF717171FF717171FF00000000D77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF00000000000000000000000000000000717171FF00000000000000000000
      000000000000000000000000000000000000000000000201001E0C0C63AF1B1B
      D1FF1B1BD1FF1B1BD1FF1B1BCFFE04042065717171FF00000000000000000000
      0000000000000000000000000000D77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D77610FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D77610FF00000000717171FF00000000000000000000
      000000000000000000000000000000000000000000000000000001010C3F1919
      BFF41B1BD1FF1B1BD1FF1B1BD1FF1717B0EA717171FF00000000000000000000
      0000000000000000000000000000D77610FF0000000D00000000000000000000
      0000000000000000000000000009D77610FF129EE3F1717171FF14B1FFFF7171
      71FF14B1FFFF717171FF14B1FFFF717171FF14B1FFFF717171FF14B1FFFF7171
      71FF14B1FFFF717171FF129FE5F200000000D77610FF00000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF0000000000000000D77610FF00000000717171FF00000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF000000000101
      0C3F1919BFF41B1BD1FF1818B7EF01010834717171FF00000000000000007171
      71FF717171FF717171FF0101011F774209BE00000000D77610FF000000000000
      000000000000D77610FF0000000081470AC614B1FFFF717171FF14B1FFFF7171
      71FF14B1FFFF717171FF14B1FFFF717171FF14B1FFFF717171FF14B1FFFF7171
      71FF14B1FFFF717171FF14B1FFFF00000000D77610FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D77610FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000001010C3F141498DA0101083400000000717171FF00000000000000000000
      00000000000000000000000000000000000000000000D77610FF000000000000
      000000000000D77610FF000000000000000014B1FFFF717171FF14B1FFFF14B1
      FFFF14B1FFFF717171FF14B1FFFF14B1FFFF14B1FFFF717171FF14B1FFFF14B1
      FFFF14B1FFFF717171FF14B1FFFF000000000000000000000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF00000000000000000000000000000000717171FF00000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF000000000000
      00000E0E0E5B000000000000000000000000717171FF00000000000000007171
      71FF717171FF717171FF717171FF717171FF00000000D77610FFD77610FFD776
      10FFD77610FFD77610FF000000000000000014B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF00000000D77610FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D77610FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000014B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF00000000D77610FF00000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF0000000000000000D77610FF00000000717171FF00000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF000000000000
      0000717171FF000000000000000000000000717171FF00000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF000000000000
      0000717171FF00000000000000000000000014B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF00000000D77610FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D77610FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF000000000000000000000000129ADEEE14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF129EE3F1000000000000000000000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF00000000000000000000000000000000717171FF00000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF000000000000
      0000717171FF000000000000000000000000717171FF00000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D77610FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D77610FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D77610FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D77610FF00000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D77610FFD77610FFD77610FF0000
      0000D77610FFD77610FFD77610FF00000000D77610FFD77610FFD77610FF0000
      0000D77610FFD77610FFD77610FF00000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF636363EE000000000000000000000000606060EB717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF636363EE0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000129FE5F214B1
      FFFF14B1FFFF14B1FFFF14B1FFFF13A5EDF60000000000000000000000000000
      0000000000000000000000000000000000000000000000000000129FE5F214B1
      FFFF14B1FFFF14B1FFFF14B1FFFF13A5EDF60000000000000000000000000000
      0000000000000000000000000000000000000000000000000000129FE5F214B1
      FFFF14B1FFFF14B1FFFF14B1FFFF13A5EDF60000000000000000000000000000
      000000000000717171FF717171FF000000000000000000000000000000000000
      00000000000000000000000000000000000000000000666666F2717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000000000000000666666F27171
      71FF717171FF717171FF717171FF717171FF717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000000000000000666666F27171
      71FF717171FF717171FF717171FF717171FF717171FF0000000014B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000000000000000000000000000
      000000000000717171FF717171FF717171FF0000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      000000000000000000000000000000000000000000000000000014B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000000000000000717171FF0000
      000000000000000000000000000000000000000000000000000014B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000000000000000717171FF0000
      000000000000000000000000000000000000000000000000000014B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000000000000000000000000000
      0000000000001A1A1A7C717171FF717171FF717171FF1E1E1E84000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000129ADEEE14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF129FE5F20000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000129ADEEE14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF129FE5F20000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000129ADEEE14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF129FE5F20000000000000000000000000000
      000000000000000000001A1A1A7C717171FF717171FF717171FF585858E17171
      71FE545454DC10101062000000000000000000000000717171FF000000000000
      0000717171FF717171FF717171FF717171FF717171FF1C1C1C7F0000000014B1
      FFFF000000000000000014B1FFFF000000000000000000000000717171FF0000
      000000000000717171FF717171FF717171FF717171FF1C1C1C7F0000000014B1
      FFFF000000000000000014B1FFFF000000000000000000000000717171FF0000
      000000000000717171FF717171FF717171FF717171FF1C1C1C7F0000000014B1
      FFFF000000000000000014B1FFFF000000000000000000000000129FE5F214B1
      FFFF14B1FFFF129BE0EF00070A341A1A1A7C717171FF717171FF717171FF7171
      71FF717171FF717171FF101010620000000000000000717171FF000000000000
      00000000000000000000000000000000000000000000000000000000000013A9
      F3F9000001110000000D14AEFBFD000000000000000000000000717171FF0000
      00000000000000000000000000000000000000000000000000000000000013A9
      F3F9000001110000000D14AEFBFD000000000000000000000000717171FF0000
      00000000000000000000000000000000000000000000000000000000000013A9
      F3F9000001110000000D14AEFBFD00000000000000000000000014B1FFFF14B1
      FFFF14B1FFFF14B1FFFF129BE0EF0000000C535353DA717171FF717171FF7171
      71FF717171FF717171FF545454DC0000000000000000717171FF000000000000
      0000717171FF717171FF717171FF717171FF717171FF717171FF070707440530
      468614A9F3F914A9F5FA06364F8E000000000000000000000000717171FF0000
      000000000000717171FF717171FF717171FF717171FF717171FF070707420530
      468614A9F3F914A9F5FA06364F8E000000000000000000000000717171FF0000
      000000000000717171FF717171FF717171FF717171FF717171FF070707440530
      468614A9F3F914A9F5FA06364F8E00000000000000000000000014B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF00000008696969F6717171FF717171FF0505
      053904040431717171FF717171FE0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000400000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000400000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000040000000000000000000000000000000014B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF000305264D4D4DD2717171FF717171FF0707
      074105050539717171FF525252D90000000000000000717171FF000000000000
      0000717171FF717171FF717171FF717171FF717171FF717171FF717171FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000717171FF717171FF717171FF717171FF717171FF717171FF0000
      000000000000717171FF00000000000000006C6C6CFA717171FF717171FF7171
      71FF717171FF717171FF717171FF00000001717171FF717171FF717171FF0000
      000000000000717171FF0000000000000000000000000000000014B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF052E43830C0C0C55717171FE717171FF7171
      71FF717171FF717171FF0E0E0E5C0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000000000005E5E5EE80000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000404040BF717171FF717171FF5454
      54DC717171FF717171FF474747CA000000000000000000000000000000000000
      000000000000717171FF0000000000000000000000000000000014B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF13A7F1F8010A0F3E0C0C0C554D4D4DD26969
      69F64E4E4ED40E0E0E5A000000000000000000000000717171FF000000000000
      0000717171FF717171FF717171FF717171FF717171FF717171FF717171FF0000
      000000000000717171FF000000000000000007073784070737840303032B0000
      000007073784070737840303032B5E5E5EE8717171FF717171FF717171FF0000
      000000000000717171FF00000000000000000000000B1414146C2D2D2DA00000
      0000282828971616167200000017323232AB717171FF717171FF717171FF0000
      000000000000717171FF00000000000000000000000000000000129ADEEE14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF13A7F1F8052E43830002031D0000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000606307C1B1BD1FF070737840707
      37841B1BD1FF0606307C00000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000111111656262
      62ED0D0D0D590000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000000000000000000014B1
      FFFF000000000000000000000000000000000000000014B1FFFF000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000717171FF717171FF717171FF717171FF717171FF717171FF717171FF0000
      000000000000717171FF0000000000000000000000000606307C1B1BD1FF1B1B
      D1FF0606307C0000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000000000065E5E5EE97171
      71FF575757E00000000800000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000000000000000000014B1
      FFFF000000000000000000000000000000000000000014B1FFFF000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000070737841B1BD1FF1B1B
      D1FF070737840303032B5E5E5EE8717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F20000000000000000000000000303032B717171FF7171
      71FF717171FF02020228434343C5717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F200000000000000000000000000000000000000001196
      D8EB0002031D0000000000000000000000000001011512A1E7F3000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000070737841B1BD1FF0606307C0606
      307C1B1BD1FF0707378400000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000004040432717171FF7171
      71FF717171FF0202022800000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000634
      4C8B0A5980B50002031C000000000001021A095278AF063A5493000000000000
      00000000000000000000000000000000000000000000626262EE717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F200000000000000000606307C0606307C000000000000
      00000606307C0606307C00000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000063F3F3FBE6969
      69F6191919790000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000505344C8B1196D8EB14B1FFFF1198DAEC0638519000000007000000000000
      0000000000000000000000000000000000000000000000000000000000006363
      63EF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF666666F20000000000000000000000006363
      63EF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF666666F20000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000636363EF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF676767F40606
      063F1D10025EA85C0DE200000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000001D10
      025ECF7210FA1D10025E00000000000000000000000000000000000000000000
      000000000000391F0484391F0484000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF00000000717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF0000000000000000000000007171
      71FF00000000717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF00000000717171FF000000000000
      000000000000000000000000000747270593C36B0FF3C36C0FF3663808B0CF72
      10FA1D10025E0606063F00000000000000000000000000000000000000000000
      0000391F0484D77610FFD77610FF391F04840000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000717171FF000000007171
      71FF717171FF0000000044250590653808AF01000014010000125E3407A96839
      08B100000000676767F40000000000000000000000000000000000000000391F
      0484D77610FFD77610FFD77610FFD77610FF391F048400000000000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF00000000717171FF717171FF717171FF0000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000717171FF0000000000000000000000007171
      71FF00000000717171FF717171FF717171FF0000000014B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000717171FF00000000717171FF000000000000
      00000000000000000000B9650EED0201001A000000000000000001000013C56C
      0FF400000000717171FF00000000000000000000000000000000391F0484D776
      10FFD77610FF321C037C321C037CD77610FFD77610FF391F0484000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000717171FF000000007171
      71FF717171FF00000000B6640DEB0201001D000000000000000001000015C36B
      0FF300000000717171FF00000000000000000000000000000000321C037CD776
      10FF321C037C0000000000000000321C037CD77610FFD77610FF391F04840000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF00000000717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF0000000000000000000000007171
      71FF00000000717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000717171FF00000000717171FF000000000000
      000000000000000000004023048B6C3C08B50201001C0201001A653808AF4727
      059300000000717171FF00000000000000000000000000000000000000000B06
      003C00000000000000000000000000000000321C037CD77610FFD77610FF391F
      0484000000000000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000717171FF000000007171
      71FF717171FF717171FF000000054023048BB6640EEBB8650EEC442505900000
      000700000000717171FF00000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000321C037CD77610FFD776
      10FF391F0484000000000000000000000000129FE5F214B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF13A3
      EBF5000000000000000000000000717171FF129FE5F214B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF18AEF9FF14B1FFFF14B1FFFF13A3
      EBF5000000000000000000000000717171FF00000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000321C037CD776
      10FFD77610FF391F0484000000000000000014B1FFFF14B1FFFF14B1FFFF5D7E
      90FF687780FF14B1FFFF14B1FFFF677780FF607C8BFF14B1FFFF14B1FFFF14B1
      FFFF000000000000000000000000717171FF14B1FFFF14B1FFFF5C8091FF4F89
      A6FF5C8192FF4590B4FF588398FF5E7E8FFF677881FF468FB3FF14B1FFFF14B1
      FFFF000000000000000000000000717171FF00000000717171FF0000000014B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF00000000717171FF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000800000007321C
      037CD77610FFD77610FF391F04840000000014B1FFFF14B1FFFF18AEF9FF7072
      73FF16B0FDFF14B1FFFF14B1FFFF16B0FDFF6F7274FF19ADF7FF14B1FFFF14B1
      FFFF000000000000000000000000717171FF14B1FFFF14B1FFFF647A86FF3C96
      C2FF5089A4FF4392B9FF5A8295FF359ACDFF1EAAF0FF6E7376FF14B1FFFF14B1
      FFFF000000000000000000000000717171FF00000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000474747CA080808460606063D4646
      46C820202087424242C44A4A4ACE07070740202020885C5C5CE74E4E4ED30000
      000E321C037CD77610FF321C037C0000000014B1FFFF14B1FFFF3F94BFFF5982
      96FF14B1FFFF14B1FFFF14B1FFFF14B1FFFF56859BFF3D95C2FF14B1FFFF14B1
      FFFF000000000000000000000000717171FF14B1FFFF14B1FFFF319ED3FF329D
      D2FF588398FF4392B9FF5A8295FF369ACBFF1EAAF0FF6C7478FF14B1FFFF14B1
      FFFF000000000000000000000000717171FF00000000717171FF000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF00000000717171FF00000000000000001414146B4E4E4ED44B4B4BD11515
      156F20202087202020892F2F2FA61A1A1A7C656565F100000011000000000000
      0000000000000B06003C000000000000000014B1FFFF14B1FFFF17AFFBFF7072
      73FF16B0FCFF14B1FFFF14B1FFFF15B0FDFF6F7374FF18AEF9FF14B1FFFF14B1
      FFFF717171FF717171FF717171FF636363EE14B1FFFF14B1FFFF3D96C2FF5D7E
      90FF607D8CFF2AA2DEFF5A8295FF5B8194FF647A85FF4093BDFF14B1FFFF14B1
      FFFF717171FF717171FF717171FF636363EE00000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000012464646C9434343C50101
      0119202020872A2A2A9D404040C004040434606060EC00000008000000000000
      00000000000000000000000000000000000014B1FFFF14B1FFFF14B1FFFF5A82
      95FF6F7274FF14B1FFFF14B1FFFF6F7374FF5F7E8EFF14B1FFFF14B1FFFF14B1
      FFFF0000000000000000000000000000000014B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF5A8295FF319DD3FF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF0000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000323232AA3B3B3BB90000
      000020202087464646C94B4B4BD00303032B18181877494949CD3C3C3CBA0000
      000000000000000000000000000000000000129ADEEE14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF129E
      E3F100000000000000000000000000000000129ADEEE14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF129E
      E3F10000000000000000000000000000000000000000606060EB717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF636363EE00000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000090000000C0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000A2E018B03100052186E
      02D6229A02FE197302DB0414005D000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000B00000001000000000000000000000000666666F2717171FF7171
      71FF717171FF717171FF717171FF717171FF00000000229C02FF1F8B02F10108
      003D0000000201060036197102D90414005C0000000000000000000000000000
      000000000000636363EF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F2000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000262626946D6D
      6DFA656565F11F1F1F860000000400000009666666F3454545C8000000102525
      2593707070FE4E4E4ED3010101190000000000000000717171FF000000000000
      00000000000000000000000000000000000000000000229C02FF229C02FF0929
      0184000000000000000001060036197002D80000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000555555DE5555
      55DE1414146C717171FF1D1D1D82000000000A0A0A4E363636B1444444C67171
      71FE1414146C00000016000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FE00000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000080000
      000600000003666666F2646464F00000000500000000000000075E5E5EE86E6E
      6EFC0000001500000000000000000000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F00000000166401CD020A00420000
      0000000000000824007C229C02FF229C02FF0000000000000000000000000000
      00000209003F0707074000000000717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000003D3D3DBC717171FF050505380000000011111164717171FE3D3D
      3DBC404040C00B0B0B52000000020000000000000000717171FF000000000000
      00000000000000000000000000000000000000000000030F004F1B7802E0020A
      00420000000A020A00411E8802EE229C02FF00000000000000000000000B0000
      0010229A02FD0B3201920000000B000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001E1E1E83717171FF18181876000000001B1B1B7D4E4E4ED40000
      000A1E1E1E856B6B6BF8020202260000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F0000000000000000030F00501768
      01D0209202F6176901D203100052072000740000000000000000209102F61E89
      02EF229C02FF229C02FF0D3E01A20000000014B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF00000000717171FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000909094B717171FF383838B40000000000000000000000000000
      00000000000000000003000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000202022900000000000000000000000000000000229C02FF0000
      0000209102F6071F007200000003000000000000000000000000000000000000
      00000000000000000000717171FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      00000000000000000012717171FE646464F00000000300000000000000000000
      00000000000000000000000000000000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F000000001C1C1C7F00000000D776
      10FF00000000717171FF000000000000000000000000000000001E8902EF0000
      0000000300260C0C0C5400000000717171FF717171FF717171FF717171FF7171
      71FF717171FF00000000717171FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      00000000000000000000505050D7717171FF0404043300000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001F1F1F87717171FF717171FF717171FF363636B1000000000000
      00000000000000000000000000000000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F000000001C1C1C7F00000000D776
      10FF00000000717171FF0000000000000000129BE0EF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF129FE5F20000
      00000000000000000000717171FF0000000000000000D77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      000000000000000000000E0E0E5D717171FF2E2E2EA300000000010101190000
      00090000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000014B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      00000000000000000000717171FF0000000000000000D77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      00000000000000000000000000115F5F5FEA5E5E5EE9161616716D6D6DFB3131
      31A80000000000000000000000000000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F000000001C1C1C7F00000000D776
      10FF00000000717171FF000000000000000014B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      00000000000000000000717171FF0000000000000000D77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      000000000000000000000000000004040431434343C4676767F4626262ED1212
      12660000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000014B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF7171
      71FF717171FF717171FF636363EE000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000014B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000626262EE717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F200000000000000001196D8EB14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF129ADEEE0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006666
      66F2717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF696969F60000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000B0000000100000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000262626946D6D
      6DFA656565F11F1F1F860000000400000009666666F3454545C8000000102525
      2593707070FE4E4E4ED301010119000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000636363EF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000555555DE5555
      55DE1414146C717171FF1D1D1D82000000000A0A0A4E363636B1444444C67171
      71FE1414146C0000001600000000000000000000000000000000010600340A0A
      0A4C0000000000000000717171FF717171FF717171FF000000001C1C1C7F0000
      0000D77610FF0000000000000000717171FF00000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000080000
      000600000003666666F2646464F00000000500000000000000075E5E5EE86E6E
      6EFC000000150000000000000000000000000000000000000000219702FB092A
      0185000000070000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000717171FF00000000229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF0824007C020A00420826
      007F0109003E00000000717171FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000003D3D3DBC717171FF050505380000000011111164717171FE3D3D
      3DBC404040C00B0B0B520000000200000000229C02FF229C02FF229C02FF229C
      02FF0D3E01A100000000717171FF717171FF717171FF000000001C1C1C7F0000
      0000D77610FF0000000000000000717171FF00000000717171FF00000000229C
      02FF229C02FF229C02FF229C02FF229C02FF0824007C020A00420826007F0109
      003E0000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001E1E1E83717171FF18181876000000001B1B1B7D4E4E4ED40000
      000A1E1E1E856B6B6BF802020226000000000000000000000000219402F90825
      007D000000050000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000717171FF00000000229C
      02FF229C02FF229C02FF229C02FF0824007C000000000109003E0109003E0000
      00000000000000000000717171FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      0000000000000909094B717171FF383838B40000000000000000000000000000
      00000000000000000003000000000000000000000000000000000105002E0909
      09480000000000000000717171FF717171FF717171FF000000001C1C1C7F0000
      0000D77610FF0000000000000000717171FF00000000717171FF000000000824
      007C229C02FF229C02FF0824007C000000000000000000000000000000000000
      00000000000000000000717171FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      00000000000000000012717171FE646464F00000000300000000000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000717171FF000000000000
      00000824007C0824007C00000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000000000000000000000000000000000
      00000000000000000000505050D7717171FF0404043300000000000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF00000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000000000000717171FF00000000717171FF000000000000
      0000000000000000000000000000000000000000000005334A8A14ABF7FB0639
      53920000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001F1F1F87717171FF717171FF717171FF363636B1000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF00000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000000000000717171FF00000000717171FF000000000000
      0000000000000000000000000000000000000000000012A0E7F314B1FFFF14AB
      F7FB0000000000000000717171FF0000000000000000D77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      000000000000000000000E0E0E5D717171FF2E2E2EA300000000010101190000
      0009000000000000000000000000000000000000000000000000000000007171
      71FF00000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000000000000717171FF00000000717171FF000000000000
      00000000000000000000000000000000000000000000052E438312A0E7F30533
      4A8A0000000000000000717171FF0000000000000000D77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      00000000000000000000000000115F5F5FEA5E5E5EE9161616716D6D6DFB3131
      31A8000000000000000000000000000000000000000000000000000000007171
      71FF00000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000000000000717171FF00000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000D77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      000000000000000000000000000004040431434343C4676767F4626262ED1212
      1266000000000000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000606060EB717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006262
      62EE717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF666666F20000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000A2E018B03100052186E
      02D6229A02FE197302DB0414005D000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006666
      66F2717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF696969F60000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000666666F2717171FF7171
      71FF717171FF717171FF717171FF717171FF00000000229C02FF1F8B02F10108
      003D0000000201060036197102D90414005C666666F2717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF696969F60000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      00000000000000000000000000000000000000000000229C02FF229C02FF0929
      0184000000000000000001060036197002D8717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000010600340A0A
      0A4C000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000636363EF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F20000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000219702FB092A
      0185000000070000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F00000000166401CD020A00420000
      0000000000000824007C229C02FF229C02FF717171FF00000000000000007171
      71FF717171FF717171FF717171FF717171FF000000001F8C02F2229C02FF229C
      02FF229C02FF229C02FF229C02FF209202F6229C02FF229C02FF229C02FF229C
      02FF0D3E01A100000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF0000000000000000717171FF00000000717171FF00000000229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF0824007C020A00420826
      007F0109003E00000000717171FF0000000000000000717171FF000000000000
      00000000000000000000000000000000000000000000030F004F1B7802E0020A
      00420000000A020A00411E8802EE229C02FF717171FF00000000000000000000
      00000000000000000000000000000000000000000000229C02FF229C02FF229C
      02FF00000000229C02FF229C02FF229C02FF0000000000000000219402F90825
      007D000000050000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000717171FF00000000229C
      02FF229C02FF229C02FF229C02FF229C02FF0824007C020A00420826007F0109
      003E0000000000000000717171FF0000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F0000000000000000030F00501768
      01D0209202F6176901D20310005207200074717171FF00000000000000001B1B
      D1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF00000000229C02FF229C02FF229C
      02FF00000000229C02FF229C02FF229C02FF00000000000000000105002E0C0C
      0C5400000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000000000000717171FF00000000717171FF00000000229C
      02FF229C02FF229C02FF229C02FF0824007C000000000109003E0109003E0000
      00000000000000000000717171FF0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000020202290000000000000000717171FF00000000000000000000
      00000000000000000000000000000000000000000000229C02FF000000000000
      0000000000000000000000000000229C02FF0000000000000000000000007171
      71FF00000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000000000000717171FF00000000717171FF000000000824
      007C229C02FF229C02FF0824007C000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F000000001C1C1C7F00000000D776
      10FF00000000717171FF0000000000000000717171FF00000000000000001B1B
      D1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF00000000229C02FF229C02FF229C
      02FF00000000229C02FF229C02FF229C02FF0000000000000000000000007171
      71FF00000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000000000000717171FF00000000717171FF000000000000
      00000824007C0824007C00000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      00000000000000000000000000000000000000000000229C02FF229C02FF229C
      02FF00000000229C02FF229C02FF229C02FF0000000000000000000000007171
      71FF00000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000000000000717171FF00000000717171FF000000000000
      0000000000000000000000000000000000000000000005334A8A14ABF7FB0639
      53920000000000000000717171FF0000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F000000001C1C1C7F00000000D776
      10FF00000000717171FF0000000000000000717171FF00000000000000007171
      71FF717171FF717171FF717171FF717171FF000000001E8802EE229C02FF229C
      02FF229C02FF229C02FF229C02FF1F8C02F20000000000000000000000007171
      71FF00000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000000000000717171FF00000000717171FF000000000000
      0000000000000000000000000000000000000000000012A0E7F314B1FFFF14AB
      F7FB0000000000000000717171FF0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF00000000000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F0000000000000000717171FF00000000717171FF000000000000
      00000000000000000000000000000000000000000000052E438312A0E7F30533
      4A8A0000000000000000717171FF0000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F000000001C1C1C7F00000000D776
      10FF00000000717171FF0000000000000000717171FF00000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF000000000000
      0000717171FF0000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000606060EB717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000626262EE717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F20000000000000000626262EE717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF666666F20000000000000000000000000000000000000000000000006262
      62EE717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF666666F20000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000010000000F000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000C0C60AD10107BC408083D8B0000
      00000000000000000000717171FF000000000000000000000000000000000000
      00000000000000000000636363EF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF666666F20000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000666666F2717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF696969F600000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000202124B04042369121287CD0000
      00000000000000000000717171FF000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000505246B06062D780A0A49970000
      00000000000000000000717171FF000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000717171FF00000000000000000000000007073B88141497D905052B740000
      00000000000000000000717171FF00000000121288CE14149EDE11117FC70000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000006666
      66F2717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF696969F600000000000000000000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F000000001C1C1C7F00000000D776
      10FF00000000717171FF00000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000010108340F0F77C10202144F0000
      00001B1BD1FF00000000717171FF0000000000000000D77610FFD77610FFD776
      10FFD77610FF0000000000000000717171FF0000000000000000000000003F3F
      3FBE000000030000000000000000000000000000000000000000000000000000
      0000717171FF00000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000653808AF01010018000000000000
      0000626262EE717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F20000000007073A870000021D141499DB0000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000053131
      31A86D6D6DFB1F1F1F8500000000000000000000000081470AC68C4D0BCE0000
      0000717171FF00000000000000000000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F000000001C1C1C7F00000000D776
      10FF00000000717171FF0000000000000000D77610FFB8650EEC1A0E025A0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000005052870141498DA0A0A4B990000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000005353535AE7171
      71FF717171FF717171FF2121218B0000000000000003D77610FFC96E0FF70000
      0000717171FF00000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF0000000000000000D77610FFB2610EE8160C01520000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF000000002F2F2FA4717171FF7171
      71FF717171FF717171FF717171FF2121218B04020025D77610FF683908B20000
      0000717171FF00000000000000000000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F000000001C1C1C7F00000000D776
      10FF00000000717171FF00000000000000005C3207A701000014000000000000
      0000666666F2717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF696969F600000000000000001B1BD1FF000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF00000000696969F5717171FF7171
      71FF717171FF717171FF717171FF1A1A1A7C2A170371BC670EEF050200280000
      0000717171FF00000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000000000001B1BD1FF000000000000
      00001B1BD1FF00000000717171FF0000000000000000D77610FFD77610FFD776
      10FFD77610FF0000000000000000717171FF0000000016161671717171FF7171
      71FF717171FF717171FF1A1A1A7C030100214D2A059905020027000000000000
      0000717171FF00000000000000000000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F000000001C1C1C7F00000000D776
      10FF00000000717171FF00000000000000000000000000000000000000000000
      0000717171FF00000000000000000000000000000000D77610FF000000000000
      00000000000000000000717171FF000000000B0B5AA71B1BD1FF000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000171717747171
      71FF717171FF1A1A1A7C00000000000000000000000000000000000000000000
      0000717171FF00000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000717171FF00000000000000000000000000000000D77610FF000000000000
      00000000000000000000717171FF0000000001010A381818B6EE000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000001D1D
      1D821A1A1A7C00000000000000000000000000000000666666F2717171FF7171
      71FF555555DD00000000000000000000000000000000717171FF000000007171
      71FF717171FF717171FF000000001C1C1C7F000000001C1C1C7F00000000D776
      10FF00000000717171FF00000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000005C3207A7D77610FF000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000717171FF0000000000000000000000004343
      43C50000000000000000000000000000000000000000717171FF717171FF5555
      55DD0101011E00000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000B06003BB6640EEB000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      00000000000000000000606060EB717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF636363EE0000000000000000000000007171
      71FF0000000000000000000000000000000000000000717171FF555555DD0101
      011E0000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006262
      62EE717171FF717171FF717171FF717171FF717171FF555555DD0101011E0000
      00000000000000000000000000000000000000000000626262EE717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F200000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000666666F27171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF696969F6000000000000000000000000000000000000
      0000717171FF00000000000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF0000000000000000717171FF000000000000000000000000000000000000
      0000717171FF000000000000000000000000000000001B1BD1FF000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000696969F50000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF00000000000000000606317D1717AEE91B1BD1FF0505256C0000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000006666
      66F2717171FF717171FF555555DD000000000000000000000000020202230000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF00000000000000001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF0000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000001140F0F73BD1B1BD1FF000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000007171
      71FF717171FF555555DD0101011E000000000000000000000000653808AF0101
      001800000000000000000000000000000000000000001B1BD1FF1B1BD1FF1B1B
      D1FF0000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF000000000000000000000000010108331A1AC3F7000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000007171
      71FF555555DD0101011E00000000000000000000000000000000D77610FFB865
      0EEC1A0E025A0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000653808AF01010018000000000000
      0000626262EE717171FF717171FF717171FF717171FF717171FF717171FF5555
      55DD0101011E0000000000000000000000000000000000000000D77610FFB261
      0EE8160C0152000000000000000000000000000000001B1BD1FF1B1BD1FF1B1B
      D1FF0000000000000000717171FF00000000653808AF01010018000000000000
      0000626262EE717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000653808AF01010018000000000000
      0000626262EE717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F200000000D77610FFB8650EEC1A0E025A0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000005C3207A70100
      0014000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000D77610FFB8650EEC1A0E025A0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D77610FFB8650EEC1A0E025A0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D77610FFB2610EE8160C01520000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000020202290000
      000000000000D77610FFD77610FFD77610FF000000001B1BD1FF1B1BD1FF1B1B
      D1FF0000000000000000717171FF00000000D77610FFB2610EE8160C01520000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D77610FFB2610EE8160C01520000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000005C3207A701000014000000000000
      0000666666F2717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF696969F60000000000000000000000006B6B6BF80000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000005C3207A701000014000000000000
      0000666666F2717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF696969F6000000005C3207A701000014000000000000
      0000666666F2717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF696969F6000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000717171FF0000
      000000000000D77610FFD77610FFD77610FF000000001B1BD1FF1B1BD1FF1B1B
      D1FF0000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000008C4D0BCEA35A0DDE83480AC70000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000717171FF0000
      000000000000D77610FFD77610FFD77610FF000000001B1BD1FF1B1BD1FF1B1B
      D1FF0000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000D77610FFD77610FFD77610FFD77610FFD776
      10FF0000000000000000717171FF000000000000000000000000000000000000
      0000717171FF000000000000000000000000080400347B4309C1140B014F0000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000003C2104870201001D9E570BDB0000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000D77610FFD77610FFD77610FFD77610FFD776
      10FF0000000000000000717171FF000000000000000000000000000000000000
      0000717171FF000000000000000000000000291603709D560CDA4D2B05990000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000626262EE7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F2000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000666666F2717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF696969F6000000000000000000000000666666F2717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF696969F6000000000000000000000000666666F2717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF696969F6000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF00000000717171FF717171FF717171FF7171
      71FF717171FF00000000000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FF00000000D77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FF00000000D77610FFD77610FF00000000D77610FFD776
      10FF0000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF00000000717171FF717171FF717171FF7171
      71FF717171FF00000000000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FF00000000D77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FF00000000D77610FFD77610FF00000000D77610FFD776
      10FF0000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF00000000717171FF717171FF717171FF7171
      71FF717171FF00000000000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FF00000000D77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FF00000000D77610FFD77610FF00000000D77610FFD776
      10FF0000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF00000000717171FF717171FF717171FF7171
      71FF717171FF00000000000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FF00000000D77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FF00000000D77610FFD77610FF00000000D77610FFD776
      10FF0000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF00000000717171FF717171FF717171FF7171
      71FF717171FF00000000000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FF00000000D77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FF00000000D77610FFD77610FF00000000D77610FFD776
      10FF0000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF00000000717171FF717171FF717171FF7171
      71FF717171FF00000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000626262EE717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F2000000000000000000000000626262EE717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F2000000000000000000000000626262EE717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F2000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000656565F17171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF686868F500000000000000000000000000000000656565F17171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF686868F5000000000000000000000000666666F2717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF696969F600000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000666666F2717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF696969F600000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FF00000000D77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FF00000000D77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FF00000000D77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FF00000000D77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FF717171FF00000000000000000000000000000000717171FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FF717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000D77610FFD77610FFD77610FF00000000D77610FFD77610FFD77610FF0000
      000000000000717171FF000000000000000000000000626262EE717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F200000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000626262ED7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF656565F100000000000000000000000000000000626262ED7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF656565F1000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000626262EE717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F200000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006666
      66F2717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF696969F6000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000666666F27171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF696969F600000000000000000000000000000000666666F27171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF696969F600000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF00000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000666666F27171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF696969F60000000000000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF00000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000717171FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FF717171FF00000000000000000000000000000000717171FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FF717171FF0000000000000000666666F2717171FF717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF0000000000000000717171FF00000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF0000000000000000717171FF00000000000000007171
      71FF000000000000000000000000000000000000000000000000000000006666
      66F2717171FF717171FF555555DD000000000000000000000000717171FF0000
      000000000000D77610FFD77610FFD77610FFD77610FFD77610FF000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF0000000000000000717171FF00000000000000007171
      71FF000000000000000000000000000000000000000000000000000000007171
      71FF717171FF555555DD0101011E000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF0000000000000000717171FF00000000000000007171
      71FF000000000000000000000000000000000000000000000000000000007171
      71FF555555DD0101011E00000000000000000000000000000000717171FF0000
      000000000000D77610FFD77610FFD77610FFD77610FFD77610FF000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF0000000000000000717171FF00000000000000006262
      62EE717171FF717171FF717171FF717171FF717171FF717171FF717171FF5555
      55DD0101011E0000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      000000000000D77610FFD77610FFD77610FFD77610FFD77610FF000000000000
      0000717171FF0000000000000000000000000000000000000000717171FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FF717171FF00000000000000000000000000000000717171FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FF717171FF0000000000000000717171FF00000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      00000000000000000000666666F2717171FF717171FF555555DD000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000D77610FF00000000000000000000000000000000D77610FF0000
      000000000000717171FF0000000000000000717171FF00000000000000000000
      00000000000000000000717171FF717171FF555555DD0101011E000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000626262EE7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F200000000000000000000000000000000626262EE7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F20000000000000000717171FF00000000000000000000
      00000000000000000000717171FF555555DD0101011E00000000000000000000
      0000000000000000000000000000000000000000000000000000626262EE7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF666666F20000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000626262EE717171FF717171FF7171
      71FF717171FF717171FF555555DD0101011E0000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000636363EF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF666666F20000000000000000000000000000000000000000000000006363
      63EF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F200000000000000000000000000000000636363EF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF666666F200000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000D77610FFD776
      10FFD77610FFD77610FFD77610FF0000000000000000D77610FFD77610FFD776
      10FFD77610FFD77610FF00000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF00000000000000000000000000000000636363EF717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F
      3FBF00000000717171FF00000000000000000000000000000000D77610FFD776
      10FFD77610FFD77610FFD77610FF0000000000000000D77610FFD77610FFD776
      10FFD77610FFD77610FF00000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF00000000000000000000000000000000717171FF000000007171
      71FF000000000000000020110263351D047F3E22048922120266000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000100
      0012AA5D0DE3D77610FF4D2A059900000000000000004124048DD77610FFB061
      0DE7010000160000000000000000000000000000000000000000717171FF0000
      00000000000020110263351D047F3E2204892212026600000000000000000000
      0000717171FF00000000000000000000000000000000717171FF000000007171
      71FF00000000000000003B20048681470AC6573007A37D4409C20B06003A0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F
      3FBF00000000717171FF00000000000000000000000000000000000000005730
      06A2D77610FF7A4309C0000000040000000000000000000000026A3A08B3D776
      10FF603507AA0000000000000000000000000000000000000000717171FF0000
      0000000000003B20048681470AC6573007A37D4409C20B06003A000000000000
      0000717171FF00000000000000000000000000000000717171FF000000007171
      71FF0000000000000000160C0153BA670EEE21120265AA5D0DE30B06003C0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF000000000000000000000000000000000A050038D776
      10FFBD680EEF0201001B0000000000000000000000000000000001000013B261
      0DE8D77610FF0D07003F00000000000000000000000000000000717171FF0000
      000000000000160C0153BA670EEE21120265AA5D0DE30B06003C000000000000
      0000717171FF00000000000000000000000000000000717171FF000000007171
      71FF000000000000000010090147AA5D0DE33B200486B6640EEB2715026D0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      000000000000884B0ACB603507AA00000000000000005B3207A693500BD30000
      000000000000717171FF000000000000000000000000000000005F3407A9D776
      10FF2D1903750000000000000000000000000000000000000000000000002414
      0269D77610FF683908B100000000000000000000000000000000717171FF0000
      00000000000010090147AA5D0DE33B200486B6640EEB2715026D000000000000
      0000717171FF00000000000000000000000000000000717171FF000000007171
      71FF00000000000000000603002D633608AD4D2A0599774209BE341D037E0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      0000000000002715026DC36C0FF35C3207A75C3207A7C56C0FF42D1903750000
      000000000000717171FF00000000000000000000000000000000BA660EEDD776
      10FF010100180000000000000000000000000000000000000000000000000000
      000FD77610FFC76D0FF500000000000000000000000000000000717171FF0000
      0000000000000603002D633608AD4D2A0599774209BE341D037E000000000000
      0000717171FF00000000000000000000000000000000717171FF000000007171
      71FF000000000000000000000000180D02574325058F291603702414026A0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      00000000000001000015CF7210FA4224048E45260591D27410FC0201001B0000
      000000000000717171FF00000000000000000000000000000000C26B0FF3D776
      10FF000000110000000000000000000000000000000000000000000000000000
      0009D77610FFCF7210FB00000000000000000000000000000000717171FF0000
      00000000000000000000180D02574325058F291603702414026A000000000000
      0000717171FF00000000000000000000000000000000717171FF000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      00000000000000000000683908B149280595512C069C713E08B9000000000000
      000000000000717171FF0000000000000000000000000000000083480AC7D776
      10FF170D0155000000000000000000000000000000000000000000000000130A
      014DD77610FF8D4E0BCF00000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF00000000000000000000000000000000717171FF000000007171
      71FF000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      00000000000000000000170C0154AB5E0DE4B3630DE91C0F025C000000000000
      000000000000717171FF000000000000000000000000000000002514026BD776
      10FF9F580CDC0100001400000000000000000000000000000000000000119853
      0BD7D77610FF2B17037300000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF00000000000000000000000000000000717171FF000000006060
      60EB717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF636363EE00000000000000000000000000000000717171FF0000
      0000000000000000000000000007BB670EEEC36B0FF30000000B000000000000
      000000000000717171FF0000000000000000000000000000000000000006894B
      0BCCD77610FF9F580CDC170D0155000000110000000F160C01529A550BD8D776
      10FF91500BD10000000800000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF00000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000717171FF00000000000000000000000000000000000000000100
      0017894B0BCCD77610FFD77610FFD77610FFD77610FFD77610FFD77610FF8F4E
      0BD00201001B0000000000000000000000000000000000000000606060EB7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF636363EE00000000000000000000000000000000606060EB717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF6363
      63EE000000000000000000000000000000000000000000000000606060EB7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF636363EE00000000000000000000000000000000000000000000
      0000000000062514026B83480AC7C36B0FF3C36B0FF385490AC92715036E0000
      0007000000000000000000000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000000000000909094B5757
      57E06D6D6DFA2E2E2EA30000000B000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000070737840000000000000000000000000000000000000000000000000707
      378400000000000000000000000000000000000000000909094B5C5C5CE60505
      05390000000C313131A8404040C00000000B0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000636363EF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF666666F20000000000000000000000000000000000000000636363EF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF666666F20000000000000000000000000000000000000000000000000000
      00001B1BD1FF0707378400000000000000000000000000000000070737841B1B
      D1FF0000000000000000000000000000000000000000535353DB0505053B0000
      00000000000000000004313131A8404040C00000000A00000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00001B1BD1FF1B1BD1FF070737840000000000000000070737841B1BD1FF1B1B
      D1FF0000000000000000000000000000000000000000646464F1000000170000
      0000000000000000000000000004353535AE2424249000000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF0000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00001B1BD1FF1B1BD1FF1B1BD1FF07073784070737841B1BD1FF1B1BD1FF1B1B
      D1FF000000000000000000000000000000000000000027272796393939B50000
      000700000000505050D6080808450606063C4D4D4DD200000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF000000000000000000000000000000000000000000000005353535AE3838
      38B4000000070505053A5E5E5EE8111111652323238F00000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF0000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF000000000000000000000000000000000000000000000000000000053535
      35AE3C3C3CBA08080846101010615E5E5EE8080808452323238F4D4D4DD22424
      24900000000A0000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF000000000000000000000000000000000000000000000000000000000000
      00051E1E1E84464646C92323238E0505053A5E5E5EE8111111650606063C3535
      35AE404040C00000000B00000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF0000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF0000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000002323238E101010615E5E5EE8080808450000
      0004313131A8404040C00000000B000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000464646C9080808460505053A505050D60000
      000000000004313131A82E2E2EA2000000000000000000000000717171FF0000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF0000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000001E1E1E843C3C3CBA00000007000000000000
      0000000000000000000C6B6B6BF9000000000000000000000000717171FF0000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00001B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000005353535AE383838B4000000070000
      00000000000005050539585858E1000000000000000000000000717171FF0000
      000014B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF0000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      00003F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF3F3F3FBF0000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00001717B1EB1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1818
      B6EE000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000005353535AE393939B50000
      00170505053B5C5C5CE60A0A0A4C000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000005272727966565
      65F1535353DB0909094A00000000000000000000000000000000606060EB7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF636363EE0000000000000000000000000000000000000000606060EB7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF636363EE0000000000000000000000000000000000000000000000000000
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
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000636363EF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F20000000000000000636363EF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F2000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000006666
      66F2717171FF717171FF555555DD00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000007171
      71FF717171FF555555DD0101011E00000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F0000000000000000717171FF00000000229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF0824007C020A00420826
      007F0109003E00000000717171FF0000000000000000717171FF00000000229C
      02FF229C02FF229C02FF229C02FF229C02FF229C02FF0824007C020A00420826
      007F0109003E00000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000007171
      71FF555555DD0101011E0000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F0000000000000000717171FF00000000229C
      02FF229C02FF229C02FF229C02FF229C02FF0824007C020A00420826007F0109
      003E0000000000000000717171FF0000000000000000717171FF00000000229C
      02FF229C02FF229C02FF229C02FF229C02FF0824007C020A00420826007F0109
      003E0000000000000000717171FF00000000653808AF01010018000000000000
      0000626262EE717171FF717171FF717171FF717171FF717171FF717171FF5555
      55DD0101011E0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF00000000229C
      02FF229C02FF229C02FF229C02FF0824007C000000000109003E0109003E0000
      00000000000000000000717171FF0000000000000000717171FF00000000229C
      02FF229C02FF229C02FF229C02FF0824007C000000000109003E0109003E0000
      00000000000000000000717171FF00000000D77610FFB8650EEC1A0E025A0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F0000000000000000717171FF000000000824
      007C229C02FF229C02FF0824007C000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000717171FF000000000824
      007C229C02FF229C02FF0824007C000000000000000000000000000000000000
      00000000000000000000717171FF00000000D77610FFB2610EE8160C01520000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F0000000000000000717171FF000000000000
      00000824007C0824007C00000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000717171FF000000000000
      00000824007C0824007C00000000000000000000000000000000000000000000
      00000000000000000000717171FF000000005C3207A701000014000000000000
      0000666666F2717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF696969F600000000000000001C1C1C7F1C1C1C7F1C1C
      1C7F1C1C1C7F000000001C1C1C7F1C1C1C7F1C1C1C7F1C1C1C7F000000001C1C
      1C7F1C1C1C7F1C1C1C7F1C1C1C7F0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000005334A8A14ABF7FB0639
      53920000000000000000717171FF0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000005334A8A14ABF7FB0639
      53920000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000012A0E7F314B1FFFF14AB
      F7FB0000000000000000717171FF0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000012A0E7F314B1FFFF14AB
      F7FB0000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000D77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FF0000000000000000717171FF000000000000
      00000000000000000000000000000000000000000000052E438312A0E7F30533
      4A8A0000000000000000717171FF0000000000000000717171FF000000000000
      00000000000000000000000000000000000000000000052E438312A0E7F30533
      4A8A0000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000D77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FF0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF0000000000000000D77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFD77610FF0000000000000000606060EB717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE0000000000000000606060EB717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF636363EE000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000007252525936767
      67F3676767F42828289800000009000000000000000000000007252525936767
      67F3676767F42828289800000009000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000024242490353535AF0000
      001400000012323232A928282898000000000000000024242490353535AF0000
      001400000012323232A9282828980000000000000000111185CB01010E440000
      000001010B3B131390D400000000000000000000000000000000209202F72092
      02F71F8C02F2104A01B000000012000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000010000130100001200000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000626262ED0101011A0000
      00000000000000000013676767F40000000000000000626262ED0101011A0000
      00000000000000000013676767F4000000000000000005052C761B1BD1FF1B1B
      D1FF1B1BD1FF0707358100000000000000000000000000000000229C02FF0416
      0060000000111E8902EF07200075000000000000000000000000000000000000
      000000000000000000000201001E683908B10000000000000000000000000000
      00000000000000000000000000002816036F2816036F00000000000000000000
      0000000000000000000000000000000000006C3C08B503010020000000000000
      000000000000000000000000000000000000000000005E5E5EE80101011D0000
      00000000000000000015717171FF0000000000000000717171FF0101011D0000
      00000000000000000015646464F100000000000000000000032214149EDE0000
      0000141493D60000062F00000000000000000000000000000000229C02FF0F45
      01AB0A2D018A219602FA020D004A000000000000000000000000000000000000
      0000000000042A170372C36B0FF3D77610FF0000000000000000000000000000
      0000000000000000000E4C2905974A2905974325058F512C069D000000100000
      000000000000000000000000000000000000D77610FFC66D0FF52D1903760000
      0005000000000000000000000000000000000000000026262694393939B50101
      011C0101011A353535AF717171FF0000000000000000717171FF393939B50101
      011C0101011A353535AF2A2A2A9C000000000000000000000000111185CB0202
      1451141499DB0000000000000000000000000000000000000000229C02FF1356
      01BE145A01C2114F01B600000006000000000000000000000000000000000905
      00358C4D0BCED77610FFD77610FFD77610FF00000008010000120603002C180D
      02574E2B069ABC670EEFD77610FF0B06003B08040033D77610FFC0690FF1512C
      069C190E02580603002D0100001200000008D77610FFD77610FFD77610FF904F
      0BD10A050038000000000000000000000000000000000303032B717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF0404043300000000000000000000000005052C761515
      A1E007073A880000000000000000000000000000000000000000229C02FF0416
      0061020B0044229C02FF020C004800000000000000000000000E45260591D274
      10FCD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FF703D08B80000000000000000673808B0D77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD37410FD492805950000000F000000000000000000000000404040BF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF454545C700000000000000000000000000000000000003221B1B
      D1FF010108350000000000000000000000000000000000000000229C02FF229C
      02FF209202F7135601BE0000001000000000160C0152AB5E0DE4D77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFAC5F0DE40201001C000000000000000001010018A65B0DE0D776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFAF600DE6180D025600000000000000000C0C0C557171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF0F0F0F5D00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001109014AA45A0DDFD77610FFD776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FF894B0BCC03020022000000000000000000000000000000000301001F8448
      0AC8D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FFD77610FFA75C0DE1140A014E0000000000000000000000055B5B
      5BE5717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF606060EB0000000800000000000000000000000000000000000000007540
      09BC1B0E025B000000000000000000000000000000002C180374D77610FFD776
      10FFD77610FF000000000000000000000000000000000000000B3E220489CF72
      10FBD77610FFD77610FFD77610FFD77610FFC76E0FF6A45A0DDF623507AC170D
      0155000000030000000000000000000000000000000000000000000000000000
      0002160C01525F3407AAA35A0DDEC76D0FF5D77610FFD77610FFD77610FFD776
      10FFD17310FC4124048D0000000C000000000000000000000000000000001C1C
      1C80717171FF717171FF717171FF0000000000000000717171FF717171FF7171
      71FF20202088000000000000000000000000000000000000000000000000130A
      014CA65B0DE00100001700000000000000000000000000000000361E0480D776
      10FFD77610FF0000000000000000000000000000000000000000000000000703
      002E83480AC7D77610FFD77610FFD77610FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D77610FFD77610FFD77610FF874A
      0BCA080400310000000000000000000000000000000000000000000000000101
      011A6D6D6DFA717171FF6F6F6FFD00000000000000006B6B6BF9717171FF6F6F
      6FFD010101210000000000000000000000000000000000000000000000000000
      0000391F0484A35A0DDE180D0256000000110000000F160C01529F580CDC7D45
      09C3D77610FF0000000000000000000000000000000000000000000000000000
      0000000000022414026ABE690FF0D77610FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D77610FFC16A0FF22715036E0000
      0003000000000000000000000000000000000000000000000000000000000000
      00001B1B1B7E676767F32222228E00000000000000001F1F1F86676767F32121
      2189000000000000000000000000000000000000000000000000000000000000
      000000000000120A014A744009BCC0690FF1C16A0FF27B4309C1160C01530000
      00002C1803740000000000000000000000000000000000000000000000000000
      00000000000000000000020100195F3407A90000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000633608AD0201001B000000000000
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
      0000000000000000000000000000000000000000000000000000000000040000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000F0801440000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000001A000000D40000
      0051000000000000000000000030000000400000004000000040000000400000
      0040000000400000004000000040000000400000000000000000000000000000
      00000532498913A5EFF70D73A6CE031D2B690000000100000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000391F0484D77610FF391F
      0484000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000001A000000D9000000FF0000
      00FA0000005100000000000000BF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000040D75A8CF14B1FFFF14B1FFFF0425367600000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000391F0484D77610FFD77610FFD776
      10FF391F04840000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000061000000A2000000FF0000
      00CB000000820000000E00000065000000870000008700000087000000870000
      0087000000870000008700000087000000870000000000000000000000000000
      000000000000010A0F3F14AFFDFE14B1FFFF063C579500000013000000000000
      0000000000000000000000000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000D77610FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000038000000FF0000
      008F000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000008B4C0BCDD57510FE0201
      001A000000000000000004253575063C579508090947696969F50B0B0B510000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000D77610FF0000
      00000000000000000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF000000000000000000000038000000FF0000
      008F000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000002B180374D77610FF2112
      02660000000000000000000000000000000E676767F43C3C3CBA02020D430404
      2268000000000000000000000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000D77610FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000038000000FF0000
      008F000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000201001CD47410FD6939
      08B2000000000000000000000000000000000909094802020D431919BBF11B1B
      CFFE0505256C0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000038000000FF0000
      008F0000000000000000000000AD000000E7000000E7000000E7000000E70000
      00E7000000E7000000E7000000E7000000E700000000000000007A4309C0D776
      10FFD77610FFD77610FFD77610FFC76E0FF60F08014503031A5C1B1BCDFD1B1B
      D1FF1B1BCFFE0505256C00000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000000000000000
      00000000000000000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF000000000000000000000038000000FF0000
      008F0000000000000000000000A7000000DF000000DF000000DF000000DF0000
      00DF000000DF000000DF000000DF000000DF000000000000000023130267D776
      10FF733F08BB361E0480361E0480AF600DE6C16A0FF20000000603031C5E1B1B
      CDFD1B1BD1FF1B1BCFFE0505256C000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000038000000FF0000
      008F000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000001000013CE71
      10FA6E3C08B60000000001000012CF7210FA6C3C08B500000000000000000303
      1C5E1B1BCDFD1B1BD1FF12128FD3000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000D77610FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000038000000FF0000
      008F000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006A3A
      08B3CE7110FA000000111E110261D77610FF1C0F025D00000000000000000000
      000003031C5E121288CE00000117000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000D77610FF0000
      00000000000000000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF000000000000000000000038000000FF0000
      008F000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000001A0E
      025AD77610FF1D10025F6A3A08B3C76D0FF50000000D00000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000D77610FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000065000000A8000000FF0000
      00CE000000880000000E0000006B0000008F0000008F0000008F0000008F0000
      008F0000008F0000008F0000008F0000008F0000000000000000000000000000
      000CC56C0FF47A4309C0CB700FF85D3307A80000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000321C037CD77610FFD77610FFD776
      10FF321C037C0000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000017000000D4000000FF0000
      00F80000004B00000000000000BF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF0000000000000000000000000000
      00005C3207A6D77610FFD77610FF140B01500000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000321C037CD77610FF321C
      037C000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000017000000CD0000
      004B00000000000000000000002A000000380000003800000038000000380000
      0038000000380000003800000038000000380000000000000000000000000000
      0000130A014ED77610FFBB670EEE000000070000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000B06003C0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000020000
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
      00000000000000000000717171FF717171FF0000000000000000717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF717171FF0000000000000000717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF717171FF0000000000000000717171FF7171
      71FF000000000000000000000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000000000000000
      00000000000000000000717171FF717171FF0000000000000000717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000020202283636
      36B26A6A6AF7717171FF717171FF717171FF0000000000000000717171FF7171
      71FF000000000000000000000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000002020227636363EF7171
      71FF717171FF717171FF717171FF717171FF0000000000000000717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000343434AD717171FF3535
      35AF0000001400000000717171FF717171FF0000000000000000717171FF7171
      71FF000000000000000000000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF000000000000000000000000646464F0717171FF0101
      011A0000000000000000717171FF717171FF0000000000000000717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000626262EE717171FF0101
      011D0000000000000000717171FF717171FF0000000000000000717171FF7171
      71FF000000000000000000000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF000000000000000000000000323232AA717171FF3939
      39B50101011C00000000717171FF717171FF0000000000000000717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000002020223606060EC7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000020202233232
      32AA636363EE717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000808408E121287CD0A0A
      4B9A000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00001B1BD1FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000004041C5F01010D421818
      BAF10000000000000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF000000000000000000000000000000000000
      00001B1BD1FF0000000000000000717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000004041E620505246B0F0F
      74BE000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000050527700000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000005052971141496D80A0A
      4998000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00001B1BD1FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000040000000C0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF000000000000000000000000121288CE14149EDE1111
      7FC7000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000131393D60B0B54A21A1A
      C5F8000001120000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000080400320000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000080400340000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000010108340F0F77C10202
      144F0000000000000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF00000000000000000C0C5FAC0D0D63B01A1A
      C5F800000010717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF0000000000000000000000000000000000000006371E
      0482CF7210FA000000000000000000000000717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000000000000000
      0000D07210FB3A2004850000000700000000717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000007073A870000021D1414
      99DB000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000A0A4B99050528711919
      C1F50000000B0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000522C069DD776
      10FFD77610FFD77610FFD77610FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000D77610FFD776
      10FFD77610FFD77610FF562F06A1000000000000000000000000000000000000
      0000000000000000000000000000000000000000000005052870141498DA0A0A
      4B99000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000011603031B5C0000
      062D000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000004311B
      037ACB7010F8000000000000000000000000717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000000000000000
      0000CD7010F9331C037D0000000500000000717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000603002C0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000703002E0000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000001B1BD1FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001B1BD1FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF000000000000000000000000000000001B1BD1FF0000
      00000000000000000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF00000000000000001B1BD1FF000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000B0B5AA71B1BD1FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000B0B5AA71B1BD1FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF00000000000000000000000001010A381818B6EE0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000001010A381818B6EE000000000000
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
      0000000000000000000000000000000000000606063F0606063F0606063F0606
      063F0606063F0606063F0606063F0606063F0606063F0606063F0606063F0606
      063F0606063F0606063F0606063F0606063F0606063F0606063F0606063F0606
      063F0606063F0606063F0606063F0606063F0606063F0606063F0606063F0606
      063F0606063F0606063F0606063F0606063F0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000606063F00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000606063F0606063F00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000606063F0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000313131A8717171FF5959
      59E20000000D00000000000000000101011A656565F1717171FF353535AF0000
      0000000000000000000000000000000000000606063F00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000606063F0606063F00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000606063F0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000017626262EE7171
      71FF2222228D00000000000000002F2F2FA6717171FF656565F10101011C0000
      0000000000000000000000000000000000000606063F0606063F0606063F0606
      063F0606063F0606063F0606063F0606063F0606063F0606063F0606063F0606
      063F0606063F0606063F0606063F0606063F0606063F0606063F0606063F0606
      063F0606063F0606063F0606063F0606063F0606063F0606063F0606063F0606
      063F0606063F0606063F0606063F0606063F000000004224058ED17310FC4928
      0595000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000111111637171
      71FF6D6D6DFB0404043007070742717171FF717171FF1414146B000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C56C0FF4D77610FFD173
      10FC0000000000000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF000000000000000000000000000000013F3F
      3FBF717171FF464646C8505050D6717171FF444444C600000002000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D77610FF321C037C0F0801440000
      0000000000000000000000000000000000000000000000000000000000000000
      0000484848CC3F3F3FBE00000000000000000000000000000000373737B34E4E
      4ED400000000000000000000000000000000000000003B200486C46C0FF44224
      048E000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000202
      02266A6A6AF7717171FF717171FF6D6D6DFA0303032C00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000321C037C391F0484D77610FF391F
      0484000000000000000000000000000000000000000000000000000000000000
      0000161616726F6F6FFD0101011A00000000000000000000000E6B6B6BF81919
      197A000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00001F1F1F87717171FF717171FF2323238F0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000D070140D77610FFD77610FFD776
      10FF391F04840000000000000000000000000000000000000000000000000000
      00000101011A6F6F6FFC4A4A4ACE3A3A3AB73A3A3AB7464646C9707070FE0101
      012000000000000000000000000000000000000000004224058ED17310FC4928
      0595000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00044A4A4ACE717171FF717171FF4F4F4FD50000000700000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000321C037CD77610FFD776
      10FFD77610FF391F048400000000000000000000000000000000000000000000
      0000000000003D3D3DBB575757E01C1C1C801C1C1C80595959E2424242C30000
      00000000000000000000000000000000000000000000C56C0FF4D77610FFD173
      10FC0000000000000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF000000000000000000000000000000001818
      1876717171FF676767F3595959E3717171FF1D1D1D8200000000000000000000
      0000000000000000000000000000000000000000000702020223000000010000
      0000000000000000000000000000010101180000000300000000321C037CD776
      10FFD77610FFD77610FF0D070140000000000000000000000000000000000000
      00000000000010101061696969F60000000E0000000E6B6B6BF8131313690000
      000000000000000000000000000000000000000000003B200486C46C0FF44224
      048E000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000020202236969
      69F5717171FF191919780A0A0A4F717171FF6D6D6DFA0303032E000000000000
      000000000000000000000000000000000000434343C55A5A5AE3484848CC7171
      71FF00000000717171FF555555DE656565F14E4E4ED40000000F00000000321C
      037CD77610FF321C037C391F04843E22048A0000000000000000000000000000
      0000000000000000000F696969F60F0F0F5D0E0E0E5C6D6D6DFA000000140000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000013D3D3DBB7171
      71FF535353DB0000000700000000363636B1717171FF474747CA000000030000
      0000070737831A1AC5F8141494D7141494D7606060EB1313136A0D0D0D587171
      71FF00000000717171FF1515156F000000126A6A6AF713131369000000000000
      00000B06003C391F0484D77610FF864A0ACA0000000000000000000000000000
      00000000000000000000323232AA393939B6363636B0373737B2000000000000
      000000000000000000000000000000000000000000004224058ED17310FC4928
      0595000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000F0F0F5F717171FF7171
      71FF0A0A0A4C00000000000000000101011F686868F5717171FF171717730000
      000000000114111182CA0606307B00000003070707412C2C2C9F4A4A4ACF7171
      71FF00000000717171FF0E0E0E5B00000002606060EC1B1B1B7E000000000000
      0000000000002C18037481470AC6000000110000000000000000000000000000
      000000000000000000000A0A0A506A6A6AF7676767F40D0D0D58000000000000
      00000000000000000000000000000000000000000000C56C0FF4D77610FFD173
      10FC0000000000000000717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF717171FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000080A0A4B9A0D0D64B11A1A1A7A242424903E3E3EBD4C4C
      4CD100000000717171FF525252D93B3B3BB9717171FE07070740000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000007626262ED666666F20000000A000000000000
      000000000000000000000000000000000000000000003B200486C46C0FF44224
      048E000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000505256D090947950000000E1B1BCAFB000000170B0B0B520E0E0E5B0000
      001500000000717171FF1414146D111111640707074000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000115111182C91515A0DF070739860000000000000000000000000000
      000000000000717171FF10101060000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000070737831A1AC5F8141494D7141494D70000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000114111182CA0606307B000000030000000000000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000313131A8717171FF5959
      59E20000000D00000000000000000101011A656565F1717171FF353535AF0000
      00000000000000000008090947950D0D64B10000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000242424914D4D4DD2656565F1646464F0484848CC17171774000000040000
      0000000000000000000000000000000000000000000000000000000000000000
      00001F1F1F874B4B4BD0646464F0656565F14A4A4ACF1A1A1A7A000000060000
      0000000000000000000000000000000000000000000000000017626262EE7171
      71FF2222228D00000000000000002F2F2FA6717171FF656565F10101011C0000
      000004042269090942900000000C1B1BCAFB0000000000000000000000000000
      0000000000000F0F0F5F4E4E4ED46F6F6FFC6D6D6DFA484848CC0C0C0C540000
      0000000000000000000000000000000000000000000000000000000000000000
      00006D6D6DFB383838B41D1D1D831F1F1F864A4A4ACF717171FF262626950000
      0000000000000000000000000000000000000000000000000000000000000000
      0000616161EC3A3A3AB81E1E1E841E1E1E85474747CA717171FF2D2D2DA10000
      0000000000000000000000000000000000000000000000000000111111637171
      71FF6D6D6DFB0404043007070742717171FF717171FF1414146B000000000000
      000000000115111180C81515A0DF070739860000000000000000000000000000
      00000D0D0D58717171FF606060EB2222228E20202089595959E2717171FE0B0B
      0B51000000000000000000000000000000000000000000000000000000000000
      0000010101220000000000000000000000000000000A666666F2686868F50000
      0000000000000000000000000000000000000000000000000000000000000000
      000001010120000000000000000000000000000000065F5F5FEA6D6D6DFB0000
      0008000000000000000000000000000000000000000000000000000000013F3F
      3FBF717171FF464646C8505050D6717171FF444444C600000002000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000454545C76F6F6FFD0303032C00000000000000000101011D6B6B6BF84444
      44C6000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000101011D6B6B6BF8606060EB0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000001010119666666F26B6B6BF90000
      0007000000000000000000000000000000000000000000000000000000000202
      02266A6A6AF7717171FF717171FF6D6D6DFA0303032C00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000666666F24A4A4ACE00000000000000000000000000000000404040C06A6A
      6AF7000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000008131313695E5E5EE8717171FF1414146B0000
      0000000000000000000000000000000000000000000000000000000000006A6A
      6AF76A6A6AF76A6A6AF76A6A6AF76A6A6AF76D6D6DFB717171FF717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      00001F1F1F87717171FF717171FF2323238F0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FE3A3A3AB700000000000000000000000000000000353535AF7171
      71FF000000000000000000000000000000000000000000000000000000006A6A
      6AF76A6A6AF76A6A6AF76D6D6DFA717171FF717171FF717171FF717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0008000000080E0E0E5A5E5E5EE8717171FF606060EB10101060000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00044A4A4ACE717171FF717171FF4F4F4FD50000000700000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF3A3A3AB700000000000000000000000000000000353535AF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      000818181875717171FF656565F11D1D1D810000001400000000000000000000
      0000000000000000000000000000000000000000000000000000000000006A6A
      6AF76A6A6AF7717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF000000000000000000000000000000000000000000000000000000001818
      1876717171FF676767F3595959E3717171FF1D1D1D8200000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF3A3A3AB700000000000000000000000000000000353535AF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      00005E5E5EE96D6D6DFB02020226000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00085F5F5FEA6D6D6DFB02020226000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000020202236969
      69F5717171FF191919780A0A0A4F717171FF6D6D6DFA0303032E000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF3A3A3AB700000000000000000000000000000000353535AF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000626262EE696969F60000000F000000000000000000000000000000020000
      0000000000000000000000000000000000000000000000000000000000000000
      0000626262ED696969F60000000F000000000000000000000000000000020000
      00000000000000000000000000000000000000000000000000013D3D3DBB7171
      71FF535353DB0000000700000000363636B1717171FF474747CA000000030000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF3A3A3AB700000000000000000000000000000000353535AF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      00001E1E1E83717171FF505050D71D1D1D811A1A1A7C2F2F2FA6191919790000
      0000000000000000000000000000000000000000000000000000000000000000
      00001E1E1E83717171FF505050D71D1D1D811A1A1A7C2F2F2FA6191919790000
      000000000000000000000000000000000000000000000F0F0F5F717171FF7171
      71FF0A0A0A4C00000000000000000101011F686868F5717171FF171717730000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF3A3A3AB700000000000000000000000000000000353535AF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000021515156E4B4B4BD0676767F4696969F6555555DE0D0D0D580000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000021515156E4B4B4BD0676767F4696969F6555555DE0D0D0D580000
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000060402
      00250000000D0000000000000000000000000000000000000000000000000000
      0000717171FF717171FF717171FF717171FF717171FE5A5A5AE4242424910000
      0011000000000000000000000000000000000000000000000000000000000000
      00000303032E717171FF717171FF717171FF555555DD00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000874A0ACAB8650EEC0000
      000500000000000000000D070141D77610FF3B20048601000014A65B0DE0CF72
      10FAAD5F0DE58D4D0BCFD77610FF010000160000000000000000000000000000
      0000717171FF717171FF5A5A5AE3454545C7575757E0717171FF717171FF4747
      47CA000000030000000000000000000000000000000000000000000000000000
      00000000000000000000575757DF606060EC0000000100000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000F0F0F5F4E4E4ED46F6F6FFC6D6D6DFA484848CC0C0C0C540000
      000000000000000000000000000000000000000000002615026DD77610FF2313
      02680A0500380A0500385B3107A6D77610FF05030029150B0151D77610FF1A0E
      025900000002764009BDD77610FF000000010000000000000000000000000000
      0000717171FF717171FF1C1C1C80000000000000000124242490717171FF7171
      71FF0505053B0000000000000000000000000000000000000000000000000000
      00000000000000000000323232A9717171FF0202022300000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000D0D0D58717171FF606060EB2222228E20202089595959E2717171FE0B0B
      0B51000000000000000000000000000000000000000001000014CD7010F9D776
      10FFD77610FFD77610FFD77610FF86490AC90000000003010020BA660EED9350
      0BD3311B037A623507ACD77610FF000000000000000000000000000000000000
      0000717171FF717171FF1C1C1C8000000000000000000C0C0C54717171FF7171
      71FF090909490000000000000000000000000000000000000000000000000000
      0000000000000000000017171774717171FF0D0D0D5900000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000454545C76F6F6FFD0303032C00000000000000000101011D6B6B6BF84444
      44C6000000000000000000000000000000000000000000000000653808AFCD70
      10F9040200241B0F025CD77610FF2514026B000000000000000001000013150C
      01512F1A0378A85C0DE2D77610FF000000000000000000000000000000000000
      0000717171FF717171FF2C2C2CA0070707410E0E0E5A525252D9717171FF5C5C
      5CE50000000D0000000000000000000000000000000000000000000000000000
      000000000000000000000606063E717171FF2323238F00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000666666F24A4A4ACE00000000000000000000000000000000404040C06A6A
      6AF7000000000000000000000000000000000000000000000000150C0152D776
      10FF1A0E0259512C069CCD7010F9010000130000000001000014C36B0FF34626
      059201000016743F08BBCD7010F9000000000000000000000000000000000000
      0000717171FF717171FF717171FF717171FF717171FF6A6A6AF72E2E2EA20202
      0223000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000B6F6F6FFC434343C400000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FE3A3A3AB700000000000000000000000000000000353535AF7171
      71FF00000000000000000000000000000000000000000000000000000006B865
      0EEC6B3B08B4BA670EEE643708AE000000000000000000000000201102639E57
      0CDBC96E0FF7A75C0DE12514026B000000000000000000000000000000000000
      0000717171FF717171FF424242C3202020883C3C3CBA717171FF414141C20000
      0017000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000004C4C4CD1696969F600000005000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF3A3A3AB700000000000000000000000000000000353535AF7171
      71FF000000000000000000000000000000000000000000000000000000004827
      0594D77610FFD77610FF140B0150000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF717171FF1C1C1C8000000000000000014D4D4DD2717171FF3232
      32AB000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000002929299B717171FF04040431000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF3A3A3AB700000000000000000000000000000000353535AF7171
      71FF000000000000000000000000000000000000000000000000000000000905
      0036D77610FFB6640EEB00000006000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF717171FF1C1C1C80000000000101011A5A5A5AE3717171FF5151
      51D8000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000011111166717171FF12121267000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF3A3A3AB700000000000000000000000000000000353535AF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF717171FF676767F35E5E5EE96F6F6FFD717171FF717171FF2323
      238E000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000003030330717171FF2A2A2A9D000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF3A3A3AB700000000000000000000000000000000353535AF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF717171FF717171FF717171FF686868F54D4D4DD3191919780000
      0005000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000014717171FF717171FF717171FF606060EB0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF3A3A3AB700000000000000000000000000000000353535AF7171
      71FF000000000000000000000000000000000000000000000000000000000000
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
      00000532498913A5EFF70D73A6CE031D2B690000000100000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000040D75A8CF14B1FFFF14B1FFFF0425367600000000000000000000
      00000000000000000000000000000000000000000000894B0BCCD77610FF1B0E
      025B0000000000000000000000000000000000000000140B0150D77610FF9351
      0BD3000000000000000B353535AE0000000D0000000000000000484848CB7171
      71FF01010122000000000000000000000000000000000101011D707070FE4D4D
      4DD3000000000000000000000000000000000000000000000000000000000000
      0000494949CD252525920000000000000000000000001B1B1B7C4F4F4FD50000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000010A0F3F14AFFDFE14B1FFFF063C579500000013000000000000
      0000000000000000000000000000000000000000000029170371D77610FF703D
      08B800000000000000000000000000000000000000005F3407A9D77610FF2E19
      0377000000002C2C2C9F717171FF2F2F2FA500000000000000001515156F7171
      71FF171717740000000000000000000000000000000016161672717171FF1818
      1876000000000000000000000000000000000000000000000000000000000000
      000017171774555555DE000000000000000000000000464646C91A1A1A7C0000
      000000000000000000000000000000000000000000008B4C0BCDD57510FE0201
      001A000000000000000004253575063C579508090947696969F50B0B0B510000
      0000000000000000000000000000000000000000000001010018D17410FCD274
      10FC0201001A0000000000000000000000000000000DC76E0FF6D37410FD0201
      001D0000000000000000717171FF000000000000000000000000000000176D6D
      6DFB484848CB05050538050505380505053805050538494949CD6F6F6FFD0101
      011C000000000000000000000000000000000000000000000000000000000000
      00000101011C6F6F6FFD717171FF717171FF717171FF717171FF020202230000
      000000000000000000000000000000000000000000002B180374D77610FF2112
      02660000000000000000000000000000000E676767F43C3C3CBA02020D430404
      2268000000000000000000000000000000000000000000000000713E08B9D776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FF764009BD0000
      00000000000000000000717171FF000000000000000000000000000000003838
      38B4717171FF717171FF717171FF717171FF717171FF717171FF3D3D3DBB0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000404040C020202087000000001C1C1C7F464646C8000000000000
      000000000000000000000000000000000000000000000201001CD47410FD6939
      08B2000000000000000000000000000000000909094802020D431919BBF11B1B
      CFFE0505256C00000000000000000000000000000000000000001D10025ED776
      10FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FF1E1102610000
      00000000000000000000717171FF000000000000000000000000000000000D0D
      0D58717171FF2828289809090948090909482E2E2EA4717171FF0F0F0F5F0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000012121267525252D9000000004B4B4BD01515156F000000000000
      00000000000000000000000000000000000000000000000000007A4309C0D776
      10FFD77610FFD77610FFD77610FFC76E0FF60F08014503031A5C1B1BCDFD1B1B
      D1FF1B1BCFFE0505256C000000000000000000000000000000000000000CC66D
      0FF5D77610FF050200270000000003010020D57510FEC76E0FF60000000E0000
      00000000000000000000717171FF000000000000000000000000000000000000
      0009656565F13A3A3AB60000000000000000484848CB686868F50000000D0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000136D6D6DFA0A0A0A4D6F6F6FFC01010119000000000000
      000000000000000000000000000000000000000000000000000023130267D776
      10FF733F08BB361E0480361E0480AF600DE6C16A0FF20000000603031C5E1B1B
      CDFD1B1BD1FF1B1BCFFE0505256C000000000000000000000000000000005A31
      07A5D77610FF381F048300000000311B037BD77610FF5C3207A6000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      00002A2A2A9D6D6D6DFA0000001202020224717171FF2F2F2FA4000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000373737B3555555DE3D3D3DBC00000000000000000000
      000000000000000000000000000000000000000000000000000001000013CE71
      10FA6E3C08B60000000001000012CF7210FA6C3C08B500000000000000000303
      1C5E1B1BCDFD1B1BD1FF12128FD300000000000000000000000000000000120A
      014BD77610FFA3590DDE0000000198530BD6D77610FF120A014B000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      000007070741717171FF101010601A1A1A7A717171FF09090948000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000E0E0E5A717171FF1111116300000000000000000000
      0000000000000000000000000000000000000000000000000000000000006A3A
      08B3CE7110FA000000111E110261D77610FF1C0F025D00000000000000000000
      000003031C5E121288CE00000117000000000000000000000000000000000000
      0005B4630DE9D77610FF2816036FD77610FFB3630DE900000004000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      000000000002585858E1373737B24B4B4BD05C5C5CE700000004000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000001A0E
      025AD77610FF1D10025F6A3A08B3C76D0FF50000000D00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000046260592D77610FFC96E0FF7D77610FF4425059000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000001F1F1F86676767F4717171FE2222228D00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000CC56C0FF47A4309C0CB700FF85D3307A80000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000009050037D77610FFD77610FFD77610FF0804003400000000000000000000
      00000000000029292999717171FF2C2C2C9F0000000000000000000000000000
      0000000000000303032A717171FF717171FF040404310000000000000000321C
      037CD77610FFD77610FF321C037C000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000391F0484391F048400000000000000000000000000000000000000000000
      00005C3207A6D77610FFD77610FF140B01500000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000019D560BDAD77610FF98530BD60000000000000000000000000000
      000000000000000000092F2F2FA60000000B0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000321C037C321C037C00000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000391F
      0484D77610FFD77610FF391F0484000000000000000000000000000000000000
      0000130A014ED77610FFBB670EEE000000070000000000000000000000000000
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
      0000000000000000000000000000666666F2717171FF717171FF717171FF7171
      71FF717171FF717171FF696969F6000000000000000002020225454545C86F6F
      6FFD484848CB0202022900000000000000000000000002020225454545C86F6F
      6FFD484848CB02020229000000000000000000000000666666F2717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF696969F60000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000129FE5F214B1
      FFFF14B1FFFF14B1FFFF00000000717171FF0000000000000000000000000000
      00000000000000000000717171FF0000000000000000424242C3161616710000
      00041313136A484848CB000000000000000000000000424242C3161616710000
      00041313136A484848CB000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF7171
      71FF717171FF00000000717171FF717171FF00000000717171FF717171FF0000
      0000717171FF717171FF717171FF00000000000000000000000014B1FFFF14B1
      FFFF14B1FFFF14B1FFFF00000000717171FF0000000000000000000000000000
      00000000000000000000717171FF0000000000000000686868F60000000B0000
      0000000000046F6F6FFD000000000000000000000000686868F60000000B0000
      0000000000046F6F6FFD000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF00000000000000000000000014B1FFFF14B1
      FFFF000000000000000000000000717171FF00000000717171FF717171FF7171
      71FF717171FF00000000717171FF0000000000000000404040C0191919790000
      000B16161671555555DE0000000000000000000000004F4F4FD5191919790000
      000B16161671454545C8000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000717171FF7171
      71FF717171FF696969F600000000000000000000000000000000717171FF0000
      0000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FF00000000717171FF00000000000000000000000014B1FFFF14B1
      FFFF000000000000000000000000717171FF0000000000000000000000000000
      00000000000000000000717171FF000000000000000001010121404040C06969
      69F5656565F1373737B200000000000000001E1E1E84717171FF656565F16969
      69F5424242C302020225000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000D77610FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFD77610FF000000000000000000000000000000000000000014B1FFFF14B1
      FFFF000000000000000000000000717171FF00000000717171FF717171FF7171
      71FF717171FF00000000717171FF000000000000000000000000000000000000
      00000101011A0101011F404040C1717171FF717171FF555555DD0101011E0000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      0000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FF00000000717171FF00000000000000000000000014B1FFFF14B1
      FFFF000000000000000000000000717171FF0000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000000909094A717171FF04040433555555DD0101011E000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      0000D77610FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFD77610FF00000000717171FF00000000000000000000000014B1FFFF14B1
      FFFF000000000000000000000000717171FF0000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000000000000000
      0000000000024B4B4BCF717171FF555555DD0101011F16161671000000040000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FF000000000000000000000000000000000000000014B1FFFF14B1
      FFFF000000000000000000000000626262EE717171FF717171FF717171FF7171
      71FF717171FF717171FF666666F2000000000000000000000000000000000000
      00000D0D0D59717171FF555555DD0101011E1A1A1A7C717171FF101010620000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000666666F2717171FF717171FF555555DD0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      0000D77610FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFD77610FF00000000717171FF00000000000000000000000014B1FFFF14B1
      FFFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0005535353DA555555DD0101011E000000000101011A525252D9585858E10000
      00080000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF717171FF555555DD0101011E0000
      000000000000717171FF00000000000000000000000000000000717171FF0000
      0000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FF00000000717171FF00000000000000000000000014B1FFFF14B1
      FFFF0000000000000000000000000000000000000000000000000000000014B1
      FFFF14B1FFFF0000000000000000000000000000000000000000000000001212
      1267555555DD0101011E0000000000000000000000000101011A525252D91515
      15700000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF555555DD0101011E000000000000
      000000000000717171FF00000000000000000000000000000000000000000000
      0000D77610FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFD77610FF000000000000000000000000000000000000000014B1FFFF14B1
      FFFF0000000000000000000000000000000000000000000000000000000014B1
      FFFF14B1FFFF00000000000000000000000000000000000000000000000A4242
      42C30101011E00000000000000000000000000000000000000000101011A4343
      43C40000000D00000000000000000000000000000000626262EE717171FF7171
      71FF717171FF717171FF717171FF555555DD0101011E00000000666666F27171
      71FF717171FF555555DD00000000000000000000000000000000717171FF0000
      0000D77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD77610FFD776
      10FFD77610FF00000000717171FF00000000000000000000000014B1FFFF14B1
      FFFF00000000666666F2717171FF717171FF717171FF696969F60000000014B1
      FFFF14B1FFFF00000000000000000000000000000000000000000C0C0C550101
      011E000000000000000000000000000000000000000000000000000000000101
      011A0D0D0D590000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF7171
      71FF555555DD0101011E00000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000717171FF000000000000000000000000129ADEEE14B1
      FFFF00000000717171FF717171FF717171FF717171FF717171FF0000000014B1
      FFFF12A1E7F300000000000000000000000000000000000000000000000C0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000C0000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000000000000717171FF5555
      55DD0101011E0000000000000000000000000000000000000000717171FF7171
      71FF717171FF00000000717171FF717171FF00000000717171FF717171FF0000
      0000717171FF717171FF717171FF000000000000000000000000000000000000
      00000000000000000000626262EE717171FF666666F200000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000626262EE717171FF717171FF717171FF717171FF717171FF555555DD0101
      011E000000000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000666666F27171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF696969F60000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000666666F27171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF696969F6000000000000000000000000666666F2717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF696969F60000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF00000000000000000000000000000000000204200B628CBD14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF07415F9C00000000000000000000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF0000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF0000000000000000000000000000000004273878010D134714B1
      FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14ABF7FB00020420000000000000000000000000717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000717171FF717171FF000000000000000000000000717171FF717171FF0000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF717171FF0000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF000000000000000000000000000000000B5F89BB000101160D73
      A6CE14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF06385190000000000000000000000000717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000717171FF717171FF000000000000000000000000717171FF717171FF0000
      0000000000000000000000000000000000000000000000000000000000007171
      71FF717171FF0000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF000000000000000000000000000000000B638FBF031D2A680214
      1E5814B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF13A2E9F4000001130000000000000000717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000717171FF717171FF000000000000000000000000717171FF717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF000000000000000000000000000000000B638FBF0A587FB40000
      000E0F84BDDC14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF042A3E7E0000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF00000000666666F2717171FF7171
      71FF717171FF717171FF717171FF696969F60000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF000000000000000000000000000000000B638FBF0B638FBF0215
      1E59031D2A6814B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1FFFF14B1
      FFFF14B1FFFF14B1FFFF14B1FFFF108DCBE40000000000000000717171FF7171
      71FF717171FF717171FF717171FF717171FF717171FF717171FF717171FF7171
      71FF717171FF717171FF000000000000000000000000717171FF717171FF7171
      71FF717171FF717171FF717171FF717171FF00000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF000000000000000000000000000000000B638FBF0B638FBF0A50
      74AC000101140000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF7171
      71FF000000000000000000000000000000000000000000000000000000000000
      0000717171FF717171FF000000000000000000000000717171FF717171FF0000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000717171FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000717171FF000000000000000000000000000000000B638FBF0B638FBF0B63
      8FBF0B638FBF0B638FBF0B638FBF0B638FBF0B638FBF0B638FBF0B638FBF0B63
      8FBF0B638FBF0000000000000000000000000000000000000000717171FF7171
      71FF00000000717171FF717171FF717171FF717171FF717171FF000000000000
      0000717171FF717171FF000000000000000000000000717171FF717171FF0000
      0000717171FF717171FF717171FF717171FF00000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000717171FF0000
      00000000000000000000000000000000000000000000666666F2717171FF7171
      71FF555555DD000000000000000000000000000000000B638FBF0B638FBF0B63
      8FBF0B638FBF0B638FBF0B638FBF0B638FBF0B638FBF0B638FBF0B638FBF0B63
      8FBF0A5980B50000000000000000000000000000000000000000717171FF7171
      71FF00000000717171FF00000000717171FF717171FF717171FF000000000000
      0000717171FF717171FF000000000000000000000000717171FF717171FF0000
      0000717171FF00000000717171FF717171FF00000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000717171FF0000
      00000000000000000000000000000000000000000000717171FF717171FF5555
      55DD0101011E000000000000000000000000000000000B638FBF0B638FBF0B63
      8FBF0B638FBF0B638FBF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000717171FF7171
      71FF00000000717171FF00000000717171FF717171FF717171FF000000000000
      0000717171FF717171FF000000000000000000000000717171FF717171FF0000
      0000717171FF00000000717171FF717171FF00000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000717171FF0000
      00000000000000000000000000000000000000000000717171FF555555DD0101
      011E00000000000000000000000000000000000000000A567CB20B638FBF0B63
      8FBF0B638FBF0A5980B500000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000626262EE7171
      71FF00000000717171FF717171FF717171FF717171FF717171FF000000000000
      0000717171FF666666F2000000000000000000000000626262EE717171FF0000
      0000717171FF717171FF717171FF717171FF00000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000626262EE7171
      71FF717171FF717171FF717171FF717171FF717171FF555555DD0101011E0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000717171FF000000000000
      0000000000000000000000000000717171FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000626262EE717171FF7171
      71FF717171FF717171FF717171FF666666F2424D3E000000000000003E000000
      2800000040000000D00200000100010000000000801600000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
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
      000000000000}
    DesignInfo = 9962080
    ImageInfo = <
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224E
          65772220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F323030
          302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77
          332E6F72672F313939392F786C696E6B2220783D223070782220793D22307078
          222076696577426F783D2230203020333220333222207374796C653D22656E61
          626C652D6261636B67726F756E643A6E6577203020302033322033323B222078
          6D6C3A73706163653D227072657365727665223E262331333B262331303B3C73
          74796C6520747970653D22746578742F637373223E2E426C61636B7B66696C6C
          3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820636C6173733D
          22426C61636B2220643D224D31392C32483543342E342C322C342C322E342C34
          2C3376323463302C302E362C302E342C312C312C3168323063302E362C302C31
          2D302E342C312D3156394C31392C327A204D32342C3236483656346831327635
          63302C302E362C302E342C312C312C31683520202623393B5632367A222F3E0D
          0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Actions\New.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224F
          70656E2220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F3230
          30302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E
          77332E6F72672F313939392F786C696E6B2220783D223070782220793D223070
          78222076696577426F783D2230203020333220333222207374796C653D22656E
          61626C652D6261636B67726F756E643A6E6577203020302033322033323B2220
          786D6C3A73706163653D227072657365727665223E262331333B262331303B3C
          7374796C6520747970653D22746578742F6373732220786D6C3A73706163653D
          227072657365727665223E2E59656C6C6F777B66696C6C3A234646423131353B
          7D262331333B262331303B2623393B2E7374307B6F7061636974793A302E3735
          3B7D3C2F7374796C653E0D0A3C6720636C6173733D22737430223E0D0A09093C
          7061746820636C6173733D2259656C6C6F772220643D224D322E322C32352E32
          6C352E352D313263302E332D302E372C312D312E322C312E382D312E32483236
          563963302D302E362D302E342D312D312D31483132563563302D302E362D302E
          342D312D312D31483343322E342C342C322C342E342C322C3576323020202623
          393B2623393B63302C302E322C302C302E332C302E312C302E3443322E312C32
          352E332C322E322C32352E332C322E322C32352E327A222F3E0D0A093C2F673E
          0D0A3C7061746820636C6173733D2259656C6C6F772220643D224D33312E332C
          313448392E364C342C32366832312E3863302E352C302C312E312D302E332C31
          2E332D302E374C33322C31342E374333322E312C31342E332C33312E382C3134
          2C33312E332C31347A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Actions\Open.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          6176652220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F3230
          30302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E
          77332E6F72672F313939392F786C696E6B2220783D223070782220793D223070
          78222076696577426F783D2230203020333220333222207374796C653D22656E
          61626C652D6261636B67726F756E643A6E6577203020302033322033323B2220
          786D6C3A73706163653D227072657365727665223E262331333B262331303B3C
          7374796C6520747970653D22746578742F637373223E2E426C61636B7B66696C
          6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820636C617373
          3D22426C61636B2220643D224D32372C34682D3376313048385634483543342E
          342C342C342C342E342C342C3576323263302C302E362C302E342C312C312C31
          68323263302E362C302C312D302E342C312D3156354332382C342E342C32372E
          362C342C32372C347A204D32342C32344838762D3620202623393B6831365632
          347A204D31302C34763868313056344831307A204D31342C3130682D32563668
          325631307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Save\Save.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          6176652220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F3230
          30302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E
          77332E6F72672F313939392F786C696E6B2220783D223070782220793D223070
          78222076696577426F783D2230203020333220333222207374796C653D22656E
          61626C652D6261636B67726F756E643A6E6577203020302033322033323B2220
          786D6C3A73706163653D227072657365727665223E262331333B262331303B3C
          7374796C6520747970653D22746578742F637373223E2E426C61636B7B66696C
          6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820636C617373
          3D22426C61636B2220643D224D33312C30483139632D302E362C302D312C302E
          342D312C3176313663302C302E362C302E342C312C312C3168313263302E362C
          302C312D302E342C312D3156314333322C302E342C33312E362C302C33312C30
          7A204D33302C313648323056326831305631367A222F3E0D0A3C706174682063
          6C6173733D22426C61636B2220643D224D32322C323076344836762D36683130
          762D3448365634483343322E342C342C322C342E342C322C3576323263302C30
          2E362C302E342C312C312C3168323263302E362C302C312D302E342C312D3176
          2D374832327A204D31362C3448387638683856347A20202623393B204D31322C
          3130682D32563668325631307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Save\SaveAs.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
          617374652220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F32
          3030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F777777
          2E77332E6F72672F313939392F786C696E6B2220783D223070782220793D2230
          7078222076696577426F783D2230203020333220333222207374796C653D2265
          6E61626C652D6261636B67726F756E643A6E6577203020302033322033323B22
          20786D6C3A73706163653D227072657365727665223E262331333B262331303B
          3C7374796C6520747970653D22746578742F6373732220786D6C3A7370616365
          3D227072657365727665223E2E426C61636B7B66696C6C3A233732373237323B
          7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C3A23464642
          3131353B7D3C2F7374796C653E0D0A3C7061746820636C6173733D2259656C6C
          6F772220643D224D31322C323476344835632D302E362C302D312D302E342D31
          2D31563363302D302E362C302E342D312C312D3168337632324831327A204D32
          352C32682D337638683456322E384332362C322E342C32352E362C322C32352C
          327A222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32
          392C3132483135632D302E362C302D312C302E342D312C3176313663302C302E
          362C302E342C312C312C3168313463302E362C302C312D302E342C312D315631
          334333302C31322E342C32392E362C31322C32392C31327A204D32382C323848
          313656313420202623393B6831325632387A204D32362C3230682D38762D3268
          385632307A204D32362C3234682D38762D3268385632347A222F3E0D0A3C7061
          746820636C6173733D22426C61636B2220643D224D31382C32563163302D302E
          362D302E342D312D312D31682D34632D302E362C302D312C302E342D312C3176
          31682D32763363302C302E362C302E342C312C312C31683863302E362C302C31
          2D302E342C312D3156324831387A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Edit\Paste.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2243
          75742220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F323030
          302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77
          332E6F72672F313939392F786C696E6B2220783D223070782220793D22307078
          222076696577426F783D2230203020333220333222207374796C653D22656E61
          626C652D6261636B67726F756E643A6E6577203020302033322033323B222078
          6D6C3A73706163653D227072657365727665223E262331333B262331303B3C73
          74796C6520747970653D22746578742F637373223E2E426C61636B7B66696C6C
          3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820636C6173733D
          22426C61636B2220643D224D31362E342C31322E364C32362C336C2D362E362C
          31322E354C31362E342C31322E367A204D31312E342C32322E3663302E342C30
          2E372C302E362C312E352C302E362C322E3463302C322E382D322E322C352D35
          2C35632D322E382C302D352D322E322D352D3520202623393B73322E322D352C
          352D3563302E362C302C312E322C302E312C312E372C302E336C312E342D312E
          344C31322C32324C31312E342C32322E367A204D31302C323563302D312E372D
          312E332D332D332D33632D312E372C302D332C312E332D332C3373312E332C33
          2C332C3320202623393B43382E372C32382C31302C32362E372C31302C32357A
          204D32382C323563302C322E382D322E322C352D352C35632D322E382C302D35
          2D322E322D352D3563302D302E392C302E322D312E372C302E362D322E344C31
          362C32306C2D332C304C342C336C31372E332C31372E3320202623393B63302E
          352D302E322C312E312D302E332C312E372D302E334332352E382C32302C3238
          2C32322E322C32382C32357A204D31362C313763302D302E362D302E342D312D
          312D31632D302E362C302D312C302E342D312C3173302E342C312C312C314331
          352E362C31382C31362C31372E362C31362C31377A204D32362C323520202623
          393B63302D312E372D312E332D332D332D33632D312E372C302D332C312E332D
          332C3373312E332C332C332C334332342E372C32382C32362C32362E372C3236
          2C32357A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Edit\Cut.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2243
          6F70792220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F3230
          30302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E
          77332E6F72672F313939392F786C696E6B2220783D223070782220793D223070
          78222076696577426F783D2230203020333220333222207374796C653D22656E
          61626C652D6261636B67726F756E643A6E6577203020302033322033323B2220
          786D6C3A73706163653D227072657365727665223E262331333B262331303B3C
          7374796C6520747970653D22746578742F637373223E2E426C61636B7B66696C
          6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820636C617373
          3D22426C61636B2220643D224D32312C30483943382E342C302C382C302E342C
          382C317635483343322E342C362C322C362E342C322C3776323263302C302E36
          2C302E342C312C312C3168313863302E362C302C312D302E342C312D31762D35
          683563302E362C302C312D302E342C312D31563720202623393B4C32312C307A
          204D32302C323848345638683468326834763563302C302E362C302E342C312C
          312C3168357634763476325632387A204D32362C3132763130682D34762D396C
          2D372D37682D355632683468367634763163302C302E362C302E342C312C312C
          3168355631327A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Edit\Copy.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          617965725F322220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E426C75657B66696C6C3A23313137374437
          3B7D262331333B262331303B2623393B2E57686974657B66696C6C3A23464646
          4646463B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A23
          3732373237323B7D3C2F7374796C653E0D0A3C7265637420783D22382220793D
          22362220636C6173733D22426C7565222077696474683D223138222068656967
          68743D223138222F3E0D0A3C706F6C79676F6E20636C6173733D22426C61636B
          2220706F696E74733D22362C323220342C323220342C32382031302C32382031
          302C323620362C323620222F3E0D0A3C706F6C79676F6E20636C6173733D2242
          6C61636B2220706F696E74733D22342C3820362C3820362C342031302C342031
          302C3220342C3220222F3E0D0A3C706F6C79676F6E20636C6173733D22426C61
          636B2220706F696E74733D2232382C32362032342C32362032342C3238203330
          2C32382033302C32322032382C323220222F3E0D0A3C706F6C79676F6E20636C
          6173733D22426C61636B2220706F696E74733D2232342C322032342C34203238
          2C342032382C382033302C382033302C3220222F3E0D0A3C7265637420783D22
          342220793D2231302220636C6173733D22426C61636B222077696474683D2232
          22206865696768743D2234222F3E0D0A3C7265637420783D22342220793D2231
          362220636C6173733D22426C61636B222077696474683D223222206865696768
          743D2234222F3E0D0A3C7265637420783D2231322220793D22322220636C6173
          733D22426C61636B222077696474683D223422206865696768743D2232222F3E
          0D0A3C7265637420783D2231382220793D22322220636C6173733D22426C6163
          6B222077696474683D223422206865696768743D2232222F3E0D0A3C72656374
          20783D2232382220793D2231302220636C6173733D22426C61636B2220776964
          74683D223222206865696768743D2234222F3E0D0A3C7265637420783D223238
          2220793D2231362220636C6173733D22426C61636B222077696474683D223222
          206865696768743D2234222F3E0D0A3C7265637420783D2231322220793D2232
          362220636C6173733D22426C61636B222077696474683D223422206865696768
          743D2232222F3E0D0A3C7265637420783D2231382220793D2232362220636C61
          73733D22426C61636B222077696474683D223422206865696768743D2232222F
          3E0D0A3C7265637420783D2231302220793D22382220636C6173733D22576869
          7465222077696474683D22313422206865696768743D2232222F3E0D0A3C7265
          637420783D2231302220793D2231322220636C6173733D225768697465222077
          696474683D22313422206865696768743D2232222F3E0D0A3C7265637420783D
          2231302220793D2231362220636C6173733D225768697465222077696474683D
          22313422206865696768743D2232222F3E0D0A3C7265637420783D2231302220
          793D2232302220636C6173733D225768697465222077696474683D2231342220
          6865696768743D2232222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Actions\SelectAll2.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E5265647B66696C6C3A234431314331433B
          7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A2337323732
          37323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A233131
          373744373B7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C
          3A234646423131353B7D3C2F7374796C653E0D0A3C7061746820636C6173733D
          22426C75652220643D224D372E36362C313868372E37346C302E32332D302E32
          336C302C306C322E35352D322E35354C31332E35352C3248392E374C322C3234
          68332E38354C372E36362C31387A204D31312E36332C362E31326C322E392C38
          2E383848382E373120202623393B43382E37312C31352C31312E34392C362E36
          372C31312E36332C362E31327A222F3E0D0A3C7061746820636C6173733D2259
          656C6C6F772220643D224D31342E36312C32322E333163332E30382C332E3038
          2C302C302C332E30382C332E30384331362E31352C33302C31312E36322C3330
          2C382C33304331312E34362C32362E35342C31312E37372C32322E33312C3134
          2E36312C32322E33317A222F3E0D0A3C7061746820636C6173733D2252656422
          20643D224D32392E37372C31322E39326C2D322E36392D322E3639632D302E33
          312D302E33312D302E37372D302E33312D312E30382C306C2D372E35342C372E
          35346C332E37372C332E37374C32392E37372C313420202623393B4333302E30
          372C31332E37372C33302E30372C31332E32332C32392E37372C31322E39327A
          222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D31372E
          33382C31382E38356C2D312E34362C312E3436632D302E33312C302E33312D30
          2E33312C302E37372C302C312E30386C322E36392C322E363963302E33312C30
          2E33312C302E37372C302E33312C312E30382C306C312E34362D312E34362020
          2623393B4C31372E33382C31382E38357A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\ChangeFontStyle.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
          6F6E7453697A652220786D6C6E733D22687474703A2F2F7777772E77332E6F72
          672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F
          7777772E77332E6F72672F313939392F786C696E6B2220783D22307078222079
          3D22307078222076696577426F783D2230203020333220333222207374796C65
          3D22656E61626C652D6261636B67726F756E643A6E6577203020302033322033
          323B2220786D6C3A73706163653D227072657365727665223E262331333B2623
          31303B3C7374796C6520747970653D22746578742F6373732220786D6C3A7370
          6163653D227072657365727665223E2E426C61636B7B66696C6C3A2337323732
          37323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A233131
          373744373B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22426C75
          652220643D224D31392E372C32384832344C31352E332C34682D302E34682D33
          2E39682D302E344C322C323868342E336C322E322D3668392E314C31392E372C
          32387A204D392E392C31384C31332C392E346C332E312C382E3648392E397A22
          2F3E0D0A3C706F6C79676F6E20636C6173733D22426C61636B2220706F696E74
          733D2233302C382033322C382032392C342032362C382032382C382032382C32
          342032362C32342032392C32382033322C32342033302C323420222F3E0D0A3C
          2F7376673E0D0A}
        FileName = 'SVG Images\Format\FontSize.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2247
          726F775F466F6E742220786D6C6E733D22687474703A2F2F7777772E77332E6F
          72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
          2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
          793D22307078222076696577426F783D2230203020333220333222207374796C
          653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
          33323B2220786D6C3A73706163653D227072657365727665223E262331333B26
          2331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A73
          706163653D227072657365727665223E2E426C61636B7B66696C6C3A23373237
          3237323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A2331
          31373744373B7D3C2F7374796C653E0D0A3C706F6C79676F6E20636C6173733D
          22426C75652220706F696E74733D2232322C382033302C382032362C3420222F
          3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32342C3238
          682D332E396C2D312E392D352E3648392E374C372E392C323848346C382D3232
          68344C32342C32387A204D31372E322C31392E346C2D332D382E38632D302E31
          2D302E332D302E322D302E372D302E332D312E34682D302E3120202623393B63
          2D302E312C302E362D302E322C312D302E332C312E346C2D322E392C382E3848
          31372E327A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\FontSizeIncrease.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          6872696E6B5F466F6E742220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078222076696577426F783D2230203020333220333222207374
          796C653D22656E61626C652D6261636B67726F756E643A6E6577203020302033
          322033323B2220786D6C3A73706163653D227072657365727665223E26233133
          3B262331303B3C7374796C6520747970653D22746578742F6373732220786D6C
          3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A2337
          32373237323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A
          233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22
          426C61636B2220643D224D32322C3238682D322E376C2D312E322D34682D362E
          316C2D312E322C3448386C352E362D313668322E384C32322C32387A204D3137
          2E332C32326C2D322E312D362E36632D302E312D302E322D302E312D302E352D
          302E322D31683020202623393B632D302E312C302E342D302E312C302E382D30
          2E322C314C31322E372C32324831372E337A222F3E0D0A3C706F6C79676F6E20
          636C6173733D22426C75652220706F696E74733D2232322C342033302C342032
          362C3820222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\FontSizeDecrease.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2243
          68616E676554657874436173652220786D6C6E733D22687474703A2F2F777777
          2E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268
          7474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22
          3070782220793D22307078222076696577426F783D2230203020333220333222
          207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
          302033322033323B2220786D6C3A73706163653D227072657365727665223E26
          2331333B262331303B3C7374796C6520747970653D22746578742F637373223E
          2E426C75657B66696C6C3A233131373744373B7D3C2F7374796C653E0D0A3C70
          61746820636C6173733D22426C75652220643D224D31312E352C386C352E392C
          3136682D332E366C2D312E322D332E3648362E374C352E352C323448324C372E
          392C384831312E357A204D31312E372C31372E386C2D322D352E3968306C2D32
          2C352E394831312E377A204D32372E312C32332E3520202623393B63302C302E
          322C302E312C302E332C302E312C302E3568332E32632D302E312D302E322D30
          2E322D302E362D302E332D312E314333302C32322E352C33302C32322C33302C
          32312E34762D362E3163302D302E372D302E322D312E332D302E352D312E3763
          2D302E332D302E342D302E372D302E382D312E322D3120202623393B632D302E
          352D302E322D312D302E342D312E362D302E354332362E322C31322E312C3235
          2E362C31322C32352C3132632D302E362C302D312E332C302E312D312E392C30
          2E32632D302E362C302E312D312E322C302E332D312E372C302E36632D302E35
          2C302E332D302E392C302E372D312E322C312E3220202623393B632D302E332C
          302E352D302E352C312E312D302E362C312E3968332E3163302E312D302E362C
          302E332D312E312C302E362D312E3463302E342D302E332C302E382D302E342C
          312E352D302E3463302E332C302C302E352C302C302E382C302E3173302E352C
          302E312C302E362C302E3220202623393B73302E332C302E332C302E342C302E
          3563302E312C302E322C302E322C302E352C302E322C302E3863302C302E332D
          302E312C302E362D302E332C302E38632D302E322C302E322D302E352C302E33
          2D302E382C302E34632D302E342C302E312D302E382C302E322D312E322C302E
          3220202623393B632D302E352C302D302E392C302E312D312E342C302E32732D
          302E392C302E322D312E342C302E33632D302E352C302E312D302E392C302E33
          2D312E322C302E36632D302E342C302E332D302E372C302E362D302E392C3163
          2D302E322C302E342D302E332C312D302E332C312E3620202623393B63302C30
          2E362C302E312C312E312C302E332C312E3663302E322C302E342C302E352C30
          2E382C302E382C312E3163302E342C302E332C302E382C302E352C312E322C30
          2E3663302E352C302E312C312C302E322C312E352C302E3263302E372C302C31
          2E342D302E312C322E312D302E3320202623393B63302E372D302E322C312E33
          2D302E362C312E382D312E314332372C32332E312C32372C32332E332C32372E
          312C32332E357A204D32362E392C31392E3563302C302E322C302C302E342D30
          2E312C302E3763302C302E332D302E312C302E362D302E332C302E3920202623
          393B632D302E322C302E332D302E342C302E352D302E372C302E38632D302E33
          2C302E322D302E382C302E332D312E342C302E33632D302E322C302D302E352C
          302D302E372D302E31632D302E322C302D302E342D302E312D302E362D302E32
          632D302E322D302E312D302E332D302E332D302E342D302E3520202623393B63
          2D302E312D302E322D302E322D302E342D302E322D302E3763302D302E332C30
          2E312D302E362C302E322D302E3763302E312D302E322C302E322D302E342C30
          2E342D302E3563302E322D302E312C302E342D302E322C302E362D302E336330
          2E322D302E312C302E352D302E312C302E372D302E3220202623393B63302E32
          2C302C302E352D302E312C302E372D302E3163302E322C302C302E352D302E31
          2C302E372D302E3163302E322C302C302E342D302E312C302E362D302E326330
          2E322D302E312C302E342D302E322C302E352D302E335631392E357A222F3E0D
          0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\ChangeTextCase.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2242
          6F6C642220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F3230
          30302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E
          77332E6F72672F313939392F786C696E6B2220783D223070782220793D223070
          78222076696577426F783D2230203020333220333222207374796C653D22656E
          61626C652D6261636B67726F756E643A6E6577203020302033322033323B2220
          786D6C3A73706163653D227072657365727665223E262331333B262331303B3C
          7374796C6520747970653D22746578742F637373223E2E426C61636B7B66696C
          6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820636C617373
          3D22426C61636B2220643D224D382C32365634683863322E352C302C342E332C
          302E352C352E372C312E3463312E332C302E392C322C322E322C322C332E3863
          302C312E322D302E342C322E322D312E322C332E31632D302E382C302E392D31
          2E382C312E352D332E312C312E3976302E3120202623393B63312E362C302E32
          2C322E382C302E382C332E382C312E3763302E392C312C312E342C322E312C31
          2E342C332E3563302C322D302E372C332E362D322E322C342E384332302E392C
          32352E342C31392C32362C31362E352C323648387A204D31332C372E3776352E
          3268322E3220202623393B63312C302C312E382D302E322C322E342D302E3763
          302E362D302E352C302E392D312E322C302E392D3263302D312E362D312E322D
          322E342D332E362D322E344831337A204D31332C31362E3676352E3868322E37
          63312E312C302C322D302E332C322E372D302E3863302E362D302E352C312D31
          2E332C312D322E3220202623393B63302D302E392D302E332D312E362D312D32
          2E31632D302E362D302E352D312E352D302E382D322E372D302E384831337A22
          2F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\Bold.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          74616C69632220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F
          323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777
          772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D22
          307078222076696577426F783D2230203020333220333222207374796C653D22
          656E61626C652D6261636B67726F756E643A6E6577203020302033322033323B
          2220786D6C3A73706163653D227072657365727665223E262331333B26233130
          3B3C7374796C6520747970653D22746578742F637373223E2E426C61636B7B66
          696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C706F6C79676F6E20
          636C6173733D22426C61636B2220706F696E74733D2232312E362C362032322C
          342031342C342031332E362C362031352E382C362031322C323420392E382C32
          3420392E342C32362031372E362C32362031372E382C32342031352E362C3234
          2031392E342C3620222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\Italic.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2255
          6E6465726C696E652220786D6C6E733D22687474703A2F2F7777772E77332E6F
          72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
          2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
          793D22307078222076696577426F783D2230203020333220333222207374796C
          653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
          33323B2220786D6C3A73706163653D227072657365727665223E262331333B26
          2331303B3C7374796C6520747970653D22746578742F637373223E2E426C6163
          6B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820
          636C6173733D22426C61636B2220643D224D382C31352E37563468332E347631
          3163302C342C312E362C362C342E372C3663332C302C342E352D312E392C342E
          352D352E3856344832347631312E3463302C352E372D322E372C382E362D382E
          322C382E3620202623393B4331302E362C32342C382C32312E322C382C31352E
          377A204D362C32387632683230762D3248367A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\Underline.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2255
          6E6465726C696E655F446F75626C652220786D6C6E733D22687474703A2F2F77
          77772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D
          22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B222078
          3D223070782220793D22307078222076696577426F783D223020302033322033
          3222207374796C653D22656E61626C652D6261636B67726F756E643A6E657720
          3020302033322033323B2220786D6C3A73706163653D22707265736572766522
          3E262331333B262331303B3C7374796C6520747970653D22746578742F637373
          223E2E426C61636B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D
          0A3C706174682069643D22556E6465726C696E655F446F75626C655F325F2220
          636C6173733D22426C61636B2220643D224D32342C31352E3463302C352E372D
          322E372C382E362D382E322C382E364331302E362C32342C382C32312E322C38
          2C31352E37563468332E3476313163302C342C312E362C362C342E372C362020
          2623393B63332C302C342E352D312E392C342E352D352E385634483234563135
          2E347A204D32362C3236483676326832305632367A204D32362C333048367632
          6832305633307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\UnderlineDouble.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          7472696B656F75742220786D6C6E733D22687474703A2F2F7777772E77332E6F
          72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
          2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
          793D22307078222076696577426F783D2230203020333220333222207374796C
          653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
          33323B2220786D6C3A73706163653D227072657365727665223E262331333B26
          2331303B3C7374796C6520747970653D22746578742F637373223E2E426C6163
          6B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820
          636C6173733D22426C61636B2220643D224D32342C3134682D362E39632D302E
          322D302E312D302E342D302E322D302E372D302E34632D302E372D302E332D31
          2E342D302E362D322D302E39632D302E362D302E332D312D302E362D312E342D
          302E38632D302E342D302E332D302E372D302E362D302E392D3120202623393B
          632D302E322D302E332D302E332D302E382D302E332D312E3263302D302E352C
          302E312D302E392C302E342D312E3363302E332D302E342C302E362D302E362C
          312D302E3963302E342D302E322C302E392D302E342C312E342D302E3563302E
          352D302E312C312E312D302E312C312E362D302E3120202623393B63322C302C
          332E352C302E342C342E382C312E3356342E38632D312D302E352D322E372D30
          2E382D352D302E38632D312C302D322C302E312D332C302E33632D312C302E32
          2D312E382C302E362D322E362C312E3143392E382C352E392C392E322C362E35
          2C382E372C372E3243382E322C382C382C382E382C382C392E3820202623393B
          63302C302E382C302E312C312E352C302E342C322E3163302E332C302E362C30
          2E362C312E312C312E312C312E3663302E312C302E312C302E332C302E332C30
          2E352C302E344836763268372E3163302E312C302C302E312C302E312C302E32
          2C302E3163302E372C302E332C312E332C302E362C312E392C302E3920202623
          393B63302E362C302E332C312E312C302E362C312E362C302E3963302E342C30
          2E332C302E382C302E362C312C3163302E322C302E342C302E342C302E382C30
          2E342C312E3363302C302E392D302E342C312E372D312E312C322E32632D302E
          372C302E352D312E392C302E372D332E342C302E3720202623393B632D302E34
          2C302D302E392C302D312E342D302E31632D302E352D302E312D312D302E322D
          312E362D302E34632D302E352D302E322D312D302E342D312E352D302E36632D
          302E352D302E322D302E392D302E352D312E322D302E3876332E3663302E332C
          302E322C302E372C302E342C312E322C302E3520202623393B63302E352C302E
          312C312C302E332C312E362C302E3463302E362C302E312C312E312C302E322C
          312E362C302E3263302E352C302E312C312C302E312C312E342C302E3163312E
          312C302C322E312D302E312C332E312D302E3363312D302E322C312E392D302E
          352C322E362D3120202623393B63302E382D302E352C312E342D312E312C312E
          382D312E3863302E342D302E372C302E372D312E372C302E372D322E3763302D
          302E382D302E322D312E352D302E352D322E31632D302E332D302E362D302E37
          2D312E322D312E322D312E37632D302E312D302E312D302E322D302E322D302E
          332D302E3368345631347A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\Strikeout.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          7472696B656F75745F446F75626C655F315F2220786D6C6E733D22687474703A
          2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C69
          6E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B
          2220783D223070782220793D22307078222076696577426F783D223020302033
          3220333222207374796C653D22656E61626C652D6261636B67726F756E643A6E
          6577203020302033322033323B2220786D6C3A73706163653D22707265736572
          7665223E262331333B262331303B3C7374796C6520747970653D22746578742F
          637373223E2E426C61636B7B66696C6C3A233732373237323B7D3C2F7374796C
          653E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32342C31
          324831332E3163302C302D302E312C302D302E312D302E31632D302E342D302E
          332D302E372D302E362D302E392D31632D302E322D302E332D302E332D302E38
          2D302E332D312E3263302D302E352C302E312D302E392C302E342D312E332020
          2623393B63302E332D302E342C302E362D302E362C312D302E3963302E342D30
          2E322C302E392D302E342C312E342D302E3563302E352D302E312C312E312D30
          2E312C312E362D302E3163322C302C332E352C302E342C342E382C312E335634
          2E38632D312D302E352D322E372D302E382D352D302E3820202623393B632D31
          2C302D322C302E312D332C302E33632D312C302E322D312E382C302E362D322E
          362C312E3143392E382C352E392C392E322C362E352C382E372C372E3243382E
          322C382C382C382E392C382C392E3863302C302E382C302E312C312E352C302E
          342C322E3163302C302C302C302C302C3048367632683420202623393B63302E
          342C302E332C302E382C302E362C312E322C302E3963302E362C302E342C312E
          322C302E372C312E392C312E314836763268313163302E342C302E332C302E36
          2C302E362C302E392C302E3963302E322C302E342C302E342C302E382C302E34
          2C312E3363302C302E392D302E342C312E372D312E312C322E3220202623393B
          632D302E372C302E352D312E392C302E372D332E342C302E37632D302E342C30
          2D302E392C302D312E342D302E31632D302E352D302E312D312D302E322D312E
          362D302E34632D302E352D302E322D312D302E342D312E352D302E36632D302E
          352D302E322D302E392D302E352D312E322D302E3876332E3620202623393B63
          302E332C302E322C302E372C302E342C312E322C302E3563302E352C302E312C
          312C302E332C312E362C302E3463302E362C302E312C312E312C302E322C312E
          362C302E3263302E352C302E312C312C302E312C312E342C302E3163312E312C
          302C322E312D302E312C332E312D302E3320202623393B63312D302E322C312E
          392D302E352C322E362D3163302E382D302E352C312E342D312E312C312E382D
          312E3863302E342D302E372C302E372D312E372C302E372D322E3763302D302E
          382D302E312D312E352D302E342D322E31483234762D32682D34632D302E342D
          302E342D302E392D302E382D312E352D312E3120202623393B632D302E352D30
          2E332D312D302E362D312E352D302E394832345631327A222F3E0D0A3C2F7376
          673E0D0A}
        FileName = 'SVG Images\Format\StrikeoutDouble.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          75627363726970742220786D6C6E733D22687474703A2F2F7777772E77332E6F
          72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
          2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
          793D22307078222076696577426F783D2230203020333220333222207374796C
          653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
          33323B2220786D6C3A73706163653D227072657365727665223E262331333B26
          2331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A73
          706163653D227072657365727665223E2E5265647B66696C6C3A234431314331
          433B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A233732
          373237323B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22426C61
          636B2220643D224D322E362C3668352E346C342E312C376C342E332D3768352E
          316C2D362E382C31302E354C32322C3238682D352E356C2D342E362D372E364C
          372E322C323848326C372E332D31312E354C322E362C367A222F3E0D0A3C7061
          746820636C6173733D225265642220643D224D32352E322C32342E3463302E31
          2D302E352C302E342D302E392C302E372D312E3363302E332D302E342C302E37
          2D302E362C312E312D302E3863302E352D302E322C312D302E332C312E362D30
          2E3363302E342C302C302E392C302E312C312E332C302E3220202623393B6330
          2E342C302E312C302E382C302E332C312E312C302E3663302E332C302E332C30
          2E362C302E362C302E372C3163302E322C302E342C302E332C302E382C302E33
          2C312E3363302C302E352D302E312C302E392D302E322C312E33632D302E322C
          302E342D302E342C302E372D302E362C302E3920202623393B632D302E332C30
          2E332D302E362C302E352D302E392C302E37632D302E332C302E322D302E372C
          302E342D312C302E37632D302E332C302E322D302E372C302E352D312C302E37
          632D302E332C302E332D302E362C302E352D302E382C302E3948333256333268
          2D372E3220202623393B63302D302E362C302E312D312E312C302E322D312E35
          63302E322D302E342C302E342D302E382C302E372D312E3163302E332D302E33
          2C302E362D302E362C312D302E3963302E342D302E332C302E382D302E362C31
          2E322D302E3963302E322D302E312C302E342D302E332C302E372D302E352020
          2623393B63302E322D302E322C302E352D302E332C302E372D302E3563302E32
          2D302E322C302E342D302E342C302E352D302E3663302E312D302E322C302E32
          2D302E352C302E322D302E3863302D302E352D302E312D302E382D302E342D31
          2E31632D302E332D302E332D302E362D302E342D312E312D302E342020262339
          3B632D302E332C302D302E352C302E312D302E372C302E32632D302E322C302E
          312D302E342C302E332D302E352C302E35632D302E312C302E322D302E322C30
          2E352D302E332C302E37632D302E312C302E332D302E312C302E352D302E312C
          302E3848323520202623393B4332352C32352E342C32352E312C32342E392C32
          352E322C32342E347A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\Subscript.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          757065727363726970742220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078222076696577426F783D2230203020333220333222207374
          796C653D22656E61626C652D6261636B67726F756E643A6E6577203020302033
          322033323B2220786D6C3A73706163653D227072657365727665223E26233133
          3B262331303B3C7374796C6520747970653D22746578742F6373732220786D6C
          3A73706163653D227072657365727665223E2E5265647B66696C6C3A23443131
          4331433B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A23
          3732373237323B7D3C2F7374796C653E0D0A3C7061746820636C6173733D2242
          6C61636B2220643D224D322E362C3668352E346C342E312C376C342E332D3768
          352E316C2D362E382C31302E354C32322C3238682D352E356C2D342E362D372E
          364C372E322C323848326C372E332D31312E354C322E362C367A222F3E0D0A3C
          7061746820636C6173733D225265642220643D224D32352E322C322E3463302E
          312D302E352C302E342D302E392C302E372D312E3363302E332D302E342C302E
          372D302E362C312E312D302E385332382C302C32382E362C3063302E342C302C
          302E392C302E312C312E332C302E3220202623393B63302E342C302E312C302E
          382C302E332C312E312C302E3663302E332C302E332C302E362C302E362C302E
          372C3163302E322C302E342C302E332C302E382C302E332C312E3363302C302E
          352D302E312C302E392D302E322C312E33632D302E322C302E342D302E342C30
          2E372D302E362C302E3920202623393B632D302E332C302E332D302E362C302E
          352D302E392C302E37632D302E332C302E322D302E372C302E342D312C302E37
          632D302E332C302E322D302E372C302E352D312C302E37632D302E332C302E33
          2D302E362C302E352D302E382C302E39483332563130682D372E322020262339
          3B63302D302E362C302E312D312E312C302E322D312E3563302E322D302E342C
          302E342D302E382C302E372D312E3163302E332D302E332C302E362D302E362C
          312D302E3963302E342D302E332C302E382D302E362C312E322D302E3963302E
          322D302E312C302E342D302E332C302E372D302E3520202623393B4332382E38
          2C352C32392C342E382C32392E322C342E3663302E322D302E322C302E342D30
          2E342C302E352D302E364332392E392C332E382C33302C332E352C33302C332E
          3263302D302E352D302E312D302E382D302E342D312E31632D302E332D302E33
          2D302E362D302E342D312E312D302E3420202623393B632D302E332C302D302E
          352C302E312D302E372C302E32632D302E322C302E312D302E342C302E332D30
          2E352C302E35632D302E312C302E322D302E322C302E352D302E332C302E3743
          32372C332E342C32362E392C332E372C32362E392C344832354332352C332E34
          2C32352E312C322E392C32352E322C322E347A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\Superscript.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2248
          6967686C696768742220786D6C6E733D22687474703A2F2F7777772E77332E6F
          72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
          2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
          793D22307078222076696577426F783D2230203020333220333222207374796C
          653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
          33323B2220786D6C3A73706163653D227072657365727665223E262331333B26
          2331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A73
          706163653D227072657365727665223E2E426C61636B7B66696C6C3A23373237
          3237323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A2331
          31373744373B7D262331333B262331303B2623393B2E7374307B66696C6C3A6E
          6F6E653B7D262331333B262331303B2623393B2E7374317B6F7061636974793A
          302E32353B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22426C61
          636B2220643D224D382C313248352E34762D312E326830632D302E362C312D31
          2E352C312E352D322E362C312E35632D302E392C302D312E352D302E322D322D
          302E3743302E322C31312C302C31302E342C302C392E3663302D312E372C312D
          322E372C332D322E3920202623393B6C322E342D302E3363302D312D302E352D
          312E342D312E362D312E34632D312E312C302D322E312C302E332D332C302E39
          762D3263302E342D302E322C302E392D302E342C312E362D302E3563302E372D
          302E312C312E332D302E322C312E382D302E3243362E372C332E312C382C342E
          332C382C362E385631327A20202623393B204D352E342C382E3556372E394C33
          2E382C382E3143332C382E322C322E352C382E362C322E352C392E3363302C30
          2E332C302E312C302E362C302E332C302E3863302E322C302E322C302E352C30
          2E332C302E392C302E3363302E352C302C302E392D302E322C312E332D302E35
          20202623393B43352E332C392E342C352E342C392C352E342C382E357A204D31
          322E372C31314C31322E372C31316C302C31483130563068322E3776342E3668
          3063302E372D312C312E362D312E352C322E382D312E3563312E312C302C322C
          302E342C322E362C312E324331382E372C352C31392C362E312C31392C372E34
          20202623393B63302C312E352D302E342C322E362D312E312C332E35732D312E
          362C312E332D322E382C312E334331342E312C31322E322C31332E332C31312E
          382C31322E372C31317A204D31322E362C372E3376302E3963302C302E362C30
          2E322C312C302E352C312E3463302E332C302E342C302E372C302E362C312E32
          2C302E3620202623393B63302E362C302C312E312D302E322C312E342D302E37
          63302E332D302E352C302E352D312E312C302E352D3263302D302E372D302E32
          2D312E332D302E352D312E37632D302E332D302E342D302E372D302E362D312E
          332D302E36632D302E352C302D312C302E322D312E332C302E3620202623393B
          4331322E382C362E322C31322E362C362E372C31322E362C372E337A222F3E0D
          0A3C7061746820636C6173733D22426C75652220643D224D32392C31336C2D38
          2C386C2D342D346C382D384C32392C31337A204D33302C31326C312E372D312E
          3763302E342D302E342C302E342D312C302D312E334C32392C362E33632D302E
          342D302E342D312D302E342D312E332C304C32362C384C33302C31327A202026
          23393B204D31362C3138763468344C31362C31387A222F3E0D0A3C7265637420
          69643D22496E64696361746F722220793D2232342220636C6173733D22737430
          222077696474683D22333222206865696768743D2238222F3E0D0A3C6720636C
          6173733D22737431223E0D0A09093C7061746820636C6173733D22426C61636B
          2220643D224D302C323456333268333256323448307A204D33302C3330483276
          2D346832385633307A222F3E0D0A093C2F673E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\Highlight.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
          6F6E745F436F6C6F722220786D6C6E733D22687474703A2F2F7777772E77332E
          6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
          2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
          20793D22307078222076696577426F783D223020302033322033322220737479
          6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
          2033323B2220786D6C3A73706163653D227072657365727665223E262331333B
          262331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A
          73706163653D227072657365727665223E2E426C61636B7B66696C6C3A233732
          373237323B7D262331333B262331303B2623393B2E7374307B66696C6C3A6E6F
          6E653B7D262331333B262331303B2623393B2E7374317B6F7061636974793A30
          2E32353B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22426C6163
          6B2220643D224D32342C3232682D332E316C2D312E352D342E36682D362E374C
          31312E312C323248386C362E342D313868332E324C32342C32327A204D31382E
          362C31356C2D322E342D372E32632D302E312D302E322D302E312D302E362D30
          2E322D312E316C302C3020202623393B632D302E312C302E352D302E322C302E
          392D302E322C312E314C31332E332C31354831382E367A222F3E0D0A3C726563
          742069643D22496E64696361746F722220793D2232342220636C6173733D2273
          7430222077696474683D22333222206865696768743D2238222F3E0D0A3C6720
          636C6173733D22737431223E0D0A09093C7061746820636C6173733D22426C61
          636B2220643D224D302C323456333268333256323448307A204D33302C333048
          32762D346832385633307A222F3E0D0A093C2F673E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\FontColor.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          69737442756C6C6574732220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078222076696577426F783D2230203020333220333222207374
          796C653D22656E61626C652D6261636B67726F756E643A6E6577203020302033
          322033323B2220786D6C3A73706163653D227072657365727665223E26233133
          3B262331303B3C7374796C6520747970653D22746578742F6373732220786D6C
          3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A2337
          32373237323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A
          233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22
          426C61636B2220643D224D33302C38483132563668313856387A204D33302C31
          36483132762D326831385631367A204D33302C3234483132762D326831385632
          347A222F3E0D0A3C7061746820636C6173733D22426C75652220643D224D382C
          3763302C312E372D312E332C332D332C3353322C382E372C322C3773312E332D
          332C332D3353382C352E332C382C377A204D352C3132632D312E372C302D332C
          312E332D332C3373312E332C332C332C3373332D312E332C332D3353362E372C
          31322C352C313220202623393B7A204D352C3230632D312E372C302D332C312E
          332D332C3373312E332C332C332C3373332D312E332C332D3353362E372C3230
          2C352C32307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\ListBullets.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          6973744E756D626572732220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078222076696577426F783D2230203020333220333222207374
          796C653D22656E61626C652D6261636B67726F756E643A6E6577203020302033
          322033323B2220786D6C3A73706163653D227072657365727665223E26233133
          3B262331303B3C7374796C6520747970653D22746578742F6373732220786D6C
          3A73706163653D227072657365727665223E2E5265647B66696C6C3A23443131
          4331433B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A23
          3732373237323B7D3C2F7374796C653E0D0A3C7061746820636C6173733D2242
          6C61636B2220643D224D33302C38483132563668313856387A204D33302C3138
          483132762D326831385631387A204D33302C3238483132762D32683138563238
          7A222F3E0D0A3C7061746820636C6173733D225265642220643D224D362C3276
          38483456352E336C2D322C3056332E376C302E322C3063302E322C302C302E35
          2C302C302E372D302E3163302E332C302C302E352D302E312C302E372D302E33
          63302E322D302E312C302E342D302E332C302E352D302E3520202623393B6330
          2E312D302E322C302E322D302E342C302E332D302E376C302D302E3148367A20
          4D382C3230762D312E3648342E3643342E372C31382E322C342E392C31382E31
          2C352C313863302E322D302E322C302E352D302E342C302E372D302E3563302E
          332D302E322C302E352D302E332C302E382D302E3520202623393B63302E332D
          302E322C302E352D302E342C302E372D302E3663302E322D302E322C302E342D
          302E352C302E352D302E3863302E312D302E332C302E322D302E362C302E322D
          3163302D302E342D302E312D302E372D302E322D312E31632D302E312D302E33
          2D302E342D302E362D302E362D302E3820202623393B632D302E332D302E322D
          302E352D302E342D302E392D302E35632D302E332D302E312D302E372D302E32
          2D312D302E32632D302E352C302D302E392C302E312D312E332C302E32632D30
          2E342C302E322D302E372C302E342D302E392C302E37632D302E322C302E332D
          302E342C302E362D302E352C3120202623393B632D302E312C302E342D302E32
          2C302E382D302E322C312E336C302C302E3168312E38762D302E3163302D302E
          322C302D302E342C302E312D302E3663302D302E322C302E312D302E342C302E
          322D302E3563302E312D302E312C302E322D302E332C302E332D302E34202026
          23393B63302E312D302E312C302E332D302E312C302E352D302E3163302E332C
          302C302E352C302E312C302E372C302E3363302E322C302E322C302E332C302E
          342C302E332C302E3863302C302E322C302C302E342D302E312C302E35632D30
          2E312C302E322D302E322C302E332D302E342C302E3520202623393B632D302E
          312C302E312D302E332C302E332D302E352C302E34632D302E322C302E312D30
          2E342C302E322D302E352C302E3443342E332C31362E362C342C31362E382C33
          2E372C3137632D302E332C302E322D302E362C302E352D302E382C302E37632D
          302E322C302E332D302E342C302E362D302E352C302E3920202623393B632D30
          2E312C302E332D302E322C302E372D302E322C312E3256323048387A204D362E
          312C32392E3863302E332D302E312C302E372D302E332C302E392D302E356330
          2E332D302E322C302E352D302E352C302E362D302E3843372E392C32382E322C
          382C32372E382C382C32372E3420202623393B63302D302E352D302E312D302E
          392D302E342D312E32632D302E322D302E322D302E342D302E342D302E372D30
          2E3563302E322D302E312C302E342D302E332C302E352D302E3563302E322D30
          2E332C302E332D302E362C302E332D3163302D302E342D302E312D302E372D30
          2E322D3120202623393B632D302E322D302E332D302E342D302E352D302E362D
          302E37632D302E322D302E322D302E352D302E332D302E382D302E3443352E37
          2C32322C352E342C32322C352E312C3232632D302E342C302D302E382C302E31
          2D312E312C302E32632D302E332C302E312D302E362C302E332D302E392C302E
          3620202623393B632D302E322C302E322D302E342C302E352D302E362C302E39
          632D302E312C302E332D302E322C302E372D302E322C312E316C302C302E3168
          312E376C302D302E3163302D302E332C302E312D302E362C302E332D302E3963
          302E322D302E322C302E342D302E332C302E382D302E3320202623393B63302E
          322C302C302E352C302E312C302E362C302E3243352E392C32332E392C362C32
          342E312C362C32342E3463302C302E322C302C302E332D302E312C302E344335
          2E382C32342E392C352E362C32352C352E352C3235632D302E312C302E312D30
          2E332C302E312D302E352C302E3120202623393B632D302E312C302D302E322C
          302D302E332C30632D302E312C302D302E322C302D302E322C306C2D302E322C
          3076312E3468302E3163302E322C302C302E342C302C302E362C3063302E322C
          302C302E342C302C302E352C302E3163302E312C302E312C302E332C302E312C
          302E342C302E3320202623393B63302E312C302E312C302E312C302E332C302E
          312C302E3663302C302E332D302E312C302E362D302E332C302E37632D302E32
          2C302E322D302E352C302E332D302E382C302E33632D302E322C302D302E342C
          302D302E352D302E31632D302E312D302E312D302E332D302E322D302E342D30
          2E3320202623393B43342E312C32382C342C32372E382C342C32372E37632D30
          2E312D302E322D302E312D302E332D302E312D302E356C302D302E3148322E32
          6C302C302E3163302C302E342C302E312C302E392C302E322C312E3263302E31
          2C302E342C302E332C302E372C302E362C302E3920202623393B63302E332C30
          2E322C302E362C302E342C302E392C302E3643342E322C32392E392C342E362C
          33302C352E312C333043352E342C33302C352E382C32392E392C362E312C3239
          2E387A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\ListNumbers.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          6973744D756C74696C6576656C2220786D6C6E733D22687474703A2F2F777777
          2E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268
          7474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22
          3070782220793D22307078222076696577426F783D2230203020333220333222
          207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
          302033322033323B2220786D6C3A73706163653D227072657365727665223E26
          2331333B262331303B3C7374796C6520747970653D22746578742F6373732220
          786D6C3A73706163653D227072657365727665223E2E5265647B66696C6C3A23
          4431314331433B7D262331333B262331303B2623393B2E426C61636B7B66696C
          6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820636C617373
          3D22426C61636B2220643D224D32342C384836563668313856387A204D32382C
          3138483130762D326831385631387A204D33322C3238483134762D3268313856
          32387A222F3E0D0A3C7061746820636C6173733D225265642220643D224D342C
          327638483256352E336C2D322C3056332E376C302E322C3063302E322C302C30
          2E352C302C302E372D302E3163302E332C302C302E352D302E312C302E372D30
          2E3363302E322D302E312C302E342D302E332C302E352D302E3520202623393B
          63302E312D302E322C302E322D302E342C302E332D302E376C302D302E314834
          7A204D352E342C323063302E332D302E312C302E362D302E332C302E382D302E
          3563302C302C302C302E312C302C302E3163302C302E312C302C302E322C302E
          312C302E336C302C302E3168326C2D302E312D302E3220202623393B632D302E
          312D302E312D302E312D302E332D302E312D302E3563302D302E332C302D302E
          352C302D302E38762D332E3363302D302E342D302E312D302E382D302E332D31
          632D302E322D302E322D302E342D302E342D302E372D302E36632D302E332D30
          2E312D302E362D302E322D302E392D302E3320202623393B632D302E332C302D
          302E362D302E312D312D302E31632D302E332C302D302E372C302D312C302E31
          632D302E332C302E312D302E372C302E322D302E392C302E34632D302E332C30
          2E322D302E352C302E342D302E372C302E37632D302E322C302E332D302E332C
          302E372D302E332C312E316C302C302E3168312E3920202623393B6C302D302E
          3163302D302E332C302E312D302E352C302E332D302E3763302E322D302E312C
          302E342D302E322C302E372D302E3263302E312C302C302E332C302C302E342C
          3063302E312C302C302E322C302E312C302E332C302E3143352E392C31342E38
          2C362C31342E392C362C313520202623393B63302C302E312C302E312C302E32
          2C302E312C302E3463302C302E312C302C302E322D302E312C302E33632D302E
          312C302E312D302E322C302E312D302E342C302E32632D302E322C302D302E34
          2C302E312D302E362C302E31632D302E322C302D302E352C302E312D302E382C
          302E3120202623393B632D302E332C302D302E352C302E312D302E382C302E32
          632D302E332C302E312D302E352C302E322D302E372C302E33632D302E322C30
          2E322D302E342C302E342D302E352C302E36632D302E312C302E332D302E322C
          302E362D302E322C3163302C302E332C302E312C302E362C302E322C302E3920
          202623393B63302E312C302E332C302E332C302E352C302E352C302E3643322E
          392C31392E382C332E312C32302C332E342C323063302E332C302E312C302E35
          2C302E312C302E392C302E3143342E362C32302E322C352C32302E312C352E34
          2C32307A204D362E312C313776302E3463302C302E312C302C302E322C302C30
          2E3420202623393B63302C302E312D302E312C302E332D302E312C302E34632D
          302E312C302E312D302E322C302E332D302E342C302E34632D302E322C302E31
          2D302E342C302E322D302E372C302E32632D302E312C302D302E332C302D302E
          342C30632D302E312C302D302E322D302E312D302E332D302E3120202623393B
          43342E312C31382E362C342C31382E352C342C31382E3463302D302E312D302E
          312D302E322D302E312D302E3363302D302E312C302D302E332C302E312D302E
          3363302D302E312C302E312D302E322C302E322D302E3263302E312D302E312C
          302E322D302E312C302E332D302E3120202623393B63302E312C302C302E322D
          302E312C302E342D302E3163302E312C302C302E332C302C302E342D302E3163
          302E312C302C302E332C302C302E342D302E3163302E312C302C302E322D302E
          312C302E342D302E3143362C31372C362E312C31372C362E312C31377A204D31
          302C32324838763268325632327A20202623393B204D31302C33304838762D34
          2E3968325633307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\ListMultilevel.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E64656E745F44656372656173652220786D6C6E733D22687474703A2F2F7777
          772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
          687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
          223070782220793D22307078222076696577426F783D22302030203332203332
          22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
          20302033322033323B2220786D6C3A73706163653D227072657365727665223E
          262331333B262331303B3C7374796C6520747970653D22746578742F63737322
          20786D6C3A73706163653D227072657365727665223E2E426C75657B66696C6C
          3A233131373744373B7D262331333B262331303B2623393B2E426C61636B7B66
          696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820636C61
          73733D22426C61636B2220643D224D32382C364834563468323456367A204D32
          382C384834763268323456387A204D32382C313248313676326831325631327A
          204D32382C3230483476326832345632307A204D32382C323448347632683234
          5632347A204D32382C313648313676326831325631367A20202623393B222F3E
          0D0A3C7061746820636C6173733D22426C75652220643D224D31342C3136682D
          3476336C2D362D346C362D34763368345631367A222F3E0D0A3C2F7376673E0D
          0A}
        FileName = 'SVG Images\Format\IndentDecrease.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E64656E745F496E6372656173652220786D6C6E733D22687474703A2F2F7777
          772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
          687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
          223070782220793D22307078222076696577426F783D22302030203332203332
          22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
          20302033322033323B2220786D6C3A73706163653D227072657365727665223E
          262331333B262331303B3C7374796C6520747970653D22746578742F63737322
          20786D6C3A73706163653D227072657365727665223E2E426C75657B66696C6C
          3A233131373744373B7D262331333B262331303B2623393B2E426C61636B7B66
          696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820636C61
          73733D22426C61636B2220643D224D32382C364834563468323456367A204D32
          382C384834763268323456387A204D32382C313248313676326831325631327A
          204D32382C3230483476326832345632307A204D32382C323448347632683234
          5632347A204D32382C313648313676326831325631367A20202623393B222F3E
          0D0A3C7061746820636C6173733D22426C75652220643D224D342C3134683476
          2D336C362C346C2D362C34762D3348345631347A222F3E0D0A3C2F7376673E0D
          0A}
        FileName = 'SVG Images\Format\IndentIncrease.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          686F7748696464656E2220786D6C6E733D22687474703A2F2F7777772E77332E
          6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
          2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
          20793D22307078222076696577426F783D223020302033322033322220737479
          6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
          2033323B2220786D6C3A73706163653D227072657365727665223E262331333B
          262331303B3C7374796C6520747970653D22746578742F637373223E2E426C61
          636B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C70617468
          20636C6173733D22426C61636B2220643D224D31342C34682D32682D32632D34
          2E342C302D382C332E362D382C3873332E362C382C382C386832763676326834
          5638683476323068345638683456344831347A204D31302C3136632D322E322C
          302D342D312E382D342D3473312E382D342C342D346832763820202623393B48
          31307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\ShowHidden.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E5F4C6566742220786D6C6E733D22687474703A2F2F7777772E77332E
          6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
          2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
          20793D22307078222076696577426F783D223020302033322033322220737479
          6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
          2033323B2220786D6C3A73706163653D227072657365727665223E262331333B
          262331303B3C7374796C6520747970653D22746578742F637373223E2E426C61
          636B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C70617468
          2069643D22416C69676E5F4C6566745F325F2220636C6173733D22426C61636B
          2220643D224D32382C384834563668323456387A204D32302C31304834763268
          31365631307A204D32382C3134483476326832345631347A204D32382C323248
          3476326832345632327A204D32302C3138483476326831365631382020262339
          3B7A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\AlignLeft.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E5F43656E7465722220786D6C6E733D22687474703A2F2F7777772E77
          332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474
          703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070
          782220793D22307078222076696577426F783D22302030203332203332222073
          74796C653D22656E61626C652D6261636B67726F756E643A6E65772030203020
          33322033323B2220786D6C3A73706163653D227072657365727665223E262331
          333B262331303B3C7374796C6520747970653D22746578742F637373223E2E42
          6C61636B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061
          74682069643D22416C69676E5F43656E7465725F315F2220636C6173733D2242
          6C61636B2220643D224D32382C384834563668323456387A204D32342C313048
          3876326831365631307A204D32382C3134483476326832345631347A204D3238
          2C3232483476326832345632327A204D32342C31384838763268313620202623
          393B5631387A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\AlignCenter.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E5F52696768742220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078222076696577426F783D2230203020333220333222207374
          796C653D22656E61626C652D6261636B67726F756E643A6E6577203020302033
          322033323B2220786D6C3A73706163653D227072657365727665223E26233133
          3B262331303B3C7374796C6520747970653D22746578742F637373223E2E426C
          61636B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C706174
          682069643D22416C69676E5F52696768745F325F2220636C6173733D22426C61
          636B2220643D224D32382C384834563668323456387A204D32382C3130483132
          76326831365631307A204D32382C3134483476326832345631347A204D32382C
          3232483476326832345632327A204D32382C3138483132763268313620202623
          393B5631387A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\AlignRight.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E5F4A7573746966792220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D226874
          74703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230
          70782220793D22307078222076696577426F783D223020302033322033322220
          7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
          2033322033323B2220786D6C3A73706163653D227072657365727665223E2623
          31333B262331303B3C7374796C6520747970653D22746578742F637373223E2E
          426C61636B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C70
          6174682069643D22416C69676E5F4A7573746966795F325F2220636C6173733D
          22426C61636B2220643D224D32382C384834563668323456387A204D32382C31
          30483476326832345631307A204D32382C3134483476326832345631347A204D
          32382C3232483476326832345632327A204D32382C3138483476326832342020
          2623393B5631387A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\AlignJustify.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          696E6553706163696E672220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078222076696577426F783D2230203020333220333222207374
          796C653D22656E61626C652D6261636B67726F756E643A6E6577203020302033
          322033323B2220786D6C3A73706163653D227072657365727665223E26233133
          3B262331303B3C7374796C6520747970653D22746578742F6373732220786D6C
          3A73706163653D227072657365727665223E2E426C75657B66696C6C3A233131
          373744373B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A
          233732373237323B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22
          426C61636B2220643D224D33302C3136483132762D326831385631367A204D33
          302C38483132763268313856387A204D33302C32304831327632683138563230
          7A222F3E0D0A3C7061746820636C6173733D22426C75652220643D224D362C32
          3468346C2D352C356C2D352D356834762D3668325632347A204D342C31326832
          563668344C352C314C302C3668345631327A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\LineSpacing.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D225F
          7833315F2220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F32
          3030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F777777
          2E77332E6F72672F313939392F786C696E6B2220783D223070782220793D2230
          7078222076696577426F783D2230203020313820313822207374796C653D2265
          6E61626C652D6261636B67726F756E643A6E6577203020302031382031383B22
          20786D6C3A73706163653D227072657365727665223E262331333B262331303B
          3C7374796C6520747970653D22746578742F637373223E2E7374307B66696C6C
          2D72756C653A6576656E6F64643B636C69702D72756C653A6576656E6F64643B
          66696C6C3A233031303130313B7D3C2F7374796C653E0D0A3C70617468206964
          3D225F7833325F2220636C6173733D227374302220643D224D372C3136762D32
          683131763248377A204D372C386831317632483756387A204D372C3268313176
          32483756327A204D362C31346C2D332C336C2D332D336832563448306C332D33
          6C332C33483476313048367A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\LineSpacingOptions.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E5265647B66696C6C3A234431314331433B
          7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A2337323732
          37323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A233131
          373744373B7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C
          3A234646423131353B7D3C2F7374796C653E0D0A3C7061746820636C6173733D
          22426C75652220643D224D372E36362C313868372E37346C302E32332D302E32
          336C302C306C322E35352D322E35354C31332E35352C3248392E374C322C3234
          68332E38354C372E36362C31387A204D31312E36332C362E31326C322E392C38
          2E383848382E373120202623393B43382E37312C31352C31312E34392C362E36
          372C31312E36332C362E31327A222F3E0D0A3C7061746820636C6173733D2259
          656C6C6F772220643D224D31342E36312C32322E333163332E30382C332E3038
          2C302C302C332E30382C332E30384331362E31352C33302C31312E36322C3330
          2C382C33304331312E34362C32362E35342C31312E37372C32322E33312C3134
          2E36312C32322E33317A222F3E0D0A3C7061746820636C6173733D2252656422
          20643D224D32392E37372C31322E39326C2D322E36392D322E3639632D302E33
          312D302E33312D302E37372D302E33312D312E30382C306C2D372E35342C372E
          35346C332E37372C332E37374C32392E37372C313420202623393B4333302E30
          372C31332E37372C33302E30372C31332E32332C32392E37372C31322E39327A
          222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D31372E
          33382C31382E38356C2D312E34362C312E3436632D302E33312C302E33312D30
          2E33312C302E37372C302C312E30386C322E36392C322E363963302E33312C30
          2E33312C302E37372C302E33312C312E30382C306C312E34362D312E34362020
          2623393B4C31372E33382C31382E38357A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\ChangeFontStyle.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
          696E642220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F3230
          30302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E
          77332E6F72672F313939392F786C696E6B2220783D223070782220793D223070
          78222076696577426F783D2230203020333220333222207374796C653D22656E
          61626C652D6261636B67726F756E643A6E6577203020302033322033323B2220
          786D6C3A73706163653D227072657365727665223E262331333B262331303B3C
          7374796C6520747970653D22746578742F637373223E2E426C61636B7B66696C
          6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820636C617373
          3D22426C61636B2220643D224D32392E352C31392E374C32392E352C31392E37
          4C32392E352C31392E374332392E352C31392E372C32392E352C31392E372C32
          392E352C31392E374C32332E382C366C302C30632D302E342D312E322D312E35
          2D322D322E382D3220202623393B632D312E372C302D332C312E332D332C3376
          33682D34563763302D312E372D312E332D332D332D3343392E372C342C382E36
          2C342E392C382E322C366C302C304C322E352C31392E3763302C302C302C302C
          302C306C302C30683043322E322C32302E342C322C32312E322C322C32322020
          2623393B63302C332E332C322E372C362C362C3673362D322E372C362D36762D
          346834763463302C332E332C322E372C362C362C3673362D322E372C362D3643
          33302C32312E322C32392E382C32302E342C32392E352C31392E377A204D382C
          3236632D322E322C302D342D312E382D342D3473312E382D342C342D34202026
          23393B73342C312E382C342C345331302E322C32362C382C32367A204D32342C
          3236632D322E322C302D342D312E382D342D3473312E382D342C342D3473342C
          312E382C342C345332362E322C32362C32342C32367A222F3E0D0A3C2F737667
          3E0D0A}
        FileName = 'SVG Images\Find\Find.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2252
          65706C6163652220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E426C75657B66696C6C3A23313137374437
          3B7D262331333B262331303B2623393B2E477265656E7B66696C6C3A23303339
          4332333B7D262331333B262331303B2623393B2E5265647B66696C6C3A234431
          314331433B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22526564
          2220643D224D31322C3236682D302E3248392E3948392E386C302D302E314C39
          2E322C323448342E386C2D302E362C312E396C302C302E3148342E3148322E32
          48326C302E312D302E326C332E392D31312E374C362C313468302E3148386830
          2E316C302C302E3120202623393B6C332E382C31312E374C31322C32364C3132
          2C32367A204D352E342C323268332E324C372C31362E3763302C302C302C302C
          302D302E3163302C302C302C302C302C302E314C352E342C32327A222F3E0D0A
          3C7061746820636C6173733D22477265656E2220643D224D32302C3236563134
          68342E3463312E332C302C322E342C302E322C332E312C302E3763302E372C30
          2E352C312E312C312E322C312E312C322E3163302C302E362D302E322C312E32
          2D302E372C312E37632D302E342C302E352D312C302E382D312E372C31763020
          202623393B63302E392C302E312C312E352C302E342C322C302E3963302E352C
          302E352C302E382C312E322C302E382C312E3963302C312E312D302E342C322D
          312E322C322E36632D302E382C302E362D312E392C312D332E322C314832307A
          204D32322E372C313676322E3868312E3220202623393B63302E362C302C312D
          302E312C312E332D302E3463302E332D302E332C302E352D302E362C302E352D
          312E3163302D302E392D302E372D312E332D322D312E334832322E377A204D32
          322E372C32302E3856323468312E3563302E362C302C312E312D302E312C312E
          352D302E3420202623393B63302E342D302E332C302E352D302E372C302E352D
          312E3263302D302E352D302E322D302E392D302E352D312E31632D302E332D30
          2E332D302E382D302E342D312E352D302E344832322E377A222F3E0D0A3C7061
          746820636C6173733D22426C75652220643D224D32332E312C362E394332312E
          332C352E312C31382E382C342C31362C34632D342E382C302D382E392C332E34
          2D392E382C3868322E3163302E392D332E342C342D362C372E372D3663322E32
          2C302C342E322C302E392C352E362C322E344C31382C313268352E3720202623
          393B68322E3148323656344C32332E312C362E397A222F3E0D0A3C2F7376673E
          0D0A}
        FileName = 'SVG Images\Format\Replace.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2255
          6E646F2220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F3230
          30302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E
          77332E6F72672F313939392F786C696E6B2220783D223070782220793D223070
          78222076696577426F783D2230203020333220333222207374796C653D22656E
          61626C652D6261636B67726F756E643A6E6577203020302033322033323B2220
          786D6C3A73706163653D227072657365727665223E262331333B262331303B3C
          7374796C6520747970653D22746578742F637373223E2E426C75657B66696C6C
          3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C6173733D
          22426C75652220643D224D33322C323663302C302C302D382D31362D3876364C
          302C31344C31362C3476364333322C31302C33322C32362C33322C32367A222F
          3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\History\Undo.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2252
          65646F2220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F3230
          30302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E
          77332E6F72672F313939392F786C696E6B2220783D223070782220793D223070
          78222076696577426F783D2230203020333220333222207374796C653D22656E
          61626C652D6261636B67726F756E643A6E6577203020302033322033323B2220
          786D6C3A73706163653D227072657365727665223E262331333B262331303B3C
          7374796C6520747970653D22746578742F637373223E2E426C75657B66696C6C
          3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C6173733D
          22426C75652220643D224D31362C313056346C31362C31304C31362C3234762D
          3643302C31382C302C32362C302C323653302C31302C31362C31307A222F3E0D
          0A3C2F7376673E0D0A}
        FileName = 'SVG Images\History\Redo.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
          616765427265616B2220786D6C6E733D22687474703A2F2F7777772E77332E6F
          72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
          2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
          793D22307078222076696577426F783D2230203020333220333222207374796C
          653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
          33323B2220786D6C3A73706163653D227072657365727665223E262331333B26
          2331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A73
          706163653D227072657365727665223E2E426C61636B7B66696C6C3A23373237
          3237323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A2331
          31373744373B7D3C2F7374796C653E0D0A3C706F6C796C696E6520636C617373
          3D22426C75652220706F696E74733D22302C323020362C313620302C31322022
          2F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D382C3330
          56313963302D302E362C302E342D312C312D316831346C372C377635682D3276
          2D34682D35632D302E362C302D312D302E342D312D31762D3548313076313048
          387A204D32382C327631304831305632483876313120202623393B63302C302E
          362C302E342C312C312C3168323063302E362C302C312D302E342C312D315632
          4832387A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Pages\InsertPageBreak.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E59656C6C6F777B66696C6C3A2346464231
          31353B7D262331333B262331303B2623393B2E5265647B66696C6C3A23443131
          4331433B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A23
          3732373237323B7D262331333B262331303B2623393B2E426C75657B66696C6C
          3A233131373744373B7D262331333B262331303B2623393B2E57686974657B66
          696C6C3A234646464646463B7D262331333B262331303B2623393B2E47726565
          6E7B66696C6C3A233033394332333B7D262331333B262331303B2623393B2E73
          74307B6F7061636974793A302E37353B7D262331333B262331303B2623393B2E
          7374317B6F7061636974793A302E353B7D262331333B262331303B2623393B2E
          7374327B6F7061636974793A302E32353B7D262331333B262331303B2623393B
          2E7374337B66696C6C3A234646423131353B7D3C2F7374796C653E0D0A3C672F
          3E0D0A3C672069643D2247726964223E0D0A09093C6720636C6173733D227374
          31223E0D0A0909093C7061746820636C6173733D22426C61636B2220643D224D
          32322C313268387636682D385631327A204D31322C313276366838762D364831
          327A204D31302C3138762D36483276364831307A204D32322C32366838762D36
          682D385632367A204D31322C323076366838762D364831327A204D31302C3236
          762D36483220202623393B2623393B2623393B76364831307A222F3E0D0A0909
          3C2F673E0D0A09093C7265637420783D22322220793D22342220636C6173733D
          22426C7565222077696474683D22323822206865696768743D2236222F3E0D0A
          093C2F673E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Grid\Grid.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E426C75657B66696C6C3A23313137374437
          3B7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C3A234646
          423131353B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E477265656E7B6669
          6C6C3A233033394332333B7D262331333B262331303B2623393B2E5265647B66
          696C6C3A234431314331433B7D262331333B262331303B2623393B2E7374307B
          6F7061636974793A302E37353B7D262331333B262331303B2623393B2E737431
          7B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C672069643D2249
          6D616765223E0D0A09093C7061746820636C6173733D22426C61636B2220643D
          224D32392C34483343322E352C342C322C342E352C322C3576323263302C302E
          352C302E352C312C312C3168323663302E352C302C312D302E352C312D315635
          4333302C342E352C32392E352C342C32392C347A204D32382C32364834563668
          32345632367A222F3E0D0A09093C636972636C6520636C6173733D2259656C6C
          6F77222063783D223231222063793D2231312220723D2233222F3E0D0A09093C
          706F6C79676F6E20636C6173733D22477265656E2220706F696E74733D223230
          2C32342031302C313420362C313820362C3234202623393B222F3E0D0A09093C
          6720636C6173733D22737431223E0D0A0909093C706F6C79676F6E20636C6173
          733D22477265656E2220706F696E74733D2232322C32342031382C3230203230
          2C31382032362C3234202623393B2623393B222F3E0D0A09093C2F673E0D0A09
          3C2F673E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Content\Image.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E426C75657B66696C6C3A23313137374437
          3B7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C3A234646
          423131353B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E477265656E7B6669
          6C6C3A233033394332333B7D262331333B262331303B2623393B2E5265647B66
          696C6C3A234431314331433B7D262331333B262331303B2623393B2E7374307B
          6F7061636974793A302E37353B7D262331333B262331303B2623393B2E737431
          7B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C672069643D2249
          6D616765223E0D0A09093C7061746820636C6173733D22426C61636B2220643D
          224D32392C34483343322E352C342C322C342E352C322C3576323263302C302E
          352C302E352C312C312C3168323663302E352C302C312D302E352C312D315635
          4333302C342E352C32392E352C342C32392C347A204D32382C32364834563668
          32345632367A222F3E0D0A09093C636972636C6520636C6173733D2259656C6C
          6F77222063783D223231222063793D2231312220723D2233222F3E0D0A09093C
          706F6C79676F6E20636C6173733D22477265656E2220706F696E74733D223230
          2C32342031302C313420362C313820362C3234202623393B222F3E0D0A09093C
          6720636C6173733D22737431223E0D0A0909093C706F6C79676F6E20636C6173
          733D22477265656E2220706F696E74733D2232322C32342031382C3230203230
          2C31382032362C3234202623393B2623393B222F3E0D0A09093C2F673E0D0A09
          3C2F673E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Content\Image.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E426C75657B66696C6C3A23313137374437
          3B7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C3A234646
          423131353B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E477265656E7B6669
          6C6C3A233033394332333B7D262331333B262331303B2623393B2E5265647B66
          696C6C3A234431314331433B7D262331333B262331303B2623393B2E7374307B
          6F7061636974793A302E37353B7D262331333B262331303B2623393B2E737431
          7B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C672069643D2242
          6F6F6B6D61726B223E0D0A09093C7061746820636C6173733D22526564222064
          3D224D32332C34483943382E352C342C382C342E352C382C357632336C382D38
          6C382C3856354332342C342E352C32332E352C342C32332C347A222F3E0D0A09
          3C2F673E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Actions\Bookmark.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2248
          797065726C696E6B5F315F2220786D6C6E733D22687474703A2F2F7777772E77
          332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474
          703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070
          782220793D22307078222076696577426F783D22302030203332203332222073
          74796C653D22656E61626C652D6261636B67726F756E643A6E65772030203020
          33322033323B2220786D6C3A73706163653D227072657365727665223E262331
          333B262331303B3C7374796C6520747970653D22746578742F637373223E2E42
          6C61636B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061
          74682069643D2248797065726C696E6B2220636C6173733D22426C61636B2220
          643D224D31362E382C313863312E332C312E392C312E312C342E362D302E362C
          362E336C2D342E322C342E32632D322C322D352E312C322D372E312C306C2D31
          2E342D312E34632D322D322D322D352E312C302D372E3120202623393B6C342E
          322D342E3263312E372D312E372C342E332D312E392C362E332D302E366C2D31
          2E352C312E35632D312E312D302E352D322E352D302E332D332E342C302E366C
          2D342E322C342E32632D312E322C312E322D312E322C332E312C302C342E326C
          312E342C312E3420202623393B63312E322C312E322C332E312C312E322C342E
          322C306C342E322D342E3263302E392D302E392C312E312D322E332C302E362D
          332E344C31362E382C31387A204D32382E352C342E396C2D312E342D312E3463
          2D322D322D352E312D322D372E312C306C2D342E322C342E3220202623393B63
          2D312E372C312E372D312E392C342E332D302E362C362E336C312E352D312E35
          632D302E352D312E312D302E332D322E352C302E362D332E346C342E322D342E
          3263312E322D312E322C332E312D312E322C342E322C306C312E342C312E3463
          312E322C312E322C312E322C332E312C302C342E326C2D342E322C342E322020
          2623393B632D302E392C302E392D322E332C312E312D332E342C302E364C3138
          2C31362E3863312E392C312E332C342E362C312E312C362E332D302E366C342E
          322D342E324333302E352C31302C33302E352C362E382C32382E352C342E397A
          204D32312E372C31312E3763302E342D302E342C302E342D312C302D312E346C
          302C3020202623393B632D302E342D302E342D312D302E342D312E342C306C2D
          31302C3130632D302E342C302E342D302E342C312C302C312E346C302C306330
          2E342C302E342C312C302E342C312E342C304C32312E372C31312E377A222F3E
          0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\Hyperlink.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2248
          65616465722220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F
          323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777
          772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D22
          307078222076696577426F783D2230203020333220333222207374796C653D22
          656E61626C652D6261636B67726F756E643A6E6577203020302033322033323B
          2220786D6C3A73706163653D227072657365727665223E262331333B26233130
          3B3C7374796C6520747970653D22746578742F6373732220786D6C3A73706163
          653D227072657365727665223E2E426C61636B7B66696C6C3A23373237323732
          3B7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C3A234646
          423131353B7D262331333B262331303B2623393B2E7374307B6F706163697479
          3A302E37353B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22426C
          61636B2220643D224D32352C32483543342E352C322C342C322E352C342C3376
          323463302C302E352C302E352C312C312C3168323063302E352C302C312D302E
          352C312D3156334332362C322E352C32352E352C322C32352C327A204D32342C
          3236483656346831385632367A222F3E0D0A3C7265637420783D22382220793D
          22362220636C6173733D2259656C6C6F77222077696474683D22313422206865
          696768743D2236222F3E0D0A3C6720636C6173733D22737430223E0D0A09093C
          7061746820636C6173733D22426C61636B2220643D224D32322C31364838762D
          326831345631367A204D32322C3138483876326831345631387A204D32322C32
          32483876326831345632327A222F3E0D0A093C2F673E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\Header.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
          6F6F7465722220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F
          323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777
          772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D22
          307078222076696577426F783D2230203020333220333222207374796C653D22
          656E61626C652D6261636B67726F756E643A6E6577203020302033322033323B
          2220786D6C3A73706163653D227072657365727665223E262331333B26233130
          3B3C7374796C6520747970653D22746578742F6373732220786D6C3A73706163
          653D227072657365727665223E2E426C61636B7B66696C6C3A23373237323732
          3B7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C3A234646
          423131353B7D262331333B262331303B2623393B2E7374307B6F706163697479
          3A302E37353B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22426C
          61636B2220643D224D32352C32483543342E352C322C342C322E352C342C3376
          323463302C302E352C302E352C312C312C3168323063302E352C302C312D302E
          352C312D3156334332362C322E352C32352E352C322C32352C327A204D32342C
          3236483656346831385632367A222F3E0D0A3C7265637420783D22382220793D
          2231382220636C6173733D2259656C6C6F77222077696474683D223134222068
          65696768743D2236222F3E0D0A3C6720636C6173733D22737430223E0D0A0909
          3C7061746820636C6173733D22426C61636B2220643D224D32322C3848385636
          68313456387A204D32322C3130483876326831345631307A204D32322C313448
          3876326831345631347A222F3E0D0A093C2F673E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\Footer.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
          6167654E756D6265722220786D6C6E733D22687474703A2F2F7777772E77332E
          6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
          2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
          20793D22307078222076696577426F783D223020302033322033322220737479
          6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
          2033323B2220786D6C3A73706163653D227072657365727665223E262331333B
          262331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A
          73706163653D227072657365727665223E2E426C61636B7B66696C6C3A233732
          373237323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A23
          3131373744373B7D3C2F7374796C653E0D0A3C7061746820636C6173733D2242
          6C61636B2220643D224D32352C32483543342E352C322C342C322E352C342C33
          76323663302C302E352C302E352C312C312C3168323063302E352C302C312D30
          2E352C312D3156334332362C322E352C32352E352C322C32352C327A204D3234
          2C3238483656346831385632387A222F3E0D0A3C7061746820636C6173733D22
          426C75652220643D224D32302C31332E336C2D302E332C312E364831386C2D30
          2E352C322E3368312E384C31392C31382E38682D312E374C31362E352C323268
          2D312E386C302E362D332E32682D324C31322E382C32324831316C302E362D33
          2E324831306C302E332D312E3648313220202623393B6C302E352D322E33682D
          312E386C302E332D312E3668312E386C302E372D332E3368312E386C2D302E37
          2C332E3368326C302E372D332E334831396C2D302E372C332E334832307A204D
          31362E332C31342E39682D326C2D302E352C322E3368324C31362E332C31342E
          397A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertPageNumber.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
          616765436F756E742220786D6C6E733D22687474703A2F2F7777772E77332E6F
          72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
          2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
          793D22307078222076696577426F783D2230203020333220333222207374796C
          653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
          33323B2220786D6C3A73706163653D227072657365727665223E262331333B26
          2331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A73
          706163653D227072657365727665223E2E426C61636B7B66696C6C3A23373237
          3237323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A2331
          31373744373B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22426C
          61636B2220643D224D32372C36682D33563363302D302E352D302E352D312D31
          2D31483343322E352C322C322C322E352C322C3376323263302C302E352C302E
          352C312C312C316833763363302C302E352C302E352C312C312C316832306330
          2E352C302C312D302E352C312D31563720202623393B4332382C362E352C3237
          2E352C362C32372C367A204D362C37763137483456346831387632483743362E
          352C362C362C362E352C362C377A204D32362C3238483856386831385632387A
          222F3E0D0A3C7061746820636C6173733D22426C75652220643D224D32322C31
          352E336C2D302E332C312E364832306C2D302E352C322E3368312E384C32312C
          32302E38682D312E374C31382E352C3234682D312E386C302E362D332E32682D
          324C31342E382C32344831336C302E362D332E324831326C302E332D312E3648
          313420202623393B6C302E352D322E33682D312E386C302E332D312E3668312E
          386C302E372D332E3368312E386C2D302E372C332E3368326C302E372D332E33
          4832316C2D302E372C332E334832327A204D31382E332C31362E39682D326C2D
          302E352C322E3368324C31382E332C31362E397A222F3E0D0A3C2F7376673E0D
          0A}
        FileName = 'SVG Images\RichEdit\InsertPageCount.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          657874426F782220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E426C61636B7B66696C6C3A233732373237
          323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A23313137
          3744373B7D262331333B262331303B2623393B2E7374307B6F7061636974793A
          302E37353B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22426C61
          636B2220643D224D32372C32483543342E352C322C342C322E352C342C337632
          3663302C302E352C302E352C312C312C3168323263302E352C302C312D302E35
          2C312D3156334332382C322E352C32372E352C322C32372C327A204D32362C32
          38483656346832305632387A222F3E0D0A3C6720636C6173733D22737430223E
          0D0A09093C7061746820636C6173733D22426C61636B2220643D224D32342C32
          364838762D326831365632367A204D32342C3230483876326831365632307A22
          2F3E0D0A093C2F673E0D0A3C7061746820636C6173733D22426C75652220643D
          224D32322C3138682D336C2D302E392D322E37682D342E334C31332C3138682D
          336C342E342D313268332E324C32322C31387A204D31372E352C31332E336C2D
          312E332D34632D302E312D302E332D302E322D302E372D302E322D312E31682D
          302E3120202623393B63302C302E342D302E312C302E372D302E322C316C2D31
          2E332C342E314831372E357A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertTextBox.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          796D626F6C2220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F
          323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777
          772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D22
          307078222076696577426F783D2230203020333220333222207374796C653D22
          656E61626C652D6261636B67726F756E643A6E6577203020302033322033323B
          2220786D6C3A73706163653D227072657365727665223E262331333B26233130
          3B3C7374796C6520747970653D22746578742F637373223E2E426C75657B6669
          6C6C3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C6173
          733D22426C75652220643D224D32382C313463302D362E362D352E342D31322D
          31322D313243392E342C322C342C372E342C342C313463302C322E392C322E33
          2C362E372C342E382C31304834763468382E32483134762D34762D302E31632D
          322E342D322E362D362D372D362D392E3920202623393B63302D342E342C332E
          362D382C382D3863342E342C302C382C332E362C382C3863302C332D332E362C
          372E342D362C392E39563234763468312E38483238762D34682D342E38433235
          2E372C32302E372C32382C31362E392C32382C31347A222F3E0D0A3C2F737667
          3E0D0A}
        FileName = 'SVG Images\RichEdit\Symbol.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
          6167654D617267696E734D6F6465726174652220786D6C6E733D22687474703A
          2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C69
          6E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B
          2220783D223070782220793D22307078222076696577426F783D223020302033
          3220333222207374796C653D22656E61626C652D6261636B67726F756E643A6E
          6577203020302033322033323B2220786D6C3A73706163653D22707265736572
          7665223E262331333B262331303B3C7374796C6520747970653D22746578742F
          6373732220786D6C3A73706163653D227072657365727665223E2E426C75657B
          66696C6C3A233131373744373B7D262331333B262331303B2623393B2E426C61
          636B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C70617468
          20636C6173733D22426C61636B2220643D224D32372C32483543342E342C322C
          342C322E342C342C3376323663302C302E362C302E342C312C312C3168323263
          302E362C302C312D302E342C312D3156334332382C322E342C32372E362C322C
          32372C327A204D32362C3238483656346832305632387A222F3E0D0A3C706174
          6820636C6173733D22426C75652220643D224D32362C31305638682D34563468
          2D327634682D385634682D327634483676326834763132483676326834763468
          32762D34683876346832762D346834762D32682D345631304832367A204D3230
          2C3232682D3856313068385632327A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Pages\PageMargins.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
          6167654D617267696E734D6F6465726174652220786D6C6E733D22687474703A
          2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C69
          6E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B
          2220783D223070782220793D22307078222076696577426F783D223020302033
          3220333222207374796C653D22656E61626C652D6261636B67726F756E643A6E
          6577203020302033322033323B2220786D6C3A73706163653D22707265736572
          7665223E262331333B262331303B3C7374796C6520747970653D22746578742F
          6373732220786D6C3A73706163653D227072657365727665223E2E426C75657B
          66696C6C3A233131373744373B7D262331333B262331303B2623393B2E426C61
          636B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C70617468
          20636C6173733D22426C61636B2220643D224D32372C32483543342E342C322C
          342C322E342C342C3376323663302C302E362C302E342C312C312C3168323263
          302E362C302C312D302E342C312D3156334332382C322E342C32372E362C322C
          32372C327A204D32362C3238483656346832305632387A222F3E0D0A3C706174
          6820636C6173733D22426C75652220643D224D32362C31305638682D34563468
          2D327634682D385634682D327634483676326834763132483676326834763468
          32762D34683876346832762D346834762D32682D345631304832367A204D3230
          2C3232682D3856313068385632327A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Pages\PageMargins.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224F
          7269656E746174696F6E2220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078222076696577426F783D2230203020333220333222207374
          796C653D22656E61626C652D6261636B67726F756E643A6E6577203020302033
          322033323B2220786D6C3A73706163653D227072657365727665223E26233133
          3B262331303B3C7374796C6520747970653D22746578742F637373223E2E426C
          61636B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C706174
          6820636C6173733D22426C61636B2220643D224D32332C3132682D3356376C2D
          372D37483143302E342C302C302C302E342C302C3176323263302C302E362C30
          2E342C312C312C316835763763302C302E362C302E342C312C312C3168323263
          302E362C302C312D302E342C312D315631394C32332C31327A20202623393B20
          4D322C32325632683130763563302C302E362C302E342C312C312C3168357634
          4837632D302E362C302D312C302E342D312C31763948327A204D32382C333048
          38762D36762D32762D3868313068326832763563302C302E362C302E342C312C
          312C3168355633307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Pages\PageOrientation.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
          6F7274726169745F315F2220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078222076696577426F783D2230203020333220333222207374
          796C653D22656E61626C652D6261636B67726F756E643A6E6577203020302033
          322033323B2220786D6C3A73706163653D227072657365727665223E26233133
          3B262331303B3C7374796C6520747970653D22746578742F6373732220786D6C
          3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A2337
          32373237323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A
          233131373744373B7D3C2F7374796C653E0D0A3C706174682069643D22506F72
          74726169742220636C6173733D22426C75652220643D224D31302C3138683130
          76324831305631387A204D31302C3136683130762D324831305631367A204D31
          302C3132683130762D324831305631327A222F3E0D0A3C7061746820636C6173
          733D22426C61636B2220643D224D32352C32483543342E342C322C342C322E34
          2C342C3376323463302C302E362C302E342C312C312C3168323063302E362C30
          2C312D302E342C312D3156334332362C322E342C32352E362C322C32352C327A
          204D32342C3236483656346831385632367A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Pages\PageOrientationPortrait.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          616E6473636170652220786D6C6E733D22687474703A2F2F7777772E77332E6F
          72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
          2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
          793D22307078222076696577426F783D2230203020333220333222207374796C
          653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
          33323B2220786D6C3A73706163653D227072657365727665223E262331333B26
          2331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A73
          706163653D227072657365727665223E2E426C61636B7B66696C6C3A23373237
          3237323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A2331
          31373744373B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22426C
          75652220643D224D32322C31384838762D326831345631387A204D32322C3132
          483876326831345631327A222F3E0D0A3C7061746820636C6173733D22426C61
          636B2220643D224D32372C34483343322E342C342C322C342E342C322C357632
          3063302C302E362C302E342C312C312C3168323463302E362C302C312D302E34
          2C312D3156354332382C342E342C32372E362C342C32372C347A204D32362C32
          34483456366832325632347A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Pages\PageOrientationLandscape.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672069643D224C617965725F342220646174612D6E
          616D653D224C6179657220342220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F737667222076696577426F783D22302030203332
          203332223E0D0A093C646566733E0D0A09093C7374796C653E2E426C61636B7B
          66696C6C3A233732373237323B7D2E426C75657B66696C6C3A23313137376437
          3B7D3C2F7374796C653E0D0A093C2F646566733E0D0A093C7061746820636C61
          73733D22426C61636B2220643D224D32362C34563238483656344832366D312D
          32483541312C312C302C302C302C342C3356323961312C312C302C302C302C31
          2C3148323761312C312C302C302C302C312D31563361312C312C302C302C302D
          312D315A222F3E0D0A093C7265637420636C6173733D22426C75652220783D22
          31302220793D2234222077696474683D223222206865696768743D223234222F
          3E0D0A093C7265637420636C6173733D22426C75652220783D22362220793D22
          38222077696474683D22323022206865696768743D2232222F3E0D0A3C2F7376
          673E0D0A}
        FileName = 'SVG Images\Pages\PaperSize.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672069643D224C617965725F342220646174612D6E
          616D653D224C6179657220342220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F737667222076696577426F783D22302030203332
          203332223E0D0A093C646566733E0D0A09093C7374796C653E2E426C61636B7B
          66696C6C3A233732373237323B7D2E426C75657B66696C6C3A23313137376437
          3B7D3C2F7374796C653E0D0A093C2F646566733E0D0A093C7061746820636C61
          73733D22426C61636B2220643D224D32362C34563238483656344832366D312D
          32483541312C312C302C302C302C342C3356323961312C312C302C302C302C31
          2C3148323761312C312C302C302C302C312D31563361312C312C302C302C302D
          312D315A222F3E0D0A093C7265637420636C6173733D22426C75652220783D22
          31302220793D2234222077696474683D223222206865696768743D223234222F
          3E0D0A093C7265637420636C6173733D22426C75652220783D22362220793D22
          38222077696474683D22323022206865696768743D2232222F3E0D0A3C2F7376
          673E0D0A}
        FileName = 'SVG Images\Pages\PaperSize.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2243
          6F6C756D6E7354776F2220786D6C6E733D22687474703A2F2F7777772E77332E
          6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
          2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
          20793D22307078222076696577426F783D223020302033322033322220737479
          6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
          2033323B2220786D6C3A73706163653D227072657365727665223E262331333B
          262331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A
          73706163653D227072657365727665223E2E426C75657B66696C6C3A23313137
          3744373B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A23
          3732373237323B7D3C2F7374796C653E0D0A3C7061746820636C6173733D2242
          6C61636B2220643D224D32372C30483343322E342C302C322C302E342C322C31
          76323863302C302E362C302E342C312C312C3168323463302E362C302C312D30
          2E342C312D3156314332382C302E342C32372E362C302C32372C307A204D3236
          2C3238483456326832325632387A222F3E0D0A3C7061746820636C6173733D22
          426C75652220643D224D31342C3848385636683656387A204D32322C36682D36
          7632683656367A204D31342C31304838763268365631307A204D32322C313068
          2D36763268365631307A204D31342C31344838763268365631347A204D32322C
          3134682D36763268365631347A20202623393B204D31342C3138483876326836
          5631387A204D32322C3138682D36763268365631387A204D31342C3232483876
          3268365632327A204D32322C3232682D36763268365632327A222F3E0D0A3C2F
          7376673E0D0A}
        FileName = 'SVG Images\RichEdit\ColumnsTwo.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2243
          6F6C756D6E734F6E652220786D6C6E733D22687474703A2F2F7777772E77332E
          6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
          2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
          20793D22307078222076696577426F783D223020302033322033322220737479
          6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
          2033323B2220786D6C3A73706163653D227072657365727665223E262331333B
          262331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A
          73706163653D227072657365727665223E2E426C75657B66696C6C3A23313137
          3744373B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A23
          3732373237323B7D3C2F7374796C653E0D0A3C7061746820636C6173733D2242
          6C61636B2220643D224D32372C30483343322E342C302C322C302E342C322C31
          76323863302C302E362C302E342C312C312C3168323463302E362C302C312D30
          2E342C312D3156314332382C302E342C32372E362C302C32372C307A204D3236
          2C3238483456326832325632387A222F3E0D0A3C7061746820636C6173733D22
          426C75652220643D224D32322C384838563668313456387A204D32322C313048
          3876326831345631307A204D32322C3134483876326831345631347A204D3232
          2C3138483876326831345631387A204D32322C3232483876326831345632327A
          222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\ColumnsOne.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2243
          6F6C756D6E7354776F2220786D6C6E733D22687474703A2F2F7777772E77332E
          6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
          2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
          20793D22307078222076696577426F783D223020302033322033322220737479
          6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
          2033323B2220786D6C3A73706163653D227072657365727665223E262331333B
          262331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A
          73706163653D227072657365727665223E2E426C75657B66696C6C3A23313137
          3744373B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A23
          3732373237323B7D3C2F7374796C653E0D0A3C7061746820636C6173733D2242
          6C61636B2220643D224D32372C30483343322E342C302C322C302E342C322C31
          76323863302C302E362C302E342C312C312C3168323463302E362C302C312D30
          2E342C312D3156314332382C302E342C32372E362C302C32372C307A204D3236
          2C3238483456326832325632387A222F3E0D0A3C7061746820636C6173733D22
          426C75652220643D224D31342C3848385636683656387A204D32322C36682D36
          7632683656367A204D31342C31304838763268365631307A204D32322C313068
          2D36763268365631307A204D31342C31344838763268365631347A204D32322C
          3134682D36763268365631347A20202623393B204D31342C3138483876326836
          5631387A204D32322C3138682D36763268365631387A204D31342C3232483876
          3268365632327A204D32322C3232682D36763268365632327A222F3E0D0A3C2F
          7376673E0D0A}
        FileName = 'SVG Images\RichEdit\ColumnsTwo.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2243
          6F6C756D6E7354687265652220786D6C6E733D22687474703A2F2F7777772E77
          332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474
          703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070
          782220793D22307078222076696577426F783D22302030203332203332222073
          74796C653D22656E61626C652D6261636B67726F756E643A6E65772030203020
          33322033323B2220786D6C3A73706163653D227072657365727665223E262331
          333B262331303B3C7374796C6520747970653D22746578742F6373732220786D
          6C3A73706163653D227072657365727665223E2E426C75657B66696C6C3A2331
          31373744373B7D262331333B262331303B2623393B2E426C61636B7B66696C6C
          3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820636C6173733D
          22426C61636B2220643D224D32392C30483343322E342C302C322C302E342C32
          2C3176323863302C302E362C302E342C312C312C3168323663302E362C302C31
          2D302E342C312D3156314333302C302E342C32392E362C302C32392C307A204D
          32382C3238483456326832345632387A222F3E0D0A3C7061746820636C617373
          3D22426C75652220643D224D31322C3848385636683456387A204D31382C3668
          2D347632683456367A204D31322C31304838763268345631307A204D31382C31
          30682D34763268345631307A204D31322C31344838763268345631347A204D31
          382C3134682D34763268345631347A20202623393B204D31322C313848387632
          68345631387A204D31382C3138682D34763268345631387A204D31322C323248
          38763268345632327A204D31382C3232682D34763268345632327A204D32342C
          36682D347632683456367A204D32342C3130682D34763268345631307A204D32
          342C3134682D34763268345631347A20202623393B204D32342C3138682D3476
          3268345631387A204D32342C3232682D34763268345632327A222F3E0D0A3C2F
          7376673E0D0A}
        FileName = 'SVG Images\RichEdit\ColumnsThree.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2243
          6F6C756D6E732220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F637373223E2E426C61636B7B
          66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820636C
          6173733D22426C61636B2220643D224D31342C364834563468313056367A204D
          32362C34483136763268313056347A204D31342C384834763268313056387A20
          4D32362C38483136763268313056387A204D31342C3132483476326831305631
          327A204D32362C313248313676326831305631327A20202623393B204D31342C
          3136483476326831305631367A204D32362C313648313676326831305631367A
          204D31342C3230483476326831305632307A204D32362C323048313676326831
          305632307A204D31342C3234483476326831305632347A204D32362C32344831
          3676326831305632347A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\Columns.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
          616765427265616B2220786D6C6E733D22687474703A2F2F7777772E77332E6F
          72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
          2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
          793D22307078222076696577426F783D2230203020333220333222207374796C
          653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
          33323B2220786D6C3A73706163653D227072657365727665223E262331333B26
          2331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A73
          706163653D227072657365727665223E2E426C61636B7B66696C6C3A23373237
          3237323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A2331
          31373744373B7D3C2F7374796C653E0D0A3C706F6C796C696E6520636C617373
          3D22426C75652220706F696E74733D22302C323020362C313620302C31322022
          2F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D382C3330
          56313963302D302E362C302E342D312C312D316831346C372C377635682D3276
          2D34682D35632D302E362C302D312D302E342D312D31762D3548313076313048
          387A204D32382C327631304831305632483876313120202623393B63302C302E
          362C302E342C312C312C3168323063302E362C302C312D302E342C312D315632
          4832387A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Pages\InsertPageBreak.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E73657274436F6C756D6E427265616B2220786D6C6E733D22687474703A2F2F
          7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B
          3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220
          783D223070782220793D22307078222076696577426F783D2230203020333220
          333222207374796C653D22656E61626C652D6261636B67726F756E643A6E6577
          203020302033322033323B2220786D6C3A73706163653D227072657365727665
          223E262331333B262331303B3C7374796C6520747970653D22746578742F6373
          732220786D6C3A73706163653D227072657365727665223E2E5265647B66696C
          6C3A234431314331433B7D262331333B262331303B2623393B2E426C75657B66
          696C6C3A233131373744373B7D262331333B262331303B2623393B2E426C6163
          6B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820
          636C6173733D22426C61636B2220643D224D32392C30483543342E342C302C34
          2C302E342C342C317631322E366C322C312E3356326832327632364836762D32
          2E396C2D322C312E3356323963302C302E362C302E342C312C312C3168323463
          302E362C302C312D302E342C312D31563120202623393B4333302C302E342C32
          392E362C302C32392C307A222F3E0D0A3C7061746820636C6173733D22426C75
          652220643D224D31362C38682D365636683656387A204D31362C3130682D3676
          3268365631307A204D31362C3134682D36763268365631347A204D342C32346C
          362D346C2D362D345632347A222F3E0D0A3C7061746820636C6173733D225265
          642220643D224D32342C36682D367632683656367A204D32342C3130682D3676
          3268365631307A204D32342C3134682D36763268365631347A204D32342C3138
          682D36763268365631387A204D32342C3232682D36763268365632327A222F3E
          0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertColumnBreak.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E7365727453656374696F6E427265616B4E657874506167652220786D6C6E73
          3D22687474703A2F2F7777772E77332E6F72672F323030302F7376672220786D
          6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939
          392F786C696E6B2220783D223070782220793D22307078222076696577426F78
          3D2230203020333220333222207374796C653D22656E61626C652D6261636B67
          726F756E643A6E6577203020302033322033323B2220786D6C3A73706163653D
          227072657365727665223E262331333B262331303B3C7374796C652074797065
          3D22746578742F6373732220786D6C3A73706163653D22707265736572766522
          3E2E5265647B66696C6C3A234431314331433B7D262331333B262331303B2623
          393B2E426C75657B66696C6C3A233131373744373B7D262331333B262331303B
          2623393B2E426C61636B7B66696C6C3A233732373237323B7D3C2F7374796C65
          3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32382C3276
          31304831305632483876313163302C302E362C302E342C312C312C3168323063
          302E362C302C312D302E342C312D3156324832387A204D32382C333056323048
          3130763130483856313963302D302E362C302E342D312C312D31683230202026
          23393B63302E362C302C312C302E342C312C317631314832387A222F3E0D0A3C
          7061746820636C6173733D22426C75652220643D224D302C31326C362C346C2D
          362C34204D32342C36483134763268313056367A204D32342C34483134563268
          313056347A222F3E0D0A3C7061746820636C6173733D225265642220643D224D
          32342C3330483134762D326831305633307A204D32342C323448313476326831
          305632347A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertSectionBreakNextPage.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E7365727453656374696F6E427265616B4576656E506167652220786D6C6E73
          3D22687474703A2F2F7777772E77332E6F72672F323030302F7376672220786D
          6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939
          392F786C696E6B2220783D223070782220793D22307078222076696577426F78
          3D2230203020333220333222207374796C653D22656E61626C652D6261636B67
          726F756E643A6E6577203020302033322033323B2220786D6C3A73706163653D
          227072657365727665223E262331333B262331303B3C7374796C652074797065
          3D22746578742F6373732220786D6C3A73706163653D22707265736572766522
          3E2E5265647B66696C6C3A234431314331433B7D262331333B262331303B2623
          393B2E426C61636B7B66696C6C3A233732373237323B7D262331333B26233130
          3B2623393B2E426C75657B66696C6C3A233131373744373B7D3C2F7374796C65
          3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32382C3276
          31304831305632483876313163302C302E362C302E342C312C312C3168323063
          302E362C302C312D302E342C312D3156324832387A204D32382C333056323048
          3130763130483856313963302D302E362C302E342D312C312D31683230202026
          23393B63302E362C302C312C302E342C312C317631314832387A222F3E0D0A3C
          7061746820636C6173733D22426C75652220643D224D302C31326C362C346C2D
          362C34204D32322C313056382E34682D332E344331382E372C382E322C31382E
          392C382E312C31392C3863302E322D302E322C302E352D302E342C302E372D30
          2E3563302E332D302E322C302E352D302E332C302E382D302E3520202623393B
          63302E332D302E322C302E352D302E342C302E372D302E3663302E322D302E32
          2C302E342D302E352C302E352D302E3863302E312D302E332C302E322D302E36
          2C302E322D3163302D302E342D302E312D302E372D302E322D312E31632D302E
          312D302E332D302E342D302E362D302E362D302E3820202623393B632D302E33
          2D302E322D302E352D302E342D302E392D302E35632D302E332D302E312D302E
          372D302E322D312D302E32632D302E352C302D302E392C302E312D312E332C30
          2E32632D302E342C302E322D302E372C302E342D302E392C302E37632D302E32
          2C302E332D302E342C302E362D302E352C3120202623393B632D302E312C302E
          342D302E322C302E382D302E322C312E336C302C302E3168312E3856352E3263
          302D302E322C302D302E342C302E312D302E3663302D302E322C302E312D302E
          342C302E322D302E3563302E312D302E312C302E322D302E332C302E332D302E
          3420202623393B63302E312D302E312C302E332D302E312C302E352D302E3163
          302E332C302C302E352C302E312C302E372C302E3363302E322C302E322C302E
          332C302E342C302E332C302E3863302C302E322C302C302E342D302E312C302E
          35632D302E312C302E322D302E322C302E332D302E342C302E3520202623393B
          632D302E312C302E312D302E332C302E332D302E352C302E34632D302E322C30
          2E312D302E342C302E322D302E352C302E344331382E332C362E362C31382C36
          2E382C31372E372C37632D302E332C302E322D302E362C302E352D302E382C30
          2E37632D302E322C302E332D302E342C302E362D302E352C302E392020262339
          3B632D302E312C302E332D302E322C302E372D302E322C312E32563130483232
          7A222F3E0D0A3C7061746820636C6173733D225265642220643D224D31382C33
          30762D32682D33762D312E376C332E342D342E334832306C302C342E33683156
          3238682D316C302C324831387A204D31382C32362E33762D312E356C2D312E33
          2C312E354831387A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertSectionBreakEvenPage.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E7365727453656374696F6E427265616B4F6464506167652220786D6C6E733D
          22687474703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C
          6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F31393939
          2F786C696E6B2220783D223070782220793D22307078222076696577426F783D
          2230203020333220333222207374796C653D22656E61626C652D6261636B6772
          6F756E643A6E6577203020302033322033323B2220786D6C3A73706163653D22
          7072657365727665223E262331333B262331303B3C7374796C6520747970653D
          22746578742F6373732220786D6C3A73706163653D227072657365727665223E
          2E5265647B66696C6C3A234431314331433B7D262331333B262331303B262339
          3B2E426C61636B7B66696C6C3A233732373237323B7D262331333B262331303B
          2623393B2E426C75657B66696C6C3A233131373744373B7D3C2F7374796C653E
          0D0A3C7061746820636C6173733D22426C61636B2220643D224D32382C327631
          304831305632483876313163302C302E362C302E342C312C312C316832306330
          2E362C302C312D302E342C312D3156324832387A204D32382C33305632304831
          30763130483856313963302D302E362C302E342D312C312D3168323020202623
          393B63302E362C302C312C302E342C312C317631314832387A222F3E0D0A3C70
          61746820636C6173733D225265642220643D224D32302C32392E3863302E332D
          302E312C302E372D302E332C302E392D302E3563302E332D302E322C302E352D
          302E352C302E362D302E3863302E322D302E332C302E322D302E372C302E322D
          312E3163302D302E352D302E312D302E392D302E342D312E3220202623393B63
          2D302E322D302E322D302E342D302E342D302E372D302E3563302E322D302E31
          2C302E342D302E332C302E352D302E3563302E322D302E332C302E332D302E36
          2C302E332D3163302D302E342D302E312D302E372D302E322D31632D302E322D
          302E332D302E342D302E352D302E362D302E3720202623393B632D302E322D30
          2E322D302E352D302E332D302E382D302E344331392E352C32322C31392E322C
          32322C31382E392C3232632D302E342C302D302E382C302E312D312E312C302E
          32632D302E332C302E312D302E362C302E332D302E392C302E36632D302E322C
          302E322D302E342C302E352D302E362C302E3920202623393B632D302E312C30
          2E332D302E322C302E372D302E322C312E316C302C302E3168312E376C302D30
          2E3163302D302E332C302E312D302E362C302E332D302E3963302E322D302E32
          2C302E342D302E332C302E382D302E3363302E322C302C302E352C302E312C30
          2E362C302E3220202623393B63302E322C302E312C302E332C302E332C302E33
          2C302E3663302C302E322C302C302E332D302E312C302E34632D302E312C302E
          312D302E322C302E322D302E332C302E33632D302E312C302E312D302E332C30
          2E312D302E352C302E31632D302E312C302D302E322C302D302E332C30202026
          23393B632D302E312C302D302E342C302D302E352C306C2D302E322C3076312E
          3468302E3163302E322C302C302E362C302C302E382C3063302E322C302C302E
          342C302C302E352C302E3163302E312C302E312C302E332C302E312C302E342C
          302E3363302E312C302E312C302E312C302E332C302E312C302E362020262339
          3B63302C302E332D302E312C302E362D302E332C302E37632D302E322C302E32
          2D302E352C302E332D302E382C302E33632D302E322C302D302E342C302D302E
          352D302E31632D302E312D302E312D302E332D302E322D302E342D302E33632D
          302E312D302E312D302E322D302E332D302E322D302E3420202623393B632D30
          2E312D302E322D302E312D302E332D302E312D302E356C302D302E314831366C
          302C302E3163302C302E342C302E312C302E392C302E322C312E3263302E312C
          302E342C302E332C302E372C302E362C302E3963302E332C302E322C302E362C
          302E342C302E392C302E3620202623393B63302E342C302E312C302E382C302E
          322C312E322C302E324331392E332C33302C31392E362C32392E392C32302C32
          392E387A222F3E0D0A3C7061746820636C6173733D22426C75652220643D224D
          302C31326C362C346C2D362C34204D31382E342C326C302C302E3163302C302E
          332D302E312C302E352D302E332C302E37632D302E312C302E322D302E332C30
          2E342D302E352C302E35632D302E322C302E312D302E342C302E322D302E372C
          302E3320202623393B632D302E322C302D302E352C302E312D302E372C302E31
          6C2D302E322C3076312E366C322C30563130683256324831382E347A222F3E0D
          0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertSectionBreakOddPage.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          696E654E756D626572696E672220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D226874
          74703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230
          70782220793D22307078222076696577426F783D223020302033322033322220
          7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
          2033322033323B2220786D6C3A73706163653D227072657365727665223E2623
          31333B262331303B3C7374796C6520747970653D22746578742F637373222078
          6D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E426C75657B66696C
          6C3A233131373744373B7D262331333B262331303B2623393B2E5265647B6669
          6C6C3A234431314331433B7D3C2F7374796C653E0D0A3C7061746820636C6173
          733D22426C61636B2220643D224D33312C32483133632D302E352C302D312C30
          2E352D312C3176323663302C302E352C302E352C312C312C3168313863302E35
          2C302C312D302E352C312D3156334333322C322E352C33312E352C322C33312C
          327A204D33302C323848313456346831365632387A222F3E0D0A3C7061746820
          636C6173733D22426C75652220643D224D32362C3132682D38762D3268385631
          327A204D32362C3232682D38762D3268385632327A222F3E0D0A3C7061746820
          636C6173733D225265642220643D224D342C367638483256392E336C2D322C30
          56372E376C302E322C3063302E322C302C302E352C302C302E372D302E316330
          2E332C302C302E352D302E312C302E372D302E3363302E322D302E312C302E34
          2D302E332C302E352D302E3520202623393B63302E312D302E322C302E322D30
          2E342C302E332D302E376C302D302E3148347A204D362C3234762D312E364832
          2E3643322E372C32322E322C322E392C32322E312C332C323263302E322D302E
          322C302E352D302E342C302E372D302E3563302E332D302E322C302E352D302E
          332C302E382D302E3520202623393B63302E332D302E322C302E352D302E342C
          302E372D302E3663302E322D302E322C302E342D302E352C302E352D302E3863
          302E312D302E332C302E322D302E362C302E322D3163302D302E342D302E312D
          302E372D302E322D312E31632D302E312D302E332D302E342D302E362D302E36
          2D302E3820202623393B632D302E332D302E322D302E352D302E342D302E392D
          302E35632D302E332D302E312D302E372D302E322D312D302E32632D302E352C
          302D302E392C302E312D312E332C302E32632D302E342C302E322D302E372C30
          2E342D302E392C302E37632D302E322C302E332D302E342C302E362D302E352C
          3120202623393B632D302E312C302E342D302E322C302E382D302E322C312E33
          6C302C302E3168312E38762D302E3163302D302E322C302D302E342C302E312D
          302E3663302D302E322C302E312D302E342C302E322D302E3563302E312D302E
          312C302E322D302E332C302E332D302E3420202623393B63302E312D302E312C
          302E332D302E312C302E352D302E3163302E332C302C302E352C302E312C302E
          372C302E3363302E322C302E322C302E332C302E342C302E332C302E3863302C
          302E322C302C302E342D302E312C302E35632D302E312C302E322D302E322C30
          2E332D302E342C302E3520202623393B632D302E312C302E312D302E332C302E
          332D302E352C302E34632D302E322C302E312D302E342C302E322D302E352C30
          2E3443322E332C32302E362C322C32302E382C312E372C3231632D302E332C30
          2E322D302E362C302E352D302E382C302E37632D302E322C302E332D302E342C
          302E362D302E352C302E3920202623393B632D302E312C302E332D302E322C30
          2E372D302E322C312E3256323448367A204D31302C3130483876326832563130
          7A204D31302C32304838763268325632307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\LineNumbering.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
          696C6C5F4261636B67726F756E642220786D6C6E733D22687474703A2F2F7777
          772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
          687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
          223070782220793D22307078222076696577426F783D22302030203332203332
          22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
          20302033322033323B2220786D6C3A73706163653D227072657365727665223E
          262331333B262331303B3C7374796C6520747970653D22746578742F63737322
          20786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C
          6C3A233732373237323B7D262331333B262331303B2623393B2E426C75657B66
          696C6C3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C61
          73733D22426C61636B2220643D224D31392C30483743362E342C302C362C302E
          342C362C3176352E366C322D325632683130763563302C302E362C302E342C31
          2C312C3168357631344838762D312E31632D302E372D302E312D312E342D302E
          352D312E392D314C362C31392E3856323320202623393B63302C302E362C302E
          342C312C312C3168313863302E362C302C312D302E342C312D3156374C31392C
          307A222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D31
          302E382C31392E32632D312E312C312E312D322E392C312E312D342C306C2D34
          2D34632D312E312D312E312D312E312D322E392C302D344C382C366C382C384C
          31302E382C31392E327A222F3E0D0A3C7061746820636C6173733D22426C7565
          2220643D224D31342C313063322E322C302C342C332E362C342C3863302C312E
          312C302E392C322C322C3263312E312C302C322D302E392C322D324332322C31
          332E362C31382E342C31302C31342C31307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Format\FillBackground.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E736572745461626C654F66436F6E74656E74732220786D6C6E733D22687474
          703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A78
          6C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C69
          6E6B2220783D223070782220793D22307078222076696577426F783D22302030
          20333220333222207374796C653D22656E61626C652D6261636B67726F756E64
          3A6E6577203020302033322033323B2220786D6C3A73706163653D2270726573
          65727665223E262331333B262331303B3C7374796C6520747970653D22746578
          742F6373732220786D6C3A73706163653D227072657365727665223E2E426C61
          636B7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E
          426C75657B66696C6C3A233131373744373B7D262331333B262331303B262339
          3B2E7374307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C6720
          636C6173733D22737430223E0D0A09093C7061746820636C6173733D22426C61
          636B2220643D224D32302C38682D325636683256387A204D32302C3130682D32
          763268325631307A204D32302C3138682D32763268325631387A204D32302C32
          32682D32763268325632327A204D32302C3134682D32763268325631347A204D
          31362C38682D325636683256387A20202623393B2623393B204D31362C313068
          2D32763268325631307A204D31362C3138682D32763268325631387A204D3136
          2C3232682D32763268325632327A204D31362C3134682D32763268325631347A
          222F3E0D0A093C2F673E0D0A3C7061746820636C6173733D22426C7565222064
          3D224D32342C38682D325636683256387A204D32342C3130682D327632683256
          31307A204D32342C3134682D32763268325631347A204D32342C3138682D3276
          3268325631387A204D32342C3232682D32763268325632327A222F3E0D0A3C70
          61746820636C6173733D22426C61636B2220643D224D32372C30483343322E34
          2C302C322C302E342C322C3176323863302C302E362C302E342C312C312C3168
          323463302E362C302C312D302E342C312D3156314332382C302E342C32372E36
          2C302C32372C307A204D32362C3238483456326832325632387A20202623393B
          204D31322C3848365636683656387A204D31322C31304836763268365631307A
          204D31322C31344836763268365631347A204D31322C31384836763268365631
          387A204D31322C32324836763268365632327A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertTableOfContents.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2255
          70646174655461626C654F66436F6E74656E74732220786D6C6E733D22687474
          703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A78
          6C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C69
          6E6B2220783D223070782220793D22307078222076696577426F783D22302030
          20333220333222207374796C653D22656E61626C652D6261636B67726F756E64
          3A6E6577203020302033322033323B2220786D6C3A73706163653D2270726573
          65727665223E262331333B262331303B3C7374796C6520747970653D22746578
          742F6373732220786D6C3A73706163653D227072657365727665223E2E426C61
          636B7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E
          426C75657B66696C6C3A233131373744373B7D262331333B262331303B262339
          3B2E477265656E7B66696C6C3A233033394332333B7D262331333B262331303B
          2623393B2E7374307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A
          3C6720636C6173733D22737430223E0D0A09093C7061746820636C6173733D22
          426C61636B2220643D224D32302C38682D325636683256387A204D32302C3130
          682D32763268325631307A204D32302C3134682D32763268325631347A204D31
          362C38682D325636683256387A204D31362C3130682D32763268325631307A20
          4D31362C3138682D32763268325631387A20202623393B2623393B204D31362C
          3232682D32763268325632327A204D31362C3134682D32763268325631347A22
          2F3E0D0A093C2F673E0D0A3C7061746820636C6173733D22426C75652220643D
          224D32342C38682D325636683256387A204D32342C3130682D32763268325631
          307A204D32342C3134682D32763268325631347A222F3E0D0A3C706174682063
          6C6173733D22426C61636B2220643D224D31322C3848365636683656387A204D
          31322C31384836763268365631387A204D31362C323848345632683232763134
          2E3163302E372C302E312C312E342C302E322C322C302E35563163302D302E36
          2D302E342D312D312D31483320202623393B43322E342C302C322C302E342C32
          2C3176323863302C302E362C302E342C312C312C316831335632387A204D362C
          32346836762D3248365632347A204D31322C31304836763268365631307A204D
          31322C31344836763268365631347A222F3E0D0A3C7061746820636C6173733D
          22477265656E2220643D224D33322C31387636682D302E31682D324832366C32
          2E352D322E354332372E362C32302E362C32362E342C32302C32352C3230632D
          322E342C302D342E342C312E372D342E392C34682D3263302E352D332E342C33
          2E342D362C362E392D3620202623393B63312E392C302C332E372C302E382C34
          2E392C322E314C33322C31387A204D32352C3330632D312E342C302D322E362D
          302E362D332E352D312E354C32342C3236682D332E39682D3248313876366C32
          2E312D322E3163312E332C312E332C332C322E312C342E392C322E3120202623
          393B63332E352C302C362E342D322E362C362E392D36682D324332392E342C32
          382E332C32372E342C33302C32352C33307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\UpdateTableOfContents.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6464506172616772617068546F5461626C654F66436F6E74656E74732220786D
          6C6E733D22687474703A2F2F7777772E77332E6F72672F323030302F73766722
          20786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F
          313939392F786C696E6B2220783D223070782220793D22307078222076696577
          426F783D2230203020333220333222207374796C653D22656E61626C652D6261
          636B67726F756E643A6E6577203020302033322033323B2220786D6C3A737061
          63653D227072657365727665223E262331333B262331303B3C7374796C652074
          7970653D22746578742F6373732220786D6C3A73706163653D22707265736572
          7665223E2E426C61636B7B66696C6C3A233732373237323B7D262331333B2623
          31303B2623393B2E477265656E7B66696C6C3A233033394332333B7D26233133
          3B262331303B2623393B2E5265647B66696C6C3A234431314331433B7D3C2F73
          74796C653E0D0A3C7061746820636C6173733D225265642220643D224D31362C
          31364836762D326831305631367A204D31362C3138483676326831305631387A
          222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32362C
          3236763363302C302E362D302E342C312D312C314831632D302E362C302D312D
          302E342D312D31563163302D302E362C302E342D312C312D3168323463302E36
          2C302C312C302E342C312C317637682D3256324832763236683232762D324832
          367A20202623393B204D32302C364836763268313456367A204D31362C313048
          3676326831305631307A204D31362C3232483676326831305632327A222F3E0D
          0A3C7061746820636C6173733D22477265656E2220643D224D33312C31304831
          39632D302E362C302D312C302E342D312C3176313263302C302E362C302E342C
          312C312C3168313263302E362C302C312D302E342C312D315631314333322C31
          302E342C33312E362C31302C33312C31307A204D33302C3138682D347634682D
          3220202623393B762D34682D34762D326834762D346832763468345631387A22
          2F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\AddParagraphToTableOfContents.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E7365727443617074696F6E2220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D226874
          74703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230
          70782220793D22307078222076696577426F783D223020302033322033322220
          7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
          2033322033323B2220786D6C3A73706163653D227072657365727665223E2623
          31333B262331303B3C7374796C6520747970653D22746578742F637373222078
          6D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E477265656E7B6669
          6C6C3A233033394332333B7D262331333B262331303B2623393B2E426C75657B
          66696C6C3A233131373744373B7D262331333B262331303B2623393B2E737430
          7B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C706F6C79676F6E
          20636C6173733D22477265656E2220706F696E74733D2231302C323320342C31
          3920342C323220302C323220302C323420342C323420342C323720222F3E0D0A
          3C6720636C6173733D22737430223E0D0A09093C7265637420783D2231322220
          793D22382220636C6173733D22426C61636B222077696474683D223134222068
          65696768743D223132222F3E0D0A093C2F673E0D0A3C7061746820636C617373
          3D22426C61636B2220643D224D33312C30483743362E342C302C362C302E342C
          362C317631376C322C312E3356326832327632384838762D332E334C362C3238
          763363302C302E362C302E342C312C312C3168323463302E362C302C312D302E
          342C312D31563120202623393B4333322C302E342C33312E362C302C33312C30
          7A204D32362C3234483132762D326831345632347A222F3E0D0A3C2F7376673E
          0D0A}
        FileName = 'SVG Images\RichEdit\InsertCaption.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
          6963747572652220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E426C61636B7B66696C6C3A233732373237
          323B7D262331333B262331303B2623393B2E477265656E7B66696C6C3A233033
          394332333B7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C
          3A234646423131353B7D262331333B262331303B2623393B2E7374307B6F7061
          636974793A302E353B7D3C2F7374796C653E0D0A3C7061746820636C6173733D
          22426C61636B2220643D224D32392C34483343322E352C342C322C342E352C32
          2C3576323263302C302E352C302E352C312C312C3168323663302E352C302C31
          2D302E352C312D3156354333302C342E352C32392E352C342C32392C347A204D
          32382C3236483456366832345632367A222F3E0D0A3C636972636C6520636C61
          73733D2259656C6C6F77222063783D223231222063793D2231312220723D2233
          222F3E0D0A3C706F6C79676F6E20636C6173733D22477265656E2220706F696E
          74733D2232302C32342031302C313420362C313820362C323420222F3E0D0A3C
          6720636C6173733D22737430223E0D0A09093C706F6C79676F6E20636C617373
          3D22477265656E2220706F696E74733D2232322C32342031382C32302032302C
          31382032362C3234202623393B222F3E0D0A093C2F673E0D0A3C2F7376673E0D
          0A}
        FileName = 'SVG Images\RichEdit\InsertFigureCaption.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          61626C652220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F32
          3030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F777777
          2E77332E6F72672F313939392F786C696E6B2220783D223070782220793D2230
          7078222076696577426F783D2230203020333220333222207374796C653D2265
          6E61626C652D6261636B67726F756E643A6E6577203020302033322033323B22
          20786D6C3A73706163653D227072657365727665223E262331333B262331303B
          3C7374796C6520747970653D22746578742F6373732220786D6C3A7370616365
          3D227072657365727665223E2E426C61636B7B66696C6C3A233732373237323B
          7D262331333B262331303B2623393B2E426C75657B66696C6C3A233131373744
          373B7D262331333B262331303B2623393B2E7374307B6F7061636974793A302E
          353B7D3C2F7374796C653E0D0A3C6720636C6173733D22737430223E0D0A0909
          3C7061746820636C6173733D22426C61636B2220643D224D32322C3132683876
          36682D385631327A204D31322C313276366838762D364831327A204D31302C31
          38762D36483276364831307A204D32322C32366838762D36682D385632367A20
          4D31322C323076366838762D364831327A204D31302C3236762D364832763620
          202623393B2623393B4831307A222F3E0D0A093C2F673E0D0A3C726563742078
          3D22322220793D22342220636C6173733D22426C7565222077696474683D2232
          3822206865696768743D2236222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertTableCaption.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E736572745461626C654F664571756174696F6E732220786D6C6E733D226874
          74703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A
          786C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C
          696E6B2220783D223070782220793D22307078222076696577426F783D223020
          3020333220333222207374796C653D22656E61626C652D6261636B67726F756E
          643A6E6577203020302033322033323B2220786D6C3A73706163653D22707265
          7365727665223E262331333B262331303B3C7374796C6520747970653D227465
          78742F637373223E2E426C61636B7B66696C6C3A233732373237323B7D3C2F73
          74796C653E0D0A3C7061746820636C6173733D22426C61636B2220643D224D31
          372E312C313068322E356C2D302E352C32682D322E356C2D322E352C31302E32
          632D302E332C312E332D302E372C322E342D312E342C332E32632D302E362C30
          2E392D312E332C312E352D322E322C312E3920202623393B43392E382C32372E
          382C382E382C32382C372E372C3238632D312E312C302D312E392D302E322D32
          2E362D302E3643342E342C32362E382C342C32362E322C342C32352E3663302D
          302E352C302E322D312C302E352D312E3363302E342D302E342C302E382D302E
          352C312E332D302E3520202623393B63302E322C302C302E342C302C302E372C
          302E3143362E382C32332E392C372C32342C372E322C32342E3263302E312C30
          2E312C302E342C302E332C302E372C302E3863302E312C302E322C302E332C30
          2E332C302E342C302E3463302E312C302E312C302E332C302E312C302E342C30
          2E3120202623393B63302E362C302C312D302E362C312E322D312E394C31322E
          352C3132682D312E386C302E342D324831336C302E332D312E3363302E332D31
          2E352C312E312D322E362C322E322D332E355331382C342C31392E382C346330
          2E392C302C312E362C302E312C322E312C302E3320202623393B63302E352C30
          2E322C302E392C302E352C312E322C302E3963302E332C302E342C302E342C30
          2E382C302E342C312E3263302C302E332D302E312C302E372D302E332C31632D
          302E322C302E332D302E342C302E352D302E372C302E37632D302E332C302E32
          2D302E362C302E322D312C302E3220202623393B632D302E332C302D302E362D
          302E312D302E392D302E32632D302E332D302E312D302E362D302E342D302E38
          2D302E37632D302E332D302E342D302E352D302E362D302E372D302E37632D30
          2E312D302E312D302E332D302E312D302E352D302E31632D302E332C302D302E
          362C302E322D302E382C302E3520202623393B632D302E322C302E322D302E33
          2C302E372D302E352C312E344C31372E312C31307A204D32312E352C31382E32
          6C312E352C332E3163302E382D312E322C312E342D312E392C312E372D322E32
          63302E342D302E342C302E382D302E372C312E322D302E3973302E382D302E33
          2C312E312D302E3320202623393B63302E342C302C302E372C302E312C312C30
          2E3463302E332C302E322C302E342C302E352C302E342C302E3963302C302E32
          2C302C302E352D302E312C302E36632D302E312C302E322D302E322C302E332D
          302E342C302E35632D302E322C302E312D302E342C302E322D302E352C302E33
          20202623393B632D302E312C302D302E332C302D302E372C302E31632D302E34
          2C302D302E372C302D302E382C302E31632D302E322C302D302E332C302E312D
          302E352C302E33632D302E322C302E322D302E342C302E332D302E362C302E36
          632D302E312C302E312D302E342C302E352D312C312E346C302E352C31202026
          23393B63302E342C302E382C302E372C312E332C312C312E3663302E332C302E
          322C302E352C302E342C302E382C302E3463302E342C302C302E392D302E322C
          312E342D302E376C312E312C312E32632D312E312C312D322E322C312E352D33
          2E342C312E35632D302E352C302D302E392D302E312D312E332D302E32202026
          23393B632D302E342D302E322D302E372D302E342D312D302E37632D302E332D
          302E332D302E362D302E382D302E392D312E346C2D302E352D312E31632D302E
          352C302E382D312C312E352D312E362C322E31632D302E352C302E362D312C30
          2E392D312E342C312E314331382C32372E392C31372E362C32382C31372E322C
          323820202623393B632D302E332C302D302E352D302E312D302E382D302E3263
          2D302E322D302E312D302E332D302E322D302E342D302E35632D302E312D302E
          322D302E322D302E342D302E322D302E3763302D302E332C302E312D302E352C
          302E322D302E3763302E312D302E322C302E332D302E342C302E352D302E3520
          202623393B63302E322D302E312C302E362D302E322C312E312D302E3263302E
          342C302C302E372D302E312C302E392D302E3263302E322D302E312C302E352D
          302E332C302E372D302E3663302E332D302E332C302E372D302E382C312E322D
          312E376C2D302E392D32682D312E346C302E342D312E3820202623393B63302E
          382D302E312C312E352D302E342C322E322D302E384832312E357A222F3E0D0A
          3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertEquationCaption.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E736572745461626C654F6643617074696F6E732220786D6C6E733D22687474
          703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A78
          6C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C69
          6E6B2220783D223070782220793D22307078222076696577426F783D22302030
          20333220333222207374796C653D22656E61626C652D6261636B67726F756E64
          3A6E6577203020302033322033323B2220786D6C3A73706163653D2270726573
          65727665223E262331333B262331303B3C7374796C6520747970653D22746578
          742F6373732220786D6C3A73706163653D227072657365727665223E2E426C61
          636B7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E
          477265656E7B66696C6C3A233033394332333B7D262331333B262331303B2623
          393B2E426C75657B66696C6C3A233131373744373B7D262331333B262331303B
          2623393B2E7374307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A
          3C6720636C6173733D22737430223E0D0A09093C7061746820636C6173733D22
          426C61636B2220643D224D32322C3230682D32763268325632307A204D32322C
          3234682D32763268325632347A204D32322C3136682D32763268325631367A22
          2F3E0D0A093C2F673E0D0A3C7061746820636C6173733D22426C75652220643D
          224D32362C3136682D32763268325631367A204D32362C3230682D3276326832
          5632307A204D32362C3234682D32763268325632347A222F3E0D0A3C70617468
          20636C6173733D22426C61636B2220643D224D31322C3236762D326836763248
          31327A204D31382C3232762D32682D3676324831387A204D33312C3048374336
          2E342C302C362C302E342C362C317631342E396C322C312E3356326832327632
          384838762D352E336C2D322C312E3356333120202623393B63302C302E362C30
          2E342C312C312C3168323463302E362C302C312D302E342C312D315631433332
          2C302E342C33312E362C302C33312C307A204D31382C3136682D367632683656
          31367A222F3E0D0A3C706F6C79676F6E20636C6173733D22477265656E222070
          6F696E74733D2231302C323120342C313720342C323020302C323020302C3232
          20342C323220342C323520222F3E0D0A3C6720636C6173733D22737430223E0D
          0A09093C7265637420783D2231322220793D22362220636C6173733D22426C61
          636B222077696474683D22313422206865696768743D2238222F3E0D0A093C2F
          673E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertTableOfCaptions.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
          6963747572652220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E426C61636B7B66696C6C3A233732373237
          323B7D262331333B262331303B2623393B2E477265656E7B66696C6C3A233033
          394332333B7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C
          3A234646423131353B7D262331333B262331303B2623393B2E7374307B6F7061
          636974793A302E353B7D3C2F7374796C653E0D0A3C7061746820636C6173733D
          22426C61636B2220643D224D32392C34483343322E352C342C322C342E352C32
          2C3576323263302C302E352C302E352C312C312C3168323663302E352C302C31
          2D302E352C312D3156354333302C342E352C32392E352C342C32392C347A204D
          32382C3236483456366832345632367A222F3E0D0A3C636972636C6520636C61
          73733D2259656C6C6F77222063783D223231222063793D2231312220723D2233
          222F3E0D0A3C706F6C79676F6E20636C6173733D22477265656E2220706F696E
          74733D2232302C32342031302C313420362C313820362C323420222F3E0D0A3C
          6720636C6173733D22737430223E0D0A09093C706F6C79676F6E20636C617373
          3D22477265656E2220706F696E74733D2232322C32342031382C32302032302C
          31382032362C3234202623393B222F3E0D0A093C2F673E0D0A3C2F7376673E0D
          0A}
        FileName = 'SVG Images\RichEdit\InsertTableOfFigures.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          61626C652220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F32
          3030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F777777
          2E77332E6F72672F313939392F786C696E6B2220783D223070782220793D2230
          7078222076696577426F783D2230203020333220333222207374796C653D2265
          6E61626C652D6261636B67726F756E643A6E6577203020302033322033323B22
          20786D6C3A73706163653D227072657365727665223E262331333B262331303B
          3C7374796C6520747970653D22746578742F6373732220786D6C3A7370616365
          3D227072657365727665223E2E426C61636B7B66696C6C3A233732373237323B
          7D262331333B262331303B2623393B2E426C75657B66696C6C3A233131373744
          373B7D262331333B262331303B2623393B2E7374307B6F7061636974793A302E
          353B7D3C2F7374796C653E0D0A3C6720636C6173733D22737430223E0D0A0909
          3C7061746820636C6173733D22426C61636B2220643D224D32322C3132683876
          36682D385631327A204D31322C313276366838762D364831327A204D31302C31
          38762D36483276364831307A204D32322C32366838762D36682D385632367A20
          4D31322C323076366838762D364831327A204D31302C3236762D364832763620
          202623393B2623393B4831307A222F3E0D0A093C2F673E0D0A3C726563742078
          3D22322220793D22342220636C6173733D22426C7565222077696474683D2232
          3822206865696768743D2236222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertTableCaption.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E736572745461626C654F664571756174696F6E732220786D6C6E733D226874
          74703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A
          786C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C
          696E6B2220783D223070782220793D22307078222076696577426F783D223020
          3020333220333222207374796C653D22656E61626C652D6261636B67726F756E
          643A6E6577203020302033322033323B2220786D6C3A73706163653D22707265
          7365727665223E262331333B262331303B3C7374796C6520747970653D227465
          78742F637373223E2E426C61636B7B66696C6C3A233732373237323B7D3C2F73
          74796C653E0D0A3C7061746820636C6173733D22426C61636B2220643D224D31
          372E312C313068322E356C2D302E352C32682D322E356C2D322E352C31302E32
          632D302E332C312E332D302E372C322E342D312E342C332E32632D302E362C30
          2E392D312E332C312E352D322E322C312E3920202623393B43392E382C32372E
          382C382E382C32382C372E372C3238632D312E312C302D312E392D302E322D32
          2E362D302E3643342E342C32362E382C342C32362E322C342C32352E3663302D
          302E352C302E322D312C302E352D312E3363302E342D302E342C302E382D302E
          352C312E332D302E3520202623393B63302E322C302C302E342C302C302E372C
          302E3143362E382C32332E392C372C32342C372E322C32342E3263302E312C30
          2E312C302E342C302E332C302E372C302E3863302E312C302E322C302E332C30
          2E332C302E342C302E3463302E312C302E312C302E332C302E312C302E342C30
          2E3120202623393B63302E362C302C312D302E362C312E322D312E394C31322E
          352C3132682D312E386C302E342D324831336C302E332D312E3363302E332D31
          2E352C312E312D322E362C322E322D332E355331382C342C31392E382C346330
          2E392C302C312E362C302E312C322E312C302E3320202623393B63302E352C30
          2E322C302E392C302E352C312E322C302E3963302E332C302E342C302E342C30
          2E382C302E342C312E3263302C302E332D302E312C302E372D302E332C31632D
          302E322C302E332D302E342C302E352D302E372C302E37632D302E332C302E32
          2D302E362C302E322D312C302E3220202623393B632D302E332C302D302E362D
          302E312D302E392D302E32632D302E332D302E312D302E362D302E342D302E38
          2D302E37632D302E332D302E342D302E352D302E362D302E372D302E37632D30
          2E312D302E312D302E332D302E312D302E352D302E31632D302E332C302D302E
          362C302E322D302E382C302E3520202623393B632D302E322C302E322D302E33
          2C302E372D302E352C312E344C31372E312C31307A204D32312E352C31382E32
          6C312E352C332E3163302E382D312E322C312E342D312E392C312E372D322E32
          63302E342D302E342C302E382D302E372C312E322D302E3973302E382D302E33
          2C312E312D302E3320202623393B63302E342C302C302E372C302E312C312C30
          2E3463302E332C302E322C302E342C302E352C302E342C302E3963302C302E32
          2C302C302E352D302E312C302E36632D302E312C302E322D302E322C302E332D
          302E342C302E35632D302E322C302E312D302E342C302E322D302E352C302E33
          20202623393B632D302E312C302D302E332C302D302E372C302E31632D302E34
          2C302D302E372C302D302E382C302E31632D302E322C302D302E332C302E312D
          302E352C302E33632D302E322C302E322D302E342C302E332D302E362C302E36
          632D302E312C302E312D302E342C302E352D312C312E346C302E352C31202026
          23393B63302E342C302E382C302E372C312E332C312C312E3663302E332C302E
          322C302E352C302E342C302E382C302E3463302E342C302C302E392D302E322C
          312E342D302E376C312E312C312E32632D312E312C312D322E322C312E352D33
          2E342C312E35632D302E352C302D302E392D302E312D312E332D302E32202026
          23393B632D302E342D302E322D302E372D302E342D312D302E37632D302E332D
          302E332D302E362D302E382D302E392D312E346C2D302E352D312E31632D302E
          352C302E382D312C312E352D312E362C322E31632D302E352C302E362D312C30
          2E392D312E342C312E314331382C32372E392C31372E362C32382C31372E322C
          323820202623393B632D302E332C302D302E352D302E312D302E382D302E3263
          2D302E322D302E312D302E332D302E322D302E342D302E35632D302E312D302E
          322D302E322D302E342D302E322D302E3763302D302E332C302E312D302E352C
          302E322D302E3763302E312D302E322C302E332D302E342C302E352D302E3520
          202623393B63302E322D302E312C302E362D302E322C312E312D302E3263302E
          342C302C302E372D302E312C302E392D302E3263302E322D302E312C302E352D
          302E332C302E372D302E3663302E332D302E332C302E372D302E382C312E322D
          312E376C2D302E392D32682D312E346C302E342D312E3820202623393B63302E
          382D302E312C312E352D302E342C322E322D302E384832312E357A222F3E0D0A
          3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertTableOfEquations.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2255
          70646174655461626C654F66436F6E74656E74732220786D6C6E733D22687474
          703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A78
          6C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C69
          6E6B2220783D223070782220793D22307078222076696577426F783D22302030
          20333220333222207374796C653D22656E61626C652D6261636B67726F756E64
          3A6E6577203020302033322033323B2220786D6C3A73706163653D2270726573
          65727665223E262331333B262331303B3C7374796C6520747970653D22746578
          742F6373732220786D6C3A73706163653D227072657365727665223E2E426C61
          636B7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E
          426C75657B66696C6C3A233131373744373B7D262331333B262331303B262339
          3B2E477265656E7B66696C6C3A233033394332333B7D262331333B262331303B
          2623393B2E7374307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A
          3C6720636C6173733D22737430223E0D0A09093C7061746820636C6173733D22
          426C61636B2220643D224D32302C38682D325636683256387A204D32302C3130
          682D32763268325631307A204D32302C3134682D32763268325631347A204D31
          362C38682D325636683256387A204D31362C3130682D32763268325631307A20
          4D31362C3138682D32763268325631387A20202623393B2623393B204D31362C
          3232682D32763268325632327A204D31362C3134682D32763268325631347A22
          2F3E0D0A093C2F673E0D0A3C7061746820636C6173733D22426C75652220643D
          224D32342C38682D325636683256387A204D32342C3130682D32763268325631
          307A204D32342C3134682D32763268325631347A222F3E0D0A3C706174682063
          6C6173733D22426C61636B2220643D224D31322C3848365636683656387A204D
          31322C31384836763268365631387A204D31362C323848345632683232763134
          2E3163302E372C302E312C312E342C302E322C322C302E35563163302D302E36
          2D302E342D312D312D31483320202623393B43322E342C302C322C302E342C32
          2C3176323863302C302E362C302E342C312C312C316831335632387A204D362C
          32346836762D3248365632347A204D31322C31304836763268365631307A204D
          31322C31344836763268365631347A222F3E0D0A3C7061746820636C6173733D
          22477265656E2220643D224D33322C31387636682D302E31682D324832366C32
          2E352D322E354332372E362C32302E362C32362E342C32302C32352C3230632D
          322E342C302D342E342C312E372D342E392C34682D3263302E352D332E342C33
          2E342D362C362E392D3620202623393B63312E392C302C332E372C302E382C34
          2E392C322E314C33322C31387A204D32352C3330632D312E342C302D322E362D
          302E362D332E352D312E354C32342C3236682D332E39682D3248313876366C32
          2E312D322E3163312E332C312E332C332C322E312C342E392C322E3120202623
          393B63332E352C302C362E342D322E362C362E392D36682D324332392E342C32
          382E332C32372E342C33302C32352C33307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\UpdateTableOfContents.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E73657274446174614669656C642220786D6C6E733D22687474703A2F2F7777
          772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
          687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
          223070782220793D22307078222076696577426F783D22302030203332203332
          22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
          20302033322033323B2220786D6C3A73706163653D227072657365727665223E
          262331333B262331303B3C7374796C6520747970653D22746578742F63737322
          20786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C
          6C3A233732373237323B7D262331333B262331303B2623393B2E59656C6C6F77
          7B66696C6C3A234646423131353B7D262331333B262331303B2623393B2E4772
          65656E7B66696C6C3A233033394332333B7D3C2F7374796C653E0D0A3C706174
          6820636C6173733D22426C61636B2220643D224D32392C34483131632D302E35
          2C302D312C302E352D312C3176396C322C312E33563668313676323248313276
          2D352E326C2D322C312E3356323963302C302E352C302E352C312C312C316831
          3863302E352C302C312D302E352C312D31563520202623393B4333302C342E35
          2C32392E352C342C32392C347A204D32362C313448313476326831325631347A
          204D31342C3234683132762D324831345632347A222F3E0D0A3C706174682063
          6C6173733D22477265656E2220643D224D382C31382E314836762D3448347635
          63302C302E362C302E342C312C312C31683376336C362D346C2D362D34563138
          2E317A222F3E0D0A3C673E0D0A09093C7061746820636C6173733D2259656C6C
          6F772220643D224D32322C3131563163302D302E352D302E352D312D312D3148
          3143302E352C302C302C302E352C302C3176313063302C302E352C302E352C31
          2C312C316832304332312E352C31322C32322C31312E352C32322C31317A222F
          3E0D0A09093C7265637420783D2231362220793D2231382220636C6173733D22
          59656C6C6F77222077696474683D22313022206865696768743D2232222F3E0D
          0A093C2F673E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertDataField.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          686F77416C6C4669656C64436F6465732220786D6C6E733D22687474703A2F2F
          7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B
          3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220
          783D223070782220793D22307078222076696577426F783D2230203020333220
          333222207374796C653D22656E61626C652D6261636B67726F756E643A6E6577
          203020302033322033323B2220786D6C3A73706163653D227072657365727665
          223E262331333B262331303B3C7374796C6520747970653D22746578742F6373
          732220786D6C3A73706163653D227072657365727665223E2E426C61636B7B66
          696C6C3A233732373237323B7D262331333B262331303B2623393B2E59656C6C
          6F777B66696C6C3A234646423131353B7D3C2F7374796C653E0D0A3C70617468
          20636C6173733D22426C61636B2220643D224D32382C32344831307632683138
          5632347A204D32382C313648313076326831385631367A204D31362C3230682D
          36763268365632307A204D33312C34483743362E352C342C362C342E352C362C
          3576323663302C302E352C302E352C312C312C3168323420202623393B63302E
          352C302C312D302E352C312D3156354333322C342E352C33312E352C342C3331
          2C347A204D33302C3330483856366832325633307A222F3E0D0A3C7061746820
          636C6173733D2259656C6C6F772220643D224D32382C3232483138762D326831
          305632327A204D32342C3133563163302D302E362D302E352D312D312D314831
          43302E342C302C302C302E342C302C3176313263302C302E362C302E342C312C
          312C3168323220202623393B4332332E352C31342C32342C31332E362C32342C
          31337A222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D
          31392C372E3863302C302D302E312C302D302E312C30632D302E312C302D302E
          332C302E312D302E342C302E32632D302E312C302E312D302E322C302E322D30
          2E332C302E344331382C382E362C31382C382E382C31382C392E3176302E3720
          202623393B63302C302E342D302E312C302E372D302E322C31632D302E312C30
          2E332D302E332C302E352D302E342C302E37632D302E322C302E322D302E342C
          302E332D302E362C302E344331362E362C31322C31362E342C31322C31362E33
          2C3132483134762D312E3868312E3263302E322C302C302E332C302C302E342D
          302E3120202623393B63302E312D302E312C302E322D302E322C302E322D302E
          334331352E392C392E362C31362C392E352C31362C392E3463302D302E312C30
          2D302E332C302D302E3456382E3863302D302E342C302E312D302E362C302E32
          2D302E3963302E312D302E322C302E322D302E342C302E342D302E3520202623
          393B73302E332D302E322C302E352D302E334331372E322C372E312C31372E33
          2C372C31372E342C377630632D302E312C302D302E322C302D302E342D302E31
          632D302E322D302E312D302E332D302E322D302E352D302E335331362E332C36
          2E332C31362E322C365331362C352E342C31362C35763020202623393B63302D
          302E312C302D302E332C302D302E3463302D302E312C302D302E332D302E312D
          302E344331352E382C342E312C31352E372C342C31352E362C34632D302E312D
          302E312D302E322D302E312D302E342D302E31483134563268322E3363302E32
          2C302C302E332C302C302E352C302E3120202623393B63302E322C302E312C30
          2E342C302E322C302E362C302E3463302E322C302E322C302E332C302E342C30
          2E342C302E3763302E312C302E332C302E322C302E362C302E322C3176302E36
          63302C302E332C302C302E352C302E312C302E3763302E312C302E322C302E32
          2C302E332C302E332C302E3520202623393B63302E312C302E312C302E332C30
          2E322C302E342C302E3263302C302C302E312C302C302E312C3056372E387A20
          4D352C372E3863302C302C302E312C302C302E312C3063302E312C302C302E33
          2C302E312C302E342C302E3263302E312C302E312C302E322C302E322C302E33
          2C302E3420202623393B43362C382E362C362C382E382C362C392E3176302E37
          63302C302E342C302E312C302E372C302E322C3163302E312C302E332C302E33
          2C302E352C302E342C302E3763302E322C302E322C302E342C302E332C302E36
          2C302E3443372E342C31322C372E362C31322C372E372C3132483130762D312E
          3848382E3820202623393B632D302E322C302D302E332C302D302E342D302E31
          43382E332C31302C382E322C392E392C382E312C392E3843382E312C392E362C
          382C392E352C382C392E3443382C392E322C382C392E312C382C3956382E3843
          382C382E352C372E392C382E322C372E382C3820202623393B43372E372C372E
          382C372E362C372E362C372E352C372E3453372E322C372E322C372C372E3143
          362E382C372E312C362E372C372C362E362C37763063302E312C302C302E322C
          302C302E342D302E3163302E322D302E312C302E332D302E322C302E352D302E
          3353372E372C362E332C372E382C3620202623393B53382C352E342C382C3576
          3063302D302E312C302D302E332C302D302E3463302D302E312C302D302E332C
          302E312D302E3443382E322C342E312C382E332C342C382E342C3463302E312D
          302E312C302E322D302E312C302E342D302E31483130563248372E3743372E36
          2C322C372E342C322C372E322C322E3120202623393B43372C322E322C362E38
          2C322E342C362E362C322E3643362E352C322E372C362E332C332C362E322C33
          2E3243362E312C332E352C362C332E382C362C342E3276302E3663302C302E33
          2C302C302E352D302E312C302E3743352E382C352E372C352E372C352E392C35
          2E352C3620202623393B43352E342C362E312C352E332C362E322C352E312C36
          2E3263302C302D302E312C302D302E312C3056372E387A222F3E0D0A3C2F7376
          673E0D0A}
        FileName = 'SVG Images\RichEdit\ShowAllFieldCodes.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          686F77416C6C4669656C64526573756C74732220786D6C6E733D22687474703A
          2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C69
          6E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B
          2220783D223070782220793D22307078222076696577426F783D223020302033
          3220333222207374796C653D22656E61626C652D6261636B67726F756E643A6E
          6577203020302033322033323B2220786D6C3A73706163653D22707265736572
          7665223E262331333B262331303B3C7374796C6520747970653D22746578742F
          6373732220786D6C3A73706163653D227072657365727665223E2E426C61636B
          7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E5965
          6C6C6F777B66696C6C3A234646423131353B7D3C2F7374796C653E0D0A3C7061
          746820636C6173733D22426C61636B2220643D224D32382C3234483130763268
          31385632347A204D32382C313648313076326831385631367A204D31362C3230
          682D36763268365632307A204D33312C34483743362E352C342C362C342E352C
          362C3576323663302C302E352C302E352C312C312C3168323420202623393B63
          302E352C302C312D302E352C312D3156354333322C342E352C33312E352C342C
          33312C347A204D33302C3330483856366832325633307A222F3E0D0A3C706174
          6820636C6173733D2259656C6C6F772220643D224D32382C3232483138762D32
          6831305632327A204D32342C3133563163302D302E362D302E352D312D312D31
          483143302E342C302C302C302E342C302C3176313263302C302E362C302E342C
          312C312C3168323220202623393B4332332E352C31342C32342C31332E362C32
          342C31337A222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D
          224D342E362C352E3463302E322D302E332C302E352D302E362C302E382D302E
          3863302E332D302E322C302E372D302E332C312E312D302E3443362E392C342E
          312C372E332C342C372E372C3463302E342C302C302E372C302C312E312C302E
          3120202623393B63302E342C302E312C302E372C302E322C312C302E3363302E
          332C302E322C302E362C302E342C302E382C302E375331312C352E382C31312C
          362E32763463302C302E342C302C302E372C302E312C3163302C302E332C302E
          312C302E362C302E322C302E3748392E3220202623393B63302D302E312D302E
          312D302E322D302E312D302E3463302D302E312C302D302E332C302D302E3463
          2D302E332C302E342D302E372C302E362D312E312C302E37632D302E342C302E
          312D302E392C302E322D312E332C302E32632D302E342C302D302E372C302D31
          2D302E3153352C31312E382C342E372C31312E3620202623393B632D302E322D
          302E322D302E342D302E342D302E352D302E3743342E312C31302E362C342C31
          302E332C342C392E3963302D302E342C302E312D302E382C302E322D312E3163
          302E312D302E332C302E332D302E352C302E362D302E3743352C372E392C352E
          332C372E382C352E362C372E3720202623393B63302E332D302E312C302E362D
          302E322C302E392D302E3263302E332C302C302E362D302E312C302E392D302E
          3163302E332C302C302E362D302E312C302E382D302E3143382E342C372E322C
          382E362C372E312C382E372C3763302E312D302E312C302E322D302E332C302E
          322D302E3520202623393B63302D302E322C302D302E342D302E312D302E3543
          382E372C352E382C382E372C352E372C382E352C352E3653382E332C352E352C
          382E312C352E35632D302E322C302D302E332C302D302E352C30632D302E342C
          302D302E372C302E312D302E392C302E3343362E342C352E392C362E332C362E
          322C362E332C362E3620202623393B682D3243342E332C362E312C342E342C35
          2E372C342E362C352E347A204D382E362C382E34632D302E312C302D302E332C
          302E312D302E342C302E3143382C382E352C372E392C382E362C372E372C382E
          36632D302E322C302D302E332C302D302E352C302E31632D302E322C302D302E
          332C302E312D302E352C302E3120202623393B43362E362C382E382C362E352C
          382E392C362E342C3943362E332C392E312C362E322C392E322C362E312C392E
          3343362E312C392E342C362C392E362C362C392E3863302C302E322C302C302E
          342C302E312C302E3563302E312C302E312C302E322C302E322C302E332C302E
          3320202623393B63302E312C302E312C302E322C302E312C302E342C302E3263
          302E322C302C302E332C302C302E352C3063302E342C302C302E372D302E312C
          302E392D302E3263302E322D302E312C302E342D302E332C302E352D302E3563
          302E312D302E322C302E322D302E342C302E322D302E3620202623393B63302D
          302E322C302D302E342C302D302E3556382E3243382E382C382E332C382E372C
          382E332C382E362C382E347A204D31342E362C3276332E32683063302E322D30
          2E342C302E362D302E372C312D302E394331362C342E312C31362E352C342C31
          362E392C3463302E342C302C302E372C302E312C312E312C302E322020262339
          3B63302E342C302E322C302E372C302E342C312C302E3763302E332C302E332C
          302E352C302E382C302E372C312E334331392E392C362E382C32302C372E342C
          32302C382E31732D302E312C312E332D302E332C312E38632D302E322C302E35
          2D302E342C302E392D302E372C312E3320202623393B632D302E332C302E332D
          302E362C302E362D312C302E37632D302E342C302E322D302E372C302E322D31
          2E312C302E32632D302E352C302D312D302E312D312E352D302E33632D302E34
          2D302E322D302E382D302E352D312D302E3968307631682D312E395632483134
          2E367A204D31372E392C372E3220202623393B632D302E312D302E332D302E32
          2D302E362D302E332D302E384331372E342C362E322C31372E322C362C31372C
          352E38632D302E322D302E312D302E352D302E322D302E382D302E32632D302E
          332C302D302E362C302E312D302E382C302E32632D302E322C302E312D302E34
          2C302E332D302E352C302E3520202623393B632D302E312C302E322D302E322C
          302E352D302E332C302E38632D302E312C302E332D302E312C302E362D302E31
          2C302E3963302C302E332C302C302E362C302E312C302E3963302E312C302E33
          2C302E322C302E362C302E332C302E3863302E312C302E322C302E332C302E34
          2C302E352C302E3520202623393B63302E322C302E312C302E352C302E322C30
          2E382C302E3263302E332C302C302E362D302E312C302E382D302E3263302E32
          2D302E312C302E342D302E332C302E352D302E3563302E312D302E322C302E32
          2D302E352C302E332D302E384331372E392C382E382C31382C382E342C31382C
          382E3120202623393B4331382C372E382C31372E392C372E352C31372E392C37
          2E327A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\ShowAllFieldResults.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2256
          6965774D6572676564446174612220786D6C6E733D22687474703A2F2F777777
          2E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268
          7474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22
          3070782220793D22307078222076696577426F783D2230203020333220333222
          207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
          302033322033323B2220786D6C3A73706163653D227072657365727665223E26
          2331333B262331303B3C7374796C6520747970653D22746578742F6373732220
          786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C
          3A233732373237323B7D262331333B262331303B2623393B2E426C75657B6669
          6C6C3A233131373744373B7D262331333B262331303B2623393B2E59656C6C6F
          777B66696C6C3A234646423131353B7D3C2F7374796C653E0D0A3C7061746820
          636C6173733D22426C61636B2220643D224D362C366831387632483656367A20
          4D32312E342C3238483456326832327632312E346C322C32563163302D302E35
          2D302E352D312D312D31483343322E352C302C322C302E352C322C3176323863
          302C302E352C302E352C312C312C316832302E3420202623393B4C32312E342C
          32387A204D31322C31344836763268365631347A204D31302C31384836763268
          345631387A204D31302C32324836763268345632327A222F3E0D0A3C72656374
          20783D22362220793D2231302220636C6173733D2259656C6C6F772220776964
          74683D22313822206865696768743D2232222F3E0D0A3C7061746820636C6173
          733D22426C75652220643D224D32372E362C32372E394C32332C32332E336330
          2E362D302E392C312D322E312C312D332E3363302D332E332D322E372D362D36
          2D36632D332E332C302D362C322E372D362C3673322E372C362C362C3663312E
          322C302C322E332D302E342C332E332D3120202623393B6C342E362C342E3663
          302E352C302E352C312E332C302E352C312E372C304332382E312C32392E322C
          32382E312C32382E342C32372E362C32372E397A204D31382C3234632D322E32
          2C302D342D312E382D342D3463302D322E322C312E382D342C342D3473342C31
          2E382C342C3420202623393B4332322C32322E322C32302E322C32342C31382C
          32347A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\ViewMergedData.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          70656C6C436865636B2220786D6C6E733D22687474703A2F2F7777772E77332E
          6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
          2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
          20793D22307078222076696577426F783D223020302033322033322220737479
          6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
          2033323B2220786D6C3A73706163653D227072657365727665223E262331333B
          262331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A
          73706163653D227072657365727665223E2E426C61636B7B66696C6C3A233732
          373237323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A23
          3131373744373B7D3C2F7374796C653E0D0A3C706F6C79676F6E20636C617373
          3D22426C75652220706F696E74733D2232372C372031322C323220372C313720
          342C32302031322C32382033302C313020222F3E0D0A3C7061746820636C6173
          733D22426C61636B2220643D224D372E392C313048364C352E342C382E324832
          2E364C322C3130682D324C332C3268322E314C372E392C31307A204D352C362E
          384C342E312C342E3143342E312C332E392C342C332E372C342C332E34683063
          302C302E322D302E312C302E352D302E312C302E3720202623393B4C332C362E
          3848357A204D382E392C3130563268322E3963302E392C302C312E362C302E32
          2C322E312C302E3563302E352C302E332C302E372C302E382C302E372C312E34
          63302C302E342D302E312C302E382D302E342C312E31632D302E332C302E332D
          302E372C302E352D312E312C302E37763020202623393B63302E362C302E312C
          312C302E332C312E342C302E365331352C372E312C31352C372E3663302C302E
          372D302E332C312E332D302E382C312E374331332E362C392E382C31322E392C
          31302C31322C313048382E397A204D31302E372C332E3376312E3968302E3863
          302E342C302C302E372D302E312C302E392D302E3320202623393B73302E332D
          302E342C302E332D302E3763302D302E362D302E342D302E392D312E332D302E
          394831302E377A204D31302E372C362E3676322E31683163302E342C302C302E
          372D302E312C312D302E3363302E322D302E322C302E342D302E352C302E342D
          302E3863302D302E332D302E312D302E362D302E332D302E3820202623393B63
          2D302E322D302E322D302E362D302E332D312D302E334831302E377A204D3232
          2C392E37632D302E362C302E332D312E332C302E342D322E332C302E34632D31
          2E322C302D322E322D302E342D322E392D312E31632D302E372D302E372D312E
          312D312E372D312E312D322E3920202623393B63302D312E332C302E342D322E
          332C312E322D332E3163302E382D302E382C312E382D312E322C332E312D312E
          3263302E382C302C312E342C302E312C322C302E3376312E37632D302E352D30
          2E332D312E312D302E352D312E382D302E35632D302E382C302D312E342C302E
          322D312E382C302E3720202623393B632D302E352C302E352D302E372C312E31
          2D302E372C312E3963302C302E382C302E322C312E342C302E372C312E387331
          2C302E372C312E382C302E3763302E372C302C312E332D302E322C312E392D30
          2E3556392E377A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\SpellCheck.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
          726F74656374446F63756D656E742220786D6C6E733D22687474703A2F2F7777
          772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
          687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
          223070782220793D22307078222076696577426F783D22302030203332203332
          22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
          20302033322033323B2220786D6C3A73706163653D227072657365727665223E
          262331333B262331303B3C7374796C6520747970653D22746578742F63737322
          20786D6C3A73706163653D227072657365727665223E2E59656C6C6F777B6669
          6C6C3A234646423131353B7D262331333B262331303B2623393B2E426C61636B
          7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C706174682063
          6C6173733D22426C61636B2220643D224D382C3130683134763248385631307A
          204D382C3136683134762D3248385631367A204D382C38683134563648385638
          7A204D31382C323848345632683232763134683163302E332C302C302E372C30
          2C312C302E31563163302D302E362D302E342D312D312D3120202623393B4833
          43322E342C302C322C302E342C322C3176323863302C302E362C302E342C312C
          312C316831355632387A204D382C32346831302E3263302E332D302E392C312D
          312E352C312E382D312E3856323248385632347A204D382C32306831322E3163
          302E322D302E372C302E352D312E342C302E392D3248385632307A222F3E0D0A
          3C7061746820636C6173733D2259656C6C6F772220643D224D33312C3234682D
          31762D3363302D312E372D312E332D332D332D33682D32632D312E372C302D33
          2C312E332D332C337633682D31632D302E362C302D312C302E342D312C317636
          63302C302E362C302E342C312C312C3168313020202623393B63302E362C302C
          312D302E342C312D31762D364333322C32342E342C33312E362C32342C33312C
          32347A204D32342C323163302D302E362C302E342D312C312D31683263302E36
          2C302C312C302E342C312C317633682D345632317A222F3E0D0A3C2F7376673E
          0D0A}
        FileName = 'SVG Images\RichEdit\ProtectDocument.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2255
          6E70726F74656374446F63756D656E742220786D6C6E733D22687474703A2F2F
          7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B
          3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220
          783D223070782220793D22307078222076696577426F783D2230203020333220
          333222207374796C653D22656E61626C652D6261636B67726F756E643A6E6577
          203020302033322033323B2220786D6C3A73706163653D227072657365727665
          223E262331333B262331303B3C7374796C6520747970653D22746578742F6373
          732220786D6C3A73706163653D227072657365727665223E2E59656C6C6F777B
          66696C6C3A234646423131353B7D262331333B262331303B2623393B2E426C61
          636B7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E
          5265647B66696C6C3A234431314331433B7D3C2F7374796C653E0D0A3C706174
          6820636C6173733D2259656C6C6F772220643D224D33312C3234682D31762D33
          63302D312E372D312E332D332D332D33682D32632D312E372C302D332C312E33
          2D332C337633682D31632D302E362C302D312C302E342D312C31763663302C30
          2E362C302E342C312C312C3168313020202623393B63302E362C302C312D302E
          342C312D31762D364333322C32342E342C33312E362C32342C33312C32347A20
          4D32342C323163302D302E362C302E342D312C312D31683263302E362C302C31
          2C302E342C312C317633682D345632317A222F3E0D0A3C7061746820636C6173
          733D22426C61636B2220643D224D31302C3138683131632D302E342C302E362D
          302E382C312E332D302E392C324831305631387A204D31302C323468382E3263
          302E332D302E392C312D312E352C312E382D312E385632324831305632347A20
          4D362C31302E386C2D322C3256323920202623393B63302C302E362C302E342C
          312C312C31683133762D3248365631302E387A204D32372C344831322E386C2D
          322C32483236763130683163302E332C302C302E372C302C312C302E31563543
          32382C342E342C32372E362C342C32372C347A204D31302C3134763268313276
          2D324831307A204D31322E382C313248323220202623393B762D32682D372E32
          4C31322E382C31327A222F3E0D0A3C706F6C79676F6E20636C6173733D225265
          642220706F696E74733D2231322C322031302C3020362C3420322C3020302C32
          20342C3620302C313020322C313220362C382031302C31322031322C31302038
          2C3620222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\UnprotectDocument.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2245
          64697452616E67655065726D697373696F6E2220786D6C6E733D22687474703A
          2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C69
          6E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B
          2220783D223070782220793D22307078222076696577426F783D223020302033
          3220333222207374796C653D22656E61626C652D6261636B67726F756E643A6E
          6577203020302033322033323B2220786D6C3A73706163653D22707265736572
          7665223E262331333B262331303B3C7374796C6520747970653D22746578742F
          6373732220786D6C3A73706163653D227072657365727665223E2E59656C6C6F
          777B66696C6C3A234646423131353B7D262331333B262331303B2623393B2E42
          6C61636B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061
          746820636C6173733D2259656C6C6F772220643D224D33312C3234682D31762D
          3363302D312E372D312E332D332D332D33682D32632D312E372C302D332C312E
          332D332C337633682D31632D302E362C302D312C302E342D312C31763663302C
          302E362C302E342C312C312C3168313020202623393B63302E362C302C312D30
          2E342C312D31762D364333322C32342E342C33312E362C32342C33312C32347A
          204D32342C323163302D302E362C302E342D312C312D31683263302E362C302C
          312C302E342C312C317633682D345632317A222F3E0D0A3C7061746820636C61
          73733D22426C61636B2220643D224D31302C323268313076302E32632D302E39
          2C302E332D312E352C312D312E382C312E384831305632327A204D32372C3448
          31322E3363302C302C302C302C302C3063302C302E312C302E312C302E322C30
          2E312C302E3420202623393B4331322E362C352C31322E352C352E362C31322E
          332C36483236763130683163302E332C302C302E372C302C312C302E31563543
          32382C342E342C32372E362C342C32372C347A204D31302C313876326831302E
          3163302E322D302E372C302E352D312E342C302E392D32682D354831307A204D
          362C3138483476313120202623393B63302C302E362C302E342C312C312C3168
          3133762D3248365631387A204D31362C31352E315631366836762D32682D362E
          314331362C31342E332C31362C31342E372C31362C31352E317A204D31352E34
          2C3132483232762D32682D382E364331342E312C31302E342C31342E392C3131
          2C31352E342C31327A222F3E0D0A3C7061746820636C6173733D22426C61636B
          2220643D224D332E372C352E3743332E362C352E342C332E342C352E322C332E
          352C342E3863302D302E312C302E322D302E322C302E332D302E3243332E312C
          322E342C332E382C302E322C362E332C3043392D302E322C392E352C312E382C
          392E352C312E3820202623393B73312E342D302E312C302E362C322E3963302E
          312C302C302E332C302C302E332C302E3263302E312C302E332C302C302E362D
          302E322C302E39632D302E312C302E332C302E312C312D302E352C3163302C30
          2C302C302E312C302C302E31632D302E332C312E342D312E322C332D322E382C
          3320202623393B632D312E362C302D322E342D312E362D322E382D3363302C30
          2C302D302E312C302D302E3143332E372C362E372C332E392C362C332E372C35
          2E377A204D392E332C392E39632D302E352C302E392D312E322C322E352D322E
          332C322E35632D312E312C302D312E382D312E362D322E332D322E3620202623
          393B43332E342C31322E312C302C31302E352C302C31352E3156313668313476
          2D302E394331342C31302E352C31302E372C31322C392E332C392E397A222F3E
          0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\EditRangePermission.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2245
          6E63727970742220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E426C61636B7B66696C6C3A233732373237
          323B7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C3A2346
          46423131353B7D3C2F7374796C653E0D0A3C7061746820636C6173733D225965
          6C6C6F772220643D224D31342E322C3231632D302E312D302E362D302E322D31
          2E332D302E322D3263302D342E342C332E322D382E312C372E352D382E394332
          312E332C31302E312C32312E322C31302C32312C3130682D31563663302D332E
          332D322E372D362D362D36682D3220202623393B43382E372C302C362C322E37
          2C362C3676344835632D302E362C302D312C302E342D312C3176313263302C30
          2E362C302E342C312C312C3168362E324C31342E322C32317A204D382C366330
          2D322E322C312E382D342C342D34683263322E322C302C342C312E382C342C34
          7634483856367A222F3E0D0A3C7061746820636C6173733D22426C61636B2220
          643D224D32332C3132632D332E392C302D372C332E312D372C3763302C302E39
          2C302E322C312E372C302E352C322E354C31302C323876346834762D32683276
          2D3268326C322E352D322E3563302E382C302E332C312E362C302E352C322E35
          2C302E3520202623393B63332E392C302C372D332E312C372D374333302C3135
          2E312C32362E392C31322C32332C31327A204D32342C3230632D312E312C302D
          322D302E392D322D3263302D312E312C302E392D322C322D3263312E312C302C
          322C302E392C322C324332362C31392E312C32352E312C32302C32342C32307A
          222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\SpreadSheet\Encrypt.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          696D706C65566965772220786D6C6E733D22687474703A2F2F7777772E77332E
          6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
          2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
          20793D22307078222076696577426F783D223020302033322033322220737479
          6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
          2033323B2220786D6C3A73706163653D227072657365727665223E262331333B
          262331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A
          73706163653D227072657365727665223E2E426C61636B7B66696C6C3A233732
          373237323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A23
          3131373744373B7D3C2F7374796C653E0D0A3C7061746820636C6173733D2242
          6C61636B2220643D224D32342C384836563668313856387A204D32342C313048
          3676326831385631307A204D32342C3134483676326831385631347A204D3234
          2C3138483676326831385631387A204D32342C3232483676326831385632327A
          222F3E0D0A3C7061746820636C6173733D22426C75652220643D224D322C3068
          347632483276344830563048327A204D382C3268365630483856327A204D3136
          2C3268365630682D3656327A204D32342C307632683476346832563256304832
          347A204D32382C313468325638682D325631347A204D32382C32326832762D36
          682D3220202623393B5632327A204D32382C3238682D34763268346832762D36
          682D325632387A204D382C33306836762D3248385633307A204D31362C333068
          36762D32682D365633307A204D322C3848307636683256387A204D322C313648
          30763668325631367A204D322C32344830763476326836762D3248325632347A
          222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\SimpleView.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2244
          72616674566965772220786D6C6E733D22687474703A2F2F7777772E77332E6F
          72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
          2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
          793D22307078222076696577426F783D2230203020333220333222207374796C
          653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
          33323B2220786D6C3A73706163653D227072657365727665223E262331333B26
          2331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A73
          706163653D227072657365727665223E2E426C61636B7B66696C6C3A23373237
          3237323B7D262331333B262331303B2623393B2E5265647B66696C6C3A234431
          314331433B7D262331333B262331303B2623393B2E426C75657B66696C6C3A23
          3131373744373B7D3C2F7374796C653E0D0A3C7061746820636C6173733D2242
          6C61636B2220643D224D362C366831347632483656367A204D362C3132683134
          762D3248365631327A204D31342E392C32342E366C302E362D302E3648325632
          6832327631332E356C302E362D302E3663302E342D302E342C302E392D302E37
          2C312E342D302E38563120202623393B63302D302E352D302E352D312D312D31
          483143302E352C302C302C302E352C302C3176323463302C302E352C302E352C
          312C312C316831332E314331342E332C32352E352C31342E352C32352C31342E
          392C32342E367A204D362C3136683134762D3248365631367A204D362C323068
          3134762D3248365632307A222F3E0D0A3C7061746820636C6173733D22426C75
          652220643D224D31392C32332E334C31362E332C3236632D302E342C302E342D
          302E342C312E322C302C312E366C342C3463302E342C302E342C312E322C302E
          342C312E362C306C322E372D322E374C31392C32332E337A222F3E0D0A3C7061
          746820636C6173733D225265642220643D224D33312E372C32302E346C2D342D
          34632D302E342D302E342D312E322D302E342D312E362C306C2D362E312C362E
          316C352E362C352E366C362E312D362E314333322E312C32312E352C33322E31
          2C32302E382C33312E372C32302E347A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\DraftView.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
          72696E744C61796F7574566965775F315F2220786D6C6E733D22687474703A2F
          2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E
          6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B22
          20783D223070782220793D22307078222076696577426F783D22302030203332
          20333222207374796C653D22656E61626C652D6261636B67726F756E643A6E65
          77203020302033322033323B2220786D6C3A73706163653D2270726573657276
          65223E262331333B262331303B3C7374796C6520747970653D22746578742F63
          73732220786D6C3A73706163653D227072657365727665223E2E426C75657B66
          696C6C3A233131373744373B7D262331333B262331303B2623393B2E426C6163
          6B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820
          636C6173733D22426C61636B2220643D224D362C366831347632483656367A20
          4D31322C3234483256326832327631306832563163302D302E352D302E352D31
          2D312D31483143302E352C302C302C302E352C302C3176323463302C302E352C
          302E352C312C312C316831315632347A204D362C313268313020202623393B68
          34762D3248365631327A204D362C3230683663302D302E372C302E322D312E34
          2C302E362D3248365632307A204D362C3136683130762D3248365631367A222F
          3E0D0A3C706174682069643D225072696E742220636C6173733D22426C756522
          20643D224D32382C3230762D3648313876366832762D34683676344832387A20
          4D33302C31384C33302C3138763363302C302E362D302E342C312D312C314831
          37632D302E362C302D312D302E342D312D31762D336C302C3020202623393B63
          2D312E312C302D322C302E392D322C32763863302C312E312C302E392C322C32
          2C3268327632683130762D32683263312E312C302C322D302E392C322D32762D
          384333322C31382E392C33312E312C31382C33302C31387A204D32362C333068
          2D36762D3468365633307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\PrintLayoutView.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2252
          756C6572486F72697A6F6E74616C2220786D6C6E733D22687474703A2F2F7777
          772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
          687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
          223070782220793D22307078222076696577426F783D22302030203332203332
          22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
          20302033322033323B2220786D6C3A73706163653D227072657365727665223E
          262331333B262331303B3C7374796C6520747970653D22746578742F63737322
          20786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C
          6C3A233732373237323B7D262331333B262331303B2623393B2E59656C6C6F77
          7B66696C6C3A234646423131353B7D3C2F7374796C653E0D0A3C706174682063
          6C6173733D2259656C6C6F772220643D224D32392C32324831632D302E362C30
          2D312D302E352D312D31563963302D302E362C302E342D312C312D3168323863
          302E352C302C312C302E342C312C317631324333302C32312E352C32392E352C
          32322C32392C32327A222F3E0D0A3C7061746820636C6173733D22426C61636B
          2220643D224D342C32324832762D3668325632327A204D382C31384836763468
          325631387A204D31322C3136682D32763668325631367A204D31362C3138682D
          32763468325631387A204D32302C3136682D32763668325631367A204D32342C
          3138682D32763468325631387A20202623393B204D32382C3136682D32763668
          325631367A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\RulerHorizontal.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2252
          756C6572566572746963616C2220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D226874
          74703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230
          70782220793D22307078222076696577426F783D223020302033322033322220
          7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
          2033322033323B2220786D6C3A73706163653D227072657365727665223E2623
          31333B262331303B3C7374796C6520747970653D22746578742F637373222078
          6D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E59656C6C6F777B66
          696C6C3A234646423131353B7D3C2F7374796C653E0D0A3C7061746820636C61
          73733D2259656C6C6F772220643D224D32312C33304839632D302E362C302D31
          2D302E352D312D31563163302D302E362C302E342D312C312D3168313263302E
          352C302C312C302E342C312C317632384332322C32392E352C32312E352C3330
          2C32312C33307A222F3E0D0A3C7061746820636C6173733D22426C61636B2220
          643D224D32322C34682D365632683656347A204D31382C3868345636682D3456
          387A204D31362C31326836762D32682D365631327A204D31382C31366834762D
          32682D345631367A204D31362C32306836762D32682D365632307A204D31382C
          32346834762D32682D3420202623393B5632347A204D31362C32386836762D32
          682D365632387A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\RulerVertical.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D225A
          6F6F6D5F496E2220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E426C61636B7B66696C6C3A233732373237
          323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A23313137
          3744373B7D3C2F7374796C653E0D0A3C672069643D225A6F6F6D5F4F7574223E
          0D0A09093C7265637420783D22382220793D2231322220636C6173733D22426C
          7565222077696474683D22313022206865696768743D2232222F3E0D0A09093C
          7061746820636C6173733D22426C61636B2220643D224D32392E372C32372E33
          6C2D372E392D372E3963312E332D312E382C322E312D342C322E312D362E3563
          302D362E312D342E392D31312D31312D313143362E392C322C322C362E392C32
          2C313373342E392C31312C31312C313120202623393B2623393B63322E342C30
          2C342E362D302E382C362E352D322E316C372E392C372E3963302E332C302E33
          2C302E392C302E332C312E322C306C312E322D312E324333302E312C32382E32
          2C33302E312C32372E362C32392E372C32372E337A204D342C313363302D352C
          342D392C392D3963352C302C392C342C392C3920202623393B2623393B732D34
          2C392D392C3943382C32322C342C31382C342C31337A222F3E0D0A093C2F673E
          0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Zoom\ZoomOut.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D225A
          6F6F6D5F496E2220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E426C61636B7B66696C6C3A233732373237
          323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A23313137
          3744373B7D3C2F7374796C653E0D0A3C706F6C79676F6E20636C6173733D2242
          6C75652220706F696E74733D2231382C31322031342C31322031342C38203132
          2C382031322C313220382C313220382C31342031322C31342031322C31382031
          342C31382031342C31342031382C313420222F3E0D0A3C7061746820636C6173
          733D22426C61636B2220643D224D32392E372C32372E334C32322C31392E3663
          302C302D302E312D302E312D302E312D302E3163312E332D312E382C322E312D
          342E312C322E312D362E3563302D362E312D342E392D31312D31312D31314336
          2E392C322C322C362E392C322C313320202623393B73342E392C31312C31312C
          313163322E342C302C342E372D302E382C362E352D322E3163302C302C302C30
          2E312C302E312C302E316C372E372C372E3763302E332C302E332C302E392C30
          2E332C312E322C306C312E322D312E324333302E312C32382E322C33302E312C
          32372E362C32392E372C32372E337A20202623393B204D342C313363302D352C
          342D392C392D3963352C302C392C342C392C39732D342C392D392C3943382C32
          322C342C31382C342C31337A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Zoom\ZoomIn.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2247
          6F546F4865616465722220786D6C6E733D22687474703A2F2F7777772E77332E
          6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
          2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
          20793D22307078222076696577426F783D223020302033322033322220737479
          6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
          2033323B2220786D6C3A73706163653D227072657365727665223E262331333B
          262331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A
          73706163653D227072657365727665223E2E426C61636B7B66696C6C3A233732
          373237323B7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C
          3A234646423131353B7D262331333B262331303B2623393B2E7374307B6F7061
          636974793A302E37353B7D3C2F7374796C653E0D0A3C6720636C6173733D2273
          7430223E0D0A09093C7061746820636C6173733D22426C61636B2220643D224D
          32382C3330483130762D366831385633307A204D31382C313248387632683130
          5631327A204D31382C31384838762D326831305631387A204D31382C32324838
          762D326831305632327A222F3E0D0A093C2F673E0D0A3C7265637420783D2231
          302220793D22342220636C6173733D2259656C6C6F77222077696474683D2231
          3822206865696768743D2236222F3E0D0A3C7061746820636C6173733D22426C
          61636B2220643D224D362C3236683476324835632D302E352C302D312D302E35
          2D312D31563763302D302E352C302E352D312C312D316835763248365632367A
          204D32302C313076313468325631304832307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\GoToHeader.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2247
          6F546F466F6F7465722220786D6C6E733D22687474703A2F2F7777772E77332E
          6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
          2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
          20793D22307078222076696577426F783D223020302033322033322220737479
          6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
          2033323B2220786D6C3A73706163653D227072657365727665223E262331333B
          262331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A
          73706163653D227072657365727665223E2E426C61636B7B66696C6C3A233732
          373237323B7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C
          3A234646423131353B7D262331333B262331303B2623393B2E7374307B6F7061
          636974793A302E37353B7D3C2F7374796C653E0D0A3C6720636C6173733D2273
          7430223E0D0A09093C7061746820636C6173733D22426C61636B2220643D224D
          32382C313048313056346831385631307A204D31382C31324838763268313056
          31327A204D31382C31384838762D326831305631387A204D31382C3232483876
          2D326831305632327A222F3E0D0A093C2F673E0D0A3C7265637420783D223130
          2220793D2232342220636C6173733D2259656C6C6F77222077696474683D2231
          3822206865696768743D2236222F3E0D0A3C7061746820636C6173733D22426C
          61636B2220643D224D362C3236683476324835632D302E352C302D312D302E35
          2D312D31563763302D302E352C302E352D312C312D316835763248365632367A
          204D32302C313076313468325631304832307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\GoToFooter.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          686F774E6578742220786D6C6E733D22687474703A2F2F7777772E77332E6F72
          672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F
          7777772E77332E6F72672F313939392F786C696E6B2220783D22307078222079
          3D22307078222076696577426F783D2230203020333220333222207374796C65
          3D22656E61626C652D6261636B67726F756E643A6E6577203020302033322033
          323B2220786D6C3A73706163653D227072657365727665223E262331333B2623
          31303B3C7374796C6520747970653D22746578742F6373732220786D6C3A7370
          6163653D227072657365727665223E2E477265656E7B66696C6C3A2330333943
          32333B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A2337
          32373237323B7D262331333B262331303B2623393B2E59656C6C6F777B66696C
          6C3A234646423131353B7D262331333B262331303B2623393B2E7374307B6F70
          61636974793A302E37353B7D3C2F7374796C653E0D0A3C6720636C6173733D22
          737430223E0D0A09093C7061746820636C6173733D22426C61636B2220643D22
          4D31382C31344838762D326831305631347A204D31382C313648387632683130
          5631367A204D31382C3230483876326831305632307A222F3E0D0A093C2F673E
          0D0A3C7265637420783D2231302220793D22342220636C6173733D2259656C6C
          6F77222077696474683D22313822206865696768743D2236222F3E0D0A3C7061
          746820636C6173733D22426C61636B2220643D224D32302C3130763136483656
          3868345636483543342E352C362C342C362E352C342C3776323063302C302E35
          2C302E352C312C312C3168313663302E352C302C312D302E352C312D31563130
          4832307A222F3E0D0A3C706F6C79676F6E20636C6173733D22477265656E2220
          706F696E74733D2232342C32302032342C33322033302C323620222F3E0D0A3C
          2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\GoToNextHeaderFooter.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          686F7750726576696F75732220786D6C6E733D22687474703A2F2F7777772E77
          332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474
          703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070
          782220793D22307078222076696577426F783D22302030203332203332222073
          74796C653D22656E61626C652D6261636B67726F756E643A6E65772030203020
          33322033323B2220786D6C3A73706163653D227072657365727665223E262331
          333B262331303B3C7374796C6520747970653D22746578742F6373732220786D
          6C3A73706163653D227072657365727665223E2E477265656E7B66696C6C3A23
          3033394332333B7D262331333B262331303B2623393B2E426C61636B7B66696C
          6C3A233732373237323B7D262331333B262331303B2623393B2E59656C6C6F77
          7B66696C6C3A234646423131353B7D262331333B262331303B2623393B2E7374
          307B6F7061636974793A302E37353B7D3C2F7374796C653E0D0A3C6720636C61
          73733D22737430223E0D0A09093C7061746820636C6173733D22426C61636B22
          20643D224D31382C31344838762D326831305631347A204D31382C3136483876
          326831305631367A204D31382C3230483876326831305632307A222F3E0D0A09
          3C2F673E0D0A3C7265637420783D2231302220793D22342220636C6173733D22
          59656C6C6F77222077696474683D22313822206865696768743D2236222F3E0D
          0A3C7061746820636C6173733D22426C61636B2220643D224D32302C31307631
          364836563868345636483543342E352C362C342C362E352C342C377632306330
          2C302E352C302E352C312C312C3168313663302E352C302C312D302E352C312D
          315631304832307A222F3E0D0A3C706F6C79676F6E20636C6173733D22477265
          656E2220706F696E74733D2233302C32302033302C33322032342C323620222F
          3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\GoToPreviousHeaderFooter.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          696E6B546F50726576696F75732220786D6C6E733D22687474703A2F2F777777
          2E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268
          7474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22
          3070782220793D22307078222076696577426F783D2230203020333220333222
          207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
          302033322033323B2220786D6C3A73706163653D227072657365727665223E26
          2331333B262331303B3C7374796C6520747970653D22746578742F6373732220
          786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C
          3A233732373237323B7D262331333B262331303B2623393B2E59656C6C6F777B
          66696C6C3A234646423131353B7D262331333B262331303B2623393B2E426C75
          657B66696C6C3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820
          636C6173733D2259656C6C6F772220643D224D31362C31364836762D36683130
          5631367A204D33322C313048323276366831305631307A222F3E0D0A3C706174
          6820636C6173733D22426C61636B2220643D224D31342C313676313163302C30
          2E352D302E352C312D312C314833632D302E352C302D312D302E352D312D3156
          313363302D302E352C302E352D312C312D316833763248347631326838563136
          4831347A204D32382C3136763130682D385631346832762D32682D3320202623
          393B632D302E352C302D312C302E352D312C3176313463302C302E352C302E35
          2C312C312C3168313063302E352C302C312D302E352C312D315631364832387A
          222F3E0D0A3C7061746820636C6173733D22426C75652220643D224D31302E39
          2C322E394331322E372C312E312C31352E322C302C31382C3063342E382C302C
          382E392C332E342C392E382C38682D322E31632D302E392D332E342D342D362D
          372E372D36632D322E322C302D342E322C302E392D352E362C322E344C31362C
          384838563020202623393B4C31302E392C322E397A222F3E0D0A3C2F7376673E
          0D0A}
        FileName = 'SVG Images\RichEdit\LinkToPrevious.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2244
          6966666572656E744669727374506167652220786D6C6E733D22687474703A2F
          2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E
          6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B22
          20783D223070782220793D22307078222076696577426F783D22302030203332
          20333222207374796C653D22656E61626C652D6261636B67726F756E643A6E65
          77203020302033322033323B2220786D6C3A73706163653D2270726573657276
          65223E262331333B262331303B3C7374796C6520747970653D22746578742F63
          73732220786D6C3A73706163653D227072657365727665223E2E426C61636B7B
          66696C6C3A233732373237323B7D262331333B262331303B2623393B2E477265
          656E7B66696C6C3A233033394332333B7D3C2F7374796C653E0D0A3C70617468
          20636C6173733D22477265656E2220643D224D31392C31324833632D302E352C
          302D312C302E352D312C3176313863302C302E352C302E352C312C312C316831
          3663302E352C302C312D302E352C312D315631334332302C31322E352C31392E
          352C31322C31392C31327A204D31322C3236682D32762D352E3220202623393B
          4838762D312E3263302E332C302C302E362C302C302E382D302E3163302E332C
          302C302E352D302E312C302E372D302E3363302E322D302E312C302E342D302E
          332C302E352D302E3563302E312D302E322C302E322D302E352C302E332D302E
          384831325632367A222F3E0D0A3C7061746820636C6173733D22426C61636B22
          20643D224D33312C30483135632D302E352C302D312C302E352D312C31763368
          2D33632D302E352C302D312C302E352D312C317633483743362E352C382C362C
          382E352C362C3976336832762D32683134763136682D327632683363302E352C
          302C312D302E352C312D3120202623393B762D33683363302E352C302C312D30
          2E352C312D31762D33683363302E352C302C312D302E352C312D315631433332
          2C302E352C33312E352C302C33312C307A204D32362C3232682D32563963302D
          302E352D302E352D312D312D3148313256366831345632327A204D33302C3138
          682D32563520202623393B63302D302E352D302E352D312D312D314831365632
          6831345631387A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\DifferentFirstPage.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2244
          6966666572656E744F64645F7832365F4576656E50616765732220786D6C6E73
          3D22687474703A2F2F7777772E77332E6F72672F323030302F7376672220786D
          6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939
          392F786C696E6B2220783D223070782220793D22307078222076696577426F78
          3D2230203020333220333222207374796C653D22656E61626C652D6261636B67
          726F756E643A6E6577203020302033322033323B2220786D6C3A73706163653D
          227072657365727665223E262331333B262331303B3C7374796C652074797065
          3D22746578742F6373732220786D6C3A73706163653D22707265736572766522
          3E2E426C61636B7B66696C6C3A233732373237323B7D262331333B262331303B
          2623393B2E477265656E7B66696C6C3A233033394332333B7D3C2F7374796C65
          3E0D0A3C7061746820636C6173733D22477265656E2220643D224D32382C3576
          313863302C302E352D302E352C312D312C31682D35563130483130563563302D
          302E352C302E352D312C312D316831364332372E352C342C32382C342E352C32
          382C357A204D332C333268313663302E352C302C312D302E352C312D31563133
          20202623393B63302D302E362D302E352D312D312D314833632D302E352C302D
          312C302E342D312C3176313843322C33312E352C322E352C33322C332C33327A
          222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32342C
          3976313863302C302E352D302E352C312D312C31682D33762D32683256313048
          3876324836563963302D302E352C302E352D312C312D316831364332332E352C
          382C32342C382E352C32342C397A204D33312C3048313520202623393B632D30
          2E352C302D312C302E352D312C31763368325632683134763136682D32763268
          3363302E352C302C312D302E352C312D3156314333322C302E352C33312E352C
          302C33312C307A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\DifferentOddEvenPages.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E59656C6C6F777B66696C6C3A2346464231
          31353B7D262331333B262331303B2623393B2E5265647B66696C6C3A23443131
          4331433B7D262331333B262331303B2623393B2E426C75657B66696C6C3A2331
          31373744373B7D262331333B262331303B2623393B2E477265656E7B66696C6C
          3A233033394332333B7D262331333B262331303B2623393B2E426C61636B7B66
          696C6C3A233732373237323B7D262331333B262331303B2623393B2E57686974
          657B66696C6C3A234646464646463B7D262331333B262331303B2623393B2E73
          74307B6F7061636974793A302E353B7D262331333B262331303B2623393B2E73
          74317B646973706C61793A6E6F6E653B7D262331333B262331303B2623393B2E
          7374327B646973706C61793A696E6C696E653B66696C6C3A233033394332333B
          7D262331333B262331303B2623393B2E7374337B646973706C61793A696E6C69
          6E653B66696C6C3A234431314331433B7D262331333B262331303B2623393B2E
          7374347B646973706C61793A696E6C696E653B66696C6C3A233732373237323B
          7D3C2F7374796C653E0D0A3C672069643D22436C6F7365223E0D0A09093C7061
          746820636C6173733D225265642220643D224D31362C3243382E332C322C322C
          382E332C322C313673362E332C31342C31342C31347331342D362E332C31342D
          31345332332E372C322C31362C327A204D32332E372C32312E3763302E342C30
          2E342C302E342C312C302C312E346C2D302E362C302E3620202623393B262339
          3B632D302E342C302E342D312C302E342D312E342C304C31362C31386C2D352E
          372C352E37632D302E342C302E342D312C302E342D312E342C306C2D302E362D
          302E36632D302E342D302E342D302E342D312C302D312E344C31342C31366C2D
          352E372D352E37632D302E342D302E342D302E342D312C302D312E3420202623
          393B2623393B6C302E362D302E3663302E342D302E342C312D302E342C312E34
          2C304C31362C31346C352E372D352E3763302E342D302E342C312D302E342C31
          2E342C306C302E362C302E3663302E342C302E342C302E342C312C302C312E34
          4C31382C31364C32332E372C32312E377A222F3E0D0A093C2F673E0D0A3C2F73
          76673E0D0A}
        FileName = 'SVG Images\Actions\Close.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2256
          6965775461626C65477269646C696E65732220786D6C6E733D22687474703A2F
          2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E
          6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B22
          20783D223070782220793D22307078222076696577426F783D22302030203332
          20333222207374796C653D22656E61626C652D6261636B67726F756E643A6E65
          77203020302033322033323B2220786D6C3A73706163653D2270726573657276
          65223E262331333B262331303B3C7374796C6520747970653D22746578742F63
          7373223E2E426C61636B7B66696C6C3A233732373237323B7D3C2F7374796C65
          3E0D0A3C673E0D0A09093C7061746820636C6173733D22426C61636B2220643D
          224D382C31304836763268325631307A204D31362C3130682D32763268325631
          307A204D32342C3130682D32763268325631307A204D382C3138483676326832
          5631387A204D31362C3138682D32763268325631387A204D32342C3138682D32
          763268325631387A20202623393B2623393B204D31322C36682D327632683256
          367A204D31322C3130682D32763268325631307A204D31322C3134682D327632
          68325631347A204D31322C3138682D32763268325631387A204D31322C323268
          2D32763268325632327A204D32302C36682D327632683256367A204D32302C31
          30682D32763268325631307A20202623393B2623393B204D32302C3134682D32
          763268325631347A204D32302C3138682D32763268325631387A204D32302C32
          32682D32763268325632327A222F3E0D0A093C2F673E0D0A3C7061746820636C
          6173733D22426C61636B2220643D224D32372C32483343322E352C322C322C32
          2E352C322C3376323463302C302E352C302E352C312C312C3168323463302E35
          2C302C312D302E352C312D3156334332382C322E352C32372E352C322C32372C
          327A204D32362C3236483456346832325632367A222F3E0D0A3C2F7376673E0D
          0A}
        FileName = 'SVG Images\RichEdit\ViewTableGridlines.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          61626C6550726F706572746965732220786D6C6E733D22687474703A2F2F7777
          772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
          687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
          223070782220793D22307078222076696577426F783D22302030203332203332
          22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
          20302033322033323B2220786D6C3A73706163653D227072657365727665223E
          262331333B262331303B3C7374796C6520747970653D22746578742F63737322
          20786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C
          6C3A233732373237323B7D262331333B262331303B2623393B2E426C75657B66
          696C6C3A233131373744373B7D262331333B262331303B2623393B2E59656C6C
          6F777B66696C6C3A234646423131353B7D262331333B262331303B2623393B2E
          7374307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C6720636C
          6173733D22737430223E0D0A09093C7061746820636C6173733D22426C61636B
          2220643D224D31302C31382E315632324832762D3668342E3263302E322C302E
          352C302E342C302E392C302E372C312E3263302E362C302E362C312E342C302E
          392C322E332C302E3943392E352C31382E322C392E382C31382E312C31302C31
          382E317A204D31322C3330683820202623393B2623393B762D36682D38563330
          7A204D322C33306838762D3648325633307A204D32372E332C31366C2D332C33
          632D302E362C302E362D312E342C312D322E332C3176326838762D36682D3148
          32372E337A204D32322C33306838762D36682D385633307A204D31392E362C31
          3920202623393B2623393B632D302E342D302E342D302E372D312D302E392D31
          2E35632D302E362D302E312D312E312D302E342D312E352D302E39632D302E32
          2D302E322D302E332D302E342D302E352D302E36682D332E394C31322C31362E
          385632326838762D322E374331392E392C31392E322C31392E372C31392E312C
          31392E362C31397A222F3E0D0A093C2F673E0D0A3C7061746820636C6173733D
          2259656C6C6F772220643D224D32392C32682D377630632D312C302D322C302E
          342D322E382C312E314C31362C362E344C382E342C3134632D302E352C302E35
          2D302E352C312E332C302C312E3863302E352C302E352C312E332C302E352C31
          2E382C306C372E372D372E3720202623393B63302E362D302E362C312E322C30
          2C302E362C302E364C31362E322C3131632D302E352C302E352D302E352C312E
          332C302C312E3863302E352C302E352C312E332C302E352C312E382C306C322E
          332D322E3363302E362D302E362C312E322C302C302E362C302E366C2D322E33
          2C322E3320202623393B632D302E352C302E352D302E352C312E332C302C312E
          3873312E332C302E352C312E382C306C322E332D322E3363302E362D302E362C
          312E322C302C302E362C302E364C32312C31352E38632D302E352C302E352D30
          2E352C312E332C302C312E3863302E352C302E352C312E332C302E352C312E38
          2C3020202623393B6C332E362D332E3648323963312E372C302C332D312E342C
          332D3356354333322C332E332C33302E372C322C32392C327A222F3E0D0A3C70
          61746820636C6173733D22426C75652220643D224D362E392C31322E364C3130
          2C392E3556384832763668342E3143362E332C31332E352C362E362C31332C36
          2E392C31322E367A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\TableProperties.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2244
          656C6574655461626C652220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078222076696577426F783D2230203020333220333222207374
          796C653D22656E61626C652D6261636B67726F756E643A6E6577203020302033
          322033323B2220786D6C3A73706163653D227072657365727665223E26233133
          3B262331303B3C7374796C6520747970653D22746578742F6373732220786D6C
          3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A2337
          32373237323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A
          233131373744373B7D262331333B262331303B2623393B2E5265647B66696C6C
          3A234431314331433B7D262331333B262331303B2623393B2E7374307B6F7061
          636974793A302E353B7D3C2F7374796C653E0D0A3C7061746820636C6173733D
          22426C75652220643D224D382C3848305632683856387A204D31382C32682D38
          7636683856327A204D32382C32682D387636683856327A222F3E0D0A3C672063
          6C6173733D22737430223E0D0A09093C7061746820636C6173733D22426C6163
          6B2220643D224D382C31364830762D3668385631367A204D31382C3130682D38
          763668385631307A204D32382C3130682D38763668385631307A204D382C3138
          4830763668385631387A204D31382C3138682D38763668385631387A222F3E0D
          0A093C2F673E0D0A3C706F6C79676F6E20636C6173733D225265642220706F69
          6E74733D2233322C32302033302C31382032362C32322032322C31382032302C
          32302032342C32342032302C32382032322C33302032362C32362033302C3330
          2033322C32382032382C323420222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\DeleteTable.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2244
          656C6574655461626C6543656C6C732220786D6C6E733D22687474703A2F2F77
          77772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D
          22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B222078
          3D223070782220793D22307078222076696577426F783D223020302033322033
          3222207374796C653D22656E61626C652D6261636B67726F756E643A6E657720
          3020302033322033323B2220786D6C3A73706163653D22707265736572766522
          3E262331333B262331303B3C7374796C6520747970653D22746578742F637373
          2220786D6C3A73706163653D227072657365727665223E2E426C61636B7B6669
          6C6C3A233732373237323B7D262331333B262331303B2623393B2E5265647B66
          696C6C3A234431314331433B7D262331333B262331303B2623393B2E7374307B
          6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C6720636C6173733D
          22737430223E0D0A09093C7061746820636C6173733D22426C61636B2220643D
          224D31302C31344832563868385631347A204D33302C38682D38763668385638
          7A204D31302C3648325630683856367A204D32302C30682D387636683856307A
          204D33302C30682D387636683856307A204D31302C3136483276366838563136
          7A204D32302C313620202623393B2623393B682D38763668385631367A204D33
          302C3136682D38763668385631367A222F3E0D0A093C2F673E0D0A3C70617468
          20636C6173733D225265642220643D224D32302C32386C2D342C346C2D342D34
          6832762D34683476344832307A204D32302C38682D387636683856387A222F3E
          0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\DeleteTableCells.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2244
          656C6574655461626C65436F6C756D6E732220786D6C6E733D22687474703A2F
          2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E
          6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B22
          20783D223070782220793D22307078222076696577426F783D22302030203332
          20333222207374796C653D22656E61626C652D6261636B67726F756E643A6E65
          77203020302033322033323B2220786D6C3A73706163653D2270726573657276
          65223E262331333B262331303B3C7374796C6520747970653D22746578742F63
          73732220786D6C3A73706163653D227072657365727665223E2E426C61636B7B
          66696C6C3A233732373237323B7D262331333B262331303B2623393B2E526564
          7B66696C6C3A234431314331433B7D262331333B262331303B2623393B2E7374
          307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C6720636C6173
          733D22737430223E0D0A09093C7061746820636C6173733D22426C61636B2220
          643D224D31302C31344832563868385631347A204D33302C38682D3876366838
          56387A204D31302C3648325630683856367A204D33302C30682D387636683856
          307A204D31302C31364832763668385631367A204D33302C3136682D38763668
          385631367A222F3E0D0A093C2F673E0D0A3C7061746820636C6173733D225265
          642220643D224D32302C32386C2D342C346C2D342D346832762D346834763448
          32307A204D32302C30682D38763232683856307A222F3E0D0A3C2F7376673E0D
          0A}
        FileName = 'SVG Images\RichEdit\DeleteTableColumns.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2244
          656C6574655461626C65526F77732220786D6C6E733D22687474703A2F2F7777
          772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
          687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
          223070782220793D22307078222076696577426F783D22302030203332203332
          22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
          20302033322033323B2220786D6C3A73706163653D227072657365727665223E
          262331333B262331303B3C7374796C6520747970653D22746578742F63737322
          20786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C
          6C3A233732373237323B7D262331333B262331303B2623393B2E5265647B6669
          6C6C3A234431314331433B7D262331333B262331303B2623393B2E7374307B6F
          7061636974793A302E353B7D3C2F7374796C653E0D0A3C6720636C6173733D22
          737430223E0D0A09093C7061746820636C6173733D22426C61636B2220643D22
          4D32302C3130682D38563468385631307A204D33302C34682D38763668385634
          7A204D33302C3232682D38763668385632327A204D32302C3232682D38763668
          385632327A222F3E0D0A093C2F673E0D0A3C7061746820636C6173733D225265
          642220643D224D362C313468347634483676326C2D342D346C342D345631347A
          204D31322C31327638683138762D384831327A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\DeleteTableRows.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2244
          656C6574655461626C652220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078222076696577426F783D2230203020333220333222207374
          796C653D22656E61626C652D6261636B67726F756E643A6E6577203020302033
          322033323B2220786D6C3A73706163653D227072657365727665223E26233133
          3B262331303B3C7374796C6520747970653D22746578742F6373732220786D6C
          3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A2337
          32373237323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A
          233131373744373B7D262331333B262331303B2623393B2E5265647B66696C6C
          3A234431314331433B7D262331333B262331303B2623393B2E7374307B6F7061
          636974793A302E353B7D3C2F7374796C653E0D0A3C7061746820636C6173733D
          22426C75652220643D224D382C3848305632683856387A204D31382C32682D38
          7636683856327A204D32382C32682D387636683856327A222F3E0D0A3C672063
          6C6173733D22737430223E0D0A09093C7061746820636C6173733D22426C6163
          6B2220643D224D382C31364830762D3668385631367A204D31382C3130682D38
          763668385631307A204D32382C3130682D38763668385631307A204D382C3138
          4830763668385631387A204D31382C3138682D38763668385631387A222F3E0D
          0A093C2F673E0D0A3C706F6C79676F6E20636C6173733D225265642220706F69
          6E74733D2233322C32302033302C31382032362C32322032322C31382032302C
          32302032342C32342032302C32382032322C33302032362C32362033302C3330
          2033322C32382032382C323420222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\DeleteTable.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E736572745461626C65526F777341626F76652220786D6C6E733D2268747470
          3A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C
          696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E
          6B2220783D223070782220793D22307078222076696577426F783D2230203020
          333220333222207374796C653D22656E61626C652D6261636B67726F756E643A
          6E6577203020302033322033323B2220786D6C3A73706163653D227072657365
          727665223E262331333B262331303B3C7374796C6520747970653D2274657874
          2F6373732220786D6C3A73706163653D227072657365727665223E2E426C6163
          6B7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E59
          656C6C6F777B66696C6C3A234646423131353B7D262331333B262331303B2623
          393B2E426C75657B66696C6C3A233131373744373B7D262331333B262331303B
          2623393B2E7374307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A
          3C6720636C6173733D22737430223E0D0A09093C7061746820636C6173733D22
          426C61636B2220643D224D31302C31304832563468385631307A204D32302C32
          30682D38763668385632307A204D33302C34682D387636683856347A204D3130
          2C32304832763668385632307A204D33302C3230682D38763668385632307A22
          2F3E0D0A093C2F673E0D0A3C7061746820636C6173733D2259656C6C6F772220
          643D224D33302C3132483276366832385631327A222F3E0D0A3C706F6C79676F
          6E20636C6173733D22426C75652220706F696E74733D2232302C362031362C32
          2031322C362031342C362031342C31302031382C31302031382C3620222F3E0D
          0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertTableRowsAbove.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E736572745461626C65526F777342656C6F772220786D6C6E733D2268747470
          3A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C
          696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E
          6B2220783D223070782220793D22307078222076696577426F783D2230203020
          333220333222207374796C653D22656E61626C652D6261636B67726F756E643A
          6E6577203020302033322033323B2220786D6C3A73706163653D227072657365
          727665223E262331333B262331303B3C7374796C6520747970653D2274657874
          2F6373732220786D6C3A73706163653D227072657365727665223E2E426C6163
          6B7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E59
          656C6C6F777B66696C6C3A234646423131353B7D262331333B262331303B2623
          393B2E426C75657B66696C6C3A233131373744373B7D262331333B262331303B
          2623393B2E7374307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A
          3C6720636C6173733D22737430223E0D0A09093C7061746820636C6173733D22
          426C61636B2220643D224D31302C31304832563468385631307A204D32302C34
          682D387636683856347A204D33302C34682D387636683856347A204D31302C32
          304832763668385632307A204D33302C3230682D38763668385632307A222F3E
          0D0A093C2F673E0D0A3C7061746820636C6173733D2259656C6C6F772220643D
          224D33302C3132483276366832385631327A222F3E0D0A3C706F6C79676F6E20
          636C6173733D22426C75652220706F696E74733D2232302C32342031362C3238
          2031322C32342031342C32342031342C32302031382C32302031382C32342022
          2F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertTableRowsBelow.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E736572745461626C65436F6C756D6E73546F5468654C6566742220786D6C6E
          733D22687474703A2F2F7777772E77332E6F72672F323030302F737667222078
          6D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F3139
          39392F786C696E6B2220783D223070782220793D22307078222076696577426F
          783D2230203020333220333222207374796C653D22656E61626C652D6261636B
          67726F756E643A6E6577203020302033322033323B2220786D6C3A7370616365
          3D227072657365727665223E262331333B262331303B3C7374796C6520747970
          653D22746578742F6373732220786D6C3A73706163653D227072657365727665
          223E2E426C61636B7B66696C6C3A233732373237323B7D262331333B26233130
          3B2623393B2E59656C6C6F777B66696C6C3A234646423131353B7D262331333B
          262331303B2623393B2E426C75657B66696C6C3A233131373744373B7D262331
          333B262331303B2623393B2E7374307B6F7061636974793A302E353B7D3C2F73
          74796C653E0D0A3C6720636C6173733D22737430223E0D0A09093C7061746820
          636C6173733D22426C61636B2220643D224D31302C3130483256346838563130
          7A204D33302C34682D387636683856347A204D33302C3132682D387636683856
          31327A204D33302C3230682D38763668385632307A204D31302C323048327636
          68385632307A222F3E0D0A093C2F673E0D0A3C7061746820636C6173733D2242
          6C75652220643D224D362C313368347634483676326C2D342D346C342D345631
          337A222F3E0D0A3C7265637420783D2231322220793D22342220636C6173733D
          2259656C6C6F77222077696474683D223822206865696768743D223232222F3E
          0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertTableColumnsToTheLeft.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2249
          6E736572745461626C65436F6C756D6E73546F54686552696768742220786D6C
          6E733D22687474703A2F2F7777772E77332E6F72672F323030302F7376672220
          786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F31
          3939392F786C696E6B2220783D223070782220793D2230707822207669657742
          6F783D2230203020333220333222207374796C653D22656E61626C652D626163
          6B67726F756E643A6E6577203020302033322033323B2220786D6C3A73706163
          653D227072657365727665223E262331333B262331303B3C7374796C65207479
          70653D22746578742F6373732220786D6C3A73706163653D2270726573657276
          65223E2E426C61636B7B66696C6C3A233732373237323B7D262331333B262331
          303B2623393B2E59656C6C6F777B66696C6C3A234646423131353B7D26233133
          3B262331303B2623393B2E426C75657B66696C6C3A233131373744373B7D2623
          31333B262331303B2623393B2E7374307B6F7061636974793A302E353B7D3C2F
          7374796C653E0D0A3C6720636C6173733D22737430223E0D0A09093C70617468
          20636C6173733D22426C61636B2220643D224D31302C31304832563468385631
          307A204D33302C34682D387636683856347A204D31302C313248327636683856
          31327A204D33302C3230682D38763668385632307A204D31302C323048327636
          68385632307A222F3E0D0A093C2F673E0D0A3C7061746820636C6173733D2242
          6C75652220643D224D32362C3133682D347634683476326C342D346C2D342D34
          5631337A222F3E0D0A3C7265637420783D2231322220793D22342220636C6173
          733D2259656C6C6F77222077696474683D223822206865696768743D22323222
          2F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\InsertTableColumnsToTheRight.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224D
          657267655F43656C6C732220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078222076696577426F783D2230203020333220333222207374
          796C653D22656E61626C652D6261636B67726F756E643A6E6577203020302033
          322033323B2220786D6C3A73706163653D227072657365727665223E26233133
          3B262331303B3C7374796C6520747970653D22746578742F6373732220786D6C
          3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A2337
          32373237323B7D262331333B262331303B2623393B2E477265656E7B66696C6C
          3A233033394332333B7D262331333B262331303B2623393B2E7374307B6F7061
          636974793A302E353B7D3C2F7374796C653E0D0A3C6720636C6173733D227374
          30223E0D0A09093C7061746820636C6173733D22426C61636B2220643D224D32
          322C3068387636682D3856307A204D31322C307636683856304831327A204D31
          302C365630483276364831307A204D31302C31345638483276364831307A204D
          31302C3232762D36483276364831307A204D33302C3330762D36682D38763648
          33307A20202623393B2623393B204D32302C3330762D36682D3876364832307A
          204D31302C3330762D36483276364831307A222F3E0D0A093C2F673E0D0A3C72
          65637420783D2231322220793D22382220636C6173733D22477265656E222077
          696474683D22313822206865696768743D223134222F3E0D0A3C2F7376673E0D
          0A}
        FileName = 'SVG Images\Alignment\MergeCells.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          706C69745461626C6543656C6C732220786D6C6E733D22687474703A2F2F7777
          772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
          687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
          223070782220793D22307078222076696577426F783D22302030203332203332
          22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
          20302033322033323B2220786D6C3A73706163653D227072657365727665223E
          262331333B262331303B3C7374796C6520747970653D22746578742F63737322
          20786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C
          6C3A233732373237323B7D262331333B262331303B2623393B2E477265656E7B
          66696C6C3A233033394332333B7D262331333B262331303B2623393B2E737430
          7B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C6720636C617373
          3D22737430223E0D0A09093C7061746820636C6173733D22426C61636B222064
          3D224D31302C3648325630683856367A204D32302C30682D387636683856307A
          204D33302C30682D387636683856307A204D31302C3848327636683856387A20
          4D31302C31364832763668385631367A204D31302C3234483276366838563234
          7A204D32302C323420202623393B2623393B682D38763668385632347A204D33
          302C3234682D38763668385632347A222F3E0D0A093C2F673E0D0A3C70617468
          20636C6173733D22477265656E2220643D224D32302C3134682D385638683856
          31347A204D33302C38682D387636683856387A204D33302C3136682D38763668
          385631367A204D32302C3136682D38763668385631367A222F3E0D0A3C2F7376
          673E0D0A}
        FileName = 'SVG Images\RichEdit\SplitTableCells.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          706C69745461626C652220786D6C6E733D22687474703A2F2F7777772E77332E
          6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
          2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
          20793D22307078222076696577426F783D223020302033322033322220737479
          6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
          2033323B2220786D6C3A73706163653D227072657365727665223E262331333B
          262331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A
          73706163653D227072657365727665223E2E426C61636B7B66696C6C3A233732
          373237323B7D262331333B262331303B2623393B2E7374307B6F706163697479
          3A302E353B7D3C2F7374796C653E0D0A3C672069643D2253706C69745461626C
          655F315F2220636C6173733D22737430223E0D0A09093C7061746820636C6173
          733D22426C61636B2220643D224D31302C3848327636683856387A204D32302C
          38682D387636683856387A204D33302C38682D387636683856387A204D31302C
          3048327636683856307A204D32302C30682D387636683856307A204D33302C30
          682D387636683856307A204D33302C3138682D3820202623393B2623393B7636
          68385631387A204D32302C3138682D38763668385631387A204D31302C313848
          32763668385631387A204D31302C32364832763668385632367A204D32302C32
          36682D38763668385632367A204D33302C3236682D38763668385632367A222F
          3E0D0A093C2F673E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\SplitTable.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          61626C654175746F466974436F6E74656E74732220786D6C6E733D2268747470
          3A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C
          696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E
          6B2220783D223070782220793D22307078222076696577426F783D2230203020
          333220333222207374796C653D22656E61626C652D6261636B67726F756E643A
          6E6577203020302033322033323B2220786D6C3A73706163653D227072657365
          727665223E262331333B262331303B3C7374796C6520747970653D2274657874
          2F6373732220786D6C3A73706163653D227072657365727665223E2E426C6163
          6B7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E42
          6C75657B66696C6C3A233131373744373B7D262331333B262331303B2623393B
          2E7374307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C706174
          6820636C6173733D22426C75652220643D224D31302C32324832762D36683856
          32327A204D32302C3136682D38763668385631367A204D33302C3136682D3876
          3668385631367A222F3E0D0A3C6720636C6173733D22737430223E0D0A09093C
          7061746820636C6173733D22426C61636B2220643D224D31302C33304832762D
          3668385633307A204D32302C3234682D38763668385632347A204D33302C3234
          682D38763668385632347A204D342C3868347632483476344832762D34563856
          34683256387A204D32382C347634682D347632683476346832762D3456382020
          2623393B2623393B56344832387A222F3E0D0A093C2F673E0D0A3C706F6C7967
          6F6E20636C6173733D22426C61636B2220706F696E74733D2232302E372C342E
          372032322C362032322C322031382C322031392E332C332E332031362C362E36
          2031322E372C332E332031342C322031302C322031302C362031312E332C342E
          372031342E362C382031312E332C31312E332031302C31302020202623393B31
          302C31342031342C31342031322E372C31322E372031362C392E342031392E33
          2C31322E372031382C31342032322C31342032322C31302032302E372C31312E
          332031372E342C3820222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\TableAutoFitContents.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          61626C654175746F466974436F6E74656E74732220786D6C6E733D2268747470
          3A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C
          696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E
          6B2220783D223070782220793D22307078222076696577426F783D2230203020
          333220333222207374796C653D22656E61626C652D6261636B67726F756E643A
          6E6577203020302033322033323B2220786D6C3A73706163653D227072657365
          727665223E262331333B262331303B3C7374796C6520747970653D2274657874
          2F6373732220786D6C3A73706163653D227072657365727665223E2E426C6163
          6B7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E42
          6C75657B66696C6C3A233131373744373B7D262331333B262331303B2623393B
          2E7374307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C706174
          6820636C6173733D22426C75652220643D224D31302C32324832762D36683856
          32327A204D32302C3136682D38763668385631367A204D33302C3136682D3876
          3668385631367A222F3E0D0A3C6720636C6173733D22737430223E0D0A09093C
          7061746820636C6173733D22426C61636B2220643D224D31302C33304832762D
          3668385633307A204D32302C3234682D38763668385632347A204D33302C3234
          682D38763668385632347A204D342C3868347632483476344832762D34563856
          34683256387A204D32382C347634682D347632683476346832762D3456382020
          2623393B2623393B56344832387A222F3E0D0A093C2F673E0D0A3C706F6C7967
          6F6E20636C6173733D22426C61636B2220706F696E74733D2232302E372C342E
          372032322C362032322C322031382C322031392E332C332E332031362C362E36
          2031322E372C332E332031342C322031302C322031302C362031312E332C342E
          372031342E362C382031312E332C31312E332031302C31302020202623393B31
          302C31342031342C31342031322E372C31322E372031362C392E342031392E33
          2C31322E372031382C31342032322C31342032322C31302032302E372C31312E
          332031372E342C3820222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\TableAutoFitContents.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          61626C654175746F46697457696E646F772220786D6C6E733D22687474703A2F
          2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E
          6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B22
          20783D223070782220793D22307078222076696577426F783D22302030203332
          20333222207374796C653D22656E61626C652D6261636B67726F756E643A6E65
          77203020302033322033323B2220786D6C3A73706163653D2270726573657276
          65223E262331333B262331303B3C7374796C6520747970653D22746578742F63
          73732220786D6C3A73706163653D227072657365727665223E2E426C61636B7B
          66696C6C3A233732373237323B7D262331333B262331303B2623393B2E426C75
          657B66696C6C3A233131373744373B7D262331333B262331303B2623393B2E73
          74307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C7061746820
          636C6173733D22426C75652220643D224D31302C32324832762D366838563232
          7A204D32302C3136682D38763668385631367A204D33302C3136682D38763668
          385631367A222F3E0D0A3C6720636C6173733D22737430223E0D0A09093C7061
          746820636C6173733D22426C61636B2220643D224D31302C33304832762D3668
          385633307A204D32302C3234682D38763668385632347A204D33302C3234682D
          38763668385632347A204D342C3868347632483476344832762D345638563468
          3256387A204D32382C347634682D347632683476346832762D34563820202623
          393B2623393B56344832387A222F3E0D0A093C2F673E0D0A3C7061746820636C
          6173733D22426C61636B2220643D224D31322E362C392E31632D302E382C302D
          312E342D302E322D312E392D302E374331302E322C382C31302C372E342C3130
          2C362E3663302D302E382C302E322D312E352C302E372D312E3963302E352D30
          2E352C312E322D302E372C322D302E3720202623393B63302E382C302C312E34
          2C302E322C312E392C302E3663302E342C302E342C302E372C312C302E372C31
          2E3863302C302E382D302E322C312E342D302E372C312E394331342C382E382C
          31332E342C392E312C31322E362C392E317A204D32302C346C2D362E322C3130
          4831326C362E322D31304832307A20202623393B204D31322E372C352E32632D
          302E372C302D312E312C302E352D312E312C312E3463302C302E392C302E332C
          312E332C312C312E3363302E372C302C312E312D302E352C312E312D312E3443
          31332E372C352E362C31332E342C352E322C31322E372C352E327A204D31392E
          332C313420202623393B632D302E382C302D312E342D302E322D312E392D302E
          37632D302E352D302E342D302E372D312D302E372D312E3863302D302E382C30
          2E322D312E352C302E372D312E3973312E322D302E372C322D302E3763302E38
          2C302C312E342C302E322C312E392C302E3673302E372C312C302E372C312E38
          20202623393B63302C302E382D302E322C312E342D302E372C312E395332302E
          312C31342C31392E332C31347A204D31392E342C31302E31632D302E372C302D
          312E312C302E352D312E312C312E3463302C302E392C302E342C312E332C312E
          312C312E3363302E372C302C312E312D302E352C312E312D312E342020262339
          3B63302D302E342D302E312D302E372D302E332D314332302C31302E322C3139
          2E372C31302E312C31392E342C31302E317A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\TableAutoFitWindow.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          61626C654669786564436F6C756D6E57696474682220786D6C6E733D22687474
          703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A78
          6C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C69
          6E6B2220783D223070782220793D22307078222076696577426F783D22302030
          20333220333222207374796C653D22656E61626C652D6261636B67726F756E64
          3A6E6577203020302033322033323B2220786D6C3A73706163653D2270726573
          65727665223E262331333B262331303B3C7374796C6520747970653D22746578
          742F6373732220786D6C3A73706163653D227072657365727665223E2E426C61
          636B7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E
          426C75657B66696C6C3A233131373744373B7D262331333B262331303B262339
          3B2E7374307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C7061
          746820636C6173733D22426C75652220643D224D31302C32324832762D366838
          5632327A204D32302C3136682D38763668385631367A204D33302C3136682D38
          763668385631367A222F3E0D0A3C6720636C6173733D22737430223E0D0A0909
          3C7061746820636C6173733D22426C61636B2220643D224D31302C3330483276
          2D3668385633307A204D32302C3234682D38763668385632347A204D33302C32
          34682D38763668385632347A204D342C3868347632483476344832762D345638
          5634683256387A204D32382C347634682D347632683476346832762D34563820
          202623393B2623393B56344832387A222F3E0D0A093C2F673E0D0A3C70617468
          20636C6173733D22426C61636B2220643D224D32312C36682D31563363302D31
          2E372D312E332D332D332D33682D32632D312E372C302D332C312E332D332C33
          7633682D31632D302E362C302D312C302E342D312C31763663302C302E362C30
          2E342C312C312C3168313063302E362C302C312D302E342C312D312020262339
          3B56374332322C362E342C32312E362C362C32312C367A204D31342C3363302D
          302E362C302E342D312C312D31683263302E362C302C312C302E342C312C3176
          33682D3456337A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\TableFixedColumnWidth.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E546F704C6566742220786D6C6E733D22687474703A2F2F7777772E77
          332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474
          703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070
          782220793D22307078222076696577426F783D22302030203332203332222073
          74796C653D22656E61626C652D6261636B67726F756E643A6E65772030203020
          33322033323B2220786D6C3A73706163653D227072657365727665223E262331
          333B262331303B3C7374796C6520747970653D22746578742F6373732220786D
          6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A23
          3732373237323B7D262331333B262331303B2623393B2E426C75657B66696C6C
          3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C6173733D
          22426C61636B2220643D224D32392C30483143302E352C302C302C302E352C30
          2C3176323863302C302E352C302E352C312C312C3168323863302E352C302C31
          2D302E352C312D3156314333302C302E352C32392E352C302C32392C307A204D
          32382C3238483256326832365632387A222F3E0D0A3C7061746820636C617373
          3D22426C75652220643D224D31342C344834763268313056347A204D32302C38
          4834763268313656387A204D31342C3132483476326831305631327A222F3E0D
          0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\AlignTopLeft.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E546F7043656E7465722220786D6C6E733D22687474703A2F2F777777
          2E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268
          7474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22
          3070782220793D22307078222076696577426F783D2230203020333220333222
          207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
          302033322033323B2220786D6C3A73706163653D227072657365727665223E26
          2331333B262331303B3C7374796C6520747970653D22746578742F6373732220
          786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C
          3A233732373237323B7D262331333B262331303B2623393B2E426C75657B6669
          6C6C3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C6173
          733D22426C61636B2220643D224D32392C30483143302E352C302C302C302E35
          2C302C3176323863302C302E352C302E352C312C312C3168323863302E352C30
          2C312D302E352C312D3156314333302C302E352C32392E352C302C32392C307A
          204D32382C3238483256326832365632387A222F3E0D0A3C7061746820636C61
          73733D22426C75652220643D224D32302C34483130763268313056347A204D32
          342C384836763268313856387A204D32302C313248313076326831305631327A
          222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\AlignTopCenter.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E546F7052696768742220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D226874
          74703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230
          70782220793D22307078222076696577426F783D223020302033322033322220
          7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
          2033322033323B2220786D6C3A73706163653D227072657365727665223E2623
          31333B262331303B3C7374796C6520747970653D22746578742F637373222078
          6D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E426C75657B66696C
          6C3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C617373
          3D22426C61636B2220643D224D32392C30483143302E352C302C302C302E352C
          302C3176323863302C302E352C302E352C312C312C3168323863302E352C302C
          312D302E352C312D3156314333302C302E352C32392E352C302C32392C307A20
          4D32382C3238483256326832365632387A222F3E0D0A3C7061746820636C6173
          733D22426C75652220643D224D32362C34483136763268313056347A204D3236
          2C38483130763268313656387A204D32362C313248313676326831305631327A
          222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\AlignTopRight.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E4D6964646C654C6566742220786D6C6E733D22687474703A2F2F7777
          772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
          687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
          223070782220793D22307078222076696577426F783D22302030203332203332
          22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
          20302033322033323B2220786D6C3A73706163653D227072657365727665223E
          262331333B262331303B3C7374796C6520747970653D22746578742F63737322
          20786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C
          6C3A233732373237323B7D262331333B262331303B2623393B2E426C75657B66
          696C6C3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C61
          73733D22426C61636B2220643D224D32392C30483143302E352C302C302C302E
          352C302C3176323863302C302E352C302E352C312C312C3168323863302E352C
          302C312D302E352C312D3156314333302C302E352C32392E352C302C32392C30
          7A204D32382C3238483256326832365632387A222F3E0D0A3C7061746820636C
          6173733D22426C75652220643D224D31342C3130483476326831305631307A20
          4D32302C3134483476326831365631347A204D31342C31384834763268313056
          31387A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\AlignMiddleLeft.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E4D6964646C6543656E7465722220786D6C6E733D22687474703A2F2F
          7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B
          3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220
          783D223070782220793D22307078222076696577426F783D2230203020333220
          333222207374796C653D22656E61626C652D6261636B67726F756E643A6E6577
          203020302033322033323B2220786D6C3A73706163653D227072657365727665
          223E262331333B262331303B3C7374796C6520747970653D22746578742F6373
          732220786D6C3A73706163653D227072657365727665223E2E426C61636B7B66
          696C6C3A233732373237323B7D262331333B262331303B2623393B2E426C7565
          7B66696C6C3A233131373744373B7D3C2F7374796C653E0D0A3C706174682063
          6C6173733D22426C61636B2220643D224D32392C30483143302E352C302C302C
          302E352C302C3176323863302C302E352C302E352C312C312C3168323863302E
          352C302C312D302E352C312D3156314333302C302E352C32392E352C302C3239
          2C307A204D32382C3238483256326832365632387A222F3E0D0A3C7061746820
          636C6173733D22426C75652220643D224D32302C313048313076326831305631
          307A204D32342C3134483676326831385631347A204D32302C31384831307632
          6831305631387A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\AlignMiddleCenter.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E4D6964646C6552696768742220786D6C6E733D22687474703A2F2F77
          77772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D
          22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B222078
          3D223070782220793D22307078222076696577426F783D223020302033322033
          3222207374796C653D22656E61626C652D6261636B67726F756E643A6E657720
          3020302033322033323B2220786D6C3A73706163653D22707265736572766522
          3E262331333B262331303B3C7374796C6520747970653D22746578742F637373
          2220786D6C3A73706163653D227072657365727665223E2E426C61636B7B6669
          6C6C3A233732373237323B7D262331333B262331303B2623393B2E426C75657B
          66696C6C3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C
          6173733D22426C61636B2220643D224D32392C30483143302E352C302C302C30
          2E352C302C3176323863302C302E352C302E352C312C312C3168323863302E35
          2C302C312D302E352C312D3156314333302C302E352C32392E352C302C32392C
          307A204D32382C3238483256326832365632387A222F3E0D0A3C706174682063
          6C6173733D22426C75652220643D224D32362C31304831367632683130563130
          7A204D32362C313448313076326831365631347A204D32362C31384831367632
          6831305631387A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\AlignMiddleRight.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E426F74746F6D4C6566742220786D6C6E733D22687474703A2F2F7777
          772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
          687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
          223070782220793D22307078222076696577426F783D22302030203332203332
          22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
          20302033322033323B2220786D6C3A73706163653D227072657365727665223E
          262331333B262331303B3C7374796C6520747970653D22746578742F63737322
          20786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C
          6C3A233732373237323B7D262331333B262331303B2623393B2E426C75657B66
          696C6C3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C61
          73733D22426C61636B2220643D224D32392C30483143302E352C302C302C302E
          352C302C3176323863302C302E352C302E352C312C312C3168323863302E352C
          302C312D302E352C312D3156314333302C302E352C32392E352C302C32392C30
          7A204D32382C3238483256326832365632387A222F3E0D0A3C7061746820636C
          6173733D22426C75652220643D224D31342C3136483476326831305631367A20
          4D32302C3230483476326831365632307A204D31342C32344834763268313056
          32347A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\AlignBottomLeft.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E426F74746F6D43656E7465722220786D6C6E733D22687474703A2F2F
          7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B
          3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220
          783D223070782220793D22307078222076696577426F783D2230203020333220
          333222207374796C653D22656E61626C652D6261636B67726F756E643A6E6577
          203020302033322033323B2220786D6C3A73706163653D227072657365727665
          223E262331333B262331303B3C7374796C6520747970653D22746578742F6373
          732220786D6C3A73706163653D227072657365727665223E2E426C61636B7B66
          696C6C3A233732373237323B7D262331333B262331303B2623393B2E426C7565
          7B66696C6C3A233131373744373B7D3C2F7374796C653E0D0A3C706174682063
          6C6173733D22426C61636B2220643D224D32392C30483143302E352C302C302C
          302E352C302C3176323863302C302E352C302E352C312C312C3168323863302E
          352C302C312D302E352C312D3156314333302C302E352C32392E352C302C3239
          2C307A204D32382C3238483256326832365632387A222F3E0D0A3C7061746820
          636C6173733D22426C75652220643D224D32302C313648313076326831305631
          367A204D32342C3230483676326831385632307A204D32302C32344831307632
          6831305632347A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\AlignBottomCenter.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E426F74746F6D52696768742220786D6C6E733D22687474703A2F2F77
          77772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D
          22687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B222078
          3D223070782220793D22307078222076696577426F783D223020302033322033
          3222207374796C653D22656E61626C652D6261636B67726F756E643A6E657720
          3020302033322033323B2220786D6C3A73706163653D22707265736572766522
          3E262331333B262331303B3C7374796C6520747970653D22746578742F637373
          2220786D6C3A73706163653D227072657365727665223E2E426C61636B7B6669
          6C6C3A233732373237323B7D262331333B262331303B2623393B2E426C75657B
          66696C6C3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C
          6173733D22426C61636B2220643D224D32392C30483143302E352C302C302C30
          2E352C302C3176323863302C302E352C302E352C312C312C3168323863302E35
          2C302C312D302E352C312D3156314333302C302E352C32392E352C302C32392C
          307A204D32382C3238483256326832365632387A222F3E0D0A3C706174682063
          6C6173733D22426C75652220643D224D32362C31364831367632683130563136
          7A204D32362C323048313076326831365632307A204D32362C32344831367632
          6831305632347A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\AlignBottomRight.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
          6F726D61745F41735F5461626C652220786D6C6E733D22687474703A2F2F7777
          772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
          687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
          223070782220793D22307078222076696577426F783D22302030203332203332
          22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
          20302033322033323B2220786D6C3A73706163653D227072657365727665223E
          262331333B262331303B3C7374796C6520747970653D22746578742F63737322
          20786D6C3A73706163653D227072657365727665223E2E59656C6C6F777B6669
          6C6C3A234646423131353B7D262331333B262331303B2623393B2E426C61636B
          7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E5265
          647B66696C6C3A234431314331433B7D262331333B262331303B2623393B2E42
          6C75657B66696C6C3A233131373744373B7D262331333B262331303B2623393B
          2E7374307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C706174
          6820636C6173733D22426C75652220643D224D31302C313268387636682D3856
          31327A204D31302C347636683856344831307A204D382C313056344830763648
          387A204D382C3138762D364830763648387A222F3E0D0A3C6720636C6173733D
          22737430223E0D0A09093C7061746820636C6173733D22426C61636B2220643D
          224D31302C32352E3463312D312E352C322E322D322E392C342D332E3363302E
          312D302E372C302E342D312E332C302E382D312E386C302E332D302E33483130
          5632352E347A204D32302C34763668352E326C312E312D312E3120202623393B
          2623393B4332362E382C382E342C32372E342C382E312C32382C385634483230
          7A204D32302C313276332E326C332E322D332E324832307A204D302C32366838
          762D3648305632367A204D32382C3236762D352E324C32322E382C3236483238
          7A222F3E0D0A093C2F673E0D0A3C7061746820636C6173733D22526564222064
          3D224D32332C32336C382E372D382E3763302E342D302E342C302E342D312C30
          2D312E336C2D322E372D322E37632D302E342D302E342D312D302E342D312E33
          2C304C31392C31394C32332C32337A222F3E0D0A3C7061746820636C6173733D
          22426C61636B2220643D224D31382C32306C2D312E372C312E37632D302E342C
          302E342D302E342C312C302C312E336C322E372C322E3763302E342C302E342C
          312C302E342C312E332C304C32322C32344C31382C32307A222F3E0D0A3C7061
          746820636C6173733D2259656C6C6F772220643D224D31352C323463332C332C
          302C302C332C33632D332C352D362C352D31302C354331312C32392C31312E38
          2C32342C31352C32347A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Actions\FormatAsTable.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224F
          7574736964655F426F726465722220786D6C6E733D22687474703A2F2F777777
          2E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268
          7474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22
          3070782220793D22307078222076696577426F783D2230203020333220333222
          207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
          302033322033323B2220786D6C3A73706163653D227072657365727665223E26
          2331333B262331303B3C7374796C6520747970653D22746578742F6373732220
          786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C
          3A233732373237323B7D262331333B262331303B2623393B2E7374307B6F7061
          636974793A302E353B7D3C2F7374796C653E0D0A3C6720636C6173733D227374
          30223E0D0A09093C7061746820636C6173733D22426C61636B2220643D224D31
          342C3868325636682D3256387A204D31342C31326832762D32682D325631327A
          204D31342C31366832762D32682D325631367A204D31342C32306832762D3268
          2D325632307A204D31342C32346832762D32682D325632347A204D31382C3136
          6832762D3220202623393B2623393B682D325631367A204D32322C3136683276
          2D32682D325631367A204D31302C31366832762D32682D325631367A204D362C
          31366832762D3248365631367A222F3E0D0A093C2F673E0D0A3C706174682063
          6C6173733D22426C61636B2220643D224D322C32763236683236563248327A20
          4D32362C3236483456346832325632367A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\BordersOutside.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2242
          6F74746F6D5F426F726465722220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D226874
          74703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230
          70782220793D22307078222076696577426F783D223020302033322033322220
          7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
          2033322033323B2220786D6C3A73706163653D227072657365727665223E2623
          31333B262331303B3C7374796C6520747970653D22746578742F637373222078
          6D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E7374307B6F706163
          6974793A302E353B7D3C2F7374796C653E0D0A3C6720636C6173733D22737430
          223E0D0A09093C7061746820636C6173733D22426C61636B2220643D224D322C
          3268327632483256327A204D362C3468325632483656347A204D31302C346832
          5632682D3256347A204D31342C3468325632682D3256347A204D31382C346832
          5632682D3256347A204D32322C3468325632682D3256347A204D32362C327632
          6832563220202623393B2623393B4832367A204D32362C3868325636682D3256
          387A204D32362C31326832762D32682D325631327A204D32362C31366832762D
          32682D325631367A204D32362C32306832762D32682D325632307A204D32362C
          32346832762D32682D325632347A204D322C32346832762D3248325632347A20
          4D322C32306832762D32483220202623393B2623393B5632307A204D322C3136
          6832762D3248325631367A204D322C31326832762D3248325631327A204D322C
          3868325636483256387A204D31342C3868325636682D3256387A204D31342C31
          326832762D32682D325631327A204D31342C31366832762D32682D325631367A
          204D31342C32306832762D32682D325632307A20202623393B2623393B204D31
          342C32346832762D32682D325632347A204D31382C31366832762D32682D3256
          31367A204D32322C31366832762D32682D325631367A204D31302C3136683276
          2D32682D325631367A204D362C31366832762D3248365631367A222F3E0D0A09
          3C2F673E0D0A3C7265637420783D22322220793D2232362220636C6173733D22
          426C61636B222077696474683D22323622206865696768743D2232222F3E0D0A
          3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\BorderBottom.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          6F705F426F726465722220786D6C6E733D22687474703A2F2F7777772E77332E
          6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A
          2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230707822
          20793D22307078222076696577426F783D223020302033322033322220737479
          6C653D22656E61626C652D6261636B67726F756E643A6E657720302030203332
          2033323B2220786D6C3A73706163653D227072657365727665223E262331333B
          262331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A
          73706163653D227072657365727665223E2E426C61636B7B66696C6C3A233732
          373237323B7D262331333B262331303B2623393B2E7374307B6F706163697479
          3A302E353B7D3C2F7374796C653E0D0A3C6720636C6173733D22737430223E0D
          0A09093C7061746820636C6173733D22426C61636B2220643D224D32362C3868
          325636682D3256387A204D32362C31326832762D32682D325631327A204D3236
          2C31366832762D32682D325631367A204D32362C32306832762D32682D325632
          307A204D32362C32346832762D32682D325632347A204D32362C32386832762D
          3220202623393B2623393B682D325632387A204D32322C32386832762D32682D
          325632387A204D31382C32386832762D32682D325632387A204D31342C323868
          32762D32682D325632387A204D31302C32386832762D32682D325632387A204D
          362C32386832762D3248365632387A204D322C32386832762D3248325632387A
          204D322C3234683220202623393B2623393B762D3248325632347A204D322C32
          306832762D3248325632307A204D322C31366832762D3248325631367A204D32
          2C31326832762D3248325631327A204D322C3868325636483256387A204D3134
          2C3868325636682D3256387A204D31342C31326832762D32682D325631327A20
          4D31342C31366832762D32682D3220202623393B2623393B5631367A204D3134
          2C32306832762D32682D325632307A204D31342C32346832762D32682D325632
          347A204D31382C31366832762D32682D325631367A204D32322C31366832762D
          32682D325631367A204D31302C31366832762D32682D325631367A204D362C31
          366832762D3248365631367A222F3E0D0A093C2F673E0D0A3C7265637420783D
          22322220793D22322220636C6173733D22426C61636B222077696474683D2232
          3622206865696768743D2232222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\BorderTop.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          6566745F426F726465722220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078222076696577426F783D2230203020333220333222207374
          796C653D22656E61626C652D6261636B67726F756E643A6E6577203020302033
          322033323B2220786D6C3A73706163653D227072657365727665223E26233133
          3B262331303B3C7374796C6520747970653D22746578742F6373732220786D6C
          3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A2337
          32373237323B7D262331333B262331303B2623393B2E7374307B6F7061636974
          793A302E353B7D3C2F7374796C653E0D0A3C6720636C6173733D22737430223E
          0D0A09093C7061746820636C6173733D22426C61636B2220643D224D362C3468
          325632483656347A204D31302C3468325632682D3256347A204D31342C346832
          5632682D3256347A204D31382C3468325632682D3256347A204D32322C346832
          5632682D3256347A204D32362C327632683256324832367A204D32362C386832
          563620202623393B2623393B682D3256387A204D32362C31326832762D32682D
          325631327A204D32362C31366832762D32682D325631367A204D32362C323068
          32762D32682D325632307A204D32362C32346832762D32682D325632347A204D
          32362C32386832762D32682D325632387A204D32322C32386832762D32682D32
          5632387A20202623393B2623393B204D31382C32386832762D32682D32563238
          7A204D31342C32386832762D32682D325632387A204D31302C32386832762D32
          682D325632387A204D362C32386832762D3248365632387A204D31342C386832
          5636682D3256387A204D31342C31326832762D32682D325631327A204D31342C
          31366832762D32682D3220202623393B2623393B5631367A204D31342C323068
          32762D32682D325632307A204D31342C32346832762D32682D325632347A204D
          31382C31366832762D32682D325631367A204D32322C31366832762D32682D32
          5631367A204D31302C31366832762D32682D325631367A204D362C3136683276
          2D3248365631367A222F3E0D0A093C2F673E0D0A3C7265637420783D22322220
          793D22322220636C6173733D22426C61636B222077696474683D223222206865
          696768743D223236222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\BorderLeft.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2252
          696768745F426F726465722220786D6C6E733D22687474703A2F2F7777772E77
          332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474
          703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070
          782220793D22307078222076696577426F783D22302030203332203332222073
          74796C653D22656E61626C652D6261636B67726F756E643A6E65772030203020
          33322033323B2220786D6C3A73706163653D227072657365727665223E262331
          333B262331303B3C7374796C6520747970653D22746578742F6373732220786D
          6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A23
          3732373237323B7D262331333B262331303B2623393B2E7374307B6F70616369
          74793A302E353B7D3C2F7374796C653E0D0A3C6720636C6173733D2273743022
          3E0D0A09093C7061746820636C6173733D22426C61636B2220643D224D322C32
          68327632483256327A204D362C3468325632483656347A204D31302C34683256
          32682D3256347A204D31342C3468325632682D3256347A204D31382C34683256
          32682D3256347A204D32322C3468325632682D3256347A204D32322C32386832
          762D3220202623393B2623393B682D325632387A204D31382C32386832762D32
          682D325632387A204D31342C32386832762D32682D325632387A204D31302C32
          386832762D32682D325632387A204D362C32386832762D3248365632387A204D
          322C32386832762D3248325632387A204D322C32346832762D3248325632347A
          204D322C32306832762D3220202623393B2623393B48325632307A204D322C31
          366832762D3248325631367A204D322C31326832762D3248325631327A204D32
          2C3868325636483256387A204D31342C3868325636682D3256387A204D31342C
          31326832762D32682D325631327A204D31342C31366832762D32682D32563136
          7A204D31342C32306832762D32682D3256323020202623393B2623393B7A204D
          31342C32346832762D32682D325632347A204D31382C31366832762D32682D32
          5631367A204D32322C31366832762D32682D325631367A204D31302C31366832
          762D32682D325631367A204D362C31366832762D3248365631367A222F3E0D0A
          093C2F673E0D0A3C7265637420783D2232362220793D22322220636C6173733D
          22426C61636B222077696474683D223222206865696768743D223236222F3E0D
          0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\BorderRight.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224E
          6F5F626F726465722220786D6C6E733D22687474703A2F2F7777772E77332E6F
          72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
          2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
          793D22307078222076696577426F783D2230203020333220333222207374796C
          653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
          33323B2220786D6C3A73706163653D227072657365727665223E262331333B26
          2331303B3C7374796C6520747970653D22746578742F6373732220786D6C3A73
          706163653D227072657365727665223E2E426C61636B7B66696C6C3A23373237
          3237323B7D262331333B262331303B2623393B2E7374307B6F7061636974793A
          302E353B7D3C2F7374796C653E0D0A3C6720636C6173733D22737430223E0D0A
          09093C7061746820636C6173733D22426C61636B2220643D224D322C32683276
          32483256327A204D362C3468325632483656347A204D31302C3468325632682D
          3256347A204D31342C3468325632682D3256347A204D31382C3468325632682D
          3256347A204D32322C3468325632682D3256347A204D32362C32763268325632
          20202623393B2623393B4832367A204D32362C3868325636682D3256387A204D
          32362C31326832762D32682D325631327A204D32362C31366832762D32682D32
          5631367A204D32362C32306832762D32682D325632307A204D32362C32346832
          762D32682D325632347A204D32362C32386832762D32682D325632387A204D32
          322C3238683220202623393B2623393B762D32682D325632387A204D31382C32
          386832762D32682D325632387A204D31342C32386832762D32682D325632387A
          204D31302C32386832762D32682D325632387A204D362C32386832762D324836
          5632387A204D322C32386832762D3248325632387A204D322C32346832762D32
          48325632347A204D322C3230683220202623393B2623393B762D324832563230
          7A204D322C31366832762D3248325631367A204D322C31326832762D32483256
          31327A204D322C3868325636483256387A204D31342C3868325636682D325638
          7A204D31342C31326832762D32682D325631327A204D31342C31366832762D32
          682D325631367A204D31342C32306832762D32682D3220202623393B2623393B
          5632307A204D31342C32346832762D32682D325632347A204D31382C31366832
          762D32682D325631367A204D32322C31366832762D32682D325631367A204D31
          302C31366832762D32682D325631367A204D362C31366832762D324836563136
          7A222F3E0D0A093C2F673E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\BorderNone.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C6C5F426F72646572732220786D6C6E733D22687474703A2F2F7777772E7733
          2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
          3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
          2220793D22307078222076696577426F783D2230203020333220333222207374
          796C653D22656E61626C652D6261636B67726F756E643A6E6577203020302033
          322033323B2220786D6C3A73706163653D227072657365727665223E26233133
          3B262331303B3C7374796C6520747970653D22746578742F637373223E2E426C
          61636B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C706174
          6820636C6173733D22426C61636B2220643D224D322C32763276323468323656
          3136762D325634563248327A204D31342C34763130483456344831347A204D34
          2C323656313668313076313048347A204D32362C323648313656313668313056
          32367A204D32362C313448313656346831305631347A222F3E0D0A3C2F737667
          3E0D0A}
        FileName = 'SVG Images\RichEdit\BordersAll.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224F
          7574736964655F426F726465722220786D6C6E733D22687474703A2F2F777777
          2E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268
          7474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22
          3070782220793D22307078222076696577426F783D2230203020333220333222
          207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
          302033322033323B2220786D6C3A73706163653D227072657365727665223E26
          2331333B262331303B3C7374796C6520747970653D22746578742F6373732220
          786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C
          3A233732373237323B7D262331333B262331303B2623393B2E7374307B6F7061
          636974793A302E353B7D3C2F7374796C653E0D0A3C6720636C6173733D227374
          30223E0D0A09093C7061746820636C6173733D22426C61636B2220643D224D31
          342C3868325636682D3256387A204D31342C31326832762D32682D325631327A
          204D31342C31366832762D32682D325631367A204D31342C32306832762D3268
          2D325632307A204D31342C32346832762D32682D325632347A204D31382C3136
          6832762D3220202623393B2623393B682D325631367A204D32322C3136683276
          2D32682D325631367A204D31302C31366832762D32682D325631367A204D362C
          31366832762D3248365631367A222F3E0D0A093C2F673E0D0A3C706174682063
          6C6173733D22426C61636B2220643D224D322C32763236683236563248327A20
          4D32362C3236483456346832325632367A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\BordersOutside.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2242
          6F7264657273496E736964652220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D226874
          74703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230
          70782220793D22307078222076696577426F783D223020302033322033322220
          7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
          2033322033323B2220786D6C3A73706163653D227072657365727665223E2623
          31333B262331303B3C7374796C6520747970653D22746578742F637373222078
          6D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E7374307B6F706163
          6974793A302E353B7D3C2F7374796C653E0D0A3C6720636C6173733D22737430
          223E0D0A09093C7061746820636C6173733D22426C61636B2220643D224D322C
          3268327632483256327A204D362C3468325632483656347A204D31302C346832
          5632682D3256347A204D31382C3468325632682D3256347A204D32322C346832
          5632682D3256347A204D32362C327632683256324832367A204D32362C386832
          5636682D3220202623393B2623393B56387A204D32362C31326832762D32682D
          325631327A204D32362C32306832762D32682D325632307A204D32362C323468
          32762D32682D325632347A204D32362C32386832762D32682D325632387A204D
          32322C32386832762D32682D325632387A204D31382C32386832762D32682D32
          5632387A204D31302C3238683220202623393B2623393B762D32682D32563238
          7A204D362C32386832762D3248365632387A204D322C32386832762D32483256
          32387A204D322C32346832762D3248325632347A204D322C32306832762D3248
          325632307A204D322C31326832762D3248325631327A204D322C386832563648
          3256387A222F3E0D0A093C2F673E0D0A3C706F6C79676F6E20636C6173733D22
          426C61636B2220706F696E74733D2232382C31342031362C31342031362C3220
          31342C322031342C313420322C313420322C31362031342C31362031342C3238
          2031362C32382031362C31362032382C313620222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\BordersInside.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2242
          6F72646572496E73696465486F72697A6F6E74616C2220786D6C6E733D226874
          74703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A
          786C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C
          696E6B2220783D223070782220793D22307078222076696577426F783D223020
          3020333220333222207374796C653D22656E61626C652D6261636B67726F756E
          643A6E6577203020302033322033323B2220786D6C3A73706163653D22707265
          7365727665223E262331333B262331303B3C7374796C6520747970653D227465
          78742F6373732220786D6C3A73706163653D227072657365727665223E2E426C
          61636B7B66696C6C3A233732373237323B7D262331333B262331303B2623393B
          2E7374307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C672063
          6C6173733D22737430223E0D0A09093C7061746820636C6173733D22426C6163
          6B2220643D224D322C3268327632483256327A204D362C346832563248365634
          7A204D31302C3468325632682D3256347A204D31342C3468325632682D325634
          7A204D31382C3468325632682D3256347A204D32322C3468325632682D325634
          7A204D32362C3276326832563220202623393B2623393B4832367A204D32362C
          3868325636682D3256387A204D32362C31326832762D32682D325631327A204D
          32362C32306832762D32682D325632307A204D32362C32346832762D32682D32
          5632347A204D32362C32386832762D32682D325632387A204D32322C32386832
          762D32682D325632387A204D31382C3238683220202623393B2623393B762D32
          682D325632387A204D31342C32386832762D32682D325632387A204D31302C32
          386832762D32682D325632387A204D362C32386832762D3248365632387A204D
          322C32386832762D3248325632387A204D322C32346832762D3248325632347A
          204D322C32306832762D3248325632307A204D322C3132683220202623393B26
          23393B762D3248325631327A204D322C3868325636483256387A204D31342C38
          68325636682D3256387A204D31342C31326832762D32682D325631327A204D31
          342C32306832762D32682D325632307A204D31342C32346832762D32682D3256
          32347A222F3E0D0A093C2F673E0D0A3C706F6C79676F6E20636C6173733D2242
          6C61636B2220706F696E74733D2231342C313420322C313420322C3136203134
          2C31362031362C31362032382C31362032382C31342031362C313420222F3E0D
          0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\BorderInsideHorizontal.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2242
          6F72646572496E73696465566572746963616C2220786D6C6E733D2268747470
          3A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C
          696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E
          6B2220783D223070782220793D22307078222076696577426F783D2230203020
          333220333222207374796C653D22656E61626C652D6261636B67726F756E643A
          6E6577203020302033322033323B2220786D6C3A73706163653D227072657365
          727665223E262331333B262331303B3C7374796C6520747970653D2274657874
          2F6373732220786D6C3A73706163653D227072657365727665223E2E426C6163
          6B7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E73
          74307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C6720636C61
          73733D22737430223E0D0A09093C7061746820636C6173733D22426C61636B22
          20643D224D322C3268327632483256327A204D362C3468325632483656347A20
          4D31302C3468325632682D3256347A204D31382C3468325632682D3256347A20
          4D32322C3468325632682D3256347A204D32362C327632683256324832367A20
          4D32362C3868325636682D3220202623393B2623393B56387A204D32362C3132
          6832762D32682D325631327A204D32362C31366832762D32682D325631367A20
          4D32362C32306832762D32682D325632307A204D32362C32346832762D32682D
          325632347A204D32362C32386832762D32682D325632387A204D32322C323868
          32762D32682D325632387A204D31382C3238683220202623393B2623393B762D
          32682D325632387A204D31302C32386832762D32682D325632387A204D362C32
          386832762D3248365632387A204D322C32386832762D3248325632387A204D32
          2C32346832762D3248325632347A204D322C32306832762D3248325632307A20
          4D322C31366832762D3248325631367A204D322C31326832762D322020262339
          3B2623393B48325631327A204D322C3868325636483256387A204D31382C3136
          6832762D32682D325631367A204D32322C31366832762D32682D325631367A20
          4D31302C31366832762D32682D325631367A204D362C31366832762D32483656
          31367A222F3E0D0A093C2F673E0D0A3C706F6C79676F6E20636C6173733D2242
          6C61636B2220706F696E74733D2231362C31362031362C31342031362C313020
          31362C322031342C322031342C31302031342C31342031342C31362031342C32
          382031362C323820222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\BorderInsideVertical.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          686164696E672220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E426C61636B7B66696C6C3A233732373237
          323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A23313137
          3744373B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22426C7565
          2220643D224D31382E342C3863322E362C302C342E382C342E332C342E382C39
          2E3663302C312E332C312E312C322E342C322E342C322E3463312E332C302C32
          2E342D312E312C322E342D322E344332382C31322E332C32332E372C382C3138
          2E342C387A222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D
          224D31372C392E336C332C334C31332E332C3139632D312E342C312E342D332E
          372C312E342D352E312C306C2D352E312D352E31632D312E342D312E342D312E
          342D332E372C302D352E314C392E372C326C332C336C2D312E392C312E392020
          2623393B4331302E332C372E342C31302C382E322C31302C3963302C302E382C
          302E332C312E362C302E392C322E3163302E362C302E362C312E332C302E392C
          322E312C302E3973312E362D302E332C322E312D302E394C31372C392E337A20
          4D31332E372C392E376C352E392D352E3920202623393B63302E342D302E342C
          302E342D312C302D312E346C302C30632D302E342D302E342D312D302E342D31
          2E342C306C2D352E392C352E39632D302E342C302E342D302E342C312C302C31
          2E346C302C304331322E372C31302E312C31332E332C31302E312C31332E372C
          392E377A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\FloatingObjectFillColor.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
          6C6F6174696E674F626A6563744F75746C696E65436F6C6F722220786D6C6E73
          3D22687474703A2F2F7777772E77332E6F72672F323030302F7376672220786D
          6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939
          392F786C696E6B2220783D223070782220793D22307078222076696577426F78
          3D2230203020333220333222207374796C653D22656E61626C652D6261636B67
          726F756E643A6E6577203020302033322033323B2220786D6C3A73706163653D
          227072657365727665223E262331333B262331303B3C7374796C652074797065
          3D22746578742F6373732220786D6C3A73706163653D22707265736572766522
          3E2E426C61636B7B66696C6C3A233732373237323B7D262331333B262331303B
          2623393B2E426C75657B66696C6C3A233131373744373B7D3C2F7374796C653E
          0D0A3C706F6C79676F6E20636C6173733D22426C61636B2220706F696E74733D
          2231372E322C31302031392E322C3820322C3820322C32322031302C32322031
          302C323020342C323020342C313020222F3E0D0A3C7061746820636C6173733D
          22426C75652220643D224D32372C31314C31372C32316C2D342D344C32332C37
          4C32372C31317A204D32382C31306C312E372D312E3763302E342D302E342C30
          2E342D312C302D312E336C2D322E372D322E37632D302E342D302E342D312D30
          2E342D312E332C304C32342C364C32382C31307A20202623393B204D31322C31
          38763468344C31322C31387A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\RichEdit\FloatingObjectOutlineColor.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          6578745772617054696768742220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D226874
          74703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230
          70782220793D22307078222076696577426F783D223020302033322033322220
          7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
          2033322033323B2220786D6C3A73706163653D227072657365727665223E2623
          31333B262331303B3C7374796C6520747970653D22746578742F637373222078
          6D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E426C75657B66696C
          6C3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C617373
          3D22426C61636B2220643D224D33312C30483143302E352C302C302C302E352C
          302C3176323863302C302E352C302E352C312C312C3168333063302E352C302C
          312D302E352C312D3156314333322C302E352C33312E352C302C33312C307A20
          4D33302C3238483256326832385632387A20202623393B204D382C3232483476
          2D3268345632327A204D382C31364834763268345631367A204D362C38483476
          32683256387A204D342C3236683234762D3248345632367A204D362C31324834
          763268325631327A204D342C347632683234563448347A204D32342C32326834
          762D32682D345632327A204D32362C31306832563820202623393B682D325631
          307A204D32362C31346832762D32682D325631347A204D32342C31386834762D
          32682D345631387A222F3E0D0A3C7061746820636C6173733D22426C75652220
          643D224D32302E312C31362E324332312E382C31342E352C32342C31312E362C
          32342C38632D362C302D382C362D382C36732D322D362D382D3663302C332E36
          2C322E322C362E352C332E392C382E324331302E382C31362E372C31302C3137
          2E372C31302C313920202623393B63302C312E372C312E332C332C332C337333
          2D312E332C332D3363302C312E372C312E332C332C332C3373332D312E332C33
          2D334332322C31372E372C32312E322C31362E372C32302E312C31362E327A22
          2F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\Tight.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          657874577261705371756172652220786D6C6E733D22687474703A2F2F777777
          2E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268
          7474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22
          3070782220793D22307078222076696577426F783D2230203020333220333222
          207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
          302033322033323B2220786D6C3A73706163653D227072657365727665223E26
          2331333B262331303B3C7374796C6520747970653D22746578742F6373732220
          786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C
          3A233732373237323B7D262331333B262331303B2623393B2E426C75657B6669
          6C6C3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C6173
          733D22426C61636B2220643D224D33312C30483143302E352C302C302C302E35
          2C302C3176323863302C302E352C302E352C312C312C3168333063302E352C30
          2C312D302E352C312D3156314333322C302E352C33312E352C302C33312C307A
          204D33302C3238483256326832385632387A20202623393B204D362C32324834
          762D3268325632327A204D362C31364834763268325631367A204D362C384834
          7632683256387A204D342C3236683234762D3248345632367A204D362C313248
          34763268325631327A204D342C347632683234563448347A204D32362C323268
          32762D32682D325632327A204D32362C31306832563820202623393B682D3256
          31307A204D32362C31346832762D32682D325631347A204D32362C3138683276
          2D32682D325631387A222F3E0D0A3C7061746820636C6173733D22426C756522
          20643D224D32302E312C31362E324332312E382C31342E352C32342C31312E36
          2C32342C38632D362C302D382C362D382C36732D322D362D382D3663302C332E
          362C322E322C362E352C332E392C382E324331302E382C31362E372C31302C31
          372E372C31302C313920202623393B63302C312E372C312E332C332C332C3373
          332D312E332C332D3363302C312E372C312E332C332C332C3373332D312E332C
          332D334332322C31372E372C32312E322C31362E372C32302E312C31362E327A
          222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\Square.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          6578745772617054696768742220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D226874
          74703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230
          70782220793D22307078222076696577426F783D223020302033322033322220
          7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
          2033322033323B2220786D6C3A73706163653D227072657365727665223E2623
          31333B262331303B3C7374796C6520747970653D22746578742F637373222078
          6D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E426C75657B66696C
          6C3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C617373
          3D22426C61636B2220643D224D33312C30483143302E352C302C302C302E352C
          302C3176323863302C302E352C302E352C312C312C3168333063302E352C302C
          312D302E352C312D3156314333322C302E352C33312E352C302C33312C307A20
          4D33302C3238483256326832385632387A20202623393B204D382C3232483476
          2D3268345632327A204D382C31364834763268345631367A204D362C38483476
          32683256387A204D342C3236683234762D3248345632367A204D362C31324834
          763268325631327A204D342C347632683234563448347A204D32342C32326834
          762D32682D345632327A204D32362C31306832563820202623393B682D325631
          307A204D32362C31346832762D32682D325631347A204D32342C31386834762D
          32682D345631387A222F3E0D0A3C7061746820636C6173733D22426C75652220
          643D224D32302E312C31362E324332312E382C31342E352C32342C31312E362C
          32342C38632D362C302D382C362D382C36732D322D362D382D3663302C332E36
          2C322E322C362E352C332E392C382E324331302E382C31362E372C31302C3137
          2E372C31302C313920202623393B63302C312E372C312E332C332C332C337333
          2D312E332C332D3363302C312E372C312E332C332C332C3373332D312E332C33
          2D334332322C31372E372C32312E322C31362E372C32302E312C31362E327A22
          2F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\Tight.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          657874577261705468726F7567682220786D6C6E733D22687474703A2F2F7777
          772E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22
          687474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D
          223070782220793D22307078222076696577426F783D22302030203332203332
          22207374796C653D22656E61626C652D6261636B67726F756E643A6E65772030
          20302033322033323B2220786D6C3A73706163653D227072657365727665223E
          262331333B262331303B3C7374796C6520747970653D22746578742F63737322
          20786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C
          6C3A233732373237323B7D262331333B262331303B2623393B2E426C75657B66
          696C6C3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C61
          73733D22426C61636B2220643D224D362C36483456346832347632682D32682D
          32483848367A204D32362C31346832762D32682D325631347A204D32342C3138
          6834762D32682D345631387A204D31362C313063302E352D302E372C312E322D
          312E342C322D32682D3420202623393B4331342E382C382E362C31352E352C39
          2E332C31362C31307A204D32342C32326834762D32682D345632327A204D3236
          2C313068325638682D325631307A204D382C32304834763268345632307A204D
          32382C3234483476326832345632347A204D362C3848347632683256387A204D
          33322C3176323820202623393B63302C302E352D302E352C312D312C31483163
          2D302E352C302D312D302E352D312D31563163302D302E352C302E352D312C31
          2D316833304333312E352C302C33322C302E352C33322C317A204D33302C3248
          3276323668323856327A204D382C31364834763268345631367A204D362C3132
          4834763268325631327A222F3E0D0A3C7061746820636C6173733D22426C7565
          2220643D224D32302E312C31362E324332312E382C31342E352C32342C31312E
          362C32342C38632D362C302D382C362D382C36732D322D362D382D3663302C33
          2E362C322E322C362E352C332E392C382E324331302E382C31362E372C31302C
          31372E372C31302C313920202623393B63302C312E372C312E332C332C332C33
          73332D312E332C332D3363302C312E372C312E332C332C332C3373332D312E33
          2C332D334332322C31372E372C32312E322C31362E372C32302E312C31362E32
          7A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\Through.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          65787457726170546F70416E64426F74746F6D2220786D6C6E733D2268747470
          3A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C
          696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E
          6B2220783D223070782220793D22307078222076696577426F783D2230203020
          333220333222207374796C653D22656E61626C652D6261636B67726F756E643A
          6E6577203020302033322033323B2220786D6C3A73706163653D227072657365
          727665223E262331333B262331303B3C7374796C6520747970653D2274657874
          2F6373732220786D6C3A73706163653D227072657365727665223E2E426C6163
          6B7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E42
          6C75657B66696C6C3A233131373744373B7D3C2F7374796C653E0D0A3C706174
          6820636C6173733D22426C61636B2220643D224D362C36483456346832347632
          682D32682D32483848367A204D32382C3234483476326832345632347A204D33
          322C3176323863302C302E352D302E352C312D312C314831632D302E352C302D
          312D302E352D312D31563163302D302E352C302E352D312C312D312020262339
          3B6833304333312E352C302C33322C302E352C33322C317A204D33302C324832
          76323668323856327A222F3E0D0A3C7061746820636C6173733D22426C756522
          20643D224D32302E312C31362E324332312E382C31342E352C32342C31312E36
          2C32342C38632D362C302D382C362D382C36732D322D362D382D3663302C332E
          362C322E322C362E352C332E392C382E324331302E382C31362E372C31302C31
          372E372C31302C313920202623393B63302C312E372C312E332C332C332C3373
          332D312E332C332D3363302C312E372C312E332C332C332C3373332D312E332C
          332D334332322C31372E372C32312E322C31362E372C32302E312C31362E327A
          222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\TopAndBottom.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          65787457726170426568696E642220786D6C6E733D22687474703A2F2F777777
          2E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268
          7474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22
          3070782220793D22307078222076696577426F783D2230203020333220333222
          207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
          302033322033323B2220786D6C3A73706163653D227072657365727665223E26
          2331333B262331303B3C7374796C6520747970653D22746578742F6373732220
          786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C
          3A233732373237323B7D262331333B262331303B2623393B2E426C75657B6669
          6C6C3A233131373744373B7D262331333B262331303B2623393B2E7374307B6F
          7061636974793A302E353B7D3C2F7374796C653E0D0A3C6720636C6173733D22
          737430223E0D0A09093C7061746820636C6173733D22426C75652220643D224D
          32302E312C31362E324332312E382C31342E352C32342C31312E362C32342C38
          632D362C302D382C362D382C36732D322D362D382D3663302C332E362C322E32
          2C362E352C332E392C382E324331302E382C31362E372C31302C31372E372C31
          302C313920202623393B2623393B63302C312E372C312E332C332C332C337333
          2D312E332C332D3363302C312E372C312E332C332C332C3373332D312E332C33
          2D334332322C31372E372C32312E322C31362E372C32302E312C31362E327A22
          2F3E0D0A093C2F673E0D0A3C7061746820636C6173733D22426C61636B222064
          3D224D342C365634683234763248347A204D32382C3130563848347632483238
          7A204D32382C3134762D32483476324832387A204D32382C3138762D32483476
          324832387A204D32382C3232762D32483476324832387A204D32382C32344834
          76326832345632347A20202623393B204D33322C3176323863302C302E352D30
          2E352C312D312C314831632D302E352C302D312D302E352D312D31563163302D
          302E352C302E352D312C312D316833304333312E352C302C33322C302E352C33
          322C317A204D33302C32483276323668323856327A222F3E0D0A3C2F7376673E
          0D0A}
        FileName = 'SVG Images\Arrange\BehindText.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2254
          65787457726170496E46726F6E744F66546578742220786D6C6E733D22687474
          703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A78
          6C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C69
          6E6B2220783D223070782220793D22307078222076696577426F783D22302030
          20333220333222207374796C653D22656E61626C652D6261636B67726F756E64
          3A6E6577203020302033322033323B2220786D6C3A73706163653D2270726573
          65727665223E262331333B262331303B3C7374796C6520747970653D22746578
          742F6373732220786D6C3A73706163653D227072657365727665223E2E426C61
          636B7B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E
          426C75657B66696C6C3A233131373744373B7D262331333B262331303B262339
          3B2E7374307B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C7061
          746820636C6173733D22426C61636B2220643D224D33322C3176323863302C30
          2E352D302E352C312D312C314831632D302E352C302D312D302E352D312D3156
          3163302D302E352C302E352D312C312D316833304333312E352C302C33322C30
          2E352C33322C317A204D33302C32483276323668323856327A222F3E0D0A3C67
          20636C6173733D22737430223E0D0A09093C7061746820636C6173733D22426C
          61636B2220643D224D342C365634683234763248347A204D32382C3130563848
          3476324832387A204D32382C3134762D32483476324832387A204D32382C3138
          762D32483476324832387A204D32382C3232762D32483476324832387A204D32
          382C3234483476326832345632347A222F3E0D0A093C2F673E0D0A3C70617468
          20636C6173733D22426C75652220643D224D32302E312C31362E324332312E38
          2C31342E352C32342C31312E362C32342C38632D362C302D382C362D382C3673
          2D322D362D382D3663302C332E362C322E322C362E352C332E392C382E324331
          302E382C31362E372C31302C31372E372C31302C313920202623393B63302C31
          2E372C312E332C332C332C3373332D312E332C332D3363302C312E372C312E33
          2C332C332C3373332D312E332C332D334332322C31372E372C32312E322C3136
          2E372C32302E312C31362E327A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\InFrontOfText.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E466C6F6174696E674F626A656374546F7052696768742220786D6C6E
          733D22687474703A2F2F7777772E77332E6F72672F323030302F737667222078
          6D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F3139
          39392F786C696E6B2220783D223070782220793D22307078222076696577426F
          783D2230203020333220333222207374796C653D22656E61626C652D6261636B
          67726F756E643A6E6577203020302033322033323B2220786D6C3A7370616365
          3D227072657365727665223E262331333B262331303B3C7374796C6520747970
          653D22746578742F6373732220786D6C3A73706163653D227072657365727665
          223E2E59656C6C6F777B66696C6C3A234646423131353B7D262331333B262331
          303B2623393B2E426C61636B7B66696C6C3A233732373237323B7D3C2F737479
          6C653E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32392C
          30483143302E352C302C302C302E352C302C3176323863302C302E352C302E35
          2C312C312C3168323863302E352C302C312D302E352C312D3156314333302C30
          2E352C32392E352C302C32392C307A204D32382C323848325632683236563238
          7A20202623393B204D31382C364834563468313456367A204D31382C31304834
          56386831345631307A204D32362C31344834762D326832325631347A204D3236
          2C31384834762D326832325631387A204D32362C32324834762D326832325632
          327A204D32362C32364834762D326832325632367A222F3E0D0A3C7265637420
          783D2232302220793D22342220636C6173733D2259656C6C6F77222077696474
          683D223622206865696768743D2236222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\WithTextWrapping_TopRight.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E466C6F6174696E674F626A656374546F704C6566742220786D6C6E73
          3D22687474703A2F2F7777772E77332E6F72672F323030302F7376672220786D
          6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939
          392F786C696E6B2220783D223070782220793D22307078222076696577426F78
          3D2230203020333220333222207374796C653D22656E61626C652D6261636B67
          726F756E643A6E6577203020302033322033323B2220786D6C3A73706163653D
          227072657365727665223E262331333B262331303B3C7374796C652074797065
          3D22746578742F6373732220786D6C3A73706163653D22707265736572766522
          3E2E59656C6C6F777B66696C6C3A234646423131353B7D262331333B26233130
          3B2623393B2E426C61636B7B66696C6C3A233732373237323B7D3C2F7374796C
          653E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32392C30
          483143302E352C302C302C302E352C302C3176323863302C302E352C302E352C
          312C312C3168323863302E352C302C312D302E352C312D3156314333302C302E
          352C32392E352C302C32392C307A204D32382C3238483256326832365632387A
          20202623393B204D32362C36483132563468313456367A204D32362C31304831
          3256386831345631307A204D32362C31344834762D326832325631347A204D32
          362C31384834762D326832325631387A204D32362C32324834762D3268323256
          32327A204D32362C32364834762D326832325632367A222F3E0D0A3C72656374
          20783D22342220793D22342220636C6173733D2259656C6C6F77222077696474
          683D223622206865696768743D2236222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\WithTextWrapping_TopLeft.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E466C6F6174696E674F626A656374546F7043656E7465722220786D6C
          6E733D22687474703A2F2F7777772E77332E6F72672F323030302F7376672220
          786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F31
          3939392F786C696E6B2220783D223070782220793D2230707822207669657742
          6F783D2230203020333220333222207374796C653D22656E61626C652D626163
          6B67726F756E643A6E6577203020302033322033323B2220786D6C3A73706163
          653D227072657365727665223E262331333B262331303B3C7374796C65207479
          70653D22746578742F6373732220786D6C3A73706163653D2270726573657276
          65223E2E59656C6C6F777B66696C6C3A234646423131353B7D262331333B2623
          31303B2623393B2E426C61636B7B66696C6C3A233732373237323B7D3C2F7374
          796C653E0D0A3C7061746820636C6173733D22426C61636B2220643D224D3239
          2C30483143302E352C302C302C302E352C302C3176323863302C302E352C302E
          352C312C312C3168323863302E352C302C312D302E352C312D3156314333302C
          302E352C32392E352C302C32392C307A204D32382C3238483256326832365632
          387A20202623393B204D31302C3648345634683656367A204D31302C31304834
          563868365631307A204D32362C36682D365634683656367A204D32362C313068
          2D36563868365631307A204D32362C31344834762D326832325631347A204D32
          362C31384834762D326832325631387A204D32362C32324834762D3268323256
          32327A20202623393B204D32362C32364834762D326832325632367A222F3E0D
          0A3C7265637420783D2231322220793D22342220636C6173733D2259656C6C6F
          77222077696474683D223622206865696768743D2236222F3E0D0A3C2F737667
          3E0D0A}
        FileName = 'SVG Images\Arrange\WithTextWrapping_TopCenter.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E466C6F6174696E674F626A656374546F7052696768742220786D6C6E
          733D22687474703A2F2F7777772E77332E6F72672F323030302F737667222078
          6D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F3139
          39392F786C696E6B2220783D223070782220793D22307078222076696577426F
          783D2230203020333220333222207374796C653D22656E61626C652D6261636B
          67726F756E643A6E6577203020302033322033323B2220786D6C3A7370616365
          3D227072657365727665223E262331333B262331303B3C7374796C6520747970
          653D22746578742F6373732220786D6C3A73706163653D227072657365727665
          223E2E59656C6C6F777B66696C6C3A234646423131353B7D262331333B262331
          303B2623393B2E426C61636B7B66696C6C3A233732373237323B7D3C2F737479
          6C653E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32392C
          30483143302E352C302C302C302E352C302C3176323863302C302E352C302E35
          2C312C312C3168323863302E352C302C312D302E352C312D3156314333302C30
          2E352C32392E352C302C32392C307A204D32382C323848325632683236563238
          7A20202623393B204D31382C364834563468313456367A204D31382C31304834
          56386831345631307A204D32362C31344834762D326832325631347A204D3236
          2C31384834762D326832325631387A204D32362C32324834762D326832325632
          327A204D32362C32364834762D326832325632367A222F3E0D0A3C7265637420
          783D2232302220793D22342220636C6173733D2259656C6C6F77222077696474
          683D223622206865696768743D2236222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\WithTextWrapping_TopRight.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E466C6F6174696E674F626A6563744D6964646C654C6566742220786D
          6C6E733D22687474703A2F2F7777772E77332E6F72672F323030302F73766722
          20786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F
          313939392F786C696E6B2220783D223070782220793D22307078222076696577
          426F783D2230203020333220333222207374796C653D22656E61626C652D6261
          636B67726F756E643A6E6577203020302033322033323B2220786D6C3A737061
          63653D227072657365727665223E262331333B262331303B3C7374796C652074
          7970653D22746578742F6373732220786D6C3A73706163653D22707265736572
          7665223E2E59656C6C6F777B66696C6C3A234646423131353B7D262331333B26
          2331303B2623393B2E426C61636B7B66696C6C3A233732373237323B7D3C2F73
          74796C653E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32
          392C30483143302E352C302C302C302E352C302C3176323863302C302E352C30
          2E352C312C312C3168323863302E352C302C312D302E352C312D315631433330
          2C302E352C32392E352C302C32392C307A204D32382C32384832563268323656
          32387A20202623393B204D32362C364834563468323256367A204D32362C3130
          483456386832325631307A204D32362C3134483132762D326831345631347A20
          4D32362C3138483132762D326831345631387A204D32362C32324834762D3268
          32325632327A204D32362C32364834762D326832325632367A222F3E0D0A3C72
          65637420783D22342220793D2231322220636C6173733D2259656C6C6F772220
          77696474683D223622206865696768743D2236222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\WithTextWrapping_CenterLeft.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E466C6F6174696E674F626A6563744D6964646C6543656E7465722220
          786D6C6E733D22687474703A2F2F7777772E77332E6F72672F323030302F7376
          672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72
          672F313939392F786C696E6B2220783D223070782220793D2230707822207669
          6577426F783D2230203020333220333222207374796C653D22656E61626C652D
          6261636B67726F756E643A6E6577203020302033322033323B2220786D6C3A73
          706163653D227072657365727665223E262331333B262331303B3C7374796C65
          20747970653D22746578742F6373732220786D6C3A73706163653D2270726573
          65727665223E2E59656C6C6F777B66696C6C3A234646423131353B7D26233133
          3B262331303B2623393B2E426C61636B7B66696C6C3A233732373237323B7D3C
          2F7374796C653E0D0A3C7061746820636C6173733D22426C61636B2220643D22
          4D32392C30483143302E352C302C302C302E352C302C3176323863302C302E35
          2C302E352C312C312C3168323863302E352C302C312D302E352C312D31563143
          33302C302E352C32392E352C302C32392C307A204D32382C3238483256326832
          365632387A20202623393B204D32362C364834563468323256367A204D32362C
          3130483456386832325631307A204D32362C3134682D36762D3268365631347A
          204D32362C3138682D36762D3268365631387A204D31302C31344834762D3268
          365631347A204D31302C31384834762D3268365631387A204D32362C32324834
          762D326832325632327A20202623393B204D32362C32364834762D3268323256
          32367A222F3E0D0A3C7265637420783D2231322220793D2231322220636C6173
          733D2259656C6C6F77222077696474683D223622206865696768743D2236222F
          3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\WithTextWrapping_CenterCenter.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E466C6F6174696E674F626A6563744D6964646C655269676874222078
          6D6C6E733D22687474703A2F2F7777772E77332E6F72672F323030302F737667
          2220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F7267
          2F313939392F786C696E6B2220783D223070782220793D223070782220766965
          77426F783D2230203020333220333222207374796C653D22656E61626C652D62
          61636B67726F756E643A6E6577203020302033322033323B2220786D6C3A7370
          6163653D227072657365727665223E262331333B262331303B3C7374796C6520
          747970653D22746578742F6373732220786D6C3A73706163653D227072657365
          727665223E2E59656C6C6F777B66696C6C3A234646423131353B7D262331333B
          262331303B2623393B2E426C61636B7B66696C6C3A233732373237323B7D3C2F
          7374796C653E0D0A3C7061746820636C6173733D22426C61636B2220643D224D
          32392C30483143302E352C302C302C302E352C302C3176323863302C302E352C
          302E352C312C312C3168323863302E352C302C312D302E352C312D3156314333
          302C302E352C32392E352C302C32392C307A204D32382C323848325632683236
          5632387A20202623393B204D32362C364834563468323256367A204D32362C31
          30483456386832325631307A204D31382C31344834762D326831345631347A20
          4D31382C31384834762D326831345631387A204D32362C32324834762D326832
          325632327A204D32362C32364834762D326832325632367A222F3E0D0A3C7265
          637420783D2232302220793D2231322220636C6173733D2259656C6C6F772220
          77696474683D223622206865696768743D2236222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\WithTextWrapping_CenterRight.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E466C6F6174696E674F626A656374426F74746F6D4C6566742220786D
          6C6E733D22687474703A2F2F7777772E77332E6F72672F323030302F73766722
          20786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F
          313939392F786C696E6B2220783D223070782220793D22307078222076696577
          426F783D2230203020333220333222207374796C653D22656E61626C652D6261
          636B67726F756E643A6E6577203020302033322033323B2220786D6C3A737061
          63653D227072657365727665223E262331333B262331303B3C7374796C652074
          7970653D22746578742F6373732220786D6C3A73706163653D22707265736572
          7665223E2E59656C6C6F777B66696C6C3A234646423131353B7D262331333B26
          2331303B2623393B2E426C61636B7B66696C6C3A233732373237323B7D3C2F73
          74796C653E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32
          392C30483143302E352C302C302C302E352C302C3176323863302C302E352C30
          2E352C312C312C3168323863302E352C302C312D302E352C312D315631433330
          2C302E352C32392E352C302C32392C307A204D32382C32384832563268323656
          32387A20202623393B204D32362C364834563468323256367A204D32362C3130
          483456386832325631307A204D32362C31344834762D326832325631347A204D
          32362C31384834762D326832325631387A204D32362C3232483132762D326831
          345632327A204D32362C3236483132762D326831345632367A222F3E0D0A3C72
          65637420783D22342220793D2232302220636C6173733D2259656C6C6F772220
          77696474683D223622206865696768743D2236222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\WithTextWrapping_BottomLeft.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E466C6F6174696E674F626A656374426F74746F6D43656E7465722220
          786D6C6E733D22687474703A2F2F7777772E77332E6F72672F323030302F7376
          672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72
          672F313939392F786C696E6B2220783D223070782220793D2230707822207669
          6577426F783D2230203020333220333222207374796C653D22656E61626C652D
          6261636B67726F756E643A6E6577203020302033322033323B2220786D6C3A73
          706163653D227072657365727665223E262331333B262331303B3C7374796C65
          20747970653D22746578742F6373732220786D6C3A73706163653D2270726573
          65727665223E2E59656C6C6F777B66696C6C3A234646423131353B7D26233133
          3B262331303B2623393B2E426C61636B7B66696C6C3A233732373237323B7D3C
          2F7374796C653E0D0A3C7061746820636C6173733D22426C61636B2220643D22
          4D32392C30483143302E352C302C302C302E352C302C3176323863302C302E35
          2C302E352C312C312C3168323863302E352C302C312D302E352C312D31563143
          33302C302E352C32392E352C302C32392C307A204D32382C3238483256326832
          365632387A20202623393B204D32362C364834563468323256367A204D32362C
          3130483456386832325631307A204D32362C3232682D36762D3268365632327A
          204D32362C3236682D36762D3268365632367A204D31302C32324834762D3268
          365632327A204D31302C32364834762D3268365632367A204D32362C31344834
          762D326832325631347A20202623393B204D32362C31384834762D3268323256
          31387A222F3E0D0A3C7265637420783D2231322220793D2232302220636C6173
          733D2259656C6C6F77222077696474683D223622206865696768743D2236222F
          3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\WithTextWrapping_BottomCenter.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2241
          6C69676E466C6F6174696E674F626A656374426F74746F6D5269676874222078
          6D6C6E733D22687474703A2F2F7777772E77332E6F72672F323030302F737667
          2220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F7267
          2F313939392F786C696E6B2220783D223070782220793D223070782220766965
          77426F783D2230203020333220333222207374796C653D22656E61626C652D62
          61636B67726F756E643A6E6577203020302033322033323B2220786D6C3A7370
          6163653D227072657365727665223E262331333B262331303B3C7374796C6520
          747970653D22746578742F6373732220786D6C3A73706163653D227072657365
          727665223E2E59656C6C6F777B66696C6C3A234646423131353B7D262331333B
          262331303B2623393B2E426C61636B7B66696C6C3A233732373237323B7D3C2F
          7374796C653E0D0A3C7061746820636C6173733D22426C61636B2220643D224D
          32392C30483143302E352C302C302C302E352C302C3176323863302C302E352C
          302E352C312C312C3168323863302E352C302C312D302E352C312D3156314333
          302C302E352C32392E352C302C32392C307A204D32382C323848325632683236
          5632387A20202623393B204D32362C364834563468323256367A204D32362C31
          30483456386832325631307A204D32362C31344834762D326832325631347A20
          4D32362C31384834762D326832325631387A204D31382C32324834762D326831
          345632327A204D31382C32364834762D326831345632367A222F3E0D0A3C7265
          637420783D2232302220793D2232302220636C6173733D2259656C6C6F772220
          77696474683D223622206865696768743D2236222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\WithTextWrapping_BottomRight.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2242
          72696E675F466F72776172642220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D226874
          74703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230
          70782220793D22307078222076696577426F783D223020302033322033322220
          7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
          2033322033323B2220786D6C3A73706163653D227072657365727665223E2623
          31333B262331303B3C7374796C6520747970653D22746578742F637373222078
          6D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E59656C6C6F777B66
          696C6C3A234646423131353B7D3C2F7374796C653E0D0A3C7061746820636C61
          73733D2259656C6C6F772220643D224D32322C323163302C302E362D302E342C
          312D312C314833632D302E362C302D312D302E342D312D31563363302D302E36
          2C302E342D312C312D3168313863302E362C302C312C302E342C312C31563231
          7A222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D3239
          2C3134682D3576326834763132483136762D34682D32763563302C302E362C30
          2E342C312C312C3168313463302E362C302C312D302E342C312D315631354333
          302C31342E342C32392E362C31342C32392C31347A222F3E0D0A3C2F7376673E
          0D0A}
        FileName = 'SVG Images\Arrange\BringForward.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2242
          72696E675F466F72776172642220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D226874
          74703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230
          70782220793D22307078222076696577426F783D223020302033322033322220
          7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
          2033322033323B2220786D6C3A73706163653D227072657365727665223E2623
          31333B262331303B3C7374796C6520747970653D22746578742F637373222078
          6D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E59656C6C6F777B66
          696C6C3A234646423131353B7D3C2F7374796C653E0D0A3C7061746820636C61
          73733D2259656C6C6F772220643D224D32322C323163302C302E362D302E342C
          312D312C314833632D302E362C302D312D302E342D312D31563363302D302E36
          2C302E342D312C312D3168313863302E362C302C312C302E342C312C31563231
          7A222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D3239
          2C3134682D3576326834763132483136762D34682D32763563302C302E362C30
          2E342C312C312C3168313463302E362C302C312D302E342C312D315631354333
          302C31342E342C32392E362C31342C32392C31347A222F3E0D0A3C2F7376673E
          0D0A}
        FileName = 'SVG Images\Arrange\BringForward.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2242
          72696E675F746F5F46726F6E742220786D6C6E733D22687474703A2F2F777777
          2E77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268
          7474703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22
          3070782220793D22307078222076696577426F783D2230203020333220333222
          207374796C653D22656E61626C652D6261636B67726F756E643A6E6577203020
          302033322033323B2220786D6C3A73706163653D227072657365727665223E26
          2331333B262331303B3C7374796C6520747970653D22746578742F6373732220
          786D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C
          3A233732373237323B7D262331333B262331303B2623393B2E59656C6C6F777B
          66696C6C3A234646423131353B7D3C2F7374796C653E0D0A3C7061746820636C
          6173733D2259656C6C6F772220643D224D32362C323563302C302E362D302E34
          2C312D312C314837632D302E362C302D312D302E342D312D31563763302D302E
          362C302E342D312C312D3168313863302E362C302C312C302E342C312C315632
          357A222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D33
          322C313976313263302C302E362D302E342C312D312C31483139632D302E362C
          302D312D302E342D312D31762D3368327632683130563230682D32762D326833
          4333312E362C31382C33322C31382E342C33322C31397A204D312C3134683376
          2D324832563220202623393B68313076326832563163302D302E362D302E342D
          312D312D31483143302E342C302C302C302E342C302C3176313243302C31332E
          362C302E342C31342C312C31347A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\BringToFront.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
          6C6F6174696E674F626A6563744272696E67496E46726F6E744F665465787422
          20786D6C6E733D22687474703A2F2F7777772E77332E6F72672F323030302F73
          76672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F
          72672F313939392F786C696E6B2220783D223070782220793D22307078222076
          696577426F783D2230203020333220333222207374796C653D22656E61626C65
          2D6261636B67726F756E643A6E6577203020302033322033323B2220786D6C3A
          73706163653D227072657365727665223E262331333B262331303B3C7374796C
          6520747970653D22746578742F6373732220786D6C3A73706163653D22707265
          7365727665223E2E426C61636B7B66696C6C3A233732373237323B7D26233133
          3B262331303B2623393B2E426C75657B66696C6C3A233131373744373B7D3C2F
          7374796C653E0D0A3C7061746820636C6173733D22426C61636B2220643D224D
          342C386831347632483456387A204D342C366831345634483456367A204D3130
          2C323163302D302E332C302D302E372C302E312D314832563268313876382E31
          63302E332C302C302E372D302E312C312D302E3173302E372C302C312C302E31
          563120202623393B63302D302E352D302E352D312D312D31483143302E352C30
          2C302C302E352C302C3176323063302C302E352C302E352C312C312C3168392E
          314331302C32312E372C31302C32312E332C31302C32317A204D342C31346838
          2E3563302E362D302E382C312E342D312E342C322E322D3248345631347A204D
          342C313820202623393B68362E3463302E322D302E372C302E352D312E342C30
          2E382D3248345631387A222F3E0D0A3C636972636C6520636C6173733D22426C
          7565222063783D223231222063793D2232312220723D2239222F3E0D0A3C2F73
          76673E0D0A}
        FileName = 'SVG Images\Arrange\BringToFrontOfText.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          656E645F4261636B776172642220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D226874
          74703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230
          70782220793D22307078222076696577426F783D223020302033322033322220
          7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
          2033322033323B2220786D6C3A73706163653D227072657365727665223E2623
          31333B262331303B3C7374796C6520747970653D22746578742F637373222078
          6D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E59656C6C6F777B66
          696C6C3A234646423131353B7D3C2F7374796C653E0D0A3C7061746820636C61
          73733D22426C61636B2220643D224D32392C3134483135632D302E362C302D31
          2C302E342D312C3176313463302C302E362C302E342C312C312C316831346330
          2E362C302C312D302E342C312D315631354333302C31342E342C32392E362C31
          342C32392C31347A204D32382C323848313656313620202623393B6831325632
          387A222F3E0D0A3C7061746820636C6173733D2259656C6C6F772220643D224D
          31322C313463302D312E312C302E392D322C322D326838563363302D302E362D
          302E342D312D312D31483343322E342C322C322C322E342C322C337631386330
          2C302E362C302E342C312C312C3168395631347A222F3E0D0A3C2F7376673E0D
          0A}
        FileName = 'SVG Images\Arrange\SendBackward.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          656E645F4261636B776172642220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D226874
          74703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230
          70782220793D22307078222076696577426F783D223020302033322033322220
          7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
          2033322033323B2220786D6C3A73706163653D227072657365727665223E2623
          31333B262331303B3C7374796C6520747970653D22746578742F637373222078
          6D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E59656C6C6F777B66
          696C6C3A234646423131353B7D3C2F7374796C653E0D0A3C7061746820636C61
          73733D22426C61636B2220643D224D32392C3134483135632D302E362C302D31
          2C302E342D312C3176313463302C302E362C302E342C312C312C316831346330
          2E362C302C312D302E342C312D315631354333302C31342E342C32392E362C31
          342C32392C31347A204D32382C323848313656313620202623393B6831325632
          387A222F3E0D0A3C7061746820636C6173733D2259656C6C6F772220643D224D
          31322C313463302D312E312C302E392D322C322D326838563363302D302E362D
          302E342D312D312D31483343322E342C322C322C322E342C322C337631386330
          2C302E362C302E342C312C312C3168395631347A222F3E0D0A3C2F7376673E0D
          0A}
        FileName = 'SVG Images\Arrange\SendBackward.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
          656E645F746F5F4261636B2220786D6C6E733D22687474703A2F2F7777772E77
          332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474
          703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070
          782220793D22307078222076696577426F783D22302030203332203332222073
          74796C653D22656E61626C652D6261636B67726F756E643A6E65772030203020
          33322033323B2220786D6C3A73706163653D227072657365727665223E262331
          333B262331303B3C7374796C6520747970653D22746578742F6373732220786D
          6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A23
          3732373237323B7D262331333B262331303B2623393B2E59656C6C6F777B6669
          6C6C3A234646423131353B7D3C2F7374796C653E0D0A3C7061746820636C6173
          733D22426C61636B2220643D224D31332C30483143302E342C302C302C302E34
          2C302C3176313263302C302E362C302E342C312C312C3168313263302E362C30
          2C312D302E342C312D3156314331342C302E342C31332E362C302C31332C307A
          204D31322C3132483256326831305631327A20202623393B204D33312C313848
          3139632D302E362C302D312C302E342D312C3176313263302C302E362C302E34
          2C312C312C3168313263302E362C302C312D302E342C312D315631394333322C
          31382E342C33312E362C31382C33312C31387A204D33302C3330483230563230
          6831305633307A222F3E0D0A3C7061746820636C6173733D2259656C6C6F7722
          20643D224D32352C36682D39763863302C312E312D302E392C322D322C324836
          763963302C302E362C302E342C312C312C316839762D3863302D312E312C302E
          392D322C322D32683856374332362C362E342C32352E362C362C32352C367A22
          2F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\SendToBack.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2246
          6C6F6174696E674F626A65637453656E64426568696E64546578742220786D6C
          6E733D22687474703A2F2F7777772E77332E6F72672F323030302F7376672220
          786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F31
          3939392F786C696E6B2220783D223070782220793D2230707822207669657742
          6F783D2230203020333220333222207374796C653D22656E61626C652D626163
          6B67726F756E643A6E6577203020302033322033323B2220786D6C3A73706163
          653D227072657365727665223E262331333B262331303B3C7374796C65207479
          70653D22746578742F6373732220786D6C3A73706163653D2270726573657276
          65223E2E426C61636B7B66696C6C3A233732373237323B7D262331333B262331
          303B2623393B2E426C75657B66696C6C3A233131373744373B7D3C2F7374796C
          653E0D0A3C7061746820636C6173733D22426C61636B2220643D224D32312C30
          483143302E352C302C302C302E352C302C3176323063302C302E352C302E352C
          312C312C3168323063302E352C302C312D302E352C312D3156314332322C302E
          352C32312E352C302C32312C307A204D32302C3230483256326831385632307A
          20202623393B204D31382C364834563468313456367A204D31382C3130483456
          386831345631307A204D31382C31344834762D326831345631347A204D31382C
          31384834762D326831345631387A222F3E0D0A3C7061746820636C6173733D22
          426C75652220643D224D32342C31322E3556323263302C312E312D302E392C32
          2D322C32682D392E3563312E322C332E352C342E362C362C382E352C3663352C
          302C392D342C392D394333302C31372E312C32372E352C31332E382C32342C31
          322E357A222F3E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Arrange\SendBehindText.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
          72696E742220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F32
          3030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F777777
          2E77332E6F72672F313939392F786C696E6B2220783D223070782220793D2230
          7078222076696577426F783D2230203020333220333222207374796C653D2265
          6E61626C652D6261636B67726F756E643A6E6577203020302033322033323B22
          20786D6C3A73706163653D227072657365727665223E262331333B262331303B
          3C7374796C6520747970653D22746578742F6373732220786D6C3A7370616365
          3D227072657365727665223E2E426C61636B7B66696C6C3A233732373237323B
          7D262331333B262331303B2623393B2E477265656E7B66696C6C3A2330333943
          32333B7D3C2F7374796C653E0D0A3C7061746820636C6173733D22477265656E
          2220643D224D32352C30632D332E392C302D372C332E312D372C3763302C332E
          392C332E312C372C372C3763332E392C302C372D332E312C372D374333322C33
          2E312C32382E392C302C32352C307A204D32362C3132682D32762D3268325631
          327A204D32372E392C352E3520202623393B632D302E312C302E322D302E312C
          302E352D302E322C302E36632D302E312C302E322D302E322C302E332D302E33
          2C302E354332372E322C362E382C32372E312C362E392C32372C37632D302E31
          2C302E312D302E332C302E322D302E342C302E33632D302E312C302E312D302E
          332C302E322D302E342C302E3320202623393B632D302E312C302E312D302E32
          2C302E332D302E332C302E34632D302E312C302E322D302E312C302E332D302E
          322C302E355639682D312E3756382E3563302D302E332C302E312D302E362C30
          2E312D302E3863302E312D302E322C302E322D302E342C302E332D302E362020
          2623393B63302E312D302E322C302E322D302E332C302E332D302E3463302E31
          2D302E312C302E322D302E322C302E342D302E3463302E312D302E312C302E32
          2D302E322C302E332D302E3363302E312D302E312C302E322D302E322C302E33
          2D302E3363302E312D302E312C302E312D302E322C302E322D302E3420202623
          393B63302D302E312C302E312D302E332C302E312D302E3563302D302E342D30
          2E312D302E372D302E332D302E39632D302E322D302E322D302E342D302E332D
          302E382D302E33632D302E322C302D302E342C302D302E362C302E314332342E
          332C332E392C32342E312C342C32342C342E3120202623393B632D302E312C30
          2E322D302E322C302E332D302E322C302E3663302C302E312C302C302E322C30
          2C302E3348323263302D302E342C302E312D302E372C302E322D3163302E312D
          302E342C302E332D302E382C302E362D312E3163302E332D302E332C302E362D
          302E352C302E392D302E3720202623393B4332342E312C322E312C32342E352C
          322C32342E392C3263302E362C302C312E312C302E312C312E352C302E336330
          2E342C302E322C302E372C302E342C302E392C302E3763302E322C302E332C30
          2E342C302E362C302E352C302E394332372E392C342E312C32382C342E342C32
          382C342E3720202623393B4332382C352C32382C352E332C32372E392C352E35
          7A222F3E0D0A3C7061746820636C6173733D22426C61636B2220643D224D3136
          2C3230682D36763268365632307A204D31362C3234682D36763268365632347A
          204D32352C3136632D322E312C302D342E312D302E382D352E372D324835632D
          302E362C302D312D302E342D312D31762D334832632D312E312C302D322C302E
          392D322C3220202623393B76313063302C312E312C302E392C322C322C326834
          7636683134762D36683463312E312C302C322D302E392C322D32762D362E3143
          32352E372C31362C32352E332C31362C32352C31367A204D31382C3238483856
          31386831305632387A204D382C3468382E3563302E332D302E372C302E362D31
          2E342C312D32483620202623393B763130683256347A222F3E0D0A3C2F737667
          3E0D0A}
        FileName = 'SVG Images\Print\PrintDialog.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2250
          72696E745F507265766965772220786D6C6E733D22687474703A2F2F7777772E
          77332E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D226874
          74703A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D2230
          70782220793D22307078222076696577426F783D223020302033322033322220
          7374796C653D22656E61626C652D6261636B67726F756E643A6E657720302030
          2033322033323B2220786D6C3A73706163653D227072657365727665223E2623
          31333B262331303B3C7374796C6520747970653D22746578742F637373222078
          6D6C3A73706163653D227072657365727665223E2E426C61636B7B66696C6C3A
          233732373237323B7D262331333B262331303B2623393B2E426C75657B66696C
          6C3A233131373744373B7D3C2F7374796C653E0D0A3C7061746820636C617373
          3D22426C61636B2220643D224D31392E342C323648313663302C302C302C302C
          302C3063302C302C302C302C302C3048365634683132763563302C302E362C30
          2E342C312C312C3168357631312E346C322C3256396C2D372D37483543342E34
          2C322C342C322E342C342C3376323420202623393B63302C302E362C302E342C
          312C312C316831362E344C31392E342C32367A222F3E0D0A3C7061746820636C
          6173733D22426C75652220643D224D31362C313263332E332C302C362C322E37
          2C362C3663302C312E322D302E342C322E332D312C332E336C342E362C342E36
          63302E352C302E352C302E352C312E332C302C312E37632D302E352C302E352D
          312E332C302E352D312E372C304C31392E332C323320202623393B632D302E39
          2C302E362D322E312C312D332E332C31632D332E332C302D362D322E372D362D
          364331302C31342E372C31322E372C31322C31362C31327A204D31362C323263
          322E322C302C342D312E382C342D34732D312E382D342D342D34732D342C312E
          382D342C345331332E382C32322C31362C32327A222F3E0D0A3C2F7376673E0D
          0A}
        FileName = 'SVG Images\Print\Preview.svg'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E5265647B66696C6C3A234431314331433B
          7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A2337323732
          37323B7D262331333B262331303B2623393B2E426C75657B66696C6C3A233131
          373744373B7D262331333B262331303B2623393B2E477265656E7B66696C6C3A
          233033394332333B7D262331333B262331303B2623393B2E59656C6C6F777B66
          696C6C3A234646423131353B7D262331333B262331303B2623393B2E57686974
          657B66696C6C3A234646464646463B7D262331333B262331303B2623393B2E73
          74307B6F7061636974793A302E353B7D262331333B262331303B2623393B2E73
          74317B6F7061636974793A302E37353B7D262331333B262331303B2623393B2E
          7374327B6F7061636974793A302E32353B7D3C2F7374796C653E0D0A3C672069
          643D22506167655365747570223E0D0A09093C7061746820636C6173733D2242
          6C61636B2220643D224D31392E322C323648385636683130763563302C302E36
          2C302E342C312C312C31683576392E326C322C325631316C2D372D3748374336
          2E342C342C362C342E342C362C3576323263302C302E362C302E342C312C312C
          316831342E324C31392E322C32367A222F3E0D0A09093C7061746820636C6173
          733D22426C75652220643D224D32372E362C32372E366C2D362E322D362E3263
          302E342D302E372C302E362D312E352C302E362D322E3463302D322E382D322E
          322D352D352D35632D302E382C302D312E352C302E322D322E312C302E356C32
          2E372C322E3720202623393B2623393B63302E362C302E362C302E362C312E37
          2C302C322E34732D312E372C302E362D322E342C306C2D322E372D322E374331
          322E322C31372E352C31322C31382E322C31322C313963302C322E382C322E32
          2C352C352C3563302E392C302C312E372D302E322C322E342D302E366C362E32
          2C362E3220202623393B2623393B63302E362C302E362C312E342C302E362C32
          2C306C302C304332382E312C32392C32382E312C32382E312C32372E362C3237
          2E367A222F3E0D0A093C2F673E0D0A3C2F7376673E0D0A}
        FileName = 'SVG Images\Setup\PageSetup.svg'
      end>
  end
  object dxRibbonPopupMenu1: TdxRibbonPopupMenu
    BarManager = dxBarManager1
    ItemLinks = <
      item
        Visible = True
        ItemName = 'dxBarLargeButtonDoNotShowInTableOfContents'
      end
      item
        Visible = True
        ItemName = 'dxBarLargeButtonLevel1'
      end
      item
        Visible = True
        ItemName = 'dxBarLargeButtonLevel2'
      end
      item
        Visible = True
        ItemName = 'dxBarLargeButtonLevel3'
      end
      item
        Visible = True
        ItemName = 'dxBarLargeButtonLevel4'
      end
      item
        Visible = True
        ItemName = 'dxBarLargeButtonLevel5'
      end
      item
        Visible = True
        ItemName = 'dxBarLargeButtonLevel6'
      end
      item
        Visible = True
        ItemName = 'dxBarLargeButtonLevel7'
      end
      item
        Visible = True
        ItemName = 'dxBarLargeButtonLevel8'
      end
      item
        Visible = True
        ItemName = 'dxBarLargeButtonLevel9'
      end>
    Ribbon = dxRibbon1
    UseOwnFont = False
    Left = 464
    Top = 152
    PixelsPerInch = 96
  end
  object dxRibbonPopupMenu2: TdxRibbonPopupMenu
    BarManager = dxBarManager1
    ItemLinks = <
      item
        Visible = True
        ItemName = 'dxBarLargeButtonFiguresCaption'
      end
      item
        Visible = True
        ItemName = 'dxBarLargeButtonTablesCaption'
      end
      item
        Visible = True
        ItemName = 'dxBarLargeButtonEquationsCaption'
      end>
    Ribbon = dxRibbon1
    UseOwnFont = False
    Left = 416
    Top = 152
    PixelsPerInch = 96
  end
  object dxRibbonPopupMenu3: TdxRibbonPopupMenu
    BarManager = dxBarManager1
    ItemLinks = <
      item
        Visible = True
        ItemName = 'dxBarLargeButtonTableOfFigures'
      end
      item
        Visible = True
        ItemName = 'dxBarLargeButtonTableOfTables'
      end
      item
        Visible = True
        ItemName = 'dxBarLargeButtonTableOfEquations'
      end>
    Ribbon = dxRibbon1
    UseOwnFont = False
    Left = 344
    Top = 152
    PixelsPerInch = 96
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 656
    Top = 152
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxRichEditControlReportLink
      Component = dxRichEditControl1
      PrinterPage.DMPaper = 9
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8300
      PrinterPage.PageSize.Y = 11700
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
