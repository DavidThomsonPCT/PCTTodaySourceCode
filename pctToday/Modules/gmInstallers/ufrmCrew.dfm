inherited frmCrews: TfrmCrews
  Caption = 'Crews'
  ClientHeight = 522
  ClientWidth = 411
  ExplicitWidth = 429
  ExplicitHeight = 562
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 503
    Width = 411
    ExplicitTop = 503
    ExplicitWidth = 411
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 0
    Width = 411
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
      Images = dmInstallers.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acPost
        ImageIndex = 11
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
        ImageIndex = 12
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
  object Panel2: TPanel [2]
    Left = 0
    Top = 41
    Width = 411
    Height = 462
    Align = alClient
    ParentBackground = False
    TabOrder = 2
    object grdCrew: TcxGrid
      Left = 1
      Top = 1
      Width = 409
      Height = 460
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvCrew: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsCrew
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting, dcoInsertOnNewItemRowFocusing]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Crew'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmInstallers.styOddRow
        Styles.Header = dmInstallers.styBold
        OnCustomDrawColumnHeader = tvCrewCustomDrawColumnHeader
        object tvCrewCrewID: TcxGridDBColumn
          DataBinding.FieldName = 'CrewID'
          Visible = False
          Width = 52
        end
        object tvCrewCrewName: TcxGridDBColumn
          Caption = 'Crew Name'
          DataBinding.FieldName = 'CrewName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 483
        end
      end
      object lvCrew: TcxGridLevel
        GridView = tvCrew
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 196
    Top = 7
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 228
    Top = 7
  end
  inherited tmrCheckUpdate: TTimer
    Left = 164
    Top = 7
  end
  object datCrew: TADODataSet
    Connection = dmInstallers.dbMPCS
    CursorType = ctStatic
    BeforePost = datCrewBeforePost
    CommandText = 'SELECT CrewID, CrewName'#13#10'FROM InstallCrew'#13#10'ORDER BY CrewName'
    Parameters = <>
    Left = 88
    Top = 200
  end
  object dsCrew: TDataSource
    DataSet = datCrew
    Left = 88
    Top = 232
  end
  object alDB: TActionList
    Images = dmInstallers.imgList
    OnUpdate = alDBUpdate
    Left = 88
    Top = 152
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
end
