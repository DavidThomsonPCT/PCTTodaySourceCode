inherited frmCommonCauseDataEntry: TfrmCommonCauseDataEntry
  Left = 2068
  Top = 221
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'Common Cause Data Entry Form'
  ClientHeight = 618
  ClientWidth = 714
  ExplicitWidth = 732
  ExplicitHeight = 659
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 599
    Width = 714
    ExplicitTop = 599
    ExplicitWidth = 714
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 714
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmErrors.imgLstButtonGlyphs
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    object btnPost: TToolButton
      Left = 0
      Top = 0
      Hint = 'Post Changes'
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 39
      Top = 0
      Hint = 'Cancel changes.'
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 10
      OnClick = btnCancelClick
    end
  end
  object pnlInformation: TPanel [2]
    Left = 0
    Top = 39
    Width = 714
    Height = 214
    Align = alTop
    TabOrder = 3
    object Label1: TLabel
      Left = 10
      Top = 14
      Width = 20
      Height = 13
      Caption = 'Title'
    end
    object Label2: TLabel
      Left = 11
      Top = 56
      Width = 91
      Height = 13
      Caption = 'Definition of Cause'
    end
    object lblQuantity: TLabel
      Left = 370
      Top = 9
      Width = 56
      Height = 13
      Caption = 'Error Count'
    end
    object lblTotalErrorCost: TLabel
      Left = 350
      Top = 30
      Width = 76
      Height = 13
      Caption = 'Total Error Cost'
    end
    object lblAverageErrorCost: TLabel
      Left = 333
      Top = 51
      Width = 93
      Height = 13
      Caption = 'Average Error Cost'
    end
    object lblPossibleSolutions: TLabel
      Left = 530
      Top = 9
      Width = 84
      Height = 13
      Caption = 'Possible Solutions'
    end
    object lblDateCreated: TLabel
      Left = 549
      Top = 30
      Width = 65
      Height = 13
      Caption = 'Date Created'
    end
    object edCauseTitle: TcxDBTextEdit
      Left = 10
      Top = 27
      TabStop = False
      DataBinding.DataField = 'CauseTitle'
      DataBinding.DataSource = dmErrors.dsSearch
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      Style.TextStyle = [fsBold]
      TabOrder = 0
      Width = 321
    end
    object memCauseDefinition: TcxDBMemo
      Left = 10
      Top = 70
      TabStop = False
      DataBinding.DataField = 'CauseDef'
      DataBinding.DataSource = dmErrors.dsSearch
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 1
      Height = 131
      Width = 509
    end
    object edQuantity: TcxDBTextEdit
      Left = 432
      Top = 6
      TabStop = False
      DataBinding.DataField = 'ErrorCount'
      DataBinding.DataSource = dmErrors.dsSearch
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 2
      Width = 87
    end
    object edTotCost: TcxDBCurrencyEdit
      Left = 432
      Top = 27
      TabStop = False
      DataBinding.DataField = 'TotCost'
      DataBinding.DataSource = dmErrors.dsSearch
      Properties.Alignment.Horz = taRightJustify
      Style.Color = clBtnFace
      TabOrder = 3
      Width = 87
    end
    object edAvgCost: TcxDBCurrencyEdit
      Left = 432
      Top = 48
      TabStop = False
      DataBinding.DataField = 'AvgCost'
      DataBinding.DataSource = dmErrors.dsSearch
      Properties.Alignment.Horz = taRightJustify
      Style.Color = clBtnFace
      TabOrder = 4
      Width = 87
    end
    object edDateCreated: TcxDBTextEdit
      Left = 620
      Top = 27
      DataBinding.DataField = 'EntryDate'
      DataBinding.DataSource = dmErrors.dsSearch
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 5
      Width = 87
    end
    object edPossibleSolutions: TcxDBTextEdit
      Left = 620
      Top = 6
      DataBinding.DataField = 'SolutionCount'
      DataBinding.DataSource = dmErrors.dsSearch
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 6
      Width = 87
    end
    object btnStoriesList: TBitBtn
      Left = 530
      Top = 97
      Width = 177
      Height = 35
      Hint = 'view the list of stories'
      Caption = '&Building Awareness'
      Glyph.Data = {
        66090000424D660900000000000036000000280000001C0000001C0000000100
        18000000000030090000610B0000610B00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF101310101310004500004500
        0045000045000045000045000045000045000045000045000045000045000045
        00004500004500004500004500004500004500004500004500FF00FFFF00FFFF
        00FFFF00FF101310FFFFFF555555101310008000008000008000008000008000
        0080000080000080000080000080000080000080000080000080000080000080
        00008000008000008000004500FF00FFFF00FFFF00FFFF00FF787A7D10131010
        13106FCC8769CB8263CA7E5CC97957C77551C66F4BC56B45C46740C2633AC05E
        35BF592FBD552ABC5125BB4D20BA491CB8451CB8451CB8451CB8450080000045
        00FF00FFFF00FFFF00FFFF00FF101310FFFFFF5555551013106FCC8769CB8263
        CA7E5CC97957C77551C66F4BC56B45C46740C2633AC05E35BF592FBD552ABC51
        25BB4D20BA491CB8451CB8451CB845008000004500FF00FFFF00FFFF00FFFF00
        FF787A7D1013101013107DD09076CE8B6FCC8769CB8263CA7E5CC97957C77551
        C66F4BC56B45C46740C2633AC05E101310101310101310101310101310101310
        1CB845008000004500FF00FFFF00FFFF00FFFF00FF101310FFFFFF5555551013
        107DD09076CE8B6FCC8769CB8263CA7E5CC97957C77551C66F4BC56B45C46740
        C2633AC05E35BF592FBD552ABC5125BB4D20BA491CB845008000004500FF00FF
        FF00FFFF00FFFF00FF787A7D1013101013108ED49D87D39880D09379CF8E6FCC
        8769CB8263CA7E5CC97957C77551C66F4BC56B45C46740C2633AC05E35BF592F
        BD552ABC5125BB4D20BA49008000004500FF00FFFF00FFFF00FFFF00FF101310
        FFFFFF5555551013108ED49D87D39880D09379CF8E73CE896CCC8466CA805FC9
        7B5AC97754C7734EC56D48C46942C2653DC16037C05C2FBD552ABC5125BB4D00
        8000004500FF00FFFF00FFFF00FFFF00FF787A7D1013101013109CD7A695D5A1
        8ED49D87D39880D09379CF8E73CE896CCC8466CA805FC97B5AC97754C7734EC5
        6D48C46942C2653DC16037C05C32BF572DBD53008000004500FF00FFFF00FFFF
        00FFFF00FF101310FFFFFF5555551013109CD7A695D5A18ED49D87D39880D093
        79CF8E73CE896CCC8466CA805FC97B5AC97754C7734EC56D48C46942C2653DC1
        6037C05C32BF57008000004500FF00FFFF00FFFF00FFFF00FF787A7D10131010
        1310AADAB1A3D9AC9CD7A695D5A18ED49D87D39880D09379CF8E73CE896CCC84
        66CA805FC97B5AC97754C7734EC56D48C46942C2653DC16037C05C0080000045
        00FF00FFFF00FFFF00FFFF00FF101310FFFFFF555555101310AADAB1A3D9AC9C
        D7A695D5A18ED49D87D39880D09379CF8E73CE896CCC8466CA805FC97B5AC977
        54C7734EC56D48C46942C2653DC160008000004500FF00FFFF00FFFF00FFFF00
        FF787A7D101310101310ACDAB4ACDAB4AADAB1A3D9AC9CD7A695D5A18ED49D87
        D39880D09379CF8E73CE896CCC8466CA805FC97B5AC97754C7734EC56D48C469
        42C265008000004500FF00FFFF00FFFF00FFFF00FF101310FFFFFF5555551013
        10ACDAB4ACDAB4ACDAB4A6D9AF9FD8A998D7A491D49F8AD39A83D1967DD09076
        CE8B6CCC8466CA805FC97B5AC97754C7734EC56D48C469008000004500FF00FF
        FF00FFFF00FFFF00FF787A7D101310101310ACDAB4ACDAB4ACDAB4ACDAB4ACDA
        B4A6D9AF9FD8A998D7A491D49F8AD39A83D1967DD09076CE8B6FCC8769CB8263
        CA7E5CC97957C77551C66F008000004500FF00FFFF00FFFF00FFFF00FF101310
        FFFFFF555555101310ACDAB4ACDAB4ACDAB4ACDAB4ACDAB4A6D9AF9FD8A998D7
        A491D49F8AD39A83D1967DD09076CE8B6FCC8769CB8263CA7E5CC97957C77500
        8000004500FF00FFFF00FFFF00FFFF00FF787A7D101310101310ACDAB4ACDAB4
        ACDAB40080000045000045000045000045000045000045000045000045000045
        0000450000450000450069CB8263CA7E5CC979008000004500FF00FFFF00FFFF
        00FFFF00FF101310FFFFFF555555101310ACDAB4ACDAB400800022BA4B31BD57
        41C26553C67262CA7E6ECC877BCF9089D39A97D5A4A5D8ADACDAB40045006FCC
        8769CB8263CA7E008000004500FF00FFFF00FFFF00FFFF00FF787A7D10131010
        1310ACDAB4ACDAB4ACDAB40080001CB84522BA4B31BD5741C26553C67262CA7E
        6ECC877BCF9089D39A97D5A4A5D8AD00450076CE8B6FCC8769CB820080000045
        00FF00FFFF00FFFF00FFFF00FF101310FFFFFF555555101310ACDAB4ACDAB400
        80001CB8451CB84522BA4B31BD5741C26553C67262CA7E6ECC877BCF9089D39A
        97D5A40045007DD09076CE8B6FCC87008000004500FF00FFFF00FFFF00FFFF00
        FF787A7D101310101310ACDAB4ACDAB4ACDAB40080001CB8451CB8451CB84522
        BA4B31BD5741C26553C67262CA7E6ECC877BCF9089D39A00450087D39880D093
        79CF8E008000004500FF00FFFF00FFFF00FFFF00FF101310FFFFFF5555551013
        10ACDAB4ACDAB40080001CB8451CB8451CB8451CB84522BA4B31BD5741C26553
        C67262CA7E6ECC877BCF900045008ED49D87D39880D093008000004500FF00FF
        FF00FFFF00FFFF00FF787A7D101310101310ACDAB4ACDAB4ACDAB40080000080
        000080000080000080000080000080000282020484040788070B8A0C0F8C0F00
        800095D5A18ED49D87D398008000004500FF00FFFF00FFFF00FFFF00FF101310
        FFFFFF555555101310ACDAB4ACDAB4ACDAB4ACDAB4ACDAB4ACDAB4ACDAB4ACDA
        B4ACDAB4ACDAB4ACDAB4ACDAB4ACDAB4AADAB1A3D9AC9CD7A695D5A18ED49D00
        8000004500FF00FFFF00FFFF00FFFF00FF787A7D101310008000ACDAB4ACDAB4
        ACDAB4ACDAB4ACDAB4ACDAB4ACDAB4ACDAB4ACDAB4ACDAB4ACDAB4ACDAB4ACDA
        B4ACDAB4ACDAB4AADAB1A3D9AC9CD7A695D5A18ED49D004500FF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FF008000008000008000008000008000008000008000
        0080000080000080000080000080000080000080000080000080000080000080
        00008000008000008000008000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FF}
      TabOrder = 7
      OnClick = btnStoriesListClick
    end
    object btnPoliciesList: TBitBtn
      Left = 530
      Top = 138
      Width = 177
      Height = 35
      Caption = '&Corrective Actions'
      Enabled = False
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFDF7F7FBF7F7FBF7F7F
        BF7F7FBFBFBFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFF7F7FBF7F7FBF7F7FBF7F7FBF7F7FBFBFBFDFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FBFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FBF00008000008000
        0080000080000080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF7F7FBFFFFFFFFFFFFFFFFFFFFFFFFF7F7FBFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FBFFFFFFFFFFFFFFF
        FFFFFFFFFF7F7FBF7F7FBF7F7FBF7F7FBF7F7FBFBFBFDFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF7F7FBFFFFFFFFFFFFFFFFFFFFFFFFFBFBFDF7F7FBF7F7FBF7F7F
        BF7F7FBFBFBFDFFFFFFF000080000080000080000080000080FFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF7F7FBFFFFFFFFFFFFFFFFFFFFFFFFFBFBFDF7F7FBF7F7FBF7F7F
        BF7F7FBFBFBFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FBFFFFFFFFFFFFFFF
        FFFFFFFFFF7F7FBF7F7FBF7F7FBF7F7FBF7F7FBFBFBFDFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF7F7FBFFFFFFFFFFFFFFFFFFFFFFFFF7F7FBFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FBF00008000008000
        0080000080000080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FBFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFF7F7FBF7F7FBF7F7FBF7F7FBF7F7FBFBFBFDFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFDF7F7FBF7F7FBF7F7F
        BF7F7FBFBFBFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      TabOrder = 8
      OnClick = btnPoliciesClick
    end
  end
  object grdChangelog: TcxGrid [3]
    Left = 0
    Top = 253
    Width = 714
    Height = 346
    Align = alClient
    TabOrder = 1
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvLogEntries: TcxGridDBTableView
      OnKeyDown = gvLogEntriesKeyUp
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = gvLogEntriesEditing
      DataController.DataSource = dmErrors.dsErrorCauseChangeLog
      DataController.Filter.Active = True
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.InfoText = 'Click here to change the Cause'#39's Definition'
      NewItemRow.Visible = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.DataRowSizing = True
      OptionsData.Deleting = False
      OptionsView.NoDataToDisplayInfoText = '<The original definition remains unchanged>'
      OptionsView.CellAutoHeight = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmErrors.styOddRow
      object gvLogEntriesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvLogEntriesCauseID: TcxGridDBColumn
        DataBinding.FieldName = 'CauseID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvLogEntriesEntryDate: TcxGridDBColumn
        Caption = 'Entered on'
        DataBinding.FieldName = 'EntryDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 85
      end
      object gvLogEntriesEntryBy: TcxGridDBColumn
        Caption = 'Entered By'
        DataBinding.FieldName = 'EntryBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 92
      end
      object gvLogEntriesNewTitle: TcxGridDBColumn
        Caption = 'Definition of Cause'
        DataBinding.FieldName = 'NewDefinition'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        Properties.ScrollBars = ssBoth
        HeaderAlignmentHorz = taCenter
        Width = 520
      end
      object gvLogEntriesOldTitle: TcxGridDBColumn
        Caption = 'Old Title'
        DataBinding.FieldName = 'OldTitle'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
    end
    object Level1: TcxGridLevel
      GridView = gvLogEntries
    end
  end
  object PCTSecureGridPopUp: TcxGridPopupMenu
    Grid = grdChangelog
    PopupMenus = <>
    Left = 497
    Top = 2
  end
end
