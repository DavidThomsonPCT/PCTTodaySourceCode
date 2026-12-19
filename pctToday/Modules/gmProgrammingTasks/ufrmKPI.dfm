object frmKPI: TfrmKPI
  Left = 0
  Top = 0
  Caption = 'KPI Summary'
  ClientHeight = 792
  ClientWidth = 1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1099
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    object Label3: TLabel
      Left = 1109
      Top = 14
      Width = 162
      Height = 13
      Caption = 'Right click grids to Export to Excel'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 8
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
    end
    object GroupBox1: TGroupBox
      Left = 9
      Top = 1
      Width = 352
      Height = 39
      Align = alLeft
      Caption = 'Date Range'
      TabOrder = 1
      object Label1: TLabel
        Left = 16
        Top = 16
        Width = 28
        Height = 13
        Caption = 'From:'
      end
      object Label2: TLabel
        Left = 192
        Top = 16
        Width = 16
        Height = 13
        Caption = 'To:'
      end
      object deFrom: TcxDateEdit
        Left = 50
        Top = 13
        Properties.SaveTime = False
        Properties.ShowTime = False
        Properties.OnChange = deFromPropertiesChange
        TabOrder = 0
        Width = 121
      end
      object deTo: TcxDateEdit
        Left = 214
        Top = 13
        EditValue = 73050d
        Properties.SaveTime = False
        Properties.ShowTime = False
        Properties.OnChange = deToPropertiesChange
        TabOrder = 1
        Width = 121
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 1099
    Height = 751
    Align = alClient
    ParentBackground = False
    TabOrder = 1
    object Splitter2: TSplitter
      Left = 1
      Top = 437
      Width = 1101
      Height = 3
      Cursor = crVSplit
      Align = alBottom
      ExplicitTop = 1
      ExplicitWidth = 597
    end
    object pnlAppDetail: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1101
      Height = 436
      Align = alClient
      Buttons = []
      Caption = 'Task Details'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = False
      Resizable = False
      TabOrder = 0
      ExplicitWidth = 1097
      ExplicitHeight = 435
      object grdTaskDetail: TcxGrid
        Left = 1
        Top = 26
        Width = 1093
        Height = 403
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 1089
        ExplicitHeight = 402
        object tvTaskDetail: TcxGridDBTableView
          PopupMenu = pmExportAppDetail
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsAppDetail
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsSelection.CellMultiSelect = True
          OptionsSelection.InvertSelect = False
          OptionsView.CellAutoHeight = True
          OptionsView.ColumnAutoWidth = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          Styles.ContentOdd = dmProgrammingTasks.styOdd
          Styles.Header = dmProgrammingTasks.styBold
          object tvTaskDetailProject: TcxGridDBColumn
            DataBinding.FieldName = 'Project'
            DataBinding.IsNullValueType = True
            Visible = False
            Width = 118
          end
          object tvTaskDetailDescription: TcxGridDBColumn
            Caption = 'Task'
            DataBinding.FieldName = 'Description'
            DataBinding.IsNullValueType = True
            Width = 359
          end
          object tvTaskDetailexeName: TcxGridDBColumn
            Caption = 'exe Name'
            DataBinding.FieldName = 'exeName'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 131
          end
          object tvTaskDetailAppName: TcxGridDBColumn
            Caption = 'App Name'
            DataBinding.FieldName = 'AppName'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 149
          end
          object tvTaskDetailReleases: TcxGridDBColumn
            DataBinding.FieldName = 'Releases'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 111
          end
          object tvTaskDetailReleaseDate: TcxGridDBColumn
            Caption = 'Release Date'
            DataBinding.FieldName = 'ReleaseDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 74
          end
          object tvTaskDetailStatus: TcxGridDBColumn
            DataBinding.FieldName = 'Status'
            DataBinding.IsNullValueType = True
            Width = 79
          end
        end
        object lvTaskDetail: TcxGridLevel
          GridView = tvTaskDetail
        end
      end
    end
    object pnlSummary: TPanel
      Left = 1
      Top = 440
      Width = 1101
      Height = 311
      Align = alBottom
      TabOrder = 1
      ExplicitTop = 439
      ExplicitWidth = 1097
      object Splitter1: TSplitter
        Left = 497
        Top = 1
        Height = 309
        ExplicitLeft = 560
        ExplicitTop = 64
        ExplicitHeight = 100
      end
      object pnlAppSummary: TJvCaptionPanel
        Left = 1
        Top = 1
        Width = 496
        Height = 309
        Align = alLeft
        Buttons = []
        Caption = 'Application Summary'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = False
        Resizable = False
        TabOrder = 0
        object grdAppSummary: TcxGrid
          Left = 1
          Top = 26
          Width = 488
          Height = 276
          Align = alClient
          PopupMenu = pmExportAppSummary
          TabOrder = 0
          object tvAppSummary: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dsAppSummary
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                FieldName = 'exeName'
                Column = tvAppSummaryexeName
              end
              item
                Format = ',0'
                Kind = skSum
                FieldName = 'TotalReleases'
                Column = tvAppSummaryTotalReleases
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.CellHints = True
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.MultiSelect = True
            OptionsSelection.CellMultiSelect = True
            OptionsSelection.InvertSelect = False
            OptionsView.ColumnAutoWidth = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            Styles.ContentOdd = dmProgrammingTasks.styOdd
            Styles.Header = dmProgrammingTasks.styBold
            object tvAppSummaryexeName: TcxGridDBColumn
              DataBinding.FieldName = 'exeName'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 148
            end
            object tvAppSummaryAppName: TcxGridDBColumn
              Caption = 'Application'
              DataBinding.FieldName = 'AppName'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 180
            end
            object tvAppSummaryTotalReleases: TcxGridDBColumn
              Caption = 'Total Releases'
              DataBinding.FieldName = 'TotalReleases'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 146
            end
          end
          object lvAppSummary: TcxGridLevel
            GridView = tvAppSummary
          end
        end
      end
      object pnlHelpdesk: TJvCaptionPanel
        Left = 500
        Top = 1
        Width = 600
        Height = 309
        Align = alClient
        Buttons = []
        Caption = 'Task Summary'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = False
        Resizable = False
        TabOrder = 1
        ExplicitWidth = 596
        object grdTasks: TcxGrid
          Left = 1
          Top = 26
          Width = 592
          Height = 276
          Align = alClient
          PopupMenu = pmExportHelpdeskSummary
          TabOrder = 0
          ExplicitWidth = 588
          object tvTasks: TcxGridDBTableView
            PopupMenu = pmExportHelpdeskSummary
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCellDblClick = tvTasksCellDblClick
            DataController.DataSource = dsHelpDesk
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.CellHints = True
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.MultiSelect = True
            OptionsSelection.CellMultiSelect = True
            OptionsSelection.InvertSelect = False
            OptionsView.ColumnAutoWidth = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            Styles.ContentOdd = dmProgrammingTasks.styOdd
            Styles.Header = dmProgrammingTasks.styBold
            object tvTasksKPIType: TcxGridDBColumn
              Caption = 'Tasks'
              DataBinding.FieldName = 'KPIType'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvTasksRequests: TcxGridDBColumn
              DataBinding.FieldName = 'Requests'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvTasksCompleted: TcxGridDBColumn
              DataBinding.FieldName = 'Completed'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvTasksInProcess: TcxGridDBColumn
              DataBinding.FieldName = 'InProcess'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvTasksOnHold: TcxGridDBColumn
              DataBinding.FieldName = 'OnHold'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvTasksNotStarted: TcxGridDBColumn
              Caption = 'Not Started'
              DataBinding.FieldName = 'NotStarted'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvTasksCancelled: TcxGridDBColumn
              DataBinding.FieldName = 'Cancelled'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
          end
          object lvTasks: TcxGridLevel
            GridView = tvTasks
          end
        end
      end
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 306
    Top = 162
  end
  object pmExportAppDetail: TPopupMenu
    Left = 120
    Top = 216
    object ExporttoExcel1: TMenuItem
      Caption = 'Export to Excel'
      OnClick = ExporttoExcel1Click
    end
  end
  object pmExportAppSummary: TPopupMenu
    Left = 120
    Top = 642
    object ExporttoExcel2: TMenuItem
      Caption = 'Export to Excel'
      OnClick = ExporttoExcel2Click
    end
  end
  object pmExportHelpdeskSummary: TPopupMenu
    Left = 608
    Top = 634
    object ExporttoExcel3: TMenuItem
      Caption = 'Export to Excel'
      OnClick = ExporttoExcel3Click
    end
  end
  object qryHelpdesk: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE'#9'DATETIME = :StartDate'
      'DECLARE @ENDDATE'#9'DATETIME = :EndDate'
      ''
      'SELECT '
      #9#39'HelpDesk Tasks'#39' AS KPIType'
      #9',COUNT(TaskID) AS Requests'
      
        #9',COUNT(CASE WHEN S.Description = '#39'Complete'#39' THEN TaskID END) AS' +
        ' Completed '
      
        #9',COUNT(CASE WHEN S.Description = '#39'In Process'#39' THEN TaskID END) ' +
        'AS InProcess '
      
        #9',COUNT(CASE WHEN S.Description = '#39'On Hold'#39' THEN TaskID END) AS ' +
        'OnHold '
      
        #9',COUNT(CASE WHEN S.Description = '#39'Not Started'#39' THEN TaskID END)' +
        ' AS NotStarted '
      
        #9',COUNT(CASE WHEN S.Description = '#39'Cancelled'#39' THEN TaskID END) A' +
        'S Cancelled '
      ''
      'FROM Task T'
      #9'INNER JOIN Status S ON S.StatusID = T.StatusID'
      
        'WHERE ProjectID = 1 AND (RequestDate BETWEEN @STARTDATE AND @END' +
        'DATE)'
      'UNION ALL'
      'SELECT '
      #9#39'Project Tasks'#39' AS KPIType'
      #9',COUNT(TaskID) AS Requests'
      
        #9',COUNT(CASE WHEN S.Description = '#39'Complete'#39' THEN TaskID END) AS' +
        ' Completed '
      
        #9',COUNT(CASE WHEN S.Description = '#39'In Process'#39' THEN TaskID END) ' +
        'AS InProcess '
      
        #9',COUNT(CASE WHEN S.Description = '#39'On Hold'#39' THEN TaskID END) AS ' +
        'OnHold '
      
        #9',COUNT(CASE WHEN S.Description = '#39'Not Started'#39' THEN TaskID END)' +
        ' AS NotStarted '
      
        #9',COUNT(CASE WHEN S.Description = '#39'Cancelled'#39' THEN TaskID END) A' +
        'S Cancelled '
      'FROM Task T'
      #9'INNER JOIN Status S ON S.StatusID = T.StatusID'
      
        'WHERE ProjectID <> 1 AND (RequestDate BETWEEN @STARTDATE AND @EN' +
        'DDATE)'
      '')
    Left = 561
    Top = 570
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 43466d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 43525d
      end>
  end
  object dsHelpDesk: TDataSource
    DataSet = qryHelpdesk
    Left = 641
    Top = 570
  end
  object qryAppSummary: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE'#9'DATETIME = :StartDate'
      'DECLARE @ENDDATE'#9'DATETIME = :EndDate'
      ''
      'SELECT'
      #9' AR.exeName '
      #9',AR.AppName'
      #9',COUNT(T.RequestDate) AS TotalReleases'
      'FROM Task T'
      
        #9'INNER JOIN (SELECT DISTINCT TaskID, exeName ,AppName FROM AppRe' +
        'lease) AR ON AR.TaskID = T.TaskID'
      'WHERE T.RequestDate BETWEEN @STARTDATE AND @ENDDATE '
      #9'OR T.RequestDate IS NULL'
      'GROUP BY AR.exeName , AR.AppName'
      'ORDER BY AR.AppName')
    Left = 66
    Top = 583
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 43466d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 43525d
      end>
  end
  object dsAppSummary: TDataSource
    DataSet = qryAppSummary
    Left = 162
    Top = 583
  end
  object qryAppDetail: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE'#9'DATETIME = :StartDate'
      'DECLARE @ENDDATE'#9'DATETIME = :EndDate'
      ''
      'SELECT'
      #9' T.Description'
      #9',AR.exeName'
      #9',AR.AppName'
      
        #9',LEFT((SELECT ISNULL(ReleaseVersion,'#39#39')+'#39' / '#39' FROM AppRelease T' +
        'C WHERE TC.TaskID = T.TaskID  GROUP BY ISNULL(ReleaseVersion,'#39#39')' +
        ' FOR XML PATH('#39#39')),'
      
        #9#9'LEN((SELECT ISNULL(ReleaseVersion,'#39#39')+'#39' / '#39' FROM AppRelease TC' +
        ' WHERE TC.TaskID = T.TaskID  GROUP BY ISNULL(ReleaseVersion,'#39#39') ' +
        'FOR XML PATH('#39#39'))) - 2)  AS Releases'
      #9',MAX(AR.ReleaseDate) AS ReleaseDate'
      #9',S.Description AS Status'
      #9',P.Description AS Project'
      'FROM Task T'
      
        #9'LEFT OUTER JOIN (SELECT * FROM AppRelease) AR ON AR.TaskID = T.' +
        'TaskID '
      #9'INNER JOIN Status S ON S.StatusID = T.StatusID'
      #9'INNER JOIN Project P ON P.ProjectID = T.ProjectID'
      'WHERE T.RequestDate BETWEEN @STARTDATE AND @ENDDATE '
      'GROUP BY '#9' '
      #9' T.Description'
      #9',T.TaskID'
      #9',AR.exeName'
      #9',AR.AppName'
      #9',S.Description'
      #9',P.Description'
      'ORDER BY AR.AppName, MAX(AR.ReleaseDate)')
    Left = 82
    Top = 151
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 43466d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 43525d
      end>
  end
  object dsAppDetail: TDataSource
    DataSet = qryAppDetail
    Left = 162
    Top = 151
  end
end
