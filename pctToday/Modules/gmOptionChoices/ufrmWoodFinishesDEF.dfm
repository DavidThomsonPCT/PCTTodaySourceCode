object frmWoodFinishesDEF: TfrmWoodFinishesDEF
  Left = 0
  Top = 0
  Caption = 'Multiple References'
  ClientHeight = 635
  ClientWidth = 436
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
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 436
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmOptionChoices.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 436
    Height = 594
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Wood Finishes'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Panel1: TPanel
      Left = 1
      Top = 65
      Width = 428
      Height = 522
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      DesignSize = (
        428
        522)
      object grdFinish: TcxGrid
        Left = 0
        Top = 0
        Width = 317
        Height = 522
        Align = alLeft
        Anchors = [akLeft, akTop, akRight, akBottom]
        TabOrder = 0
        object tvFinish: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsChoiceWoodFinish
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvFinishFinishID
            end>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to add a new Finish'
          NewItemRow.Visible = True
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmOptionChoices.styOddRow
          object tvFinishWoodTypeID: TcxGridDBColumn
            Caption = 'Wood Type ID'
            DataBinding.FieldName = 'WoodTypeID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvFinishFinishID: TcxGridDBColumn
            Caption = 'Finish'
            DataBinding.FieldName = 'FinishID'
            DataBinding.IsNullValueType = True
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
            Properties.ListSource = dsFinishes
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 279
          end
        end
        object lvFinish: TcxGridLevel
          GridView = tvFinish
        end
      end
      object btnAdd: TButton
        Left = 339
        Top = 16
        Width = 75
        Height = 25
        Anchors = [akTop, akRight]
        Caption = 'Add'
        TabOrder = 1
        OnClick = btnAddClick
      end
    end
    object Panel2: TPanel
      Left = 1
      Top = 24
      Width = 428
      Height = 41
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object cxLabel1: TcxLabel
        Left = 23
        Top = 4
        Caption = 'Wood Type'
        TabOrder = 0
      end
      object cbWoodType: TcxLookupComboBox
        Left = 92
        Top = 3
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.GridMode = True
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsWoodTypes
        Properties.OnChange = cbWoodTypePropertiesChange
        TabOrder = 1
        Width = 225
      end
    end
  end
  object alDB: TActionList
    Images = dmOptionChoices.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 152
    Top = 8
    object acNew: TAction
      Category = 'DBAction'
      Caption = '&New'
      Hint = 'Click to create a Finish Type'
      ShortCut = 16429
    end
    object acSave: TAction
      Category = 'DBAction'
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datChoiceWoodFinish: TFDQuery
    BeforePost = datChoiceWoodFinishBeforePost
    OnNewRecord = datChoiceWoodFinishNewRecord
    CachedUpdates = True
    MasterSource = dsWoodTypes
    MasterFields = 'ID'
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT * '
      'FROM ChoiceWoodFinish'
      'WHERE WoodTypeID = :ID'
      '')
    Left = 72
    Top = 160
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryWoodTypes: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ChoiceWoodTypes'
      '')
    Left = 72
    Top = 272
  end
  object qryFinishes: TFDQuery
    MasterSource = dsWoodTypes
    MasterFields = 'Application'
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ChoiceFinishes'
      'WHERE Application = :Application')
    Left = 72
    Top = 360
    ParamData = <
      item
        Name = 'APPLICATION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsChoiceWoodFinish: TDataSource
    DataSet = datChoiceWoodFinish
    Left = 104
    Top = 160
  end
  object dsWoodTypes: TDataSource
    DataSet = qryWoodTypes
    Left = 104
    Top = 272
  end
  object dsFinishes: TDataSource
    DataSet = qryFinishes
    Left = 104
    Top = 360
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS Found'
      'FROM ChoiceWoodFinish'
      'WHERE WoodTypeID = :WoodTypeID '
      #9'AND FinishID = :FinishID')
    Left = 225
    Top = 410
    ParamData = <
      item
        Name = 'WOODTYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FINISHID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
