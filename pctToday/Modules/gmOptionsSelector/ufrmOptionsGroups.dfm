object frmOptionsGroups: TfrmOptionsGroups
  Left = 0
  Top = 0
  Caption = 'Option Groups'
  ClientHeight = 678
  ClientWidth = 487
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 128
    Width = 487
    Height = 550
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Grouped Options'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdGroups: TcxGrid
      Left = 1
      Top = 24
      Width = 479
      Height = 519
      Align = alClient
      TabOrder = 0
      object tvGroups: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsOptionsGroups
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvGroupsGroupID
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvGroupsGroupID
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptionsSelector.styOddRow
        object tvGroupsID: TcxGridDBColumn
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
        object tvGroupsProjectID: TcxGridDBColumn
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
        object tvGroupsGroupID: TcxGridDBColumn
          Caption = 'Group'
          DataBinding.FieldName = 'GroupID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsGroups
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 231
        end
        object tvGroupsProjectOptionCodeID: TcxGridDBColumn
          Caption = 'Project Option Code'
          DataBinding.FieldName = 'ProjectOptionID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'OptionCode'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsOptionsList
          HeaderAlignmentHorz = taCenter
          Width = 210
        end
      end
      object lvGroups: TcxGridLevel
        GridView = tvGroups
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 487
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmOptionsSelector.ButtonImageList
      TabOrder = 0
      object btnNewVersion: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
        Style = tbsCheck
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 487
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
    TabOrder = 2
    object Label3: TLabel
      Left = 37
      Top = 26
      Width = 37
      Height = 15
      Alignment = taRightJustify
      Caption = 'Builder'
    end
    object Label4: TLabel
      Left = 37
      Top = 55
      Width = 37
      Height = 15
      Alignment = taRightJustify
      Caption = 'Project'
    end
    object edtBuilder: TcxDBTextEdit
      Left = 80
      Top = 23
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 369
    end
    object edtProjectName: TcxDBTextEdit
      Left = 80
      Top = 52
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 369
    end
  end
  object qryOptionsList: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PO.ID'
      #9',PO.ProjectID'
      #9',PO.OptionCode'
      #9',PO.Description'
      'FROM CompanyOptions.dbo.ProjectOptions PO'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.B' +
        'uilderOptionsID'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      'WHERE ProjectID = :ProjectID'
      '')
    Left = 272
    Top = 265
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 333
      end>
  end
  object dsOptionsList: TDataSource
    DataSet = qryOptionsList
    Left = 304
    Top = 265
  end
  object datOptionsGroups: TFDQuery
    OnNewRecord = datOptionsGroupsNewRecord
    CachedUpdates = True
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.OptionsGroups '
      'WHERE ProjectID  = :ProjectID'
      ''
      ''
      '             ')
    Left = 128
    Top = 273
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 333
      end>
  end
  object dsOptionsGroups: TDataSource
    DataSet = datOptionsGroups
    Left = 160
    Top = 273
  end
  object ActionList1: TActionList
    Images = dmOptionsSelector.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 208
    Top = 8
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'acCancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object qryProjectInfo: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.BuilderID'
      #9',P.ProjectName'
      #9',P.ManagedSelfManaged'
      #9',P.MarketingName'
      #9',C.Name AS Builder'
      'FROM ProductProjects P'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      'WHERE P.ID = :ProjectID')
    Left = 144
    Top = 65
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 333
      end>
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 176
    Top = 65
  end
  object qryGroups: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',Description'
      'FROM CompanyOptions.dbo.Groups'
      'ORDER BY Description')
    Left = 272
    Top = 329
  end
  object dsGroups: TDataSource
    DataSet = qryGroups
    Left = 304
    Top = 329
  end
  object MainMenu1: TMainMenu
    Left = 80
    Top = 352
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Groups1: TMenuItem
        Caption = 'Groups'
        OnClick = Groups1Click
      end
    end
  end
end
