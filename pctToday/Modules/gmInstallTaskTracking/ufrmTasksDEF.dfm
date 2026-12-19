object frmTasksDEF: TfrmTasksDEF
  Left = 0
  Top = 0
  Caption = 'Tasks DEF'
  ClientHeight = 698
  ClientWidth = 1186
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1186
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 164
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmInstallTaskTracking.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
    end
    object btnNewTask: TButton
      Left = 272
      Top = 8
      Width = 105
      Height = 25
      Caption = 'Add New Task'
      TabOrder = 1
    end
  end
  object pnlLookups: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1186
    Height = 657
    Align = alClient
    Buttons = []
    Caption = 'Tasks'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdTasks: TcxGrid
      Left = 1
      Top = 24
      Width = 1178
      Height = 626
      Align = alClient
      TabOrder = 0
      ExplicitLeft = -2
      ExplicitTop = 16
      object tvTasks: TcxGridDBTableView
        OnDblClick = tvTasksDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvTasksEditing
        DataController.DataSource = dsTasks
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvTasksDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Task'
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmInstallTaskTracking.styOddRow
        OnCustomDrawColumnHeader = tvTasksCustomDrawColumnHeader
        object tvTasksID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTasksDescription: TcxGridDBColumn
          Caption = 'Task'
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 263
        end
        object tvTasksUOMID: TcxGridDBColumn
          Caption = 'UOM'
          DataBinding.FieldName = 'UOMID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsUOM
          HeaderAlignmentHorz = taCenter
        end
        object tvTasksUOMDescription: TcxGridDBColumn
          Caption = 'UOM Description'
          DataBinding.FieldName = 'UOMDescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxBlobEditProperties'
          Properties.BlobEditKind = bekMemo
          Properties.BlobPaintStyle = bpsText
          Properties.PopupHeight = 400
          Properties.PopupWidth = 500
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvTasksSpecialty: TcxGridDBColumn
          Caption = 'Specialty Task'
          DataBinding.FieldName = 'Specialty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvTasksTaskLevel: TcxGridDBColumn
          Caption = 'Task Level'
          DataBinding.FieldName = 'TaskLevelID'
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
          Properties.ListSource = dsTaskLevels
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTasksTimePerUnit: TcxGridDBColumn
          Caption = 'Time Per Unit (mins)'
          DataBinding.FieldName = 'TimePerUnit'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0;(,0)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTasksMostRecentLoggedDate: TcxGridDBColumn
          Caption = 'Most Recent Logged Date'
          DataBinding.FieldName = 'MostRecentLoggedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvTasksLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTasksLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvTasksActive: TcxGridDBColumn
          DataBinding.FieldName = 'Active'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end
            item
            end>
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTasksNoOfTasks: TcxGridDBColumn
          Caption = '# of Tasks'
          DataBinding.FieldName = 'NoOfTasks'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTasksNoofRooms: TcxGridDBColumn
          Caption = '# of Rooms'
          DataBinding.FieldName = 'NoofRooms'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTasksSortOrder: TcxGridDBColumn
          Caption = 'Sort Order'
          DataBinding.FieldName = 'SortOrder'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvTasks: TcxGridLevel
        Caption = 'Type'
        GridView = tvTasks
      end
    end
  end
  object qryTasks: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      
        #9',(SELECT COUNT(*) FROM InstallTaskTimes WHERE TaskID = T.ID AND' +
        ' ISNULL(Active,0) = 1) AS NoOfTasks'
      
        #9',(SELECT MAX(LoggedDate) FROM InstallTaskTimes WHERE TaskID = T' +
        '.ID AND ISNULL(Active,0) = 1) AS MostRecentLoggedDate'
      
        #9',(SELECT TOP 1 TimePerTask FROM InstallTaskTimes WHERE TaskID =' +
        ' T.ID AND ISNULL(Active,0) = 1 ORDER BY ID DESC) AS TimePerUnit'
      #9',(SELECT COUNT(*) AS NoOfRooms'
      #9' FROM InstallRoomTaskSetup S'
      
        #9#9'INNER JOIN InstallRoomTypes R ON R.ID = S.RoomTypeID WHERE S.T' +
        'askID = T.ID) AS NoofRooms'
      'FROM InstallTasks T'
      '')
    Left = 88
    Top = 193
  end
  object dsTasks: TDataSource
    DataSet = qryTasks
    Left = 120
    Top = 193
  end
  object qryUOM: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM InstallUOM')
    Left = 368
    Top = 161
  end
  object dsUOM: TDataSource
    DataSet = qryUOM
    Left = 400
    Top = 161
  end
  object MainMenu1: TMainMenu
    Left = 80
    Top = 305
    object Module1: TMenuItem
      Caption = 'Module'
      object askLevel1: TMenuItem
        Caption = 'Task Level'
        OnClick = askLevel1Click
      end
    end
  end
  object qryTaskLevels: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM InstallTaskLevels'
      'ORDER BY Description')
    Left = 216
    Top = 289
  end
  object dsTaskLevels: TDataSource
    DataSet = qryTaskLevels
    Left = 248
    Top = 289
  end
end
