object frmAllTasks: TfrmAllTasks
  Left = 0
  Top = 0
  Caption = 'All Tasks'
  ClientHeight = 766
  ClientWidth = 886
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 886
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 519
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 125
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmInstallTaskTracking.ButtonImageList
      TabOrder = 0
      object btnCollapseAll: TPCTCollapseAll
        Left = 0
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAllTasks
      end
      object btnExpandAll: TPCTExpandAll
        Left = 39
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAllTasks
      end
      object ToolButton2: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Caption = 'ToolButton1'
        ImageIndex = 11
        OnClick = ToolButton1Click
      end
    end
  end
  object grdAllTasks: TcxGrid
    Left = 0
    Top = 41
    Width = 886
    Height = 725
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 519
    object tvAllTasks: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvAllTasksEditing
      DataController.DataSource = dsAllTasks
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvAllTasksRoomNumber
        end
        item
          Format = ',0.0'
          Kind = skSum
          Position = spFooter
          Column = tvAllTasksEstMinutes
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvAllTasksTaskQty
        end
        item
          Format = ',0.0'
          Kind = skSum
          Position = spFooter
          Column = tvAllTasksEstHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvAllTasksRoomNumber
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvAllTasksTaskQty
        end
        item
          Format = ',0.0'
          Kind = skSum
          Column = tvAllTasksEstMinutes
        end
        item
          Format = ',0.0'
          Kind = skSum
          Column = tvAllTasksEstHours
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmInstallTaskTracking.styOddRow
      OnCustomDrawColumnHeader = tvAllTasksCustomDrawColumnHeader
      object tvAllTasksID: TcxGridDBColumn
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
      object tvAllTasksJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAllTasksRoomNumber: TcxGridDBColumn
        Caption = 'Room #'
        DataBinding.FieldName = 'RoomNumber'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 74
      end
      object tvAllTasksRoomName: TcxGridDBColumn
        Caption = 'Room Name'
        DataBinding.FieldName = 'RoomName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 125
      end
      object tvAllTasksTaskID: TcxGridDBColumn
        DataBinding.FieldName = 'TaskID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAllTasksTask: TcxGridDBColumn
        DataBinding.FieldName = 'Task'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 495
      end
      object tvAllTasksTaskQty: TcxGridDBColumn
        DataBinding.FieldName = 'TaskQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvAllTasksEstMinutes: TcxGridDBColumn
        Caption = 'Est. Minutes'
        DataBinding.FieldName = 'EstMinutes'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvAllTasksEstHours: TcxGridDBColumn
        Caption = 'Est. Hours'
        DataBinding.FieldName = 'EstHours'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvAllTasks: TcxGridLevel
      GridView = tvAllTasks
    end
  end
  object qryAllTasks: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT =:JobID'
      'SELECT '
      #9'JR.ID'
      #9',JR.NewJobID'
      #9',JR.RoomNumber'
      #9',JR.RoomName'
      #9',JR.CosmeticPart'
      #9',JT.TaskID'
      #9',T.Description AS Task'
      #9',JT.TaskQty'
      #9',SUM(JT.TaskQty * M.TimePerTask) AS EstMinutes'
      #9',SUM(JT.TaskQty * M.TimePerTask) / 60.0 AS EstHours'
      'FROM InstallJobRooms JR '
      #9'INNER JOIN PCJobData JD ON JD.ID = JR.JobID'
      #9'INNER JOIN InstallJobTasks JT ON JT.JobRoomID = JR.ID '
      #9'INNER JOIN InstallTasks T ON T.ID = JT.TaskID'
      #9'LEFT OUTER JOIN InstallTaskTimes M ON M.TaskID = JT.TaskID '
      'WHERE JR.NewJobID = @JOBID AND JT.TaskQty > 0'
      'GROUP BY '
      #9'JR.ID'
      #9',JR.NewJobID'
      #9',JR.RoomNumber'
      #9',JR.RoomName'
      #9',JR.CosmeticPart'
      #9',JT.TaskID'
      #9',T.Description'
      #9',JT.TaskQty')
    Left = 344
    Top = 144
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 412995
      end>
  end
  object dsAllTasks: TDataSource
    DataSet = qryAllTasks
    Left = 344
    Top = 208
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 48
    Top = 144
  end
end
