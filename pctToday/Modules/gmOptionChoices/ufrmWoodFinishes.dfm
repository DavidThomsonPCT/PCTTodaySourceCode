object frmWoodFinishes: TfrmWoodFinishes
  Left = 0
  Top = 0
  Caption = 'Wood Type - Finish Reference'
  ClientHeight = 740
  ClientWidth = 545
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdWoodFinishes: TcxGrid
    Left = 0
    Top = 41
    Width = 545
    Height = 699
    Align = alClient
    TabOrder = 0
    object tvWoodFinishes: TcxGridDBTableView
      OnDblClick = tvWoodFinishesDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvWoodFinishesEditing
      DataController.DataSource = dsWoodFinish
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvWoodFinishesWoodType
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmOptionChoices.styOddRow
      object tvWoodFinishesWoodTypeID: TcxGridDBColumn
        Caption = 'Wood Type ID'
        DataBinding.FieldName = 'WoodTypeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWoodFinishesFinishID: TcxGridDBColumn
        Caption = 'Finish ID'
        DataBinding.FieldName = 'FinishID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWoodFinishesWoodType: TcxGridDBColumn
        DataBinding.FieldName = 'WoodType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvWoodFinishesFinish: TcxGridDBColumn
        DataBinding.FieldName = 'Finish'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
    end
    object lvWoodFinishes: TcxGridLevel
      GridView = tvWoodFinishes
    end
  end
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 545
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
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
    object btnCreateMultiple: TButton
      Left = 224
      Top = 8
      Width = 105
      Height = 25
      Caption = 'Create Multiple'
      TabOrder = 1
      OnClick = btnCreateMultipleClick
    end
  end
  object alDB: TActionList
    Images = dmOptionChoices.ButtonImageList
    Left = 168
    Top = 120
    object acNew: TAction
      Category = 'DBAction'
      Caption = '&New'
      Hint = 'Click to create a Finish Type'
      ShortCut = 16429
    end
    object acPost: TAction
      Category = 'DBAction'
      Caption = '&Post'
      Hint = 'Post all changes made'
      ImageIndex = 0
      ShortCut = 16467
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel changes'
      ImageIndex = 1
      ShortCut = 16474
    end
  end
  object qryWoodFinish: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'CWF.WoodTypeID '
      #9',CWF.FinishID'
      #9',W.Description AS WoodType'
      #9',F.Description AS Finish'
      'FROM ChoiceWoodFinish CWF'
      #9'LEFT OUTER JOIN ChoiceWoodTypes W ON W.ID = CWF.WoodTypeID'
      #9'LEFT OUTER JOIN ChoiceFinishes F ON F.ID = CWF.FinishID')
    Left = 400
    Top = 96
  end
  object dsWoodFinish: TDataSource
    DataSet = qryWoodFinish
    Left = 400
    Top = 152
  end
end
