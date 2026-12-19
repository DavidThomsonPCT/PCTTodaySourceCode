object frmProcessingNotes: TfrmProcessingNotes
  Left = 0
  Top = 0
  Caption = 'Options Pricing DEF'
  ClientHeight = 749
  ClientWidth = 1087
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
    Width = 1087
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 180
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmOptions.imgList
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
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnExportExcel: TToolButton
        Left = 141
        Top = 0
        Caption = 'btnExportExcel'
        ImageIndex = 12
      end
    end
  end
  object pnlProjectInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1087
    Height = 88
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
    object cxLabel1: TcxLabel
      Left = 65
      Top = 24
      Caption = 'Builder'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 106
    end
    object cxLabel2: TcxLabel
      Left = 30
      Top = 53
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 106
    end
    object edtBuilderName: TcxDBTextEdit
      Left = 112
      Top = 23
      DataBinding.DataField = 'BuilderName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 250
    end
    object edtProjectName: TcxDBTextEdit
      Left = 112
      Top = 52
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 250
    end
    object cxLabel3: TcxLabel
      Left = 404
      Top = 53
      Caption = 'Contract Amendment Ver.'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 546
    end
    object edtVersion: TcxDBTextEdit
      Left = 552
      Top = 52
      DataBinding.DataField = 'Version'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 145
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 129
    Width = 1087
    Height = 620
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Options Pricing'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdPricing: TcxGrid
      Left = 1
      Top = 24
      Width = 1079
      Height = 589
      Align = alClient
      TabOrder = 0
      object tvPricing: TcxGridDBTableView
        OnEditing = tvPricingEditing
        DataController.DataSource = dsPricing
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'RowNumber'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptions.styOddRow
        OnCustomDrawColumnHeader = tvPricingCustomDrawColumnHeader
      end
      object lvPricing: TcxGridLevel
        GridView = tvPricing
      end
    end
  end
  object alDB: TActionList
    Images = dmOptions.imgList
    OnUpdate = alDBUpdate
    Left = 296
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 10
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 11
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 568
    Top = 17
  end
  object dsPricing: TDataSource
    DataSet = datPricing
    Left = 168
    Top = 312
  end
  object dsOptionInfo: TDataSource
    DataSet = qryOptionInfo
    Left = 464
    Top = 256
  end
  object qryOptionInfo: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT O.ID'
      #9',O.ProjectID'
      #9',O.OptionsCategoryID'
      #9',O.OptionCode'
      #9',O.Description AS OptionDescription'
      #9',C.Description AS OptionsCategory'
      'FROM OptionsCabinets O'
      #9'INNER JOIN OptionsCategories C ON C.ID = O.OptionsCategoryID')
    Left = 432
    Top = 256
  end
  object qryProjectInfo: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'PA.ID'
      #9',PA.Version'
      #9',PA.BidRevision'
      #9',PA.ReleasePhase'
      #9',PA.Notes'
      #9',P.ProjectName'
      #9',C.Name AS BuilderName'#9
      'FROM ProjectContractAddendums PA'
      #9'INNER JOIN ProductProjects P ON P.ID = PA.ProjectID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      'WHERE PA.ID = :AmendmentID'
      '')
    Left = 520
    Top = 16
    ParamData = <
      item
        Name = 'AMENDMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datPricing: TFDQuery
    CachedUpdates = True
    Connection = dmOptions.conMPCS
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @AMENDMENTID INT = :AmendmentID'
      ''
      'DECLARE @COUNT INT = 0'
      ''
      
        'SELECT @COUNT = (SELECT COUNT(*) FROM OptionsCabinetPricing WHER' +
        'E ProjectID = @PROJECTID AND AmendmentID = @AMENDMENTID)'
      ''
      'IF @COUNT = 0'
      'BEGIN'
      #9'SELECT NULL '
      'END'
      'ELSE'
      'BEGIN'
      #9'DECLARE @PLANLIST AS NVARCHAR(MAX) ='
      #9'STUFF('
      #9'('
      
        #9'  SELECT DISTINCT '#39',MIN(CASE WHEN PlanID = '#39'+CAST(OCP.PlanID AS' +
        ' VARCHAR(10))+'#39' THEN Price END) AS ['#39'+CAST(OCP.PlanID AS VARCHAR' +
        '(10))+'#39']'#39' '
      #9'  FROM OptionsCabinetPricing OCP'
      ' '#9#9#9'INNER JOIN ProjectPLans PL ON PL.ID = OCP.PlanID'
      
        #9'  WHERE OCP.ProjectID = @PROJECTID AND OCP.AmendmentID = @AMEND' +
        'MENTID'
      #9#9'FOR XML PATH('#39#39')'
      #9'),1,1,'#39#39');'
      ''
      #9'SET @PLANLIST = '
      
        #9#9#39'SELECT ROW_NUMBER() OVER(PARTITION BY P.ProjectID ORDER BY P.' +
        'ProjectID) AS RowNumber, '
      
        #9#9#9'P.ProjectID, P.AmendmentID, P.OptionID, OC.OptionCode, CAT.De' +
        'scription AS Category, OC.Description AS [Option], '#39'+ISNULL(@PLA' +
        'NLIST,'#39#39')+ '
      #9#9#39'FROM OptionsCabinetPricing P'
      #9#9#9'INNER JOIN OptionsCabinets OC ON OC.ID = P.OptionID'
      
        #9#9#9'INNER JOIN OptionsCategories CAT ON CAT.ID = OC.OptionsCatego' +
        'ryID'
      
        #9#9' WHERE P.ProjectID = '#39'+CAST(@PROJECTID AS VARCHAR(10))+ '#39' AND ' +
        'P.AmendmentID = '#39'+CAST(@AMENDMENTID AS VARCHAR(10)) +'#39
      
        #9#9' GROUP BY P.ProjectID, P.AmendmentID, P.OptionID, OC.OptionCod' +
        'e, OC.Description, CAT.Description'#39
      ''
      #9'--PRINT @PLANLIST'
      #9'EXEC (@PLANLIST)'
      'END'
      '')
    Left = 168
    Top = 256
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 340
      end
      item
        Name = 'AMENDMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 20
      end>
  end
  object qryPlans: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ProjectPlans'
      'WHERE ProjectID = :ProjectID')
    Left = 280
    Top = 200
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object updPricing: TFDCommand
    Connection = dmOptions.conMPCS
    CommandText.Strings = (
      'UPDATE OptionsCabinetPricing SET Price = :Price'
      'WHERE ProjectID = :ProjectID'
      #9'AND AmendmentID = :AmendmentID'
      '    AND PlanID = :PlanID'
      '    AND OptionID = :OptionID')
    ParamData = <
      item
        Name = 'PRICE'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AMENDMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPTIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 176
    Top = 400
  end
  object insPricing: TFDCommand
    Connection = dmOptions.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @AMENDMENTID INT = :AmendmentID'
      ''
      ';WITH periodsales AS ('
      #9'SELECT DISTINCT'
      #9#9'O.ProjectID'
      #9#9',PPA.AmendmentID'
      #9#9',PPA.PlanID'
      #9#9',O.ID AS OptionID'
      #9#9',0 AS Price'
      #9'FROM OptionsCabinets O'
      
        #9#9'INNER JOIN ProjectPlansContractAddendum PPA ON PPA.ProjectID =' +
        ' O.ProjectID AND PPA.AmendmentID = @AMENDMENTID'#9
      #9'WHERE O.ProjectID = @PROJECTID'
      #9')'
      ''
      ' MERGE OptionsCabinetPricing su'
      ' USING periodsales sa'
      
        #9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND su' +
        '.AmendmentID = sa.AmendmentID AND su.OptionID = sa.OptionID'
      ' '
      ' --WHEN MATCHED THEN UPDATE SET  su.Price = sa.Price'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (ProjectID, AmendmentID, PlanID, OptionID, Price)'
      
        #9'VALUES (sa.ProjectID, sa.AmendmentID, sa.PlanID, sa.OptionID, N' +
        'ULL);')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AMENDMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 176
    Top = 464
  end
end
