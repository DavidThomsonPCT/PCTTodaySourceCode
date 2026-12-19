object frmAppRelease: TfrmAppRelease
  Left = 0
  Top = 0
  Caption = 'Release'
  ClientHeight = 639
  ClientWidth = 620
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 13
  object pnlMain: TPanel
    Left = 0
    Top = 25
    Width = 620
    Height = 614
    Align = alClient
    TabOrder = 0
    ExplicitLeft = -8
    ExplicitTop = 137
    ExplicitHeight = 784
    object gbRelease: TGroupBox
      Left = 1
      Top = 95
      Width = 618
      Height = 518
      Align = alClient
      Caption = 'Release'
      TabOrder = 1
      ExplicitWidth = 614
      ExplicitHeight = 514
      object Label4: TLabel
        Left = 15
        Top = 18
        Width = 27
        Height = 13
        Caption = 'Date:'
        FocusControl = cxDBDateEdit1
      end
      object Label5: TLabel
        Left = 213
        Top = 18
        Width = 39
        Height = 13
        Caption = 'Version:'
        FocusControl = cxDBTextEdit2
      end
      object Label6: TLabel
        Left = 446
        Top = 18
        Width = 16
        Height = 13
        Caption = 'By:'
      end
      object cxDBDateEdit1: TcxDBDateEdit
        Left = 48
        Top = 15
        DataBinding.DataField = 'ReleaseDate'
        DataBinding.DataSource = dsAppRelease
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 0
        Width = 100
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 258
        Top = 15
        DataBinding.DataField = 'ReleaseVersion'
        DataBinding.DataSource = dsAppRelease
        TabOrder = 1
        Width = 121
      end
      object cxDBLookupComboBox1: TcxDBLookupComboBox
        Left = 468
        Top = 15
        DataBinding.DataField = 'ReleaseBy'
        DataBinding.DataSource = dsAppRelease
        Properties.KeyFieldNames = 'UserID'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsUser
        TabOrder = 2
        Width = 145
      end
      object btnCreateReleaseTxt: TButton
        Left = 368
        Top = 60
        Width = 110
        Height = 25
        Caption = 'Create Release Txt'
        TabOrder = 3
        Visible = False
        OnClick = btnCreateReleaseTxtClick
      end
      object btnSaveReleaseTxt: TButton
        Left = 499
        Top = 60
        Width = 110
        Height = 25
        Caption = 'Save Release Txt'
        TabOrder = 4
        Visible = False
        OnClick = btnSaveReleaseTxtClick
      end
      object cxPageControl1: TcxPageControl
        Left = 6
        Top = 84
        Width = 607
        Height = 423
        TabOrder = 5
        Properties.ActivePage = tsReleases
        Properties.CustomButtons.Buttons = <>
        OnChange = cxPageControl1Change
        ClientRectBottom = 419
        ClientRectLeft = 4
        ClientRectRight = 603
        ClientRectTop = 24
        object tsReleases: TcxTabSheet
          Caption = 'Releases'
          ImageIndex = 0
          ExplicitLeft = 0
          ExplicitWidth = 607
          ExplicitHeight = 399
          object grdReleases: TcxGrid
            Left = 0
            Top = 0
            Width = 599
            Height = 395
            Align = alClient
            TabOrder = 0
            ExplicitWidth = 607
            ExplicitHeight = 399
            object tvReleases: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = dsAppReleases
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.CellHints = True
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.Deleting = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsView.ColumnAutoWidth = True
              OptionsView.GroupByBox = False
              OptionsView.HeaderAutoHeight = True
              Styles.ContentOdd = dmProgrammingTasks.styOdd
              Styles.Header = dmProgrammingTasks.styBold
              object tvReleasesAppReleaseID: TcxGridDBColumn
                DataBinding.FieldName = 'AppReleaseID'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Visible = False
                HeaderAlignmentHorz = taCenter
              end
              object tvReleasesTaskID: TcxGridDBColumn
                DataBinding.FieldName = 'TaskID'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Visible = False
                HeaderAlignmentHorz = taCenter
              end
              object tvReleasesexeName: TcxGridDBColumn
                Caption = 'exe Name'
                DataBinding.FieldName = 'exeName'
                Width = 163
              end
              object tvReleasesAppName: TcxGridDBColumn
                Caption = 'App Name'
                DataBinding.FieldName = 'AppName'
                Width = 198
              end
              object tvReleasesReleaseDate: TcxGridDBColumn
                Caption = 'Release Date'
                DataBinding.FieldName = 'ReleaseDate'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.SaveTime = False
                Properties.ShowTime = False
                HeaderAlignmentHorz = taCenter
                Width = 80
              end
              object tvReleasesReleaseVersion: TcxGridDBColumn
                Caption = 'Release Version'
                DataBinding.FieldName = 'ReleaseVersion'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
              end
              object tvReleasesReleaseBy: TcxGridDBColumn
                Caption = 'Release By'
                DataBinding.FieldName = 'ReleaseBy'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Visible = False
                HeaderAlignmentHorz = taCenter
                Width = 100
              end
              object tvReleasesReleaseByName: TcxGridDBColumn
                Caption = 'Release By Name'
                DataBinding.FieldName = 'ReleaseByName'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 100
              end
            end
            object lvReleases: TcxGridLevel
              GridView = tvReleases
            end
          end
        end
        object tsReleaseTxt: TcxTabSheet
          Caption = 'Release Txt'
          ImageIndex = 1
          ExplicitLeft = 0
          ExplicitWidth = 607
          ExplicitHeight = 399
          object mNewTxt: TMemo
            Left = 0
            Top = 0
            Width = 599
            Height = 395
            Align = alClient
            TabOrder = 0
            ExplicitWidth = 607
            ExplicitHeight = 399
          end
        end
      end
    end
    object gbApplication: TGroupBox
      Left = 1
      Top = 42
      Width = 618
      Height = 53
      Align = alTop
      Caption = 'Application'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      ExplicitWidth = 614
      object Label1: TLabel
        Left = 20
        Top = 22
        Width = 22
        Height = 13
        Caption = 'exe:'
      end
      object Label3: TLabel
        Left = 221
        Top = 22
        Width = 31
        Height = 13
        Caption = 'Name:'
        FocusControl = cxDBTextEdit1
      end
      object clkExeName: TcxDBLookupComboBox
        Left = 48
        Top = 19
        DataBinding.DataField = 'exeName'
        DataBinding.DataSource = dsAppRelease
        PopupMenu = pmApplications
        Properties.DropDownListStyle = lsEditList
        Properties.KeyFieldNames = 'AppID'
        Properties.ListColumns = <
          item
            FieldName = 'AppID'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsExeName
        Properties.OnChange = clkExeNamePropertiesChange
        Properties.OnNewLookupDisplayText = clkExeNamePropertiesNewLookupDisplayText
        TabOrder = 0
        OnExit = clkExeNameExit
        Width = 145
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 258
        Top = 19
        DataBinding.DataField = 'AppName'
        DataBinding.DataSource = dsAppRelease
        TabOrder = 1
        Width = 355
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 618
      Height = 41
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 2
      ExplicitWidth = 614
      object Label2: TLabel
        Left = 12
        Top = 13
        Width = 26
        Height = 13
        Caption = 'Task:'
      end
      object clkTask: TcxDBLookupComboBox
        Left = 50
        Top = 10
        DataBinding.DataField = 'TaskID'
        DataBinding.DataSource = dsAppRelease
        Enabled = False
        PopupMenu = pmTask
        Properties.KeyFieldNames = 'TaskID'
        Properties.ListColumns = <
          item
            FieldName = 'Task'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsTask
        TabOrder = 0
        Width = 354
      end
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 620
    Height = 25
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
    ExplicitTop = 41
  end
  object cbProject: TCheckBox
    Left = 492
    Top = 5
    Width = 97
    Height = 17
    Hint = 'Update Entire Project'
    Caption = 'Project Release'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
  end
  object pmTask: TPopupMenu
    Left = 424
    Top = 49
    object Enable1: TMenuItem
      Caption = 'Enable'
      OnClick = Enable1Click
    end
  end
  object qryCurrentVersion: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT TOP 1 GA.CurrentVersion, A.Application'
      'FROM [IT Assets].dbo.Applications A '
      
        #9'LEFT OUTER JOIN gasBinder.dbo.gasApps GA ON A.Application_Name ' +
        '= GA.AppID'
      'WHERE A.Application_Name = :AppID'
      'ORDER BY CurrentVersion DESC')
    Left = 372
    Top = 276
    ParamData = <
      item
        Name = 'APPID'
        DataType = ftString
        ParamType = ptInput
        Value = 'gmHelpDesk.exe'
      end>
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Text Files|*.txt'
    Left = 376
    Top = 329
  end
  object datAppRelease: TFDQuery
    OnNewRecord = datAppReleaseNewRecord
    CachedUpdates = True
    Connection = dmProgrammingTasks.conITAssests
    SQL.Strings = (
      'SELECT * FROM AppRelease WHERE TaskID= :TaskID'
      'ORDER BY ReleaseVersion DESC')
    Left = 152
    Top = 232
    ParamData = <
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsAppRelease: TDataSource
    DataSet = datAppRelease
    Left = 248
    Top = 232
  end
  object qryExeName: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT AppID FROM gasBinder.dbo.gasApps ORDER BY AppID')
    Left = 152
    Top = 283
  end
  object dsExeName: TDataSource
    DataSet = qryExeName
    Left = 248
    Top = 283
  end
  object qryTask: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT TaskID, Description AS Task FROM Task')
    Left = 152
    Top = 335
  end
  object dsTask: TDataSource
    DataSet = qryTask
    Left = 248
    Top = 335
  end
  object qryUser: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT UserID, FullName FROM gasBinder.dbo.Users WHERE Status = ' +
        #39'ENABLED'#39' AND AllowHelpdesk = 1 ORDER BY FullName')
    Left = 152
    Top = 386
  end
  object dsUser: TDataSource
    DataSet = qryUser
    Left = 248
    Top = 386
  end
  object qryAppReleases: TFDQuery
    Connection = dmProgrammingTasks.conITAssests
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9' AR.AppReleaseID'
      #9',AR.TaskID'
      #9',AR.exeName'
      #9',AR.AppName'
      #9',AR.ReleaseDate'
      #9',AR.ReleaseVersion'
      #9',AR.ReleaseBy'
      #9',U.FullName AS ReleaseByName'
      'FROM AppRelease AR'
      
        #9'LEFT OUTER JOIN gasBinder.dbo.Users U ON U.UserID = AR.ReleaseB' +
        'y'
      'WHERE AR.TaskID = :TaskID'
      'ORDER BY AR.ReleaseVersion DESC')
    Left = 152
    Top = 438
    ParamData = <
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 20
      end>
  end
  object dsAppReleases: TDataSource
    DataSet = qryAppReleases
    Left = 248
    Top = 438
  end
  object cmdProjectRelease: TFDCommand
    Connection = dmProgrammingTasks.conITAssests
    CommandText.Strings = (
      'DECLARE @TASKID'#9#9'INT = :TaskID'
      'DECLARE @PROJECTID'#9'INT'
      ''
      'DECLARE '
      #9' @EXENAME'#9#9#9'VARCHAR(250)'
      #9',@APPNAME'#9#9#9'VARCHAR(250)'
      #9',@RELEASEDATE'#9#9'DATETIME'
      #9',@RELEASEVERSION'#9'VARCHAR(15)'
      #9',@RELEASEBY'#9#9#9'VARCHAR(50)'
      ''
      'SELECT @PROJECTID = T.ProjectID'
      'FROM Task T '
      'WHERE T.TaskID = @TASKID'
      ''
      'SELECT '
      #9' @EXENAME = exeName'
      #9',@APPNAME = AppName'
      #9',@RELEASEDATE = ReleaseDate'
      #9',@RELEASEVERSION = ReleaseVersion'
      #9',@RELEASEBY = ReleaseBy'
      'FROM AppRelease '
      'WHERE TaskID = @TASKID'
      ''
      'IF CURSOR_STATUS('#39'global'#39','#39'cursorTable'#39')>=-1'
      'BEGIN'
      #9'DEALLOCATE cursorTable'
      'END'
      #160
      'DECLARE @UPDTASKID INT'
      ''
      'DECLARE cursorTable CURSOR FOR'
      ''
      '  SELECT T.TaskID'
      '  FROM Task T'
      #9'INNER JOIN AppRelease AR ON AR.TaskID = T.TaskID'
      '  WHERE ProjectID = @PROJECTID'
      ''
      'OPEN cursorTable'
      #160
      '-- Perform the first fetch.'
      'FETCH NEXT FROM cursorTable INTO @UPDTASKID'
      #160
      
        '-- Check @@FETCH_STATUS to see if there are any more rows to fet' +
        'ch.'
      'WHILE @@FETCH_STATUS = 0'
      'BEGIN'
      '   -- This is executed as long as the previous fetch succeeds.'
      '   -- Do stuff'
      #9'UPDATE AppRelease '
      #9#9'SET exename =  @EXENAME, '
      #9#9#9'AppName = @APPNAME, '
      #9#9#9'ReleaseDate = @RELEASEDATE, '
      #9#9#9'ReleaseVersion = @RELEASEVERSION, '
      #9#9#9'ReleaseBy = @RELEASEBY '
      #9'WHERE TaskID = @UPDTASKID'
      #9'FETCH NEXT FROM cursorTable INTO @UPDTASKID'
      'END'
      #160
      'CLOSE cursorTable;'
      'DEALLOCATE cursorTable;'
      ''
      ''
      'IF CURSOR_STATUS('#39'global'#39','#39'cursorTable'#39')>=-1'
      'BEGIN'
      #9'DEALLOCATE cursorTable'
      'END'
      #160
      'DECLARE @INSTASKID INT'
      ''
      #160'DECLARE cursorTable CURSOR FOR'
      '  SELECT T.TaskID'
      '  FROM Task T'
      #9'LEFT OUTER JOIN AppRelease AR ON AR.TaskID = T.TaskID'
      '  WHERE ProjectID = @PROJECTID AND exeName IS NULL'
      ''
      'OPEN cursorTable'
      #160
      '-- Perform the first fetch.'
      'FETCH NEXT FROM cursorTable INTO @INSTASKID'
      #160
      
        '-- Check @@FETCH_STATUS to see if there are any more rows to fet' +
        'ch.'
      'WHILE @@FETCH_STATUS = 0'
      'BEGIN'
      '   -- This is executed as long as the previous fetch succeeds.'
      '   -- Do stuff'
      
        #9'INSERT INTO AppRelease VALUES (@INSTASKID, @EXENAME, @APPNAME, ' +
        '@RELEASEDATE, @RELEASEVERSION, @RELEASEBY)'
      #9'FETCH NEXT FROM cursorTable INTO @INSTASKID'
      'END'
      #160
      'CLOSE cursorTable;'
      'DEALLOCATE cursorTable;'
      '')
    ParamData = <
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 379
    Top = 388
  end
  object pmApplications: TPopupMenu
    Left = 89
    Top = 98
    object Application1: TMenuItem
      Caption = 'Applications'
      OnClick = Application1Click
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end>
      end
      item
      end
      item
        Items = <
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Caption = '-'
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Caption = '-'
          end
          item
            Action = acSave
            Caption = '&Save'
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
          end>
        ActionBar = ActionToolBar1
      end>
    OnUpdate = ActionManager1Update
    Left = 264
    Top = 80
    StyleName = 'Platform Default'
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 2
      OnExecute = acCancelExecute
    end
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      OnExecute = acSaveExecute
    end
    object acNew: TAction
      Caption = 'New'
      Hint = 'New'
      OnExecute = acNewExecute
    end
  end
end
