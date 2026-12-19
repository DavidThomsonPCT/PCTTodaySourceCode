object frmProjectTimelineDEF: TfrmProjectTimelineDEF
  Left = 2104
  Top = 53
  Caption = 'Project Timeline DEF'
  ClientHeight = 344
  ClientWidth = 647
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 647
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 643
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProjectTimeline.ButtonImageList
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
    end
  end
  object pnlProjectTimeline: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 647
    Height = 85
    Align = alTop
    Buttons = []
    Caption = 'Project Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 643
    object Label1: TLabel
      Left = 46
      Top = 26
      Width = 32
      Height = 13
      Alignment = taRightJustify
      Caption = 'Builder'
      FocusControl = edtName
    end
    object Label2: TLabel
      Left = 14
      Top = 53
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Name'
      FocusControl = edtProjectName
    end
    object Label3: TLabel
      Left = 325
      Top = 26
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Type'
      FocusControl = edtProjectType
    end
    object edtName: TcxDBTextEdit
      Left = 84
      Top = 23
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edtProjectName: TcxDBTextEdit
      Left = 84
      Top = 50
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtProjectType: TcxDBTextEdit
      Left = 392
      Top = 23
      DataBinding.DataField = 'ProjectType'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 126
    Width = 647
    Height = 218
    Align = alClient
    Buttons = []
    Caption = 'ProductLines Timeline'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 643
    ExplicitHeight = 217
    object grdTimeline: TcxGrid
      Left = 1
      Top = 24
      Width = 639
      Height = 187
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 635
      ExplicitHeight = 186
      object tvTimeline: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvTimelineEditing
        DataController.DataSource = dsTimeline
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ProductLineID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting, dcoImmediatePost]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        object tvTimelineProductLineID: TcxGridDBColumn
          Caption = 'Product Line ID'
          DataBinding.FieldName = 'ProductLineID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTimelineTimelineID: TcxGridDBColumn
          Caption = 'Timeline ID'
          DataBinding.FieldName = 'TimelineID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTimelineProjectID: TcxGridDBColumn
          Caption = 'Project ID'
          DataBinding.FieldName = 'ProjectID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTimelineProductLine: TcxGridDBColumn
          DataBinding.FieldName = 'ProductLine'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvTimelineProductLineStylesGetContentStyle
          Width = 200
        end
        object tvTimelineMaterialReceived: TcxGridDBColumn
          Caption = 'Scheduled Material Received'
          DataBinding.FieldName = 'MaterialReceived'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTimelineMaterialDelivery: TcxGridDBColumn
          Caption = 'Scheduled Material Delivery'
          DataBinding.FieldName = 'MaterialDelivery'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTimelineInstallStart: TcxGridDBColumn
          Caption = 'Scheduled Install Start from Delivery'
          DataBinding.FieldName = 'InstallStart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTimelineInstallComplete: TcxGridDBColumn
          Caption = 'Scheduled Install Complete'
          DataBinding.FieldName = 'InstallComplete'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object lvTimeline: TcxGridLevel
        GridView = tvTimeline
      end
    end
  end
  object alDB: TActionList
    Images = dmProjectTimeline.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 328
    Top = 208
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
  end
  object dsTimeline: TDataSource
    DataSet = qryTimeline
    Left = 112
    Top = 193
  end
  object qryTimeline: TFDQuery
    CachedUpdates = True
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      
        'DECLARE @TABLE TABLE (ProductLineID INT, ProductLine VARCHAR(50)' +
        ', TimelineID INT, ProjectID INT, MaterialReceived INT, MaterialD' +
        'elivery INT, InstallStart INT, InstallComplete INT, SortOrder IN' +
        'T)'
      ''
      
        'INSERT INTO  @TABLE (ProductLineID, ProductLine, ProjectID, Sort' +
        'Order)'
      'SELECT PL.ID AS ProductLineID'
      #9',PL.ProductLine'
      #9',@PROJECTID'
      #9',PL.SortOrder'
      'FROM ProductLine PL'
      'WHERE PL.ID NOT IN (4,9) '
      'ORDER BY PL.SortOrder '
      ''
      'UPDATE @TABLE '
      #9'SET TimelineID = PPL.ID'
      #9#9',MaterialReceived = PPL.MaterialReceived'
      #9#9',MaterialDelivery = PPL.MaterialDelivery'
      #9#9',InstallStart = PPL.InstallStart'
      #9#9',InstallComplete = PPL.InstallComplete'
      'FROM @TABLE T'
      
        #9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProductLineID ' +
        '= T.ProductLineID'
      'WHERE PPL.ProjectID = @PROJECTID'
      ''
      'SELECT * FROM @TABLE ORDER BY SortORder'
      '')
    Left = 80
    Top = 193
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object qryProjectInfo: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'PP.ID'
      #9',PP.BuilderID'
      #9',C.Name'
      #9',PP.ProjectName'
      #9',PP.ProjectType'
      'FROM ProductProjects PP'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = PP.BuilderID'
      'WHERE PP.ID = :ProjectID')
    Left = 328
    Top = 1
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object qryProjectInfoID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryProjectInfoBuilderID: TIntegerField
      FieldName = 'BuilderID'
      Origin = 'BuilderID'
    end
    object qryProjectInfoName: TWideStringField
      FieldName = 'Name'
      Origin = 'Name'
      Size = 50
    end
    object qryProjectInfoProjectName: TStringField
      FieldName = 'ProjectName'
      Origin = 'ProjectName'
      Size = 150
    end
    object qryProjectInfoProjectType: TStringField
      FieldName = 'ProjectType'
      Origin = 'ProjectType'
      Size = 50
    end
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 360
    Top = 1
  end
  object updTimeline: TFDCommand
    Connection = dmProjectTimeline.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'
      'DECLARE @MATERIALRECEIVED INT = :MaterialReceived'
      'DECLARE @MATERIALDELIVERY INT = :MaterialDelivery'
      'DECLARE @INSTALLSTART INT = :InstallStart'
      'DECLARE @INSTALLCOMPLETE INT = :InstallComplete'
      'DECLARE @FOUND INT'
      ''
      
        'SET @FOUND = (SELECT COUNT(*) FROM ProductProjectProductLines WH' +
        'ERE ProjectID = @PROJECTID AND ProductLineID = @PRODUCTLINEID)'
      ''
      'IF @FOUND > 0'
      'BEGIN'
      #9'--IF (@MATERIALDELIVERY + @INSTALLSTART + @INSTALLCOMPLETE) = 0'
      #9'--BEGIN'
      
        #9'--'#9'DELETE FROM ProductProjectProductLines WHERE ProjectID = @PR' +
        'OJECTID AND ProductLineID = @PRODUCTLINEID'
      #9'--END'
      #9'--ELSE'
      #9'BEGIN'
      #9#9'UPDATE ProductProjectProductLines '
      #9#9#9'SET MaterialReceived = @MATERIALRECEIVED'
      #9#9#9#9',MaterialDelivery = @MATERIALDELIVERY'
      #9#9#9#9',InstallStart = @INSTALLSTART'
      #9#9#9#9',InstallComplete = @INSTALLCOMPLETE'
      
        #9#9'WHERE ProjectID = @PROJECTID AND ProductLineID = @PRODUCTLINEI' +
        'D'
      #9'END'
      'END'
      'ELSE'
      'BEGIN'
      #9'--IF (@MATERIALDELIVERY + @INSTALLSTART + @INSTALLCOMPLETE) > 0'
      #9'BEGIN'
      #9#9'INSERT INTO ProductProjectProductLines VALUES'
      
        #9#9#9'(@PROJECTID, @PRODUCTLINEID, @MATERIALRECEIVED, @MATERIALDELI' +
        'VERY, @INSTALLSTART, @INSTALLCOMPLETE)'
      #9'END'
      'END')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MATERIALRECEIVED'
        ParamType = ptInput
      end
      item
        Name = 'MATERIALDELIVERY'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'INSTALLSTART'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'INSTALLCOMPLETE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 104
    Top = 262
  end
  object updJobScheduleProjectID: TFDStoredProc
    Connection = dmProjectTimeline.conMPCS
    StoredProcName = 'spUpdateProductJobSchedulebyProjectID'
    Left = 224
    Top = 262
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end
      item
        Position = 2
        Name = '@PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
end
