object frmtagTimeTracking: TfrmtagTimeTracking
  Left = 0
  Top = 0
  Caption = 'tag Time Tracking'
  ClientHeight = 712
  ClientWidth = 1657
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1657
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      1657
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 180
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmtagTimeTracking.ButtonImageList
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
      object btnGridRefresh: TPCTRefreshButton
        Left = 94
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        OnClick = btnGridRefreshClick
        GridLink = grdTime
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 4
        Style = tbsSeparator
      end
      object btnGridReset: TPCTResetGrid
        Left = 141
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnGridReset'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        Visible = False
        GridLink = grdOpen
      end
    end
    object btnShow: TcxButton
      Left = 1609
      Top = 10
      Width = 43
      Height = 25
      Anchors = [akTop, akRight]
      Caption = '>'
      TabOrder = 1
      OnClick = btnShowClick
    end
    object btnShowPlanner: TButton
      Left = 672
      Top = 10
      Width = 75
      Height = 25
      Caption = 'Planner'
      TabOrder = 2
      OnClick = btnShowPlannerClick
    end
  end
  object pnltagTracker: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1657
    Height = 671
    Align = alClient
    Buttons = []
    Caption = 'tag Tracker'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Splitter1: TSplitter
      Left = 936
      Top = 24
      Height = 640
      Align = alRight
      ExplicitLeft = 784
      ExplicitTop = 192
      ExplicitHeight = 100
    end
    object grdOpen: TcxGrid
      Left = 1
      Top = 24
      Width = 935
      Height = 640
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 3
      object tvOpen: TcxGridDBTableView
        OnEditing = tvOpenEditing
        DataController.DataSource = dsOpenList
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvOpenAppName
          end
          item
            Format = ',0.00'
            Kind = skSum
          end>
        DateTimeHandling.IgnoreTimeForFiltering = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.InvertSelect = False
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.StyleSheet = GridTableViewStyleSheetDevExpress
        object tvOpenID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvOpenAppID: TcxGridDBColumn
          DataBinding.FieldName = 'AppID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvOpenAppName: TcxGridDBColumn
          Caption = 'App Name'
          DataBinding.FieldName = 'AppName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 185
        end
        object tvOpenStatus: TcxGridDBColumn
          DataBinding.FieldName = 'Status'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 140
        end
        object tvOpenPriority: TcxGridDBColumn
          DataBinding.FieldName = 'Priority'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvOpenStart: TcxGridDBColumn
          Caption = 'Start'
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Start'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvOpenStartPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
        end
        object tvOpenStop: TcxGridDBColumn
          Caption = 'Stop'
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Stop'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvOpenStopPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
        end
        object tvOpenStartTime: TcxGridDBColumn
          Caption = 'Start Time'
          DataBinding.FieldName = 'StartTime'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Kind = ckDateTime
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvOpenStopTime: TcxGridDBColumn
          DataBinding.FieldName = 'StopTime'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Kind = ckDateTime
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvOpenIT: TcxGridDBColumn
          Caption = 'User'
          DataBinding.FieldName = 'IT'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvOpen: TcxGridLevel
        GridView = tvOpen
      end
    end
    object pnlRight: TPanel
      Left = 939
      Top = 24
      Width = 711
      Height = 640
      Align = alRight
      TabOrder = 1
      object cxPageControl1: TcxPageControl
        Left = 1
        Top = 42
        Width = 709
        Height = 597
        Align = alClient
        TabOrder = 0
        Properties.ActivePage = tsDetails
        Properties.CustomButtons.Buttons = <>
        ClientRectBottom = 593
        ClientRectLeft = 4
        ClientRectRight = 705
        ClientRectTop = 26
        object tsDetails: TcxTabSheet
          Caption = 'Details'
          ImageIndex = 0
          object grdTime: TcxGrid
            Left = 0
            Top = 0
            Width = 701
            Height = 567
            Align = alClient
            TabOrder = 0
            object tvTime: TcxGridDBTableView
              OnEditing = tvTimeEditing
              DataController.DataSource = dsTime
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.KeyFieldNames = 'ID'
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
              DataController.Summary.DefaultGroupSummaryItems = <
                item
                  Format = ',0.0'
                  Kind = skSum
                  Position = spFooter
                  Column = tvTimeMinutesWorked
                end
                item
                  Format = ',0.0'
                  Kind = skSum
                  Position = spFooter
                  Column = tvTimeHoursWorked
                end
                item
                  Format = ',0'
                  Kind = skCount
                  Position = spFooter
                  Column = tvTimetagMainID
                end>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0.0'
                  Kind = skSum
                  Column = tvTimeMinutesWorked
                end
                item
                  Format = ',0.0'
                  Kind = skSum
                  Column = tvTimeHoursWorked
                end
                item
                  Format = ',0'
                  Kind = skCount
                  Column = tvTimetagMainID
                end>
              DateTimeHandling.IgnoreTimeForFiltering = True
              DateTimeHandling.Grouping = dtgByDate
              OptionsBehavior.CellHints = True
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsView.ShowEditButtons = gsebForFocusedRecord
              OptionsView.CellAutoHeight = True
              OptionsView.Footer = True
              OptionsView.GroupFooters = gfAlwaysVisible
              OptionsView.GroupSummaryLayout = gslAlignWithColumns
              OptionsView.HeaderAutoHeight = True
              Styles.StyleSheet = GridTableViewStyleSheetDevExpress
              object tvTimeID: TcxGridDBColumn
                DataBinding.FieldName = 'ID'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                Visible = False
                Width = 55
              end
              object tvTimetagMainID: TcxGridDBColumn
                Caption = 'App Name'
                DataBinding.FieldName = 'tagMainID'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DropDownListStyle = lsFixedList
                Properties.KeyFieldNames = 'ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'AppName'
                  end>
                Properties.ListOptions.GridLines = glNone
                Properties.ListOptions.ShowHeader = False
                Properties.ListSource = dstagMain
                Properties.OnChange = tvTimetagMainIDPropertiesChange
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 187
              end
              object tvTimeTaskDate: TcxGridDBColumn
                Caption = 'Task Date'
                DataBinding.FieldName = 'TaskDate'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                DateTimeGrouping = dtgByDateAndTime
                HeaderAlignmentHorz = taCenter
                Width = 70
              end
              object tvTimeUserID: TcxGridDBColumn
                Caption = 'User ID'
                DataBinding.FieldName = 'UserID'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Visible = False
                HeaderAlignmentHorz = taCenter
                Width = 90
              end
              object tvTimeStart: TcxGridDBColumn
                Caption = 'Start Time'
                DataBinding.FieldName = 'StartTime'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.AssignedValues.DisplayFormat = True
                Properties.DateButtons = [btnClear, btnNow, btnToday]
                Properties.Kind = ckDateTime
                HeaderAlignmentHorz = taCenter
                Width = 150
              end
              object tvTimeEnd: TcxGridDBColumn
                Caption = 'End Time'
                DataBinding.FieldName = 'EndTime'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnNow, btnToday]
                Properties.Kind = ckDateTime
                HeaderAlignmentHorz = taCenter
                SortIndex = 0
                SortOrder = soDescending
                Width = 150
              end
              object tvTimeMinutesWorked: TcxGridDBColumn
                Caption = 'Mins Worked'
                DataBinding.FieldName = 'CalcMinutesWorked'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 60
              end
              object tvTimeHoursWorked: TcxGridDBColumn
                Caption = 'Hours Worked'
                DataBinding.FieldName = 'CalcHoursWorked'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = ',0.00;(,0.00)'
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 60
              end
            end
            object lvTime: TcxGridLevel
              GridView = tvTime
            end
          end
        end
      end
      object Panel1: TPanel
        Left = 1
        Top = 1
        Width = 709
        Height = 41
        Align = alTop
        TabOrder = 1
        object cxLabel1: TcxLabel
          Left = 20
          Top = 12
          Caption = 'Date Range:'
          TabOrder = 0
        end
        object dtStartDate: TcxDateEdit
          Left = 93
          Top = 10
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          TabOrder = 1
          Width = 95
        end
        object dtEndDate: TcxDateEdit
          Left = 194
          Top = 10
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          TabOrder = 2
          Width = 95
        end
        object btnGetTime: TcxButton
          Left = 312
          Top = 10
          Width = 117
          Height = 25
          Caption = 'Get Time Records'
          TabOrder = 3
          OnClick = btnGetTimeClick
        end
      end
    end
  end
  object alDB: TActionList
    Images = dmtagTimeTracking.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 264
    Top = 168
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
    end
  end
  object datTime: TFDQuery
    OnNewRecord = datTimeNewRecord
    Connection = dmtagTimeTracking.conITAssetsV2
    UpdateOptions.AssignedValues = [uvUpdateMode]
    UpdateOptions.UpdateTableName = 'ITAssetsV2.dbo.tagTime'
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'SELECT T.*'
      #9',A.AppName'
      'FROM tagTime T'
      #9'LEFT OUTER JOIN tagMain M ON M.ID = T.tagMainID'
      #9'LEFT OUTER JOIN tagApp A ON A.ID = M.AppID'
      'WHERE UserID = :UserID'
      #9'AND CAST(T.StartTime AS DATE) >= CAST(@STARTDATE AS DATE)'
      #9'AND CAST(T.EndTime AS DATE) <= CAST(@ENDDATE AS DATE)'
      '')
    Left = 992
    Top = 296
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45963d
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = 'DavidT'
      end>
  end
  object dsTime: TDataSource
    DataSet = datTime
    Left = 1024
    Top = 296
  end
  object qrytagMain: TFDQuery
    Connection = dmtagTimeTracking.conITAssetsV2
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT M.ID'
      #9',A.AppName'
      'FROM tagMain M'
      #9'INNER JOIN tagApp A ON A.ID = M.AppID'
      'ORDER BY M.ID DESC')
    Left = 64
    Top = 137
  end
  object dstagMain: TDataSource
    DataSet = qrytagMain
    Left = 96
    Top = 137
  end
  object datOpenList: TFDQuery
    CachedUpdates = True
    Connection = dmtagTimeTracking.conITAssetsV2
    SQL.Strings = (
      'SELECT dbo.tagMain.ID'
      #9',dbo.tagMain.AppID'
      #9',dbo.tagApp.AppName'
      #9',dbo.tagStatus.Description AS Status'
      #9',dbo.tagPriority.Description AS Priority'
      #9',dbo.tagMain.IT'
      'FROM dbo.tagMain'
      #9'LEFT OUTER JOIN dbo.tagApp ON dbo.tagMain.AppID = dbo.tagApp.ID'
      
        #9'LEFT OUTER JOIN dbo.tagStatus ON dbo.tagMain.StatusID = dbo.tag' +
        'Status.ID'
      
        #9'LEFT OUTER JOIN dbo.tagPriority ON dbo.tagMain.PriorityID = dbo' +
        '.tagPriority.ID'
      '')
    Left = 64
    Top = 193
    object datOpenListID: TFDAutoIncField
      FieldName = 'ID'
    end
    object datOpenListAppID: TIntegerField
      FieldName = 'AppID'
    end
    object datOpenListAppName: TStringField
      FieldName = 'AppName'
      Size = 150
    end
    object datOpenListStatus: TStringField
      FieldName = 'Status'
      Size = 100
    end
    object datOpenListPriority: TStringField
      FieldName = 'Priority'
      Size = 100
    end
    object datOpenListStartTime: TDateTimeField
      FieldKind = fkInternalCalc
      FieldName = 'StartTime'
    end
    object datOpenListStopTime: TDateTimeField
      FieldKind = fkInternalCalc
      FieldName = 'StopTime'
    end
    object datOpenListIT: TStringField
      FieldName = 'IT'
      Origin = 'IT'
      Size = 50
    end
  end
  object dsOpenList: TDataSource
    DataSet = datOpenList
    Left = 96
    Top = 193
  end
  object updOpenTime: TFDCommand
    Connection = dmtagTimeTracking.conITAssetsV2
    CommandText.Strings = (
      'DECLARE @MAINID INT = :MainID'
      'DECLARE @STARTTIME DATETIME = :StartTime'
      'DECLARE @ENDTIME DATETIME = :EndTime'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'DECLARE @MINUTES INT'
      ''
      'SET @MINUTES = DATEDIFF(MINUTE,@STARTTIME, @ENDTIME)'
      ''
      'INSERT INTO tagTime '
      #9'(tagMainID,TaskDate,MinutesWorked,UserID,StartTime,EndTime) '
      
        #9#9'VALUES (@MAINID,@STARTTIME,@MINUTES,@USERID,@STARTTIME,@ENDTIM' +
        'E)')
    ParamData = <
      item
        Name = 'MAINID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STARTTIME'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDTIME'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 85
    Top = 251
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 224
    Top = 305
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 15451300
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 16247513
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 16247513
      TextColor = clBlack
    end
    object cxStyle4: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 16247513
      TextColor = clBlack
    end
    object cxStyle5: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 14811135
      TextColor = clBlack
    end
    object cxStyle6: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 14811135
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clNavy
    end
    object cxStyle7: TcxStyle
      AssignedValues = [svColor]
      Color = 14872561
    end
    object cxStyle8: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 4707838
      TextColor = clBlack
    end
    object cxStyle9: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 12937777
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clWhite
    end
    object cxStyle10: TcxStyle
      AssignedValues = [svColor]
      Color = 15451300
    end
    object cxStyle11: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 4707838
      TextColor = clBlack
    end
    object cxStyle12: TcxStyle
      AssignedValues = [svColor]
      Color = 15451300
    end
    object cxStyle13: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 14811135
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clNavy
    end
    object cxStyle14: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 12937777
      TextColor = clWhite
    end
    object GridTableViewStyleSheetDevExpress: TcxGridTableViewStyleSheet
      Caption = 'DevExpress'
      Styles.Background = cxStyle1
      Styles.Content = cxStyle2
      Styles.ContentEven = cxStyle3
      Styles.ContentOdd = cxStyle4
      Styles.FilterBox = cxStyle5
      Styles.IncSearch = cxStyle11
      Styles.Footer = cxStyle6
      Styles.Group = cxStyle7
      Styles.GroupByBox = cxStyle8
      Styles.Header = cxStyle9
      Styles.Inactive = cxStyle10
      Styles.Indicator = cxStyle12
      Styles.Preview = cxStyle13
      Styles.Selection = cxStyle14
      BuiltIn = True
    end
  end
end
