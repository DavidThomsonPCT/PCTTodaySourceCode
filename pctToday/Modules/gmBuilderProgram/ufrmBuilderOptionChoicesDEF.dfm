object frmBuilderOptionChoicesDEF: TfrmBuilderOptionChoicesDEF
  Left = 0
  Top = 0
  Caption = 'Builder Options and Choices DEF'
  ClientHeight = 769
  ClientWidth = 988
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 988
    Height = 119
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
    end
    object Label4: TLabel
      Left = 513
      Top = 26
      Width = 91
      Height = 15
      Alignment = taRightJustify
      Caption = 'General Category'
      FocusControl = edtGeneralCategory
    end
    object Label5: TLabel
      Left = 526
      Top = 55
      Width = 78
      Height = 15
      Alignment = taRightJustify
      Caption = 'Main Category'
      FocusControl = edtMainCategory
    end
    object Label6: TLabel
      Left = 533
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
      DataBinding.DataSource = dsBuilderProgram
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
      DataBinding.DataSource = dsBuilderProgram
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 350
    end
    object edtGeneralCategory: TcxDBTextEdit
      Left = 610
      Top = 23
      DataBinding.DataField = 'GeneralCategory'
      DataBinding.DataSource = dsBuilderProgram
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 350
    end
    object edtMainCategory: TcxDBTextEdit
      Left = 610
      Top = 52
      DataBinding.DataField = 'MainCategory'
      DataBinding.DataSource = dsBuilderProgram
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 350
    end
    object edtSubCategory: TcxDBTextEdit
      Left = 610
      Top = 81
      DataBinding.DataField = 'SubCategory'
      DataBinding.DataSource = dsBuilderProgram
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 350
    end
    object edtOptionID: TcxDBLookupComboBox
      Left = 133
      Top = 81
      DataBinding.DataField = 'OptionID'
      DataBinding.DataSource = dsBuilderProgram
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'OptionCode'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCompanyOptions
      Properties.OnCloseUp = edtOptionIDPropertiesCloseUp
      TabOrder = 5
      Width = 350
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 161
    Width = 988
    Height = 168
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Builder Option'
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
      Left = 147
      Top = 28
      Width = 68
      Height = 15
      Alignment = taRightJustify
      Caption = 'Option Code'
      FocusControl = edtOptionCode
    end
    object Label8: TLabel
      Left = 104
      Top = 57
      Width = 111
      Height = 15
      Alignment = taRightJustify
      Caption = 'Builder Sub Category'
    end
    object Label9: TLabel
      Left = 155
      Top = 86
      Width = 60
      Height = 15
      Alignment = taRightJustify
      Caption = 'Description'
    end
    object edtOptionCode: TcxDBTextEdit
      Left = 221
      Top = 25
      DataBinding.DataField = 'OptionCode'
      DataBinding.DataSource = dsBuilderProgram
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 350
    end
    object cbBuilderSubCategoryID: TcxDBLookupComboBox
      Left = 221
      Top = 54
      DataBinding.DataField = 'BuilderSubCategoryID'
      DataBinding.DataSource = dsBuilderProgram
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
      TabOrder = 1
      Width = 350
    end
    object ckHasQty: TcxDBCheckBox
      Left = 583
      Top = 56
      Caption = 'Has Qty'
      DataBinding.DataField = 'HasQty'
      DataBinding.DataSource = dsBuilderProgram
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 2
    end
    object ckHasLocation: TcxDBCheckBox
      Left = 651
      Top = 56
      Caption = 'Has Location'
      DataBinding.DataField = 'HasLocation'
      DataBinding.DataSource = dsBuilderProgram
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 3
    end
    object mDescription: TcxDBMemo
      Left = 221
      Top = 83
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsBuilderProgram
      TabOrder = 4
      Height = 73
      Width = 620
    end
    object ckHasPrice: TcxDBCheckBox
      Left = 755
      Top = 56
      Caption = 'Has Price'
      DataBinding.DataField = 'HasPrice'
      DataBinding.DataSource = dsBuilderProgram
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 5
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 988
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
    Top = 329
    Width = 988
    Height = 440
    Align = alClient
    TabOrder = 3
    Properties.ActivePage = tsHardware
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 440
    ClientRectRight = 988
    ClientRectTop = 26
    object tsFinishes: TcxTabSheet
      Caption = 'tsFinishes'
      ImageIndex = 0
      object pnlWoodFinishDoorStyle: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 988
        Height = 414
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
        object Splitter1: TSplitter
          Left = 497
          Top = 24
          Height = 383
          ExplicitLeft = 848
          ExplicitTop = 216
          ExplicitHeight = 100
        end
        object grdWoodFinishes: TcxGrid
          Left = 1
          Top = 24
          Width = 496
          Height = 383
          Align = alLeft
          TabOrder = 0
          object tvWoodFinishes: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dsBuilderFinishChoices1
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            NewItemRow.InfoText = 'Click here to add a new Choice'
            NewItemRow.Visible = True
            OptionsBehavior.CellHints = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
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
          Width = 481
          Height = 383
          Align = alClient
          TabOrder = 1
          object tvDoorStyle: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dsBuilderFinishChoices2
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            NewItemRow.InfoText = 'Click here to add a new Choice'
            NewItemRow.Visible = True
            OptionsBehavior.CellHints = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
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
      object pnlHardwareStyleSizeFinish: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 988
        Height = 414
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
        object Splitter2: TSplitter
          Left = 497
          Top = 24
          Height = 383
          ExplicitLeft = 840
          ExplicitTop = 248
          ExplicitHeight = 100
        end
        object grdStyleSizeFinishes: TcxGrid
          Left = 1
          Top = 24
          Width = 496
          Height = 383
          Align = alLeft
          TabOrder = 0
          object tvStyleSizeFinishes: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dsBuilderHardwareChoices1
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            NewItemRow.InfoText = 'Click here to add a new Style / Size'
            NewItemRow.Visible = True
            OptionsBehavior.CellHints = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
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
          Width = 481
          Height = 383
          Align = alClient
          TabOrder = 1
          object tvFinishes: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dsBuilderHardwareChoices2
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            NewItemRow.InfoText = 'Click here to add a new Finish'
            NewItemRow.Visible = True
            OptionsBehavior.CellHints = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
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
              Width = 435
            end
          end
          object lvFinishes: TcxGridLevel
            GridView = tvFinishes
          end
        end
      end
    end
  end
  object datBuilderProgram: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT '
      #9'BO.ID'
      #9',BO.ProgramID'
      #9',BO.OptionID'
      #9',BO.OptionCode'
      #9',BO.Description'
      #9',AC.GeneralCategoryID'
      #9',AC.MainCategoryID'
      #9',AC.SubCategoryID'
      #9',BO.BuilderSubCategoryID'
      #9',BO.LevelID'
      #9',MC.ChoiceType'
      #9',BO.HasQty'
      #9',BO.HasLocation'
      #9',BO.HasPrice'
      #9',BP.Description AS ProgramName'
      #9',BP.BuilderID'
      #9',C.Name AS Builder'
      #9',O.OptionCode AS CompanyOptionCode'
      'FROM CompanyOptions.dbo.BuilderOptions BO'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.ID ' +
        '= AC.MainCategoryID'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderProgram BP ON BP.ID = BO.P' +
        'rogramID'
      #9'INNER JOIN mpcs.dbo.Contractor C ON C.ID = BP.BuilderID'
      'WHERE BO.ID = :BuilderOptionsID'
      '')
    Left = 284
    Top = 240
    ParamData = <
      item
        Name = 'BUILDEROPTIONSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datBuilderProgramID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datBuilderProgramProgramID: TIntegerField
      FieldName = 'ProgramID'
      Origin = 'ProgramID'
    end
    object datBuilderProgramOptionID: TIntegerField
      FieldName = 'OptionID'
      Origin = 'OptionID'
    end
    object datBuilderProgramOptionCode: TStringField
      FieldName = 'OptionCode'
      Origin = 'OptionCode'
      Size = 150
    end
    object datBuilderProgramDescription: TStringField
      FieldName = 'Description'
      Origin = 'Description'
      Size = 250
    end
    object datBuilderProgramGeneralCategoryID: TIntegerField
      FieldName = 'GeneralCategoryID'
      Origin = 'GeneralCategoryID'
    end
    object datBuilderProgramMainCategoryID: TIntegerField
      FieldName = 'MainCategoryID'
      Origin = 'MainCategoryID'
    end
    object datBuilderProgramChoiceType: TStringField
      FieldName = 'ChoiceType'
      Origin = 'ChoiceType'
      Size = 50
    end
    object datBuilderProgramSubCategoryID: TIntegerField
      FieldName = 'SubCategoryID'
      Origin = 'SubCategoryID'
    end
    object datBuilderProgramBuilderSubCategoryID: TIntegerField
      FieldName = 'BuilderSubCategoryID'
      Origin = 'BuilderSubCategoryID'
    end
    object datBuilderProgramLevelID: TIntegerField
      FieldName = 'LevelID'
      Origin = 'LevelID'
    end
    object datBuilderProgramHasQty: TBooleanField
      FieldName = 'HasQty'
      Origin = 'HasQty'
    end
    object datBuilderProgramHasLocation: TBooleanField
      FieldName = 'HasLocation'
      Origin = 'HasLocation'
    end
    object datBuilderProgramProgramName: TStringField
      FieldName = 'ProgramName'
      Origin = 'ProgramName'
      Size = 250
    end
    object datBuilderProgramBuilderID: TIntegerField
      FieldName = 'BuilderID'
      Origin = 'BuilderID'
      Required = True
    end
    object datBuilderProgramBuilder: TWideStringField
      FieldName = 'Builder'
      Origin = 'Builder'
      Required = True
      Size = 50
    end
    object datBuilderProgramCompanyOptionCode: TStringField
      FieldName = 'CompanyOptionCode'
      Origin = 'CompanyOptionCode'
      Size = 150
    end
    object datBuilderProgramGeneralCategory: TStringField
      FieldKind = fkLookup
      FieldName = 'GeneralCategory'
      LookupDataSet = qryGeneralCategories
      LookupKeyFields = 'ID'
      LookupResultField = 'Description'
      KeyFields = 'GeneralCategoryID'
      Size = 150
      Lookup = True
    end
    object datBuilderProgramMainCategory: TStringField
      FieldKind = fkLookup
      FieldName = 'MainCategory'
      LookupDataSet = qryMainCategories
      LookupKeyFields = 'ID'
      LookupResultField = 'Description'
      KeyFields = 'MainCategoryID'
      Size = 150
      Lookup = True
    end
    object datBuilderProgramSubCategory: TStringField
      FieldKind = fkLookup
      FieldName = 'SubCategory'
      LookupDataSet = qrySubCategories
      LookupKeyFields = 'ID'
      LookupResultField = 'Description'
      KeyFields = 'SubCategoryID'
      Size = 150
      Lookup = True
    end
  end
  object dsBuilderProgram: TDataSource
    DataSet = datBuilderProgram
    Left = 316
    Top = 240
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
    Left = 532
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
    Left = 564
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
    Left = 72
    Top = 241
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
  object datBuilderFinishChoices1: TFDQuery
    OnNewRecord = datBuilderFinishChoices1NewRecord
    Connection = dmBuilderProgram.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.BuilderFinishChoices1'
      'WHERE BuilderOptionsID = :BuilderOptionsID')
    Left = 56
    Top = 479
    ParamData = <
      item
        Name = 'BUILDEROPTIONSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datBuilderFinishChoices1ID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
    end
    object datBuilderFinishChoices1WoodTypeID: TIntegerField
      FieldName = 'WoodTypeID'
      Origin = 'WoodTypeID'
    end
    object datBuilderFinishChoices1FinishID: TIntegerField
      FieldName = 'FinishID'
      Origin = 'FinishID'
    end
    object datBuilderFinishChoices1Description: TStringField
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
    object datBuilderFinishChoices1BuilderOptionsID: TIntegerField
      FieldName = 'BuilderOptionsID'
      Origin = 'BuilderOptionsID'
    end
  end
  object dsBuilderFinishChoices1: TDataSource
    DataSet = datBuilderFinishChoices1
    Left = 88
    Top = 479
  end
  object datBuilderFinishChoices2: TFDQuery
    OnNewRecord = datBuilderFinishChoices1NewRecord
    Connection = dmBuilderProgram.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.BuilderFinishChoices2'
      'WHERE BuilderOptionsID = :BuilderOptionsID')
    Left = 168
    Top = 511
    ParamData = <
      item
        Name = 'BUILDEROPTIONSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datBuilderFinishChoices2ID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datBuilderFinishChoices2DoorStyleID: TIntegerField
      FieldName = 'DoorStyleID'
      Origin = 'DoorStyleID'
    end
    object datBuilderFinishChoices2Description: TStringField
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
    object datBuilderFinishChoices2BuilderOptionsID: TIntegerField
      FieldName = 'BuilderOptionsID'
      Origin = 'BuilderOptionsID'
    end
  end
  object dsBuilderFinishChoices2: TDataSource
    DataSet = datBuilderFinishChoices2
    Left = 200
    Top = 511
  end
  object datBuilderHardwareChoices1: TFDQuery
    OnNewRecord = datBuilderFinishChoices1NewRecord
    Connection = dmBuilderProgram.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.BuilderHardwareChoices1'
      'WHERE BuilderOptionsID = :BuilderOptionsID')
    Left = 544
    Top = 459
    ParamData = <
      item
        Name = 'BUILDEROPTIONSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datBuilderHardwareChoices1ID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datBuilderHardwareChoices1StyleID: TIntegerField
      FieldName = 'StyleID'
      Origin = 'StyleID'
    end
    object datBuilderHardwareChoices1SizeID: TIntegerField
      FieldName = 'SizeID'
      Origin = 'SizeID'
    end
    object datBuilderHardwareChoices1CenterID: TIntegerField
      FieldName = 'CenterID'
      Origin = 'CenterID'
    end
    object datBuilderHardwareChoices1Description: TStringField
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
    object datBuilderHardwareChoices1BuilderOptionsID: TIntegerField
      FieldName = 'BuilderOptionsID'
      Origin = 'BuilderOptionsID'
    end
  end
  object datBuilderHardwareChoices2: TFDQuery
    OnNewRecord = datBuilderFinishChoices1NewRecord
    Connection = dmBuilderProgram.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.BuilderHardwareChoices2'
      'WHERE BuilderOptionsID = :BuilderOptionsID')
    Left = 640
    Top = 475
    ParamData = <
      item
        Name = 'BUILDEROPTIONSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datBuilderHardwareChoices2ID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datBuilderHardwareChoices2FinishID: TIntegerField
      FieldName = 'FinishID'
      Origin = 'FinishID'
    end
    object datBuilderHardwareChoices2Description: TStringField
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
    object datBuilderHardwareChoices2BuilderOptionsID: TIntegerField
      FieldName = 'BuilderOptionsID'
      Origin = 'BuilderOptionsID'
    end
  end
  object dsBuilderHardwareChoices1: TDataSource
    DataSet = datBuilderHardwareChoices1
    Left = 544
    Top = 491
  end
  object dsBuilderHardwareChoices2: TDataSource
    DataSet = datBuilderHardwareChoices2
    Left = 640
    Top = 507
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
      
        #9',ISNULL(W.Description,'#39#39')+'#39' '#39'+ISNULL(A.Description,'#39#39')+'#39' - '#39'+ I' +
        'SNULL(F.Description,'#39#39') AS StyleSize'#9' '
      'FROM mpcs.dbo.ChoiceHardwareStyleSizeCenter WF '
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareStyles W ON W.ID = WF.St' +
        'yleID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareSizes F ON F.ID = WF.Siz' +
        'eID'
      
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
      'SELECT * '
      'FROM mpcs.dbo.ChoiceHardwareFinishes '
      'ORDER BY Description')
    Left = 781
    Top = 474
  end
  object dsHardwareFinishes: TDataSource
    DataSet = qryHardwareFinishes
    Left = 808
    Top = 474
  end
  object qryCompanyOptions: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT O.ID, O.OptionCode, O.CategoriesID, AC.GeneralCategoryID,' +
        ' AC.MainCategoryID, AC.SubCategoryID  '
      'FROM CompanyOptions.dbo.Options O'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      'ORDER BY OptionCode')
    Left = 872
    Top = 217
  end
  object dsCompanyOptions: TDataSource
    DataSet = qryCompanyOptions
    Left = 872
    Top = 273
  end
  object qryGeneralCategories: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.OptionGeneralCategories'
      'ORDER BY Description')
    Left = 872
    Top = 563
  end
  object dsGeneralCategories: TDataSource
    DataSet = qryGeneralCategories
    Left = 872
    Top = 608
  end
  object qryMainCategories: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.OptionMainCategories'
      'ORDER BY Description')
    Left = 680
    Top = 627
  end
  object dsMainCategories: TDataSource
    DataSet = qryMainCategories
    Left = 680
    Top = 672
  end
  object qrySubCategories: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.OptionSubCategories'
      'ORDER BY Description')
    Left = 584
    Top = 627
  end
  object dsSubCategories: TDataSource
    DataSet = qrySubCategories
    Left = 584
    Top = 672
  end
end
