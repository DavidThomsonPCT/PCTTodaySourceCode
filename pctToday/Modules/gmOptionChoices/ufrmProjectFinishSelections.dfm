object frmProjectFinishSelections: TfrmProjectFinishSelections
  Left = 0
  Top = 0
  Caption = 'Project Finish Selections'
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
    Height = 87
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Project Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 13
      Top = 55
      Width = 72
      Height = 15
      Caption = 'Project Name'
      FocusControl = edtProjectName
    end
    object Label2: TLabel
      Left = 48
      Top = 26
      Width = 37
      Height = 15
      Caption = 'Builder'
      FocusControl = edtBuilder
    end
    object edtProjectName: TcxDBTextEdit
      Left = 91
      Top = 52
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 329
    end
    object edtBuilder: TcxDBTextEdit
      Left = 91
      Top = 23
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 329
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 128
    Width = 545
    Height = 664
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Project Finish Combinations'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdProject: TcxGrid
      Left = 1
      Top = 24
      Width = 537
      Height = 633
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      object tvWood: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvWoodEditing
        DataController.DataSource = dsProjectWood
        DataController.KeyFieldNames = 'WoodTypeID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvWoodWoodTypeID
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmOptionChoices.styOddRow
        object tvWoodProjectID: TcxGridDBColumn
          Caption = 'Project ID'
          DataBinding.FieldName = 'ProjectID'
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
          Caption = 'Wood Type'
          DataBinding.FieldName = 'WoodTypeID'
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
          Properties.ListSource = dsWoodTypes
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object tvWoodSelected: TcxGridDBColumn
          Caption = 'Select'
          DataBinding.FieldName = 'Selected'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvWoodColumn1: TcxGridDBColumn
          DataBinding.FieldName = 'WoodTypeID'
          DataBinding.IsNullValueType = True
          Visible = False
          Width = 55
        end
      end
      object tvFinish: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvFinishEditing
        DataController.DataSource = dsProjectFinish
        DataController.KeyFieldNames = 'FinishID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvFinishFinishID
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmOptionChoices.styOddRow
        object tvFinishProjectID: TcxGridDBColumn
          Caption = 'Project ID'
          DataBinding.FieldName = 'ProjectID'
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
          Caption = 'Finish'
          DataBinding.FieldName = 'FinishID'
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
          Properties.ListSource = dsFinishes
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
        DataController.DataSource = dsProjectDoor
        DataController.KeyFieldNames = 'DoorStyleID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvDoorDoorStyleID
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmOptionChoices.styOddRow
        object tvDoorProjectID: TcxGridDBColumn
          Caption = 'Project ID'
          DataBinding.FieldName = 'ProjectID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvDoorDoorStyleID: TcxGridDBColumn
          Caption = 'Door Style'
          DataBinding.FieldName = 'DoorStyleID'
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
          Properties.ListSource = dsDoorStyles
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object tvDoorSelected: TcxGridDBColumn
          DataBinding.FieldName = 'Selected'
          DataBinding.IsNullValueType = True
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
  object qryProjectInfo: TFDQuery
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
      'WHERE PP.ID = :ProjectID')
    Left = 168
    Top = 7
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 200
    Top = 7
  end
  object datProjectWood: TFDQuery
    CachedUpdates = True
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      
        'DECLARE @WOOD TABLE (ProjectID INT, WoodTypeID INT, Selected BIT' +
        ')'
      ''
      'INSERT INTO @WOOD'
      'SELECT '
      #9'ProjectID'
      #9',WoodTypeID'
      #9',1 AS Selected'
      'FROM ProjectWoodTypeChoices'
      'WHERE ProjectID = @PROJECTID'
      ''
      
        ';WITH choices AS (SELECT @PROJECTID AS ProjectID, ID AS WoodType' +
        'ID, 0 AS Selected FROM ChoiceWoodTypes)'
      ''
      'MERGE @WOOD su'
      'USING choices sa'
      
        #9'ON su.ProjectID = sa.ProjectID AND su.WoodTypeID = sa.WoodTypeI' +
        'D'
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (ProjectID, WoodTypeID, Selected)'
      #9'VALUES (@PROJECTID, sa.WoodTypeID, 0);'
      ''
      'SELECT * FROM @WOOD')
    Left = 64
    Top = 222
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object qryWoodTypes: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ChoiceWoodTypes'
      'ORDER BY Description')
    Left = 240
    Top = 214
  end
  object qryFinishes: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ChoiceFinishes'
      'ORDER BY Description')
    Left = 240
    Top = 270
  end
  object qryDoorStyles: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ChoiceDoorStyles'
      'ORDER BY Description')
    Left = 240
    Top = 334
  end
  object dsProjectWood: TDataSource
    DataSet = datProjectWood
    Left = 96
    Top = 222
  end
  object dsWoodTypes: TDataSource
    DataSet = qryWoodTypes
    Left = 272
    Top = 214
  end
  object dsFinishes: TDataSource
    DataSet = qryFinishes
    Left = 272
    Top = 270
  end
  object dsDoorStyles: TDataSource
    DataSet = qryDoorStyles
    Left = 272
    Top = 334
  end
  object datProjectFinish: TFDQuery
    CachedUpdates = True
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      
        'DECLARE @FINISH TABLE (ProjectID INT, FinishID INT, Selected BIT' +
        ')'
      ''
      'INSERT INTO @FINISH'
      'SELECT '
      #9'ProjectID'
      #9',FinishID'
      #9',1 AS Selected'
      'FROM ProjectFinishChoices'
      'WHERE ProjectID = @PROJECTID'
      ''
      
        ';WITH choices AS (SELECT @PROJECTID AS ProjectID, ID AS FinishID' +
        ', 0 AS Selected FROM ChoiceFinishes)'
      ''
      'MERGE @FINISH su'
      'USING choices sa'
      #9'ON su.ProjectID = sa.ProjectID AND su.FinishID = sa.FinishID'
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (ProjectID, FinishID, Selected)'
      #9'VALUES (@PROJECTID, sa.FinishID, 0);'
      ''
      'SELECT * FROM @FINISH')
    Left = 64
    Top = 278
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsProjectFinish: TDataSource
    DataSet = datProjectFinish
    Left = 96
    Top = 278
  end
  object datProjectDoor: TFDQuery
    CachedUpdates = True
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      
        'DECLARE @DOOR TABLE (ProjectID INT, DoorStyleID INT, Selected BI' +
        'T)'
      ''
      'INSERT INTO @DOOR'
      'SELECT '
      #9'ProjectID'
      #9',DoorStyleID'
      #9',1 AS Selected'
      'FROM ProjectDoorStyleChoices'
      'WHERE ProjectID = @PROJECTID'
      ''
      
        ';WITH choices AS (SELECT @PROJECTID AS ProjectID, ID AS DoorStyl' +
        'eID, 0 AS Selected FROM ChoiceDoorStyles)'
      ''
      'MERGE @DOOR su'
      'USING choices sa'
      
        #9'ON su.ProjectID = sa.ProjectID AND su.DoorStyleID = sa.DoorStyl' +
        'eID'
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (ProjectID, DoorStyleID, Selected)'
      #9'VALUES (@PROJECTID, sa.DoorStyleID, 0);'
      ''
      'SELECT * FROM @DOOR')
    Left = 64
    Top = 334
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsProjectDoor: TDataSource
    DataSet = datProjectDoor
    Left = 96
    Top = 334
  end
  object cmdProjectWood: TFDCommand
    Connection = dmOptionChoices.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @WOODTYPEID INT = :WoodTypeID'
      'DECLARE @SELECTED BIT = :Selected'
      ''
      'IF @SELECTED = 0'
      'BEGIN'
      
        #9'DELETE FROM ProjectWoodTypeChoices WHERE ProjectID = @PROJECTID' +
        ' AND WoodTypeID = @WOODTYPEID'
      'END'
      'ELSE'
      'BEGIN'
      #9'BEGIN TRY'
      
        #9#9#9'INSERT INTO ProjectWoodTypeChoices VALUES (@PROJECTID, @WOODT' +
        'YPEID)'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9'--Do Nothing'
      #9'END CATCH'
      'END')
    ParamData = <
      item
        Name = 'PROJECTID'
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
    Left = 126
    Top = 222
  end
  object cmdProjectFinish: TFDCommand
    Connection = dmOptionChoices.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @FINISHID INT = :FinishID'
      'DECLARE @SELECTED BIT = :Selected'
      ''
      'IF @SELECTED = 0'
      'BEGIN'
      
        #9'DELETE FROM ProjectFinishChoices WHERE ProjectID = @PROJECTID A' +
        'ND FinishID = @FinishID'
      'END'
      'ELSE'
      'BEGIN'
      #9'BEGIN TRY'
      
        #9#9#9'INSERT INTO ProjectFinishChoices VALUES (@PROJECTID, @FinishI' +
        'D)'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9'--Do Nothing'
      #9'END CATCH'
      'END')
    ParamData = <
      item
        Name = 'PROJECTID'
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
    Left = 126
    Top = 278
  end
  object cmdProjectDoor: TFDCommand
    Connection = dmOptionChoices.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @DOORID INT = :DoorID'
      'DECLARE @SELECTED BIT = :Selected'
      ''
      'IF @SELECTED = 0'
      'BEGIN'
      
        #9'DELETE FROM ProjectDoorChoices WHERE ProjectID = @PROJECTID AND' +
        ' DoorID = @DoorID'
      'END'
      'ELSE'
      'BEGIN'
      #9'BEGIN TRY'
      #9#9#9'INSERT INTO ProjectDoorChoices VALUES (@PROJECTID, @DoorID)'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9'--Do Nothing'
      #9'END CATCH'
      'END')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DOORID'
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
    Left = 126
    Top = 334
  end
end
