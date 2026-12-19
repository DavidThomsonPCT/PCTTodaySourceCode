object frmOptionChoiceSelectionsDEF: TfrmOptionChoiceSelectionsDEF
  Left = 0
  Top = 0
  Caption = 'Option Choice Selections DEF'
  ClientHeight = 835
  ClientWidth = 641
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
    Width = 641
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
      Images = dmProjectPlansAmendments.ButtonImageList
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
        OnClick = btnNewClick
      end
    end
    object btnRepeatableOption: TButton
      Left = 483
      Top = 8
      Width = 125
      Height = 25
      Action = acRepeatable
      TabOrder = 1
      Visible = False
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 41
    Width = 641
    Height = 296
    Align = alTop
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 62
      Top = 8
      Caption = 'Builder'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 103
    end
    object edtBuilderName: TcxDBTextEdit
      Left = 109
      Top = 7
      DataBinding.DataField = 'BuilderName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 270
    end
    object cxLabel2: TcxLabel
      Left = 27
      Top = 37
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 103
    end
    object edtProjectName: TcxDBTextEdit
      Left = 109
      Top = 36
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 270
    end
    object cxLabel3: TcxLabel
      Left = 31
      Top = 66
      Caption = 'Option Code'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 103
    end
    object edtOptionCode: TcxDBTextEdit
      Left = 109
      Top = 65
      DataBinding.DataField = 'OptionCode'
      DataBinding.DataSource = dsOptionsCabinets
      Properties.Alignment.Horz = taCenter
      TabOrder = 11
      OnKeyDown = edtOptionCodeKeyDown
      Width = 270
    end
    object cbOptionsCategoryID: TcxDBLookupComboBox
      Left = 109
      Top = 94
      DataBinding.DataField = 'OptionsCategoryID'
      DataBinding.DataSource = dsOptionsCabinets
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsOptionsCategories
      TabOrder = 12
      OnExit = cbOptionsCategoryIDExit
      OnKeyDown = edtOptionCodeKeyDown
      Width = 270
    end
    object cxLabel4: TcxLabel
      Left = 6
      Top = 94
      Caption = 'Options Category'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 103
    end
    object cxLabel5: TcxLabel
      Left = 16
      Top = 176
      Caption = 'Description'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 80
    end
    object mDescription: TcxDBMemo
      Left = 16
      Top = 201
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsOptionsCabinets
      TabOrder = 18
      OnKeyDown = edtOptionCodeKeyDown
      Height = 89
      Width = 489
    end
    object cxLabel8: TcxLabel
      Left = 434
      Top = 8
      Caption = 'Logged Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 505
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 511
      Top = 7
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsOptionsCabinets
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 110
    end
    object cxLabel9: TcxLabel
      Left = 433
      Top = 37
      Caption = 'Inactive Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 505
    end
    object edtInActiveDate: TcxDBDateEdit
      Left = 511
      Top = 36
      DataBinding.DataField = 'InActiveDate'
      DataBinding.DataSource = dsOptionsCabinets
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 20
      Width = 110
    end
    object cbHasQty: TcxDBCheckBox
      Left = 180
      Top = 153
      BiDiMode = bdLeftToRight
      Caption = 'Has Qty'
      DataBinding.DataField = 'HasQty'
      DataBinding.DataSource = dsOptionsCabinets
      ParentBiDiMode = False
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
    end
    object cbHasLocation: TcxDBCheckBox
      Left = 265
      Top = 153
      BiDiMode = bdLeftToRight
      Caption = 'Has Location'
      DataBinding.DataField = 'HasLocation'
      DataBinding.DataSource = dsOptionsCabinets
      ParentBiDiMode = False
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
    end
    object cxLabel10: TcxLabel
      Left = 45
      Top = 153
      Caption = 'Sort Order'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      AnchorX = 103
    end
    object edtSortOrder: TcxDBCurrencyEdit
      Left = 109
      Top = 152
      DataBinding.DataField = 'SortOrder'
      DataBinding.DataSource = dsOptionsCabinets
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 14
      Width = 55
    end
    object cxLabel11: TcxLabel
      Left = 28
      Top = 124
      Caption = 'Sub Category'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 103
    end
    object cbOptionsSubCategoryID: TcxDBLookupComboBox
      Left = 109
      Top = 123
      DataBinding.DataField = 'OptionsSubCategoryID'
      DataBinding.DataSource = dsOptionsCabinets
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'SubCategory'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsOptionsSubCategories
      TabOrder = 13
      OnKeyDown = edtOptionCodeKeyDown
      Width = 270
    end
    object cbDisabled: TcxDBCheckBox
      Left = 377
      Top = 153
      BiDiMode = bdLeftToRight
      Caption = 'Disabled'
      DataBinding.DataField = 'Disabled'
      DataBinding.DataSource = dsOptionsCabinets
      ParentBiDiMode = False
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 337
    Width = 641
    Height = 498
    Align = alClient
    TabOrder = 2
    Properties.ActivePage = tsHardware
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 498
    ClientRectRight = 641
    ClientRectTop = 26
    object tsChoices: TcxTabSheet
      Caption = 'Choices'
      ImageIndex = 0
      object cxLabel6: TcxLabel
        Left = 68
        Top = 5
        Caption = 'Choice # 1'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 128
      end
      object edtChoice1: TcxDBTextEdit
        Left = 26
        Top = 25
        DataBinding.DataField = 'Choice1'
        DataBinding.DataSource = dsOptionsCabinets
        Properties.Alignment.Horz = taCenter
        TabOrder = 1
        Width = 145
      end
      object cxLabel7: TcxLabel
        Left = 294
        Top = 5
        Caption = 'Choice # 2'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 354
      end
      object edtChoice2: TcxDBTextEdit
        Left = 252
        Top = 25
        DataBinding.DataField = 'Choice2'
        DataBinding.DataSource = dsOptionsCabinets
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 145
      end
      object grdSelections1: TcxGrid
        Left = 16
        Top = 54
        Width = 195
        Height = 407
        TabOrder = 4
        object tvSelections1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsSelections1
          DataController.DetailKeyFieldNames = 'OptionsCabinetID'
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'New Selection'
          NewItemRow.Visible = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmOptions.styOddRow
          object tvSelections1ID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvSelections1OptionsCabinetID: TcxGridDBColumn
            Caption = 'Options Cabinets ID'
            DataBinding.FieldName = 'OptionsCabinetsID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvSelections1Selection1: TcxGridDBColumn
            Caption = 'Possible Selections'
            DataBinding.FieldName = 'Description'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 157
          end
        end
        object lvSelections1: TcxGridLevel
          GridView = tvSelections1
        end
      end
      object grdSelections2: TcxGrid
        Left = 238
        Top = 54
        Width = 194
        Height = 407
        TabOrder = 5
        object tvSelections2: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsSelections2
          DataController.DetailKeyFieldNames = 'OptionsCabinetID'
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'New Selection'
          NewItemRow.Visible = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmOptions.styOddRow
          object cxGridDBColumn1: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object cxGridDBColumn2: TcxGridDBColumn
            Caption = 'Options Cabinets ID'
            DataBinding.FieldName = 'OptionsCabinetsID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object cxGridDBColumn3: TcxGridDBColumn
            Caption = 'Possible Selections'
            DataBinding.FieldName = 'Description'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 157
          end
        end
        object lvSelections2: TcxGridLevel
          GridView = tvSelections2
        end
      end
      object btnAddChoices: TButton
        Left = 470
        Top = 66
        Width = 75
        Height = 25
        Action = acSelections
        TabOrder = 6
      end
    end
    object tsFinishes: TcxTabSheet
      Caption = 'Finishes'
      ImageIndex = 1
      object grdFinishSelections1: TcxGrid
        Left = 16
        Top = 17
        Width = 195
        Height = 444
        TabOrder = 0
        object tvFinishSelections1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsFinishSelections1
          DataController.DetailKeyFieldNames = 'OptionsCabinetID'
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'New Selection'
          NewItemRow.Visible = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmOptions.styOddRow
          object tvFinishSelections1ID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvFinishSelections1OptionsCabinetID: TcxGridDBColumn
            Caption = 'Options Cabinets ID'
            DataBinding.FieldName = 'OptionsCabinetsID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvFinishSelections1Selection1: TcxGridDBColumn
            Caption = 'Wood & Finish'
            DataBinding.FieldName = 'Description'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'WoodFinish'
            Properties.ListColumns = <
              item
                FieldName = 'WoodFinish'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsWoodFinish
            HeaderAlignmentHorz = taCenter
            Width = 157
          end
        end
        object lvFinishSelections1: TcxGridLevel
          GridView = tvFinishSelections1
        end
      end
      object grdFinishSelections2: TcxGrid
        Left = 238
        Top = 17
        Width = 194
        Height = 444
        TabOrder = 1
        object tvFinishSelections2: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsFinishSelections2
          DataController.DetailKeyFieldNames = 'OptionsCabinetID'
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'New Selection'
          NewItemRow.Visible = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmOptions.styOddRow
          object cxGridDBColumn4: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object cxGridDBColumn5: TcxGridDBColumn
            Caption = 'Options Cabinets ID'
            DataBinding.FieldName = 'OptionsCabinetsID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object cxGridDBColumn6: TcxGridDBColumn
            Caption = 'Possible Selections'
            DataBinding.FieldName = 'Description'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'Description'
            Properties.ListColumns = <
              item
                FieldName = 'Description'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsDoorStyle
            HeaderAlignmentHorz = taCenter
            Width = 157
          end
        end
        object lvFinishSelections2: TcxGridLevel
          GridView = tvFinishSelections2
        end
      end
      object btnAddFinish: TButton
        Left = 446
        Top = 29
        Width = 75
        Height = 25
        Action = acFinishSelections
        TabOrder = 2
      end
    end
    object tsHardware: TcxTabSheet
      Caption = 'Hardware'
      ImageIndex = 2
      object grdHardwareSelections1: TcxGrid
        Left = 16
        Top = 17
        Width = 195
        Height = 444
        TabOrder = 0
        object tvHardwareSelections1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsHardwareSelections1
          DataController.DetailKeyFieldNames = 'OptionsCabinetID'
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'New Selection'
          NewItemRow.Visible = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmOptions.styOddRow
          object cxGridDBColumn7: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object cxGridDBColumn8: TcxGridDBColumn
            Caption = 'Options Cabinets ID'
            DataBinding.FieldName = 'OptionsCabinetsID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object cxGridDBColumn9: TcxGridDBColumn
            Caption = 'Style / Size'
            DataBinding.FieldName = 'Description'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'StyleSize'
            Properties.ListColumns = <
              item
                FieldName = 'StyleSize'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsHardwareStyleSizes
            HeaderAlignmentHorz = taCenter
            Width = 157
          end
        end
        object lvHardwareSelections1: TcxGridLevel
          GridView = tvHardwareSelections1
        end
      end
      object grdHardwareSelections2: TcxGrid
        Left = 238
        Top = 17
        Width = 195
        Height = 444
        TabOrder = 1
        object tvHardwareSelections2: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsHardwareSelections2
          DataController.DetailKeyFieldNames = 'OptionsCabinetID'
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'New Selection'
          NewItemRow.Visible = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmOptions.styOddRow
          object cxGridDBColumn10: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object cxGridDBColumn11: TcxGridDBColumn
            Caption = 'Options Cabinets ID'
            DataBinding.FieldName = 'OptionsCabinetsID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object cxGridDBColumn12: TcxGridDBColumn
            Caption = 'Finish'
            DataBinding.FieldName = 'Description'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'Description'
            Properties.ListColumns = <
              item
                FieldName = 'Description'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsHardwareFinishes
            HeaderAlignmentHorz = taCenter
            Width = 157
          end
        end
        object lvHardwareSelections2: TcxGridLevel
          GridView = tvHardwareSelections2
        end
      end
      object Button1: TButton
        Left = 454
        Top = 29
        Width = 75
        Height = 25
        Action = acHardwareSelections
        TabOrder = 2
      end
    end
  end
  object alDB: TActionList
    Images = dmProjectPlansAmendments.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 240
    Top = 24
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
    end
    object acSelections: TAction
      Category = 'DBAction'
      Caption = 'Add'
      Hint = 'Add a Selection'
      OnExecute = acSelectionsExecute
    end
    object acFinishSelections: TAction
      Category = 'DBAction'
      Caption = 'Add'
      Hint = 'Add a Selection'
      OnExecute = acFinishSelectionsExecute
    end
    object acRepeatable: TAction
      Category = 'DBAction'
      Caption = 'Repeatable'
      Hint = 'Repeatable Options'
      OnExecute = acRepeatableExecute
    end
    object acHardwareSelections: TAction
      Category = 'DBAction'
      Caption = 'Add'
      Hint = 'Add a Selection'
      OnExecute = acHardwareSelectionsExecute
    end
  end
  object qryProjectInfo: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.ID'
      #9',P.BuilderID'
      #9',C.Name As BuilderName'
      #9',P.ProjectName'
      'FROM ProductProjects P'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      'WHERE P.ID = :ProjectID')
    Left = 368
    Top = 64
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 400
    Top = 64
  end
  object datOptionsCabinets: TFDQuery
    AfterPost = datOptionsCabinetsAfterPost
    OnNewRecord = datOptionsCabinetsNewRecord
    Connection = dmOptions.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM OptionsCabinets'
      'WHERE ID = :OptionsCabinetsID'
      '')
    Left = 112
    Top = 255
    ParamData = <
      item
        Name = 'OPTIONSCABINETSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsOptionsCabinets: TDataSource
    DataSet = datOptionsCabinets
    Left = 256
    Top = 255
  end
  object qryOptionsCategories: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',Description'
      'FROM OptionsCategories'
      'ORDER BY Description')
    Left = 512
    Top = 111
  end
  object dsOptionsCategories: TDataSource
    DataSet = qryOptionsCategories
    Left = 544
    Top = 111
  end
  object datSelections1: TFDQuery
    OnNewRecord = datSelections1NewRecord
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM OptionsSelections1'
      'WHERE OptionsCabinetsID = :OptionsCabinetsID'
      'ORDER BY Description')
    Left = 32
    Top = 465
    ParamData = <
      item
        Name = 'OPTIONSCABINETSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSelections1: TDataSource
    DataSet = datSelections1
    Left = 64
    Top = 465
  end
  object datSelections2: TFDQuery
    OnNewRecord = datSelections1NewRecord
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM OptionsSelections2'
      'WHERE OptionsCabinetsID = :OptionsCabinetsID'
      'ORDER BY Description')
    Left = 248
    Top = 465
    ParamData = <
      item
        Name = 'OPTIONSCABINETSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSelections2: TDataSource
    DataSet = datSelections2
    Left = 280
    Top = 465
  end
  object qryWoodFinish: TFDQuery
    Connection = dmOptions.conMPCS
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
    Left = 516
    Top = 546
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
    Left = 544
    Top = 546
  end
  object qryDoorStyle: TFDQuery
    Connection = dmOptions.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM BuilderDoorStyleChoices BD'
      #9'INNER JOIN ChoiceDoorStyles D ON D.ID = BD.DoorStyleID'
      'WHERE BD.BuilderID = :BuilderID')
    Left = 517
    Top = 602
    ParamData = <
      item
        Name = 'BUILDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10174
      end>
  end
  object dsDoorStyle: TDataSource
    DataSet = qryDoorStyle
    Left = 544
    Top = 602
  end
  object datFinishSelections1: TFDQuery
    OnNewRecord = datSelections1NewRecord
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM OptionsSelections1'
      'WHERE OptionsCabinetsID = :OptionsCabinetsID'
      'ORDER BY Description')
    Left = 128
    Top = 465
    ParamData = <
      item
        Name = 'OPTIONSCABINETSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsFinishSelections1: TDataSource
    DataSet = datFinishSelections1
    Left = 160
    Top = 465
  end
  object datFinishSelections2: TFDQuery
    OnNewRecord = datSelections1NewRecord
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM OptionsSelections2'
      'WHERE OptionsCabinetsID = :OptionsCabinetsID'
      'ORDER BY Description')
    Left = 344
    Top = 465
    ParamData = <
      item
        Name = 'OPTIONSCABINETSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsFinishSelections2: TDataSource
    DataSet = datFinishSelections2
    Left = 376
    Top = 465
  end
  object qryOptionsSubCategories: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT SC.ID'
      '      ,SC.Description AS SubCategory'
      'FROM OptionsSubCategories SC'
      
        #9'INNER JOIN OptionsCategoriesOptionsSubCategories OSC ON OSC.Opt' +
        'ionsSubCategoriesID = SC.ID'
      '--WHERE OSC.OptionsCategoriesID = :OptionsCategoriesID')
    Left = 520
    Top = 239
  end
  object dsOptionsSubCategories: TDataSource
    DataSet = qryOptionsSubCategories
    Left = 552
    Top = 239
  end
  object cmdCopyOptionsSelections: TFDCommand
    Connection = dmOptions.conMPCS
    CommandText.Strings = (
      'DECLARE @COPIES INT = :NoOfCopies'
      'DECLARE @OPTIONSCABINETSID INT = :OptionsCabinetsID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @COUNT INT = 0'
      'DECLARE @NEWOPTIONSCABINETSID INT'
      ''
      'WHILE @COUNT <> @COPIES'
      'BEGIN'
      #9'INSERT INTO OptionsCabinets'
      #9'SELECT '
      #9#9' ProjectID'
      #9#9',OptionsCategoryID'
      #9#9',OptionsSubCategoryID'
      #9#9',OptionCode'
      #9#9',Description'
      #9#9',Choice1'
      #9#9',Choice2'
      #9#9',@USERID AS LoggedBy'
      #9#9',GETDATE() AS LoggedDate'
      #9#9',InActiveDate'
      #9#9',HasQty'
      #9#9',HasLocation'
      #9#9',SortOrder'
      #9'FROM OptionsCabinets'
      #9'WHERE ID = @OPTIONSCABINETSID'
      ''
      #9'SET @NEWOPTIONSCABINETSID = @@IDENTITY'
      ''
      #9'INSERT INTO OptionsSelections1'
      #9'SELECT '
      #9#9' @NEWOPTIONSCABINETSID'
      #9#9',Description'
      #9'FROM OptionsSelections1'
      #9'WHERE OptionsCabinetsID = @OPTIONSCABINETSID'
      ''
      #9'INSERT INTO OptionsSelections2'
      #9'SELECT '
      #9#9' @NEWOPTIONSCABINETSID'
      #9#9',Description'
      #9'FROM OptionsSelections2'
      #9'WHERE OptionsCabinetsID = @OPTIONSCABINETSID'
      ''
      #9'SET @COUNT = @COUNT + 1'
      'END')
    ParamData = <
      item
        Name = 'NOOFCOPIES'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPTIONSCABINETSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 520
    Top = 281
  end
  object qryHardwareStyleSizes: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' WF.*'
      
        #9',ISNULL(W.Description,'#39#39')+'#39' '#39'+ISNULL(A.Description,'#39#39') +'#39' - '#39'+ ' +
        'ISNULL(F.Description,'#39#39') AS StyleSize'#9' '
      'FROM ChoiceHardwareStyleSizeCenter WF '
      #9'LEFT OUTER JOIN ChoiceHardwareStyles W ON W.ID = WF.StyleID'
      #9'LEFT OUTER JOIN ChoiceHardwareSizes  F ON F.ID = WF.SizeID'
      
        ' '#9'LEFT OUTER JOIN ChoiceHardwareApplications A ON A.ID = W.Hardw' +
        'areApplicationID'
      
        'ORDER BY ISNULL(W.Description,'#39#39') +'#39' - '#39'+ ISNULL(F.Description,'#39 +
        #39')')
    Left = 496
    Top = 691
  end
  object dsHardwareStyleSizes: TDataSource
    DataSet = qryHardwareStyleSizes
    Left = 528
    Top = 691
  end
  object qryHardwareFinishes: TFDQuery
    Connection = dmOptions.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ChoiceHardwareFinishes '
      'ORDER BY Description')
    Left = 501
    Top = 738
  end
  object dsHardwareFinishes: TDataSource
    DataSet = qryHardwareFinishes
    Left = 528
    Top = 738
  end
  object datHardwareSelections1: TFDQuery
    OnNewRecord = datSelections1NewRecord
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM OptionsSelections1'
      'WHERE OptionsCabinetsID = :OptionsCabinetsID'
      'ORDER BY Description')
    Left = 64
    Top = 545
    ParamData = <
      item
        Name = 'OPTIONSCABINETSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsHardwareSelections1: TDataSource
    DataSet = datHardwareSelections1
    Left = 96
    Top = 545
  end
  object datHardwareSelections2: TFDQuery
    OnNewRecord = datSelections1NewRecord
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM OptionsSelections2'
      'WHERE OptionsCabinetsID = :OptionsCabinetsID'
      'ORDER BY Description')
    Left = 272
    Top = 545
    ParamData = <
      item
        Name = 'OPTIONSCABINETSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsHardwareSelections2: TDataSource
    DataSet = datHardwareSelections2
    Left = 304
    Top = 545
  end
end
