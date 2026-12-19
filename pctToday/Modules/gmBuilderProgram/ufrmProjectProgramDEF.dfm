object frmProjectProgramDEF: TfrmProjectProgramDEF
  Left = 0
  Top = 0
  Caption = 'Builder Options to Project Options'
  ClientHeight = 822
  ClientWidth = 1889
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object Splitter1: TSplitter
    Left = 913
    Top = 42
    Height = 780
    ExplicitLeft = 545
    ExplicitTop = -82
    ExplicitHeight = 800
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 1889
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object pnlBuilder: TPanel
    Left = 0
    Top = 42
    Width = 913
    Height = 780
    Align = alLeft
    TabOrder = 1
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 911
      Height = 108
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Builder Options'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object btnAssign: TButton
        Left = 722
        Top = 71
        Width = 121
        Height = 25
        Caption = 'Assign Selected >>>'
        TabOrder = 0
        OnClick = btnAssignClick
      end
      object Panel1: TPanel
        Left = 1
        Top = 24
        Width = 903
        Height = 41
        Align = alTop
        TabOrder = 1
        object PCTResetGrid1: TPCTResetGrid
          Left = 16
          Top = 8
          Hint = 'Reset Grid to Default View'
          Caption = 'PCTResetGrid1'
          ParentShowHint = False
          ShowHint = True
          GridLink = grdBuilder
        end
        object SpeedButton2: TSpeedButton
          Left = 118
          Top = 1
          Width = 39
          Height = 39
          Align = alLeft
          Glyph.Data = {
            36100000424D3610000000000000360000002800000020000000200000000100
            2000000000000010000000000000000000000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFCFAFFEBF3EBFFF1F6
            F1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFF
            FEFFF7FAF7FFE8F0E7FFD0E1CFFFB2CEB0FF90B98EFF70A46DFF549351FF77A9
            74FFF3F8F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFDFEFDFFF3F7F3FFE0EBDFFFC6DBC5FFA6C7A4FF84B1
            82FF659E62FF4D8E49FF3B8338FF327D2EFF2F7B2BFF2F7B2BFF2E7B2AFF498C
            46FFE7EFE6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1F6F1FFD8E6
            D7FFBCD4BAFF9BBF99FF7AAA77FF5C9859FF468A42FF388134FF307C2CFF2F7B
            2AFF2F7B2BFF307C2CFF317D2DFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D
            48FFE7EFE6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF639C60FF4086
            3CFF347F30FF2F7B2BFF2E7B2AFF2F7B2BFF317C2DFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D
            48FFE5EDE4FFFFFEFEFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFD
            FCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFDFFFEFEFEFF307C2CFF317C
            2DFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B
            46FFDCE3D8FFF4F2EFFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1
            EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF4F3F1FF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B
            46FFDBE1D6FFF2F0EDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EF
            ECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B
            46FFDCE2D7FFF4F1EFFFF2F0EDFFF2EFEDFFF1EFECFFF1EFECFFF2EFEDFFF2F0
            EDFFF2F0EDFFF2EFEDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF317C2DFF478A
            43FFC8D7C3FFDDE4D8FFDCE3D7FFE7EAE2FFF1EFECFFF1EFECFFE7EAE2FFDCE3
            D7FFDCE3D7FFE7EAE2FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF317D2DFF317D2DFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF317D2DFF317D2DFF327D2EFF327D2EFF327D2EFF3680
            32FF4D9549FF51994DFF4F984BFF77AE73FFE8EAE3FFE7EAE2FF77AE73FF4F98
            4BFF4F984BFF77AE73FFE7E9E2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF3D8439FF3D8439FF317C2DFF327D2EFF327D
            2EFF327D2EFF317C2DFF3D8439FF3D8439FF327D2EFF327D2EFF327D2EFF3680
            32FF4D9649FF51994DFF4F984BFF77AE72FFE8EAE3FFE7EAE2FF77AE72FF4F98
            4BFF4F984BFF77AE72FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF317D2DFF3D8439FFB9D2B7FFBFD5BEFF478A43FF307C2CFF327D
            2EFF307C2CFF4B8D47FFC1D7BFFFB9D1B7FF3D8439FF317D2DFF317C2DFF478A
            43FFC9D8C4FFDEE5D9FFDDE4D8FFE7EAE2FFF1EFECFFF1EFECFFE8EAE3FFDDE4
            D8FFDDE4D8FFE7EAE2FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF317D2DFF3D8439FFC6DAC5FFFFFDFFFFACCAAAFF398135FF307C
            2CFF41863DFFBBD3B9FFFFFEFFFFC4D9C3FF3D8439FF317D2DFF317C2DFF478A
            43FFC9D8C5FFDFE5DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4
            D8FFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF307C2CFF5E995AFFE3ECE2FFF8F9F8FF8AB488FF3A83
            37FFA9C8A7FFFDFCFDFFD9E5D8FF569453FF307C2CFF327D2EFF327D2EFF3680
            32FF4D9649FF51994DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE73FF5098
            4BFF4F984BFF77AE73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF307C2CFF7BAB78FFF3F6F3FFE9F0E9FFBAD2
            B8FFF8F9F8FFE4EDE4FF649D61FF2F7B2BFF327D2EFF327D2EFF327D2EFF3680
            32FF4D9649FF51994DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE72FF4F98
            4BFF4F984BFF77AE73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF347F30FF9BBF99FFFAFAFAFFFDFC
            FDFFEBF1EBFF74A671FF307C2CFF327D2EFF327D2EFF327D2EFF317C2DFF478A
            43FFC9D8C5FFDFE5DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4
            D8FFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF2F7B2BFF7CAC79FFF5F7F5FFFDFC
            FEFFD0E0CFFF41873EFF307C2CFF327D2EFF327D2EFF327D2EFF317C2DFF478A
            43FFC9D8C5FFDFE5DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4
            D8FFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF2F7B2BFF649D61FFE4ECE3FFF8F9F8FFEEF3
            EEFFFAFAFAFF9CC09AFF347F30FF327D2EFF327D2EFF327D2EFF327D2EFF3680
            32FF4D9649FF51994DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE73FF4F98
            4BFF4F984BFF77AE73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF307C2CFF579453FFD9E5D8FFFDFCFDFFA8C7A6FF75A7
            72FFECF1EBFFF3F6F3FF7BAB79FF307C2CFF327D2EFF327D2EFF327D2EFF3680
            32FF4D9649FF51994DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE73FF4F98
            4BFF4F984BFF77AE73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF317D2DFF3D8439FFC4D9C3FFFFFEFFFFBBD3BAFF41863DFF307C
            2CFF8CB589FFF9F9F9FFE3ECE3FF5E995BFF307C2CFF327D2EFF317C2DFF478A
            43FFC9D8C5FFDFE5DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4
            D8FFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF317D2DFF3D8439FFB9D1B7FFC1D6C0FF4B8D47FF307C2CFF317D
            2DFF398135FFADCAABFFFFFDFFFFC7DAC6FF3D8439FF317D2DFF317C2DFF478A
            43FFC9D8C4FFDEE5D9FFDDE4D8FFE7EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4
            D8FFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF3D8439FF3D8439FF317C2DFF327D2EFF327D
            2EFF307C2CFF478A43FFBFD5BEFFB9D2B8FF3D8439FF317D2DFF327D2EFF3680
            32FF4D9649FF51994DFF4F984BFF77AE73FFE8EAE3FFE7EAE2FF77AE72FF4F98
            4BFF4F984BFF77AE72FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF317D2DFF317D2DFF327D2EFF327D2EFF327D
            2EFF327D2EFF317C2DFF3D8439FF3D8439FF327D2EFF327D2EFF327D2EFF3680
            32FF4D9549FF51994DFF4F984BFF77AE73FFE8EAE3FFE7EAE2FF77AE73FF4F98
            4BFF4F984BFF77AD73FFE7E9E2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF317D2DFF317D2DFF327D2EFF327D2EFF317C2DFF478A
            43FFC8D7C3FFDDE4D8FFDCE3D7FFE7EAE2FFF1EFECFFF1EFECFFE7EAE2FFDCE3
            D7FFDCE3D7FFE7E9E2FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B
            46FFDCE2D7FFF4F1EFFFF2F0EDFFF2EFEDFFF1EFECFFF1EFECFFF2EFEDFFF2F0
            EDFFF2F0EDFFF2EFEDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B
            46FFDBE1D6FFF2F0EDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EF
            ECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF307C2CFF317C
            2DFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B
            46FFDCE3D8FFF4F2EFFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1
            EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF4F3F1FF639C60FF4086
            3CFF347F30FF2F7B2BFF2E7B2AFF2F7B2BFF317C2DFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D
            48FFE5EDE4FFFFFEFEFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFD
            FCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFDFFFEFEFEFFF1F6F1FFD8E6
            D7FFBCD4BAFF9BBF99FF7AAA77FF5C9859FF468A42FF388134FF307C2CFF2F7B
            2AFF2F7B2BFF307C2CFF317D2DFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D
            48FFE7EFE6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFDFEFDFFF3F7F3FFE0EBDFFFC6DBC5FFA6C7A4FF84B1
            82FF659E62FF4D8E49FF3B8338FF327D2EFF2F7B2BFF2F7B2BFF2E7B2AFF498C
            46FFE7EFE6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFF
            FEFFF7FAF7FFE8F0E7FFD0E1CFFFB2CEB0FF90B98EFF70A46DFF549351FF77A9
            75FFF3F8F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFCFAFFEBF3EBFFF1F6
            F1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          OnClick = SpeedButton2Click
          ExplicitLeft = 126
          ExplicitTop = 2
        end
        object ToolBar1: TToolBar
          Left = 1
          Top = 1
          Width = 117
          Height = 39
          Align = alLeft
          AutoSize = True
          ButtonHeight = 38
          ButtonWidth = 39
          Caption = 'ToolBar1'
          Images = dmBuilderProgram.ButtonImageList
          TabOrder = 0
          object PCTRefreshButton1: TPCTRefreshButton
            Left = 0
            Top = 0
            Hint = 'Refresh Grid'
            Caption = 'PCTRefreshButton1'
            ImageIndex = 3
            ParentShowHint = False
            ShowHint = True
            GridLink = grdBuilder
          end
          object PCTCollapseAll1: TPCTCollapseAll
            Left = 39
            Top = 0
            Hint = 'Collapse All Groups'
            Caption = 'PCTCollapseAll1'
            ImageIndex = 6
            ParentShowHint = False
            ShowHint = True
            GridLink = grdBuilder
          end
          object PCTExpandAll1: TPCTExpandAll
            Left = 78
            Top = 0
            Hint = 'Expand All Groups'
            Caption = 'PCTExpandAll1'
            ImageIndex = 5
            ParentShowHint = False
            ShowHint = True
            GridLink = grdBuilder
          end
        end
        object btnSelectAll: TButton
          Left = 184
          Top = 8
          Width = 75
          Height = 25
          Caption = 'Select All'
          TabOrder = 1
          OnClick = btnSelectAllClick
        end
      end
      object cxLabel1: TcxLabel
        Left = 8
        Top = 71
        Caption = 'Builder'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 49
      end
      object edtBuilderName: TcxDBTextEdit
        Left = 55
        Top = 70
        DataBinding.DataField = 'BuilderName'
        DataBinding.DataSource = dsBuilderProgram
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 250
      end
      object cxLabel2: TcxLabel
        Left = 344
        Top = 71
        Caption = 'Program Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 429
      end
      object edtProgramName: TcxDBTextEdit
        Left = 435
        Top = 70
        DataBinding.DataField = 'ProgramName'
        DataBinding.DataSource = dsBuilderProgram
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 250
      end
    end
    object grdBuilder: TcxGrid
      Left = 1
      Top = 109
      Width = 911
      Height = 670
      Align = alClient
      TabOrder = 1
      object tvBuilder: TcxGridDBTableView
        DragMode = dmAutomatic
        OnMouseDown = tvBuilderMouseDown
        OnStartDrag = tvBuilderStartDrag
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvBuilderEditing
        DataController.DataSource = dsBuilderOptions
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvBuilderOptionCode
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.MultiSelect = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GridLines = glNone
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmBuilderProgram.styOddRow
        object tvBuilderID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvBuilderProgramID: TcxGridDBColumn
          Caption = 'Program ID'
          DataBinding.FieldName = 'ProgramID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvBuilderOptionID: TcxGridDBColumn
          Caption = 'Option ID'
          DataBinding.FieldName = 'OptionID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvBuilderSelected: TcxGridDBColumn
          DataBinding.FieldName = 'Selected'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvBuilderOptionCode: TcxGridDBColumn
          Caption = 'Builder Option Code'
          DataBinding.FieldName = 'OptionCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 117
        end
        object tvBuilderDescription: TcxGridDBColumn
          Caption = 'Builder Option'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 332
        end
        object tvBuilderGeneralCategoryID: TcxGridDBColumn
          Caption = 'General Category ID'
          DataBinding.FieldName = 'GeneralCategoryID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvBuilderGeneralCategory: TcxGridDBColumn
          Caption = 'General Category'
          DataBinding.FieldName = 'GeneralCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBuilderMainCategoryID: TcxGridDBColumn
          Caption = 'Main Category ID'
          DataBinding.FieldName = 'MainCategoryID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvBuilderSubCategoryID: TcxGridDBColumn
          Caption = 'Sub Category ID'
          DataBinding.FieldName = 'SubCategoryID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvBuilderMainCategory: TcxGridDBColumn
          Caption = 'Main Category'
          DataBinding.FieldName = 'MainCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          OnGetDisplayText = tvBuilderMainCategoryGetDisplayText
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBuilderCompanySubCategory: TcxGridDBColumn
          Caption = 'Company Sub Category'
          DataBinding.FieldName = 'CompanySubCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBuilderBuilderSubCategoryID: TcxGridDBColumn
          Caption = 'Builder Sub Category ID'
          DataBinding.FieldName = 'BuilderSubCategoryID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvBuilderBuilderSubCategory: TcxGridDBColumn
          Caption = 'Builder Sub Category'
          DataBinding.FieldName = 'BuilderSubCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBuilderChoice1: TcxGridDBColumn
          Caption = 'Choice 1'
          DataBinding.FieldName = 'Choice1'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBuilderChoice2: TcxGridDBColumn
          Caption = 'Choice 2'
          DataBinding.FieldName = 'Choice2'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBuilderLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvBuilderLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvBuilderAlreadySelected: TcxGridDBColumn
          Caption = 'Already Selected'
          DataBinding.FieldName = 'AlreadySelected'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvBuilderCalcUsed: TcxGridDBColumn
          Caption = '# of Uses'
          DataBinding.FieldName = 'CalcUsed'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvBuilderInactiveDate: TcxGridDBColumn
          Caption = 'Inactive Date'
          DataBinding.FieldName = 'InactiveDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 70
        end
      end
      object lvBuilder: TcxGridLevel
        GridView = tvBuilder
      end
    end
  end
  object pnlProject: TPanel
    Left = 916
    Top = 42
    Width = 973
    Height = 780
    Align = alClient
    TabOrder = 2
    object JvCaptionPanel2: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 971
      Height = 108
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Project Options'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Panel2: TPanel
        Left = 1
        Top = 24
        Width = 963
        Height = 42
        Align = alTop
        TabOrder = 0
        object SpeedButton1: TSpeedButton
          Left = 118
          Top = 1
          Width = 39
          Height = 40
          Align = alLeft
          Glyph.Data = {
            36100000424D3610000000000000360000002800000020000000200000000100
            2000000000000010000000000000000000000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFCFAFFEBF3EBFFF1F6
            F1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFF
            FEFFF7FAF7FFE8F0E7FFD0E1CFFFB2CEB0FF90B98EFF70A46DFF549351FF77A9
            74FFF3F8F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFDFEFDFFF3F7F3FFE0EBDFFFC6DBC5FFA6C7A4FF84B1
            82FF659E62FF4D8E49FF3B8338FF327D2EFF2F7B2BFF2F7B2BFF2E7B2AFF498C
            46FFE7EFE6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1F6F1FFD8E6
            D7FFBCD4BAFF9BBF99FF7AAA77FF5C9859FF468A42FF388134FF307C2CFF2F7B
            2AFF2F7B2BFF307C2CFF317D2DFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D
            48FFE7EFE6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF639C60FF4086
            3CFF347F30FF2F7B2BFF2E7B2AFF2F7B2BFF317C2DFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D
            48FFE5EDE4FFFFFEFEFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFD
            FCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFDFFFEFEFEFF307C2CFF317C
            2DFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B
            46FFDCE3D8FFF4F2EFFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1
            EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF4F3F1FF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B
            46FFDBE1D6FFF2F0EDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EF
            ECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B
            46FFDCE2D7FFF4F1EFFFF2F0EDFFF2EFEDFFF1EFECFFF1EFECFFF2EFEDFFF2F0
            EDFFF2F0EDFFF2EFEDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF317C2DFF478A
            43FFC8D7C3FFDDE4D8FFDCE3D7FFE7EAE2FFF1EFECFFF1EFECFFE7EAE2FFDCE3
            D7FFDCE3D7FFE7EAE2FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF317D2DFF317D2DFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF317D2DFF317D2DFF327D2EFF327D2EFF327D2EFF3680
            32FF4D9549FF51994DFF4F984BFF77AE73FFE8EAE3FFE7EAE2FF77AE73FF4F98
            4BFF4F984BFF77AE73FFE7E9E2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF3D8439FF3D8439FF317C2DFF327D2EFF327D
            2EFF327D2EFF317C2DFF3D8439FF3D8439FF327D2EFF327D2EFF327D2EFF3680
            32FF4D9649FF51994DFF4F984BFF77AE72FFE8EAE3FFE7EAE2FF77AE72FF4F98
            4BFF4F984BFF77AE72FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF317D2DFF3D8439FFB9D2B7FFBFD5BEFF478A43FF307C2CFF327D
            2EFF307C2CFF4B8D47FFC1D7BFFFB9D1B7FF3D8439FF317D2DFF317C2DFF478A
            43FFC9D8C4FFDEE5D9FFDDE4D8FFE7EAE2FFF1EFECFFF1EFECFFE8EAE3FFDDE4
            D8FFDDE4D8FFE7EAE2FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF317D2DFF3D8439FFC6DAC5FFFFFDFFFFACCAAAFF398135FF307C
            2CFF41863DFFBBD3B9FFFFFEFFFFC4D9C3FF3D8439FF317D2DFF317C2DFF478A
            43FFC9D8C5FFDFE5DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4
            D8FFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF307C2CFF5E995AFFE3ECE2FFF8F9F8FF8AB488FF3A83
            37FFA9C8A7FFFDFCFDFFD9E5D8FF569453FF307C2CFF327D2EFF327D2EFF3680
            32FF4D9649FF51994DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE73FF5098
            4BFF4F984BFF77AE73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF307C2CFF7BAB78FFF3F6F3FFE9F0E9FFBAD2
            B8FFF8F9F8FFE4EDE4FF649D61FF2F7B2BFF327D2EFF327D2EFF327D2EFF3680
            32FF4D9649FF51994DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE72FF4F98
            4BFF4F984BFF77AE73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF347F30FF9BBF99FFFAFAFAFFFDFC
            FDFFEBF1EBFF74A671FF307C2CFF327D2EFF327D2EFF327D2EFF317C2DFF478A
            43FFC9D8C5FFDFE5DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4
            D8FFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF2F7B2BFF7CAC79FFF5F7F5FFFDFC
            FEFFD0E0CFFF41873EFF307C2CFF327D2EFF327D2EFF327D2EFF317C2DFF478A
            43FFC9D8C5FFDFE5DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4
            D8FFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF2F7B2BFF649D61FFE4ECE3FFF8F9F8FFEEF3
            EEFFFAFAFAFF9CC09AFF347F30FF327D2EFF327D2EFF327D2EFF327D2EFF3680
            32FF4D9649FF51994DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE73FF4F98
            4BFF4F984BFF77AE73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF307C2CFF579453FFD9E5D8FFFDFCFDFFA8C7A6FF75A7
            72FFECF1EBFFF3F6F3FF7BAB79FF307C2CFF327D2EFF327D2EFF327D2EFF3680
            32FF4D9649FF51994DFF4F984BFF77AE73FFE8EAE3FFE7EAE3FF77AE73FF4F98
            4BFF4F984BFF77AE73FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF317D2DFF3D8439FFC4D9C3FFFFFEFFFFBBD3BAFF41863DFF307C
            2CFF8CB589FFF9F9F9FFE3ECE3FF5E995BFF307C2CFF327D2EFF317C2DFF478A
            43FFC9D8C5FFDFE5DAFFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4
            D8FFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF317D2DFF3D8439FFB9D1B7FFC1D6C0FF4B8D47FF307C2CFF317D
            2DFF398135FFADCAABFFFFFDFFFFC7DAC6FF3D8439FF317D2DFF317C2DFF478A
            43FFC9D8C4FFDEE5D9FFDDE4D8FFE7EAE3FFF1EFECFFF1EFECFFE8EAE3FFDDE4
            D8FFDDE4D8FFE8EAE3FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF3D8439FF3D8439FF317C2DFF327D2EFF327D
            2EFF307C2CFF478A43FFBFD5BEFFB9D2B8FF3D8439FF317D2DFF327D2EFF3680
            32FF4D9649FF51994DFF4F984BFF77AE73FFE8EAE3FFE7EAE2FF77AE72FF4F98
            4BFF4F984BFF77AE72FFE7EAE2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF317D2DFF317D2DFF327D2EFF327D2EFF327D
            2EFF327D2EFF317C2DFF3D8439FF3D8439FF327D2EFF327D2EFF327D2EFF3680
            32FF4D9549FF51994DFF4F984BFF77AE73FFE8EAE3FFE7EAE2FF77AE73FF4F98
            4BFF4F984BFF77AD73FFE7E9E2FFF2EFEDFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF317D2DFF317D2DFF327D2EFF327D2EFF317C2DFF478A
            43FFC8D7C3FFDDE4D8FFDCE3D7FFE7EAE2FFF1EFECFFF1EFECFFE7EAE2FFDCE3
            D7FFDCE3D7FFE7E9E2FFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B
            46FFDCE2D7FFF4F1EFFFF2F0EDFFF2EFEDFFF1EFECFFF1EFECFFF2EFEDFFF2F0
            EDFFF2F0EDFFF2EFEDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B
            46FFDBE1D6FFF2F0EDFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EF
            ECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFFF1EFECFF307C2CFF317C
            2DFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4A8B
            46FFDCE3D8FFF4F2EFFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1
            EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF3F1EEFFF4F3F1FF639C60FF4086
            3CFF347F30FF2F7B2BFF2E7B2AFF2F7B2BFF317C2DFF327D2EFF327D2EFF327D
            2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D
            48FFE5EDE4FFFFFEFEFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFD
            FCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFCFFFDFDFDFFFEFEFEFFF1F6F1FFD8E6
            D7FFBCD4BAFF9BBF99FF7AAA77FF5C9859FF468A42FF388134FF307C2CFF2F7B
            2AFF2F7B2BFF307C2CFF317D2DFF327D2EFF327D2EFF327D2EFF307C2CFF4B8D
            48FFE7EFE6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFDFEFDFFF3F7F3FFE0EBDFFFC6DBC5FFA6C7A4FF84B1
            82FF659E62FF4D8E49FF3B8338FF327D2EFF2F7B2BFF2F7B2BFF2E7B2AFF498C
            46FFE7EFE6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFF
            FEFFF7FAF7FFE8F0E7FFD0E1CFFFB2CEB0FF90B98EFF70A46DFF549351FF77A9
            75FFF3F8F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFCFAFFEBF3EBFFF1F6
            F1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          OnClick = SpeedButton1Click
          ExplicitLeft = 144
          ExplicitTop = 5
          ExplicitHeight = 38
        end
        object ToolBar2: TToolBar
          Left = 1
          Top = 1
          Width = 117
          Height = 40
          Align = alLeft
          AutoSize = True
          ButtonHeight = 38
          ButtonWidth = 39
          Caption = 'ToolBar1'
          Images = dmBuilderProgram.ButtonImageList
          TabOrder = 0
          object PCTRefreshButton2: TPCTRefreshButton
            Left = 0
            Top = 0
            Hint = 'Refresh Grid'
            Caption = 'PCTRefreshButton1'
            ImageIndex = 3
            ParentShowHint = False
            ShowHint = True
            GridLink = grdProject
          end
          object PCTCollapseAll2: TPCTCollapseAll
            Left = 39
            Top = 0
            Hint = 'Collapse All Groups'
            Caption = 'PCTCollapseAll1'
            ImageIndex = 6
            ParentShowHint = False
            ShowHint = True
            GridLink = grdProject
          end
          object PCTExpandAll2: TPCTExpandAll
            Left = 78
            Top = 0
            Hint = 'Expand All Groups'
            Caption = 'PCTExpandAll1'
            ImageIndex = 5
            ParentShowHint = False
            ShowHint = True
            GridLink = grdProject
          end
        end
      end
      object cxLabel3: TcxLabel
        Left = 17
        Top = 71
        Caption = 'Project Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 1
        AnchorX = 93
      end
      object edtProjectName: TcxDBTextEdit
        Left = 99
        Top = 70
        DataBinding.DataField = 'ProjectName'
        DataBinding.DataSource = dsProjectInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 350
      end
      object cxLabel4: TcxLabel
        Left = 676
        Top = 73
        Caption = 'Project Options Status'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 3
        AnchorX = 797
      end
      object cbProjectOptionsStatus: TcxDBLookupComboBox
        Left = 803
        Top = 72
        DataBinding.DataField = 'ProjectOptionsStatusID'
        DataBinding.DataSource = dsProjectInfo
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsProjectOptionsStatus
        TabOrder = 4
        Width = 145
      end
    end
    object grdProject: TcxGrid
      Left = 1
      Top = 109
      Width = 971
      Height = 670
      Align = alClient
      TabOrder = 1
      object tvProject: TcxGridDBTableView
        OnDblClick = tvProjectDblClick
        OnDragDrop = tvProjectDragDrop
        OnDragOver = tvProjectDragOver
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvProjectEditing
        DataController.DataSource = dsProjectOptions
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvProjectOptionCode
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsListShowFilteredItemsOnly = False
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.MultiSelect = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GridLines = glNone
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmBuilderProgram.styOddRow
        object tvProjectID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProjectProjectID: TcxGridDBColumn
          Caption = 'Project ID'
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProjectBuilderOptionsID: TcxGridDBColumn
          Caption = 'Builder Options ID'
          DataBinding.FieldName = 'BuilderOptionsID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProjectOptionCode: TcxGridDBColumn
          Caption = 'Option Code'
          DataBinding.FieldName = 'OptionCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 108
        end
        object tvProjectDescription: TcxGridDBColumn
          Caption = 'Project Option'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 440
        end
        object tvProjectBuilderSubCategoryID: TcxGridDBColumn
          Caption = 'Builder Sub Category'
          DataBinding.FieldName = 'BuilderSubCategory'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvProjectLoggedDate: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvProjectLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProjectBuilderorCustomer: TcxGridDBColumn
          Caption = 'Builder / Customer'
          DataBinding.FieldName = 'BuilderorCustomer'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Builder'
              ImageIndex = 0
              Value = 'B'
            end
            item
              Description = 'Customer'
              Value = 'C'
            end
            item
            end>
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProjectMainCategory: TcxGridDBColumn
          Caption = 'Main Category'
          DataBinding.FieldName = 'MainCategory'
          Visible = False
          OnGetDisplayText = tvBuilderMainCategoryGetDisplayText
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvProjectProjectRoomID: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'ProjectRoomID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsProjectRooms
          HeaderAlignmentHorz = taCenter
          Width = 96
        end
        object tvProjectProjectOptionSortOrder: TcxGridDBColumn
          Caption = 'Sort Order'
          DataBinding.FieldName = 'ProjectOptionSortOrder'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 55
        end
      end
      object lvProject: TcxGridLevel
        GridView = tvProject
      end
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end>
      end
      item
      end
      item
        Items = <
          item
            Action = acSave
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmBuilderProgram.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 352
    Top = 17
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object qryBuilderOptions: TFDQuery
    AfterOpen = qryBuilderOptionsAfterOpen
    CachedUpdates = True
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'DECLARE @PROGRAMID INT = :ProgramID'
      'DECLARE @PROJECTID INT = :ProjectID'
      ''
      'SELECT BO.ID'
      #9',BO.ProgramID'
      #9',BO.OptionID'
      #9',BO.OptionCode'
      #9',BO.Description'
      #9',AC.GeneralCategoryID'
      #9',AC.MainCategoryID'
      #9',AC.SubCategoryID'
      #9',BO.BuilderSubCategoryID'
      #9',BO.LevelID'
      #9',BO.LoggedDate'
      #9',BO.LoggedBy'
      #9',BO.HasLocation'
      #9',BO.HasQty'
      #9',O.InactiveDate'
      #9',G.Description AS GeneralCategory'
      '--'#9',M.Description AS MainCategory'
      
        ' '#9',FORMAT(ISNULL(M.MainSort,0),'#39'00'#39') + '#39'|'#39'+M.Description AS Main' +
        'Category'
      #9',BS.Description AS BuilderSubCategory'
      #9',S.Description AS CompanySubCategory'
      
        '  '#9',(SELECT COUNT(*) FROM CompanyOptions.dbo.ProjectOptions PO W' +
        'HERE PO.BuilderOptionsID = BO.ID AND PO.ProjectID = @PROJECTID) ' +
        'AS Used'
      ' '#9',REPLACE(CASE '
      #9#9'WHEN M.ChoiceType = '#39'Wood / Finish'#39' THEN'
      
        #9#9#9'(SELECT ISNULL(WT.Description,'#39#39')+'#39'-'#39'+ISNULL(F.Description,'#39#39 +
        ') +'#39';'#39' '
      #9#9#9' FROM CompanyOptions.dbo.BuilderFinishChoices1 FC1 '
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceWoodTypes WT ON WT.ID = FC1.W' +
        'oodTypeID'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceFinishes F ON F.ID = FC1.Fini' +
        'shID'
      #9#9#9' WHERE FC1.BuilderOptionsID = BO.ID'
      
        #9#9#9' GROUP BY ISNULL(WT.Description,'#39#39')+'#39'-'#39'+ISNULL(F.Description,' +
        #39#39') FOR XML PATH('#39#39'))'
      #9#9'WHEN M.ChoiceType = '#39'Hardware'#39' THEN '
      
        #9#9#9'(SELECT ISNULL(HST.Description,'#39#39')+'#39'-'#39'+ISNULL(HSS.Description' +
        ','#39#39')+'#39'-'#39'+ISNULL(HSC.Description,'#39#39') +'#39';'#39' '
      #9#9#9' FROM CompanyOptions.dbo.BuilderHardwareChoices1 HC1 '
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareStyles HST ON HST.ID ' +
        '= HC1.StyleID'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareSizes HSS ON HSS.ID =' +
        ' HC1.SizeID'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareCenters HSC ON HSC.ID' +
        ' = HC1.CenterID'
      #9#9#9' WHERE HC1.BuilderOptionsID = BO.ID'
      
        #9#9#9' GROUP BY ISNULL(HST.Description,'#39#39')+'#39'-'#39'+ISNULL(HSS.Descripti' +
        'on,'#39#39')+'#39'-'#39'+ISNULL(HSC.Description,'#39#39') FOR XML PATH('#39#39'))'
      #9#9'ELSE NULL END, '#39';'#39',CHAR(10)) AS Choice1'
      ''
      #9',REPLACE(CASE '
      #9#9'WHEN M.ChoiceType = '#39'Wood / Finish'#39' THEN'
      #9#9#9'(SELECT ISNULL(DS.Description,'#39#39') +'#39';'#39' '
      #9#9#9' FROM CompanyOptions.dbo.BuilderFinishChoices2 FC2 '
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceDoorStyles DS ON DS.ID = FC2.' +
        'DoorStyleID'
      #9#9#9'WHERE FC2.BuilderOptionsID = BO.ID'
      #9#9#9'GROUP BY ISNULL(DS.Description,'#39#39') FOR XML PATH('#39#39'))'
      #9#9'WHEN M.ChoiceType = '#39'Hardware'#39' THEN '
      #9#9#9'(SELECT ISNULL(HSF.Description,'#39#39') +'#39';'#39'  '
      #9#9#9' FROM CompanyOptions.dbo.BuilderHardwareChoices2 HC2'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareFinishes HSF ON HSF.I' +
        'D = HC2.FinishID'
      #9#9#9' WHERE HC2.BuilderOptionsID = BO.ID'
      #9#9#9' GROUP BY ISNULL(HSF.Description,'#39#39') FOR XML PATH('#39#39')) '
      #9#9'ELSE NULL END,'#39';'#39',CHAR(10)) AS Choice2'
      'FROM CompanyOptions.dbo.BuilderOptions BO'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionGeneralCategories G ON G.ID' +
        ' = AC.GeneralCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionMainCategories M ON M.ID = ' +
        'AC.MainCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionSubCategories S ON S.ID = A' +
        'C.SubCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderProgram BP ON BP.ID = BO.P' +
        'rogramID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.BuilderSubCategories BS ON B' +
        'S.ID = BO.BuilderSubCategoryID AND BS.BuilderID = BP.BuilderID'
      'WHERE BO.ProgramID = @PROGRAMID')
    Left = 156
    Top = 338
    ParamData = <
      item
        Name = 'PROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object qryBuilderOptionsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
    end
    object qryBuilderOptionsProgramID: TIntegerField
      FieldName = 'ProgramID'
      Origin = 'ProgramID'
    end
    object qryBuilderOptionsOptionID: TIntegerField
      FieldName = 'OptionID'
      Origin = 'OptionID'
    end
    object qryBuilderOptionsOptionCode: TStringField
      FieldName = 'OptionCode'
      Origin = 'OptionCode'
      Size = 150
    end
    object qryBuilderOptionsDescription: TStringField
      FieldName = 'Description'
      Origin = 'Description'
      Size = 250
    end
    object qryBuilderOptionsGeneralCategoryID: TIntegerField
      FieldName = 'GeneralCategoryID'
      Origin = 'GeneralCategoryID'
    end
    object qryBuilderOptionsGeneralCategory: TStringField
      FieldName = 'GeneralCategory'
      Origin = 'GeneralCategory'
      Size = 150
    end
    object qryBuilderOptionsMainCategoryID: TIntegerField
      FieldName = 'MainCategoryID'
      Origin = 'MainCategoryID'
    end
    object qryBuilderOptionsSubCategoryID: TIntegerField
      FieldName = 'SubCategoryID'
      Origin = 'SubCategoryID'
    end
    object qryBuilderOptionsCompanySubCategory: TStringField
      FieldName = 'CompanySubCategory'
      Origin = 'CompanySubCategory'
      Size = 150
    end
    object qryBuilderOptionsBuilderSubCategoryID: TIntegerField
      FieldName = 'BuilderSubCategoryID'
      Origin = 'BuilderSubCategoryID'
    end
    object qryBuilderOptionsBuilderSubCategory: TStringField
      FieldName = 'BuilderSubCategory'
      Origin = 'BuilderSubCategory'
      Size = 150
    end
    object qryBuilderOptionsLevelID: TIntegerField
      FieldName = 'LevelID'
      Origin = 'LevelID'
    end
    object qryBuilderOptionsLoggedDate: TSQLTimeStampField
      FieldName = 'LoggedDate'
      Origin = 'LoggedDate'
    end
    object qryBuilderOptionsLoggedBy: TStringField
      FieldName = 'LoggedBy'
      Origin = 'LoggedBy'
      Size = 50
    end
    object qryBuilderOptionsSelected: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'Selected'
    end
    object qryBuilderOptionsHasLocation: TBooleanField
      FieldName = 'HasLocation'
      Origin = 'HasLocation'
    end
    object qryBuilderOptionsHasQty: TBooleanField
      FieldName = 'HasQty'
      Origin = 'HasQty'
    end
    object qryBuilderOptionsCalcUsed: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'CalcUsed'
    end
    object qryBuilderOptionsUsed: TIntegerField
      FieldName = 'Used'
      Origin = 'Used'
      ReadOnly = True
    end
    object qryBuilderOptionsAlreadySelected: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'AlreadySelected'
    end
    object qryBuilderOptionsChoice1: TWideMemoField
      FieldName = 'Choice1'
      Origin = 'Choice1'
      ReadOnly = True
      BlobType = ftWideMemo
      Size = 2147483647
    end
    object qryBuilderOptionsChoice2: TWideMemoField
      FieldName = 'Choice2'
      Origin = 'Choice2'
      ReadOnly = True
      BlobType = ftWideMemo
      Size = 2147483647
    end
    object qryBuilderOptionsMainCategory: TWideStringField
      FieldName = 'MainCategory'
      Origin = 'MainCategory'
      ReadOnly = True
      Size = 4000
    end
  end
  object dsBuilderOptions: TDataSource
    DataSet = qryBuilderOptions
    Left = 156
    Top = 394
  end
  object qryBuilderProgram: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.ID'
      #9',P.Description AS ProgramName'
      #9',P.BuilderID'
      #9',C.Name AS BuilderName'
      'FROM CompanyOptions.dbo.BuilderProgram P'
      #9'INNER JOIN mpcs.dbo.Contractor C ON C.ID = P.BuilderID'
      'WHERE P.ID = :ProgramID'
      '')
    Left = 260
    Top = 80
    ParamData = <
      item
        Name = 'PROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end>
  end
  object dsBuilderProgram: TDataSource
    DataSet = qryBuilderProgram
    Left = 292
    Top = 80
  end
  object datProjectOptions: TFDQuery
    AfterDelete = datProjectOptionsAfterDelete
    OnNewRecord = datProjectOptionsNewRecord
    CachedUpdates = True
    Connection = dmBuilderProgram.conMPCS
    SQL.Strings = (
      'SELECT PO.ID'
      #9',PO.BuilderOptionsID'
      #9',PO.ProjectID'
      #9',PO.OptionCode'
      #9',PO.Description'
      #9',PO.BuilderSubCategoryID'
      #9',PO.LoggedDate'
      #9',PO.LoggedBy'
      #9',PO.HasLocation'
      #9',PO.HasQty'
      ' '#9',PO.BuilderorCustomer'
      ' '#9',PO.ProjectRoomID'
      ' '#9',PO.ProjectOptionSortOrder'
      'FROM CompanyOptions.dbo.ProjectOptions PO'
      'WHERE PO.ProjectID = :ProjectID')
    Left = 972
    Top = 282
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
    object datProjectOptionsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datProjectOptionsBuilderOptionsID: TIntegerField
      FieldName = 'BuilderOptionsID'
      Origin = 'BuilderOptionsID'
    end
    object datProjectOptionsProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
    end
    object datProjectOptionsOptionCode: TStringField
      FieldName = 'OptionCode'
      Origin = 'OptionCode'
      Size = 50
    end
    object datProjectOptionsDescription: TStringField
      FieldName = 'Description'
      Origin = 'Description'
      Size = 500
    end
    object datProjectOptionsBuilderSubCategoryID: TIntegerField
      FieldName = 'BuilderSubCategoryID'
      Origin = 'BuilderSubCategoryID'
    end
    object datProjectOptionsLoggedDate: TSQLTimeStampField
      FieldName = 'LoggedDate'
      Origin = 'LoggedDate'
    end
    object datProjectOptionsLoggedBy: TStringField
      FieldName = 'LoggedBy'
      Origin = 'LoggedBy'
      Size = 50
    end
    object datProjectOptionsHasLocation: TBooleanField
      FieldName = 'HasLocation'
      Origin = 'HasLocation'
    end
    object datProjectOptionsHasQty: TBooleanField
      FieldName = 'HasQty'
      Origin = 'HasQty'
    end
    object datProjectOptionsBuilderorCustomer: TStringField
      FieldName = 'BuilderorCustomer'
      Origin = 'BuilderorCustomer'
      FixedChar = True
      Size = 1
    end
    object datProjectOptionsMainCategory: TStringField
      FieldKind = fkLookup
      FieldName = 'MainCategory'
      LookupDataSet = qryCategories
      LookupKeyFields = 'BuilderOptionsID'
      LookupResultField = 'MainCategory'
      KeyFields = 'BuilderOptionsID'
      Size = 150
      Lookup = True
    end
    object datProjectOptionsSubCategory: TStringField
      FieldKind = fkLookup
      FieldName = 'SubCategory'
      LookupDataSet = qryCategories
      LookupKeyFields = 'BuilderOptionsID'
      LookupResultField = 'SubCategory'
      KeyFields = 'BuilderOptionsID'
      Size = 150
      Lookup = True
    end
    object datProjectOptionsBuilderSubCategory: TStringField
      FieldKind = fkLookup
      FieldName = 'BuilderSubCategory'
      LookupDataSet = qryBuilderSubCategories
      LookupKeyFields = 'ID'
      LookupResultField = 'Description'
      KeyFields = 'BuilderSubCategoryID'
      Size = 150
      Lookup = True
    end
    object datProjectOptionsProjectRoomID: TIntegerField
      FieldName = 'ProjectRoomID'
      Origin = 'ProjectRoomID'
    end
    object datProjectOptionsProjectOptionSortOrder: TBCDField
      FieldName = 'ProjectOptionSortOrder'
      Origin = 'ProjectOptionSortOrder'
      Precision = 5
      Size = 1
    end
  end
  object dsProjectOptions: TDataSource
    DataSet = datProjectOptions
    Left = 1004
    Top = 282
  end
  object datProjectInfo: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT PP.ID'
      #9',PP.ProjectName'
      #9',PP.ProjectOptionsStatusID'
      'FROM mpcs.dbo.ProductProjects PP '
      'WHERE PP.ID = :ProjectID'
      '')
    Left = 1238
    Top = 75
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsProjectInfo: TDataSource
    DataSet = datProjectInfo
    Left = 1270
    Top = 75
  end
  object qryOptionsLookup: TFDQuery
    CachedUpdates = True
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT BO.ID'
      #9',BO.OptionCode'
      #9',BO.Description'
      #9',AC.GeneralCategoryID'
      #9',AC.MainCategoryID'#9
      #9',AC.SubCategoryID'
      #9',BO.BuilderSubCategoryID '
      #9',BO.HasLocation'
      #9',BO.HasQty'
      'FROM CompanyOptions.dbo.BuilderOptions BO'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID')
    Left = 440
    Top = 288
  end
  object qryBuilderSubCategories: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',BuilderID'
      #9',Description'
      #9',SubSort'
      'FROM CompanyOptions.dbo.BuilderSubCategories'
      'WHERE BuilderID = :BuilderID'
      'ORDER BY Description')
    Left = 1340
    Top = 338
    ParamData = <
      item
        Name = 'BUILDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsBuilderSubCategories: TDataSource
    DataSet = qryBuilderSubCategories
    Left = 1372
    Top = 338
  end
  object cmdCopyOptionsChoices: TFDCommand
    Connection = dmBuilderProgram.conMPCS
    CommandText.Strings = (
      'DECLARE @PROGRAMID INT = :ProgramID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @PROJECTID INT = :ProjectID '
      ''
      
        '/***************************************************************' +
        '************************************************/'
      ';WITH FinishChoices1 AS ('
      
        #9'SELECT O.ID AS BuilderOptionsID, C.WoodTypeID, C.FinishID, @PRO' +
        'JECTID AS ProjectID, PO.ID AS ProjectOptionsID'
      #9'FROM CompanyOptions.dbo.BuilderOptions O'
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderFinishChoices1 C ON C.Bui' +
        'lderOptionsID = O.ID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.BuilderO' +
        'ptionsID = O.ID'
      #9'WHERE O.ProgramID = @PROGRAMID)'
      ''
      'MERGE CompanyOptions.dbo.ProjectFinishChoices1 su'
      'USING FinishChoices1 sa '
      
        #9'ON su.ProjectID = sa.ProjectID AND su.ProjectOptionsID = sa.Pro' +
        'jectOptionsID AND su.WoodTypeID = sa.WoodTypeID AND su.FinishID ' +
        '= sa.FinishID'
      ''
      'WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (ProjectID, ProjectOptionsID, WoodTypeID, FinishID)'
      
        #9'VALUES (sa.ProjectID, sa.ProjectOptionsID, sa.WoodTypeID, sa.Fi' +
        'nishID);'
      ''
      ''
      
        '/***************************************************************' +
        '************************************************/'
      ';WITH FinishChoices2 AS ('
      
        #9'SELECT O.ID AS BuilderOptionsID, @PROJECTID AS ProjectID, C.Doo' +
        'rStyleID, PO.ID AS ProjectOptionsID'
      #9'FROM CompanyOptions.dbo.BuilderOptions O'
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderFinishChoices2 C ON C.Bui' +
        'lderOptionsID = O.ID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.BuilderO' +
        'ptionsID = O.ID'
      #9'WHERE O.ProgramID = @PROGRAMID)'
      ''
      'MERGE CompanyOptions.dbo.ProjectFinishChoices2 su'
      'USING FinishChoices2 sa '
      
        #9'ON su.ProjectID = sa.ProjectID AND su.ProjectOptionsID = sa.Pro' +
        'jectOptionsID AND su.DoorStyleID = sa.DoorStyleID'
      ''
      'WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (ProjectID, ProjectOptionsID, DoorStyleID)'
      #9'VALUES (sa.ProjectID, sa.ProjectOptionsID, sa.DoorStyleID);'
      ''
      ''
      
        '/***************************************************************' +
        '************************************************/'
      ';WITH HardwareChoices1 AS ('
      
        #9'SELECT @PROJECTID AS ProjectID, O.ID AS BuilderOptionsID, C.Sty' +
        'leID,  C.SizeID,  C.CenterID, PO.ID AS ProjectOptionsID'
      #9'FROM CompanyOptions.dbo.BuilderOptions O'
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderHardwareChoices1 C ON C.B' +
        'uilderOptionsID = O.ID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.BuilderO' +
        'ptionsID = O.ID'
      #9'WHERE O.ProgramID = @PROGRAMID)'
      ''
      'MERGE CompanyOptions.dbo.ProjectHardwareChoices1 su'
      'USING HardwareChoices1 sa '
      
        #9'ON su.ProjectID = sa.ProjectID AND su.ProjectOptionsID = sa.Pro' +
        'jectOptionsID AND su.StyleID = sa.StyleID AND su.SizeID = sa.Siz' +
        'eID AND su.CenterID = sa.CenterID'
      ''
      'WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (ProjectID, ProjectOptionsID, StyleID, SizeID, CenterID)'
      
        #9'VALUES (sa.ProjectID, sa.ProjectOptionsID, sa.StyleID, sa.SizeI' +
        'D, sa.CenterID);'
      ''
      ''
      
        '/***************************************************************' +
        '************************************************/'
      ';WITH HardwareChoices2 AS ('
      
        #9'SELECT @PROJECTID AS ProjectID, O.ID AS BuilderOptionsID, C.Fin' +
        'ishID, PO.ID AS ProjectOptionsID'
      #9'FROM CompanyOptions.dbo.BuilderOptions O'
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderHardwareChoices2 C ON C.B' +
        'uilderOptionsID = O.ID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.BuilderO' +
        'ptionsID = O.ID'
      #9'WHERE O.ProgramID = @PROGRAMID)'
      ''
      'MERGE CompanyOptions.dbo.ProjectHardwareChoices2 su'
      'USING HardwareChoices2 sa '
      
        #9'ON su.ProjectID = sa.ProjectID AND su.ProjectOptionsID = sa.Pro' +
        'jectOptionsID AND su.FinishID = sa.FinishID'
      ''
      'WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (ProjectID, ProjectOptionsID, FinishID)'
      #9'VALUES (sa.ProjectID, sa.ProjectOptionsID, sa.FinishID);'
      ''
      
        '/***************************************************************' +
        '************************************************/'
      '')
    ParamData = <
      item
        Name = 'PROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 248
    Top = 251
  end
  object updProgramID: TFDCommand
    Connection = dmBuilderProgram.conMPCS
    CommandText.Strings = (
      'UPDATE ProductProjects SET OptionsProgramID = :ProgramID'
      'WHERE ID = :ProjectID')
    ParamData = <
      item
        Name = 'PROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 280
    Top = 352
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 640
    Top = 320
  end
  object qryCategories: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'BO.ID AS BuilderOptionsID'
      #9',AC.*'
      #9',GC.Description AS GeneralCategory'
      '--'#9',MC.Description AS MainCategory'
      #9',SC.Description AS SubCategory'
      
        #9',FORMAT(ISNULL(MC.MainSort,0),'#39'00'#39') + '#39'|'#39'+MC.Description AS Mai' +
        'nCategory'
      'FROM CompanyOptions.dbo.OptionsAllCategories AC'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionGeneralCategories GC ON GC.' +
        'ID = AC.GeneralCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.ID ' +
        '= AC.MainCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionSubCategories SC ON SC.ID =' +
        ' AC.SubCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.Options O ON O.CategoriesID = AC.' +
        'ID'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.OptionID ' +
        '= O.ID'
      'ORDER BY '
      #9'GC.Description'
      #9',MC.Description'
      #9',SC.Description')
    Left = 972
    Top = 362
  end
  object dsCategories: TDataSource
    DataSet = qryCategories
    Left = 1012
    Top = 362
  end
  object qryProjectRooms: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',ProjectID'
      #9',Description'
      'FROM CompanyOptions.dbo.ProjectRooms'
      'WHERE ProjectID = :ProjectID'
      '')
    Left = 1604
    Top = 466
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProjectRooms: TDataSource
    DataSet = qryProjectRooms
    Left = 1604
    Top = 522
  end
  object qryProjectOptionsStatus: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.ProjectOptionsStatus'
      'ORDER BY Description'
      '')
    Left = 1668
    Top = 290
  end
  object dsProjectOptionsStatus: TDataSource
    DataSet = qryProjectOptionsStatus
    Left = 1668
    Top = 346
  end
end
