object frmProjectNoConcerns: TfrmProjectNoConcerns
  Left = 0
  Top = 0
  Caption = 'Project Site Concerns Not Required'
  ClientHeight = 623
  ClientWidth = 756
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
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
    Caption = 'Project No Site Concerns Required'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdProjectNoConcerns: TcxGrid
      Left = 1
      Top = 253
      Width = 748
      Height = 321
      Align = alClient
      TabOrder = 0
      ExplicitTop = 288
      ExplicitHeight = 286
      object tvProjectNoConcerns: TcxGridDBTableView
        OnEditing = tvProjectNoConcernsEditing
        DataController.DataSource = dsProjectNoConcerns
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ProjectID;NoConcernID'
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
        object tvProjectNoConcernsID: TcxGridDBColumn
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
        object tvProjectNoConcernsProjectID: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProjectNoConcernsSelected: TcxGridDBColumn
          DataBinding.FieldName = 'Selected'
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
        object tvProjectNoConcernsBuilder: TcxGridDBColumn
          DataBinding.FieldName = 'Builder'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 150
        end
        object tvProjectNoConcernsProjectName: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 1
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 150
        end
        object tvProjectNoConcernsProgramName: TcxGridDBColumn
          DataBinding.FieldName = 'ProgramName'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 100
        end
        object tvProjectNoConcernsDescription: TcxGridDBColumn
          Caption = 'No Site Concerns Required'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 442
        end
        object tvProjectNoConcernsLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvProjectNoConcernsLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
      end
      object lvProjectNoConcerns: TcxGridLevel
        GridView = tvProjectNoConcerns
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 24
      Width = 748
      Height = 229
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
        DataBinding.DataSource = dsProjectNoConcerns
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
        DataBinding.DataSource = dsProjectNoConcerns
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 250
      end
      object mFieldMeasureBookComments: TcxDBMemo
        Left = 8
        Top = 51
        DataBinding.DataField = 'FieldMeasureBookComments'
        DataBinding.DataSource = dsProductProjects
        TabOrder = 4
        Height = 168
        Width = 729
      end
      object cxLabel3: TcxLabel
        Left = 8
        Top = 30
        Caption = 'Field Measure Book Comments'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 5
        AnchorX = 177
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
  object datProjectNoConcerns: TFDQuery
    BeforePost = datProjectNoConcernsBeforePost
    CachedUpdates = True
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'SELECT NC.ID AS NoConcernID'
      #9',NC.Description'
      #9',@PROJECTID AS ProjectID'
      
        #9',CAST(CASE WHEN P.LoggedDate IS NOT NULL THEN 1 ELSE 0 END AS B' +
        'IT) AS Selected'
      #9',PP.ProjectName'
      #9',BP.Description AS ProgramName'
      #9',C.Name AS Builder'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      'FROM NoConcerns NC'
      
        #9'LEFT OUTER JOIN ProjectNoConcernTypes P ON P.NoConcernID = NC.I' +
        'D AND P.ProjectID = @PROJECTID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = @PROJECTID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = PP.BuilderID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.BuilderProgram BP ON BP.Buil' +
        'derID = PP.BuilderID')
    Left = 88
    Top = 368
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
    object datProjectNoConcernsNoConcernID: TFDAutoIncField
      FieldName = 'NoConcernID'
      Origin = 'NoConcernID'
    end
    object datProjectNoConcernsDescription: TStringField
      FieldName = 'Description'
      Origin = 'Description'
      Size = 250
    end
    object datProjectNoConcernsProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
      ReadOnly = True
    end
    object datProjectNoConcernsProjectName: TStringField
      FieldName = 'ProjectName'
      Origin = 'ProjectName'
      Size = 150
    end
    object datProjectNoConcernsProgramName: TStringField
      FieldName = 'ProgramName'
      Origin = 'ProgramName'
      Size = 250
    end
    object datProjectNoConcernsBuilder: TWideStringField
      FieldName = 'Builder'
      Origin = 'Builder'
      Size = 50
    end
    object datProjectNoConcernsLoggedBy: TStringField
      FieldName = 'LoggedBy'
      Origin = 'LoggedBy'
      Size = 50
    end
    object datProjectNoConcernsLoggedDate: TSQLTimeStampField
      FieldName = 'LoggedDate'
      Origin = 'LoggedDate'
    end
    object datProjectNoConcernsSelected: TBooleanField
      FieldName = 'Selected'
      Origin = 'Selected'
    end
  end
  object dsProjectNoConcerns: TDataSource
    DataSet = datProjectNoConcerns
    Left = 120
    Top = 368
  end
  object updProjectNoConcerns: TFDCommand
    Connection = dmProjectTimeline.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @NOCONCERNID INT = :NoConcernID'
      'DECLARE @LOGGEDBY VARCHAR(50) = :LoggedBy'
      'DECLARE @LOGGEDDATE DATETIME = :LoggedDate'
      'DECLARE @SELECTED BIT = :Selected'
      ''
      'IF @SELECTED = 1'
      'BEGIN'
      #9'BEGIN TRY'
      
        #9#9#9'INSERT INTO ProjectNoConcernTypes VALUES (@PROJECTID,@NOCONCE' +
        'RNID,@LOGGEDBY,@LOGGEDDATE)'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9#9'-- Do Nothing'
      #9'END CATCH'
      'END'
      'ELSE'
      'IF @SELECTED = 0'
      'BEGIN'
      #9'BEGIN TRY'
      
        #9#9#9'DELETE FROM ProjectNoConcernTypes WHERE ProjectID = @PROJECTI' +
        'D AND NoConcernID = @NOCONCERNID'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9#9'-- Do Nothing'
      #9'END CATCH'
      'END'
      ''
      'SELECT TOP (1000) [ProjectID]'
      '      ,[NoConcernID]'
      '      ,[LoggedBy]'
      '      ,[LoggedDate]'
      '  FROM [mpcs].[dbo].[ProjectNoConcernTypes]')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NOCONCERNID'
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
    Left = 104
    Top = 424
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
    Left = 296
    Top = 393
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
  object datProductProjects: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',FieldMeasureBookComments'
      'FROM ProductProjects'
      'WHERE ID = :ProjectID')
    Left = 433
    Top = 202
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProductProjects: TDataSource
    DataSet = datProductProjects
    Left = 473
    Top = 202
  end
end
