object frmBuilderOptionsDEF: TfrmBuilderOptionsDEF
  Left = 0
  Top = 0
  Caption = 'Create Builder Options'
  ClientHeight = 842
  ClientWidth = 1516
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
  DesignSize = (
    1516
    842)
  TextHeight = 15
  object Splitter1: TSplitter
    Left = 545
    Top = 42
    Height = 800
    ExplicitLeft = 992
    ExplicitTop = 592
    ExplicitHeight = 100
  end
  object pnlCompany: TPanel
    Left = 0
    Top = 42
    Width = 545
    Height = 800
    Align = alLeft
    TabOrder = 0
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 543
      Height = 110
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Company Options'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label2: TLabel
        Left = 17
        Top = 71
        Width = 160
        Height = 25
        Caption = 'Company Options'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object btnAssign: TButton
        Left = 306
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
        Width = 535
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
          GridLink = grdCompany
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
            GridLink = grdCompany
          end
          object PCTCollapseAll1: TPCTCollapseAll
            Left = 39
            Top = 0
            Hint = 'Collapse All Groups'
            Caption = 'PCTCollapseAll1'
            ImageIndex = 6
            ParentShowHint = False
            ShowHint = True
            GridLink = grdCompany
          end
          object PCTExpandAll1: TPCTExpandAll
            Left = 78
            Top = 0
            Hint = 'Expand All Groups'
            Caption = 'PCTExpandAll1'
            ImageIndex = 5
            ParentShowHint = False
            ShowHint = True
            GridLink = grdCompany
          end
        end
      end
    end
    object grdCompany: TcxGrid
      Left = 1
      Top = 111
      Width = 543
      Height = 688
      Align = alClient
      TabOrder = 1
      object tvCompany: TcxGridDBTableView
        DragMode = dmAutomatic
        OnMouseDown = tvCompanyMouseDown
        OnStartDrag = tvCompanyStartDrag
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvCompanyEditing
        DataController.DataSource = dsCompanyOptions
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skSum
            Column = tvCompanyUsed
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvCompanyCalcUsed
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
        object tvCompanySelected: TcxGridDBColumn
          Caption = 'Select'
          DataBinding.FieldName = 'Selected'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvCompanyID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvCompanyGeneralCategoryID: TcxGridDBColumn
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
        object tvCompanyMainCategoryID: TcxGridDBColumn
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
        object tvCompanySubCategoryID: TcxGridDBColumn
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
        object tvCompanyBuilderSubCategoryID: TcxGridDBColumn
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
        object tvCompanyOptionCode: TcxGridDBColumn
          Caption = 'Option Code'
          DataBinding.FieldName = 'OptionCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvCompanyGeneralCategory: TcxGridDBColumn
          Caption = 'General Category'
          DataBinding.FieldName = 'GeneralCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvCompanyDescription: TcxGridDBColumn
          Caption = 'Option Description'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 210
        end
        object tvCompanyMainCategory: TcxGridDBColumn
          Caption = 'Main Category'
          DataBinding.FieldName = 'MainCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 150
        end
        object tvCompanyLevelID: TcxGridDBColumn
          Caption = 'Level ID'
          DataBinding.FieldName = 'LevelID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 55
        end
        object tvCompanySubSort: TcxGridDBColumn
          Caption = 'Sub Sort'
          DataBinding.FieldName = 'SubSort'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvCompanySortedMainCategory: TcxGridDBColumn
          Caption = 'Main Category'
          DataBinding.FieldName = 'SortedMainCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          OnGetDisplayText = tvCompanySortedMainCategoryGetDisplayText
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvCompanyAlreadySelected: TcxGridDBColumn
          Caption = 'Already Selected'
          DataBinding.FieldName = 'AlreadySelected'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvCompanyUsed: TcxGridDBColumn
          DataBinding.FieldName = 'Used'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          VisibleForCustomization = False
          Width = 55
        end
        object tvCompanyCalcUsed: TcxGridDBColumn
          Caption = '# of Uses'
          DataBinding.FieldName = 'CalcUsed'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvCompanyInActiveDate: TcxGridDBColumn
          Caption = 'In Active Date'
          DataBinding.FieldName = 'InActiveDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
        end
      end
      object lvCompany: TcxGridLevel
        GridView = tvCompany
      end
    end
  end
  object pnlBuilder: TPanel
    Left = 548
    Top = 42
    Width = 968
    Height = 800
    Align = alClient
    TabOrder = 1
    object JvCaptionPanel2: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 966
      Height = 110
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
      object cxLabel1: TcxLabel
        Left = 37
        Top = 74
        Caption = 'Builder'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 78
      end
      object cxLabel2: TcxLabel
        Left = 488
        Top = 76
        Caption = 'Program Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 1
        AnchorX = 573
      end
      object edtDescription: TcxDBTextEdit
        Left = 579
        Top = 74
        DataBinding.DataField = 'ProgramName'
        DataBinding.DataSource = dsBuilderProgram
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 350
      end
      object edtBuilderName: TcxDBTextEdit
        Left = 84
        Top = 73
        DataBinding.DataField = 'BuilderName'
        DataBinding.DataSource = dsBuilderProgram
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 350
      end
      object Panel2: TPanel
        Left = 1
        Top = 24
        Width = 958
        Height = 41
        Align = alTop
        TabOrder = 4
        object SpeedButton1: TSpeedButton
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
          OnClick = SpeedButton1Click
          ExplicitLeft = 144
          ExplicitTop = 5
          ExplicitHeight = 38
        end
        object ToolBar2: TToolBar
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
          object PCTRefreshButton2: TPCTRefreshButton
            Left = 0
            Top = 0
            Hint = 'Refresh Grid'
            Caption = 'PCTRefreshButton1'
            ImageIndex = 3
            ParentShowHint = False
            ShowHint = True
            GridLink = grdBuilder
          end
          object PCTCollapseAll2: TPCTCollapseAll
            Left = 39
            Top = 0
            Hint = 'Collapse All Groups'
            Caption = 'PCTCollapseAll1'
            ImageIndex = 6
            ParentShowHint = False
            ShowHint = True
            GridLink = grdBuilder
          end
          object PCTExpandAll2: TPCTExpandAll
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
      end
    end
    object grdBuilder: TcxGrid
      Left = 1
      Top = 111
      Width = 966
      Height = 688
      Align = alClient
      TabOrder = 1
      object tvBuilder: TcxGridDBTableView
        OnDblClick = tvBuilderDblClick
        OnDragDrop = tvBuilderDragDrop
        OnDragOver = tvBuilderDragOver
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvBuilderEditing
        DataController.DataSource = dsBuilderOptions
        DataController.Filter.Options = [fcoCaseInsensitive, fcoSoftNull]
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
        Filtering.ColumnFilteredItemsListShowFilteredItemsOnly = False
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
        object tvBuilderCompanyOptionCode: TcxGridDBColumn
          Caption = 'Company Option Code'
          DataBinding.FieldName = 'CompanyOptionCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvBuilderCategoriesID: TcxGridDBColumn
          DataBinding.FieldName = 'CategoriesID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          Width = 55
        end
        object tvBuilderOptionCode: TcxGridDBColumn
          Caption = 'Option Code'
          DataBinding.FieldName = 'OptionCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBuilderDescription: TcxGridDBColumn
          Caption = 'Option Description'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 461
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
        object tvBuilderMainCategory: TcxGridDBColumn
          Caption = 'Main Category'
          DataBinding.FieldName = 'MainCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          OnGetDisplayText = tvCompanySortedMainCategoryGetDisplayText
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBuilderBuilderSubCategoryID: TcxGridDBColumn
          Caption = 'Builder Sub Category'
          DataBinding.FieldName = 'BuilderSubCategoryID'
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
          Properties.ListSource = dsBuilderSubCategories
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBuilderSubCategory: TcxGridDBColumn
          Caption = 'Company Sub Category'
          DataBinding.FieldName = 'SubCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBuilderInactiveDate: TcxGridDBColumn
          Caption = 'Inactive Date'
          DataBinding.FieldName = 'InactiveDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.UseNullString = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvBuilder: TcxGridLevel
        GridView = tvBuilder
      end
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 1516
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
  object btnBuilderSubCategories: TButton
    Left = 1351
    Top = 11
    Width = 147
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Builder Sub Categories'
    TabOrder = 3
    OnClick = btnBuilderSubCategoriesClick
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
    Left = 956
    Top = 40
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
    Left = 988
    Top = 40
  end
  object qryCompanyOptions: TFDQuery
    AfterOpen = qryCompanyOptionsAfterOpen
    CachedUpdates = True
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'DECLARE @PROGRAMID INT = :ProgramID'
      'SELECT O.ID'
      #9',O.OptionCode'
      #9',O.Description'
      #9',AC.GeneralCategoryID'
      #9',G.Description AS GeneralCategory'
      #9',AC.MainCategoryID'#9
      #9',M.Description AS  MainCategory'#9
      #9',AC.SubCategoryID'
      #9',C.Description AS SubCategory'
      #9',NULL AS BuilderSubCategoryID '
      #9',O.LevelID'
      #9',O.InActiveDate'
      #9',C.SubSort'
      
        #9',FORMAT(ISNULL(C.SubSort,0),'#39'00'#39') + '#39'|'#39'+C.Description AS Sorted' +
        'SubCategory'
      
        #9',FORMAT(ISNULL(M.MainSort,0),'#39'00'#39') + '#39'|'#39'+M.Description AS Sorte' +
        'dMainCategory'
      
        #9',(SELECT COUNT(*) FROM CompanyOptions.dbo.BuilderOptions WHERE ' +
        'OptionID = O.ID AND ProgramID = @PROGRAMID) AS Used'
      'FROM CompanyOptions.dbo.Options O'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionSubCategories C ON C.ID = A' +
        'C.SubCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionMainCategories M ON M.ID = ' +
        'AC.MainCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionGeneralCategories G ON G.ID' +
        ' = AC.GeneralCategoryID'
      ' ')
    Left = 88
    Top = 296
    ParamData = <
      item
        Name = 'PROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object qryCompanyOptionsSelected: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'Selected'
    end
    object qryCompanyOptionsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object qryCompanyOptionsOptionCode: TStringField
      FieldName = 'OptionCode'
      Origin = 'OptionCode'
      Size = 150
    end
    object qryCompanyOptionsDescription: TStringField
      FieldName = 'Description'
      Origin = 'Description'
      Size = 250
    end
    object qryCompanyOptionsGeneralCategoryID: TIntegerField
      FieldName = 'GeneralCategoryID'
      Origin = 'GeneralCategoryID'
    end
    object qryCompanyOptionsMainCategoryID: TIntegerField
      FieldName = 'MainCategoryID'
      Origin = 'MainCategoryID'
    end
    object qryCompanyOptionsSubCategoryID: TIntegerField
      FieldName = 'SubCategoryID'
      Origin = 'SubCategoryID'
    end
    object qryCompanyOptionsBuilderSubCategoryID: TIntegerField
      FieldName = 'BuilderSubCategoryID'
      Origin = 'BuilderSubCategoryID'
      ReadOnly = True
    end
    object qryCompanyOptionsLevelID: TIntegerField
      FieldName = 'LevelID'
      Origin = 'LevelID'
    end
    object qryCompanyOptionsSubSort: TIntegerField
      FieldName = 'SubSort'
      Origin = 'SubSort'
    end
    object qryCompanyOptionsSortedSubCategory: TWideStringField
      FieldName = 'SortedSubCategory'
      Origin = 'SortedSubCategory'
      ReadOnly = True
      Size = 4000
    end
    object qryCompanyOptionsSortedMainCategory: TWideStringField
      FieldName = 'SortedMainCategory'
      Origin = 'SortedMainCategory'
      ReadOnly = True
      Size = 4000
    end
    object qryCompanyOptionsAlreadySelected: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'AlreadySelected'
    end
    object qryCompanyOptionsUsed: TIntegerField
      FieldName = 'Used'
      Origin = 'Used'
      ReadOnly = True
    end
    object qryCompanyOptionsCalcUsed: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'CalcUsed'
    end
    object qryCompanyOptionsGeneralCategory: TStringField
      FieldName = 'GeneralCategory'
      Origin = 'GeneralCategory'
      Size = 150
    end
    object qryCompanyOptionsMainCategory: TStringField
      FieldName = 'MainCategory'
      Origin = 'MainCategory'
      Size = 150
    end
    object qryCompanyOptionsSubCategory: TStringField
      FieldName = 'SubCategory'
      Origin = 'SubCategory'
      Size = 150
    end
    object qryCompanyOptionsInActiveDate: TSQLTimeStampField
      FieldName = 'InActiveDate'
      Origin = 'InActiveDate'
    end
  end
  object dsCompanyOptions: TDataSource
    DataSet = qryCompanyOptions
    Left = 120
    Top = 296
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
        ActionBar = ActionToolBar1
      end
      item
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
  object datBuilderOptions: TFDQuery
    AfterDelete = datBuilderOptionsAfterDelete
    OnNewRecord = datBuilderOptionsNewRecord
    CachedUpdates = True
    Connection = dmBuilderProgram.conMPCS
    SQL.Strings = (
      'SELECT BO.ID'
      #9',BO.ProgramID'
      #9',BO.OptionID'
      #9',BO.OptionCode'
      #9',BO.Description'
      #9',BO.BuilderSubCategoryID'
      #9',BO.LoggedDate'
      #9',BO.LoggedBy'
      'FROM CompanyOptions.dbo.BuilderOptions BO'
      'WHERE BO.ProgramID = :ProgramID')
    Left = 596
    Top = 250
    ParamData = <
      item
        Name = 'PROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object datBuilderOptionsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datBuilderOptionsProgramID: TIntegerField
      FieldName = 'ProgramID'
      Origin = 'ProgramID'
    end
    object datBuilderOptionsOptionID: TIntegerField
      FieldName = 'OptionID'
      Origin = 'OptionID'
    end
    object datBuilderOptionsOptionCode: TStringField
      FieldName = 'OptionCode'
      Origin = 'OptionCode'
      Size = 150
    end
    object datBuilderOptionsDescription: TStringField
      FieldName = 'Description'
      Origin = 'Description'
      Size = 250
    end
    object datBuilderOptionsCategoriesID: TIntegerField
      FieldKind = fkLookup
      FieldName = 'CategoriesID'
      LookupDataSet = qryOptionsLookup
      LookupKeyFields = 'ID'
      LookupResultField = 'CategoriesID'
      KeyFields = 'OptionID'
      Lookup = True
    end
    object datBuilderOptionsBuilderSubCategoryID: TIntegerField
      FieldName = 'BuilderSubCategoryID'
      Origin = 'BuilderSubCategoryID'
    end
    object datBuilderOptionsLoggedDate: TSQLTimeStampField
      FieldName = 'LoggedDate'
      Origin = 'LoggedDate'
    end
    object datBuilderOptionsLoggedBy: TStringField
      FieldName = 'LoggedBy'
      Origin = 'LoggedBy'
      Size = 50
    end
    object datBuilderOptionsGeneralCategory: TStringField
      FieldKind = fkLookup
      FieldName = 'GeneralCategory'
      LookupDataSet = qryCategories
      LookupKeyFields = 'ID'
      LookupResultField = 'GeneralCategory'
      KeyFields = 'CategoriesID'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
      Lookup = True
    end
    object datBuilderOptionsMainCategory: TStringField
      FieldKind = fkLookup
      FieldName = 'MainCategory'
      LookupDataSet = qryCategories
      LookupKeyFields = 'ID'
      LookupResultField = 'MainCategory'
      KeyFields = 'CategoriesID'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
      Lookup = True
    end
    object datBuilderOptionsSubCategory: TStringField
      FieldKind = fkLookup
      FieldName = 'SubCategory'
      LookupDataSet = qryCategories
      LookupKeyFields = 'ID'
      LookupResultField = 'SubCategory'
      KeyFields = 'CategoriesID'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
      Lookup = True
    end
    object datBuilderOptionsCompanyOptionCode: TStringField
      FieldKind = fkLookup
      FieldName = 'CompanyOptionCode'
      LookupDataSet = qryOptionsLookup
      LookupKeyFields = 'ID'
      LookupResultField = 'OptionCode'
      KeyFields = 'OptionID'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
      Lookup = True
    end
    object datBuilderOptionsInactiveDate: TDateField
      FieldKind = fkLookup
      FieldName = 'InactiveDate'
      LookupDataSet = qryOptionsLookup
      LookupKeyFields = 'ID'
      LookupResultField = 'InActiveDate'
      KeyFields = 'OptionID'
      Lookup = True
    end
  end
  object dsBuilderOptions: TDataSource
    DataSet = datBuilderOptions
    Left = 628
    Top = 250
  end
  object qryOptionsLookup: TFDQuery
    CachedUpdates = True
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      ' SELECT O.ID'
      #9',O.OptionCode'
      #9',O.Description'
      #9',O.CategoriesID'
      #9',NULL AS BuilderSubCategoryID '
      #9',O.LevelID'
      #9',O.InActiveDate'
      #9',C.SubSort'
      
        #9',FORMAT(ISNULL(C.SubSort,0),'#39'00'#39') + '#39'|'#39'+C.Description AS Sorted' +
        'Category'
      'FROM CompanyOptions.dbo.Options O'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionSubCategories C ON C.ID = A' +
        'C.SubCategoryID'
      '')
    Left = 656
    Top = 344
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 736
    Top = 72
  end
  object qryCategories: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT AC.*'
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
      'ORDER BY '
      #9'GC.Description'
      #9',MC.Description'
      #9',SC.Description')
    Left = 796
    Top = 258
  end
  object dsCategories: TDataSource
    DataSet = qryCategories
    Left = 796
    Top = 314
  end
  object qryGetCompanyOptionID: TFDQuery
    CachedUpdates = True
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT O.ID'
      #9',O.CategoriesID'
      #9',O.OptionCode'
      #9',O.Description'
      'FROM CompanyOptions.dbo.Options O')
    Left = 656
    Top = 400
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
    Left = 1028
    Top = 290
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
    Left = 1028
    Top = 346
  end
end
