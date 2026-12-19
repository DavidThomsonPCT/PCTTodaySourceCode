inherited frmBuilderProgram: TfrmBuilderProgram
  Left = 2104
  Top = 53
  Caption = 'Builder Program'
  ClientHeight = 607
  ClientWidth = 651
  Menu = MainMenu1
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 669
  ExplicitHeight = 668
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 588
    Width = 651
    ExplicitTop = 588
    ExplicitWidth = 651
  end
  object grdBuilderProgram: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 651
    Height = 547
    Align = alClient
    TabOrder = 1
    object tvBuilderProgram: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCellDblClick = tvBuilderProgramCellDblClick
      OnEditing = tvBuilderProgramEditing
      DataController.DataSource = dsProgram
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvBuilderProgramProjectName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvBuilderProgramProjectName
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.ShowEditButtons = gsebAlways
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmBuilderProgram.styOddRow
      OnCustomDrawColumnHeader = tvBuilderProgramCustomDrawColumnHeader
      object tvBuilderProgramID: TcxGridDBColumn
        Caption = 'Program ID'
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBuilderProgramBuilderID: TcxGridDBColumn
        Caption = 'Builder ID'
        DataBinding.FieldName = 'BuilderID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBuilderProgramProjectID: TcxGridDBColumn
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
      object tvBuilderProgramName: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 350
      end
      object tvBuilderProgramProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 110
      end
      object tvBuilderProgramProgramName: TcxGridDBColumn
        Caption = 'Program Name'
        DataBinding.FieldName = 'ProgramName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvBuilderProgramBuilderOptions: TcxGridDBColumn
        Caption = '# of Builder Options'
        DataBinding.FieldName = 'BuilderOptions'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        OnGetCellHint = tvBuilderProgramBuilderOptionsGetCellHint
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBuilderProgramProjectOptions: TcxGridDBColumn
        Caption = '# of Project Options'
        DataBinding.FieldName = 'ProjectOptions'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        OnGetCellHint = tvBuilderProgramProjectOptionsGetCellHint
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBuilderProgramInActiveDate: TcxGridDBColumn
        Caption = 'In Active Date'
        DataBinding.FieldName = 'InActiveDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBuilderProgramInActiveBy: TcxGridDBColumn
        Caption = 'In Active By'
        DataBinding.FieldName = 'InActiveBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvBuilderProgram: TcxGridLevel
      GridView = tvBuilderProgram
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 651
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmBuilderProgram.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdBuilderProgram
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdBuilderProgram
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdBuilderProgram
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdBuilderProgram
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 297
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
    end
    object btnNewBuilderProgram: TButton
      Left = 360
      Top = 7
      Width = 121
      Height = 25
      Caption = 'New Builder Program'
      TabOrder = 1
      OnClick = btnNewBuilderProgramClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 346
    Top = 108
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 383
    Top = 108
  end
  inherited tmrCheckUpdate: TTimer
    Left = 310
    Top = 108
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 419
    Top = 108
  end
  object dsProgram: TDataSource
    DataSet = qryProgram
    Left = 40
    Top = 256
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 456
    Top = 108
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdBuilderProgram
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45768.430428703700000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 400
    Top = 200
  end
  object qryProgram: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT BP.ID'
      #9',BP.Description AS ProgramName'
      #9',BP.BuilderID'
      #9',BP.InActiveDate'
      #9',BP.InActiveBy'
      #9',B.Name AS Builder'
      #9',PP.ID AS ProjectID'
      #9',PP.ProjectName'
      #9',(SELECT COUNT(*) '
      #9'  FROM CompanyOptions.dbo.BuilderOptions BO'
      #9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID' +
        ' = O.CategoriesID'
      
        #9'  WHERE O.InactiveDate IS NULL AND BO.ProgramID = BP.ID) AS Bui' +
        'lderOptions'
      #9',(SELECT COUNT(*) '
      #9'  FROM CompanyOptions.dbo.BuilderOptions BO'
      #9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID' +
        ' = O.CategoriesID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.BuilderO' +
        'ptionsID = BO.ID'
      
        #9'  WHERE O.InactiveDate IS NULL AND BO.ProgramID = BP.ID AND PO.' +
        'ProjectID = PP.ID) AS ProjectOptions'
      'FROM CompanyOptions.dbo.BuilderProgram BP'
      #9'INNER JOIN mpcs.dbo.Contractor B ON B.ID = BP.BuilderID'
      
        #9'LEFt OUTER JOIN mpcs.dbo.ProductProjects PP ON PP.OptionsProgra' +
        'mID = BP.ID')
    Left = 40
    Top = 192
  end
  object MainMenu1: TMainMenu
    Left = 200
    Top = 112
    object Modules1: TMenuItem
      Caption = 'Modules'
      object SimpleMaintenance1: TMenuItem
        Caption = 'New Program'
      end
      object BuilderWoodFinishandDoorStyles1: TMenuItem
        Caption = 'Builder Wood/Finish and Door Styles'
        OnClick = BuilderWoodFinishandDoorStyles1Click
      end
    end
  end
  object pmPeriod: TPopupMenu
    Left = 120
    Top = 218
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
    end
    object MenuItem1: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdBuilderProgram
    PopupMenus = <>
    Left = 296
    Top = 225
  end
  object cmdCopyOptionsChoices: TFDCommand
    Connection = dmBuilderProgram.conMPCS
    CommandText.Strings = (
      'DECLARE @PROGRAMID INT = :ProgramID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @PROJECTID INT = :ProjectID '
      ''
      '-- *********************************************** --'
      '-- Copy Builder/Program Options to Project Options'
      '-- *********************************************** --'
      ';WITH programOptions AS ('
      #9'SELECT '
      #9#9'BO.ID AS BuilderOptionsID'
      #9#9',PP.ID AS ProjectID'
      #9#9',AC.ID AS CategoriesID'
      #9#9',AC.GeneralCategoryID'
      #9#9',AC.MainCategoryID'
      #9#9',AC.SubCategoryID'
      #9#9',BO.BuilderSubCategoryID'
      #9#9',BO.OptionCode'
      #9#9',BO.Description'
      #9#9',@USERID AS LoggedBy'
      #9#9',GETDATE() AS LoggedDate'
      #9'FROM CompanyOptions.dbo.BuilderOptions BO'
      #9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID' +
        ' = O.CategoriesID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderProgram P ON P.ID = BO.Pr' +
        'ogramID'
      
        #9#9'INNER JOIN mpcs.dbo.ProductProjects PP ON PP.OptionsProgramID ' +
        '= P.ID'
      #9'WHERE ProgramID = @PROGRAMID)'
      ''
      ' MERGE CompanyOptions.dbo.ProjectOptions su'
      ' USING programOptions sa'
      
        #9'ON su.BuilderOptionsID = sa.BuilderOptionsID AND su.ProjectID =' +
        ' sa.ProjectID'
      ' WHEN MATCHED '
      #9'THEN'
      #9#9'UPDATE'
      #9#9'SET su.ProjectID = sa.ProjectID'
      #9#9#9',su.BuilderOptionsID = sa.BuilderOptionsID'
      #9#9#9',su.CategoriesID = sa.CategoriesID'
      #9#9#9',su.GeneralCategoryID = sa.GeneralCategoryID'
      #9#9#9',su.MainCategoryID = sa.MainCategoryID'
      #9#9#9',su.OptionsSubCategoryID = sa.SubCategoryID'
      #9#9#9',su.BuilderSubCategoryID = sa.BuilderSubCategoryID'
      #9#9#9',su.OptionCode = sa.OptionCode'
      #9#9#9',su.Description = sa.Description'
      #9#9#9',su.LoggedBy = sa.LoggedBy'
      #9#9#9',su.LoggedDate = sa.LoggedDate'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (BuilderOptionsID, ProjectID, CategoriesID, GeneralCateg' +
        'oryID, MainCategoryID, OptionsSubCategoryID, BuilderSubCategoryI' +
        'D, OptionCode, Description, LoggedBy, LoggedDate)'
      
        #9'VALUES (sa.BuilderOptionsID, sa.ProjectID, sa.CategoriesID, sa.' +
        'GeneralCategoryID, sa.MainCategoryID, sa.SubCategoryID, sa.Build' +
        'erSubCategoryID, sa.OptionCode, sa.Description, sa.LoggedBy, sa.' +
        'LoggedDate);'
      ''
      '-- *********************************************** --'
      ''
      '-- *********************************************** --'
      '-- Copy Builder/Program Option Choices to Project Option Choices'
      '-- *********************************************** --'
      ''
      ';WITH programFinishes AS ('
      
        #9'SELECT O.ID AS BuilderOptionsID, C.WoodTypeID, C.FinishID, @PRO' +
        'JECTID AS ProjectID'
      #9'FROM CompanyOptions.dbo.BuilderOptions O'
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderFinishChoices1 C ON C.Bui' +
        'lderOptionsID = O.ID'
      #9'WHERE O.ProgramID = @PROGRAMID)'
      ''
      'MERGE CompanyOptions.dbo.ProjectFinishChoices1 su'
      'USING programFinishes sa '
      
        #9'ON su.ProjectID = sa.ProjectID AND su.BuilderOptionsID = sa.Bui' +
        'lderOptionsID AND su.WoodTypeID = sa.WoodTypeID AND su.FinishID ' +
        '= sa.FinishID'
      ''
      'WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (ProjectID, BuilderOptionsID, WoodTypeID, FinishID)'
      
        #9'VALUES (sa.ProjectID, sa.BuilderOptionsID, sa.WoodTypeID, sa.Fi' +
        'nishID);'
      ''
      ';WITH programFinishes AS ('
      
        #9'SELECT O.ID AS BuilderOptionsID, @PROJECTID AS ProjectID, C.Doo' +
        'rStyleID'
      #9'FROM CompanyOptions.dbo.BuilderOptions O'
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderFinishChoices2 C ON C.Bui' +
        'lderOptionsID = O.ID'
      #9'WHERE O.ProgramID = @PROGRAMID)'
      ''
      'MERGE CompanyOptions.dbo.ProjectFinishChoices2 su'
      'USING programFinishes sa '
      
        #9'ON su.ProjectID = sa.ProjectID AND su.BuilderOptionsID = sa.Bui' +
        'lderOptionsID AND su.DoorStyleID = sa.DoorStyleID'
      ''
      'WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (ProjectID, BuilderOptionsID, DoorStyleID)'
      #9'VALUES (sa.ProjectID, sa.BuilderOptionsID, sa.DoorStyleID);'
      ''
      ';WITH programFinishes AS ('
      
        #9'SELECT @PROJECTID AS ProjectID, O.ID AS BuilderOptionsID, C.Sty' +
        'leID,  C.SizeID,  C.CenterID'
      #9'FROM CompanyOptions.dbo.BuilderOptions O'
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderHardwareChoices1 C ON C.B' +
        'uilderOptionsID = O.ID'
      #9'WHERE O.ProgramID = @PROGRAMID)'
      ''
      'MERGE CompanyOptions.dbo.ProjectHardwareChoices1 su'
      'USING programFinishes sa '
      
        #9'ON su.ProjectID = sa.ProjectID AND su.BuilderOptionsID = sa.Bui' +
        'lderOptionsID AND su.StyleID = sa.StyleID AND su.SizeID = sa.Siz' +
        'eID AND su.CenterID = sa.CenterID'
      ''
      'WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (ProjectID, BuilderOptionsID, StyleID, SizeID, CenterID)'
      
        #9'VALUES (sa.ProjectID, sa.BuilderOptionsID, sa.StyleID, sa.SizeI' +
        'D, sa.CenterID);'
      ''
      ';WITH programFinishes AS ('
      
        #9'SELECT @PROJECTID AS ProjectID, O.ID AS BuilderOptionsID, C.Fin' +
        'ishID'
      #9'FROM CompanyOptions.dbo.BuilderOptions O'
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderHardwareChoices2 C ON C.B' +
        'uilderOptionsID = O.ID'
      #9'WHERE O.ProgramID = @PROGRAMID)'
      ''
      'MERGE CompanyOptions.dbo.ProjectHardwareChoices2 su'
      'USING programFinishes sa '
      
        #9'ON su.ProjectID = sa.ProjectID AND su.BuilderOptionsID = sa.Bui' +
        'lderOptionsID AND su.FinishID = sa.FinishID'
      ''
      'WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (ProjectID, BuilderOptionsID, FinishID)'
      #9'VALUES (sa.ProjectID, sa.BuilderOptionsID, sa.FinishID);'
      ''
      '-- *********************************************** --'
      '')
    ParamData = <
      item
        Name = 'PROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 136
    Top = 355
  end
  object updProgramID: TFDCommand
    Connection = dmBuilderProgram.conMPCS
    CommandText.Strings = (
      'UPDATE ProductProjects SET OptionsProgramID = :ProgramID'
      'WHERE ID = :ProjectID')
    ParamData = <
      item
        Name = 'PROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 136
    Top = 296
  end
  object qryBuilderProgram: TFDQuery
    Connection = dmBuilderProgram.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT BP.ID'
      #9',BP.Description AS ProgramName'
      #9',BP.BuilderID'
      #9',BP.InActiveDate'
      #9',BP.InActiveBy'
      #9',B.Name AS Builder'
      #9',PP.ID AS ProjectID'
      #9',PP.ProjectName'
      #9',(SELECT COUNT(*) '
      #9'  FROM CompanyOptions.dbo.BuilderOptions BO'
      #9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID' +
        ' = O.CategoriesID'
      
        #9'  WHERE O.InactiveDate IS NULL AND BO.ProgramID = BP.ID) AS Bui' +
        'lderOptions'
      #9',(SELECT COUNT(*) '
      #9'  FROM CompanyOptions.dbo.BuilderOptions BO'
      #9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID' +
        ' = O.CategoriesID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.BuilderO' +
        'ptionsID = BO.ID'
      
        #9'  WHERE O.InactiveDate IS NULL AND BO.ProgramID = BP.ID AND PO.' +
        'ProjectID = PP.ID) AS ProjectOptions'
      'FROM CompanyOptions.dbo.BuilderProgram BP'
      #9'INNER JOIN mpcs.dbo.Contractor B ON B.ID = BP.BuilderID'
      
        #9'INNER JOIN mpcs.dbo.ProductProjects PP ON PP.OptionsProgramID =' +
        ' BP.ID'
      ' WHERE BP.BuilderID = :BuilderID')
    Left = 184
    Top = 184
    ParamData = <
      item
        Name = 'BUILDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
