object frmOptionsPriceDEF: TfrmOptionsPriceDEF
  Left = 0
  Top = 0
  Caption = 'Options Pricing DEF'
  ClientHeight = 813
  ClientWidth = 1740
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1740
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 266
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
        OnClick = btnExportExcelClick
      end
      object ToolButton3: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 188
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPricing
      end
      object btnExpandAll: TPCTExpandAll
        Left = 227
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPricing
      end
    end
  end
  object pnlProjectInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1740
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
    DesignSize = (
      1734
      82)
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
      Left = 398
      Top = 24
      Caption = 'Options Pricing Ver.'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 506
    end
    object edtVersion: TcxDBTextEdit
      Left = 512
      Top = 23
      DataBinding.DataField = 'Version'
      DataBinding.DataSource = dsOptionsPricingProgram
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 121
    end
    object cxLabel4: TcxLabel
      Left = 659
      Top = 24
      Caption = 'Comments'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 722
    end
    object mComments: TcxDBMemo
      Left = 728
      Top = 23
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsOptionsPricingProgram
      Properties.ScrollBars = ssVertical
      TabOrder = 7
      Height = 52
      Width = 505
    end
    object cxLabel5: TcxLabel
      Left = 1267
      Top = 24
      Caption = 'Logged Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 1338
    end
    object cxLabel6: TcxLabel
      Left = 1278
      Top = 53
      Caption = 'Logged By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 9
      AnchorX = 1338
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 1344
      Top = 23
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsOptionsPricingProgram
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 97
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 1344
      Top = 52
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsOptionsPricingProgram
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 97
    end
    object btnCopy: TButton
      Left = 1528
      Top = 22
      Width = 195
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Copy Previous Options Pricing'
      TabOrder = 12
      OnClick = btnCopyClick
    end
    object cxLabel7: TcxLabel
      Left = 375
      Top = 53
      Caption = 'Options Pricing MarkUp'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 13
      AnchorX = 506
    end
    object edtMarkUp: TcxDBCurrencyEdit
      Left = 512
      Top = 52
      DataBinding.DataField = 'MarkUp'
      DataBinding.DataSource = dsOptionsPricingProgram
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000 %'
      TabOrder = 14
      Width = 121
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 129
    Width = 1740
    Height = 684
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
      Width = 1732
      Height = 653
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      OnActiveTabChanged = grdPricingActiveTabChanged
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
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptions.styOddRow
        OnCustomDrawColumnHeader = tvPricingCustomDrawColumnHeader
      end
      object tvRetail: TcxGridDBTableView
        OnEditing = tvRetailEditing
        DataController.DataSource = dsRetail
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptions.styOddRow
        OnCustomDrawColumnHeader = tvPricingCustomDrawColumnHeader
      end
      object tvStructural: TcxGridDBTableView
        OnEditing = tvPricingEditing
        DataController.DataSource = dsStructural
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptions.styOddRow
        OnCustomDrawColumnHeader = tvPricingCustomDrawColumnHeader
      end
      object lvPricing: TcxGridLevel
        Caption = 'Builder Pricing'
        GridView = tvPricing
      end
      object lvRetail: TcxGridLevel
        Caption = 'Retail Pricing'
        GridView = tvRetail
      end
      object lvStructural: TcxGridLevel
        Caption = 'Structural Retail Pricing'
        GridView = tvStructural
      end
    end
  end
  object alDB: TActionList
    Images = dmOptions.imgList
    OnUpdate = alDBUpdate
    Left = 296
    Top = 8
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
    Left = 608
    Top = 265
  end
  object dsPricing: TDataSource
    DataSet = datPricing
    Left = 72
    Top = 448
  end
  object dsOptionInfo: TDataSource
    DataSet = qryOptionInfo
    Left = 480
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
      #9',O.MainCategoryID'
      #9',O.OptionCode'
      #9',O.Description AS OptionDescription'
      #9',C.Description AS OptionsCategory'
      'FROM CompanyOptions.dbo.ProjectOptions O'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionMainCategories C ON C.ID = ' +
        'O.MainCategoryID')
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
      #9',PA.Comments'
      #9',P.ProjectName'
      #9',C.Name AS BuilderName'#9
      'FROM ProjectOptionsPricingProgram PA'
      #9'INNER JOIN ProductProjects P ON P.ID = PA.ProjectID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      'WHERE PA.ID = :ProjectOptionsPricingProgramID'
      '')
    Left = 608
    Top = 208
    ParamData = <
      item
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object datPricing: TFDQuery
    CachedUpdates = True
    Connection = dmOptions.conMPCS
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      
        'DECLARE @PROJECTOPTIONSPRICINGPROGRAMID INT = :ProjectOptionsPri' +
        'cingProgramID'
      ''
      'DECLARE @COUNT INT = 0'
      ''
      
        'SELECT @COUNT = (SELECT COUNT(*) FROM CompanyOptions.dbo.Options' +
        'ProjectPricing WHERE ProjectID = @PROJECTID AND ProjectOptionsPr' +
        'icingProgramID = @PROJECTOPTIONSPRICINGPROGRAMID)'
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
      #9'  FROM CompanyOptions.dbo.OptionsProjectPricing OCP'
      ' '#9#9#9'INNER JOIN mpcs.dbo.ProjectPlans PL ON PL.ID = OCP.PlanID'
      
        #9'  WHERE OCP.ProjectID = @PROJECTID AND OCP.ProjectOptionsPricin' +
        'gProgramID = @PROJECTOPTIONSPRICINGPROGRAMID'
      #9#9'FOR XML PATH('#39#39')'
      #9'),1,1,'#39#39');'
      ''
      #9'SET @PLANLIST = '
      
        #9#9#39'SELECT ROW_NUMBER() OVER (PARTITION BY P.ProjectID ORDER BY P' +
        '.ProjectID) AS RowNumber'
      
        #9#9#9',P.ProjectID,P.ProjectOptionsPricingProgramID,P.ProjectOption' +
        'sID, P.OptionCode,P.GeneralCategory, FORMAT(P.MainSort, '#39#39'00'#39#39') ' +
        '+ '#39#39'-'#39#39'+P.MainCategory AS MainCategory,P.SubCategory, P.[Option]' +
        ', '#39'+ISNULL(@PLANLIST,'#39#39')+'
      #9#9#39'FROM '
      
        #9#9#9'(SELECT P.ProjectID,P.ProjectOptionsPricingProgramID,P.Projec' +
        'tOptionsID,OC.OptionCode,MG.Description AS GeneralCategory, MC.M' +
        'ainSort'
      
        #9#9#9#9',MC.Description AS MainCategory, SC.Description AS SubCatego' +
        'ry, OC.Description AS [Option],P.PlanID,P.Price'
      #9#9#9'FROM CompanyOptions.dbo.OptionsProjectPricing P'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions OC ON OC.Projec' +
        'tID = P.ProjectID AND OC.ID = P.ProjectOptionsID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = O' +
        'C.BuilderOptionsID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionI' +
        'D'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.' +
        'ID = O.CategoriesID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.OptionGeneralCategories MG ON ' +
        'MG.ID = AC.GeneralCategoryID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.' +
        'ID = AC.MainCategoryID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.OptionSubCategories SC ON SC.I' +
        'D = AC.SubCategoryID'
      
        #9#9#9'WHERE P.ProjectID = '#39'+CAST(@PROJECTID AS VARCHAR(10))+ '#39' AND ' +
        'P.ProjectOptionsPricingProgramID = '#39'+CAST(@PROJECTOPTIONSPRICING' +
        'PROGRAMID AS VARCHAR(10))+'#39') P '#39'  +'
      
        #9#9#39'GROUP BY P.ProjectID, P.ProjectOptionsPricingProgramID, P.Pro' +
        'jectOptionsID,P.OptionCode, P.GeneralCategory, P.MainCategory, P' +
        '.MainSort, P.SubCategory ,P.[Option]'#39' '
      #9'--PRINT @PLANLIST'
      #9'EXEC (@PLANLIST)'
      'END'
      '')
    Left = 72
    Top = 400
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end
      item
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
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
    Left = 312
    Top = 216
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
      
        'UPDATE CompanyOptions.dbo.OptionsProjectPricing SET Price = :Pri' +
        'ce'
      'WHERE ProjectID = :ProjectID'
      
        #9'AND ProjectOptionsPricingProgramID = :ProjectOptionsPricingProg' +
        'ramID'
      '    AND PlanID = :PlanID'
      '    AND ProjectOptionsID = :ProjectOptionsID')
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
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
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
        Name = 'PROJECTOPTIONSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 72
    Top = 496
  end
  object insPricing: TFDCommand
    Connection = dmOptions.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      
        'DECLARE @PROJECTOPTIONSPRICINGPROGRAMID INT = :ProjectOptionsPri' +
        'cingProgramID'
      ''
      ';WITH periodsales AS ('
      #9'SELECT DISTINCT'
      #9#9'O.ProjectID'
      
        #9#9',@PROJECTOPTIONSPRICINGPROGRAMID AS ProjectOptionsPricingProgr' +
        'amID'
      #9#9',PP.ID AS PlanID'
      #9#9',O.ID AS ProjectOptionsID'
      #9#9',0 AS Price'
      #9#9',0 AS StructuralPrice'
      #9'FROM CompanyOptions.dbo.ProjectOptions O'
      
        #9#9'INNER JOIN mpcs.dbo.ProjectPlans PP ON PP.ProjectID = O.Projec' +
        'tID AND PP.DiscontinuedDate IS NULL'
      
        #9#9'LEFT OUTER JOIN CompanyOptions.dbo.OptionsProjectPricing PPA O' +
        'N PPA.ProjectID = O.ProjectID '#9
      #9'WHERE O.ProjectID = @PROJECTID)'
      ''
      ' MERGE CompanyOptions.dbo.OptionsProjectPricing su'
      ' USING periodsales sa'
      
        #9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND su' +
        '.ProjectOptionsPricingProgramID = sa.ProjectOptionsPricingProgra' +
        'mID AND su.ProjectOptionsID = sa.ProjectOptionsID'
      ' '
      ' ----WHEN MATCHED THEN UPDATE SET  su.Price = sa.Price'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (ProjectID, ProjectOptionsPricingProgramID, PlanID, Proj' +
        'ectOptionsID, Price, StructuralPrice)'
      
        #9'VALUES (sa.ProjectID, sa.ProjectOptionsPricingProgramID, sa.Pla' +
        'nID, sa.ProjectOptionsID, NULL, NULL);')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 72
    Top = 544
  end
  object datOptionsPricingProgram: TFDQuery
    Connection = dmOptions.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',ProjectID'
      #9',Version'
      #9',Comments'
      #9',MarkUp'
      #9',LoggedDate'
      #9',LoggedBy'
      'FROM mpcs.dbo.ProjectOptionsPricingProgram'
      'WHERE ID = :ProjectOptionsPricingProgramID')
    Left = 512
    Top = 425
    ParamData = <
      item
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsOptionsPricingProgram: TDataSource
    DataSet = datOptionsPricingProgram
    Left = 512
    Top = 481
  end
  object qryRetail: TFDQuery
    CachedUpdates = True
    Connection = dmOptions.conMPCS
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      
        'DECLARE @PROJECTOPTIONSPRICINGPROGRAMID INT = :ProjectOptionsPri' +
        'cingProgramID'
      ''
      'DECLARE @COUNT INT = 0'
      ''
      
        'SELECT @COUNT = (SELECT COUNT(*) FROM CompanyOptions.dbo.Options' +
        'ProjectPricing WHERE ProjectID = @PROJECTID AND ProjectOptionsPr' +
        'icingProgramID = @PROJECTOPTIONSPRICINGPROGRAMID)'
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
      #9'  FROM CompanyOptions.dbo.OptionsProjectPricing OCP'
      ' '#9#9#9'INNER JOIN mpcs.dbo.ProjectPlans PL ON PL.ID = OCP.PlanID'
      
        #9'  WHERE OCP.ProjectID = @PROJECTID AND OCP.ProjectOptionsPricin' +
        'gProgramID = @PROJECTOPTIONSPRICINGPROGRAMID'
      #9#9'FOR XML PATH('#39#39')'
      #9'),1,1,'#39#39');'
      ''
      #9'SET @PLANLIST = '
      
        #9#9#39'SELECT ROW_NUMBER() OVER (PARTITION BY P.ProjectID ORDER BY P' +
        '.ProjectID) AS RowNumber'
      
        #9#9#9',P.ProjectID,P.ProjectOptionsPricingProgramID,P.ProjectOption' +
        'sID, P.OptionCode,P.GeneralCategory, FORMAT(P.MainSort, '#39#39'00'#39#39') ' +
        '+ '#39#39'-'#39#39'+P.MainCategory AS MainCategory'
      #9#9#9',P.SubCategory, P.[Option], '#39'+ISNULL(@PLANLIST,'#39#39')+'
      #9#9#39'FROM '
      
        #9#9#9'(SELECT P.ProjectID,P.ProjectOptionsPricingProgramID,P.Projec' +
        'tOptionsID,OC.OptionCode,MG.Description AS GeneralCategory, MC.M' +
        'ainSort'
      
        #9#9#9#9',MC.Description AS MainCategory, SC.Description AS SubCatego' +
        'ry, OC.Description AS [Option],P.PlanID'
      
        '                                ,CASE WHEN P.Price = '#39#39'N/A'#39#39' THE' +
        'N P.Price ELSE CAST(P.Price + (P.Price * (OPP.MarkUp/100)) AS VA' +
        'RCHAR(50)) END AS Price'
      #9#9#9'FROM CompanyOptions.dbo.OptionsProjectPricing P'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions OC ON OC.Projec' +
        'tID = P.ProjectID AND OC.ID = P.ProjectOptionsID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = O' +
        'C.BuilderOptionsID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionI' +
        'D'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.' +
        'ID = O.CategoriesID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.OptionGeneralCategories MG ON ' +
        'MG.ID = AC.GeneralCategoryID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.' +
        'ID = AC.MainCategoryID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.OptionSubCategories SC ON SC.I' +
        'D = AC.SubCategoryID'
      
        #9#9#9#9'INNER JOIN mpcs.dbo.ProductProjects PP ON PP.ID = P.ProjectI' +
        'D'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ProjectOptionsPricingProgram OPP ON' +
        ' OPP.ID = P.ProjectOptionsPricingProgramID'
      
        #9#9#9'WHERE P.ProjectID = '#39'+CAST(@PROJECTID AS VARCHAR(10))+ '#39' AND ' +
        'P.ProjectOptionsPricingProgramID = '#39'+CAST(@PROJECTOPTIONSPRICING' +
        'PROGRAMID AS VARCHAR(10))+'#39') P '#39'  +'
      
        #9#9#39'GROUP BY P.ProjectID, P.ProjectOptionsPricingProgramID, P.Pro' +
        'jectOptionsID,P.OptionCode, P.GeneralCategory, P.MainCategory, P' +
        '.MainSort, P.SubCategory ,P.[Option]'#39' '
      #9'--PRINT @PLANLIST'
      #9'EXEC (@PLANLIST)'
      'END'
      '')
    Left = 184
    Top = 368
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 340
      end
      item
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsRetail: TDataSource
    DataSet = qryRetail
    Left = 184
    Top = 424
  end
  object cmdCopyPricing: TFDCommand
    Connection = dmOptions.conMPCS
    CommandText.Strings = (
      
        'DECLARE @PROJECTOPTIONSPRICINGPROGRAMID INT = :ProjectOptionsPri' +
        'cingProgramID'
      ''
      'DECLARE @PREVIOUSID INT'
      'DECLARE @PROJECTID INT'
      ''
      'DECLARE @TABLE TABLE (ProjectID int,'
      #9'CurrentID int, -- ProjectOptionsPricingProgramID'
      #9'PlanID int,'
      #9'ProjectOptionsID int,'
      #9'Price varchar(20),'
      #9'PrevousID int)'
      ''
      'SET @PROJECTID = '
      #9'(SELECT TOP 1 ProjectID'
      #9' FROM CompanyOptions.dbo.OptionsProjectPricing'
      
        #9' WHERE ProjectOptionsPricingProgramID = @PROJECTOPTIONSPRICINGP' +
        'ROGRAMID)'
      ''
      '--SELECT @PROJECTID'
      ''
      'SELECT @PREVIOUSID = MAX(ProjectOptionsPricingProgramID)'
      'FROM CompanyOptions.dbo.OptionsProjectPricing'
      
        'WHERE ProjectOptionsPricingProgramID < @PROJECTOPTIONSPRICINGPRO' +
        'GRAMID'
      #9'AND ProjectID = @PROJECTID'
      ''
      ''
      'INSERT INTO @TABLE'
      'SELECT ProjectID'
      #9',@PROJECTOPTIONSPRICINGPROGRAMID'
      #9',PlanID'
      #9',ProjectOptionsID'
      #9',Price'
      #9',@PREVIOUSID'
      'FROM CompanyOptions.dbo.OptionsProjectPricing'
      'WHERE ProjectOptionsPricingProgramID = @PREVIOUSID'
      ''
      '--SELECT * FROM @TABLE'
      ''
      'UPDATE CompanyOptions.dbo.OptionsProjectPricing'
      #9'SET Price = T.Price'
      'FROM CompanyOptions.dbo.OptionsProjectPricing P'
      #9'INNER JOIN @TABLE T ON T.ProjectID = P.ProjectID'
      #9#9'AND T.CurrentID = P.ProjectOptionsPricingProgramID'
      #9#9'AND T.PlanID = P.PlanID'
      #9#9'AND T.ProjectOptionsID = P.ProjectOptionsID'
      ''
      '--SELECT P.*, T.*'
      '--FROM CompanyOptions.dbo.OptionsProjectPricing P'
      '--'#9'INNER JOIN @TABLE T ON T.ProjectID = P.ProjectID'
      '--'#9#9'AND T.CurrentID = P.ProjectOptionsPricingProgramID'
      '--'#9#9'AND T.PlanID = P.PlanID'
      '--'#9#9'AND T.ProjectOptionsID = P.ProjectOptionsID'
      '')
    ParamData = <
      item
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 688
    Top = 505
  end
  object qryPreviousPricing: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @PLANID INT = :PlanID'
      
        'DECLARE @PROJECTOPTIONSPRICINGPROGRAMID INT = :ProjectOptionsPri' +
        'cingProgramID'
      ''
      'DECLARE @PREVIOUSID INT'
      ''
      'SELECT @PREVIOUSID = MAX(ProjectOptionsPricingProgramID)'
      'FROM CompanyOptions.dbo.OptionsProjectPricing'
      'WHERE ProjectID = @PROJECTID'
      #9'AND PlanID = @PLANID'
      
        #9'AND ProjectOptionsPricingProgramID <> @PROJECTOPTIONSPRICINGPRO' +
        'GRAMID'
      ''
      'SELECT ID'
      #9',ProjectID'
      #9',Version'
      #9',Comments'
      #9',LoggedDate'
      #9',LoggedBy'
      'FROM mpcs.dbo.ProjectOptionsPricingProgram'
      'WHERE ProjectID = @PROJECTID AND ID = @PREVIOUSID'
      ''
      '')
    Left = 688
    Top = 561
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 313
      end
      item
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdPricing
    PopupMenus = <>
    Left = 72
    Top = 321
  end
  object SaveDialog1: TSaveDialog
    Left = 512
    Top = 361
  end
  object insProjectPlans: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'DECLARE @OPTIONSPRICINGID INT = :OptionsPricingID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      ';WITH periodsales AS ('
      #9'SELECT DISTINCT ProjectID'
      #9#9',ProjectOptionsPricingProgramID'
      #9#9',PlanID'
      #9'FROM [CompanyOptions].[dbo].[OptionsProjectPricing]'
      #9'WHERE ProjectOptionsPricingProgramID = @OPTIONSPRICINGID'
      ')'
      ''
      'MERGE mpcs.dbo.ProjectPlansOptionsPricingProgram  su'
      'USING periodsales sa'
      #9'ON su.OptionsPricingID = sa.ProjectOptionsPricingProgramID'
      ' '
      'WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (ProjectID, PlanID, OptionsPricingID, LoggedDate, Logged' +
        'By)'
      
        #9'VALUES (sa.ProjectID, sa.PlanID, sa.ProjectOptionsPricingProgra' +
        'mID, GETDATE(), @USERID);')
    ParamData = <
      item
        Name = 'OPTIONSPRICINGID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 716
    Top = 390
  end
  object datStructural: TFDQuery
    CachedUpdates = True
    Connection = dmOptions.conMPCS
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      
        'DECLARE @PROJECTOPTIONSPRICINGPROGRAMID INT = :ProjectOptionsPri' +
        'cingProgramID'
      ''
      'DECLARE @COUNT INT = 0'
      ''
      
        'SELECT @COUNT = (SELECT COUNT(*) FROM CompanyOptions.dbo.Options' +
        'ProjectPricing WHERE ProjectID = @PROJECTID AND ProjectOptionsPr' +
        'icingProgramID = @PROJECTOPTIONSPRICINGPROGRAMID)'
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
        ' VARCHAR(10))+'#39' THEN StructuralPrice END) AS ['#39'+CAST(OCP.PlanID ' +
        'AS VARCHAR(10))+'#39']'#39' '
      #9'  FROM CompanyOptions.dbo.OptionsProjectPricing OCP'
      ' '#9#9#9'INNER JOIN mpcs.dbo.ProjectPlans PL ON PL.ID = OCP.PlanID'
      
        #9'  WHERE OCP.ProjectID = @PROJECTID AND OCP.ProjectOptionsPricin' +
        'gProgramID = @PROJECTOPTIONSPRICINGPROGRAMID'
      #9#9'FOR XML PATH('#39#39')'
      #9'),1,1,'#39#39');'
      ''
      #9'SET @PLANLIST = '
      
        #9#9#39'SELECT ROW_NUMBER() OVER (PARTITION BY P.ProjectID ORDER BY P' +
        '.ProjectID) AS RowNumber'
      
        #9#9#9',P.ProjectID,P.ProjectOptionsPricingProgramID,P.ProjectOption' +
        'sID, P.OptionCode,P.GeneralCategory, FORMAT(P.MainSort, '#39#39'00'#39#39') ' +
        '+ '#39#39'-'#39#39'+P.MainCategory AS MainCategory,P.SubCategory, P.[Option]' +
        ', '#39'+ISNULL(@PLANLIST,'#39#39')+'
      #9#9#39'FROM '
      
        #9#9#9'(SELECT P.ProjectID,P.ProjectOptionsPricingProgramID,P.Projec' +
        'tOptionsID,OC.OptionCode,MG.Description AS GeneralCategory, MC.M' +
        'ainSort'
      
        #9#9#9#9',MC.Description AS MainCategory, SC.Description AS SubCatego' +
        'ry, OC.Description AS [Option],P.PlanID,CASE WHEN P.Price = '#39#39'N/' +
        'A'#39#39' THEN '#39#39'N/A'#39#39' ELSE P.StructuralPrice END AS StructuralPrice'
      #9#9#9'FROM CompanyOptions.dbo.OptionsProjectPricing P'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions OC ON OC.Projec' +
        'tID = P.ProjectID AND OC.ID = P.ProjectOptionsID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = O' +
        'C.BuilderOptionsID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionI' +
        'D AND O.MainCategoryID = 1'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.' +
        'ID = O.CategoriesID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.OptionGeneralCategories MG ON ' +
        'MG.ID = AC.GeneralCategoryID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.' +
        'ID = AC.MainCategoryID'
      
        #9#9#9#9'INNER JOIN CompanyOptions.dbo.OptionSubCategories SC ON SC.I' +
        'D = AC.SubCategoryID'
      
        #9#9#9'WHERE P.ProjectID = '#39'+CAST(@PROJECTID AS VARCHAR(10))+ '#39' AND ' +
        'P.ProjectOptionsPricingProgramID = '#39'+CAST(@PROJECTOPTIONSPRICING' +
        'PROGRAMID AS VARCHAR(10))+'#39') P '#39'  +'
      
        #9#9#39'GROUP BY P.ProjectID, P.ProjectOptionsPricingProgramID, P.Pro' +
        'jectOptionsID,P.OptionCode, P.GeneralCategory, P.MainCategory, P' +
        '.MainSort, P.SubCategory ,P.[Option]'#39' '
      #9'--PRINT @PLANLIST'
      #9'EXEC (@PLANLIST)'
      'END'
      '')
    Left = 296
    Top = 368
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end
      item
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsStructural: TDataSource
    DataSet = datStructural
    Left = 296
    Top = 416
  end
  object updStructural: TFDCommand
    Connection = dmOptions.conMPCS
    CommandText.Strings = (
      
        'UPDATE CompanyOptions.dbo.OptionsProjectPricing SET StructuralPr' +
        'ice = :Price'
      'WHERE ProjectID = :ProjectID'
      
        #9'AND ProjectOptionsPricingProgramID = :ProjectOptionsPricingProg' +
        'ramID'
      '    AND PlanID = :PlanID'
      '    AND ProjectOptionsID = :ProjectOptionsID')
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
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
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
        Name = 'PROJECTOPTIONSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 296
    Top = 472
  end
end
