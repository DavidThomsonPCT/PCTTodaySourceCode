object frmRetailPricing: TfrmRetailPricing
  Left = 0
  Top = 0
  Caption = 'View Options Program'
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
      Width = 274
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
      object PCTPrint1: TPCTPrint
        Left = 8
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 47
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnExportExcel: TToolButton
        Left = 55
        Top = 0
        Caption = 'btnExportExcel'
        ImageIndex = 12
        OnClick = btnExportExcelClick
      end
      object ToolButton3: TToolButton
        Left = 94
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 102
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPricing
      end
      object btnExpandAll: TPCTExpandAll
        Left = 141
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPricing
      end
      object ToolButton1: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object ToolButton4: TToolButton
        Left = 188
        Top = 0
        Action = acSave
      end
      object ToolButton5: TToolButton
        Left = 227
        Top = 0
        Action = acCancel
      end
      object ToolButton6: TToolButton
        Left = 266
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 12
        Style = tbsSeparator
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
      DataBinding.DataSource = dsProjectOptionsPricingProgram
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 145
    end
    object cxLabel4: TcxLabel
      Left = 675
      Top = 24
      Caption = 'Comments'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 738
    end
    object mComments: TcxDBMemo
      Left = 744
      Top = 24
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsProjectOptionsPricingProgram
      Properties.ReadOnly = True
      Properties.ScrollBars = ssVertical
      Style.Color = clBtnFace
      TabOrder = 7
      Height = 51
      Width = 345
    end
    object cxLabel5: TcxLabel
      Left = 1107
      Top = 24
      Caption = 'Logged Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 1178
    end
    object cxLabel6: TcxLabel
      Left = 1118
      Top = 53
      Caption = 'Logged By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 9
      AnchorX = 1178
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 1184
      Top = 23
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsProjectOptionsPricingProgram
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 97
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 1184
      Top = 52
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsProjectOptionsPricingProgram
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 97
    end
    object cxLabel7: TcxLabel
      Left = 479
      Top = 52
      Caption = 'Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
      AnchorX = 506
    end
    object cbPlans: TcxImageComboBox
      Left = 512
      Top = 52
      Properties.Items = <>
      Properties.OnChange = cbPlansPropertiesChange
      TabOrder = 13
      Width = 145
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
        OnCustomDrawColumnHeader = tvRetailCustomDrawColumnHeader
      end
      object lvRetail: TcxGridLevel
        Caption = 'Retail Pricing'
        GridView = tvRetail
      end
    end
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 400
    Top = 321
  end
  object dsOptionInfo: TDataSource
    DataSet = qryOptionInfo
    Left = 288
    Top = 376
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
    Left = 288
    Top = 320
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
    Left = 400
    Top = 264
    ParamData = <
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
    Left = 184
    Top = 264
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datRetail: TFDQuery
    BeforePost = datRetailBeforePost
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
        '.ProjectID) AS RowNumber,P.Room,P.ProjectID,P.ProjectOptionsPric' +
        'ingProgramID'
      
        '                   ,P.ProjectOptionsID, P.OptionCode,FORMAT(P.Ge' +
        'neralSort, '#39#39'0'#39#39') + '#39#39' - '#39#39'+P.GeneralCategory AS GeneralCategory' +
        ', FORMAT(P.MainSort, '#39#39'00'#39#39') + '#39#39' - '#39#39'+P.MainCategory AS MainCat' +
        'egory'
      
        #9#9'   ,P.SubCategory,P.[Option],P.ProjectSortOrder, 0 AS Updated,' +
        ' '#39'+ISNULL(@PLANLIST,'#39#39')+'
      #9#9#39'FROM '
      
        #9#9#9'(SELECT P.ProjectID,P.ProjectOptionsPricingProgramID,P.Projec' +
        'tOptionsID,OC.OptionCode,MG.GeneralSort, MG.Description AS Gener' +
        'alCategory, MC.MainSort'
      
        #9#9#9#9',MC.Description AS MainCategory, SC.Description AS SubCatego' +
        'ry, OC.Description AS [Option],P.PlanID, PR.Description AS Room'
      
        '                                ,CASE WHEN P.Price = '#39#39'N/A'#39#39' THE' +
        'N P.Price ELSE CAST(P.Price + (P.Price * (OPP.MarkUp/100)) AS VA' +
        'RCHAR(50)) END AS Price, OC.ProjectOptionSortOrder As ProjectSor' +
        'tOrder'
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
      
        #9#9#9#9'LEFT OUTER JOIN CompanyOptions.dbo.ProjectRooms PR ON PR.ID ' +
        '= OC.ProjectRoomID'
      
        #9#9#9#9'LEFT OUTER JOIN mpcs.dbo.ProjectOptionsPricingProgram OPP ON' +
        ' OPP.ID = P.ProjectOptionsPricingProgramID'
      
        #9#9#9'WHERE P.ProjectID = '#39'+CAST(@PROJECTID AS VARCHAR(10))+ '#39' AND ' +
        'P.ProjectOptionsPricingProgramID = '#39'+CAST(@PROJECTOPTIONSPRICING' +
        'PROGRAMID AS VARCHAR(10))+'#39') P '#39'  +'
      
        #9#9#39'GROUP BY P.Room, P.ProjectID, P.ProjectOptionsPricingProgramI' +
        'D, P.ProjectOptionsID,P.OptionCode, P.GeneralSort, P.GeneralCate' +
        'gory, P.MainCategory, P.MainSort, P.SubCategory ,P.[Option],P.Pr' +
        'ojectSortOrder '#39' '
      #9'--PRINT @PLANLIST'
      #9'EXEC (@PLANLIST)'
      'END'
      '')
    Left = 80
    Top = 288
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 386
      end
      item
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 101
      end>
  end
  object dsRetail: TDataSource
    DataSet = datRetail
    Left = 80
    Top = 344
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdPricing
    PopupMenus = <>
    Left = 72
    Top = 409
  end
  object qryProjectOptionsPricingProgram: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',ProjectID'
      #9',Version'
      #9',Comments'
      #9',LoggedDate'
      #9',LoggedBy'
      'FROM mpcs.dbo.ProjectOptionsPricingProgram'
      'WHERE ID = :ProjectOptionsPricingProgramID')
    Left = 520
    Top = 265
    ParamData = <
      item
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProjectOptionsPricingProgram: TDataSource
    DataSet = qryProjectOptionsPricingProgram
    Left = 520
    Top = 321
  end
  object SaveDialog1: TSaveDialog
    Left = 376
    Top = 417
  end
  object ActionList1: TActionList
    Images = dmOptions.imgList
    OnUpdate = ActionList1Update
    Left = 360
    Top = 8
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 10
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'acCancel'
      Hint = 'Cancel Changes'
      ImageIndex = 11
      OnExecute = acCancelExecute
    end
  end
  object updProjectOptions: TFDCommand
    Connection = dmOptions.conMPCS
    CommandText.Strings = (
      'UPDATE CompanyOptions.dbo.ProjectOptions'
      #9'SET Description = :Description'
      #9#9',ProjectOptionSortOrder = :SortOrder'
      'WHERE ID = :ProjectOptionsID')
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SORTORDER'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTOPTIONSID'
        ParamType = ptInput
      end>
    Left = 176
    Top = 400
  end
end
