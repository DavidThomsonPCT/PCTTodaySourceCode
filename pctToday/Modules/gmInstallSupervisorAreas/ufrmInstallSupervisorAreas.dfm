inherited frmInstallSupervisorAreas: TfrmInstallSupervisorAreas
  Left = 2104
  Top = 53
  Caption = 'Install Supervisor Areas'
  ClientHeight = 829
  ClientWidth = 644
  Position = poOwnerFormCenter
  ExplicitWidth = 662
  ExplicitHeight = 870
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 810
    Width = 644
    ExplicitTop = 810
    ExplicitWidth = 644
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 644
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 152
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmInstallSupervisorAreas.ButtonImageList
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
    end
  end
  object grd: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 644
    Height = 769
    Align = alClient
    TabOrder = 2
    object tvAreas: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsAreas
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvAreasSupervisor
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvAreasSupervisor
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmInstallSupervisorAreas.styOddRow
      object tvAreasID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvAreasSupervisor: TcxGridDBColumn
        DataBinding.FieldName = 'Supervisor'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 150
      end
      object tvAreasProductionOwner: TcxGridDBColumn
        Caption = 'Production (Owner)'
        DataBinding.FieldName = 'ProductionOwner'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.KeyFieldNames = 'Owner'
        Properties.ListColumns = <
          item
            FieldName = 'Owner'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsProductionProjects
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 200
      end
      object tvAreasCustomCityID: TcxGridDBColumn
        Caption = 'Custom (City)'
        DataBinding.FieldName = 'CustomCityID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'City'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsCities
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 200
      end
    end
    object lvAreas: TcxGridLevel
      GridView = tvAreas
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 416
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 470
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 380
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 60
    Top = 536
  end
  object alDB: TActionList
    Images = dmInstallSupervisorAreas.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 136
    Top = 384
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
  object datAreas: TADODataSet
    Connection = dmInstallSupervisorAreas.conMPCS
    CursorType = ctStatic
    BeforePost = datAreasBeforePost
    CommandText = 'SELECT *'#13#10'FROM InstallSupervisorAreas'
    Parameters = <>
    Left = 136
    Top = 456
  end
  object dsAreas: TDataSource
    DataSet = datAreas
    Left = 136
    Top = 512
  end
  object qryProductionProjects: TADODataSet
    Connection = dmInstallSupervisorAreas.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM vProductionProjects'#13#10'ORDER BY Owner'#13#10
    Parameters = <>
    Left = 312
    Top = 360
  end
  object qryCities: TADODataSet
    Connection = dmInstallSupervisorAreas.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Cities'#13#10'ORDER BY City'
    Parameters = <>
    Left = 416
    Top = 360
  end
  object dsProductionProjects: TDataSource
    DataSet = qryProductionProjects
    Left = 312
    Top = 408
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 424
    Top = 424
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    Left = 232
    Top = 240
  end
  object qryAssigned: TADODataSet
    Connection = dmInstallSupervisorAreas.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @CHECK VARCHAR(100) = :Assigned'#13#10#13#10'IF ISNUMERIC(@CHECK) ' +
      '= 1'#13#10'BEGIN'#13#10#9'SELECT COUNT(*) AS Found'#13#10#9'FROM InstallSupervisorAr' +
      'eas'#13#10#9'WHERE CustomCityID = @CHECK '#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'SELECT CO' +
      'UNT(*) AS Found'#13#10#9'FROM InstallSupervisorAreas'#13#10#9'WHERE Production' +
      'Owner = @CHECK'#13#10'END'
    Parameters = <
      item
        Name = 'Assigned'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 440
    Top = 256
  end
end
