object frmBuilderWoodFinishDoorStyleDEF: TfrmBuilderWoodFinishDoorStyleDEF
  Left = 0
  Top = 0
  Caption = 'Builder Wood Finish Door Selections'
  ClientHeight = 792
  ClientWidth = 545
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 545
    Height = 41
    Align = alTop
    TabOrder = 0
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 543
      Height = 39
      Align = alClient
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmOptionChoices.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 545
    Height = 88
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Builder Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label2: TLabel
      Left = 48
      Top = 26
      Width = 37
      Height = 15
      Caption = 'Builder'
      FocusControl = edtBuilder
    end
    object Label1: TLabel
      Left = 13
      Top = 55
      Width = 72
      Height = 15
      Caption = 'Project Name'
      FocusControl = edtProjectName
    end
    object edtBuilder: TcxDBTextEdit
      Left = 91
      Top = 23
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsBuilderInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 329
    end
    object edtProjectName: TcxDBTextEdit
      Left = 91
      Top = 52
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsBuilderInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 329
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 129
    Width = 545
    Height = 663
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Builder Finish Combinations'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdBuilder: TcxGrid
      Left = 1
      Top = 24
      Width = 537
      Height = 632
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      OnActiveTabChanged = grdBuilderActiveTabChanged
      object tvWood: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvWoodEditing
        DataController.DataSource = dsBuilderWood
        DataController.KeyFieldNames = 'WoodTypeID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvWoodWoodType
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptionChoices.styOddRow
        object tvWoodBuilderID: TcxGridDBColumn
          Caption = 'Builder ID'
          DataBinding.FieldName = 'BuilderID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvWoodWoodTypeID: TcxGridDBColumn
          Caption = 'Wood Type ID'
          DataBinding.FieldName = 'WoodTypeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvWoodWoodType: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'WoodType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object tvWoodSelected: TcxGridDBColumn
          DataBinding.FieldName = 'Selected'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
      end
      object tvFinish: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvFinishEditing
        DataController.DataSource = dsBuilderFinish
        DataController.KeyFieldNames = 'FinishID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvFinishFinish
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptionChoices.styOddRow
        object tvFinishBuilderID: TcxGridDBColumn
          Caption = 'Builder ID'
          DataBinding.FieldName = 'BuilderID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvFinishFinishID: TcxGridDBColumn
          Caption = 'Finish ID'
          DataBinding.FieldName = 'FinishID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvFinishFinish: TcxGridDBColumn
          DataBinding.FieldName = 'Finish'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object tvFinishSelected: TcxGridDBColumn
          DataBinding.FieldName = 'Selected'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
      end
      object tvDoor: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvDoorEditing
        DataController.DataSource = dsBuilderDoor
        DataController.KeyFieldNames = 'DoorStyleID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvDoorDoorStyle
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptionChoices.styOddRow
        object tvDoorBuilderID: TcxGridDBColumn
          Caption = 'Builder ID'
          DataBinding.FieldName = 'BuilderID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvDoorDoorStyleID: TcxGridDBColumn
          Caption = 'Door Style ID'
          DataBinding.FieldName = 'DoorStyleID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvDoorDoorStyle: TcxGridDBColumn
          Caption = 'Door Style'
          DataBinding.FieldName = 'DoorStyle'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object tvDoorSelected: TcxGridDBColumn
          DataBinding.FieldName = 'Selected'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          VisibleForRowLayout = bTrue
          Width = 90
        end
      end
      object lvWood: TcxGridLevel
        Caption = 'Wood Type'
        GridView = tvWood
      end
      object lvFinish: TcxGridLevel
        Caption = 'Finishes'
        GridView = tvFinish
      end
      object lvDoor: TcxGridLevel
        Caption = 'Door Styles'
        GridView = tvDoor
      end
    end
  end
  object alDB: TActionList
    Images = dmOptionChoices.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 288
    object acSave: TAction
      Category = 'DBAction'
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object qryBuilderInfo: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'PP.ID'
      #9',PP.ProjectName'
      #9',C.Name AS Builder'
      'FROM ProductProjects PP'
      #9'INNER JOIN Contractor C ON C.ID = PP.BuilderID'
      'WHERE PP.BuilderID = :BuilderID')
    Left = 168
    Top = 7
    ParamData = <
      item
        Name = 'BuilderID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsBuilderInfo: TDataSource
    DataSet = qryBuilderInfo
    Left = 200
    Top = 7
  end
  object datBuilderWood: TFDQuery
    CachedUpdates = True
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvCheckReadOnly]
    UpdateOptions.CheckReadOnly = False
    SQL.Strings = (
      'DECLARE @BUILDERID INT = :BuilderID'
      ''
      
        'DECLARE @TABLE TABLE (BuilderID INT, WoodTypeID INT, WoodType VA' +
        'RCHAR(150), Selected BIT)'
      ''
      'INSERT INTO @TABLE '
      'SELECT DISTINCT'
      #9'@BUILDERID AS BuilderID'
      #9',WoodTypeID'
      #9',W.Description AS WoodType'
      #9',CAST(0 AS BIT) AS Selected'
      'FROM ChoiceWoodFinish CWF'
      #9'INNER JOIN ChoiceWoodTypes W ON W.ID = CWF.WoodTypeID'
      #9'INNER JOIN ChoiceFinishes F ON F.ID = CWF.FinishID'
      ''
      ';WITH AssignedWood AS '
      #9'(SELECT DISTINCT BWT.BuilderID'
      #9#9',BWT.WoodTypeID'
      #9#9',W.Description AS WoodType'
      #9#9',CAST(1 AS BIT) AS Selected'
      #9'FROM BuilderWoodTypeChoices BWT'
      #9#9'INNER JOIN ChoiceWoodTypes W ON W.ID = BWT.WoodTypeID'
      
        #9#9'INNER JOIN ChoiceWoodFinish CWF ON CWF.WoodTypeID = BWT.WoodTy' +
        'peID'
      #9#9'INNER JOIN ChoiceFinishes F ON F.ID = CWF.FinishID'
      #9'WHERE BuilderID = @BUILDERID)'
      ''
      ' MERGE @TABLE UW -- Unassigned'
      ' USING AssignedWood AW'
      
        #9'ON UW.BuilderID = AW.BuilderID AND UW.WoodTypeID = AW.WoodTypeI' +
        'D'
      ' WHEN MATCHED '
      #9'THEN UPDATE SET Selected = 1;'
      ''
      'SELECT * FROM @TABLE')
    Left = 64
    Top = 222
    ParamData = <
      item
        Name = 'BuilderID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 535
      end>
  end
  object dsBuilderWood: TDataSource
    DataSet = datBuilderWood
    Left = 96
    Top = 222
  end
  object datBuilderFinish: TFDQuery
    CachedUpdates = True
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvCheckReadOnly]
    UpdateOptions.CheckReadOnly = False
    SQL.Strings = (
      'DECLARE @BUILDERID INT = :BuilderID'
      ''
      
        'DECLARE @TABLE TABLE (BuilderID INT, FinishID INT, Finish VARCHA' +
        'R(150), Selected BIT)'
      ''
      'INSERT INTO @TABLE '
      'SELECT DISTINCT'
      #9'@BUILDERID AS BuilderID'
      #9',CWF.FinishID'
      #9',F.Description AS WoodType'
      #9',CAST(0 AS BIT) AS Selected'
      'FROM ChoiceWoodFinish CWF'
      #9'INNER JOIN ChoiceWoodTypes W ON W.ID = CWF.WoodTypeID'
      #9'INNER JOIN ChoiceFinishes F ON F.ID = CWF.FinishID'
      ''
      ';WITH AssignedWood AS '
      #9'(SELECT DISTINCT'
      #9#9'BWT.BuilderID'
      #9#9',BWT.FinishID'
      #9#9',F.Description AS Finish'
      #9#9',CAST(1 AS BIT) AS Selected'
      #9'FROM BuilderWoodFinishChoices BWT'
      #9#9'INNER JOIN ChoiceWoodTypes W ON W.ID = BWT.WoodTypeID'
      #9#9'INNER JOIN ChoiceFinishes F ON F.ID = BWT.FinishID'
      #9'WHERE BuilderID = @BUILDERID)'
      ''
      ' MERGE @TABLE UW -- Unassigned'
      ' USING AssignedWood AW'
      #9'ON UW.BuilderID = AW.BuilderID AND UW.FinishID = AW.FinishID'
      ' WHEN MATCHED '
      #9'THEN UPDATE SET Selected = 1;'
      ''
      'SELECT * FROM @TABLE'
      '')
    Left = 64
    Top = 278
    ParamData = <
      item
        Name = 'BuilderID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsBuilderFinish: TDataSource
    DataSet = datBuilderFinish
    Left = 96
    Top = 278
  end
  object datBuilderDoor: TFDQuery
    CachedUpdates = True
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      'DECLARE @BUILDERID INT = :BuilderID'
      
        'DECLARE @TABLE TABLE (BuilderID INT, DoorStyleID INT, DoorStyle ' +
        'VARCHAR(150), Selected BIT)'
      ''
      'INSERT INTO @TABLE '
      'SELECT DISTINCT'
      #9'@BUILDERID AS BuilderID'
      #9',D.ID AS DoorStyleID'
      #9',D.Description AS DoorStyle'
      #9',CAST(0 AS BIT) AS Selected'
      'FROM ChoiceDoorStyles D'
      ''
      ';WITH AssignedWood AS '
      #9'(SELECT DISTINCT BDS.BuilderID'
      #9#9',BDS.DoorStyleID'
      #9#9',D.Description AS DoorStyle'
      #9#9',CAST(1 AS BIT) AS Selected'
      #9'FROM BuilderDoorStyleChoices BDS'
      #9#9'INNER JOIN ChoiceDoorStyles D ON D.ID = BDS.DoorStyleID'
      #9'WHERE BuilderID = @BUILDERID)'
      ''
      ' MERGE @TABLE UW -- Unassigned'
      ' USING AssignedWood AW'
      
        #9'ON UW.BuilderID = AW.BuilderID AND UW.DoorStyleID = AW.DoorStyl' +
        'eID'
      ' WHEN MATCHED '
      #9'THEN UPDATE SET Selected = 1;'
      ''
      'SELECT * FROM @TABLE')
    Left = 64
    Top = 334
    ParamData = <
      item
        Name = 'BuilderID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
    object datBuilderDoorBuilderID: TIntegerField
      FieldName = 'BuilderID'
      Origin = 'BuilderID'
      ReadOnly = True
    end
    object datBuilderDoorDoorStyleID: TIntegerField
      FieldName = 'DoorStyleID'
      Origin = 'DoorStyleID'
      ReadOnly = True
      Required = True
    end
    object datBuilderDoorDoorStyle: TStringField
      FieldName = 'DoorStyle'
      Origin = 'DoorStyle'
      ReadOnly = True
      Size = 250
    end
    object datBuilderDoorSelected: TBooleanField
      FieldName = 'Selected'
      Origin = 'Selected'
    end
  end
  object dsBuilderDoor: TDataSource
    DataSet = datBuilderDoor
    Left = 96
    Top = 334
  end
  object cmdBuilderWood: TFDCommand
    Connection = dmOptionChoices.conMPCS
    CommandText.Strings = (
      'DECLARE @BuilderID INT = :BuilderID'
      'DECLARE @WOODTYPEID INT = :WoodTypeID'
      'DECLARE @SELECTED BIT = :Selected'
      ''
      'IF @SELECTED = 0'
      'BEGIN'
      
        #9'DELETE FROM BuilderWoodTypeChoices WHERE BuilderID = @BuilderID' +
        ' AND WoodTypeID = @WOODTYPEID'
      'END'
      'ELSE'
      'BEGIN'
      #9'BEGIN TRY'
      
        #9#9#9'INSERT INTO BuilderWoodTypeChoices VALUES (@BuilderID, @WOODT' +
        'YPEID)'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9'--Do Nothing'
      #9'END CATCH'
      'END')
    ParamData = <
      item
        Name = 'BuilderID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'WOODTYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SELECTED'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
    Left = 166
    Top = 222
  end
  object cmdBuilderFinish: TFDCommand
    Connection = dmOptionChoices.conMPCS
    CommandText.Strings = (
      'DECLARE @BUILDERID INT = :BuilderID'
      'DECLARE @FINISHID INT = :FinishID'
      'DECLARE @SELECTED BIT = :Selected'
      ''
      'IF @SELECTED = 0'
      'BEGIN'
      
        #9'DELETE FROM BuilderWoodFinishChoices WHERE BuilderID = @BUILDER' +
        'ID AND FinishID = @FINISHID'
      'END'
      'ELSE'
      'BEGIN'
      #9'BEGIN TRY'
      #9#9#9'INSERT INTO BuilderWoodFinishChoices '
      #9#9#9'SELECT @BUILDERID , WF.WoodTypeID, WF.FinishID '
      #9#9#9'FROM ChoiceWoodFinish WF'
      
        #9#9#9#9'INNER JOIN BuilderWoodTypeChoices BWF ON BWF.BuilderID = @BU' +
        'ILDERID AND BWF.WoodTypeID = WF.WoodTypeID'
      #9#9#9'WHERE FinishID = @FINISHID'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9#9'PRINT '#39'Error, but do not care'#39
      #9'END CATCH'
      'END')
    ParamData = <
      item
        Name = 'BuilderID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FINISHID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SELECTED'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
    Left = 166
    Top = 278
  end
  object cmdBuilderDoor: TFDCommand
    Connection = dmOptionChoices.conMPCS
    CommandText.Strings = (
      'DECLARE @BuilderID INT = :BuilderID'
      'DECLARE @DOORSTYLEID INT = :DoorStyleID'
      'DECLARE @SELECTED BIT = :Selected'
      ''
      'IF @SELECTED = 0'
      'BEGIN'
      
        #9'DELETE FROM BuilderDoorStyleChoices WHERE BuilderID = @BUILDERI' +
        'D AND DoorStyleID = @DOORSTYLEID'
      'END'
      'ELSE'
      'BEGIN'
      #9'BEGIN TRY'
      
        #9#9#9'INSERT INTO BuilderDoorStyleChoices VALUES (@BUILDERID, @DOOR' +
        'STYLEID)'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9'--Do Nothing'
      #9'END CATCH'
      'END')
    ParamData = <
      item
        Name = 'BuilderID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DOORSTYLEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SELECTED'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
    Left = 166
    Top = 334
  end
end
