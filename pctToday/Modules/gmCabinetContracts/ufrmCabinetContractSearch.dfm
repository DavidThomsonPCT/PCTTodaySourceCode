inherited frmCabinetContractSearch: TfrmCabinetContractSearch
  Left = 2104
  Top = 53
  Caption = 'Cabinet Contract Job Search'
  ClientHeight = 607
  ClientWidth = 1010
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1028
  ExplicitHeight = 648
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 588
    Width = 1010
    ExplicitTop = 588
    ExplicitWidth = 1008
  end
  object grdSearchResults: TcxGrid [1]
    Left = 0
    Top = 124
    Width = 1010
    Height = 464
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1008
    object tvSearchResults: TcxGridDBTableView
      OnDblClick = tvSearchResultsDblClick
      OnEditing = tvSearchResultsEditing
      DataController.DataSource = dsSearch
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSearchResultsJobNum
        end
        item
          Format = ',0'
          Kind = skSum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCabinetContract.styOddRow
      OnCustomDrawColumnHeader = tvSearchResultsCustomDrawColumnHeader
      object tvSearchResultsJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSearchResultsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSearchResultsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSearchResultsBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 222
      end
      object tvSearchResultsProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 222
      end
      object tvSearchResultsLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSearchResultsOwner: TcxGridDBColumn
        Caption = 'Customer'
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 154
      end
      object tvSearchResultsVersionsCount: TcxGridDBColumn
        Caption = '# of Versions'
        DataBinding.FieldName = 'VersionsCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSearchResultsProjectOptions: TcxGridDBColumn
        Caption = '# of Project Options'
        DataBinding.FieldName = 'ProjectOptions'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSearchResultsSpecHome: TcxGridDBColumn
        Caption = 'Lot Status'
        DataBinding.FieldName = 'SpecHome'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSearchResultsProjectID: TcxGridDBColumn
        Caption = 'Project ID'
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSearchResultsPlanID: TcxGridDBColumn
        Caption = 'Plan ID'
        DataBinding.FieldName = 'PlanID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSearchResultsContractAddendumID: TcxGridDBColumn
        Caption = 'Contract Addendum ID'
        DataBinding.FieldName = 'ContractAddendumID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvSearchResults: TcxGridLevel
      GridView = tvSearchResults
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1010
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1008
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmCabinetContract.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSearchResults
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSearchResults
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
        GridLink = grdSearchResults
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSearchResults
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
  object JvCaptionPanel1: TJvCaptionPanel [3]
    Left = 0
    Top = 41
    Width = 1010
    Height = 83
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
    ExplicitWidth = 1008
    object edtJobNum: TcxTextEdit
      Left = 3
      Top = 42
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      OnExit = edtJobNumExit
      OnKeyDown = edtJobNumKeyDown
      Width = 67
    end
    object edtLotNum: TcxTextEdit
      Left = 514
      Top = 42
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      OnExit = edtJobNumExit
      OnKeyDown = edtJobNumKeyDown
      Width = 105
    end
    object edtCustomerName: TcxTextEdit
      Left = 624
      Top = 42
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      OnExit = edtJobNumExit
      OnKeyDown = edtJobNumKeyDown
      Width = 150
    end
    object cbBuilder: TcxLookupComboBox
      Left = 75
      Top = 42
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBuillders
      Properties.OnCloseUp = cbBuilderPropertiesCloseUp
      TabOrder = 3
      Width = 215
    end
    object cbProjectName: TcxLookupComboBox
      Left = 294
      Top = 42
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProjectName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProjects
      Properties.OnCloseUp = cbBuilderPropertiesCloseUp
      TabOrder = 4
      Width = 215
    end
    object btnSearch: TcxButton
      Left = 799
      Top = 40
      Width = 58
      Height = 25
      Caption = 'Search'
      TabOrder = 5
      OnClick = btnSearchClick
    end
    object btnClear: TcxButton
      Left = 880
      Top = 40
      Width = 25
      Height = 25
      OptionsImage.ImageIndex = 0
      OptionsImage.Images = cxImageList1
      TabOrder = 6
      OnClick = btnClearClick
    end
    object cxLabel1: TcxLabel
      Left = 25
      Top = 23
      Caption = 'Job#'
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      AnchorX = 40
    end
    object cxLabel2: TcxLabel
      Left = 162
      Top = 21
      Caption = 'Builder'
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      AnchorX = 180
    end
    object cxLabel3: TcxLabel
      Left = 368
      Top = 21
      Caption = 'Project Name'
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      AnchorX = 402
    end
    object cxLabel4: TcxLabel
      Left = 549
      Top = 21
      Caption = 'Lot #'
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      AnchorX = 564
    end
    object cxLabel5: TcxLabel
      Left = 658
      Top = 21
      Caption = 'Customer Name'
      Properties.Alignment.Horz = taCenter
      TabOrder = 11
      AnchorX = 698
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 452
    Top = 0
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 490
    Top = 0
  end
  inherited tmrCheckUpdate: TTimer
    Left = 414
    Top = 0
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 528
    Top = 0
  end
  object dsSearch: TDataSource
    DataSet = qrySearch
    Left = 112
    Top = 352
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 376
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 566
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdSearchResults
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
      ReportDocument.CreationDate = 45590.559822488420000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 642
  end
  object qrySearch: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBNUM VARCHAR(50) = :JobNum'
      'DECLARE @BUILDER VARCHAR(250) = :Builder'
      'DECLARE @PROJETCNAME VARCHAR(250) = :ProjectName'
      'DECLARE @LOTNUM VARCHAR(50) = :LotNum'
      'DECLARE @CUSTOMERNAME VARCHAR(250) = :CustomerName'
      ''
      'DECLARE @SQL VARCHAR(MAX)'
      'DECLARE @WHERETABLE TABLE (WhereRecord VARCHAR(MAX))'
      'DECLARE @WHERELIST VARCHAR(MAX)'
      ''
      'SET @SQL = '
      #9#39'SELECT JD.ID AS JobID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Owner'
      #9#9',C.Name AS Builder'
      #9#9',P.ProjectName'
      #9#9',JD.Lot_Num'
      #9#9',JD.ProjectID'
      
        #9#9',(SELECT COUNT(*) FROM CompanyOptions.dbo.LotSelectionVersions' +
        ' WHERE JobID = JD.ID) AS VersionsCount'
      
        #9#9',(SELECT COUNT(*) FROM CompanyOptions.dbo.ProjectOptions WHERE' +
        ' ProjectID = JD.ProjectID) AS ProjectOptions'
      #9#9',SH.Description AS SpecHome'
      #9#9',PD.PlanID'
      #9#9',PSH.ContractAddendumID'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      
        #9#9'LEFT OUTER JOIN PCOProjectStakeHolders PSH ON PSH.ProjectID = ' +
        'JD.ProjectID AND PSH.PCOID = PD.PCOID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9#9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9#9'LEFT OUTER JOIN SpecHome SH ON SH.ID = JD.SpecHomeID '#39
      '   '
      'IF LEN(@JOBNUM) > 0'
      'BEGIN'
      #9'INSERT INTO @WHERETABLE VALUES ('#39'JD.JobNum = '#39#39#39'+@JOBNUM+'#39#39#39#39')'
      'END'
      ''
      'IF LEN(@BUILDER) > 0'
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'C.Name LIKE '#39#39'%'#39'+@BUILDER+'#39'%'#39#39 +
        #39')'
      'END'
      ''
      'IF LEN(@PROJETCNAME) > 0'
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'P.ProjectName LIKE '#39#39'%'#39'+@PROJE' +
        'TCNAME+'#39'%'#39#39#39')'
      'END'
      ''
      'IF LEN(@CUSTOMERNAME) > 0'
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'JD.Owner LIKE '#39#39'%'#39'+@CUSTOMERNA' +
        'ME+'#39'%'#39#39#39')'
      'END'
      ''
      'IF LEN(@LOTNUM) > 0'
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'CJD.Lot_Num LIKE '#39#39#39'+@LOTNUM+'#39 +
        #39#39#39')'
      'END'
      ''
      'SELECT @WHERELIST = '#39#39
      'SELECT @WHERELIST = CASE @WHERELIST'
      #9'WHEN '#39#39' THEN ISNULL(WhereRecord, '#39#39')'
      #9'ELSE @WHERELIST + '#39' AND '#39' + ISNULL(WhereRecord, '#39#39')'
      #9'END'
      'FROM @WHERETABLE'
      ''
      'IF LEN(@WHERELIST) > 0'
      'BEGIN'
      #9'SET @SQL = @SQL +CHAR(13)+ '#39' WHERE '#39' + @WHERELIST ;'
      'END'
      ''
      'EXEC (@SQL)')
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
        Value = Null
      end
      item
        Name = 'LOTNUM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CUSTOMERNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdSearchResults
    PopupMenus = <>
    Left = 604
  end
  object cxImageList1: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    Left = 680
    Bitmap = {
      494C010101000800040010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000021A08083B89141494D71B1BCAFB1B1BCBFC141496D808083E8C0000
      021D000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000303
      19591919BCF21B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1919
      BFF403031C5F0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000030318571B1B
      CFFE1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF1B1BCFFE03031C5F00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000001181818BAF11B1B
      D1FF0101083505052B751B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF0606317D0000
      062D1B1BD1FF1919BFF40000021D000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000070737841B1BD1FF1B1B
      D1FF08083D8B0000000005052B741B1BD1FF1B1BD1FF0606307C000000000707
      37841B1BD1FF1B1BD1FF08083E8C000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000012128BD01B1BD1FF1B1B
      D1FF1B1BD1FF08083D8B0000000005052B740606307C00000000070737841B1B
      D1FF1B1BD1FF1B1BD1FF141496D8000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001919BFF41B1BD1FF1B1B
      D1FF1B1BD1FF1B1BD1FF08083D8B0000000000000000070737841B1BD1FF1B1B
      D1FF1B1BD1FF1B1BD1FF1B1BCBFC000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001919BEF41B1BD1FF1B1B
      D1FF1B1BD1FF1B1BD1FF0606307C000000000000000005052B741B1BD1FF1B1B
      D1FF1B1BD1FF1B1BD1FF1B1BCAFB000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000121289CF1B1BD1FF1B1B
      D1FF1B1BD1FF0606307C000000000707378408083D8B0000000005052B741B1B
      D1FF1B1BD1FF1B1BD1FF141494D7000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000070735811B1BD1FF1B1B
      D1FF0606327D00000000070737841B1BD1FF1B1BD1FF08083D8B000000000505
      2B751B1BD1FF1B1BD1FF08083B89000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000001161818B7EF1B1B
      D1FF01010B3C070737841B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF08083D8B0101
      08351B1BD1FF1919BCF20000021A000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000020215521B1B
      CDFD1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1B
      D1FF1B1BCFFE0303195900000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000202
      15521818B7EF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1B1BD1FF1818
      BAF1030318570000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000011607073581121289CF1919BDF31919BFF412128BD0070737840000
      0118000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
    DesignInfo = 680
    ImageInfo = <
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
          462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
          617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
          2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
          77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
          22307078222076696577426F783D2230203020333220333222207374796C653D
          22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
          3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
          303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
          63653D227072657365727665223E2E59656C6C6F777B66696C6C3A2346464231
          31353B7D262331333B262331303B2623393B2E5265647B66696C6C3A23443131
          4331433B7D262331333B262331303B2623393B2E426C75657B66696C6C3A2331
          31373744373B7D262331333B262331303B2623393B2E477265656E7B66696C6C
          3A233033394332333B7D262331333B262331303B2623393B2E426C61636B7B66
          696C6C3A233732373237323B7D262331333B262331303B2623393B2E57686974
          657B66696C6C3A234646464646463B7D262331333B262331303B2623393B2E73
          74307B6F7061636974793A302E353B7D262331333B262331303B2623393B2E73
          74317B646973706C61793A6E6F6E653B7D262331333B262331303B2623393B2E
          7374327B646973706C61793A696E6C696E653B66696C6C3A233033394332333B
          7D262331333B262331303B2623393B2E7374337B646973706C61793A696E6C69
          6E653B66696C6C3A234431314331433B7D262331333B262331303B2623393B2E
          7374347B646973706C61793A696E6C696E653B66696C6C3A233732373237323B
          7D3C2F7374796C653E0D0A3C672069643D22436C6F7365223E0D0A09093C7061
          746820636C6173733D225265642220643D224D31362C3243382E332C322C322C
          382E332C322C313673362E332C31342C31342C31347331342D362E332C31342D
          31345332332E372C322C31362C327A204D32332E372C32312E3763302E342C30
          2E342C302E342C312C302C312E346C2D302E362C302E3620202623393B262339
          3B632D302E342C302E342D312C302E342D312E342C304C31362C31386C2D352E
          372C352E37632D302E342C302E342D312C302E342D312E342C306C2D302E362D
          302E36632D302E342D302E342D302E342D312C302D312E344C31342C31366C2D
          352E372D352E37632D302E342D302E342D302E342D312C302D312E3420202623
          393B2623393B6C302E362D302E3663302E342D302E342C312D302E342C312E34
          2C304C31362C31346C352E372D352E3763302E342D302E342C312D302E342C31
          2E342C306C302E362C302E3663302E342C302E342C302E342C312C302C312E34
          4C31382C31364C32332E372C32312E377A222F3E0D0A093C2F673E0D0A3C2F73
          76673E0D0A}
        FileName = 'SVG Images\Actions\Close.svg'
        Keywords = 'Actions;Close'
      end>
  end
  object qryBuilders: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT C.ID, C.Name'
      'FROM Contractor C'
      
        '        INNER JOIN (SELECT DISTINCT ContractorID FROM PCJobData)' +
        ' JD ON JD.ContractorID = C.ID'
      'ORDER BY C.Name')
    Left = 354
    Top = 290
  end
  object qryProjects: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, ProjectName'
      'FROM ProductProjects'
      'ORDER BY ProjectName')
    Left = 352
    Top = 352
  end
  object dsBuillders: TDataSource
    DataSet = qryBuilders
    Left = 384
    Top = 290
  end
  object dsProjects: TDataSource
    DataSet = qryProjects
    Left = 384
    Top = 352
  end
end
