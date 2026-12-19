object frmProjectNoIssues: TfrmProjectNoIssues
  Left = 0
  Top = 0
  Caption = 'Project Site Issues Not Required'
  ClientHeight = 623
  ClientWidth = 756
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 756
    Height = 581
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Project No Site Issues Required'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdProjectNoIssues: TcxGrid
      Left = 1
      Top = 56
      Width = 748
      Height = 518
      Align = alClient
      TabOrder = 0
      object tvProjectNoIssues: TcxGridDBTableView
        OnEditing = tvProjectNoIssuesEditing
        DataController.DataSource = dsProjectNoIssues
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ProjectID;NoIssueID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectTimeline.styOddRow
        object tvProjectNoIssuesID: TcxGridDBColumn
          Caption = 'No Concern ID'
          DataBinding.FieldName = 'NoConcernID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProjectNoIssuesProjectID: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProjectNoIssuesSelected: TcxGridDBColumn
          DataBinding.FieldName = 'Selected'
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
        object tvProjectNoIssuesBuilder: TcxGridDBColumn
          DataBinding.FieldName = 'Builder'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 150
        end
        object tvProjectNoIssuesProjectName: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 1
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 150
        end
        object tvProjectNoIssuesProgramName: TcxGridDBColumn
          DataBinding.FieldName = 'ProgramName'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 100
        end
        object tvProjectNoIssuesDescription: TcxGridDBColumn
          Caption = 'No Site Issues Required'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 442
        end
        object tvProjectNoIssuesLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvProjectNoIssuesLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
      end
      object lvProjectNoIssues: TcxGridLevel
        GridView = tvProjectNoIssues
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 24
      Width = 748
      Height = 32
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object cxLabel1: TcxLabel
        Left = 41
        Top = 2
        Caption = 'Builder'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 82
      end
      object edtBuilder: TcxDBTextEdit
        Left = 88
        Top = 1
        DataBinding.DataField = 'Builder'
        DataBinding.DataSource = dsProjectNoIssues
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 250
      end
      object cxLabel2: TcxLabel
        Left = 357
        Top = 2
        Caption = 'Program Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 442
      end
      object edtProgramName: TcxDBTextEdit
        Left = 448
        Top = 1
        DataBinding.DataField = 'ProgramName'
        DataBinding.DataSource = dsProjectNoIssues
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 250
      end
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 756
    Height = 42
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
  end
  object datProjectNoIssues: TFDQuery
    AfterOpen = datProjectNoIssuesAfterOpen
    BeforePost = datProjectNoIssuesBeforePost
    CachedUpdates = True
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'SELECT NC.ID AS NoIssueID'
      #9',NC.Description'
      #9',@PROJECTID AS ProjectID'
      
        #9',CAST(CASE WHEN P.LoggedDate IS NOT NULL THEN 1 ELSE 0 END AS B' +
        'IT) AS Selected'
      #9',PP.ProjectName'
      #9',BP.Description AS ProgramName'
      #9',C.Name AS Builder'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      'FROM NoIssues NC'
      
        #9'LEFT OUTER JOIN ProjectNoIssueTypes P ON P.NoIssueID = NC.ID AN' +
        'D P.ProjectID = @PROJECTID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = @PROJECTID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = PP.BuilderID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.BuilderProgram BP ON BP.Buil' +
        'derID = PP.BuilderID')
    Left = 88
    Top = 200
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
    object datProjectNoIssuesNoIssueID: TFDAutoIncField
      FieldName = 'NoIssueID'
      Origin = 'NoIssueID'
    end
    object datProjectNoIssuesDescription: TStringField
      FieldName = 'Description'
      Origin = 'Description'
      Size = 250
    end
    object datProjectNoIssuesProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
      ReadOnly = True
    end
    object datProjectNoIssuesProjectName: TStringField
      FieldName = 'ProjectName'
      Origin = 'ProjectName'
      Size = 150
    end
    object datProjectNoIssuesProgramName: TStringField
      FieldName = 'ProgramName'
      Origin = 'ProgramName'
      Size = 250
    end
    object datProjectNoIssuesBuilder: TWideStringField
      FieldName = 'Builder'
      Origin = 'Builder'
      Size = 50
    end
    object datProjectNoIssuesLoggedBy: TStringField
      FieldName = 'LoggedBy'
      Origin = 'LoggedBy'
      Size = 50
    end
    object datProjectNoIssuesLoggedDate: TSQLTimeStampField
      FieldName = 'LoggedDate'
      Origin = 'LoggedDate'
    end
    object datProjectNoIssuesSelected: TBooleanField
      FieldName = 'Selected'
      Origin = 'Selected'
    end
  end
  object dsProjectNoIssues: TDataSource
    DataSet = datProjectNoIssues
    Left = 88
    Top = 256
  end
  object updProjectNoIssues: TFDCommand
    Connection = dmProjectTimeline.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @NOIssueID INT = :NoIssueID'
      'DECLARE @LOGGEDBY VARCHAR(50) = :LoggedBy'
      'DECLARE @LOGGEDDATE DATETIME = :LoggedDate'
      'DECLARE @SELECTED BIT = :Selected'
      ''
      'IF @SELECTED = 1'
      'BEGIN'
      #9'BEGIN TRY'
      
        #9#9#9'INSERT INTO ProjectNoIssueTypes VALUES (@PROJECTID,@NOIssueID' +
        ',@LOGGEDBY,@LOGGEDDATE)'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9#9'-- Do Nothing'
      #9'END CATCH'
      'END'
      'ELSE'
      'IF @SELECTED = 0'
      'BEGIN'
      #9'BEGIN TRY'
      
        #9#9#9'DELETE FROM ProjectNoIssueTypes WHERE ProjectID = @PROJECTID ' +
        'AND NoIssueID = @NOIssueID'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9#9'-- Do Nothing'
      #9'END CATCH'
      'END'
      ''
      'SELECT TOP (1000) [ProjectID]'
      '      ,[NoIssueID]'
      '      ,[LoggedBy]'
      '      ,[LoggedDate]'
      '  FROM [mpcs].[dbo].[ProjectNoIssueTypes]')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NOISSUEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOGGEDBY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOGGEDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SELECTED'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
    Left = 88
    Top = 312
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmProjectTimeline.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 616
    Top = 169
    StyleName = 'Platform Default'
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
  end
end
