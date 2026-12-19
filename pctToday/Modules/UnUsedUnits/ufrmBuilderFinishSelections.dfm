object frmBuilderFinishSelections: TfrmBuilderFinishSelections
  Left = 0
  Top = 0
  Caption = 'Builder Finish Selections'
  ClientHeight = 802
  ClientWidth = 694
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 694
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmOptions.imgList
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
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 41
    Width = 694
    Height = 273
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
      TabOrder = 1
      Width = 270
    end
    object edtProjectName: TcxDBTextEdit
      Left = 109
      Top = 36
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 270
    end
    object cxLabel2: TcxLabel
      Left = 27
      Top = 37
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 103
    end
    object cxLabel3: TcxLabel
      Left = 31
      Top = 66
      Caption = 'Option Code'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 103
    end
    object edtOptionCode: TcxDBTextEdit
      Left = 109
      Top = 65
      DataBinding.DataField = 'OptionCode'
      DataBinding.DataSource = dsOptionsCabinets
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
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
      TabOrder = 6
      Width = 270
    end
    object cxLabel4: TcxLabel
      Left = 6
      Top = 94
      Caption = 'Options Category'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      AnchorX = 103
    end
    object cbHasQty: TcxDBCheckBox
      Left = 60
      Top = 123
      BiDiMode = bdLeftToRight
      Caption = 'Has Qty'
      DataBinding.DataField = 'HasQty'
      DataBinding.DataSource = dsOptionsCabinets
      ParentBiDiMode = False
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
    end
    object cbHasLocation: TcxDBCheckBox
      Left = 152
      Top = 123
      BiDiMode = bdLeftToRight
      Caption = 'Has Location'
      DataBinding.DataField = 'HasLocation'
      DataBinding.DataSource = dsOptionsCabinets
      ParentBiDiMode = False
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
    end
    object edtSortOrder: TcxDBCurrencyEdit
      Left = 324
      Top = 123
      DataBinding.DataField = 'SortOrder'
      DataBinding.DataSource = dsOptionsCabinets
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 10
      Width = 55
    end
    object cxLabel10: TcxLabel
      Left = 260
      Top = 124
      Caption = 'Sort Order'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 11
      AnchorX = 318
    end
    object cxLabel8: TcxLabel
      Left = 434
      Top = 8
      Caption = 'Logged Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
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
      TabOrder = 13
      Width = 110
    end
    object edtInActiveDate: TcxDBDateEdit
      Left = 511
      Top = 36
      DataBinding.DataField = 'InActiveDate'
      DataBinding.DataSource = dsOptionsCabinets
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 110
    end
    object cxLabel9: TcxLabel
      Left = 433
      Top = 37
      Caption = 'Inactive Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 505
    end
    object cxLabel5: TcxLabel
      Left = 39
      Top = 156
      Caption = 'Description'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 16
      AnchorX = 103
    end
    object mDescription: TcxDBMemo
      Left = 16
      Top = 159
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsOptionsCabinets
      TabOrder = 17
      Height = 106
      Width = 489
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 314
    Width = 694
    Height = 488
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Choices'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object btnAdd: TButton
      Left = 480
      Top = 40
      Width = 75
      Height = 25
      Action = acSelections
      TabOrder = 0
    end
  end
  object grdSelections1: TcxGrid
    Left = 22
    Top = 341
    Width = 195
    Height = 444
    TabOrder = 3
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
        Properties.ListSource = dsWoodFinish
        HeaderAlignmentHorz = taCenter
        Width = 157
      end
    end
    object lvSelections1: TcxGridLevel
      GridView = tvSelections1
    end
  end
  object grdSelections2: TcxGrid
    Left = 240
    Top = 341
    Width = 194
    Height = 444
    TabOrder = 4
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
        Caption = 'Door Style'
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
        Properties.ListSource = dsDoorStyle
        HeaderAlignmentHorz = taCenter
        Width = 157
      end
    end
    object lvSelections2: TcxGridLevel
      GridView = tvSelections2
    end
  end
  object alDB: TActionList
    Images = dmOptions.imgList
    OnUpdate = alDBUpdate
    Left = 280
    Top = 136
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 10
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 11
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acSelections: TAction
      Category = 'DBAction'
      Caption = 'Add'
      Hint = 'Add Selection'
      OnExecute = acSelectionsExecute
    end
  end
  object qryProjectInfo: TFDQuery
    AfterOpen = qryProjectInfoAfterOpen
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
    OnNewRecord = datOptionsCabinetsNewRecord
    Connection = dmOptions.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM OptionsCabinets'
      'WHERE ID = :OptionsCabinetsID'
      '')
    Left = 224
    Top = 199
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
    Left = 336
    Top = 199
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
      'WHERE ID = 2'
      'ORDER BY Description')
    Left = 512
    Top = 111
  end
  object dsOptionsCategories: TDataSource
    DataSet = qryOptionsCategories
    Left = 544
    Top = 111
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
    Left = 536
    Top = 434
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
    Left = 536
    Top = 490
  end
  object qryDoorStyle: TFDQuery
    Connection = dmOptions.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM BuilderDoorStyleChoices BD'
      #9'INNER JOIN ChoiceDoorStyles D ON D.ID = BD.DoorStyleID'
      'WHERE BD.BuilderID = :BuilderID')
    Left = 544
    Top = 578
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
    Top = 634
  end
  object datSelections1: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM OptionsSelections1'
      'WHERE OptionsCabinetsID = :OptionsCabinetsID'
      'ORDER BY Description')
    Left = 72
    Top = 513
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
    Left = 72
    Top = 577
  end
  object datSelections2: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM OptionsSelections2'
      'WHERE OptionsCabinetsID = :OptionsCabinetsID'
      'ORDER BY Description')
    Left = 352
    Top = 513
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
    Left = 352
    Top = 577
  end
end
