object frmLeadCategory: TfrmLeadCategory
  Left = 0
  Top = 0
  Caption = 'Lead Category'
  ClientHeight = 778
  ClientWidth = 553
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 553
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 219
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmLeadTypeCategorySource.ButtonImageList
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
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 141
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCategories
      end
      object btnExpandAll: TPCTExpandAll
        Left = 180
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCategories
      end
    end
  end
  object grdCategories: TcxGrid
    Left = 0
    Top = 41
    Width = 553
    Height = 737
    Align = alClient
    TabOrder = 1
    object tvCategories: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsCategories
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'CatID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvCategoriesName
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvCategoriesUsed
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvCategoriesName
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvCategoriesUsed
        end>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.InfoText = 'Click here to add a new Lead Category'
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmLeadTypeCategorySource.styOddRow
      OnCustomDrawColumnHeader = tvCategoriesCustomDrawColumnHeader
      object tvCategoriesCatID: TcxGridDBColumn
        Caption = 'Category ID'
        DataBinding.FieldName = 'CatID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvCategoriesTypeID: TcxGridDBColumn
        Caption = 'Lead Type'
        DataBinding.FieldName = 'TypeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'TypeID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsTypes
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvCategoriesName: TcxGridDBColumn
        DataBinding.FieldName = 'Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 310
      end
      object tvCategoriesUsed: TcxGridDBColumn
        DataBinding.FieldName = 'Used'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvCategories: TcxGridLevel
      GridView = tvCategories
    end
  end
  object alDB: TActionList
    Images = dmLeadTypeCategorySource.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 232
    Top = 120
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
      OnExecute = acNewExecute
    end
  end
  object datCategories: TFDQuery
    Connection = dmLeadTypeCategorySource.conMPCS
    SQL.Strings = (
      'SELECT LC.*'
      
        #9',(SELECT COUNT(ID) FROM customteamlog WHERE Lead_Type = LC.Type' +
        'ID AND Lead_Category = LC.CatID) AS Used'
      'FROM Lead_Categories LC'
      'ORDER By LC.Name')
    Left = 368
    Top = 88
  end
  object dsCategories: TDataSource
    DataSet = datCategories
    Left = 368
    Top = 136
  end
  object qryTypes: TFDQuery
    Connection = dmLeadTypeCategorySource.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT LT.*'
      'FROM Lead_Types LT'
      'ORDER BY LT.Name')
    Left = 448
    Top = 88
  end
  object dsTypes: TDataSource
    DataSet = qryTypes
    Left = 448
    Top = 136
  end
end
