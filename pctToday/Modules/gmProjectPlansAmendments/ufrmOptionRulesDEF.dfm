object frmOptionRulesDEF: TfrmOptionRulesDEF
  Left = 0
  Top = 0
  Caption = 'Option Rules'
  ClientHeight = 731
  ClientWidth = 1366
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1366
    Height = 87
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Project Info'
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
      Left = 57
      Top = 24
      Caption = 'Builder'
      TabOrder = 0
    end
    object cxLabel2: TcxLabel
      Left = 22
      Top = 53
      Caption = 'Project Name'
      TabOrder = 1
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 104
      Top = 23
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 425
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 104
      Top = 52
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 425
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 128
    Width = 1366
    Height = 603
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Option Rules'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object JvCaptionPanel3: TJvCaptionPanel
      Left = 1
      Top = 24
      Width = 435
      Height = 572
      Align = alLeft
      AutoDrag = False
      Buttons = []
      Caption = 'Linked Options'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object grdLinked: TcxGrid
        Left = 1
        Top = 24
        Width = 427
        Height = 541
        Align = alClient
        TabOrder = 0
        object tvLinked: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsLinked
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'MainOptionCode'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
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
          Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
          object tvLinkedOptionsCabinetID: TcxGridDBColumn
            Caption = 'Options Cabinet ID'
            DataBinding.FieldName = 'OptionsCabinetID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvLinkedMainOptionCode: TcxGridDBColumn
            Caption = 'Option Code'
            DataBinding.FieldName = 'MainOptionCode'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'OptionCode'
            Properties.ListColumns = <
              item
                FieldName = 'OptionCode'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsLinkCodes1
            HeaderAlignmentHorz = taCenter
            Width = 195
          end
          object tvLinkedOptionCode: TcxGridDBColumn
            Caption = 'Option Code'
            DataBinding.FieldName = 'OptionCode'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'OptionCode'
            Properties.ListColumns = <
              item
                FieldName = 'OptionCode'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsLinkCodes2
            HeaderAlignmentHorz = taCenter
            Width = 195
          end
        end
        object lvLinked: TcxGridLevel
          GridView = tvLinked
        end
      end
    end
    object JvCaptionPanel4: TJvCaptionPanel
      Left = 436
      Top = 24
      Width = 435
      Height = 572
      Align = alLeft
      AutoDrag = False
      Buttons = []
      Caption = 'Incompatable Options'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdInComp: TcxGrid
        Left = 1
        Top = 24
        Width = 427
        Height = 541
        Align = alClient
        TabOrder = 0
        object tvInComp: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsOptions
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'MainOptionCode'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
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
          Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
          object tvInCompOptionsCabinetID: TcxGridDBColumn
            Caption = 'Options Cabinet ID'
            DataBinding.FieldName = 'OptionsCabinetID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvInCompMainOptionCode: TcxGridDBColumn
            Caption = 'Option Code'
            DataBinding.FieldName = 'MainOptionCode'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'OptionCode'
            Properties.ListColumns = <
              item
                FieldName = 'OptionCode'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsLinkCodes3
            HeaderAlignmentHorz = taCenter
            Width = 195
          end
          object tvInCompOptionCode: TcxGridDBColumn
            Caption = 'Option Code'
            DataBinding.FieldName = 'OptionCode'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'OptionCode'
            Properties.ListColumns = <
              item
                FieldName = 'OptionCode'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsLinkCodes4
            HeaderAlignmentHorz = taCenter
            Width = 195
          end
        end
        object lvInComp: TcxGridLevel
          GridView = tvInComp
        end
      end
    end
    object JvCaptionPanel5: TJvCaptionPanel
      Left = 871
      Top = 24
      Width = 488
      Height = 572
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Incompatable Choices'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object grdIncChoices: TcxGrid
        Left = 1
        Top = 73
        Width = 480
        Height = 492
        Align = alClient
        TabOrder = 0
        object tvIncChoices: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsChoices
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'OptionCode'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
          object tvIncChoicesProjectID: TcxGridDBColumn
            Caption = 'Project ID'
            DataBinding.FieldName = 'ProjectID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvIncChoicesOptionCode: TcxGridDBColumn
            Caption = 'Option Code'
            DataBinding.FieldName = 'OptionCode'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'OptionCode'
            Properties.ListColumns = <
              item
                FieldName = 'OptionCode'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsOptionsList
            HeaderAlignmentHorz = taCenter
            Width = 120
          end
          object tvIncChoicesSelection1: TcxGridDBColumn
            Caption = 'Choice 1'
            DataBinding.FieldName = 'Selection1'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'Selections'
            Properties.ListColumns = <
              item
                FieldName = 'Selections'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsSelections1
            HeaderAlignmentHorz = taCenter
            Width = 160
          end
          object tvIncChoicesSelection2: TcxGridDBColumn
            Caption = 'Choice 2'
            DataBinding.FieldName = 'Selection2'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'Selections'
            Properties.ListColumns = <
              item
                FieldName = 'Selections'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsSelections2
            HeaderAlignmentHorz = taCenter
            Width = 160
          end
        end
        object lvIncChoices: TcxGridLevel
          GridView = tvIncChoices
        end
      end
      object Panel1: TPanel
        Left = 1
        Top = 24
        Width = 480
        Height = 49
        Align = alTop
        TabOrder = 1
        object Shape1: TShape
          Left = 11
          Top = 1
          Width = 122
          Height = 24
          Brush.Color = clBtnFace
        end
        object Shape2: TShape
          Left = 132
          Top = 1
          Width = 161
          Height = 24
          Brush.Color = clBtnFace
        end
        object Shape3: TShape
          Left = 292
          Top = 1
          Width = 160
          Height = 24
          Brush.Color = clBtnFace
        end
        object cxLabel3: TcxLabel
          Left = 32
          Top = 3
          Caption = 'Option Code'
          TabOrder = 0
        end
        object cxLabel4: TcxLabel
          Left = 185
          Top = 3
          Caption = 'Choice 1'
          TabOrder = 1
        end
        object cxLabel5: TcxLabel
          Left = 345
          Top = 3
          Caption = 'Choice 2'
          TabOrder = 2
        end
        object cbAddOptionCode: TcxLookupComboBox
          Left = 10
          Top = 25
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.GridMode = True
          Properties.KeyFieldNames = 'OptionsCabinetsID'
          Properties.ListColumns = <
            item
              FieldName = 'OptionCode'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsAddOptionsList
          TabOrder = 3
          Width = 124
        end
        object cbAddSelections1: TcxLookupComboBox
          Left = 132
          Top = 24
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.GridMode = True
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Selections'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsAddSelections1
          TabOrder = 4
          Width = 162
        end
        object cbAddSelections2: TcxLookupComboBox
          Left = 292
          Top = 24
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.GridMode = True
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Selections'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsAddSelections2
          Properties.OnCloseUp = cbAddSelections2PropertiesCloseUp
          TabOrder = 5
          Width = 162
        end
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1366
    Height = 41
    Align = alTop
    TabOrder = 2
    Visible = False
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
    end
  end
  object qryProjectInfo: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT PP.ID'
      #9',PP.BuilderID'
      #9',PP.ProjectName'
      #9',C.Name AS Builder'
      'FROM ProductProjects PP'
      #9'INNER JOIN Contractor C ON C.ID = PP.BuilderID'
      'WHERE PP.ID = :ProjectID')
    Left = 544
    Top = 72
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 576
    Top = 72
  end
  object datLinked: TFDQuery
    OnNewRecord = datLinkedNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT ProjectID'
      #9',MainOptionCode'
      #9',OptionCode'
      'FROM CompanyOptions.dbo.OptionsLinked'
      'WHERE ProjectID = :ProjectID')
    Left = 54
    Top = 258
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsLinked: TDataSource
    DataSet = datLinked
    Left = 86
    Top = 258
  end
  object qryLinkCodes1: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT OptionCode'
      'FROM CompanyOptions.dbo.ProjectOptions'
      'WHERE ProjectID = :ProjectID AND ISNULL(Disabled,0) = 0')
    Left = 54
    Top = 314
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsLinkCodes1: TDataSource
    DataSet = qryLinkCodes1
    Left = 86
    Top = 314
  end
  object qryLinkCodes2: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT OptionCode'
      'FROM CompanyOptions.dbo.ProjectOptions'
      'WHERE ProjectID = :ProjectID AND ISNULL(Disabled,0) = 1')
    Left = 54
    Top = 370
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsLinkCodes2: TDataSource
    DataSet = qryLinkCodes2
    Left = 86
    Top = 370
  end
  object qryLinkCodes3: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT OptionCode'
      'FROM CompanyOptions.dbo.ProjectOptions'
      'WHERE ProjectID = :ProjectID')
    Left = 502
    Top = 298
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsLinkCodes3: TDataSource
    DataSet = qryLinkCodes3
    Left = 534
    Top = 298
  end
  object qryLinkCodes4: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT OptionCode'
      'FROM CompanyOptions.dbo.ProjectOptions'
      'WHERE ProjectID = :ProjectID')
    Left = 502
    Top = 330
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsLinkCodes4: TDataSource
    DataSet = qryLinkCodes4
    Left = 534
    Top = 330
  end
  object datOptions: TFDQuery
    OnNewRecord = datLinkedNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT ProjectID'
      #9',MainOptionCode'
      #9',OptionCode'
      'FROM CompanyOptions.dbo.OptionsIncompatible'
      'WHERE ProjectID = :ProjectID')
    Left = 502
    Top = 242
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsOptions: TDataSource
    DataSet = datOptions
    Left = 534
    Top = 242
  end
  object datChoices: TFDQuery
    OnNewRecord = datLinkedNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT ProjectID'
      #9',OptionCode'
      #9',Selection1'
      #9',Selection2'
      'FROM OptionsSelectionsIncompatible'
      'WHERE ProjectID = :ProjectID')
    Left = 927
    Top = 463
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 344
      end>
  end
  object dsChoices: TDataSource
    DataSet = datChoices
    Left = 959
    Top = 463
  end
  object qrySelections1: TFDQuery
    MasterSource = dsOptionsList
    MasterFields = 'OptionsCabinetsID'
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT S.ID'
      #9',S.OptionsCabinetsID'
      #9',S.Description AS Selections'
      #9',OC.ProjectID'
      #9',OC.OptionCode'
      'FROM OptionsSelections1 S'
      
        #9'INNER JOIN CompanyOptions.dbo.ProjectOptions OC ON OC.ID = S.Op' +
        'tionsCabinetsID'
      'WHERE OC.ProjectID = :ProjectID')
    Left = 927
    Top = 562
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSelections1: TDataSource
    DataSet = qrySelections1
    Left = 959
    Top = 562
  end
  object qrySelections2: TFDQuery
    MasterSource = dsOptionsList
    MasterFields = 'OptionsCabinetsID'
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT S.ID'
      #9',S.OptionsCabinetsID'
      #9',S.Description AS Selections'
      #9',OC.ProjectID'
      #9',OC.OptionCode'
      'FROM OptionsSelections2 S'
      
        #9'INNER JOIN CompanyOptions.dbo.ProjectOptions OC ON OC.ID = S.Op' +
        'tionsCabinetsID'
      'WHERE OC.ProjectID = :ProjectID')
    Left = 927
    Top = 610
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSelections2: TDataSource
    DataSet = qrySelections2
    Left = 959
    Top = 610
  end
  object qryOptionsList: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT OC.ID AS OptionsCabinetsID'
      #9',OC.OptionCode'
      'FROM CompanyOptions.dbo.ProjectOptions OC '
      'WHERE OC.ProjectID = :ProjectID'
      'ORDER BY OC.OptionCode')
    Left = 927
    Top = 511
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsOptionsList: TDataSource
    DataSet = qryOptionsList
    Left = 959
    Top = 511
  end
  object alDB: TActionList
    Images = dmProjectPlansAmendments.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 208
    Top = 8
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
  object qryAddOptionsList: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT OC.ID AS OptionsCabinetsID'
      #9',OC.OptionCode'
      'FROM CompanyOptions.dbo.ProjectOptions OC '
      'WHERE OC.ProjectID = :ProjectID'
      'ORDER BY OC.OptionCode')
    Left = 927
    Top = 271
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsAddOptionsList: TDataSource
    DataSet = qryAddOptionsList
    Left = 959
    Top = 271
  end
  object qryAddSelections1: TFDQuery
    MasterSource = dsAddOptionsList
    MasterFields = 'OptionsCabinetsID'
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT S.ID'
      #9',S.OptionsCabinetsID'
      #9',S.Description AS Selections'
      #9',OC.ProjectID'
      #9',OC.OptionCode'
      'FROM OptionsSelections1 S'
      #9'INNER JOIN OptionsCabinets OC ON OC.ID = S.OptionsCabinetsID'
      'WHERE S.OptionsCabinetsID = :OptionsCabinetsID')
    Left = 1055
    Top = 274
    ParamData = <
      item
        Name = 'OPTIONSCABINETSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 200
      end>
  end
  object dsAddSelections1: TDataSource
    DataSet = qryAddSelections1
    Left = 1087
    Top = 274
  end
  object qryAddSelections2: TFDQuery
    MasterSource = dsAddOptionsList
    MasterFields = 'OptionsCabinetsID'
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT S.ID'
      #9',S.OptionsCabinetsID'
      #9',S.Description AS Selections'
      #9',OC.ProjectID'
      #9',OC.OptionCode'
      'FROM OptionsSelections2 S'
      #9'INNER JOIN OptionsCabinets OC ON OC.ID = S.OptionsCabinetsID'
      'WHERE S.OptionsCabinetsID = :OptionsCabinetsID')
    Left = 1055
    Top = 322
    ParamData = <
      item
        Name = 'OPTIONSCABINETSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsAddSelections2: TDataSource
    DataSet = qryAddSelections2
    Left = 1087
    Top = 322
  end
end
