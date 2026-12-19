inherited frmConstructionType: TfrmConstructionType
  Left = 2104
  Top = 53
  Caption = 'Construction Type'
  ClientHeight = 299
  ClientWidth = 336
  ExplicitWidth = 354
  ExplicitHeight = 339
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 280
    Width = 336
    ExplicitTop = 280
    ExplicitWidth = 336
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 336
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
    Width = 336
    Height = 241
    Align = alClient
    TabOrder = 2
    object grdCT: TcxGrid
      Left = 1
      Top = 1
      Width = 334
      Height = 239
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvCT: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsConstructionType
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Construction Type'
        NewItemRow.Visible = True
        OptionsData.Deleting = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmParts.styOddRow
        Styles.Header = dmParts.styBold
        object tvCTConstructionTypeID: TcxGridDBColumn
          DataBinding.FieldName = 'ConstructionTypeID'
          Visible = False
        end
        object tvCTDescription: TcxGridDBColumn
          Caption = 'Construction Type'
          DataBinding.FieldName = 'Description'
          SortIndex = 0
          SortOrder = soAscending
          Width = 150
        end
      end
      object lvCT: TcxGridLevel
        GridView = tvCT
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
  object datConstructionType: TADODataSet
    Connection = dmParts.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT * FROM [_MfgConstructionType]'
    Parameters = <>
    Left = 112
    Top = 104
  end
  object dspConstructionType: TDataSetProvider
    DataSet = datConstructionType
    Left = 144
    Top = 104
  end
  object cdsConstructionType: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspConstructionType'
    Left = 176
    Top = 104
  end
  object dsConstructionType: TDataSource
    DataSet = cdsConstructionType
    Left = 216
    Top = 104
  end
  object alDB: TActionList
    Images = dmParts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 144
    Top = 136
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
end
