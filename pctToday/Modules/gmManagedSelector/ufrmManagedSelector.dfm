inherited frmManagedSelector: TfrmManagedSelector
  Left = 2104
  Top = 53
  Caption = 'Managed Selector'
  ClientHeight = 627
  ClientWidth = 820
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 608
    Width = 820
    ExplicitWidth = 808
  end
  object grdManagedSelector: TcxGrid [1]
    Left = 0
    Top = 115
    Width = 820
    Height = 493
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 808
    object tvManagedSelector: TcxGridDBTableView
      OnDblClick = tvManagedSelectorDblClick
      OnEditing = tvManagedSelectorEditing
      DataController.DataSource = dsResults
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvManagedSelectorJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmManagedSelector.styOddRow
      OnCustomDrawColumnHeader = tvManagedSelectorCustomDrawColumnHeader
      object tvManagedSelectorID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvManagedSelectorJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvManagedSelectorBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvManagedSelectorProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvManagedSelectorLot_Num: TcxGridDBColumn
        Caption = 'Lot#'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvManagedSelectorCustomer: TcxGridDBColumn
        DataBinding.FieldName = 'Customer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvManagedSelectorLotStatus: TcxGridDBColumn
        Caption = 'Lot Status'
        DataBinding.FieldName = 'LotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvManagedSelectorNumberofVersions: TcxGridDBColumn
        Caption = '# of Versions'
        DataBinding.FieldName = 'NumberofVersions'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvManagedSelectorProjectOptions: TcxGridDBColumn
        Caption = '# of Project Options'
        DataBinding.FieldName = 'ProjectOptions'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
    end
    object lvManagedSelector: TcxGridLevel
      GridView = tvManagedSelector
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 820
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 808
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmManagedSelector.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdManagedSelector
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdManagedSelector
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
        GridLink = grdManagedSelector
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdManagedSelector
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
  end
  object pnlSearch: TJvCaptionPanel [3]
    Left = 0
    Top = 41
    Width = 820
    Height = 74
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Search'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitWidth = 808
    object cxLabel1: TcxLabel
      Left = 25
      Top = 20
      Caption = 'Job #'
      TabOrder = 0
    end
    object cxLabel2: TcxLabel
      Left = 126
      Top = 20
      Caption = 'Builder'
      TabOrder = 1
    end
    object cxLabel3: TcxLabel
      Left = 248
      Top = 20
      Caption = 'Project Name'
      TabOrder = 2
    end
    object cxLabel4: TcxLabel
      Left = 387
      Top = 20
      Caption = 'Lot #'
      TabOrder = 3
    end
    object cxLabel5: TcxLabel
      Left = 451
      Top = 20
      Caption = 'Customer Name'
      TabOrder = 4
    end
    object edtJobNum: TcxTextEdit
      Left = 8
      Top = 38
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      OnKeyDown = edtJobNumKeyDown
      Width = 65
    end
    object edtLotNumber: TcxTextEdit
      Left = 373
      Top = 38
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      OnKeyDown = edtJobNumKeyDown
      Width = 55
    end
    object edtCustomerName: TcxTextEdit
      Left = 430
      Top = 38
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      OnKeyDown = edtJobNumKeyDown
      Width = 147
    end
    object btnSearch: TcxButton
      Left = 588
      Top = 36
      Width = 75
      Height = 23
      Caption = 'Search'
      TabOrder = 10
      OnClick = btnSearchClick
    end
    object cbBuilder: TcxComboBox
      Left = 75
      Top = 38
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.OnCloseUp = cbBuilderPropertiesCloseUp
      TabOrder = 6
      OnKeyDown = edtJobNumKeyDown
      Width = 148
    end
    object cbProjectName: TcxComboBox
      Left = 224
      Top = 38
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.OnCloseUp = cbProjectNamePropertiesCloseUp
      TabOrder = 7
      OnKeyDown = edtJobNumKeyDown
      Width = 147
    end
    object btnClear: TBitBtn
      Left = 665
      Top = 35
      Width = 20
      Height = 25
      ImageIndex = 12
      Images = dmManagedSelector.ButtonImageList
      TabOrder = 11
      OnClick = btnClearClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 418
    Top = 65532
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 455
    Top = 65532
  end
  inherited tmrCheckUpdate: TTimer
    Left = 382
    Top = 65532
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 491
    Top = 65532
  end
  object dsResults: TDataSource
    DataSet = qryResults
    Left = 112
    Top = 352
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 112
    Top = 232
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 528
    Top = 65532
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdManagedSelector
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
      ReportDocument.CreationDate = 45287.601956111110000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 224
    Top = 200
  end
  object qryResults: TFDQuery
    Connection = dmManagedSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBNUM VARCHAR(20) = :Jobnum'
      'DECLARE @BUILDER VARCHAR(150) = :Builder'
      'DECLARE @PROJECTNAME VARCHAR(150) = :ProjectName'
      'DECLARE @LOTNUMBER VARCHAR(20) = :LotNumber'
      'DECLARE @CUSTOMER VARCHAR(150) = :Customer'
      ''
      'DECLARE @WHERETABLE TABLE (WhereRecord VARCHAR(MAX))'
      'DECLARE @WHERELIST VARCHAR(MAX)'
      'DECLARE @SQL VARCHAR(MAX)'
      ''
      'SET @JOBNUM = '#39'%'#39'+ISNULL(@JOBNUM,'#39#39')+'#39'%'#39
      'IF @JOBNUM <> '#39'%%'#39
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'JD.JobNum LIKE '#39#39#39'+@JOBNUM+'#39#39#39 +
        #39')'
      'END'
      ''
      'SET @BUILDER = '#39'%'#39'+ISNULL(@BUILDER,'#39#39')+'#39'%'#39
      'IF @BUILDER <> '#39'%%'#39
      'BEGIN'
      #9'INSERT INTO @WHERETABLE VALUES ('#39'B.Name LIKE '#39#39#39'+@BUILDER+'#39#39#39#39')'
      'END'
      ''
      'SET @PROJECTNAME = '#39'%'#39'+ISNULL(@PROJECTNAME,'#39#39')+'#39'%'#39
      'IF @PROJECTNAME <> '#39'%%'#39
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'P.ProjectName LIKE '#39#39#39'+@PROJEC' +
        'TNAME+'#39#39#39#39')'
      'END'
      ''
      'SET @LOTNUMBER = '#39'%'#39'+ISNULL(@LOTNUMBER,'#39#39')+'#39'%'#39
      'IF @LOTNUMBER <> '#39'%%'#39
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'JD.Lot_Num LIKE '#39#39#39'+@LOTNUMBER' +
        '+'#39#39#39#39')'
      'END'
      ''
      'SET @CUSTOMER = '#39'%'#39'+ISNULL(@CUSTOMER,'#39#39')+'#39'%'#39
      'IF @CUSTOMER <> '#39'%%'#39
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'JD.Owner LIKE '#39#39#39'+@CUSTOMER+'#39#39 +
        #39#39')'
      'END'
      ''
      'SET @SQL = '
      #9#39'SELECT '
      #9#9'JD.ID'
      
        #9#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum'#9'AS VARCHAR(10)' +
        ') ELSE CAST(JD.JobNum'#9'AS VARCHAR(10))+'#39#39'-'#39#39'+ JD.Part END AS JobN' +
        'um'
      #9#9',B.Name AS Builder'
      #9#9',P.ProjectName'
      #9#9',JD.Lot_Num'
      #9#9',JD.Owner AS Customer'
      #9#9',JD.SpecHomeID'
      #9#9',SH.Description AS LotStatus'
      
        #9#9',(SELECT COUNT(*) FROM CompanyOptions.dbo.LotSelectionVersions' +
        ' WHERE JobID = JD.ID) AS NumberofVersions'
      #9#9',(SELECT COUNT(PO.ID) '
      #9#9#9'FROM CompanyOptions.dbo.ProjectOptions PO'
      #9#9'  WHERE PO.ProjectID = JD.ProjectID) AS ProjectOptions'
      #9'FROM mpcs.dbo.PCJobData JD'
      #9#9'INNER JOIN mpcs.dbo.Contractor B ON B.ID = JD.ContractorID'
      
        #9#9'INNER JOIN mpcs.dbo.ProductProjects P ON P.ID = JD.ProjectID A' +
        'ND P.ManagedSelfManaged = '#39#39'Managed'#39#39
      #9#9'LEFT OUTER JOIN mpcs.dbo.SpecHome SH ON SH.ID = JD.SpecHomeID'
      #9'WHERE (LEN(JD.Part) = 0 OR JD.SplitPart = '#39#39'A'#39#39') '#39
      ''
      #9'SELECT @WHERELIST = '#39#39
      #9'SELECT @WHERELIST = CASE @WHERELIST'
      #9#9'WHEN '#39#39' THEN ISNULL(WhereRecord, '#39#39')'
      #9#9'ELSE @WHERELIST + '#39' AND '#39' + ISNULL(WhereRecord, '#39#39')'
      #9#9'END'
      #9'FROM @WHERETABLE'
      ''
      ''
      #9'IF LEN(@WHERELIST) > 0'
      #9'BEGIN'
      #9#9'SET @SQL = @SQL +CHAR(13)+ '#39' AND '#39' + @WHERELIST ;'
      #9'END'
      ''
      #9'--PRINT @SQL'
      #9'EXEC (@SQL)')
    Left = 112
    Top = 296
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BUILDER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTNAME'
        DataType = ftString
        ParamType = ptInput
        Value = 'Cedar'
      end
      item
        Name = 'LOTNUMBER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CUSTOMER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdManagedSelector
    PopupMenus = <>
    Left = 432
    Top = 289
  end
  object qryBuilder: TFDQuery
    Connection = dmManagedSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT C.Name AS Builder'
      'FROM ProductProjects PP'
      
        #9'INNER JOIN (SELECT ProjectID, ContractorID FROM PCJobData) JD O' +
        'N JD.ProjectID = PP.ID'
      #9'INNER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE PP.ManagedSelfManaged = '#39'Managed'#39
      'ORDER BY C.Name')
    Left = 208
    Top = 344
  end
  object qryProjectName: TFDQuery
    Connection = dmManagedSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT PP.ProjectName'
      'FROM mpcs.dbo.ProductProjects PP'
      #9'INNER JOIN mpcs.dbo.Contractor B ON B.ID = PP.BuilderID'
      'WHERE PP.ManagedSelfManaged = '#39'Managed'#39
      #9'AND B.Name = :BuilderName'#9
      'ORDER BY PP.ProjectName'
      '')
    Left = 208
    Top = 408
    ParamData = <
      item
        Name = 'BUILDERNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
