object frmAppReleaseView: TfrmAppReleaseView
  Left = 0
  Top = 0
  Caption = 'Releases'
  ClientHeight = 515
  ClientWidth = 1408
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1408
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1404
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 128
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProgrammingTasks.cxImageList32
      TabOrder = 0
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 1408
    Height = 474
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 1404
    ExplicitHeight = 473
    object grdReleases: TcxGrid
      Left = 1
      Top = 1
      Width = 1406
      Height = 472
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1402
      ExplicitHeight = 471
      object tvReleases: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsReleases
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProgrammingTasks.styOdd
        Styles.Header = dmProgrammingTasks.styBold
        object tvReleasesAppReleaseID: TcxGridDBColumn
          Caption = 'App Release ID'
          DataBinding.FieldName = 'AppReleaseID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupSummaryAlignment = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvReleasesTaskID: TcxGridDBColumn
          Caption = 'Task ID'
          DataBinding.FieldName = 'TaskID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupSummaryAlignment = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvReleasesexeName: TcxGridDBColumn
          Caption = 'exe Name'
          DataBinding.FieldName = 'exeName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 150
        end
        object tvReleasesAppName: TcxGridDBColumn
          Caption = 'App Name'
          DataBinding.FieldName = 'AppName'
          DataBinding.IsNullValueType = True
          Width = 250
        end
        object tvReleasesReleaseDate: TcxGridDBColumn
          Caption = 'Release Date'
          DataBinding.FieldName = 'ReleaseDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvReleasesReleaseVersion: TcxGridDBColumn
          Caption = 'Release Version'
          DataBinding.FieldName = 'ReleaseVersion'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soDescending
          Width = 75
        end
        object tvReleasesReleaseBy: TcxGridDBColumn
          Caption = 'Release By'
          DataBinding.FieldName = 'ReleaseBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvReleasesProjectID: TcxGridDBColumn
          Caption = 'Project ID'
          DataBinding.FieldName = 'ProjectID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupSummaryAlignment = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvReleasesStatusID: TcxGridDBColumn
          Caption = 'Status ID'
          DataBinding.FieldName = 'StatusID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupSummaryAlignment = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvReleasesTask: TcxGridDBColumn
          DataBinding.FieldName = 'Task'
          DataBinding.IsNullValueType = True
          Width = 250
        end
        object tvReleasesStartDateTime: TcxGridDBColumn
          Caption = 'Start Date'
          DataBinding.FieldName = 'StartDateTime'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvReleasesClosedDateTime: TcxGridDBColumn
          Caption = 'Closed Date'
          DataBinding.FieldName = 'ClosedDateTime'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvReleasesTaskRequestDate: TcxGridDBColumn
          Caption = 'Task Request Date'
          DataBinding.FieldName = 'TaskRequestDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvReleasesTaskRequestBy: TcxGridDBColumn
          Caption = 'Task Request By'
          DataBinding.FieldName = 'TaskRequestBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvReleasesRequestByName: TcxGridDBColumn
          Caption = 'Request By'
          DataBinding.FieldName = 'RequestByName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvReleasesTaskAssignedDate: TcxGridDBColumn
          Caption = 'Task Assigned Date'
          DataBinding.FieldName = 'TaskAssignedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvReleasesTaskAssignedTo: TcxGridDBColumn
          Caption = 'Task Assigned To'
          DataBinding.FieldName = 'TaskAssignedTo'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvReleasesAssignedToName: TcxGridDBColumn
          Caption = 'Assigned To'
          DataBinding.FieldName = 'AssignedToName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvReleasesProject: TcxGridDBColumn
          DataBinding.FieldName = 'Project'
          DataBinding.IsNullValueType = True
          Visible = False
          Width = 100
        end
        object tvReleasesProjectRequestDate: TcxGridDBColumn
          Caption = 'Project Request Date'
          DataBinding.FieldName = 'ProjectRequestDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvReleasesProjectRequestBy: TcxGridDBColumn
          Caption = 'Project Request By'
          DataBinding.FieldName = 'ProjectRequestBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvReleasesTaskStatus: TcxGridDBColumn
          Caption = 'Task Status'
          DataBinding.FieldName = 'TaskStatus'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
      end
      object lvReleases: TcxGridLevel
        GridView = tvReleases
      end
    end
  end
  object qryReleases: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' R.AppReleaseID'
      #9',R.TaskID'
      #9',R.exeName'
      #9',R.AppName'
      #9',R.ReleaseDate'
      #9',R.ReleaseVersion'
      #9',R.ReleaseBy'
      ''
      #9',T.ProjectID'
      #9',T.StatusID'
      #9',T.Description AS Task'
      #9',T.StartDateTime'
      #9',T.ClosedDateTime'
      #9',T.RequestDate AS TaskRequestDate'
      #9',T.RequestBy AS TaskRequestBy'
      #9',T.AssignedDate AS TaskAssignedDate'
      #9',T.AssignedTo AS TaskAssignedTo'
      ''
      #9',P.Description AS Project'
      #9',P.RequestDate AS ProjectRequestDate'
      #9',P.RequestBy AS ProjectRequestBy'
      ''
      #9',S.Description AS TaskStatus'
      #9',TR.FullName AS RequestByName'
      #9',TA.FullName AS AssignedToName'
      'FROM AppRelease R'
      #9'INNER JOIN Task T ON T.TaskID = R.TaskID'
      #9'INNER JOIN Project P ON P.ProjectID = T.ProjectID'
      #9'INNER JOIN TaskStatus S ON S.StatusID = T.StatusID'
      
        #9'LEFT OUTER JOIN gasBinder.dbo.Users TR ON TR.UserID = T.Request' +
        'By '
      
        #9'LEFT OUTER JOIN gasBinder.dbo.Users TA ON TA.UserID = T.Assigne' +
        'dTo'
      '')
    Left = 160
    Top = 232
  end
  object dsReleases: TDataSource
    DataSet = qryReleases
    Left = 248
    Top = 232
  end
end
