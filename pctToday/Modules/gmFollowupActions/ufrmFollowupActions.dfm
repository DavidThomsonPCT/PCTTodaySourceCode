inherited frmFollowupActions: TfrmFollowupActions
  Left = 2104
  Top = 53
  Caption = 'Followup Actions'
  ClientHeight = 541
  ClientWidth = 347
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 365
  ExplicitHeight = 582
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 522
    Width = 347
    ExplicitTop = 522
    ExplicitWidth = 347
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 347
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 656
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      Caption = 'ToolBar1'
      TabOrder = 0
      object ToolBar2: TToolBar
        Left = 0
        Top = 0
        Width = 368
        Height = 39
        ButtonHeight = 38
        ButtonWidth = 39
        Caption = 'ToolBar1'
        DrawingStyle = dsGradient
        Images = dmFollowupActions.ButtonImageList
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
      end
    end
  end
  object grdFollowupActions: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 347
    Height = 481
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvFollowupActions: TcxGridDBTableView
      DataController.DataSource = dsFollowUpActions
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvFollowupActionsActionTaken
        end>
      NewItemRow.InfoText = 'Click here to add a new Action Taken'
      NewItemRow.Visible = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.ColumnAutoWidth = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      Styles.ContentOdd = dmFollowupActions.styOddRow
      Styles.Header = dmFollowupActions.styBold
      object tvFollowupActionsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvFollowupActionsActionTaken: TcxGridDBColumn
        Caption = 'Action Taken'
        DataBinding.FieldName = 'ActionTaken'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvFollowupActions: TcxGridLevel
      GridView = tvFollowupActions
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 142
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  object alDB: TActionList
    Images = dmFollowupActions.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 144
    Top = 128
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
  object datFollowUpActions: TADODataSet
    Connection = dmFollowupActions.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT * '#13#10'FROM FollowUpActions'
    Parameters = <>
    Left = 64
    Top = 248
  end
  object dspFollowUpActions: TDataSetProvider
    DataSet = datFollowUpActions
    Left = 64
    Top = 296
  end
  object cdsFollowUpActions: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFollowUpActions'
    Left = 64
    Top = 344
  end
  object dsFollowUpActions: TDataSource
    DataSet = cdsFollowUpActions
    Left = 64
    Top = 392
  end
end
