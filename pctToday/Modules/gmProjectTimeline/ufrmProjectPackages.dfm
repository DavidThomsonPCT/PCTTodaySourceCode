object frmProjectPackages: TfrmProjectPackages
  Left = 0
  Top = 0
  Caption = 'Project Value Packages'
  ClientHeight = 508
  ClientWidth = 699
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
    Width = 699
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 697
      Height = 39
      Align = alClient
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
        Action = acPost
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
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 699
    Height = 467
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    object grdProjectPackages: TcxGrid
      Left = 1
      Top = 1
      Width = 697
      Height = 465
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvProjectPackages: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsProjectPackages
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvProjectPackagesDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Project Designer Package'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptionChoices.styOddRow
        OnCustomDrawColumnHeader = tvProjectPackagesCustomDrawColumnHeader
        object tvProjectPackagesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 49
        end
        object tvProjectPackagesDescription: TcxGridDBColumn
          Caption = 'Project Value Package'
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 369
        end
        object tvProjectPackagesOptionsCategoryID: TcxGridDBColumn
          Caption = 'Options Category'
          DataBinding.FieldName = 'OptionsCategoryID'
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
          Properties.ListSource = dsOptionsCategories
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 239
        end
        object tvProjectPackagesAdjustment: TcxGridDBColumn
          DataBinding.FieldName = 'Adjustment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00%;-,0.00%'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvProjectPackages: TcxGridLevel
        GridView = tvProjectPackages
      end
    end
  end
  object alDB: TActionList
    Images = dmOptionChoices.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 168
    Top = 120
    object acNew: TAction
      Category = 'DBAction'
      Caption = '&New'
      Hint = 'Click to create a Finish Type'
      ShortCut = 16429
      OnExecute = acNewExecute
    end
    object acPost: TAction
      Category = 'DBAction'
      Caption = '&Post'
      Hint = 'Post all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acPostExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsProjectPackages: TDataSource
    DataSet = datProjectPackages
    Left = 72
    Top = 184
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS TypeCount '
      'FROM ProjectPackages'
      'WHERE Description = :Description'
      #9'AND OptionsCategoryID = :OptionsCategoryID')
    Left = 72
    Top = 249
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPTIONSCATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datProjectPackages: TFDQuery
    BeforePost = datProjectPackagesBeforePost
    OnNewRecord = datProjectPackagesNewRecord
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ProjectPackages'
      'WHERE ProjectID  = :ProjectID'
      'ORDER By Description')
    Left = 72
    Top = 129
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryOptionsCategories: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM OptionsCategories'
      'ORDER BY SelectionSort')
    Left = 328
    Top = 177
  end
  object dsOptionsCategories: TDataSource
    DataSet = qryOptionsCategories
    Left = 328
    Top = 233
  end
end
