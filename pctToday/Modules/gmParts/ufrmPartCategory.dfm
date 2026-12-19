inherited frmPartCategory: TfrmPartCategory
  Left = 2104
  Top = 53
  Caption = 'Part Category'
  ClientHeight = 505
  ClientWidth = 368
  ExplicitWidth = 386
  ExplicitHeight = 546
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 486
    Width = 368
    ExplicitTop = 486
    ExplicitWidth = 368
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 368
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmParts.ButtonImageList
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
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
  end
  object pnlMain: TPanel [2]
    Left = 0
    Top = 39
    Width = 368
    Height = 447
    Align = alClient
    TabOrder = 2
    object grdPartCategory: TcxGrid
      Left = 1
      Top = 1
      Width = 366
      Height = 445
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvPartCategory: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsPartPartCategory
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPartCategoryDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Part Type'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmParts.styOddRow
        Styles.Header = dmParts.styBold
        object tvPartCategoryPartCategoryID: TcxGridDBColumn
          Caption = 'Part Category ID'
          DataBinding.FieldName = 'PartCategoryID'
          DataBinding.IsNullValueType = True
          Visible = False
        end
        object tvPartCategoryDescription: TcxGridDBColumn
          Caption = 'Category'
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          SortIndex = 0
          SortOrder = soAscending
          Width = 200
        end
      end
      object lvPartCategory: TcxGridLevel
        GridView = tvPartCategory
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 126
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  object datPartCategory: TADODataSet
    Connection = dmParts.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT PartCategoryID, Description FROM _MfgPartCategory'#13#10
    Parameters = <>
    Left = 128
    Top = 88
  end
  object dspPartCategory: TDataSetProvider
    DataSet = datPartCategory
    Left = 160
    Top = 88
  end
  object cdsPartCategory: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPartCategory'
    Left = 192
    Top = 88
  end
  object dsPartPartCategory: TDataSource
    DataSet = cdsPartCategory
    Left = 224
    Top = 88
  end
  object alDB: TActionList
    Images = dmParts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 200
    Top = 144
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnUpdate = acSaveUpdate
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnUpdate = acCancelUpdate
    end
  end
end
