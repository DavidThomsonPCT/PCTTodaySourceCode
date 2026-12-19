object frmProjectOptionChoicesDEF: TfrmProjectOptionChoicesDEF
  Left = 0
  Top = 0
  Caption = 'Project Options and Choices DEF'
  ClientHeight = 832
  ClientWidth = 1168
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 1168
    Height = 115
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Company Option'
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
      Left = 90
      Top = 26
      Width = 37
      Height = 15
      Alignment = taRightJustify
      Caption = 'Builder'
      FocusControl = edtBuilder
    end
    object Label2: TLabel
      Left = 46
      Top = 55
      Width = 81
      Height = 15
      Alignment = taRightJustify
      Caption = 'Program Name'
      FocusControl = edtProgramName
    end
    object Label3: TLabel
      Left = 4
      Top = 84
      Width = 123
      Height = 15
      Alignment = taRightJustify
      Caption = 'Company Option Code'
      FocusControl = edtCompanyOptionCode
    end
    object Label4: TLabel
      Left = 512
      Top = 26
      Width = 91
      Height = 15
      Alignment = taRightJustify
      Caption = 'General Category'
      FocusControl = edtGeneralCategory
    end
    object Label5: TLabel
      Left = 525
      Top = 55
      Width = 78
      Height = 15
      Alignment = taRightJustify
      Caption = 'Main Category'
      FocusControl = edtMainCategory
    end
    object Label6: TLabel
      Left = 532
      Top = 84
      Width = 71
      Height = 15
      Alignment = taRightJustify
      Caption = 'Sub Category'
      FocusControl = edtSubCategory
    end
    object edtBuilder: TcxDBTextEdit
      Left = 133
      Top = 23
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsProjectOption
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 350
    end
    object edtProgramName: TcxDBTextEdit
      Left = 133
      Top = 52
      DataBinding.DataField = 'ProgramName'
      DataBinding.DataSource = dsProjectOption
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 350
    end
    object edtCompanyOptionCode: TcxDBTextEdit
      Left = 133
      Top = 81
      DataBinding.DataField = 'CompanyOptionCode'
      DataBinding.DataSource = dsProjectOption
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 350
    end
    object edtGeneralCategory: TcxDBTextEdit
      Left = 609
      Top = 23
      DataBinding.DataField = 'GeneralCategory'
      DataBinding.DataSource = dsProjectOption
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 350
    end
    object edtMainCategory: TcxDBTextEdit
      Left = 609
      Top = 52
      DataBinding.DataField = 'MainCategory'
      DataBinding.DataSource = dsProjectOption
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 350
    end
    object edtSubCategory: TcxDBTextEdit
      Left = 609
      Top = 81
      DataBinding.DataField = 'SubCategory'
      DataBinding.DataSource = dsProjectOption
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 350
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 157
    Width = 1168
    Height = 380
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Project Option'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label7: TLabel
      Left = 45
      Top = 55
      Width = 108
      Height = 15
      Alignment = taRightJustify
      Caption = 'Project Option Code'
      FocusControl = edtOptionCode
    end
    object Label8: TLabel
      Left = 42
      Top = 82
      Width = 111
      Height = 15
      Alignment = taRightJustify
      Caption = 'Builder Sub Category'
    end
    object Label9: TLabel
      Left = 93
      Top = 163
      Width = 60
      Height = 15
      Alignment = taRightJustify
      Caption = 'Description'
    end
    object Label10: TLabel
      Left = 45
      Top = 28
      Width = 108
      Height = 15
      Alignment = taRightJustify
      Caption = 'Builder Option Code'
      FocusControl = edtBuilderOptionCode
    end
    object Label11: TLabel
      Left = 981
      Top = 153
      Width = 67
      Height = 15
      Alignment = taRightJustify
      Caption = 'Logged Date'
      FocusControl = edtBuilderOptionCode
    end
    object Label12: TLabel
      Left = 1035
      Top = 182
      Width = 13
      Height = 15
      Alignment = taRightJustify
      Caption = 'By'
      FocusControl = edtBuilderOptionCode
    end
    object Label14: TLabel
      Left = 99
      Top = 110
      Width = 54
      Height = 15
      Alignment = taRightJustify
      Caption = 'Sort Order'
    end
    object Label13: TLabel
      Left = 980
      Top = 40
      Width = 68
      Height = 15
      Alignment = taRightJustify
      Caption = 'Inactive Date'
      FocusControl = edtBuilderOptionCode
    end
    object Label18: TLabel
      Left = 527
      Top = 156
      Width = 60
      Height = 30
      Alignment = taRightJustify
      Caption = 'Processing Notes'
      WordWrap = True
    end
    object Label19: TLabel
      Left = 96
      Top = 251
      Width = 57
      Height = 15
      Alignment = taRightJustify
      Caption = 'Spec Sheet'
    end
    object Label20: TLabel
      Left = 107
      Top = 136
      Width = 46
      Height = 15
      Alignment = taRightJustify
      Caption = 'Location'
    end
    object Label21: TLabel
      Left = 69
      Top = 280
      Width = 84
      Height = 15
      Alignment = taRightJustify
      Caption = 'Option Features'
    end
    object edtOptionCode: TcxDBTextEdit
      Left = 159
      Top = 52
      DataBinding.DataField = 'OptionCode'
      DataBinding.DataSource = dsProjectOption
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 350
    end
    object cbBuilderSubCategoryID: TcxDBLookupComboBox
      Left = 159
      Top = 79
      DataBinding.DataField = 'BuilderSubCategoryID'
      DataBinding.DataSource = dsProjectOption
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
      TabOrder = 2
      Width = 350
    end
    object ckHasQty: TcxDBCheckBox
      Left = 235
      Top = 108
      Caption = 'Has Qty'
      DataBinding.DataField = 'HasQty'
      DataBinding.DataSource = dsProjectOption
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 4
    end
    object ckHasLocation: TcxDBCheckBox
      Left = 312
      Top = 108
      Caption = 'Has Location'
      DataBinding.DataField = 'HasLocation'
      DataBinding.DataSource = dsProjectOption
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 5
    end
    object mDescription: TcxDBMemo
      Left = 159
      Top = 160
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsProjectOption
      TabOrder = 9
      Height = 84
      Width = 350
    end
    object edtBuilderOptionCode: TcxDBTextEdit
      Left = 159
      Top = 25
      DataBinding.DataField = 'BuilderOptionCode'
      DataBinding.DataSource = dsProjectOption
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 350
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 1054
      Top = 150
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsProjectOption
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 90
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 1054
      Top = 179
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsProjectOption
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 90
    end
    object ckDisabled: TcxDBCheckBox
      Left = 432
      Top = 135
      Caption = 'Disabled'
      DataBinding.DataField = 'Disabled'
      DataBinding.DataSource = dsProjectOption
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 7
    end
    object edtSortOrder: TcxDBCurrencyEdit
      Left = 159
      Top = 106
      DataBinding.DataField = 'ProjectOptionSortOrder'
      DataBinding.DataSource = dsProjectOption
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = ',0.0'
      TabOrder = 3
      Width = 70
    end
    object edtInActiveDate: TcxDBDateEdit
      Left = 1054
      Top = 37
      DataBinding.DataField = 'InActiveDate'
      DataBinding.DataSource = dsProjectOption
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 90
    end
    object gbPricing: TGroupBox
      Left = 553
      Top = 18
      Width = 406
      Height = 111
      Caption = 'Pricing'
      TabOrder = 10
      object Label15: TLabel
        Left = 16
        Top = 22
        Width = 26
        Height = 15
        Alignment = taRightJustify
        Caption = 'Price'
      end
      object Label16: TLabel
        Left = 196
        Top = 22
        Width = 28
        Height = 15
        Alignment = taRightJustify
        Caption = 'UOM'
      end
      object Label17: TLabel
        Left = 14
        Top = 51
        Width = 28
        Height = 15
        Caption = 'Desc.'
      end
      object edtPrice: TcxDBCurrencyEdit
        Left = 48
        Top = 19
        DataBinding.DataField = 'Price'
        DataBinding.DataSource = dsProjectOption
        TabOrder = 0
        Width = 81
      end
      object cbUOM: TcxDBLookupComboBox
        Left = 230
        Top = 19
        DataBinding.DataField = 'UOMID'
        DataBinding.DataSource = dsProjectOption
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsUOM
        TabOrder = 1
        Width = 145
      end
      object mPricingDescription: TcxDBMemo
        Left = 48
        Top = 48
        DataBinding.DataField = 'PricingDescription'
        DataBinding.DataSource = dsProjectOption
        TabOrder = 2
        Height = 57
        Width = 327
      end
    end
    object mProcessingNotes: TcxDBMemo
      Left = 593
      Top = 160
      DataBinding.DataField = 'ProcessingNotes'
      DataBinding.DataSource = dsProjectOption
      TabOrder = 11
      Height = 84
      Width = 366
    end
    object edtSpecSheet: TcxDBHyperLinkEdit
      Left = 159
      Top = 248
      DataBinding.DataField = 'SpecSheet'
      DataBinding.DataSource = dsProjectOption
      Properties.Alignment.Horz = taCenter
      Properties.UsePrefix = upNever
      TabOrder = 12
      Width = 800
    end
    object cbProjectRoomID: TcxDBLookupComboBox
      Left = 159
      Top = 133
      DataBinding.DataField = 'ProjectRoomID'
      DataBinding.DataSource = dsProjectOption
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
      TabOrder = 8
      Width = 200
    end
    object ckHasPrice: TcxDBCheckBox
      Left = 414
      Top = 108
      Caption = 'Has Price'
      DataBinding.DataField = 'HasPrice'
      DataBinding.DataSource = dsProjectOption
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 6
    end
    object mOptionFeatures: TcxDBMemo
      Left = 159
      Top = 277
      DataBinding.DataField = 'OptionFeatures'
      DataBinding.DataSource = dsProjectOption
      TabOrder = 16
      Height = 89
      Width = 800
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 1168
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
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 537
    Width = 1168
    Height = 295
    Align = alClient
    TabOrder = 3
    Properties.ActivePage = tsHardware
    Properties.CustomButtons.Buttons = <>
    ExplicitTop = 438
    ExplicitHeight = 394
    ClientRectBottom = 295
    ClientRectRight = 1168
    ClientRectTop = 26
    object tsFinishes: TcxTabSheet
      Caption = 'tsFinishes'
      ImageIndex = 0
      ExplicitHeight = 368
      object pnlWoodFinishDoorStyle: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 1168
        Height = 269
        Align = alClient
        AutoDrag = False
        Buttons = []
        Caption = 'Wood Finishes and Door Styles'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        ExplicitHeight = 368
        object Splitter1: TSplitter
          Left = 497
          Top = 24
          Height = 238
          ExplicitLeft = 848
          ExplicitTop = 216
          ExplicitHeight = 100
        end
        object grdWoodFinishes: TcxGrid
          Left = 1
          Top = 24
          Width = 496
          Height = 238
          Align = alLeft
          TabOrder = 0
          ExplicitHeight = 337
          object tvWoodFinishes: TcxGridDBTableView
            DataController.DataSource = dsProjectFinishChoices1
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvWoodFinishesDescription
              end>
            NewItemRow.InfoText = 'Click here to add a new Choice'
            NewItemRow.Visible = True
            OptionsBehavior.CellHints = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmBuilderProgram.styOddRow
            object tvWoodFinishesID: TcxGridDBColumn
              Caption = 'Choice1 ID'
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvWoodFinishesBuilderOptionsID: TcxGridDBColumn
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
            object tvWoodFinishesWoodTypeID: TcxGridDBColumn
              Caption = 'Wood Type ID'
              DataBinding.FieldName = 'WoodTypeID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvWoodFinishesFinishID: TcxGridDBColumn
              Caption = 'Finish ID'
              DataBinding.FieldName = 'FinishID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvWoodFinishesDescription: TcxGridDBColumn
              Caption = 'Wood / Finish'
              DataBinding.FieldName = 'Description'
              HeaderAlignmentHorz = taCenter
              Styles.Header = dmBuilderProgram.styBold
              Width = 455
            end
          end
          object lvWoodFinishes: TcxGridLevel
            GridView = tvWoodFinishes
          end
        end
        object grdDoorStyle: TcxGrid
          Left = 500
          Top = 24
          Width = 661
          Height = 238
          Align = alClient
          TabOrder = 1
          ExplicitHeight = 337
          object tvDoorStyle: TcxGridDBTableView
            DataController.DataSource = dsProjectFinishChoices2
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvDoorStyleDescription
              end>
            NewItemRow.InfoText = 'Click here to add a new Choice'
            NewItemRow.Visible = True
            OptionsBehavior.CellHints = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmBuilderProgram.styOddRow
            object tvDoorStyleID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvDoorStyleBuilderOptionsID: TcxGridDBColumn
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
            object tvDoorStyleDoorStyleID: TcxGridDBColumn
              Caption = 'Door Style ID'
              DataBinding.FieldName = 'DoorStyleID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvDoorStyleDescription: TcxGridDBColumn
              Caption = 'Door Style'
              DataBinding.FieldName = 'Description'
              HeaderAlignmentHorz = taCenter
              Styles.Header = dmBuilderProgram.styBold
              Width = 443
            end
          end
          object lvDoorStyle: TcxGridLevel
            GridView = tvDoorStyle
          end
        end
      end
    end
    object tsHardware: TcxTabSheet
      Caption = 'tsHardware'
      ImageIndex = 1
      ExplicitHeight = 368
      object pnlHardwareStyleSizeFinish: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 1168
        Height = 269
        Align = alClient
        AutoDrag = False
        Buttons = []
        Caption = 'Hardware Style / Sizes and Finishes'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        ExplicitHeight = 368
        object Splitter2: TSplitter
          Left = 497
          Top = 24
          Height = 238
          ExplicitLeft = 840
          ExplicitTop = 248
          ExplicitHeight = 100
        end
        object grdStyleSizeFinishes: TcxGrid
          Left = 1
          Top = 24
          Width = 496
          Height = 238
          Align = alLeft
          TabOrder = 0
          ExplicitHeight = 337
          object tvStyleSizeFinishes: TcxGridDBTableView
            DataController.DataSource = dsProjectHardwareChoices1
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvStyleSizeFinishesDescription
              end>
            NewItemRow.InfoText = 'Click here to add a new Style / Size'
            NewItemRow.Visible = True
            OptionsBehavior.CellHints = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmBuilderProgram.styOddRow
            object tvStyleSizeFinishesID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvStyleSizeFinishesBuilderOptionsID: TcxGridDBColumn
              Caption = 'Project Options ID'
              DataBinding.FieldName = 'ProjectOptionsID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvStyleSizeFinishesStyleID: TcxGridDBColumn
              Caption = 'Style ID'
              DataBinding.FieldName = 'StyleID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvStyleSizeFinishesSizeID: TcxGridDBColumn
              Caption = 'Size ID'
              DataBinding.FieldName = 'SizeID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvStyleSizeFinishesCenterID: TcxGridDBColumn
              Caption = 'Center ID'
              DataBinding.FieldName = 'CenterID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvStyleSizeFinishesDescription: TcxGridDBColumn
              Caption = 'Style / Size'
              DataBinding.FieldName = 'Description'
              HeaderAlignmentHorz = taCenter
              Styles.Header = dmBuilderProgram.styBold
              Width = 451
            end
          end
          object lvStyleSizeFinishes: TcxGridLevel
            GridView = tvStyleSizeFinishes
          end
        end
        object grdFinishes: TcxGrid
          Left = 500
          Top = 24
          Width = 661
          Height = 238
          Align = alClient
          TabOrder = 1
          ExplicitHeight = 337
          object tvFinishes: TcxGridDBTableView
            DataController.DataSource = dsProjectHardwareChoices2
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvFinishesDescription
              end>
            NewItemRow.InfoText = 'Click here to add a new Finish'
            NewItemRow.Visible = True
            OptionsBehavior.CellHints = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmBuilderProgram.styOddRow
            object tvFinishesID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvFinishesBuilderOptionsID: TcxGridDBColumn
              Caption = 'Project Options ID'
              DataBinding.FieldName = 'ProjectOptionsID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvFinishesFinishID: TcxGridDBColumn
              Caption = 'Finish ID'
              DataBinding.FieldName = 'FinishID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvFinishesDescription: TcxGridDBColumn
              Caption = 'Finish'
              DataBinding.FieldName = 'Description'
              HeaderAlignmentHorz = taCenter
              Styles.Header = dmBuilderProgram.styBold
              Width = 415
            end
          end
          object lvFinishes: TcxGridLevel
            GridView = tvFinishes
          end
        end
      end
    end
  end
  object datProjectOption: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT '
      #9'PO.ID'
      #9',PO.ProjectID'
      #9',PO.ID AS ProjectOptionsID'
      #9',PO.OptionCode'
      #9',PO.Description'
      #9',PO.BuilderSubCategoryID'
      #9',PO.HasQty'
      #9',PO.HasLocation'
      #9',PO.HasPrice'
      ' '#9',PO.LoggedBy'
      #9',PO.LoggedDate'
      #9',PO.InActiveDate'
      #9',PO.Disabled'
      #9',PO.Price'
      #9',PO.UOMID'
      #9',PO.PricingDescription'
      #9',PO.ProcessingNotes'
      #9',PO.SortOrder'
      #9',PO.SpecSheet'
      #9',PO.ProjectRoomID'
      #9',PO.OptionFeatures'
      ''
      #9',GC.Description AS GeneralCategory'
      #9',MC.Description AS MainCategory'
      #9',MC.ChoiceType'
      #9',SC.Description AS SubCategory'
      #9',BSC.Description AS BuilderSubCategory'
      #9',BP.Description AS ProgramName'
      #9',BP.BuilderID'
      #9',C.Name AS Builder'
      #9',BO.OptionCode AS BuilderOptionCode'
      #9',AC.GeneralCategoryID'
      #9',AC.MainCategoryID'
      #9',AC.SubCategoryID AS OptionsSubCategoryID'
      'FROM CompanyOptions.dbo.ProjectOptions PO'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.B' +
        'uilderOptionsID'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionGeneralCategories GC ON GC.' +
        'ID = AC.GeneralCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.ID ' +
        '= AC.MainCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionSubCategories SC ON SC.ID =' +
        ' AC.SubCategoryID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.BuilderSubCategories BSC ON ' +
        'BSC.ID = PO.BuilderSubCategoryID'
      #9'INNER JOIN mpcs.dbo.ProductProjects PP ON PP.ID = PO.ProjectID'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderProgram BP ON BP.ID = PP.O' +
        'ptionsProgramID'
      #9'INNER JOIN mpcs.dbo.Contractor C ON C.ID = BP.BuilderID'
      'WHERE PO.ProjectID = :ProjectID AND PO.ID = :ProjectOptionsID')
    Left = 228
    Top = 320
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTOPTIONSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProjectOption: TDataSource
    DataSet = datProjectOption
    Left = 308
    Top = 320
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
    Left = 436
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
    Left = 492
    Top = 290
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
      end>
    Images = dmBuilderProgram.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 280
    Top = 9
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
  object qryWoodFinish: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT BC.BuilderID'
      #9',WF.*'
      
        #9',ISNULL(W.Description,'#39#39') +'#39' - '#39'+ ISNULL(F.Description,'#39#39') AS W' +
        'oodFinish'#9' '
      'FROM BuilderWoodTypeChoices BC'
      #9'INNER JOIN ChoiceWoodFinish WF ON WF.WoodTypeID = BC.WoodTypeID'
      #9'LEFT OUTER JOIN ChoiceWoodTypes W ON W.ID = WF.WoodTypeID'
      #9'LEFT OUTER JOIN ChoiceFinishes  F ON F.ID = WF.FinishID'
      'WHERE BC.BuilderID = :BuilderID')
    Left = 48
    Top = 530
    ParamData = <
      item
        Name = 'BUILDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10174
      end>
  end
  object dsWoodFinish: TDataSource
    DataSet = qryWoodFinish
    Left = 80
    Top = 530
  end
  object qryDoorStyles: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM mpcs.dbo.BuilderDoorStyleChoices BD'
      #9'INNER JOIN mpcs.dbo.ChoiceDoorStyles D ON D.ID = BD.DoorStyleID'
      'WHERE BD.BuilderID = :BuilderID')
    Left = 168
    Top = 562
    ParamData = <
      item
        Name = 'BUILDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 535
      end>
  end
  object dsDoorStyles: TDataSource
    DataSet = qryDoorStyles
    Left = 200
    Top = 562
  end
  object datProjectFinishChoices1: TFDQuery
    OnNewRecord = datProjectFinishChoices1NewRecord
    Connection = dmBuilderProgram.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.ProjectFinishChoices1'
      'WHERE ProjectOptionsID = :ProjectOptionsID'
      #9'AND ProjectID = :ProjectID')
    Left = 56
    Top = 479
    ParamData = <
      item
        Name = 'PROJECTOPTIONSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 600
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
    object datProjectFinishChoices1ID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
    end
    object datProjectFinishChoices1WoodTypeID: TIntegerField
      FieldName = 'WoodTypeID'
      Origin = 'WoodTypeID'
    end
    object datProjectFinishChoices1FinishID: TIntegerField
      FieldName = 'FinishID'
      Origin = 'FinishID'
    end
    object datProjectFinishChoices1Description: TStringField
      Alignment = taCenter
      FieldKind = fkLookup
      FieldName = 'Description'
      LookupDataSet = qryWoodFinish
      LookupKeyFields = 'WoodTypeID;FinishID'
      LookupResultField = 'WoodFinish'
      KeyFields = 'WoodTypeID;FinishID'
      Size = 150
      Lookup = True
    end
    object datProjectFinishChoices1ProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
    end
    object datProjectFinishChoices1ProjectOptionsID: TIntegerField
      FieldName = 'ProjectOptionsID'
      Origin = 'ProjectOptionsID'
    end
  end
  object dsProjectFinishChoices1: TDataSource
    DataSet = datProjectFinishChoices1
    Left = 88
    Top = 479
  end
  object datProjectFinishChoices2: TFDQuery
    OnNewRecord = datProjectFinishChoices1NewRecord
    Connection = dmBuilderProgram.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.ProjectFinishChoices2'
      'WHERE ProjectOptionsID = :ProjectOptionsID'
      #9'AND ProjectID = :ProjectID')
    Left = 168
    Top = 511
    ParamData = <
      item
        Name = 'PROJECTOPTIONSID'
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
    object datProjectFinishChoices2ID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datProjectFinishChoices2DoorStyleID: TIntegerField
      FieldName = 'DoorStyleID'
      Origin = 'DoorStyleID'
    end
    object datProjectFinishChoices2Description: TStringField
      Alignment = taCenter
      FieldKind = fkLookup
      FieldName = 'Description'
      LookupDataSet = qryDoorStyles
      LookupKeyFields = 'DoorStyleID'
      LookupResultField = 'Description'
      KeyFields = 'DoorStyleID'
      Size = 150
      Lookup = True
    end
    object datProjectFinishChoices2ProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
    end
    object datProjectFinishChoices2ProjectOptionsID: TIntegerField
      FieldName = 'ProjectOptionsID'
      Origin = 'ProjectOptionsID'
    end
  end
  object dsProjectFinishChoices2: TDataSource
    DataSet = datProjectFinishChoices2
    Left = 200
    Top = 511
  end
  object datProjectHardwareChoices1: TFDQuery
    OnNewRecord = datProjectFinishChoices1NewRecord
    Connection = dmBuilderProgram.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.ProjectHardwareChoices1'
      'WHERE ProjectOptionsID = :ProjectOptionsID'
      #9'AND ProjectID = :ProjectID')
    Left = 544
    Top = 459
    ParamData = <
      item
        Name = 'PROJECTOPTIONSID'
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
    object datProjectHardwareChoices1ID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datProjectHardwareChoices1StyleID: TIntegerField
      FieldName = 'StyleID'
      Origin = 'StyleID'
    end
    object datProjectHardwareChoices1SizeID: TIntegerField
      FieldName = 'SizeID'
      Origin = 'SizeID'
    end
    object datProjectHardwareChoices1CenterID: TIntegerField
      FieldName = 'CenterID'
      Origin = 'CenterID'
    end
    object datProjectHardwareChoices1Description: TStringField
      Alignment = taCenter
      FieldKind = fkLookup
      FieldName = 'Description'
      LookupDataSet = qryHardwareStyleSizes
      LookupKeyFields = 'StyleID;SizeID;CenterID'
      LookupResultField = 'StyleSize'
      KeyFields = 'StyleID;SizeID;CenterID'
      Size = 250
      Lookup = True
    end
    object datProjectHardwareChoices1ProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
    end
    object datProjectHardwareChoices1ProjectOptionsID: TIntegerField
      FieldName = 'ProjectOptionsID'
      Origin = 'ProjectOptionsID'
    end
  end
  object datProjectHardwareChoices2: TFDQuery
    OnNewRecord = datProjectFinishChoices1NewRecord
    Connection = dmBuilderProgram.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.ProjectHardwareChoices2'
      'WHERE ProjectOptionsID = :ProjectOptionsID'
      #9'AND ProjectID = :ProjectID')
    Left = 640
    Top = 475
    ParamData = <
      item
        Name = 'PROJECTOPTIONSID'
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
    object datProjectHardwareChoices2ID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datProjectHardwareChoices2FinishID: TIntegerField
      FieldName = 'FinishID'
      Origin = 'FinishID'
    end
    object datProjectHardwareChoices2Description: TStringField
      Alignment = taCenter
      FieldKind = fkLookup
      FieldName = 'Description'
      LookupDataSet = qryHardwareFinishes
      LookupKeyFields = 'ID'
      LookupResultField = 'Description'
      KeyFields = 'FinishID'
      Size = 150
      Lookup = True
    end
    object datProjectHardwareChoices2ProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
    end
    object datProjectHardwareChoices2ProjectOptionsID: TIntegerField
      FieldName = 'ProjectOptionsID'
      Origin = 'ProjectOptionsID'
    end
  end
  object dsProjectHardwareChoices1: TDataSource
    DataSet = datProjectHardwareChoices1
    Left = 552
    Top = 619
  end
  object dsProjectHardwareChoices2: TDataSource
    DataSet = datProjectHardwareChoices2
    Left = 672
    Top = 619
  end
  object qryHardwareStyleSizes: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' WF.*'
      
        '--'#9',ISNULL(W.Description,'#39#39')+'#39' '#39'+ISNULL(A.Description,'#39#39')+'#39' - '#39'+' +
        ' ISNULL(F.Description,'#39#39') AS StyleSize'#9' '
      
        #9',ISNULL(W.Description,'#39#39')+'#39' '#39'+ISNULL(A.Description,'#39#39')+'#39' - '#39'+ I' +
        'SNULL(F.Description,'#39#39') + CASE WHEN LEN(F.SmallLarge) > 0 THEN '#39 +
        ' - '#39'+ISNULL(F.SmallLarge,'#39#39') ELSE '#39#39' END AS StyleSize'#9' '
      'FROM mpcs.dbo.ChoiceHardwareStyleSizeCenter WF '
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareStyles W ON W.ID = WF.St' +
        'yleID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareSizes  F ON F.ID = WF.Si' +
        'zeID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareApplications A ON A.ID =' +
        ' W.HardwareApplicationID'
      
        'ORDER BY ISNULL(W.Description,'#39#39') +'#39' - '#39'+ ISNULL(F.Description,'#39 +
        #39')')
    Left = 776
    Top = 427
  end
  object dsHardwareStyleSizes: TDataSource
    DataSet = qryHardwareStyleSizes
    Left = 808
    Top = 427
  end
  object qryHardwareFinishes: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    SQL.Strings = (
      'SELECT F.ID'
      #9',ISNULL(F.Description,'#39#39') +'#39' - '#39'+G.Description AS Description'
      #9',GroupID'
      'FROM mpcs.dbo.ChoiceHardwareFinishes F'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareFinishesGroup G ON F.Gro' +
        'upID = G.ID '
      'ORDER BY F.Description')
    Left = 781
    Top = 474
  end
  object dsHardwareFinishes: TDataSource
    DataSet = qryHardwareFinishes
    Left = 808
    Top = 474
  end
  object MainMenu1: TMainMenu
    Left = 192
    Top = 9
    object Modules1: TMenuItem
      Caption = 'Modules'
      object PricingUOM1: TMenuItem
        Caption = 'Pricing UOM'
        OnClick = PricingUOM1Click
      end
    end
  end
  object qryUOM: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM PricingUOM'
      'ORDER BY Description')
    Left = 760
    Top = 252
  end
  object dsUOM: TDataSource
    DataSet = qryUOM
    Left = 784
    Top = 244
  end
  object qryProjectRooms: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.ProjectRooms'
      'WHERE ProjectID = :ProjectID'
      'ORDER By Description')
    Left = 520
    Top = 245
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
    Left = 528
    Top = 293
  end
end
