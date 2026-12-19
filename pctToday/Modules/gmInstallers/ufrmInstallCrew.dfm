inherited frmInstallCrews: TfrmInstallCrews
  Caption = 'Install Crews'
  ClientHeight = 522
  ClientWidth = 551
  ExplicitWidth = 569
  ExplicitHeight = 563
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 503
    Width = 551
    ExplicitTop = 503
    ExplicitWidth = 551
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 0
    Width = 551
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 125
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
      object btnAddCrew: TToolButton
        Left = 86
        Top = 0
        Hint = 'Add/Change Crew'
        Caption = 'New Crew'
        ImageIndex = 20
        OnClick = btnAddCrewClick
      end
    end
  end
  object Panel2: TPanel [2]
    Left = 0
    Top = 41
    Width = 551
    Height = 462
    Align = alClient
    ParentBackground = False
    TabOrder = 2
    object grdCrew: TcxGrid
      Left = 1
      Top = 1
      Width = 549
      Height = 460
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvCrew: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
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
          Caption = 'Crew Name'
          DataBinding.FieldName = 'CrewID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'CrewID'
          Properties.ListColumns = <
            item
              FieldName = 'CrewName'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCrewName
          HeaderAlignmentHorz = taCenter
          Width = 220
        end
        object tvCrewEmployeeID: TcxGridDBColumn
          Caption = 'Installer'
          DataBinding.FieldName = 'EmployeeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsInstallers
          HeaderAlignmentHorz = taCenter
          Width = 237
        end
        object tvCrewLead: TcxGridDBColumn
          Caption = 'Lead Installer'
          DataBinding.FieldName = 'Lead'
          HeaderAlignmentHorz = taCenter
          Width = 78
        end
      end
      object lvCrew: TcxGridLevel
        GridView = tvCrew
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 332
    Top = 7
  end
  inherited popmnuSystem: TJvPopupMenu
    Top = 7
  end
  inherited tmrCheckUpdate: TTimer
    Left = 292
    Top = 7
  end
  object datCrew: TADODataSet
    Connection = dmInstallers.dbMPCS
    CursorType = ctStatic
    BeforePost = datCrewBeforePost
    OnNewRecord = datCrewNewRecord
    CommandText = 'SELECT *'#13#10'FROM InstallEmployeeCrew'
    Parameters = <>
    Left = 88
    Top = 200
  end
  object dsCrew: TDataSource
    DataSet = datCrew
    Left = 88
    Top = 232
  end
  object qryInstallers: TADODataSet
    Connection = dmInstallers.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, FullName '#13#10'FROM Training_Employees '#13#10'WHERE SubDept = ' +
      #39'Installers'#39' or Position = '#39'Install Manager'#39#13#10'ORDER BY FullName'
    Parameters = <>
    Left = 120
    Top = 200
  end
  object dsInstallers: TDataSource
    DataSet = qryInstallers
    Left = 120
    Top = 232
  end
  object alDB: TActionList
    Images = dmInstallers.imgList
    OnUpdate = alDBUpdate
    Left = 88
    Top = 152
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
  object qryCrewName: TADODataSet
    Connection = dmInstallers.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT CrewID, CrewName '#13#10'FROM InstallCrew'#13#10'ORDER BY CrewName'
    Parameters = <>
    Left = 152
    Top = 200
  end
  object dsCrewName: TDataSource
    DataSet = qryCrewName
    Left = 152
    Top = 232
  end
end
