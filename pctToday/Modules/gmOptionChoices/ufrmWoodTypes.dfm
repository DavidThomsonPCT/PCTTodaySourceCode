object frmWoodTypes: TfrmWoodTypes
  Left = 0
  Top = 0
  Caption = 'Wood Type'
  ClientHeight = 610
  ClientWidth = 888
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
    Width = 888
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 642
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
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
    Width = 888
    Height = 569
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 642
    object grdWoodTypes: TcxGrid
      Left = 1
      Top = 1
      Width = 886
      Height = 567
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 640
      object tvWoodTypes: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsWoodTypes
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvWoodTypesDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Wood Type'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptionChoices.styOddRow
        Styles.Header = dmOptionChoices.styBold
        OnCustomDrawColumnHeader = tvWoodTypesCustomDrawColumnHeader
        object tvWoodTypesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvWoodTypesDescription: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvWoodTypesApplication: TcxGridDBColumn
          Caption = 'Wood Application'
          DataBinding.FieldName = 'Application'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Paint Grade'
            'Stain Grade'
            'Texture Melamine')
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvWoodTypesSelectorName: TcxGridDBColumn
          Caption = 'Selector Name'
          DataBinding.FieldName = 'SelectorName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
      end
      object lvWoodTypes: TcxGridLevel
        GridView = tvWoodTypes
      end
    end
  end
  object alDB: TActionList
    Images = dmOptionChoices.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 152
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
  object dsWoodTypes: TDataSource
    DataSet = datWoodTypes
    Left = 152
    Top = 240
  end
  object datWoodTypes: TFDQuery
    BeforePost = datWoodTypesBeforePost
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ChoiceWoodTypes')
    Left = 152
    Top = 177
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      'SELECT COUNT(*) AS TypeCount '
      'FROM ChoiceWoodTypes'
      'WHERE Description = :Description'
      #9'AND Application = :Application'
      ' '#9'AND SelectorName = :SelectorName')
    Left = 40
    Top = 305
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'APPLICATION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SELECTORNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
